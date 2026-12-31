import 'dart:io';

import 'package:drift/drift.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/local/app_database.dart';
import '../../../shared/export/table_excel_exporter.dart';
import '../../accounts/data/accounts_repository.dart';
import 'cost_book.dart';
import 'stock_movements.dart';

/// The reports that are a plain table: heading row, rows, totals. All share
/// one on-screen table and one Excel export.
enum TableReportKind {
  purchase('Purchase', 'purchase', ['Bottles', 'VAT', 'Net']),
  salesReturn('Sales Return', 'sales_return', ['Bottles', 'Amount']),
  purchaseReturn('Purchase Return', 'purchase_return', ['Bottles', 'Amount']),
  dailyCash('Daily Cash', 'daily_cash', ['Paid Out', 'Card + UPI', 'Cash Sales']),
  profitLoss('Profit / Loss', 'profit_loss', ['Sales', 'Gross Profit', 'Net Profit']),
  expenses('Expenses & Payments', 'expenses_payments', ['Amount']),
  breakage('Breakage', 'breakage', ['Bottles', 'Cost']),
  vat('VAT', 'vat', ['Taxable', 'TCS', 'VAT']),
  supplierLedger('Supplier Balances', 'supplier_balances', ['Purchases', 'Paid', 'Balance Owed']);

  const TableReportKind(this.label, this.fileName, this.headline);
  final String label;
  final String fileName;

  /// Totals worth showing next to the filters, the main one last.
  final List<String> headline;
}

enum ReportCell { text, count, money }

class ReportColumn {
  const ReportColumn(this.label, {this.type = ReportCell.text, this.flex = 2, this.total = false});
  final String label;
  final ReportCell type;
  final int flex;

  /// Whether the Total row adds this column up.
  final bool total;
}

class TableReport {
  const TableReport({required this.title, required this.columns, required this.rows, this.note});

  final String title;
  final List<ReportColumn> columns;
  final List<List<Object?>> rows;

  /// Something the reader must know to trust the figures.
  final String? note;

  List<Object?>? get totals {
    if (rows.isEmpty || !columns.any((c) => c.total)) return null;
    return [
      for (var i = 0; i < columns.length; i++)
        if (i == 0)
          'Total'
        else if (!columns[i].total)
          null
        else if (columns[i].type == ReportCell.count)
          rows.fold<int>(0, (s, r) => s + ((r[i] as num?)?.toInt() ?? 0))
        else
          paise(rows.fold<double>(0, (s, r) => s + ((r[i] as num?)?.toDouble() ?? 0))),
    ];
  }

  Future<File> export(String fileName, DateTime from, DateTime to) async {
    final file = await reportFile(fileName, from, to);
    await file.writeAsBytes(encode());
    return file;
  }

  List<int> encode() => const TableExcelExporter().build(
        sheetName: title.replaceAll(RegExp(r'[\\/*?:\[\]]'), '-'),
        headers: [for (final c in columns) c.label],
        rows: [
          ...rows,
          if (totals != null) totals!,
          if (note != null) ...[const [], [note]],
        ],
      );
}

/// Downloads/Caskly Reports/<name>_<dates>.xlsx, with the folder made.
Future<File> reportFile(String fileName, DateTime from, DateTime to) async {
  final base = await getDownloadsDirectory() ?? await getApplicationDocumentsDirectory();
  final dir = Directory('${base.path}${Platform.pathSeparator}Caskly Reports');
  await dir.create(recursive: true);
  String stamp(DateTime d) => '${d.year}${d.month.toString().padLeft(2, '0')}${d.day.toString().padLeft(2, '0')}';
  final a = stamp(from), b = stamp(to);
  return File('${dir.path}${Platform.pathSeparator}${fileName}_${a == b ? a : '${a}_to_$b'}.xlsx');
}

String reportDate(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

const _money = ReportCell.money;
const _count = ReportCell.count;

/// Builds every [TableReportKind] for whole days [from]..[to], inclusive.
class TableReportBuilder {
  TableReportBuilder(this._db) : _accounts = AccountsRepository(_db);
  final AppDatabase _db;
  final AccountsRepository _accounts;

  Future<TableReport> build(TableReportKind kind, DateTime from, DateTime to) {
    final start = dayOf(from), last = dayOf(to);
    return switch (kind) {
      TableReportKind.purchase => _purchase(start, last),
      TableReportKind.salesReturn => _salesReturn(start, last),
      TableReportKind.purchaseReturn => _purchaseReturn(start, last),
      TableReportKind.dailyCash => _dailyCash(start, last),
      TableReportKind.profitLoss => _profitLoss(start, last),
      TableReportKind.expenses => _payments(start, last),
      TableReportKind.breakage => _breakage(start, last),
      TableReportKind.vat => _vat(start, last),
      TableReportKind.supplierLedger => _balances(),
    };
  }

  List<Variable> _range(DateTime start, DateTime last) =>
      [Variable.withDateTime(start), Variable.withDateTime(nextDay(last))];

  Iterable<DateTime> _days(DateTime start, DateTime last) sync* {
    for (var d = start; !d.isAfter(last); d = nextDay(d)) {
      yield d;
    }
  }

  // Quantities and amounts as received: what was sent back later is added
  // back here and shows in the Purchase Return report on its own day.
  Future<TableReport> _purchase(DateTime start, DateTime last) async {
    final rows = await _db.customSelect('''
      SELECT b.bill_date AS at, b.bill_no AS no, b.tp_no AS tp, s.name AS supplier, b.pay_mode AS mode,
        COALESCE((SELECT SUM(l.qty) FROM cached_purchase_line_items l WHERE l.purchase_bill_id = b.id), 0)
          + COALESCE((SELECT SUM(e.quantity) FROM purchase_return_entries e
              WHERE e.purchase_bill_id = b.id AND e.is_full_bill_return = 0), 0) AS qty,
        (COALESCE((SELECT SUM(l.amount) FROM cached_purchase_line_items l WHERE l.purchase_bill_id = b.id), 0)
          + COALESCE((SELECT SUM(e.amount) FROM purchase_return_entries e
              WHERE e.purchase_bill_id = b.id AND e.is_full_bill_return = 0), 0)) * 1.0 AS items,
        b.discount AS disc, b.vat AS vat, b.tcs AS tcs, (b.stamp + b.loading_freight) * 1.0 AS other,
        ${AccountsRepository.purchaseNet} * 1.0 AS net
      FROM cached_purchase_bills b LEFT JOIN cached_suppliers s ON s.id = b.supplier_id
      WHERE b.bill_date >= ? AND b.bill_date < ? ORDER BY b.bill_date, b.created_at''',
        variables: _range(start, last)).get();
    return TableReport(
      title: 'Purchase Report',
      columns: const [
        ReportColumn('Date'),
        ReportColumn('Bill No'),
        ReportColumn('TP No'),
        ReportColumn('Supplier', flex: 4),
        ReportColumn('Mode'),
        ReportColumn('Bottles', type: _count, total: true),
        ReportColumn('Items', type: _money, flex: 3, total: true),
        ReportColumn('Discount', type: _money, total: true),
        ReportColumn('VAT', type: _money, total: true),
        ReportColumn('TCS', type: _money, total: true),
        ReportColumn('Other', type: _money, total: true),
        ReportColumn('Net', type: _money, flex: 3, total: true),
      ],
      rows: [
        for (final r in rows)
          [
            reportDate(r.read<DateTime>('at')),
            r.readNullable<String>('no') ?? '',
            r.readNullable<String>('tp') ?? '',
            r.readNullable<String>('supplier') ?? 'Supplier',
            r.read<String>('mode'),
            r.read<int>('qty'),
            for (final c in const ['items', 'disc', 'vat', 'tcs', 'other', 'net']) paise(r.read<double>(c)),
          ],
      ],
    );
  }

  Future<TableReport> _salesReturn(DateTime start, DateTime last) async {
    final rows = await _db.customSelect('''
      SELECT e.returned_at AS at, e.bill_no AS no, b.bill_date AS sold, e.material_name AS name,
        COALESCE(m.packing, '') AS packing, e.quantity AS qty, e.rate AS rate, e.amount AS amount,
        COALESCE(b.pay_mode, '') AS mode, COALESCE(e.returned_by, '') AS who
      FROM sales_return_entries e LEFT JOIN cached_sales_bills b ON b.id = e.sales_bill_id
      LEFT JOIN cached_materials m ON m.id = e.material_id
      WHERE e.returned_at >= ? AND e.returned_at < ? ORDER BY e.returned_at, e.line_number''',
        variables: _range(start, last)).get();
    return TableReport(
      title: 'Sales Return Report',
      columns: const [
        ReportColumn('Returned'),
        ReportColumn('Bill No', flex: 3),
        ReportColumn('Bill Date'),
        ReportColumn('Item', flex: 5),
        ReportColumn('Size'),
        ReportColumn('Bottles', type: _count, total: true),
        ReportColumn('Rate', type: _money),
        ReportColumn('Amount', type: _money, total: true),
        ReportColumn('Mode'),
        ReportColumn('By'),
      ],
      rows: [
        for (final r in rows)
          [
            reportDate(r.read<DateTime>('at')),
            r.read<String>('no'),
            r.readNullable<DateTime>('sold') == null ? '' : reportDate(r.read<DateTime>('sold')),
            r.read<String>('name'),
            r.read<String>('packing'),
            r.read<int>('qty'),
            r.read<double>('rate'),
            paise(r.read<double>('amount')),
            r.read<String>('mode'),
            r.read<String>('who'),
          ],
      ],
    );
  }

  Future<TableReport> _purchaseReturn(DateTime start, DateTime last) async {
    final rows = await _db.customSelect('''
      SELECT e.returned_at AS at, COALESCE(e.bill_no, '') AS no, COALESCE(b.tp_no, '') AS tp,
        COALESCE(s.name, 'Supplier') AS supplier, COALESCE(m.name, e.material_id) AS name,
        COALESCE(m.packing, '') AS packing, e.quantity AS qty, e.rate AS rate, e.amount AS amount,
        COALESCE(e.returned_by, '') AS who
      FROM purchase_return_entries e LEFT JOIN cached_purchase_bills b ON b.id = e.purchase_bill_id
      LEFT JOIN cached_suppliers s ON s.id = e.supplier_id LEFT JOIN cached_materials m ON m.id = e.material_id
      WHERE e.returned_at >= ? AND e.returned_at < ? ORDER BY e.returned_at, e.line_number''',
        variables: _range(start, last)).get();
    return TableReport(
      title: 'Purchase Return Report',
      columns: const [
        ReportColumn('Returned'),
        ReportColumn('Bill No'),
        ReportColumn('TP No'),
        ReportColumn('Supplier', flex: 4),
        ReportColumn('Item', flex: 5),
        ReportColumn('Size'),
        ReportColumn('Bottles', type: _count, total: true),
        ReportColumn('Rate', type: _money),
        ReportColumn('Amount', type: _money, total: true),
        ReportColumn('By'),
      ],
      rows: [
        for (final r in rows)
          [
            reportDate(r.read<DateTime>('at')),
            for (final c in const ['no', 'tp', 'supplier', 'name', 'packing']) r.read<String>(c),
            r.read<int>('qty'),
            r.read<double>('rate'),
            paise(r.read<double>('amount')),
            r.read<String>('who'),
          ],
      ],
      note: rows.isEmpty ? null : 'Amounts are the value of the bottles. The bill\'s VAT, TCS and charges are not included.',
    );
  }

  Future<TableReport> _dailyCash(DateTime start, DateTime last) async {
    final rows = <List<Object?>>[];
    for (final d in _days(start, last)) {
      final r = await _accounts.cashDay(d);
      final f = r.flow;
      rows.add([
        reportDate(d),
        r.openingIsKnown ? r.openingCash : null,
        f.cashSales,
        f.cashRefunds,
        paise(f.cashPurchases - f.cashPurchaseRefunds),
        f.cashPayments,
        r.expectedCash,
        r.countedCash,
        r.difference,
        r.cardAndUpi,
        r.inHand,
        r.discountGiven,
      ]);
    }
    return TableReport(
      title: 'Daily Cash Report',
      columns: const [
        ReportColumn('Date'),
        ReportColumn('Opening', type: _money),
        ReportColumn('Cash Sales', type: _money, total: true),
        ReportColumn('Refunds', type: _money, total: true),
        ReportColumn('Purchases', type: _money, total: true),
        ReportColumn('Paid Out', type: _money, total: true),
        ReportColumn('Expected', type: _money),
        ReportColumn('Counted', type: _money),
        ReportColumn('Difference', type: _money, total: true),
        ReportColumn('Card + UPI', type: _money, total: true),
        ReportColumn('In Hand', type: _money),
        ReportColumn('Discounts', type: _money, total: true),
      ],
      rows: rows,
      note: 'Expected = Opening + Cash Sales − Refunds − Purchases − Paid Out, cash only. '
          'Opening is blank until it is entered once in Cash & Expenses. '
          'Counted is blank until the day is closed there. '
          'In Hand = cash in the drawer + Card and UPI takings.',
    );
  }

  Future<TableReport> _profitLoss(DateTime start, DateTime last) async {
    final costs = await CostBook.load(_db);
    final missing = <String>{};
    final rows = <List<Object?>>[];
    for (final d in _days(start, last)) {
      final end = nextDay(d);
      Future<double> sum(String sql) async => (await _db.customSelect(sql,
              variables: [Variable.withDateTime(d), Variable.withDateTime(end)]).getSingle())
          .read<double>('v');
      // Sales before tax, as billed that day; returns on their own day.
      final sales = await sum('''
        SELECT COALESCE(SUM(b.total_amount - b.total_tax + COALESCE((SELECT SUM(e.amount) FROM sales_return_entries e
          WHERE e.sales_bill_id = b.id AND e.is_full_bill_return = 0), 0)), 0) * 1.0 AS v
        FROM cached_sales_bills b WHERE b.bill_date >= ? AND b.bill_date < ?''');
      final returned = await sum('SELECT COALESCE(SUM(amount), 0) * 1.0 AS v FROM sales_return_entries '
          'WHERE returned_at >= ? AND returned_at < ?');
      final returnedTax = await sum('SELECT COALESCE(SUM(total_tax), 0) * 1.0 AS v FROM cached_sales_bills '
          'WHERE returned_at >= ? AND returned_at < ?');
      final moves = await stockMovements(_db, d, end);
      double costOf(Map<String, int> qty) {
        var total = 0.0;
        qty.forEach((id, q) {
          if (q == 0) return;
          final c = costs.at(id, d);
          c == null ? missing.add(id) : total += c * q;
        });
        return paise(total);
      }

      final cogs = costOf({for (final id in moves.materialIds) id: moves.netSale(id)});
      final broken = costOf(moves.broken);
      final out = paise((await _accounts.payments(d, d))
          .where((p) => p.kind != PaymentKind.supplier)
          .fold(0.0, (s, p) => s + p.amount));
      final net = paise(sales - (returned - returnedTax));
      if (net == 0 && cogs == 0 && broken == 0 && out == 0 && sales == 0) continue;
      final gross = paise(net - cogs);
      rows.add([reportDate(d), paise(sales), paise(returned - returnedTax), cogs, gross, broken, out,
          paise(gross - broken - out)]);
    }
    return TableReport(
      title: 'Profit and Loss Report',
      columns: const [
        ReportColumn('Date'),
        ReportColumn('Sales', type: _money, total: true),
        ReportColumn('Returns', type: _money, total: true),
        ReportColumn('Cost', type: _money, total: true),
        ReportColumn('Gross Profit', type: _money, total: true),
        ReportColumn('Breakage', type: _money, total: true),
        ReportColumn('Expenses', type: _money, total: true),
        ReportColumn('Net Profit', type: _money, total: true),
      ],
      rows: rows,
      note: [
        'Cost is the latest purchase price of each item on that day, with its share of VAT, TCS and charges; '
            'Wholesale Rate when it was never purchased. Supplier payments are not an expense.',
        if (missing.isNotEmpty)
          '${missing.length} item${missing.length == 1 ? ' has' : 's have'} no purchase or Wholesale Rate, '
              'so profit is overstated. Add a Wholesale Rate in Material Master: '
              '${(await _names(missing)).take(5).join(', ')}${missing.length > 5 ? '…' : ''}.',
      ].join(' '),
    );
  }

  Future<List<String>> _names(Set<String> ids) async => [
        for (final m in await _db.select(_db.cachedMaterials).get())
          if (ids.contains(m.id)) '${m.name} ${m.packing}',
      ];

  Future<TableReport> _payments(DateTime start, DateTime last) async => TableReport(
        title: 'Expenses and Payments',
        columns: const [
          ReportColumn('Date'),
          ReportColumn('Type'),
          ReportColumn('Paid To', flex: 4),
          ReportColumn('Note', flex: 5),
          ReportColumn('Mode'),
          ReportColumn('Amount', type: _money, total: true),
          ReportColumn('By'),
        ],
        rows: [
          for (final p in await _accounts.payments(start, last))
            [reportDate(p.paidOn), p.kind, p.paidTo, p.note ?? '', p.payMode, p.amount, p.recordedBy ?? ''],
        ],
      );

  Future<TableReport> _breakage(DateTime start, DateTime last) async {
    final costs = await CostBook.load(_db);
    return TableReport(
      title: 'Breakage Report',
      columns: const [
        ReportColumn('Date'),
        ReportColumn('Item', flex: 5),
        ReportColumn('Size'),
        ReportColumn('Bottles', type: _count, total: true),
        ReportColumn('Cost', type: _money, total: true),
        ReportColumn('Note', flex: 4),
        ReportColumn('By'),
      ],
      rows: [
        for (final b in await _accounts.breakages(start, last))
          () {
            final cost = costs.at(b.materialId, b.brokenAt);
            return <Object?>[
              reportDate(b.brokenAt),
              b.materialName,
              b.packing,
              b.quantity,
              cost == null ? null : paise(cost * b.quantity),
              b.note ?? '',
              b.recordedBy ?? '',
            ];
          }(),
      ],
    );
  }

  Future<TableReport> _vat(DateTime start, DateTime last) async {
    // Tax can sit on the bill or on its lines (already inside the line
    // amount). A partial return leaves the line's tax as first entered, so it
    // is scaled to the bottles that stayed.
    final rows = await _db.customSelect('''
      SELECT b.bill_date AS at, COALESCE(b.bill_no, '') AS no, COALESCE(s.name, 'Supplier') AS supplier,
        COALESCE(s.vat_no, '') AS vat_no, b.discount AS disc, b.vat AS vat, b.tcs AS tcs, b.net_amount AS net,
        COALESCE((SELECT SUM(l.amount) FROM cached_purchase_line_items l WHERE l.purchase_bill_id = b.id), 0) * 1.0
          AS items,
        COALESCE((SELECT SUM(l.tax_amount * l.qty / (l.qty + COALESCE((SELECT SUM(e.quantity)
            FROM purchase_return_entries e WHERE e.purchase_bill_id = b.id AND e.line_number = l.line_number
            AND e.is_full_bill_return = 0), 0)))
          FROM cached_purchase_line_items l WHERE l.purchase_bill_id = b.id AND l.qty > 0), 0) * 1.0 AS line_tax
      FROM cached_purchase_bills b LEFT JOIN cached_suppliers s ON s.id = b.supplier_id
      WHERE b.returned_at IS NULL AND b.bill_date >= ? AND b.bill_date < ? ORDER BY b.bill_date, b.created_at''',
        variables: _range(start, last)).get();
    return TableReport(
      title: 'VAT Report',
      columns: const [
        ReportColumn('Date'),
        ReportColumn('Bill No'),
        ReportColumn('Supplier', flex: 4),
        ReportColumn('VAT No', flex: 3),
        ReportColumn('Taxable', type: _money, flex: 3, total: true),
        ReportColumn('VAT', type: _money, total: true),
        ReportColumn('TCS', type: _money, total: true),
        ReportColumn('Bill Net', type: _money, flex: 3, total: true),
      ],
      rows: [
        for (final r in rows)
          [
            reportDate(r.read<DateTime>('at')),
            r.read<String>('no'),
            r.read<String>('supplier'),
            r.read<String>('vat_no'),
            paise(r.read<double>('items') - r.read<double>('line_tax') - r.read<double>('disc')),
            paise(r.read<double>('vat') + r.read<double>('line_tax')),
            paise(r.read<double>('tcs')),
            paise(r.read<double>('net')),
          ],
      ],
      note: rows.isEmpty
          ? null
          : 'From purchase bills, after goods sent back. Fully returned bills are left out.',
    );
  }

  Future<TableReport> _balances() async => TableReport(
        title: 'Supplier Balances',
        columns: const [
          ReportColumn('Supplier', flex: 5),
          ReportColumn('Opening', type: _money, total: true),
          ReportColumn('Purchases', type: _money, total: true),
          ReportColumn('Returns', type: _money, total: true),
          ReportColumn('Paid', type: _money, total: true),
          ReportColumn('Balance Owed', type: _money, total: true),
        ],
        rows: [
          for (final b in await _accounts.supplierBalances())
            [b.name, b.opening, b.purchases, b.returns, b.paid, b.balance],
        ],
        note: 'As of today, whatever dates are picked above. Each supplier\'s full ledger is in Cash & Expenses.',
      );
}

/// One supplier's ledger, for the screen and for Excel.
TableReport supplierLedgerTable(String supplier, List<LedgerEntry> entries) => TableReport(
      title: 'Supplier Ledger',
      columns: const [
        ReportColumn('Date'),
        ReportColumn('Particulars', flex: 6),
        ReportColumn('Paid / Returned', type: _money, flex: 3, total: true),
        ReportColumn('Purchased', type: _money, flex: 3, total: true),
        ReportColumn('Balance Owed', type: _money, flex: 3),
      ],
      rows: [
        for (final e in entries)
          [
            e.date == null ? '' : reportDate(e.date!),
            e.particulars,
            e.debit == 0 ? null : e.debit,
            e.credit == 0 ? null : e.credit,
            e.balance,
          ],
      ],
      note: supplier,
    );
