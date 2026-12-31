// The screens added for the 28 Dec 2026 points, drawn at the window sizes
// Windows laptops really have (1366x768 at 125% is 1093x614), at normal and
// largest text size. Any overflow or crash fails the test.
//
// SHOTS=<folder> flutter test test/layout_*_test.dart  also saves PNGs.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos_app/features/purchase/presentation/screens/purchase_bill_screen.dart';
import 'package:pos_app/core/auth/app_user.dart';
import 'package:pos_app/core/auth/auth_controller.dart';
import 'package:pos_app/core/local/app_database.dart';
import 'package:pos_app/core/local/material_lookup_cache.dart';
import 'package:pos_app/core/theme/app_theme.dart';
import 'package:pos_app/core/theme/app_typography.dart';
import 'package:pos_app/features/accounts/data/accounts_repository.dart';
import 'package:pos_app/features/accounts/presentation/accounts_screen.dart';
import 'package:pos_app/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:pos_app/features/inventory/data/stock_places_repository.dart';
import 'package:pos_app/features/inventory/presentation/screens/inventory_screen.dart';
import 'package:pos_app/features/inventory/presentation/screens/stock_places_screen.dart';
import 'package:pos_app/features/inventory/presentation/widgets/shop_view.dart';
import 'package:pos_app/features/masters/data/masters_providers.dart';
import 'package:pos_app/features/masters/presentation/screens/license_holder_master_screen.dart';
import 'package:pos_app/features/reports/data/table_reports.dart';
import 'package:pos_app/features/reports/presentation/screens/brandwise_report_screen.dart';
import 'package:pos_app/features/reports/presentation/screens/reports_screen.dart';
import 'package:pos_app/features/sales/presentation/cart_controller.dart';
import 'package:pos_app/features/sales/presentation/screens/sales_billing_screen.dart';

import 'test_env.dart';

final _shots = Platform.environment['SHOTS'];

/// Loads every bundled font, so text has its real width.
Future<void> loadAppFonts() async {
  final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
  final families = <String, FontLoader>{};
  for (final a in manifest.listAssets().where((a) => a.endsWith('.ttf') || a.endsWith('.otf'))) {
    final base = a.split('/').last.split('.').first; // Manrope-Bold
    final parts = base.split('-');
    const google = {'Regular': 'regular', 'Medium': '500', 'SemiBold': '600', 'Bold': '700', 'ExtraBold': '800'};
    for (final name in {base, '${parts.first}_${google[parts.last] ?? parts.last}', parts.first}) {
      (families[name] ??= FontLoader(name)).addFont(rootBundle.load(a));
    }
  }
  await Future.wait(families.values.map((f) => f.load()));
}

/// Registers one test per (size, text scale).
void checkNewScreens(List<(Size, double)> sizes, {bool dark = false}) {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final (size, scale) in sizes) {
    final tag = '${size.width.toInt()}${scale == 1.0 ? '' : '_large'}${dark ? '_dark' : ''}';
    testWidgets('new screens fit at $tag', (t) async {
      t.view.physicalSize = size;
      t.view.devicePixelRatio = 1;
      t.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(t.platformDispatcher.clearAllTestValues);
      addTearDown(t.view.reset);
      AppTypography.currentBrightness = dark ? Brightness.dark : Brightness.light;
      addTearDown(() => AppTypography.currentBrightness = Brightness.light);
      await t.runAsync(loadAppFonts);

      final env = (await t.runAsync(() => TestEnv.create(fileBacked: false)))!;
      final cache = await t.runAsync(() async {
        await env.db.into(env.db.cachedSuppliers).insert(CachedSuppliersCompanion.insert(
            id: 'S1', name: 'Magnum Traders and Distributors Private Limited', openingBalance: const Value(1245000.5)));
        for (final (id, name) in [('A', 'Kingfisher Strong Premium Beer (OS)'), ('B', 'Sula Shiraz Cabernet')]) {
          await env.addMaterial(id, stock: 60, rate: 1190);
          await (env.db.update(env.db.cachedMaterials)..where((x) => x.id.equals(id)))
              .write(CachedMaterialsCompanion(name: Value(name)));
        }
        final accounts = AccountsRepository(env.db);
        final today = dayOf(DateTime.now());
        await accounts
            .setOpeningCash(today, 28500, notes: const {500: 10, 100: 20, 50: 50, 20: 200, 10: 1000, 5: 1000});
        for (final (i, (n, size, cat, qty)) in const [
          ('Tuborg Green', '650 ML', 'Beer', 48),
          ('Budweiser Magnum', '500 ML CAN', 'Beer', 24),
          ('Kingfisher Ultra', '330 ML', 'Beer', 6),
          ('Fratelli Merlot', '750 ML', 'Wine', 14),
          ('Sula Rasa', '375 ML', 'Wine', 0),
          ('Old Monk Supreme', '750 ML', 'Rum', 33),
          ('Royal Stag', '180 ML', 'Whisky', 90),
          ('Blenders Pride', '750 ML', 'Whisky', 11),
          ('Absolut', '750 ML', 'Vodka', 3),
          ('Bira White', '330 ML', 'Beer', 72),
        ].indexed) {
          await env.addMaterial('X$i', stock: qty, rate: 200);
          await (env.db.update(env.db.cachedMaterials)..where((x) => x.id.equals('X$i')))
              .write(CachedMaterialsCompanion(name: Value(n), packing: Value(size), category: Value(cat)));
        }
        for (var i = 0; i < 4; i++) {
          await env.sales.createSale(TestEnv.sale({'A': 6, 'B': 4}, rate: 1190, payMode: i.isEven ? 'Cash' : 'UPI'));
        }
        await StockPlacesRepository(env.db).savePlaces([
          for (final n in ['Counter', 'Fridge', 'Rack']) (id: null, name: n)
        ]);
        await accounts.addBreakage(materialId: 'A', qty: 2, note: 'fell while loading the counter fridge');
        await accounts.addPayment(
            kind: PaymentKind.expense,
            amount: 5500,
            payMode: 'Cash',
            on: today,
            paidTo: 'Electricity bill for the shop',
            note: 'December');
        await accounts.addPayment(
            kind: PaymentKind.supplier, amount: 125000, payMode: 'Bank', on: today, supplierId: 'S1');
        return MaterialLookupCache.load(env.db);
      });
      final c = ProviderContainer(overrides: [
        appDatabaseProvider.overrideWithValue(env.db),
        currentUserProvider.overrideWithValue(
            const AppUser(id: 'o', username: 'owner', displayName: 'Store Owner', role: UserRole.owner)),
      ]);
      c.read(materialLookupCacheProvider.notifier).state = cache!;

      final key = GlobalKey();
      Future<void> settle() async {
        for (var i = 0; i < 5; i++) {
          await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
          await t.pump(const Duration(milliseconds: 200));
        }
      }

      Future<void> shot(String name) async {
        await t.runAsync(() async {
          for (final e in find.byType(Image).evaluate()) {
            await precacheImage((e.widget as Image).image, e);
          }
        });
        await settle();
        expect(t.takeException(), isNull, reason: '$name at $tag');
        if (_shots == null) return;
        await t.runAsync(() async {
          final image = await (key.currentContext!.findRenderObject()! as RenderRepaintBoundary).toImage();
          final png = (await image.toByteData(format: ui.ImageByteFormat.png))!;
          await File('$_shots/${tag}_$name.png').writeAsBytes(png.buffer.asUint8List());
        });
      }

      Future<void> show(Widget screen) async {
        await t.pumpWidget(UncontrolledProviderScope(
          container: c,
          child: RepaintBoundary(
            key: key,
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: dark ? AppTheme.dark : AppTheme.light,
              // The app's own sidebar, header and status bar take this room.
              home: Scaffold(body: Padding(padding: const EdgeInsets.fromLTRB(68, 60, 0, 44), child: screen)),
            ),
          ),
        ));
        await settle();
      }

      Future<void> tap(String text) async {
        await t.ensureVisible(find.text(text).last);
        await t.tap(find.text(text).last);
        await settle();
      }

      await show(const DashboardScreen());
      await shot('dashboard');
      await show(const AccountsScreen());
      await shot('cash');
      for (final tab in ['Payments', 'Breakage', 'Supplier Ledger']) {
        await tap(tab);
        await shot('accounts_$tab');
      }
      await show(const StockPlacesScreen());
      await shot('places');
      await t.tap(find.byType(ShopItemCard).first);
      await shot('places_item');
      await tap('Check Shelves');
      await shot('places_count');
      await show(const InventoryScreen());
      await shot('inventory');
      await show(const PurchaseBillScreen());
      await shot('purchase');
      await show(const ReportsScreen());
      await shot('report_scm');
      for (final k in TableReportKind.values) {
        await tap(k.label);
        await shot('report_${k.name}');
      }
      await show(const BrandwiseReportScreen());
      await shot('brandwise');
      await show(const LicenseHolderMasterScreen());
      await shot('permits');
      final cart = c.read(cartControllerProvider.notifier);
      await cart.addByBarcode('BC-A', qty: 2);
      await cart.addByBarcode('BC-B');
      cart.setBillDiscount(const BillDiscount(value: 50, isPercent: false));
      await show(const SalesBillingScreen());
      await shot('sales');
      await tap('Discount');
      await shot('sales_discount');

      await t.pumpWidget(const SizedBox());
      c.dispose();
      await t.runAsync(env.dispose);
      await t.pump(const Duration(seconds: 5));
    });
  }
}
