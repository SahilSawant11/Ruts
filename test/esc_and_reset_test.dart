// Two places where a slip costs the shop data: Esc while billing, and the
// owner's reset.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos_app/core/auth/app_user.dart';
import 'package:pos_app/core/auth/auth_controller.dart';
import 'package:pos_app/core/local/material_lookup_cache.dart';
import 'package:pos_app/core/theme/app_theme.dart';
import 'package:pos_app/features/masters/data/masters_providers.dart';
import 'package:pos_app/features/sales/presentation/cart_controller.dart';
import 'package:pos_app/features/sales/presentation/screens/sales_billing_screen.dart';
import 'package:pos_app/features/settings/presentation/screens/settings_screen.dart';

import 'support/test_env.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<ProviderContainer> open(WidgetTester t, Widget screen) async {
    t.view.physicalSize = const Size(1366, 768);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final env = (await t.runAsync(() => TestEnv.create(fileBacked: false)))!;
    await t.runAsync(() => env.addMaterial('A'));
    final c = ProviderContainer(overrides: [
      appDatabaseProvider.overrideWithValue(env.db),
      currentUserProvider.overrideWithValue(
          const AppUser(id: 'o', username: 'owner', displayName: 'Store Owner', role: UserRole.owner)),
    ]);
    addTearDown(() => t.runAsync(env.dispose));
    addTearDown(c.dispose);
    await t.pumpWidget(UncontrolledProviderScope(
        container: c, child: MaterialApp(theme: AppTheme.light, home: Scaffold(body: screen))));
    return c;
  }

  Future<void> settle(WidgetTester t) async {
    for (var i = 0; i < 6; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
      await t.pump(const Duration(milliseconds: 150));
    }
  }

  testWidgets('Esc closes the suggestion list first; only the next Esc clears the bill', (t) async {
    final c = await open(t, const SalesBillingScreen());
    await settle(t);
    c.read(materialLookupCacheProvider.notifier).state =
        await t.runAsync(() => MaterialLookupCache.load(c.read(appDatabaseProvider)));
    await t.runAsync(() => c.read(cartControllerProvider.notifier).addByBarcode('BC-A'));
    await settle(t);
    expect(c.read(cartControllerProvider).items, hasLength(1));

    final scan = find.byWidgetPredicate((w) => w is TextField && (w.decoration?.hintText ?? '').startsWith('Scan barcode'));
    await t.enterText(scan, 'Item');
    await settle(t);
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await settle(t);
    expect(c.read(cartControllerProvider).items, hasLength(1), reason: 'the first Esc only closes the list');
    await t.sendKeyEvent(LogicalKeyboardKey.escape);
    await settle(t);
    expect(c.read(cartControllerProvider).items, isEmpty);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 10));
  });

  testWidgets('reset has nothing chosen and says which choice removes materials', (t) async {
    await open(t, const SettingsScreen());
    await settle(t);
    await t.tap(find.text('Backup & restore').first);
    await settle(t);
    await t.ensureVisible(find.text('Reset Caskly…'));
    await t.tap(find.text('Reset Caskly…'));
    await settle(t);
    expect(find.text('Clear bills and stock (keep materials)'), findsOneWidget);
    await t.tap(find.text('Back up and reset'));
    await settle(t);
    expect(find.text('Choose what to clear.'), findsOneWidget);
    await t.tap(find.text('Clear everything, including materials'));
    await t.tap(find.text('Back up and reset'));
    await settle(t);
    expect(find.text('Type RESET to confirm.'), findsOneWidget);
    await t.tap(find.text('Cancel'));
    await settle(t);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 10));
  });
}
