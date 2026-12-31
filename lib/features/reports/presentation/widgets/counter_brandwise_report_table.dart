import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/layout/app_card.dart';
import '../../data/counter_brandwise_report_provider.dart';
import '../../data/models/brandwise_report_dto.dart';
import '../../data/models/counter_brandwise_report_dto.dart';

/// On-screen table matching the excise register layout for the Counter
/// Brandwise Report. Identical to BrandwiseReportTable but rows are
/// manufacturers (aggregated brands) instead of individual brands.
class CounterBrandwiseReportTable extends ConsumerWidget {
  const CounterBrandwiseReportTable({super.key});

  static const sizeLabels = ['750ml', '375ml', '180ml', '650ml', '500ml CAN', '330ml CAN', '330ml'];
  static const groupLabels = ['OPENING BALANCE', 'PURCHASE', 'SALE', 'CLOSING BALANCE'];

  // Width dimensions
  static const manufacturerWidth = 270.0;
  static const tpWidth = 60.0;
  static const frozenTotalWidth = manufacturerWidth + tpWidth; // 330.0
  static const sizeColWidth = 54.0;
  static const groupSepWidth = 2.0;
  static const middleManufacturerWidth = 200.0;

  // Row heights
  static const groupHeaderH = 36.0;
  static const sizeHeaderH = 28.0;
  static const headerTotalH = groupHeaderH + sizeHeaderH; // 64.0
  static const categoryH = 30.0;
  static const dataRowH = 30.0;
  static const subtotalH = 32.0;

  static const scrollableWidth = (sizeColWidth * 28) + (groupSepWidth * 4) + middleManufacturerWidth;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportAsync = ref.watch(counterBrandwiseReportProvider);
    final isDark = AppColors.isDark(context);

    return AppCard(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          reportAsync.when(
            loading: () => const SectionHeader(title: 'Counter Brandwise Stock Report', subtitle: 'Loading…'),
            error: (e, _) => SectionHeader(title: 'Counter Brandwise Stock Report', subtitle: 'Error: $e'),
            data: (report) {
              final totalItems = report.categories.fold<int>(0, (s, c) => s + c.items.where((x) => !x.isTpContinuation).length);
              return SectionHeader(
                title: 'Counter Brandwise Stock Report',
                subtitle: '${_fmtDate(report.reportDate)} · $totalItems manufacturer${totalItems == 1 ? '' : 's'}',
              );
            },
          ),
          const SizedBox(height: AppSpacing.sm),
          reportAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
            error: (_, __) => const SizedBox.shrink(),
            data: (report) {
              final totalItems = report.categories.fold<int>(0, (s, c) => s + c.items.where((x) => !x.isTpContinuation).length);
              if (totalItems == 0) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  child: Center(child: Text('No data for this date.', style: AppTypography.bodyMuted)),
                );
              }
              return ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.md),
                child: _FrozenColumnTable(
                  isDark: isDark,
                  report: report,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  String _fmtDate(DateTime d) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${d.day.toString().padLeft(2, '0')}-${months[d.month - 1]}-${d.year}';
  }
}

// ---------------------------------------------------------------------------
//  Interactive Frozen-column table widget with row highlight support
// ---------------------------------------------------------------------------

class _FrozenColumnTable extends StatefulWidget {
  const _FrozenColumnTable({required this.isDark, required this.report});

  final bool isDark;
  final CounterBrandwiseReportDto report;

  @override
  State<_FrozenColumnTable> createState() => _FrozenColumnTableState();
}

class _FrozenColumnTableState extends State<_FrozenColumnTable> {
  String? _selectedRowKey;

  // Constants
  static const _tpW = CounterBrandwiseReportTable.tpWidth;
  static const _frozenW = CounterBrandwiseReportTable.frozenTotalWidth;
  static const _sizeW = CounterBrandwiseReportTable.sizeColWidth;
  static const _sepW = CounterBrandwiseReportTable.groupSepWidth;
  /// Size columns: the register's 7, then this report's extra sizes.
  List<String> get _sizeLabels => [...CounterBrandwiseReportTable.sizeLabels, ...widget.report.extraSizes];
  int get _cols => _sizeLabels.length;
  bool get _breakage => widget.report.hasBreakage;
  int get _groups => _breakage ? 5 : 4;
  double get _scrollW => (_sizeW * _cols * _groups) + (_sepW * _groups) + CounterBrandwiseReportTable.middleManufacturerWidth;

  static const _headerH = CounterBrandwiseReportTable.headerTotalH;
  static const _groupH = CounterBrandwiseReportTable.groupHeaderH;
  static const _sizeH = CounterBrandwiseReportTable.sizeHeaderH;
  static const _catH = CounterBrandwiseReportTable.categoryH;
  static const _rowH = CounterBrandwiseReportTable.dataRowH;
  static const _subH = CounterBrandwiseReportTable.subtotalH;

  // Colors
  Color get _tableBorder => widget.isDark ? const Color(0xFF333B50) : const Color(0xFFCFD5E2);
  Color get _cellBorder => widget.isDark ? const Color(0xFF262D3D) : const Color(0xFFE2E6EE);
  Color get _strongBorder => widget.isDark ? const Color(0xFF47526D) : const Color(0xFFB5BDCC);

  Color get _headerBg => widget.isDark ? const Color(0xFF1E263E) : const Color(0xFF3B4872);
  Color get _subHeaderBg => widget.isDark ? const Color(0xFF26304D) : const Color(0xFF4F5D8A);
  Color get _catBg => widget.isDark ? const Color(0xFF2E2616) : const Color(0xFFFBF1DC);
  Color get _subtotalBg => widget.isDark ? const Color(0xFF1C2233) : const Color(0xFFEBF0F8);

  Color _rowBg(bool even) =>
      widget.isDark
          ? (even ? const Color(0xFF161A26) : const Color(0xFF1B2030))
          : (even ? Colors.white : const Color(0xFFF8FAFC));

  Color _rowHighlightBg() =>
      widget.isDark
          ? const Color(0xFF3B82F6).withValues(alpha: 0.28)
          : const Color(0xFF3B82F6).withValues(alpha: 0.12);

  Color _resolveRowBg(String key, bool even) {
    if (_selectedRowKey == key) {
      return _rowHighlightBg();
    }
    return _rowBg(even);
  }

  void _onRowTap(String key) {
    setState(() {
      _selectedRowKey = (_selectedRowKey == key) ? null : key;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: _tableBorder, width: 1),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Frozen Left Panel (Manufacturer Name + T.P. No.) ──
          Container(
            width: _frozenW,
            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(color: _strongBorder, width: 1.5),
              ),
              boxShadow: [
                BoxShadow(
                  color: (widget.isDark ? Colors.black54 : Colors.black12),
                  blurRadius: 5,
                  offset: const Offset(2, 0),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: _buildFrozenColumn(),
            ),
          ),

          // ── Scrollable Right Panel (Quantities) ──
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: _scrollW,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: _buildScrollableColumn(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================================
  //  FROZEN LEFT PANEL
  // =========================================================================

  List<Widget> _buildFrozenColumn() {
    final rows = <Widget>[];

    // ── Header (Full 64px height, vertically centered) ──
    rows.add(Container(
      height: _headerH,
      decoration: BoxDecoration(
        color: _headerBg,
        border: Border(
          bottom: BorderSide(color: _strongBorder, width: 1.5),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: _headerH,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border(right: BorderSide(color: _cellBorder.withValues(alpha: 0.3))),
              ),
              child: const Text(
                'MANUFACTURER',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.6,
                ),
              ),
            ),
          ),
          const SizedBox(
            width: _tpW,
            height: _headerH,
            child: Center(
              child: Text(
                'T.P. No.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ),
        ],
      ),
    ));

    // ── Categories + Data rows ──
    for (final category in widget.report.categories) {
      // Category header
      rows.add(Container(
        height: _catH,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: _catBg,
          border: Border(
            top: BorderSide(color: _strongBorder, width: 1),
            bottom: BorderSide(color: _tableBorder, width: 1),
          ),
        ),
        child: Text(
          category.name,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: widget.isDark ? AppColors.primary : AppColors.primaryInkLight,
            letterSpacing: 1.1,
          ),
        ),
      ));

      // Items
      for (int i = 0; i < category.items.length; i++) {
        final item = category.items[i];
        final rowKey = '${category.name}__$i';
        final isSelected = _selectedRowKey == rowKey;
        // Extra TP rows share their brand's stripe.
        final brandNo = category.items.take(i + 1).where((x) => !x.isTpContinuation).length;
        final bg = _resolveRowBg(rowKey, brandNo.isOdd);

        rows.add(Material(
          color: bg,
          child: InkWell(
            onTap: () => _onRowTap(rowKey),
            hoverColor: widget.isDark
                ? Colors.white.withValues(alpha: 0.04)
                : Colors.black.withValues(alpha: 0.03),
            child: Container(
              height: _rowH,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isSelected ? const Color(0xFF3B82F6).withValues(alpha: 0.5) : _cellBorder,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: _rowH,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        border: Border(right: BorderSide(color: _cellBorder)),
                      ),
                      child: Tooltip(
                        message: item.manufacturerName,
                        waitDuration: const Duration(milliseconds: 300),
                        child: Text(
                          item.isTpContinuation ? '' : item.manufacturerName,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                            color: isSelected
                                ? (widget.isDark ? const Color(0xFF93C5FD) : const Color(0xFF1D4ED8))
                                : (widget.isDark ? const Color(0xFFE2E7F5) : const Color(0xFF1E2538)),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: _tpW,
                    height: _rowH,
                    child: Center(
                      child: Text(
                        item.tpNo ?? '',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.normal,
                          color: isSelected
                              ? (widget.isDark ? const Color(0xFF93C5FD) : const Color(0xFF1D4ED8))
                              : (widget.isDark ? const Color(0xFF8B93AA) : const Color(0xFF8890A4)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
      }

      // Subtotal
      rows.add(Container(
        height: _subH,
        decoration: BoxDecoration(
          color: _subtotalBg,
          border: Border(
            bottom: BorderSide(color: _strongBorder, width: 1.5),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: _subH,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  border: Border(right: BorderSide(color: _cellBorder)),
                ),
                child: Text(
                  'Total',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: widget.isDark ? Colors.white : const Color(0xFF161C2E),
                  ),
                ),
              ),
            ),
            const SizedBox(width: _tpW),
          ],
        ),
      ));
    }

    return rows;
  }

  // =========================================================================
  //  SCROLLABLE RIGHT PANEL (28 size columns across 4 balance groups)
  // =========================================================================

  List<Widget> _buildScrollableColumn() {
    final rows = <Widget>[];

    // ── Tier 1: Group Headers (height 36) ──
    rows.add(SizedBox(
      height: _groupH,
      child: Row(
        children: [
          // OPENING BALANCE
          Container(
            width: _sizeW * _cols,
            height: _groupH,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _headerBg,
              border: Border(bottom: BorderSide(color: _cellBorder.withValues(alpha: 0.3))),
            ),
            child: const Text(
              'OPENING BALANCE',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 0.8,
              ),
            ),
          ),
          Container(width: _sepW, color: _strongBorder),
          // PURCHASE
          Container(
            width: _sizeW * _cols,
            height: _groupH,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _headerBg,
              border: Border(bottom: BorderSide(color: _cellBorder.withValues(alpha: 0.3))),
            ),
            child: const Text(
              'PURCHASE',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 0.8,
              ),
            ),
          ),
          Container(width: _sepW, color: _strongBorder),
          // MANUFACTURER NAME (Middle Column)
          Container(
            width: CounterBrandwiseReportTable.middleManufacturerWidth,
            height: _groupH,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _headerBg,
              border: Border(bottom: BorderSide(color: _cellBorder.withValues(alpha: 0.3))),
            ),
            child: const Text(
              'MANUFACTURER',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 0.8,
              ),
            ),
          ),
          Container(width: _sepW, color: _strongBorder),
          // SALE
          Container(
            width: _sizeW * _cols,
            height: _groupH,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _headerBg,
              border: Border(bottom: BorderSide(color: _cellBorder.withValues(alpha: 0.3))),
            ),
            child: const Text(
              'SALE',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 0.8,
              ),
            ),
          ),
          Container(width: _sepW, color: _strongBorder),
          // BREAKAGE (only on days that have some)
          if (_breakage) Container(
            width: _sizeW * _cols,
            height: _groupH,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _headerBg,
              border: Border(bottom: BorderSide(color: _cellBorder.withValues(alpha: 0.3))),
            ),
            child: const Text(
              'BREAKAGE',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 0.8,
              ),
            ),
          ),
          if (_breakage) Container(width: _sepW, color: _strongBorder),
          // CLOSING BALANCE
          Container(
            width: _sizeW * _cols,
            height: _groupH,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _headerBg,
              border: Border(bottom: BorderSide(color: _cellBorder.withValues(alpha: 0.3))),
            ),
            child: const Text(
              'CLOSING BALANCE',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 0.8,
              ),
            ),
          ),
        ],
      ),
    ));

    // ── Tier 2: Size Sub-Headers (height 28) ──
    rows.add(SizedBox(
      height: _sizeH,
      child: Row(
        children: [
          // Opening sizes
          for (final label in _sizeLabels) _buildSizeHeaderCell(label),
          Container(width: _sepW, color: _strongBorder),
          // Purchase sizes
          for (final label in _sizeLabels) _buildSizeHeaderCell(label),
          Container(width: _sepW, color: _strongBorder),
          // Manufacturer subheader
          Container(
            width: CounterBrandwiseReportTable.middleManufacturerWidth,
            height: _sizeH,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _subHeaderBg,
              border: Border(
                bottom: BorderSide(color: _strongBorder, width: 1.5),
                right: BorderSide(color: _cellBorder.withValues(alpha: 0.25)),
              ),
            ),
            child: Text(
              'MANUFACTURER',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 8.5,
                fontWeight: FontWeight.w700,
                color: widget.isDark ? const Color(0xFFCAD0E5) : Colors.white.withValues(alpha: 0.95),
                letterSpacing: 0.5,
              ),
            ),
          ),
          Container(width: _sepW, color: _strongBorder),
          // Sale sizes
          for (final label in _sizeLabels) _buildSizeHeaderCell(label),
          Container(width: _sepW, color: _strongBorder),
          // Breakage sizes
          if (_breakage) ...[
            for (final label in _sizeLabels) _buildSizeHeaderCell(label),
            Container(width: _sepW, color: _strongBorder),
          ],
          // Closing sizes
          for (final label in _sizeLabels) _buildSizeHeaderCell(label),
        ],
      ),
    ));

    // ── Categories + Data rows ──
    for (final category in widget.report.categories) {
      // Category background strip
      rows.add(Container(
        height: _catH,
        decoration: BoxDecoration(
          color: _catBg,
          border: Border(
            top: BorderSide(color: _strongBorder, width: 1),
            bottom: BorderSide(color: _tableBorder, width: 1),
          ),
        ),
      ));

      // Items
      for (int i = 0; i < category.items.length; i++) {
        final item = category.items[i];
        final rowKey = '${category.name}__$i';
        final isSelected = _selectedRowKey == rowKey;
        // Extra TP rows share their brand's stripe.
        final brandNo = category.items.take(i + 1).where((x) => !x.isTpContinuation).length;
        final bg = _resolveRowBg(rowKey, brandNo.isOdd);

        rows.add(Material(
          color: bg,
          child: InkWell(
            onTap: () => _onRowTap(rowKey),
            hoverColor: widget.isDark
                ? Colors.white.withValues(alpha: 0.04)
                : Colors.black.withValues(alpha: 0.03),
            child: SizedBox(
              height: _rowH,
              child: Row(
                children: [
                  ..._buildQtyGroup(item.openingBalance, groupIndex: 0, bg: bg, isRowSelected: isSelected),
                  ..._buildQtyGroup(item.purchase, groupIndex: 1, bg: bg, isRowSelected: isSelected),
                  Container(width: _sepW, color: _strongBorder),
                  // Middle Manufacturer column cell
                  Container(
                    width: CounterBrandwiseReportTable.middleManufacturerWidth,
                    height: _rowH,
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: bg,
                      border: Border(
                        bottom: BorderSide(
                          color: isSelected ? const Color(0xFF3B82F6).withValues(alpha: 0.5) : _cellBorder,
                        ),
                        right: BorderSide(color: _cellBorder),
                      ),
                    ),
                    child: Tooltip(
                      message: item.manufacturerName,
                      waitDuration: const Duration(milliseconds: 300),
                      child: Text(
                        item.isTpContinuation ? '' : item.manufacturerName,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                          color: isSelected
                              ? (widget.isDark ? const Color(0xFF93C5FD) : const Color(0xFF1D4ED8))
                              : (widget.isDark ? const Color(0xFFE2E7F5) : const Color(0xFF1E2538)),
                        ),
                      ),
                    ),
                  ),
                  ..._buildQtyGroup(item.sale, groupIndex: 1, bg: bg, isRowSelected: isSelected),
                  if (_breakage)
                    ..._buildQtyGroup(item.breakage, groupIndex: 1, bg: bg, isRowSelected: isSelected),
                  ..._buildQtyGroup(item.closingBalance, groupIndex: 1, bg: bg, isRowSelected: isSelected),
                ],
              ),
            ),
          ),
        ));
      }

      // Subtotal
      rows.add(SizedBox(
        height: _subH,
        child: Row(
          children: [
            ..._buildQtyGroup(category.subtotal.openingBalance, groupIndex: 0, bg: _subtotalBg, bold: true),
            ..._buildQtyGroup(category.subtotal.purchase, groupIndex: 1, bg: _subtotalBg, bold: true),
            Container(width: _sepW, color: _strongBorder),
            Container(
              width: CounterBrandwiseReportTable.middleManufacturerWidth,
              height: _subH,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: _subtotalBg,
                border: Border(
                  bottom: BorderSide(color: _strongBorder, width: 1.5),
                  right: BorderSide(color: _cellBorder),
                ),
              ),
              child: Text(
                'Total',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: widget.isDark ? Colors.white : const Color(0xFF161C2E),
                ),
              ),
            ),
            ..._buildQtyGroup(category.subtotal.sale, groupIndex: 1, bg: _subtotalBg, bold: true),
            if (_breakage)
              ..._buildQtyGroup(category.subtotal.breakage, groupIndex: 1, bg: _subtotalBg, bold: true),
            ..._buildQtyGroup(category.subtotal.closingBalance, groupIndex: 1, bg: _subtotalBg, bold: true),
          ],
        ),
      ));
    }

    return rows;
  }

  Widget _buildSizeHeaderCell(String label) {
    return Container(
      width: _sizeW,
      height: _sizeH,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 1),
      decoration: BoxDecoration(
        color: _subHeaderBg,
        border: Border(
          bottom: BorderSide(color: _strongBorder, width: 1.5),
          right: BorderSide(color: _cellBorder.withValues(alpha: 0.25)),
        ),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 7.5,
          fontWeight: FontWeight.w600,
          color: widget.isDark ? const Color(0xFFCAD0E5) : Colors.white.withValues(alpha: 0.95),
        ),
      ),
    );
  }

  // ── Helper to build 7 quantity cells for a balance group ──
  List<Widget> _buildQtyGroup(
    BrandwiseSizeQty qty, {
    required int groupIndex,
    required Color bg,
    bool bold = false,
    bool isRowSelected = false,
  }) {
    final bottomBorder = bold
        ? BorderSide(color: _strongBorder, width: 1.5)
        : BorderSide(
            color: isRowSelected ? const Color(0xFF3B82F6).withValues(alpha: 0.5) : _cellBorder,
          );

    return [
      if (groupIndex > 0) Container(width: _sepW, color: _strongBorder),
      for (int i = 0; i < _cols; i++)
        Container(
          width: _sizeW,
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            color: bg,
            border: Border(
              bottom: bottomBorder,
              right: BorderSide(color: _cellBorder.withValues(alpha: 0.6)),
            ),
          ),
          child: Text(
            qty.at(i, widget.report.extraSizes) == 0 ? '' : '${qty.at(i, widget.report.extraSizes)}',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: bold
                  ? FontWeight.w800
                  : (isRowSelected ? FontWeight.w700 : FontWeight.w500),
              fontFeatures: const [FontFeature.tabularFigures()],
              color: bold
                  ? (widget.isDark ? Colors.white : const Color(0xFF151B2B))
                  : (isRowSelected
                      ? (widget.isDark ? const Color(0xFF93C5FD) : const Color(0xFF1D4ED8))
                      : (widget.isDark ? const Color(0xFFCFD5E8) : const Color(0xFF333B50))),
            ),
          ),
        ),
    ];
  }
}
