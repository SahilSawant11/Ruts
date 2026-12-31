import 'package:flutter/material.dart';

import '../../../../core/format/money.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/buttons/named_buttons.dart';
import '../../../../shared/widgets/layout/app_card.dart';
import '../../data/models/inventory_overview_item.dart';

/// An item opened in Stock Places: its stock, price and where it stands.
class ShopItemDetails extends StatelessWidget {
  const ShopItemDetails({super.key, required this.item, required this.lowAt, required this.places, required this.onClose, this.onMove});
  final InventoryOverviewItem item;
  final int lowAt;
  final List<(String, int)> places;
  final VoidCallback onClose;
  final VoidCallback? onMove;

  @override
  Widget build(BuildContext context) {
    final body = AppTypography.bodyFor(context);
    Widget line(String a, String b) => Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(children: [
            Expanded(child: Text(a, style: AppTypography.captionFor(context))),
            const SizedBox(width: 8),
            Flexible(
                child: Text(b,
                    maxLines: 1, overflow: TextOverflow.ellipsis, style: body.copyWith(fontWeight: FontWeight.w700))),
          ]),
        );
    final (status, color) = item.isOutOfStock
        ? ('Out of stock', AppColors.danger)
        : item.isAtRiskFor(lowAt)
            ? ('Low stock', AppColors.warning)
            : ('In stock', AppColors.success);
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Text(item.name,
                maxLines: 2, overflow: TextOverflow.ellipsis, style: AppTypography.sectionTitleFor(context)),
          ),
          IconButton(
              tooltip: 'Close',
              visualDensity: VisualDensity.compact,
              icon: const AppIcon(AppIcons.close, size: 15),
              onPressed: onClose),
        ]),
        Text('${item.packing} · ${item.category}', style: AppTypography.captionFor(context)),
        const SizedBox(height: AppSpacing.xs),
        Text('${item.qtyOnHand} bottles',
            style: AppTypography.figure(size: 24, weight: FontWeight.w600, color: AppColors.textPrimaryFor(context))),
        Text(status, style: body.copyWith(color: color, fontWeight: FontWeight.w700)),
        for (final (name, qty) in places) line('In $name', '$qty'),
        line('Low-stock level', '$lowAt'),
        line('Selling price', Money.inr(item.saleRate)),
        line('Stock value', Money.inr(item.onHandValue, decimals: 0)),
        line('SCM code', item.materialId),
        if (onMove != null) ...[
          const SizedBox(height: AppSpacing.sm),
          PrimaryButton(label: 'Move', icon: AppIcons.swapHoriz, dense: true, onPressed: onMove),
        ],
      ]),
    );
  }
}
