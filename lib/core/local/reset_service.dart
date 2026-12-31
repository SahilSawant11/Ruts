import 'dart:io';


import '../auth/password_hasher.dart';
import '../logging/app_logger.dart';
import '../network/api_exception.dart';
import 'app_database.dart';
import 'backup_service.dart';

enum ResetScope {
  /// Bills, purchases, stock, cash and payments go; products, suppliers,
  /// permit holders and other masters stay.
  entries,

  /// Everything goes, as on a new computer.
  everything,
}

/// Clears the demo data so a shop can start fresh. Users, the licence,
/// settings and existing backups are always kept.
class ResetService {
  ResetService(this._db, this._backups);
  final AppDatabase _db;
  final BackupService _backups;

  static const _entryTables = [
    'sales_return_entries', 'cached_sale_line_items', 'cached_sales_bills',
    'purchase_return_entries', 'cached_purchase_line_items', 'cached_purchase_bills',
    'cached_inventory_stocks', 'place_stocks', 'stock_transfers', 'stock_count_lines',
    'breakage_entries', 'money_payments', 'cash_days', 'sync_queue_items',
  ];
  static const _masterTables = [
    'cached_materials', 'cached_suppliers', 'cached_manufacturers', 'cached_categories',
    'cached_packings', 'cached_license_holders', 'stock_places',
  ];

  /// Checks the owner's password, takes a backup, then clears. If the backup
  /// can't be written nothing is cleared. Returns the backup.
  Future<File> reset(ResetScope scope, {required String userId, required String password}) async {
    final user = await (_db.select(_db.appUsers)..where((t) => t.id.equals(userId))).getSingleOrNull();
    if (user == null || !user.isActive || user.role != 'owner') {
      throw const ApiException('Only the owner can reset Caskly.');
    }
    if (!await PasswordHasher.verify(password, user.passwordHash)) {
      throw const ApiException('The password is incorrect. Nothing was changed.');
    }
    if (await _db.getSetting('sync_device_key') != null) {
      throw const ApiException('This counter is connected to online sync. Disconnect it in Settings first.');
    }

    final backup = await _backups.backupNow();
    final problem = BackupService.validateBackup(backup);
    if (problem != null) throw ApiException('The backup could not be checked, so nothing was cleared. $problem');

    await _db.transaction(() async {
      for (final t in [..._entryTables, if (scope == ResetScope.everything) ..._masterTables]) {
        await _db.customStatement('DELETE FROM $t');
      }
      await _db.customStatement('UPDATE cached_materials SET stock_qty = 0');
      // Bill numbers start again at 1, and Caskly asks for opening stock.
      await _db.customStatement("DELETE FROM app_settings WHERE key LIKE 'bill_seq_sales_%' "
          "OR key IN ('onboarding_complete', 'go_live_date', 'opening_stock_audit')");
      if (scope == ResetScope.everything) {
        await _db.customStatement("DELETE FROM app_settings WHERE key IN ('starter_data_seeded', 'counter_brand_seq')");
      }
    });
    // Back to the starter lists (categories, sizes), never the demo data.
    if (scope == ResetScope.everything) await _db.ensureStarterData(includeDemoData: false);
    AppLogger.info('Reset', '${scope.name} cleared by ${user.username}; backup ${backup.path}');
    return backup;
  }
}
