// Shops' own registers come in many layouts; opening stock must read them
// all, and must never quietly misread one.
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_app/features/masters/data/master_import_service.dart';
import 'package:pos_app/features/onboarding/data/opening_stock_service.dart';
import 'package:pos_app/shared/import/spreadsheet_reader.dart';

import 'support/test_env.dart';

void main() {
  Map<String, int> read(List<List<String>> rows, [List<String>? problems]) => {
        for (final r in OpeningStockService.parseRows(rows, problems: problems))
          '${r.category}|${r.name}|${r.packing}': r.qty,
      };

  test('old .xls register: headings on both halves, a blank column, 330ml twice', () async {
    final env = await TestEnv.create();
    addTearDown(env.dispose);
    final problems = <String>[];
    final rows = await OpeningStockService(env.db, env.masters, MasterImportService(env.masters))
        .readSheet(XFile('test/fixtures/brandwise_two_sided.xls'), problems: problems);
    expect(problems, isEmpty);
    expect({for (final r in rows) '${r.category}|${r.name}|${r.packing}': r.qty}, {
      'Fermented Beer|Alpha Strong Beer .|650 ML': 28,
      'Fermented Beer|Alpha Strong Beer .|500 ML (CAN)': 94,
      'Fermented Beer|Alpha Strong Beer .|330 ML (CAN)': 21,
      'Fermented Beer|Beta Strong Beer. .|650 ML': 300,
      'Fermented Beer|Beta Strong Beer. .|500 ML (CAN)': 391,
      'Fermented Beer|Beta Strong Beer. .|330 ML': 25,
      'Mild Beer|Delta Lager .|650 ML': 66,
      'Mild Beer|Delta Lager .|500 ML (CAN)': 132,
      'Wine|Epsilon Red Wine|750 ML': 26,
      'Wine|Epsilon Red Wine|375 ML': 52,
      'Wine|Epsilon Red Wine|330 ML': 80,
      'Wine|Café Blanc ₹|750 ML': 14,
    });
  });

  test('titles above, sizes without ml, litres, closing before sale, other heading words', () {
    final problems = <String>[];
    expect(
      read([
        ['My Shop'],
        ['Licence 123'],
        [],
        ['Sr', 'Particulars', 'Closing Stock', '', '', 'Sale', ''],
        ['', '', '750', '1 Ltr', 'CAN 500', '750', '650 ML.'],
        ['', 'WINE'],
        ['1', 'Red One', '5', '2', '-', '1', ''],
        ['2', 'Never Stocked', '', '', '', '', ''],
        ['', 'Total', '5', '2', '', '1', ''],
        ['', 'STRONG BEER', '0', '0', '0', '0', '0'],
        ['3', 'Bull', '', '', '1,248', '', ''],
      ], problems),
      {'Wine|Red One|750 ML': 5, 'Wine|Red One|1000 ML': 2, 'Strong Beer|Bull|500 ML (CAN)': 1248},
    );
    expect(problems, isEmpty);
  });

  test('a brand with blank cells is not taken for a section', () {
    expect(
      read([
        ['Brand Name', 'Closing Balance'],
        ['', '650ml'],
        ['MILD BEER'],
        ['One', '3'],
        ['Tuborg Ice Draft'],
        ['Two', '4'],
      ]),
      {'Mild Beer|One|650 ML': 3, 'Mild Beer|Two|650 ML': 4},
    );
  });

  test("a section that doesn't add up to its own total is reported", () {
    final problems = <String>[];
    read([
      ['Brand Name', 'Closing Balance'],
      ['', '650ml'],
      ['MILD BEER'],
      ['One', '3'],
      ['Total', '9'],
    ], problems);
    expect(problems.single, contains('says 9, but its rows add up to 3'));
  });

  test('when no row can be used, the message says why', () {
    expect(
      () => read([
        ['Brand Name', 'Closing Balance'],
        ['', '650ml'],
        ['One', '3'],
      ]),
      throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('Row 3: "One" is above the first'))),
    );
  });

  test('a plain list may have titles above its headings', () {
    final rows = OpeningStockService.parseRows([
      ['Stock on 1 Jan'],
      [],
      ['Item Name', 'Size', 'Qty'],
      ['One', '650 ML', '7'],
    ]);
    expect((rows.single.name, rows.single.packing, rows.single.qty, rows.single.rowNumber), ('One', '650 ML', 7, 4));
  });

  test('.xlsx: formula cells give their result, and every sheet is read', () {
    final zip = Archive();
    void add(String name, String xml) {
      final b = utf8.encode(xml);
      zip.addFile(ArchiveFile(name, b.length, b));
    }

    add('xl/workbook.xml',
        '<workbook xmlns:r="x"><sheets><sheet name="Notes" r:id="a"/><sheet name="Stock" r:id="b"/></sheets></workbook>');
    add('xl/_rels/workbook.xml.rels',
        '<Relationships><Relationship Id="a" Target="worksheets/s1.xml"/><Relationship Id="b" Target="worksheets/s2.xml"/></Relationships>');
    add('xl/sharedStrings.xml', '<sst><si><t>Item</t></si><si><r><t>Re</t></r><r><t>d</t></r></si></sst>');
    add('xl/worksheets/s1.xml', '<worksheet><sheetData/></worksheet>');
    add('xl/worksheets/s2.xml',
        '<worksheet><sheetData><row r="2"><c r="A2" t="s"><v>0</v></c><c r="C2" t="inlineStr"><is><t>Qty</t></is></c></row>'
        '<row r="3"><c r="A3" t="s"><v>1</v></c><c r="C3"><f>A1+B1</f><v>12.0</v></c></row></sheetData></worksheet>');
    final sheets = SpreadsheetReader.readXlsx(ZipEncoder().encodeBytes(zip));
    expect(sheets.map((s) => s.name), ['Notes', 'Stock']);
    expect(sheets.last.rows, [
      <String>[],
      ['Item', '', 'Qty'],
      ['Red', '', '12'],
    ]);
  });

  test('a damaged .xls is refused in plain words', () {
    final bytes = File('test/fixtures/brandwise_two_sided.xls').readAsBytesSync();
    expect(() => SpreadsheetReader.readXls(bytes.sublist(0, 1024)), throwsFormatException);
  });
}
