import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/format/money.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/data/figure.dart';
import '../../../../shared/widgets/hover/hover.dart';
import '../../../../shared/widgets/layout/app_card.dart';
import '../../../inventory/data/inventory_providers.dart';
import '../../data/dashboard_providers.dart';
import '../../data/models/dashboard_summary_dto.dart';

/// The gold band at the top of the dashboard: the period's sales with
/// bills / average / returns under it, and four facts
/// (purchases, purchase returns, low stock, products) on the right.
/// Every period figure is compared with the equally long period before it.
class DashboardHero extends ConsumerWidget {
  const DashboardHero({super.key});

  static const _pad = AppSpacing.md;
  static double heightFor(double textScale) => 2 * _pad + 34 + 88 * textScale;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final period = ref.watch(dashboardPeriodProvider);
    final snapshot = ref.watch(dashboardSnapshotProvider);
    final summary = ref.watch(dashboardSummaryProvider).valueOrNull;
    final lowStock = ref.watch(inventoryLowStockCountProvider).valueOrNull ?? summary?.lowStockCount;

    return AppCard(
      tone: CardTone.gold,
      padding: const EdgeInsets.all(_pad),
      child: SizedBox(
        height: heightFor(MediaQuery.textScalerOf(context).scale(1)) - 2 * _pad,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(flex: 6, child: _SalesBlock(period: period, snapshot: snapshot)),
            const SizedBox(width: AppSpacing.md),
            Expanded(flex: 6, child: _FactGrid(snapshot: snapshot, summary: summary, lowStock: lowStock)),
          ],
        ),
      ),
    );
  }
}

class _SalesBlock extends ConsumerWidget {
  const _SalesBlock({required this.period, required this.snapshot});
  final DashboardPeriod period;
  final AsyncValue<DashboardPeriodSnapshot> snapshot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fg = AppCard.onColorFor(context, CardTone.gold);
    final dark = AppColors.isDark(context);
    final s = snapshot.valueOrNull;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(children: [
          Text('Sales', style: AppTypography.sectionTitle.copyWith(color: fg)),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: PillTabs<DashboardPeriod>(
                values: DashboardPeriod.values,
                selected: period,
                label: (p) => p.label,
                onSelected: (p) => ref.read(dashboardPeriodProvider.notifier).state = p,
                onGold: !dark,
                onInk: dark,
                dense: true,
              ),
            ),
          ),
        ]),
        if (snapshot.hasError)
          Text('Could not load: ${snapshot.error}',
              maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTypography.body.copyWith(color: fg))
        else
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Figure(
                  s == null ? '—' : Money.inr(s.sales.current, decimals: 0, symbol: false),
                  prefix: '₹',
                  size: 38,
                  color: fg,
                ),
                const SizedBox(width: AppSpacing.sm),
                _DeltaPill(delta: s?.sales.deltaPercent, against: period.previousLabel),
              ]),
            ),
          ),
        Row(
          children: [
            _MiniStat(label: 'Bills', value: s == null ? '—' : '${s.billCount.current.toInt()}'),
            _MiniStat(label: 'Avg bill', value: s == null ? '—' : Money.inr(s.avgBillValue, decimals: 0)),
            _MiniStat(
              label: 'Sales Returns',
              value: s == null ? '—' : Money.inr(s.salesReturns.current, decimals: 0),
            ),
          ],
        ),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(children: [
          Text(label, style: AppTypography.caption.copyWith(color: AppCard.mutedOnFor(context, CardTone.gold))),
          const SizedBox(width: 6),
          Text(value,
              style: AppTypography.body
                  .copyWith(color: AppCard.onColorFor(context, CardTone.gold), fontWeight: FontWeight.w700)),
          const SizedBox(width: AppSpacing.sm),
        ]),
      ),
    );
  }
}

/// "↑ 12% vs previous 7 days" on an ink pill; "—" when nothing to compare.
class _DeltaPill extends StatelessWidget {
  const _DeltaPill({required this.delta, required this.against});
  final double? delta;
  final String against;

  @override
  Widget build(BuildContext context) {
    final d = delta;
    final text = d == null ? '— vs $against' : '${d >= 0 ? '↑' : '↓'} ${d.abs().toStringAsFixed(0)}% vs $against';
    final dark = AppColors.isDark(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: ShapeDecoration(color: dark ? AppColors.primary : AppColors.ink, shape: const StadiumBorder()),
      child: Text(text,
          style: AppTypography.caption
              .copyWith(color: dark ? AppColors.ink : AppColors.cream, fontWeight: FontWeight.w600)),
    );
  }
}

class _FactGrid extends StatelessWidget {
  const _FactGrid({required this.snapshot, required this.summary, required this.lowStock});
  final AsyncValue<DashboardPeriodSnapshot> snapshot;
  final DashboardSummaryDto? summary;
  final int? lowStock;

  static int _stockLevel(int n) => n == 0 ? 0 : (n <= 5 ? 1 : (n <= 15 ? 2 : 3));

  @override
  Widget build(BuildContext context) {
    final s = snapshot.valueOrNull;
    String money(PeriodMetric? m) => m == null ? '—' : Money.inr(m.current, decimals: 0, symbol: false);
    String delta(PeriodMetric? m) {
      final d = m?.deltaPercent;
      return d == null ? '—' : '${d >= 0 ? '↑' : '↓'} ${d.abs().toStringAsFixed(0)}%';
    }

    final cards = [
      _FactTile(
        icon: AppIcons.purchaseBill,
        title: 'Purchases',
        value: money(s?.purchases),
        prefix: '₹',
        trailing: _TrailText(delta(s?.purchases)),
        onTap: () => context.go('/purchase'),
      ),
      _FactTile(
        icon: AppIcons.purchaseReturn,
        title: 'Purchase Returns',
        value: money(s?.purchaseReturns),
        prefix: '₹',
        trailing: _TrailText(delta(s?.purchaseReturns)),
        onTap: () => context.go('/purchase-return'),
      ),
      _FactTile(
        icon: AppIcons.warning,
        iconFill: (lowStock ?? 0) > 0 ? AppColors.chartRose : null,
        title: 'Low Stock',
        value: lowStock == null ? '—' : '$lowStock',
        unit: 'items',
        trailing: LevelDots(
          level: _stockLevel(lowStock ?? 0),
          label: switch (_stockLevel(lowStock ?? 0)) { 0 => 'All good', 1 => 'Low', 2 => 'Medium', _ => 'High' },
          color: AppColors.textPrimaryFor(context),
        ),
        onTap: () => context.go('/inventory'),
      ),
      _FactTile(
        icon: AppIcons.materials,
        title: 'SCM Codes',
        value: summary == null ? '—' : '${summary!.materialCount}',
        trailing: _TrailText(summary == null ? '' : '${summary!.supplierCount} Suppliers'),
        onTap: () => context.go('/material'),
      ),
    ];

    return Column(
      children: [
        Expanded(
            child: Row(children: [Expanded(child: cards[0]), const SizedBox(width: 8), Expanded(child: cards[1])])),
        const SizedBox(height: 8),
        Expanded(
            child: Row(children: [Expanded(child: cards[2]), const SizedBox(width: 8), Expanded(child: cards[3])])),
      ],
    );
  }
}

/// One fact on a line of its own: icon, label over figure, detail on the right.
class _FactTile extends StatelessWidget {
  const _FactTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.trailing,
    required this.onTap,
    this.prefix,
    this.unit,
    this.iconFill,
  });
  final AppIconData icon;
  final String title, value;
  final String? prefix, unit;
  final Widget trailing;
  final VoidCallback onTap;
  final Color? iconFill;

  @override
  Widget build(BuildContext context) => Material(
        color: AppColors.isDark(context) ? AppColors.ink : Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: HoverTap(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(shape: BoxShape.circle, color: iconFill ?? AppColors.primary),
                child: AppIcon(icon, size: 14, color: AppColors.ink),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title,
                        style: AppTypography.caption
                            .copyWith(color: AppColors.textSecondaryFor(context), fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Figure(value, prefix: prefix, unit: unit, size: 22, weight: FontWeight.w500),
                  ]),
                ),
              ),
              const SizedBox(width: 8),
              trailing,
            ]),
          ),
        ),
      );
}

class _TrailText extends StatelessWidget {
  const _TrailText(this.text);
  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: AppTypography.caption.copyWith(color: AppColors.textSecondaryFor(context), fontSize: 12));
}
