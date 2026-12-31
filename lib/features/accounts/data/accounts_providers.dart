import 'package:flutter/material.dart' show DateTimeRange;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock.dart';
import '../../../core/local/app_database.dart';
import '../../../core/local/material_lookup_cache.dart';
import '../../dashboard/data/dashboard_providers.dart';
import '../../inventory/data/inventory_providers.dart';
import '../../inventory/data/stock_places_repository.dart';
import '../../masters/data/masters_providers.dart';
import '../../reports/data/report_refresh.dart';
import 'accounts_repository.dart';

final accountsRepositoryProvider = Provider<AccountsRepository>((ref) {
  return AccountsRepository(
    ref.watch(appDatabaseProvider),
    onStockChanged: () async {
      ref.read(materialLookupCacheProvider.notifier).state =
          await MaterialLookupCache.load(ref.read(appDatabaseProvider));
      ref.invalidate(inventoryListProvider);
      ref.invalidate(inventoryOverviewProvider);
      ref.invalidate(materialsListProvider);
      ref.invalidate(dashboardSummaryProvider);
      ref.invalidate(dashboardSnapshotProvider);
      refreshStockReports(ref.invalidate);
    },
  );
});

/// The day shown in Cash & Expenses. Null = today, so the screen moves on by
/// itself when the shop leaves Caskly open past midnight.
final accountsDayProvider = StateProvider<DateTime?>((ref) => null);

DateTime accountsDay(DateTime? picked) => dayOf(picked ?? AppClock.now());

// These read bills made on other screens; AppShell refreshes them on every
// visit.
final cashDayProvider = FutureProvider.autoDispose<CashDayReport>((ref) {
  return ref.watch(accountsRepositoryProvider).cashDay(accountsDay(ref.watch(accountsDayProvider)));
});

final dayPaymentsProvider = FutureProvider.autoDispose<List<MoneyPayment>>((ref) {
  final day = accountsDay(ref.watch(accountsDayProvider));
  return ref.watch(accountsRepositoryProvider).payments(day, day);
});

final dayBreakageProvider = FutureProvider.autoDispose<List<BreakageEntry>>((ref) {
  final day = accountsDay(ref.watch(accountsDayProvider));
  return ref.watch(accountsRepositoryProvider).breakages(day, day);
});

final supplierBalancesProvider = FutureProvider.autoDispose<List<SupplierBalance>>((ref) {
  return ref.watch(accountsRepositoryProvider).supplierBalances();
});

final supplierLedgerProvider = FutureProvider.autoDispose
    .family<List<LedgerEntry>, ({String supplierId, DateTimeRange range})>((ref, q) {
  return ref.watch(accountsRepositoryProvider).supplierLedger(q.supplierId, q.range.start, q.range.end);
});

final stockPlacesRepositoryProvider =
    Provider<StockPlacesRepository>((ref) => StockPlacesRepository(ref.watch(appDatabaseProvider)));

final stockPlacesProvider = FutureProvider.autoDispose<({List<StockPlace> places, List<PlaceStockRow> rows})>((ref) async {
  final repo = ref.watch(stockPlacesRepositoryProvider);
  final places = await repo.places();
  return (places: places, rows: places.isEmpty ? const <PlaceStockRow>[] : await repo.stock());
});

/// Drops every money and stock-place figure after an entry.
void refreshAccounts(WidgetRef ref) {
  ref.invalidate(cashDayProvider);
  ref.invalidate(dayPaymentsProvider);
  ref.invalidate(dayBreakageProvider);
  ref.invalidate(supplierBalancesProvider);
  ref.invalidate(supplierLedgerProvider);
  ref.invalidate(stockPlacesProvider);
  refreshStockReports(ref.invalidate);
}
