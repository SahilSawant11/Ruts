// Every master list row and every card on the Masters page must clearly change
// under the mouse. HOVER_SHOTS=<folder> also saves PNGs.
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos_app/core/local/app_database.dart';
import 'package:pos_app/core/local/material_lookup_cache.dart';
import 'package:pos_app/core/theme/app_theme.dart';
import 'package:pos_app/core/theme/app_typography.dart';
import 'package:pos_app/features/masters/data/masters_providers.dart';
import 'package:pos_app/features/masters/presentation/screens/all_masters_screen.dart';
import 'package:pos_app/features/masters/presentation/screens/category_master_screen.dart';
import 'package:pos_app/features/masters/presentation/screens/license_holder_master_screen.dart';
import 'package:pos_app/features/masters/presentation/screens/manufacturer_master_screen.dart';
import 'package:pos_app/features/masters/presentation/screens/material_master_screen.dart';
import 'package:pos_app/features/masters/presentation/screens/packaging_master_screen.dart';
import 'package:pos_app/features/masters/presentation/screens/supplier_master_screen.dart';
import 'package:pos_app/shared/widgets/hover/hover.dart';

import 'support/new_screens_layout.dart';
import 'support/test_env.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final dark in [false, true]) {
    testWidgets('masters react to the mouse (${dark ? 'dark' : 'light'})', (t) async {
      t.view.physicalSize = const Size(1366, 768);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      AppTypography.currentBrightness = dark ? Brightness.dark : Brightness.light;
      addTearDown(() => AppTypography.currentBrightness = Brightness.light);
      await t.runAsync(loadAppFonts);
      final env = (await t.runAsync(() => TestEnv.create(fileBacked: false)))!;
      final cache = await t.runAsync(() async {
        final db = env.db;
        for (final (i, n) in ['Aaa One', 'Aaa Two', 'Aaa Three'].indexed) {
          await db.into(db.cachedSuppliers).insert(CachedSuppliersCompanion.insert(id: 'S$i', name: 'Supplier $n'));
          await env.addMaterial('M$i', stock: 10);
          await (db.update(db.cachedMaterials)..where((x) => x.id.equals('M$i')))
              .write(CachedMaterialsCompanion(name: Value('Material $n')));
          await db.into(db.cachedCategories).insert(CachedCategoriesCompanion.insert(name: 'Category $n'));
          await db.into(db.cachedManufacturers).insert(CachedManufacturersCompanion.insert(name: 'Maker $n'));
          await db.into(db.cachedPackings).insert(CachedPackingsCompanion.insert(name: '${i + 1}00 ML'));
          await db.into(db.cachedLicenseHolders).insert(CachedLicenseHoldersCompanion.insert(id: 'L$i', permitNo: '10$i', name: 'Holder $n'));
        }
        return MaterialLookupCache.load(db);
      });
      final c = ProviderContainer(overrides: [appDatabaseProvider.overrideWithValue(env.db)]);
      c.read(materialLookupCacheProvider.notifier).state = cache!;
      final key = GlobalKey();
      final mouse = await t.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);

      Future<void> settle() async {
        for (var i = 0; i < 5; i++) {
          await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
          await t.pump(const Duration(milliseconds: 200));
        }
      }

      Future<ByteData> pixels([String? name]) async => (await t.runAsync(() async {
            final image = await (key.currentContext!.findRenderObject()! as RenderRepaintBoundary).toImage();
            final dir = Platform.environment['HOVER_SHOTS'];
            if (dir != null && name != null) {
              final png = (await image.toByteData(format: ui.ImageByteFormat.png))!;
              await File('$dir/${name}_${dark ? 'dark' : 'light'}.png').writeAsBytes(png.buffer.asUint8List());
            }
            return (await image.toByteData())!;
          }))!;

      final screens = <String, Widget>{
        'hub': const AllMastersScreen(),
        'material': const MaterialMasterScreen(),
        'supplier': const SupplierMasterScreen(),
        'category': const CategoryMasterScreen(),
        'manufacturer': const ManufacturerMasterScreen(),
        'packaging': const PackagingMasterScreen(),
        'permits': const LicenseHolderMasterScreen(),
      };
      final missing = <String>[];
      for (final MapEntry(key: name, value: screen) in screens.entries) {
        await mouse.moveTo(Offset.zero);
        await t.pumpWidget(UncontrolledProviderScope(
          container: c,
          child: RepaintBoundary(
            key: key,
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: dark ? AppTheme.dark : AppTheme.light,
              home: Scaffold(body: Padding(padding: const EdgeInsets.fromLTRB(68, 60, 0, 44), child: screen)),
            ),
          ),
        ));
        await settle();
        // List rows are the wide ones; on the hub, the cards.
        final rows = find.byWidgetPredicate((w) => w is HoverTap && w.onTap != null).evaluate().where((e) {
          final s = e.size!;
          return name == 'hub' ? s.height > 80 : s.width > 300 && s.height < 80;
        }).toList();
        if (rows.isEmpty) {
          missing.add('$name: no rows on screen');
          continue;
        }
        final box = rows[rows.length > 1 ? 1 : 0].renderObject! as RenderBox;
        // A corner of the row, clear of its text.
        final at = box.localToGlobal(Offset(box.size.width - 14, 6));
        final before = await pixels();
        await mouse.moveTo(box.localToGlobal(box.size.center(Offset.zero)));
        await settle();
        final after = await pixels(name);
        final o = (at.dy.round() * 1366 + at.dx.round()) * 4;
        final change = [for (var i = 0; i < 3; i++) (before.getUint8(o + i) - after.getUint8(o + i)).abs()]
            .reduce((a, b) => a > b ? a : b);
        if (change < 20) missing.add('$name: only changes by $change of 255');
      }
      expect(missing, isEmpty);

      await t.pumpWidget(const SizedBox());
      c.dispose();
      // Lets the closed screens' queries finish, then closes the database.
      await settle();
      await t.pump(const Duration(seconds: 5));
      await t.runAsync(() => env.dispose().timeout(const Duration(seconds: 5), onTimeout: () {}));
      await t.pump(const Duration(seconds: 5));
    });
  }
}
