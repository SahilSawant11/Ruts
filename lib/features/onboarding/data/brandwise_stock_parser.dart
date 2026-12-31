import 'opening_stock_service.dart';

/// Reads the excise "BRANDWISE STOCK REPORT" register (the same layout
/// Caskly's own Brandwise report exports): brand rows grouped under
/// category headers, with OPENING BALANCE / PURCHASE / SALE / CLOSING
/// BALANCE groups, each split into size columns (750ml … 330ml).
///
/// Every brand × size that has a number anywhere in the row becomes a
/// product; its quantity is the CLOSING BALANCE figure (blank = 0), so
/// sold-out brands still get added and can be purchased on day one.
///
/// The register has no SCM codes or MRPs. Products get a stable code made
/// from brand + size (so re-importing matches the same products) and no
/// price; the owner sets prices in Masters before billing.
abstract final class BrandwiseStockParser {
  /// Returns null when [rows] aren't a brandwise register, so the caller
  /// can fall back to a plain one-row-per-product sheet.
  ///
  /// Shops' registers differ, so nothing depends on fixed positions: titles
  /// may sit above the headings, columns may be blank or repeated, a size may
  /// appear twice in a group (330ml for wine and for beer), and the section
  /// name may be printed once or on both halves of the page.
  static List<ClosingStockRow>? tryParse(List<List<String>> rows, {List<String>? problems}) {
    for (var r = 0; r < rows.length && r < 30; r++) {
      final closing = rows[r].indexWhere((c) => _norm(c).contains('closing'));
      if (closing < 0) continue;
      final sizeRow = _findSizeRow(rows, r, closing);
      if (sizeRow != null) return _read(rows, r, closing, sizeRow, problems);
    }
    return null;
  }

  /// The row under the headings with the most size labels.
  static int? _findSizeRow(List<List<String>> rows, int headerRow, int closingCol) {
    int? best;
    var most = 0;
    for (var r = headerRow; r < rows.length && r <= headerRow + 6; r++) {
      final n = [for (var c = closingCol; c < rows[r].length; c++) if (_sizeAt(rows[r], c) != null) c].length;
      if (n > most) {
        most = n;
        best = r;
      }
    }
    return best;
  }

  static List<ClosingStockRow> _read(
      List<List<String>> rows, int headerRow, int closingCol, int sizeRow, List<String>? problems) {
    final header = rows[headerRow], sizes = rows[sizeRow];
    // The closing group runs to the next heading, if there is one.
    var end = sizes.length;
    for (var c = closingCol + 1; c < header.length; c++) {
      if (header[c].trim().isNotEmpty && _sizeAt(header, c) == null) {
        end = c;
        break;
      }
    }
    final closingBySize = <String, List<int>>{};
    final allBySize = <String, List<int>>{}; // opening, purchase, sale too
    for (var c = 0; c < sizes.length; c++) {
      final size = _sizeAt(sizes, c);
      if (size == null) continue;
      allBySize.putIfAbsent(size, () => []).add(c);
      if (c >= closingCol && c < end) closingBySize.putIfAbsent(size, () => []).add(c);
    }
    final brandCol = _findBrandCol(rows, headerRow, sizeRow, closingCol);

    final out = <ClosingStockRow>[];
    var category = '';
    var afterTotal = true;
    final running = <int, double>{}; // closing column → sum since the last total
    for (var r = sizeRow + 1; r < rows.length; r++) {
      final row = rows[r];
      final filled = {for (final v in row) if (v.trim().isNotEmpty) v.trim()};
      if (filled.isEmpty) continue;
      final hasNumber = filled.any((v) => _num(v) != null);

      // The same words in one or more cells and no numbers: a section
      // heading ("FERMENTED BEER"), or a brand whose cells are all blank.
      if (!hasNumber && filled.map(_norm).toSet().length == 1) {
        final label = filled.first;
        if (afterTotal || _isSection(label)) {
          category = _titleCase(label);
          running.clear();
          afterTotal = false;
        }
        continue;
      }
      final brand = _at(row, brandCol);
      // A heading whose number cells hold zeros.
      if (_isSection(brand) && row.every((v) => (_num(v) ?? 0) == 0)) {
        category = _titleCase(brand);
        running.clear();
        afterTotal = false;
        continue;
      }
      if (_norm(brand).contains('total')) {
        if (!_norm(brand).contains('grand') && !afterTotal) _checkTotal(r, row, closingBySize, running, category, problems);
        running.clear();
        afterTotal = true;
        continue;
      }
      if (brand.isEmpty || _num(brand) != null) continue;
      afterTotal = false;

      for (final MapEntry(key: size, value: cols) in closingBySize.entries) {
        for (final c in cols) {
          running[c] = (running[c] ?? 0) + (_num(_at(row, c)) ?? 0);
        }
        if (!allBySize[size]!.any((c) => (_num(_at(row, c)) ?? 0) != 0 || _isJunk(_at(row, c)))) continue;
        final bad = cols.map((c) => _at(row, c)).where(_isJunk).firstOrNull;
        final qty = cols.fold<double>(0, (sum, c) => sum + (_num(_at(row, c)) ?? 0));
        if (bad != null || qty != qty.roundToDouble()) {
          problems?.add('Row ${r + 1}: "$brand" $size closing "${bad ?? qty}" is not a whole number of bottles.');
          continue;
        }
        if (qty < 0) {
          problems?.add('Row ${r + 1}: "$brand" $size closing stock can\'t be negative.');
          continue;
        }
        if (category.isEmpty) {
          problems?.add('Row ${r + 1}: "$brand" is above the first category heading, so its category is unknown.');
          continue;
        }
        out.add(ClosingStockRow(
          rowNumber: r + 1,
          code: codeFor(brand, size),
          name: brand,
          category: category,
          packing: size,
          saleRate: 0,
          qty: qty.round(),
        ));
      }
    }
    return out;
  }

  /// The brand column: the one headed Brand / Item / Particulars, else the
  /// column left of the closing group with the most words in it.
  static int _findBrandCol(List<List<String>> rows, int headerRow, int sizeRow, int closingCol) {
    for (var r = headerRow; r <= sizeRow; r++) {
      final c = rows[r].indexWhere((v) => RegExp(r'^(nameof)?(the)?(brand|item|product|particular)').hasMatch(_norm(v)));
      if (c >= 0) return c;
    }
    var best = 0, most = 0;
    for (var c = 0; c < closingCol; c++) {
      final words = {
        for (final row in rows.skip(sizeRow + 1))
          if (_at(row, c).isNotEmpty && _num(_at(row, c)) == null) _at(row, c),
      }.length;
      if (words > most) {
        most = words;
        best = c;
      }
    }
    return best;
  }

  /// The register's own section total is the check that every row and column
  /// was read.
  static void _checkTotal(int r, List<String> row, Map<String, List<int>> closingBySize, Map<int, double> running,
      String category, List<String>? problems) {
    for (final MapEntry(key: size, value: cols) in closingBySize.entries) {
      for (final c in cols) {
        final total = _num(_at(row, c));
        final sum = running[c] ?? 0;
        if (total == null || total == sum) continue;
        problems?.add('Row ${r + 1}: the $category total for $size says ${_plain(total)}, '
            'but its rows add up to ${_plain(sum)}. Please check that section.');
      }
    }
  }

  static bool _isSection(String label) => RegExp(
          r'^(fermented|strong|mild|draught|country|foreign|indian|imported|fortified|red|white)*'
          r'(beers?|wines?|spirits?|liquors?|imfl|whiske?ys?|rums?|vodkas?|brandy|brandies|gins?|rtds?|breezers?)$')
      .hasMatch(_norm(label));

  static bool _isJunk(String v) => v.isNotEmpty && _num(v) == null && !RegExp(r'^[-–—.]+$').hasMatch(v);

  static String _plain(double v) => v == v.roundToDouble() ? '${v.toInt()}' : '$v';

  /// Stable product code from brand + size, e.g. KINGFISHERSTRONG-650,
  /// KINGFISHERSTRONG-500C (C = can).
  static String codeFor(String brand, String packing) {
    final b = brand.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
    final ml = RegExp(r'\d+').firstMatch(packing)?.group(0) ?? '';
    final can = packing.toUpperCase().contains('CAN') ? 'C' : '';
    return '${b.length > 24 ? b.substring(0, 24) : b}-$ml$can';
  }

  /// "500ml (CAN)" → "500 ML (CAN)", "1 Ltr" → "1000 ML" (the app's packing
  /// names); null if the cell isn't a size. A bare number must be a bottle
  /// size that is really sold, so quantities aren't taken for sizes.
  static String? _sizeAt(List<String> row, int c) {
    final v = _at(row, c).toUpperCase().replaceAll(RegExp(r'M\.L\.?'), 'ML').replaceAll(RegExp(r'[\s()\-/]+'), '');
    final m = RegExp(r'^(CANS?|TINS?)?(\d+(?:\.\d+)?)(ML|LTRS?|LITRES?|LITERS?|LT|L)?\.?(CANS?|TINS?)?'
            r'(BTLS?|BOTTLES?|QTS?|PINTS?|NIPS?)?\.?$')
        .firstMatch(v);
    if (m == null) return null;
    final unit = m.group(3);
    final n = double.parse(m.group(2)!);
    final ml = (unit == null || unit == 'ML' ? n : n * 1000).round();
    if (unit == null && !const {2000, 1000, 750, 700, 650, 500, 375, 330, 275, 180, 90, 60}.contains(ml)) return null;
    if (ml < 30 || ml > 60000) return null;
    return '$ml ML${m.group(1) != null || m.group(4) != null ? ' (CAN)' : ''}';
  }

  static String _at(List<String> row, int c) => c < row.length ? row[c].trim() : '';

  static double? _num(String s) => double.tryParse(s.replaceAll(',', '').trim());

  static String _norm(String s) => s.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

  static String _titleCase(String s) => s
      .trim()
      .toLowerCase()
      .split(RegExp(r'\s+'))
      .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
      .join(' ');
}
