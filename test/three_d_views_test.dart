// The 3D shop must work, not only look right: clicks and drops land on the
// place under the mouse.
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos_app/core/auth/app_user.dart';
import 'package:pos_app/core/auth/auth_controller.dart';
import 'package:pos_app/core/local/app_database.dart';
import 'package:pos_app/core/theme/app_theme.dart';
import 'package:pos_app/features/inventory/data/stock_places_repository.dart';
import 'package:pos_app/features/inventory/presentation/screens/stock_places_screen.dart';
import 'package:pos_app/features/masters/data/masters_providers.dart';
import 'package:pos_app/features/inventory/presentation/widgets/shop_view.dart';

import 'support/new_screens_layout.dart';
import 'support/test_env.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  test('products get the right bottle', () {
    ShopBottle bottle(String name, String category, [String packing = '750 ML']) =>
        ShopBottle.of(name: name, category: category, packing: packing);
    expect(bottle('KINGFISHER STRONG PREMIUM BEER', 'Beer', '650 ML'), ShopBottle.brown);
    expect(bottle('Tuborg Green', 'Beer', '650 ML'), ShopBottle.green);
    expect(bottle('Budweiser Magnum', 'Beer', '500 ML CAN'), ShopBottle.can);
    expect(bottle('Old Monk', 'Rum'), ShopBottle.rum);
    expect(bottle('Sula Shiraz', 'Wine'), ShopBottle.red);
    expect(bottle('Some Local Gin', 'Spirits'), ShopBottle.clear);
    expect(bottle('Original Whisky', 'Whisky'), ShopBottle.whisky, reason: '"original" holds "gin"');
  });

  test('every place gets its own furniture; extra places are left for the list', () {
    List<StockPlace> named(List<String> n) =>
        [for (final (i, x) in n.indexed) StockPlace(id: '$i', name: x, rank: i)];
    final usual = ShopSpot.assign(named(['Counter', 'Fridge', 'Rack']));
    expect(usual['0'], [ShopSpot.counter]);
    expect(usual['1'], [ShopSpot.fridge1, ShopSpot.fridge2]);
    expect(usual['2'], [ShopSpot.rack1, ShopSpot.rack2]);
    final two = ShopSpot.assign(named(['Fridge A', 'Fridge B', 'Godown']));
    expect([two['0'], two['1'], two['2']], [[ShopSpot.fridge1], [ShopSpot.fridge2], [ShopSpot.boxes]]);
    final many = ShopSpot.assign(named([for (var i = 0; i < 9; i++) 'Rack $i']));
    expect(many.length, 7);
    expect(many.values.expand((s) => s).toSet().length, 7, reason: 'no furniture used twice');
  });

  testWidgets('every picture is in the app and opens', (t) async {
    await t.runAsync(() async {
      for (final theme in ['light', 'dark']) {
        for (final n in ['shop_$theme', for (final b in ShopBottle.values) 'b_${b.name}_$theme']) {
          await rootBundle.load('assets/shop3d/$n.webp');
        }
      }
      for (final s in ShopSpot.values) {
        await rootBundle.load('assets/shop3d/mask_${s.name}.webp');
      }
    });
  });

  testWidgets('shop: click a place, drag an item onto another, check shelves, open an item', (t) async {
    t.view.physicalSize = const Size(1366, 768);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.runAsync(loadAppFonts);
    final env = (await t.runAsync(() => TestEnv.create(fileBacked: false)))!;
    final repo = StockPlacesRepository(env.db);
    final places = (await t.runAsync(() async {
      for (final (id, qty) in [('A', 30), ('B', 5), ('C', 0)]) {
        await env.addMaterial(id, stock: qty);
        await (env.db.update(env.db.cachedMaterials)..where((x) => x.id.equals(id)))
            .write(CachedMaterialsCompanion(name: Value('Drink $id')));
      }
      await repo.savePlaces([for (final n in ['Counter', 'Fridge', 'Rack']) (id: null, name: n)]);
      return repo.places();
    }))!;
    final c = ProviderContainer(overrides: [
      appDatabaseProvider.overrideWithValue(env.db),
      currentUserProvider.overrideWithValue(
          const AppUser(id: 'o', username: 'owner', displayName: 'Store Owner', role: UserRole.owner)),
    ]);
    Future<void> settle() async {
      for (var i = 0; i < 8; i++) {
        await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
        await t.pump(const Duration(milliseconds: 200));
      }
    }

    Future<void> show(Widget w) async {
      await t.pumpWidget(UncontrolledProviderScope(
          container: c, child: MaterialApp(theme: AppTheme.light, home: Scaffold(body: w))));
      await settle();
    }

    Offset placeAt(String name) => t.getCenter(find.byKey(ValueKey('place-$name')));

    await show(const StockPlacesScreen());
    expect(find.text('New deliveries land here.'), findsOneWidget, reason: 'opens on the fullest place');
    await t.tapAt(placeAt('Fridge'));
    await settle();
    expect(find.text('Used when the places before it are empty.'), findsOneWidget);

    await t.tapAt(placeAt('Rack'));
    await settle();
    expect(find.text('New deliveries land here.'), findsOneWidget);

    // Drag "Drink A" from the rack's list onto the fridge.
    final g = await t.startGesture(t.getCenter(find.text('Drink A')));
    await g.moveBy(const Offset(0, -40));
    await t.pump();
    await g.moveTo(placeAt('Fridge'));
    await t.pump();
    await g.up();
    await settle();
    expect(find.text('Drink A · 750 ML'), findsOneWidget, reason: 'the move dialog opens for that item');
    await t.tap(find.text('All 30'));
    await settle();
    await t.tap(find.text('Move'));
    await settle();
    var row = (await t.runAsync(repo.stock))!.firstWhere((r) => r.materialId == 'A');
    expect((row.at(places[1].id), row.at(places[2].id), row.onHand), (30, 0, 30));

    // One click when all is right; it is remembered and changes nothing.
    await t.tap(find.text('Check Shelves'));
    await settle();
    expect(find.text('Never checked yet'), findsOneWidget);
    await t.tap(find.text('Everything matches'));
    await settle();
    expect((await t.runAsync(repo.lastCount))!.by, 'Store Owner');
    row = (await t.runAsync(repo.stock))!.firstWhere((r) => r.materialId == 'A');
    expect((row.at(places[1].id), row.onHand), (30, 30));
    await t.pump(const Duration(seconds: 5));

    // Clicking an item opens its details, with Move on them.
    await t.tap(find.text('My Shop'));
    await settle();
    await t.tapAt(placeAt('Rack'));
    await settle();
    expect(find.byKey(const ValueKey('item-A')), findsNothing, reason: 'all of it stands in the fridge now');
    await t.tap(find.byKey(const ValueKey('item-B')));
    await settle();
    for (final text in ['Low stock', '5 bottles', 'In Rack', 'Selling price', 'Low-stock level']) {
      expect(find.text(text), findsWidgets, reason: text);
    }
    await t.tap(find.text('Move'));
    await settle();
    expect(find.text('Drink B · 750 ML'), findsOneWidget, reason: 'the move dialog opens for that item');
    await t.tap(find.text('Cancel'));
    await settle();
    await t.tap(find.byTooltip('Close'));
    await settle();
    expect(find.text('Selling price'), findsNothing);
    expect(t.binding.hasScheduledFrame, isFalse, reason: 'draws nothing while nobody touches it');

    await t.pumpWidget(const SizedBox());
    c.dispose();
    await settle();
    await t.pump(const Duration(seconds: 5));
    await t.runAsync(() => env.dispose().timeout(const Duration(seconds: 5), onTimeout: () {}));
    await t.pump(const Duration(seconds: 5));
  });
}
