// Client meeting 14 Nov 2026: beer register sections (Strong is Fermented since 28 Dec 2026), TP No in the
// brandwise reports, VAT/TCS as percent, and blank master import templates.
import 'dart:typed_data';

import 'package:file_selector/file_selector.dart' show XFile;
import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_app/core/local/app_database.dart';
import 'package:pos_app/features/masters/data/master_import_service.dart';
import 'package:pos_app/features/masters/data/master_template_service.dart';
import 'package:pos_app/features/masters/data/masters_providers.dart';
import 'package:pos_app/features/purchase/data/models/create_purchase_request.dart';
import 'package:pos_app/features/purchase/presentation/purchase_form_controller.dart';
import 'package:pos_app/features/reports/data/brandwise_report_provider.dart';
import 'package:pos_app/features/reports/data/brandwise_sections.dart';
import 'package:pos_app/features/reports/data/counter_brandwise_report_provider.dart';

import 'support/test_env.dart';
import 'package:pos_app/features/reports/data/report_refresh.dart';

void main() {
  test('categories map to the three register sections; Strong is Fermented', () {
    expect(brandwiseSection('Fermented Beer'), 'FERMENTED BEER');
    expect(brandwiseSection('Strong Beer'), 'FERMENTED BEER');
    expect(brandwiseSection('STRONG'), 'FERMENTED BEER');
    expect(brandwiseSection('Mild Beer'), 'MILD BEER');
    expect(brandwiseSection('Beer'), 'MILD BEER');
    expect(brandwiseSection('Whisky'), 'WINE');
    expect(brandwiseSection('Soft Drink'), isNull);
  });

  test('brandwise reports show Strong Beer under FERMENTED BEER, with purchase TP numbers', () async {
    final env = await TestEnv.create(fileBacked: false);
    addTearDown(env.dispose);
    Future<void> beer(String id, String name, String category) async {
      await env.addMaterial(id, stock: 0);
      await (env.db.update(env.db.cachedMaterials)..where((t) => t.id.equals(id))).write(
          CachedMaterialsCompanion(name: Value(name), category: Value(category), packing: const Value('650 ML')));
    }

    await beer('KS', 'KINGFISHER STRONG', 'Strong Beer');
    await beer('KM', 'KINGFISHER PREMIUM', 'Mild Beer');

    Future<void> purchase(String tp, Map<String, int> qty) => env.purchases.createPurchase(CreatePurchaseRequest(
          supplierId: 'SUP-1', billNo: 'INV-$tp', payMode: 'Credit', tpNo: tp, discount: 0, vat: 0, stamp: 0,
          tcs: 0, loadingFreight: 0, netAmount: 0, totalAmount: 0,
          lineItems: [
            for (final e in qty.entries)
              CreatePurchaseLineItemRequest(
                  materialId: e.key, batchNo: 'B', qty: e.value, rate: 100, disPercent: 0, disAmount: 0,
                  taxPercent: 0, taxAmount: 0, amount: e.value * 100),
          ],
        ));
    await purchase('TP-101', {'KS': 24, 'KM': 12});
    await purchase('TP-102', {'KS': 12});

    final container = ProviderContainer(overrides: [appDatabaseProvider.overrideWithValue(env.db)]);
    addTearDown(container.dispose);

    final report = await container.read(brandwiseReportProvider.future);
    expect(report.categories.map((c) => c.name), ['FERMENTED BEER', 'MILD BEER', 'WINE']);
    // Two TPs on the same day → one register row per TP. The first row
    // carries opening/sale/closing, the second only its own purchase.
    final strongSection = report.categories.firstWhere((c) => c.name == 'FERMENTED BEER');
    final strong = strongSection.items;
    expect(strong.map((r) => r.tpNo), ['TP-101', 'TP-102']);
    expect(strong.map((r) => r.brandName), ['KINGFISHER STRONG', 'KINGFISHER STRONG']);
    expect(strong.map((r) => r.isTpContinuation), [false, true]);
    expect(strong.map((r) => r.purchase.beer650), [24, 12]);
    expect(strong[0].closingBalance.beer650, 36);
    expect(strong[1].closingBalance.beer650, 0);
    expect(strong[1].openingBalance.beer650, 0);
    expect(strongSection.subtotal.purchase.beer650, 36);
    expect(strongSection.subtotal.closingBalance.beer650, 36);
    final mild = report.categories.firstWhere((c) => c.name == 'MILD BEER').items.single;
    expect(mild.tpNo, 'TP-101');
    expect(mild.isTpContinuation, isFalse);

    final counter = await container.read(counterBrandwiseReportProvider.future);
    final counterStrong = counter.categories.firstWhere((c) => c.name == 'FERMENTED BEER');
    expect(counterStrong.items.map((r) => r.tpNo), ['TP-101', 'TP-102']);
    expect(counterStrong.items.map((r) => r.purchase.beer650), [24, 12]);
    expect(counterStrong.subtotal.purchase.beer650, 36);
  });

  test('brandwise picks up a purchase made after the report was opened, once refreshed', () async {
    final env = await TestEnv.create(fileBacked: false);
    addTearDown(env.dispose);
    await env.addMaterial('KS', stock: 0);
    await (env.db.update(env.db.cachedMaterials)..where((t) => t.id.equals('KS'))).write(const CachedMaterialsCompanion(
        name: Value('KINGFISHER STRONG'), category: Value('Beer'), liquorType: Value('Strong'), packing: Value('650 ML')));
    final container = ProviderContainer(overrides: [appDatabaseProvider.overrideWithValue(env.db)]);
    addTearDown(container.dispose);
    final sub = container.listen(brandwiseReportProvider, (_, __) {});
    addTearDown(sub.close);

    final before = await container.read(brandwiseReportProvider.future);
    expect(before.categories.expand((c) => c.items), isEmpty);

    await env.purchases.createPurchase(const CreatePurchaseRequest(
      supplierId: 'SUP-1', billNo: 'INV-1', payMode: 'Credit', discount: 0, vat: 0, stamp: 0,
      tcs: 0, loadingFreight: 0, netAmount: 0, totalAmount: 0,
      lineItems: [
        CreatePurchaseLineItemRequest(materialId: 'KS', batchNo: 'B', qty: 12, rate: 100, disPercent: 0,
            disAmount: 0, taxPercent: 0, taxAmount: 0, amount: 1200),
      ],
    ));
    // Same date, no refresh → still the cached report (the bug).
    expect((await container.read(brandwiseReportProvider.future)).categories.expand((c) => c.items), isEmpty);

    refreshStockReports(container.invalidate);
    final after = await container.read(brandwiseReportProvider.future);
    final strong = after.categories.firstWhere((c) => c.name == 'FERMENTED BEER').items.single;
    expect(strong.purchase.beer650, 12);
  });

  test('VAT % on goods, TCS % on goods + VAT, other charges flat', () {
    const form = PurchaseFormState(
        discount: 100, vatPercent: 10, tcsPercent: 1, otherCharges: 50, loadingFreight: 20);
    // goods = 1100 − 100 = 1000 → VAT 100 → TCS 1% of 1100 = 11.
    expect(form.vatAmount(1100), 100);
    expect(form.tcsAmount(1100), 11);
    expect(form.extraCharges(1100), 100 + 11 + 50 + 20 - 100);
    // Percent applied to a non-round base rounds to paise.
    expect(const PurchaseFormState(vatPercent: 12.5).vatAmount(333.33), 41.67);
  });

  group('import templates', () {
    test('each template re-imports with its own headers and nothing else', () async {
      final env = await TestEnv.create(fileBacked: false);
      addTearDown(env.dispose);
      final container = ProviderContainer(overrides: [appDatabaseProvider.overrideWithValue(env.db)]);
      addTearDown(container.dispose);
      final importer = container.read(masterImportServiceProvider);

      for (final target in MasterImportTarget.values) {
        final bytes = MasterTemplateService().build(target, categories: ['Strong Beer', 'Mild Beer']);
        final file = XFile.fromData(Uint8List.fromList(bytes), name: 'template.xlsx');
        final rows = await importer.readRows(file);
        expect(rows.first, MasterTemplateService.headers[target], reason: '$target header row');
        expect(rows.length, 1, reason: '$target template must not carry sample data');
      }
    });

    test('filled materials template imports; missing category is rejected', () async {
      final env = await TestEnv.create(fileBacked: false);
      addTearDown(env.dispose);
      final container = ProviderContainer(overrides: [appDatabaseProvider.overrideWithValue(env.db)]);
      addTearDown(container.dispose);

      final csv = [
        MasterTemplateService.headers[MasterImportTarget.materials]!.join(','),
        'KS-650,,KINGFISHER STRONG,Beer,Strong,650 ML,United Breweries,,190,,0,',
        'KM-650,,KINGFISHER PREMIUM,,,650 ML,United Breweries,,170,,0,',
      ].join('\n');
      final summary = await container.read(masterImportServiceProvider).importFile(
            MasterImportTarget.materials,
            XFile.fromData(Uint8List.fromList(csv.codeUnits), name: 'materials.csv', path: 'materials.csv'),
          );
      expect(summary.imported, 1);
      expect(summary.failed, 1);
      expect(summary.errors.single, contains('Category is required'));
    });
  });
}
