import '../../../core/local/app_database.dart';

/// What one bottle of each item cost the shop, by date, from the purchase
/// bills. The bill's discount, VAT, TCS and charges are shared over its
/// lines by value, so this is the landed cost.
class CostBook {
  CostBook._(this._prices, this._wholesale);

  /// materialId → (day bought, cost per bottle), oldest first.
  final Map<String, List<(DateTime, double)>> _prices;
  final Map<String, double> _wholesale;

  static Future<CostBook> load(AppDatabase db) async {
    final prices = <String, List<(DateTime, double)>>{};
    for (final r in await db.customSelect('''
      SELECT l.material_id AS id, b.bill_date AS at, l.qty AS qty, l.amount AS amount, b.net_amount AS net,
        (SELECT SUM(x.amount) FROM cached_purchase_line_items x WHERE x.purchase_bill_id = b.id) * 1.0 AS items
      FROM cached_purchase_line_items l JOIN cached_purchase_bills b ON b.id = l.purchase_bill_id
      WHERE l.qty > 0 AND l.amount > 0 AND b.returned_at IS NULL ORDER BY b.bill_date, b.created_at''').get()) {
      final items = r.read<double>('items');
      final share = items > 0 ? r.read<double>('net') / items : 1.0;
      (prices[r.read<String>('id')] ??= [])
          .add((r.read<DateTime>('at'), r.read<double>('amount') * share / r.read<int>('qty')));
    }
    return CostBook._(prices, {
      for (final m in await db.select(db.cachedMaterials).get())
        if (m.wholesaleRate > 0) m.id: m.wholesaleRate,
    });
  }

  /// The latest purchase price on or before [day]. Before the first
  /// purchase (opening stock): the Wholesale Rate, else that first price.
  /// Null when nothing is known.
  double? at(String materialId, DateTime day) {
    final list = _prices[materialId] ?? const [];
    double? found;
    for (final (bought, cost) in list) {
      if (bought.isAfter(day)) break;
      found = cost;
    }
    return found ?? _wholesale[materialId] ?? (list.isEmpty ? null : list.first.$2);
  }
}
