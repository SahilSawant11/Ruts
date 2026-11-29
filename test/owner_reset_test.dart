// Forgotten owner password: the vendor signs the store's request code and
// the owner sets a new password. Store data must be untouched, and a code
// must not work on another machine, for another request, or twice.
import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_app/core/auth/app_user.dart';
import 'package:pos_app/core/auth/auth_repository.dart';
import 'package:pos_app/core/licensing/license_codec.dart';
import 'package:pos_app/core/licensing/owner_reset_codec.dart';
import 'package:pos_app/core/network/api_exception.dart';
import 'package:pos_app/features/auth/presentation/widgets/owner_reset_dialog.dart';
import 'package:pos_app/features/masters/data/masters_providers.dart';

import 'support/test_env.dart';

const _machine = 'A1B2-C3D4-E5F6-0718';
const _otherMachine = 'FFFF-0000-FFFF-0000';

void main() {
  late SimpleKeyPair vendorKey;
  late String vendorPub;

  setUpAll(() async {
    vendorKey = await Ed25519().newKeyPair();
    vendorPub = base64Encode((await vendorKey.extractPublicKey()).bytes);
  });

  group('codec', () {
    test('request code = machine id + nonce, grouped in fours', () {
      final r = OwnerResetCodec.requestCode(_machine, '9A8B7C6D');
      expect(r, 'A1B2-C3D4-E5F6-0718-9A8B-7C6D');
      expect(OwnerResetCodec.parseRequest(' a1b2c3d4e5f607189a8b7c6d '), r);
      expect(OwnerResetCodec.parseRequest('A1B2-C3D4'), isNull);
      expect(OwnerResetCodec.machineIdOf(r), _machine);
    });

    test('verifies only the exact request it was signed for, with the right key', () async {
      final r = OwnerResetCodec.requestCode(_machine, '9A8B7C6D');
      final code = await OwnerResetCodec.sign(r, vendorKey);
      expect(code, startsWith('RESET1.'));
      expect(await OwnerResetCodec.verify(request: r, code: code, publicKeyB64: vendorPub), isTrue);
      expect(await OwnerResetCodec.verify(request: r, code: ' ${code.substring(0, 40)}\n${code.substring(40)} ', publicKeyB64: vendorPub),
          isTrue, reason: 'whitespace from WhatsApp copy/paste is ignored');

      final otherNonce = OwnerResetCodec.requestCode(_machine, '00000000');
      expect(await OwnerResetCodec.verify(request: otherNonce, code: code, publicKeyB64: vendorPub), isFalse);

      final strangerKey = await Ed25519().newKeyPair();
      final strangerPub = base64Encode((await strangerKey.extractPublicKey()).bytes);
      expect(await OwnerResetCodec.verify(request: r, code: code, publicKeyB64: strangerPub), isFalse);

      expect(await OwnerResetCodec.verify(request: r, code: 'RESET1.garbage', publicKeyB64: vendorPub), isFalse);
      expect(await OwnerResetCodec.verify(request: r, code: '', publicKeyB64: vendorPub), isFalse);
    });

    test('a license key is never accepted as a reset code', () async {
      final r = OwnerResetCodec.requestCode(_machine, '9A8B7C6D');
      final license = await LicenseCodec.sign(
        LicenseData(licenseId: 'X', licensedTo: 'Store', machineId: _machine, issuedAt: DateTime(2026, 11, 1)),
        vendorKey,
      );
      final sigOnly = license.split('.').last;
      expect(await OwnerResetCodec.verify(request: r, code: 'RESET1.$sigOnly', publicKeyB64: vendorPub), isFalse);
    });
  });

  group('repository', () {
    late TestEnv env;
    late AuthRepository auth;
    setUp(() async {
      env = await TestEnv.create();
      auth = AuthRepository(env.db);
      await auth.ensureDefaultUsers();
    });
    tearDown(() async => env.dispose());

    Future<String> codeFor(String request) => OwnerResetCodec.sign(request, vendorKey);

    test('request code is stable until used, and is tied to this machine', () async {
      final r1 = await auth.ownerResetRequest(machineId: _machine);
      expect(await auth.ownerResetRequest(machineId: _machine), r1);
      expect(OwnerResetCodec.machineIdOf(r1), _machine);
    });

    test('owner gets back in with a new password; store data untouched; code is single use', () async {
      await env.addMaterial('A', stock: 7);
      await env.sales.createSale(TestEnv.sale({'A': 2}));
      final billsBefore = await env.db.select(env.db.cachedSalesBills).get();

      final owner = (await auth.activeOwners()).single;
      final request = await auth.ownerResetRequest(machineId: _machine);
      final code = await codeFor(request);

      await auth.resetOwnerWithVendorCode(
        machineId: _machine,
        ownerId: owner.id,
        resetCode: code,
        newPassword: 'NewOwner99',
        publicKey: vendorPub,
      );
      final signedIn = await auth.signIn(username: 'owner', password: 'NewOwner99');
      expect(signedIn.role, UserRole.owner);
      expect(signedIn.mustChangePassword, isFalse);
      await expectLater(auth.signIn(username: 'owner', password: 'owner123'), throwsA(isA<ApiException>()));

      expect(await env.db.select(env.db.cachedSalesBills).get(), hasLength(billsBefore.length));
      expect(await env.stockOf('A'), 5);

      // Replay: a fresh request is issued, so the old code no longer verifies.
      final next = await auth.ownerResetRequest(machineId: _machine);
      expect(next, isNot(request));
      await expectLater(
        auth.resetOwnerWithVendorCode(
            machineId: _machine, ownerId: owner.id, resetCode: code, newPassword: 'Hijack999', publicKey: vendorPub),
        throwsA(isA<ApiException>()),
      );
      expect((await auth.signIn(username: 'owner', password: 'NewOwner99')).id, owner.id);
    });

    test('a code made for another machine is refused', () async {
      final owner = (await auth.activeOwners()).single;
      final mine = await auth.ownerResetRequest(machineId: _machine);
      final nonce = mine.replaceAll('-', '').substring(16);
      final foreign = await codeFor(OwnerResetCodec.requestCode(_otherMachine, nonce));
      await expectLater(
        auth.resetOwnerWithVendorCode(
            machineId: _machine, ownerId: owner.id, resetCode: foreign, newPassword: 'NewOwner99', publicKey: vendorPub),
        throwsA(isA<ApiException>().having((e) => e.message, 'message', contains('not valid'))),
      );
    });

    test('only owner accounts can be reset this way; password rules still apply', () async {
      final request = await auth.ownerResetRequest(machineId: _machine);
      final code = await codeFor(request);
      final cashier = await auth.signIn(username: 'cashier', password: 'cash123');
      await expectLater(
        auth.resetOwnerWithVendorCode(
            machineId: _machine, ownerId: cashier.id, resetCode: code, newPassword: 'NewPass99', publicKey: vendorPub),
        throwsA(isA<ApiException>()),
      );
      final owner = (await auth.activeOwners()).single;
      await expectLater(
        auth.resetOwnerWithVendorCode(
            machineId: _machine, ownerId: owner.id, resetCode: code, newPassword: '123', publicKey: vendorPub),
        throwsA(isA<ApiException>()),
      );
      // Failed attempts don't burn the request.
      expect(await auth.ownerResetRequest(machineId: _machine), request);
    });

    test('a successful reset clears the sign-in lockout', () async {
      for (var i = 0; i < 5; i++) {
        await expectLater(auth.signIn(username: 'owner', password: 'nope'), throwsA(isA<ApiException>()));
      }
      final owner = (await auth.activeOwners()).single;
      final code = await codeFor(await auth.ownerResetRequest(machineId: _machine));
      await auth.resetOwnerWithVendorCode(
          machineId: _machine, ownerId: owner.id, resetCode: code, newPassword: 'NewOwner99', publicKey: vendorPub);
      expect((await auth.signIn(username: 'owner', password: 'NewOwner99')).id, owner.id);
    });
  });

  testWidgets('dialog shows the request code and rejects a bad reset code', (tester) async {
    late TestEnv env;
    await tester.runAsync(() async {
      env = await TestEnv.create();
      await AuthRepository(env.db).ensureDefaultUsers();
    });
    addTearDown(() => tester.runAsync(env.dispose));

    await tester.pumpWidget(ProviderScope(
      overrides: [appDatabaseProvider.overrideWithValue(env.db)],
      child: const MaterialApp(home: Scaffold(body: OwnerResetDialog(machineId: _machine))),
    ));
    final requestBox = find.byKey(const ValueKey('owner-reset-request'));
    for (var i = 0; i < 50 && requestBox.evaluate().isEmpty; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
      await tester.pump();
    }

    final request = tester.widget<SelectableText>(find.byKey(const ValueKey('owner-reset-request'))).data!;
    expect(request, startsWith('$_machine-'));
    expect(find.textContaining('Resets the owner account "owner"'), findsOneWidget);
    expect(find.textContaining('Settings → Users'), findsOneWidget);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'RESET1.not-a-real-code');
    await tester.enterText(fields.at(1), 'NewOwner99');
    await tester.enterText(fields.at(2), 'NewOwner99');
    await tester.tap(find.text('Set new password'));
    final error = find.textContaining('not valid for this computer');
    for (var i = 0; i < 50 && error.evaluate().isEmpty; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
      await tester.pump();
    }
    expect(find.textContaining('not valid for this computer'), findsOneWidget);
  });
}
