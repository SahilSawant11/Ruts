import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';

/// Colours of the Brandwise register, shared by every report table.
class RegisterColors {
  RegisterColors.of(BuildContext context) : dark = AppColors.isDark(context);
  final bool dark;

  Color get tableBorder => dark ? const Color(0xFF333B50) : const Color(0xFFCFD5E2);
  Color get cellBorder => dark ? const Color(0xFF262D3D) : const Color(0xFFE2E6EE);
  Color get strongBorder => dark ? const Color(0xFF47526D) : const Color(0xFFB5BDCC);
  Color get header => dark ? const Color(0xFF1E263E) : const Color(0xFF3B4872);
  Color get total => dark ? const Color(0xFF1C2233) : const Color(0xFFEBF0F8);
  Color get text => dark ? const Color(0xFFE2E7F5) : const Color(0xFF1E2538);
  Color row(int i) => dark
      ? (i.isEven ? const Color(0xFF161A26) : const Color(0xFF1B2030))
      : (i.isEven ? Colors.white : const Color(0xFFF8FAFC));
}

class RegisterColumn {
  const RegisterColumn(this.label, {this.flex = 2, this.numeric = false, this.strong = false});
  final String label;
  final int flex;
  final bool numeric;

  /// The column people look for first (item, net amount).
  final bool strong;
}

/// One cell: its text, and whether it needs attention (a loss, a shortage).
typedef RegisterCell = ({String text, bool alert});

/// A plain table ruled like the Brandwise register: navy header, a line
/// around every cell and a tinted Total row.
class RegisterTable extends StatelessWidget {
  const RegisterTable({super.key, required this.columns, required this.rows, this.totals, this.maxHeight = 560});

  final List<RegisterColumn> columns;
  final List<List<RegisterCell>> rows;
  final List<RegisterCell>? totals;
  final double maxHeight;

  @override
  Widget build(BuildContext context) {
    final c = RegisterColors.of(context);
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.6);
    final units = columns.fold<int>(0, (s, x) => s + x.flex);

    return LayoutBuilder(builder: (context, box) {
      final width = math.max(box.maxWidth, units * 41.0 * scale);
      final widths = [for (final x in columns) (width - 2) * x.flex / units];

      return ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Container(
            width: width,
            decoration: BoxDecoration(
              border: Border.all(color: c.tableBorder),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _labelRow(c, widths, 36 * scale),
                ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: maxHeight),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: rows.length,
                    itemBuilder: (_, i) =>
                        _HoverRow(color: c.row(i), child: _cells(c, rows[i], widths, 30 * scale)),
                  ),
                ),
                if (totals != null) _totalRow(c, totals!, widths, 34 * scale),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _labelRow(RegisterColors c, List<double> widths, double height) => Container(
        decoration: BoxDecoration(
            color: c.header,
            border: Border(bottom: BorderSide(color: c.strongBorder, width: 1.5))),
        child: Row(children: [
          for (final (i, x) in columns.indexed)
            Container(
              width: widths[i],
              height: height,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              alignment: x.numeric ? Alignment.centerRight : Alignment.centerLeft,
              decoration: _rule(c, i, header: true),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(x.label,
                    maxLines: 1,
                    style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: Colors.white)),
              ),
            ),
        ]),
      );

  BoxDecoration _rule(RegisterColors c, int i, {bool header = false}) => BoxDecoration(
        border: Border(
          right: i == columns.length - 1
              ? BorderSide.none
              : BorderSide(color: header ? c.cellBorder.withValues(alpha: .25) : c.cellBorder),
        ),
      );

  Widget _totalRow(RegisterColors c, List<RegisterCell> cells, List<double> widths, double height) =>
      Container(
        decoration: BoxDecoration(
            color: c.total, border: Border(top: BorderSide(color: c.strongBorder, width: 1.5))),
        child: _cells(c, cells, widths, height, bold: true),
      );

  Widget _cells(RegisterColors c, List<RegisterCell> cells, List<double> widths, double height,
      {bool bold = false}) {
    return Row(children: [
      for (final (i, x) in columns.indexed)
        () {
          final cell = cells[i];
          final style = TextStyle(
            fontSize: 11.5,
            fontFeatures: const [FontFeature.tabularFigures()],
            fontWeight: bold ? FontWeight.w800 : (x.strong ? FontWeight.w700 : FontWeight.w500),
            color: cell.alert ? AppColors.danger : c.text,
          );
          final text = Text(cell.text, maxLines: 1, overflow: TextOverflow.ellipsis, style: style);
          return Container(
            width: widths[i],
            height: height,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: x.numeric ? Alignment.centerRight : Alignment.centerLeft,
            decoration: _rule(c, i),
            child: x.numeric
                // A cut-off amount would read as a wrong one: shrink instead.
                ? FittedBox(fit: BoxFit.scaleDown, child: text)
                : cell.text.length > 14
                    ? Tooltip(message: cell.text, waitDuration: const Duration(milliseconds: 500), child: text)
                    : text,
          );
        }(),
    ]);
  }
}

class _HoverRow extends StatefulWidget {
  const _HoverRow({required this.color, required this.child});
  final Color color;
  final Widget child;
  @override
  State<_HoverRow> createState() => _HoverRowState();
}

class _HoverRowState extends State<_HoverRow> {
  bool _on = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
        onEnter: (_) => setState(() => _on = true),
        onExit: (_) => setState(() => _on = false),
        child: Container(
          decoration: BoxDecoration(
            color: _on ? AppColors.primarySoftFor(context) : widget.color,
            border: Border(bottom: BorderSide(color: RegisterColors.of(context).cellBorder)),
          ),
          child: widget.child,
        ),
      );
}
