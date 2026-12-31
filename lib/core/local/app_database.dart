
import 'package:flutter/foundation.dart' show visibleForTesting;
import '../clock.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'db_paths.dart';

part 'app_database.g.dart';

class CachedMaterials extends Table {
  TextColumn get id => text()();
  TextColumn get barcode => text()();
  TextColumn get name => text()();
  TextColumn get manufacturer => text().withDefault(const Constant(''))();
  TextColumn get category => text()();
  TextColumn get packing => text()();
  RealColumn get saleRate => real()();
  /// VAT % (shown as "VAT %"; was "GST slab").
  RealColumn get taxPercent => real()();
  IntColumn get stockQty => integer().withDefault(const Constant(0))();
  /// The SCM code. Not unique: one SCM code can come with several
  /// barcodes. [id] is the unique key (the SCM code itself for the first
  /// material that uses it, `SCM/barcode` for the others).
  TextColumn get scmCode => text().withDefault(const Constant(''))();
  /// Beer only: Mild / Fermented. Empty for everything else.
  TextColumn get liquorType => text().withDefault(const Constant(''))();
  /// Counter brand — the bottle the counter sees ("Kingfisher Strong").
  /// Several materials share one. The brandwise register groups by it.
  TextColumn get counterBrandName => text().withDefault(const Constant(''))();
  /// Auto-generated `<shop prefix>-0001`, one per counter brand.
  TextColumn get counterBrandId => text().withDefault(const Constant(''))();
  RealColumn get wholesaleRate => real().withDefault(const Constant(0))();
  /// Discount % applied automatically when the item is billed.
  RealColumn get discountPercent => real().withDefault(const Constant(0))();
  /// Supplier id this item usually comes from; pre-fills Purchase.
  TextColumn get defaultSupplierId => text().withDefault(const Constant(''))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class CachedSuppliers extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get address => text().nullable()();
  TextColumn get contactNo => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get vatNo => text().nullable()();
  TextColumn get bankDetails => text().nullable()();
  RealColumn get disPercent => real().withDefault(const Constant(0))();
  RealColumn get openingBalance => real().withDefault(const Constant(0))();
  TextColumn get balanceType => text().withDefault(const Constant('Credit'))();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class CachedManufacturers extends Table {
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {name};
}

class CachedCategories extends Table {
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {name};
}

class CachedPackings extends Table {
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {name};
}

class CachedLicenseHolders extends Table {
  TextColumn get id => text()();
  TextColumn get permitNo => text()();
  TextColumn get name => text()();
  TextColumn get issuedDate => text().nullable()();
  /// When the permit runs out, as typed or picked (24-Mar-2030). Optional.
  TextColumn get expiryDate => text().nullable()();
  TextColumn get whereGranted => text().nullable()();
  TextColumn get city => text().nullable()();
  /// 'One Time' or 'Lifetime'.
  TextColumn get validity => text().withDefault(const Constant('Lifetime'))();
  TextColumn get address => text().nullable()();
  TextColumn get contactNo => text().nullable()();
  TextColumn get remark => text().nullable()();
  /// 'License Holder' or 'Frequent Buyer' (name only, no permit).
  TextColumn get category => text().withDefault(const Constant('License Holder'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class SyncQueueItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get operation => text()();
  TextColumn get payload => text()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class CachedInventoryStocks extends Table {
  TextColumn get materialId => text()();
  TextColumn get barcode => text()();
  TextColumn get name => text()();
  TextColumn get category => text()();
  IntColumn get qtyOnHand => integer()();
  IntColumn get reorderLevel => integer().withDefault(const Constant(10))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {materialId};
}

class CachedSalesBills extends Table {
  TextColumn get id => text()();
  TextColumn get billNo => text()();
  TextColumn get customerId => text().nullable()();
  TextColumn get permitNo => text().nullable()();
  TextColumn get permitHolderName => text().nullable()();
  TextColumn get deviceId => text().nullable()();
  TextColumn get payMode => text()();
  /// Set when the whole bill was returned. The bill and its lines are kept
  /// (status = 'returned') for the audit trail; reports exclude it.
  DateTimeColumn get returnedAt => dateTime().nullable()();
  TextColumn get returnedBy => text().nullable()();
  TextColumn get status => text()();
  RealColumn get totalAmount => real()();
  RealColumn get balanceDue => real()();
  RealColumn get totalTax => real()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get billDate => dateTime()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class CachedPurchaseBills extends Table {
  TextColumn get id => text()();
  TextColumn get supplierId => text()();
  TextColumn get billNo => text().nullable()();
  TextColumn get challanNo => text().nullable()();
  TextColumn get noteNo => text().nullable()();
  TextColumn get payMode => text()();
  TextColumn get tpNo => text().nullable()();
  TextColumn get tpDate => text().nullable()();
  TextColumn get stNo => text().nullable()();
  TextColumn get deviceId => text().nullable()();
  /// Set when the whole purchase was returned to the supplier. The bill is
  /// kept for the audit trail; reports and lists exclude it.
  DateTimeColumn get returnedAt => dateTime().nullable()();
  TextColumn get returnedBy => text().nullable()();
  RealColumn get discount => real()();
  RealColumn get vat => real()();
  RealColumn get stamp => real()();
  RealColumn get tcs => real()();
  RealColumn get loadingFreight => real()();
  RealColumn get netAmount => real()();
  RealColumn get totalAmount => real()();
  TextColumn get syncStatus => text().withDefault(const Constant('synced'))();
  DateTimeColumn get billDate => dateTime()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class CachedPurchaseLineItems extends Table {
  TextColumn get id => text()();
  TextColumn get purchaseBillId => text()();
  TextColumn get materialId => text()();
  TextColumn get batchNo => text()();
  TextColumn get packing => text().nullable()();
  IntColumn get qty => integer()();
  RealColumn get rate => real()();
  RealColumn get disPercent => real()();
  RealColumn get disAmount => real()();
  RealColumn get taxPercent => real()();
  RealColumn get taxAmount => real()();
  RealColumn get amount => real()();
  IntColumn get lineNumber => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class CachedSaleLineItems extends Table {
  TextColumn get id => text()();
  TextColumn get salesBillId => text()();
  TextColumn get materialId => text().nullable()();
  TextColumn get barcodeNo => text()();
  TextColumn get materialType => text()();
  TextColumn get materialName => text()();
  TextColumn get batchNo => text().nullable()();
  TextColumn get packing => text().nullable()();
  IntColumn get quantity => integer()();
  IntColumn get qtyCase => integer().withDefault(const Constant(0))();
  RealColumn get rate => real()();
  RealColumn get discountPercent => real()();
  RealColumn get discountAmount => real()();
  RealColumn get taxPercent => real()();
  RealColumn get taxAmount => real()();
  RealColumn get amount => real()();
  IntColumn get lineNumber => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// One row per returned quantity, full or partial — the permanent record
/// of every sales return (what, how many, how much, when, by whom).
class SalesReturnEntries extends Table {
  TextColumn get id => text()();
  TextColumn get salesBillId => text()();
  TextColumn get billNo => text()();
  IntColumn get lineNumber => integer()();
  TextColumn get materialId => text().nullable()();
  TextColumn get barcodeNo => text()();
  TextColumn get materialName => text()();
  IntColumn get quantity => integer()();
  RealColumn get rate => real()();
  RealColumn get amount => real()();
  BoolColumn get isFullBillReturn => boolean().withDefault(const Constant(false))();
  TextColumn get returnedBy => text().nullable()();
  TextColumn get deviceId => text().nullable()();
  DateTimeColumn get returnedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// One row per quantity returned to a supplier, full or partial.
class PurchaseReturnEntries extends Table {
  TextColumn get id => text()();
  TextColumn get purchaseBillId => text()();
  TextColumn get billNo => text().nullable()();
  TextColumn get supplierId => text()();
  IntColumn get lineNumber => integer()();
  TextColumn get materialId => text()();
  TextColumn get batchNo => text()();
  IntColumn get quantity => integer()();
  RealColumn get rate => real()();
  RealColumn get amount => real()();
  BoolColumn get isFullBillReturn => boolean().withDefault(const Constant(false))();
  TextColumn get returnedBy => text().nullable()();
  TextColumn get deviceId => text().nullable()();
  DateTimeColumn get returnedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Where bottles physically stand: Counter, Fridge, Rack… Sales empty the
/// lowest [rank] first; deliveries arrive in the highest. No rows = the shop
/// doesn't use places.
class StockPlaces extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get rank => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Bottles of a material in a place. Per material the places always add up
/// to its stock on hand (see StockPlacesRepository.settle).
class PlaceStocks extends Table {
  TextColumn get placeId => text()();
  TextColumn get materialId => text()();
  IntColumn get qty => integer()();

  @override
  Set<Column<Object>> get primaryKey => {placeId, materialId};
}

/// Bottles moved between places (rack → fridge). Never changes total stock.
class StockTransfers extends Table {
  TextColumn get id => text()();
  TextColumn get materialId => text()();
  TextColumn get fromPlace => text()();
  TextColumn get toPlace => text()();
  IntColumn get qty => integer()();
  TextColumn get movedBy => text().nullable()();
  DateTimeColumn get movedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// One counted material in one place, from a day-end count.
class StockCountLines extends Table {
  TextColumn get countId => text()();
  TextColumn get materialId => text()();
  TextColumn get placeId => text()();
  TextColumn get placeName => text()();
  IntColumn get expected => integer()();
  IntColumn get counted => integer()();
  TextColumn get countedBy => text().nullable()();
  DateTimeColumn get countedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {countId, materialId, placeId};
}

/// Broken bottles. Leaves stock on [brokenAt]; the registers show it in its
/// own Breakage columns, never as Sale.
class BreakageEntries extends Table {
  TextColumn get id => text()();
  TextColumn get materialId => text()();
  TextColumn get materialName => text()();
  TextColumn get packing => text().withDefault(const Constant(''))();
  IntColumn get quantity => integer()();
  TextColumn get note => text().nullable()();
  TextColumn get recordedBy => text().nullable()();
  DateTimeColumn get brokenAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Money paid out: supplier payments, wages, daily expenses, other.
@DataClassName('MoneyPayment')
class MoneyPayments extends Table {
  TextColumn get id => text()();
  /// 'Expense', 'Wages', 'Supplier' or 'Other'.
  TextColumn get kind => text()();
  TextColumn get supplierId => text().nullable()();
  /// Who was paid (the supplier's name for supplier payments).
  TextColumn get paidTo => text().withDefault(const Constant(''))();
  RealColumn get amount => real()();
  /// 'Cash', 'UPI' or 'Bank'. Only Cash leaves the drawer.
  TextColumn get payMode => text()();
  TextColumn get note => text().nullable()();
  /// The business day (local midnight).
  DateTimeColumn get paidOn => dateTime()();
  TextColumn get recordedBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// The cash drawer for one day. [countedCash] is null until it is closed.
class CashDays extends Table {
  /// yyyy-MM-dd.
  TextColumn get day => text()();
  RealColumn get openingCash => real().nullable()();
  RealColumn get countedCash => real().nullable()();
  /// How many of each note or coin, as JSON ({"500": 10}), when they were
  /// counted that way.
  TextColumn get openingNotes => text().nullable()();
  TextColumn get countedNotes => text().nullable()();
  TextColumn get note => text().nullable()();
  TextColumn get closedBy => text().nullable()();
  DateTimeColumn get closedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {day};
}

/// Simple key/value store for app-level settings (device id, bill
/// sequences, backup preferences, seed flags).
class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// Local user accounts. Passwords are stored as PBKDF2 hashes only.
@DataClassName('AppUserRow')
class AppUsers extends Table {
  TextColumn get id => text()();
  TextColumn get username => text().unique()();
  TextColumn get displayName => text()();
  /// One of: owner, manager, cashier.
  TextColumn get role => text()();
  TextColumn get passwordHash => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  BoolColumn get mustChangePassword => boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastLoginAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [
  CachedMaterials,
  CachedSuppliers,
  CachedManufacturers,
  CachedCategories,
  CachedPackings,
  SyncQueueItems,
  CachedInventoryStocks,
  CachedSalesBills,
  CachedPurchaseBills,
  CachedPurchaseLineItems,
  CachedSaleLineItems,
  CachedLicenseHolders,
  AppSettings,
  AppUsers,
  SalesReturnEntries,
  PurchaseReturnEntries,
  StockPlaces,
  PlaceStocks,
  StockTransfers,
  StockCountLines,
  BreakageEntries,
  MoneyPayments,
  CashDays,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// Production database. The file lives in the app-support directory
  /// (not Documents, which Windows often syncs to OneDrive). See
  /// [DbPaths.prepareDatabaseFile] for legacy migration + pending restore.
  AppDatabase.defaults()
      : super(driftDatabase(
          name: 'pos_app',
          native: const DriftNativeOptions(databasePath: DbPaths.prepareDatabaseFile),
        ));

  /// Bump together with a new migration step.
  static const currentSchemaVersion = 18;

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _createIndexes();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(syncQueueItems);
          }
          if (from < 3) {
            await m.createTable(cachedInventoryStocks);
          }
          if (from < 4) {
            await m.createTable(cachedSalesBills);
            await m.createTable(cachedSaleLineItems);
          }
          if (from < 5) {
            await m.createTable(cachedCategories);
          }
          if (from < 6) {
            await m.createTable(cachedManufacturers);
            await _ensureColumn('cached_materials', 'manufacturer', "TEXT NOT NULL DEFAULT ''");
            await _backfillManufacturers();
          }
          if (from < 7) {
            await m.createTable(cachedPurchaseBills);
            await m.createTable(cachedPurchaseLineItems);
          }
          if (from < 8) {
            await m.createTable(cachedPackings);
            await _backfillPackings();
          }
          if (from < 9) {
            await _createIndexes();
          }
          if (from < 10) {
            // v10: ensure indexes exist (idempotent).
            await _createIndexes();
          }
          if (from < 11) {
            await _ensureColumn('cached_materials', 'is_active', 'INTEGER NOT NULL DEFAULT 1');
          }
          if (from < 12) {
            await m.createTable(cachedLicenseHolders);
            await _ensureColumn('cached_sales_bills', 'permit_no', 'TEXT');
            await _ensureColumn('cached_sales_bills', 'permit_holder_name', 'TEXT');
            await _createIndexes();
          }
          if (from < 13) {
            await m.createTable(appSettings);
            await m.createTable(appUsers);
            await _ensureColumn('cached_sales_bills', 'device_id', 'TEXT');
            await _ensureColumn('cached_purchase_bills', 'device_id', 'TEXT');
            // Existing installs already have their data; never re-seed them.
            await _markSeededIfHasData();
            await _createIndexes();
          }
          if (from < 14) {
            await m.createTable(salesReturnEntries);
            await _ensureColumn('cached_sales_bills', 'returned_at', 'INTEGER');
            await _ensureColumn('cached_sales_bills', 'returned_by', 'TEXT');
            await _createIndexes();
          }
          if (from < 15) {
            await m.createTable(purchaseReturnEntries);
            await _ensureColumn('cached_purchase_bills', 'returned_at', 'INTEGER');
            await _ensureColumn('cached_purchase_bills', 'returned_by', 'TEXT');
            await _createIndexes();
          }
          if (from < 16) {
            // v16: brandwise register now has a STRONG BEER section — give
            // existing stores the three beer categories to pick from.
            for (final name in const ['Fermented Beer', 'Strong Beer', 'Mild Beer']) {
              await customStatement(
                'INSERT OR IGNORE INTO cached_categories (name, created_at, updated_at) '
                "VALUES (?, strftime('%s','now'), strftime('%s','now'))",
                [name],
              );
            }
          }
          if (from < 17) {
            await _migrateToV17();
          }
          if (from < 18) {
            await m.createTable(stockPlaces);
            await m.createTable(placeStocks);
            await m.createTable(stockTransfers);
            await m.createTable(stockCountLines);
            await m.createTable(breakageEntries);
            await m.createTable(moneyPayments);
            await m.createTable(cashDays);
            await _ensureColumn('cached_license_holders', 'expiry_date', 'TEXT');
            // Client, 28 Dec 2026: beer is only Mild or Fermented; what was
            // Strong is Fermented.
            await customStatement(
              "UPDATE cached_materials SET liquor_type = 'Fermented' WHERE LOWER(liquor_type) = 'strong'",
            );
            await _createIndexes();
          }
          await _healMaterialsTable();
        },
        beforeOpen: (details) async {
          // PRAGMAs must be set per-connection, before any queries.
          await customStatement('PRAGMA journal_mode=WAL');
          await customStatement('PRAGMA synchronous=NORMAL');
          await customStatement('PRAGMA cache_size=-8000'); // 8 MB
          await customStatement('PRAGMA foreign_keys=ON');
          await customStatement('PRAGMA busy_timeout=5000');

          await _healMaterialsTable();
        },
      );

  Future<bool> _tableExists(String tableName) async {
    try {
      final result = await customSelect(
        "SELECT 1 FROM sqlite_master WHERE type='table' AND name = ?",
        variables: [Variable.withString(tableName)],
      ).get();
      return result.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<void> _createIndexes() async {
    const tableIndexes = <String, List<String>>{
      'cached_materials': [
        'CREATE INDEX IF NOT EXISTS idx_materials_barcode ON cached_materials(barcode)',
        'CREATE INDEX IF NOT EXISTS idx_materials_sync ON cached_materials(sync_status)',
      ],
      'cached_suppliers': [
        'CREATE INDEX IF NOT EXISTS idx_suppliers_sync ON cached_suppliers(sync_status)',
      ],
      'cached_sales_bills': [
        'CREATE INDEX IF NOT EXISTS idx_sales_bills_date ON cached_sales_bills(bill_date)',
        'CREATE INDEX IF NOT EXISTS idx_sales_bills_bill_no ON cached_sales_bills(bill_no)',
        'CREATE INDEX IF NOT EXISTS idx_sales_bills_status_date ON cached_sales_bills(status, bill_date)',
        'CREATE INDEX IF NOT EXISTS idx_sales_bills_sync ON cached_sales_bills(sync_status)',
      ],
      'cached_sale_line_items': [
        'CREATE INDEX IF NOT EXISTS idx_sale_lines_bill ON cached_sale_line_items(sales_bill_id)',
      ],
      'cached_purchase_bills': [
        'CREATE INDEX IF NOT EXISTS idx_purchase_bills_supplier ON cached_purchase_bills(supplier_id)',
        'CREATE INDEX IF NOT EXISTS idx_purchase_bills_date ON cached_purchase_bills(bill_date)',
      ],
      'cached_purchase_line_items': [
        'CREATE INDEX IF NOT EXISTS idx_purchase_lines_bill ON cached_purchase_line_items(purchase_bill_id)',
      ],
      'sync_queue_items': [
        'CREATE INDEX IF NOT EXISTS idx_sync_queue_type_status ON sync_queue_items(entity_type, status)',
        'CREATE INDEX IF NOT EXISTS idx_sync_queue_entity ON sync_queue_items(entity_id)',
      ],
      'cached_inventory_stocks': [
        'CREATE INDEX IF NOT EXISTS idx_inventory_barcode ON cached_inventory_stocks(barcode)',
        'CREATE INDEX IF NOT EXISTS idx_inventory_qty ON cached_inventory_stocks(qty_on_hand)',
      ],
      'purchase_return_entries': [
        'CREATE INDEX IF NOT EXISTS idx_purchase_returns_bill ON purchase_return_entries(purchase_bill_id)',
        'CREATE INDEX IF NOT EXISTS idx_purchase_returns_date ON purchase_return_entries(returned_at)',
      ],
      'sales_return_entries': [
        'CREATE INDEX IF NOT EXISTS idx_sales_returns_bill ON sales_return_entries(sales_bill_id)',
        'CREATE INDEX IF NOT EXISTS idx_sales_returns_date ON sales_return_entries(returned_at)',
      ],
      'breakage_entries': [
        'CREATE INDEX IF NOT EXISTS idx_breakage_date ON breakage_entries(broken_at)',
      ],
      'money_payments': [
        'CREATE INDEX IF NOT EXISTS idx_payments_date ON money_payments(paid_on)',
        'CREATE INDEX IF NOT EXISTS idx_payments_supplier ON money_payments(supplier_id)',
      ],
      'place_stocks': [
        'CREATE INDEX IF NOT EXISTS idx_place_stocks_material ON place_stocks(material_id)',
      ],
      'cached_license_holders': [
        'CREATE INDEX IF NOT EXISTS idx_license_holders_permit ON cached_license_holders(permit_no)',
        'CREATE INDEX IF NOT EXISTS idx_license_holders_name ON cached_license_holders(name)',
      ],
    };

    for (final entry in tableIndexes.entries) {
      if (await _tableExists(entry.key)) {
        for (final indexSql in entry.value) {
          try {
            await customStatement(indexSql);
          } on Object catch (e) {
            // Very old schemas may lack a column; an index is an optimisation,
            // never a reason to fail an upgrade.
            // ignore: avoid_print
            print('Skipped index ($e)');
          }
        }
      }
    }
  }


  static const _seededKey = 'starter_data_seeded';

  /// Status of a sales bill whose every item was returned.
  static const saleStatusReturned = 'returned';

  /// True for bills that count in sales, reports and the dashboard.
  Expression<bool> isActiveSaleBill($CachedSalesBillsTable t) => t.status.equals(saleStatusReturned).not();

  /// True for purchase bills that count (not fully returned to the supplier).
  Expression<bool> isActivePurchaseBill($CachedPurchaseBillsTable t) => t.returnedAt.isNull();

  /// Line items belonging to active bills dated in [start, end) — as a
  /// subquery, so it works for any number of bills (no SQLite variable limit).
  Expression<bool> lineOfActiveBillBetween(
    $CachedSaleLineItemsTable line,
    DateTime start,
    DateTime end, {
    bool endInclusive = false,
    bool includeReturned = false,
  }) {
    final b = cachedSalesBills;
    final q = selectOnly(b)
      ..addColumns([b.id])
      ..where((includeReturned ? const Constant(true) : isActiveSaleBill(b)) &
          b.billDate.isBiggerOrEqualValue(start) &
          (endInclusive ? b.billDate.isSmallerOrEqualValue(end) : b.billDate.isSmallerThanValue(end)));
    return line.salesBillId.isInQuery(q);
  }

  /// Seeds lookup data (and, in demo builds, sample transactions) exactly
  /// once per database. Never re-seeds a table just because it is empty —
  /// a real store with zero sales must never get demo bills injected.
  Future<void> ensureStarterData({bool? includeDemoData}) async {
    if (await getSetting(_seededKey) != null) return;
    if (await _hasAnyBusinessData()) {
      await setSetting(_seededKey, 'existing-data');
      return;
    }
    await _seedStarterData(demo: includeDemoData ?? DbPaths.seedDemoData);
    await setSetting(_seededKey, AppClock.now().toUtc().toIso8601String());
  }

  static const _demoPurgedKey = 'demo_data_purged';

  /// Removes demo rows (fake sales history, sample items, stock and
  /// suppliers) that a debug or demo build left in this database. Demo bills
  /// are identified by their `seed-sale-` ids; sample items and suppliers are
  /// removed only when no real bill, purchase or return refers to them.
  /// Runs once per database; returns the number of demo bills removed.
  Future<int> purgeDemoData() async {
    if (await getSetting(_demoPurgedKey) != null) return 0;
    var removed = 0;
    await transaction(() async {
      final bills = await customSelect(
        "SELECT COUNT(*) AS c FROM cached_sales_bills WHERE id LIKE 'seed-sale-%'",
      ).getSingle();
      removed = bills.read<int>('c');
      await customStatement("DELETE FROM sales_return_entries WHERE sales_bill_id LIKE 'seed-sale-%'");
      await customStatement("DELETE FROM cached_sale_line_items WHERE sales_bill_id LIKE 'seed-sale-%'");
      await customStatement("DELETE FROM cached_sales_bills WHERE id LIKE 'seed-sale-%'");
      await customStatement("DELETE FROM sync_queue_items WHERE entity_id LIKE 'seed-sale-%'");

      final materialIds = _starterMaterials.map((m) => m.id).toList();
      final mPh = List.filled(materialIds.length, '?').join(', ');
      const unusedMaterial = ' AND NOT EXISTS (SELECT 1 FROM cached_sale_line_items l WHERE l.material_id = x.id)'
          ' AND NOT EXISTS (SELECT 1 FROM cached_purchase_line_items l WHERE l.material_id = x.id)'
          ' AND NOT EXISTS (SELECT 1 FROM sales_return_entries r WHERE r.material_id = x.id)'
          ' AND NOT EXISTS (SELECT 1 FROM purchase_return_entries r WHERE r.material_id = x.id)';
      final unusedDemoMaterials = 'SELECT x.id FROM cached_materials x WHERE x.id IN ($mPh)$unusedMaterial';
      final vars = [for (final id in materialIds) Variable.withString(id)];
      await customUpdate(
        'DELETE FROM cached_inventory_stocks WHERE material_id IN ($unusedDemoMaterials)',
        variables: vars,
        updates: {cachedInventoryStocks},
        updateKind: UpdateKind.delete,
      );
      // Demo stock rows whose item was never created (or already removed).
      await customUpdate(
        'DELETE FROM cached_inventory_stocks WHERE material_id IN ($mPh) '
        'AND material_id NOT IN (SELECT id FROM cached_materials)',
        variables: vars,
        updates: {cachedInventoryStocks},
        updateKind: UpdateKind.delete,
      );
      await customUpdate(
        'DELETE FROM cached_materials WHERE id IN ($unusedDemoMaterials)',
        variables: vars,
        updates: {cachedMaterials},
        updateKind: UpdateKind.delete,
      );

      final supplierIds = _starterSuppliers.map((s) => s.id).toList();
      final sPh = List.filled(supplierIds.length, '?').join(', ');
      await customUpdate(
        'DELETE FROM cached_suppliers WHERE id IN ($sPh) '
        'AND NOT EXISTS (SELECT 1 FROM cached_purchase_bills b WHERE b.supplier_id = cached_suppliers.id) '
        'AND NOT EXISTS (SELECT 1 FROM purchase_return_entries r WHERE r.supplier_id = cached_suppliers.id)',
        variables: [for (final id in supplierIds) Variable.withString(id)],
        updates: {cachedSuppliers},
        updateKind: UpdateKind.delete,
      );
      await setSetting(_demoPurgedKey, AppClock.now().toUtc().toIso8601String());
    });
    if (removed > 0) notifyUpdates({TableUpdate.onTable(cachedSalesBills, kind: UpdateKind.delete)});
    return removed;
  }

  Future<bool> _hasAnyBusinessData() async {
    for (final t in const ['cached_materials', 'cached_sales_bills', 'cached_purchase_bills', 'cached_inventory_stocks']) {
      if (await _tableHasRows(t)) return true;
    }
    return false;
  }

  Future<void> _markSeededIfHasData() async {
    if (await _hasAnyBusinessData()) {
      await customStatement(
        "INSERT OR IGNORE INTO app_settings (key, value, updated_at) VALUES ('$_seededKey', 'existing-data', strftime('%s','now'))",
      );
    }
  }

  // ── Settings (key/value) ───────────────────────────────────────────
  Future<String?> getSetting(String key) async {
    final row = await (select(appSettings)..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> setSetting(String key, String value) async {
    await into(appSettings).insertOnConflictUpdate(
      AppSettingsCompanion.insert(key: key, value: value, updatedAt: Value(AppClock.now().toUtc())),
    );
  }

  Future<void> deleteSetting(String key) async {
    await (delete(appSettings)..where((t) => t.key.equals(key))).go();
  }

  /// Stable per-install device identifier, generated on first use.
  Future<String> deviceId() async {
    final existing = await getSetting('device_id');
    if (existing != null) return existing;
    final id = DbPaths.newId();
    await setSetting('device_id', id);
    return id;
  }

  /// Financial-year code for Indian FY (Apr–Mar), e.g. 2026-11-01 → "2627".
  static String financialYearCode(DateTime date) {
    final startYear = date.month >= 4 ? date.year : date.year - 1;
    final a = (startYear % 100).toString().padLeft(2, '0');
    final b = ((startYear + 1) % 100).toString().padLeft(2, '0');
    return '$a$b';
  }

  static String formatSalesBillNo(String fy, int seq) => 'CS-$fy-${seq.toString().padLeft(6, '0')}';

  /// Preview of the next sales bill number (does not reserve it).
  Future<String> peekNextSalesBillNo([DateTime? at]) async {
    final fy = financialYearCode(at ?? AppClock.now());
    final current = int.tryParse(await getSetting('bill_seq_sales_$fy') ?? '') ?? 0;
    return formatSalesBillNo(fy, current + 1);
  }

  /// Reserves the next sales bill number. Call inside the same transaction
  /// that inserts the bill so a failed save never burns or duplicates a number.
  Future<String> reserveNextSalesBillNo([DateTime? at]) async {
    final fy = financialYearCode(at ?? AppClock.now());
    final key = 'bill_seq_sales_$fy';
    final current = int.tryParse(await getSetting(key) ?? '') ?? 0;
    final next = current + 1;
    await setSetting(key, '$next');
    return formatSalesBillNo(fy, next);
  }

  Future<void> _seedStarterData({required bool demo}) async {
    final hasMaterials = await _tableHasRows('cached_materials');
    final hasSuppliers = await _tableHasRows('cached_suppliers');
    final hasManufacturers = await _tableHasRows('cached_manufacturers');
    final hasCategories = await _tableHasRows('cached_categories');
    final hasPackings = await _tableHasRows('cached_packings');
    final hasInventory = await _tableHasRows('cached_inventory_stocks');
    final hasSalesBills = await _tableHasRows('cached_sales_bills');
    final hasSaleLines = await _tableHasRows('cached_sale_line_items');
    final hasLicenseHolders = await _tableHasRows('cached_license_holders');

    if (hasMaterials &&
        hasSuppliers &&
        hasManufacturers &&
        hasCategories &&
        hasPackings &&
        hasInventory &&
        hasSalesBills &&
        hasSaleLines &&
        hasLicenseHolders) {
      return;
    }

    final now = AppClock.now().toUtc();

    await transaction(() async {
      if (demo && !hasSuppliers) {
        await batch((batch) {
          for (final supplier in _starterSuppliers) {
            batch.insert(
              cachedSuppliers,
              CachedSuppliersCompanion.insert(
                id: supplier.id,
                name: supplier.name,
                address: Value(supplier.address),
                contactNo: Value(supplier.contactNo),
                email: Value(supplier.email),
                vatNo: Value(supplier.vatNo),
                bankDetails: Value(supplier.bankDetails),
                disPercent: Value(supplier.disPercent),
                openingBalance: Value(supplier.openingBalance),
                balanceType: Value(supplier.balanceType),
                createdAt: Value(now),
                updatedAt: Value(now),
                lastSyncedAt: Value(now),
              ),
              mode: InsertMode.insertOrIgnore,
            );
          }
        });
      }

      if (!hasManufacturers) {
        await batch((batch) {
          for (final manufacturer in _starterManufacturers) {
            batch.insert(
              cachedManufacturers,
              CachedManufacturersCompanion.insert(
                name: manufacturer.name,
                createdAt: Value(now),
                updatedAt: Value(now),
              ),
              mode: InsertMode.insertOrIgnore,
            );
          }
        });
      }

      if (!hasCategories) {
        await batch((batch) {
          for (final category in _starterCategories) {
            batch.insert(
              cachedCategories,
              CachedCategoriesCompanion.insert(
                name: category.name,
                description: Value(category.description),
                createdAt: Value(now),
                updatedAt: Value(now),
              ),
              mode: InsertMode.insertOrIgnore,
            );
          }
        });
      }

      if (!hasPackings) {
        await batch((batch) {
          for (final packing in _starterPackings) {
            batch.insert(
              cachedPackings,
              CachedPackingsCompanion.insert(
                name: packing.name,
                description: Value(packing.description),
                createdAt: Value(now),
                updatedAt: Value(now),
              ),
              mode: InsertMode.insertOrIgnore,
            );
          }
        });
      }

      if (demo && !hasMaterials) {
        await batch((batch) {
          for (final material in _starterMaterials) {
            batch.insert(
              cachedMaterials,
              CachedMaterialsCompanion.insert(
                id: material.id,
                barcode: material.barcode,
                name: material.name,
                manufacturer: Value(material.manufacturer),
                category: material.category,
                packing: material.packing,
                saleRate: material.saleRate,
                taxPercent: material.taxPercent,
                stockQty: Value(material.stockQty),
                isActive: const Value(true),
                createdAt: Value(now),
                updatedAt: Value(now),
                lastSyncedAt: Value(now),
              ),
              mode: InsertMode.insertOrIgnore,
            );
          }
        });
      }

      if (demo && !hasInventory) {
        await batch((batch) {
          for (final stock in _starterInventory) {
            batch.insert(
              cachedInventoryStocks,
              CachedInventoryStocksCompanion.insert(
                materialId: stock.materialId,
                barcode: stock.barcode,
                name: stock.name,
                category: stock.category,
                qtyOnHand: stock.qtyOnHand,
                reorderLevel: Value(stock.reorderLevel),
                updatedAt: Value(now),
              ),
              mode: InsertMode.insertOrIgnore,
            );
          }
        });
      }

      if (demo && !hasSalesBills && !hasSaleLines) {
        final seed = _buildStarterSalesHistory(now);

        await batch((batch) {
          for (final bill in seed.bills) {
            batch.insert(
              cachedSalesBills,
              CachedSalesBillsCompanion.insert(
                id: bill.id,
                billNo: bill.billNo,
                customerId: Value(bill.customerId),
                payMode: bill.payMode,
                status: bill.status,
                totalAmount: bill.totalAmount,
                balanceDue: bill.balanceDue,
                totalTax: bill.totalTax,
                syncStatus: const Value('synced'),
                billDate: bill.billDate,
                createdAt: Value(bill.createdAt),
                updatedAt: Value(bill.updatedAt),
              ),
            );
          }

          for (final line in seed.lines) {
            batch.insert(
              cachedSaleLineItems,
              CachedSaleLineItemsCompanion.insert(
                id: line.id,
                salesBillId: line.salesBillId,
                materialId: Value(line.materialId),
                barcodeNo: line.barcodeNo,
                materialType: line.materialType,
                materialName: line.materialName,
                batchNo: Value(line.batchNo),
                packing: Value(line.packing),
                quantity: line.quantity,
                qtyCase: Value(line.qtyCase),
                rate: line.rate,
                discountPercent: line.discountPercent,
                discountAmount: line.discountAmount,
                taxPercent: line.taxPercent,
                taxAmount: line.taxAmount,
                amount: line.amount,
                lineNumber: line.lineNumber,
              ),
            );
          }
        });
      }

      if (!hasLicenseHolders) {
        await batch((batch) {
          for (final lh in _starterLicenseHolders) {
            batch.insert(
              cachedLicenseHolders,
              CachedLicenseHoldersCompanion.insert(
                id: lh.permitNo,
                permitNo: lh.permitNo,
                name: lh.name,
                issuedDate: Value(lh.issuedDate),
                whereGranted: Value(lh.whereGranted),
                createdAt: Value(now),
                updatedAt: Value(now),
              ),
              mode: InsertMode.insertOrIgnore,
            );
          }
        });
      }
    });
    if (demo && !hasMaterials) await _backfillMaterialFields();
  }

  Future<bool> _tableHasRows(String tableName) async {
    try {
      final result = await customSelect(
        'SELECT 1 FROM $tableName LIMIT 1',
      ).get();
      return result.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<void> _ensureColumn(String table, String column, String definition) async {
    try {
      final cols = await customSelect("PRAGMA table_info('$table')").get();
      final names = cols.map((r) => (r.readNullable<String>('name') ?? '').toLowerCase()).toSet();
      if (!names.contains(column.toLowerCase())) {
        await customStatement('ALTER TABLE $table ADD COLUMN $column $definition');
      }
    } catch (_) {}
  }

  /// v17 (client meeting 17 Nov): material master gets SCM code, beer type,
  /// counter brand name/id, wholesale rate and discount; permit holders get
  /// city, validity, address, contact, remark and category.
  @visibleForTesting
  Future<void> runV17MigrationForTest() => _migrateToV17();

  Future<void> _migrateToV17() async {
    const materialCols = {
      'scm_code': "TEXT NOT NULL DEFAULT ''",
      'liquor_type': "TEXT NOT NULL DEFAULT ''",
      'counter_brand_name': "TEXT NOT NULL DEFAULT ''",
      'counter_brand_id': "TEXT NOT NULL DEFAULT ''",
      'wholesale_rate': 'REAL NOT NULL DEFAULT 0',
      'discount_percent': 'REAL NOT NULL DEFAULT 0',
      'default_supplier_id': "TEXT NOT NULL DEFAULT ''",
    };
    for (final e in materialCols.entries) {
      await _ensureColumn('cached_materials', e.key, e.value);
    }
    const holderCols = {
      'city': 'TEXT',
      'validity': "TEXT NOT NULL DEFAULT 'Lifetime'",
      'address': 'TEXT',
      'contact_no': 'TEXT',
      'remark': 'TEXT',
      'category': "TEXT NOT NULL DEFAULT 'License Holder'",
    };
    for (final e in holderCols.entries) {
      await _ensureColumn('cached_license_holders', e.key, e.value);
    }

    await _backfillMaterialFields();

    // "Where granted" held the validity ("Life Time") on most rows; move
    // it to validity, and anything else (a place) to city.
    await customStatement(
      "UPDATE cached_license_holders SET validity = 'One Time' "
      "WHERE REPLACE(LOWER(where_granted), ' ', '') IN ('onetime', 'onetimepermit')",
    );
    await customStatement(
      "UPDATE cached_license_holders SET city = where_granted "
      "WHERE (city IS NULL OR city = '') AND TRIM(COALESCE(where_granted, '')) != '' "
      "AND REPLACE(LOWER(where_granted), ' ', '') NOT IN ('lifetime', 'onetime', 'onetimepermit')",
    );
  }

  /// Fills the v17 material fields from what older rows carry. Idempotent;
  /// also run after demo seeding.
  Future<void> _backfillMaterialFields() async {
    await customStatement("UPDATE cached_materials SET scm_code = id WHERE scm_code = ''");

    // "Fermented Beer" / "Strong Beer" / "Mild Beer" categories become
    // category Beer + type.
    for (final word in const ['fermented', 'strong', 'mild']) {
      await customStatement(
        "UPDATE cached_materials SET category = 'Beer', liquor_type = ? "
        "WHERE LOWER(category) LIKE '%beer%' AND LOWER(category) LIKE ?",
        [word == 'mild' ? 'Mild' : 'Fermented', '%$word%'],
      );
    }
    await customStatement(
      'INSERT OR IGNORE INTO cached_categories (name, created_at, updated_at) '
      "VALUES ('Beer', strftime('%s','now'), strftime('%s','now'))",
    );
    await customStatement(
      "DELETE FROM cached_categories WHERE name IN ('Fermented Beer', 'Strong Beer', 'Mild Beer') "
      'AND name NOT IN (SELECT category FROM cached_materials)',
    );

    // The counter register grouped by manufacturer until now, so that is the
    // counter brand each item already had.
    await customStatement(
      "UPDATE cached_materials SET counter_brand_name = "
      "CASE WHEN TRIM(manufacturer) != '' THEN TRIM(manufacturer) ELSE TRIM(name) END "
      "WHERE counter_brand_name = ''",
    );
    await assignMissingCounterBrandIds();
  }

  // ── Counter brand IDs ──────────────────────────────────────────────
  static const shopPrefixKey = 'shop_prefix';
  static const _counterBrandSeqKey = 'counter_brand_seq';
  static const defaultShopPrefix = 'CB';

  Future<String> shopPrefix() async {
    final v = (await getSetting(shopPrefixKey))?.trim() ?? '';
    return v.isEmpty ? defaultShopPrefix : v;
  }

  /// Saves the store's prefix and re-prefixes every counter brand ID
  /// (`OLD-0007` → `NEW-0007`), so the numbers never change.
  Future<void> setShopPrefix(String raw) async {
    final prefix = raw.trim().toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
    if (prefix.isEmpty) throw ArgumentError('Shop prefix needs at least one letter or digit.');
    await transaction(() async {
      await setSetting(shopPrefixKey, prefix);
      final rows = await customSelect(
        "SELECT DISTINCT counter_brand_id AS cid FROM cached_materials WHERE counter_brand_id != ''",
      ).get();
      for (final r in rows) {
        final old = r.read<String>('cid');
        final dash = old.lastIndexOf('-');
        final next = '$prefix-${dash < 0 ? old : old.substring(dash + 1)}';
        if (next != old) {
          await customStatement(
            'UPDATE cached_materials SET counter_brand_id = ? WHERE counter_brand_id = ?',
            [next, old],
          );
        }
      }
    });
    notifyUpdates({TableUpdate.onTable(cachedMaterials, kind: UpdateKind.update)});
  }

  static String normalizeCounterBrand(String name) =>
      name.trim().replaceAll(RegExp(r'\s+'), ' ').toLowerCase();

  /// How counter brand [name] is already spelled on another material
  /// (ignoring case and spacing), or null when it's a new counter brand.
  Future<String?> existingCounterBrandName(String name) async {
    final key = normalizeCounterBrand(name);
    if (key.isEmpty) return null;
    final rows = await customSelect(
      "SELECT DISTINCT counter_brand_name AS n FROM cached_materials WHERE counter_brand_name != ''",
    ).get();
    for (final r in rows) {
      final n = r.read<String>('n');
      if (normalizeCounterBrand(n) == key) return n;
    }
    return null;
  }

  /// The ID of counter brand [name]: the one its other materials already
  /// carry, else the next number. Empty name → empty ID.
  Future<String> counterBrandIdFor(String name) async {
    final key = normalizeCounterBrand(name);
    if (key.isEmpty) return '';
    final rows = await customSelect(
      "SELECT counter_brand_id AS cid, counter_brand_name AS n FROM cached_materials WHERE counter_brand_id != ''",
    ).get();
    for (final r in rows) {
      if (normalizeCounterBrand(r.read<String>('n')) == key) return r.read<String>('cid');
    }
    return _nextCounterBrandId();
  }

  Future<String> _nextCounterBrandId() async {
    final prefix = await shopPrefix();
    var seq = int.tryParse(await getSetting(_counterBrandSeqKey) ?? '') ?? 0;
    // Never reuse a number already on a material (e.g. after a restore).
    final used = await customSelect(
      "SELECT counter_brand_id AS cid FROM cached_materials WHERE counter_brand_id != ''",
    ).get();
    for (final r in used) {
      final cid = r.read<String>('cid');
      final n = int.tryParse(cid.substring(cid.lastIndexOf('-') + 1)) ?? 0;
      if (n > seq) seq = n;
    }
    seq += 1;
    await setSetting(_counterBrandSeqKey, '$seq');
    return '$prefix-${seq.toString().padLeft(4, '0')}';
  }

  /// Gives every material with a counter brand name but no ID one — the
  /// same ID for materials sharing a name. Used after migration and imports.
  Future<void> assignMissingCounterBrandIds() async {
    final rows = await customSelect(
      "SELECT id, counter_brand_name AS n FROM cached_materials "
      "WHERE counter_brand_id = '' AND TRIM(counter_brand_name) != '' ORDER BY counter_brand_name, id",
    ).get();
    if (rows.isEmpty) return;
    final assigned = <String, String>{};
    for (final r in rows) {
      final key = normalizeCounterBrand(r.read<String>('n'));
      final cid = assigned[key] ??= await counterBrandIdFor(r.read<String>('n'));
      await customStatement(
        'UPDATE cached_materials SET counter_brand_id = ? WHERE id = ?',
        [cid, r.read<String>('id')],
      );
    }
  }

  Future<void> _healMaterialsTable() async {
    try {
      await _ensureColumn('cached_materials', 'is_active', 'INTEGER NOT NULL DEFAULT 1');
      await _ensureColumn('cached_materials', 'manufacturer', "TEXT NOT NULL DEFAULT ''");
      // Added late in v17 — dev databases already at v17 need it too.
      await _ensureColumn('cached_materials', 'default_supplier_id', "TEXT NOT NULL DEFAULT ''");
      await customStatement('UPDATE cached_materials SET is_active = 1 WHERE is_active IS NULL');
      await customStatement("UPDATE cached_materials SET manufacturer = '' WHERE manufacturer IS NULL");
      await customStatement("UPDATE cached_materials SET sync_status = 'synced' WHERE sync_status IS NULL");
      await customStatement("UPDATE cached_materials SET stock_qty = 0 WHERE stock_qty IS NULL");
      await customStatement('UPDATE cached_inventory_stocks SET qty_on_hand = 0 WHERE qty_on_hand < 0');
    } catch (_) {}
  }

  Future<void> _backfillPackings() async {
    final rows = await customSelect('SELECT packing FROM cached_materials').get();
    final now = AppClock.now().toUtc();
    final packings = <String>{};

    for (final row in rows) {
      final p = (row.readNullable<String>('packing') ?? '').trim();
      if (p.isNotEmpty) {
        packings.add(p);
      }
    }

    for (final starter in _starterPackings) {
      packings.add(starter.name);
    }

    await batch((batch) {
      for (final name in packings) {
        final starter = _starterPackings
            .where((s) => s.name.toLowerCase() == name.toLowerCase())
            .firstOrNull;
        batch.insert(
          cachedPackings,
          CachedPackingsCompanion.insert(
            name: name,
            description: Value(starter?.description),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
          mode: InsertMode.insertOrIgnore,
        );
      }
    });
  }

  Future<void> _backfillManufacturers() async {
    final rows = await customSelect('SELECT id, name FROM cached_materials').get();
    if (rows.isEmpty) return;

    final now = AppClock.now().toUtc();
    final manufacturers = <String>{};
    for (final row in rows) {
      final id = row.readNullable<String>('id');
      final name = row.readNullable<String>('name') ?? '';
      if (id == null) continue;
      final manufacturerName = _deriveManufacturer(name);
      manufacturers.add(manufacturerName);
      await customStatement(
        'UPDATE cached_materials SET manufacturer = ?, updated_at = ? WHERE id = ?',
        [manufacturerName, now.millisecondsSinceEpoch ~/ 1000, id],
      );
    }

    await batch((batch) {
      for (final name in manufacturers) {
        batch.insert(
          cachedManufacturers,
          CachedManufacturersCompanion.insert(
            name: name,
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
          mode: InsertMode.insertOrIgnore,
        );
      }
    });
  }

  String _deriveManufacturer(String itemName) {
    final normalized = itemName.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (normalized.isEmpty) return 'Unknown';
    final words = normalized.split(' ');
    if (words.length == 1) return words.first;
    const compoundManufacturers = {
      'royal stag',
      'blenders pride',
      'magic moments',
      'old monk',
      'royal challenge',
      '100 pipers',
      'teacher\'s highland',
      'johnnie walker',
      'coca-cola',
      'coca-cola can',
    };
    final firstTwo = '${words[0]} ${words[1]}'.toLowerCase();
    if (compoundManufacturers.contains(firstTwo)) {
      return '${words[0]} ${words[1]}';
    }
    return words.first;
  }
}

class _StarterSupplier {
  const _StarterSupplier({
    required this.id,
    required this.name,
    required this.address,
    required this.contactNo,
    required this.email,
    required this.vatNo,
    required this.bankDetails,
    required this.disPercent,
    required this.openingBalance,
    required this.balanceType,
  });

  final String id;
  final String name;
  final String address;
  final String contactNo;
  final String email;
  final String vatNo;
  final String bankDetails;
  final double disPercent;
  final double openingBalance;
  final String balanceType;
}

class _StarterMaterial {
  const _StarterMaterial({
    required this.id,
    required this.barcode,
    required this.name,
    required this.manufacturer,
    required this.category,
    required this.packing,
    required this.saleRate,
    required this.taxPercent,
    required this.stockQty,
  });

  final String id;
  final String barcode;
  final String name;
  final String manufacturer;
  final String category;
  final String packing;
  final double saleRate;
  final double taxPercent;
  final int stockQty;
}

class _StarterManufacturer {
  const _StarterManufacturer({
    required this.name,
  });

  final String name;
}

class _StarterCategory {
  const _StarterCategory({
    required this.name,
    this.description,
  });

  final String name;
  final String? description;
}

class _StarterPacking {
  const _StarterPacking({
    required this.name,
    this.description,
  });

  final String name;
  final String? description;
}

class _StarterInventoryStock {
  const _StarterInventoryStock({
    required this.materialId,
    required this.barcode,
    required this.name,
    required this.category,
    required this.qtyOnHand,
    required this.reorderLevel,
  });

  final String materialId;
  final String barcode;
  final String name;
  final String category;
  final int qtyOnHand;
  final int reorderLevel;
}

class _StarterSeedBundle {
  const _StarterSeedBundle({
    required this.bills,
    required this.lines,
  });

  final List<_StarterSalesBill> bills;
  final List<_StarterSalesLine> lines;
}

class _StarterSalesBill {
  const _StarterSalesBill({
    required this.id,
    required this.billNo,
    required this.customerId,
    required this.payMode,
    required this.status,
    required this.totalAmount,
    required this.balanceDue,
    required this.totalTax,
    required this.billDate,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String billNo;
  final String? customerId;
  final String payMode;
  final String status;
  final double totalAmount;
  final double balanceDue;
  final double totalTax;
  final DateTime billDate;
  final DateTime createdAt;
  final DateTime updatedAt;
}

class _StarterSalesLine {
  const _StarterSalesLine({
    required this.id,
    required this.salesBillId,
    required this.materialId,
    required this.barcodeNo,
    required this.materialType,
    required this.materialName,
    required this.batchNo,
    required this.packing,
    required this.quantity,
    required this.qtyCase,
    required this.rate,
    required this.discountPercent,
    required this.discountAmount,
    required this.taxPercent,
    required this.taxAmount,
    required this.amount,
    required this.lineNumber,
  });

  final String id;
  final String salesBillId;
  final String materialId;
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
}

_StarterSeedBundle _buildStarterSalesHistory(DateTime now) {
  final bills = <_StarterSalesBill>[];
  final lines = <_StarterSalesLine>[];
  final saleDate = DateTime.utc(now.year, now.month, now.day);
  var billSequence = 1;

  for (var dayIndex = 89; dayIndex >= 0; dayIndex--) {
    final day = saleDate.subtract(Duration(days: dayIndex));
    final weekendBonus = day.weekday == DateTime.friday || day.weekday == DateTime.saturday ? 1 : 0;
    final billCount = 1 + ((89 - dayIndex) % 3) + weekendBonus;

    for (var billOffset = 0; billOffset < billCount; billOffset++) {
      final billId = 'seed-sale-${day.millisecondsSinceEpoch}-$billOffset';
      final billNo =
          'CSK${day.year}${day.month.toString().padLeft(2, '0')}${day.day.toString().padLeft(2, '0')}-${billSequence.toString().padLeft(4, '0')}';
      final createdAt = DateTime.utc(
        day.year,
        day.month,
        day.day,
        11 + (billOffset % 7),
        (billOffset * 13) % 60,
      );
      final payModes = ['Cash', 'UPI', 'Card', 'Credit'];
      final payMode = payModes[(dayIndex + billOffset) % payModes.length];
      final customerId = payMode == 'Credit' ? 'CUST-${((89 - dayIndex) % 6) + 1}' : null;
      final status = payMode == 'Credit' ? 'partial' : 'paid';

      final lineCount = 2 + ((dayIndex + billOffset) % 3);
      var totalAmount = 0.0;
      var totalTax = 0.0;

      for (var lineIndex = 0; lineIndex < lineCount; lineIndex++) {
        final material = _starterMaterials[((89 - dayIndex) * 3 + (billOffset * 5) + lineIndex) % _starterMaterials.length];
        final isCaseHeavy = material.category.contains('Beer') && ((dayIndex + lineIndex) % 4 == 0);
        final qtyCase = isCaseHeavy ? 1 : 0;
        final quantity = 1 + ((dayIndex + billOffset + lineIndex) % 5);
        final grossUnits = quantity + (qtyCase * 12);
        final gross = material.saleRate * grossUnits;
        final discountPercent = ((dayIndex + lineIndex + billOffset) % 5 == 0) ? 5.0 : 0.0;
        final discountAmount = gross * (discountPercent / 100);
        final taxable = gross - discountAmount;
        final taxAmount = taxable * (material.taxPercent / 100);
        final amount = taxable + taxAmount;
        totalAmount += amount;
        totalTax += taxAmount;

        lines.add(
          _StarterSalesLine(
            id: '$billId-line-${lineIndex + 1}',
            salesBillId: billId,
            materialId: material.id,
            barcodeNo: material.barcode,
            materialType: material.category,
            materialName: material.name,
            batchNo: 'B-${day.month.toString().padLeft(2, '0')}${lineIndex + 1}',
            packing: material.packing,
            quantity: quantity,
            qtyCase: qtyCase,
            rate: material.saleRate,
            discountPercent: discountPercent,
            discountAmount: double.parse(discountAmount.toStringAsFixed(2)),
            taxPercent: material.taxPercent,
            taxAmount: double.parse(taxAmount.toStringAsFixed(2)),
            amount: double.parse(amount.toStringAsFixed(2)),
            lineNumber: lineIndex + 1,
          ),
        );
      }

      final roundedTotal = double.parse(totalAmount.toStringAsFixed(2));
      final roundedTax = double.parse(totalTax.toStringAsFixed(2));
      final balanceDue = payMode == 'Credit'
          ? double.parse((roundedTotal * 0.35).toStringAsFixed(2))
          : 0.0;

      bills.add(
        _StarterSalesBill(
          id: billId,
          billNo: billNo,
          customerId: customerId,
          payMode: payMode,
          status: status,
          totalAmount: roundedTotal,
          balanceDue: balanceDue,
          totalTax: roundedTax,
          billDate: day,
          createdAt: createdAt,
          updatedAt: createdAt,
        ),
      );

      billSequence += 1;
    }
  }

  return _StarterSeedBundle(bills: bills, lines: lines);
}


const _starterSuppliers = <_StarterSupplier>[
  _StarterSupplier(
    id: 'SUP-001',
    name: 'Royal Spirits Distributors',
    address: 'Panaji, Goa',
    contactNo: '9876543210',
    email: 'orders@royalspirits.test',
    vatNo: 'VAT-GOA-001',
    bankDetails: 'HDFC • 102233445566',
    disPercent: 3,
    openingBalance: 0,
    balanceType: 'Credit',
  ),
  _StarterSupplier(
    id: 'SUP-002',
    name: 'Sunset Beverage Co.',
    address: 'Mapusa, Goa',
    contactNo: '9822001122',
    email: 'trade@sunsetbev.test',
    vatNo: 'VAT-GOA-002',
    bankDetails: 'ICICI • 882211004455',
    disPercent: 2,
    openingBalance: 0,
    balanceType: 'Credit',
  ),
  _StarterSupplier(
    id: 'SUP-003',
    name: 'Cask & Barrel Wholesale',
    address: 'Margao, Goa',
    contactNo: '9811007788',
    email: 'hello@caskbarrel.test',
    vatNo: 'VAT-GOA-003',
    bankDetails: 'Axis • 556677889900',
    disPercent: 2.5,
    openingBalance: 0,
    balanceType: 'Credit',
  ),
];

const _starterMaterials = <_StarterMaterial>[
  _StarterMaterial(
    id: 'SKU-1001',
    barcode: '8901001000011',
    name: 'Royal Stag Whisky',
    manufacturer: 'Royal Stag',
    category: 'Whisky',
    packing: '750 ML',
    saleRate: 980,
    taxPercent: 18,
    stockQty: 24,
  ),
  _StarterMaterial(
    id: 'SKU-1002',
    barcode: '8901001000028',
    name: 'Blenders Pride Whisky',
    manufacturer: 'Blenders Pride',
    category: 'Whisky',
    packing: '750 ML',
    saleRate: 1290,
    taxPercent: 18,
    stockQty: 18,
  ),
  _StarterMaterial(
    id: 'SKU-1003',
    barcode: '8901001000035',
    name: 'Kingfisher Premium',
    manufacturer: 'Kingfisher',
    category: 'Mild Beer',
    packing: '650 ML',
    saleRate: 160,
    taxPercent: 12,
    stockQty: 48,
  ),
  _StarterMaterial(
    id: 'SKU-1004',
    barcode: '8901001000042',
    name: 'Bira White',
    manufacturer: 'Bira',
    category: 'Mild Beer',
    packing: '330 ML',
    saleRate: 140,
    taxPercent: 12,
    stockQty: 36,
  ),
  _StarterMaterial(
    id: 'SKU-1005',
    barcode: '8901001000059',
    name: 'Sula Red Wine',
    manufacturer: 'Sula',
    category: 'Wine',
    packing: '750 ML',
    saleRate: 1100,
    taxPercent: 18,
    stockQty: 12,
  ),
  _StarterMaterial(
    id: 'SKU-1006',
    barcode: '8901001000066',
    name: 'Bacardi White Rum',
    manufacturer: 'Bacardi',
    category: 'Rum',
    packing: '750 ML',
    saleRate: 1180,
    taxPercent: 18,
    stockQty: 16,
  ),
  _StarterMaterial(
    id: 'SKU-1007',
    barcode: '8901001000073',
    name: 'Magic Moments Vodka',
    manufacturer: 'Magic Moments',
    category: 'Vodka',
    packing: '750 ML',
    saleRate: 950,
    taxPercent: 18,
    stockQty: 14,
  ),
  _StarterMaterial(
    id: 'SKU-1008',
    barcode: '8901001000080',
    name: 'Coca-Cola Can',
    manufacturer: 'Coca-Cola',
    category: 'Soft Drink',
    packing: '300 ML',
    saleRate: 40,
    taxPercent: 5,
    stockQty: 60,
  ),
];

const _starterManufacturers = <_StarterManufacturer>[
  _StarterManufacturer(name: 'Royal Stag'),
  _StarterManufacturer(name: 'Blenders Pride'),
  _StarterManufacturer(name: 'Kingfisher'),
  _StarterManufacturer(name: 'Bira'),
  _StarterManufacturer(name: 'Sula'),
  _StarterManufacturer(name: 'Bacardi'),
  _StarterManufacturer(name: 'Magic Moments'),
  _StarterManufacturer(name: 'Coca-Cola'),
];

const _starterCategories = <_StarterCategory>[
  _StarterCategory(name: 'Beer', description: 'Pick the type: Mild or Fermented'),
  _StarterCategory(name: 'Wine', description: 'Red, white, rose, sparkling'),
  _StarterCategory(name: 'Whisky', description: 'Indian and imported whisky'),
  _StarterCategory(name: 'Rum', description: 'White and dark rum'),
  _StarterCategory(name: 'Vodka', description: 'Plain and flavored vodka'),
  _StarterCategory(name: 'Brandy', description: 'Brandy and cognac'),
  _StarterCategory(name: 'Gin', description: 'Dry and flavored gin'),
  _StarterCategory(name: 'Soft Drink', description: 'Mixers, soda and soft beverages'),
];

const _starterPackings = <_StarterPacking>[
  _StarterPacking(name: '750 ML', description: 'Standard bottle (spirits / wine)'),
  _StarterPacking(name: '650 ML', description: 'Standard beer bottle'),
  _StarterPacking(name: '500 ML (CAN)', description: 'Beer can / large beverage'),
  _StarterPacking(name: '375 ML', description: 'Half bottle (spirits / wine)'),
  _StarterPacking(name: '330 ML', description: 'Pint bottle / craft beer'),
  _StarterPacking(name: '330 ML (CAN)', description: 'Can (beer / craft)'),
  _StarterPacking(name: '300 ML', description: 'Can (soft drink / mixer)'),
  _StarterPacking(name: '180 ML', description: 'Quarter bottle (spirits / nip)'),
];

const _starterInventory = <_StarterInventoryStock>[
  _StarterInventoryStock(
    materialId: 'SKU-1001',
    barcode: '8901001000011',
    name: 'Royal Stag Whisky',
    category: 'Whisky',
    qtyOnHand: 24,
    reorderLevel: 8,
  ),
  _StarterInventoryStock(
    materialId: 'SKU-1002',
    barcode: '8901001000028',
    name: 'Blenders Pride Whisky',
    category: 'Whisky',
    qtyOnHand: 18,
    reorderLevel: 6,
  ),
  _StarterInventoryStock(
    materialId: 'SKU-1003',
    barcode: '8901001000035',
    name: 'Kingfisher Premium',
    category: 'Mild Beer',
    qtyOnHand: 48,
    reorderLevel: 20,
  ),
  _StarterInventoryStock(
    materialId: 'SKU-1004',
    barcode: '8901001000042',
    name: 'Bira White',
    category: 'Mild Beer',
    qtyOnHand: 36,
    reorderLevel: 12,
  ),
  _StarterInventoryStock(
    materialId: 'SKU-1005',
    barcode: '8901001000059',
    name: 'Sula Red Wine',
    category: 'Wine',
    qtyOnHand: 12,
    reorderLevel: 4,
  ),
  _StarterInventoryStock(
    materialId: 'SKU-1006',
    barcode: '8901001000066',
    name: 'Bacardi White Rum',
    category: 'Rum',
    qtyOnHand: 16,
    reorderLevel: 6,
  ),
  _StarterInventoryStock(
    materialId: 'SKU-1007',
    barcode: '8901001000073',
    name: 'Magic Moments Vodka',
    category: 'Vodka',
    qtyOnHand: 14,
    reorderLevel: 5,
  ),
  _StarterInventoryStock(
    materialId: 'SKU-1008',
    barcode: '8901001000080',
    name: 'Coca-Cola Can',
    category: 'Soft Drink',
    qtyOnHand: 60,
    reorderLevel: 24,
  ),
];

class _StarterLicenseHolder {
  const _StarterLicenseHolder({
    required this.permitNo,
    required this.name,
    required this.issuedDate,
    required this.whereGranted,
  });

  final String permitNo;
  final String name;
  final String issuedDate;
  final String whereGranted;
}

const _starterLicenseHolders = [
  _StarterLicenseHolder(permitNo: '20598', name: 'B J RAMA', issuedDate: '24-Mar-2017', whereGranted: 'Life Time'),
  _StarterLicenseHolder(permitNo: '181620', name: 'V.G.PAVLE', issuedDate: '24-Mar-2017', whereGranted: 'Life Time'),
  _StarterLicenseHolder(permitNo: '0169550', name: 'S.B.MHATRE', issuedDate: '24-Mar-2017', whereGranted: 'Life Time'),
  _StarterLicenseHolder(permitNo: '193809', name: 'SHETTY KUSHANATH', issuedDate: '24-Mar-2017', whereGranted: 'Life Time'),
  _StarterLicenseHolder(permitNo: '223708', name: 'DEEPAK ANANT JADHAV', issuedDate: '24-Mar-2017', whereGranted: 'Life Time'),
  _StarterLicenseHolder(permitNo: '193102', name: 'R.S.LONARE', issuedDate: '24-Mar-2017', whereGranted: 'Life Time'),
  _StarterLicenseHolder(permitNo: '223828', name: 'MHASKAR MADHUKAR', issuedDate: '24-Mar-2017', whereGranted: 'Life Time'),
  _StarterLicenseHolder(permitNo: '181373', name: 'M.B.GONDALI', issuedDate: '24-Mar-2017', whereGranted: 'Life Time'),
  _StarterLicenseHolder(permitNo: '003099', name: 'C.B.GUPTA', issuedDate: '24-Mar-2017', whereGranted: 'Life Time'),
  _StarterLicenseHolder(permitNo: '1192592', name: 'L.K.BOLKE', issuedDate: '24-Mar-2017', whereGranted: 'Life Time'),
  _StarterLicenseHolder(permitNo: '58370', name: 'V.J.KUBAL', issuedDate: '24-Mar-2017', whereGranted: 'Life Time'),
  _StarterLicenseHolder(permitNo: '32423', name: 'SHEREKAR GAJANAN', issuedDate: '24-Mar-2017', whereGranted: 'Life Time'),
  _StarterLicenseHolder(permitNo: '196247', name: 'SANJEEV THAKUR', issuedDate: '24-Mar-2017', whereGranted: 'Life Time'),
  _StarterLicenseHolder(permitNo: '0048681', name: 'PAWAR.R.M', issuedDate: '16-Apr-2017', whereGranted: 'Life Time'),
];
