import 'package:drift/drift.dart';

import '../../../core/clock.dart';
import '../../../core/local/app_database.dart';
import '../../../core/local/db_paths.dart';
import '../../../core/network/api_exception.dart';

/// A material's bottles, total and per place.
class PlaceStockRow {
  const PlaceStockRow({
    required this.materialId,
    required this.name,
    required this.packing,
    required this.onHand,
    required this.byPlace,
    this.category = '',
  });

  final String category;
  final String materialId;
  final String name;
  final String packing;
  final int onHand;

  /// placeId → bottles.
  final Map<String, int> byPlace;

  int at(String placeId) => byPlace[placeId] ?? 0;
}

/// A material whose counted total differs from the stock on hand.
class CountDifference {
  const CountDifference({required this.name, required this.packing, required this.expected, required this.counted});
  final String name;
  final String packing;
  final int expected;
  final int counted;

  /// Negative = bottles missing, positive = extra.
  int get difference => counted - expected;
}

/// Splits stock on hand over the shop's places (Counter, Fridge, Rack).
///
/// `cached_inventory_stocks` stays the only truth for how many bottles there
/// are; places only say where they stand, and always add up to it. [settle]
/// is called inside every transaction that changes stock and moves the
/// difference to the right place:
///  - bottles leaving (sale, breakage) empty the first place, then the next;
///  - bottles arriving (purchase) go to the last place (the store / rack).
class StockPlacesRepository {
  StockPlacesRepository(this._db);
  final AppDatabase _db;

  static const suggestedNames = ['Counter', 'Fridge', 'Rack'];

  Future<List<StockPlace>> places() =>
      (_db.select(_db.stockPlaces)..orderBy([(t) => OrderingTerm.asc(t.rank), (t) => OrderingTerm.asc(t.name)])).get();

  /// Makes places add up to stock on hand again, for [materialIds] or all.
  Future<void> settle(Set<String>? materialIds, {bool backToCounter = false, bool fromStore = false}) async {
    final order = await places();
    if (order.isEmpty) return;
    if (materialIds != null && materialIds.isEmpty) return;

    final stockQuery = _db.select(_db.cachedInventoryStocks);
    final placeQuery = _db.select(_db.placeStocks);
    if (materialIds != null) {
      stockQuery.where((t) => t.materialId.isIn(materialIds));
      placeQuery.where((t) => t.materialId.isIn(materialIds));
    }
    final onHand = {for (final s in await stockQuery.get()) s.materialId: s.qtyOnHand};
    final placed = <String, Map<String, int>>{};
    for (final p in await placeQuery.get()) {
      (placed[p.materialId] ??= {})[p.placeId] = p.qty;
    }

    for (final id in {...onHand.keys, ...placed.keys}) {
      final at = placed[id] ?? {};
      var diff = (onHand[id] ?? 0) - at.values.fold<int>(0, (s, q) => s + q);
      if (diff == 0) continue;
      if (diff > 0) {
        final target = backToCounter ? order.first : order.last;
        await _write(target.id, id, (at[target.id] ?? 0) + diff);
        continue;
      }
      for (final place in fromStore ? order.reversed : order) {
        final here = at[place.id] ?? 0;
        final take = here < -diff ? here : -diff;
        if (take <= 0) continue;
        await _write(place.id, id, here - take);
        diff += take;
        if (diff == 0) break;
      }
    }
  }

  Future<void> _write(String placeId, String materialId, int qty) => _db.into(_db.placeStocks).insertOnConflictUpdate(
        PlaceStocksCompanion.insert(placeId: placeId, materialId: materialId, qty: qty),
      );

  /// Saves the shop's places in billing order (first = emptied first). Each
  /// entry is an existing place's id, or null for a new one, with its name.
  /// Stock in a removed place moves to the last one.
  Future<void> savePlaces(List<({String? id, String name})> list) async {
    final names = [for (final p in list) p.name.trim()];
    if (names.any((n) => n.isEmpty)) throw const ApiException('Every place needs a name.');
    if (names.map((n) => n.toLowerCase()).toSet().length != names.length) {
      throw const ApiException('Two places have the same name.');
    }
    await _db.transaction(() async {
      final ids = [for (final p in list) p.id ?? DbPaths.newId()];
      final old = await places();
      await _db.delete(_db.stockPlaces).go();
      for (var i = 0; i < ids.length; i++) {
        await _db.into(_db.stockPlaces).insert(StockPlacesCompanion.insert(id: ids[i], name: names[i], rank: i));
      }
      for (final gone in old.where((o) => !ids.contains(o.id))) {
        await (_db.delete(_db.placeStocks)..where((t) => t.placeId.equals(gone.id))).go();
      }
      await settle(null);
    });
  }

  /// Every active material with stock (or [includeEmpty]), by name.
  Future<List<PlaceStockRow>> stock({bool includeEmpty = false}) async {
    await _db.transaction(() => settle(null));
    final byPlace = <String, Map<String, int>>{};
    for (final p in await _db.select(_db.placeStocks).get()) {
      (byPlace[p.materialId] ??= {})[p.placeId] = p.qty;
    }
    final onHand = {
      for (final s in await _db.select(_db.cachedInventoryStocks).get()) s.materialId: s.qtyOnHand,
    };
    final materials = await (_db.select(_db.cachedMaterials)
          ..orderBy([(t) => OrderingTerm.asc(t.name.lower()), (t) => OrderingTerm.asc(t.packing)]))
        .get();
    return [
      for (final m in materials)
        if ((onHand[m.id] ?? 0) != 0 || (includeEmpty && m.isActive))
          PlaceStockRow(
            materialId: m.id,
            name: m.name,
            packing: m.packing,
            category: m.category,
            onHand: onHand[m.id] ?? 0,
            byPlace: byPlace[m.id] ?? const {},
          ),
    ];
  }

  Future<void> move({
    required String materialId,
    required String fromPlaceId,
    required String toPlaceId,
    required int qty,
    String? by,
  }) async {
    if (qty <= 0) throw const ApiException('Enter how many bottles to move.');
    if (fromPlaceId == toPlaceId) throw const ApiException('Pick two different places.');
    await _db.transaction(() async {
      await settle({materialId});
      final names = {for (final p in await places()) p.id: p.name};
      Future<int> at(String place) async =>
          (await (_db.select(_db.placeStocks)
                    ..where((t) => t.placeId.equals(place) & t.materialId.equals(materialId)))
                  .getSingleOrNull())
              ?.qty ??
          0;
      final from = await at(fromPlaceId);
      if (from < qty) throw ApiException('Only $from in ${names[fromPlaceId]}.');
      await _write(fromPlaceId, materialId, from - qty);
      await _write(toPlaceId, materialId, await at(toPlaceId) + qty);
      await _db.into(_db.stockTransfers).insert(StockTransfersCompanion.insert(
            id: DbPaths.newId(),
            materialId: materialId,
            fromPlace: names[fromPlaceId] ?? '',
            toPlace: names[toPlaceId] ?? '',
            qty: qty,
            movedBy: Value(by),
            movedAt: AppClock.now(),
          ));
    });
  }

  /// Saves a day-end count: [counted] is materialId → placeId → bottles, and
  /// only holds materials that were counted (a place left out counts as what
  /// was expected there).
  ///
  /// When a material's count adds up to its stock, the places take the
  /// counted split. When it doesn't, the bottles are missing or extra: that
  /// is returned, and stock itself is left alone, because the excise
  /// registers are worked out from it. Record breakage or fix the bill.
  Future<List<CountDifference>> saveCount(Map<String, Map<String, int>> counted, {String? by}) async {
    final differences = <CountDifference>[];
    await _db.transaction(() async {
      final order = await places();
      final rows = {for (final r in await stock(includeEmpty: true)) r.materialId: r};
      final countId = DbPaths.newId();
      final now = AppClock.now();
      for (final e in counted.entries) {
        final row = rows[e.key];
        if (row == null) continue;
        if (e.value.values.any((q) => q < 0)) throw ApiException('${row.name}: a count can\'t be negative.');
        final split = {for (final p in order) p.id: e.value[p.id] ?? row.at(p.id)};
        for (final p in order) {
          await _db.into(_db.stockCountLines).insert(StockCountLinesCompanion.insert(
                countId: countId,
                materialId: e.key,
                placeId: p.id,
                placeName: p.name,
                expected: row.at(p.id),
                counted: split[p.id]!,
                countedBy: Value(by),
                countedAt: now,
              ));
        }
        final total = split.values.fold<int>(0, (s, q) => s + q);
        if (total == row.onHand) {
          for (final s in split.entries) {
            await _write(s.key, e.key, s.value);
          }
        } else {
          differences.add(
              CountDifference(name: row.name, packing: row.packing, expected: row.onHand, counted: total));
        }
      }
    });
    return differences;
  }

  /// When the last count was saved, and by whom.
  Future<({DateTime at, String? by})?> lastCount() async {
    final row = await (_db.select(_db.stockCountLines)
          ..orderBy([(t) => OrderingTerm.desc(t.countedAt)])
          ..limit(1))
        .getSingleOrNull();
    return row == null ? null : (at: row.countedAt, by: row.countedBy);
  }
}
