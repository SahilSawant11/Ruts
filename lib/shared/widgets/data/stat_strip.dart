import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';

/// Small totals in one line, for inside a filter card. The last one is the
/// headline and stands on the gold field.
class StatStrip extends StatelessWidget {
  const StatStrip({super.key, required this.stats, this.alignment = WrapAlignment.end});

  final List<({String label, String value})> stats;
  final WrapAlignment alignment;

  @override
  Widget build(BuildContext context) => Wrap(
        alignment: alignment,
        spacing: AppSpacing.xs,
        runSpacing: AppSpacing.xs,
        children: [
          for (final (i, s) in stats.indexed)
            Container(
              constraints: const BoxConstraints(minWidth: 72),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: i == stats.length - 1 ? AppColors.goldFieldFor(context) : AppColors.surfaceAltFor(context),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.label,
                      maxLines: 1,
                      style: AppTypography.caption.copyWith(fontSize: 10.5, color: AppColors.textSecondaryFor(context))),
                  const SizedBox(height: 2),
                  Text(s.value,
                      maxLines: 1,
                      style: AppTypography.figure(
                          size: 20, weight: FontWeight.w600, color: AppColors.textPrimaryFor(context))),
                ],
              ),
            ),
        ],
      );
}
