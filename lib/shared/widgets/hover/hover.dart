import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

const _duration = Duration(milliseconds: 120);

/// The flat tint every hovered thing in Caskly gets: the gold of the Sales
/// rows, clear enough to see on white. [strong] is for solid coloured
/// buttons, where gold would not show: those get darker (lighter in dark mode).
Color _tint(BuildContext context, {required bool on, required bool pressed, required bool strong}) {
  final dark = AppColors.isDark(context);
  final base = strong ? (dark ? Colors.white : Colors.black) : AppColors.primary;
  if (!on) return base.withValues(alpha: 0);
  return base.withValues(alpha: (strong ? 0.12 : (dark ? 0.18 : 0.15)) * (pressed ? 1.6 : 1));
}

/// Use instead of [InkWell]. An InkWell paints its hover behind the child,
/// so any child with a background hides it; this paints on top.
class HoverTap extends StatefulWidget {
  const HoverTap({
    super.key,
    required this.child,
    this.onTap,
    this.onDoubleTap,
    this.borderRadius,
    this.circle = false,
    this.strong = false,
    this.tabStop = true,
    this.mouseCursor,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onDoubleTap;
  final BorderRadius? borderRadius;
  final bool circle;
  final bool strong;

  /// False for small extras inside a field (its ✕), so Tab goes straight on
  /// to the next field.
  final bool tabStop;
  final MouseCursor? mouseCursor;

  @override
  State<HoverTap> createState() => _HoverTapState();
}

class _HoverTapState extends State<HoverTap> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null || widget.onDoubleTap != null;
    return InkWell(
      onTap: widget.onTap,
      onDoubleTap: widget.onDoubleTap,
      borderRadius: widget.circle ? null : widget.borderRadius,
      customBorder: widget.circle ? const CircleBorder() : null,
      mouseCursor: widget.mouseCursor,
      canRequestFocus: widget.tabStop,
      hoverColor: Colors.transparent,
      onHover: (h) => setState(() => _hovered = h),
      onHighlightChanged: (p) => setState(() => _pressed = p),
      child: AnimatedContainer(
        duration: _duration,
        foregroundDecoration: BoxDecoration(
          color: _tint(context, on: enabled && (_hovered || _pressed), pressed: _pressed, strong: widget.strong),
          shape: widget.circle ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: widget.circle ? null : widget.borderRadius,
        ),
        child: widget.child,
      ),
    );
  }
}

/// Only the tint, for things that handle their own clicks (dropdowns) or
/// aren't clickable but are easier to read when marked (table rows).
class HoverTint extends StatefulWidget {
  const HoverTint({
    super.key,
    required this.child,
    this.enabled = true,
    this.borderRadius,
    this.cursor = MouseCursor.defer,
  });

  final Widget child;
  final bool enabled;
  final BorderRadius? borderRadius;
  final MouseCursor cursor;

  @override
  State<HoverTint> createState() => _HoverTintState();
}

class _HoverTintState extends State<HoverTint> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) => MouseRegion(
        cursor: widget.enabled ? widget.cursor : MouseCursor.defer,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: AnimatedContainer(
          duration: _duration,
          foregroundDecoration: BoxDecoration(
            color: _tint(context, on: widget.enabled && _hovered, pressed: false, strong: false),
            borderRadius: widget.borderRadius,
          ),
          child: widget.child,
        ),
      );
}
