import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../masters/data/masters_providers.dart';
import '../data/models/material_dto.dart';
import '../domain/sale_line_item.dart';

/// A discount given on the whole bill, in % or in ₹ before tax.
class BillDiscount {
  const BillDiscount({required this.value, required this.isPercent});
  final double value;
  final bool isPercent;
}

class CartState {
  const CartState({
    this.items = const [],
    this.isScanning = false,
    this.scanError,
    this.billDiscount,
  });

  final List<SaleLineItem> items;
  final bool isScanning;
  final String? scanError;

  /// Set while a whole-bill discount is on. It is shared over the lines (each
  /// line carries its part), and shared again whenever the lines change.
  final BillDiscount? billDiscount;

  int get totalQty => items.fold(0, (sum, i) => sum + i.qty);
  double get taxableValue => _paise(items.fold(0, (sum, i) => sum + i.taxableAmount));
  double get totalDiscount => _paise(items.fold(0, (sum, i) => sum + i.discountAmount));
  /// The bill at full price, before discount and tax.
  double get grossValue => _paise(items.fold(0, (sum, i) => sum + i.grossValue));
  double get totalTax => _paise(items.fold(0, (sum, i) => sum + i.taxAmount));
  double get totalAmount => _paise(items.fold(0, (sum, i) => sum + i.amount));

  static double _paise(double v) => (v * 100).roundToDouble() / 100;
  bool get isEmpty => items.isEmpty;
  bool get isLimitReached => items.length >= CartController.maxBottlesLimit || totalQty >= CartController.maxBottlesLimit;
  int get remainingBottles => (CartController.maxBottlesLimit - totalQty).clamp(0, CartController.maxBottlesLimit);

  CartState copyWith({List<SaleLineItem>? items, bool? isScanning, String? scanError, bool clearError = false,
      BillDiscount? billDiscount, bool clearBillDiscount = false}) {
    return CartState(
      items: items ?? this.items,
      isScanning: isScanning ?? this.isScanning,
      scanError: clearError ? null : (scanError ?? this.scanError),
      billDiscount: clearBillDiscount ? null : (billDiscount ?? this.billDiscount),
    );
  }
}

/// Owns the line items for whatever bill is currently being built on
/// the Sales screen. Scanning a barcode looks the item up via the
/// in-memory [MaterialLookupCache] (O(1), no DB or network hit) and
/// appends a row.
/// Enforces the legal limit: 1 customer can take maximum 12 bottles per transaction.
class CartController extends StateNotifier<CartState> {
  CartController(this._findMaterial, [this._findAll]) : super(const CartState());

  static const int maxBottlesLimit = 12;

  /// Synchronous material lookup function (backed by in-memory cache).
  final MaterialDto? Function(String code) _findMaterial;

  /// Every material sharing a code (one barcode can sit on several SCM
  /// rows of the same counter brand). Used to move on to the next row
  /// when the first one's stock is all in the cart.
  final List<MaterialDto> Function(String code)? _findAll;

  int _inCart(String materialId) =>
      state.items.where((i) => i.materialId == materialId).fold(0, (s, i) => s + i.qty);

  /// Looks up the barcode in the in-memory cache and adds it to the cart.
  /// Returns true if the item was added, false on error.
  /// This method is effectively synchronous (no DB or network I/O).
  Future<bool> addByBarcode(String rawBarcode, {int qty = 1}) async {
    final sw = kDebugMode ? (Stopwatch()..start()) : null;

    final barcode = rawBarcode.trim();
    if (barcode.isEmpty) return false;
    final addQty = qty <= 0 ? 1 : qty;

    if (state.isLimitReached) {
      state = state.copyWith(
        scanError: 'Customer purchase limit reached: 1 customer can take only $maxBottlesLimit bottles.',
      );
      return false;
    }

    if (state.totalQty + addQty > maxBottlesLimit) {
      final remaining = maxBottlesLimit - state.totalQty;
      state = state.copyWith(
        scanError: 'Cannot add $addQty bottles. Only $remaining bottle${remaining == 1 ? '' : 's'} remaining under the $maxBottlesLimit-bottle limit.',
      );
      return false;
    }

    // Clear previous error.
    state = state.copyWith(clearError: true);

    // O(1) in-memory lookup — no DB query, no network call.
    var material = _findMaterial(barcode);
    // Shared barcode: if this row's stock is already in the cart, use
    // another active row of the same code that still has stock.
    if (material != null && material.stockQty - _inCart(material.id) < addQty && _findAll != null) {
      for (final alt in _findAll(barcode)) {
        if (alt.isActive && alt.saleRate > 0 && alt.stockQty - _inCart(alt.id) >= addQty) {
          material = alt;
          break;
        }
      }
    }
    if (material == null) {
      state = state.copyWith(scanError: 'No item found for barcode "$barcode".');
      return false;
    }

    if (!material.isActive) {
      state = state.copyWith(
        scanError: '"${material.name}" is marked inactive in Masters → Materials. Activate it to sell.',
      );
      return false;
    }

    // Products added from a brandwise report start without an MRP; never
    // bill them at ₹0.
    if (material.saleRate <= 0) {
      state = state.copyWith(
        scanError: '"${material.name}" has no MRP yet. Set its price in Masters → Materials first.',
      );
      return false;
    }

    // Check inventory stock availability — do not allow selling items not present in inventory.
    final availableStock = material.stockQty;
    if (availableStock <= 0) {
      state = state.copyWith(
        scanError: 'Cannot sell "${material.name}": Out of stock / not present in inventory.',
      );
      return false;
    }

    // If it's already in the cart, bump the quantity instead of adding
    // a duplicate row, checking stock limits.
    final existingIndex = state.items.indexWhere((i) => i.materialId == material!.id);
    final currentInCart = existingIndex != -1 ? state.items[existingIndex].qty : 0;
    if (currentInCart + addQty > availableStock) {
      final remaining = availableStock - currentInCart;
      state = state.copyWith(
        scanError: remaining <= 0
            ? 'Cannot add more. All $availableStock unit(s) of "${material.name}" are already in the cart.'
            : 'Cannot add $addQty. Only $remaining unit(s) available in inventory for "${material.name}".',
      );
      return false;
    }

    if (existingIndex != -1) {
      final updated = [...state.items];
      updated[existingIndex] = updated[existingIndex].copyWith(qty: updated[existingIndex].qty + addQty);
      state = state.copyWith(items: _shared(updated));

      if (kDebugMode) {
        sw!.stop();
        debugPrint('⏱ scan→UI (qty bump): ${sw.elapsedMilliseconds}ms');
      }
      return true;
    }

    final newItem = SaleLineItem.fromMaterial(material, index: state.items.length + 1, qty: addQty);
    state = state.copyWith(items: _shared([...state.items, newItem]));

    if (kDebugMode) {
      sw!.stop();
      debugPrint('⏱ scan→UI (new item): ${sw.elapsedMilliseconds}ms');
    }
    return true;
  }

  void updateQty(int index, int newQty) {
    updateLineItem(index, qty: newQty);
  }

  bool updateLineItem(
    int index, {
    int? qty,
    double? rate,
    double? taxPercent,
    double? discountPercent,
    String? batch,
  }) {
    if (index < 0 || index >= state.items.length) return false;
    final currentItem = state.items[index];
    final newQty = qty ?? currentItem.qty;
    if (newQty <= 0) {
      removeAt(index);
      return true;
    }

    final material = (currentItem.materialId.isNotEmpty ? _findMaterial(currentItem.materialId) : null) ??
        _findMaterial(currentItem.barcode);
    final availableStock = material?.stockQty ?? 0;
    if (newQty > currentItem.qty && newQty > availableStock) {
      state = state.copyWith(
        scanError: 'Cannot increase quantity. Only $availableStock unit(s) available in inventory for "${currentItem.material}".',
      );
      return false;
    }

    final newTotalQty = state.totalQty - currentItem.qty + newQty;
    if (newTotalQty > maxBottlesLimit) {
      state = state.copyWith(
        scanError: 'Cannot exceed $maxBottlesLimit bottles per customer under excise regulations.',
      );
      return false;
    }

    final updated = [...state.items];
    updated[index] = currentItem.copyWith(
      qty: newQty,
      rate: rate ?? currentItem.rate,
      taxPercent: taxPercent ?? currentItem.taxPercent,
      discountPercent: discountPercent ?? currentItem.discountPercent,
      batch: batch ?? currentItem.batch,
    );
    // Setting one line's own discount ends the whole-bill discount; the
    // other lines keep what they already had.
    state = discountPercent != null
        ? state.copyWith(items: updated, clearError: true, clearBillDiscount: true)
        : state.copyWith(items: _shared(updated), clearError: true);
    return true;
  }

  void removeAt(int index) {
    final updated = [...state.items]..removeAt(index);
    final reindexed = [for (var i = 0; i < updated.length; i++) updated[i].copyWith(index: i + 1)];
    // An emptied bill is a new customer: the discount must not follow.
    state = state.copyWith(items: _shared(reindexed), clearBillDiscount: reindexed.isEmpty);
  }

  /// Gives a discount on the whole bill, replacing the items' own ones, or
  /// with null goes back to each item's usual discount. Returns why it can't
  /// be given, or null when done.
  String? setBillDiscount(BillDiscount? discount) {
    if (discount == null || discount.value == 0) {
      state = state.copyWith(
        clearBillDiscount: true,
        items: [
          for (final i in state.items)
            i.copyWith(discountPercent: (_findMaterial(i.materialId) ?? _findMaterial(i.barcode))?.discountPercent ?? 0),
        ],
      );
      return null;
    }
    if (!discount.value.isFinite || discount.value < 0) return 'A discount can\'t be negative.';
    if (discount.isPercent && discount.value > 100) return 'A discount can\'t be more than 100%.';
    if (!discount.isPercent && discount.value > state.grossValue) {
      return 'The discount is more than the bill.';
    }
    state = state.copyWith(billDiscount: discount);
    state = state.copyWith(items: _shared(state.items));
    return null;
  }

  /// [items] with the whole-bill discount shared over them. A ₹ amount is
  /// split by line value; the last line takes the odd paise, so the parts
  /// add up to exactly what was given.
  List<SaleLineItem> _shared(List<SaleLineItem> items) {
    final d = state.billDiscount;
    if (d == null || items.isEmpty) return items;
    if (d.isPercent) return [for (final i in items) i.copyWith(discountPercent: d.value)];
    final gross = items.fold<double>(0, (s, i) => s + i.grossValue);
    if (gross <= 0) return items;
    final amount = d.value > gross ? gross : d.value;
    var left = amount;
    return [
      for (var k = 0; k < items.length; k++)
        () {
          final i = items[k];
          final raw = k == items.length - 1 ? left : CartState._paise(amount * i.grossValue / gross);
          final part = raw.clamp(0.0, i.grossValue).toDouble();
          left = CartState._paise(left - part);
          return i.copyWith(discountPercent: i.grossValue == 0 ? 0 : part * 100 / i.grossValue);
        }(),
    ];
  }

  void clear() => state = const CartState();
}

final cartControllerProvider = StateNotifierProvider<CartController, CartState>((ref) {
  return CartController(
    (code) => ref.read(materialLookupCacheProvider)?.findByBarcodeOrId(code),
    (code) => ref.read(materialLookupCacheProvider)?.allForCode(code) ?? const [],
  );
});

/// Holds the line item currently moved up into the scan input row for editing.
final salesEditingLineProvider = StateProvider<SaleLineItem?>((ref) => null);
