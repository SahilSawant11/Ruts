import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../data/dashboard_providers.dart';
import '../widgets/dashboard_hero.dart';
import '../widgets/recent_transactions_card.dart';
import '../widgets/sales_purchase_line_card.dart';
import '../widgets/top_categories_card.dart';
import '../widgets/top_selling_products_card.dart';
import '../widgets/transaction_activity_heatmap_card.dart';

/// Dashboard in the flat card system, on one grid with one gap:
///  - Gold band: period sales + purchases / returns / low stock / products
///  - Sales & Purchase chart beside the top categories
///  - Recent transactions beside the top selling products
///  - Yearly activity heatmap
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.invalidate(dashboardSummaryProvider);
      ref.invalidate(dashboardSnapshotProvider);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Text grows with the Text size setting, so the row heights do too.
    final scale = MediaQuery.textScalerOf(context).scale(1);
    const gap = SizedBox(width: AppSpacing.sm, height: AppSpacing.sm);
    return LayoutBuilder(builder: (context, box) {
      final lists = 110 + 136 * scale;
      // The chart takes what the other rows leave of the window, so the first
      // three rows fill one screen; the yearly activity follows below.
      final chart = (box.maxHeight - 2 * AppSpacing.sm - DashboardHero.heightFor(scale) - lists - 2 * AppSpacing.sm)
          .clamp(118 + 100 * scale, 360.0);
      Widget row(double height, Widget wide, Widget narrow) => SizedBox(
            height: height,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [Expanded(flex: 13, child: wide), gap, Expanded(flex: 8, child: narrow)],
            ),
          );
      return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const DashboardHero(),
            gap,
            row(chart, const SalesPurchaseLineCard(), const TopCategoriesCard()),
            gap,
            row(lists, const RecentTransactionsCard(), const TopSellingProductsCard()),
            gap,
            const TransactionActivityHeatmapCard(),
          ],
        ),
      );
    });
  }
}
