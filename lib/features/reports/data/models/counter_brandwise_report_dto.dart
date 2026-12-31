import 'brandwise_report_dto.dart';

/// One row in the counter brandwise register — a single manufacturer
/// with all its brands' quantities aggregated into 4 balance blocks.
class CounterBrandwiseReportItemDto {
  const CounterBrandwiseReportItemDto({
    required this.manufacturerName,
    this.tpNo,
    this.isTpContinuation = false,
    required this.openingBalance,
    required this.purchase,
    required this.sale,
    this.breakage = BrandwiseSizeQty.zero,
    required this.closingBalance,
  });

  final String manufacturerName;
  final String? tpNo;

  /// Extra row for a second (third…) TP of the same brand on the same day:
  /// carries only that TP's purchase; the brand name is left blank.
  final bool isTpContinuation;
  final BrandwiseSizeQty openingBalance;
  final BrandwiseSizeQty purchase;
  final BrandwiseSizeQty sale;
  /// Broken bottles: off the stock, but never part of Sale.
  final BrandwiseSizeQty breakage;
  final BrandwiseSizeQty closingBalance;

  factory CounterBrandwiseReportItemDto.fromJson(Map<String, dynamic> json) {
    return CounterBrandwiseReportItemDto(
      manufacturerName: json['manufacturerName'] as String,
      tpNo: json['tpNo'] as String?,
      isTpContinuation: json['isTpContinuation'] == true,
      openingBalance: BrandwiseSizeQty.fromJson(json['openingBalance'] as Map<String, dynamic>),
      purchase: BrandwiseSizeQty.fromJson(json['purchase'] as Map<String, dynamic>),
      sale: BrandwiseSizeQty.fromJson(json['sale'] as Map<String, dynamic>),
      closingBalance: BrandwiseSizeQty.fromJson(json['closingBalance'] as Map<String, dynamic>),
    );
  }
}

/// A product category section (Fermented / Mild Beer / Wine)
/// with its list of manufacturer rows and computed subtotals.
class CounterBrandwiseCategoryDto {
  const CounterBrandwiseCategoryDto({
    required this.name,
    required this.items,
    required this.subtotal,
  });

  final String name;
  final List<CounterBrandwiseReportItemDto> items;
  final CounterBrandwiseCategorySubtotal subtotal;

  factory CounterBrandwiseCategoryDto.fromJson(Map<String, dynamic> json) {
    final itemsJson = json['items'] as List<dynamic>? ?? const [];
    final items = itemsJson
        .map((e) => CounterBrandwiseReportItemDto.fromJson(e as Map<String, dynamic>))
        .toList();

    CounterBrandwiseCategorySubtotal subtotal;
    if (json['subtotal'] != null) {
      subtotal = CounterBrandwiseCategorySubtotal.fromJson(json['subtotal'] as Map<String, dynamic>);
    } else {
      subtotal = CounterBrandwiseCategorySubtotal.compute(items);
    }

    return CounterBrandwiseCategoryDto(name: json['name'] as String, items: items, subtotal: subtotal);
  }
}

/// Subtotals for a category section.
class CounterBrandwiseCategorySubtotal {
  const CounterBrandwiseCategorySubtotal({
    required this.openingBalance,
    required this.purchase,
    required this.sale,
    this.breakage = BrandwiseSizeQty.zero,
    required this.closingBalance,
  });

  final BrandwiseSizeQty openingBalance;
  final BrandwiseSizeQty purchase;
  final BrandwiseSizeQty sale;
  /// Broken bottles: off the stock, but never part of Sale.
  final BrandwiseSizeQty breakage;
  final BrandwiseSizeQty closingBalance;

  factory CounterBrandwiseCategorySubtotal.compute(List<CounterBrandwiseReportItemDto> items) {
    var ob = BrandwiseSizeQty.zero;
    var pu = BrandwiseSizeQty.zero;
    var sa = BrandwiseSizeQty.zero;
    var br = BrandwiseSizeQty.zero;
    var cb = BrandwiseSizeQty.zero;
    for (final item in items) {
      ob = ob + item.openingBalance;
      pu = pu + item.purchase;
      sa = sa + item.sale;
      br = br + item.breakage;
      cb = cb + item.closingBalance;
    }
    return CounterBrandwiseCategorySubtotal(openingBalance: ob, purchase: pu, sale: sa, breakage: br, closingBalance: cb);
  }

  factory CounterBrandwiseCategorySubtotal.fromJson(Map<String, dynamic> json) {
    return CounterBrandwiseCategorySubtotal(
      openingBalance: BrandwiseSizeQty.fromJson(json['openingBalance'] as Map<String, dynamic>),
      purchase: BrandwiseSizeQty.fromJson(json['purchase'] as Map<String, dynamic>),
      sale: BrandwiseSizeQty.fromJson(json['sale'] as Map<String, dynamic>),
      closingBalance: BrandwiseSizeQty.fromJson(json['closingBalance'] as Map<String, dynamic>),
    );
  }
}

/// Top-level report.
class CounterBrandwiseReportDto {
  const CounterBrandwiseReportDto({
    required this.reportDate,
    required this.licenseHeader,
    required this.categories,
    this.extraSizes = const [],
  });

  /// Sizes outside the 7 register columns used by this report.
  final List<String> extraSizes;

  final DateTime reportDate;
  final String licenseHeader;
  final List<CounterBrandwiseCategoryDto> categories;

  /// Whether the Breakage columns are needed: only on days that have some.
  bool get hasBreakage => categories.any((c) => c.subtotal.breakage.total != 0);

  factory CounterBrandwiseReportDto.fromJson(Map<String, dynamic> json) {
    final cats = (json['categories'] as List<dynamic>? ?? const [])
        .map((e) => CounterBrandwiseCategoryDto.fromJson(e as Map<String, dynamic>))
        .toList();
    return CounterBrandwiseReportDto(
      reportDate: DateTime.parse(json['reportDate'] as String),
      licenseHeader: (json['licenseHeader'] as String?) ?? 'COUNTER BRANDWISE STOCK REPORT',
      categories: cats,
    );
  }
}
