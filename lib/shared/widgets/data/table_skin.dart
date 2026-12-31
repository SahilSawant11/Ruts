import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../hover/hover.dart';
import 'register_table.dart';

/// The register look for tables that aren't reports (stock, shelf check):
/// its navy header, faint stripes and a gold totals band.
class TableSkin {
  TableSkin._();

  static const _pad = EdgeInsets.symmetric(horizontal: 12);

  static TextStyle headStyle(BuildContext context) =>
      AppTypography.label.copyWith(fontSize: 10.5, letterSpacing: 0.4, color: Colors.white);

  static Widget header(BuildContext context, Widget row) => Container(
        padding: _pad,
        decoration: BoxDecoration(
          color: RegisterColors.of(context).header,
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: row,
      );

  static Widget row(BuildContext context, int index, Widget row) => HoverTint(
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: _pad,
          decoration: BoxDecoration(
            color: index.isOdd ? AppColors.surfaceFor(context) : null,
            borderRadius: BorderRadius.circular(6),
          ),
          child: row,
        ),
      );

  static Widget totals(BuildContext context, Widget row) => Container(
        margin: const EdgeInsets.only(top: 4),
        padding: _pad,
        decoration: BoxDecoration(
          color: AppColors.goldFieldFor(context),
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: row,
      );
}
