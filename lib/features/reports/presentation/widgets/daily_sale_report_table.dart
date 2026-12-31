import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/widgets/data/register_table.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/layout/app_card.dart';
import '../../data/reports_providers.dart';

/// Matches the client's real SCM DailySaleReport export exactly:
/// Sale Date | SCM Code | Brand Name | Size | Qty (Case) |
/// Qty (Loose Bottle) — one row per material, aggregated across the
/// selected date range, with a totals row at the bottom.
class DailySaleReportTable extends ConsumerWidget {
  const DailySaleReportTable({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportAsync = ref.watch(salesReportProvider);

    return AppCard(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          reportAsync.when(
            loading: () => const SectionHeader(title: 'SCM Daily Sale Report', subtitle: 'Loading…'),
            error: (error, _) => SectionHeader(title: 'SCM Daily Sale Report', subtitle: 'Could not load: $error'),
            data: (report) => SectionHeader(
              title: 'SCM Daily Sale Report',
              subtitle: '${_fmt(report.fromDate)} to ${_fmt(report.toDate)} · ${report.items.length} item${report.items.length == 1 ? '' : 's'}',
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          reportAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
            error: (_, __) => const SizedBox.shrink(),
            data: (report) {
              if (report.items.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  child: Center(child: Text('No sales in this date range.', style: AppTypography.bodyMuted)),
                );
              }
              RegisterCell t(Object v) => (text: '$v', alert: false);
              return RegisterTable(
                columns: const [
                  RegisterColumn('SR', flex: 1),
                  RegisterColumn('SCM CODE'),
                  RegisterColumn('MANUFACTURER'),
                  RegisterColumn('BRAND NAME', flex: 4, strong: true),
                  RegisterColumn('SIZE'),
                  RegisterColumn('QTY (CASE)', numeric: true),
                  RegisterColumn('QTY (LOOSE BOTTLE)', flex: 3, numeric: true),
                ],
                rows: [
                  for (final (n, i) in report.items.indexed)
                    [
                      t(n + 1), t(i.materialId), t(i.manufacturer.isEmpty ? '—' : i.manufacturer),
                      t(i.materialName), t(i.packing ?? '—'), t(i.qtyCase), t(i.qtyLoose),
                    ],
                ],
                totals: [t(''), t(''), t(''), t('Total'), t(''), t(report.totalQtyCase), t(report.totalQtyLoose)],
              );
            },
          ),
        ],
      ),
    );
  }

  String _fmt(DateTime d) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${d.day.toString().padLeft(2, '0')}-${months[d.month - 1]}-${d.year}';
  }
}
