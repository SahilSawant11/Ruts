import 'package:flutter/material.dart';

import '../../../../core/local/app_database.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/hover/hover.dart';

/// The shop seen from above. The room is one ready-made picture per theme
/// (tool/shop3d/render.py), so the shop PC never draws any 3D; only the
/// labels on it are live.

/// A piece of furniture in the picture that can stand for a stock place:
/// where it is (0..1 of the picture) and the point its label hangs from.
enum ShopSpot {
  // Furthest away first: a nearer one wins a click where two overlap.
  rack1(0.4924, 0.1232, 0.6604, 0.4636, 0.569, 0.1808),
  rack2(0.636, 0.2148, 0.8039, 0.5552, 0.713, 0.2728),
  fridge2(0.2649, 0.1257, 0.3866, 0.4328, 0.3322, 0.1787),
  fridge1(0.177, 0.199, 0.2987, 0.5061, 0.2443, 0.252),
  boxes(0.2016, 0.5161, 0.3725, 0.7074, 0.287, 0.5398),
  stand(0.3951, 0.426, 0.5056, 0.5968, 0.4501, 0.4402),
  counter(0.436, 0.581, 0.67, 0.8615, 0.5362, 0.6231);

  const ShopSpot(this.left, this.top, this.right, this.bottom, this.pinX, this.pinY);
  final double left, top, right, bottom, pinX, pinY;

  /// Gives every place its furniture by name. A single fridge place gets both
  /// fridges, and the same for racks. Places that find no furniture are left
  /// out of the map.
  static Map<String, List<ShopSpot>> assign(List<StockPlace> places) {
    final free = [counter, fridge1, rack1, rack2, fridge2, stand, boxes];
    final out = <String, List<ShopSpot>>{};
    List<ShopSpot> wanted(String name) {
      final n = name.toLowerCase();
      bool has(List<String> words) => words.any(n.contains);
      if (has(['fridge', 'freez', 'cool', 'chill', 'cold'])) return [fridge1, fridge2];
      if (has(['godown', 'store', 'warehouse', 'carton', 'box', 'back'])) return [boxes];
      if (has(['display', 'stand', 'offer', 'window'])) return [stand];
      if (has(['counter', 'desk', 'bar', 'front', 'till'])) return [counter];
      return [rack1, rack2];
    }

    for (final p in places) {
      final spot = wanted(p.name).where(free.contains).firstOrNull;
      if (spot != null) {
        out[p.id] = [spot];
        free.remove(spot);
      }
    }
    for (final p in places.where((p) => !out.containsKey(p.id))) {
      if (free.isEmpty) break;
      out[p.id] = [free.removeAt(0)];
    }
    for (final spots in out.values) {
      if (spots.first == fridge1 && free.remove(fridge2)) spots.add(fridge2);
      if (spots.first == rack1 && free.remove(rack2)) spots.add(rack2);
    }
    return out;
  }
}

class ShopView extends StatefulWidget {
  const ShopView({
    super.key,
    required this.places,
    required this.bottlesAt,
    required this.selected,
    required this.onTap,
    this.onDrop,
  });

  /// Width over height of the picture.
  static const aspect = 1.3974;

  final List<StockPlace> places;
  final int Function(StockPlace) bottlesAt;
  final Set<String> selected;
  final ValueChanged<StockPlace> onTap;

  /// An item dragged from a list was let go over a place.
  final void Function(StockPlace, Object data)? onDrop;

  @override
  State<ShopView> createState() => _ShopViewState();
}

class _ShopViewState extends State<ShopView> {
  String? _hovered;

  void _hover(String? id) {
    if (mounted && id != _hovered) setState(() => _hovered = id);
  }

  @override
  Widget build(BuildContext context) {
    final spots = ShopSpot.assign(widget.places);
    final homeless = widget.places.where((p) => !spots.containsKey(p.id)).toList();
    final theme = AppColors.isDark(context) ? 'dark' : 'light';
    return Center(
      child: AspectRatio(
        aspectRatio: ShopView.aspect,
        child: LayoutBuilder(builder: (context, box) {
          final w = box.maxWidth, h = box.maxHeight;
          Widget picture(String name, {Color? tint}) => Positioned.fill(
                child: IgnorePointer(
                  child: Image.asset('assets/shop3d/$name.webp',
                      fit: BoxFit.fill,
                      gaplessPlayback: true,
                      excludeFromSemantics: true,
                      filterQuality: FilterQuality.medium,
                      color: tint,
                      colorBlendMode: tint == null ? null : BlendMode.srcIn),
                ),
              );
          return Stack(clipBehavior: Clip.none, children: [
            picture('shop_$theme'),
            // In a layer of its own: the drop zones below must keep their
            // place while highlights come and go, or a drop gets lost.
            Positioned.fill(
              child: Stack(children: [
                for (final p in widget.places)
                  if (widget.selected.contains(p.id) || _hovered == p.id)
                    for (final s in spots[p.id] ?? const <ShopSpot>[])
                      picture('mask_${s.name}',
                          tint: AppColors.primary.withValues(alpha: widget.selected.contains(p.id) ? .34 : .18)),
              ]),
            ),
            for (final s in ShopSpot.values)
              for (final p in widget.places)
                if (spots[p.id]?.contains(s) ?? false)
                  Positioned(
                    left: s.left * w,
                    top: s.top * h,
                    width: (s.right - s.left) * w,
                    height: (s.bottom - s.top) * h,
                    child: _zone(p, key: spots[p.id]!.first == s ? ValueKey('place-${p.name}') : null),
                  ),
            for (final p in widget.places)
              if (spots[p.id] case final at?)
                _pinned(
                  Offset(at.fold<double>(0, (t, s) => t + s.pinX) / at.length * w,
                      at.fold<double>(0, (t, s) => t + s.pinY) / at.length * h),
                  _zone(p, child: _label(p)),
                ),
            if (homeless.isNotEmpty)
              Positioned(
                right: 0,
                bottom: 0,
                width: w * .3,
                child: Wrap(alignment: WrapAlignment.end, spacing: 6, runSpacing: 6, children: [for (final p in homeless) _zone(p, child: _label(p))]),
              ),
          ]);
        }),
      ),
    );
  }

  Widget _pinned(Offset at, Widget label) => Positioned(
        left: at.dx,
        top: at.dy,
        child: FractionalTranslation(
          translation: const Offset(-.5, -1),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            label,
            const SizedBox(height: 5),
            IgnorePointer(
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                    color: AppColors.primary, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
              ),
            ),
          ]),
        ),
      );

  /// Something that opens [p] on a click and takes items dropped on it.
  Widget _zone(StockPlace p, {Key? key, Widget? child}) {
    final area = MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => _hover(p.id),
      onExit: (_) => _hover(null),
      child: GestureDetector(
        key: key,
        behavior: HitTestBehavior.opaque,
        onTap: () => widget.onTap(p),
        child: child ?? const SizedBox.expand(),
      ),
    );
    if (widget.onDrop == null) return area;
    return DragTarget<Object>(
      onMove: (_) => _hover(p.id),
      onLeave: (_) => _hover(null),
      onAcceptWithDetails: (d) {
        _hover(null);
        widget.onDrop!(p, d.data);
      },
      builder: (_, __, ___) => area,
    );
  }

  Widget _label(StockPlace p) {
    final on = widget.selected.contains(p.id);
    final ink = on ? AppColors.ink : AppColors.textPrimaryFor(context);
    return Container(
      constraints: const BoxConstraints(maxWidth: 150),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: on ? AppColors.primary : AppColors.backgroundFor(context),
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: on || _hovered == p.id ? AppColors.primary : AppColors.borderFor(context)),
        boxShadow: const [BoxShadow(color: Color(0x1F000000), blurRadius: 10, offset: Offset(0, 3))],
      ),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(p.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.body.copyWith(fontSize: 12.5, height: 1.2, color: ink, fontWeight: FontWeight.w800)),
        Text('${widget.bottlesAt(p)} bottles',
            maxLines: 1,
            style: AppTypography.caption.copyWith(fontSize: 11, height: 1.25, color: ink.withValues(alpha: .7))),
      ]),
    );
  }
}

/// The plain bottle shape and colour that stands for a product.
enum ShopBottle {
  brown,
  green,
  clear,
  whisky,
  rum,
  red,
  can;

  static ShopBottle of({required String name, required String category, required String packing}) {
    final text = '$category $name'.toLowerCase();
    bool has(List<String> words) => words.any((w) => RegExp('\\b$w').hasMatch(text));
    if (RegExp(r'\bcans?\b').hasMatch('$name $packing'.toLowerCase())) return can;
    if (has(['wine', 'champ', 'shiraz', 'merlot', 'cabernet', 'chenin', 'sauvignon'])) return red;
    if (has(['tuborg', 'carlsberg', 'heineken'])) return green;
    if (has(['beer', 'lager'])) return brown;
    if (has(['rum'])) return rum;
    if (has(['vodka', 'gin', 'tequila', 'breezer', 'soda', 'water'])) return clear;
    return whisky;
  }
}

class BottlePicture extends StatelessWidget {
  const BottlePicture(
      {super.key, required this.name, required this.category, required this.packing, required this.width});
  final String name, category, packing;
  final double width;

  @override
  Widget build(BuildContext context) {
    final bottle = ShopBottle.of(name: name, category: category, packing: packing);
    final theme = AppColors.isDark(context) ? 'dark' : 'light';
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(vertical: bottle == ShopBottle.can ? width * .26 : 0),
      child: Image.asset('assets/shop3d/b_${bottle.name}_$theme.webp',
          fit: BoxFit.contain, excludeFromSemantics: true, filterQuality: FilterQuality.medium),
    );
  }
}

/// How full the stock is: green, yellow (getting low), orange (low) or red
/// (out). Full means three times the low-stock level.
class StockBar extends StatelessWidget {
  const StockBar({super.key, required this.onHand, required this.lowAt});
  final int onHand, lowAt;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(99),
        child: LinearProgressIndicator(
          value: lowAt <= 0 ? (onHand > 0 ? 1 : 0) : (onHand / (lowAt * 3)).clamp(0.0, 1.0),
          minHeight: 5,
          color: onHand <= lowAt
              ? AppColors.warning
              : onHand <= lowAt * 2
                  ? AppColors.primary
                  : AppColors.success,
          backgroundColor:
              onHand <= 0 ? AppColors.danger.withValues(alpha: .35) : AppColors.borderFor(context),
        ),
      );
}

/// One product in the strip under the shop: its bottle, how many, and a bar
/// that is green, yellow, orange (low) or red (out).
class ShopItemCard extends StatelessWidget {
  const ShopItemCard({
    super.key,
    required this.name,
    required this.category,
    required this.packing,
    required this.detail,
    required this.onHand,
    required this.lowAt,
    this.selected = false,
    this.onTap,
  });

  static const width = 216.0;
  static double heightFor(BuildContext context) => 30 + 46 * MediaQuery.textScalerOf(context).scale(1);

  final String name, category, packing;

  /// What the card says after the size, such as "48 left".
  final String detail;
  final int onHand, lowAt;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.sm);
    return HoverTap(
      onTap: onTap,
      borderRadius: radius,
      child: Container(
        padding: const EdgeInsets.fromLTRB(4, 4, 12, 4),
        decoration: BoxDecoration(
          borderRadius: radius,
          border: Border.all(
              color: selected ? AppColors.primary : AppColors.borderFor(context), width: selected ? 1.6 : 1),
        ),
        child: Row(children: [
          BottlePicture(name: name, category: category, packing: packing, width: 42),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodyFor(context).copyWith(fontSize: 12.5, fontWeight: FontWeight.w700)),
                Text.rich(
                  TextSpan(text: '$packing · ', children: [
                    TextSpan(
                        text: detail,
                        style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textPrimaryFor(context))),
                  ]),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.captionFor(context).copyWith(fontSize: 11.5),
                ),
                const SizedBox(height: 6),
                StockBar(onHand: onHand, lowAt: lowAt),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}

/// The shop with its items: below it as a strip when the window is tall
/// enough, beside it as a list when it is not, so the shop stays big.
class ShopBoard extends StatefulWidget {
  const ShopBoard({
    super.key,
    required this.shop,
    required this.header,
    required this.count,
    required this.itemBuilder,
    required this.empty,
    this.overlay,
    this.details,
  });
  final Widget shop;

  /// Above the items: title, filters, search.
  final Widget header;
  final int count;

  /// [away] is the direction that leads out of the list, for dragging.
  final Widget Function(BuildContext, int index, Axis away) itemBuilder;
  final String empty;

  /// Small things over the bottom left of the shop, such as totals.
  final Widget? overlay;

  /// The opened item: beside the shop, or in place of the list.
  final Widget? details;

  @override
  State<ShopBoard> createState() => _ShopBoardState();
}

class _ShopBoardState extends State<ShopBoard> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _page(int way) {
    if (!_scroll.hasClients) return;
    final at = _scroll.position;
    _scroll.animateTo((at.pixels + way * at.viewportDimension * .85).clamp(0.0, at.maxScrollExtent),
        duration: const Duration(milliseconds: 260), curve: Curves.easeOut);
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final card = ShopItemCard.heightFor(context);
        final below = box.maxHeight >= 500;
        final scene = Stack(children: [
          Positioned.fill(child: Padding(padding: const EdgeInsets.only(top: 14), child: widget.shop)),
          if (widget.overlay != null) Positioned(left: 0, bottom: 0, child: widget.overlay!),
          if (below && widget.details != null)
            Positioned(top: 0, right: 0, bottom: 0, width: 290, child: SingleChildScrollView(child: widget.details)),
        ]);
        final nothing = Center(child: Text(widget.empty, textAlign: TextAlign.center, style: AppTypography.bodyMutedFor(context)));
        if (!below) {
          return Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(flex: 11, child: scene),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              flex: 9,
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                widget.header,
                const SizedBox(height: AppSpacing.xs),
                Expanded(
                  child: widget.details != null
                      ? SingleChildScrollView(child: widget.details)
                      : widget.count == 0
                      ? nothing
                      : GridView.builder(
                          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: ShopItemCard.width + 40,
                              mainAxisExtent: card,
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 8),
                          itemCount: widget.count,
                          itemBuilder: (c, i) => widget.itemBuilder(c, i, Axis.horizontal),
                        ),
                ),
              ]),
            ),
          ]);
        }
        Widget arrow(AppIconData icon, String tip, int way) => IconButton(
            tooltip: tip, visualDensity: VisualDensity.compact, icon: AppIcon(icon, size: 16), onPressed: () => _page(way));
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(child: scene),
          const SizedBox(height: AppSpacing.sm),
          widget.header,
          const SizedBox(height: AppSpacing.xs),
          SizedBox(
            height: card,
            child: widget.count == 0
                ? nothing
                : Row(children: [
                    arrow(AppIcons.chevronLeft, 'Back', -1),
                    Expanded(
                      child: ListView.separated(
                        controller: _scroll,
                        scrollDirection: Axis.horizontal,
                        itemCount: widget.count,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (c, i) =>
                            SizedBox(width: ShopItemCard.width, child: widget.itemBuilder(c, i, Axis.vertical)),
                      ),
                    ),
                    arrow(AppIcons.chevronRight, 'More', 1),
                  ]),
          ),
        ]);
      });
}

/// Floating totals for the shop.
class ShopFacts extends StatelessWidget {
  const ShopFacts(this.facts, {super.key});
  final List<(String value, String label, Color dot)> facts;

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          for (final (value, label, dot) in facts)
            Container(
              margin: const EdgeInsets.only(top: 6),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.backgroundFor(context),
                borderRadius: BorderRadius.circular(AppRadius.sm),
                border: Border.all(color: AppColors.borderFor(context)),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Container(width: 8, height: 8, decoration: BoxDecoration(color: dot, shape: BoxShape.circle)),
                const SizedBox(width: 9),
                Text(value,
                    style: AppTypography.figure(
                        size: 17, weight: FontWeight.w700, color: AppColors.textPrimaryFor(context))),
                const SizedBox(width: 6),
                Text(label, style: AppTypography.captionFor(context)),
              ]),
            ),
        ]),
      );
}
