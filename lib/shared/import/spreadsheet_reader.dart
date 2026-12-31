import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:xml/xml.dart';

/// One worksheet as plain text cells, laid out exactly as Excel shows them.
typedef SheetRows = ({String name, List<List<String>> rows});

/// Reads the cell values of old (.xls) and new (.xlsx) Excel files. Formula
/// cells give the result Excel last saved, not the formula.
abstract final class SpreadsheetReader {
  static bool isXls(Uint8List b) => b.length > 512 && b[0] == 0xD0 && b[1] == 0xCF && b[2] == 0x11 && b[3] == 0xE0;
  static bool isZip(Uint8List b) => b.length > 4 && b[0] == 0x50 && b[1] == 0x4B;

  // ── .xlsx ────────────────────────────────────────────────────────────

  static List<SheetRows> readXlsx(Uint8List bytes) {
    final zip = ZipDecoder().decodeBytes(bytes);
    XmlDocument? part(String path) {
      final f = zip.files.where((f) => f.name == path).firstOrNull;
      return f == null ? null : XmlDocument.parse(utf8.decode(f.content as List<int>, allowMalformed: true));
    }

    Iterable<XmlElement> all(XmlNode n, String name) =>
        n.descendants.whereType<XmlElement>().where((e) => e.name.local == name);
    // Phonetic guides (rPh) are not part of the cell's text.
    String text(XmlElement e) => all(e, 't')
        .where((t) => !t.ancestors.whereType<XmlElement>().any((a) => a.name.local == 'rPh'))
        .map((t) => t.innerText)
        .join();

    final workbook = part('xl/workbook.xml');
    if (workbook == null) throw const FormatException('This file is not an Excel workbook.');
    final rels = part('xl/_rels/workbook.xml.rels');
    final targets = {
      if (rels != null)
        for (final r in all(rels, 'Relationship')) r.getAttribute('Id'): r.getAttribute('Target') ?? '',
    };
    final sst = part('xl/sharedStrings.xml');
    final strings = [if (sst != null) for (final si in all(sst, 'si')) text(si)];

    final out = <SheetRows>[];
    for (final s in all(workbook, 'sheet')) {
      final id = s.attributes.where((a) => a.name.local == 'id').firstOrNull?.value;
      final target = targets[id] ?? '';
      final sheet = part(target.startsWith('/') ? target.substring(1) : 'xl/$target');
      if (sheet == null) continue;
      final grid = _Grid();
      var r = -1;
      for (final row in all(sheet, 'row')) {
        r = (int.tryParse(row.getAttribute('r') ?? '') ?? r + 2) - 1;
        var c = -1;
        for (final cell in row.childElements.where((e) => e.name.local == 'c')) {
          c = _column(cell.getAttribute('r')) ?? c + 1;
          final v = cell.childElements.where((e) => e.name.local == 'v').firstOrNull?.innerText ?? '';
          final value = switch (cell.getAttribute('t')) {
            's' => strings.elementAtOrNull(int.tryParse(v) ?? -1) ?? '',
            'inlineStr' => text(cell),
            'str' => v,
            'b' => v == '1' ? 'true' : 'false',
            'e' => v,
            _ => double.tryParse(v) == null ? v : _number(double.parse(v)),
          };
          grid.set(r, c, value);
        }
      }
      out.add((name: s.getAttribute('name') ?? '', rows: grid.rows));
    }
    return out;
  }

  /// "AB12" → 27.
  static int? _column(String? ref) {
    final letters = RegExp(r'^[A-Z]+').stringMatch(ref ?? '');
    if (letters == null) return null;
    return letters.codeUnits.fold<int>(0, (n, u) => n * 26 + u - 64) - 1;
  }

  // ── .xls (Excel 97–2003) ─────────────────────────────────────────────

  static const _unreadable = FormatException('Caskly could not read this old Excel file (.xls). Open it in Excel, choose '
      'File → Save As → Excel Workbook (.xlsx), and import that copy.');

  static List<SheetRows> readXls(Uint8List bytes) {
    try {
      return _readBiff(_workbookStream(bytes));
    } on RangeError {
      throw _unreadable;
    }
  }

  /// The "Workbook" stream inside the compound file.
  static Uint8List _workbookStream(Uint8List b) {
    final d = ByteData.sublistView(b);
    int u16(int o) => d.getUint16(o, Endian.little);
    int u32(int o) => d.getUint32(o, Endian.little);
    const last = 0xFFFFFFFA; // this and above mark ends and free sectors
    final size = 1 << u16(30), miniSize = 1 << u16(32);
    int at(int sector) => (sector + 1) * size;

    final fatSectors = <int>[for (var i = 0; i < 109; i++) u32(76 + i * 4)].where((s) => s < last).toList();
    var next = u32(68);
    for (var n = u32(72); n > 0 && next < last; n--) {
      for (var i = 0; i < size ~/ 4 - 1; i++) {
        final s = u32(at(next) + i * 4);
        if (s < last) fatSectors.add(s);
      }
      next = u32(at(next) + size - 4);
    }
    final fat = [for (final s in fatSectors) for (var i = 0; i < size ~/ 4; i++) u32(at(s) + i * 4)];

    Uint8List chain(int start) {
      final out = BytesBuilder();
      var s = start;
      for (var n = 0; s < last; n++) {
        if (n > fat.length) throw _unreadable; // a loop in a damaged file
        out.add(Uint8List.sublistView(b, at(s), math.min(at(s) + size, b.length)));
        s = fat[s];
      }
      return out.toBytes();
    }

    final dir = chain(u32(48));
    final dd = ByteData.sublistView(dir);
    int? rootStart, start, length;
    for (var o = 0; o + 128 <= dir.length; o += 128) {
      final n = dd.getUint16(o + 64, Endian.little);
      if (n < 2 || n > 64) continue;
      final name = String.fromCharCodes([for (var i = 0; i < n - 2; i += 2) dd.getUint16(o + i, Endian.little)]);
      if (dir[o + 66] == 5) rootStart = dd.getUint32(o + 116, Endian.little);
      if (name == 'Workbook' && dir[o + 66] == 2) {
        start = dd.getUint32(o + 116, Endian.little);
        length = dd.getUint32(o + 120, Endian.little);
      }
    }
    if (start == null || length == null || rootStart == null) throw _unreadable;
    if (length >= u32(56)) return Uint8List.sublistView(chain(start), 0, length);

    // Small files live in the mini stream.
    final mini = chain(rootStart), miniFat = ByteData.sublistView(chain(u32(60)));
    final out = BytesBuilder();
    for (var s = start, n = 0; s < last; n++) {
      if (n > miniFat.lengthInBytes ~/ 4) throw _unreadable;
      out.add(Uint8List.sublistView(mini, s * miniSize, (s + 1) * miniSize));
      s = miniFat.getUint32(s * 4, Endian.little);
    }
    return Uint8List.sublistView(out.toBytes(), 0, length);
  }

  static List<SheetRows> _readBiff(Uint8List b) {
    final d = ByteData.sublistView(b);
    int u16(int o) => d.getUint16(o, Endian.little);
    int u32(int o) => d.getUint32(o, Endian.little);
    double f64(int o) => d.getFloat64(o, Endian.little);

    if (u16(0) != 0x809 || u16(4) != 0x600) throw _unreadable;
    final sheets = <({String name, int offset})>[];
    var strings = const <String>[];
    final xfFormat = <int>[];
    final dateFormats = <int>{for (var i = 14; i <= 17; i++) i, 22};
    var epoch = DateTime.utc(1899, 12, 30);

    for (var o = 0; o + 4 <= b.length;) {
      final type = u16(o), len = u16(o + 2), p = o + 4;
      o = p + len;
      if (type == 0x0A) break;
      switch (type) {
        case 0x2F:
          throw const FormatException('This Excel file has a password. Remove the password in Excel, then import it.');
        case 0x22:
          if (u16(p) == 1) epoch = DateTime.utc(1904);
        case 0x85:
          if (b[p + 5] == 0) sheets.add((name: _chars(b, p + 7, b[p + 6]), offset: u32(p)));
        case 0x41E:
          final format = _chars(b, p + 4, u16(p + 2)).toLowerCase().replaceAll(RegExp(r'"[^"]*"|\[[^\]]*\]|\\.'), '');
          if (format.contains('d') && format.contains('m') || format.contains('yy')) dateFormats.add(u16(p));
        case 0xE0:
          xfFormat.add(u16(p + 2));
        case 0xFC:
          final parts = [Uint8List.sublistView(b, p, p + len)];
          while (o + 4 <= b.length && u16(o) == 0x3C) {
            parts.add(Uint8List.sublistView(b, o + 4, o + 4 + u16(o + 2)));
            o += 4 + u16(o + 2);
          }
          strings = _SharedStrings(parts).read();
      }
    }

    String number(double v, int xf) {
      if (xf < xfFormat.length && dateFormats.contains(xfFormat[xf])) {
        final t = epoch.add(Duration(days: v.floor()));
        return '${t.day}/${t.month}/${t.year}';
      }
      return _number(v);
    }

    double rk(int v) {
      final double n;
      if (v & 2 != 0) {
        n = (v.toSigned(32) >> 2).toDouble();
      } else {
        n = (ByteData(8)..setUint32(4, v & 0xFFFFFFFC, Endian.little)).getFloat64(0, Endian.little);
      }
      return v & 1 != 0 ? n / 100 : n;
    }

    final out = <SheetRows>[];
    for (final s in sheets) {
      final grid = _Grid();
      var depth = 0; // charts inside a sheet have their own begin and end
      (int, int)? pending; // a formula whose text result comes next
      for (var o = s.offset; o + 4 <= b.length;) {
        final type = u16(o), len = u16(o + 2), p = o + 4;
        o = p + len;
        if (type == 0x809) depth++;
        if (type == 0x0A && --depth == 0) break;
        if (depth != 1) continue;
        switch (type) {
          case 0xFD:
            grid.set(u16(p), u16(p + 2), strings[u32(p + 6)]);
          case 0x203:
            grid.set(u16(p), u16(p + 2), number(f64(p + 6), u16(p + 4)));
          case 0x27E:
            grid.set(u16(p), u16(p + 2), number(rk(u32(p + 6)), u16(p + 4)));
          case 0xBD:
            for (var q = p + 4, c = u16(p + 2); q + 6 <= p + len - 2; q += 6, c++) {
              grid.set(u16(p), c, number(rk(u32(q + 2)), u16(q)));
            }
          case 0x204:
            grid.set(u16(p), u16(p + 2), _chars(b, p + 8, u16(p + 6)));
          case 0x06:
            if (u16(p + 12) != 0xFFFF) {
              grid.set(u16(p), u16(p + 2), number(f64(p + 6), u16(p + 4)));
            } else if (b[p + 6] == 0) {
              pending = (u16(p), u16(p + 2));
            }
          case 0x207:
            if (pending case (final r, final c)) grid.set(r, c, _chars(b, p + 2, u16(p)));
            pending = null;
        }
      }
      out.add((name: s.name, rows: grid.rows));
    }
    return out;
  }

  /// [n] characters after a flag byte: one byte each, or two if flagged.
  static String _chars(Uint8List b, int o, int n) => b[o] & 1 == 0
      ? String.fromCharCodes(b, o + 1, o + 1 + n)
      : String.fromCharCodes([for (var i = 0; i < n; i++) b[o + 1 + i * 2] | b[o + 2 + i * 2] << 8]);

  static String _number(double v) => v == v.roundToDouble() && v.abs() < 1e15 ? v.toInt().toString() : v.toString();
}

/// The workbook's text table, which Excel cuts into several records.
class _SharedStrings {
  _SharedStrings(this._parts);
  final List<Uint8List> _parts;
  int _part = 0, _pos = 0;

  int _byte() {
    while (_pos >= _parts[_part].length) {
      _part++;
      _pos = 0;
    }
    return _parts[_part][_pos++];
  }

  int _u16() => _byte() | _byte() << 8;
  int _u32() => _u16() | _u16() << 16;

  List<String> read() {
    _u32();
    final count = _u32();
    return [for (var i = 0; i < count; i++) _string()];
  }

  String _string() {
    final n = _u16();
    final flags = _byte();
    final runs = flags & 8 != 0 ? _u16() : 0;
    final extra = flags & 4 != 0 ? _u32() : 0;
    var wide = flags & 1 != 0;
    final units = <int>[];
    while (units.length < n) {
      // Text continued in the next record starts with its own width flag.
      if (_pos >= _parts[_part].length) {
        _part++;
        _pos = 0;
        wide = _byte() & 1 != 0;
      }
      units.add(wide ? _u16() : _byte());
    }
    for (var i = 0; i < runs * 4 + extra; i++) {
      _byte();
    }
    return String.fromCharCodes(units);
  }
}

class _Grid {
  final rows = <List<String>>[];

  void set(int r, int c, String value) {
    if (value.isEmpty) return;
    while (rows.length <= r) {
      rows.add(<String>[]);
    }
    while (rows[r].length <= c) {
      rows[r].add('');
    }
    rows[r][c] = value.trim();
  }
}
