import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/auth/app_user.dart';
import '../../../../core/auth/auth_controller.dart';
import '../../../../core/local/app_database.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/buttons/named_buttons.dart';
import '../../../../shared/widgets/inputs/app_dropdown.dart';
import '../../../../shared/widgets/inputs/app_text_field.dart';
import '../../../../shared/widgets/inputs/segmented_tabs.dart';
import '../../../../shared/widgets/layout/app_card.dart';
import '../../../accounts/data/accounts_providers.dart';
import '../../../reports/data/table_reports.dart' show reportDate;
import '../../data/stock_places_repository.dart';
import '../../../../shared/widgets/data/table_skin.dart';
import '../../data/inventory_providers.dart';
import '../widgets/shop_item_details.dart';
import '../widgets/shop_view.dart';

void _snack(BuildContext context, String message, {bool error = false}) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(message, style: const TextStyle(color: Colors.white)),
    backgroundColor: error ? AppColors.danger : AppColors.success,
  ));
}

/// Whether Stock Places shows Check Shelves instead of the shop.
final stockPlacesCheckingProvider = StateProvider<bool>((ref) => false);

/// The shop in 3D with its places (counter, fridge, rack): click one to see
/// and move its bottles. The second tab checks the shelves against the app.
class StockPlacesScreen extends ConsumerStatefulWidget {
  const StockPlacesScreen({super.key});
  @override
  ConsumerState<StockPlacesScreen> createState() => _StockPlacesScreenState();
}

class _StockPlacesScreenState extends ConsumerState<StockPlacesScreen> {
  String _query = '';
  String? _placeId;

  /// The item whose details are open.
  String? _itemId;

  /// 'materialId|placeId' → the count box.
  final _counts = <String, TextEditingController>{};
  bool _saving = false;

  @override
  void dispose() {
    for (final c in _counts.values) {
      c.dispose();
    }
    super.dispose();
  }

  TextEditingController _box(String materialId, String placeId) =>
      _counts.putIfAbsent('$materialId|$placeId', () => TextEditingController()..addListener(_typed));

  void _typed() {
    if (mounted) setState(() {});
  }

  int get _filled => _counts.values.where((c) => c.text.trim().isNotEmpty).length;

  Future<void> _editPlaces(List<StockPlace> places) async {
    final saved = await showDialog<bool>(context: context, builder: (_) => _PlacesDialog(places: places));
    if (saved == true) ref.invalidate(stockPlacesProvider);
  }

  /// Saves the check. A box left empty means that shelf matches.
  Future<void> _saveCheck(List<StockPlace> places, List<PlaceStockRow> rows) async {
    final counted = <String, Map<String, int>>{};
    for (final r in rows) {
      final at = counted[r.materialId] = {};
      for (final p in places) {
        final text = _counts['${r.materialId}|${p.id}']?.text.trim() ?? '';
        if (text.isEmpty) continue;
        final qty = int.tryParse(text);
        if (qty == null || qty < 0) {
          return _snack(context, '${r.name}: "$text" isn\'t a number of bottles.', error: true);
        }
        at[p.id] = qty;
      }
    }
    setState(() => _saving = true);
    try {
      final differences = await ref
          .read(stockPlacesRepositoryProvider)
          .saveCount(counted, by: ref.read(currentUserProvider)?.displayName);
      if (!mounted) return;
      for (final c in _counts.values) {
        c.clear();
      }
      ref.invalidate(stockPlacesProvider);
      if (differences.isEmpty) {
        _snack(context, 'Check saved. All ${counted.length} items match.');
      } else {
        await showDialog<void>(
          context: context,
          builder: (_) => _DifferencesDialog(checked: counted.length, differences: differences),
        );
      }
    } catch (e) {
      if (mounted) _snack(context, '$e', error: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _move(List<StockPlace> places, List<PlaceStockRow> rows,
      {PlaceStockRow? row, String? from, String? to}) async {
    final done = await showDialog<bool>(
        context: context, builder: (_) => _MoveDialog(places: places, rows: rows, row: row, from: from, to: to));
    if (done == true) ref.invalidate(stockPlacesProvider);
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = (ref.watch(currentUserProvider)?.role ?? UserRole.cashier) != UserRole.cashier;
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: ref.watch(stockPlacesProvider).when(
            skipLoadingOnReload: true,
            loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
            error: (e, _) => Text('Could not load stock: $e'),
            data: (data) => data.places.isEmpty ? _intro(canEdit) : _body(data.places, data.rows, canEdit),
          ),
    );
  }

  Widget _intro(bool canEdit) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: AppCard(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const AppIcon(AppIcons.crate, size: 30, color: AppColors.primary),
              const SizedBox(height: AppSpacing.sm),
              Text('Know what stands where', style: AppTypography.h2For(context)),
              const SizedBox(height: 8),
              Text(
                'Name the places you keep bottles, such as Counter, Fridge and Rack. You then see your shop here '
                'in 3D. Sales come off the first place and deliveries go to the last, by themselves.',
                textAlign: TextAlign.center,
                style: AppTypography.bodyMutedFor(context),
              ),
              const SizedBox(height: AppSpacing.md),
              if (canEdit)
                PrimaryButton(label: 'Set up places', icon: AppIcons.add, onPressed: () => _editPlaces(const []))
              else
                Text('Ask the owner or manager to set them up.', style: AppTypography.bodyFor(context)),
            ]),
          ),
        ),
      );

  Widget _body(List<StockPlace> places, List<PlaceStockRow> all, bool canEdit) {
    final checking = ref.watch(stockPlacesCheckingProvider);
    int total(StockPlace p) => all.fold(0, (s, r) => s + r.at(p.id));
    // Opens on the fullest place until one is picked.
    final place = places.firstWhere((p) => p.id == _placeId,
        orElse: () => places.reduce((a, b) => total(b) > total(a) ? b : a));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.sm,
          children: [
            SegmentedTabs<bool>(
              values: const [false, true],
              label: (v) => v ? 'Check Shelves' : 'My Shop',
              selected: checking,
              onChanged: (v) {
                ref.read(stockPlacesCheckingProvider.notifier).state = v;
                setState(() => _query = '');
              },
            ),
            Wrap(spacing: AppSpacing.xs, runSpacing: AppSpacing.xs, children: [
              if (canEdit)
                SecondaryButton(
                    label: 'Edit places', icon: AppIcons.settings, dense: true, onPressed: () => _editPlaces(places)),
              if (checking)
                PrimaryButton(
                  label: _saving
                      ? 'Saving…'
                      : _filled == 0
                          ? 'Everything matches'
                          : 'Save check',
                  icon: AppIcons.check,
                  dense: true,
                  onPressed: _saving || all.isEmpty ? null : () => _saveCheck(places, all),
                )
              else if (places.length > 1)
                PrimaryButton(
                  label: 'Move bottles',
                  icon: AppIcons.swapHoriz,
                  dense: true,
                  onPressed: all.isEmpty ? null : () => _move(places, all, from: place.id),
                ),
            ]),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Expanded(child: checking ? _check(places, all) : _shop(places, all, place)),
      ],
    );
  }

  Widget _shop(List<StockPlace> places, List<PlaceStockRow> all, StockPlace place) {
    final here = all.where((r) => r.at(place.id) > 0).toList()
      ..sort((a, b) => b.at(place.id).compareTo(a.at(place.id)));
    final q = _query.trim().toLowerCase();
    final rows = q.isEmpty ? here : here.where((r) => '${r.name} ${r.packing}'.toLowerCase().contains(q)).toList();
    final bottles = here.fold<int>(0, (s, r) => s + r.at(place.id));
    final first = place.id == places.first.id, last = place.id == places.last.id;
    final hint = [
      if (first) 'Sales take bottles from here first.',
      if (last) 'New deliveries land here.',
      if (!first && !last) 'Used when the places before it are empty.',
    ].join(' ');
    final rules = ref.watch(lowStockThresholdConfigProvider);
    final overview = ref.watch(inventoryOverviewProvider).valueOrNull ?? const [];
    final out = overview.where((i) => i.isOutOfStock).length;
    final low = overview.where((i) => i.isLowStockFor(rules.getThresholdFor(i.category, i.packing))).length;
    final opened = overview.where((i) => i.materialId == _itemId).firstOrNull;
    final openedRow = all.where((r) => r.materialId == _itemId).firstOrNull;
    return AppCard(
      child: ShopBoard(
        shop: ShopView(
          key: const ValueKey('shop-3d'),
          places: places,
          bottlesAt: (p) => all.fold(0, (t, r) => t + r.at(p.id)),
          // An opened item lights up every place it stands in.
          selected: {
            if (opened == null || openedRow == null)
              place.id
            else
              for (final p in places)
                if (openedRow.at(p.id) > 0) p.id,
          },
          onTap: (p) => setState(() {
            _placeId = p.id;
            _itemId = null;
          }),
          onDrop: (p, data) {
            if (data is PlaceStockRow && p.id != place.id) _move(places, all, row: data, from: place.id, to: p.id);
          },
        ),
        details: opened == null || openedRow == null
            ? null
            : ShopItemDetails(
                item: opened,
                lowAt: rules.getThresholdFor(opened.category, opened.packing),
                places: [
                  for (final p in places)
                    if (openedRow.at(p.id) > 0) (p.name, openedRow.at(p.id))
                ],
                onClose: () => setState(() => _itemId = null),
                onMove: places.length < 2 || openedRow.at(place.id) <= 0
                    ? null
                    : () => _move(places, all, row: openedRow, from: place.id),
              ),
        overlay: ShopFacts([
          ('${all.fold<int>(0, (t, r) => t + r.onHand)}', 'bottles', AppColors.success),
          ('$low', 'low', AppColors.warning),
          ('$out', 'out of stock', AppColors.danger),
        ]),
        header: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.md,
          runSpacing: 6,
          children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${place.name} · $bottles bottles, ${here.length} items',
                  style: AppTypography.sectionTitleFor(context)),
              Text(hint, style: AppTypography.captionFor(context)),
            ]),
            if (places.length > 1)
              Text('Drag an item onto another place to move it.', style: AppTypography.captionFor(context)),
            SizedBox(
              width: 240,
              child: AppTextField(
                  key: const ValueKey('place-search'),
                  label: '',
                  hint: 'Search item or size…',
                  onChanged: (v) => setState(() => _query = v)),
            ),
          ],
        ),
        count: rows.length,
        empty: q.isEmpty ? 'Nothing here yet. Drag or move bottles in.' : 'No match here.',
        itemBuilder: (context, i, away) {
          final r = rows[i];
          final card = ShopItemCard(
            key: ValueKey('item-${r.materialId}'),
            name: r.name,
            category: r.category,
            packing: r.packing,
            detail: '${r.at(place.id)} here',
            onHand: r.onHand,
            lowAt: rules.getThresholdFor(r.category, r.packing),
            selected: r.materialId == _itemId,
            onTap: () => setState(() => _itemId = r.materialId == _itemId ? null : r.materialId),
          );
          if (places.length < 2) return card;
          return Draggable<Object>(
            data: r,
            affinity: away,
            dragAnchorStrategy: pointerDragAnchorStrategy,
            feedback: _DragChip(row: r),
            childWhenDragging: Opacity(opacity: .4, child: card),
            child: Tooltip(
                message: 'Click for details, or drag onto a place to move',
                waitDuration: const Duration(milliseconds: 600),
                child: card),
          );
        },
      ),
    );
  }

  Widget _check(List<StockPlace> places, List<PlaceStockRow> all) {
    final q = _query.trim().toLowerCase();
    final rows = q.isEmpty ? all : all.where((r) => '${r.name} ${r.packing}'.toLowerCase().contains(q)).toList();
    final numWidth = 92.0 * MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.35);
    final head = TableSkin.headStyle(context);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
                color: AppColors.goldFieldFor(context), borderRadius: BorderRadius.circular(AppRadius.sm)),
            child: Text(
              'Optional. Caskly already counts every sale, delivery, return and breakage. This check finds what it '
              'can\'t see: missing or stolen bottles. Look at the shelves and type only the numbers that are different.',
              style: AppTypography.bodyFor(context).copyWith(fontSize: 12.5),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(children: [
            Expanded(
              child: AppTextField(
                  key: const ValueKey('check-search'),
                  label: '',
                  hint: 'Search item or size…',
                  onChanged: (v) => setState(() => _query = v)),
            ),
            const SizedBox(width: AppSpacing.md),
            Flexible(
              child: FutureBuilder(
                future: ref.read(stockPlacesRepositoryProvider).lastCount(),
                builder: (context, s) => Text(
                  s.data == null
                      ? 'Never checked yet'
                      : 'Last check ${reportDate(s.data!.at)}${s.data!.by == null ? '' : ' by ${s.data!.by}'}',
                  style: AppTypography.captionFor(context),
                ),
              ),
            ),
          ]),
          const SizedBox(height: AppSpacing.sm),
          TableSkin.header(
            context,
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(children: [
                Expanded(child: Text('ITEM', style: head)),
                for (final p in places)
                  SizedBox(
                    width: numWidth,
                    child: Text(p.name.toUpperCase(),
                        textAlign: TextAlign.end, maxLines: 1, overflow: TextOverflow.ellipsis, style: head),
                  ),
                SizedBox(width: numWidth, child: Text('TOTAL', textAlign: TextAlign.end, style: head)),
              ]),
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: rows.isEmpty
                ? Center(child: Text('No stock to show.', style: AppTypography.bodyMutedFor(context)))
                : ListView.builder(
                    itemCount: rows.length,
                    itemBuilder: (context, i) {
                      final r = rows[i];
                      return TableSkin.row(
                        context,
                        i,
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Row(children: [
                            Expanded(
                              child: Text('${r.name} · ${r.packing}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.bodyFor(context)),
                            ),
                            for (final p in places)
                              SizedBox(
                                width: numWidth,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: _CountBox(controller: _box(r.materialId, p.id), expected: r.at(p.id)),
                                ),
                              ),
                            SizedBox(
                              width: numWidth,
                              child: Text('${r.onHand}',
                                  textAlign: TextAlign.end,
                                  style: AppTypography.mono.copyWith(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.textPrimaryFor(context))),
                            ),
                          ]),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _DragChip extends StatelessWidget {
  const _DragChip({required this.row});
  final PlaceStockRow row;

  @override
  Widget build(BuildContext context) => Transform.translate(
        offset: const Offset(10, 10),
        child: Material(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Text('${row.name} · ${row.packing}',
                style: AppTypography.body.copyWith(color: AppColors.ink, fontWeight: FontWeight.w700)),
          ),
        ),
      );
}

/// One count box. The expected figure is the hint; a different count turns
/// the border red as it is typed.
class _CountBox extends StatelessWidget {
  const _CountBox({required this.controller, required this.expected});
  final TextEditingController controller;
  final int expected;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
        valueListenable: controller,
        builder: (context, value, _) {
          final text = value.text.trim();
          final color = text.isEmpty
              ? AppColors.borderFor(context)
              : int.tryParse(text) == expected
                  ? AppColors.success
                  : AppColors.danger;
          OutlineInputBorder border(double w) => OutlineInputBorder(
              borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: color, width: w));
          return TextField(
            controller: controller,
            textAlign: TextAlign.end,
            textInputAction: TextInputAction.next,
            style: AppTypography.mono.copyWith(fontSize: 12.5, color: AppColors.textPrimaryFor(context)),
            decoration: InputDecoration(
              isDense: true,
              hintText: '$expected',
              hintStyle: AppTypography.mono.copyWith(fontSize: 12.5, color: AppColors.textMutedFor(context)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
              enabledBorder: border(1),
              focusedBorder: border(1.6),
            ),
          );
        },
      );
}

class _DifferencesDialog extends StatelessWidget {
  const _DifferencesDialog({required this.checked, required this.differences});
  final int checked;
  final List<CountDifference> differences;

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text('${differences.length} of $checked items don\'t match'),
        content: SizedBox(
          width: 460,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final d in differences)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(children: [
                          Expanded(child: Text('${d.name} · ${d.packing}', style: AppTypography.bodyFor(context))),
                          const SizedBox(width: 12),
                          Text(
                            '${d.difference.abs()} ${d.difference < 0 ? 'missing' : 'extra'} '
                            '(${d.counted} of ${d.expected})',
                            style: AppTypography.bodyFor(context)
                                .copyWith(fontWeight: FontWeight.w700, color: AppColors.danger),
                          ),
                        ]),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'The check is saved. Stock was not changed for these: record broken bottles in '
                'Cash & Expenses, or fix the missing bill or purchase, then check again.',
                style: AppTypography.bodyMutedFor(context),
              ),
            ],
          ),
        ),
        actions: [PrimaryButton(label: 'OK', onPressed: () => Navigator.of(context).pop())],
      );
}

class _MoveDialog extends ConsumerStatefulWidget {
  const _MoveDialog({required this.places, required this.rows, this.row, this.from, this.to});
  final PlaceStockRow? row;
  final String? from, to;
  final List<StockPlace> places;
  final List<PlaceStockRow> rows;
  @override
  ConsumerState<_MoveDialog> createState() => _MoveDialogState();
}

class _MoveDialogState extends ConsumerState<_MoveDialog> {
  // Usual move: from the store to the counter.
  late String _from = widget.from ?? widget.places.last.id;
  late String _to = widget.to ??
      (_from == widget.places.first.id ? widget.places.last.id : widget.places.first.id);
  final _qty = TextEditingController();
  late PlaceStockRow? _row = widget.row;
  String? _error;

  @override
  void dispose() {
    _qty.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_row == null) return setState(() => _error = 'Pick an item.');
    try {
      await ref.read(stockPlacesRepositoryProvider).move(
            materialId: _row!.materialId,
            fromPlaceId: _from,
            toPlaceId: _to,
            qty: int.tryParse(_qty.text.trim()) ?? 0,
            by: ref.read(currentUserProvider)?.displayName,
          );
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) setState(() => _error = '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    String name(String id) => widget.places.firstWhere((p) => p.id == id).name;
    final ids = [for (final p in widget.places) p.id];
    return AlertDialog(
      title: const Text('Move bottles'),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.row case final r?)
              Text('${r.name} · ${r.packing}',
                  style: AppTypography.bodyFor(context).copyWith(fontWeight: FontWeight.w700))
            else
            Autocomplete<PlaceStockRow>(
              displayStringForOption: (r) => '${r.name} · ${r.packing}',
              optionsBuilder: (v) {
                final q = v.text.trim().toLowerCase();
                return q.isEmpty
                    ? const []
                    : widget.rows.where((r) => '${r.name} · ${r.packing}'.toLowerCase().contains(q)).take(20);
              },
              onSelected: (r) => setState(() => _row = r),
              fieldViewBuilder: (context, c, f, submit) => AppTextField(
                label: 'Item *',
                hint: 'Type a name',
                controller: c,
                focusNode: f,
                autofocus: true,
                onChanged: (_) => setState(() => _row = null),
                onSubmitted: (_) => submit(),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(children: [
              Expanded(
                child: AppDropdown<String>(
                    label: 'From', items: ids, itemLabel: name, value: _from,
                    onChanged: (v) => setState(() => _from = v ?? _from)),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: AppDropdown<String>(
                    label: 'To', items: ids, itemLabel: name, value: _to,
                    onChanged: (v) => setState(() => _to = v ?? _to)),
              ),
            ]),
            const SizedBox(height: AppSpacing.sm),
            AppTextField(
              label: 'Bottles *',
              hint: _row == null ? null : '${_row!.at(_from)} in ${name(_from)}',
              controller: _qty,
              autofocus: widget.row != null,
              onSubmitted: (_) => _save(),
            ),
            if (_row != null && _row!.at(_from) > 0) ...[
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: SecondaryButton(
                  label: 'All ${_row!.at(_from)}',
                  dense: true,
                  onPressed: () => setState(() => _qty.text = '${_row!.at(_from)}'),
                ),
              ),
            ],
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(_error!, style: AppTypography.bodyFor(context).copyWith(color: AppColors.danger)),
            ],
          ],
        ),
      ),
      actions: [
        SecondaryButton(label: 'Cancel', onPressed: () => Navigator.of(context).pop(false)),
        PrimaryButton(label: 'Move', onPressed: _save),
      ],
    );
  }
}

class _PlacesDialog extends ConsumerStatefulWidget {
  const _PlacesDialog({required this.places});
  final List<StockPlace> places;
  @override
  ConsumerState<_PlacesDialog> createState() => _PlacesDialogState();
}

class _PlacesDialogState extends ConsumerState<_PlacesDialog> {
  late final List<({String? id, TextEditingController name})> _rows = widget.places.isEmpty
      ? [for (final n in StockPlacesRepository.suggestedNames) (id: null, name: TextEditingController(text: n))]
      : [for (final p in widget.places) (id: p.id, name: TextEditingController(text: p.name))];
  final _removed = <TextEditingController>[];
  String? _error;

  @override
  void dispose() {
    for (final c in [..._removed, for (final r in _rows) r.name]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    try {
      await ref
          .read(stockPlacesRepositoryProvider)
          .savePlaces([for (final r in _rows) (id: r.id, name: r.name.text)]);
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) setState(() => _error = '$e');
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: const Text('Places in the shop'),
        content: SizedBox(
          width: 440,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Sales empty the first place, then the next. Deliveries go to the last. '
                  'Bottles in a place you remove move to the last one.',
                  style: AppTypography.bodyMutedFor(context),
                ),
                const SizedBox(height: AppSpacing.md),
                for (var i = 0; i < _rows.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(children: [
                      SizedBox(width: 24, child: Text('${i + 1}', style: AppTypography.bodyMutedFor(context))),
                      Expanded(child: AppTextField(label: '', hint: 'Name', controller: _rows[i].name)),
                      IconButton(
                        tooltip: 'Move up',
                        icon: const AppIcon(AppIcons.arrowUp, size: 16),
                        onPressed: i == 0 ? null : () => setState(() => _rows.insert(i - 1, _rows.removeAt(i))),
                      ),
                      IconButton(
                        tooltip: 'Remove',
                        icon: const AppIcon(AppIcons.close, size: 16),
                        onPressed:
                            _rows.length == 1 ? null : () => setState(() => _removed.add(_rows.removeAt(i).name)),
                      ),
                    ]),
                  ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SecondaryButton(
                    label: 'Add place',
                    icon: AppIcons.add,
                    dense: true,
                    onPressed: () => setState(() => _rows.add((id: null, name: TextEditingController()))),
                  ),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 8),
                  Text(_error!, style: AppTypography.bodyFor(context).copyWith(color: AppColors.danger)),
                ],
              ],
            ),
          ),
        ),
        actions: [
          SecondaryButton(label: 'Cancel', onPressed: () => Navigator.of(context).pop(false)),
          PrimaryButton(label: 'Save', onPressed: _save),
        ],
      );
}
