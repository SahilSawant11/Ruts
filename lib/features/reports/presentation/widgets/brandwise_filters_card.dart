import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/buttons/named_buttons.dart';
import '../../../../shared/widgets/layout/app_card.dart';
import '../../data/brandwise_report_provider.dart';
import '../../data/counter_brandwise_report_provider.dart';
import '../../../../shared/widgets/hover/hover.dart';
import 'brandwise_stats.dart';

/// Single date picker + Generate button for the brandwise report.
class BrandwiseFiltersCard extends ConsumerStatefulWidget {
  const BrandwiseFiltersCard({super.key, this.trailingAction});

  final Widget? trailingAction;

  @override
  ConsumerState<BrandwiseFiltersCard> createState() => _BrandwiseFiltersCardState();
}

class _BrandwiseFiltersCardState extends ConsumerState<BrandwiseFiltersCard> {
  DateTime? _pendingDate;
  DateTime? _lastSynced;

  String _fmt(DateTime d) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${d.day.toString().padLeft(2, '0')}-${months[d.month - 1]}-${d.year}';
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _pendingDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    setState(() => _pendingDate = picked);
  }

  void _generate() {
    if (_pendingDate == null) return;
    ref.read(brandwiseReportDateProvider.notifier).state = _pendingDate!;
    // Same date as before → the provider wouldn't rebuild on its own, so
    // purchases/sales made since the last Generate would be missing.
    ref.invalidate(brandwiseReportProvider);
    ref.invalidate(counterBrandwiseReportProvider);
  }

  @override
  Widget build(BuildContext context) {
    final current = ref.watch(brandwiseReportDateProvider);

    if (_lastSynced != current) {
      _lastSynced = current;
      _pendingDate = current;
    }

    final mode = ref.watch(brandwiseViewModeProvider);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'Filters',
            trailing: Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _modeToggle(context, mode),
                if (widget.trailingAction != null) widget.trailingAction!,
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(
                width: 190,
                child: _dateField('REPORT DATE', _pendingDate ?? current),
              ),
              const SizedBox(width: AppSpacing.md),
              PrimaryButton(label: 'Generate', icon: AppIcons.search, onPressed: _generate),
              const SizedBox(width: AppSpacing.md),
              _showAllToggle(context),
              const SizedBox(width: AppSpacing.md),
              const Expanded(child: BrandwiseStats()),
            ],
          ),
        ],
      ),
    );
  }

  /// Off: only brands in stock (or moved that day). On: every active
  /// material, even at zero. Inactive materials never show.
  Widget _showAllToggle(BuildContext context) {
    final on = ref.watch(brandwiseShowAllProvider);
    return Tooltip(
      message: on ? 'Showing every active material, even with no stock' : 'Showing only materials in stock',
      child: HoverTap(
        onTap: () => ref.read(brandwiseShowAllProvider.notifier).state = !on,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: on ? AppColors.primary.withValues(alpha: 0.10) : AppColors.surfaceFor(context),
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: on ? AppColors.primary : AppColors.borderFor(context)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(
                on ? AppIcons.checkCircle : AppIcons.liquorBottle,
                size: 15,
                color: on ? AppColors.primary : AppColors.textMutedFor(context),
              ),
              const SizedBox(width: 6),
              Text(
                'Show all materials',
                style: AppTypography.body.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: on ? AppColors.primary : AppColors.textSecondaryFor(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _modeToggle(BuildContext context, BrandwiseViewMode currentMode) {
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
          _modeSegment(
            context,
            mode: BrandwiseViewMode.brandwise,
            label: 'Brandwise',
            icon: AppIcons.liquorBottle,
            isSelected: currentMode == BrandwiseViewMode.brandwise,
          ),
          _modeSegment(
            context,
            mode: BrandwiseViewMode.counterBrandwise,
            label: 'Counter Brandwise',
            icon: AppIcons.storefront,
            isSelected: currentMode == BrandwiseViewMode.counterBrandwise,
          ),
        ],
      ),
    );
  }

  Widget _modeSegment(
    BuildContext context, {
    required BrandwiseViewMode mode,
    required String label,
    required AppIconData icon,
    required bool isSelected,
  }) {
    return Material(
      color: isSelected ? AppColors.backgroundFor(context) : Colors.transparent,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      elevation: isSelected ? 1 : 0,
      child: HoverTap(
        onTap: () => ref.read(brandwiseViewModeProvider.notifier).state = mode,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
                  fontSize: 13,
                  color: isSelected ? AppColors.primary : AppColors.textSecondaryFor(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dateField(String label, DateTime value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.label),
        const SizedBox(height: 6),
        HoverTap(
          onTap: _pickDate,
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
            decoration: BoxDecoration(
              color: AppColors.surfaceFor(context),
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: AppColors.borderFor(context)),
            ),
            child: Row(
              children: [
                AppIcon(AppIcons.calendar, size: 15, color: AppColors.textMutedFor(context)),
                const SizedBox(width: 8),
                Text(
                  _fmt(value),
                  style: AppTypography.body.copyWith(color: AppColors.textPrimaryFor(context)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
