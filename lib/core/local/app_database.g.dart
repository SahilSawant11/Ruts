// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CachedMaterialsTable extends CachedMaterials
    with TableInfo<$CachedMaterialsTable, CachedMaterial> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedMaterialsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _barcodeMeta =
      const VerificationMeta('barcode');
  @override
  late final GeneratedColumn<String> barcode = GeneratedColumn<String>(
      'barcode', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _manufacturerMeta =
      const VerificationMeta('manufacturer');
  @override
  late final GeneratedColumn<String> manufacturer = GeneratedColumn<String>(
      'manufacturer', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _packingMeta =
      const VerificationMeta('packing');
  @override
  late final GeneratedColumn<String> packing = GeneratedColumn<String>(
      'packing', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _saleRateMeta =
      const VerificationMeta('saleRate');
  @override
  late final GeneratedColumn<double> saleRate = GeneratedColumn<double>(
      'sale_rate', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _taxPercentMeta =
      const VerificationMeta('taxPercent');
  @override
  late final GeneratedColumn<double> taxPercent = GeneratedColumn<double>(
      'tax_percent', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _stockQtyMeta =
      const VerificationMeta('stockQty');
  @override
  late final GeneratedColumn<int> stockQty = GeneratedColumn<int>(
      'stock_qty', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _scmCodeMeta =
      const VerificationMeta('scmCode');
  @override
  late final GeneratedColumn<String> scmCode = GeneratedColumn<String>(
      'scm_code', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _liquorTypeMeta =
      const VerificationMeta('liquorType');
  @override
  late final GeneratedColumn<String> liquorType = GeneratedColumn<String>(
      'liquor_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _counterBrandNameMeta =
      const VerificationMeta('counterBrandName');
  @override
  late final GeneratedColumn<String> counterBrandName = GeneratedColumn<String>(
      'counter_brand_name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _counterBrandIdMeta =
      const VerificationMeta('counterBrandId');
  @override
  late final GeneratedColumn<String> counterBrandId = GeneratedColumn<String>(
      'counter_brand_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _wholesaleRateMeta =
      const VerificationMeta('wholesaleRate');
  @override
  late final GeneratedColumn<double> wholesaleRate = GeneratedColumn<double>(
      'wholesale_rate', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _discountPercentMeta =
      const VerificationMeta('discountPercent');
  @override
  late final GeneratedColumn<double> discountPercent = GeneratedColumn<double>(
      'discount_percent', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _defaultSupplierIdMeta =
      const VerificationMeta('defaultSupplierId');
  @override
  late final GeneratedColumn<String> defaultSupplierId =
      GeneratedColumn<String>('default_supplier_id', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant(''));
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        barcode,
        name,
        manufacturer,
        category,
        packing,
        saleRate,
        taxPercent,
        stockQty,
        scmCode,
        liquorType,
        counterBrandName,
        counterBrandId,
        wholesaleRate,
        discountPercent,
        defaultSupplierId,
        isActive,
        syncStatus,
        createdAt,
        updatedAt,
        lastSyncedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_materials';
  @override
  VerificationContext validateIntegrity(Insertable<CachedMaterial> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('barcode')) {
      context.handle(_barcodeMeta,
          barcode.isAcceptableOrUnknown(data['barcode']!, _barcodeMeta));
    } else if (isInserting) {
      context.missing(_barcodeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('manufacturer')) {
      context.handle(
          _manufacturerMeta,
          manufacturer.isAcceptableOrUnknown(
              data['manufacturer']!, _manufacturerMeta));
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('packing')) {
      context.handle(_packingMeta,
          packing.isAcceptableOrUnknown(data['packing']!, _packingMeta));
    } else if (isInserting) {
      context.missing(_packingMeta);
    }
    if (data.containsKey('sale_rate')) {
      context.handle(_saleRateMeta,
          saleRate.isAcceptableOrUnknown(data['sale_rate']!, _saleRateMeta));
    } else if (isInserting) {
      context.missing(_saleRateMeta);
    }
    if (data.containsKey('tax_percent')) {
      context.handle(
          _taxPercentMeta,
          taxPercent.isAcceptableOrUnknown(
              data['tax_percent']!, _taxPercentMeta));
    } else if (isInserting) {
      context.missing(_taxPercentMeta);
    }
    if (data.containsKey('stock_qty')) {
      context.handle(_stockQtyMeta,
          stockQty.isAcceptableOrUnknown(data['stock_qty']!, _stockQtyMeta));
    }
    if (data.containsKey('scm_code')) {
      context.handle(_scmCodeMeta,
          scmCode.isAcceptableOrUnknown(data['scm_code']!, _scmCodeMeta));
    }
    if (data.containsKey('liquor_type')) {
      context.handle(
          _liquorTypeMeta,
          liquorType.isAcceptableOrUnknown(
              data['liquor_type']!, _liquorTypeMeta));
    }
    if (data.containsKey('counter_brand_name')) {
      context.handle(
          _counterBrandNameMeta,
          counterBrandName.isAcceptableOrUnknown(
              data['counter_brand_name']!, _counterBrandNameMeta));
    }
    if (data.containsKey('counter_brand_id')) {
      context.handle(
          _counterBrandIdMeta,
          counterBrandId.isAcceptableOrUnknown(
              data['counter_brand_id']!, _counterBrandIdMeta));
    }
    if (data.containsKey('wholesale_rate')) {
      context.handle(
          _wholesaleRateMeta,
          wholesaleRate.isAcceptableOrUnknown(
              data['wholesale_rate']!, _wholesaleRateMeta));
    }
    if (data.containsKey('discount_percent')) {
      context.handle(
          _discountPercentMeta,
          discountPercent.isAcceptableOrUnknown(
              data['discount_percent']!, _discountPercentMeta));
    }
    if (data.containsKey('default_supplier_id')) {
      context.handle(
          _defaultSupplierIdMeta,
          defaultSupplierId.isAcceptableOrUnknown(
              data['default_supplier_id']!, _defaultSupplierIdMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedMaterial map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedMaterial(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      barcode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}barcode'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      manufacturer: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}manufacturer'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      packing: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}packing'])!,
      saleRate: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}sale_rate'])!,
      taxPercent: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}tax_percent'])!,
      stockQty: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}stock_qty'])!,
      scmCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}scm_code'])!,
      liquorType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}liquor_type'])!,
      counterBrandName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}counter_brand_name'])!,
      counterBrandId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}counter_brand_id'])!,
      wholesaleRate: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}wholesale_rate'])!,
      discountPercent: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}discount_percent'])!,
      defaultSupplierId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}default_supplier_id'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at']),
    );
  }

  @override
  $CachedMaterialsTable createAlias(String alias) {
    return $CachedMaterialsTable(attachedDatabase, alias);
  }
}

class CachedMaterial extends DataClass implements Insertable<CachedMaterial> {
  final String id;
  final String barcode;
  final String name;
  final String manufacturer;
  final String category;
  final String packing;
  final double saleRate;

  /// VAT % (shown as "VAT %"; was "GST slab").
  final double taxPercent;
  final int stockQty;

  /// The SCM code. Not unique: one SCM code can come with several
  /// barcodes. [id] is the unique key (the SCM code itself for the first
  /// material that uses it, `SCM/barcode` for the others).
  final String scmCode;

  /// Beer only: Mild / Fermented. Empty for everything else.
  final String liquorType;

  /// Counter brand — the bottle the counter sees ("Kingfisher Strong").
  /// Several materials share one. The brandwise register groups by it.
  final String counterBrandName;

  /// Auto-generated `<shop prefix>-0001`, one per counter brand.
  final String counterBrandId;
  final double wholesaleRate;

  /// Discount % applied automatically when the item is billed.
  final double discountPercent;

  /// Supplier id this item usually comes from; pre-fills Purchase.
  final String defaultSupplierId;
  final bool isActive;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? lastSyncedAt;
  const CachedMaterial(
      {required this.id,
      required this.barcode,
      required this.name,
      required this.manufacturer,
      required this.category,
      required this.packing,
      required this.saleRate,
      required this.taxPercent,
      required this.stockQty,
      required this.scmCode,
      required this.liquorType,
      required this.counterBrandName,
      required this.counterBrandId,
      required this.wholesaleRate,
      required this.discountPercent,
      required this.defaultSupplierId,
      required this.isActive,
      required this.syncStatus,
      required this.createdAt,
      required this.updatedAt,
      this.lastSyncedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['barcode'] = Variable<String>(barcode);
    map['name'] = Variable<String>(name);
    map['manufacturer'] = Variable<String>(manufacturer);
    map['category'] = Variable<String>(category);
    map['packing'] = Variable<String>(packing);
    map['sale_rate'] = Variable<double>(saleRate);
    map['tax_percent'] = Variable<double>(taxPercent);
    map['stock_qty'] = Variable<int>(stockQty);
    map['scm_code'] = Variable<String>(scmCode);
    map['liquor_type'] = Variable<String>(liquorType);
    map['counter_brand_name'] = Variable<String>(counterBrandName);
    map['counter_brand_id'] = Variable<String>(counterBrandId);
    map['wholesale_rate'] = Variable<double>(wholesaleRate);
    map['discount_percent'] = Variable<double>(discountPercent);
    map['default_supplier_id'] = Variable<String>(defaultSupplierId);
    map['is_active'] = Variable<bool>(isActive);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  CachedMaterialsCompanion toCompanion(bool nullToAbsent) {
    return CachedMaterialsCompanion(
      id: Value(id),
      barcode: Value(barcode),
      name: Value(name),
      manufacturer: Value(manufacturer),
      category: Value(category),
      packing: Value(packing),
      saleRate: Value(saleRate),
      taxPercent: Value(taxPercent),
      stockQty: Value(stockQty),
      scmCode: Value(scmCode),
      liquorType: Value(liquorType),
      counterBrandName: Value(counterBrandName),
      counterBrandId: Value(counterBrandId),
      wholesaleRate: Value(wholesaleRate),
      discountPercent: Value(discountPercent),
      defaultSupplierId: Value(defaultSupplierId),
      isActive: Value(isActive),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory CachedMaterial.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedMaterial(
      id: serializer.fromJson<String>(json['id']),
      barcode: serializer.fromJson<String>(json['barcode']),
      name: serializer.fromJson<String>(json['name']),
      manufacturer: serializer.fromJson<String>(json['manufacturer']),
      category: serializer.fromJson<String>(json['category']),
      packing: serializer.fromJson<String>(json['packing']),
      saleRate: serializer.fromJson<double>(json['saleRate']),
      taxPercent: serializer.fromJson<double>(json['taxPercent']),
      stockQty: serializer.fromJson<int>(json['stockQty']),
      scmCode: serializer.fromJson<String>(json['scmCode']),
      liquorType: serializer.fromJson<String>(json['liquorType']),
      counterBrandName: serializer.fromJson<String>(json['counterBrandName']),
      counterBrandId: serializer.fromJson<String>(json['counterBrandId']),
      wholesaleRate: serializer.fromJson<double>(json['wholesaleRate']),
      discountPercent: serializer.fromJson<double>(json['discountPercent']),
      defaultSupplierId: serializer.fromJson<String>(json['defaultSupplierId']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'barcode': serializer.toJson<String>(barcode),
      'name': serializer.toJson<String>(name),
      'manufacturer': serializer.toJson<String>(manufacturer),
      'category': serializer.toJson<String>(category),
      'packing': serializer.toJson<String>(packing),
      'saleRate': serializer.toJson<double>(saleRate),
      'taxPercent': serializer.toJson<double>(taxPercent),
      'stockQty': serializer.toJson<int>(stockQty),
      'scmCode': serializer.toJson<String>(scmCode),
      'liquorType': serializer.toJson<String>(liquorType),
      'counterBrandName': serializer.toJson<String>(counterBrandName),
      'counterBrandId': serializer.toJson<String>(counterBrandId),
      'wholesaleRate': serializer.toJson<double>(wholesaleRate),
      'discountPercent': serializer.toJson<double>(discountPercent),
      'defaultSupplierId': serializer.toJson<String>(defaultSupplierId),
      'isActive': serializer.toJson<bool>(isActive),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  CachedMaterial copyWith(
          {String? id,
          String? barcode,
          String? name,
          String? manufacturer,
          String? category,
          String? packing,
          double? saleRate,
          double? taxPercent,
          int? stockQty,
          String? scmCode,
          String? liquorType,
          String? counterBrandName,
          String? counterBrandId,
          double? wholesaleRate,
          double? discountPercent,
          String? defaultSupplierId,
          bool? isActive,
          String? syncStatus,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> lastSyncedAt = const Value.absent()}) =>
      CachedMaterial(
        id: id ?? this.id,
        barcode: barcode ?? this.barcode,
        name: name ?? this.name,
        manufacturer: manufacturer ?? this.manufacturer,
        category: category ?? this.category,
        packing: packing ?? this.packing,
        saleRate: saleRate ?? this.saleRate,
        taxPercent: taxPercent ?? this.taxPercent,
        stockQty: stockQty ?? this.stockQty,
        scmCode: scmCode ?? this.scmCode,
        liquorType: liquorType ?? this.liquorType,
        counterBrandName: counterBrandName ?? this.counterBrandName,
        counterBrandId: counterBrandId ?? this.counterBrandId,
        wholesaleRate: wholesaleRate ?? this.wholesaleRate,
        discountPercent: discountPercent ?? this.discountPercent,
        defaultSupplierId: defaultSupplierId ?? this.defaultSupplierId,
        isActive: isActive ?? this.isActive,
        syncStatus: syncStatus ?? this.syncStatus,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
      );
  CachedMaterial copyWithCompanion(CachedMaterialsCompanion data) {
    return CachedMaterial(
      id: data.id.present ? data.id.value : this.id,
      barcode: data.barcode.present ? data.barcode.value : this.barcode,
      name: data.name.present ? data.name.value : this.name,
      manufacturer: data.manufacturer.present
          ? data.manufacturer.value
          : this.manufacturer,
      category: data.category.present ? data.category.value : this.category,
      packing: data.packing.present ? data.packing.value : this.packing,
      saleRate: data.saleRate.present ? data.saleRate.value : this.saleRate,
      taxPercent:
          data.taxPercent.present ? data.taxPercent.value : this.taxPercent,
      stockQty: data.stockQty.present ? data.stockQty.value : this.stockQty,
      scmCode: data.scmCode.present ? data.scmCode.value : this.scmCode,
      liquorType:
          data.liquorType.present ? data.liquorType.value : this.liquorType,
      counterBrandName: data.counterBrandName.present
          ? data.counterBrandName.value
          : this.counterBrandName,
      counterBrandId: data.counterBrandId.present
          ? data.counterBrandId.value
          : this.counterBrandId,
      wholesaleRate: data.wholesaleRate.present
          ? data.wholesaleRate.value
          : this.wholesaleRate,
      discountPercent: data.discountPercent.present
          ? data.discountPercent.value
          : this.discountPercent,
      defaultSupplierId: data.defaultSupplierId.present
          ? data.defaultSupplierId.value
          : this.defaultSupplierId,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedMaterial(')
          ..write('id: $id, ')
          ..write('barcode: $barcode, ')
          ..write('name: $name, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('category: $category, ')
          ..write('packing: $packing, ')
          ..write('saleRate: $saleRate, ')
          ..write('taxPercent: $taxPercent, ')
          ..write('stockQty: $stockQty, ')
          ..write('scmCode: $scmCode, ')
          ..write('liquorType: $liquorType, ')
          ..write('counterBrandName: $counterBrandName, ')
          ..write('counterBrandId: $counterBrandId, ')
          ..write('wholesaleRate: $wholesaleRate, ')
          ..write('discountPercent: $discountPercent, ')
          ..write('defaultSupplierId: $defaultSupplierId, ')
          ..write('isActive: $isActive, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        barcode,
        name,
        manufacturer,
        category,
        packing,
        saleRate,
        taxPercent,
        stockQty,
        scmCode,
        liquorType,
        counterBrandName,
        counterBrandId,
        wholesaleRate,
        discountPercent,
        defaultSupplierId,
        isActive,
        syncStatus,
        createdAt,
        updatedAt,
        lastSyncedAt
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedMaterial &&
          other.id == this.id &&
          other.barcode == this.barcode &&
          other.name == this.name &&
          other.manufacturer == this.manufacturer &&
          other.category == this.category &&
          other.packing == this.packing &&
          other.saleRate == this.saleRate &&
          other.taxPercent == this.taxPercent &&
          other.stockQty == this.stockQty &&
          other.scmCode == this.scmCode &&
          other.liquorType == this.liquorType &&
          other.counterBrandName == this.counterBrandName &&
          other.counterBrandId == this.counterBrandId &&
          other.wholesaleRate == this.wholesaleRate &&
          other.discountPercent == this.discountPercent &&
          other.defaultSupplierId == this.defaultSupplierId &&
          other.isActive == this.isActive &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class CachedMaterialsCompanion extends UpdateCompanion<CachedMaterial> {
  final Value<String> id;
  final Value<String> barcode;
  final Value<String> name;
  final Value<String> manufacturer;
  final Value<String> category;
  final Value<String> packing;
  final Value<double> saleRate;
  final Value<double> taxPercent;
  final Value<int> stockQty;
  final Value<String> scmCode;
  final Value<String> liquorType;
  final Value<String> counterBrandName;
  final Value<String> counterBrandId;
  final Value<double> wholesaleRate;
  final Value<double> discountPercent;
  final Value<String> defaultSupplierId;
  final Value<bool> isActive;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> rowid;
  const CachedMaterialsCompanion({
    this.id = const Value.absent(),
    this.barcode = const Value.absent(),
    this.name = const Value.absent(),
    this.manufacturer = const Value.absent(),
    this.category = const Value.absent(),
    this.packing = const Value.absent(),
    this.saleRate = const Value.absent(),
    this.taxPercent = const Value.absent(),
    this.stockQty = const Value.absent(),
    this.scmCode = const Value.absent(),
    this.liquorType = const Value.absent(),
    this.counterBrandName = const Value.absent(),
    this.counterBrandId = const Value.absent(),
    this.wholesaleRate = const Value.absent(),
    this.discountPercent = const Value.absent(),
    this.defaultSupplierId = const Value.absent(),
    this.isActive = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedMaterialsCompanion.insert({
    required String id,
    required String barcode,
    required String name,
    this.manufacturer = const Value.absent(),
    required String category,
    required String packing,
    required double saleRate,
    required double taxPercent,
    this.stockQty = const Value.absent(),
    this.scmCode = const Value.absent(),
    this.liquorType = const Value.absent(),
    this.counterBrandName = const Value.absent(),
    this.counterBrandId = const Value.absent(),
    this.wholesaleRate = const Value.absent(),
    this.discountPercent = const Value.absent(),
    this.defaultSupplierId = const Value.absent(),
    this.isActive = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        barcode = Value(barcode),
        name = Value(name),
        category = Value(category),
        packing = Value(packing),
        saleRate = Value(saleRate),
        taxPercent = Value(taxPercent);
  static Insertable<CachedMaterial> custom({
    Expression<String>? id,
    Expression<String>? barcode,
    Expression<String>? name,
    Expression<String>? manufacturer,
    Expression<String>? category,
    Expression<String>? packing,
    Expression<double>? saleRate,
    Expression<double>? taxPercent,
    Expression<int>? stockQty,
    Expression<String>? scmCode,
    Expression<String>? liquorType,
    Expression<String>? counterBrandName,
    Expression<String>? counterBrandId,
    Expression<double>? wholesaleRate,
    Expression<double>? discountPercent,
    Expression<String>? defaultSupplierId,
    Expression<bool>? isActive,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (barcode != null) 'barcode': barcode,
      if (name != null) 'name': name,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (category != null) 'category': category,
      if (packing != null) 'packing': packing,
      if (saleRate != null) 'sale_rate': saleRate,
      if (taxPercent != null) 'tax_percent': taxPercent,
      if (stockQty != null) 'stock_qty': stockQty,
      if (scmCode != null) 'scm_code': scmCode,
      if (liquorType != null) 'liquor_type': liquorType,
      if (counterBrandName != null) 'counter_brand_name': counterBrandName,
      if (counterBrandId != null) 'counter_brand_id': counterBrandId,
      if (wholesaleRate != null) 'wholesale_rate': wholesaleRate,
      if (discountPercent != null) 'discount_percent': discountPercent,
      if (defaultSupplierId != null) 'default_supplier_id': defaultSupplierId,
      if (isActive != null) 'is_active': isActive,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedMaterialsCompanion copyWith(
      {Value<String>? id,
      Value<String>? barcode,
      Value<String>? name,
      Value<String>? manufacturer,
      Value<String>? category,
      Value<String>? packing,
      Value<double>? saleRate,
      Value<double>? taxPercent,
      Value<int>? stockQty,
      Value<String>? scmCode,
      Value<String>? liquorType,
      Value<String>? counterBrandName,
      Value<String>? counterBrandId,
      Value<double>? wholesaleRate,
      Value<double>? discountPercent,
      Value<String>? defaultSupplierId,
      Value<bool>? isActive,
      Value<String>? syncStatus,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? lastSyncedAt,
      Value<int>? rowid}) {
    return CachedMaterialsCompanion(
      id: id ?? this.id,
      barcode: barcode ?? this.barcode,
      name: name ?? this.name,
      manufacturer: manufacturer ?? this.manufacturer,
      category: category ?? this.category,
      packing: packing ?? this.packing,
      saleRate: saleRate ?? this.saleRate,
      taxPercent: taxPercent ?? this.taxPercent,
      stockQty: stockQty ?? this.stockQty,
      scmCode: scmCode ?? this.scmCode,
      liquorType: liquorType ?? this.liquorType,
      counterBrandName: counterBrandName ?? this.counterBrandName,
      counterBrandId: counterBrandId ?? this.counterBrandId,
      wholesaleRate: wholesaleRate ?? this.wholesaleRate,
      discountPercent: discountPercent ?? this.discountPercent,
      defaultSupplierId: defaultSupplierId ?? this.defaultSupplierId,
      isActive: isActive ?? this.isActive,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (barcode.present) {
      map['barcode'] = Variable<String>(barcode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (manufacturer.present) {
      map['manufacturer'] = Variable<String>(manufacturer.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (packing.present) {
      map['packing'] = Variable<String>(packing.value);
    }
    if (saleRate.present) {
      map['sale_rate'] = Variable<double>(saleRate.value);
    }
    if (taxPercent.present) {
      map['tax_percent'] = Variable<double>(taxPercent.value);
    }
    if (stockQty.present) {
      map['stock_qty'] = Variable<int>(stockQty.value);
    }
    if (scmCode.present) {
      map['scm_code'] = Variable<String>(scmCode.value);
    }
    if (liquorType.present) {
      map['liquor_type'] = Variable<String>(liquorType.value);
    }
    if (counterBrandName.present) {
      map['counter_brand_name'] = Variable<String>(counterBrandName.value);
    }
    if (counterBrandId.present) {
      map['counter_brand_id'] = Variable<String>(counterBrandId.value);
    }
    if (wholesaleRate.present) {
      map['wholesale_rate'] = Variable<double>(wholesaleRate.value);
    }
    if (discountPercent.present) {
      map['discount_percent'] = Variable<double>(discountPercent.value);
    }
    if (defaultSupplierId.present) {
      map['default_supplier_id'] = Variable<String>(defaultSupplierId.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedMaterialsCompanion(')
          ..write('id: $id, ')
          ..write('barcode: $barcode, ')
          ..write('name: $name, ')
          ..write('manufacturer: $manufacturer, ')
          ..write('category: $category, ')
          ..write('packing: $packing, ')
          ..write('saleRate: $saleRate, ')
          ..write('taxPercent: $taxPercent, ')
          ..write('stockQty: $stockQty, ')
          ..write('scmCode: $scmCode, ')
          ..write('liquorType: $liquorType, ')
          ..write('counterBrandName: $counterBrandName, ')
          ..write('counterBrandId: $counterBrandId, ')
          ..write('wholesaleRate: $wholesaleRate, ')
          ..write('discountPercent: $discountPercent, ')
          ..write('defaultSupplierId: $defaultSupplierId, ')
          ..write('isActive: $isActive, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedSuppliersTable extends CachedSuppliers
    with TableInfo<$CachedSuppliersTable, CachedSupplier> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedSuppliersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _contactNoMeta =
      const VerificationMeta('contactNo');
  @override
  late final GeneratedColumn<String> contactNo = GeneratedColumn<String>(
      'contact_no', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _vatNoMeta = const VerificationMeta('vatNo');
  @override
  late final GeneratedColumn<String> vatNo = GeneratedColumn<String>(
      'vat_no', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _bankDetailsMeta =
      const VerificationMeta('bankDetails');
  @override
  late final GeneratedColumn<String> bankDetails = GeneratedColumn<String>(
      'bank_details', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _disPercentMeta =
      const VerificationMeta('disPercent');
  @override
  late final GeneratedColumn<double> disPercent = GeneratedColumn<double>(
      'dis_percent', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _openingBalanceMeta =
      const VerificationMeta('openingBalance');
  @override
  late final GeneratedColumn<double> openingBalance = GeneratedColumn<double>(
      'opening_balance', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _balanceTypeMeta =
      const VerificationMeta('balanceType');
  @override
  late final GeneratedColumn<String> balanceType = GeneratedColumn<String>(
      'balance_type', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('Credit'));
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        address,
        contactNo,
        email,
        vatNo,
        bankDetails,
        disPercent,
        openingBalance,
        balanceType,
        syncStatus,
        createdAt,
        updatedAt,
        lastSyncedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_suppliers';
  @override
  VerificationContext validateIntegrity(Insertable<CachedSupplier> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    }
    if (data.containsKey('contact_no')) {
      context.handle(_contactNoMeta,
          contactNo.isAcceptableOrUnknown(data['contact_no']!, _contactNoMeta));
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('vat_no')) {
      context.handle(
          _vatNoMeta, vatNo.isAcceptableOrUnknown(data['vat_no']!, _vatNoMeta));
    }
    if (data.containsKey('bank_details')) {
      context.handle(
          _bankDetailsMeta,
          bankDetails.isAcceptableOrUnknown(
              data['bank_details']!, _bankDetailsMeta));
    }
    if (data.containsKey('dis_percent')) {
      context.handle(
          _disPercentMeta,
          disPercent.isAcceptableOrUnknown(
              data['dis_percent']!, _disPercentMeta));
    }
    if (data.containsKey('opening_balance')) {
      context.handle(
          _openingBalanceMeta,
          openingBalance.isAcceptableOrUnknown(
              data['opening_balance']!, _openingBalanceMeta));
    }
    if (data.containsKey('balance_type')) {
      context.handle(
          _balanceTypeMeta,
          balanceType.isAcceptableOrUnknown(
              data['balance_type']!, _balanceTypeMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedSupplier map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedSupplier(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address']),
      contactNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contact_no']),
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email']),
      vatNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}vat_no']),
      bankDetails: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bank_details']),
      disPercent: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}dis_percent'])!,
      openingBalance: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}opening_balance'])!,
      balanceType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}balance_type'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at']),
    );
  }

  @override
  $CachedSuppliersTable createAlias(String alias) {
    return $CachedSuppliersTable(attachedDatabase, alias);
  }
}

class CachedSupplier extends DataClass implements Insertable<CachedSupplier> {
  final String id;
  final String name;
  final String? address;
  final String? contactNo;
  final String? email;
  final String? vatNo;
  final String? bankDetails;
  final double disPercent;
  final double openingBalance;
  final String balanceType;
  final String syncStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? lastSyncedAt;
  const CachedSupplier(
      {required this.id,
      required this.name,
      this.address,
      this.contactNo,
      this.email,
      this.vatNo,
      this.bankDetails,
      required this.disPercent,
      required this.openingBalance,
      required this.balanceType,
      required this.syncStatus,
      required this.createdAt,
      required this.updatedAt,
      this.lastSyncedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || contactNo != null) {
      map['contact_no'] = Variable<String>(contactNo);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || vatNo != null) {
      map['vat_no'] = Variable<String>(vatNo);
    }
    if (!nullToAbsent || bankDetails != null) {
      map['bank_details'] = Variable<String>(bankDetails);
    }
    map['dis_percent'] = Variable<double>(disPercent);
    map['opening_balance'] = Variable<double>(openingBalance);
    map['balance_type'] = Variable<String>(balanceType);
    map['sync_status'] = Variable<String>(syncStatus);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  CachedSuppliersCompanion toCompanion(bool nullToAbsent) {
    return CachedSuppliersCompanion(
      id: Value(id),
      name: Value(name),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      contactNo: contactNo == null && nullToAbsent
          ? const Value.absent()
          : Value(contactNo),
      email:
          email == null && nullToAbsent ? const Value.absent() : Value(email),
      vatNo:
          vatNo == null && nullToAbsent ? const Value.absent() : Value(vatNo),
      bankDetails: bankDetails == null && nullToAbsent
          ? const Value.absent()
          : Value(bankDetails),
      disPercent: Value(disPercent),
      openingBalance: Value(openingBalance),
      balanceType: Value(balanceType),
      syncStatus: Value(syncStatus),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory CachedSupplier.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedSupplier(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      address: serializer.fromJson<String?>(json['address']),
      contactNo: serializer.fromJson<String?>(json['contactNo']),
      email: serializer.fromJson<String?>(json['email']),
      vatNo: serializer.fromJson<String?>(json['vatNo']),
      bankDetails: serializer.fromJson<String?>(json['bankDetails']),
      disPercent: serializer.fromJson<double>(json['disPercent']),
      openingBalance: serializer.fromJson<double>(json['openingBalance']),
      balanceType: serializer.fromJson<String>(json['balanceType']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'address': serializer.toJson<String?>(address),
      'contactNo': serializer.toJson<String?>(contactNo),
      'email': serializer.toJson<String?>(email),
      'vatNo': serializer.toJson<String?>(vatNo),
      'bankDetails': serializer.toJson<String?>(bankDetails),
      'disPercent': serializer.toJson<double>(disPercent),
      'openingBalance': serializer.toJson<double>(openingBalance),
      'balanceType': serializer.toJson<String>(balanceType),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  CachedSupplier copyWith(
          {String? id,
          String? name,
          Value<String?> address = const Value.absent(),
          Value<String?> contactNo = const Value.absent(),
          Value<String?> email = const Value.absent(),
          Value<String?> vatNo = const Value.absent(),
          Value<String?> bankDetails = const Value.absent(),
          double? disPercent,
          double? openingBalance,
          String? balanceType,
          String? syncStatus,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<DateTime?> lastSyncedAt = const Value.absent()}) =>
      CachedSupplier(
        id: id ?? this.id,
        name: name ?? this.name,
        address: address.present ? address.value : this.address,
        contactNo: contactNo.present ? contactNo.value : this.contactNo,
        email: email.present ? email.value : this.email,
        vatNo: vatNo.present ? vatNo.value : this.vatNo,
        bankDetails: bankDetails.present ? bankDetails.value : this.bankDetails,
        disPercent: disPercent ?? this.disPercent,
        openingBalance: openingBalance ?? this.openingBalance,
        balanceType: balanceType ?? this.balanceType,
        syncStatus: syncStatus ?? this.syncStatus,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        lastSyncedAt:
            lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
      );
  CachedSupplier copyWithCompanion(CachedSuppliersCompanion data) {
    return CachedSupplier(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      address: data.address.present ? data.address.value : this.address,
      contactNo: data.contactNo.present ? data.contactNo.value : this.contactNo,
      email: data.email.present ? data.email.value : this.email,
      vatNo: data.vatNo.present ? data.vatNo.value : this.vatNo,
      bankDetails:
          data.bankDetails.present ? data.bankDetails.value : this.bankDetails,
      disPercent:
          data.disPercent.present ? data.disPercent.value : this.disPercent,
      openingBalance: data.openingBalance.present
          ? data.openingBalance.value
          : this.openingBalance,
      balanceType:
          data.balanceType.present ? data.balanceType.value : this.balanceType,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedSupplier(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('contactNo: $contactNo, ')
          ..write('email: $email, ')
          ..write('vatNo: $vatNo, ')
          ..write('bankDetails: $bankDetails, ')
          ..write('disPercent: $disPercent, ')
          ..write('openingBalance: $openingBalance, ')
          ..write('balanceType: $balanceType, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      address,
      contactNo,
      email,
      vatNo,
      bankDetails,
      disPercent,
      openingBalance,
      balanceType,
      syncStatus,
      createdAt,
      updatedAt,
      lastSyncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedSupplier &&
          other.id == this.id &&
          other.name == this.name &&
          other.address == this.address &&
          other.contactNo == this.contactNo &&
          other.email == this.email &&
          other.vatNo == this.vatNo &&
          other.bankDetails == this.bankDetails &&
          other.disPercent == this.disPercent &&
          other.openingBalance == this.openingBalance &&
          other.balanceType == this.balanceType &&
          other.syncStatus == this.syncStatus &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class CachedSuppliersCompanion extends UpdateCompanion<CachedSupplier> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> address;
  final Value<String?> contactNo;
  final Value<String?> email;
  final Value<String?> vatNo;
  final Value<String?> bankDetails;
  final Value<double> disPercent;
  final Value<double> openingBalance;
  final Value<String> balanceType;
  final Value<String> syncStatus;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> rowid;
  const CachedSuppliersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.address = const Value.absent(),
    this.contactNo = const Value.absent(),
    this.email = const Value.absent(),
    this.vatNo = const Value.absent(),
    this.bankDetails = const Value.absent(),
    this.disPercent = const Value.absent(),
    this.openingBalance = const Value.absent(),
    this.balanceType = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedSuppliersCompanion.insert({
    required String id,
    required String name,
    this.address = const Value.absent(),
    this.contactNo = const Value.absent(),
    this.email = const Value.absent(),
    this.vatNo = const Value.absent(),
    this.bankDetails = const Value.absent(),
    this.disPercent = const Value.absent(),
    this.openingBalance = const Value.absent(),
    this.balanceType = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name);
  static Insertable<CachedSupplier> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? address,
    Expression<String>? contactNo,
    Expression<String>? email,
    Expression<String>? vatNo,
    Expression<String>? bankDetails,
    Expression<double>? disPercent,
    Expression<double>? openingBalance,
    Expression<String>? balanceType,
    Expression<String>? syncStatus,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (address != null) 'address': address,
      if (contactNo != null) 'contact_no': contactNo,
      if (email != null) 'email': email,
      if (vatNo != null) 'vat_no': vatNo,
      if (bankDetails != null) 'bank_details': bankDetails,
      if (disPercent != null) 'dis_percent': disPercent,
      if (openingBalance != null) 'opening_balance': openingBalance,
      if (balanceType != null) 'balance_type': balanceType,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedSuppliersCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String?>? address,
      Value<String?>? contactNo,
      Value<String?>? email,
      Value<String?>? vatNo,
      Value<String?>? bankDetails,
      Value<double>? disPercent,
      Value<double>? openingBalance,
      Value<String>? balanceType,
      Value<String>? syncStatus,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<DateTime?>? lastSyncedAt,
      Value<int>? rowid}) {
    return CachedSuppliersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      contactNo: contactNo ?? this.contactNo,
      email: email ?? this.email,
      vatNo: vatNo ?? this.vatNo,
      bankDetails: bankDetails ?? this.bankDetails,
      disPercent: disPercent ?? this.disPercent,
      openingBalance: openingBalance ?? this.openingBalance,
      balanceType: balanceType ?? this.balanceType,
      syncStatus: syncStatus ?? this.syncStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (contactNo.present) {
      map['contact_no'] = Variable<String>(contactNo.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (vatNo.present) {
      map['vat_no'] = Variable<String>(vatNo.value);
    }
    if (bankDetails.present) {
      map['bank_details'] = Variable<String>(bankDetails.value);
    }
    if (disPercent.present) {
      map['dis_percent'] = Variable<double>(disPercent.value);
    }
    if (openingBalance.present) {
      map['opening_balance'] = Variable<double>(openingBalance.value);
    }
    if (balanceType.present) {
      map['balance_type'] = Variable<String>(balanceType.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedSuppliersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('contactNo: $contactNo, ')
          ..write('email: $email, ')
          ..write('vatNo: $vatNo, ')
          ..write('bankDetails: $bankDetails, ')
          ..write('disPercent: $disPercent, ')
          ..write('openingBalance: $openingBalance, ')
          ..write('balanceType: $balanceType, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedManufacturersTable extends CachedManufacturers
    with TableInfo<$CachedManufacturersTable, CachedManufacturer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedManufacturersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [name, description, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_manufacturers';
  @override
  VerificationContext validateIntegrity(Insertable<CachedManufacturer> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {name};
  @override
  CachedManufacturer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedManufacturer(
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CachedManufacturersTable createAlias(String alias) {
    return $CachedManufacturersTable(attachedDatabase, alias);
  }
}

class CachedManufacturer extends DataClass
    implements Insertable<CachedManufacturer> {
  final String name;
  final String? description;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CachedManufacturer(
      {required this.name,
      this.description,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CachedManufacturersCompanion toCompanion(bool nullToAbsent) {
    return CachedManufacturersCompanion(
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CachedManufacturer.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedManufacturer(
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CachedManufacturer copyWith(
          {String? name,
          Value<String?> description = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      CachedManufacturer(
        name: name ?? this.name,
        description: description.present ? description.value : this.description,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  CachedManufacturer copyWithCompanion(CachedManufacturersCompanion data) {
    return CachedManufacturer(
      name: data.name.present ? data.name.value : this.name,
      description:
          data.description.present ? data.description.value : this.description,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedManufacturer(')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(name, description, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedManufacturer &&
          other.name == this.name &&
          other.description == this.description &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CachedManufacturersCompanion extends UpdateCompanion<CachedManufacturer> {
  final Value<String> name;
  final Value<String?> description;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CachedManufacturersCompanion({
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedManufacturersCompanion.insert({
    required String name,
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<CachedManufacturer> custom({
    Expression<String>? name,
    Expression<String>? description,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedManufacturersCompanion copyWith(
      {Value<String>? name,
      Value<String?>? description,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return CachedManufacturersCompanion(
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedManufacturersCompanion(')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedCategoriesTable extends CachedCategories
    with TableInfo<$CachedCategoriesTable, CachedCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [name, description, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_categories';
  @override
  VerificationContext validateIntegrity(Insertable<CachedCategory> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {name};
  @override
  CachedCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedCategory(
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CachedCategoriesTable createAlias(String alias) {
    return $CachedCategoriesTable(attachedDatabase, alias);
  }
}

class CachedCategory extends DataClass implements Insertable<CachedCategory> {
  final String name;
  final String? description;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CachedCategory(
      {required this.name,
      this.description,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CachedCategoriesCompanion toCompanion(bool nullToAbsent) {
    return CachedCategoriesCompanion(
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CachedCategory.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedCategory(
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CachedCategory copyWith(
          {String? name,
          Value<String?> description = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      CachedCategory(
        name: name ?? this.name,
        description: description.present ? description.value : this.description,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  CachedCategory copyWithCompanion(CachedCategoriesCompanion data) {
    return CachedCategory(
      name: data.name.present ? data.name.value : this.name,
      description:
          data.description.present ? data.description.value : this.description,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedCategory(')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(name, description, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedCategory &&
          other.name == this.name &&
          other.description == this.description &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CachedCategoriesCompanion extends UpdateCompanion<CachedCategory> {
  final Value<String> name;
  final Value<String?> description;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CachedCategoriesCompanion({
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedCategoriesCompanion.insert({
    required String name,
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<CachedCategory> custom({
    Expression<String>? name,
    Expression<String>? description,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedCategoriesCompanion copyWith(
      {Value<String>? name,
      Value<String?>? description,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return CachedCategoriesCompanion(
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedCategoriesCompanion(')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedPackingsTable extends CachedPackings
    with TableInfo<$CachedPackingsTable, CachedPacking> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedPackingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [name, description, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_packings';
  @override
  VerificationContext validateIntegrity(Insertable<CachedPacking> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {name};
  @override
  CachedPacking map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedPacking(
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CachedPackingsTable createAlias(String alias) {
    return $CachedPackingsTable(attachedDatabase, alias);
  }
}

class CachedPacking extends DataClass implements Insertable<CachedPacking> {
  final String name;
  final String? description;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CachedPacking(
      {required this.name,
      this.description,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CachedPackingsCompanion toCompanion(bool nullToAbsent) {
    return CachedPackingsCompanion(
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CachedPacking.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedPacking(
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CachedPacking copyWith(
          {String? name,
          Value<String?> description = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      CachedPacking(
        name: name ?? this.name,
        description: description.present ? description.value : this.description,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  CachedPacking copyWithCompanion(CachedPackingsCompanion data) {
    return CachedPacking(
      name: data.name.present ? data.name.value : this.name,
      description:
          data.description.present ? data.description.value : this.description,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedPacking(')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(name, description, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedPacking &&
          other.name == this.name &&
          other.description == this.description &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CachedPackingsCompanion extends UpdateCompanion<CachedPacking> {
  final Value<String> name;
  final Value<String?> description;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CachedPackingsCompanion({
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedPackingsCompanion.insert({
    required String name,
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<CachedPacking> custom({
    Expression<String>? name,
    Expression<String>? description,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedPackingsCompanion copyWith(
      {Value<String>? name,
      Value<String?>? description,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return CachedPackingsCompanion(
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedPackingsCompanion(')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueItemsTable extends SyncQueueItems
    with TableInfo<$SyncQueueItemsTable, SyncQueueItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _entityTypeMeta =
      const VerificationMeta('entityType');
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
      'entity_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityIdMeta =
      const VerificationMeta('entityId');
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
      'entity_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _operationMeta =
      const VerificationMeta('operation');
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
      'operation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadMeta =
      const VerificationMeta('payload');
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
      'payload', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        entityType,
        entityId,
        operation,
        payload,
        status,
        lastError,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue_items';
  @override
  VerificationContext validateIntegrity(Insertable<SyncQueueItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entity_type')) {
      context.handle(
          _entityTypeMeta,
          entityType.isAcceptableOrUnknown(
              data['entity_type']!, _entityTypeMeta));
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(_entityIdMeta,
          entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta));
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(_operationMeta,
          operation.isAcceptableOrUnknown(data['operation']!, _operationMeta));
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(_payloadMeta,
          payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta));
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      entityType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_type'])!,
      entityId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_id'])!,
      operation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}operation'])!,
      payload: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $SyncQueueItemsTable createAlias(String alias) {
    return $SyncQueueItemsTable(attachedDatabase, alias);
  }
}

class SyncQueueItem extends DataClass implements Insertable<SyncQueueItem> {
  final int id;
  final String entityType;
  final String entityId;
  final String operation;
  final String payload;
  final String status;
  final String? lastError;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SyncQueueItem(
      {required this.id,
      required this.entityType,
      required this.entityId,
      required this.operation,
      required this.payload,
      required this.status,
      this.lastError,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    map['payload'] = Variable<String>(payload);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SyncQueueItemsCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueItemsCompanion(
      id: Value(id),
      entityType: Value(entityType),
      entityId: Value(entityId),
      operation: Value(operation),
      payload: Value(payload),
      status: Value(status),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SyncQueueItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueItem(
      id: serializer.fromJson<int>(json['id']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      payload: serializer.fromJson<String>(json['payload']),
      status: serializer.fromJson<String>(json['status']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'payload': serializer.toJson<String>(payload),
      'status': serializer.toJson<String>(status),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SyncQueueItem copyWith(
          {int? id,
          String? entityType,
          String? entityId,
          String? operation,
          String? payload,
          String? status,
          Value<String?> lastError = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      SyncQueueItem(
        id: id ?? this.id,
        entityType: entityType ?? this.entityType,
        entityId: entityId ?? this.entityId,
        operation: operation ?? this.operation,
        payload: payload ?? this.payload,
        status: status ?? this.status,
        lastError: lastError.present ? lastError.value : this.lastError,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  SyncQueueItem copyWithCompanion(SyncQueueItemsCompanion data) {
    return SyncQueueItem(
      id: data.id.present ? data.id.value : this.id,
      entityType:
          data.entityType.present ? data.entityType.value : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payload: data.payload.present ? data.payload.value : this.payload,
      status: data.status.present ? data.status.value : this.status,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueItem(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('status: $status, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, entityType, entityId, operation, payload,
      status, lastError, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueItem &&
          other.id == this.id &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.payload == this.payload &&
          other.status == this.status &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SyncQueueItemsCompanion extends UpdateCompanion<SyncQueueItem> {
  final Value<int> id;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<String> payload;
  final Value<String> status;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const SyncQueueItemsCompanion({
    this.id = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payload = const Value.absent(),
    this.status = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SyncQueueItemsCompanion.insert({
    this.id = const Value.absent(),
    required String entityType,
    required String entityId,
    required String operation,
    required String payload,
    this.status = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : entityType = Value(entityType),
        entityId = Value(entityId),
        operation = Value(operation),
        payload = Value(payload);
  static Insertable<SyncQueueItem> custom({
    Expression<int>? id,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<String>? payload,
    Expression<String>? status,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (payload != null) 'payload': payload,
      if (status != null) 'status': status,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SyncQueueItemsCompanion copyWith(
      {Value<int>? id,
      Value<String>? entityType,
      Value<String>? entityId,
      Value<String>? operation,
      Value<String>? payload,
      Value<String>? status,
      Value<String?>? lastError,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return SyncQueueItemsCompanion(
      id: id ?? this.id,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      payload: payload ?? this.payload,
      status: status ?? this.status,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueItemsCompanion(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('status: $status, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CachedInventoryStocksTable extends CachedInventoryStocks
    with TableInfo<$CachedInventoryStocksTable, CachedInventoryStock> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedInventoryStocksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _materialIdMeta =
      const VerificationMeta('materialId');
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
      'material_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _barcodeMeta =
      const VerificationMeta('barcode');
  @override
  late final GeneratedColumn<String> barcode = GeneratedColumn<String>(
      'barcode', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _qtyOnHandMeta =
      const VerificationMeta('qtyOnHand');
  @override
  late final GeneratedColumn<int> qtyOnHand = GeneratedColumn<int>(
      'qty_on_hand', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _reorderLevelMeta =
      const VerificationMeta('reorderLevel');
  @override
  late final GeneratedColumn<int> reorderLevel = GeneratedColumn<int>(
      'reorder_level', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(10));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [materialId, barcode, name, category, qtyOnHand, reorderLevel, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_inventory_stocks';
  @override
  VerificationContext validateIntegrity(
      Insertable<CachedInventoryStock> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('material_id')) {
      context.handle(
          _materialIdMeta,
          materialId.isAcceptableOrUnknown(
              data['material_id']!, _materialIdMeta));
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('barcode')) {
      context.handle(_barcodeMeta,
          barcode.isAcceptableOrUnknown(data['barcode']!, _barcodeMeta));
    } else if (isInserting) {
      context.missing(_barcodeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('qty_on_hand')) {
      context.handle(
          _qtyOnHandMeta,
          qtyOnHand.isAcceptableOrUnknown(
              data['qty_on_hand']!, _qtyOnHandMeta));
    } else if (isInserting) {
      context.missing(_qtyOnHandMeta);
    }
    if (data.containsKey('reorder_level')) {
      context.handle(
          _reorderLevelMeta,
          reorderLevel.isAcceptableOrUnknown(
              data['reorder_level']!, _reorderLevelMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {materialId};
  @override
  CachedInventoryStock map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedInventoryStock(
      materialId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}material_id'])!,
      barcode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}barcode'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      qtyOnHand: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}qty_on_hand'])!,
      reorderLevel: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reorder_level'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CachedInventoryStocksTable createAlias(String alias) {
    return $CachedInventoryStocksTable(attachedDatabase, alias);
  }
}

class CachedInventoryStock extends DataClass
    implements Insertable<CachedInventoryStock> {
  final String materialId;
  final String barcode;
  final String name;
  final String category;
  final int qtyOnHand;
  final int reorderLevel;
  final DateTime updatedAt;
  const CachedInventoryStock(
      {required this.materialId,
      required this.barcode,
      required this.name,
      required this.category,
      required this.qtyOnHand,
      required this.reorderLevel,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['material_id'] = Variable<String>(materialId);
    map['barcode'] = Variable<String>(barcode);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['qty_on_hand'] = Variable<int>(qtyOnHand);
    map['reorder_level'] = Variable<int>(reorderLevel);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CachedInventoryStocksCompanion toCompanion(bool nullToAbsent) {
    return CachedInventoryStocksCompanion(
      materialId: Value(materialId),
      barcode: Value(barcode),
      name: Value(name),
      category: Value(category),
      qtyOnHand: Value(qtyOnHand),
      reorderLevel: Value(reorderLevel),
      updatedAt: Value(updatedAt),
    );
  }

  factory CachedInventoryStock.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedInventoryStock(
      materialId: serializer.fromJson<String>(json['materialId']),
      barcode: serializer.fromJson<String>(json['barcode']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      qtyOnHand: serializer.fromJson<int>(json['qtyOnHand']),
      reorderLevel: serializer.fromJson<int>(json['reorderLevel']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'materialId': serializer.toJson<String>(materialId),
      'barcode': serializer.toJson<String>(barcode),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'qtyOnHand': serializer.toJson<int>(qtyOnHand),
      'reorderLevel': serializer.toJson<int>(reorderLevel),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CachedInventoryStock copyWith(
          {String? materialId,
          String? barcode,
          String? name,
          String? category,
          int? qtyOnHand,
          int? reorderLevel,
          DateTime? updatedAt}) =>
      CachedInventoryStock(
        materialId: materialId ?? this.materialId,
        barcode: barcode ?? this.barcode,
        name: name ?? this.name,
        category: category ?? this.category,
        qtyOnHand: qtyOnHand ?? this.qtyOnHand,
        reorderLevel: reorderLevel ?? this.reorderLevel,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  CachedInventoryStock copyWithCompanion(CachedInventoryStocksCompanion data) {
    return CachedInventoryStock(
      materialId:
          data.materialId.present ? data.materialId.value : this.materialId,
      barcode: data.barcode.present ? data.barcode.value : this.barcode,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      qtyOnHand: data.qtyOnHand.present ? data.qtyOnHand.value : this.qtyOnHand,
      reorderLevel: data.reorderLevel.present
          ? data.reorderLevel.value
          : this.reorderLevel,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedInventoryStock(')
          ..write('materialId: $materialId, ')
          ..write('barcode: $barcode, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('qtyOnHand: $qtyOnHand, ')
          ..write('reorderLevel: $reorderLevel, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      materialId, barcode, name, category, qtyOnHand, reorderLevel, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedInventoryStock &&
          other.materialId == this.materialId &&
          other.barcode == this.barcode &&
          other.name == this.name &&
          other.category == this.category &&
          other.qtyOnHand == this.qtyOnHand &&
          other.reorderLevel == this.reorderLevel &&
          other.updatedAt == this.updatedAt);
}

class CachedInventoryStocksCompanion
    extends UpdateCompanion<CachedInventoryStock> {
  final Value<String> materialId;
  final Value<String> barcode;
  final Value<String> name;
  final Value<String> category;
  final Value<int> qtyOnHand;
  final Value<int> reorderLevel;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CachedInventoryStocksCompanion({
    this.materialId = const Value.absent(),
    this.barcode = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.qtyOnHand = const Value.absent(),
    this.reorderLevel = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedInventoryStocksCompanion.insert({
    required String materialId,
    required String barcode,
    required String name,
    required String category,
    required int qtyOnHand,
    this.reorderLevel = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : materialId = Value(materialId),
        barcode = Value(barcode),
        name = Value(name),
        category = Value(category),
        qtyOnHand = Value(qtyOnHand);
  static Insertable<CachedInventoryStock> custom({
    Expression<String>? materialId,
    Expression<String>? barcode,
    Expression<String>? name,
    Expression<String>? category,
    Expression<int>? qtyOnHand,
    Expression<int>? reorderLevel,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (materialId != null) 'material_id': materialId,
      if (barcode != null) 'barcode': barcode,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (qtyOnHand != null) 'qty_on_hand': qtyOnHand,
      if (reorderLevel != null) 'reorder_level': reorderLevel,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedInventoryStocksCompanion copyWith(
      {Value<String>? materialId,
      Value<String>? barcode,
      Value<String>? name,
      Value<String>? category,
      Value<int>? qtyOnHand,
      Value<int>? reorderLevel,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return CachedInventoryStocksCompanion(
      materialId: materialId ?? this.materialId,
      barcode: barcode ?? this.barcode,
      name: name ?? this.name,
      category: category ?? this.category,
      qtyOnHand: qtyOnHand ?? this.qtyOnHand,
      reorderLevel: reorderLevel ?? this.reorderLevel,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (barcode.present) {
      map['barcode'] = Variable<String>(barcode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (qtyOnHand.present) {
      map['qty_on_hand'] = Variable<int>(qtyOnHand.value);
    }
    if (reorderLevel.present) {
      map['reorder_level'] = Variable<int>(reorderLevel.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedInventoryStocksCompanion(')
          ..write('materialId: $materialId, ')
          ..write('barcode: $barcode, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('qtyOnHand: $qtyOnHand, ')
          ..write('reorderLevel: $reorderLevel, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedSalesBillsTable extends CachedSalesBills
    with TableInfo<$CachedSalesBillsTable, CachedSalesBill> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedSalesBillsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _billNoMeta = const VerificationMeta('billNo');
  @override
  late final GeneratedColumn<String> billNo = GeneratedColumn<String>(
      'bill_no', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _customerIdMeta =
      const VerificationMeta('customerId');
  @override
  late final GeneratedColumn<String> customerId = GeneratedColumn<String>(
      'customer_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _permitNoMeta =
      const VerificationMeta('permitNo');
  @override
  late final GeneratedColumn<String> permitNo = GeneratedColumn<String>(
      'permit_no', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _permitHolderNameMeta =
      const VerificationMeta('permitHolderName');
  @override
  late final GeneratedColumn<String> permitHolderName = GeneratedColumn<String>(
      'permit_holder_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deviceIdMeta =
      const VerificationMeta('deviceId');
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
      'device_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _payModeMeta =
      const VerificationMeta('payMode');
  @override
  late final GeneratedColumn<String> payMode = GeneratedColumn<String>(
      'pay_mode', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _returnedAtMeta =
      const VerificationMeta('returnedAt');
  @override
  late final GeneratedColumn<DateTime> returnedAt = GeneratedColumn<DateTime>(
      'returned_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _returnedByMeta =
      const VerificationMeta('returnedBy');
  @override
  late final GeneratedColumn<String> returnedBy = GeneratedColumn<String>(
      'returned_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _totalAmountMeta =
      const VerificationMeta('totalAmount');
  @override
  late final GeneratedColumn<double> totalAmount = GeneratedColumn<double>(
      'total_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _balanceDueMeta =
      const VerificationMeta('balanceDue');
  @override
  late final GeneratedColumn<double> balanceDue = GeneratedColumn<double>(
      'balance_due', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _totalTaxMeta =
      const VerificationMeta('totalTax');
  @override
  late final GeneratedColumn<double> totalTax = GeneratedColumn<double>(
      'total_tax', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  static const VerificationMeta _billDateMeta =
      const VerificationMeta('billDate');
  @override
  late final GeneratedColumn<DateTime> billDate = GeneratedColumn<DateTime>(
      'bill_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        billNo,
        customerId,
        permitNo,
        permitHolderName,
        deviceId,
        payMode,
        returnedAt,
        returnedBy,
        status,
        totalAmount,
        balanceDue,
        totalTax,
        syncStatus,
        billDate,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_sales_bills';
  @override
  VerificationContext validateIntegrity(Insertable<CachedSalesBill> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('bill_no')) {
      context.handle(_billNoMeta,
          billNo.isAcceptableOrUnknown(data['bill_no']!, _billNoMeta));
    } else if (isInserting) {
      context.missing(_billNoMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
          _customerIdMeta,
          customerId.isAcceptableOrUnknown(
              data['customer_id']!, _customerIdMeta));
    }
    if (data.containsKey('permit_no')) {
      context.handle(_permitNoMeta,
          permitNo.isAcceptableOrUnknown(data['permit_no']!, _permitNoMeta));
    }
    if (data.containsKey('permit_holder_name')) {
      context.handle(
          _permitHolderNameMeta,
          permitHolderName.isAcceptableOrUnknown(
              data['permit_holder_name']!, _permitHolderNameMeta));
    }
    if (data.containsKey('device_id')) {
      context.handle(_deviceIdMeta,
          deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta));
    }
    if (data.containsKey('pay_mode')) {
      context.handle(_payModeMeta,
          payMode.isAcceptableOrUnknown(data['pay_mode']!, _payModeMeta));
    } else if (isInserting) {
      context.missing(_payModeMeta);
    }
    if (data.containsKey('returned_at')) {
      context.handle(
          _returnedAtMeta,
          returnedAt.isAcceptableOrUnknown(
              data['returned_at']!, _returnedAtMeta));
    }
    if (data.containsKey('returned_by')) {
      context.handle(
          _returnedByMeta,
          returnedBy.isAcceptableOrUnknown(
              data['returned_by']!, _returnedByMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('total_amount')) {
      context.handle(
          _totalAmountMeta,
          totalAmount.isAcceptableOrUnknown(
              data['total_amount']!, _totalAmountMeta));
    } else if (isInserting) {
      context.missing(_totalAmountMeta);
    }
    if (data.containsKey('balance_due')) {
      context.handle(
          _balanceDueMeta,
          balanceDue.isAcceptableOrUnknown(
              data['balance_due']!, _balanceDueMeta));
    } else if (isInserting) {
      context.missing(_balanceDueMeta);
    }
    if (data.containsKey('total_tax')) {
      context.handle(_totalTaxMeta,
          totalTax.isAcceptableOrUnknown(data['total_tax']!, _totalTaxMeta));
    } else if (isInserting) {
      context.missing(_totalTaxMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('bill_date')) {
      context.handle(_billDateMeta,
          billDate.isAcceptableOrUnknown(data['bill_date']!, _billDateMeta));
    } else if (isInserting) {
      context.missing(_billDateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedSalesBill map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedSalesBill(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      billNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bill_no'])!,
      customerId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}customer_id']),
      permitNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}permit_no']),
      permitHolderName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}permit_holder_name']),
      deviceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_id']),
      payMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pay_mode'])!,
      returnedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}returned_at']),
      returnedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}returned_by']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      totalAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total_amount'])!,
      balanceDue: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}balance_due'])!,
      totalTax: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total_tax'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      billDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}bill_date'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CachedSalesBillsTable createAlias(String alias) {
    return $CachedSalesBillsTable(attachedDatabase, alias);
  }
}

class CachedSalesBill extends DataClass implements Insertable<CachedSalesBill> {
  final String id;
  final String billNo;
  final String? customerId;
  final String? permitNo;
  final String? permitHolderName;
  final String? deviceId;
  final String payMode;

  /// Set when the whole bill was returned. The bill and its lines are kept
  /// (status = 'returned') for the audit trail; reports exclude it.
  final DateTime? returnedAt;
  final String? returnedBy;
  final String status;
  final double totalAmount;
  final double balanceDue;
  final double totalTax;
  final String syncStatus;
  final DateTime billDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CachedSalesBill(
      {required this.id,
      required this.billNo,
      this.customerId,
      this.permitNo,
      this.permitHolderName,
      this.deviceId,
      required this.payMode,
      this.returnedAt,
      this.returnedBy,
      required this.status,
      required this.totalAmount,
      required this.balanceDue,
      required this.totalTax,
      required this.syncStatus,
      required this.billDate,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['bill_no'] = Variable<String>(billNo);
    if (!nullToAbsent || customerId != null) {
      map['customer_id'] = Variable<String>(customerId);
    }
    if (!nullToAbsent || permitNo != null) {
      map['permit_no'] = Variable<String>(permitNo);
    }
    if (!nullToAbsent || permitHolderName != null) {
      map['permit_holder_name'] = Variable<String>(permitHolderName);
    }
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['pay_mode'] = Variable<String>(payMode);
    if (!nullToAbsent || returnedAt != null) {
      map['returned_at'] = Variable<DateTime>(returnedAt);
    }
    if (!nullToAbsent || returnedBy != null) {
      map['returned_by'] = Variable<String>(returnedBy);
    }
    map['status'] = Variable<String>(status);
    map['total_amount'] = Variable<double>(totalAmount);
    map['balance_due'] = Variable<double>(balanceDue);
    map['total_tax'] = Variable<double>(totalTax);
    map['sync_status'] = Variable<String>(syncStatus);
    map['bill_date'] = Variable<DateTime>(billDate);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CachedSalesBillsCompanion toCompanion(bool nullToAbsent) {
    return CachedSalesBillsCompanion(
      id: Value(id),
      billNo: Value(billNo),
      customerId: customerId == null && nullToAbsent
          ? const Value.absent()
          : Value(customerId),
      permitNo: permitNo == null && nullToAbsent
          ? const Value.absent()
          : Value(permitNo),
      permitHolderName: permitHolderName == null && nullToAbsent
          ? const Value.absent()
          : Value(permitHolderName),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      payMode: Value(payMode),
      returnedAt: returnedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(returnedAt),
      returnedBy: returnedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(returnedBy),
      status: Value(status),
      totalAmount: Value(totalAmount),
      balanceDue: Value(balanceDue),
      totalTax: Value(totalTax),
      syncStatus: Value(syncStatus),
      billDate: Value(billDate),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CachedSalesBill.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedSalesBill(
      id: serializer.fromJson<String>(json['id']),
      billNo: serializer.fromJson<String>(json['billNo']),
      customerId: serializer.fromJson<String?>(json['customerId']),
      permitNo: serializer.fromJson<String?>(json['permitNo']),
      permitHolderName: serializer.fromJson<String?>(json['permitHolderName']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      payMode: serializer.fromJson<String>(json['payMode']),
      returnedAt: serializer.fromJson<DateTime?>(json['returnedAt']),
      returnedBy: serializer.fromJson<String?>(json['returnedBy']),
      status: serializer.fromJson<String>(json['status']),
      totalAmount: serializer.fromJson<double>(json['totalAmount']),
      balanceDue: serializer.fromJson<double>(json['balanceDue']),
      totalTax: serializer.fromJson<double>(json['totalTax']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      billDate: serializer.fromJson<DateTime>(json['billDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'billNo': serializer.toJson<String>(billNo),
      'customerId': serializer.toJson<String?>(customerId),
      'permitNo': serializer.toJson<String?>(permitNo),
      'permitHolderName': serializer.toJson<String?>(permitHolderName),
      'deviceId': serializer.toJson<String?>(deviceId),
      'payMode': serializer.toJson<String>(payMode),
      'returnedAt': serializer.toJson<DateTime?>(returnedAt),
      'returnedBy': serializer.toJson<String?>(returnedBy),
      'status': serializer.toJson<String>(status),
      'totalAmount': serializer.toJson<double>(totalAmount),
      'balanceDue': serializer.toJson<double>(balanceDue),
      'totalTax': serializer.toJson<double>(totalTax),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'billDate': serializer.toJson<DateTime>(billDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CachedSalesBill copyWith(
          {String? id,
          String? billNo,
          Value<String?> customerId = const Value.absent(),
          Value<String?> permitNo = const Value.absent(),
          Value<String?> permitHolderName = const Value.absent(),
          Value<String?> deviceId = const Value.absent(),
          String? payMode,
          Value<DateTime?> returnedAt = const Value.absent(),
          Value<String?> returnedBy = const Value.absent(),
          String? status,
          double? totalAmount,
          double? balanceDue,
          double? totalTax,
          String? syncStatus,
          DateTime? billDate,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      CachedSalesBill(
        id: id ?? this.id,
        billNo: billNo ?? this.billNo,
        customerId: customerId.present ? customerId.value : this.customerId,
        permitNo: permitNo.present ? permitNo.value : this.permitNo,
        permitHolderName: permitHolderName.present
            ? permitHolderName.value
            : this.permitHolderName,
        deviceId: deviceId.present ? deviceId.value : this.deviceId,
        payMode: payMode ?? this.payMode,
        returnedAt: returnedAt.present ? returnedAt.value : this.returnedAt,
        returnedBy: returnedBy.present ? returnedBy.value : this.returnedBy,
        status: status ?? this.status,
        totalAmount: totalAmount ?? this.totalAmount,
        balanceDue: balanceDue ?? this.balanceDue,
        totalTax: totalTax ?? this.totalTax,
        syncStatus: syncStatus ?? this.syncStatus,
        billDate: billDate ?? this.billDate,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  CachedSalesBill copyWithCompanion(CachedSalesBillsCompanion data) {
    return CachedSalesBill(
      id: data.id.present ? data.id.value : this.id,
      billNo: data.billNo.present ? data.billNo.value : this.billNo,
      customerId:
          data.customerId.present ? data.customerId.value : this.customerId,
      permitNo: data.permitNo.present ? data.permitNo.value : this.permitNo,
      permitHolderName: data.permitHolderName.present
          ? data.permitHolderName.value
          : this.permitHolderName,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      payMode: data.payMode.present ? data.payMode.value : this.payMode,
      returnedAt:
          data.returnedAt.present ? data.returnedAt.value : this.returnedAt,
      returnedBy:
          data.returnedBy.present ? data.returnedBy.value : this.returnedBy,
      status: data.status.present ? data.status.value : this.status,
      totalAmount:
          data.totalAmount.present ? data.totalAmount.value : this.totalAmount,
      balanceDue:
          data.balanceDue.present ? data.balanceDue.value : this.balanceDue,
      totalTax: data.totalTax.present ? data.totalTax.value : this.totalTax,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      billDate: data.billDate.present ? data.billDate.value : this.billDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedSalesBill(')
          ..write('id: $id, ')
          ..write('billNo: $billNo, ')
          ..write('customerId: $customerId, ')
          ..write('permitNo: $permitNo, ')
          ..write('permitHolderName: $permitHolderName, ')
          ..write('deviceId: $deviceId, ')
          ..write('payMode: $payMode, ')
          ..write('returnedAt: $returnedAt, ')
          ..write('returnedBy: $returnedBy, ')
          ..write('status: $status, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('balanceDue: $balanceDue, ')
          ..write('totalTax: $totalTax, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('billDate: $billDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      billNo,
      customerId,
      permitNo,
      permitHolderName,
      deviceId,
      payMode,
      returnedAt,
      returnedBy,
      status,
      totalAmount,
      balanceDue,
      totalTax,
      syncStatus,
      billDate,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedSalesBill &&
          other.id == this.id &&
          other.billNo == this.billNo &&
          other.customerId == this.customerId &&
          other.permitNo == this.permitNo &&
          other.permitHolderName == this.permitHolderName &&
          other.deviceId == this.deviceId &&
          other.payMode == this.payMode &&
          other.returnedAt == this.returnedAt &&
          other.returnedBy == this.returnedBy &&
          other.status == this.status &&
          other.totalAmount == this.totalAmount &&
          other.balanceDue == this.balanceDue &&
          other.totalTax == this.totalTax &&
          other.syncStatus == this.syncStatus &&
          other.billDate == this.billDate &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CachedSalesBillsCompanion extends UpdateCompanion<CachedSalesBill> {
  final Value<String> id;
  final Value<String> billNo;
  final Value<String?> customerId;
  final Value<String?> permitNo;
  final Value<String?> permitHolderName;
  final Value<String?> deviceId;
  final Value<String> payMode;
  final Value<DateTime?> returnedAt;
  final Value<String?> returnedBy;
  final Value<String> status;
  final Value<double> totalAmount;
  final Value<double> balanceDue;
  final Value<double> totalTax;
  final Value<String> syncStatus;
  final Value<DateTime> billDate;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CachedSalesBillsCompanion({
    this.id = const Value.absent(),
    this.billNo = const Value.absent(),
    this.customerId = const Value.absent(),
    this.permitNo = const Value.absent(),
    this.permitHolderName = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.payMode = const Value.absent(),
    this.returnedAt = const Value.absent(),
    this.returnedBy = const Value.absent(),
    this.status = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.balanceDue = const Value.absent(),
    this.totalTax = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.billDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedSalesBillsCompanion.insert({
    required String id,
    required String billNo,
    this.customerId = const Value.absent(),
    this.permitNo = const Value.absent(),
    this.permitHolderName = const Value.absent(),
    this.deviceId = const Value.absent(),
    required String payMode,
    this.returnedAt = const Value.absent(),
    this.returnedBy = const Value.absent(),
    required String status,
    required double totalAmount,
    required double balanceDue,
    required double totalTax,
    this.syncStatus = const Value.absent(),
    required DateTime billDate,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        billNo = Value(billNo),
        payMode = Value(payMode),
        status = Value(status),
        totalAmount = Value(totalAmount),
        balanceDue = Value(balanceDue),
        totalTax = Value(totalTax),
        billDate = Value(billDate);
  static Insertable<CachedSalesBill> custom({
    Expression<String>? id,
    Expression<String>? billNo,
    Expression<String>? customerId,
    Expression<String>? permitNo,
    Expression<String>? permitHolderName,
    Expression<String>? deviceId,
    Expression<String>? payMode,
    Expression<DateTime>? returnedAt,
    Expression<String>? returnedBy,
    Expression<String>? status,
    Expression<double>? totalAmount,
    Expression<double>? balanceDue,
    Expression<double>? totalTax,
    Expression<String>? syncStatus,
    Expression<DateTime>? billDate,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (billNo != null) 'bill_no': billNo,
      if (customerId != null) 'customer_id': customerId,
      if (permitNo != null) 'permit_no': permitNo,
      if (permitHolderName != null) 'permit_holder_name': permitHolderName,
      if (deviceId != null) 'device_id': deviceId,
      if (payMode != null) 'pay_mode': payMode,
      if (returnedAt != null) 'returned_at': returnedAt,
      if (returnedBy != null) 'returned_by': returnedBy,
      if (status != null) 'status': status,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (balanceDue != null) 'balance_due': balanceDue,
      if (totalTax != null) 'total_tax': totalTax,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (billDate != null) 'bill_date': billDate,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedSalesBillsCompanion copyWith(
      {Value<String>? id,
      Value<String>? billNo,
      Value<String?>? customerId,
      Value<String?>? permitNo,
      Value<String?>? permitHolderName,
      Value<String?>? deviceId,
      Value<String>? payMode,
      Value<DateTime?>? returnedAt,
      Value<String?>? returnedBy,
      Value<String>? status,
      Value<double>? totalAmount,
      Value<double>? balanceDue,
      Value<double>? totalTax,
      Value<String>? syncStatus,
      Value<DateTime>? billDate,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return CachedSalesBillsCompanion(
      id: id ?? this.id,
      billNo: billNo ?? this.billNo,
      customerId: customerId ?? this.customerId,
      permitNo: permitNo ?? this.permitNo,
      permitHolderName: permitHolderName ?? this.permitHolderName,
      deviceId: deviceId ?? this.deviceId,
      payMode: payMode ?? this.payMode,
      returnedAt: returnedAt ?? this.returnedAt,
      returnedBy: returnedBy ?? this.returnedBy,
      status: status ?? this.status,
      totalAmount: totalAmount ?? this.totalAmount,
      balanceDue: balanceDue ?? this.balanceDue,
      totalTax: totalTax ?? this.totalTax,
      syncStatus: syncStatus ?? this.syncStatus,
      billDate: billDate ?? this.billDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (billNo.present) {
      map['bill_no'] = Variable<String>(billNo.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<String>(customerId.value);
    }
    if (permitNo.present) {
      map['permit_no'] = Variable<String>(permitNo.value);
    }
    if (permitHolderName.present) {
      map['permit_holder_name'] = Variable<String>(permitHolderName.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (payMode.present) {
      map['pay_mode'] = Variable<String>(payMode.value);
    }
    if (returnedAt.present) {
      map['returned_at'] = Variable<DateTime>(returnedAt.value);
    }
    if (returnedBy.present) {
      map['returned_by'] = Variable<String>(returnedBy.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<double>(totalAmount.value);
    }
    if (balanceDue.present) {
      map['balance_due'] = Variable<double>(balanceDue.value);
    }
    if (totalTax.present) {
      map['total_tax'] = Variable<double>(totalTax.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (billDate.present) {
      map['bill_date'] = Variable<DateTime>(billDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedSalesBillsCompanion(')
          ..write('id: $id, ')
          ..write('billNo: $billNo, ')
          ..write('customerId: $customerId, ')
          ..write('permitNo: $permitNo, ')
          ..write('permitHolderName: $permitHolderName, ')
          ..write('deviceId: $deviceId, ')
          ..write('payMode: $payMode, ')
          ..write('returnedAt: $returnedAt, ')
          ..write('returnedBy: $returnedBy, ')
          ..write('status: $status, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('balanceDue: $balanceDue, ')
          ..write('totalTax: $totalTax, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('billDate: $billDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedPurchaseBillsTable extends CachedPurchaseBills
    with TableInfo<$CachedPurchaseBillsTable, CachedPurchaseBill> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedPurchaseBillsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _supplierIdMeta =
      const VerificationMeta('supplierId');
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
      'supplier_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _billNoMeta = const VerificationMeta('billNo');
  @override
  late final GeneratedColumn<String> billNo = GeneratedColumn<String>(
      'bill_no', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _challanNoMeta =
      const VerificationMeta('challanNo');
  @override
  late final GeneratedColumn<String> challanNo = GeneratedColumn<String>(
      'challan_no', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _noteNoMeta = const VerificationMeta('noteNo');
  @override
  late final GeneratedColumn<String> noteNo = GeneratedColumn<String>(
      'note_no', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _payModeMeta =
      const VerificationMeta('payMode');
  @override
  late final GeneratedColumn<String> payMode = GeneratedColumn<String>(
      'pay_mode', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tpNoMeta = const VerificationMeta('tpNo');
  @override
  late final GeneratedColumn<String> tpNo = GeneratedColumn<String>(
      'tp_no', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _tpDateMeta = const VerificationMeta('tpDate');
  @override
  late final GeneratedColumn<String> tpDate = GeneratedColumn<String>(
      'tp_date', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _stNoMeta = const VerificationMeta('stNo');
  @override
  late final GeneratedColumn<String> stNo = GeneratedColumn<String>(
      'st_no', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deviceIdMeta =
      const VerificationMeta('deviceId');
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
      'device_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _returnedAtMeta =
      const VerificationMeta('returnedAt');
  @override
  late final GeneratedColumn<DateTime> returnedAt = GeneratedColumn<DateTime>(
      'returned_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _returnedByMeta =
      const VerificationMeta('returnedBy');
  @override
  late final GeneratedColumn<String> returnedBy = GeneratedColumn<String>(
      'returned_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _discountMeta =
      const VerificationMeta('discount');
  @override
  late final GeneratedColumn<double> discount = GeneratedColumn<double>(
      'discount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _vatMeta = const VerificationMeta('vat');
  @override
  late final GeneratedColumn<double> vat = GeneratedColumn<double>(
      'vat', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _stampMeta = const VerificationMeta('stamp');
  @override
  late final GeneratedColumn<double> stamp = GeneratedColumn<double>(
      'stamp', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _tcsMeta = const VerificationMeta('tcs');
  @override
  late final GeneratedColumn<double> tcs = GeneratedColumn<double>(
      'tcs', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _loadingFreightMeta =
      const VerificationMeta('loadingFreight');
  @override
  late final GeneratedColumn<double> loadingFreight = GeneratedColumn<double>(
      'loading_freight', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _netAmountMeta =
      const VerificationMeta('netAmount');
  @override
  late final GeneratedColumn<double> netAmount = GeneratedColumn<double>(
      'net_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _totalAmountMeta =
      const VerificationMeta('totalAmount');
  @override
  late final GeneratedColumn<double> totalAmount = GeneratedColumn<double>(
      'total_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  static const VerificationMeta _billDateMeta =
      const VerificationMeta('billDate');
  @override
  late final GeneratedColumn<DateTime> billDate = GeneratedColumn<DateTime>(
      'bill_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        supplierId,
        billNo,
        challanNo,
        noteNo,
        payMode,
        tpNo,
        tpDate,
        stNo,
        deviceId,
        returnedAt,
        returnedBy,
        discount,
        vat,
        stamp,
        tcs,
        loadingFreight,
        netAmount,
        totalAmount,
        syncStatus,
        billDate,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_purchase_bills';
  @override
  VerificationContext validateIntegrity(Insertable<CachedPurchaseBill> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
          _supplierIdMeta,
          supplierId.isAcceptableOrUnknown(
              data['supplier_id']!, _supplierIdMeta));
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('bill_no')) {
      context.handle(_billNoMeta,
          billNo.isAcceptableOrUnknown(data['bill_no']!, _billNoMeta));
    }
    if (data.containsKey('challan_no')) {
      context.handle(_challanNoMeta,
          challanNo.isAcceptableOrUnknown(data['challan_no']!, _challanNoMeta));
    }
    if (data.containsKey('note_no')) {
      context.handle(_noteNoMeta,
          noteNo.isAcceptableOrUnknown(data['note_no']!, _noteNoMeta));
    }
    if (data.containsKey('pay_mode')) {
      context.handle(_payModeMeta,
          payMode.isAcceptableOrUnknown(data['pay_mode']!, _payModeMeta));
    } else if (isInserting) {
      context.missing(_payModeMeta);
    }
    if (data.containsKey('tp_no')) {
      context.handle(
          _tpNoMeta, tpNo.isAcceptableOrUnknown(data['tp_no']!, _tpNoMeta));
    }
    if (data.containsKey('tp_date')) {
      context.handle(_tpDateMeta,
          tpDate.isAcceptableOrUnknown(data['tp_date']!, _tpDateMeta));
    }
    if (data.containsKey('st_no')) {
      context.handle(
          _stNoMeta, stNo.isAcceptableOrUnknown(data['st_no']!, _stNoMeta));
    }
    if (data.containsKey('device_id')) {
      context.handle(_deviceIdMeta,
          deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta));
    }
    if (data.containsKey('returned_at')) {
      context.handle(
          _returnedAtMeta,
          returnedAt.isAcceptableOrUnknown(
              data['returned_at']!, _returnedAtMeta));
    }
    if (data.containsKey('returned_by')) {
      context.handle(
          _returnedByMeta,
          returnedBy.isAcceptableOrUnknown(
              data['returned_by']!, _returnedByMeta));
    }
    if (data.containsKey('discount')) {
      context.handle(_discountMeta,
          discount.isAcceptableOrUnknown(data['discount']!, _discountMeta));
    } else if (isInserting) {
      context.missing(_discountMeta);
    }
    if (data.containsKey('vat')) {
      context.handle(
          _vatMeta, vat.isAcceptableOrUnknown(data['vat']!, _vatMeta));
    } else if (isInserting) {
      context.missing(_vatMeta);
    }
    if (data.containsKey('stamp')) {
      context.handle(
          _stampMeta, stamp.isAcceptableOrUnknown(data['stamp']!, _stampMeta));
    } else if (isInserting) {
      context.missing(_stampMeta);
    }
    if (data.containsKey('tcs')) {
      context.handle(
          _tcsMeta, tcs.isAcceptableOrUnknown(data['tcs']!, _tcsMeta));
    } else if (isInserting) {
      context.missing(_tcsMeta);
    }
    if (data.containsKey('loading_freight')) {
      context.handle(
          _loadingFreightMeta,
          loadingFreight.isAcceptableOrUnknown(
              data['loading_freight']!, _loadingFreightMeta));
    } else if (isInserting) {
      context.missing(_loadingFreightMeta);
    }
    if (data.containsKey('net_amount')) {
      context.handle(_netAmountMeta,
          netAmount.isAcceptableOrUnknown(data['net_amount']!, _netAmountMeta));
    } else if (isInserting) {
      context.missing(_netAmountMeta);
    }
    if (data.containsKey('total_amount')) {
      context.handle(
          _totalAmountMeta,
          totalAmount.isAcceptableOrUnknown(
              data['total_amount']!, _totalAmountMeta));
    } else if (isInserting) {
      context.missing(_totalAmountMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    if (data.containsKey('bill_date')) {
      context.handle(_billDateMeta,
          billDate.isAcceptableOrUnknown(data['bill_date']!, _billDateMeta));
    } else if (isInserting) {
      context.missing(_billDateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedPurchaseBill map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedPurchaseBill(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      supplierId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}supplier_id'])!,
      billNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bill_no']),
      challanNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}challan_no']),
      noteNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note_no']),
      payMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pay_mode'])!,
      tpNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tp_no']),
      tpDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tp_date']),
      stNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}st_no']),
      deviceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_id']),
      returnedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}returned_at']),
      returnedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}returned_by']),
      discount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}discount'])!,
      vat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}vat'])!,
      stamp: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}stamp'])!,
      tcs: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}tcs'])!,
      loadingFreight: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}loading_freight'])!,
      netAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}net_amount'])!,
      totalAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total_amount'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
      billDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}bill_date'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CachedPurchaseBillsTable createAlias(String alias) {
    return $CachedPurchaseBillsTable(attachedDatabase, alias);
  }
}

class CachedPurchaseBill extends DataClass
    implements Insertable<CachedPurchaseBill> {
  final String id;
  final String supplierId;
  final String? billNo;
  final String? challanNo;
  final String? noteNo;
  final String payMode;
  final String? tpNo;
  final String? tpDate;
  final String? stNo;
  final String? deviceId;

  /// Set when the whole purchase was returned to the supplier. The bill is
  /// kept for the audit trail; reports and lists exclude it.
  final DateTime? returnedAt;
  final String? returnedBy;
  final double discount;
  final double vat;
  final double stamp;
  final double tcs;
  final double loadingFreight;
  final double netAmount;
  final double totalAmount;
  final String syncStatus;
  final DateTime billDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CachedPurchaseBill(
      {required this.id,
      required this.supplierId,
      this.billNo,
      this.challanNo,
      this.noteNo,
      required this.payMode,
      this.tpNo,
      this.tpDate,
      this.stNo,
      this.deviceId,
      this.returnedAt,
      this.returnedBy,
      required this.discount,
      required this.vat,
      required this.stamp,
      required this.tcs,
      required this.loadingFreight,
      required this.netAmount,
      required this.totalAmount,
      required this.syncStatus,
      required this.billDate,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['supplier_id'] = Variable<String>(supplierId);
    if (!nullToAbsent || billNo != null) {
      map['bill_no'] = Variable<String>(billNo);
    }
    if (!nullToAbsent || challanNo != null) {
      map['challan_no'] = Variable<String>(challanNo);
    }
    if (!nullToAbsent || noteNo != null) {
      map['note_no'] = Variable<String>(noteNo);
    }
    map['pay_mode'] = Variable<String>(payMode);
    if (!nullToAbsent || tpNo != null) {
      map['tp_no'] = Variable<String>(tpNo);
    }
    if (!nullToAbsent || tpDate != null) {
      map['tp_date'] = Variable<String>(tpDate);
    }
    if (!nullToAbsent || stNo != null) {
      map['st_no'] = Variable<String>(stNo);
    }
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    if (!nullToAbsent || returnedAt != null) {
      map['returned_at'] = Variable<DateTime>(returnedAt);
    }
    if (!nullToAbsent || returnedBy != null) {
      map['returned_by'] = Variable<String>(returnedBy);
    }
    map['discount'] = Variable<double>(discount);
    map['vat'] = Variable<double>(vat);
    map['stamp'] = Variable<double>(stamp);
    map['tcs'] = Variable<double>(tcs);
    map['loading_freight'] = Variable<double>(loadingFreight);
    map['net_amount'] = Variable<double>(netAmount);
    map['total_amount'] = Variable<double>(totalAmount);
    map['sync_status'] = Variable<String>(syncStatus);
    map['bill_date'] = Variable<DateTime>(billDate);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CachedPurchaseBillsCompanion toCompanion(bool nullToAbsent) {
    return CachedPurchaseBillsCompanion(
      id: Value(id),
      supplierId: Value(supplierId),
      billNo:
          billNo == null && nullToAbsent ? const Value.absent() : Value(billNo),
      challanNo: challanNo == null && nullToAbsent
          ? const Value.absent()
          : Value(challanNo),
      noteNo:
          noteNo == null && nullToAbsent ? const Value.absent() : Value(noteNo),
      payMode: Value(payMode),
      tpNo: tpNo == null && nullToAbsent ? const Value.absent() : Value(tpNo),
      tpDate:
          tpDate == null && nullToAbsent ? const Value.absent() : Value(tpDate),
      stNo: stNo == null && nullToAbsent ? const Value.absent() : Value(stNo),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      returnedAt: returnedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(returnedAt),
      returnedBy: returnedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(returnedBy),
      discount: Value(discount),
      vat: Value(vat),
      stamp: Value(stamp),
      tcs: Value(tcs),
      loadingFreight: Value(loadingFreight),
      netAmount: Value(netAmount),
      totalAmount: Value(totalAmount),
      syncStatus: Value(syncStatus),
      billDate: Value(billDate),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CachedPurchaseBill.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedPurchaseBill(
      id: serializer.fromJson<String>(json['id']),
      supplierId: serializer.fromJson<String>(json['supplierId']),
      billNo: serializer.fromJson<String?>(json['billNo']),
      challanNo: serializer.fromJson<String?>(json['challanNo']),
      noteNo: serializer.fromJson<String?>(json['noteNo']),
      payMode: serializer.fromJson<String>(json['payMode']),
      tpNo: serializer.fromJson<String?>(json['tpNo']),
      tpDate: serializer.fromJson<String?>(json['tpDate']),
      stNo: serializer.fromJson<String?>(json['stNo']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      returnedAt: serializer.fromJson<DateTime?>(json['returnedAt']),
      returnedBy: serializer.fromJson<String?>(json['returnedBy']),
      discount: serializer.fromJson<double>(json['discount']),
      vat: serializer.fromJson<double>(json['vat']),
      stamp: serializer.fromJson<double>(json['stamp']),
      tcs: serializer.fromJson<double>(json['tcs']),
      loadingFreight: serializer.fromJson<double>(json['loadingFreight']),
      netAmount: serializer.fromJson<double>(json['netAmount']),
      totalAmount: serializer.fromJson<double>(json['totalAmount']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      billDate: serializer.fromJson<DateTime>(json['billDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'supplierId': serializer.toJson<String>(supplierId),
      'billNo': serializer.toJson<String?>(billNo),
      'challanNo': serializer.toJson<String?>(challanNo),
      'noteNo': serializer.toJson<String?>(noteNo),
      'payMode': serializer.toJson<String>(payMode),
      'tpNo': serializer.toJson<String?>(tpNo),
      'tpDate': serializer.toJson<String?>(tpDate),
      'stNo': serializer.toJson<String?>(stNo),
      'deviceId': serializer.toJson<String?>(deviceId),
      'returnedAt': serializer.toJson<DateTime?>(returnedAt),
      'returnedBy': serializer.toJson<String?>(returnedBy),
      'discount': serializer.toJson<double>(discount),
      'vat': serializer.toJson<double>(vat),
      'stamp': serializer.toJson<double>(stamp),
      'tcs': serializer.toJson<double>(tcs),
      'loadingFreight': serializer.toJson<double>(loadingFreight),
      'netAmount': serializer.toJson<double>(netAmount),
      'totalAmount': serializer.toJson<double>(totalAmount),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'billDate': serializer.toJson<DateTime>(billDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CachedPurchaseBill copyWith(
          {String? id,
          String? supplierId,
          Value<String?> billNo = const Value.absent(),
          Value<String?> challanNo = const Value.absent(),
          Value<String?> noteNo = const Value.absent(),
          String? payMode,
          Value<String?> tpNo = const Value.absent(),
          Value<String?> tpDate = const Value.absent(),
          Value<String?> stNo = const Value.absent(),
          Value<String?> deviceId = const Value.absent(),
          Value<DateTime?> returnedAt = const Value.absent(),
          Value<String?> returnedBy = const Value.absent(),
          double? discount,
          double? vat,
          double? stamp,
          double? tcs,
          double? loadingFreight,
          double? netAmount,
          double? totalAmount,
          String? syncStatus,
          DateTime? billDate,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      CachedPurchaseBill(
        id: id ?? this.id,
        supplierId: supplierId ?? this.supplierId,
        billNo: billNo.present ? billNo.value : this.billNo,
        challanNo: challanNo.present ? challanNo.value : this.challanNo,
        noteNo: noteNo.present ? noteNo.value : this.noteNo,
        payMode: payMode ?? this.payMode,
        tpNo: tpNo.present ? tpNo.value : this.tpNo,
        tpDate: tpDate.present ? tpDate.value : this.tpDate,
        stNo: stNo.present ? stNo.value : this.stNo,
        deviceId: deviceId.present ? deviceId.value : this.deviceId,
        returnedAt: returnedAt.present ? returnedAt.value : this.returnedAt,
        returnedBy: returnedBy.present ? returnedBy.value : this.returnedBy,
        discount: discount ?? this.discount,
        vat: vat ?? this.vat,
        stamp: stamp ?? this.stamp,
        tcs: tcs ?? this.tcs,
        loadingFreight: loadingFreight ?? this.loadingFreight,
        netAmount: netAmount ?? this.netAmount,
        totalAmount: totalAmount ?? this.totalAmount,
        syncStatus: syncStatus ?? this.syncStatus,
        billDate: billDate ?? this.billDate,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  CachedPurchaseBill copyWithCompanion(CachedPurchaseBillsCompanion data) {
    return CachedPurchaseBill(
      id: data.id.present ? data.id.value : this.id,
      supplierId:
          data.supplierId.present ? data.supplierId.value : this.supplierId,
      billNo: data.billNo.present ? data.billNo.value : this.billNo,
      challanNo: data.challanNo.present ? data.challanNo.value : this.challanNo,
      noteNo: data.noteNo.present ? data.noteNo.value : this.noteNo,
      payMode: data.payMode.present ? data.payMode.value : this.payMode,
      tpNo: data.tpNo.present ? data.tpNo.value : this.tpNo,
      tpDate: data.tpDate.present ? data.tpDate.value : this.tpDate,
      stNo: data.stNo.present ? data.stNo.value : this.stNo,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      returnedAt:
          data.returnedAt.present ? data.returnedAt.value : this.returnedAt,
      returnedBy:
          data.returnedBy.present ? data.returnedBy.value : this.returnedBy,
      discount: data.discount.present ? data.discount.value : this.discount,
      vat: data.vat.present ? data.vat.value : this.vat,
      stamp: data.stamp.present ? data.stamp.value : this.stamp,
      tcs: data.tcs.present ? data.tcs.value : this.tcs,
      loadingFreight: data.loadingFreight.present
          ? data.loadingFreight.value
          : this.loadingFreight,
      netAmount: data.netAmount.present ? data.netAmount.value : this.netAmount,
      totalAmount:
          data.totalAmount.present ? data.totalAmount.value : this.totalAmount,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
      billDate: data.billDate.present ? data.billDate.value : this.billDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedPurchaseBill(')
          ..write('id: $id, ')
          ..write('supplierId: $supplierId, ')
          ..write('billNo: $billNo, ')
          ..write('challanNo: $challanNo, ')
          ..write('noteNo: $noteNo, ')
          ..write('payMode: $payMode, ')
          ..write('tpNo: $tpNo, ')
          ..write('tpDate: $tpDate, ')
          ..write('stNo: $stNo, ')
          ..write('deviceId: $deviceId, ')
          ..write('returnedAt: $returnedAt, ')
          ..write('returnedBy: $returnedBy, ')
          ..write('discount: $discount, ')
          ..write('vat: $vat, ')
          ..write('stamp: $stamp, ')
          ..write('tcs: $tcs, ')
          ..write('loadingFreight: $loadingFreight, ')
          ..write('netAmount: $netAmount, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('billDate: $billDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        supplierId,
        billNo,
        challanNo,
        noteNo,
        payMode,
        tpNo,
        tpDate,
        stNo,
        deviceId,
        returnedAt,
        returnedBy,
        discount,
        vat,
        stamp,
        tcs,
        loadingFreight,
        netAmount,
        totalAmount,
        syncStatus,
        billDate,
        createdAt,
        updatedAt
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedPurchaseBill &&
          other.id == this.id &&
          other.supplierId == this.supplierId &&
          other.billNo == this.billNo &&
          other.challanNo == this.challanNo &&
          other.noteNo == this.noteNo &&
          other.payMode == this.payMode &&
          other.tpNo == this.tpNo &&
          other.tpDate == this.tpDate &&
          other.stNo == this.stNo &&
          other.deviceId == this.deviceId &&
          other.returnedAt == this.returnedAt &&
          other.returnedBy == this.returnedBy &&
          other.discount == this.discount &&
          other.vat == this.vat &&
          other.stamp == this.stamp &&
          other.tcs == this.tcs &&
          other.loadingFreight == this.loadingFreight &&
          other.netAmount == this.netAmount &&
          other.totalAmount == this.totalAmount &&
          other.syncStatus == this.syncStatus &&
          other.billDate == this.billDate &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CachedPurchaseBillsCompanion extends UpdateCompanion<CachedPurchaseBill> {
  final Value<String> id;
  final Value<String> supplierId;
  final Value<String?> billNo;
  final Value<String?> challanNo;
  final Value<String?> noteNo;
  final Value<String> payMode;
  final Value<String?> tpNo;
  final Value<String?> tpDate;
  final Value<String?> stNo;
  final Value<String?> deviceId;
  final Value<DateTime?> returnedAt;
  final Value<String?> returnedBy;
  final Value<double> discount;
  final Value<double> vat;
  final Value<double> stamp;
  final Value<double> tcs;
  final Value<double> loadingFreight;
  final Value<double> netAmount;
  final Value<double> totalAmount;
  final Value<String> syncStatus;
  final Value<DateTime> billDate;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CachedPurchaseBillsCompanion({
    this.id = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.billNo = const Value.absent(),
    this.challanNo = const Value.absent(),
    this.noteNo = const Value.absent(),
    this.payMode = const Value.absent(),
    this.tpNo = const Value.absent(),
    this.tpDate = const Value.absent(),
    this.stNo = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.returnedAt = const Value.absent(),
    this.returnedBy = const Value.absent(),
    this.discount = const Value.absent(),
    this.vat = const Value.absent(),
    this.stamp = const Value.absent(),
    this.tcs = const Value.absent(),
    this.loadingFreight = const Value.absent(),
    this.netAmount = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.billDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedPurchaseBillsCompanion.insert({
    required String id,
    required String supplierId,
    this.billNo = const Value.absent(),
    this.challanNo = const Value.absent(),
    this.noteNo = const Value.absent(),
    required String payMode,
    this.tpNo = const Value.absent(),
    this.tpDate = const Value.absent(),
    this.stNo = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.returnedAt = const Value.absent(),
    this.returnedBy = const Value.absent(),
    required double discount,
    required double vat,
    required double stamp,
    required double tcs,
    required double loadingFreight,
    required double netAmount,
    required double totalAmount,
    this.syncStatus = const Value.absent(),
    required DateTime billDate,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        supplierId = Value(supplierId),
        payMode = Value(payMode),
        discount = Value(discount),
        vat = Value(vat),
        stamp = Value(stamp),
        tcs = Value(tcs),
        loadingFreight = Value(loadingFreight),
        netAmount = Value(netAmount),
        totalAmount = Value(totalAmount),
        billDate = Value(billDate);
  static Insertable<CachedPurchaseBill> custom({
    Expression<String>? id,
    Expression<String>? supplierId,
    Expression<String>? billNo,
    Expression<String>? challanNo,
    Expression<String>? noteNo,
    Expression<String>? payMode,
    Expression<String>? tpNo,
    Expression<String>? tpDate,
    Expression<String>? stNo,
    Expression<String>? deviceId,
    Expression<DateTime>? returnedAt,
    Expression<String>? returnedBy,
    Expression<double>? discount,
    Expression<double>? vat,
    Expression<double>? stamp,
    Expression<double>? tcs,
    Expression<double>? loadingFreight,
    Expression<double>? netAmount,
    Expression<double>? totalAmount,
    Expression<String>? syncStatus,
    Expression<DateTime>? billDate,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (supplierId != null) 'supplier_id': supplierId,
      if (billNo != null) 'bill_no': billNo,
      if (challanNo != null) 'challan_no': challanNo,
      if (noteNo != null) 'note_no': noteNo,
      if (payMode != null) 'pay_mode': payMode,
      if (tpNo != null) 'tp_no': tpNo,
      if (tpDate != null) 'tp_date': tpDate,
      if (stNo != null) 'st_no': stNo,
      if (deviceId != null) 'device_id': deviceId,
      if (returnedAt != null) 'returned_at': returnedAt,
      if (returnedBy != null) 'returned_by': returnedBy,
      if (discount != null) 'discount': discount,
      if (vat != null) 'vat': vat,
      if (stamp != null) 'stamp': stamp,
      if (tcs != null) 'tcs': tcs,
      if (loadingFreight != null) 'loading_freight': loadingFreight,
      if (netAmount != null) 'net_amount': netAmount,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (billDate != null) 'bill_date': billDate,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedPurchaseBillsCompanion copyWith(
      {Value<String>? id,
      Value<String>? supplierId,
      Value<String?>? billNo,
      Value<String?>? challanNo,
      Value<String?>? noteNo,
      Value<String>? payMode,
      Value<String?>? tpNo,
      Value<String?>? tpDate,
      Value<String?>? stNo,
      Value<String?>? deviceId,
      Value<DateTime?>? returnedAt,
      Value<String?>? returnedBy,
      Value<double>? discount,
      Value<double>? vat,
      Value<double>? stamp,
      Value<double>? tcs,
      Value<double>? loadingFreight,
      Value<double>? netAmount,
      Value<double>? totalAmount,
      Value<String>? syncStatus,
      Value<DateTime>? billDate,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return CachedPurchaseBillsCompanion(
      id: id ?? this.id,
      supplierId: supplierId ?? this.supplierId,
      billNo: billNo ?? this.billNo,
      challanNo: challanNo ?? this.challanNo,
      noteNo: noteNo ?? this.noteNo,
      payMode: payMode ?? this.payMode,
      tpNo: tpNo ?? this.tpNo,
      tpDate: tpDate ?? this.tpDate,
      stNo: stNo ?? this.stNo,
      deviceId: deviceId ?? this.deviceId,
      returnedAt: returnedAt ?? this.returnedAt,
      returnedBy: returnedBy ?? this.returnedBy,
      discount: discount ?? this.discount,
      vat: vat ?? this.vat,
      stamp: stamp ?? this.stamp,
      tcs: tcs ?? this.tcs,
      loadingFreight: loadingFreight ?? this.loadingFreight,
      netAmount: netAmount ?? this.netAmount,
      totalAmount: totalAmount ?? this.totalAmount,
      syncStatus: syncStatus ?? this.syncStatus,
      billDate: billDate ?? this.billDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (billNo.present) {
      map['bill_no'] = Variable<String>(billNo.value);
    }
    if (challanNo.present) {
      map['challan_no'] = Variable<String>(challanNo.value);
    }
    if (noteNo.present) {
      map['note_no'] = Variable<String>(noteNo.value);
    }
    if (payMode.present) {
      map['pay_mode'] = Variable<String>(payMode.value);
    }
    if (tpNo.present) {
      map['tp_no'] = Variable<String>(tpNo.value);
    }
    if (tpDate.present) {
      map['tp_date'] = Variable<String>(tpDate.value);
    }
    if (stNo.present) {
      map['st_no'] = Variable<String>(stNo.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (returnedAt.present) {
      map['returned_at'] = Variable<DateTime>(returnedAt.value);
    }
    if (returnedBy.present) {
      map['returned_by'] = Variable<String>(returnedBy.value);
    }
    if (discount.present) {
      map['discount'] = Variable<double>(discount.value);
    }
    if (vat.present) {
      map['vat'] = Variable<double>(vat.value);
    }
    if (stamp.present) {
      map['stamp'] = Variable<double>(stamp.value);
    }
    if (tcs.present) {
      map['tcs'] = Variable<double>(tcs.value);
    }
    if (loadingFreight.present) {
      map['loading_freight'] = Variable<double>(loadingFreight.value);
    }
    if (netAmount.present) {
      map['net_amount'] = Variable<double>(netAmount.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<double>(totalAmount.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (billDate.present) {
      map['bill_date'] = Variable<DateTime>(billDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedPurchaseBillsCompanion(')
          ..write('id: $id, ')
          ..write('supplierId: $supplierId, ')
          ..write('billNo: $billNo, ')
          ..write('challanNo: $challanNo, ')
          ..write('noteNo: $noteNo, ')
          ..write('payMode: $payMode, ')
          ..write('tpNo: $tpNo, ')
          ..write('tpDate: $tpDate, ')
          ..write('stNo: $stNo, ')
          ..write('deviceId: $deviceId, ')
          ..write('returnedAt: $returnedAt, ')
          ..write('returnedBy: $returnedBy, ')
          ..write('discount: $discount, ')
          ..write('vat: $vat, ')
          ..write('stamp: $stamp, ')
          ..write('tcs: $tcs, ')
          ..write('loadingFreight: $loadingFreight, ')
          ..write('netAmount: $netAmount, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('billDate: $billDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedPurchaseLineItemsTable extends CachedPurchaseLineItems
    with TableInfo<$CachedPurchaseLineItemsTable, CachedPurchaseLineItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedPurchaseLineItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _purchaseBillIdMeta =
      const VerificationMeta('purchaseBillId');
  @override
  late final GeneratedColumn<String> purchaseBillId = GeneratedColumn<String>(
      'purchase_bill_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _materialIdMeta =
      const VerificationMeta('materialId');
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
      'material_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _batchNoMeta =
      const VerificationMeta('batchNo');
  @override
  late final GeneratedColumn<String> batchNo = GeneratedColumn<String>(
      'batch_no', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _packingMeta =
      const VerificationMeta('packing');
  @override
  late final GeneratedColumn<String> packing = GeneratedColumn<String>(
      'packing', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<int> qty = GeneratedColumn<int>(
      'qty', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _rateMeta = const VerificationMeta('rate');
  @override
  late final GeneratedColumn<double> rate = GeneratedColumn<double>(
      'rate', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _disPercentMeta =
      const VerificationMeta('disPercent');
  @override
  late final GeneratedColumn<double> disPercent = GeneratedColumn<double>(
      'dis_percent', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _disAmountMeta =
      const VerificationMeta('disAmount');
  @override
  late final GeneratedColumn<double> disAmount = GeneratedColumn<double>(
      'dis_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _taxPercentMeta =
      const VerificationMeta('taxPercent');
  @override
  late final GeneratedColumn<double> taxPercent = GeneratedColumn<double>(
      'tax_percent', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _taxAmountMeta =
      const VerificationMeta('taxAmount');
  @override
  late final GeneratedColumn<double> taxAmount = GeneratedColumn<double>(
      'tax_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _lineNumberMeta =
      const VerificationMeta('lineNumber');
  @override
  late final GeneratedColumn<int> lineNumber = GeneratedColumn<int>(
      'line_number', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        purchaseBillId,
        materialId,
        batchNo,
        packing,
        qty,
        rate,
        disPercent,
        disAmount,
        taxPercent,
        taxAmount,
        amount,
        lineNumber
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_purchase_line_items';
  @override
  VerificationContext validateIntegrity(
      Insertable<CachedPurchaseLineItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('purchase_bill_id')) {
      context.handle(
          _purchaseBillIdMeta,
          purchaseBillId.isAcceptableOrUnknown(
              data['purchase_bill_id']!, _purchaseBillIdMeta));
    } else if (isInserting) {
      context.missing(_purchaseBillIdMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
          _materialIdMeta,
          materialId.isAcceptableOrUnknown(
              data['material_id']!, _materialIdMeta));
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('batch_no')) {
      context.handle(_batchNoMeta,
          batchNo.isAcceptableOrUnknown(data['batch_no']!, _batchNoMeta));
    } else if (isInserting) {
      context.missing(_batchNoMeta);
    }
    if (data.containsKey('packing')) {
      context.handle(_packingMeta,
          packing.isAcceptableOrUnknown(data['packing']!, _packingMeta));
    }
    if (data.containsKey('qty')) {
      context.handle(
          _qtyMeta, qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta));
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('rate')) {
      context.handle(
          _rateMeta, rate.isAcceptableOrUnknown(data['rate']!, _rateMeta));
    } else if (isInserting) {
      context.missing(_rateMeta);
    }
    if (data.containsKey('dis_percent')) {
      context.handle(
          _disPercentMeta,
          disPercent.isAcceptableOrUnknown(
              data['dis_percent']!, _disPercentMeta));
    } else if (isInserting) {
      context.missing(_disPercentMeta);
    }
    if (data.containsKey('dis_amount')) {
      context.handle(_disAmountMeta,
          disAmount.isAcceptableOrUnknown(data['dis_amount']!, _disAmountMeta));
    } else if (isInserting) {
      context.missing(_disAmountMeta);
    }
    if (data.containsKey('tax_percent')) {
      context.handle(
          _taxPercentMeta,
          taxPercent.isAcceptableOrUnknown(
              data['tax_percent']!, _taxPercentMeta));
    } else if (isInserting) {
      context.missing(_taxPercentMeta);
    }
    if (data.containsKey('tax_amount')) {
      context.handle(_taxAmountMeta,
          taxAmount.isAcceptableOrUnknown(data['tax_amount']!, _taxAmountMeta));
    } else if (isInserting) {
      context.missing(_taxAmountMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('line_number')) {
      context.handle(
          _lineNumberMeta,
          lineNumber.isAcceptableOrUnknown(
              data['line_number']!, _lineNumberMeta));
    } else if (isInserting) {
      context.missing(_lineNumberMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedPurchaseLineItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedPurchaseLineItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      purchaseBillId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}purchase_bill_id'])!,
      materialId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}material_id'])!,
      batchNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}batch_no'])!,
      packing: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}packing']),
      qty: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}qty'])!,
      rate: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}rate'])!,
      disPercent: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}dis_percent'])!,
      disAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}dis_amount'])!,
      taxPercent: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}tax_percent'])!,
      taxAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}tax_amount'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      lineNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}line_number'])!,
    );
  }

  @override
  $CachedPurchaseLineItemsTable createAlias(String alias) {
    return $CachedPurchaseLineItemsTable(attachedDatabase, alias);
  }
}

class CachedPurchaseLineItem extends DataClass
    implements Insertable<CachedPurchaseLineItem> {
  final String id;
  final String purchaseBillId;
  final String materialId;
  final String batchNo;
  final String? packing;
  final int qty;
  final double rate;
  final double disPercent;
  final double disAmount;
  final double taxPercent;
  final double taxAmount;
  final double amount;
  final int lineNumber;
  const CachedPurchaseLineItem(
      {required this.id,
      required this.purchaseBillId,
      required this.materialId,
      required this.batchNo,
      this.packing,
      required this.qty,
      required this.rate,
      required this.disPercent,
      required this.disAmount,
      required this.taxPercent,
      required this.taxAmount,
      required this.amount,
      required this.lineNumber});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['purchase_bill_id'] = Variable<String>(purchaseBillId);
    map['material_id'] = Variable<String>(materialId);
    map['batch_no'] = Variable<String>(batchNo);
    if (!nullToAbsent || packing != null) {
      map['packing'] = Variable<String>(packing);
    }
    map['qty'] = Variable<int>(qty);
    map['rate'] = Variable<double>(rate);
    map['dis_percent'] = Variable<double>(disPercent);
    map['dis_amount'] = Variable<double>(disAmount);
    map['tax_percent'] = Variable<double>(taxPercent);
    map['tax_amount'] = Variable<double>(taxAmount);
    map['amount'] = Variable<double>(amount);
    map['line_number'] = Variable<int>(lineNumber);
    return map;
  }

  CachedPurchaseLineItemsCompanion toCompanion(bool nullToAbsent) {
    return CachedPurchaseLineItemsCompanion(
      id: Value(id),
      purchaseBillId: Value(purchaseBillId),
      materialId: Value(materialId),
      batchNo: Value(batchNo),
      packing: packing == null && nullToAbsent
          ? const Value.absent()
          : Value(packing),
      qty: Value(qty),
      rate: Value(rate),
      disPercent: Value(disPercent),
      disAmount: Value(disAmount),
      taxPercent: Value(taxPercent),
      taxAmount: Value(taxAmount),
      amount: Value(amount),
      lineNumber: Value(lineNumber),
    );
  }

  factory CachedPurchaseLineItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedPurchaseLineItem(
      id: serializer.fromJson<String>(json['id']),
      purchaseBillId: serializer.fromJson<String>(json['purchaseBillId']),
      materialId: serializer.fromJson<String>(json['materialId']),
      batchNo: serializer.fromJson<String>(json['batchNo']),
      packing: serializer.fromJson<String?>(json['packing']),
      qty: serializer.fromJson<int>(json['qty']),
      rate: serializer.fromJson<double>(json['rate']),
      disPercent: serializer.fromJson<double>(json['disPercent']),
      disAmount: serializer.fromJson<double>(json['disAmount']),
      taxPercent: serializer.fromJson<double>(json['taxPercent']),
      taxAmount: serializer.fromJson<double>(json['taxAmount']),
      amount: serializer.fromJson<double>(json['amount']),
      lineNumber: serializer.fromJson<int>(json['lineNumber']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'purchaseBillId': serializer.toJson<String>(purchaseBillId),
      'materialId': serializer.toJson<String>(materialId),
      'batchNo': serializer.toJson<String>(batchNo),
      'packing': serializer.toJson<String?>(packing),
      'qty': serializer.toJson<int>(qty),
      'rate': serializer.toJson<double>(rate),
      'disPercent': serializer.toJson<double>(disPercent),
      'disAmount': serializer.toJson<double>(disAmount),
      'taxPercent': serializer.toJson<double>(taxPercent),
      'taxAmount': serializer.toJson<double>(taxAmount),
      'amount': serializer.toJson<double>(amount),
      'lineNumber': serializer.toJson<int>(lineNumber),
    };
  }

  CachedPurchaseLineItem copyWith(
          {String? id,
          String? purchaseBillId,
          String? materialId,
          String? batchNo,
          Value<String?> packing = const Value.absent(),
          int? qty,
          double? rate,
          double? disPercent,
          double? disAmount,
          double? taxPercent,
          double? taxAmount,
          double? amount,
          int? lineNumber}) =>
      CachedPurchaseLineItem(
        id: id ?? this.id,
        purchaseBillId: purchaseBillId ?? this.purchaseBillId,
        materialId: materialId ?? this.materialId,
        batchNo: batchNo ?? this.batchNo,
        packing: packing.present ? packing.value : this.packing,
        qty: qty ?? this.qty,
        rate: rate ?? this.rate,
        disPercent: disPercent ?? this.disPercent,
        disAmount: disAmount ?? this.disAmount,
        taxPercent: taxPercent ?? this.taxPercent,
        taxAmount: taxAmount ?? this.taxAmount,
        amount: amount ?? this.amount,
        lineNumber: lineNumber ?? this.lineNumber,
      );
  CachedPurchaseLineItem copyWithCompanion(
      CachedPurchaseLineItemsCompanion data) {
    return CachedPurchaseLineItem(
      id: data.id.present ? data.id.value : this.id,
      purchaseBillId: data.purchaseBillId.present
          ? data.purchaseBillId.value
          : this.purchaseBillId,
      materialId:
          data.materialId.present ? data.materialId.value : this.materialId,
      batchNo: data.batchNo.present ? data.batchNo.value : this.batchNo,
      packing: data.packing.present ? data.packing.value : this.packing,
      qty: data.qty.present ? data.qty.value : this.qty,
      rate: data.rate.present ? data.rate.value : this.rate,
      disPercent:
          data.disPercent.present ? data.disPercent.value : this.disPercent,
      disAmount: data.disAmount.present ? data.disAmount.value : this.disAmount,
      taxPercent:
          data.taxPercent.present ? data.taxPercent.value : this.taxPercent,
      taxAmount: data.taxAmount.present ? data.taxAmount.value : this.taxAmount,
      amount: data.amount.present ? data.amount.value : this.amount,
      lineNumber:
          data.lineNumber.present ? data.lineNumber.value : this.lineNumber,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedPurchaseLineItem(')
          ..write('id: $id, ')
          ..write('purchaseBillId: $purchaseBillId, ')
          ..write('materialId: $materialId, ')
          ..write('batchNo: $batchNo, ')
          ..write('packing: $packing, ')
          ..write('qty: $qty, ')
          ..write('rate: $rate, ')
          ..write('disPercent: $disPercent, ')
          ..write('disAmount: $disAmount, ')
          ..write('taxPercent: $taxPercent, ')
          ..write('taxAmount: $taxAmount, ')
          ..write('amount: $amount, ')
          ..write('lineNumber: $lineNumber')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      purchaseBillId,
      materialId,
      batchNo,
      packing,
      qty,
      rate,
      disPercent,
      disAmount,
      taxPercent,
      taxAmount,
      amount,
      lineNumber);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedPurchaseLineItem &&
          other.id == this.id &&
          other.purchaseBillId == this.purchaseBillId &&
          other.materialId == this.materialId &&
          other.batchNo == this.batchNo &&
          other.packing == this.packing &&
          other.qty == this.qty &&
          other.rate == this.rate &&
          other.disPercent == this.disPercent &&
          other.disAmount == this.disAmount &&
          other.taxPercent == this.taxPercent &&
          other.taxAmount == this.taxAmount &&
          other.amount == this.amount &&
          other.lineNumber == this.lineNumber);
}

class CachedPurchaseLineItemsCompanion
    extends UpdateCompanion<CachedPurchaseLineItem> {
  final Value<String> id;
  final Value<String> purchaseBillId;
  final Value<String> materialId;
  final Value<String> batchNo;
  final Value<String?> packing;
  final Value<int> qty;
  final Value<double> rate;
  final Value<double> disPercent;
  final Value<double> disAmount;
  final Value<double> taxPercent;
  final Value<double> taxAmount;
  final Value<double> amount;
  final Value<int> lineNumber;
  final Value<int> rowid;
  const CachedPurchaseLineItemsCompanion({
    this.id = const Value.absent(),
    this.purchaseBillId = const Value.absent(),
    this.materialId = const Value.absent(),
    this.batchNo = const Value.absent(),
    this.packing = const Value.absent(),
    this.qty = const Value.absent(),
    this.rate = const Value.absent(),
    this.disPercent = const Value.absent(),
    this.disAmount = const Value.absent(),
    this.taxPercent = const Value.absent(),
    this.taxAmount = const Value.absent(),
    this.amount = const Value.absent(),
    this.lineNumber = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedPurchaseLineItemsCompanion.insert({
    required String id,
    required String purchaseBillId,
    required String materialId,
    required String batchNo,
    this.packing = const Value.absent(),
    required int qty,
    required double rate,
    required double disPercent,
    required double disAmount,
    required double taxPercent,
    required double taxAmount,
    required double amount,
    required int lineNumber,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        purchaseBillId = Value(purchaseBillId),
        materialId = Value(materialId),
        batchNo = Value(batchNo),
        qty = Value(qty),
        rate = Value(rate),
        disPercent = Value(disPercent),
        disAmount = Value(disAmount),
        taxPercent = Value(taxPercent),
        taxAmount = Value(taxAmount),
        amount = Value(amount),
        lineNumber = Value(lineNumber);
  static Insertable<CachedPurchaseLineItem> custom({
    Expression<String>? id,
    Expression<String>? purchaseBillId,
    Expression<String>? materialId,
    Expression<String>? batchNo,
    Expression<String>? packing,
    Expression<int>? qty,
    Expression<double>? rate,
    Expression<double>? disPercent,
    Expression<double>? disAmount,
    Expression<double>? taxPercent,
    Expression<double>? taxAmount,
    Expression<double>? amount,
    Expression<int>? lineNumber,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (purchaseBillId != null) 'purchase_bill_id': purchaseBillId,
      if (materialId != null) 'material_id': materialId,
      if (batchNo != null) 'batch_no': batchNo,
      if (packing != null) 'packing': packing,
      if (qty != null) 'qty': qty,
      if (rate != null) 'rate': rate,
      if (disPercent != null) 'dis_percent': disPercent,
      if (disAmount != null) 'dis_amount': disAmount,
      if (taxPercent != null) 'tax_percent': taxPercent,
      if (taxAmount != null) 'tax_amount': taxAmount,
      if (amount != null) 'amount': amount,
      if (lineNumber != null) 'line_number': lineNumber,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedPurchaseLineItemsCompanion copyWith(
      {Value<String>? id,
      Value<String>? purchaseBillId,
      Value<String>? materialId,
      Value<String>? batchNo,
      Value<String?>? packing,
      Value<int>? qty,
      Value<double>? rate,
      Value<double>? disPercent,
      Value<double>? disAmount,
      Value<double>? taxPercent,
      Value<double>? taxAmount,
      Value<double>? amount,
      Value<int>? lineNumber,
      Value<int>? rowid}) {
    return CachedPurchaseLineItemsCompanion(
      id: id ?? this.id,
      purchaseBillId: purchaseBillId ?? this.purchaseBillId,
      materialId: materialId ?? this.materialId,
      batchNo: batchNo ?? this.batchNo,
      packing: packing ?? this.packing,
      qty: qty ?? this.qty,
      rate: rate ?? this.rate,
      disPercent: disPercent ?? this.disPercent,
      disAmount: disAmount ?? this.disAmount,
      taxPercent: taxPercent ?? this.taxPercent,
      taxAmount: taxAmount ?? this.taxAmount,
      amount: amount ?? this.amount,
      lineNumber: lineNumber ?? this.lineNumber,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (purchaseBillId.present) {
      map['purchase_bill_id'] = Variable<String>(purchaseBillId.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (batchNo.present) {
      map['batch_no'] = Variable<String>(batchNo.value);
    }
    if (packing.present) {
      map['packing'] = Variable<String>(packing.value);
    }
    if (qty.present) {
      map['qty'] = Variable<int>(qty.value);
    }
    if (rate.present) {
      map['rate'] = Variable<double>(rate.value);
    }
    if (disPercent.present) {
      map['dis_percent'] = Variable<double>(disPercent.value);
    }
    if (disAmount.present) {
      map['dis_amount'] = Variable<double>(disAmount.value);
    }
    if (taxPercent.present) {
      map['tax_percent'] = Variable<double>(taxPercent.value);
    }
    if (taxAmount.present) {
      map['tax_amount'] = Variable<double>(taxAmount.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (lineNumber.present) {
      map['line_number'] = Variable<int>(lineNumber.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedPurchaseLineItemsCompanion(')
          ..write('id: $id, ')
          ..write('purchaseBillId: $purchaseBillId, ')
          ..write('materialId: $materialId, ')
          ..write('batchNo: $batchNo, ')
          ..write('packing: $packing, ')
          ..write('qty: $qty, ')
          ..write('rate: $rate, ')
          ..write('disPercent: $disPercent, ')
          ..write('disAmount: $disAmount, ')
          ..write('taxPercent: $taxPercent, ')
          ..write('taxAmount: $taxAmount, ')
          ..write('amount: $amount, ')
          ..write('lineNumber: $lineNumber, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedSaleLineItemsTable extends CachedSaleLineItems
    with TableInfo<$CachedSaleLineItemsTable, CachedSaleLineItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedSaleLineItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _salesBillIdMeta =
      const VerificationMeta('salesBillId');
  @override
  late final GeneratedColumn<String> salesBillId = GeneratedColumn<String>(
      'sales_bill_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _materialIdMeta =
      const VerificationMeta('materialId');
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
      'material_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _barcodeNoMeta =
      const VerificationMeta('barcodeNo');
  @override
  late final GeneratedColumn<String> barcodeNo = GeneratedColumn<String>(
      'barcode_no', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _materialTypeMeta =
      const VerificationMeta('materialType');
  @override
  late final GeneratedColumn<String> materialType = GeneratedColumn<String>(
      'material_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _materialNameMeta =
      const VerificationMeta('materialName');
  @override
  late final GeneratedColumn<String> materialName = GeneratedColumn<String>(
      'material_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _batchNoMeta =
      const VerificationMeta('batchNo');
  @override
  late final GeneratedColumn<String> batchNo = GeneratedColumn<String>(
      'batch_no', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _packingMeta =
      const VerificationMeta('packing');
  @override
  late final GeneratedColumn<String> packing = GeneratedColumn<String>(
      'packing', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _quantityMeta =
      const VerificationMeta('quantity');
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
      'quantity', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _qtyCaseMeta =
      const VerificationMeta('qtyCase');
  @override
  late final GeneratedColumn<int> qtyCase = GeneratedColumn<int>(
      'qty_case', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _rateMeta = const VerificationMeta('rate');
  @override
  late final GeneratedColumn<double> rate = GeneratedColumn<double>(
      'rate', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _discountPercentMeta =
      const VerificationMeta('discountPercent');
  @override
  late final GeneratedColumn<double> discountPercent = GeneratedColumn<double>(
      'discount_percent', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _discountAmountMeta =
      const VerificationMeta('discountAmount');
  @override
  late final GeneratedColumn<double> discountAmount = GeneratedColumn<double>(
      'discount_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _taxPercentMeta =
      const VerificationMeta('taxPercent');
  @override
  late final GeneratedColumn<double> taxPercent = GeneratedColumn<double>(
      'tax_percent', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _taxAmountMeta =
      const VerificationMeta('taxAmount');
  @override
  late final GeneratedColumn<double> taxAmount = GeneratedColumn<double>(
      'tax_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _lineNumberMeta =
      const VerificationMeta('lineNumber');
  @override
  late final GeneratedColumn<int> lineNumber = GeneratedColumn<int>(
      'line_number', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        salesBillId,
        materialId,
        barcodeNo,
        materialType,
        materialName,
        batchNo,
        packing,
        quantity,
        qtyCase,
        rate,
        discountPercent,
        discountAmount,
        taxPercent,
        taxAmount,
        amount,
        lineNumber
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_sale_line_items';
  @override
  VerificationContext validateIntegrity(Insertable<CachedSaleLineItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sales_bill_id')) {
      context.handle(
          _salesBillIdMeta,
          salesBillId.isAcceptableOrUnknown(
              data['sales_bill_id']!, _salesBillIdMeta));
    } else if (isInserting) {
      context.missing(_salesBillIdMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
          _materialIdMeta,
          materialId.isAcceptableOrUnknown(
              data['material_id']!, _materialIdMeta));
    }
    if (data.containsKey('barcode_no')) {
      context.handle(_barcodeNoMeta,
          barcodeNo.isAcceptableOrUnknown(data['barcode_no']!, _barcodeNoMeta));
    } else if (isInserting) {
      context.missing(_barcodeNoMeta);
    }
    if (data.containsKey('material_type')) {
      context.handle(
          _materialTypeMeta,
          materialType.isAcceptableOrUnknown(
              data['material_type']!, _materialTypeMeta));
    } else if (isInserting) {
      context.missing(_materialTypeMeta);
    }
    if (data.containsKey('material_name')) {
      context.handle(
          _materialNameMeta,
          materialName.isAcceptableOrUnknown(
              data['material_name']!, _materialNameMeta));
    } else if (isInserting) {
      context.missing(_materialNameMeta);
    }
    if (data.containsKey('batch_no')) {
      context.handle(_batchNoMeta,
          batchNo.isAcceptableOrUnknown(data['batch_no']!, _batchNoMeta));
    }
    if (data.containsKey('packing')) {
      context.handle(_packingMeta,
          packing.isAcceptableOrUnknown(data['packing']!, _packingMeta));
    }
    if (data.containsKey('quantity')) {
      context.handle(_quantityMeta,
          quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta));
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('qty_case')) {
      context.handle(_qtyCaseMeta,
          qtyCase.isAcceptableOrUnknown(data['qty_case']!, _qtyCaseMeta));
    }
    if (data.containsKey('rate')) {
      context.handle(
          _rateMeta, rate.isAcceptableOrUnknown(data['rate']!, _rateMeta));
    } else if (isInserting) {
      context.missing(_rateMeta);
    }
    if (data.containsKey('discount_percent')) {
      context.handle(
          _discountPercentMeta,
          discountPercent.isAcceptableOrUnknown(
              data['discount_percent']!, _discountPercentMeta));
    } else if (isInserting) {
      context.missing(_discountPercentMeta);
    }
    if (data.containsKey('discount_amount')) {
      context.handle(
          _discountAmountMeta,
          discountAmount.isAcceptableOrUnknown(
              data['discount_amount']!, _discountAmountMeta));
    } else if (isInserting) {
      context.missing(_discountAmountMeta);
    }
    if (data.containsKey('tax_percent')) {
      context.handle(
          _taxPercentMeta,
          taxPercent.isAcceptableOrUnknown(
              data['tax_percent']!, _taxPercentMeta));
    } else if (isInserting) {
      context.missing(_taxPercentMeta);
    }
    if (data.containsKey('tax_amount')) {
      context.handle(_taxAmountMeta,
          taxAmount.isAcceptableOrUnknown(data['tax_amount']!, _taxAmountMeta));
    } else if (isInserting) {
      context.missing(_taxAmountMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('line_number')) {
      context.handle(
          _lineNumberMeta,
          lineNumber.isAcceptableOrUnknown(
              data['line_number']!, _lineNumberMeta));
    } else if (isInserting) {
      context.missing(_lineNumberMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedSaleLineItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedSaleLineItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      salesBillId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sales_bill_id'])!,
      materialId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}material_id']),
      barcodeNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}barcode_no'])!,
      materialType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}material_type'])!,
      materialName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}material_name'])!,
      batchNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}batch_no']),
      packing: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}packing']),
      quantity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quantity'])!,
      qtyCase: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}qty_case'])!,
      rate: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}rate'])!,
      discountPercent: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}discount_percent'])!,
      discountAmount: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}discount_amount'])!,
      taxPercent: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}tax_percent'])!,
      taxAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}tax_amount'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      lineNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}line_number'])!,
    );
  }

  @override
  $CachedSaleLineItemsTable createAlias(String alias) {
    return $CachedSaleLineItemsTable(attachedDatabase, alias);
  }
}

class CachedSaleLineItem extends DataClass
    implements Insertable<CachedSaleLineItem> {
  final String id;
  final String salesBillId;
  final String? materialId;
  final String barcodeNo;
  final String materialType;
  final String materialName;
  final String? batchNo;
  final String? packing;
  final int quantity;
  final int qtyCase;
  final double rate;
  final double discountPercent;
  final double discountAmount;
  final double taxPercent;
  final double taxAmount;
  final double amount;
  final int lineNumber;
  const CachedSaleLineItem(
      {required this.id,
      required this.salesBillId,
      this.materialId,
      required this.barcodeNo,
      required this.materialType,
      required this.materialName,
      this.batchNo,
      this.packing,
      required this.quantity,
      required this.qtyCase,
      required this.rate,
      required this.discountPercent,
      required this.discountAmount,
      required this.taxPercent,
      required this.taxAmount,
      required this.amount,
      required this.lineNumber});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sales_bill_id'] = Variable<String>(salesBillId);
    if (!nullToAbsent || materialId != null) {
      map['material_id'] = Variable<String>(materialId);
    }
    map['barcode_no'] = Variable<String>(barcodeNo);
    map['material_type'] = Variable<String>(materialType);
    map['material_name'] = Variable<String>(materialName);
    if (!nullToAbsent || batchNo != null) {
      map['batch_no'] = Variable<String>(batchNo);
    }
    if (!nullToAbsent || packing != null) {
      map['packing'] = Variable<String>(packing);
    }
    map['quantity'] = Variable<int>(quantity);
    map['qty_case'] = Variable<int>(qtyCase);
    map['rate'] = Variable<double>(rate);
    map['discount_percent'] = Variable<double>(discountPercent);
    map['discount_amount'] = Variable<double>(discountAmount);
    map['tax_percent'] = Variable<double>(taxPercent);
    map['tax_amount'] = Variable<double>(taxAmount);
    map['amount'] = Variable<double>(amount);
    map['line_number'] = Variable<int>(lineNumber);
    return map;
  }

  CachedSaleLineItemsCompanion toCompanion(bool nullToAbsent) {
    return CachedSaleLineItemsCompanion(
      id: Value(id),
      salesBillId: Value(salesBillId),
      materialId: materialId == null && nullToAbsent
          ? const Value.absent()
          : Value(materialId),
      barcodeNo: Value(barcodeNo),
      materialType: Value(materialType),
      materialName: Value(materialName),
      batchNo: batchNo == null && nullToAbsent
          ? const Value.absent()
          : Value(batchNo),
      packing: packing == null && nullToAbsent
          ? const Value.absent()
          : Value(packing),
      quantity: Value(quantity),
      qtyCase: Value(qtyCase),
      rate: Value(rate),
      discountPercent: Value(discountPercent),
      discountAmount: Value(discountAmount),
      taxPercent: Value(taxPercent),
      taxAmount: Value(taxAmount),
      amount: Value(amount),
      lineNumber: Value(lineNumber),
    );
  }

  factory CachedSaleLineItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedSaleLineItem(
      id: serializer.fromJson<String>(json['id']),
      salesBillId: serializer.fromJson<String>(json['salesBillId']),
      materialId: serializer.fromJson<String?>(json['materialId']),
      barcodeNo: serializer.fromJson<String>(json['barcodeNo']),
      materialType: serializer.fromJson<String>(json['materialType']),
      materialName: serializer.fromJson<String>(json['materialName']),
      batchNo: serializer.fromJson<String?>(json['batchNo']),
      packing: serializer.fromJson<String?>(json['packing']),
      quantity: serializer.fromJson<int>(json['quantity']),
      qtyCase: serializer.fromJson<int>(json['qtyCase']),
      rate: serializer.fromJson<double>(json['rate']),
      discountPercent: serializer.fromJson<double>(json['discountPercent']),
      discountAmount: serializer.fromJson<double>(json['discountAmount']),
      taxPercent: serializer.fromJson<double>(json['taxPercent']),
      taxAmount: serializer.fromJson<double>(json['taxAmount']),
      amount: serializer.fromJson<double>(json['amount']),
      lineNumber: serializer.fromJson<int>(json['lineNumber']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'salesBillId': serializer.toJson<String>(salesBillId),
      'materialId': serializer.toJson<String?>(materialId),
      'barcodeNo': serializer.toJson<String>(barcodeNo),
      'materialType': serializer.toJson<String>(materialType),
      'materialName': serializer.toJson<String>(materialName),
      'batchNo': serializer.toJson<String?>(batchNo),
      'packing': serializer.toJson<String?>(packing),
      'quantity': serializer.toJson<int>(quantity),
      'qtyCase': serializer.toJson<int>(qtyCase),
      'rate': serializer.toJson<double>(rate),
      'discountPercent': serializer.toJson<double>(discountPercent),
      'discountAmount': serializer.toJson<double>(discountAmount),
      'taxPercent': serializer.toJson<double>(taxPercent),
      'taxAmount': serializer.toJson<double>(taxAmount),
      'amount': serializer.toJson<double>(amount),
      'lineNumber': serializer.toJson<int>(lineNumber),
    };
  }

  CachedSaleLineItem copyWith(
          {String? id,
          String? salesBillId,
          Value<String?> materialId = const Value.absent(),
          String? barcodeNo,
          String? materialType,
          String? materialName,
          Value<String?> batchNo = const Value.absent(),
          Value<String?> packing = const Value.absent(),
          int? quantity,
          int? qtyCase,
          double? rate,
          double? discountPercent,
          double? discountAmount,
          double? taxPercent,
          double? taxAmount,
          double? amount,
          int? lineNumber}) =>
      CachedSaleLineItem(
        id: id ?? this.id,
        salesBillId: salesBillId ?? this.salesBillId,
        materialId: materialId.present ? materialId.value : this.materialId,
        barcodeNo: barcodeNo ?? this.barcodeNo,
        materialType: materialType ?? this.materialType,
        materialName: materialName ?? this.materialName,
        batchNo: batchNo.present ? batchNo.value : this.batchNo,
        packing: packing.present ? packing.value : this.packing,
        quantity: quantity ?? this.quantity,
        qtyCase: qtyCase ?? this.qtyCase,
        rate: rate ?? this.rate,
        discountPercent: discountPercent ?? this.discountPercent,
        discountAmount: discountAmount ?? this.discountAmount,
        taxPercent: taxPercent ?? this.taxPercent,
        taxAmount: taxAmount ?? this.taxAmount,
        amount: amount ?? this.amount,
        lineNumber: lineNumber ?? this.lineNumber,
      );
  CachedSaleLineItem copyWithCompanion(CachedSaleLineItemsCompanion data) {
    return CachedSaleLineItem(
      id: data.id.present ? data.id.value : this.id,
      salesBillId:
          data.salesBillId.present ? data.salesBillId.value : this.salesBillId,
      materialId:
          data.materialId.present ? data.materialId.value : this.materialId,
      barcodeNo: data.barcodeNo.present ? data.barcodeNo.value : this.barcodeNo,
      materialType: data.materialType.present
          ? data.materialType.value
          : this.materialType,
      materialName: data.materialName.present
          ? data.materialName.value
          : this.materialName,
      batchNo: data.batchNo.present ? data.batchNo.value : this.batchNo,
      packing: data.packing.present ? data.packing.value : this.packing,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      qtyCase: data.qtyCase.present ? data.qtyCase.value : this.qtyCase,
      rate: data.rate.present ? data.rate.value : this.rate,
      discountPercent: data.discountPercent.present
          ? data.discountPercent.value
          : this.discountPercent,
      discountAmount: data.discountAmount.present
          ? data.discountAmount.value
          : this.discountAmount,
      taxPercent:
          data.taxPercent.present ? data.taxPercent.value : this.taxPercent,
      taxAmount: data.taxAmount.present ? data.taxAmount.value : this.taxAmount,
      amount: data.amount.present ? data.amount.value : this.amount,
      lineNumber:
          data.lineNumber.present ? data.lineNumber.value : this.lineNumber,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedSaleLineItem(')
          ..write('id: $id, ')
          ..write('salesBillId: $salesBillId, ')
          ..write('materialId: $materialId, ')
          ..write('barcodeNo: $barcodeNo, ')
          ..write('materialType: $materialType, ')
          ..write('materialName: $materialName, ')
          ..write('batchNo: $batchNo, ')
          ..write('packing: $packing, ')
          ..write('quantity: $quantity, ')
          ..write('qtyCase: $qtyCase, ')
          ..write('rate: $rate, ')
          ..write('discountPercent: $discountPercent, ')
          ..write('discountAmount: $discountAmount, ')
          ..write('taxPercent: $taxPercent, ')
          ..write('taxAmount: $taxAmount, ')
          ..write('amount: $amount, ')
          ..write('lineNumber: $lineNumber')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      salesBillId,
      materialId,
      barcodeNo,
      materialType,
      materialName,
      batchNo,
      packing,
      quantity,
      qtyCase,
      rate,
      discountPercent,
      discountAmount,
      taxPercent,
      taxAmount,
      amount,
      lineNumber);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedSaleLineItem &&
          other.id == this.id &&
          other.salesBillId == this.salesBillId &&
          other.materialId == this.materialId &&
          other.barcodeNo == this.barcodeNo &&
          other.materialType == this.materialType &&
          other.materialName == this.materialName &&
          other.batchNo == this.batchNo &&
          other.packing == this.packing &&
          other.quantity == this.quantity &&
          other.qtyCase == this.qtyCase &&
          other.rate == this.rate &&
          other.discountPercent == this.discountPercent &&
          other.discountAmount == this.discountAmount &&
          other.taxPercent == this.taxPercent &&
          other.taxAmount == this.taxAmount &&
          other.amount == this.amount &&
          other.lineNumber == this.lineNumber);
}

class CachedSaleLineItemsCompanion extends UpdateCompanion<CachedSaleLineItem> {
  final Value<String> id;
  final Value<String> salesBillId;
  final Value<String?> materialId;
  final Value<String> barcodeNo;
  final Value<String> materialType;
  final Value<String> materialName;
  final Value<String?> batchNo;
  final Value<String?> packing;
  final Value<int> quantity;
  final Value<int> qtyCase;
  final Value<double> rate;
  final Value<double> discountPercent;
  final Value<double> discountAmount;
  final Value<double> taxPercent;
  final Value<double> taxAmount;
  final Value<double> amount;
  final Value<int> lineNumber;
  final Value<int> rowid;
  const CachedSaleLineItemsCompanion({
    this.id = const Value.absent(),
    this.salesBillId = const Value.absent(),
    this.materialId = const Value.absent(),
    this.barcodeNo = const Value.absent(),
    this.materialType = const Value.absent(),
    this.materialName = const Value.absent(),
    this.batchNo = const Value.absent(),
    this.packing = const Value.absent(),
    this.quantity = const Value.absent(),
    this.qtyCase = const Value.absent(),
    this.rate = const Value.absent(),
    this.discountPercent = const Value.absent(),
    this.discountAmount = const Value.absent(),
    this.taxPercent = const Value.absent(),
    this.taxAmount = const Value.absent(),
    this.amount = const Value.absent(),
    this.lineNumber = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedSaleLineItemsCompanion.insert({
    required String id,
    required String salesBillId,
    this.materialId = const Value.absent(),
    required String barcodeNo,
    required String materialType,
    required String materialName,
    this.batchNo = const Value.absent(),
    this.packing = const Value.absent(),
    required int quantity,
    this.qtyCase = const Value.absent(),
    required double rate,
    required double discountPercent,
    required double discountAmount,
    required double taxPercent,
    required double taxAmount,
    required double amount,
    required int lineNumber,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        salesBillId = Value(salesBillId),
        barcodeNo = Value(barcodeNo),
        materialType = Value(materialType),
        materialName = Value(materialName),
        quantity = Value(quantity),
        rate = Value(rate),
        discountPercent = Value(discountPercent),
        discountAmount = Value(discountAmount),
        taxPercent = Value(taxPercent),
        taxAmount = Value(taxAmount),
        amount = Value(amount),
        lineNumber = Value(lineNumber);
  static Insertable<CachedSaleLineItem> custom({
    Expression<String>? id,
    Expression<String>? salesBillId,
    Expression<String>? materialId,
    Expression<String>? barcodeNo,
    Expression<String>? materialType,
    Expression<String>? materialName,
    Expression<String>? batchNo,
    Expression<String>? packing,
    Expression<int>? quantity,
    Expression<int>? qtyCase,
    Expression<double>? rate,
    Expression<double>? discountPercent,
    Expression<double>? discountAmount,
    Expression<double>? taxPercent,
    Expression<double>? taxAmount,
    Expression<double>? amount,
    Expression<int>? lineNumber,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (salesBillId != null) 'sales_bill_id': salesBillId,
      if (materialId != null) 'material_id': materialId,
      if (barcodeNo != null) 'barcode_no': barcodeNo,
      if (materialType != null) 'material_type': materialType,
      if (materialName != null) 'material_name': materialName,
      if (batchNo != null) 'batch_no': batchNo,
      if (packing != null) 'packing': packing,
      if (quantity != null) 'quantity': quantity,
      if (qtyCase != null) 'qty_case': qtyCase,
      if (rate != null) 'rate': rate,
      if (discountPercent != null) 'discount_percent': discountPercent,
      if (discountAmount != null) 'discount_amount': discountAmount,
      if (taxPercent != null) 'tax_percent': taxPercent,
      if (taxAmount != null) 'tax_amount': taxAmount,
      if (amount != null) 'amount': amount,
      if (lineNumber != null) 'line_number': lineNumber,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedSaleLineItemsCompanion copyWith(
      {Value<String>? id,
      Value<String>? salesBillId,
      Value<String?>? materialId,
      Value<String>? barcodeNo,
      Value<String>? materialType,
      Value<String>? materialName,
      Value<String?>? batchNo,
      Value<String?>? packing,
      Value<int>? quantity,
      Value<int>? qtyCase,
      Value<double>? rate,
      Value<double>? discountPercent,
      Value<double>? discountAmount,
      Value<double>? taxPercent,
      Value<double>? taxAmount,
      Value<double>? amount,
      Value<int>? lineNumber,
      Value<int>? rowid}) {
    return CachedSaleLineItemsCompanion(
      id: id ?? this.id,
      salesBillId: salesBillId ?? this.salesBillId,
      materialId: materialId ?? this.materialId,
      barcodeNo: barcodeNo ?? this.barcodeNo,
      materialType: materialType ?? this.materialType,
      materialName: materialName ?? this.materialName,
      batchNo: batchNo ?? this.batchNo,
      packing: packing ?? this.packing,
      quantity: quantity ?? this.quantity,
      qtyCase: qtyCase ?? this.qtyCase,
      rate: rate ?? this.rate,
      discountPercent: discountPercent ?? this.discountPercent,
      discountAmount: discountAmount ?? this.discountAmount,
      taxPercent: taxPercent ?? this.taxPercent,
      taxAmount: taxAmount ?? this.taxAmount,
      amount: amount ?? this.amount,
      lineNumber: lineNumber ?? this.lineNumber,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (salesBillId.present) {
      map['sales_bill_id'] = Variable<String>(salesBillId.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (barcodeNo.present) {
      map['barcode_no'] = Variable<String>(barcodeNo.value);
    }
    if (materialType.present) {
      map['material_type'] = Variable<String>(materialType.value);
    }
    if (materialName.present) {
      map['material_name'] = Variable<String>(materialName.value);
    }
    if (batchNo.present) {
      map['batch_no'] = Variable<String>(batchNo.value);
    }
    if (packing.present) {
      map['packing'] = Variable<String>(packing.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (qtyCase.present) {
      map['qty_case'] = Variable<int>(qtyCase.value);
    }
    if (rate.present) {
      map['rate'] = Variable<double>(rate.value);
    }
    if (discountPercent.present) {
      map['discount_percent'] = Variable<double>(discountPercent.value);
    }
    if (discountAmount.present) {
      map['discount_amount'] = Variable<double>(discountAmount.value);
    }
    if (taxPercent.present) {
      map['tax_percent'] = Variable<double>(taxPercent.value);
    }
    if (taxAmount.present) {
      map['tax_amount'] = Variable<double>(taxAmount.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (lineNumber.present) {
      map['line_number'] = Variable<int>(lineNumber.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedSaleLineItemsCompanion(')
          ..write('id: $id, ')
          ..write('salesBillId: $salesBillId, ')
          ..write('materialId: $materialId, ')
          ..write('barcodeNo: $barcodeNo, ')
          ..write('materialType: $materialType, ')
          ..write('materialName: $materialName, ')
          ..write('batchNo: $batchNo, ')
          ..write('packing: $packing, ')
          ..write('quantity: $quantity, ')
          ..write('qtyCase: $qtyCase, ')
          ..write('rate: $rate, ')
          ..write('discountPercent: $discountPercent, ')
          ..write('discountAmount: $discountAmount, ')
          ..write('taxPercent: $taxPercent, ')
          ..write('taxAmount: $taxAmount, ')
          ..write('amount: $amount, ')
          ..write('lineNumber: $lineNumber, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedLicenseHoldersTable extends CachedLicenseHolders
    with TableInfo<$CachedLicenseHoldersTable, CachedLicenseHolder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedLicenseHoldersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _permitNoMeta =
      const VerificationMeta('permitNo');
  @override
  late final GeneratedColumn<String> permitNo = GeneratedColumn<String>(
      'permit_no', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _issuedDateMeta =
      const VerificationMeta('issuedDate');
  @override
  late final GeneratedColumn<String> issuedDate = GeneratedColumn<String>(
      'issued_date', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _expiryDateMeta =
      const VerificationMeta('expiryDate');
  @override
  late final GeneratedColumn<String> expiryDate = GeneratedColumn<String>(
      'expiry_date', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _whereGrantedMeta =
      const VerificationMeta('whereGranted');
  @override
  late final GeneratedColumn<String> whereGranted = GeneratedColumn<String>(
      'where_granted', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
      'city', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _validityMeta =
      const VerificationMeta('validity');
  @override
  late final GeneratedColumn<String> validity = GeneratedColumn<String>(
      'validity', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('Lifetime'));
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _contactNoMeta =
      const VerificationMeta('contactNo');
  @override
  late final GeneratedColumn<String> contactNo = GeneratedColumn<String>(
      'contact_no', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _remarkMeta = const VerificationMeta('remark');
  @override
  late final GeneratedColumn<String> remark = GeneratedColumn<String>(
      'remark', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('License Holder'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        permitNo,
        name,
        issuedDate,
        expiryDate,
        whereGranted,
        city,
        validity,
        address,
        contactNo,
        remark,
        category,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_license_holders';
  @override
  VerificationContext validateIntegrity(
      Insertable<CachedLicenseHolder> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('permit_no')) {
      context.handle(_permitNoMeta,
          permitNo.isAcceptableOrUnknown(data['permit_no']!, _permitNoMeta));
    } else if (isInserting) {
      context.missing(_permitNoMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('issued_date')) {
      context.handle(
          _issuedDateMeta,
          issuedDate.isAcceptableOrUnknown(
              data['issued_date']!, _issuedDateMeta));
    }
    if (data.containsKey('expiry_date')) {
      context.handle(
          _expiryDateMeta,
          expiryDate.isAcceptableOrUnknown(
              data['expiry_date']!, _expiryDateMeta));
    }
    if (data.containsKey('where_granted')) {
      context.handle(
          _whereGrantedMeta,
          whereGranted.isAcceptableOrUnknown(
              data['where_granted']!, _whereGrantedMeta));
    }
    if (data.containsKey('city')) {
      context.handle(
          _cityMeta, city.isAcceptableOrUnknown(data['city']!, _cityMeta));
    }
    if (data.containsKey('validity')) {
      context.handle(_validityMeta,
          validity.isAcceptableOrUnknown(data['validity']!, _validityMeta));
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    }
    if (data.containsKey('contact_no')) {
      context.handle(_contactNoMeta,
          contactNo.isAcceptableOrUnknown(data['contact_no']!, _contactNoMeta));
    }
    if (data.containsKey('remark')) {
      context.handle(_remarkMeta,
          remark.isAcceptableOrUnknown(data['remark']!, _remarkMeta));
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedLicenseHolder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedLicenseHolder(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      permitNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}permit_no'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      issuedDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}issued_date']),
      expiryDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}expiry_date']),
      whereGranted: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}where_granted']),
      city: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}city']),
      validity: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}validity'])!,
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address']),
      contactNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}contact_no']),
      remark: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}remark']),
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CachedLicenseHoldersTable createAlias(String alias) {
    return $CachedLicenseHoldersTable(attachedDatabase, alias);
  }
}

class CachedLicenseHolder extends DataClass
    implements Insertable<CachedLicenseHolder> {
  final String id;
  final String permitNo;
  final String name;
  final String? issuedDate;

  /// When the permit runs out, as typed or picked (24-Mar-2030). Optional.
  final String? expiryDate;
  final String? whereGranted;
  final String? city;

  /// 'One Time' or 'Lifetime'.
  final String validity;
  final String? address;
  final String? contactNo;
  final String? remark;

  /// 'License Holder' or 'Frequent Buyer' (name only, no permit).
  final String category;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CachedLicenseHolder(
      {required this.id,
      required this.permitNo,
      required this.name,
      this.issuedDate,
      this.expiryDate,
      this.whereGranted,
      this.city,
      required this.validity,
      this.address,
      this.contactNo,
      this.remark,
      required this.category,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['permit_no'] = Variable<String>(permitNo);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || issuedDate != null) {
      map['issued_date'] = Variable<String>(issuedDate);
    }
    if (!nullToAbsent || expiryDate != null) {
      map['expiry_date'] = Variable<String>(expiryDate);
    }
    if (!nullToAbsent || whereGranted != null) {
      map['where_granted'] = Variable<String>(whereGranted);
    }
    if (!nullToAbsent || city != null) {
      map['city'] = Variable<String>(city);
    }
    map['validity'] = Variable<String>(validity);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || contactNo != null) {
      map['contact_no'] = Variable<String>(contactNo);
    }
    if (!nullToAbsent || remark != null) {
      map['remark'] = Variable<String>(remark);
    }
    map['category'] = Variable<String>(category);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CachedLicenseHoldersCompanion toCompanion(bool nullToAbsent) {
    return CachedLicenseHoldersCompanion(
      id: Value(id),
      permitNo: Value(permitNo),
      name: Value(name),
      issuedDate: issuedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(issuedDate),
      expiryDate: expiryDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expiryDate),
      whereGranted: whereGranted == null && nullToAbsent
          ? const Value.absent()
          : Value(whereGranted),
      city: city == null && nullToAbsent ? const Value.absent() : Value(city),
      validity: Value(validity),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      contactNo: contactNo == null && nullToAbsent
          ? const Value.absent()
          : Value(contactNo),
      remark:
          remark == null && nullToAbsent ? const Value.absent() : Value(remark),
      category: Value(category),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CachedLicenseHolder.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedLicenseHolder(
      id: serializer.fromJson<String>(json['id']),
      permitNo: serializer.fromJson<String>(json['permitNo']),
      name: serializer.fromJson<String>(json['name']),
      issuedDate: serializer.fromJson<String?>(json['issuedDate']),
      expiryDate: serializer.fromJson<String?>(json['expiryDate']),
      whereGranted: serializer.fromJson<String?>(json['whereGranted']),
      city: serializer.fromJson<String?>(json['city']),
      validity: serializer.fromJson<String>(json['validity']),
      address: serializer.fromJson<String?>(json['address']),
      contactNo: serializer.fromJson<String?>(json['contactNo']),
      remark: serializer.fromJson<String?>(json['remark']),
      category: serializer.fromJson<String>(json['category']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'permitNo': serializer.toJson<String>(permitNo),
      'name': serializer.toJson<String>(name),
      'issuedDate': serializer.toJson<String?>(issuedDate),
      'expiryDate': serializer.toJson<String?>(expiryDate),
      'whereGranted': serializer.toJson<String?>(whereGranted),
      'city': serializer.toJson<String?>(city),
      'validity': serializer.toJson<String>(validity),
      'address': serializer.toJson<String?>(address),
      'contactNo': serializer.toJson<String?>(contactNo),
      'remark': serializer.toJson<String?>(remark),
      'category': serializer.toJson<String>(category),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CachedLicenseHolder copyWith(
          {String? id,
          String? permitNo,
          String? name,
          Value<String?> issuedDate = const Value.absent(),
          Value<String?> expiryDate = const Value.absent(),
          Value<String?> whereGranted = const Value.absent(),
          Value<String?> city = const Value.absent(),
          String? validity,
          Value<String?> address = const Value.absent(),
          Value<String?> contactNo = const Value.absent(),
          Value<String?> remark = const Value.absent(),
          String? category,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      CachedLicenseHolder(
        id: id ?? this.id,
        permitNo: permitNo ?? this.permitNo,
        name: name ?? this.name,
        issuedDate: issuedDate.present ? issuedDate.value : this.issuedDate,
        expiryDate: expiryDate.present ? expiryDate.value : this.expiryDate,
        whereGranted:
            whereGranted.present ? whereGranted.value : this.whereGranted,
        city: city.present ? city.value : this.city,
        validity: validity ?? this.validity,
        address: address.present ? address.value : this.address,
        contactNo: contactNo.present ? contactNo.value : this.contactNo,
        remark: remark.present ? remark.value : this.remark,
        category: category ?? this.category,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  CachedLicenseHolder copyWithCompanion(CachedLicenseHoldersCompanion data) {
    return CachedLicenseHolder(
      id: data.id.present ? data.id.value : this.id,
      permitNo: data.permitNo.present ? data.permitNo.value : this.permitNo,
      name: data.name.present ? data.name.value : this.name,
      issuedDate:
          data.issuedDate.present ? data.issuedDate.value : this.issuedDate,
      expiryDate:
          data.expiryDate.present ? data.expiryDate.value : this.expiryDate,
      whereGranted: data.whereGranted.present
          ? data.whereGranted.value
          : this.whereGranted,
      city: data.city.present ? data.city.value : this.city,
      validity: data.validity.present ? data.validity.value : this.validity,
      address: data.address.present ? data.address.value : this.address,
      contactNo: data.contactNo.present ? data.contactNo.value : this.contactNo,
      remark: data.remark.present ? data.remark.value : this.remark,
      category: data.category.present ? data.category.value : this.category,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedLicenseHolder(')
          ..write('id: $id, ')
          ..write('permitNo: $permitNo, ')
          ..write('name: $name, ')
          ..write('issuedDate: $issuedDate, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('whereGranted: $whereGranted, ')
          ..write('city: $city, ')
          ..write('validity: $validity, ')
          ..write('address: $address, ')
          ..write('contactNo: $contactNo, ')
          ..write('remark: $remark, ')
          ..write('category: $category, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      permitNo,
      name,
      issuedDate,
      expiryDate,
      whereGranted,
      city,
      validity,
      address,
      contactNo,
      remark,
      category,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedLicenseHolder &&
          other.id == this.id &&
          other.permitNo == this.permitNo &&
          other.name == this.name &&
          other.issuedDate == this.issuedDate &&
          other.expiryDate == this.expiryDate &&
          other.whereGranted == this.whereGranted &&
          other.city == this.city &&
          other.validity == this.validity &&
          other.address == this.address &&
          other.contactNo == this.contactNo &&
          other.remark == this.remark &&
          other.category == this.category &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CachedLicenseHoldersCompanion
    extends UpdateCompanion<CachedLicenseHolder> {
  final Value<String> id;
  final Value<String> permitNo;
  final Value<String> name;
  final Value<String?> issuedDate;
  final Value<String?> expiryDate;
  final Value<String?> whereGranted;
  final Value<String?> city;
  final Value<String> validity;
  final Value<String?> address;
  final Value<String?> contactNo;
  final Value<String?> remark;
  final Value<String> category;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CachedLicenseHoldersCompanion({
    this.id = const Value.absent(),
    this.permitNo = const Value.absent(),
    this.name = const Value.absent(),
    this.issuedDate = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.whereGranted = const Value.absent(),
    this.city = const Value.absent(),
    this.validity = const Value.absent(),
    this.address = const Value.absent(),
    this.contactNo = const Value.absent(),
    this.remark = const Value.absent(),
    this.category = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedLicenseHoldersCompanion.insert({
    required String id,
    required String permitNo,
    required String name,
    this.issuedDate = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.whereGranted = const Value.absent(),
    this.city = const Value.absent(),
    this.validity = const Value.absent(),
    this.address = const Value.absent(),
    this.contactNo = const Value.absent(),
    this.remark = const Value.absent(),
    this.category = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        permitNo = Value(permitNo),
        name = Value(name);
  static Insertable<CachedLicenseHolder> custom({
    Expression<String>? id,
    Expression<String>? permitNo,
    Expression<String>? name,
    Expression<String>? issuedDate,
    Expression<String>? expiryDate,
    Expression<String>? whereGranted,
    Expression<String>? city,
    Expression<String>? validity,
    Expression<String>? address,
    Expression<String>? contactNo,
    Expression<String>? remark,
    Expression<String>? category,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (permitNo != null) 'permit_no': permitNo,
      if (name != null) 'name': name,
      if (issuedDate != null) 'issued_date': issuedDate,
      if (expiryDate != null) 'expiry_date': expiryDate,
      if (whereGranted != null) 'where_granted': whereGranted,
      if (city != null) 'city': city,
      if (validity != null) 'validity': validity,
      if (address != null) 'address': address,
      if (contactNo != null) 'contact_no': contactNo,
      if (remark != null) 'remark': remark,
      if (category != null) 'category': category,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedLicenseHoldersCompanion copyWith(
      {Value<String>? id,
      Value<String>? permitNo,
      Value<String>? name,
      Value<String?>? issuedDate,
      Value<String?>? expiryDate,
      Value<String?>? whereGranted,
      Value<String?>? city,
      Value<String>? validity,
      Value<String?>? address,
      Value<String?>? contactNo,
      Value<String?>? remark,
      Value<String>? category,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return CachedLicenseHoldersCompanion(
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
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (permitNo.present) {
      map['permit_no'] = Variable<String>(permitNo.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (issuedDate.present) {
      map['issued_date'] = Variable<String>(issuedDate.value);
    }
    if (expiryDate.present) {
      map['expiry_date'] = Variable<String>(expiryDate.value);
    }
    if (whereGranted.present) {
      map['where_granted'] = Variable<String>(whereGranted.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (validity.present) {
      map['validity'] = Variable<String>(validity.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (contactNo.present) {
      map['contact_no'] = Variable<String>(contactNo.value);
    }
    if (remark.present) {
      map['remark'] = Variable<String>(remark.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedLicenseHoldersCompanion(')
          ..write('id: $id, ')
          ..write('permitNo: $permitNo, ')
          ..write('name: $name, ')
          ..write('issuedDate: $issuedDate, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('whereGranted: $whereGranted, ')
          ..write('city: $city, ')
          ..write('validity: $validity, ')
          ..write('address: $address, ')
          ..write('contactNo: $contactNo, ')
          ..write('remark: $remark, ')
          ..write('category: $category, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [key, value, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(Insertable<AppSetting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String key;
  final String value;
  final DateTime updatedAt;
  const AppSetting(
      {required this.key, required this.value, required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      key: Value(key),
      value: Value(value),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppSetting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppSetting copyWith({String? key, String? value, DateTime? updatedAt}) =>
      AppSetting(
        key: key ?? this.key,
        value: value ?? this.value,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.key == this.key &&
          other.value == this.value &&
          other.updatedAt == this.updatedAt);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : key = Value(key),
        value = Value(value);
  static Insertable<AppSetting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith(
      {Value<String>? key,
      Value<String>? value,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppUsersTable extends AppUsers
    with TableInfo<$AppUsersTable, AppUserRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppUsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _usernameMeta =
      const VerificationMeta('username');
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
      'username', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _displayNameMeta =
      const VerificationMeta('displayName');
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
      'display_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
      'role', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _passwordHashMeta =
      const VerificationMeta('passwordHash');
  @override
  late final GeneratedColumn<String> passwordHash = GeneratedColumn<String>(
      'password_hash', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _mustChangePasswordMeta =
      const VerificationMeta('mustChangePassword');
  @override
  late final GeneratedColumn<bool> mustChangePassword = GeneratedColumn<bool>(
      'must_change_password', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("must_change_password" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _lastLoginAtMeta =
      const VerificationMeta('lastLoginAt');
  @override
  late final GeneratedColumn<DateTime> lastLoginAt = GeneratedColumn<DateTime>(
      'last_login_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        username,
        displayName,
        role,
        passwordHash,
        isActive,
        mustChangePassword,
        lastLoginAt,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_users';
  @override
  VerificationContext validateIntegrity(Insertable<AppUserRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('username')) {
      context.handle(_usernameMeta,
          username.isAcceptableOrUnknown(data['username']!, _usernameMeta));
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
          _displayNameMeta,
          displayName.isAcceptableOrUnknown(
              data['display_name']!, _displayNameMeta));
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
          _roleMeta, role.isAcceptableOrUnknown(data['role']!, _roleMeta));
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('password_hash')) {
      context.handle(
          _passwordHashMeta,
          passwordHash.isAcceptableOrUnknown(
              data['password_hash']!, _passwordHashMeta));
    } else if (isInserting) {
      context.missing(_passwordHashMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('must_change_password')) {
      context.handle(
          _mustChangePasswordMeta,
          mustChangePassword.isAcceptableOrUnknown(
              data['must_change_password']!, _mustChangePasswordMeta));
    }
    if (data.containsKey('last_login_at')) {
      context.handle(
          _lastLoginAtMeta,
          lastLoginAt.isAcceptableOrUnknown(
              data['last_login_at']!, _lastLoginAtMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppUserRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppUserRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      username: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}username'])!,
      displayName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}display_name'])!,
      role: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}role'])!,
      passwordHash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}password_hash'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      mustChangePassword: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}must_change_password'])!,
      lastLoginAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_login_at']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $AppUsersTable createAlias(String alias) {
    return $AppUsersTable(attachedDatabase, alias);
  }
}

class AppUserRow extends DataClass implements Insertable<AppUserRow> {
  final String id;
  final String username;
  final String displayName;

  /// One of: owner, manager, cashier.
  final String role;
  final String passwordHash;
  final bool isActive;
  final bool mustChangePassword;
  final DateTime? lastLoginAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const AppUserRow(
      {required this.id,
      required this.username,
      required this.displayName,
      required this.role,
      required this.passwordHash,
      required this.isActive,
      required this.mustChangePassword,
      this.lastLoginAt,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['username'] = Variable<String>(username);
    map['display_name'] = Variable<String>(displayName);
    map['role'] = Variable<String>(role);
    map['password_hash'] = Variable<String>(passwordHash);
    map['is_active'] = Variable<bool>(isActive);
    map['must_change_password'] = Variable<bool>(mustChangePassword);
    if (!nullToAbsent || lastLoginAt != null) {
      map['last_login_at'] = Variable<DateTime>(lastLoginAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppUsersCompanion toCompanion(bool nullToAbsent) {
    return AppUsersCompanion(
      id: Value(id),
      username: Value(username),
      displayName: Value(displayName),
      role: Value(role),
      passwordHash: Value(passwordHash),
      isActive: Value(isActive),
      mustChangePassword: Value(mustChangePassword),
      lastLoginAt: lastLoginAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastLoginAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppUserRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppUserRow(
      id: serializer.fromJson<String>(json['id']),
      username: serializer.fromJson<String>(json['username']),
      displayName: serializer.fromJson<String>(json['displayName']),
      role: serializer.fromJson<String>(json['role']),
      passwordHash: serializer.fromJson<String>(json['passwordHash']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      mustChangePassword: serializer.fromJson<bool>(json['mustChangePassword']),
      lastLoginAt: serializer.fromJson<DateTime?>(json['lastLoginAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'username': serializer.toJson<String>(username),
      'displayName': serializer.toJson<String>(displayName),
      'role': serializer.toJson<String>(role),
      'passwordHash': serializer.toJson<String>(passwordHash),
      'isActive': serializer.toJson<bool>(isActive),
      'mustChangePassword': serializer.toJson<bool>(mustChangePassword),
      'lastLoginAt': serializer.toJson<DateTime?>(lastLoginAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppUserRow copyWith(
          {String? id,
          String? username,
          String? displayName,
          String? role,
          String? passwordHash,
          bool? isActive,
          bool? mustChangePassword,
          Value<DateTime?> lastLoginAt = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      AppUserRow(
        id: id ?? this.id,
        username: username ?? this.username,
        displayName: displayName ?? this.displayName,
        role: role ?? this.role,
        passwordHash: passwordHash ?? this.passwordHash,
        isActive: isActive ?? this.isActive,
        mustChangePassword: mustChangePassword ?? this.mustChangePassword,
        lastLoginAt: lastLoginAt.present ? lastLoginAt.value : this.lastLoginAt,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  AppUserRow copyWithCompanion(AppUsersCompanion data) {
    return AppUserRow(
      id: data.id.present ? data.id.value : this.id,
      username: data.username.present ? data.username.value : this.username,
      displayName:
          data.displayName.present ? data.displayName.value : this.displayName,
      role: data.role.present ? data.role.value : this.role,
      passwordHash: data.passwordHash.present
          ? data.passwordHash.value
          : this.passwordHash,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      mustChangePassword: data.mustChangePassword.present
          ? data.mustChangePassword.value
          : this.mustChangePassword,
      lastLoginAt:
          data.lastLoginAt.present ? data.lastLoginAt.value : this.lastLoginAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppUserRow(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('displayName: $displayName, ')
          ..write('role: $role, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('isActive: $isActive, ')
          ..write('mustChangePassword: $mustChangePassword, ')
          ..write('lastLoginAt: $lastLoginAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, username, displayName, role, passwordHash,
      isActive, mustChangePassword, lastLoginAt, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppUserRow &&
          other.id == this.id &&
          other.username == this.username &&
          other.displayName == this.displayName &&
          other.role == this.role &&
          other.passwordHash == this.passwordHash &&
          other.isActive == this.isActive &&
          other.mustChangePassword == this.mustChangePassword &&
          other.lastLoginAt == this.lastLoginAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AppUsersCompanion extends UpdateCompanion<AppUserRow> {
  final Value<String> id;
  final Value<String> username;
  final Value<String> displayName;
  final Value<String> role;
  final Value<String> passwordHash;
  final Value<bool> isActive;
  final Value<bool> mustChangePassword;
  final Value<DateTime?> lastLoginAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AppUsersCompanion({
    this.id = const Value.absent(),
    this.username = const Value.absent(),
    this.displayName = const Value.absent(),
    this.role = const Value.absent(),
    this.passwordHash = const Value.absent(),
    this.isActive = const Value.absent(),
    this.mustChangePassword = const Value.absent(),
    this.lastLoginAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppUsersCompanion.insert({
    required String id,
    required String username,
    required String displayName,
    required String role,
    required String passwordHash,
    this.isActive = const Value.absent(),
    this.mustChangePassword = const Value.absent(),
    this.lastLoginAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        username = Value(username),
        displayName = Value(displayName),
        role = Value(role),
        passwordHash = Value(passwordHash);
  static Insertable<AppUserRow> custom({
    Expression<String>? id,
    Expression<String>? username,
    Expression<String>? displayName,
    Expression<String>? role,
    Expression<String>? passwordHash,
    Expression<bool>? isActive,
    Expression<bool>? mustChangePassword,
    Expression<DateTime>? lastLoginAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (username != null) 'username': username,
      if (displayName != null) 'display_name': displayName,
      if (role != null) 'role': role,
      if (passwordHash != null) 'password_hash': passwordHash,
      if (isActive != null) 'is_active': isActive,
      if (mustChangePassword != null)
        'must_change_password': mustChangePassword,
      if (lastLoginAt != null) 'last_login_at': lastLoginAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppUsersCompanion copyWith(
      {Value<String>? id,
      Value<String>? username,
      Value<String>? displayName,
      Value<String>? role,
      Value<String>? passwordHash,
      Value<bool>? isActive,
      Value<bool>? mustChangePassword,
      Value<DateTime?>? lastLoginAt,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return AppUsersCompanion(
      id: id ?? this.id,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      passwordHash: passwordHash ?? this.passwordHash,
      isActive: isActive ?? this.isActive,
      mustChangePassword: mustChangePassword ?? this.mustChangePassword,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (passwordHash.present) {
      map['password_hash'] = Variable<String>(passwordHash.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (mustChangePassword.present) {
      map['must_change_password'] = Variable<bool>(mustChangePassword.value);
    }
    if (lastLoginAt.present) {
      map['last_login_at'] = Variable<DateTime>(lastLoginAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppUsersCompanion(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('displayName: $displayName, ')
          ..write('role: $role, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('isActive: $isActive, ')
          ..write('mustChangePassword: $mustChangePassword, ')
          ..write('lastLoginAt: $lastLoginAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SalesReturnEntriesTable extends SalesReturnEntries
    with TableInfo<$SalesReturnEntriesTable, SalesReturnEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalesReturnEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _salesBillIdMeta =
      const VerificationMeta('salesBillId');
  @override
  late final GeneratedColumn<String> salesBillId = GeneratedColumn<String>(
      'sales_bill_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _billNoMeta = const VerificationMeta('billNo');
  @override
  late final GeneratedColumn<String> billNo = GeneratedColumn<String>(
      'bill_no', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lineNumberMeta =
      const VerificationMeta('lineNumber');
  @override
  late final GeneratedColumn<int> lineNumber = GeneratedColumn<int>(
      'line_number', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _materialIdMeta =
      const VerificationMeta('materialId');
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
      'material_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _barcodeNoMeta =
      const VerificationMeta('barcodeNo');
  @override
  late final GeneratedColumn<String> barcodeNo = GeneratedColumn<String>(
      'barcode_no', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _materialNameMeta =
      const VerificationMeta('materialName');
  @override
  late final GeneratedColumn<String> materialName = GeneratedColumn<String>(
      'material_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _quantityMeta =
      const VerificationMeta('quantity');
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
      'quantity', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _rateMeta = const VerificationMeta('rate');
  @override
  late final GeneratedColumn<double> rate = GeneratedColumn<double>(
      'rate', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _isFullBillReturnMeta =
      const VerificationMeta('isFullBillReturn');
  @override
  late final GeneratedColumn<bool> isFullBillReturn = GeneratedColumn<bool>(
      'is_full_bill_return', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_full_bill_return" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _returnedByMeta =
      const VerificationMeta('returnedBy');
  @override
  late final GeneratedColumn<String> returnedBy = GeneratedColumn<String>(
      'returned_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deviceIdMeta =
      const VerificationMeta('deviceId');
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
      'device_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _returnedAtMeta =
      const VerificationMeta('returnedAt');
  @override
  late final GeneratedColumn<DateTime> returnedAt = GeneratedColumn<DateTime>(
      'returned_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        salesBillId,
        billNo,
        lineNumber,
        materialId,
        barcodeNo,
        materialName,
        quantity,
        rate,
        amount,
        isFullBillReturn,
        returnedBy,
        deviceId,
        returnedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sales_return_entries';
  @override
  VerificationContext validateIntegrity(Insertable<SalesReturnEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('sales_bill_id')) {
      context.handle(
          _salesBillIdMeta,
          salesBillId.isAcceptableOrUnknown(
              data['sales_bill_id']!, _salesBillIdMeta));
    } else if (isInserting) {
      context.missing(_salesBillIdMeta);
    }
    if (data.containsKey('bill_no')) {
      context.handle(_billNoMeta,
          billNo.isAcceptableOrUnknown(data['bill_no']!, _billNoMeta));
    } else if (isInserting) {
      context.missing(_billNoMeta);
    }
    if (data.containsKey('line_number')) {
      context.handle(
          _lineNumberMeta,
          lineNumber.isAcceptableOrUnknown(
              data['line_number']!, _lineNumberMeta));
    } else if (isInserting) {
      context.missing(_lineNumberMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
          _materialIdMeta,
          materialId.isAcceptableOrUnknown(
              data['material_id']!, _materialIdMeta));
    }
    if (data.containsKey('barcode_no')) {
      context.handle(_barcodeNoMeta,
          barcodeNo.isAcceptableOrUnknown(data['barcode_no']!, _barcodeNoMeta));
    } else if (isInserting) {
      context.missing(_barcodeNoMeta);
    }
    if (data.containsKey('material_name')) {
      context.handle(
          _materialNameMeta,
          materialName.isAcceptableOrUnknown(
              data['material_name']!, _materialNameMeta));
    } else if (isInserting) {
      context.missing(_materialNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(_quantityMeta,
          quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta));
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('rate')) {
      context.handle(
          _rateMeta, rate.isAcceptableOrUnknown(data['rate']!, _rateMeta));
    } else if (isInserting) {
      context.missing(_rateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('is_full_bill_return')) {
      context.handle(
          _isFullBillReturnMeta,
          isFullBillReturn.isAcceptableOrUnknown(
              data['is_full_bill_return']!, _isFullBillReturnMeta));
    }
    if (data.containsKey('returned_by')) {
      context.handle(
          _returnedByMeta,
          returnedBy.isAcceptableOrUnknown(
              data['returned_by']!, _returnedByMeta));
    }
    if (data.containsKey('device_id')) {
      context.handle(_deviceIdMeta,
          deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta));
    }
    if (data.containsKey('returned_at')) {
      context.handle(
          _returnedAtMeta,
          returnedAt.isAcceptableOrUnknown(
              data['returned_at']!, _returnedAtMeta));
    } else if (isInserting) {
      context.missing(_returnedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SalesReturnEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SalesReturnEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      salesBillId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sales_bill_id'])!,
      billNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bill_no'])!,
      lineNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}line_number'])!,
      materialId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}material_id']),
      barcodeNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}barcode_no'])!,
      materialName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}material_name'])!,
      quantity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quantity'])!,
      rate: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}rate'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      isFullBillReturn: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_full_bill_return'])!,
      returnedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}returned_by']),
      deviceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_id']),
      returnedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}returned_at'])!,
    );
  }

  @override
  $SalesReturnEntriesTable createAlias(String alias) {
    return $SalesReturnEntriesTable(attachedDatabase, alias);
  }
}

class SalesReturnEntry extends DataClass
    implements Insertable<SalesReturnEntry> {
  final String id;
  final String salesBillId;
  final String billNo;
  final int lineNumber;
  final String? materialId;
  final String barcodeNo;
  final String materialName;
  final int quantity;
  final double rate;
  final double amount;
  final bool isFullBillReturn;
  final String? returnedBy;
  final String? deviceId;
  final DateTime returnedAt;
  const SalesReturnEntry(
      {required this.id,
      required this.salesBillId,
      required this.billNo,
      required this.lineNumber,
      this.materialId,
      required this.barcodeNo,
      required this.materialName,
      required this.quantity,
      required this.rate,
      required this.amount,
      required this.isFullBillReturn,
      this.returnedBy,
      this.deviceId,
      required this.returnedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['sales_bill_id'] = Variable<String>(salesBillId);
    map['bill_no'] = Variable<String>(billNo);
    map['line_number'] = Variable<int>(lineNumber);
    if (!nullToAbsent || materialId != null) {
      map['material_id'] = Variable<String>(materialId);
    }
    map['barcode_no'] = Variable<String>(barcodeNo);
    map['material_name'] = Variable<String>(materialName);
    map['quantity'] = Variable<int>(quantity);
    map['rate'] = Variable<double>(rate);
    map['amount'] = Variable<double>(amount);
    map['is_full_bill_return'] = Variable<bool>(isFullBillReturn);
    if (!nullToAbsent || returnedBy != null) {
      map['returned_by'] = Variable<String>(returnedBy);
    }
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['returned_at'] = Variable<DateTime>(returnedAt);
    return map;
  }

  SalesReturnEntriesCompanion toCompanion(bool nullToAbsent) {
    return SalesReturnEntriesCompanion(
      id: Value(id),
      salesBillId: Value(salesBillId),
      billNo: Value(billNo),
      lineNumber: Value(lineNumber),
      materialId: materialId == null && nullToAbsent
          ? const Value.absent()
          : Value(materialId),
      barcodeNo: Value(barcodeNo),
      materialName: Value(materialName),
      quantity: Value(quantity),
      rate: Value(rate),
      amount: Value(amount),
      isFullBillReturn: Value(isFullBillReturn),
      returnedBy: returnedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(returnedBy),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      returnedAt: Value(returnedAt),
    );
  }

  factory SalesReturnEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SalesReturnEntry(
      id: serializer.fromJson<String>(json['id']),
      salesBillId: serializer.fromJson<String>(json['salesBillId']),
      billNo: serializer.fromJson<String>(json['billNo']),
      lineNumber: serializer.fromJson<int>(json['lineNumber']),
      materialId: serializer.fromJson<String?>(json['materialId']),
      barcodeNo: serializer.fromJson<String>(json['barcodeNo']),
      materialName: serializer.fromJson<String>(json['materialName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      rate: serializer.fromJson<double>(json['rate']),
      amount: serializer.fromJson<double>(json['amount']),
      isFullBillReturn: serializer.fromJson<bool>(json['isFullBillReturn']),
      returnedBy: serializer.fromJson<String?>(json['returnedBy']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      returnedAt: serializer.fromJson<DateTime>(json['returnedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'salesBillId': serializer.toJson<String>(salesBillId),
      'billNo': serializer.toJson<String>(billNo),
      'lineNumber': serializer.toJson<int>(lineNumber),
      'materialId': serializer.toJson<String?>(materialId),
      'barcodeNo': serializer.toJson<String>(barcodeNo),
      'materialName': serializer.toJson<String>(materialName),
      'quantity': serializer.toJson<int>(quantity),
      'rate': serializer.toJson<double>(rate),
      'amount': serializer.toJson<double>(amount),
      'isFullBillReturn': serializer.toJson<bool>(isFullBillReturn),
      'returnedBy': serializer.toJson<String?>(returnedBy),
      'deviceId': serializer.toJson<String?>(deviceId),
      'returnedAt': serializer.toJson<DateTime>(returnedAt),
    };
  }

  SalesReturnEntry copyWith(
          {String? id,
          String? salesBillId,
          String? billNo,
          int? lineNumber,
          Value<String?> materialId = const Value.absent(),
          String? barcodeNo,
          String? materialName,
          int? quantity,
          double? rate,
          double? amount,
          bool? isFullBillReturn,
          Value<String?> returnedBy = const Value.absent(),
          Value<String?> deviceId = const Value.absent(),
          DateTime? returnedAt}) =>
      SalesReturnEntry(
        id: id ?? this.id,
        salesBillId: salesBillId ?? this.salesBillId,
        billNo: billNo ?? this.billNo,
        lineNumber: lineNumber ?? this.lineNumber,
        materialId: materialId.present ? materialId.value : this.materialId,
        barcodeNo: barcodeNo ?? this.barcodeNo,
        materialName: materialName ?? this.materialName,
        quantity: quantity ?? this.quantity,
        rate: rate ?? this.rate,
        amount: amount ?? this.amount,
        isFullBillReturn: isFullBillReturn ?? this.isFullBillReturn,
        returnedBy: returnedBy.present ? returnedBy.value : this.returnedBy,
        deviceId: deviceId.present ? deviceId.value : this.deviceId,
        returnedAt: returnedAt ?? this.returnedAt,
      );
  SalesReturnEntry copyWithCompanion(SalesReturnEntriesCompanion data) {
    return SalesReturnEntry(
      id: data.id.present ? data.id.value : this.id,
      salesBillId:
          data.salesBillId.present ? data.salesBillId.value : this.salesBillId,
      billNo: data.billNo.present ? data.billNo.value : this.billNo,
      lineNumber:
          data.lineNumber.present ? data.lineNumber.value : this.lineNumber,
      materialId:
          data.materialId.present ? data.materialId.value : this.materialId,
      barcodeNo: data.barcodeNo.present ? data.barcodeNo.value : this.barcodeNo,
      materialName: data.materialName.present
          ? data.materialName.value
          : this.materialName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      rate: data.rate.present ? data.rate.value : this.rate,
      amount: data.amount.present ? data.amount.value : this.amount,
      isFullBillReturn: data.isFullBillReturn.present
          ? data.isFullBillReturn.value
          : this.isFullBillReturn,
      returnedBy:
          data.returnedBy.present ? data.returnedBy.value : this.returnedBy,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      returnedAt:
          data.returnedAt.present ? data.returnedAt.value : this.returnedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SalesReturnEntry(')
          ..write('id: $id, ')
          ..write('salesBillId: $salesBillId, ')
          ..write('billNo: $billNo, ')
          ..write('lineNumber: $lineNumber, ')
          ..write('materialId: $materialId, ')
          ..write('barcodeNo: $barcodeNo, ')
          ..write('materialName: $materialName, ')
          ..write('quantity: $quantity, ')
          ..write('rate: $rate, ')
          ..write('amount: $amount, ')
          ..write('isFullBillReturn: $isFullBillReturn, ')
          ..write('returnedBy: $returnedBy, ')
          ..write('deviceId: $deviceId, ')
          ..write('returnedAt: $returnedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      salesBillId,
      billNo,
      lineNumber,
      materialId,
      barcodeNo,
      materialName,
      quantity,
      rate,
      amount,
      isFullBillReturn,
      returnedBy,
      deviceId,
      returnedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SalesReturnEntry &&
          other.id == this.id &&
          other.salesBillId == this.salesBillId &&
          other.billNo == this.billNo &&
          other.lineNumber == this.lineNumber &&
          other.materialId == this.materialId &&
          other.barcodeNo == this.barcodeNo &&
          other.materialName == this.materialName &&
          other.quantity == this.quantity &&
          other.rate == this.rate &&
          other.amount == this.amount &&
          other.isFullBillReturn == this.isFullBillReturn &&
          other.returnedBy == this.returnedBy &&
          other.deviceId == this.deviceId &&
          other.returnedAt == this.returnedAt);
}

class SalesReturnEntriesCompanion extends UpdateCompanion<SalesReturnEntry> {
  final Value<String> id;
  final Value<String> salesBillId;
  final Value<String> billNo;
  final Value<int> lineNumber;
  final Value<String?> materialId;
  final Value<String> barcodeNo;
  final Value<String> materialName;
  final Value<int> quantity;
  final Value<double> rate;
  final Value<double> amount;
  final Value<bool> isFullBillReturn;
  final Value<String?> returnedBy;
  final Value<String?> deviceId;
  final Value<DateTime> returnedAt;
  final Value<int> rowid;
  const SalesReturnEntriesCompanion({
    this.id = const Value.absent(),
    this.salesBillId = const Value.absent(),
    this.billNo = const Value.absent(),
    this.lineNumber = const Value.absent(),
    this.materialId = const Value.absent(),
    this.barcodeNo = const Value.absent(),
    this.materialName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.rate = const Value.absent(),
    this.amount = const Value.absent(),
    this.isFullBillReturn = const Value.absent(),
    this.returnedBy = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.returnedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SalesReturnEntriesCompanion.insert({
    required String id,
    required String salesBillId,
    required String billNo,
    required int lineNumber,
    this.materialId = const Value.absent(),
    required String barcodeNo,
    required String materialName,
    required int quantity,
    required double rate,
    required double amount,
    this.isFullBillReturn = const Value.absent(),
    this.returnedBy = const Value.absent(),
    this.deviceId = const Value.absent(),
    required DateTime returnedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        salesBillId = Value(salesBillId),
        billNo = Value(billNo),
        lineNumber = Value(lineNumber),
        barcodeNo = Value(barcodeNo),
        materialName = Value(materialName),
        quantity = Value(quantity),
        rate = Value(rate),
        amount = Value(amount),
        returnedAt = Value(returnedAt);
  static Insertable<SalesReturnEntry> custom({
    Expression<String>? id,
    Expression<String>? salesBillId,
    Expression<String>? billNo,
    Expression<int>? lineNumber,
    Expression<String>? materialId,
    Expression<String>? barcodeNo,
    Expression<String>? materialName,
    Expression<int>? quantity,
    Expression<double>? rate,
    Expression<double>? amount,
    Expression<bool>? isFullBillReturn,
    Expression<String>? returnedBy,
    Expression<String>? deviceId,
    Expression<DateTime>? returnedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (salesBillId != null) 'sales_bill_id': salesBillId,
      if (billNo != null) 'bill_no': billNo,
      if (lineNumber != null) 'line_number': lineNumber,
      if (materialId != null) 'material_id': materialId,
      if (barcodeNo != null) 'barcode_no': barcodeNo,
      if (materialName != null) 'material_name': materialName,
      if (quantity != null) 'quantity': quantity,
      if (rate != null) 'rate': rate,
      if (amount != null) 'amount': amount,
      if (isFullBillReturn != null) 'is_full_bill_return': isFullBillReturn,
      if (returnedBy != null) 'returned_by': returnedBy,
      if (deviceId != null) 'device_id': deviceId,
      if (returnedAt != null) 'returned_at': returnedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SalesReturnEntriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? salesBillId,
      Value<String>? billNo,
      Value<int>? lineNumber,
      Value<String?>? materialId,
      Value<String>? barcodeNo,
      Value<String>? materialName,
      Value<int>? quantity,
      Value<double>? rate,
      Value<double>? amount,
      Value<bool>? isFullBillReturn,
      Value<String?>? returnedBy,
      Value<String?>? deviceId,
      Value<DateTime>? returnedAt,
      Value<int>? rowid}) {
    return SalesReturnEntriesCompanion(
      id: id ?? this.id,
      salesBillId: salesBillId ?? this.salesBillId,
      billNo: billNo ?? this.billNo,
      lineNumber: lineNumber ?? this.lineNumber,
      materialId: materialId ?? this.materialId,
      barcodeNo: barcodeNo ?? this.barcodeNo,
      materialName: materialName ?? this.materialName,
      quantity: quantity ?? this.quantity,
      rate: rate ?? this.rate,
      amount: amount ?? this.amount,
      isFullBillReturn: isFullBillReturn ?? this.isFullBillReturn,
      returnedBy: returnedBy ?? this.returnedBy,
      deviceId: deviceId ?? this.deviceId,
      returnedAt: returnedAt ?? this.returnedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (salesBillId.present) {
      map['sales_bill_id'] = Variable<String>(salesBillId.value);
    }
    if (billNo.present) {
      map['bill_no'] = Variable<String>(billNo.value);
    }
    if (lineNumber.present) {
      map['line_number'] = Variable<int>(lineNumber.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (barcodeNo.present) {
      map['barcode_no'] = Variable<String>(barcodeNo.value);
    }
    if (materialName.present) {
      map['material_name'] = Variable<String>(materialName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (rate.present) {
      map['rate'] = Variable<double>(rate.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (isFullBillReturn.present) {
      map['is_full_bill_return'] = Variable<bool>(isFullBillReturn.value);
    }
    if (returnedBy.present) {
      map['returned_by'] = Variable<String>(returnedBy.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (returnedAt.present) {
      map['returned_at'] = Variable<DateTime>(returnedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalesReturnEntriesCompanion(')
          ..write('id: $id, ')
          ..write('salesBillId: $salesBillId, ')
          ..write('billNo: $billNo, ')
          ..write('lineNumber: $lineNumber, ')
          ..write('materialId: $materialId, ')
          ..write('barcodeNo: $barcodeNo, ')
          ..write('materialName: $materialName, ')
          ..write('quantity: $quantity, ')
          ..write('rate: $rate, ')
          ..write('amount: $amount, ')
          ..write('isFullBillReturn: $isFullBillReturn, ')
          ..write('returnedBy: $returnedBy, ')
          ..write('deviceId: $deviceId, ')
          ..write('returnedAt: $returnedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PurchaseReturnEntriesTable extends PurchaseReturnEntries
    with TableInfo<$PurchaseReturnEntriesTable, PurchaseReturnEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PurchaseReturnEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _purchaseBillIdMeta =
      const VerificationMeta('purchaseBillId');
  @override
  late final GeneratedColumn<String> purchaseBillId = GeneratedColumn<String>(
      'purchase_bill_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _billNoMeta = const VerificationMeta('billNo');
  @override
  late final GeneratedColumn<String> billNo = GeneratedColumn<String>(
      'bill_no', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _supplierIdMeta =
      const VerificationMeta('supplierId');
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
      'supplier_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lineNumberMeta =
      const VerificationMeta('lineNumber');
  @override
  late final GeneratedColumn<int> lineNumber = GeneratedColumn<int>(
      'line_number', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _materialIdMeta =
      const VerificationMeta('materialId');
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
      'material_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _batchNoMeta =
      const VerificationMeta('batchNo');
  @override
  late final GeneratedColumn<String> batchNo = GeneratedColumn<String>(
      'batch_no', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _quantityMeta =
      const VerificationMeta('quantity');
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
      'quantity', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _rateMeta = const VerificationMeta('rate');
  @override
  late final GeneratedColumn<double> rate = GeneratedColumn<double>(
      'rate', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _isFullBillReturnMeta =
      const VerificationMeta('isFullBillReturn');
  @override
  late final GeneratedColumn<bool> isFullBillReturn = GeneratedColumn<bool>(
      'is_full_bill_return', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_full_bill_return" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _returnedByMeta =
      const VerificationMeta('returnedBy');
  @override
  late final GeneratedColumn<String> returnedBy = GeneratedColumn<String>(
      'returned_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _deviceIdMeta =
      const VerificationMeta('deviceId');
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
      'device_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _returnedAtMeta =
      const VerificationMeta('returnedAt');
  @override
  late final GeneratedColumn<DateTime> returnedAt = GeneratedColumn<DateTime>(
      'returned_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        purchaseBillId,
        billNo,
        supplierId,
        lineNumber,
        materialId,
        batchNo,
        quantity,
        rate,
        amount,
        isFullBillReturn,
        returnedBy,
        deviceId,
        returnedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'purchase_return_entries';
  @override
  VerificationContext validateIntegrity(
      Insertable<PurchaseReturnEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('purchase_bill_id')) {
      context.handle(
          _purchaseBillIdMeta,
          purchaseBillId.isAcceptableOrUnknown(
              data['purchase_bill_id']!, _purchaseBillIdMeta));
    } else if (isInserting) {
      context.missing(_purchaseBillIdMeta);
    }
    if (data.containsKey('bill_no')) {
      context.handle(_billNoMeta,
          billNo.isAcceptableOrUnknown(data['bill_no']!, _billNoMeta));
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
          _supplierIdMeta,
          supplierId.isAcceptableOrUnknown(
              data['supplier_id']!, _supplierIdMeta));
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('line_number')) {
      context.handle(
          _lineNumberMeta,
          lineNumber.isAcceptableOrUnknown(
              data['line_number']!, _lineNumberMeta));
    } else if (isInserting) {
      context.missing(_lineNumberMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
          _materialIdMeta,
          materialId.isAcceptableOrUnknown(
              data['material_id']!, _materialIdMeta));
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('batch_no')) {
      context.handle(_batchNoMeta,
          batchNo.isAcceptableOrUnknown(data['batch_no']!, _batchNoMeta));
    } else if (isInserting) {
      context.missing(_batchNoMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(_quantityMeta,
          quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta));
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('rate')) {
      context.handle(
          _rateMeta, rate.isAcceptableOrUnknown(data['rate']!, _rateMeta));
    } else if (isInserting) {
      context.missing(_rateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('is_full_bill_return')) {
      context.handle(
          _isFullBillReturnMeta,
          isFullBillReturn.isAcceptableOrUnknown(
              data['is_full_bill_return']!, _isFullBillReturnMeta));
    }
    if (data.containsKey('returned_by')) {
      context.handle(
          _returnedByMeta,
          returnedBy.isAcceptableOrUnknown(
              data['returned_by']!, _returnedByMeta));
    }
    if (data.containsKey('device_id')) {
      context.handle(_deviceIdMeta,
          deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta));
    }
    if (data.containsKey('returned_at')) {
      context.handle(
          _returnedAtMeta,
          returnedAt.isAcceptableOrUnknown(
              data['returned_at']!, _returnedAtMeta));
    } else if (isInserting) {
      context.missing(_returnedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PurchaseReturnEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PurchaseReturnEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      purchaseBillId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}purchase_bill_id'])!,
      billNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bill_no']),
      supplierId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}supplier_id'])!,
      lineNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}line_number'])!,
      materialId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}material_id'])!,
      batchNo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}batch_no'])!,
      quantity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quantity'])!,
      rate: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}rate'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      isFullBillReturn: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_full_bill_return'])!,
      returnedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}returned_by']),
      deviceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}device_id']),
      returnedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}returned_at'])!,
    );
  }

  @override
  $PurchaseReturnEntriesTable createAlias(String alias) {
    return $PurchaseReturnEntriesTable(attachedDatabase, alias);
  }
}

class PurchaseReturnEntry extends DataClass
    implements Insertable<PurchaseReturnEntry> {
  final String id;
  final String purchaseBillId;
  final String? billNo;
  final String supplierId;
  final int lineNumber;
  final String materialId;
  final String batchNo;
  final int quantity;
  final double rate;
  final double amount;
  final bool isFullBillReturn;
  final String? returnedBy;
  final String? deviceId;
  final DateTime returnedAt;
  const PurchaseReturnEntry(
      {required this.id,
      required this.purchaseBillId,
      this.billNo,
      required this.supplierId,
      required this.lineNumber,
      required this.materialId,
      required this.batchNo,
      required this.quantity,
      required this.rate,
      required this.amount,
      required this.isFullBillReturn,
      this.returnedBy,
      this.deviceId,
      required this.returnedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['purchase_bill_id'] = Variable<String>(purchaseBillId);
    if (!nullToAbsent || billNo != null) {
      map['bill_no'] = Variable<String>(billNo);
    }
    map['supplier_id'] = Variable<String>(supplierId);
    map['line_number'] = Variable<int>(lineNumber);
    map['material_id'] = Variable<String>(materialId);
    map['batch_no'] = Variable<String>(batchNo);
    map['quantity'] = Variable<int>(quantity);
    map['rate'] = Variable<double>(rate);
    map['amount'] = Variable<double>(amount);
    map['is_full_bill_return'] = Variable<bool>(isFullBillReturn);
    if (!nullToAbsent || returnedBy != null) {
      map['returned_by'] = Variable<String>(returnedBy);
    }
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['returned_at'] = Variable<DateTime>(returnedAt);
    return map;
  }

  PurchaseReturnEntriesCompanion toCompanion(bool nullToAbsent) {
    return PurchaseReturnEntriesCompanion(
      id: Value(id),
      purchaseBillId: Value(purchaseBillId),
      billNo:
          billNo == null && nullToAbsent ? const Value.absent() : Value(billNo),
      supplierId: Value(supplierId),
      lineNumber: Value(lineNumber),
      materialId: Value(materialId),
      batchNo: Value(batchNo),
      quantity: Value(quantity),
      rate: Value(rate),
      amount: Value(amount),
      isFullBillReturn: Value(isFullBillReturn),
      returnedBy: returnedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(returnedBy),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      returnedAt: Value(returnedAt),
    );
  }

  factory PurchaseReturnEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PurchaseReturnEntry(
      id: serializer.fromJson<String>(json['id']),
      purchaseBillId: serializer.fromJson<String>(json['purchaseBillId']),
      billNo: serializer.fromJson<String?>(json['billNo']),
      supplierId: serializer.fromJson<String>(json['supplierId']),
      lineNumber: serializer.fromJson<int>(json['lineNumber']),
      materialId: serializer.fromJson<String>(json['materialId']),
      batchNo: serializer.fromJson<String>(json['batchNo']),
      quantity: serializer.fromJson<int>(json['quantity']),
      rate: serializer.fromJson<double>(json['rate']),
      amount: serializer.fromJson<double>(json['amount']),
      isFullBillReturn: serializer.fromJson<bool>(json['isFullBillReturn']),
      returnedBy: serializer.fromJson<String?>(json['returnedBy']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      returnedAt: serializer.fromJson<DateTime>(json['returnedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'purchaseBillId': serializer.toJson<String>(purchaseBillId),
      'billNo': serializer.toJson<String?>(billNo),
      'supplierId': serializer.toJson<String>(supplierId),
      'lineNumber': serializer.toJson<int>(lineNumber),
      'materialId': serializer.toJson<String>(materialId),
      'batchNo': serializer.toJson<String>(batchNo),
      'quantity': serializer.toJson<int>(quantity),
      'rate': serializer.toJson<double>(rate),
      'amount': serializer.toJson<double>(amount),
      'isFullBillReturn': serializer.toJson<bool>(isFullBillReturn),
      'returnedBy': serializer.toJson<String?>(returnedBy),
      'deviceId': serializer.toJson<String?>(deviceId),
      'returnedAt': serializer.toJson<DateTime>(returnedAt),
    };
  }

  PurchaseReturnEntry copyWith(
          {String? id,
          String? purchaseBillId,
          Value<String?> billNo = const Value.absent(),
          String? supplierId,
          int? lineNumber,
          String? materialId,
          String? batchNo,
          int? quantity,
          double? rate,
          double? amount,
          bool? isFullBillReturn,
          Value<String?> returnedBy = const Value.absent(),
          Value<String?> deviceId = const Value.absent(),
          DateTime? returnedAt}) =>
      PurchaseReturnEntry(
        id: id ?? this.id,
        purchaseBillId: purchaseBillId ?? this.purchaseBillId,
        billNo: billNo.present ? billNo.value : this.billNo,
        supplierId: supplierId ?? this.supplierId,
        lineNumber: lineNumber ?? this.lineNumber,
        materialId: materialId ?? this.materialId,
        batchNo: batchNo ?? this.batchNo,
        quantity: quantity ?? this.quantity,
        rate: rate ?? this.rate,
        amount: amount ?? this.amount,
        isFullBillReturn: isFullBillReturn ?? this.isFullBillReturn,
        returnedBy: returnedBy.present ? returnedBy.value : this.returnedBy,
        deviceId: deviceId.present ? deviceId.value : this.deviceId,
        returnedAt: returnedAt ?? this.returnedAt,
      );
  PurchaseReturnEntry copyWithCompanion(PurchaseReturnEntriesCompanion data) {
    return PurchaseReturnEntry(
      id: data.id.present ? data.id.value : this.id,
      purchaseBillId: data.purchaseBillId.present
          ? data.purchaseBillId.value
          : this.purchaseBillId,
      billNo: data.billNo.present ? data.billNo.value : this.billNo,
      supplierId:
          data.supplierId.present ? data.supplierId.value : this.supplierId,
      lineNumber:
          data.lineNumber.present ? data.lineNumber.value : this.lineNumber,
      materialId:
          data.materialId.present ? data.materialId.value : this.materialId,
      batchNo: data.batchNo.present ? data.batchNo.value : this.batchNo,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      rate: data.rate.present ? data.rate.value : this.rate,
      amount: data.amount.present ? data.amount.value : this.amount,
      isFullBillReturn: data.isFullBillReturn.present
          ? data.isFullBillReturn.value
          : this.isFullBillReturn,
      returnedBy:
          data.returnedBy.present ? data.returnedBy.value : this.returnedBy,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      returnedAt:
          data.returnedAt.present ? data.returnedAt.value : this.returnedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseReturnEntry(')
          ..write('id: $id, ')
          ..write('purchaseBillId: $purchaseBillId, ')
          ..write('billNo: $billNo, ')
          ..write('supplierId: $supplierId, ')
          ..write('lineNumber: $lineNumber, ')
          ..write('materialId: $materialId, ')
          ..write('batchNo: $batchNo, ')
          ..write('quantity: $quantity, ')
          ..write('rate: $rate, ')
          ..write('amount: $amount, ')
          ..write('isFullBillReturn: $isFullBillReturn, ')
          ..write('returnedBy: $returnedBy, ')
          ..write('deviceId: $deviceId, ')
          ..write('returnedAt: $returnedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      purchaseBillId,
      billNo,
      supplierId,
      lineNumber,
      materialId,
      batchNo,
      quantity,
      rate,
      amount,
      isFullBillReturn,
      returnedBy,
      deviceId,
      returnedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PurchaseReturnEntry &&
          other.id == this.id &&
          other.purchaseBillId == this.purchaseBillId &&
          other.billNo == this.billNo &&
          other.supplierId == this.supplierId &&
          other.lineNumber == this.lineNumber &&
          other.materialId == this.materialId &&
          other.batchNo == this.batchNo &&
          other.quantity == this.quantity &&
          other.rate == this.rate &&
          other.amount == this.amount &&
          other.isFullBillReturn == this.isFullBillReturn &&
          other.returnedBy == this.returnedBy &&
          other.deviceId == this.deviceId &&
          other.returnedAt == this.returnedAt);
}

class PurchaseReturnEntriesCompanion
    extends UpdateCompanion<PurchaseReturnEntry> {
  final Value<String> id;
  final Value<String> purchaseBillId;
  final Value<String?> billNo;
  final Value<String> supplierId;
  final Value<int> lineNumber;
  final Value<String> materialId;
  final Value<String> batchNo;
  final Value<int> quantity;
  final Value<double> rate;
  final Value<double> amount;
  final Value<bool> isFullBillReturn;
  final Value<String?> returnedBy;
  final Value<String?> deviceId;
  final Value<DateTime> returnedAt;
  final Value<int> rowid;
  const PurchaseReturnEntriesCompanion({
    this.id = const Value.absent(),
    this.purchaseBillId = const Value.absent(),
    this.billNo = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.lineNumber = const Value.absent(),
    this.materialId = const Value.absent(),
    this.batchNo = const Value.absent(),
    this.quantity = const Value.absent(),
    this.rate = const Value.absent(),
    this.amount = const Value.absent(),
    this.isFullBillReturn = const Value.absent(),
    this.returnedBy = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.returnedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PurchaseReturnEntriesCompanion.insert({
    required String id,
    required String purchaseBillId,
    this.billNo = const Value.absent(),
    required String supplierId,
    required int lineNumber,
    required String materialId,
    required String batchNo,
    required int quantity,
    required double rate,
    required double amount,
    this.isFullBillReturn = const Value.absent(),
    this.returnedBy = const Value.absent(),
    this.deviceId = const Value.absent(),
    required DateTime returnedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        purchaseBillId = Value(purchaseBillId),
        supplierId = Value(supplierId),
        lineNumber = Value(lineNumber),
        materialId = Value(materialId),
        batchNo = Value(batchNo),
        quantity = Value(quantity),
        rate = Value(rate),
        amount = Value(amount),
        returnedAt = Value(returnedAt);
  static Insertable<PurchaseReturnEntry> custom({
    Expression<String>? id,
    Expression<String>? purchaseBillId,
    Expression<String>? billNo,
    Expression<String>? supplierId,
    Expression<int>? lineNumber,
    Expression<String>? materialId,
    Expression<String>? batchNo,
    Expression<int>? quantity,
    Expression<double>? rate,
    Expression<double>? amount,
    Expression<bool>? isFullBillReturn,
    Expression<String>? returnedBy,
    Expression<String>? deviceId,
    Expression<DateTime>? returnedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (purchaseBillId != null) 'purchase_bill_id': purchaseBillId,
      if (billNo != null) 'bill_no': billNo,
      if (supplierId != null) 'supplier_id': supplierId,
      if (lineNumber != null) 'line_number': lineNumber,
      if (materialId != null) 'material_id': materialId,
      if (batchNo != null) 'batch_no': batchNo,
      if (quantity != null) 'quantity': quantity,
      if (rate != null) 'rate': rate,
      if (amount != null) 'amount': amount,
      if (isFullBillReturn != null) 'is_full_bill_return': isFullBillReturn,
      if (returnedBy != null) 'returned_by': returnedBy,
      if (deviceId != null) 'device_id': deviceId,
      if (returnedAt != null) 'returned_at': returnedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PurchaseReturnEntriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? purchaseBillId,
      Value<String?>? billNo,
      Value<String>? supplierId,
      Value<int>? lineNumber,
      Value<String>? materialId,
      Value<String>? batchNo,
      Value<int>? quantity,
      Value<double>? rate,
      Value<double>? amount,
      Value<bool>? isFullBillReturn,
      Value<String?>? returnedBy,
      Value<String?>? deviceId,
      Value<DateTime>? returnedAt,
      Value<int>? rowid}) {
    return PurchaseReturnEntriesCompanion(
      id: id ?? this.id,
      purchaseBillId: purchaseBillId ?? this.purchaseBillId,
      billNo: billNo ?? this.billNo,
      supplierId: supplierId ?? this.supplierId,
      lineNumber: lineNumber ?? this.lineNumber,
      materialId: materialId ?? this.materialId,
      batchNo: batchNo ?? this.batchNo,
      quantity: quantity ?? this.quantity,
      rate: rate ?? this.rate,
      amount: amount ?? this.amount,
      isFullBillReturn: isFullBillReturn ?? this.isFullBillReturn,
      returnedBy: returnedBy ?? this.returnedBy,
      deviceId: deviceId ?? this.deviceId,
      returnedAt: returnedAt ?? this.returnedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (purchaseBillId.present) {
      map['purchase_bill_id'] = Variable<String>(purchaseBillId.value);
    }
    if (billNo.present) {
      map['bill_no'] = Variable<String>(billNo.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (lineNumber.present) {
      map['line_number'] = Variable<int>(lineNumber.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (batchNo.present) {
      map['batch_no'] = Variable<String>(batchNo.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (rate.present) {
      map['rate'] = Variable<double>(rate.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (isFullBillReturn.present) {
      map['is_full_bill_return'] = Variable<bool>(isFullBillReturn.value);
    }
    if (returnedBy.present) {
      map['returned_by'] = Variable<String>(returnedBy.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (returnedAt.present) {
      map['returned_at'] = Variable<DateTime>(returnedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseReturnEntriesCompanion(')
          ..write('id: $id, ')
          ..write('purchaseBillId: $purchaseBillId, ')
          ..write('billNo: $billNo, ')
          ..write('supplierId: $supplierId, ')
          ..write('lineNumber: $lineNumber, ')
          ..write('materialId: $materialId, ')
          ..write('batchNo: $batchNo, ')
          ..write('quantity: $quantity, ')
          ..write('rate: $rate, ')
          ..write('amount: $amount, ')
          ..write('isFullBillReturn: $isFullBillReturn, ')
          ..write('returnedBy: $returnedBy, ')
          ..write('deviceId: $deviceId, ')
          ..write('returnedAt: $returnedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StockPlacesTable extends StockPlaces
    with TableInfo<$StockPlacesTable, StockPlace> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StockPlacesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _rankMeta = const VerificationMeta('rank');
  @override
  late final GeneratedColumn<int> rank = GeneratedColumn<int>(
      'rank', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name, rank];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stock_places';
  @override
  VerificationContext validateIntegrity(Insertable<StockPlace> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('rank')) {
      context.handle(
          _rankMeta, rank.isAcceptableOrUnknown(data['rank']!, _rankMeta));
    } else if (isInserting) {
      context.missing(_rankMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StockPlace map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StockPlace(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      rank: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rank'])!,
    );
  }

  @override
  $StockPlacesTable createAlias(String alias) {
    return $StockPlacesTable(attachedDatabase, alias);
  }
}

class StockPlace extends DataClass implements Insertable<StockPlace> {
  final String id;
  final String name;
  final int rank;
  const StockPlace({required this.id, required this.name, required this.rank});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['rank'] = Variable<int>(rank);
    return map;
  }

  StockPlacesCompanion toCompanion(bool nullToAbsent) {
    return StockPlacesCompanion(
      id: Value(id),
      name: Value(name),
      rank: Value(rank),
    );
  }

  factory StockPlace.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StockPlace(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      rank: serializer.fromJson<int>(json['rank']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'rank': serializer.toJson<int>(rank),
    };
  }

  StockPlace copyWith({String? id, String? name, int? rank}) => StockPlace(
        id: id ?? this.id,
        name: name ?? this.name,
        rank: rank ?? this.rank,
      );
  StockPlace copyWithCompanion(StockPlacesCompanion data) {
    return StockPlace(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      rank: data.rank.present ? data.rank.value : this.rank,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StockPlace(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('rank: $rank')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, rank);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StockPlace &&
          other.id == this.id &&
          other.name == this.name &&
          other.rank == this.rank);
}

class StockPlacesCompanion extends UpdateCompanion<StockPlace> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> rank;
  final Value<int> rowid;
  const StockPlacesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.rank = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StockPlacesCompanion.insert({
    required String id,
    required String name,
    required int rank,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        rank = Value(rank);
  static Insertable<StockPlace> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? rank,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (rank != null) 'rank': rank,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StockPlacesCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<int>? rank,
      Value<int>? rowid}) {
    return StockPlacesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      rank: rank ?? this.rank,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rank.present) {
      map['rank'] = Variable<int>(rank.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StockPlacesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('rank: $rank, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlaceStocksTable extends PlaceStocks
    with TableInfo<$PlaceStocksTable, PlaceStock> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaceStocksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _placeIdMeta =
      const VerificationMeta('placeId');
  @override
  late final GeneratedColumn<String> placeId = GeneratedColumn<String>(
      'place_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _materialIdMeta =
      const VerificationMeta('materialId');
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
      'material_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<int> qty = GeneratedColumn<int>(
      'qty', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [placeId, materialId, qty];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'place_stocks';
  @override
  VerificationContext validateIntegrity(Insertable<PlaceStock> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('place_id')) {
      context.handle(_placeIdMeta,
          placeId.isAcceptableOrUnknown(data['place_id']!, _placeIdMeta));
    } else if (isInserting) {
      context.missing(_placeIdMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
          _materialIdMeta,
          materialId.isAcceptableOrUnknown(
              data['material_id']!, _materialIdMeta));
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
          _qtyMeta, qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta));
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {placeId, materialId};
  @override
  PlaceStock map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaceStock(
      placeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}place_id'])!,
      materialId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}material_id'])!,
      qty: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}qty'])!,
    );
  }

  @override
  $PlaceStocksTable createAlias(String alias) {
    return $PlaceStocksTable(attachedDatabase, alias);
  }
}

class PlaceStock extends DataClass implements Insertable<PlaceStock> {
  final String placeId;
  final String materialId;
  final int qty;
  const PlaceStock(
      {required this.placeId, required this.materialId, required this.qty});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['place_id'] = Variable<String>(placeId);
    map['material_id'] = Variable<String>(materialId);
    map['qty'] = Variable<int>(qty);
    return map;
  }

  PlaceStocksCompanion toCompanion(bool nullToAbsent) {
    return PlaceStocksCompanion(
      placeId: Value(placeId),
      materialId: Value(materialId),
      qty: Value(qty),
    );
  }

  factory PlaceStock.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlaceStock(
      placeId: serializer.fromJson<String>(json['placeId']),
      materialId: serializer.fromJson<String>(json['materialId']),
      qty: serializer.fromJson<int>(json['qty']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'placeId': serializer.toJson<String>(placeId),
      'materialId': serializer.toJson<String>(materialId),
      'qty': serializer.toJson<int>(qty),
    };
  }

  PlaceStock copyWith({String? placeId, String? materialId, int? qty}) =>
      PlaceStock(
        placeId: placeId ?? this.placeId,
        materialId: materialId ?? this.materialId,
        qty: qty ?? this.qty,
      );
  PlaceStock copyWithCompanion(PlaceStocksCompanion data) {
    return PlaceStock(
      placeId: data.placeId.present ? data.placeId.value : this.placeId,
      materialId:
          data.materialId.present ? data.materialId.value : this.materialId,
      qty: data.qty.present ? data.qty.value : this.qty,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlaceStock(')
          ..write('placeId: $placeId, ')
          ..write('materialId: $materialId, ')
          ..write('qty: $qty')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(placeId, materialId, qty);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlaceStock &&
          other.placeId == this.placeId &&
          other.materialId == this.materialId &&
          other.qty == this.qty);
}

class PlaceStocksCompanion extends UpdateCompanion<PlaceStock> {
  final Value<String> placeId;
  final Value<String> materialId;
  final Value<int> qty;
  final Value<int> rowid;
  const PlaceStocksCompanion({
    this.placeId = const Value.absent(),
    this.materialId = const Value.absent(),
    this.qty = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlaceStocksCompanion.insert({
    required String placeId,
    required String materialId,
    required int qty,
    this.rowid = const Value.absent(),
  })  : placeId = Value(placeId),
        materialId = Value(materialId),
        qty = Value(qty);
  static Insertable<PlaceStock> custom({
    Expression<String>? placeId,
    Expression<String>? materialId,
    Expression<int>? qty,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (placeId != null) 'place_id': placeId,
      if (materialId != null) 'material_id': materialId,
      if (qty != null) 'qty': qty,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlaceStocksCompanion copyWith(
      {Value<String>? placeId,
      Value<String>? materialId,
      Value<int>? qty,
      Value<int>? rowid}) {
    return PlaceStocksCompanion(
      placeId: placeId ?? this.placeId,
      materialId: materialId ?? this.materialId,
      qty: qty ?? this.qty,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (placeId.present) {
      map['place_id'] = Variable<String>(placeId.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (qty.present) {
      map['qty'] = Variable<int>(qty.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlaceStocksCompanion(')
          ..write('placeId: $placeId, ')
          ..write('materialId: $materialId, ')
          ..write('qty: $qty, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StockTransfersTable extends StockTransfers
    with TableInfo<$StockTransfersTable, StockTransfer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StockTransfersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _materialIdMeta =
      const VerificationMeta('materialId');
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
      'material_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fromPlaceMeta =
      const VerificationMeta('fromPlace');
  @override
  late final GeneratedColumn<String> fromPlace = GeneratedColumn<String>(
      'from_place', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _toPlaceMeta =
      const VerificationMeta('toPlace');
  @override
  late final GeneratedColumn<String> toPlace = GeneratedColumn<String>(
      'to_place', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<int> qty = GeneratedColumn<int>(
      'qty', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _movedByMeta =
      const VerificationMeta('movedBy');
  @override
  late final GeneratedColumn<String> movedBy = GeneratedColumn<String>(
      'moved_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _movedAtMeta =
      const VerificationMeta('movedAt');
  @override
  late final GeneratedColumn<DateTime> movedAt = GeneratedColumn<DateTime>(
      'moved_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, materialId, fromPlace, toPlace, qty, movedBy, movedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stock_transfers';
  @override
  VerificationContext validateIntegrity(Insertable<StockTransfer> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
          _materialIdMeta,
          materialId.isAcceptableOrUnknown(
              data['material_id']!, _materialIdMeta));
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('from_place')) {
      context.handle(_fromPlaceMeta,
          fromPlace.isAcceptableOrUnknown(data['from_place']!, _fromPlaceMeta));
    } else if (isInserting) {
      context.missing(_fromPlaceMeta);
    }
    if (data.containsKey('to_place')) {
      context.handle(_toPlaceMeta,
          toPlace.isAcceptableOrUnknown(data['to_place']!, _toPlaceMeta));
    } else if (isInserting) {
      context.missing(_toPlaceMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
          _qtyMeta, qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta));
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('moved_by')) {
      context.handle(_movedByMeta,
          movedBy.isAcceptableOrUnknown(data['moved_by']!, _movedByMeta));
    }
    if (data.containsKey('moved_at')) {
      context.handle(_movedAtMeta,
          movedAt.isAcceptableOrUnknown(data['moved_at']!, _movedAtMeta));
    } else if (isInserting) {
      context.missing(_movedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StockTransfer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StockTransfer(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      materialId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}material_id'])!,
      fromPlace: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}from_place'])!,
      toPlace: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}to_place'])!,
      qty: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}qty'])!,
      movedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}moved_by']),
      movedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}moved_at'])!,
    );
  }

  @override
  $StockTransfersTable createAlias(String alias) {
    return $StockTransfersTable(attachedDatabase, alias);
  }
}

class StockTransfer extends DataClass implements Insertable<StockTransfer> {
  final String id;
  final String materialId;
  final String fromPlace;
  final String toPlace;
  final int qty;
  final String? movedBy;
  final DateTime movedAt;
  const StockTransfer(
      {required this.id,
      required this.materialId,
      required this.fromPlace,
      required this.toPlace,
      required this.qty,
      this.movedBy,
      required this.movedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['material_id'] = Variable<String>(materialId);
    map['from_place'] = Variable<String>(fromPlace);
    map['to_place'] = Variable<String>(toPlace);
    map['qty'] = Variable<int>(qty);
    if (!nullToAbsent || movedBy != null) {
      map['moved_by'] = Variable<String>(movedBy);
    }
    map['moved_at'] = Variable<DateTime>(movedAt);
    return map;
  }

  StockTransfersCompanion toCompanion(bool nullToAbsent) {
    return StockTransfersCompanion(
      id: Value(id),
      materialId: Value(materialId),
      fromPlace: Value(fromPlace),
      toPlace: Value(toPlace),
      qty: Value(qty),
      movedBy: movedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(movedBy),
      movedAt: Value(movedAt),
    );
  }

  factory StockTransfer.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StockTransfer(
      id: serializer.fromJson<String>(json['id']),
      materialId: serializer.fromJson<String>(json['materialId']),
      fromPlace: serializer.fromJson<String>(json['fromPlace']),
      toPlace: serializer.fromJson<String>(json['toPlace']),
      qty: serializer.fromJson<int>(json['qty']),
      movedBy: serializer.fromJson<String?>(json['movedBy']),
      movedAt: serializer.fromJson<DateTime>(json['movedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'materialId': serializer.toJson<String>(materialId),
      'fromPlace': serializer.toJson<String>(fromPlace),
      'toPlace': serializer.toJson<String>(toPlace),
      'qty': serializer.toJson<int>(qty),
      'movedBy': serializer.toJson<String?>(movedBy),
      'movedAt': serializer.toJson<DateTime>(movedAt),
    };
  }

  StockTransfer copyWith(
          {String? id,
          String? materialId,
          String? fromPlace,
          String? toPlace,
          int? qty,
          Value<String?> movedBy = const Value.absent(),
          DateTime? movedAt}) =>
      StockTransfer(
        id: id ?? this.id,
        materialId: materialId ?? this.materialId,
        fromPlace: fromPlace ?? this.fromPlace,
        toPlace: toPlace ?? this.toPlace,
        qty: qty ?? this.qty,
        movedBy: movedBy.present ? movedBy.value : this.movedBy,
        movedAt: movedAt ?? this.movedAt,
      );
  StockTransfer copyWithCompanion(StockTransfersCompanion data) {
    return StockTransfer(
      id: data.id.present ? data.id.value : this.id,
      materialId:
          data.materialId.present ? data.materialId.value : this.materialId,
      fromPlace: data.fromPlace.present ? data.fromPlace.value : this.fromPlace,
      toPlace: data.toPlace.present ? data.toPlace.value : this.toPlace,
      qty: data.qty.present ? data.qty.value : this.qty,
      movedBy: data.movedBy.present ? data.movedBy.value : this.movedBy,
      movedAt: data.movedAt.present ? data.movedAt.value : this.movedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StockTransfer(')
          ..write('id: $id, ')
          ..write('materialId: $materialId, ')
          ..write('fromPlace: $fromPlace, ')
          ..write('toPlace: $toPlace, ')
          ..write('qty: $qty, ')
          ..write('movedBy: $movedBy, ')
          ..write('movedAt: $movedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, materialId, fromPlace, toPlace, qty, movedBy, movedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StockTransfer &&
          other.id == this.id &&
          other.materialId == this.materialId &&
          other.fromPlace == this.fromPlace &&
          other.toPlace == this.toPlace &&
          other.qty == this.qty &&
          other.movedBy == this.movedBy &&
          other.movedAt == this.movedAt);
}

class StockTransfersCompanion extends UpdateCompanion<StockTransfer> {
  final Value<String> id;
  final Value<String> materialId;
  final Value<String> fromPlace;
  final Value<String> toPlace;
  final Value<int> qty;
  final Value<String?> movedBy;
  final Value<DateTime> movedAt;
  final Value<int> rowid;
  const StockTransfersCompanion({
    this.id = const Value.absent(),
    this.materialId = const Value.absent(),
    this.fromPlace = const Value.absent(),
    this.toPlace = const Value.absent(),
    this.qty = const Value.absent(),
    this.movedBy = const Value.absent(),
    this.movedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StockTransfersCompanion.insert({
    required String id,
    required String materialId,
    required String fromPlace,
    required String toPlace,
    required int qty,
    this.movedBy = const Value.absent(),
    required DateTime movedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        materialId = Value(materialId),
        fromPlace = Value(fromPlace),
        toPlace = Value(toPlace),
        qty = Value(qty),
        movedAt = Value(movedAt);
  static Insertable<StockTransfer> custom({
    Expression<String>? id,
    Expression<String>? materialId,
    Expression<String>? fromPlace,
    Expression<String>? toPlace,
    Expression<int>? qty,
    Expression<String>? movedBy,
    Expression<DateTime>? movedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (materialId != null) 'material_id': materialId,
      if (fromPlace != null) 'from_place': fromPlace,
      if (toPlace != null) 'to_place': toPlace,
      if (qty != null) 'qty': qty,
      if (movedBy != null) 'moved_by': movedBy,
      if (movedAt != null) 'moved_at': movedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StockTransfersCompanion copyWith(
      {Value<String>? id,
      Value<String>? materialId,
      Value<String>? fromPlace,
      Value<String>? toPlace,
      Value<int>? qty,
      Value<String?>? movedBy,
      Value<DateTime>? movedAt,
      Value<int>? rowid}) {
    return StockTransfersCompanion(
      id: id ?? this.id,
      materialId: materialId ?? this.materialId,
      fromPlace: fromPlace ?? this.fromPlace,
      toPlace: toPlace ?? this.toPlace,
      qty: qty ?? this.qty,
      movedBy: movedBy ?? this.movedBy,
      movedAt: movedAt ?? this.movedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (fromPlace.present) {
      map['from_place'] = Variable<String>(fromPlace.value);
    }
    if (toPlace.present) {
      map['to_place'] = Variable<String>(toPlace.value);
    }
    if (qty.present) {
      map['qty'] = Variable<int>(qty.value);
    }
    if (movedBy.present) {
      map['moved_by'] = Variable<String>(movedBy.value);
    }
    if (movedAt.present) {
      map['moved_at'] = Variable<DateTime>(movedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StockTransfersCompanion(')
          ..write('id: $id, ')
          ..write('materialId: $materialId, ')
          ..write('fromPlace: $fromPlace, ')
          ..write('toPlace: $toPlace, ')
          ..write('qty: $qty, ')
          ..write('movedBy: $movedBy, ')
          ..write('movedAt: $movedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StockCountLinesTable extends StockCountLines
    with TableInfo<$StockCountLinesTable, StockCountLine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StockCountLinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _countIdMeta =
      const VerificationMeta('countId');
  @override
  late final GeneratedColumn<String> countId = GeneratedColumn<String>(
      'count_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _materialIdMeta =
      const VerificationMeta('materialId');
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
      'material_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _placeIdMeta =
      const VerificationMeta('placeId');
  @override
  late final GeneratedColumn<String> placeId = GeneratedColumn<String>(
      'place_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _placeNameMeta =
      const VerificationMeta('placeName');
  @override
  late final GeneratedColumn<String> placeName = GeneratedColumn<String>(
      'place_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _expectedMeta =
      const VerificationMeta('expected');
  @override
  late final GeneratedColumn<int> expected = GeneratedColumn<int>(
      'expected', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _countedMeta =
      const VerificationMeta('counted');
  @override
  late final GeneratedColumn<int> counted = GeneratedColumn<int>(
      'counted', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _countedByMeta =
      const VerificationMeta('countedBy');
  @override
  late final GeneratedColumn<String> countedBy = GeneratedColumn<String>(
      'counted_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _countedAtMeta =
      const VerificationMeta('countedAt');
  @override
  late final GeneratedColumn<DateTime> countedAt = GeneratedColumn<DateTime>(
      'counted_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        countId,
        materialId,
        placeId,
        placeName,
        expected,
        counted,
        countedBy,
        countedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stock_count_lines';
  @override
  VerificationContext validateIntegrity(Insertable<StockCountLine> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('count_id')) {
      context.handle(_countIdMeta,
          countId.isAcceptableOrUnknown(data['count_id']!, _countIdMeta));
    } else if (isInserting) {
      context.missing(_countIdMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
          _materialIdMeta,
          materialId.isAcceptableOrUnknown(
              data['material_id']!, _materialIdMeta));
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('place_id')) {
      context.handle(_placeIdMeta,
          placeId.isAcceptableOrUnknown(data['place_id']!, _placeIdMeta));
    } else if (isInserting) {
      context.missing(_placeIdMeta);
    }
    if (data.containsKey('place_name')) {
      context.handle(_placeNameMeta,
          placeName.isAcceptableOrUnknown(data['place_name']!, _placeNameMeta));
    } else if (isInserting) {
      context.missing(_placeNameMeta);
    }
    if (data.containsKey('expected')) {
      context.handle(_expectedMeta,
          expected.isAcceptableOrUnknown(data['expected']!, _expectedMeta));
    } else if (isInserting) {
      context.missing(_expectedMeta);
    }
    if (data.containsKey('counted')) {
      context.handle(_countedMeta,
          counted.isAcceptableOrUnknown(data['counted']!, _countedMeta));
    } else if (isInserting) {
      context.missing(_countedMeta);
    }
    if (data.containsKey('counted_by')) {
      context.handle(_countedByMeta,
          countedBy.isAcceptableOrUnknown(data['counted_by']!, _countedByMeta));
    }
    if (data.containsKey('counted_at')) {
      context.handle(_countedAtMeta,
          countedAt.isAcceptableOrUnknown(data['counted_at']!, _countedAtMeta));
    } else if (isInserting) {
      context.missing(_countedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {countId, materialId, placeId};
  @override
  StockCountLine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StockCountLine(
      countId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}count_id'])!,
      materialId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}material_id'])!,
      placeId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}place_id'])!,
      placeName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}place_name'])!,
      expected: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}expected'])!,
      counted: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}counted'])!,
      countedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}counted_by']),
      countedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}counted_at'])!,
    );
  }

  @override
  $StockCountLinesTable createAlias(String alias) {
    return $StockCountLinesTable(attachedDatabase, alias);
  }
}

class StockCountLine extends DataClass implements Insertable<StockCountLine> {
  final String countId;
  final String materialId;
  final String placeId;
  final String placeName;
  final int expected;
  final int counted;
  final String? countedBy;
  final DateTime countedAt;
  const StockCountLine(
      {required this.countId,
      required this.materialId,
      required this.placeId,
      required this.placeName,
      required this.expected,
      required this.counted,
      this.countedBy,
      required this.countedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['count_id'] = Variable<String>(countId);
    map['material_id'] = Variable<String>(materialId);
    map['place_id'] = Variable<String>(placeId);
    map['place_name'] = Variable<String>(placeName);
    map['expected'] = Variable<int>(expected);
    map['counted'] = Variable<int>(counted);
    if (!nullToAbsent || countedBy != null) {
      map['counted_by'] = Variable<String>(countedBy);
    }
    map['counted_at'] = Variable<DateTime>(countedAt);
    return map;
  }

  StockCountLinesCompanion toCompanion(bool nullToAbsent) {
    return StockCountLinesCompanion(
      countId: Value(countId),
      materialId: Value(materialId),
      placeId: Value(placeId),
      placeName: Value(placeName),
      expected: Value(expected),
      counted: Value(counted),
      countedBy: countedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(countedBy),
      countedAt: Value(countedAt),
    );
  }

  factory StockCountLine.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StockCountLine(
      countId: serializer.fromJson<String>(json['countId']),
      materialId: serializer.fromJson<String>(json['materialId']),
      placeId: serializer.fromJson<String>(json['placeId']),
      placeName: serializer.fromJson<String>(json['placeName']),
      expected: serializer.fromJson<int>(json['expected']),
      counted: serializer.fromJson<int>(json['counted']),
      countedBy: serializer.fromJson<String?>(json['countedBy']),
      countedAt: serializer.fromJson<DateTime>(json['countedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'countId': serializer.toJson<String>(countId),
      'materialId': serializer.toJson<String>(materialId),
      'placeId': serializer.toJson<String>(placeId),
      'placeName': serializer.toJson<String>(placeName),
      'expected': serializer.toJson<int>(expected),
      'counted': serializer.toJson<int>(counted),
      'countedBy': serializer.toJson<String?>(countedBy),
      'countedAt': serializer.toJson<DateTime>(countedAt),
    };
  }

  StockCountLine copyWith(
          {String? countId,
          String? materialId,
          String? placeId,
          String? placeName,
          int? expected,
          int? counted,
          Value<String?> countedBy = const Value.absent(),
          DateTime? countedAt}) =>
      StockCountLine(
        countId: countId ?? this.countId,
        materialId: materialId ?? this.materialId,
        placeId: placeId ?? this.placeId,
        placeName: placeName ?? this.placeName,
        expected: expected ?? this.expected,
        counted: counted ?? this.counted,
        countedBy: countedBy.present ? countedBy.value : this.countedBy,
        countedAt: countedAt ?? this.countedAt,
      );
  StockCountLine copyWithCompanion(StockCountLinesCompanion data) {
    return StockCountLine(
      countId: data.countId.present ? data.countId.value : this.countId,
      materialId:
          data.materialId.present ? data.materialId.value : this.materialId,
      placeId: data.placeId.present ? data.placeId.value : this.placeId,
      placeName: data.placeName.present ? data.placeName.value : this.placeName,
      expected: data.expected.present ? data.expected.value : this.expected,
      counted: data.counted.present ? data.counted.value : this.counted,
      countedBy: data.countedBy.present ? data.countedBy.value : this.countedBy,
      countedAt: data.countedAt.present ? data.countedAt.value : this.countedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StockCountLine(')
          ..write('countId: $countId, ')
          ..write('materialId: $materialId, ')
          ..write('placeId: $placeId, ')
          ..write('placeName: $placeName, ')
          ..write('expected: $expected, ')
          ..write('counted: $counted, ')
          ..write('countedBy: $countedBy, ')
          ..write('countedAt: $countedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(countId, materialId, placeId, placeName,
      expected, counted, countedBy, countedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StockCountLine &&
          other.countId == this.countId &&
          other.materialId == this.materialId &&
          other.placeId == this.placeId &&
          other.placeName == this.placeName &&
          other.expected == this.expected &&
          other.counted == this.counted &&
          other.countedBy == this.countedBy &&
          other.countedAt == this.countedAt);
}

class StockCountLinesCompanion extends UpdateCompanion<StockCountLine> {
  final Value<String> countId;
  final Value<String> materialId;
  final Value<String> placeId;
  final Value<String> placeName;
  final Value<int> expected;
  final Value<int> counted;
  final Value<String?> countedBy;
  final Value<DateTime> countedAt;
  final Value<int> rowid;
  const StockCountLinesCompanion({
    this.countId = const Value.absent(),
    this.materialId = const Value.absent(),
    this.placeId = const Value.absent(),
    this.placeName = const Value.absent(),
    this.expected = const Value.absent(),
    this.counted = const Value.absent(),
    this.countedBy = const Value.absent(),
    this.countedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StockCountLinesCompanion.insert({
    required String countId,
    required String materialId,
    required String placeId,
    required String placeName,
    required int expected,
    required int counted,
    this.countedBy = const Value.absent(),
    required DateTime countedAt,
    this.rowid = const Value.absent(),
  })  : countId = Value(countId),
        materialId = Value(materialId),
        placeId = Value(placeId),
        placeName = Value(placeName),
        expected = Value(expected),
        counted = Value(counted),
        countedAt = Value(countedAt);
  static Insertable<StockCountLine> custom({
    Expression<String>? countId,
    Expression<String>? materialId,
    Expression<String>? placeId,
    Expression<String>? placeName,
    Expression<int>? expected,
    Expression<int>? counted,
    Expression<String>? countedBy,
    Expression<DateTime>? countedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (countId != null) 'count_id': countId,
      if (materialId != null) 'material_id': materialId,
      if (placeId != null) 'place_id': placeId,
      if (placeName != null) 'place_name': placeName,
      if (expected != null) 'expected': expected,
      if (counted != null) 'counted': counted,
      if (countedBy != null) 'counted_by': countedBy,
      if (countedAt != null) 'counted_at': countedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StockCountLinesCompanion copyWith(
      {Value<String>? countId,
      Value<String>? materialId,
      Value<String>? placeId,
      Value<String>? placeName,
      Value<int>? expected,
      Value<int>? counted,
      Value<String?>? countedBy,
      Value<DateTime>? countedAt,
      Value<int>? rowid}) {
    return StockCountLinesCompanion(
      countId: countId ?? this.countId,
      materialId: materialId ?? this.materialId,
      placeId: placeId ?? this.placeId,
      placeName: placeName ?? this.placeName,
      expected: expected ?? this.expected,
      counted: counted ?? this.counted,
      countedBy: countedBy ?? this.countedBy,
      countedAt: countedAt ?? this.countedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (countId.present) {
      map['count_id'] = Variable<String>(countId.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (placeId.present) {
      map['place_id'] = Variable<String>(placeId.value);
    }
    if (placeName.present) {
      map['place_name'] = Variable<String>(placeName.value);
    }
    if (expected.present) {
      map['expected'] = Variable<int>(expected.value);
    }
    if (counted.present) {
      map['counted'] = Variable<int>(counted.value);
    }
    if (countedBy.present) {
      map['counted_by'] = Variable<String>(countedBy.value);
    }
    if (countedAt.present) {
      map['counted_at'] = Variable<DateTime>(countedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StockCountLinesCompanion(')
          ..write('countId: $countId, ')
          ..write('materialId: $materialId, ')
          ..write('placeId: $placeId, ')
          ..write('placeName: $placeName, ')
          ..write('expected: $expected, ')
          ..write('counted: $counted, ')
          ..write('countedBy: $countedBy, ')
          ..write('countedAt: $countedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BreakageEntriesTable extends BreakageEntries
    with TableInfo<$BreakageEntriesTable, BreakageEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BreakageEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _materialIdMeta =
      const VerificationMeta('materialId');
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
      'material_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _materialNameMeta =
      const VerificationMeta('materialName');
  @override
  late final GeneratedColumn<String> materialName = GeneratedColumn<String>(
      'material_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _packingMeta =
      const VerificationMeta('packing');
  @override
  late final GeneratedColumn<String> packing = GeneratedColumn<String>(
      'packing', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _quantityMeta =
      const VerificationMeta('quantity');
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
      'quantity', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _recordedByMeta =
      const VerificationMeta('recordedBy');
  @override
  late final GeneratedColumn<String> recordedBy = GeneratedColumn<String>(
      'recorded_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _brokenAtMeta =
      const VerificationMeta('brokenAt');
  @override
  late final GeneratedColumn<DateTime> brokenAt = GeneratedColumn<DateTime>(
      'broken_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        materialId,
        materialName,
        packing,
        quantity,
        note,
        recordedBy,
        brokenAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'breakage_entries';
  @override
  VerificationContext validateIntegrity(Insertable<BreakageEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
          _materialIdMeta,
          materialId.isAcceptableOrUnknown(
              data['material_id']!, _materialIdMeta));
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('material_name')) {
      context.handle(
          _materialNameMeta,
          materialName.isAcceptableOrUnknown(
              data['material_name']!, _materialNameMeta));
    } else if (isInserting) {
      context.missing(_materialNameMeta);
    }
    if (data.containsKey('packing')) {
      context.handle(_packingMeta,
          packing.isAcceptableOrUnknown(data['packing']!, _packingMeta));
    }
    if (data.containsKey('quantity')) {
      context.handle(_quantityMeta,
          quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta));
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('recorded_by')) {
      context.handle(
          _recordedByMeta,
          recordedBy.isAcceptableOrUnknown(
              data['recorded_by']!, _recordedByMeta));
    }
    if (data.containsKey('broken_at')) {
      context.handle(_brokenAtMeta,
          brokenAt.isAcceptableOrUnknown(data['broken_at']!, _brokenAtMeta));
    } else if (isInserting) {
      context.missing(_brokenAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BreakageEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BreakageEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      materialId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}material_id'])!,
      materialName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}material_name'])!,
      packing: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}packing'])!,
      quantity: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quantity'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      recordedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recorded_by']),
      brokenAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}broken_at'])!,
    );
  }

  @override
  $BreakageEntriesTable createAlias(String alias) {
    return $BreakageEntriesTable(attachedDatabase, alias);
  }
}

class BreakageEntry extends DataClass implements Insertable<BreakageEntry> {
  final String id;
  final String materialId;
  final String materialName;
  final String packing;
  final int quantity;
  final String? note;
  final String? recordedBy;
  final DateTime brokenAt;
  const BreakageEntry(
      {required this.id,
      required this.materialId,
      required this.materialName,
      required this.packing,
      required this.quantity,
      this.note,
      this.recordedBy,
      required this.brokenAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['material_id'] = Variable<String>(materialId);
    map['material_name'] = Variable<String>(materialName);
    map['packing'] = Variable<String>(packing);
    map['quantity'] = Variable<int>(quantity);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || recordedBy != null) {
      map['recorded_by'] = Variable<String>(recordedBy);
    }
    map['broken_at'] = Variable<DateTime>(brokenAt);
    return map;
  }

  BreakageEntriesCompanion toCompanion(bool nullToAbsent) {
    return BreakageEntriesCompanion(
      id: Value(id),
      materialId: Value(materialId),
      materialName: Value(materialName),
      packing: Value(packing),
      quantity: Value(quantity),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      recordedBy: recordedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(recordedBy),
      brokenAt: Value(brokenAt),
    );
  }

  factory BreakageEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BreakageEntry(
      id: serializer.fromJson<String>(json['id']),
      materialId: serializer.fromJson<String>(json['materialId']),
      materialName: serializer.fromJson<String>(json['materialName']),
      packing: serializer.fromJson<String>(json['packing']),
      quantity: serializer.fromJson<int>(json['quantity']),
      note: serializer.fromJson<String?>(json['note']),
      recordedBy: serializer.fromJson<String?>(json['recordedBy']),
      brokenAt: serializer.fromJson<DateTime>(json['brokenAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'materialId': serializer.toJson<String>(materialId),
      'materialName': serializer.toJson<String>(materialName),
      'packing': serializer.toJson<String>(packing),
      'quantity': serializer.toJson<int>(quantity),
      'note': serializer.toJson<String?>(note),
      'recordedBy': serializer.toJson<String?>(recordedBy),
      'brokenAt': serializer.toJson<DateTime>(brokenAt),
    };
  }

  BreakageEntry copyWith(
          {String? id,
          String? materialId,
          String? materialName,
          String? packing,
          int? quantity,
          Value<String?> note = const Value.absent(),
          Value<String?> recordedBy = const Value.absent(),
          DateTime? brokenAt}) =>
      BreakageEntry(
        id: id ?? this.id,
        materialId: materialId ?? this.materialId,
        materialName: materialName ?? this.materialName,
        packing: packing ?? this.packing,
        quantity: quantity ?? this.quantity,
        note: note.present ? note.value : this.note,
        recordedBy: recordedBy.present ? recordedBy.value : this.recordedBy,
        brokenAt: brokenAt ?? this.brokenAt,
      );
  BreakageEntry copyWithCompanion(BreakageEntriesCompanion data) {
    return BreakageEntry(
      id: data.id.present ? data.id.value : this.id,
      materialId:
          data.materialId.present ? data.materialId.value : this.materialId,
      materialName: data.materialName.present
          ? data.materialName.value
          : this.materialName,
      packing: data.packing.present ? data.packing.value : this.packing,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      note: data.note.present ? data.note.value : this.note,
      recordedBy:
          data.recordedBy.present ? data.recordedBy.value : this.recordedBy,
      brokenAt: data.brokenAt.present ? data.brokenAt.value : this.brokenAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BreakageEntry(')
          ..write('id: $id, ')
          ..write('materialId: $materialId, ')
          ..write('materialName: $materialName, ')
          ..write('packing: $packing, ')
          ..write('quantity: $quantity, ')
          ..write('note: $note, ')
          ..write('recordedBy: $recordedBy, ')
          ..write('brokenAt: $brokenAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, materialId, materialName, packing,
      quantity, note, recordedBy, brokenAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BreakageEntry &&
          other.id == this.id &&
          other.materialId == this.materialId &&
          other.materialName == this.materialName &&
          other.packing == this.packing &&
          other.quantity == this.quantity &&
          other.note == this.note &&
          other.recordedBy == this.recordedBy &&
          other.brokenAt == this.brokenAt);
}

class BreakageEntriesCompanion extends UpdateCompanion<BreakageEntry> {
  final Value<String> id;
  final Value<String> materialId;
  final Value<String> materialName;
  final Value<String> packing;
  final Value<int> quantity;
  final Value<String?> note;
  final Value<String?> recordedBy;
  final Value<DateTime> brokenAt;
  final Value<int> rowid;
  const BreakageEntriesCompanion({
    this.id = const Value.absent(),
    this.materialId = const Value.absent(),
    this.materialName = const Value.absent(),
    this.packing = const Value.absent(),
    this.quantity = const Value.absent(),
    this.note = const Value.absent(),
    this.recordedBy = const Value.absent(),
    this.brokenAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BreakageEntriesCompanion.insert({
    required String id,
    required String materialId,
    required String materialName,
    this.packing = const Value.absent(),
    required int quantity,
    this.note = const Value.absent(),
    this.recordedBy = const Value.absent(),
    required DateTime brokenAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        materialId = Value(materialId),
        materialName = Value(materialName),
        quantity = Value(quantity),
        brokenAt = Value(brokenAt);
  static Insertable<BreakageEntry> custom({
    Expression<String>? id,
    Expression<String>? materialId,
    Expression<String>? materialName,
    Expression<String>? packing,
    Expression<int>? quantity,
    Expression<String>? note,
    Expression<String>? recordedBy,
    Expression<DateTime>? brokenAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (materialId != null) 'material_id': materialId,
      if (materialName != null) 'material_name': materialName,
      if (packing != null) 'packing': packing,
      if (quantity != null) 'quantity': quantity,
      if (note != null) 'note': note,
      if (recordedBy != null) 'recorded_by': recordedBy,
      if (brokenAt != null) 'broken_at': brokenAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BreakageEntriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? materialId,
      Value<String>? materialName,
      Value<String>? packing,
      Value<int>? quantity,
      Value<String?>? note,
      Value<String?>? recordedBy,
      Value<DateTime>? brokenAt,
      Value<int>? rowid}) {
    return BreakageEntriesCompanion(
      id: id ?? this.id,
      materialId: materialId ?? this.materialId,
      materialName: materialName ?? this.materialName,
      packing: packing ?? this.packing,
      quantity: quantity ?? this.quantity,
      note: note ?? this.note,
      recordedBy: recordedBy ?? this.recordedBy,
      brokenAt: brokenAt ?? this.brokenAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (materialName.present) {
      map['material_name'] = Variable<String>(materialName.value);
    }
    if (packing.present) {
      map['packing'] = Variable<String>(packing.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (recordedBy.present) {
      map['recorded_by'] = Variable<String>(recordedBy.value);
    }
    if (brokenAt.present) {
      map['broken_at'] = Variable<DateTime>(brokenAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BreakageEntriesCompanion(')
          ..write('id: $id, ')
          ..write('materialId: $materialId, ')
          ..write('materialName: $materialName, ')
          ..write('packing: $packing, ')
          ..write('quantity: $quantity, ')
          ..write('note: $note, ')
          ..write('recordedBy: $recordedBy, ')
          ..write('brokenAt: $brokenAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MoneyPaymentsTable extends MoneyPayments
    with TableInfo<$MoneyPaymentsTable, MoneyPayment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MoneyPaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
      'kind', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _supplierIdMeta =
      const VerificationMeta('supplierId');
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
      'supplier_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _paidToMeta = const VerificationMeta('paidTo');
  @override
  late final GeneratedColumn<String> paidTo = GeneratedColumn<String>(
      'paid_to', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _payModeMeta =
      const VerificationMeta('payMode');
  @override
  late final GeneratedColumn<String> payMode = GeneratedColumn<String>(
      'pay_mode', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _paidOnMeta = const VerificationMeta('paidOn');
  @override
  late final GeneratedColumn<DateTime> paidOn = GeneratedColumn<DateTime>(
      'paid_on', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _recordedByMeta =
      const VerificationMeta('recordedBy');
  @override
  late final GeneratedColumn<String> recordedBy = GeneratedColumn<String>(
      'recorded_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        kind,
        supplierId,
        paidTo,
        amount,
        payMode,
        note,
        paidOn,
        recordedBy,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'money_payments';
  @override
  VerificationContext validateIntegrity(Insertable<MoneyPayment> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
          _kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
          _supplierIdMeta,
          supplierId.isAcceptableOrUnknown(
              data['supplier_id']!, _supplierIdMeta));
    }
    if (data.containsKey('paid_to')) {
      context.handle(_paidToMeta,
          paidTo.isAcceptableOrUnknown(data['paid_to']!, _paidToMeta));
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('pay_mode')) {
      context.handle(_payModeMeta,
          payMode.isAcceptableOrUnknown(data['pay_mode']!, _payModeMeta));
    } else if (isInserting) {
      context.missing(_payModeMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('paid_on')) {
      context.handle(_paidOnMeta,
          paidOn.isAcceptableOrUnknown(data['paid_on']!, _paidOnMeta));
    } else if (isInserting) {
      context.missing(_paidOnMeta);
    }
    if (data.containsKey('recorded_by')) {
      context.handle(
          _recordedByMeta,
          recordedBy.isAcceptableOrUnknown(
              data['recorded_by']!, _recordedByMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MoneyPayment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MoneyPayment(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      kind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      supplierId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}supplier_id']),
      paidTo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}paid_to'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      payMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pay_mode'])!,
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      paidOn: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}paid_on'])!,
      recordedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recorded_by']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $MoneyPaymentsTable createAlias(String alias) {
    return $MoneyPaymentsTable(attachedDatabase, alias);
  }
}

class MoneyPayment extends DataClass implements Insertable<MoneyPayment> {
  final String id;

  /// 'Expense', 'Wages', 'Supplier' or 'Other'.
  final String kind;
  final String? supplierId;

  /// Who was paid (the supplier's name for supplier payments).
  final String paidTo;
  final double amount;

  /// 'Cash', 'UPI' or 'Bank'. Only Cash leaves the drawer.
  final String payMode;
  final String? note;

  /// The business day (local midnight).
  final DateTime paidOn;
  final String? recordedBy;
  final DateTime createdAt;
  const MoneyPayment(
      {required this.id,
      required this.kind,
      this.supplierId,
      required this.paidTo,
      required this.amount,
      required this.payMode,
      this.note,
      required this.paidOn,
      this.recordedBy,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || supplierId != null) {
      map['supplier_id'] = Variable<String>(supplierId);
    }
    map['paid_to'] = Variable<String>(paidTo);
    map['amount'] = Variable<double>(amount);
    map['pay_mode'] = Variable<String>(payMode);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['paid_on'] = Variable<DateTime>(paidOn);
    if (!nullToAbsent || recordedBy != null) {
      map['recorded_by'] = Variable<String>(recordedBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MoneyPaymentsCompanion toCompanion(bool nullToAbsent) {
    return MoneyPaymentsCompanion(
      id: Value(id),
      kind: Value(kind),
      supplierId: supplierId == null && nullToAbsent
          ? const Value.absent()
          : Value(supplierId),
      paidTo: Value(paidTo),
      amount: Value(amount),
      payMode: Value(payMode),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      paidOn: Value(paidOn),
      recordedBy: recordedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(recordedBy),
      createdAt: Value(createdAt),
    );
  }

  factory MoneyPayment.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MoneyPayment(
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      supplierId: serializer.fromJson<String?>(json['supplierId']),
      paidTo: serializer.fromJson<String>(json['paidTo']),
      amount: serializer.fromJson<double>(json['amount']),
      payMode: serializer.fromJson<String>(json['payMode']),
      note: serializer.fromJson<String?>(json['note']),
      paidOn: serializer.fromJson<DateTime>(json['paidOn']),
      recordedBy: serializer.fromJson<String?>(json['recordedBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'supplierId': serializer.toJson<String?>(supplierId),
      'paidTo': serializer.toJson<String>(paidTo),
      'amount': serializer.toJson<double>(amount),
      'payMode': serializer.toJson<String>(payMode),
      'note': serializer.toJson<String?>(note),
      'paidOn': serializer.toJson<DateTime>(paidOn),
      'recordedBy': serializer.toJson<String?>(recordedBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  MoneyPayment copyWith(
          {String? id,
          String? kind,
          Value<String?> supplierId = const Value.absent(),
          String? paidTo,
          double? amount,
          String? payMode,
          Value<String?> note = const Value.absent(),
          DateTime? paidOn,
          Value<String?> recordedBy = const Value.absent(),
          DateTime? createdAt}) =>
      MoneyPayment(
        id: id ?? this.id,
        kind: kind ?? this.kind,
        supplierId: supplierId.present ? supplierId.value : this.supplierId,
        paidTo: paidTo ?? this.paidTo,
        amount: amount ?? this.amount,
        payMode: payMode ?? this.payMode,
        note: note.present ? note.value : this.note,
        paidOn: paidOn ?? this.paidOn,
        recordedBy: recordedBy.present ? recordedBy.value : this.recordedBy,
        createdAt: createdAt ?? this.createdAt,
      );
  MoneyPayment copyWithCompanion(MoneyPaymentsCompanion data) {
    return MoneyPayment(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      supplierId:
          data.supplierId.present ? data.supplierId.value : this.supplierId,
      paidTo: data.paidTo.present ? data.paidTo.value : this.paidTo,
      amount: data.amount.present ? data.amount.value : this.amount,
      payMode: data.payMode.present ? data.payMode.value : this.payMode,
      note: data.note.present ? data.note.value : this.note,
      paidOn: data.paidOn.present ? data.paidOn.value : this.paidOn,
      recordedBy:
          data.recordedBy.present ? data.recordedBy.value : this.recordedBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MoneyPayment(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('supplierId: $supplierId, ')
          ..write('paidTo: $paidTo, ')
          ..write('amount: $amount, ')
          ..write('payMode: $payMode, ')
          ..write('note: $note, ')
          ..write('paidOn: $paidOn, ')
          ..write('recordedBy: $recordedBy, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, kind, supplierId, paidTo, amount, payMode,
      note, paidOn, recordedBy, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MoneyPayment &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.supplierId == this.supplierId &&
          other.paidTo == this.paidTo &&
          other.amount == this.amount &&
          other.payMode == this.payMode &&
          other.note == this.note &&
          other.paidOn == this.paidOn &&
          other.recordedBy == this.recordedBy &&
          other.createdAt == this.createdAt);
}

class MoneyPaymentsCompanion extends UpdateCompanion<MoneyPayment> {
  final Value<String> id;
  final Value<String> kind;
  final Value<String?> supplierId;
  final Value<String> paidTo;
  final Value<double> amount;
  final Value<String> payMode;
  final Value<String?> note;
  final Value<DateTime> paidOn;
  final Value<String?> recordedBy;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const MoneyPaymentsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.paidTo = const Value.absent(),
    this.amount = const Value.absent(),
    this.payMode = const Value.absent(),
    this.note = const Value.absent(),
    this.paidOn = const Value.absent(),
    this.recordedBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MoneyPaymentsCompanion.insert({
    required String id,
    required String kind,
    this.supplierId = const Value.absent(),
    this.paidTo = const Value.absent(),
    required double amount,
    required String payMode,
    this.note = const Value.absent(),
    required DateTime paidOn,
    this.recordedBy = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        kind = Value(kind),
        amount = Value(amount),
        payMode = Value(payMode),
        paidOn = Value(paidOn),
        createdAt = Value(createdAt);
  static Insertable<MoneyPayment> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? supplierId,
    Expression<String>? paidTo,
    Expression<double>? amount,
    Expression<String>? payMode,
    Expression<String>? note,
    Expression<DateTime>? paidOn,
    Expression<String>? recordedBy,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (supplierId != null) 'supplier_id': supplierId,
      if (paidTo != null) 'paid_to': paidTo,
      if (amount != null) 'amount': amount,
      if (payMode != null) 'pay_mode': payMode,
      if (note != null) 'note': note,
      if (paidOn != null) 'paid_on': paidOn,
      if (recordedBy != null) 'recorded_by': recordedBy,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MoneyPaymentsCompanion copyWith(
      {Value<String>? id,
      Value<String>? kind,
      Value<String?>? supplierId,
      Value<String>? paidTo,
      Value<double>? amount,
      Value<String>? payMode,
      Value<String?>? note,
      Value<DateTime>? paidOn,
      Value<String?>? recordedBy,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return MoneyPaymentsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      supplierId: supplierId ?? this.supplierId,
      paidTo: paidTo ?? this.paidTo,
      amount: amount ?? this.amount,
      payMode: payMode ?? this.payMode,
      note: note ?? this.note,
      paidOn: paidOn ?? this.paidOn,
      recordedBy: recordedBy ?? this.recordedBy,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (paidTo.present) {
      map['paid_to'] = Variable<String>(paidTo.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (payMode.present) {
      map['pay_mode'] = Variable<String>(payMode.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (paidOn.present) {
      map['paid_on'] = Variable<DateTime>(paidOn.value);
    }
    if (recordedBy.present) {
      map['recorded_by'] = Variable<String>(recordedBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MoneyPaymentsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('supplierId: $supplierId, ')
          ..write('paidTo: $paidTo, ')
          ..write('amount: $amount, ')
          ..write('payMode: $payMode, ')
          ..write('note: $note, ')
          ..write('paidOn: $paidOn, ')
          ..write('recordedBy: $recordedBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CashDaysTable extends CashDays with TableInfo<$CashDaysTable, CashDay> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CashDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
      'day', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _openingCashMeta =
      const VerificationMeta('openingCash');
  @override
  late final GeneratedColumn<double> openingCash = GeneratedColumn<double>(
      'opening_cash', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _countedCashMeta =
      const VerificationMeta('countedCash');
  @override
  late final GeneratedColumn<double> countedCash = GeneratedColumn<double>(
      'counted_cash', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _openingNotesMeta =
      const VerificationMeta('openingNotes');
  @override
  late final GeneratedColumn<String> openingNotes = GeneratedColumn<String>(
      'opening_notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _countedNotesMeta =
      const VerificationMeta('countedNotes');
  @override
  late final GeneratedColumn<String> countedNotes = GeneratedColumn<String>(
      'counted_notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
      'note', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _closedByMeta =
      const VerificationMeta('closedBy');
  @override
  late final GeneratedColumn<String> closedBy = GeneratedColumn<String>(
      'closed_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _closedAtMeta =
      const VerificationMeta('closedAt');
  @override
  late final GeneratedColumn<DateTime> closedAt = GeneratedColumn<DateTime>(
      'closed_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        day,
        openingCash,
        countedCash,
        openingNotes,
        countedNotes,
        note,
        closedBy,
        closedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cash_days';
  @override
  VerificationContext validateIntegrity(Insertable<CashDay> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day')) {
      context.handle(
          _dayMeta, day.isAcceptableOrUnknown(data['day']!, _dayMeta));
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('opening_cash')) {
      context.handle(
          _openingCashMeta,
          openingCash.isAcceptableOrUnknown(
              data['opening_cash']!, _openingCashMeta));
    }
    if (data.containsKey('counted_cash')) {
      context.handle(
          _countedCashMeta,
          countedCash.isAcceptableOrUnknown(
              data['counted_cash']!, _countedCashMeta));
    }
    if (data.containsKey('opening_notes')) {
      context.handle(
          _openingNotesMeta,
          openingNotes.isAcceptableOrUnknown(
              data['opening_notes']!, _openingNotesMeta));
    }
    if (data.containsKey('counted_notes')) {
      context.handle(
          _countedNotesMeta,
          countedNotes.isAcceptableOrUnknown(
              data['counted_notes']!, _countedNotesMeta));
    }
    if (data.containsKey('note')) {
      context.handle(
          _noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('closed_by')) {
      context.handle(_closedByMeta,
          closedBy.isAcceptableOrUnknown(data['closed_by']!, _closedByMeta));
    }
    if (data.containsKey('closed_at')) {
      context.handle(_closedAtMeta,
          closedAt.isAcceptableOrUnknown(data['closed_at']!, _closedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {day};
  @override
  CashDay map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CashDay(
      day: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}day'])!,
      openingCash: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}opening_cash']),
      countedCash: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}counted_cash']),
      openingNotes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}opening_notes']),
      countedNotes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}counted_notes']),
      note: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note']),
      closedBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}closed_by']),
      closedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}closed_at']),
    );
  }

  @override
  $CashDaysTable createAlias(String alias) {
    return $CashDaysTable(attachedDatabase, alias);
  }
}

class CashDay extends DataClass implements Insertable<CashDay> {
  /// yyyy-MM-dd.
  final String day;
  final double? openingCash;
  final double? countedCash;

  /// How many of each note or coin, as JSON ({"500": 10}), when they were
  /// counted that way.
  final String? openingNotes;
  final String? countedNotes;
  final String? note;
  final String? closedBy;
  final DateTime? closedAt;
  const CashDay(
      {required this.day,
      this.openingCash,
      this.countedCash,
      this.openingNotes,
      this.countedNotes,
      this.note,
      this.closedBy,
      this.closedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day'] = Variable<String>(day);
    if (!nullToAbsent || openingCash != null) {
      map['opening_cash'] = Variable<double>(openingCash);
    }
    if (!nullToAbsent || countedCash != null) {
      map['counted_cash'] = Variable<double>(countedCash);
    }
    if (!nullToAbsent || openingNotes != null) {
      map['opening_notes'] = Variable<String>(openingNotes);
    }
    if (!nullToAbsent || countedNotes != null) {
      map['counted_notes'] = Variable<String>(countedNotes);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || closedBy != null) {
      map['closed_by'] = Variable<String>(closedBy);
    }
    if (!nullToAbsent || closedAt != null) {
      map['closed_at'] = Variable<DateTime>(closedAt);
    }
    return map;
  }

  CashDaysCompanion toCompanion(bool nullToAbsent) {
    return CashDaysCompanion(
      day: Value(day),
      openingCash: openingCash == null && nullToAbsent
          ? const Value.absent()
          : Value(openingCash),
      countedCash: countedCash == null && nullToAbsent
          ? const Value.absent()
          : Value(countedCash),
      openingNotes: openingNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(openingNotes),
      countedNotes: countedNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(countedNotes),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      closedBy: closedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(closedBy),
      closedAt: closedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(closedAt),
    );
  }

  factory CashDay.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CashDay(
      day: serializer.fromJson<String>(json['day']),
      openingCash: serializer.fromJson<double?>(json['openingCash']),
      countedCash: serializer.fromJson<double?>(json['countedCash']),
      openingNotes: serializer.fromJson<String?>(json['openingNotes']),
      countedNotes: serializer.fromJson<String?>(json['countedNotes']),
      note: serializer.fromJson<String?>(json['note']),
      closedBy: serializer.fromJson<String?>(json['closedBy']),
      closedAt: serializer.fromJson<DateTime?>(json['closedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'day': serializer.toJson<String>(day),
      'openingCash': serializer.toJson<double?>(openingCash),
      'countedCash': serializer.toJson<double?>(countedCash),
      'openingNotes': serializer.toJson<String?>(openingNotes),
      'countedNotes': serializer.toJson<String?>(countedNotes),
      'note': serializer.toJson<String?>(note),
      'closedBy': serializer.toJson<String?>(closedBy),
      'closedAt': serializer.toJson<DateTime?>(closedAt),
    };
  }

  CashDay copyWith(
          {String? day,
          Value<double?> openingCash = const Value.absent(),
          Value<double?> countedCash = const Value.absent(),
          Value<String?> openingNotes = const Value.absent(),
          Value<String?> countedNotes = const Value.absent(),
          Value<String?> note = const Value.absent(),
          Value<String?> closedBy = const Value.absent(),
          Value<DateTime?> closedAt = const Value.absent()}) =>
      CashDay(
        day: day ?? this.day,
        openingCash: openingCash.present ? openingCash.value : this.openingCash,
        countedCash: countedCash.present ? countedCash.value : this.countedCash,
        openingNotes:
            openingNotes.present ? openingNotes.value : this.openingNotes,
        countedNotes:
            countedNotes.present ? countedNotes.value : this.countedNotes,
        note: note.present ? note.value : this.note,
        closedBy: closedBy.present ? closedBy.value : this.closedBy,
        closedAt: closedAt.present ? closedAt.value : this.closedAt,
      );
  CashDay copyWithCompanion(CashDaysCompanion data) {
    return CashDay(
      day: data.day.present ? data.day.value : this.day,
      openingCash:
          data.openingCash.present ? data.openingCash.value : this.openingCash,
      countedCash:
          data.countedCash.present ? data.countedCash.value : this.countedCash,
      openingNotes: data.openingNotes.present
          ? data.openingNotes.value
          : this.openingNotes,
      countedNotes: data.countedNotes.present
          ? data.countedNotes.value
          : this.countedNotes,
      note: data.note.present ? data.note.value : this.note,
      closedBy: data.closedBy.present ? data.closedBy.value : this.closedBy,
      closedAt: data.closedAt.present ? data.closedAt.value : this.closedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CashDay(')
          ..write('day: $day, ')
          ..write('openingCash: $openingCash, ')
          ..write('countedCash: $countedCash, ')
          ..write('openingNotes: $openingNotes, ')
          ..write('countedNotes: $countedNotes, ')
          ..write('note: $note, ')
          ..write('closedBy: $closedBy, ')
          ..write('closedAt: $closedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(day, openingCash, countedCash, openingNotes,
      countedNotes, note, closedBy, closedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CashDay &&
          other.day == this.day &&
          other.openingCash == this.openingCash &&
          other.countedCash == this.countedCash &&
          other.openingNotes == this.openingNotes &&
          other.countedNotes == this.countedNotes &&
          other.note == this.note &&
          other.closedBy == this.closedBy &&
          other.closedAt == this.closedAt);
}

class CashDaysCompanion extends UpdateCompanion<CashDay> {
  final Value<String> day;
  final Value<double?> openingCash;
  final Value<double?> countedCash;
  final Value<String?> openingNotes;
  final Value<String?> countedNotes;
  final Value<String?> note;
  final Value<String?> closedBy;
  final Value<DateTime?> closedAt;
  final Value<int> rowid;
  const CashDaysCompanion({
    this.day = const Value.absent(),
    this.openingCash = const Value.absent(),
    this.countedCash = const Value.absent(),
    this.openingNotes = const Value.absent(),
    this.countedNotes = const Value.absent(),
    this.note = const Value.absent(),
    this.closedBy = const Value.absent(),
    this.closedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CashDaysCompanion.insert({
    required String day,
    this.openingCash = const Value.absent(),
    this.countedCash = const Value.absent(),
    this.openingNotes = const Value.absent(),
    this.countedNotes = const Value.absent(),
    this.note = const Value.absent(),
    this.closedBy = const Value.absent(),
    this.closedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : day = Value(day);
  static Insertable<CashDay> custom({
    Expression<String>? day,
    Expression<double>? openingCash,
    Expression<double>? countedCash,
    Expression<String>? openingNotes,
    Expression<String>? countedNotes,
    Expression<String>? note,
    Expression<String>? closedBy,
    Expression<DateTime>? closedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (openingCash != null) 'opening_cash': openingCash,
      if (countedCash != null) 'counted_cash': countedCash,
      if (openingNotes != null) 'opening_notes': openingNotes,
      if (countedNotes != null) 'counted_notes': countedNotes,
      if (note != null) 'note': note,
      if (closedBy != null) 'closed_by': closedBy,
      if (closedAt != null) 'closed_at': closedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CashDaysCompanion copyWith(
      {Value<String>? day,
      Value<double?>? openingCash,
      Value<double?>? countedCash,
      Value<String?>? openingNotes,
      Value<String?>? countedNotes,
      Value<String?>? note,
      Value<String?>? closedBy,
      Value<DateTime?>? closedAt,
      Value<int>? rowid}) {
    return CashDaysCompanion(
      day: day ?? this.day,
      openingCash: openingCash ?? this.openingCash,
      countedCash: countedCash ?? this.countedCash,
      openingNotes: openingNotes ?? this.openingNotes,
      countedNotes: countedNotes ?? this.countedNotes,
      note: note ?? this.note,
      closedBy: closedBy ?? this.closedBy,
      closedAt: closedAt ?? this.closedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (openingCash.present) {
      map['opening_cash'] = Variable<double>(openingCash.value);
    }
    if (countedCash.present) {
      map['counted_cash'] = Variable<double>(countedCash.value);
    }
    if (openingNotes.present) {
      map['opening_notes'] = Variable<String>(openingNotes.value);
    }
    if (countedNotes.present) {
      map['counted_notes'] = Variable<String>(countedNotes.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (closedBy.present) {
      map['closed_by'] = Variable<String>(closedBy.value);
    }
    if (closedAt.present) {
      map['closed_at'] = Variable<DateTime>(closedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CashDaysCompanion(')
          ..write('day: $day, ')
          ..write('openingCash: $openingCash, ')
          ..write('countedCash: $countedCash, ')
          ..write('openingNotes: $openingNotes, ')
          ..write('countedNotes: $countedNotes, ')
          ..write('note: $note, ')
          ..write('closedBy: $closedBy, ')
          ..write('closedAt: $closedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CachedMaterialsTable cachedMaterials =
      $CachedMaterialsTable(this);
  late final $CachedSuppliersTable cachedSuppliers =
      $CachedSuppliersTable(this);
  late final $CachedManufacturersTable cachedManufacturers =
      $CachedManufacturersTable(this);
  late final $CachedCategoriesTable cachedCategories =
      $CachedCategoriesTable(this);
  late final $CachedPackingsTable cachedPackings = $CachedPackingsTable(this);
  late final $SyncQueueItemsTable syncQueueItems = $SyncQueueItemsTable(this);
  late final $CachedInventoryStocksTable cachedInventoryStocks =
      $CachedInventoryStocksTable(this);
  late final $CachedSalesBillsTable cachedSalesBills =
      $CachedSalesBillsTable(this);
  late final $CachedPurchaseBillsTable cachedPurchaseBills =
      $CachedPurchaseBillsTable(this);
  late final $CachedPurchaseLineItemsTable cachedPurchaseLineItems =
      $CachedPurchaseLineItemsTable(this);
  late final $CachedSaleLineItemsTable cachedSaleLineItems =
      $CachedSaleLineItemsTable(this);
  late final $CachedLicenseHoldersTable cachedLicenseHolders =
      $CachedLicenseHoldersTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $AppUsersTable appUsers = $AppUsersTable(this);
  late final $SalesReturnEntriesTable salesReturnEntries =
      $SalesReturnEntriesTable(this);
  late final $PurchaseReturnEntriesTable purchaseReturnEntries =
      $PurchaseReturnEntriesTable(this);
  late final $StockPlacesTable stockPlaces = $StockPlacesTable(this);
  late final $PlaceStocksTable placeStocks = $PlaceStocksTable(this);
  late final $StockTransfersTable stockTransfers = $StockTransfersTable(this);
  late final $StockCountLinesTable stockCountLines =
      $StockCountLinesTable(this);
  late final $BreakageEntriesTable breakageEntries =
      $BreakageEntriesTable(this);
  late final $MoneyPaymentsTable moneyPayments = $MoneyPaymentsTable(this);
  late final $CashDaysTable cashDays = $CashDaysTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        cachedMaterials,
        cachedSuppliers,
        cachedManufacturers,
        cachedCategories,
        cachedPackings,
        syncQueueItems,
        cachedInventoryStocks,
        cachedSalesBills,
        cachedPurchaseBills,
        cachedPurchaseLineItems,
        cachedSaleLineItems,
        cachedLicenseHolders,
        appSettings,
        appUsers,
        salesReturnEntries,
        purchaseReturnEntries,
        stockPlaces,
        placeStocks,
        stockTransfers,
        stockCountLines,
        breakageEntries,
        moneyPayments,
        cashDays
      ];
}

typedef $$CachedMaterialsTableCreateCompanionBuilder = CachedMaterialsCompanion
    Function({
  required String id,
  required String barcode,
  required String name,
  Value<String> manufacturer,
  required String category,
  required String packing,
  required double saleRate,
  required double taxPercent,
  Value<int> stockQty,
  Value<String> scmCode,
  Value<String> liquorType,
  Value<String> counterBrandName,
  Value<String> counterBrandId,
  Value<double> wholesaleRate,
  Value<double> discountPercent,
  Value<String> defaultSupplierId,
  Value<bool> isActive,
  Value<String> syncStatus,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});
typedef $$CachedMaterialsTableUpdateCompanionBuilder = CachedMaterialsCompanion
    Function({
  Value<String> id,
  Value<String> barcode,
  Value<String> name,
  Value<String> manufacturer,
  Value<String> category,
  Value<String> packing,
  Value<double> saleRate,
  Value<double> taxPercent,
  Value<int> stockQty,
  Value<String> scmCode,
  Value<String> liquorType,
  Value<String> counterBrandName,
  Value<String> counterBrandId,
  Value<double> wholesaleRate,
  Value<double> discountPercent,
  Value<String> defaultSupplierId,
  Value<bool> isActive,
  Value<String> syncStatus,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});

class $$CachedMaterialsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedMaterialsTable> {
  $$CachedMaterialsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get barcode => $composableBuilder(
      column: $table.barcode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get manufacturer => $composableBuilder(
      column: $table.manufacturer, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get packing => $composableBuilder(
      column: $table.packing, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get saleRate => $composableBuilder(
      column: $table.saleRate, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get taxPercent => $composableBuilder(
      column: $table.taxPercent, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get stockQty => $composableBuilder(
      column: $table.stockQty, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get scmCode => $composableBuilder(
      column: $table.scmCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get liquorType => $composableBuilder(
      column: $table.liquorType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get counterBrandName => $composableBuilder(
      column: $table.counterBrandName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get counterBrandId => $composableBuilder(
      column: $table.counterBrandId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get wholesaleRate => $composableBuilder(
      column: $table.wholesaleRate, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get discountPercent => $composableBuilder(
      column: $table.discountPercent,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get defaultSupplierId => $composableBuilder(
      column: $table.defaultSupplierId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));
}

class $$CachedMaterialsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedMaterialsTable> {
  $$CachedMaterialsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get barcode => $composableBuilder(
      column: $table.barcode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get manufacturer => $composableBuilder(
      column: $table.manufacturer,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get packing => $composableBuilder(
      column: $table.packing, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get saleRate => $composableBuilder(
      column: $table.saleRate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get taxPercent => $composableBuilder(
      column: $table.taxPercent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get stockQty => $composableBuilder(
      column: $table.stockQty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get scmCode => $composableBuilder(
      column: $table.scmCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get liquorType => $composableBuilder(
      column: $table.liquorType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get counterBrandName => $composableBuilder(
      column: $table.counterBrandName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get counterBrandId => $composableBuilder(
      column: $table.counterBrandId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get wholesaleRate => $composableBuilder(
      column: $table.wholesaleRate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get discountPercent => $composableBuilder(
      column: $table.discountPercent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get defaultSupplierId => $composableBuilder(
      column: $table.defaultSupplierId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));
}

class $$CachedMaterialsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedMaterialsTable> {
  $$CachedMaterialsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get barcode =>
      $composableBuilder(column: $table.barcode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get manufacturer => $composableBuilder(
      column: $table.manufacturer, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get packing =>
      $composableBuilder(column: $table.packing, builder: (column) => column);

  GeneratedColumn<double> get saleRate =>
      $composableBuilder(column: $table.saleRate, builder: (column) => column);

  GeneratedColumn<double> get taxPercent => $composableBuilder(
      column: $table.taxPercent, builder: (column) => column);

  GeneratedColumn<int> get stockQty =>
      $composableBuilder(column: $table.stockQty, builder: (column) => column);

  GeneratedColumn<String> get scmCode =>
      $composableBuilder(column: $table.scmCode, builder: (column) => column);

  GeneratedColumn<String> get liquorType => $composableBuilder(
      column: $table.liquorType, builder: (column) => column);

  GeneratedColumn<String> get counterBrandName => $composableBuilder(
      column: $table.counterBrandName, builder: (column) => column);

  GeneratedColumn<String> get counterBrandId => $composableBuilder(
      column: $table.counterBrandId, builder: (column) => column);

  GeneratedColumn<double> get wholesaleRate => $composableBuilder(
      column: $table.wholesaleRate, builder: (column) => column);

  GeneratedColumn<double> get discountPercent => $composableBuilder(
      column: $table.discountPercent, builder: (column) => column);

  GeneratedColumn<String> get defaultSupplierId => $composableBuilder(
      column: $table.defaultSupplierId, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);
}

class $$CachedMaterialsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedMaterialsTable,
    CachedMaterial,
    $$CachedMaterialsTableFilterComposer,
    $$CachedMaterialsTableOrderingComposer,
    $$CachedMaterialsTableAnnotationComposer,
    $$CachedMaterialsTableCreateCompanionBuilder,
    $$CachedMaterialsTableUpdateCompanionBuilder,
    (
      CachedMaterial,
      BaseReferences<_$AppDatabase, $CachedMaterialsTable, CachedMaterial>
    ),
    CachedMaterial,
    PrefetchHooks Function()> {
  $$CachedMaterialsTableTableManager(
      _$AppDatabase db, $CachedMaterialsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedMaterialsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedMaterialsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedMaterialsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> barcode = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> manufacturer = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> packing = const Value.absent(),
            Value<double> saleRate = const Value.absent(),
            Value<double> taxPercent = const Value.absent(),
            Value<int> stockQty = const Value.absent(),
            Value<String> scmCode = const Value.absent(),
            Value<String> liquorType = const Value.absent(),
            Value<String> counterBrandName = const Value.absent(),
            Value<String> counterBrandId = const Value.absent(),
            Value<double> wholesaleRate = const Value.absent(),
            Value<double> discountPercent = const Value.absent(),
            Value<String> defaultSupplierId = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedMaterialsCompanion(
            id: id,
            barcode: barcode,
            name: name,
            manufacturer: manufacturer,
            category: category,
            packing: packing,
            saleRate: saleRate,
            taxPercent: taxPercent,
            stockQty: stockQty,
            scmCode: scmCode,
            liquorType: liquorType,
            counterBrandName: counterBrandName,
            counterBrandId: counterBrandId,
            wholesaleRate: wholesaleRate,
            discountPercent: discountPercent,
            defaultSupplierId: defaultSupplierId,
            isActive: isActive,
            syncStatus: syncStatus,
            createdAt: createdAt,
            updatedAt: updatedAt,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String barcode,
            required String name,
            Value<String> manufacturer = const Value.absent(),
            required String category,
            required String packing,
            required double saleRate,
            required double taxPercent,
            Value<int> stockQty = const Value.absent(),
            Value<String> scmCode = const Value.absent(),
            Value<String> liquorType = const Value.absent(),
            Value<String> counterBrandName = const Value.absent(),
            Value<String> counterBrandId = const Value.absent(),
            Value<double> wholesaleRate = const Value.absent(),
            Value<double> discountPercent = const Value.absent(),
            Value<String> defaultSupplierId = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedMaterialsCompanion.insert(
            id: id,
            barcode: barcode,
            name: name,
            manufacturer: manufacturer,
            category: category,
            packing: packing,
            saleRate: saleRate,
            taxPercent: taxPercent,
            stockQty: stockQty,
            scmCode: scmCode,
            liquorType: liquorType,
            counterBrandName: counterBrandName,
            counterBrandId: counterBrandId,
            wholesaleRate: wholesaleRate,
            discountPercent: discountPercent,
            defaultSupplierId: defaultSupplierId,
            isActive: isActive,
            syncStatus: syncStatus,
            createdAt: createdAt,
            updatedAt: updatedAt,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedMaterialsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedMaterialsTable,
    CachedMaterial,
    $$CachedMaterialsTableFilterComposer,
    $$CachedMaterialsTableOrderingComposer,
    $$CachedMaterialsTableAnnotationComposer,
    $$CachedMaterialsTableCreateCompanionBuilder,
    $$CachedMaterialsTableUpdateCompanionBuilder,
    (
      CachedMaterial,
      BaseReferences<_$AppDatabase, $CachedMaterialsTable, CachedMaterial>
    ),
    CachedMaterial,
    PrefetchHooks Function()>;
typedef $$CachedSuppliersTableCreateCompanionBuilder = CachedSuppliersCompanion
    Function({
  required String id,
  required String name,
  Value<String?> address,
  Value<String?> contactNo,
  Value<String?> email,
  Value<String?> vatNo,
  Value<String?> bankDetails,
  Value<double> disPercent,
  Value<double> openingBalance,
  Value<String> balanceType,
  Value<String> syncStatus,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});
typedef $$CachedSuppliersTableUpdateCompanionBuilder = CachedSuppliersCompanion
    Function({
  Value<String> id,
  Value<String> name,
  Value<String?> address,
  Value<String?> contactNo,
  Value<String?> email,
  Value<String?> vatNo,
  Value<String?> bankDetails,
  Value<double> disPercent,
  Value<double> openingBalance,
  Value<String> balanceType,
  Value<String> syncStatus,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> lastSyncedAt,
  Value<int> rowid,
});

class $$CachedSuppliersTableFilterComposer
    extends Composer<_$AppDatabase, $CachedSuppliersTable> {
  $$CachedSuppliersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contactNo => $composableBuilder(
      column: $table.contactNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get vatNo => $composableBuilder(
      column: $table.vatNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bankDetails => $composableBuilder(
      column: $table.bankDetails, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get disPercent => $composableBuilder(
      column: $table.disPercent, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get openingBalance => $composableBuilder(
      column: $table.openingBalance,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get balanceType => $composableBuilder(
      column: $table.balanceType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));
}

class $$CachedSuppliersTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedSuppliersTable> {
  $$CachedSuppliersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contactNo => $composableBuilder(
      column: $table.contactNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get vatNo => $composableBuilder(
      column: $table.vatNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bankDetails => $composableBuilder(
      column: $table.bankDetails, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get disPercent => $composableBuilder(
      column: $table.disPercent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get openingBalance => $composableBuilder(
      column: $table.openingBalance,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get balanceType => $composableBuilder(
      column: $table.balanceType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));
}

class $$CachedSuppliersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedSuppliersTable> {
  $$CachedSuppliersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get contactNo =>
      $composableBuilder(column: $table.contactNo, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get vatNo =>
      $composableBuilder(column: $table.vatNo, builder: (column) => column);

  GeneratedColumn<String> get bankDetails => $composableBuilder(
      column: $table.bankDetails, builder: (column) => column);

  GeneratedColumn<double> get disPercent => $composableBuilder(
      column: $table.disPercent, builder: (column) => column);

  GeneratedColumn<double> get openingBalance => $composableBuilder(
      column: $table.openingBalance, builder: (column) => column);

  GeneratedColumn<String> get balanceType => $composableBuilder(
      column: $table.balanceType, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);
}

class $$CachedSuppliersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedSuppliersTable,
    CachedSupplier,
    $$CachedSuppliersTableFilterComposer,
    $$CachedSuppliersTableOrderingComposer,
    $$CachedSuppliersTableAnnotationComposer,
    $$CachedSuppliersTableCreateCompanionBuilder,
    $$CachedSuppliersTableUpdateCompanionBuilder,
    (
      CachedSupplier,
      BaseReferences<_$AppDatabase, $CachedSuppliersTable, CachedSupplier>
    ),
    CachedSupplier,
    PrefetchHooks Function()> {
  $$CachedSuppliersTableTableManager(
      _$AppDatabase db, $CachedSuppliersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedSuppliersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedSuppliersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedSuppliersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> contactNo = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> vatNo = const Value.absent(),
            Value<String?> bankDetails = const Value.absent(),
            Value<double> disPercent = const Value.absent(),
            Value<double> openingBalance = const Value.absent(),
            Value<String> balanceType = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedSuppliersCompanion(
            id: id,
            name: name,
            address: address,
            contactNo: contactNo,
            email: email,
            vatNo: vatNo,
            bankDetails: bankDetails,
            disPercent: disPercent,
            openingBalance: openingBalance,
            balanceType: balanceType,
            syncStatus: syncStatus,
            createdAt: createdAt,
            updatedAt: updatedAt,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<String?> address = const Value.absent(),
            Value<String?> contactNo = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> vatNo = const Value.absent(),
            Value<String?> bankDetails = const Value.absent(),
            Value<double> disPercent = const Value.absent(),
            Value<double> openingBalance = const Value.absent(),
            Value<String> balanceType = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<DateTime?> lastSyncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedSuppliersCompanion.insert(
            id: id,
            name: name,
            address: address,
            contactNo: contactNo,
            email: email,
            vatNo: vatNo,
            bankDetails: bankDetails,
            disPercent: disPercent,
            openingBalance: openingBalance,
            balanceType: balanceType,
            syncStatus: syncStatus,
            createdAt: createdAt,
            updatedAt: updatedAt,
            lastSyncedAt: lastSyncedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedSuppliersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedSuppliersTable,
    CachedSupplier,
    $$CachedSuppliersTableFilterComposer,
    $$CachedSuppliersTableOrderingComposer,
    $$CachedSuppliersTableAnnotationComposer,
    $$CachedSuppliersTableCreateCompanionBuilder,
    $$CachedSuppliersTableUpdateCompanionBuilder,
    (
      CachedSupplier,
      BaseReferences<_$AppDatabase, $CachedSuppliersTable, CachedSupplier>
    ),
    CachedSupplier,
    PrefetchHooks Function()>;
typedef $$CachedManufacturersTableCreateCompanionBuilder
    = CachedManufacturersCompanion Function({
  required String name,
  Value<String?> description,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$CachedManufacturersTableUpdateCompanionBuilder
    = CachedManufacturersCompanion Function({
  Value<String> name,
  Value<String?> description,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$CachedManufacturersTableFilterComposer
    extends Composer<_$AppDatabase, $CachedManufacturersTable> {
  $$CachedManufacturersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$CachedManufacturersTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedManufacturersTable> {
  $$CachedManufacturersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CachedManufacturersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedManufacturersTable> {
  $$CachedManufacturersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CachedManufacturersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedManufacturersTable,
    CachedManufacturer,
    $$CachedManufacturersTableFilterComposer,
    $$CachedManufacturersTableOrderingComposer,
    $$CachedManufacturersTableAnnotationComposer,
    $$CachedManufacturersTableCreateCompanionBuilder,
    $$CachedManufacturersTableUpdateCompanionBuilder,
    (
      CachedManufacturer,
      BaseReferences<_$AppDatabase, $CachedManufacturersTable,
          CachedManufacturer>
    ),
    CachedManufacturer,
    PrefetchHooks Function()> {
  $$CachedManufacturersTableTableManager(
      _$AppDatabase db, $CachedManufacturersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedManufacturersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedManufacturersTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedManufacturersTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> name = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedManufacturersCompanion(
            name: name,
            description: description,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String name,
            Value<String?> description = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedManufacturersCompanion.insert(
            name: name,
            description: description,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedManufacturersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedManufacturersTable,
    CachedManufacturer,
    $$CachedManufacturersTableFilterComposer,
    $$CachedManufacturersTableOrderingComposer,
    $$CachedManufacturersTableAnnotationComposer,
    $$CachedManufacturersTableCreateCompanionBuilder,
    $$CachedManufacturersTableUpdateCompanionBuilder,
    (
      CachedManufacturer,
      BaseReferences<_$AppDatabase, $CachedManufacturersTable,
          CachedManufacturer>
    ),
    CachedManufacturer,
    PrefetchHooks Function()>;
typedef $$CachedCategoriesTableCreateCompanionBuilder
    = CachedCategoriesCompanion Function({
  required String name,
  Value<String?> description,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$CachedCategoriesTableUpdateCompanionBuilder
    = CachedCategoriesCompanion Function({
  Value<String> name,
  Value<String?> description,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$CachedCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedCategoriesTable> {
  $$CachedCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$CachedCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedCategoriesTable> {
  $$CachedCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CachedCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedCategoriesTable> {
  $$CachedCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CachedCategoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedCategoriesTable,
    CachedCategory,
    $$CachedCategoriesTableFilterComposer,
    $$CachedCategoriesTableOrderingComposer,
    $$CachedCategoriesTableAnnotationComposer,
    $$CachedCategoriesTableCreateCompanionBuilder,
    $$CachedCategoriesTableUpdateCompanionBuilder,
    (
      CachedCategory,
      BaseReferences<_$AppDatabase, $CachedCategoriesTable, CachedCategory>
    ),
    CachedCategory,
    PrefetchHooks Function()> {
  $$CachedCategoriesTableTableManager(
      _$AppDatabase db, $CachedCategoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedCategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> name = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedCategoriesCompanion(
            name: name,
            description: description,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String name,
            Value<String?> description = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedCategoriesCompanion.insert(
            name: name,
            description: description,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedCategoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedCategoriesTable,
    CachedCategory,
    $$CachedCategoriesTableFilterComposer,
    $$CachedCategoriesTableOrderingComposer,
    $$CachedCategoriesTableAnnotationComposer,
    $$CachedCategoriesTableCreateCompanionBuilder,
    $$CachedCategoriesTableUpdateCompanionBuilder,
    (
      CachedCategory,
      BaseReferences<_$AppDatabase, $CachedCategoriesTable, CachedCategory>
    ),
    CachedCategory,
    PrefetchHooks Function()>;
typedef $$CachedPackingsTableCreateCompanionBuilder = CachedPackingsCompanion
    Function({
  required String name,
  Value<String?> description,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$CachedPackingsTableUpdateCompanionBuilder = CachedPackingsCompanion
    Function({
  Value<String> name,
  Value<String?> description,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$CachedPackingsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedPackingsTable> {
  $$CachedPackingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$CachedPackingsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedPackingsTable> {
  $$CachedPackingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CachedPackingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedPackingsTable> {
  $$CachedPackingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CachedPackingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedPackingsTable,
    CachedPacking,
    $$CachedPackingsTableFilterComposer,
    $$CachedPackingsTableOrderingComposer,
    $$CachedPackingsTableAnnotationComposer,
    $$CachedPackingsTableCreateCompanionBuilder,
    $$CachedPackingsTableUpdateCompanionBuilder,
    (
      CachedPacking,
      BaseReferences<_$AppDatabase, $CachedPackingsTable, CachedPacking>
    ),
    CachedPacking,
    PrefetchHooks Function()> {
  $$CachedPackingsTableTableManager(
      _$AppDatabase db, $CachedPackingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedPackingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedPackingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedPackingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> name = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedPackingsCompanion(
            name: name,
            description: description,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String name,
            Value<String?> description = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedPackingsCompanion.insert(
            name: name,
            description: description,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedPackingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedPackingsTable,
    CachedPacking,
    $$CachedPackingsTableFilterComposer,
    $$CachedPackingsTableOrderingComposer,
    $$CachedPackingsTableAnnotationComposer,
    $$CachedPackingsTableCreateCompanionBuilder,
    $$CachedPackingsTableUpdateCompanionBuilder,
    (
      CachedPacking,
      BaseReferences<_$AppDatabase, $CachedPackingsTable, CachedPacking>
    ),
    CachedPacking,
    PrefetchHooks Function()>;
typedef $$SyncQueueItemsTableCreateCompanionBuilder = SyncQueueItemsCompanion
    Function({
  Value<int> id,
  required String entityType,
  required String entityId,
  required String operation,
  required String payload,
  Value<String> status,
  Value<String?> lastError,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});
typedef $$SyncQueueItemsTableUpdateCompanionBuilder = SyncQueueItemsCompanion
    Function({
  Value<int> id,
  Value<String> entityType,
  Value<String> entityId,
  Value<String> operation,
  Value<String> payload,
  Value<String> status,
  Value<String?> lastError,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

class $$SyncQueueItemsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueItemsTable> {
  $$SyncQueueItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$SyncQueueItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueItemsTable> {
  $$SyncQueueItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$SyncQueueItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueItemsTable> {
  $$SyncQueueItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SyncQueueItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncQueueItemsTable,
    SyncQueueItem,
    $$SyncQueueItemsTableFilterComposer,
    $$SyncQueueItemsTableOrderingComposer,
    $$SyncQueueItemsTableAnnotationComposer,
    $$SyncQueueItemsTableCreateCompanionBuilder,
    $$SyncQueueItemsTableUpdateCompanionBuilder,
    (
      SyncQueueItem,
      BaseReferences<_$AppDatabase, $SyncQueueItemsTable, SyncQueueItem>
    ),
    SyncQueueItem,
    PrefetchHooks Function()> {
  $$SyncQueueItemsTableTableManager(
      _$AppDatabase db, $SyncQueueItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> entityType = const Value.absent(),
            Value<String> entityId = const Value.absent(),
            Value<String> operation = const Value.absent(),
            Value<String> payload = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              SyncQueueItemsCompanion(
            id: id,
            entityType: entityType,
            entityId: entityId,
            operation: operation,
            payload: payload,
            status: status,
            lastError: lastError,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String entityType,
            required String entityId,
            required String operation,
            required String payload,
            Value<String> status = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              SyncQueueItemsCompanion.insert(
            id: id,
            entityType: entityType,
            entityId: entityId,
            operation: operation,
            payload: payload,
            status: status,
            lastError: lastError,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncQueueItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SyncQueueItemsTable,
    SyncQueueItem,
    $$SyncQueueItemsTableFilterComposer,
    $$SyncQueueItemsTableOrderingComposer,
    $$SyncQueueItemsTableAnnotationComposer,
    $$SyncQueueItemsTableCreateCompanionBuilder,
    $$SyncQueueItemsTableUpdateCompanionBuilder,
    (
      SyncQueueItem,
      BaseReferences<_$AppDatabase, $SyncQueueItemsTable, SyncQueueItem>
    ),
    SyncQueueItem,
    PrefetchHooks Function()>;
typedef $$CachedInventoryStocksTableCreateCompanionBuilder
    = CachedInventoryStocksCompanion Function({
  required String materialId,
  required String barcode,
  required String name,
  required String category,
  required int qtyOnHand,
  Value<int> reorderLevel,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$CachedInventoryStocksTableUpdateCompanionBuilder
    = CachedInventoryStocksCompanion Function({
  Value<String> materialId,
  Value<String> barcode,
  Value<String> name,
  Value<String> category,
  Value<int> qtyOnHand,
  Value<int> reorderLevel,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$CachedInventoryStocksTableFilterComposer
    extends Composer<_$AppDatabase, $CachedInventoryStocksTable> {
  $$CachedInventoryStocksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get barcode => $composableBuilder(
      column: $table.barcode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get qtyOnHand => $composableBuilder(
      column: $table.qtyOnHand, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reorderLevel => $composableBuilder(
      column: $table.reorderLevel, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$CachedInventoryStocksTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedInventoryStocksTable> {
  $$CachedInventoryStocksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get barcode => $composableBuilder(
      column: $table.barcode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get qtyOnHand => $composableBuilder(
      column: $table.qtyOnHand, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reorderLevel => $composableBuilder(
      column: $table.reorderLevel,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CachedInventoryStocksTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedInventoryStocksTable> {
  $$CachedInventoryStocksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => column);

  GeneratedColumn<String> get barcode =>
      $composableBuilder(column: $table.barcode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get qtyOnHand =>
      $composableBuilder(column: $table.qtyOnHand, builder: (column) => column);

  GeneratedColumn<int> get reorderLevel => $composableBuilder(
      column: $table.reorderLevel, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CachedInventoryStocksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedInventoryStocksTable,
    CachedInventoryStock,
    $$CachedInventoryStocksTableFilterComposer,
    $$CachedInventoryStocksTableOrderingComposer,
    $$CachedInventoryStocksTableAnnotationComposer,
    $$CachedInventoryStocksTableCreateCompanionBuilder,
    $$CachedInventoryStocksTableUpdateCompanionBuilder,
    (
      CachedInventoryStock,
      BaseReferences<_$AppDatabase, $CachedInventoryStocksTable,
          CachedInventoryStock>
    ),
    CachedInventoryStock,
    PrefetchHooks Function()> {
  $$CachedInventoryStocksTableTableManager(
      _$AppDatabase db, $CachedInventoryStocksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedInventoryStocksTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedInventoryStocksTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedInventoryStocksTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> materialId = const Value.absent(),
            Value<String> barcode = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<int> qtyOnHand = const Value.absent(),
            Value<int> reorderLevel = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedInventoryStocksCompanion(
            materialId: materialId,
            barcode: barcode,
            name: name,
            category: category,
            qtyOnHand: qtyOnHand,
            reorderLevel: reorderLevel,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String materialId,
            required String barcode,
            required String name,
            required String category,
            required int qtyOnHand,
            Value<int> reorderLevel = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedInventoryStocksCompanion.insert(
            materialId: materialId,
            barcode: barcode,
            name: name,
            category: category,
            qtyOnHand: qtyOnHand,
            reorderLevel: reorderLevel,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedInventoryStocksTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $CachedInventoryStocksTable,
        CachedInventoryStock,
        $$CachedInventoryStocksTableFilterComposer,
        $$CachedInventoryStocksTableOrderingComposer,
        $$CachedInventoryStocksTableAnnotationComposer,
        $$CachedInventoryStocksTableCreateCompanionBuilder,
        $$CachedInventoryStocksTableUpdateCompanionBuilder,
        (
          CachedInventoryStock,
          BaseReferences<_$AppDatabase, $CachedInventoryStocksTable,
              CachedInventoryStock>
        ),
        CachedInventoryStock,
        PrefetchHooks Function()>;
typedef $$CachedSalesBillsTableCreateCompanionBuilder
    = CachedSalesBillsCompanion Function({
  required String id,
  required String billNo,
  Value<String?> customerId,
  Value<String?> permitNo,
  Value<String?> permitHolderName,
  Value<String?> deviceId,
  required String payMode,
  Value<DateTime?> returnedAt,
  Value<String?> returnedBy,
  required String status,
  required double totalAmount,
  required double balanceDue,
  required double totalTax,
  Value<String> syncStatus,
  required DateTime billDate,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$CachedSalesBillsTableUpdateCompanionBuilder
    = CachedSalesBillsCompanion Function({
  Value<String> id,
  Value<String> billNo,
  Value<String?> customerId,
  Value<String?> permitNo,
  Value<String?> permitHolderName,
  Value<String?> deviceId,
  Value<String> payMode,
  Value<DateTime?> returnedAt,
  Value<String?> returnedBy,
  Value<String> status,
  Value<double> totalAmount,
  Value<double> balanceDue,
  Value<double> totalTax,
  Value<String> syncStatus,
  Value<DateTime> billDate,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$CachedSalesBillsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedSalesBillsTable> {
  $$CachedSalesBillsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get billNo => $composableBuilder(
      column: $table.billNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get permitNo => $composableBuilder(
      column: $table.permitNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get permitHolderName => $composableBuilder(
      column: $table.permitHolderName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payMode => $composableBuilder(
      column: $table.payMode, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get returnedAt => $composableBuilder(
      column: $table.returnedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get returnedBy => $composableBuilder(
      column: $table.returnedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get balanceDue => $composableBuilder(
      column: $table.balanceDue, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalTax => $composableBuilder(
      column: $table.totalTax, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get billDate => $composableBuilder(
      column: $table.billDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$CachedSalesBillsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedSalesBillsTable> {
  $$CachedSalesBillsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get billNo => $composableBuilder(
      column: $table.billNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get permitNo => $composableBuilder(
      column: $table.permitNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get permitHolderName => $composableBuilder(
      column: $table.permitHolderName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payMode => $composableBuilder(
      column: $table.payMode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get returnedAt => $composableBuilder(
      column: $table.returnedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get returnedBy => $composableBuilder(
      column: $table.returnedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get balanceDue => $composableBuilder(
      column: $table.balanceDue, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalTax => $composableBuilder(
      column: $table.totalTax, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get billDate => $composableBuilder(
      column: $table.billDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CachedSalesBillsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedSalesBillsTable> {
  $$CachedSalesBillsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get billNo =>
      $composableBuilder(column: $table.billNo, builder: (column) => column);

  GeneratedColumn<String> get customerId => $composableBuilder(
      column: $table.customerId, builder: (column) => column);

  GeneratedColumn<String> get permitNo =>
      $composableBuilder(column: $table.permitNo, builder: (column) => column);

  GeneratedColumn<String> get permitHolderName => $composableBuilder(
      column: $table.permitHolderName, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get payMode =>
      $composableBuilder(column: $table.payMode, builder: (column) => column);

  GeneratedColumn<DateTime> get returnedAt => $composableBuilder(
      column: $table.returnedAt, builder: (column) => column);

  GeneratedColumn<String> get returnedBy => $composableBuilder(
      column: $table.returnedBy, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => column);

  GeneratedColumn<double> get balanceDue => $composableBuilder(
      column: $table.balanceDue, builder: (column) => column);

  GeneratedColumn<double> get totalTax =>
      $composableBuilder(column: $table.totalTax, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get billDate =>
      $composableBuilder(column: $table.billDate, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CachedSalesBillsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedSalesBillsTable,
    CachedSalesBill,
    $$CachedSalesBillsTableFilterComposer,
    $$CachedSalesBillsTableOrderingComposer,
    $$CachedSalesBillsTableAnnotationComposer,
    $$CachedSalesBillsTableCreateCompanionBuilder,
    $$CachedSalesBillsTableUpdateCompanionBuilder,
    (
      CachedSalesBill,
      BaseReferences<_$AppDatabase, $CachedSalesBillsTable, CachedSalesBill>
    ),
    CachedSalesBill,
    PrefetchHooks Function()> {
  $$CachedSalesBillsTableTableManager(
      _$AppDatabase db, $CachedSalesBillsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedSalesBillsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedSalesBillsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedSalesBillsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> billNo = const Value.absent(),
            Value<String?> customerId = const Value.absent(),
            Value<String?> permitNo = const Value.absent(),
            Value<String?> permitHolderName = const Value.absent(),
            Value<String?> deviceId = const Value.absent(),
            Value<String> payMode = const Value.absent(),
            Value<DateTime?> returnedAt = const Value.absent(),
            Value<String?> returnedBy = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<double> totalAmount = const Value.absent(),
            Value<double> balanceDue = const Value.absent(),
            Value<double> totalTax = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime> billDate = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedSalesBillsCompanion(
            id: id,
            billNo: billNo,
            customerId: customerId,
            permitNo: permitNo,
            permitHolderName: permitHolderName,
            deviceId: deviceId,
            payMode: payMode,
            returnedAt: returnedAt,
            returnedBy: returnedBy,
            status: status,
            totalAmount: totalAmount,
            balanceDue: balanceDue,
            totalTax: totalTax,
            syncStatus: syncStatus,
            billDate: billDate,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String billNo,
            Value<String?> customerId = const Value.absent(),
            Value<String?> permitNo = const Value.absent(),
            Value<String?> permitHolderName = const Value.absent(),
            Value<String?> deviceId = const Value.absent(),
            required String payMode,
            Value<DateTime?> returnedAt = const Value.absent(),
            Value<String?> returnedBy = const Value.absent(),
            required String status,
            required double totalAmount,
            required double balanceDue,
            required double totalTax,
            Value<String> syncStatus = const Value.absent(),
            required DateTime billDate,
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedSalesBillsCompanion.insert(
            id: id,
            billNo: billNo,
            customerId: customerId,
            permitNo: permitNo,
            permitHolderName: permitHolderName,
            deviceId: deviceId,
            payMode: payMode,
            returnedAt: returnedAt,
            returnedBy: returnedBy,
            status: status,
            totalAmount: totalAmount,
            balanceDue: balanceDue,
            totalTax: totalTax,
            syncStatus: syncStatus,
            billDate: billDate,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedSalesBillsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedSalesBillsTable,
    CachedSalesBill,
    $$CachedSalesBillsTableFilterComposer,
    $$CachedSalesBillsTableOrderingComposer,
    $$CachedSalesBillsTableAnnotationComposer,
    $$CachedSalesBillsTableCreateCompanionBuilder,
    $$CachedSalesBillsTableUpdateCompanionBuilder,
    (
      CachedSalesBill,
      BaseReferences<_$AppDatabase, $CachedSalesBillsTable, CachedSalesBill>
    ),
    CachedSalesBill,
    PrefetchHooks Function()>;
typedef $$CachedPurchaseBillsTableCreateCompanionBuilder
    = CachedPurchaseBillsCompanion Function({
  required String id,
  required String supplierId,
  Value<String?> billNo,
  Value<String?> challanNo,
  Value<String?> noteNo,
  required String payMode,
  Value<String?> tpNo,
  Value<String?> tpDate,
  Value<String?> stNo,
  Value<String?> deviceId,
  Value<DateTime?> returnedAt,
  Value<String?> returnedBy,
  required double discount,
  required double vat,
  required double stamp,
  required double tcs,
  required double loadingFreight,
  required double netAmount,
  required double totalAmount,
  Value<String> syncStatus,
  required DateTime billDate,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$CachedPurchaseBillsTableUpdateCompanionBuilder
    = CachedPurchaseBillsCompanion Function({
  Value<String> id,
  Value<String> supplierId,
  Value<String?> billNo,
  Value<String?> challanNo,
  Value<String?> noteNo,
  Value<String> payMode,
  Value<String?> tpNo,
  Value<String?> tpDate,
  Value<String?> stNo,
  Value<String?> deviceId,
  Value<DateTime?> returnedAt,
  Value<String?> returnedBy,
  Value<double> discount,
  Value<double> vat,
  Value<double> stamp,
  Value<double> tcs,
  Value<double> loadingFreight,
  Value<double> netAmount,
  Value<double> totalAmount,
  Value<String> syncStatus,
  Value<DateTime> billDate,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$CachedPurchaseBillsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedPurchaseBillsTable> {
  $$CachedPurchaseBillsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get supplierId => $composableBuilder(
      column: $table.supplierId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get billNo => $composableBuilder(
      column: $table.billNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get challanNo => $composableBuilder(
      column: $table.challanNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get noteNo => $composableBuilder(
      column: $table.noteNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payMode => $composableBuilder(
      column: $table.payMode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tpNo => $composableBuilder(
      column: $table.tpNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tpDate => $composableBuilder(
      column: $table.tpDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get stNo => $composableBuilder(
      column: $table.stNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get returnedAt => $composableBuilder(
      column: $table.returnedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get returnedBy => $composableBuilder(
      column: $table.returnedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get discount => $composableBuilder(
      column: $table.discount, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get vat => $composableBuilder(
      column: $table.vat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get stamp => $composableBuilder(
      column: $table.stamp, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get tcs => $composableBuilder(
      column: $table.tcs, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get loadingFreight => $composableBuilder(
      column: $table.loadingFreight,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get netAmount => $composableBuilder(
      column: $table.netAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get billDate => $composableBuilder(
      column: $table.billDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$CachedPurchaseBillsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedPurchaseBillsTable> {
  $$CachedPurchaseBillsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get supplierId => $composableBuilder(
      column: $table.supplierId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get billNo => $composableBuilder(
      column: $table.billNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get challanNo => $composableBuilder(
      column: $table.challanNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get noteNo => $composableBuilder(
      column: $table.noteNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payMode => $composableBuilder(
      column: $table.payMode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tpNo => $composableBuilder(
      column: $table.tpNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tpDate => $composableBuilder(
      column: $table.tpDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get stNo => $composableBuilder(
      column: $table.stNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get returnedAt => $composableBuilder(
      column: $table.returnedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get returnedBy => $composableBuilder(
      column: $table.returnedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get discount => $composableBuilder(
      column: $table.discount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get vat => $composableBuilder(
      column: $table.vat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get stamp => $composableBuilder(
      column: $table.stamp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get tcs => $composableBuilder(
      column: $table.tcs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get loadingFreight => $composableBuilder(
      column: $table.loadingFreight,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get netAmount => $composableBuilder(
      column: $table.netAmount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get billDate => $composableBuilder(
      column: $table.billDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CachedPurchaseBillsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedPurchaseBillsTable> {
  $$CachedPurchaseBillsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get supplierId => $composableBuilder(
      column: $table.supplierId, builder: (column) => column);

  GeneratedColumn<String> get billNo =>
      $composableBuilder(column: $table.billNo, builder: (column) => column);

  GeneratedColumn<String> get challanNo =>
      $composableBuilder(column: $table.challanNo, builder: (column) => column);

  GeneratedColumn<String> get noteNo =>
      $composableBuilder(column: $table.noteNo, builder: (column) => column);

  GeneratedColumn<String> get payMode =>
      $composableBuilder(column: $table.payMode, builder: (column) => column);

  GeneratedColumn<String> get tpNo =>
      $composableBuilder(column: $table.tpNo, builder: (column) => column);

  GeneratedColumn<String> get tpDate =>
      $composableBuilder(column: $table.tpDate, builder: (column) => column);

  GeneratedColumn<String> get stNo =>
      $composableBuilder(column: $table.stNo, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get returnedAt => $composableBuilder(
      column: $table.returnedAt, builder: (column) => column);

  GeneratedColumn<String> get returnedBy => $composableBuilder(
      column: $table.returnedBy, builder: (column) => column);

  GeneratedColumn<double> get discount =>
      $composableBuilder(column: $table.discount, builder: (column) => column);

  GeneratedColumn<double> get vat =>
      $composableBuilder(column: $table.vat, builder: (column) => column);

  GeneratedColumn<double> get stamp =>
      $composableBuilder(column: $table.stamp, builder: (column) => column);

  GeneratedColumn<double> get tcs =>
      $composableBuilder(column: $table.tcs, builder: (column) => column);

  GeneratedColumn<double> get loadingFreight => $composableBuilder(
      column: $table.loadingFreight, builder: (column) => column);

  GeneratedColumn<double> get netAmount =>
      $composableBuilder(column: $table.netAmount, builder: (column) => column);

  GeneratedColumn<double> get totalAmount => $composableBuilder(
      column: $table.totalAmount, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);

  GeneratedColumn<DateTime> get billDate =>
      $composableBuilder(column: $table.billDate, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CachedPurchaseBillsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedPurchaseBillsTable,
    CachedPurchaseBill,
    $$CachedPurchaseBillsTableFilterComposer,
    $$CachedPurchaseBillsTableOrderingComposer,
    $$CachedPurchaseBillsTableAnnotationComposer,
    $$CachedPurchaseBillsTableCreateCompanionBuilder,
    $$CachedPurchaseBillsTableUpdateCompanionBuilder,
    (
      CachedPurchaseBill,
      BaseReferences<_$AppDatabase, $CachedPurchaseBillsTable,
          CachedPurchaseBill>
    ),
    CachedPurchaseBill,
    PrefetchHooks Function()> {
  $$CachedPurchaseBillsTableTableManager(
      _$AppDatabase db, $CachedPurchaseBillsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedPurchaseBillsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedPurchaseBillsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedPurchaseBillsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> supplierId = const Value.absent(),
            Value<String?> billNo = const Value.absent(),
            Value<String?> challanNo = const Value.absent(),
            Value<String?> noteNo = const Value.absent(),
            Value<String> payMode = const Value.absent(),
            Value<String?> tpNo = const Value.absent(),
            Value<String?> tpDate = const Value.absent(),
            Value<String?> stNo = const Value.absent(),
            Value<String?> deviceId = const Value.absent(),
            Value<DateTime?> returnedAt = const Value.absent(),
            Value<String?> returnedBy = const Value.absent(),
            Value<double> discount = const Value.absent(),
            Value<double> vat = const Value.absent(),
            Value<double> stamp = const Value.absent(),
            Value<double> tcs = const Value.absent(),
            Value<double> loadingFreight = const Value.absent(),
            Value<double> netAmount = const Value.absent(),
            Value<double> totalAmount = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<DateTime> billDate = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedPurchaseBillsCompanion(
            id: id,
            supplierId: supplierId,
            billNo: billNo,
            challanNo: challanNo,
            noteNo: noteNo,
            payMode: payMode,
            tpNo: tpNo,
            tpDate: tpDate,
            stNo: stNo,
            deviceId: deviceId,
            returnedAt: returnedAt,
            returnedBy: returnedBy,
            discount: discount,
            vat: vat,
            stamp: stamp,
            tcs: tcs,
            loadingFreight: loadingFreight,
            netAmount: netAmount,
            totalAmount: totalAmount,
            syncStatus: syncStatus,
            billDate: billDate,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String supplierId,
            Value<String?> billNo = const Value.absent(),
            Value<String?> challanNo = const Value.absent(),
            Value<String?> noteNo = const Value.absent(),
            required String payMode,
            Value<String?> tpNo = const Value.absent(),
            Value<String?> tpDate = const Value.absent(),
            Value<String?> stNo = const Value.absent(),
            Value<String?> deviceId = const Value.absent(),
            Value<DateTime?> returnedAt = const Value.absent(),
            Value<String?> returnedBy = const Value.absent(),
            required double discount,
            required double vat,
            required double stamp,
            required double tcs,
            required double loadingFreight,
            required double netAmount,
            required double totalAmount,
            Value<String> syncStatus = const Value.absent(),
            required DateTime billDate,
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedPurchaseBillsCompanion.insert(
            id: id,
            supplierId: supplierId,
            billNo: billNo,
            challanNo: challanNo,
            noteNo: noteNo,
            payMode: payMode,
            tpNo: tpNo,
            tpDate: tpDate,
            stNo: stNo,
            deviceId: deviceId,
            returnedAt: returnedAt,
            returnedBy: returnedBy,
            discount: discount,
            vat: vat,
            stamp: stamp,
            tcs: tcs,
            loadingFreight: loadingFreight,
            netAmount: netAmount,
            totalAmount: totalAmount,
            syncStatus: syncStatus,
            billDate: billDate,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedPurchaseBillsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedPurchaseBillsTable,
    CachedPurchaseBill,
    $$CachedPurchaseBillsTableFilterComposer,
    $$CachedPurchaseBillsTableOrderingComposer,
    $$CachedPurchaseBillsTableAnnotationComposer,
    $$CachedPurchaseBillsTableCreateCompanionBuilder,
    $$CachedPurchaseBillsTableUpdateCompanionBuilder,
    (
      CachedPurchaseBill,
      BaseReferences<_$AppDatabase, $CachedPurchaseBillsTable,
          CachedPurchaseBill>
    ),
    CachedPurchaseBill,
    PrefetchHooks Function()>;
typedef $$CachedPurchaseLineItemsTableCreateCompanionBuilder
    = CachedPurchaseLineItemsCompanion Function({
  required String id,
  required String purchaseBillId,
  required String materialId,
  required String batchNo,
  Value<String?> packing,
  required int qty,
  required double rate,
  required double disPercent,
  required double disAmount,
  required double taxPercent,
  required double taxAmount,
  required double amount,
  required int lineNumber,
  Value<int> rowid,
});
typedef $$CachedPurchaseLineItemsTableUpdateCompanionBuilder
    = CachedPurchaseLineItemsCompanion Function({
  Value<String> id,
  Value<String> purchaseBillId,
  Value<String> materialId,
  Value<String> batchNo,
  Value<String?> packing,
  Value<int> qty,
  Value<double> rate,
  Value<double> disPercent,
  Value<double> disAmount,
  Value<double> taxPercent,
  Value<double> taxAmount,
  Value<double> amount,
  Value<int> lineNumber,
  Value<int> rowid,
});

class $$CachedPurchaseLineItemsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedPurchaseLineItemsTable> {
  $$CachedPurchaseLineItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get purchaseBillId => $composableBuilder(
      column: $table.purchaseBillId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get batchNo => $composableBuilder(
      column: $table.batchNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get packing => $composableBuilder(
      column: $table.packing, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get qty => $composableBuilder(
      column: $table.qty, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get rate => $composableBuilder(
      column: $table.rate, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get disPercent => $composableBuilder(
      column: $table.disPercent, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get disAmount => $composableBuilder(
      column: $table.disAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get taxPercent => $composableBuilder(
      column: $table.taxPercent, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get taxAmount => $composableBuilder(
      column: $table.taxAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lineNumber => $composableBuilder(
      column: $table.lineNumber, builder: (column) => ColumnFilters(column));
}

class $$CachedPurchaseLineItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedPurchaseLineItemsTable> {
  $$CachedPurchaseLineItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get purchaseBillId => $composableBuilder(
      column: $table.purchaseBillId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get batchNo => $composableBuilder(
      column: $table.batchNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get packing => $composableBuilder(
      column: $table.packing, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get qty => $composableBuilder(
      column: $table.qty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get rate => $composableBuilder(
      column: $table.rate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get disPercent => $composableBuilder(
      column: $table.disPercent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get disAmount => $composableBuilder(
      column: $table.disAmount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get taxPercent => $composableBuilder(
      column: $table.taxPercent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get taxAmount => $composableBuilder(
      column: $table.taxAmount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lineNumber => $composableBuilder(
      column: $table.lineNumber, builder: (column) => ColumnOrderings(column));
}

class $$CachedPurchaseLineItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedPurchaseLineItemsTable> {
  $$CachedPurchaseLineItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get purchaseBillId => $composableBuilder(
      column: $table.purchaseBillId, builder: (column) => column);

  GeneratedColumn<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => column);

  GeneratedColumn<String> get batchNo =>
      $composableBuilder(column: $table.batchNo, builder: (column) => column);

  GeneratedColumn<String> get packing =>
      $composableBuilder(column: $table.packing, builder: (column) => column);

  GeneratedColumn<int> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<double> get rate =>
      $composableBuilder(column: $table.rate, builder: (column) => column);

  GeneratedColumn<double> get disPercent => $composableBuilder(
      column: $table.disPercent, builder: (column) => column);

  GeneratedColumn<double> get disAmount =>
      $composableBuilder(column: $table.disAmount, builder: (column) => column);

  GeneratedColumn<double> get taxPercent => $composableBuilder(
      column: $table.taxPercent, builder: (column) => column);

  GeneratedColumn<double> get taxAmount =>
      $composableBuilder(column: $table.taxAmount, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<int> get lineNumber => $composableBuilder(
      column: $table.lineNumber, builder: (column) => column);
}

class $$CachedPurchaseLineItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedPurchaseLineItemsTable,
    CachedPurchaseLineItem,
    $$CachedPurchaseLineItemsTableFilterComposer,
    $$CachedPurchaseLineItemsTableOrderingComposer,
    $$CachedPurchaseLineItemsTableAnnotationComposer,
    $$CachedPurchaseLineItemsTableCreateCompanionBuilder,
    $$CachedPurchaseLineItemsTableUpdateCompanionBuilder,
    (
      CachedPurchaseLineItem,
      BaseReferences<_$AppDatabase, $CachedPurchaseLineItemsTable,
          CachedPurchaseLineItem>
    ),
    CachedPurchaseLineItem,
    PrefetchHooks Function()> {
  $$CachedPurchaseLineItemsTableTableManager(
      _$AppDatabase db, $CachedPurchaseLineItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedPurchaseLineItemsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedPurchaseLineItemsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedPurchaseLineItemsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> purchaseBillId = const Value.absent(),
            Value<String> materialId = const Value.absent(),
            Value<String> batchNo = const Value.absent(),
            Value<String?> packing = const Value.absent(),
            Value<int> qty = const Value.absent(),
            Value<double> rate = const Value.absent(),
            Value<double> disPercent = const Value.absent(),
            Value<double> disAmount = const Value.absent(),
            Value<double> taxPercent = const Value.absent(),
            Value<double> taxAmount = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<int> lineNumber = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedPurchaseLineItemsCompanion(
            id: id,
            purchaseBillId: purchaseBillId,
            materialId: materialId,
            batchNo: batchNo,
            packing: packing,
            qty: qty,
            rate: rate,
            disPercent: disPercent,
            disAmount: disAmount,
            taxPercent: taxPercent,
            taxAmount: taxAmount,
            amount: amount,
            lineNumber: lineNumber,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String purchaseBillId,
            required String materialId,
            required String batchNo,
            Value<String?> packing = const Value.absent(),
            required int qty,
            required double rate,
            required double disPercent,
            required double disAmount,
            required double taxPercent,
            required double taxAmount,
            required double amount,
            required int lineNumber,
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedPurchaseLineItemsCompanion.insert(
            id: id,
            purchaseBillId: purchaseBillId,
            materialId: materialId,
            batchNo: batchNo,
            packing: packing,
            qty: qty,
            rate: rate,
            disPercent: disPercent,
            disAmount: disAmount,
            taxPercent: taxPercent,
            taxAmount: taxAmount,
            amount: amount,
            lineNumber: lineNumber,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedPurchaseLineItemsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $CachedPurchaseLineItemsTable,
        CachedPurchaseLineItem,
        $$CachedPurchaseLineItemsTableFilterComposer,
        $$CachedPurchaseLineItemsTableOrderingComposer,
        $$CachedPurchaseLineItemsTableAnnotationComposer,
        $$CachedPurchaseLineItemsTableCreateCompanionBuilder,
        $$CachedPurchaseLineItemsTableUpdateCompanionBuilder,
        (
          CachedPurchaseLineItem,
          BaseReferences<_$AppDatabase, $CachedPurchaseLineItemsTable,
              CachedPurchaseLineItem>
        ),
        CachedPurchaseLineItem,
        PrefetchHooks Function()>;
typedef $$CachedSaleLineItemsTableCreateCompanionBuilder
    = CachedSaleLineItemsCompanion Function({
  required String id,
  required String salesBillId,
  Value<String?> materialId,
  required String barcodeNo,
  required String materialType,
  required String materialName,
  Value<String?> batchNo,
  Value<String?> packing,
  required int quantity,
  Value<int> qtyCase,
  required double rate,
  required double discountPercent,
  required double discountAmount,
  required double taxPercent,
  required double taxAmount,
  required double amount,
  required int lineNumber,
  Value<int> rowid,
});
typedef $$CachedSaleLineItemsTableUpdateCompanionBuilder
    = CachedSaleLineItemsCompanion Function({
  Value<String> id,
  Value<String> salesBillId,
  Value<String?> materialId,
  Value<String> barcodeNo,
  Value<String> materialType,
  Value<String> materialName,
  Value<String?> batchNo,
  Value<String?> packing,
  Value<int> quantity,
  Value<int> qtyCase,
  Value<double> rate,
  Value<double> discountPercent,
  Value<double> discountAmount,
  Value<double> taxPercent,
  Value<double> taxAmount,
  Value<double> amount,
  Value<int> lineNumber,
  Value<int> rowid,
});

class $$CachedSaleLineItemsTableFilterComposer
    extends Composer<_$AppDatabase, $CachedSaleLineItemsTable> {
  $$CachedSaleLineItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get salesBillId => $composableBuilder(
      column: $table.salesBillId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get barcodeNo => $composableBuilder(
      column: $table.barcodeNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get materialType => $composableBuilder(
      column: $table.materialType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get materialName => $composableBuilder(
      column: $table.materialName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get batchNo => $composableBuilder(
      column: $table.batchNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get packing => $composableBuilder(
      column: $table.packing, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get qtyCase => $composableBuilder(
      column: $table.qtyCase, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get rate => $composableBuilder(
      column: $table.rate, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get discountPercent => $composableBuilder(
      column: $table.discountPercent,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get discountAmount => $composableBuilder(
      column: $table.discountAmount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get taxPercent => $composableBuilder(
      column: $table.taxPercent, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get taxAmount => $composableBuilder(
      column: $table.taxAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lineNumber => $composableBuilder(
      column: $table.lineNumber, builder: (column) => ColumnFilters(column));
}

class $$CachedSaleLineItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedSaleLineItemsTable> {
  $$CachedSaleLineItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get salesBillId => $composableBuilder(
      column: $table.salesBillId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get barcodeNo => $composableBuilder(
      column: $table.barcodeNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get materialType => $composableBuilder(
      column: $table.materialType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get materialName => $composableBuilder(
      column: $table.materialName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get batchNo => $composableBuilder(
      column: $table.batchNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get packing => $composableBuilder(
      column: $table.packing, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get qtyCase => $composableBuilder(
      column: $table.qtyCase, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get rate => $composableBuilder(
      column: $table.rate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get discountPercent => $composableBuilder(
      column: $table.discountPercent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get discountAmount => $composableBuilder(
      column: $table.discountAmount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get taxPercent => $composableBuilder(
      column: $table.taxPercent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get taxAmount => $composableBuilder(
      column: $table.taxAmount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lineNumber => $composableBuilder(
      column: $table.lineNumber, builder: (column) => ColumnOrderings(column));
}

class $$CachedSaleLineItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedSaleLineItemsTable> {
  $$CachedSaleLineItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get salesBillId => $composableBuilder(
      column: $table.salesBillId, builder: (column) => column);

  GeneratedColumn<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => column);

  GeneratedColumn<String> get barcodeNo =>
      $composableBuilder(column: $table.barcodeNo, builder: (column) => column);

  GeneratedColumn<String> get materialType => $composableBuilder(
      column: $table.materialType, builder: (column) => column);

  GeneratedColumn<String> get materialName => $composableBuilder(
      column: $table.materialName, builder: (column) => column);

  GeneratedColumn<String> get batchNo =>
      $composableBuilder(column: $table.batchNo, builder: (column) => column);

  GeneratedColumn<String> get packing =>
      $composableBuilder(column: $table.packing, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get qtyCase =>
      $composableBuilder(column: $table.qtyCase, builder: (column) => column);

  GeneratedColumn<double> get rate =>
      $composableBuilder(column: $table.rate, builder: (column) => column);

  GeneratedColumn<double> get discountPercent => $composableBuilder(
      column: $table.discountPercent, builder: (column) => column);

  GeneratedColumn<double> get discountAmount => $composableBuilder(
      column: $table.discountAmount, builder: (column) => column);

  GeneratedColumn<double> get taxPercent => $composableBuilder(
      column: $table.taxPercent, builder: (column) => column);

  GeneratedColumn<double> get taxAmount =>
      $composableBuilder(column: $table.taxAmount, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<int> get lineNumber => $composableBuilder(
      column: $table.lineNumber, builder: (column) => column);
}

class $$CachedSaleLineItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedSaleLineItemsTable,
    CachedSaleLineItem,
    $$CachedSaleLineItemsTableFilterComposer,
    $$CachedSaleLineItemsTableOrderingComposer,
    $$CachedSaleLineItemsTableAnnotationComposer,
    $$CachedSaleLineItemsTableCreateCompanionBuilder,
    $$CachedSaleLineItemsTableUpdateCompanionBuilder,
    (
      CachedSaleLineItem,
      BaseReferences<_$AppDatabase, $CachedSaleLineItemsTable,
          CachedSaleLineItem>
    ),
    CachedSaleLineItem,
    PrefetchHooks Function()> {
  $$CachedSaleLineItemsTableTableManager(
      _$AppDatabase db, $CachedSaleLineItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedSaleLineItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedSaleLineItemsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedSaleLineItemsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> salesBillId = const Value.absent(),
            Value<String?> materialId = const Value.absent(),
            Value<String> barcodeNo = const Value.absent(),
            Value<String> materialType = const Value.absent(),
            Value<String> materialName = const Value.absent(),
            Value<String?> batchNo = const Value.absent(),
            Value<String?> packing = const Value.absent(),
            Value<int> quantity = const Value.absent(),
            Value<int> qtyCase = const Value.absent(),
            Value<double> rate = const Value.absent(),
            Value<double> discountPercent = const Value.absent(),
            Value<double> discountAmount = const Value.absent(),
            Value<double> taxPercent = const Value.absent(),
            Value<double> taxAmount = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<int> lineNumber = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedSaleLineItemsCompanion(
            id: id,
            salesBillId: salesBillId,
            materialId: materialId,
            barcodeNo: barcodeNo,
            materialType: materialType,
            materialName: materialName,
            batchNo: batchNo,
            packing: packing,
            quantity: quantity,
            qtyCase: qtyCase,
            rate: rate,
            discountPercent: discountPercent,
            discountAmount: discountAmount,
            taxPercent: taxPercent,
            taxAmount: taxAmount,
            amount: amount,
            lineNumber: lineNumber,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String salesBillId,
            Value<String?> materialId = const Value.absent(),
            required String barcodeNo,
            required String materialType,
            required String materialName,
            Value<String?> batchNo = const Value.absent(),
            Value<String?> packing = const Value.absent(),
            required int quantity,
            Value<int> qtyCase = const Value.absent(),
            required double rate,
            required double discountPercent,
            required double discountAmount,
            required double taxPercent,
            required double taxAmount,
            required double amount,
            required int lineNumber,
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedSaleLineItemsCompanion.insert(
            id: id,
            salesBillId: salesBillId,
            materialId: materialId,
            barcodeNo: barcodeNo,
            materialType: materialType,
            materialName: materialName,
            batchNo: batchNo,
            packing: packing,
            quantity: quantity,
            qtyCase: qtyCase,
            rate: rate,
            discountPercent: discountPercent,
            discountAmount: discountAmount,
            taxPercent: taxPercent,
            taxAmount: taxAmount,
            amount: amount,
            lineNumber: lineNumber,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedSaleLineItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedSaleLineItemsTable,
    CachedSaleLineItem,
    $$CachedSaleLineItemsTableFilterComposer,
    $$CachedSaleLineItemsTableOrderingComposer,
    $$CachedSaleLineItemsTableAnnotationComposer,
    $$CachedSaleLineItemsTableCreateCompanionBuilder,
    $$CachedSaleLineItemsTableUpdateCompanionBuilder,
    (
      CachedSaleLineItem,
      BaseReferences<_$AppDatabase, $CachedSaleLineItemsTable,
          CachedSaleLineItem>
    ),
    CachedSaleLineItem,
    PrefetchHooks Function()>;
typedef $$CachedLicenseHoldersTableCreateCompanionBuilder
    = CachedLicenseHoldersCompanion Function({
  required String id,
  required String permitNo,
  required String name,
  Value<String?> issuedDate,
  Value<String?> expiryDate,
  Value<String?> whereGranted,
  Value<String?> city,
  Value<String> validity,
  Value<String?> address,
  Value<String?> contactNo,
  Value<String?> remark,
  Value<String> category,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$CachedLicenseHoldersTableUpdateCompanionBuilder
    = CachedLicenseHoldersCompanion Function({
  Value<String> id,
  Value<String> permitNo,
  Value<String> name,
  Value<String?> issuedDate,
  Value<String?> expiryDate,
  Value<String?> whereGranted,
  Value<String?> city,
  Value<String> validity,
  Value<String?> address,
  Value<String?> contactNo,
  Value<String?> remark,
  Value<String> category,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$CachedLicenseHoldersTableFilterComposer
    extends Composer<_$AppDatabase, $CachedLicenseHoldersTable> {
  $$CachedLicenseHoldersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get permitNo => $composableBuilder(
      column: $table.permitNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get issuedDate => $composableBuilder(
      column: $table.issuedDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get expiryDate => $composableBuilder(
      column: $table.expiryDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get whereGranted => $composableBuilder(
      column: $table.whereGranted, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get city => $composableBuilder(
      column: $table.city, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get validity => $composableBuilder(
      column: $table.validity, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contactNo => $composableBuilder(
      column: $table.contactNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get remark => $composableBuilder(
      column: $table.remark, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$CachedLicenseHoldersTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedLicenseHoldersTable> {
  $$CachedLicenseHoldersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get permitNo => $composableBuilder(
      column: $table.permitNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get issuedDate => $composableBuilder(
      column: $table.issuedDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get expiryDate => $composableBuilder(
      column: $table.expiryDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get whereGranted => $composableBuilder(
      column: $table.whereGranted,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get city => $composableBuilder(
      column: $table.city, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get validity => $composableBuilder(
      column: $table.validity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contactNo => $composableBuilder(
      column: $table.contactNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remark => $composableBuilder(
      column: $table.remark, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CachedLicenseHoldersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedLicenseHoldersTable> {
  $$CachedLicenseHoldersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get permitNo =>
      $composableBuilder(column: $table.permitNo, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get issuedDate => $composableBuilder(
      column: $table.issuedDate, builder: (column) => column);

  GeneratedColumn<String> get expiryDate => $composableBuilder(
      column: $table.expiryDate, builder: (column) => column);

  GeneratedColumn<String> get whereGranted => $composableBuilder(
      column: $table.whereGranted, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get validity =>
      $composableBuilder(column: $table.validity, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get contactNo =>
      $composableBuilder(column: $table.contactNo, builder: (column) => column);

  GeneratedColumn<String> get remark =>
      $composableBuilder(column: $table.remark, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CachedLicenseHoldersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedLicenseHoldersTable,
    CachedLicenseHolder,
    $$CachedLicenseHoldersTableFilterComposer,
    $$CachedLicenseHoldersTableOrderingComposer,
    $$CachedLicenseHoldersTableAnnotationComposer,
    $$CachedLicenseHoldersTableCreateCompanionBuilder,
    $$CachedLicenseHoldersTableUpdateCompanionBuilder,
    (
      CachedLicenseHolder,
      BaseReferences<_$AppDatabase, $CachedLicenseHoldersTable,
          CachedLicenseHolder>
    ),
    CachedLicenseHolder,
    PrefetchHooks Function()> {
  $$CachedLicenseHoldersTableTableManager(
      _$AppDatabase db, $CachedLicenseHoldersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedLicenseHoldersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedLicenseHoldersTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedLicenseHoldersTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> permitNo = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> issuedDate = const Value.absent(),
            Value<String?> expiryDate = const Value.absent(),
            Value<String?> whereGranted = const Value.absent(),
            Value<String?> city = const Value.absent(),
            Value<String> validity = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> contactNo = const Value.absent(),
            Value<String?> remark = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedLicenseHoldersCompanion(
            id: id,
            permitNo: permitNo,
            name: name,
            issuedDate: issuedDate,
            expiryDate: expiryDate,
            whereGranted: whereGranted,
            city: city,
            validity: validity,
            address: address,
            contactNo: contactNo,
            remark: remark,
            category: category,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String permitNo,
            required String name,
            Value<String?> issuedDate = const Value.absent(),
            Value<String?> expiryDate = const Value.absent(),
            Value<String?> whereGranted = const Value.absent(),
            Value<String?> city = const Value.absent(),
            Value<String> validity = const Value.absent(),
            Value<String?> address = const Value.absent(),
            Value<String?> contactNo = const Value.absent(),
            Value<String?> remark = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedLicenseHoldersCompanion.insert(
            id: id,
            permitNo: permitNo,
            name: name,
            issuedDate: issuedDate,
            expiryDate: expiryDate,
            whereGranted: whereGranted,
            city: city,
            validity: validity,
            address: address,
            contactNo: contactNo,
            remark: remark,
            category: category,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedLicenseHoldersTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $CachedLicenseHoldersTable,
        CachedLicenseHolder,
        $$CachedLicenseHoldersTableFilterComposer,
        $$CachedLicenseHoldersTableOrderingComposer,
        $$CachedLicenseHoldersTableAnnotationComposer,
        $$CachedLicenseHoldersTableCreateCompanionBuilder,
        $$CachedLicenseHoldersTableUpdateCompanionBuilder,
        (
          CachedLicenseHolder,
          BaseReferences<_$AppDatabase, $CachedLicenseHoldersTable,
              CachedLicenseHolder>
        ),
        CachedLicenseHolder,
        PrefetchHooks Function()>;
typedef $$AppSettingsTableCreateCompanionBuilder = AppSettingsCompanion
    Function({
  required String key,
  required String value,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$AppSettingsTableUpdateCompanionBuilder = AppSettingsCompanion
    Function({
  Value<String> key,
  Value<String> value,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppSettingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AppSettingsTable,
    AppSetting,
    $$AppSettingsTableFilterComposer,
    $$AppSettingsTableOrderingComposer,
    $$AppSettingsTableAnnotationComposer,
    $$AppSettingsTableCreateCompanionBuilder,
    $$AppSettingsTableUpdateCompanionBuilder,
    (AppSetting, BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>),
    AppSetting,
    PrefetchHooks Function()> {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppSettingsCompanion(
            key: key,
            value: value,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppSettingsCompanion.insert(
            key: key,
            value: value,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AppSettingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AppSettingsTable,
    AppSetting,
    $$AppSettingsTableFilterComposer,
    $$AppSettingsTableOrderingComposer,
    $$AppSettingsTableAnnotationComposer,
    $$AppSettingsTableCreateCompanionBuilder,
    $$AppSettingsTableUpdateCompanionBuilder,
    (AppSetting, BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>),
    AppSetting,
    PrefetchHooks Function()>;
typedef $$AppUsersTableCreateCompanionBuilder = AppUsersCompanion Function({
  required String id,
  required String username,
  required String displayName,
  required String role,
  required String passwordHash,
  Value<bool> isActive,
  Value<bool> mustChangePassword,
  Value<DateTime?> lastLoginAt,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$AppUsersTableUpdateCompanionBuilder = AppUsersCompanion Function({
  Value<String> id,
  Value<String> username,
  Value<String> displayName,
  Value<String> role,
  Value<String> passwordHash,
  Value<bool> isActive,
  Value<bool> mustChangePassword,
  Value<DateTime?> lastLoginAt,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$AppUsersTableFilterComposer
    extends Composer<_$AppDatabase, $AppUsersTable> {
  $$AppUsersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get username => $composableBuilder(
      column: $table.username, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get role => $composableBuilder(
      column: $table.role, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get passwordHash => $composableBuilder(
      column: $table.passwordHash, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get mustChangePassword => $composableBuilder(
      column: $table.mustChangePassword,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastLoginAt => $composableBuilder(
      column: $table.lastLoginAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$AppUsersTableOrderingComposer
    extends Composer<_$AppDatabase, $AppUsersTable> {
  $$AppUsersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get username => $composableBuilder(
      column: $table.username, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get role => $composableBuilder(
      column: $table.role, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get passwordHash => $composableBuilder(
      column: $table.passwordHash,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get mustChangePassword => $composableBuilder(
      column: $table.mustChangePassword,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastLoginAt => $composableBuilder(
      column: $table.lastLoginAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$AppUsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppUsersTable> {
  $$AppUsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get passwordHash => $composableBuilder(
      column: $table.passwordHash, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<bool> get mustChangePassword => $composableBuilder(
      column: $table.mustChangePassword, builder: (column) => column);

  GeneratedColumn<DateTime> get lastLoginAt => $composableBuilder(
      column: $table.lastLoginAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppUsersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AppUsersTable,
    AppUserRow,
    $$AppUsersTableFilterComposer,
    $$AppUsersTableOrderingComposer,
    $$AppUsersTableAnnotationComposer,
    $$AppUsersTableCreateCompanionBuilder,
    $$AppUsersTableUpdateCompanionBuilder,
    (AppUserRow, BaseReferences<_$AppDatabase, $AppUsersTable, AppUserRow>),
    AppUserRow,
    PrefetchHooks Function()> {
  $$AppUsersTableTableManager(_$AppDatabase db, $AppUsersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppUsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppUsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppUsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> username = const Value.absent(),
            Value<String> displayName = const Value.absent(),
            Value<String> role = const Value.absent(),
            Value<String> passwordHash = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<bool> mustChangePassword = const Value.absent(),
            Value<DateTime?> lastLoginAt = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppUsersCompanion(
            id: id,
            username: username,
            displayName: displayName,
            role: role,
            passwordHash: passwordHash,
            isActive: isActive,
            mustChangePassword: mustChangePassword,
            lastLoginAt: lastLoginAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String username,
            required String displayName,
            required String role,
            required String passwordHash,
            Value<bool> isActive = const Value.absent(),
            Value<bool> mustChangePassword = const Value.absent(),
            Value<DateTime?> lastLoginAt = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AppUsersCompanion.insert(
            id: id,
            username: username,
            displayName: displayName,
            role: role,
            passwordHash: passwordHash,
            isActive: isActive,
            mustChangePassword: mustChangePassword,
            lastLoginAt: lastLoginAt,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AppUsersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AppUsersTable,
    AppUserRow,
    $$AppUsersTableFilterComposer,
    $$AppUsersTableOrderingComposer,
    $$AppUsersTableAnnotationComposer,
    $$AppUsersTableCreateCompanionBuilder,
    $$AppUsersTableUpdateCompanionBuilder,
    (AppUserRow, BaseReferences<_$AppDatabase, $AppUsersTable, AppUserRow>),
    AppUserRow,
    PrefetchHooks Function()>;
typedef $$SalesReturnEntriesTableCreateCompanionBuilder
    = SalesReturnEntriesCompanion Function({
  required String id,
  required String salesBillId,
  required String billNo,
  required int lineNumber,
  Value<String?> materialId,
  required String barcodeNo,
  required String materialName,
  required int quantity,
  required double rate,
  required double amount,
  Value<bool> isFullBillReturn,
  Value<String?> returnedBy,
  Value<String?> deviceId,
  required DateTime returnedAt,
  Value<int> rowid,
});
typedef $$SalesReturnEntriesTableUpdateCompanionBuilder
    = SalesReturnEntriesCompanion Function({
  Value<String> id,
  Value<String> salesBillId,
  Value<String> billNo,
  Value<int> lineNumber,
  Value<String?> materialId,
  Value<String> barcodeNo,
  Value<String> materialName,
  Value<int> quantity,
  Value<double> rate,
  Value<double> amount,
  Value<bool> isFullBillReturn,
  Value<String?> returnedBy,
  Value<String?> deviceId,
  Value<DateTime> returnedAt,
  Value<int> rowid,
});

class $$SalesReturnEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SalesReturnEntriesTable> {
  $$SalesReturnEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get salesBillId => $composableBuilder(
      column: $table.salesBillId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get billNo => $composableBuilder(
      column: $table.billNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lineNumber => $composableBuilder(
      column: $table.lineNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get barcodeNo => $composableBuilder(
      column: $table.barcodeNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get materialName => $composableBuilder(
      column: $table.materialName, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get rate => $composableBuilder(
      column: $table.rate, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isFullBillReturn => $composableBuilder(
      column: $table.isFullBillReturn,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get returnedBy => $composableBuilder(
      column: $table.returnedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get returnedAt => $composableBuilder(
      column: $table.returnedAt, builder: (column) => ColumnFilters(column));
}

class $$SalesReturnEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SalesReturnEntriesTable> {
  $$SalesReturnEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get salesBillId => $composableBuilder(
      column: $table.salesBillId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get billNo => $composableBuilder(
      column: $table.billNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lineNumber => $composableBuilder(
      column: $table.lineNumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get barcodeNo => $composableBuilder(
      column: $table.barcodeNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get materialName => $composableBuilder(
      column: $table.materialName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get rate => $composableBuilder(
      column: $table.rate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isFullBillReturn => $composableBuilder(
      column: $table.isFullBillReturn,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get returnedBy => $composableBuilder(
      column: $table.returnedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get returnedAt => $composableBuilder(
      column: $table.returnedAt, builder: (column) => ColumnOrderings(column));
}

class $$SalesReturnEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalesReturnEntriesTable> {
  $$SalesReturnEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get salesBillId => $composableBuilder(
      column: $table.salesBillId, builder: (column) => column);

  GeneratedColumn<String> get billNo =>
      $composableBuilder(column: $table.billNo, builder: (column) => column);

  GeneratedColumn<int> get lineNumber => $composableBuilder(
      column: $table.lineNumber, builder: (column) => column);

  GeneratedColumn<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => column);

  GeneratedColumn<String> get barcodeNo =>
      $composableBuilder(column: $table.barcodeNo, builder: (column) => column);

  GeneratedColumn<String> get materialName => $composableBuilder(
      column: $table.materialName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get rate =>
      $composableBuilder(column: $table.rate, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<bool> get isFullBillReturn => $composableBuilder(
      column: $table.isFullBillReturn, builder: (column) => column);

  GeneratedColumn<String> get returnedBy => $composableBuilder(
      column: $table.returnedBy, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get returnedAt => $composableBuilder(
      column: $table.returnedAt, builder: (column) => column);
}

class $$SalesReturnEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SalesReturnEntriesTable,
    SalesReturnEntry,
    $$SalesReturnEntriesTableFilterComposer,
    $$SalesReturnEntriesTableOrderingComposer,
    $$SalesReturnEntriesTableAnnotationComposer,
    $$SalesReturnEntriesTableCreateCompanionBuilder,
    $$SalesReturnEntriesTableUpdateCompanionBuilder,
    (
      SalesReturnEntry,
      BaseReferences<_$AppDatabase, $SalesReturnEntriesTable, SalesReturnEntry>
    ),
    SalesReturnEntry,
    PrefetchHooks Function()> {
  $$SalesReturnEntriesTableTableManager(
      _$AppDatabase db, $SalesReturnEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalesReturnEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalesReturnEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalesReturnEntriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> salesBillId = const Value.absent(),
            Value<String> billNo = const Value.absent(),
            Value<int> lineNumber = const Value.absent(),
            Value<String?> materialId = const Value.absent(),
            Value<String> barcodeNo = const Value.absent(),
            Value<String> materialName = const Value.absent(),
            Value<int> quantity = const Value.absent(),
            Value<double> rate = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<bool> isFullBillReturn = const Value.absent(),
            Value<String?> returnedBy = const Value.absent(),
            Value<String?> deviceId = const Value.absent(),
            Value<DateTime> returnedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SalesReturnEntriesCompanion(
            id: id,
            salesBillId: salesBillId,
            billNo: billNo,
            lineNumber: lineNumber,
            materialId: materialId,
            barcodeNo: barcodeNo,
            materialName: materialName,
            quantity: quantity,
            rate: rate,
            amount: amount,
            isFullBillReturn: isFullBillReturn,
            returnedBy: returnedBy,
            deviceId: deviceId,
            returnedAt: returnedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String salesBillId,
            required String billNo,
            required int lineNumber,
            Value<String?> materialId = const Value.absent(),
            required String barcodeNo,
            required String materialName,
            required int quantity,
            required double rate,
            required double amount,
            Value<bool> isFullBillReturn = const Value.absent(),
            Value<String?> returnedBy = const Value.absent(),
            Value<String?> deviceId = const Value.absent(),
            required DateTime returnedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              SalesReturnEntriesCompanion.insert(
            id: id,
            salesBillId: salesBillId,
            billNo: billNo,
            lineNumber: lineNumber,
            materialId: materialId,
            barcodeNo: barcodeNo,
            materialName: materialName,
            quantity: quantity,
            rate: rate,
            amount: amount,
            isFullBillReturn: isFullBillReturn,
            returnedBy: returnedBy,
            deviceId: deviceId,
            returnedAt: returnedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SalesReturnEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SalesReturnEntriesTable,
    SalesReturnEntry,
    $$SalesReturnEntriesTableFilterComposer,
    $$SalesReturnEntriesTableOrderingComposer,
    $$SalesReturnEntriesTableAnnotationComposer,
    $$SalesReturnEntriesTableCreateCompanionBuilder,
    $$SalesReturnEntriesTableUpdateCompanionBuilder,
    (
      SalesReturnEntry,
      BaseReferences<_$AppDatabase, $SalesReturnEntriesTable, SalesReturnEntry>
    ),
    SalesReturnEntry,
    PrefetchHooks Function()>;
typedef $$PurchaseReturnEntriesTableCreateCompanionBuilder
    = PurchaseReturnEntriesCompanion Function({
  required String id,
  required String purchaseBillId,
  Value<String?> billNo,
  required String supplierId,
  required int lineNumber,
  required String materialId,
  required String batchNo,
  required int quantity,
  required double rate,
  required double amount,
  Value<bool> isFullBillReturn,
  Value<String?> returnedBy,
  Value<String?> deviceId,
  required DateTime returnedAt,
  Value<int> rowid,
});
typedef $$PurchaseReturnEntriesTableUpdateCompanionBuilder
    = PurchaseReturnEntriesCompanion Function({
  Value<String> id,
  Value<String> purchaseBillId,
  Value<String?> billNo,
  Value<String> supplierId,
  Value<int> lineNumber,
  Value<String> materialId,
  Value<String> batchNo,
  Value<int> quantity,
  Value<double> rate,
  Value<double> amount,
  Value<bool> isFullBillReturn,
  Value<String?> returnedBy,
  Value<String?> deviceId,
  Value<DateTime> returnedAt,
  Value<int> rowid,
});

class $$PurchaseReturnEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $PurchaseReturnEntriesTable> {
  $$PurchaseReturnEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get purchaseBillId => $composableBuilder(
      column: $table.purchaseBillId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get billNo => $composableBuilder(
      column: $table.billNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get supplierId => $composableBuilder(
      column: $table.supplierId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lineNumber => $composableBuilder(
      column: $table.lineNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get batchNo => $composableBuilder(
      column: $table.batchNo, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get rate => $composableBuilder(
      column: $table.rate, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isFullBillReturn => $composableBuilder(
      column: $table.isFullBillReturn,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get returnedBy => $composableBuilder(
      column: $table.returnedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get returnedAt => $composableBuilder(
      column: $table.returnedAt, builder: (column) => ColumnFilters(column));
}

class $$PurchaseReturnEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $PurchaseReturnEntriesTable> {
  $$PurchaseReturnEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get purchaseBillId => $composableBuilder(
      column: $table.purchaseBillId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get billNo => $composableBuilder(
      column: $table.billNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get supplierId => $composableBuilder(
      column: $table.supplierId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lineNumber => $composableBuilder(
      column: $table.lineNumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get batchNo => $composableBuilder(
      column: $table.batchNo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get rate => $composableBuilder(
      column: $table.rate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isFullBillReturn => $composableBuilder(
      column: $table.isFullBillReturn,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get returnedBy => $composableBuilder(
      column: $table.returnedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceId => $composableBuilder(
      column: $table.deviceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get returnedAt => $composableBuilder(
      column: $table.returnedAt, builder: (column) => ColumnOrderings(column));
}

class $$PurchaseReturnEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PurchaseReturnEntriesTable> {
  $$PurchaseReturnEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get purchaseBillId => $composableBuilder(
      column: $table.purchaseBillId, builder: (column) => column);

  GeneratedColumn<String> get billNo =>
      $composableBuilder(column: $table.billNo, builder: (column) => column);

  GeneratedColumn<String> get supplierId => $composableBuilder(
      column: $table.supplierId, builder: (column) => column);

  GeneratedColumn<int> get lineNumber => $composableBuilder(
      column: $table.lineNumber, builder: (column) => column);

  GeneratedColumn<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => column);

  GeneratedColumn<String> get batchNo =>
      $composableBuilder(column: $table.batchNo, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get rate =>
      $composableBuilder(column: $table.rate, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<bool> get isFullBillReturn => $composableBuilder(
      column: $table.isFullBillReturn, builder: (column) => column);

  GeneratedColumn<String> get returnedBy => $composableBuilder(
      column: $table.returnedBy, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get returnedAt => $composableBuilder(
      column: $table.returnedAt, builder: (column) => column);
}

class $$PurchaseReturnEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PurchaseReturnEntriesTable,
    PurchaseReturnEntry,
    $$PurchaseReturnEntriesTableFilterComposer,
    $$PurchaseReturnEntriesTableOrderingComposer,
    $$PurchaseReturnEntriesTableAnnotationComposer,
    $$PurchaseReturnEntriesTableCreateCompanionBuilder,
    $$PurchaseReturnEntriesTableUpdateCompanionBuilder,
    (
      PurchaseReturnEntry,
      BaseReferences<_$AppDatabase, $PurchaseReturnEntriesTable,
          PurchaseReturnEntry>
    ),
    PurchaseReturnEntry,
    PrefetchHooks Function()> {
  $$PurchaseReturnEntriesTableTableManager(
      _$AppDatabase db, $PurchaseReturnEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PurchaseReturnEntriesTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$PurchaseReturnEntriesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PurchaseReturnEntriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> purchaseBillId = const Value.absent(),
            Value<String?> billNo = const Value.absent(),
            Value<String> supplierId = const Value.absent(),
            Value<int> lineNumber = const Value.absent(),
            Value<String> materialId = const Value.absent(),
            Value<String> batchNo = const Value.absent(),
            Value<int> quantity = const Value.absent(),
            Value<double> rate = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<bool> isFullBillReturn = const Value.absent(),
            Value<String?> returnedBy = const Value.absent(),
            Value<String?> deviceId = const Value.absent(),
            Value<DateTime> returnedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PurchaseReturnEntriesCompanion(
            id: id,
            purchaseBillId: purchaseBillId,
            billNo: billNo,
            supplierId: supplierId,
            lineNumber: lineNumber,
            materialId: materialId,
            batchNo: batchNo,
            quantity: quantity,
            rate: rate,
            amount: amount,
            isFullBillReturn: isFullBillReturn,
            returnedBy: returnedBy,
            deviceId: deviceId,
            returnedAt: returnedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String purchaseBillId,
            Value<String?> billNo = const Value.absent(),
            required String supplierId,
            required int lineNumber,
            required String materialId,
            required String batchNo,
            required int quantity,
            required double rate,
            required double amount,
            Value<bool> isFullBillReturn = const Value.absent(),
            Value<String?> returnedBy = const Value.absent(),
            Value<String?> deviceId = const Value.absent(),
            required DateTime returnedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              PurchaseReturnEntriesCompanion.insert(
            id: id,
            purchaseBillId: purchaseBillId,
            billNo: billNo,
            supplierId: supplierId,
            lineNumber: lineNumber,
            materialId: materialId,
            batchNo: batchNo,
            quantity: quantity,
            rate: rate,
            amount: amount,
            isFullBillReturn: isFullBillReturn,
            returnedBy: returnedBy,
            deviceId: deviceId,
            returnedAt: returnedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PurchaseReturnEntriesTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $PurchaseReturnEntriesTable,
        PurchaseReturnEntry,
        $$PurchaseReturnEntriesTableFilterComposer,
        $$PurchaseReturnEntriesTableOrderingComposer,
        $$PurchaseReturnEntriesTableAnnotationComposer,
        $$PurchaseReturnEntriesTableCreateCompanionBuilder,
        $$PurchaseReturnEntriesTableUpdateCompanionBuilder,
        (
          PurchaseReturnEntry,
          BaseReferences<_$AppDatabase, $PurchaseReturnEntriesTable,
              PurchaseReturnEntry>
        ),
        PurchaseReturnEntry,
        PrefetchHooks Function()>;
typedef $$StockPlacesTableCreateCompanionBuilder = StockPlacesCompanion
    Function({
  required String id,
  required String name,
  required int rank,
  Value<int> rowid,
});
typedef $$StockPlacesTableUpdateCompanionBuilder = StockPlacesCompanion
    Function({
  Value<String> id,
  Value<String> name,
  Value<int> rank,
  Value<int> rowid,
});

class $$StockPlacesTableFilterComposer
    extends Composer<_$AppDatabase, $StockPlacesTable> {
  $$StockPlacesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get rank => $composableBuilder(
      column: $table.rank, builder: (column) => ColumnFilters(column));
}

class $$StockPlacesTableOrderingComposer
    extends Composer<_$AppDatabase, $StockPlacesTable> {
  $$StockPlacesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get rank => $composableBuilder(
      column: $table.rank, builder: (column) => ColumnOrderings(column));
}

class $$StockPlacesTableAnnotationComposer
    extends Composer<_$AppDatabase, $StockPlacesTable> {
  $$StockPlacesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get rank =>
      $composableBuilder(column: $table.rank, builder: (column) => column);
}

class $$StockPlacesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StockPlacesTable,
    StockPlace,
    $$StockPlacesTableFilterComposer,
    $$StockPlacesTableOrderingComposer,
    $$StockPlacesTableAnnotationComposer,
    $$StockPlacesTableCreateCompanionBuilder,
    $$StockPlacesTableUpdateCompanionBuilder,
    (StockPlace, BaseReferences<_$AppDatabase, $StockPlacesTable, StockPlace>),
    StockPlace,
    PrefetchHooks Function()> {
  $$StockPlacesTableTableManager(_$AppDatabase db, $StockPlacesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StockPlacesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StockPlacesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StockPlacesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> rank = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StockPlacesCompanion(
            id: id,
            name: name,
            rank: rank,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required int rank,
            Value<int> rowid = const Value.absent(),
          }) =>
              StockPlacesCompanion.insert(
            id: id,
            name: name,
            rank: rank,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$StockPlacesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $StockPlacesTable,
    StockPlace,
    $$StockPlacesTableFilterComposer,
    $$StockPlacesTableOrderingComposer,
    $$StockPlacesTableAnnotationComposer,
    $$StockPlacesTableCreateCompanionBuilder,
    $$StockPlacesTableUpdateCompanionBuilder,
    (StockPlace, BaseReferences<_$AppDatabase, $StockPlacesTable, StockPlace>),
    StockPlace,
    PrefetchHooks Function()>;
typedef $$PlaceStocksTableCreateCompanionBuilder = PlaceStocksCompanion
    Function({
  required String placeId,
  required String materialId,
  required int qty,
  Value<int> rowid,
});
typedef $$PlaceStocksTableUpdateCompanionBuilder = PlaceStocksCompanion
    Function({
  Value<String> placeId,
  Value<String> materialId,
  Value<int> qty,
  Value<int> rowid,
});

class $$PlaceStocksTableFilterComposer
    extends Composer<_$AppDatabase, $PlaceStocksTable> {
  $$PlaceStocksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get placeId => $composableBuilder(
      column: $table.placeId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get qty => $composableBuilder(
      column: $table.qty, builder: (column) => ColumnFilters(column));
}

class $$PlaceStocksTableOrderingComposer
    extends Composer<_$AppDatabase, $PlaceStocksTable> {
  $$PlaceStocksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get placeId => $composableBuilder(
      column: $table.placeId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get qty => $composableBuilder(
      column: $table.qty, builder: (column) => ColumnOrderings(column));
}

class $$PlaceStocksTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlaceStocksTable> {
  $$PlaceStocksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get placeId =>
      $composableBuilder(column: $table.placeId, builder: (column) => column);

  GeneratedColumn<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => column);

  GeneratedColumn<int> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);
}

class $$PlaceStocksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PlaceStocksTable,
    PlaceStock,
    $$PlaceStocksTableFilterComposer,
    $$PlaceStocksTableOrderingComposer,
    $$PlaceStocksTableAnnotationComposer,
    $$PlaceStocksTableCreateCompanionBuilder,
    $$PlaceStocksTableUpdateCompanionBuilder,
    (PlaceStock, BaseReferences<_$AppDatabase, $PlaceStocksTable, PlaceStock>),
    PlaceStock,
    PrefetchHooks Function()> {
  $$PlaceStocksTableTableManager(_$AppDatabase db, $PlaceStocksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlaceStocksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlaceStocksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlaceStocksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> placeId = const Value.absent(),
            Value<String> materialId = const Value.absent(),
            Value<int> qty = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PlaceStocksCompanion(
            placeId: placeId,
            materialId: materialId,
            qty: qty,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String placeId,
            required String materialId,
            required int qty,
            Value<int> rowid = const Value.absent(),
          }) =>
              PlaceStocksCompanion.insert(
            placeId: placeId,
            materialId: materialId,
            qty: qty,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PlaceStocksTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PlaceStocksTable,
    PlaceStock,
    $$PlaceStocksTableFilterComposer,
    $$PlaceStocksTableOrderingComposer,
    $$PlaceStocksTableAnnotationComposer,
    $$PlaceStocksTableCreateCompanionBuilder,
    $$PlaceStocksTableUpdateCompanionBuilder,
    (PlaceStock, BaseReferences<_$AppDatabase, $PlaceStocksTable, PlaceStock>),
    PlaceStock,
    PrefetchHooks Function()>;
typedef $$StockTransfersTableCreateCompanionBuilder = StockTransfersCompanion
    Function({
  required String id,
  required String materialId,
  required String fromPlace,
  required String toPlace,
  required int qty,
  Value<String?> movedBy,
  required DateTime movedAt,
  Value<int> rowid,
});
typedef $$StockTransfersTableUpdateCompanionBuilder = StockTransfersCompanion
    Function({
  Value<String> id,
  Value<String> materialId,
  Value<String> fromPlace,
  Value<String> toPlace,
  Value<int> qty,
  Value<String?> movedBy,
  Value<DateTime> movedAt,
  Value<int> rowid,
});

class $$StockTransfersTableFilterComposer
    extends Composer<_$AppDatabase, $StockTransfersTable> {
  $$StockTransfersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fromPlace => $composableBuilder(
      column: $table.fromPlace, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get toPlace => $composableBuilder(
      column: $table.toPlace, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get qty => $composableBuilder(
      column: $table.qty, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get movedBy => $composableBuilder(
      column: $table.movedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get movedAt => $composableBuilder(
      column: $table.movedAt, builder: (column) => ColumnFilters(column));
}

class $$StockTransfersTableOrderingComposer
    extends Composer<_$AppDatabase, $StockTransfersTable> {
  $$StockTransfersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fromPlace => $composableBuilder(
      column: $table.fromPlace, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get toPlace => $composableBuilder(
      column: $table.toPlace, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get qty => $composableBuilder(
      column: $table.qty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get movedBy => $composableBuilder(
      column: $table.movedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get movedAt => $composableBuilder(
      column: $table.movedAt, builder: (column) => ColumnOrderings(column));
}

class $$StockTransfersTableAnnotationComposer
    extends Composer<_$AppDatabase, $StockTransfersTable> {
  $$StockTransfersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => column);

  GeneratedColumn<String> get fromPlace =>
      $composableBuilder(column: $table.fromPlace, builder: (column) => column);

  GeneratedColumn<String> get toPlace =>
      $composableBuilder(column: $table.toPlace, builder: (column) => column);

  GeneratedColumn<int> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<String> get movedBy =>
      $composableBuilder(column: $table.movedBy, builder: (column) => column);

  GeneratedColumn<DateTime> get movedAt =>
      $composableBuilder(column: $table.movedAt, builder: (column) => column);
}

class $$StockTransfersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StockTransfersTable,
    StockTransfer,
    $$StockTransfersTableFilterComposer,
    $$StockTransfersTableOrderingComposer,
    $$StockTransfersTableAnnotationComposer,
    $$StockTransfersTableCreateCompanionBuilder,
    $$StockTransfersTableUpdateCompanionBuilder,
    (
      StockTransfer,
      BaseReferences<_$AppDatabase, $StockTransfersTable, StockTransfer>
    ),
    StockTransfer,
    PrefetchHooks Function()> {
  $$StockTransfersTableTableManager(
      _$AppDatabase db, $StockTransfersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StockTransfersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StockTransfersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StockTransfersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> materialId = const Value.absent(),
            Value<String> fromPlace = const Value.absent(),
            Value<String> toPlace = const Value.absent(),
            Value<int> qty = const Value.absent(),
            Value<String?> movedBy = const Value.absent(),
            Value<DateTime> movedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StockTransfersCompanion(
            id: id,
            materialId: materialId,
            fromPlace: fromPlace,
            toPlace: toPlace,
            qty: qty,
            movedBy: movedBy,
            movedAt: movedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String materialId,
            required String fromPlace,
            required String toPlace,
            required int qty,
            Value<String?> movedBy = const Value.absent(),
            required DateTime movedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              StockTransfersCompanion.insert(
            id: id,
            materialId: materialId,
            fromPlace: fromPlace,
            toPlace: toPlace,
            qty: qty,
            movedBy: movedBy,
            movedAt: movedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$StockTransfersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $StockTransfersTable,
    StockTransfer,
    $$StockTransfersTableFilterComposer,
    $$StockTransfersTableOrderingComposer,
    $$StockTransfersTableAnnotationComposer,
    $$StockTransfersTableCreateCompanionBuilder,
    $$StockTransfersTableUpdateCompanionBuilder,
    (
      StockTransfer,
      BaseReferences<_$AppDatabase, $StockTransfersTable, StockTransfer>
    ),
    StockTransfer,
    PrefetchHooks Function()>;
typedef $$StockCountLinesTableCreateCompanionBuilder = StockCountLinesCompanion
    Function({
  required String countId,
  required String materialId,
  required String placeId,
  required String placeName,
  required int expected,
  required int counted,
  Value<String?> countedBy,
  required DateTime countedAt,
  Value<int> rowid,
});
typedef $$StockCountLinesTableUpdateCompanionBuilder = StockCountLinesCompanion
    Function({
  Value<String> countId,
  Value<String> materialId,
  Value<String> placeId,
  Value<String> placeName,
  Value<int> expected,
  Value<int> counted,
  Value<String?> countedBy,
  Value<DateTime> countedAt,
  Value<int> rowid,
});

class $$StockCountLinesTableFilterComposer
    extends Composer<_$AppDatabase, $StockCountLinesTable> {
  $$StockCountLinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get countId => $composableBuilder(
      column: $table.countId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get placeId => $composableBuilder(
      column: $table.placeId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get placeName => $composableBuilder(
      column: $table.placeName, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get expected => $composableBuilder(
      column: $table.expected, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get counted => $composableBuilder(
      column: $table.counted, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get countedBy => $composableBuilder(
      column: $table.countedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get countedAt => $composableBuilder(
      column: $table.countedAt, builder: (column) => ColumnFilters(column));
}

class $$StockCountLinesTableOrderingComposer
    extends Composer<_$AppDatabase, $StockCountLinesTable> {
  $$StockCountLinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get countId => $composableBuilder(
      column: $table.countId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get placeId => $composableBuilder(
      column: $table.placeId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get placeName => $composableBuilder(
      column: $table.placeName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get expected => $composableBuilder(
      column: $table.expected, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get counted => $composableBuilder(
      column: $table.counted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get countedBy => $composableBuilder(
      column: $table.countedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get countedAt => $composableBuilder(
      column: $table.countedAt, builder: (column) => ColumnOrderings(column));
}

class $$StockCountLinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $StockCountLinesTable> {
  $$StockCountLinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get countId =>
      $composableBuilder(column: $table.countId, builder: (column) => column);

  GeneratedColumn<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => column);

  GeneratedColumn<String> get placeId =>
      $composableBuilder(column: $table.placeId, builder: (column) => column);

  GeneratedColumn<String> get placeName =>
      $composableBuilder(column: $table.placeName, builder: (column) => column);

  GeneratedColumn<int> get expected =>
      $composableBuilder(column: $table.expected, builder: (column) => column);

  GeneratedColumn<int> get counted =>
      $composableBuilder(column: $table.counted, builder: (column) => column);

  GeneratedColumn<String> get countedBy =>
      $composableBuilder(column: $table.countedBy, builder: (column) => column);

  GeneratedColumn<DateTime> get countedAt =>
      $composableBuilder(column: $table.countedAt, builder: (column) => column);
}

class $$StockCountLinesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StockCountLinesTable,
    StockCountLine,
    $$StockCountLinesTableFilterComposer,
    $$StockCountLinesTableOrderingComposer,
    $$StockCountLinesTableAnnotationComposer,
    $$StockCountLinesTableCreateCompanionBuilder,
    $$StockCountLinesTableUpdateCompanionBuilder,
    (
      StockCountLine,
      BaseReferences<_$AppDatabase, $StockCountLinesTable, StockCountLine>
    ),
    StockCountLine,
    PrefetchHooks Function()> {
  $$StockCountLinesTableTableManager(
      _$AppDatabase db, $StockCountLinesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StockCountLinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StockCountLinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StockCountLinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> countId = const Value.absent(),
            Value<String> materialId = const Value.absent(),
            Value<String> placeId = const Value.absent(),
            Value<String> placeName = const Value.absent(),
            Value<int> expected = const Value.absent(),
            Value<int> counted = const Value.absent(),
            Value<String?> countedBy = const Value.absent(),
            Value<DateTime> countedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StockCountLinesCompanion(
            countId: countId,
            materialId: materialId,
            placeId: placeId,
            placeName: placeName,
            expected: expected,
            counted: counted,
            countedBy: countedBy,
            countedAt: countedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String countId,
            required String materialId,
            required String placeId,
            required String placeName,
            required int expected,
            required int counted,
            Value<String?> countedBy = const Value.absent(),
            required DateTime countedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              StockCountLinesCompanion.insert(
            countId: countId,
            materialId: materialId,
            placeId: placeId,
            placeName: placeName,
            expected: expected,
            counted: counted,
            countedBy: countedBy,
            countedAt: countedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$StockCountLinesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $StockCountLinesTable,
    StockCountLine,
    $$StockCountLinesTableFilterComposer,
    $$StockCountLinesTableOrderingComposer,
    $$StockCountLinesTableAnnotationComposer,
    $$StockCountLinesTableCreateCompanionBuilder,
    $$StockCountLinesTableUpdateCompanionBuilder,
    (
      StockCountLine,
      BaseReferences<_$AppDatabase, $StockCountLinesTable, StockCountLine>
    ),
    StockCountLine,
    PrefetchHooks Function()>;
typedef $$BreakageEntriesTableCreateCompanionBuilder = BreakageEntriesCompanion
    Function({
  required String id,
  required String materialId,
  required String materialName,
  Value<String> packing,
  required int quantity,
  Value<String?> note,
  Value<String?> recordedBy,
  required DateTime brokenAt,
  Value<int> rowid,
});
typedef $$BreakageEntriesTableUpdateCompanionBuilder = BreakageEntriesCompanion
    Function({
  Value<String> id,
  Value<String> materialId,
  Value<String> materialName,
  Value<String> packing,
  Value<int> quantity,
  Value<String?> note,
  Value<String?> recordedBy,
  Value<DateTime> brokenAt,
  Value<int> rowid,
});

class $$BreakageEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $BreakageEntriesTable> {
  $$BreakageEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get materialName => $composableBuilder(
      column: $table.materialName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get packing => $composableBuilder(
      column: $table.packing, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get recordedBy => $composableBuilder(
      column: $table.recordedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get brokenAt => $composableBuilder(
      column: $table.brokenAt, builder: (column) => ColumnFilters(column));
}

class $$BreakageEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $BreakageEntriesTable> {
  $$BreakageEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get materialName => $composableBuilder(
      column: $table.materialName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get packing => $composableBuilder(
      column: $table.packing, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get recordedBy => $composableBuilder(
      column: $table.recordedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get brokenAt => $composableBuilder(
      column: $table.brokenAt, builder: (column) => ColumnOrderings(column));
}

class $$BreakageEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BreakageEntriesTable> {
  $$BreakageEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get materialId => $composableBuilder(
      column: $table.materialId, builder: (column) => column);

  GeneratedColumn<String> get materialName => $composableBuilder(
      column: $table.materialName, builder: (column) => column);

  GeneratedColumn<String> get packing =>
      $composableBuilder(column: $table.packing, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get recordedBy => $composableBuilder(
      column: $table.recordedBy, builder: (column) => column);

  GeneratedColumn<DateTime> get brokenAt =>
      $composableBuilder(column: $table.brokenAt, builder: (column) => column);
}

class $$BreakageEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BreakageEntriesTable,
    BreakageEntry,
    $$BreakageEntriesTableFilterComposer,
    $$BreakageEntriesTableOrderingComposer,
    $$BreakageEntriesTableAnnotationComposer,
    $$BreakageEntriesTableCreateCompanionBuilder,
    $$BreakageEntriesTableUpdateCompanionBuilder,
    (
      BreakageEntry,
      BaseReferences<_$AppDatabase, $BreakageEntriesTable, BreakageEntry>
    ),
    BreakageEntry,
    PrefetchHooks Function()> {
  $$BreakageEntriesTableTableManager(
      _$AppDatabase db, $BreakageEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BreakageEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BreakageEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BreakageEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> materialId = const Value.absent(),
            Value<String> materialName = const Value.absent(),
            Value<String> packing = const Value.absent(),
            Value<int> quantity = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<String?> recordedBy = const Value.absent(),
            Value<DateTime> brokenAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BreakageEntriesCompanion(
            id: id,
            materialId: materialId,
            materialName: materialName,
            packing: packing,
            quantity: quantity,
            note: note,
            recordedBy: recordedBy,
            brokenAt: brokenAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String materialId,
            required String materialName,
            Value<String> packing = const Value.absent(),
            required int quantity,
            Value<String?> note = const Value.absent(),
            Value<String?> recordedBy = const Value.absent(),
            required DateTime brokenAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              BreakageEntriesCompanion.insert(
            id: id,
            materialId: materialId,
            materialName: materialName,
            packing: packing,
            quantity: quantity,
            note: note,
            recordedBy: recordedBy,
            brokenAt: brokenAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$BreakageEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $BreakageEntriesTable,
    BreakageEntry,
    $$BreakageEntriesTableFilterComposer,
    $$BreakageEntriesTableOrderingComposer,
    $$BreakageEntriesTableAnnotationComposer,
    $$BreakageEntriesTableCreateCompanionBuilder,
    $$BreakageEntriesTableUpdateCompanionBuilder,
    (
      BreakageEntry,
      BaseReferences<_$AppDatabase, $BreakageEntriesTable, BreakageEntry>
    ),
    BreakageEntry,
    PrefetchHooks Function()>;
typedef $$MoneyPaymentsTableCreateCompanionBuilder = MoneyPaymentsCompanion
    Function({
  required String id,
  required String kind,
  Value<String?> supplierId,
  Value<String> paidTo,
  required double amount,
  required String payMode,
  Value<String?> note,
  required DateTime paidOn,
  Value<String?> recordedBy,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$MoneyPaymentsTableUpdateCompanionBuilder = MoneyPaymentsCompanion
    Function({
  Value<String> id,
  Value<String> kind,
  Value<String?> supplierId,
  Value<String> paidTo,
  Value<double> amount,
  Value<String> payMode,
  Value<String?> note,
  Value<DateTime> paidOn,
  Value<String?> recordedBy,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$MoneyPaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $MoneyPaymentsTable> {
  $$MoneyPaymentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get supplierId => $composableBuilder(
      column: $table.supplierId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paidTo => $composableBuilder(
      column: $table.paidTo, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payMode => $composableBuilder(
      column: $table.payMode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get paidOn => $composableBuilder(
      column: $table.paidOn, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get recordedBy => $composableBuilder(
      column: $table.recordedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$MoneyPaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $MoneyPaymentsTable> {
  $$MoneyPaymentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get supplierId => $composableBuilder(
      column: $table.supplierId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paidTo => $composableBuilder(
      column: $table.paidTo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payMode => $composableBuilder(
      column: $table.payMode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get paidOn => $composableBuilder(
      column: $table.paidOn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get recordedBy => $composableBuilder(
      column: $table.recordedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$MoneyPaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MoneyPaymentsTable> {
  $$MoneyPaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get supplierId => $composableBuilder(
      column: $table.supplierId, builder: (column) => column);

  GeneratedColumn<String> get paidTo =>
      $composableBuilder(column: $table.paidTo, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get payMode =>
      $composableBuilder(column: $table.payMode, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get paidOn =>
      $composableBuilder(column: $table.paidOn, builder: (column) => column);

  GeneratedColumn<String> get recordedBy => $composableBuilder(
      column: $table.recordedBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$MoneyPaymentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MoneyPaymentsTable,
    MoneyPayment,
    $$MoneyPaymentsTableFilterComposer,
    $$MoneyPaymentsTableOrderingComposer,
    $$MoneyPaymentsTableAnnotationComposer,
    $$MoneyPaymentsTableCreateCompanionBuilder,
    $$MoneyPaymentsTableUpdateCompanionBuilder,
    (
      MoneyPayment,
      BaseReferences<_$AppDatabase, $MoneyPaymentsTable, MoneyPayment>
    ),
    MoneyPayment,
    PrefetchHooks Function()> {
  $$MoneyPaymentsTableTableManager(_$AppDatabase db, $MoneyPaymentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MoneyPaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MoneyPaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MoneyPaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<String?> supplierId = const Value.absent(),
            Value<String> paidTo = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<String> payMode = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<DateTime> paidOn = const Value.absent(),
            Value<String?> recordedBy = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MoneyPaymentsCompanion(
            id: id,
            kind: kind,
            supplierId: supplierId,
            paidTo: paidTo,
            amount: amount,
            payMode: payMode,
            note: note,
            paidOn: paidOn,
            recordedBy: recordedBy,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String kind,
            Value<String?> supplierId = const Value.absent(),
            Value<String> paidTo = const Value.absent(),
            required double amount,
            required String payMode,
            Value<String?> note = const Value.absent(),
            required DateTime paidOn,
            Value<String?> recordedBy = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              MoneyPaymentsCompanion.insert(
            id: id,
            kind: kind,
            supplierId: supplierId,
            paidTo: paidTo,
            amount: amount,
            payMode: payMode,
            note: note,
            paidOn: paidOn,
            recordedBy: recordedBy,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MoneyPaymentsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MoneyPaymentsTable,
    MoneyPayment,
    $$MoneyPaymentsTableFilterComposer,
    $$MoneyPaymentsTableOrderingComposer,
    $$MoneyPaymentsTableAnnotationComposer,
    $$MoneyPaymentsTableCreateCompanionBuilder,
    $$MoneyPaymentsTableUpdateCompanionBuilder,
    (
      MoneyPayment,
      BaseReferences<_$AppDatabase, $MoneyPaymentsTable, MoneyPayment>
    ),
    MoneyPayment,
    PrefetchHooks Function()>;
typedef $$CashDaysTableCreateCompanionBuilder = CashDaysCompanion Function({
  required String day,
  Value<double?> openingCash,
  Value<double?> countedCash,
  Value<String?> openingNotes,
  Value<String?> countedNotes,
  Value<String?> note,
  Value<String?> closedBy,
  Value<DateTime?> closedAt,
  Value<int> rowid,
});
typedef $$CashDaysTableUpdateCompanionBuilder = CashDaysCompanion Function({
  Value<String> day,
  Value<double?> openingCash,
  Value<double?> countedCash,
  Value<String?> openingNotes,
  Value<String?> countedNotes,
  Value<String?> note,
  Value<String?> closedBy,
  Value<DateTime?> closedAt,
  Value<int> rowid,
});

class $$CashDaysTableFilterComposer
    extends Composer<_$AppDatabase, $CashDaysTable> {
  $$CashDaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get day => $composableBuilder(
      column: $table.day, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get openingCash => $composableBuilder(
      column: $table.openingCash, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get countedCash => $composableBuilder(
      column: $table.countedCash, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get openingNotes => $composableBuilder(
      column: $table.openingNotes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get countedNotes => $composableBuilder(
      column: $table.countedNotes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get closedBy => $composableBuilder(
      column: $table.closedBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get closedAt => $composableBuilder(
      column: $table.closedAt, builder: (column) => ColumnFilters(column));
}

class $$CashDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $CashDaysTable> {
  $$CashDaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get day => $composableBuilder(
      column: $table.day, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get openingCash => $composableBuilder(
      column: $table.openingCash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get countedCash => $composableBuilder(
      column: $table.countedCash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get openingNotes => $composableBuilder(
      column: $table.openingNotes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get countedNotes => $composableBuilder(
      column: $table.countedNotes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note => $composableBuilder(
      column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get closedBy => $composableBuilder(
      column: $table.closedBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get closedAt => $composableBuilder(
      column: $table.closedAt, builder: (column) => ColumnOrderings(column));
}

class $$CashDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $CashDaysTable> {
  $$CashDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<double> get openingCash => $composableBuilder(
      column: $table.openingCash, builder: (column) => column);

  GeneratedColumn<double> get countedCash => $composableBuilder(
      column: $table.countedCash, builder: (column) => column);

  GeneratedColumn<String> get openingNotes => $composableBuilder(
      column: $table.openingNotes, builder: (column) => column);

  GeneratedColumn<String> get countedNotes => $composableBuilder(
      column: $table.countedNotes, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get closedBy =>
      $composableBuilder(column: $table.closedBy, builder: (column) => column);

  GeneratedColumn<DateTime> get closedAt =>
      $composableBuilder(column: $table.closedAt, builder: (column) => column);
}

class $$CashDaysTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CashDaysTable,
    CashDay,
    $$CashDaysTableFilterComposer,
    $$CashDaysTableOrderingComposer,
    $$CashDaysTableAnnotationComposer,
    $$CashDaysTableCreateCompanionBuilder,
    $$CashDaysTableUpdateCompanionBuilder,
    (CashDay, BaseReferences<_$AppDatabase, $CashDaysTable, CashDay>),
    CashDay,
    PrefetchHooks Function()> {
  $$CashDaysTableTableManager(_$AppDatabase db, $CashDaysTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CashDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CashDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CashDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> day = const Value.absent(),
            Value<double?> openingCash = const Value.absent(),
            Value<double?> countedCash = const Value.absent(),
            Value<String?> openingNotes = const Value.absent(),
            Value<String?> countedNotes = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<String?> closedBy = const Value.absent(),
            Value<DateTime?> closedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CashDaysCompanion(
            day: day,
            openingCash: openingCash,
            countedCash: countedCash,
            openingNotes: openingNotes,
            countedNotes: countedNotes,
            note: note,
            closedBy: closedBy,
            closedAt: closedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String day,
            Value<double?> openingCash = const Value.absent(),
            Value<double?> countedCash = const Value.absent(),
            Value<String?> openingNotes = const Value.absent(),
            Value<String?> countedNotes = const Value.absent(),
            Value<String?> note = const Value.absent(),
            Value<String?> closedBy = const Value.absent(),
            Value<DateTime?> closedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CashDaysCompanion.insert(
            day: day,
            openingCash: openingCash,
            countedCash: countedCash,
            openingNotes: openingNotes,
            countedNotes: countedNotes,
            note: note,
            closedBy: closedBy,
            closedAt: closedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CashDaysTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CashDaysTable,
    CashDay,
    $$CashDaysTableFilterComposer,
    $$CashDaysTableOrderingComposer,
    $$CashDaysTableAnnotationComposer,
    $$CashDaysTableCreateCompanionBuilder,
    $$CashDaysTableUpdateCompanionBuilder,
    (CashDay, BaseReferences<_$AppDatabase, $CashDaysTable, CashDay>),
    CashDay,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CachedMaterialsTableTableManager get cachedMaterials =>
      $$CachedMaterialsTableTableManager(_db, _db.cachedMaterials);
  $$CachedSuppliersTableTableManager get cachedSuppliers =>
      $$CachedSuppliersTableTableManager(_db, _db.cachedSuppliers);
  $$CachedManufacturersTableTableManager get cachedManufacturers =>
      $$CachedManufacturersTableTableManager(_db, _db.cachedManufacturers);
  $$CachedCategoriesTableTableManager get cachedCategories =>
      $$CachedCategoriesTableTableManager(_db, _db.cachedCategories);
  $$CachedPackingsTableTableManager get cachedPackings =>
      $$CachedPackingsTableTableManager(_db, _db.cachedPackings);
  $$SyncQueueItemsTableTableManager get syncQueueItems =>
      $$SyncQueueItemsTableTableManager(_db, _db.syncQueueItems);
  $$CachedInventoryStocksTableTableManager get cachedInventoryStocks =>
      $$CachedInventoryStocksTableTableManager(_db, _db.cachedInventoryStocks);
  $$CachedSalesBillsTableTableManager get cachedSalesBills =>
      $$CachedSalesBillsTableTableManager(_db, _db.cachedSalesBills);
  $$CachedPurchaseBillsTableTableManager get cachedPurchaseBills =>
      $$CachedPurchaseBillsTableTableManager(_db, _db.cachedPurchaseBills);
  $$CachedPurchaseLineItemsTableTableManager get cachedPurchaseLineItems =>
      $$CachedPurchaseLineItemsTableTableManager(
          _db, _db.cachedPurchaseLineItems);
  $$CachedSaleLineItemsTableTableManager get cachedSaleLineItems =>
      $$CachedSaleLineItemsTableTableManager(_db, _db.cachedSaleLineItems);
  $$CachedLicenseHoldersTableTableManager get cachedLicenseHolders =>
      $$CachedLicenseHoldersTableTableManager(_db, _db.cachedLicenseHolders);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$AppUsersTableTableManager get appUsers =>
      $$AppUsersTableTableManager(_db, _db.appUsers);
  $$SalesReturnEntriesTableTableManager get salesReturnEntries =>
      $$SalesReturnEntriesTableTableManager(_db, _db.salesReturnEntries);
  $$PurchaseReturnEntriesTableTableManager get purchaseReturnEntries =>
      $$PurchaseReturnEntriesTableTableManager(_db, _db.purchaseReturnEntries);
  $$StockPlacesTableTableManager get stockPlaces =>
      $$StockPlacesTableTableManager(_db, _db.stockPlaces);
  $$PlaceStocksTableTableManager get placeStocks =>
      $$PlaceStocksTableTableManager(_db, _db.placeStocks);
  $$StockTransfersTableTableManager get stockTransfers =>
      $$StockTransfersTableTableManager(_db, _db.stockTransfers);
  $$StockCountLinesTableTableManager get stockCountLines =>
      $$StockCountLinesTableTableManager(_db, _db.stockCountLines);
  $$BreakageEntriesTableTableManager get breakageEntries =>
      $$BreakageEntriesTableTableManager(_db, _db.breakageEntries);
  $$MoneyPaymentsTableTableManager get moneyPayments =>
      $$MoneyPaymentsTableTableManager(_db, _db.moneyPayments);
  $$CashDaysTableTableManager get cashDays =>
      $$CashDaysTableTableManager(_db, _db.cashDays);
}
