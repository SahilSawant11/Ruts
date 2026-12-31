import 'dart:io';

import '../../../shared/export/table_excel_exporter.dart';
import '../../reports/data/table_reports.dart';
import '../../../core/local/app_database.dart';
import 'accounts_repository.dart';

/// The one-day "EOD Cash Report" sheet, laid out like the client's own:
/// notes counted, sales by mode and expenses side by side, then the totals.
class CashSheetExporter {
  const CashSheetExporter();

  static const headers = [
    'Note', 'Count', 'Amount', '', 'Sale', 'Amount', '', 'Expense', 'Amount', '', 'EOD Cash Report', 'Amount',
  ];

  List<List<Object?>> rows(CashDayReport r, List<MoneyPayment> payments) {
    List<List<Object?>> notes(String total, NoteCount n) => [
          for (final v in cashNotes)
            if ((n[v] ?? 0) > 0) [v, n[v], (v * n[v]!).toDouble()],
          if (n.isNotEmpty) [total, null, notesTotal(n)],
        ];
    final f = r.flow;
    final left = [
      ...notes('Counted', r.countedNotes),
      if (r.countedNotes.isNotEmpty && r.openingNotes.isNotEmpty) [null, null, null],
      ...notes('Opening', r.openingNotes),
    ];
    final sales = [
      for (final m in {'Cash', 'UPI', 'Card', ...r.salesByMode.keys}) [m, r.salesByMode[m] ?? 0.0],
      ['Total', r.totalSales],
    ];
    final cashOut = payments.where((p) => p.payMode == 'Cash');
    final other = payments.where((p) => p.payMode != 'Cash');
    final expenses = [
      for (final p in cashOut) [p.paidTo.isEmpty ? (p.note ?? p.kind) : p.paidTo, p.amount],
      ['Total cash', paise(cashOut.fold(0.0, (s, p) => s + p.amount))],
      for (final p in other) ['${p.paidTo.isEmpty ? (p.note ?? p.kind) : p.paidTo} (${p.payMode})', p.amount],
    ];
    final totals = <List<Object?>>[
      ['Date', reportDate(r.day)],
      ['Opening cash', r.openingCash],
      ['+ Cash sale', f.cashSales],
      if (f.cashRefunds != 0) ['- Returned to customers', f.cashRefunds],
      if (f.cashPurchases != 0) ['- Purchases in cash', f.cashPurchases],
      if (f.cashPurchaseRefunds != 0) ['+ Refunds from suppliers', f.cashPurchaseRefunds],
      ['- Expenses in cash', f.cashPayments],
      ['Cash expected', r.expectedCash],
      if (r.isClosed) ['Cash counted', r.countedCash],
      if (r.isClosed) ['Difference', r.difference],
      ['+ Card and UPI', r.cardAndUpi],
      ['IN HAND', r.inHand],
    ];
    final height = [left, sales, expenses, totals].map((b) => b.length).reduce((a, b) => a > b ? a : b);
    List<Object?> at(List<List<Object?>> block, int i, int width) =>
        i < block.length ? block[i] : List.filled(width, null);
    return [
      for (var i = 0; i < height; i++)
        [...at(left, i, 3), null, ...at(sales, i, 2), null, ...at(expenses, i, 2), null, ...at(totals, i, 2)],
    ];
  }

  Future<File> export(CashDayReport r, List<MoneyPayment> payments) async {
    final file = await reportFile('eod_cash_report', r.day, r.day);
    await file.writeAsBytes(
        const TableExcelExporter().build(sheetName: 'EOD Cash Report', headers: headers, rows: rows(r, payments)));
    return file;
  }
}
