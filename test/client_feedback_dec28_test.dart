// Client meeting 28 Dec 2026: bill discounts, Mild/Fermented only, permit
// expiry, stock places, breakage, payments, daily cash, supplier ledger,
// profit/loss, VAT and reset.
import 'package:drift/drift.dart' show Value, Variable;
import 'package:excel_community/excel_community.dart' show Excel;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_app/core/auth/auth_repository.dart';
import 'package:pos_app/core/local/app_database.dart';
import 'package:pos_app/core/local/backup_service.dart';
import 'package:pos_app/core/local/db_paths.dart';
import 'package:pos_app/core/local/reset_service.dart';
import 'package:pos_app/core/network/api_exception.dart';
import 'package:pos_app/features/accounts/data/accounts_repository.dart';
import 'package:pos_app/features/accounts/data/cash_sheet_exporter.dart';
import 'package:pos_app/features/inventory/data/stock_places_repository.dart';
import 'package:pos_app/features/masters/data/masters_providers.dart';
import 'package:pos_app/features/masters/data/models/license_holder_dto.dart';
import 'package:pos_app/features/masters/data/models/save_license_holder_request.dart';
import 'package:pos_app/features/onboarding/data/opening_stock_service.dart';
import 'package:pos_app/features/purchase/data/models/create_purchase_request.dart';
import 'package:pos_app/features/reports/data/brandwise_excel_exporter.dart';
import 'package:pos_app/features/reports/data/brandwise_report_provider.dart';
import 'package:pos_app/features/reports/data/counter_brandwise_excel_exporter.dart';
import 'package:pos_app/features/reports/data/counter_brandwise_report_provider.dart';
import 'package:pos_app/features/reports/data/stock_as_of.dart';
import 'package:pos_app/features/reports/data/table_reports.dart';
import 'package:pos_app/features/sales/data/models/material_dto.dart';
import 'package:pos_app/features/sales/presentation/cart_controller.dart';

import 'support/test_env.dart';

void main() {
  late TestEnv env;
  late AccountsRepository accounts;
  final today = dayOf(DateTime.now());
  DateTime daysAgo(int n) => DateTime(today.year, today.month, today.day - n);

  setUp(() async {
    env = await TestEnv.create();
    accounts = AccountsRepository(env.db);
  });
  tearDown(() => env.dispose());

  Future<void> supplier(String id, {double opening = 0, String type = 'Credit'}) =>
      env.db.into(env.db.cachedSuppliers).insert(CachedSuppliersCompanion.insert(
          id: id, name: 'Supplier $id', openingBalance: Value(opening), balanceType: Value(type)));

  Future<String> buy(Map<String, int> qty,
      {double rate = 60, String mode = 'Credit', double vat = 0, String supplierId = 'S1', String no = 'INV-1'}) async {
    final goods = qty.values.fold<int>(0, (s, q) => s + q) * rate;
    final p = await env.purchases.createPurchase(CreatePurchaseRequest(
      supplierId: supplierId, billNo: no, payMode: mode, discount: 0, vat: vat, stamp: 0, tcs: 0, loadingFreight: 0,
      netAmount: goods + vat, totalAmount: goods + vat,
      lineItems: [
        for (final e in qty.entries)
          CreatePurchaseLineItemRequest(
              materialId: e.key, batchNo: 'B', qty: e.value, rate: rate, disPercent: 0, disAmount: 0,
              taxPercent: 0, taxAmount: 0, amount: e.value * rate),
      ],
    ));
    return p.id;
  }

  Future<void> moveBill(String id, DateTime day) => env.db.customStatement(
      'UPDATE cached_sales_bills SET bill_date = ? WHERE id = ?',
      [day.add(const Duration(hours: 12)).millisecondsSinceEpoch ~/ 1000, id]);

  group('discount', () {
    MaterialDto m(String id, double rate, {double disc = 0}) => MaterialDto(
        id: id, barcode: id, name: id, category: 'Beer', manufacturer: 'M', packing: '650 ML', saleRate: rate,
        taxPercent: 0, stockQty: 50, discountPercent: disc);
    late CartController cart;
    setUp(() async {
      final all = {for (final x in [m('A', 33.33), m('B', 190), m('C', 77.77, disc: 5)]) x.id: x};
      cart = CartController((code) => all[code]);
      for (final id in ['A', 'B', 'C']) {
        await cart.addByBarcode(id);
      }
    });

    test('a rupee discount is shared to the exact paisa, and follows the bill as it changes', () {
      expect(cart.setBillDiscount(const BillDiscount(value: 50, isPercent: false)), isNull);
      expect(cart.state.totalDiscount, 50);
      expect(cart.state.totalAmount, closeTo(cart.state.grossValue - 50, 0.001));
      cart.updateQty(1, 3);
      expect(cart.state.totalDiscount, 50, reason: 'still ₹50 after the quantity changed');
      cart.removeAt(0);
      expect(cart.state.totalDiscount, 50);
    });

    test('every rupee amount up to the bill comes out exact', () {
      for (var v = 1.0; v < cart.state.grossValue; v += 7.31) {
        final want = (v * 100).roundToDouble() / 100;
        cart.setBillDiscount(BillDiscount(value: want, isPercent: false));
        expect(cart.state.totalDiscount, closeTo(want, 0.001));
      }
    });

    test('percent on the bill; editing one line ends it; clearing restores usual discounts', () {
      cart.setBillDiscount(const BillDiscount(value: 10, isPercent: true));
      expect(cart.state.items.map((i) => i.discountPercent), [10, 10, 10]);
      cart.updateLineItem(0, discountPercent: 25);
      expect(cart.state.billDiscount, isNull);
      expect(cart.state.items.map((i) => i.discountPercent), [25, 10, 10]);
      cart.setBillDiscount(null);
      expect(cart.state.items.map((i) => i.discountPercent), [0, 0, 5]);
    });

    test('a bill discount never carries over to the next customer', () async {
      cart.setBillDiscount(const BillDiscount(value: 50, isPercent: false));
      for (var i = 0; i < 3; i++) {
        cart.removeAt(0);
      }
      await cart.addByBarcode('B');
      expect(cart.state.totalDiscount, 0);
      cart.setBillDiscount(const BillDiscount(value: 50, isPercent: false));
      cart.clear();
      await cart.addByBarcode('B');
      expect(cart.state.totalDiscount, 0);
    });

    test('impossible discounts are refused', () {
      expect(cart.setBillDiscount(const BillDiscount(value: 101, isPercent: true)), isNotNull);
      expect(cart.setBillDiscount(const BillDiscount(value: 1e6, isPercent: false)), isNotNull);
      expect(cart.setBillDiscount(const BillDiscount(value: -1, isPercent: false)), isNotNull);
      expect(cart.setBillDiscount(const BillDiscount(value: double.nan, isPercent: true)), isNotNull);
      expect(cart.state.billDiscount, isNull);
    });
  });

  group('permit expiry', () {
    test('reads dates the way people type them', () {
      final d = DateTime(2030, 3, 24);
      for (final t in ['24-Mar-2030', '24/03/2030', '24.3.30', '2030-03-24', '24 March 2030', '2030-03-24T00:00:00']) {
        expect(parsePermitDate(t), d, reason: t);
      }
      for (final t in [null, '', 'soon', '31-Feb-2030', '24-Mar', '1/13/2030']) {
        expect(parsePermitDate(t), isNull, reason: '$t');
      }
      expect(formatPermitDate(d), '24-Mar-2030');
    });

    test('is saved, blocks bad dates, and takes expired permits off new bills', () async {
      SaveLicenseHolderRequest h(String no, String? expiry) =>
          SaveLicenseHolderRequest(permitNo: no, name: 'H $no', expiryDate: expiry);
      final repo = env.masters;
      await repo.createLicenseHolder(h('P1', formatPermitDate(daysAgo(1))));
      await repo.createLicenseHolder(h('P2', formatPermitDate(today)));
      await repo.createLicenseHolder(h('P3', null));
      await expectLater(repo.createLicenseHolder(h('P4', 'soon')), throwsA(isA<ApiException>()));
      expect((await repo.getLicenseHolders()).firstWhere((x) => x.permitNo == 'P2').expiryDate, formatPermitDate(today));
      expect((await repo.getRotationLicenseHolders()).map((x) => x.permitNo).toSet(), {'P2', 'P3'},
          reason: 'good through its last day');
    });
  });

  group('stock places', () {
    late StockPlacesRepository places;
    late List<String> ids; // Counter, Fridge, Rack
    setUp(() async {
      places = StockPlacesRepository(env.db);
      await env.addMaterial('A', stock: 30);
      await supplier('S1');
      await places.savePlaces([for (final n in StockPlacesRepository.suggestedNames) (id: null, name: n)]);
      ids = [for (final p in await places.places()) p.id];
    });
    Future<List<int>> split() async {
      final r = (await places.stock(includeEmpty: true)).firstWhere((x) => x.materialId == 'A');
      expect(ids.fold<int>(0, (s, p) => s + r.at(p)), r.onHand, reason: 'places add up to stock');
      return [for (final p in ids) r.at(p)];
    }

    test('sales empty the counter first; deliveries go to the rack; returns come back to the counter', () async {
      expect(await split(), [0, 0, 30]);
      await places.move(materialId: 'A', fromPlaceId: ids[2], toPlaceId: ids[0], qty: 4);
      await places.move(materialId: 'A', fromPlaceId: ids[2], toPlaceId: ids[1], qty: 5);
      expect(await split(), [4, 5, 21]);
      final bill = await env.sales.createSale(TestEnv.sale({'A': 6}));
      expect(await split(), [0, 3, 21]);
      await buy({'A': 12});
      expect(await split(), [0, 3, 33]);
      await env.sales.returnSalesBill(bill.id);
      expect(await split(), [6, 3, 33]);
      await accounts.addBreakage(materialId: 'A', qty: 1);
      expect(await split(), [5, 3, 33]);
      await expectLater(places.move(materialId: 'A', fromPlaceId: ids[0], toPlaceId: ids[1], qty: 9),
          throwsA(isA<ApiException>()));
      expect(await env.stockOf('A'), 41);
    });

    test('a count moves bottles between places but never changes stock', () async {
      expect(await places.saveCount({'A': {ids[0]: 10, ids[1]: 5, ids[2]: 15}}), isEmpty);
      expect(await split(), [10, 5, 15]);
      final d = await places.saveCount({'A': {ids[0]: 8}});
      expect(d.single.difference, -2);
      expect(await split(), [10, 5, 15]);
      expect(await env.stockOf('A'), 30);
      expect((await places.lastCount())!.at, isNotNull);
    });

    test('removing a place keeps its bottles', () async {
      await places.move(materialId: 'A', fromPlaceId: ids[2], toPlaceId: ids[1], qty: 7);
      await places.savePlaces([(id: ids[0], name: 'Counter'), (id: ids[2], name: 'Store')]);
      ids = [ids[0], ids[2]];
      expect(await split(), [0, 30]);
      await expectLater(
          places.savePlaces([(id: null, name: 'A'), (id: null, name: 'a ')]), throwsA(isA<ApiException>()));
    });
  });

  group('breakage', () {
    setUp(() async {
      await env.addMaterial('A', stock: 20);
      await supplier('S1');
    });

    test('leaves stock, shows in both registers as Breakage, never as Sale', () async {
      final c = ProviderContainer(overrides: [appDatabaseProvider.overrideWithValue(env.db)]);
      addTearDown(c.dispose);
      await env.sales.createSale(TestEnv.sale({'A': 3}));
      expect((await c.read(brandwiseReportProvider.future)).hasBreakage, isFalse);
      expect(BrandwiseExcelExporter().buildWorkbook(await c.read(brandwiseReportProvider.future)),
          isNot(contains('BREAKAGE')));
      await accounts.addBreakage(materialId: 'A', qty: 2, note: 'fell');
      expect(await env.stockOf('A'), 15);

      final r = await c.refresh(brandwiseReportProvider.future);
      final cr = await c.read(counterBrandwiseReportProvider.future);
      final t = r.categories.firstWhere((x) => x.name == 'WINE').subtotal;
      final ct = cr.categories.firstWhere((x) => x.name == 'WINE').subtotal;
      for (final s in [
        (t.openingBalance.total, t.purchase.total, t.sale.total, t.breakage.total, t.closingBalance.total),
        (ct.openingBalance.total, ct.purchase.total, ct.sale.total, ct.breakage.total, ct.closingBalance.total),
      ]) {
        expect(s, (20, 0, 3, 2, 15));
      }
      // Every sheet row spans the same number of columns.
      for (final xml in [BrandwiseExcelExporter().buildWorkbook(r), CounterBrandwiseExcelExporter().buildWorkbook(cr)]) {
        expect(xml, contains('BREAKAGE'));
        final spans = [
          for (final row in RegExp(r'<Row.*?</Row>', dotAll: true).allMatches(xml))
            RegExp(r'<Cell([^>]*)>').allMatches(row[0]!).fold<int>(
                0, (s, m) => s + 1 + int.parse(RegExp(r'MergeAcross="(\d+)"').firstMatch(m[1]!)?[1] ?? '0')),
        ];
        final widest = spans.reduce((a, b) => a > b ? a : b);
        expect(spans.where((s) => s == widest).length, greaterThan(2), reason: '$spans');
      }
    });

    test('yesterday\'s closing is unchanged by today\'s breakage; undo works the same day only', () async {
      final before = await closingStockAsOf(env.db, today);
      await accounts.addBreakage(materialId: 'A', qty: 5);
      expect(await closingStockAsOf(env.db, today), before);
      final e = (await accounts.breakages(today, today)).single;
      await accounts.deleteBreakage(e.id);
      expect(await env.stockOf('A'), 20);
      await accounts.addBreakage(materialId: 'A', qty: 1);
      await env.db.customStatement('UPDATE breakage_entries SET broken_at = broken_at - 86400');
      final old = (await accounts.breakages(daysAgo(1), daysAgo(1))).single;
      await expectLater(accounts.deleteBreakage(old.id), throwsA(isA<ApiException>()));
    });

    test('more than the stock is refused and nothing changes', () async {
      await expectLater(accounts.addBreakage(materialId: 'A', qty: 21), throwsA(isA<ApiException>()));
      await expectLater(accounts.addBreakage(materialId: 'A', qty: 0), throwsA(isA<ApiException>()));
      expect(await env.stockOf('A'), 20);
      expect(await accounts.breakages(today, today), isEmpty);
    });
  });

  group('cash day', () {
    setUp(() async {
      await env.addMaterial('A', stock: 100);
      await supplier('S1');
    });

    test('expected cash counts only cash, and discounts are reported', () async {
      expect((await accounts.cashDay(today)).openingIsKnown, isFalse, reason: 'nobody entered one yet');
      await accounts.setOpeningCash(today, 1000);
      expect((await accounts.cashDay(today)).openingIsKnown, isTrue);
      await env.sales.createSale(TestEnv.sale({'A': 5})); // 500 cash
      await env.sales.createSale(TestEnv.sale({'A': 2}, payMode: 'UPI'));
      final ret = await env.sales.createSale(TestEnv.sale({'A': 1}));
      await env.sales.returnSalesBill(ret.id); // +100 −100
      await buy({'A': 2}, mode: 'Cash'); // −120
      await buy({'A': 2}, no: 'INV-2'); // on credit
      await accounts.addPayment(kind: PaymentKind.expense, amount: 80, payMode: 'Cash', on: today, paidTo: 'Tea');
      await accounts.addPayment(kind: PaymentKind.wages, amount: 300, payMode: 'UPI', on: today, paidTo: 'Ramesh');
      final r = await accounts.cashDay(today);
      expect((r.flow.cashSales, r.flow.cashRefunds, r.flow.cashPurchases, r.flow.cashPayments), (600, 100, 120, 80));
      expect(r.expectedCash, 1300);
      expect(r.salesByMode, {'Cash': 600, 'UPI': 200});
    });

    test('closing fixes the day, the next day opens with the counted cash', () async {
      final y = await env.sales.createSale(TestEnv.sale({'A': 4}));
      await moveBill(y.id, daysAgo(2));
      await accounts.closeCashDay(daysAgo(2), 390, by: 'Owner');
      final closed = await accounts.cashDay(daysAgo(2));
      expect((closed.expectedCash, closed.difference), (400, -10));
      // Nobody closed yesterday; its cash still carries over.
      final m = await env.sales.createSale(TestEnv.sale({'A': 1}));
      await moveBill(m.id, daysAgo(1));
      expect((await accounts.cashDay(today)).openingCash, 490);
      expect((await accounts.cashDay(today)).openingIsKnown, isTrue, reason: 'carried over');
      await expectLater(
          accounts.addPayment(kind: PaymentKind.other, amount: 5, payMode: 'Cash', on: daysAgo(2), paidTo: 'x'),
          throwsA(isA<ApiException>()));
      await accounts.reopenCashDay(daysAgo(2));
      await accounts.addPayment(kind: PaymentKind.other, amount: 5, payMode: 'Cash', on: daysAgo(2), paidTo: 'x');
      expect((await accounts.cashDay(daysAgo(2))).expectedCash, 395);
    });

    test("the client's own sheet: 28,500 in notes + 55,000 sales − 5,500 expenses = 78,000 in hand", () async {
      const notes = {500: 10, 50: 50, 100: 20, 5: 1000, 10: 1000, 20: 200};
      expect(notesTotal(notes), 28500);
      await accounts.setOpeningCash(today, notesTotal(notes), notes: notes);
      for (final (mode, amount) in [('Cash', 15000.0), ('UPI', 35000.0), ('Card', 5000.0)]) {
        await env.sales.createSale(TestEnv.sale({'A': 1}, rate: amount, payMode: mode));
      }
      await accounts.addPayment(kind: PaymentKind.expense, amount: 5500, payMode: 'Cash', on: today, paidTo: 'Shop');
      var r = await accounts.cashDay(today);
      expect((r.totalSales, r.expectedCash, r.inHand), (55000, 38000, 78000));
      expect(r.openingNotes, notes);

      await accounts.closeCashDay(today, 37500, notes: {500: 75});
      r = await accounts.cashDay(today);
      expect((r.difference, r.inHand), (-500, 77500));
      expect(r.countedNotes, {500: 75});
      expect(r.openingNotes, notes);
      final rows = const CashSheetExporter().rows(r, await accounts.payments(today, today));
      expect(rows.every((x) => x.length == CashSheetExporter.headers.length), isTrue);
      expect(rows.first.take(3), [500, 75, 37500.0]);
      expect(rows.map((x) => x.sublist(10)), anyElement(equals(['IN HAND', 77500.0])));
      await accounts.reopenCashDay(today);
      expect((await accounts.cashDay(today)).countedNotes, isEmpty);
    });

    test('bad payments are refused', () async {
      for (final f in [
        () => accounts.addPayment(kind: PaymentKind.expense, amount: 0, payMode: 'Cash', on: today, paidTo: 'x'),
        () => accounts.addPayment(kind: PaymentKind.expense, amount: 5, payMode: 'Cash', on: today),
        () => accounts.addPayment(kind: PaymentKind.supplier, amount: 5, payMode: 'Cash', on: today, supplierId: 'NO'),
        () => accounts.addPayment(
            kind: PaymentKind.other, amount: 5, payMode: 'Cash', on: today.add(const Duration(days: 2)), paidTo: 'x'),
      ]) {
        await expectLater(f(), throwsA(isA<ApiException>()));
      }
      expect(await accounts.payments(daysAgo(5), today), isEmpty);
    });
  });

  group('supplier ledger', () {
    test('credit purchases are owed, cash ones are settled, returns and payments come off', () async {
      await env.addMaterial('A', stock: 0);
      await supplier('S1', opening: 500);
      await supplier('S2', opening: 200, type: 'Debit');
      final p = await buy({'A': 10}, vat: 60); // 660
      await buy({'A': 5}, mode: 'Cash', no: 'INV-2'); // 300 settled
      await accounts.addPayment(
          kind: PaymentKind.supplier, amount: 400, payMode: 'Bank', on: today, supplierId: 'S1');
      var b = {for (final x in await accounts.supplierBalances()) x.supplierId: x};
      expect(b['S1']!.balance, 760);
      expect(b['S2']!.balance, -200);
      await env.purchases.returnPurchaseBill(p);
      b = {for (final x in await accounts.supplierBalances()) x.supplierId: x};
      expect(b['S1']!.balance, 100, reason: 'the whole bill went back, VAT included');
      final ledger = await accounts.supplierLedger('S1', today, today);
      expect(ledger.first.balance, 500);
      expect(ledger.last.balance, 100);
      expect(ledger.length, 5);
      final later = await accounts.supplierLedger('S1', nextDay(today), nextDay(today));
      expect(later.single.balance, 100, reason: 'brought forward');
      expect((await accounts.supplierLedger('S1', daysAgo(9), daysAgo(8))).single.balance, 500);
    });
  });

  group('table reports', () {
    test('profit = sales − cost − breakage − expenses, and says when a cost is missing', () async {
      await supplier('S1');
      await env.addMaterial('A', stock: 0);
      await env.addMaterial('X', stock: 10);
      await buy({'A': 10}, vat: 60); // landed 66 a bottle
      await env.sales.createSale(TestEnv.sale({'A': 3}));
      await accounts.addBreakage(materialId: 'A', qty: 1);
      await accounts.addPayment(kind: PaymentKind.expense, amount: 20, payMode: 'Cash', on: today, paidTo: 'Tea');
      await accounts.addPayment(
          kind: PaymentKind.supplier, amount: 500, payMode: 'Cash', on: today, supplierId: 'S1');
      final b = TableReportBuilder(env.db);
      var r = await b.build(TableReportKind.profitLoss, daysAgo(3), today);
      expect(r.rows.single, [reportDate(today), 300.0, 0.0, 198.0, 102.0, 66.0, 20.0, 16.0]);
      expect(r.note, isNot(contains('overstated')));
      final x = await env.sales.createSale(TestEnv.sale({'X': 1}));
      r = await b.build(TableReportKind.profitLoss, today, today);
      expect(r.note, contains('overstated'));
      await env.sales.returnSalesBill(x.id);
      r = await b.build(TableReportKind.profitLoss, today, today);
      expect(r.rows.single.last, 16.0, reason: 'sold and returned the same day cancels out');
    });

    test('VAT leaves out fully returned bills; every report builds and exports', () async {
      await supplier('S1');
      await env.addMaterial('A', stock: 0);
      await buy({'A': 10}, vat: 60);
      final gone = await buy({'A': 5}, vat: 30, no: 'INV-2');
      await env.purchases.returnPurchaseBill(gone);
      final s = await env.sales.createSale(TestEnv.sale({'A': 2}));
      await env.sales.returnSalesBill(s.id);
      await accounts.addBreakage(materialId: 'A', qty: 1);
      await accounts.addPayment(kind: PaymentKind.wages, amount: 10, payMode: 'Cash', on: today, paidTo: 'R');
      final b = TableReportBuilder(env.db);
      final vat = await b.build(TableReportKind.vat, today, today);
      expect(vat.rows.single.sublist(4), [600.0, 60.0, 0.0, 660.0]);
      for (final k in TableReportKind.values) {
        final r = await b.build(k, daysAgo(2), today);
        expect(r.rows, isNotEmpty, reason: k.name);
        for (final row in r.rows) {
          expect(row.length, r.columns.length, reason: k.name);
        }
        final sheet = Excel.decodeBytes(r.encode()).tables.values.first;
        expect(sheet.maxRows, greaterThan(r.rows.length), reason: k.name);
      }
      final pr = await b.build(TableReportKind.purchase, today, today);
      expect(pr.totals!.last, 990.0, reason: 'purchases as received');
    });
  });

  group('reset', () {
    late ResetService reset;
    late String owner;
    late AuthRepository auth;
    setUp(() async {
      await env.db.ensureStarterData(includeDemoData: false);
      auth = AuthRepository(env.db);
      await auth.ensureDefaultUsers();
      final users = await env.db.select(env.db.appUsers).get();
      owner = users.firstWhere((u) => u.role == 'owner').id;
      await auth.resetPassword(owner, 'secret-1');
      reset = ResetService(env.db, BackupService(env.db));
      await env.addMaterial('A', stock: 10);
      await supplier('S1');
      await env.sales.createSale(TestEnv.sale({'A': 2}));
      await accounts.addBreakage(materialId: 'A', qty: 1);
      await env.db.setSetting(OpeningStockService.completeKey, 'x');
    });
    Future<int> count(String t) async =>
        (await env.db.customSelect('SELECT COUNT(*) AS c FROM $t').getSingle()).read<int>('c');

    test('a wrong password, a non-owner or a connected counter changes nothing', () async {
      final cashier = (await env.db.select(env.db.appUsers).get()).where((u) => u.role != 'owner').firstOrNull;
      await expectLater(reset.reset(ResetScope.everything, userId: owner, password: 'nope'), throwsA(isA<ApiException>()));
      if (cashier != null) {
        await expectLater(
            reset.reset(ResetScope.entries, userId: cashier.id, password: 'secret-1'), throwsA(isA<ApiException>()));
      }
      await env.db.setSetting('sync_device_key', 'k');
      await expectLater(
          reset.reset(ResetScope.entries, userId: owner, password: 'secret-1'), throwsA(isA<ApiException>()));
      expect(await count('cached_sales_bills'), 1);
      expect(await env.stockOf('A'), 7);
    });

    test('clearing entries keeps masters, backs up first and starts again at opening stock', () async {
      final users = await count('app_users');
      final backup = await reset.reset(ResetScope.entries, userId: owner, password: 'secret-1');
      expect(BackupService.validateBackup(backup), isNull);
      for (final t in ['cached_sales_bills', 'cached_sale_line_items', 'cached_inventory_stocks', 'breakage_entries']) {
        expect(await count(t), 0, reason: t);
      }
      expect(await count('cached_materials'), 1);
      expect(await count('cached_suppliers'), greaterThan(0));
      expect(await count('app_users'), users);
      expect(await env.db.getSetting(OpeningStockService.completeKey), isNull);
      await env.db.customStatement("INSERT INTO cached_inventory_stocks (material_id, barcode, name, category, qty_on_hand, reorder_level, updated_at) VALUES ('A','BC-A','Item A','Whisky',5,10,0)");
      final bill = await env.sales.createSale(TestEnv.sale({'A': 1}));
      expect(bill.billNo, matches(RegExp(r'0*1$')), reason: 'bill numbers start again');
    });

    test('clearing everything leaves only users and the starter lists', () async {
      await reset.reset(ResetScope.everything, userId: owner, password: 'secret-1');
      await env.db.ensureStarterData(includeDemoData: true); // next start of a demo build
      expect(await count('cached_materials'), 0);
      expect(await count('cached_categories'), greaterThan(0));
      expect(await count('app_users'), greaterThan(0));
    });

    test('every table is either cleared or kept on purpose', () async {
      await reset.reset(ResetScope.everything, userId: owner, password: 'secret-1');
      const kept = {
        'app_users', 'app_settings',
        // refilled with the starter lists
        'cached_categories', 'cached_packings', 'cached_manufacturers', 'cached_license_holders',
      };
      final rows = await env.db.customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'table' AND name NOT LIKE 'sqlite_%' AND name NOT LIKE ?",
          variables: [Variable.withString('android_%')]).get();
      for (final r in rows) {
        final t = r.read<String>('name');
        if (!kept.contains(t)) expect(await count(t), 0, reason: '$t still has rows after a full reset');
      }
    });
  });

  test('v17 data opens in v18: Strong items become Fermented, nothing else changes', () async {
    await env.addMaterial('K', stock: 12);
    await env.db.customStatement("UPDATE cached_materials SET category = 'Beer', liquor_type = 'Strong'");
    for (final t in ['stock_places', 'place_stocks', 'stock_transfers', 'stock_count_lines', 'breakage_entries',
        'money_payments', 'cash_days']) {
      await env.db.customStatement('DROP TABLE $t');
    }
    await env.db.customStatement('ALTER TABLE cached_license_holders DROP COLUMN expiry_date');
    await env.db.customStatement('PRAGMA user_version = 17');
    await env.db.close();
    env = TestEnv.reopen(env, await DbPaths.prepareDatabaseFile());
    final m = (await env.db.select(env.db.cachedMaterials).get()).single;
    expect((m.category, m.liquorType), ('Beer', 'Fermented'));
    expect(await env.stockOf('K'), 12);
    await AccountsRepository(env.db).addBreakage(materialId: 'K', qty: 1);
    await env.masters.createLicenseHolder(
        const SaveLicenseHolderRequest(permitNo: 'P', name: 'N', expiryDate: '24-Mar-2030'));
  });
}
