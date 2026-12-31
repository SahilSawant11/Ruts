import 'package:drift/drift.dart' show OrderingTerm;
import 'package:excel_community/excel_community.dart';
import 'package:flutter/material.dart' show EditableText, ValueKey;
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_app/core/clock.dart';
import 'package:pos_app/features/masters/data/masters_providers.dart';
import 'package:pos_app/features/masters/data/models/save_license_holder_request.dart';
import 'package:pos_app/features/masters/data/models/save_material_request.dart';
import 'package:pos_app/features/purchase/data/models/create_purchase_request.dart';
import 'package:pos_app/features/purchase/data/purchase_providers.dart';
import 'package:pos_app/features/reports/data/brandwise_report_provider.dart';
import 'package:pos_app/features/reports/data/table_reports.dart';
import 'package:pos_app/features/sales/presentation/cart_controller.dart';

import '../support/driver.dart';
import 'stage_b_purchase.dart' show stockOf;
import 'stage_c_sales.dart' show saveSale, scan, lastMessage, lastScan;
import 'stage_e_reports.dart' show generateBrandwise, exportExcel, savedFile;

/// --dart-define=E2E_SHOTS=true saves a picture of every new screen.
const _shots = bool.fromEnvironment('E2E_SHOTS');
Future<void> _shot(Driver d, String name) async {
  if (_shots) await d.snapshot(name);
}

/// Client points of 28 Dec 2026: discounts, stock places, breakage,
/// payments, daily cash, supplier ledger, the new reports, permit expiry and
/// reset. Brings its own items, so it can also run alone: E2E_STAGES=K.
Future<void> stageK(Driver d) async {
  final masters = d.c.read(mastersRepositoryProvider);
  await d.t.runAsync(() async {
    for (final (id, name, type) in [('KX1', 'KX LAGER', 'Mild'), ('KX2', 'KX DARK', 'Strong')]) {
      await masters.createMaterial(SaveMaterialRequest(
          id: id, barcode: 'BC$id', name: name, manufacturer: 'UB Group', category: 'Beer', liquorType: type,
          packing: '650 ML', saleRate: 100, taxPercent: 0));
    }
    final supplier = (await masters.getSuppliers()).first.id;
    await d.c.read(purchaseRepositoryProvider).createPurchase(CreatePurchaseRequest(
          supplierId: supplier, billNo: 'KX-INV', payMode: 'Credit', tpNo: 'KX-TP', discount: 0, vat: 120, stamp: 0,
          tcs: 0, loadingFreight: 0, netAmount: 2520, totalAmount: 2520,
          lineItems: [
            for (final id in ['KX1', 'KX2'])
              CreatePurchaseLineItemRequest(
                  materialId: id, batchNo: 'B', qty: 20, rate: 60, disPercent: 0, disAmount: 0, taxPercent: 0,
                  taxAmount: 0, amount: 1200),
          ],
        ));
  });
  refreshAll(d);

  await d.step('k1', 'Discount on the bill (₹) and on one item (%)', () async {
    await d.go('/sales');
    await scan(d, 'BCKX1', qty: 2);
    if (lastScan != 'added') return lastScan;
    await scan(d, 'BCKX2');
    await d.t.tap(find.byTooltip('Change discount').last);
    await d.idle();
    await d.tapText('Amount ₹');
    await d.type('Discount ₹', '50');
    await _shot(d, 'k1_discount_dialog');
    await d.tapText('Apply');
    var cart = d.c.read(cartControllerProvider);
    if (cart.totalDiscount != 50) return 'Bill discount is ${cart.totalDiscount}, expected 50.';
    await _shot(d, 'k1_sales');
    await d.t.tap(find.byTooltip('Change discount').first);
    await d.idle();
    await d.type('Discount %', '10');
    await d.tapText('Apply');
    cart = d.c.read(cartControllerProvider);
    if (cart.items.first.discountAmount != 20) return 'Item discount is ${cart.items.first.discountAmount}, expected 20.';
    final bill = await saveSale(d);
    if (bill == null) return 'Not saved: $lastMessage';
    return bill.totalAmount == cart.totalAmount ? null : 'Bill ${bill.totalAmount} vs screen ${cart.totalAmount}.';
  });

  await d.step('k2', 'Stock places: set up, move and count', () async {
    await d.go('/stock-places');
    await d.until(() => d.shows('Set up places'));
    await d.tapText('Set up places');
    await _shot(d, 'k2_setup');
    await d.tapText('Save');
    await d.until(() => d.shows('Move bottles'));
    await d.tapText('Move bottles');
    await d.type('Item *', 'KX LAGER');
    await d.tapText('KX LAGER · 650 ML', last: true);
    await d.type('Bottles *', '6');
    await _shot(d, 'k2_move');
    await d.tapText('Move');
    await d.wait(const Duration(milliseconds: 600));
    final repo = await d.t.runAsync(() => d.db.select(d.db.placeStocks).get());
    final kx = repo!.where((p) => p.materialId == 'KX1').map((p) => p.qty).toSet();
    if (!kx.containsAll({6, 12})) return 'KX1 is split $kx, expected 6 and 12.';
    await _shot(d, 'k2_places');
    // The 3D shop: clicking the counter opens it.
    await d.t.tap(find.byKey(const ValueKey('place-Counter')));
    await d.idle();
    await _shot(d, 'k2_shop');
    if (!d.shows('Sales take bottles from here first.')) return 'Clicking the counter in 3D did not open it.';
    await d.tapText('Check Shelves');
    await d.search('Search item or size', 'KX LAGER');
    // Counter box: one bottle short. Boxes left empty match.
    await d.t.enterText(find.byType(EditableText).at(1), '5');
    await d.idle();
    await _shot(d, 'k2_count');
    await d.tapText('Save check');
    await d.until(() => d.showsContaining('missing'));
    await _shot(d, 'k2_difference');
    final ok = d.showsContaining('1 missing');
    await d.tapText('OK');
    return ok && await stockOf(d, 'KX1') == 18 ? null : 'Shortage not shown, or the check changed stock.';
  });

  await d.step('k9', 'Inventory leads to the 3D shop: click an item for its details', () async {
    await d.go('/inventory');
    await _shot(d, 'k9_table');
    await d.tapText('See in shop');
    await d.until(() => d.shows('My Shop'));
    await d.t.tap(find.byKey(const ValueKey('place-Rack')));
    await d.idle();
    await d.search('Search item or size', 'KX LAGER');
    final item = find.byKey(const ValueKey('item-KX1'));
    if (item.evaluate().isEmpty) return 'KX LAGER is not in the rack.';
    await d.t.tap(item);
    await d.idle();
    await _shot(d, 'k9_shop');
    return d.shows('18 bottles') && d.shows('Low-stock level')
        ? null
        : 'The details card did not show 18 bottles.';
  });

  await d.step('k3', 'Breakage leaves stock and is its own register column', () async {
    await d.go('/accounts');
    await d.tapText('Breakage', last: true);
    await d.type('Item *', 'KX DARK');
    await d.tapText('KX DARK · 650 ML', last: true);
    await d.type('Bottles *', '2');
    await d.type('Note', 'fell while loading');
    await d.tapText('Save breakage');
    await d.wait(const Duration(milliseconds: 600));
    await _shot(d, 'k3_breakage');
    if (await stockOf(d, 'KX2') != 17) return 'KX2 stock ${await stockOf(d, 'KX2')}, expected 17. ${d.snacks()}';
    await d.clearSnacks();
    await generateBrandwise(d);
    await _shot(d, 'k3_brandwise');
    final r = await d.t.runAsync(() => d.c.read(brandwiseReportProvider.future));
    if (!r!.hasBreakage || !d.shows('BREAKAGE')) return 'No BREAKAGE columns.';
    final row = r.categories.firstWhere((c) => c.name == 'FERMENTED BEER').items.firstWhere((i) => i.brandName == 'KX DARK');
    return (row.sale.beer650, row.breakage.beer650, row.closingBalance.beer650) == (1, 2, 17)
        ? null
        : 'Sale ${row.sale.beer650}, broken ${row.breakage.beer650}, closing ${row.closingBalance.beer650}.';
  });

  await d.step('k4', 'Payments and closing the cash day', () async {
    await d.go('/accounts');
    await d.tapText('Payments');
    await d.type('Paid to', 'Tea stall');
    await d.type('Amount *', '40');
    await d.tapText('Save payment');
    await d.wait(const Duration(milliseconds: 600));
    await d.clearSnacks();
    await d.pick('Type', 'Supplier payment');
    await d.pick('Supplier *', 'Magnum Traders');
    await d.type('Amount *', '1000');
    await d.pick('Paid by', 'Bank');
    await d.tapText('Save payment');
    await d.wait(const Duration(milliseconds: 600));
    await _shot(d, 'k4_payments');
    final paid = (await d.t.runAsync(() => (d.db.select(d.db.moneyPayments)
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)])).get()))!;
    if (paid.length != 2 || paid.last.supplierId == null) return 'Payments saved: ${paid.length}. ${d.snacks()}';
    await d.clearSnacks();
    await d.tapText('Daily Cash');
    await _shot(d, 'k4_cash_open');
    if (!d.shows('Opening cash: not set yet')) return 'Did not ask for the first opening cash.';
    for (final (note, n) in [(100, '2'), (20, '1')]) {
      await d.t.enterText(find.byKey(ValueKey('note-$note')), n);
      await d.idle(150);
    }
    if (d.textOf(d.field('Cash counted *')) != '220') return 'Notes add up to ${d.textOf(d.field('Cash counted *'))}, not 220.';
    await _shot(d, 'k4_cash_notes');
    await d.tapText('Close day');
    await d.wait(const Duration(milliseconds: 600));
    await _shot(d, 'k4_cash_closed');
    if (!d.shows('Day closed')) return 'Day did not close: ${d.snacks()}';
    await d.clearSnacks();
    await d.tapText('Reopen');
    await d.wait(const Duration(milliseconds: 600));
    return d.shows('Close the day') ? null : 'Day did not reopen.';
  });

  await d.step('k5', 'Supplier ledger', () async {
    await d.go('/accounts');
    await d.tapText('Supplier Ledger');
    await d.wait(const Duration(milliseconds: 600));
    await _shot(d, 'k5_ledger');
    return d.showsContaining('KX-INV') && d.showsContaining('Payment by Bank') ? null : 'Purchase or payment missing.';
  });

  await d.step('k6', 'Every table report opens and exports', () async {
    await d.go('/reports');
    for (final k in TableReportKind.values) {
      await d.tapText(k.label, last: true);
      await d.wait(const Duration(milliseconds: 400));
      await _shot(d, 'k6_${k.name}');
      if (d.showsContaining('Could not load')) return '${k.label} did not load.';
      final snack = await exportExcel(d);
      final f = savedFile(snack);
      if (f == null || !f.existsSync()) return '${k.label}: no file, "$snack".';
      final sheet = Excel.decodeBytes(f.readAsBytesSync()).tables.values.first;
      f.deleteSync();
      if (sheet.maxRows < 1) return '${k.label}: empty sheet.';
      await d.clearSnacks();
    }
    await d.tapText('SCM Daily Sale', last: true);
    return null;
  });

  await d.step('k7', 'Permit expiry date is saved and shown', () async {
    final y = AppClock.now().subtract(const Duration(days: 2));
    await d.t.runAsync(() => masters.createLicenseHolder(SaveLicenseHolderRequest(
        permitNo: 'KX-OLD', name: 'KX EXPIRED', expiryDate: '${y.day}/${y.month}/${y.year}')));
    d.c.invalidate(licenseHoldersListProvider);
    await d.go('/license-holder');
    await d.search('Search by permit no', 'KX');
    await d.wait(const Duration(milliseconds: 400));
    await d.tapText('KX EXPIRED');
    await _shot(d, 'k7_permit');
    if (!d.shows('Expired')) return 'Not shown as Expired.';
    final box = d.textOf(d.field('Expiry Date'));
    await d.search('Search by permit no', '');
    return box.isEmpty ? 'Expiry Date box is empty.' : null;
  });

  await d.step('k8', 'Reset needs the word RESET and the right password', () async {
    await d.go('/settings');
    await d.tapText('Backup & restore');
    await d.tapText('Reset Caskly…');
    await d.tapText('Back up and reset');
    if (!d.showsContaining('Choose what to clear')) return 'Did not ask what to clear.';
    await d.tapText('Clear everything, including materials');
    await d.tapText('Back up and reset');
    if (!d.showsContaining('Type RESET to confirm')) return 'Did not ask for RESET.';
    await d.type('Type RESET', 'RESET');
    await d.type('Your password', 'wrong');
    await d.tapText('Back up and reset');
    await d.wait(const Duration(milliseconds: 1500));
    await _shot(d, 'k8_reset');
    final refused = d.showsContaining('password is incorrect');
    await d.tapText('Cancel');
    final bills = await d.t.runAsync(() => d.db.select(d.db.cachedSalesBills).get());
    return refused && bills!.isNotEmpty ? null : 'Wrong password was not refused.';
  });
}

void refreshAll(Driver d) {
  d.c.invalidate(materialsListProvider);
  d.c.invalidate(suppliersListProvider);
}
