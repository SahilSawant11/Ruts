import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/widgets/data/register_table.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/layout/app_card.dart';
import '../../data/reports_providers.dart';

/// License No | Name | Validity | Bills | Qty (Case) | Qty (Bottles) |
/// Amount — one row per license sold against in the selected range,
/// highest quantity first, with a totals row.
class LicenseHolderReportTable extends ConsumerWidget {
  const LicenseHolderReportTable({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportAsync = ref.watch(licenseHolderReportProvider);
    const title = 'License Holder Report';

    return AppCard(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          reportAsync.when(
            loading: () => const SectionHeader(title: title, subtitle: 'Loading…'),
            error: (error, _) => SectionHeader(title: title, subtitle: 'Could not load: $error'),
            data: (report) => SectionHeader(
              title: title,
              subtitle: '${_fmt(report.from)} to ${_fmt(report.to)} · '
                  '${report.rows.length} license${report.rows.length == 1 ? '' : 's'}',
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
              if (report.rows.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  child: Center(
                    child: Text('No sales against a license in this date range.', style: AppTypography.bodyMuted),
                  ),
                );
              }
              RegisterCell t(Object v) => (text: '$v', alert: false);
              return RegisterTable(
                columns: const [
                  RegisterColumn('SR', flex: 1),
                  RegisterColumn('LICENSE NO'),
                  RegisterColumn('NAME', flex: 4, strong: true),
                  RegisterColumn('VALIDITY'),
                  RegisterColumn('BILLS', flex: 1, numeric: true),
                  RegisterColumn('QTY (CASE)', numeric: true),
                  RegisterColumn('QTY (BOTTLES)', numeric: true),
                  RegisterColumn('AMOUNT', numeric: true),
                ],
                rows: [
                  for (final (n, r) in report.rows.indexed)
                    [
                      t(n + 1), t(r.permitNo), t(r.name.isEmpty ? '—' : r.name),
                      t(r.validity.isEmpty ? '—' : r.validity), t(r.bills), t(r.qtyCase), t(r.qtyBottles),
                      t('₹${r.amount.toStringAsFixed(2)}'),
                    ],
                ],
                totals: [
                  t(''), t(''), t('Total'), t(''), t(report.totalBills), t(report.totalQtyCase),
                  t(report.totalQtyBottles), t('₹${report.totalAmount.toStringAsFixed(2)}'),
                ],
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
