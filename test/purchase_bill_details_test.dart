// TP No and Vehicle No are typed straight into the bill strip, and the strip
// never shows a number the bill no longer holds.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos_app/core/auth/app_user.dart';
import 'package:pos_app/core/auth/auth_controller.dart';
import 'package:pos_app/core/theme/app_colors.dart';
import 'package:pos_app/core/theme/app_theme.dart';
import 'package:pos_app/features/masters/data/masters_providers.dart';
import 'package:pos_app/features/masters/data/models/supplier_dto.dart';
import 'package:pos_app/features/purchase/data/purchase_providers.dart';
import 'package:pos_app/features/purchase/domain/purchase_line_item.dart';
import 'package:pos_app/features/purchase/presentation/purchase_cart_controller.dart';
import 'package:pos_app/features/purchase/presentation/screens/purchase_bill_screen.dart';
import 'package:pos_app/features/purchase/presentation/purchase_form_controller.dart';
import 'package:pos_app/features/purchase/presentation/widgets/bill_details_card.dart';

import 'support/test_env.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('type TP, vehicle, remark and invoice without a pop-up; a new bill starts blank', (t) async {
    t.view.physicalSize = const Size(944, 400);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final c = ProviderContainer(overrides: [suppliersProvider.overrideWith((ref) async => const <SupplierDto>[])]);
    addTearDown(c.dispose);
    await t.pumpWidget(UncontrolledProviderScope(
        container: c, child: const MaterialApp(home: Scaffold(body: BillDetailsCard()))));
    await t.pumpAndSettle();
    Finder box(String hint) =>
        find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == hint, description: hint);

    await t.enterText(box('CHL-88142'), 'INV-7');
    await t.enterText(box('TP-2026-0091'), 'TP 55 ');
    await t.enterText(box('MH12-PS-0211'), 'MH14 AB 1');
    await t.enterText(box('Optional'), 'late delivery');
    await t.pump();
    var form = c.read(purchaseFormControllerProvider);
    expect((form.challanNo, form.tpNo, form.stNo, form.noteNo), ('INV-7', 'TP 55', 'MH14 AB 1', 'late delivery'));
    // Typing goes on after a space: the box is not rewritten under the cursor.
    expect(find.text('TP 55 '), findsOneWidget);

    c.read(purchaseFormControllerProvider.notifier).reset();
    await t.pump();
    form = c.read(purchaseFormControllerProvider);
    expect((form.challanNo, form.tpNo), (null, null));
    for (final old in ['INV-7', 'TP 55 ', 'MH14 AB 1', 'late delivery']) {
      expect(find.text(old), findsNothing, reason: 'left over from the saved bill');
    }
  });

  testWidgets('a bill without a TP No is not saved; the TP box is marked and takes the cursor', (t) async {
    t.view.physicalSize = const Size(1366, 768);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final env = (await t.runAsync(() => TestEnv.create(fileBacked: false)))!;
    await t.runAsync(() => env.addMaterial('A', stock: 0));
    final c = ProviderContainer(overrides: [
      appDatabaseProvider.overrideWithValue(env.db),
      currentUserProvider.overrideWithValue(
          const AppUser(id: 'o', username: 'owner', displayName: 'Store Owner', role: UserRole.owner)),
      suppliersProvider.overrideWith((ref) async => const <SupplierDto>[]),
    ]);
    Future<void> settle() async {
      for (var i = 0; i < 6; i++) {
        await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
        await t.pump(const Duration(milliseconds: 150));
      }
    }

    Future<int> bills() async =>
        (await t.runAsync(() => env.db.select(env.db.cachedPurchaseBills).get()))!.length;
    await t.pumpWidget(UncontrolledProviderScope(
        container: c, child: MaterialApp(theme: AppTheme.light, home: const Scaffold(body: PurchaseBillScreen()))));
    await settle();
    c.read(purchaseCartControllerProvider.notifier).addLine(const PurchaseLineItem(
        index: 1, materialId: 'A', material: 'Item A', manufacturer: '', batch: 'B-1', packing: '750 ML', qty: 6, rate: 100,
        discountPercent: 0, taxPercent: 0));
    c.read(purchaseFormControllerProvider.notifier).setSupplier('S1');
    await settle();

    final tp = find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == 'TP-2026-0091');
    TextField box() => t.widget<TextField>(tp);
    Color border() => (box().decoration!.enabledBorder! as OutlineInputBorder).borderSide.color;
    // Twice, and once with only spaces: refused each time.
    for (final typed in ['', '', '   ']) {
      await t.enterText(tp, typed);
      box().focusNode!.unfocus();
      await settle();
      await t.tap(find.text('Save Bill'));
      await settle();
      expect(find.text('Enter the TP No before saving.'), findsWidgets);
      expect(await bills(), 0);
      expect((border(), box().focusNode!.hasFocus), (AppColors.danger, true));
      ScaffoldMessenger.of(t.element(tp)).clearSnackBars();
      await settle();
    }
    await t.enterText(tp, 'TP-9');
    await settle();
    expect(border(), isNot(AppColors.danger));
    await t.tap(find.text('Save Bill'));
    await settle();
    final saved = (await t.runAsync(() => env.db.select(env.db.cachedPurchaseBills).get()))!;
    expect(saved.map((b) => b.tpNo), ['TP-9']);
    expect(box().controller!.text, isEmpty, reason: 'ready for the next bill');

    await t.pumpWidget(const SizedBox());
    c.dispose();
    await t.pump(const Duration(seconds: 5));
    await t.runAsync(() => env.dispose().timeout(const Duration(seconds: 5), onTimeout: () {}));
    await t.pump(const Duration(seconds: 5));
  });
}
