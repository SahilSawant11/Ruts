import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../hover/hover.dart';

/// A row of tabs in one rounded box; wraps to more lines when narrow.
class SegmentedTabs<T> extends StatelessWidget {
  const SegmentedTabs({
    super.key,
    required this.values,
    required this.label,
    required this.selected,
    required this.onChanged,
  });

  final List<T> values;
  final String Function(T) label;
  final T selected;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceFor(context),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.borderFor(context)),
      ),
      child: Wrap(
        children: [
          for (final v in values)
            Material(
              color: v == selected ? AppColors.backgroundFor(context) : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.sm),
              elevation: v == selected ? 1 : 0,
              child: HoverTap(
                onTap: () => onChanged(v),
                borderRadius: BorderRadius.circular(AppRadius.sm),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 9),
                  child: Text(
                    label(v),
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: v == selected ? AppColors.primary : AppColors.textSecondaryFor(context),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
