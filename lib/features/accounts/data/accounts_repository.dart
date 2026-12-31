import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/clock.dart';
import '../../../core/local/app_database.dart';
import '../../../core/local/db_paths.dart';
import '../../../core/network/api_exception.dart';
import '../../inventory/data/stock_places_repository.dart';

double paise(double v) => (v * 100).roundToDouble() / 100;
DateTime dayOf(DateTime d) => DateTime(d.year, d.month, d.day);
DateTime nextDay(DateTime d) => DateTime(d.year, d.month, d.day + 1);

abstract final class PaymentKind {
  static const expense = 'Expense';
  static const wages = 'Wages';
  static const supplier = 'Supplier';
  static const other = 'Other';
  static const all = [expense, wages, supplier, other];
}

const paymentModes = ['Cash', 'UPI', 'Bank'];

/// Notes and coins, largest first.
const cashNotes = [500, 200, 100, 50, 20, 10, 5, 2, 1];

/// Note value → how many.
typedef NoteCount = Map<int, int>;

double notesTotal(NoteCount notes) => notes.entries.fold(0.0, (s, e) => s + e.key * e.value);

String? _encodeNotes(NoteCount? notes) {
  final used = {for (final e in (notes ?? const <int, int>{}).entries) if (e.value > 0) '${e.key}': e.value};
  return used.isEmpty ? null : jsonEncode(used);
}

NoteCount _decodeNotes(String? json) => json == null
    ? const {}
    : {for (final e in (jsonDecode(json) as Map<String, dynamic>).entries) int.parse(e.key): e.value as int};

/// Money through the drawer over a period.
class CashFlow {
  const CashFlow({
    required this.cashSales,
    required this.cashRefunds,
    required this.cashPurchases,
    required this.cashPurchaseRefunds,
    required this.cashPayments,
  });

  final double cashSales;

  /// Returns of bills that were paid in cash.
  final double cashRefunds;
  final double cashPurchases;
  final double cashPurchaseRefunds;

  /// Expenses, wages, supplier and other payments made in cash.
  final double cashPayments;

  double get net => paise(cashSales - cashRefunds - cashPurchases + cashPurchaseRefunds - cashPayments);
}

/// The day's cash report: what should be in the drawer against what was
/// counted.
class CashDayReport {
  const CashDayReport({
    required this.day,
    required this.openingCash,
    required this.openingIsSuggested,
    required this.flow,
    required this.salesByMode,
    required this.refundsByMode,
    required this.discountGiven,
    required this.countedCash,
    required this.note,
    required this.closedBy,
    this.openingIsKnown = true,
    this.openingNotes = const {},
    this.countedNotes = const {},
  });

  final DateTime day;
  final double openingCash;

  /// Carried over from the last closed day, not typed in for this one.
  final bool openingIsSuggested;

  /// False until an opening is typed or a day is closed for the first time;
  /// [openingCash] is then 0 only for want of a figure.
  final bool openingIsKnown;
  final CashFlow flow;

  /// 'Cash' / 'Card' / 'UPI' → sales as billed that day.
  final Map<String, double> salesByMode;
  final Map<String, double> refundsByMode;
  final double discountGiven;
  final double? countedCash;
  final String? note;
  final String? closedBy;
  final NoteCount openingNotes;
  final NoteCount countedNotes;

  bool get isClosed => countedCash != null;
  double get expectedCash => paise(openingCash + flow.net);
  double? get difference => countedCash == null ? null : paise(countedCash! - expectedCash);

  /// Card and UPI takings of the day, less refunds on such bills.
  double get cardAndUpi {
    double other(Map<String, double> m) => m.entries.where((e) => e.key != 'Cash').fold(0.0, (s, e) => s + e.value);
    return paise(other(salesByMode) - other(refundsByMode));
  }

  /// The client's end-of-day figure: cash in the drawer (counted, once
  /// closed) plus the day's card and UPI takings.
  double get inHand => paise((countedCash ?? expectedCash) + cardAndUpi);
  double get totalSales => paise(salesByMode.values.fold(0.0, (s, v) => s + v));
}

/// One line of a supplier's ledger. [credit] raises what the shop owes.
class LedgerEntry {
  const LedgerEntry({
    required this.date,
    required this.particulars,
    required this.debit,
    required this.credit,
    required this.balance,
  });
  final DateTime? date;
  final String particulars;
  final double debit;
  final double credit;

  /// Owed to the supplier after this line; negative = paid in advance.
  final double balance;
}

class SupplierBalance {
  const SupplierBalance({
    required this.supplierId,
    required this.name,
    required this.opening,
    required this.purchases,
    required this.returns,
    required this.paid,
  });
  final String supplierId;
  final String name;
  final double opening;
  final double purchases;
  final double returns;
  final double paid;
  double get balance => paise(opening + purchases - returns - paid);
}

class AccountsRepository {
  AccountsRepository(this._db, {this.onStockChanged});

  final AppDatabase _db;

  /// Refreshes what the Sales counter sees after breakage.
  final Future<void> Function()? onStockChanged;

  // ── Payments ────────────────────────────────────────────────────────

  Future<List<MoneyPayment>> payments(DateTime from, DateTime to) => (_db.select(_db.moneyPayments)
        ..where((t) => t.paidOn.isBiggerOrEqualValue(dayOf(from)) & t.paidOn.isSmallerThanValue(nextDay(to)))
        ..orderBy([(t) => OrderingTerm.asc(t.paidOn), (t) => OrderingTerm.asc(t.createdAt)]))
      .get();

  Future<void> addPayment({
    required String kind,
    required double amount,
    required String payMode,
    required DateTime on,
    String? supplierId,
    String paidTo = '',
    String? note,
    String? by,
  }) async {
    if (!amount.isFinite || paise(amount) <= 0) throw const ApiException('Enter an amount above ₹0.');
    if (dayOf(on).isAfter(dayOf(AppClock.now()))) throw const ApiException('The date is in the future.');
    var name = paidTo.trim();
    if (kind == PaymentKind.supplier) {
      final s = supplierId == null
          ? null
          : await (_db.select(_db.cachedSuppliers)..where((t) => t.id.equals(supplierId))).getSingleOrNull();
      if (s == null) throw const ApiException('Pick the supplier who was paid.');
      name = s.name;
    } else if (name.isEmpty && (note ?? '').trim().isEmpty) {
      throw const ApiException('Say who was paid or what it was for.');
    }
    await _refuseIfClosed(on);
    await _db.into(_db.moneyPayments).insert(MoneyPaymentsCompanion.insert(
          id: DbPaths.newId(),
          kind: kind,
          supplierId: Value(kind == PaymentKind.supplier ? supplierId : null),
          paidTo: Value(name),
          amount: paise(amount),
          payMode: payMode,
          note: Value((note ?? '').trim().isEmpty ? null : note!.trim()),
          paidOn: dayOf(on),
          recordedBy: Value(by),
          createdAt: AppClock.now(),
        ));
  }

  Future<void> deletePayment(String id) async {
    final p = await (_db.select(_db.moneyPayments)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (p == null) return;
    await _refuseIfClosed(p.paidOn);
    await (_db.delete(_db.moneyPayments)..where((t) => t.id.equals(id))).go();
  }

  Future<void> _refuseIfClosed(DateTime day) async {
    if ((await _cashDay(day))?.countedCash != null) {
      throw const ApiException('Cash for that day is already closed. Reopen it in Daily cash first.');
    }
  }

  // ── Breakage ────────────────────────────────────────────────────────

  Future<List<BreakageEntry>> breakages(DateTime from, DateTime to) => (_db.select(_db.breakageEntries)
        ..where((t) => t.brokenAt.isBiggerOrEqualValue(dayOf(from)) & t.brokenAt.isSmallerThanValue(nextDay(to)))
        ..orderBy([(t) => OrderingTerm.asc(t.brokenAt)]))
      .get();

  /// Takes broken bottles off stock, today. There is no back-dating: an
  /// earlier day's register would change after it was filed.
  Future<void> addBreakage({required String materialId, required int qty, String? note, String? by}) async {
    if (qty <= 0) throw const ApiException('Enter how many bottles broke.');
    await _db.transaction(() async {
      final m = await (_db.select(_db.cachedMaterials)..where((t) => t.id.equals(materialId))).getSingleOrNull();
      if (m == null) throw const ApiException('Pick the item that broke.');
      final onHand = await _changeStock(materialId, -qty);
      if (onHand < 0) throw ApiException('Only ${onHand + qty} of ${m.name} in stock.');
      await _db.into(_db.breakageEntries).insert(BreakageEntriesCompanion.insert(
            id: DbPaths.newId(),
            materialId: materialId,
            materialName: m.name,
            packing: Value(m.packing),
            quantity: qty,
            note: Value((note ?? '').trim().isEmpty ? null : note!.trim()),
            recordedBy: Value(by),
            brokenAt: AppClock.now(),
          ));
    });
    await onStockChanged?.call();
  }

  /// Undoes an entry made by mistake: same day only.
  Future<void> deleteBreakage(String id) async {
    await _db.transaction(() async {
      final e = await (_db.select(_db.breakageEntries)..where((t) => t.id.equals(id))).getSingleOrNull();
      if (e == null) return;
      if (dayOf(e.brokenAt) != dayOf(AppClock.now())) {
        throw const ApiException('Only today\'s breakage can be removed; earlier days are already in the register.');
      }
      await _changeStock(e.materialId, e.quantity);
      await (_db.delete(_db.breakageEntries)..where((t) => t.id.equals(id))).go();
    });
    await onStockChanged?.call();
  }

  /// Returns the new stock on hand (may be negative: the caller throws and
  /// the transaction rolls back).
  Future<int> _changeStock(String materialId, int delta) async {
    final s = await (_db.select(_db.cachedInventoryStocks)..where((t) => t.materialId.equals(materialId)))
        .getSingleOrNull();
    final next = (s?.qtyOnHand ?? 0) + delta;
    if (s == null || next < 0) return next < 0 ? next : -1;
    await (_db.update(_db.cachedInventoryStocks)..where((t) => t.materialId.equals(materialId))).write(
      CachedInventoryStocksCompanion(qtyOnHand: Value(next), updatedAt: Value(AppClock.now().toUtc())),
    );
    await StockPlacesRepository(_db).settle({materialId}, backToCounter: true);
    return next;
  }

  // ── Daily cash ──────────────────────────────────────────────────────

  static String _key(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<CashDay?> _cashDay(DateTime d) =>
      (_db.select(_db.cashDays)..where((t) => t.day.equals(_key(d)))).getSingleOrNull();

  Future<Map<String, double>> _byMode(String sql, DateTime start, DateTime end) async => {
        for (final r in await _db
            .customSelect(sql, variables: [Variable.withDateTime(start), Variable.withDateTime(end)]).get())
          r.read<String>('mode'): paise(r.read<double>('v')),
      };

  // Bills as they were made: what later partial returns took off is added
  // back, and the return itself counts on its own day.
  static const _salesSql = '''
    SELECT b.pay_mode AS mode, SUM(b.total_amount + COALESCE((SELECT SUM(e.amount) FROM sales_return_entries e
      WHERE e.sales_bill_id = b.id AND e.is_full_bill_return = 0), 0)) * 1.0 AS v
    FROM cached_sales_bills b WHERE b.bill_date >= ? AND b.bill_date < ? GROUP BY b.pay_mode''';
  static const _refundsSql = '''
    SELECT b.pay_mode AS mode, SUM(e.amount) * 1.0 AS v
    FROM sales_return_entries e JOIN cached_sales_bills b ON b.id = e.sales_bill_id
    WHERE e.returned_at >= ? AND e.returned_at < ? GROUP BY b.pay_mode''';

  /// A purchase bill's net as received, and each return's value. The rest of
  /// a fully returned bill goes back at the bill's own net, so its taxes and
  /// charges cancel out too.
  static const purchaseNet = '(b.net_amount + COALESCE((SELECT SUM(e.amount) FROM purchase_return_entries e '
      'WHERE e.purchase_bill_id = b.id AND e.is_full_bill_return = 0), 0))';
  static const _purchasesSql = '''
    SELECT b.pay_mode AS mode, SUM($purchaseNet) * 1.0 AS v
    FROM cached_purchase_bills b WHERE b.bill_date >= ? AND b.bill_date < ? GROUP BY b.pay_mode''';
  static const _purchaseReturnsSql = '''
    SELECT mode, SUM(v) * 1.0 AS v FROM (
      SELECT b.pay_mode AS mode, e.amount AS v, e.returned_at AS at
      FROM purchase_return_entries e JOIN cached_purchase_bills b ON b.id = e.purchase_bill_id
      WHERE e.is_full_bill_return = 0
      UNION ALL
      SELECT b.pay_mode, b.net_amount, b.returned_at FROM cached_purchase_bills b WHERE b.returned_at IS NOT NULL
    ) WHERE at >= ? AND at < ? GROUP BY mode''';
  static const _paymentsSql = '''
    SELECT pay_mode AS mode, SUM(amount) * 1.0 AS v FROM money_payments
    WHERE paid_on >= ? AND paid_on < ? GROUP BY pay_mode''';

  Future<CashFlow> cashFlow(DateTime start, DateTime endExclusive) async {
    Future<double> cash(String sql) async => (await _byMode(sql, start, endExclusive))['Cash'] ?? 0;
    return CashFlow(
      cashSales: await cash(_salesSql),
      cashRefunds: await cash(_refundsSql),
      cashPurchases: await cash(_purchasesSql),
      cashPurchaseRefunds: await cash(_purchaseReturnsSql),
      cashPayments: await cash(_paymentsSql),
    );
  }

  Future<CashDayReport> cashDay(DateTime date) async {
    final day = dayOf(date);
    final end = nextDay(day);
    final saved = await _cashDay(day);
    final discount = await _db.customSelect(
      'SELECT COALESCE(SUM(l.discount_amount), 0) * 1.0 AS v FROM cached_sale_line_items l '
      'JOIN cached_sales_bills b ON b.id = l.sales_bill_id WHERE b.bill_date >= ? AND b.bill_date < ?',
      variables: [Variable.withDateTime(day), Variable.withDateTime(end)],
    ).getSingle();
    final carried = saved?.openingCash == null ? await _carriedOver(day) : null;
    return CashDayReport(
      day: day,
      openingCash: saved?.openingCash ?? carried ?? 0,
      openingIsKnown: saved?.openingCash != null || carried != null,
      openingIsSuggested: saved?.openingCash == null,
      flow: await cashFlow(day, end),
      salesByMode: await _byMode(_salesSql, day, end),
      refundsByMode: await _byMode(_refundsSql, day, end),
      discountGiven: paise(discount.read<double>('v')),
      countedCash: saved?.countedCash,
      note: saved?.note,
      closedBy: saved?.closedBy,
      openingNotes: _decodeNotes(saved?.openingNotes),
      countedNotes: _decodeNotes(saved?.countedNotes),
    );
  }

  /// Opening cash when none was typed: the last known drawer figure (a
  /// counted closing, else a typed opening) plus the cash moved since.
  /// Null when there is none yet.
  Future<double?> _carriedOver(DateTime day) async {
    final last = await (_db.select(_db.cashDays)
          ..where((t) =>
              t.day.isSmallerThanValue(_key(day)) & (t.countedCash.isNotNull() | t.openingCash.isNotNull()))
          ..orderBy([(t) => OrderingTerm.desc(t.day)])
          ..limit(1))
        .getSingleOrNull();
    if (last == null) return null;
    final lastDay = DateTime.parse(last.day);
    final from = last.countedCash != null ? nextDay(lastDay) : lastDay;
    return paise((last.countedCash ?? last.openingCash!) + (await cashFlow(from, day)).net);
  }

  Future<void> setOpeningCash(DateTime date, double amount, {NoteCount? notes}) async {
    if (!amount.isFinite || amount < 0) throw const ApiException('Opening cash can\'t be negative.');
    await _refuseIfClosed(date);
    await _db.into(_db.cashDays).insertOnConflictUpdate(
        CashDaysCompanion(
            day: Value(_key(date)), openingCash: Value(paise(amount)), openingNotes: Value(_encodeNotes(notes))));
  }

  /// Closes the day with the cash counted in the drawer. The opening figure
  /// is fixed at the same time so later entries can't shift it.
  Future<void> closeCashDay(DateTime date, double counted, {NoteCount? notes, String? note, String? by}) async {
    if (!counted.isFinite || counted < 0) throw const ApiException('Counted cash can\'t be negative.');
    if (dayOf(date).isAfter(dayOf(AppClock.now()))) throw const ApiException('That day hasn\'t happened yet.');
    await _refuseIfClosed(date);
    final report = await cashDay(date);
    await _db.into(_db.cashDays).insertOnConflictUpdate(CashDaysCompanion(
          day: Value(_key(date)),
          openingCash: Value(report.openingCash),
          countedCash: Value(paise(counted)),
          countedNotes: Value(_encodeNotes(notes)),
          note: Value((note ?? '').trim().isEmpty ? null : note!.trim()),
          closedBy: Value(by),
          closedAt: Value(AppClock.now()),
        ));
  }

  Future<void> reopenCashDay(DateTime date) async {
    await (_db.update(_db.cashDays)..where((t) => t.day.equals(_key(date)))).write(
        const CashDaysCompanion(
            countedCash: Value(null), countedNotes: Value(null), closedBy: Value(null), closedAt: Value(null)));
  }

  // ── Supplier ledger ─────────────────────────────────────────────────

  static double _opening(CachedSupplier s) =>
      s.balanceType.toLowerCase().startsWith('d') ? -s.openingBalance : s.openingBalance;

  /// Every movement on supplier accounts, oldest first. A purchase paid on
  /// the spot (Cash / Bank Transfer) is owed and paid in the same line.
  Future<List<({String supplierId, DateTime at, String what, double debit, double credit, String type})>>
      _supplierMoves([String? supplierId]) async {
    final out = <({String supplierId, DateTime at, String what, double debit, double credit, String type})>[];
    final only = supplierId == null ? '' : ' AND b.supplier_id = ?';
    final vars = [if (supplierId != null) Variable.withString(supplierId)];
    String bill(QueryRow r) {
      final no = (r.readNullable<String>('no') ?? '').trim();
      final tp = (r.readNullable<String>('tp') ?? '').trim();
      return [if (no.isNotEmpty) 'Bill $no', if (tp.isNotEmpty) 'TP $tp'].join(' · ');
    }

    String label(String head, QueryRow r) => bill(r).isEmpty ? head : '$head · ${bill(r)}';

    for (final r in await _db.customSelect(
      'SELECT b.supplier_id AS s, b.bill_date AS at, b.bill_no AS no, b.tp_no AS tp, b.pay_mode AS mode, '
      '$purchaseNet * 1.0 AS v FROM cached_purchase_bills b WHERE 1 = 1$only',
      variables: vars,
    ).get()) {
      final mode = r.read<String>('mode');
      final v = paise(r.read<double>('v'));
      final onCredit = mode == 'Credit';
      out.add((
        supplierId: r.read<String>('s'),
        at: r.read<DateTime>('at'),
        what: onCredit ? label('Purchase', r) : '${label('Purchase', r)} · paid by $mode',
        debit: onCredit ? 0 : v,
        credit: v,
        type: 'purchase',
      ));
    }
    for (final r in await _db.customSelect(
      'SELECT s, at, no, tp, mode, SUM(v) * 1.0 AS v FROM ('
      'SELECT b.supplier_id AS s, e.returned_at AS at, b.bill_no AS no, b.tp_no AS tp, b.pay_mode AS mode, '
      'e.amount AS v, b.id AS bid FROM purchase_return_entries e JOIN cached_purchase_bills b '
      'ON b.id = e.purchase_bill_id WHERE e.is_full_bill_return = 0$only '
      'UNION ALL SELECT b.supplier_id, b.returned_at, b.bill_no, b.tp_no, b.pay_mode, b.net_amount, b.id '
      'FROM cached_purchase_bills b WHERE b.returned_at IS NOT NULL$only) GROUP BY bid, at',
      variables: [...vars, ...vars],
    ).get()) {
      final mode = r.read<String>('mode');
      final v = paise(r.read<double>('v'));
      final onCredit = mode == 'Credit';
      out.add((
        supplierId: r.read<String>('s'),
        at: r.read<DateTime>('at'),
        what: onCredit ? label('Purchase return', r) : '${label('Purchase return', r)} · refunded by $mode',
        debit: v,
        credit: onCredit ? 0 : v,
        type: 'return',
      ));
    }
    final q = _db.select(_db.moneyPayments)..where((t) => t.supplierId.isNotNull());
    if (supplierId != null) q.where((t) => t.supplierId.equals(supplierId));
    for (final p in await q.get()) {
      out.add((
        supplierId: p.supplierId!,
        at: p.paidOn,
        what: 'Payment by ${p.payMode}${p.note == null ? '' : ' · ${p.note}'}',
        debit: p.amount,
        credit: 0,
        type: 'payment',
      ));
    }
    const rank = {'purchase': 0, 'return': 1, 'payment': 2};
    out.sort((a, b) {
      final byDay = dayOf(a.at).compareTo(dayOf(b.at));
      return byDay != 0 ? byDay : rank[a.type]!.compareTo(rank[b.type]!);
    });
    return out;
  }

  /// What the shop owes each supplier today.
  Future<List<SupplierBalance>> supplierBalances() async {
    final suppliers =
        await (_db.select(_db.cachedSuppliers)..orderBy([(t) => OrderingTerm.asc(t.name.lower())])).get();
    final moves = await _supplierMoves();
    double sum(String id, double Function(({String supplierId, DateTime at, String what, double debit, double credit, String type})) f) =>
        paise(moves.where((m) => m.supplierId == id).fold(0.0, (s, m) => s + f(m)));
    return [
      for (final s in suppliers)
        SupplierBalance(
          supplierId: s.id,
          name: s.name,
          opening: _opening(s),
          purchases: sum(s.id, (m) => m.type == 'purchase' ? m.credit : 0),
          // Refunds in cash cancel the return, so only the net counts.
          returns: sum(s.id, (m) => m.type == 'return' ? m.debit - m.credit : 0),
          paid: sum(s.id, (m) => m.type == 'return' ? 0 : m.debit),
        ),
    ];
  }

  /// One supplier's account between two days, starting from what was owed
  /// before [from].
  Future<List<LedgerEntry>> supplierLedger(String supplierId, DateTime from, DateTime to) async {
    final s = await (_db.select(_db.cachedSuppliers)..where((t) => t.id.equals(supplierId))).getSingleOrNull();
    if (s == null) return const [];
    var balance = _opening(s);
    final inRange = <LedgerEntry>[];
    double? broughtForward;
    for (final m in await _supplierMoves(supplierId)) {
      if (!m.at.isBefore(nextDay(to))) break;
      if (!m.at.isBefore(dayOf(from))) broughtForward ??= balance;
      balance = paise(balance + m.credit - m.debit);
      if (m.at.isBefore(dayOf(from))) continue;
      inRange.add(LedgerEntry(date: m.at, particulars: m.what, debit: m.debit, credit: m.credit, balance: balance));
    }
    return [
      LedgerEntry(
          date: null, particulars: 'Opening balance', debit: 0, credit: 0, balance: broughtForward ?? balance),
      ...inRange,
    ];
  }
}
