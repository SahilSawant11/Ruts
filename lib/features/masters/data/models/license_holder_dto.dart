/// Permit holder master row. [category] is [LicenseHolderDto.licenseHolder]
/// (has a permit, joins the per-bill rotation) or
/// [LicenseHolderDto.frequentBuyer] (name only, never rotates).
class LicenseHolderDto {
  const LicenseHolderDto({
    required this.id,
    required this.permitNo,
    required this.name,
    this.issuedDate,
    this.expiryDate,
    this.whereGranted,
    this.city,
    this.validity = lifetime,
    this.address,
    this.contactNo,
    this.remark,
    this.category = licenseHolder,
    this.createdAt,
    this.updatedAt,
  });

  static const licenseHolder = 'License Holder';
  static const frequentBuyer = 'Frequent Buyer';
  static const categories = [licenseHolder, frequentBuyer];

  static const oneTime = 'One Time';
  static const lifetime = 'Lifetime';
  static const validities = [oneTime, lifetime];

  final String id;
  final String permitNo;
  final String name;
  final String? issuedDate;
  final String? expiryDate;
  final String? whereGranted;
  final String? city;
  final String validity;
  final String? address;
  final String? contactNo;
  final String? remark;
  final String category;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  bool get isFrequentBuyer => category == frequentBuyer;
  bool get isOneTime => validity == oneTime;

  /// Good through the whole of its expiry day. A date we can't read never
  /// blocks a permit.
  bool isExpiredOn(DateTime day) {
    final d = parsePermitDate(expiryDate);
    return d != null && DateTime(day.year, day.month, day.day).isAfter(d);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'permitNo': permitNo,
        'name': name,
        'issuedDate': issuedDate,
        'expiryDate': expiryDate,
        'whereGranted': whereGranted,
        'city': city,
        'validity': validity,
        'address': address,
        'contactNo': contactNo,
        'remark': remark,
        'category': category,
        'createdAt': createdAt?.toIso8601String(),
        'updatedAt': updatedAt?.toIso8601String(),
      };

  factory LicenseHolderDto.fromJson(Map<String, dynamic> json) => LicenseHolderDto(
        id: json['id'] as String? ?? json['permitNo'] as String? ?? '',
        permitNo: json['permitNo'] as String? ?? '',
        name: json['name'] as String? ?? '',
        issuedDate: json['issuedDate'] as String?,
        expiryDate: json['expiryDate'] as String?,
        whereGranted: json['whereGranted'] as String?,
        city: json['city'] as String?,
        validity: json['validity'] as String? ?? lifetime,
        address: json['address'] as String?,
        contactNo: json['contactNo'] as String?,
        remark: json['remark'] as String?,
        category: json['category'] as String? ?? licenseHolder,
        createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt'] as String) : null,
        updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt'] as String) : null,
      );

  LicenseHolderDto copyWith({
    String? id,
    String? permitNo,
    String? name,
    String? issuedDate,
    String? expiryDate,
    String? whereGranted,
    String? city,
    String? validity,
    String? address,
    String? contactNo,
    String? remark,
    String? category,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LicenseHolderDto(
      id: id ?? this.id,
      permitNo: permitNo ?? this.permitNo,
      name: name ?? this.name,
      issuedDate: issuedDate ?? this.issuedDate,
      expiryDate: expiryDate ?? this.expiryDate,
      whereGranted: whereGranted ?? this.whereGranted,
      city: city ?? this.city,
      validity: validity ?? this.validity,
      address: address ?? this.address,
      contactNo: contactNo ?? this.contactNo,
      remark: remark ?? this.remark,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

const _months = ['jan', 'feb', 'mar', 'apr', 'may', 'jun', 'jul', 'aug', 'sep', 'oct', 'nov', 'dec'];

/// 24-Mar-2030, the way permits write dates.
String formatPermitDate(DateTime d) {
  final m = _months[d.month - 1];
  return '${d.day.toString().padLeft(2, '0')}-${m[0].toUpperCase()}${m.substring(1)}-${d.year}';
}

/// Reads a permit date as people type it: 24-Mar-2030, 24/03/2030,
/// 24.3.30 or 2030-03-24. Null when it isn't a real date.
DateTime? parsePermitDate(String? raw) {
  final parts = (raw ?? '')
      .trim()
      .toLowerCase()
      .replaceFirst(RegExp(r't\d.*$'), '') // 2030-03-24T00:00
      .split(RegExp(r'[-/. ]+'))
      .where((p) => p.isNotEmpty).toList();
  if (parts.length < 3) return null;
  final yearFirst = parts[0].length == 4;
  final day = int.tryParse(yearFirst ? parts[2] : parts[0]);
  final year = int.tryParse(yearFirst ? parts[0] : parts[2]);
  final monthText = parts[1];
  final month = int.tryParse(monthText) ??
      (monthText.length < 3 ? 0 : _months.indexOf(monthText.substring(0, 3)) + 1);
  if (day == null || year == null || month < 1 || month > 12) return null;
  final d = DateTime(year < 100 ? 2000 + year : year, month, day);
  return d.month == month && d.day == day ? d : null;
}
