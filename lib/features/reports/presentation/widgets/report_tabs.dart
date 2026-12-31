import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/hover/hover.dart';

enum ReportTab { dayWise, monthly, custom }

class ReportTabs extends StatelessWidget {
  const ReportTabs({super.key, required this.selected, required this.onChanged});

  final ReportTab selected;
  final ValueChanged<ReportTab> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceFor(context),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.borderFor(context)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _segment(context, ReportTab.dayWise, 'Day-wise', AppIcons.calendar),
          _segment(context, ReportTab.monthly, 'Monthly', AppIcons.calendarMonth),
          _segment(context, ReportTab.custom, 'Custom', AppIcons.filter),
        ],
      ),
    );
  }

  Widget _segment(BuildContext context, ReportTab tab, String label, AppIconData icon) {
    final isSelected = tab == selected;
    return Material(
      color: isSelected ? AppColors.backgroundFor(context) : Colors.transparent,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      elevation: isSelected ? 1 : 0,
      child: HoverTap(
        onTap: () => onChanged(tab),
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(
                icon,
                size: 15,
                color: isSelected ? AppColors.primary : AppColors.textMutedFor(context),
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: AppTypography.body.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isSelected ? AppColors.primary : AppColors.textSecondaryFor(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
