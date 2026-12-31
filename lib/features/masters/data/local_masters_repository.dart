import 'dart:convert';

import 'package:drift/drift.dart' hide Column;

import '../../../core/clock.dart';
import '../../../core/config/app_config.dart';
import '../../../core/local/app_database.dart';
import '../../../core/local/db_paths.dart';
import '../../../core/local/material_lookup_cache.dart';
import '../../../core/network/api_exception.dart';
import '../../sales/data/models/material_dto.dart';
import 'liquor_type.dart';
import 'masters_api_repository.dart';
import 'models/category_dto.dart';
import 'models/manufacturer_dto.dart';
import 'models/packaging_dto.dart';
import 'models/save_category_request.dart';
import 'models/save_manufacturer_request.dart';
import 'models/save_material_request.dart';
import 'models/save_packaging_request.dart';
import 'models/save_supplier_request.dart';
import 'models/supplier_dto.dart';
import 'models/license_holder_dto.dart';
import 'models/save_license_holder_request.dart';

class LocalMastersRepository {
  LocalMastersRepository(this._db, this._remote, {this.onMaterialsChanged});

  final AppDatabase _db;
  final MastersApiRepository _remote;

  /// Called after any material is created or updated to refresh the
  /// in-memory lookup cache.
  final Future<void> Function()? onMaterialsChanged;

  Future<List<CategoryDto>> getCategories() async {
    final cached = await _getCachedCategories();
    if (AppConfig.offlineOnly) return cached;

    try {
      await syncPendingMasters();
      final remote = await _remote.getCategories();
      await _cacheCategories(remote);
      return await _getCachedCategories();
    } on ApiException catch (e) {
      if (cached.isNotEmpty && e.statusCode == null) return cached;
      if (cached.isNotEmpty && e.statusCode == 404) return cached;
      rethrow;
    }
  }

  Future<List<ManufacturerDto>> getManufacturers() async {
    final rows = await (_db.select(_db.cachedManufacturers)
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]))
        .get();
    return rows
        .map((row) => ManufacturerDto(name: row.name, description: row.description))
        .toList();
  }

  Future<ManufacturerDto> createManufacturer(SaveManufacturerRequest request) async {
    final name = request.name.trim();
    if (name.isEmpty) {
      throw const ApiException('Manufacturer name is required.');
    }

    final existing = await (_db.select(_db.cachedManufacturers)
          ..where((tbl) => tbl.name.lower().equals(name.toLowerCase())))
        .getSingleOrNull();
    if (existing != null) {
      throw const ApiException('Manufacturer already exists.');
    }

    final manufacturer = ManufacturerDto(
      name: name,
      description: request.description?.trim().isEmpty ?? true ? null : request.description?.trim(),
    );
    final now = DateTime.now().toUtc();
    await _db.into(_db.cachedManufacturers).insert(
          CachedManufacturersCompanion.insert(
            name: manufacturer.name,
            description: Value(manufacturer.description),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
          mode: InsertMode.insertOrReplace,
        );
    return manufacturer;
  }

  Future<ManufacturerDto> updateManufacturer(String previousName, SaveManufacturerRequest request) async {
    final nextName = request.name.trim();
    if (nextName.isEmpty) {
      throw const ApiException('Manufacturer name is required.');
    }

    final duplicate = await (_db.select(_db.cachedManufacturers)
          ..where((tbl) => tbl.name.lower().equals(nextName.toLowerCase())))
        .getSingleOrNull();
    if (duplicate != null && duplicate.name.toLowerCase() != previousName.toLowerCase()) {
      throw const ApiException('Another manufacturer already uses that name.');
    }

    final existing = await (_db.select(_db.cachedManufacturers)..where((tbl) => tbl.name.equals(previousName))).getSingleOrNull();
    final now = DateTime.now().toUtc();

    await _db.transaction(() async {
      if (previousName != nextName) {
        await (_db.delete(_db.cachedManufacturers)..where((tbl) => tbl.name.equals(previousName))).go();
        await (_db.update(_db.cachedMaterials)..where((tbl) => tbl.manufacturer.equals(previousName))).write(
          CachedMaterialsCompanion(
            manufacturer: Value(nextName),
            updatedAt: Value(now),
          ),
        );
      }
      await _db.into(_db.cachedManufacturers).insert(
            CachedManufacturersCompanion.insert(
              name: nextName,
              description: Value(request.description?.trim().isEmpty ?? true ? null : request.description?.trim()),
              createdAt: Value(existing?.createdAt ?? now),
              updatedAt: Value(now),
            ),
            mode: InsertMode.insertOrReplace,
          );
    });

    return ManufacturerDto(
      name: nextName,
      description: request.description?.trim().isEmpty ?? true ? null : request.description?.trim(),
    );
  }

  Future<List<PackagingDto>> getPackings() async {
    final rows = await (_db.select(_db.cachedPackings)
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]))
        .get();
    return rows
        .map((row) => PackagingDto(name: row.name, description: row.description))
        .toList();
  }

  Future<PackagingDto> createPacking(SavePackagingRequest request) async {
    final name = request.name.trim();
    if (name.isEmpty) {
      throw const ApiException('Packaging name is required.');
    }

    final existing = await (_db.select(_db.cachedPackings)
          ..where((tbl) => tbl.name.lower().equals(name.toLowerCase())))
        .getSingleOrNull();
    if (existing != null) {
      throw const ApiException('Packaging already exists.');
    }

    final packing = PackagingDto(
      name: name,
      description: request.description?.trim().isEmpty ?? true ? null : request.description?.trim(),
    );
    final now = DateTime.now().toUtc();
    await _db.into(_db.cachedPackings).insert(
          CachedPackingsCompanion.insert(
            name: packing.name,
            description: Value(packing.description),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
          mode: InsertMode.insertOrReplace,
        );
    return packing;
  }

  Future<PackagingDto> updatePacking(String previousName, SavePackagingRequest request) async {
    final nextName = request.name.trim();
    if (nextName.isEmpty) {
      throw const ApiException('Packaging name is required.');
    }

    final duplicate = await (_db.select(_db.cachedPackings)
          ..where((tbl) => tbl.name.lower().equals(nextName.toLowerCase())))
        .getSingleOrNull();
    if (duplicate != null && duplicate.name.toLowerCase() != previousName.toLowerCase()) {
      throw const ApiException('Another packaging already uses that name.');
    }

    final existing = await (_db.select(_db.cachedPackings)..where((tbl) => tbl.name.equals(previousName))).getSingleOrNull();
    final now = DateTime.now().toUtc();

    await _db.transaction(() async {
      if (previousName != nextName) {
        await (_db.delete(_db.cachedPackings)..where((tbl) => tbl.name.equals(previousName))).go();
        await (_db.update(_db.cachedMaterials)..where((tbl) => tbl.packing.equals(previousName))).write(
          CachedMaterialsCompanion(
            packing: Value(nextName),
            updatedAt: Value(now),
          ),
        );
      }
      await _db.into(_db.cachedPackings).insert(
            CachedPackingsCompanion.insert(
              name: nextName,
              description: Value(request.description?.trim().isEmpty ?? true ? null : request.description?.trim()),
              createdAt: Value(existing?.createdAt ?? now),
              updatedAt: Value(now),
            ),
            mode: InsertMode.insertOrReplace,
          );
    });

    return PackagingDto(
      name: nextName,
      description: request.description?.trim().isEmpty ?? true ? null : request.description?.trim(),
    );
  }

  Future<List<LicenseHolderDto>> getLicenseHolders() async {
    final rows = await (_db.select(_db.cachedLicenseHolders)
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]))
        .get();
    return rows.map(_holderFromRow).toList();
  }

  static LicenseHolderDto _holderFromRow(CachedLicenseHolder row) => LicenseHolderDto(
        id: row.id,
        permitNo: row.permitNo,
        name: row.name,
        issuedDate: row.issuedDate,
        expiryDate: row.expiryDate,
        whereGranted: row.whereGranted,
        city: row.city,
        validity: row.validity,
        address: row.address,
        contactNo: row.contactNo,
        remark: row.remark,
        category: row.category,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
      );

  /// Permits the sales screen rotates through, one per bill: License
  /// Holders only (never Frequent Buyers), minus expired permits and One
  /// Time permits that already have a bill.
  Future<List<LicenseHolderDto>> getRotationLicenseHolders() async {
    final used = await _db.customSelect(
      "SELECT DISTINCT LOWER(permit_no) AS p FROM cached_sales_bills "
      "WHERE permit_no IS NOT NULL AND status != 'returned'",
    ).get();
    final usedPermits = used.map((r) => r.read<String>('p')).toSet();
    final all = await getLicenseHolders();
    return all
        .where((h) => !h.isFrequentBuyer && h.permitNo.trim().isNotEmpty)
        .where((h) => !(h.isOneTime && usedPermits.contains(h.permitNo.toLowerCase())))
        .where((h) => !h.isExpiredOn(AppClock.now()))
        .toList();
  }

  static String? _clean(String? v) => (v == null || v.trim().isEmpty) ? null : v.trim();

  static String _validity(String v) =>
      LicenseHolderDto.validities.contains(v) ? v : LicenseHolderDto.lifetime;

  static String _holderCategory(String v) =>
      v == LicenseHolderDto.frequentBuyer ? LicenseHolderDto.frequentBuyer : LicenseHolderDto.licenseHolder;

  void _validateHolder(SaveLicenseHolderRequest request) {
    if (!request.isFrequentBuyer && request.permitNo.trim().isEmpty) {
      throw const ApiException('Permit Number is required.');
    }
    if (request.name.trim().isEmpty) {
      throw ApiException(request.isFrequentBuyer ? 'Name is required.' : 'Permit Holder Name is required.');
    }
    if (_clean(request.expiryDate) != null && parsePermitDate(request.expiryDate) == null) {
      throw ApiException('Expiry date "${request.expiryDate}" isn\'t a date. Write it like 24-Mar-2030.');
    }
  }

  CachedLicenseHoldersCompanion _holderCompanion(SaveLicenseHolderRequest r) => CachedLicenseHoldersCompanion(
        permitNo: Value(r.permitNo.trim()),
        name: Value(r.name.trim()),
        issuedDate: Value(_clean(r.issuedDate)),
        expiryDate: Value(_clean(r.expiryDate)),
        whereGranted: Value(_clean(r.whereGranted)),
        city: Value(_clean(r.city)),
        validity: Value(_validity(r.validity)),
        address: Value(_clean(r.address)),
        contactNo: Value(_clean(r.contactNo)),
        remark: Value(_clean(r.remark)),
        category: Value(_holderCategory(r.category)),
      );

  Future<LicenseHolderDto> createLicenseHolder(SaveLicenseHolderRequest request) async {
    _validateHolder(request);
    final permitNo = request.permitNo.trim();
    if (permitNo.isNotEmpty) {
      final existing = await (_db.select(_db.cachedLicenseHolders)
            ..where((tbl) => tbl.permitNo.lower().equals(permitNo.toLowerCase())))
          .get();
      if (existing.isNotEmpty) {
        throw const ApiException('A license holder with this permit number already exists.');
      }
    }

    final now = DateTime.now().toUtc();
    // Frequent buyers have no permit; key them by a generated id.
    // (A holder whose permit no was edited keeps its old id, so a new
    // holder given that old number gets a fresh id instead of replacing it.)
    final idTaken = permitNo.isNotEmpty &&
        await (_db.select(_db.cachedLicenseHolders)..where((t) => t.id.equals(permitNo))).getSingleOrNull() != null;
    final id = permitNo.isEmpty
        ? 'FB-${DbPaths.newId()}'
        : idTaken
            ? 'LH-${DbPaths.newId()}'
            : permitNo;
    await _db.into(_db.cachedLicenseHolders).insert(
          _holderCompanion(request).copyWith(id: Value(id), createdAt: Value(now), updatedAt: Value(now)),
          mode: InsertMode.insertOrReplace,
        );
    final row = await (_db.select(_db.cachedLicenseHolders)..where((t) => t.id.equals(id))).getSingle();
    return _holderFromRow(row);
  }

  Future<LicenseHolderDto> updateLicenseHolder(String id, SaveLicenseHolderRequest request) async {
    _validateHolder(request);
    final permitNo = request.permitNo.trim();
    if (permitNo.isNotEmpty) {
      final duplicates = await (_db.select(_db.cachedLicenseHolders)
            ..where((tbl) => tbl.permitNo.lower().equals(permitNo.toLowerCase())))
          .get();
      if (duplicates.any((d) => d.id != id)) {
        throw const ApiException('Another license holder already has this permit number.');
      }
    }

    final now = DateTime.now().toUtc();
    await (_db.update(_db.cachedLicenseHolders)..where((tbl) => tbl.id.equals(id))).write(
      _holderCompanion(request).copyWith(updatedAt: Value(now)),
    );
    final row = await (_db.select(_db.cachedLicenseHolders)..where((t) => t.id.equals(id))).getSingle();
    return _holderFromRow(row);
  }

  Future<void> deleteLicenseHolder(String id) async {
    await (_db.delete(_db.cachedLicenseHolders)..where((tbl) => tbl.id.equals(id))).go();
  }

  // ── Bulk delete ─────────────────────────────────────────────────────

  /// Deletes the given master records, skipping any that are still in use
  /// so bills, stock and reports never point at a missing record:
  /// - material: on any sale/purchase/return line, or stock on hand ≠ 0
  /// - supplier: on any purchase bill or purchase return
  /// - category / manufacturer / packaging: used by any material
  /// - license holder: always deletable (bills keep the permit as text)
  ///
  /// [ids] are ids for materials, suppliers and license holders, and names
  /// for categories, manufacturers and packagings.
  Future<BulkDeleteResult> deleteMasters(MasterKind kind, Iterable<String> ids) async {
    final deleted = <String>[];
    final kept = <String, String>{};

    Future<bool> any(String sql, String value) async =>
        (await _db.customSelect('$sql LIMIT 1', variables: [Variable.withString(value)]).get()).isNotEmpty;

    await _db.transaction(() async {
      for (final id in ids.toSet()) {
        final String? reason = switch (kind) {
          MasterKind.material => await any('SELECT 1 FROM cached_sale_line_items WHERE material_id = ?', id) ||
                  await any('SELECT 1 FROM cached_purchase_line_items WHERE material_id = ?', id) ||
                  await any('SELECT 1 FROM sales_return_entries WHERE material_id = ?', id) ||
                  await any('SELECT 1 FROM purchase_return_entries WHERE material_id = ?', id)
              ? 'on bills'
              : await any('SELECT 1 FROM cached_inventory_stocks WHERE material_id = ? AND qty_on_hand <> 0', id)
                  ? 'has stock'
                  : null,
          MasterKind.supplier => await any('SELECT 1 FROM cached_purchase_bills WHERE supplier_id = ?', id) ||
                  await any('SELECT 1 FROM purchase_return_entries WHERE supplier_id = ?', id)
              ? 'on purchase bills'
              : null,
          MasterKind.category =>
            await any('SELECT 1 FROM cached_materials WHERE TRIM(category) = TRIM(?) COLLATE NOCASE', id)
                ? 'used by products'
                : null,
          MasterKind.manufacturer =>
            await any('SELECT 1 FROM cached_materials WHERE TRIM(manufacturer) = TRIM(?) COLLATE NOCASE', id)
                ? 'used by products'
                : null,
          MasterKind.packaging =>
            await any('SELECT 1 FROM cached_materials WHERE TRIM(packing) = TRIM(?) COLLATE NOCASE', id)
                ? 'used by products'
                : null,
          MasterKind.licenseHolder => null,
        };
        if (reason != null) {
          kept[id] = reason;
          continue;
        }

        switch (kind) {
          case MasterKind.material:
            await (_db.delete(_db.cachedMaterials)..where((t) => t.id.equals(id))).go();
            await (_db.delete(_db.cachedInventoryStocks)..where((t) => t.materialId.equals(id))).go();
            await _clearQueueFor('material', id);
          case MasterKind.supplier:
            await (_db.delete(_db.cachedSuppliers)..where((t) => t.id.equals(id))).go();
            await _clearQueueFor('supplier', id);
          case MasterKind.category:
            await (_db.delete(_db.cachedCategories)..where((t) => t.name.equals(id))).go();
            await _clearQueueFor('category', id);
          case MasterKind.manufacturer:
            await (_db.delete(_db.cachedManufacturers)..where((t) => t.name.equals(id))).go();
          case MasterKind.packaging:
            await (_db.delete(_db.cachedPackings)..where((t) => t.name.equals(id))).go();
          case MasterKind.licenseHolder:
            await (_db.delete(_db.cachedLicenseHolders)..where((t) => t.id.equals(id))).go();
        }
        deleted.add(id);
      }
    });

    if (kind == MasterKind.material && deleted.isNotEmpty) await onMaterialsChanged?.call();
    return BulkDeleteResult(deleted: deleted, kept: kept);
  }

  /// Saves imported holders. A row whose permit number (or, for frequent
  /// buyers, name) is already on file updates that holder in place, keeping
  /// its id and created date; anything else is added. Never matches by id:
  /// a holder whose permit no was edited keeps its old id, and a new holder
  /// given that old number must not replace them.
  Future<void> batchUpsertLicenseHolders(List<SaveLicenseHolderRequest> requests) async {
    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      final existing = await _db.select(_db.cachedLicenseHolders).get();
      final idByPermit = {
        for (final h in existing)
          if (h.permitNo.trim().isNotEmpty) h.permitNo.trim().toLowerCase(): h.id,
      };
      final buyerIdByName = {
        for (final h in existing)
          if (h.permitNo.trim().isEmpty) h.name.trim().toLowerCase(): h.id,
      };
      final takenIds = {for (final h in existing) h.id};

      for (final req in requests) {
        final permitNo = req.permitNo.trim();
        final name = req.name.trim();
        if (name.isEmpty) continue;
        if (permitNo.isEmpty && !req.isFrequentBuyer) continue;

        final match = permitNo.isNotEmpty ? idByPermit[permitNo.toLowerCase()] : buyerIdByName[name.toLowerCase()];
        if (match != null) {
          await (_db.update(_db.cachedLicenseHolders)..where((t) => t.id.equals(match)))
              .write(_holderCompanion(req).copyWith(updatedAt: Value(now)));
          continue;
        }

        final id = permitNo.isEmpty
            ? 'FB-${DbPaths.newId()}'
            : takenIds.contains(permitNo)
                ? 'LH-${DbPaths.newId()}'
                : permitNo;
        await _db.into(_db.cachedLicenseHolders).insert(
              _holderCompanion(req).copyWith(id: Value(id), createdAt: Value(now), updatedAt: Value(now)),
            );
        takenIds.add(id);
        if (permitNo.isNotEmpty) {
          idByPermit[permitNo.toLowerCase()] = id;
        } else {
          buyerIdByName[name.toLowerCase()] = id;
        }
      }
    });
  }

  Future<List<CategoryDto>> _getCachedCategories() async {
    final pendingNames = await _pendingCategoryNames();
    final rows = await (_db.select(_db.cachedCategories)
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]))
        .get();
    return rows
        .map(
          (row) => CategoryDto(
            name: row.name,
            description: row.description,
            isPendingSync: pendingNames.contains(row.name.toLowerCase()),
          ),
        )
        .toList();
  }

  Future<CategoryDto> createCategory(SaveCategoryRequest request) async {
    final name = request.name.trim();
    if (name.isEmpty) {
      throw const ApiException('Category name is required.');
    }

    final existing = await (_db.select(_db.cachedCategories)
          ..where((tbl) => tbl.name.lower().equals(name.toLowerCase())))
        .getSingleOrNull();
    if (existing != null) {
      throw const ApiException('Category already exists.');
    }

    if (AppConfig.offlineOnly) {
      final category = CategoryDto(
        name: name,
        description: request.description?.trim().isEmpty ?? true ? null : request.description?.trim(),
        isPendingSync: true,
      );
      await _upsertCategoryRecord(category, syncStatus: 'pending_create');
      await _enqueueSync(
        entityType: 'category',
        entityId: category.name,
        operation: 'create',
        payload: SaveCategoryRequest(name: category.name, description: category.description).toJson(),
      );
      return category;
    }
    try {
      final created = await _remote.createCategory(
        SaveCategoryRequest(
          name: name,
          description: request.description?.trim().isEmpty ?? true ? null : request.description?.trim(),
        ),
      );
      await _upsertCategoryRecord(created, syncStatus: 'synced');
      return created;
    } on ApiException catch (e) {
      if (e.statusCode != null && e.statusCode != 404) rethrow;

      final category = CategoryDto(
        name: name,
        description: request.description?.trim().isEmpty ?? true ? null : request.description?.trim(),
        isPendingSync: true,
      );
      await _upsertCategoryRecord(category, syncStatus: 'pending_create');
      await _enqueueSync(
        entityType: 'category',
        entityId: category.name,
        operation: 'create',
        payload: SaveCategoryRequest(name: category.name, description: category.description).toJson(),
      );
      return category;
    }
  }

  Future<CategoryDto> updateCategory(String previousName, SaveCategoryRequest request) async {
    final nextName = request.name.trim();
    if (nextName.isEmpty) {
      throw const ApiException('Category name is required.');
    }

    final duplicate = await (_db.select(_db.cachedCategories)
          ..where((tbl) => tbl.name.lower().equals(nextName.toLowerCase())))
        .getSingleOrNull();
    if (duplicate != null && duplicate.name.toLowerCase() != previousName.toLowerCase()) {
      throw const ApiException('Another category already uses that name.');
    }

    final trimmedDescription = request.description?.trim().isEmpty ?? true ? null : request.description?.trim();
    if (AppConfig.offlineOnly) {
      final cached = await (_db.select(_db.cachedCategories)..where((tbl) => tbl.name.equals(previousName))).getSingleOrNull();
      final syncStatus = cached == null ? 'pending_create' : 'pending_update';
      final pending = CategoryDto(name: nextName, description: trimmedDescription, isPendingSync: true);
      await _db.transaction(() async {
        await _renameCategoryReferences(previousName: previousName, nextName: nextName);
        await _upsertCategoryRecord(pending, syncStatus: syncStatus, preserveCreatedAt: cached?.createdAt);
        await _enqueueSync(
          entityType: 'category',
          entityId: nextName,
          operation: syncStatus == 'pending_create' ? 'create' : 'update',
          payload: SaveCategoryRequest(name: nextName, description: trimmedDescription).toJson(),
          previousEntityId: previousName == nextName ? null : previousName,
        );
      });
      return pending;
    }
    try {
      final saved = await _remote.updateCategory(previousName, SaveCategoryRequest(name: nextName, description: trimmedDescription));
      await _db.transaction(() async {
        await _renameCategoryReferences(previousName: previousName, nextName: saved.name);
        await _upsertCategoryRecord(saved, syncStatus: 'synced');
      });
      return saved;
    } on ApiException catch (e) {
      if (e.statusCode != null && e.statusCode != 404) rethrow;

      final cached = await (_db.select(_db.cachedCategories)..where((tbl) => tbl.name.equals(previousName))).getSingleOrNull();
      final syncStatus = cached == null ? 'pending_create' : 'pending_update';
      final pending = CategoryDto(name: nextName, description: trimmedDescription, isPendingSync: true);

      await _db.transaction(() async {
        await _renameCategoryReferences(previousName: previousName, nextName: nextName);
        await _upsertCategoryRecord(
          pending,
          syncStatus: syncStatus,
          preserveCreatedAt: cached?.createdAt,
        );
        await _enqueueSync(
          entityType: 'category',
          entityId: nextName,
          operation: syncStatus == 'pending_create' ? 'create' : 'update',
          payload: SaveCategoryRequest(name: nextName, description: trimmedDescription).toJson(),
          previousEntityId: previousName == nextName ? null : previousName,
        );
      });
      return pending;
    }
  }

  Future<List<SupplierDto>> getSuppliers() async {
    final cached = await _getCachedSuppliers();
    if (AppConfig.offlineOnly) return cached;

    try {
      await syncPendingMasters();
      final remote = await _remote.getSuppliers();
      await _cacheSuppliers(remote);
      return await _getCachedSuppliers();
    } on ApiException catch (e) {
      if (cached.isNotEmpty && e.statusCode == null) return cached;
      rethrow;
    }
  }

  Future<SupplierDto> createSupplier(SaveSupplierRequest request) async {
    if (AppConfig.offlineOnly) {
      final local = SupplierDto(
        id: 'local-supplier-${DbPaths.newId()}',
        name: request.name,
        address: request.address,
        contactNo: request.contactNo,
        email: request.email,
        vatNo: request.vatNo,
        bankDetails: request.bankDetails,
        disPercent: request.disPercent,
        openingBalance: request.openingBalance,
        balanceType: request.balanceType,
        isPendingSync: true,
      );
      await _upsertSupplier(local, syncStatus: 'pending_create');
      await _enqueueSync(
        entityType: 'supplier',
        entityId: local.id,
        operation: 'create',
        payload: request.toJson(),
      );
      return local;
    }
    try {
      final created = await _remote.createSupplier(request);
      await _upsertSupplier(created, syncStatus: 'synced');
      return created;
    } on ApiException catch (e) {
      if (e.statusCode != null) rethrow;

      final local = SupplierDto(
        id: 'local-supplier-${DbPaths.newId()}',
        name: request.name,
        address: request.address,
        contactNo: request.contactNo,
        email: request.email,
        vatNo: request.vatNo,
        bankDetails: request.bankDetails,
        disPercent: request.disPercent,
        openingBalance: request.openingBalance,
        balanceType: request.balanceType,
        isPendingSync: true,
      );

      await _upsertSupplier(local, syncStatus: 'pending_create');
      await _enqueueSync(
        entityType: 'supplier',
        entityId: local.id,
        operation: 'create',
        payload: request.toJson(),
      );
      return local;
    }
  }

  Future<SupplierDto> updateSupplier(String id, SaveSupplierRequest request) async {
    if (AppConfig.offlineOnly) {
      final cached = await (_db.select(_db.cachedSuppliers)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
      final local = SupplierDto(
        id: id,
        name: request.name,
        address: request.address,
        contactNo: request.contactNo,
        email: request.email,
        vatNo: request.vatNo,
        bankDetails: request.bankDetails,
        disPercent: request.disPercent,
        openingBalance: request.openingBalance,
        balanceType: request.balanceType,
        isPendingSync: true,
      );
      final nextStatus = cached?.syncStatus == 'pending_create' ? 'pending_create' : 'pending_update';
      await _upsertSupplier(local, syncStatus: nextStatus, preserveCreatedAt: cached?.createdAt);
      await _enqueueSync(
        entityType: 'supplier',
        entityId: id,
        operation: nextStatus == 'pending_create' ? 'create' : 'update',
        payload: request.toJson(),
      );
      return local;
    }
    try {
      final updated = await _remote.updateSupplier(id, request);
      await _upsertSupplier(updated, syncStatus: 'synced');
      return updated;
    } on ApiException catch (e) {
      if (e.statusCode != null) rethrow;

      final cached = await (_db.select(_db.cachedSuppliers)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

      final local = SupplierDto(
        id: id,
        name: request.name,
        address: request.address,
        contactNo: request.contactNo,
        email: request.email,
        vatNo: request.vatNo,
        bankDetails: request.bankDetails,
        disPercent: request.disPercent,
        openingBalance: request.openingBalance,
        balanceType: request.balanceType,
        isPendingSync: true,
      );

      final nextStatus = cached?.syncStatus == 'pending_create' ? 'pending_create' : 'pending_update';
      await _upsertSupplier(local, syncStatus: nextStatus, preserveCreatedAt: cached?.createdAt);
      await _enqueueSync(
        entityType: 'supplier',
        entityId: id,
        operation: nextStatus == 'pending_create' ? 'create' : 'update',
        payload: request.toJson(),
      );
      return local;
    }
  }

  Future<List<MaterialDto>> getMaterials() async {
    final cached = await _getCachedMaterials();
    if (AppConfig.offlineOnly) return cached;

    try {
      await syncPendingMasters();
      final remote = await _remote.getMaterials();
      await _cacheMaterials(remote);
      return await _getCachedMaterials();
    } on ApiException catch (e) {
      if (cached.isNotEmpty && e.statusCode == null) return cached;
      rethrow;
    }
  }

  Future<MaterialDto> createMaterial(SaveMaterialRequest request) async {
    _validateMaterialNumbers(request);
    await ensureManufacturerExists(request.manufacturer);
    final cat = normalizeLiquorCategory(request.category, request.liquorType);
    await ensureCategoryExists(cat.category);
    final id = await newMaterialId(request.scmCode ?? request.id, request.barcode);
    final local = await _localMaterial(id, request, null);
    if (!AppConfig.offlineOnly) {
      try {
        final created = await _remote.createMaterial(request);
        final merged = local.copyWith(id: created.id, stockQty: created.stockQty, isPendingSync: false);
        await _upsertMaterial(merged, syncStatus: 'synced');
        await onMaterialsChanged?.call();
        return merged;
      } on ApiException catch (e) {
        if (e.statusCode != null) rethrow;
      }
    }
    await _upsertMaterial(local, syncStatus: 'pending_create');
    await _enqueueSync(
      entityType: 'material',
      entityId: local.id,
      operation: 'create',
      payload: request.toJson(),
    );
    await onMaterialsChanged?.call();
    return local;
  }

  /// Rates can't be negative and a discount must be 0–100 %, or every
  /// bill of the item would come out wrong (form and Excel import alike).
  void _validateMaterialNumbers(SaveMaterialRequest r) {
    if (r.saleRate < 0 || r.wholesaleRate < 0) {
      throw const ApiException('Rates cannot be negative.');
    }
    if (r.discountPercent < 0 || r.discountPercent > 100) {
      throw ApiException('Discount must be between 0 and 100% (got ${r.discountPercent}).');
    }
    if (r.taxPercent < 0) {
      throw const ApiException('Tax cannot be negative.');
    }
  }

  /// The unique key for a new material. One SCM code can come with several
  /// barcodes (and one barcode with several SCM codes); the pair must be
  /// new. The first material on an SCM code keys by the code itself, the
  /// rest by `SCM/barcode`.
  Future<String> newMaterialId(String rawScm, String? rawBarcode) async {
    final scm = rawScm.trim();
    final barcode = (rawBarcode ?? '').trim().isEmpty ? scm : rawBarcode!.trim();
    final rows = await (_db.select(_db.cachedMaterials)
          ..where((t) => t.id.equals(scm) | t.scmCode.equals(scm)))
        .get();
    if (rows.any((r) => r.barcode == barcode)) {
      throw ApiException('SCM code $scm with barcode $barcode already exists.');
    }
    if (!rows.any((r) => r.id == scm)) return scm;
    final composite = '$scm/$barcode';
    if (rows.any((r) => r.id == composite)) {
      throw ApiException('SCM code $scm with barcode $barcode already exists.');
    }
    return composite;
  }

  /// Builds the saved row: normalised category/type, counter brand name
  /// (blank → display name) and its ID.
  Future<MaterialDto> _localMaterial(String id, SaveMaterialRequest r, CachedMaterial? cached) async {
    final cat = normalizeLiquorCategory(r.category, r.liquorType);
    final scm = (cached?.scmCode.isNotEmpty ?? false) ? cached!.scmCode : (r.scmCode ?? r.id).trim();
    final typedName =
        r.counterBrandName.trim().isEmpty ? defaultCounterBrandName(r.name) : r.counterBrandName.trim();
    // "KINGFISHER STRONG" and "Kingfisher Strong" are one counter brand:
    // keep the spelling it already has so reports group it as one line.
    final counterName = await _db.existingCounterBrandName(typedName) ?? typedName;
    final sameBrand = cached != null &&
        AppDatabase.normalizeCounterBrand(cached.counterBrandName) == AppDatabase.normalizeCounterBrand(counterName) &&
        cached.counterBrandId.isNotEmpty;
    return MaterialDto(
      id: id,
      barcode: (r.barcode ?? '').trim().isNotEmpty ? r.barcode!.trim() : (cached?.barcode ?? scm),
      name: r.name.trim(),
      manufacturer: r.manufacturer,
      category: cat.category,
      packing: r.packing,
      saleRate: r.saleRate,
      taxPercent: r.taxPercent,
      stockQty: cached?.stockQty ?? 0,
      isActive: r.isActive,
      isPendingSync: true,
      scmCode: scm,
      liquorType: cat.type,
      counterBrandName: counterName,
      counterBrandId: sameBrand ? cached.counterBrandId : await _db.counterBrandIdFor(counterName),
      wholesaleRate: r.wholesaleRate,
      discountPercent: r.discountPercent,
      defaultSupplierId: r.defaultSupplierId.trim(),
    );
  }

  Future<MaterialDto> updateMaterial(String id, SaveMaterialRequest request) async {
    _validateMaterialNumbers(request);
    await ensureManufacturerExists(request.manufacturer);
    final cat = normalizeLiquorCategory(request.category, request.liquorType);
    await ensureCategoryExists(cat.category);
    final cached = await (_db.select(_db.cachedMaterials)..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
    final local = await _localMaterial(id, request, cached);
    // A new barcode must not recreate an SCM code + barcode pair that
    // another material already is.
    final clash = await (_db.select(_db.cachedMaterials)
          ..where((t) =>
              t.id.equals(id).not() &
              (t.scmCode.equals(local.scmCode) | t.id.equals(local.scmCode)) &
              t.barcode.equals(local.barcode)))
        .get();
    if (clash.isNotEmpty) {
      throw ApiException('SCM code ${local.scmCode} with barcode ${local.barcode} already exists.');
    }
    if (!AppConfig.offlineOnly) {
      try {
        final updated = await _remote.updateMaterial(id, request);
        final merged = local.copyWith(stockQty: updated.stockQty, isPendingSync: false);
        await _upsertMaterial(merged, syncStatus: 'synced', preserveCreatedAt: cached?.createdAt);
        await onMaterialsChanged?.call();
        return merged;
      } on ApiException catch (e) {
        if (e.statusCode != null) rethrow;
      }
    }
    final nextStatus = cached?.syncStatus == 'pending_create' ? 'pending_create' : 'pending_update';
    await _upsertMaterial(local, syncStatus: nextStatus, preserveCreatedAt: cached?.createdAt);
    await _enqueueSync(
      entityType: 'material',
      entityId: id,
      operation: nextStatus == 'pending_create' ? 'create' : 'update',
      payload: request.toJson(),
    );
    await onMaterialsChanged?.call();
    return local;
  }

  /// The material for a scanned [barcode] (or typed SCM code / id). When
  /// several materials share it (same counter brand, different SCM rows),
  /// picks the active one with the most stock.
  Future<MaterialDto?> getMaterialByBarcode(String barcode) async {
    final code = barcode.trim();
    final all = await _getCachedMaterials();
    return pickMaterialForCode(all, code);
  }

  Future<int> getPendingSyncCount({Set<String>? entityTypes}) async {
    final countExp = _db.syncQueueItems.id.count();
    final query = _db.selectOnly(_db.syncQueueItems);
    if (entityTypes != null && entityTypes.isNotEmpty) {
      query.where(_db.syncQueueItems.entityType.isIn(entityTypes));
    }
    query.addColumns([countExp]);
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }

  Stream<int> watchPendingSyncCount({Set<String>? entityTypes}) {
    final countExp = _db.syncQueueItems.id.count();
    final query = _db.selectOnly(_db.syncQueueItems);
    if (entityTypes != null && entityTypes.isNotEmpty) {
      query.where(_db.syncQueueItems.entityType.isIn(entityTypes));
    }
    query.addColumns([countExp]);
    return query.watchSingle().map((row) => row.read(countExp) ?? 0);
  }

  Future<void> syncPendingMasters() async {
    final rows = await (_db.select(_db.syncQueueItems)
          ..where((tbl) => tbl.status.equals('pending'))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.createdAt), (tbl) => OrderingTerm.asc(tbl.id)]))
        .get();

    if (rows.isEmpty) return;

    final latestByEntity = <String, SyncQueueItem>{};
    for (final row in rows) {
      latestByEntity['${row.entityType}:${row.entityId}'] = row;
    }

    for (final item in latestByEntity.values) {
      try {
        await _markQueueProcessing(item.entityType, item.entityId);

        switch (item.entityType) {
          case 'category':
            await _syncCategory(item);
            break;
          case 'supplier':
            await _syncSupplier(item);
            break;
          case 'material':
            await _syncMaterial(item);
            break;
        }
      } on ApiException catch (e) {
        if (e.statusCode == null) {
          await _markQueuePending(
            item.entityType,
            item.entityId,
            lastError: e.message,
          );
          rethrow;
        }

        await _markQueueFailed(
          item.entityType,
          item.entityId,
          lastError: e.message,
        );
      }
    }
  }

  Future<List<SupplierDto>> _getCachedSuppliers() async {
    final rows = await (_db.select(_db.cachedSuppliers)
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.name)]))
        .get();
    return rows
        .map(
          (row) => SupplierDto(
            id: row.id,
            name: row.name,
            address: row.address,
            contactNo: row.contactNo,
            email: row.email,
            vatNo: row.vatNo,
            bankDetails: row.bankDetails,
            disPercent: row.disPercent,
            openingBalance: row.openingBalance,
            balanceType: row.balanceType,
            isPendingSync: row.syncStatus != 'synced',
          ),
        )
        .toList();
  }

  Future<List<MaterialDto>> _getCachedMaterials() async {
    final rows = await _db.customSelect('''
      SELECT 
        m.id,
        m.barcode,
        m.name,
        COALESCE(m.manufacturer, '') AS manufacturer,
        COALESCE(m.category, '') AS category,
        COALESCE(m.packing, '') AS packing,
        COALESCE(m.sale_rate, 0.0) AS sale_rate,
        COALESCE(m.tax_percent, 0.0) AS tax_percent,
        COALESCE(s.qty_on_hand, 0) AS stock_qty,
        COALESCE(m.is_active, 1) AS is_active,
        COALESCE(m.sync_status, 'synced') AS sync_status,
        m.scm_code, m.liquor_type, m.counter_brand_name, m.counter_brand_id,
        m.wholesale_rate, m.discount_percent, m.default_supplier_id
      FROM cached_materials m
      LEFT JOIN cached_inventory_stocks s ON s.material_id = m.id
      ORDER BY m.name ASC
    ''').get();

    return rows.map((row) {
      final rawStock = row.readNullable<int>('stock_qty') ?? 0;
      return MaterialDto(
        id: row.readNullable<String>('id') ?? '',
        barcode: row.readNullable<String>('barcode') ?? '',
        name: row.readNullable<String>('name') ?? '',
        manufacturer: row.readNullable<String>('manufacturer') ?? '',
        category: row.readNullable<String>('category') ?? '',
        packing: row.readNullable<String>('packing') ?? '',
        saleRate: row.readNullable<double>('sale_rate') ?? 0.0,
        taxPercent: row.readNullable<double>('tax_percent') ?? 0.0,
        stockQty: rawStock < 0 ? 0 : rawStock,
        isActive: (row.readNullable<bool>('is_active') ?? (row.readNullable<int>('is_active') == 1)),
        isPendingSync: (row.readNullable<String>('sync_status') ?? 'synced') != 'synced',
        scmCode: _nonEmpty(row.readNullable<String>('scm_code')) ?? row.readNullable<String>('id'),
        liquorType: row.readNullable<String>('liquor_type') ?? '',
        counterBrandName: row.readNullable<String>('counter_brand_name') ?? '',
        counterBrandId: row.readNullable<String>('counter_brand_id') ?? '',
        wholesaleRate: row.readNullable<double>('wholesale_rate') ?? 0,
        discountPercent: row.readNullable<double>('discount_percent') ?? 0,
        defaultSupplierId: row.readNullable<String>('default_supplier_id') ?? '',
      );
    }).toList();
  }

  static String? _nonEmpty(String? v) => (v == null || v.isEmpty) ? null : v;

  Future<void> _cacheSuppliers(List<SupplierDto> suppliers) async {
    final pendingIds = await _pendingSupplierIds();

    await _db.batch((batch) {
      for (final supplier in suppliers) {
        if (pendingIds.contains(supplier.id)) continue;

        batch.insert(
          _db.cachedSuppliers,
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
            syncStatus: const Value('synced'),
            updatedAt: Value(DateTime.now().toUtc()),
            lastSyncedAt: Value(DateTime.now().toUtc()),
          ),
          mode: InsertMode.insertOrReplace,
        );
      }
    });
  }

  Future<void> _cacheMaterials(List<MaterialDto> materials) async {
    final pendingIds = await _pendingMaterialIds();
    final existingRows = await (_db.select(_db.cachedMaterials)).get();
    final existingManufacturerById = {
      for (final row in existingRows) row.id: row.manufacturer,
    };

    await _db.batch((batch) {
      for (final material in materials) {
        if (pendingIds.contains(material.id)) continue;
        final manufacturer = material.manufacturer.isNotEmpty
            ? material.manufacturer
            : (existingManufacturerById[material.id]?.isNotEmpty ?? false)
                ? existingManufacturerById[material.id]!
                : _deriveManufacturerName(material.name);

        batch.insert(
          _db.cachedMaterials,
          CachedMaterialsCompanion.insert(
            id: material.id,
            barcode: material.barcode,
            name: material.name,
            manufacturer: Value(manufacturer),
            category: material.category,
            packing: material.packing,
            saleRate: material.saleRate,
            taxPercent: material.taxPercent,
            stockQty: Value(material.stockQty),
            syncStatus: const Value('synced'),
            updatedAt: Value(DateTime.now().toUtc()),
            lastSyncedAt: Value(DateTime.now().toUtc()),
          ),
          mode: InsertMode.insertOrReplace,
        );
      }
    });
    await _db.customStatement("UPDATE cached_materials SET scm_code = id WHERE scm_code = ''");
    await _db.customStatement("UPDATE cached_materials SET counter_brand_name = name WHERE counter_brand_name = ''");
    await _db.assignMissingCounterBrandIds();
    for (final material in materials) {
      await ensureManufacturerExists(
        material.manufacturer.isNotEmpty ? material.manufacturer : _deriveManufacturerName(material.name),
      );
      await ensureCategoryExists(material.category);
    }
  }

  Future<void> _cacheCategories(List<CategoryDto> categories) async {
    final pendingNames = await _pendingCategoryNames();
    final now = DateTime.now().toUtc();

    await _db.batch((batch) {
      for (final category in categories) {
        if (pendingNames.contains(category.name.toLowerCase())) continue;
        batch.insert(
          _db.cachedCategories,
          CachedCategoriesCompanion.insert(
            name: category.name,
            description: Value(category.description),
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
          mode: InsertMode.insertOrReplace,
        );
      }
    });
  }

  Future<Set<String>> _pendingSupplierIds() async {
    final rows = await (_db.select(_db.cachedSuppliers)
          ..where((tbl) => tbl.syncStatus.isNotValue('synced')))
        .get();
    return rows.map((row) => row.id).toSet();
  }

  Future<Set<String>> _pendingMaterialIds() async {
    final rows = await (_db.select(_db.cachedMaterials)
          ..where((tbl) => tbl.syncStatus.isNotValue('synced')))
        .get();
    return rows.map((row) => row.id).toSet();
  }

  Future<Set<String>> _pendingCategoryNames() async {
    final queue = await (_db.select(_db.syncQueueItems)
          ..where((tbl) => tbl.entityType.equals('category') & tbl.status.isNotValue('failed')))
        .get();
    return queue.map((row) => row.entityId.toLowerCase()).toSet();
  }

  Future<void> _upsertSupplier(
    SupplierDto supplier, {
    required String syncStatus,
    DateTime? preserveCreatedAt,
  }) async {
    final now = DateTime.now().toUtc();
    await _db.into(_db.cachedSuppliers).insert(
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
            syncStatus: Value(syncStatus),
            createdAt: Value(preserveCreatedAt ?? now),
            updatedAt: Value(now),
            lastSyncedAt: syncStatus == 'synced' ? Value(now) : const Value.absent(),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  Future<void> _upsertMaterial(
    MaterialDto material, {
    required String syncStatus,
    DateTime? preserveCreatedAt,
  }) async {
    final now = DateTime.now().toUtc();
    await _db.into(_db.cachedMaterials).insert(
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
            isActive: Value(material.isActive),
            scmCode: Value(material.scmCode),
            liquorType: Value(material.liquorType),
            counterBrandName: Value(material.counterBrandName),
            counterBrandId: Value(material.counterBrandId),
            wholesaleRate: Value(material.wholesaleRate),
            discountPercent: Value(material.discountPercent),
            defaultSupplierId: Value(material.defaultSupplierId),
            syncStatus: Value(syncStatus),
            createdAt: Value(preserveCreatedAt ?? now),
            updatedAt: Value(now),
            lastSyncedAt: syncStatus == 'synced' ? Value(now) : const Value.absent(),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  Future<void> ensureCategoryExists(String rawName) async {
    final name = rawName.trim();
    if (name.isEmpty) return;
    final existing = await (_db.select(_db.cachedCategories)..where((tbl) => tbl.name.lower().equals(name.toLowerCase()))).getSingleOrNull();
    if (existing != null) return;
    final category = CategoryDto(name: name, isPendingSync: true);
    await _upsertCategoryRecord(category, syncStatus: 'pending_create');
    await _enqueueSync(
      entityType: 'category',
      entityId: name,
      operation: 'create',
      payload: SaveCategoryRequest(name: name).toJson(),
    );
  }

  Future<void> ensureManufacturerExists(String rawName) async {
    final name = rawName.trim();
    if (name.isEmpty) return;
    final existing = await (_db.select(_db.cachedManufacturers)..where((tbl) => tbl.name.lower().equals(name.toLowerCase()))).getSingleOrNull();
    if (existing != null) return;
    final now = DateTime.now().toUtc();
    await _db.into(_db.cachedManufacturers).insert(
          CachedManufacturersCompanion.insert(
            name: name,
            createdAt: Value(now),
            updatedAt: Value(now),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  String _deriveManufacturerName(String itemName) {
    final normalized = itemName.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (normalized.isEmpty) return 'Unknown';
    final words = normalized.split(' ');
    if (words.length == 1) return words.first;
    const compounds = {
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
    if (compounds.contains(firstTwo)) {
      return '${words[0]} ${words[1]}';
    }
    return words.first;
  }

  Future<void> _upsertCategoryRecord(
    CategoryDto category, {
    required String syncStatus,
    DateTime? preserveCreatedAt,
  }) async {
    final now = DateTime.now().toUtc();
    await _db.into(_db.cachedCategories).insert(
          CachedCategoriesCompanion.insert(
            name: category.name,
            description: Value(category.description),
            createdAt: Value(preserveCreatedAt ?? now),
            updatedAt: Value(now),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  Future<void> _enqueueSync({
    required String entityType,
    required String entityId,
    required String operation,
    required Map<String, dynamic> payload,
    String? previousEntityId,
  }) async {
    if (previousEntityId != null) {
      await (_db.delete(_db.syncQueueItems)
            ..where((tbl) => tbl.entityType.equals(entityType) & tbl.entityId.equals(previousEntityId)))
          .go();
    }
    await _db.into(_db.syncQueueItems).insert(
          SyncQueueItemsCompanion.insert(
            entityType: entityType,
            entityId: entityId,
            operation: operation,
            payload: jsonEncode(payload),
            status: const Value('pending'),
            updatedAt: Value(DateTime.now().toUtc()),
          ),
        );
  }

  Future<void> _syncSupplier(SyncQueueItem item) async {
    final payload = _decodePayload(item.payload);
    final request = SaveSupplierRequest(
      name: payload['name'] as String,
      address: payload['address'] as String?,
      contactNo: payload['contactNo'] as String?,
      email: payload['email'] as String?,
      vatNo: payload['vatNo'] as String?,
      bankDetails: payload['bankDetails'] as String?,
      disPercent: _asDouble(payload['disPercent']),
      openingBalance: _asDouble(payload['openingBalance']),
      balanceType: payload['balanceType'] as String,
    );

    if (item.operation == 'create') {
      final created = await _remote.createSupplier(request);
      await _db.transaction(() async {
        await _rebindSupplierReferences(oldId: item.entityId, newId: created.id);
        await (_db.delete(_db.cachedSuppliers)..where((tbl) => tbl.id.equals(item.entityId))).go();
        await _upsertSupplier(created, syncStatus: 'synced');
        await _clearQueueFor(item.entityType, item.entityId);
      });
      return;
    }

    final updated = await _remote.updateSupplier(item.entityId, request);
    await _db.transaction(() async {
      await _upsertSupplier(updated, syncStatus: 'synced');
      await _clearQueueFor(item.entityType, item.entityId);
    });
  }

  /// The server doesn't store the v17 fields yet; keep the local ones.
  Future<MaterialDto> _keepLocalExtras(MaterialDto remote, String localId) async {
    final row = await (_db.select(_db.cachedMaterials)..where((t) => t.id.equals(localId))).getSingleOrNull();
    if (row == null) return remote;
    return remote.copyWith(
      scmCode: row.scmCode,
      liquorType: row.liquorType,
      counterBrandName: row.counterBrandName,
      counterBrandId: row.counterBrandId,
      wholesaleRate: row.wholesaleRate,
      discountPercent: row.discountPercent,
      defaultSupplierId: row.defaultSupplierId,
      isActive: row.isActive,
    );
  }

  Future<void> _syncMaterial(SyncQueueItem item) async {
    final payload = _decodePayload(item.payload);
    final request = SaveMaterialRequest(
      id: payload['id'] as String,
      barcode: payload['barcode'] as String?,
      name: payload['name'] as String,
      manufacturer: (payload['manufacturer'] as String?) ?? '',
      category: payload['category'] as String,
      packing: (payload['packing'] as String?) ?? '',
      saleRate: _asDouble(payload['saleRate']),
      taxPercent: _asDouble(payload['taxPercent']),
      scmCode: payload['scmCode'] as String?,
      liquorType: (payload['liquorType'] as String?) ?? '',
      counterBrandName: (payload['counterBrandName'] as String?) ?? '',
      wholesaleRate: _asDouble(payload['wholesaleRate']),
      discountPercent: _asDouble(payload['discountPercent']),
      defaultSupplierId: (payload['defaultSupplierId'] as String?) ?? '',
    );

    if (item.operation == 'create') {
      final created = await _remote.createMaterial(request);
      await _db.transaction(() async {
        await _upsertMaterial(await _keepLocalExtras(created.copyWith(manufacturer: request.manufacturer), item.entityId), syncStatus: 'synced');
        await _clearQueueFor(item.entityType, item.entityId);
      });
      return;
    }

    final updated = await _remote.updateMaterial(item.entityId, request);
    await _db.transaction(() async {
      await _upsertMaterial(await _keepLocalExtras(updated.copyWith(manufacturer: request.manufacturer), item.entityId), syncStatus: 'synced');
      await _clearQueueFor(item.entityType, item.entityId);
    });
  }

  Future<void> _syncCategory(SyncQueueItem item) async {
    final payload = _decodePayload(item.payload);
    final request = SaveCategoryRequest(
      name: payload['name'] as String,
      description: payload['description'] as String?,
    );

    try {
      if (item.operation == 'create') {
        final created = await _remote.createCategory(request);
        await _db.transaction(() async {
          if (item.entityId != created.name) {
            await _renameCategoryReferences(previousName: item.entityId, nextName: created.name);
            await (_db.delete(_db.cachedCategories)..where((tbl) => tbl.name.equals(item.entityId))).go();
          }
          await _upsertCategoryRecord(created, syncStatus: 'synced');
          await _clearQueueFor(item.entityType, item.entityId);
        });
        return;
      }

      final updated = await _remote.updateCategory(item.entityId, request);
      await _db.transaction(() async {
        if (item.entityId != updated.name) {
          await _renameCategoryReferences(previousName: item.entityId, nextName: updated.name);
          await (_db.delete(_db.cachedCategories)..where((tbl) => tbl.name.equals(item.entityId))).go();
        }
        await _upsertCategoryRecord(updated, syncStatus: 'synced');
        await _clearQueueFor(item.entityType, item.entityId);
      });
    } on ApiException catch (e) {
      if (e.statusCode == 404) {
        await _clearQueueFor(item.entityType, item.entityId);
        return;
      }
      rethrow;
    }
  }

  Future<void> _markQueueProcessing(String entityType, String entityId) async {
    await (_db.update(_db.syncQueueItems)
          ..where((tbl) => tbl.entityType.equals(entityType) & tbl.entityId.equals(entityId)))
        .write(
      SyncQueueItemsCompanion(
        status: const Value('processing'),
        lastError: const Value(null),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> _markQueuePending(
    String entityType,
    String entityId, {
    required String lastError,
  }) async {
    await (_db.update(_db.syncQueueItems)
          ..where((tbl) => tbl.entityType.equals(entityType) & tbl.entityId.equals(entityId)))
        .write(
      SyncQueueItemsCompanion(
        status: const Value('pending'),
        lastError: Value(lastError),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> _markQueueFailed(
    String entityType,
    String entityId, {
    required String lastError,
  }) async {
    await (_db.update(_db.syncQueueItems)
          ..where((tbl) => tbl.entityType.equals(entityType) & tbl.entityId.equals(entityId)))
        .write(
      SyncQueueItemsCompanion(
        status: const Value('failed'),
        lastError: Value(lastError),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> _clearQueueFor(String entityType, String entityId) async {
    await (_db.delete(_db.syncQueueItems)
          ..where((tbl) => tbl.entityType.equals(entityType) & tbl.entityId.equals(entityId)))
        .go();
  }

  Future<void> _rebindSupplierReferences({
    required String oldId,
    required String newId,
  }) async {
    final purchaseRows = await (_db.select(_db.syncQueueItems)
          ..where((tbl) => tbl.entityType.equals('purchase') & tbl.status.equals('pending')))
        .get();

    for (final row in purchaseRows) {
      final payload = _decodePayload(row.payload);
      if (payload['supplierId'] != oldId) continue;
      payload['supplierId'] = newId;

      await (_db.update(_db.syncQueueItems)..where((tbl) => tbl.id.equals(row.id))).write(
        SyncQueueItemsCompanion(
          payload: Value(jsonEncode(payload)),
          updatedAt: Value(DateTime.now().toUtc()),
        ),
      );
    }
  }

  Map<String, dynamic> _decodePayload(String raw) => jsonDecode(raw) as Map<String, dynamic>;

  double _asDouble(Object? value) => (value as num?)?.toDouble() ?? 0;

  Future<void> _renameCategoryReferences({
    required String previousName,
    required String nextName,
  }) async {
    if (previousName == nextName) return;

    await (_db.delete(_db.cachedCategories)..where((tbl) => tbl.name.equals(previousName))).go();
    await (_db.update(_db.cachedMaterials)..where((tbl) => tbl.category.equals(previousName))).write(
      CachedMaterialsCompanion(
        category: Value(nextName),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
    await (_db.update(_db.cachedInventoryStocks)..where((tbl) => tbl.category.equals(previousName))).write(
      CachedInventoryStocksCompanion(
        category: Value(nextName),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }
}

enum MasterKind { material, supplier, category, manufacturer, packaging, licenseHolder }

class BulkDeleteResult {
  const BulkDeleteResult({required this.deleted, required this.kept});

  final List<String> deleted;

  /// Records that were skipped because they are still in use, with why.
  final Map<String, String> kept;
}
