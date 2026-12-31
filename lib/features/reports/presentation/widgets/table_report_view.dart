import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/format/money.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/layout/app_card.dart';
import '../../data/reports_providers.dart';
import '../../data/table_reports.dart';
import '../../../../shared/widgets/data/register_table.dart';

/// On-screen version of any [TableReportKind].
class TableReportView extends ConsumerWidget {
  const TableReportView({super.key, required this.kind});
  final TableReportKind kind;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final range = ref.watch(reportDateRangeProvider);
    final async = ref.watch(tableReportProvider(kind));
    final dates = reportDate(range.start) == reportDate(range.end)
        ? reportDate(range.start)
        : '${reportDate(range.start)} to ${reportDate(range.end)}';
    return AppCard(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.sm),
      child: async.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
        ),
        error: (e, _) => Text('Could not load this report: $e', style: AppTypography.bodyFor(context)),
        data: (report) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: report.title,
              subtitle: kind == TableReportKind.supplierLedger ? 'Today' : '$dates · ${report.rows.length} ${report.rows.length == 1 ? 'row' : 'rows'}',
            ),
            const SizedBox(height: AppSpacing.sm),
            if (report.rows.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                child: Center(child: Text('Nothing recorded for these dates.', style: AppTypography.bodyMutedFor(context))),
              )
            else
              ReportGrid(report: report),
            if (report.note != null && report.rows.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(report.note!, style: AppTypography.captionFor(context)),
              const SizedBox(height: AppSpacing.xs),
            ],
          ],
        ),
      ),
    );
  }
}

/// A [TableReport] with its columns and rows as they are, ruled like the
/// Brandwise register.
class ReportGrid extends StatelessWidget {
  const ReportGrid({super.key, required this.report});
  final TableReport report;

  @override
  Widget build(BuildContext context) {
    RegisterCell cell(Object? v) => (
          text: switch (v) { null => '', double d => Money.plain(d), _ => '$v' },
          alert: v is num && v < 0,
        );
    final totals = report.totals;
    return RegisterTable(
      columns: [
        for (final c in report.columns)
          RegisterColumn(c.label.toUpperCase(), flex: c.flex, numeric: c.type != ReportCell.text),
      ],
      rows: [for (final r in report.rows) [for (final v in r) cell(v)]],
      totals: totals == null ? null : [for (final v in totals) cell(v)],
    );
  }
}
