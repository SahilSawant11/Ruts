import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/format/money.dart';
import '../../../../shared/widgets/data/stat_strip.dart';
import '../../data/reports_providers.dart';
import '../../data/table_reports.dart';

/// The shown report's main totals, for the filter card. [kind] null = the
/// SCM Daily Sale report.
class ReportStats extends ConsumerWidget {
  const ReportStats({super.key, this.kind});
  final TableReportKind? kind;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kind = this.kind;
    if (kind == null) {
      final r = ref.watch(salesReportProvider).valueOrNull;
      String v(Object? x) => x == null ? '—' : '$x';
      return StatStrip(alignment: WrapAlignment.start, stats: [
        (label: 'Bills', value: v(r?.totalBills)),
        (label: 'Brands', value: v(r?.distinctBrands)),
        (label: 'Cases', value: v(r?.totalQtyCase)),
        (label: 'Loose bottles', value: v(r?.totalQtyLoose)),
        (label: 'Total amount', value: r == null ? '—' : Money.inr(r.totalAmount, decimals: 0)),
      ]);
    }
    final report = ref.watch(tableReportProvider(kind)).valueOrNull;
    final totals = report?.totals;
    if (report == null || totals == null) return const SizedBox.shrink();
    return StatStrip(stats: [
      for (final name in kind.headline)
        for (final (i, c) in report.columns.indexed)
          if (c.label == name)
            (
              label: name,
              value: switch (totals[i]) {
                double d => Money.inr(d, decimals: 0),
                final other => '${other ?? 0}',
              },
            ),
    ]);
  }
}
