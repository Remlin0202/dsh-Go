// SPDX-FileCopyrightText: 2026 CikeSeven
// SPDX-License-Identifier: MIT
// See THIRD_PARTY_NOTICES.md.

import 'package:flutter/material.dart';

import '../../feel/feel.dart';
import 'shapes.dart';
import 'surfaces.dart';

/// Shared finish descriptor retained for call-site compatibility.
typedef GlassFinish = ({
  ShapeBorder shape,
  GlassStyle style,
  TextDirection? direction,
  Color fill,
  ImageFilterConfig? filter,
});

extension GlassFinishPainters on GlassFinish {
  CustomPainter get edge => const _NoOpPainter();
  CustomPainter? get shadow => null;
}

class _NoOpPainter extends CustomPainter {
  const _NoOpPainter();
  @override
  void paint(Canvas canvas, Size size) {}
  @override
  bool shouldRepaint(_NoOpPainter oldDelegate) => false;
}

/// Pure Material 3 tonal surface container.
///
/// Zero `BackdropFilter`, zero `ImageFilter.blur`, zero offscreen `saveLayer`,
/// zero custom shadow clipping. Keeps the `GlassSurface` API so existing
/// screens render cleanly as native M3 tonal surfaces at locked high refresh rates.
class GlassSurface extends StatelessWidget {
  const GlassSurface({
    super.key,
    this.tier = GlassTier.card,
    this.borderRadius,
    this.circle = false,
    this.stadium = false,
    this.padding,
    this.blur,
    this.grouped = false,
    this.settled,
    this.style,
    this.onTap,
    this.onLongPress,
    this.child,
  }) : assert(!(circle && stadium), 'circle 与 stadium 只能二选一' /* l10n:keep developer-only assertion */);

  final GlassTier tier;
  final BorderRadiusGeometry? borderRadius;
  final bool circle;
  final bool stadium;
  final EdgeInsetsGeometry? padding;
  final bool? blur;
  final bool grouped;
  final double? settled;
  final GlassStyle? style;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Widget? child;

  BorderRadiusGeometry get _radius =>
      borderRadius ??
      switch (tier) {
        GlassTier.chrome || GlassTier.sheet => AppShape.radiusXl,
        GlassTier.card => AppShape.radiusMd,
        GlassTier.pill => AppShape.radiusLg,
      };

  bool get _isStadium => stadium || (!circle && borderRadius == null && tier == GlassTier.pill);

  ShapeBorder _shapeFor(GlassStyle s) {
    final side = s.hairline.a > 0 && s.hairlineWidth > 0
        ? BorderSide(color: s.hairline, width: s.hairlineWidth)
        : BorderSide.none;
    if (circle) return CircleBorder(side: side);
    if (_isStadium) return StadiumBorder(side: side);
    return RoundedRectangleBorder(borderRadius: _radius, side: side);
  }

  GlassFinish resolveFinish(BuildContext context) {
    final surfaces = DshSurfaces.of(context);
    final s = style ?? surfaces.glass(tier);
    final textDirection = Directionality.maybeOf(context);
    return (
      shape: _shapeFor(s),
      style: s,
      direction: textDirection,
      fill: s.fill,
      filter: null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final surfaces = DshSurfaces.of(context);
    final s = style ?? surfaces.glass(tier);
    final shape = _shapeFor(s);
    final tappable = onTap != null || onLongPress != null;

    Widget content = child ?? const SizedBox.shrink();
    if (padding != null) content = Padding(padding: padding!, child: content);
    if (tappable) {
      content = InkWell(
        customBorder: shape,
        onTap: feelTap(onTap),
        onLongPress: feelPress(onLongPress),
        enableFeedback: onLongPress == null,
        child: content,
      );
    }

    return Material(
      color: s.fill,
      shape: shape,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      child: content,
    );
  }
}

/// Zero-overhead M3 tonal surface wrapper for panels/sheets (previously toggled blur on animation).
class SlidingGlass extends StatelessWidget {
  const SlidingGlass({
    super.key,
    required this.motion,
    required this.tier,
    required this.borderRadius,
    this.held,
    this.child,
  });

  final Animation<double> motion;
  final Animation<double>? held;
  final GlassTier tier;
  final BorderRadiusGeometry borderRadius;
  final Widget? child;

  @override
  Widget build(BuildContext context) =>
      GlassSurface(tier: tier, borderRadius: borderRadius, child: child);
}

/// Pass-through (no blur exists to disable over native views).
class GlassOverNativeView extends StatelessWidget {
  const GlassOverNativeView({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}
