import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../hover/hover.dart';

/// Label-on-top dropdown, styled to match [AppTextField] so form grids
/// can mix text fields and selects without looking inconsistent.
class AppDropdown<T> extends StatelessWidget {
  const AppDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.itemLabel,
    this.value,
    this.hint,
    this.onChanged,
  });

  final String label;
  final List<T> items;
  final String Function(T) itemLabel;
  final T? value;
  final String? hint;
  final ValueChanged<T?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.label.copyWith(
            color: AppColors.textSecondaryFor(context),
          ),
        ),
        const SizedBox(height: 6),
        HoverTint(
          enabled: onChanged != null,
          cursor: SystemMouseCursors.click,
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AppColors.surfaceFor(context),
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.borderFor(context)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: value,
              isExpanded: true,
              isDense: true,
              dropdownColor: AppColors.surfaceFor(context),
              hint: hint != null
                  ? Text(
                      hint!,
                      style: AppTypography.bodyMuted.copyWith(
                        color: AppColors.textMutedFor(context),
                      ),
                    )
                  : null,
              icon: AppIcon(
                AppIcons.arrowDropDown,
                size: 18,
                color: AppColors.textMutedFor(context),
              ),
              style: AppTypography.body.copyWith(
                color: AppColors.textPrimaryFor(context),
              ),
              items: items
                  .map((item) => DropdownMenuItem<T>(value: item, child: Text(itemLabel(item))))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
          ),
        ),
      ],
    );
  }
}
