// SPDX-FileCopyrightText: 2026 CikeSeven
// SPDX-License-Identifier: MIT
// See THIRD_PARTY_NOTICES.md.

import 'dart:ui' show lerpDouble;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';

import 'accent.dart';
import 'palette.dart';

/// Material 3 tonal surface tiers (zero BackdropFilter, zero blur, zero offscreen saveLayer).
enum GlassTier { chrome, sheet, card, pill }

/// Lightweight surface style tokens matching M3 tonal containers.
@immutable
class GlassStyle {
  const GlassStyle({
    required this.fill,
    required this.fallbackFill,
    required this.hairline,
    required this.rim,
    this.blurSigma = 0,
    this.saturation = 1,
    this.hairlineWidth = 0.5,
    this.shadows = const [],
  });

  final Color fill;
  final Color fallbackFill;
  final Color hairline;
  final double hairlineWidth;
  final Color rim;
  final double blurSigma;
  final double saturation;
  final List<BoxShadow> shadows;

  bool get blurs => false;

  GlassStyle copyWith({
    Color? fill,
    Color? fallbackFill,
    Color? hairline,
    Color? rim,
    double? blurSigma,
    double? saturation,
    double? hairlineWidth,
    List<BoxShadow>? shadows,
  }) {
    return GlassStyle(
      fill: fill ?? this.fill,
      fallbackFill: fallbackFill ?? this.fallbackFill,
      hairline: hairline ?? this.hairline,
      rim: rim ?? this.rim,
      blurSigma: 0,
      saturation: 1,
      hairlineWidth: hairlineWidth ?? this.hairlineWidth,
      shadows: shadows ?? this.shadows,
    );
  }

  static GlassStyle lerp(GlassStyle a, GlassStyle b, double t) {
    return GlassStyle(
      fill: Color.lerp(a.fill, b.fill, t)!,
      fallbackFill: Color.lerp(a.fallbackFill, b.fallbackFill, t)!,
      hairline: Color.lerp(a.hairline, b.hairline, t)!,
      rim: Color.lerp(a.rim, b.rim, t)!,
      blurSigma: 0,
      saturation: 1,
      hairlineWidth: lerpDouble(a.hairlineWidth, b.hairlineWidth, t)!,
      shadows: BoxShadow.lerpList(a.shadows, b.shadows, t) ?? const [],
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GlassStyle &&
      other.fill == fill &&
      other.fallbackFill == fallbackFill &&
      other.hairline == hairline &&
      other.hairlineWidth == hairlineWidth &&
      other.rim == rim &&
      other.blurSigma == blurSigma &&
      other.saturation == saturation &&
      listEquals(other.shadows, shadows);

  @override
  int get hashCode =>
      Object.hash(fill, fallbackFill, hairline, hairlineWidth, rim, blurSigma, saturation, Object.hashAll(shadows));
}

/// Material You (M3) tonal surface extension.
class DshSurfaces extends ThemeExtension<DshSurfaces> {
  const DshSurfaces({
    required this.backdropTop,
    required this.backdropBottom,
    required this.glowPrimary,
    required this.glowSecondary,
    required this.userBubble,
    required this.onUserBubble,
    required this.scrim,
    required this.chrome,
    required this.sheet,
    required this.card,
    required this.pill,
    this.accent = AppAccent.mist,
    this.blurEnabled = false,
    this.hasWallpaper = false,
    this.wallpaperGuarded = false,
  });

  final Color backdropTop;
  final Color backdropBottom;
  final Color glowPrimary;
  final Color glowSecondary;
  final Color userBubble;
  final Color onUserBubble;
  final Color scrim;
  final GlassStyle chrome;
  final GlassStyle sheet;
  final GlassStyle card;
  final GlassStyle pill;
  final AppAccent accent;
  final bool blurEnabled;
  final bool hasWallpaper;
  final bool wallpaperGuarded;

  static DshSurfaces of(BuildContext context) => Theme.of(context).extension<DshSurfaces>()!;

  static DshSurfaces? maybeOf(BuildContext context) => Theme.of(context).extension<DshSurfaces>();

  DshSurfaces forWallpaper(Brightness brightness, {bool preserveCardFill = false, bool guarded = true}) => this;

  GlassStyle glass(GlassTier tier) => switch (tier) {
    GlassTier.chrome => chrome,
    GlassTier.sheet => sheet,
    GlassTier.card => card,
    GlassTier.pill => pill,
  };

  factory DshSurfaces.light(AppAccent accent, {bool blurEnabled = false, bool hasWallpaper = false}) {
    final scheme = DshPalette.lightScheme(accent);
    final outlineChrome = scheme.outlineVariant.withValues(alpha: 0.45);
    final outlineCard = scheme.outlineVariant.withValues(alpha: 0.35);
    return DshSurfaces(
      backdropTop: scheme.surface,
      backdropBottom: scheme.surface,
      glowPrimary: Colors.transparent,
      glowSecondary: Colors.transparent,
      userBubble: scheme.primaryContainer,
      onUserBubble: scheme.onPrimaryContainer,
      scrim: const Color(0x52000000),
      accent: accent,
      blurEnabled: false,
      hasWallpaper: false,
      chrome: GlassStyle(
        fill: scheme.surfaceContainerHigh,
        fallbackFill: scheme.surfaceContainerHigh,
        hairline: outlineChrome,
        hairlineWidth: 1,
        rim: Colors.transparent,
      ),
      sheet: GlassStyle(
        fill: scheme.surfaceContainerLow,
        fallbackFill: scheme.surfaceContainerLow,
        hairline: Colors.transparent,
        hairlineWidth: 0,
        rim: Colors.transparent,
      ),
      card: GlassStyle(
        fill: scheme.surfaceContainerLow,
        fallbackFill: scheme.surfaceContainerLow,
        hairline: outlineCard,
        hairlineWidth: 0.5,
        rim: Colors.transparent,
      ),
      pill: GlassStyle(
        fill: scheme.surfaceContainerHigh,
        fallbackFill: scheme.surfaceContainerHigh,
        hairline: outlineChrome,
        hairlineWidth: 1,
        rim: Colors.transparent,
      ),
    );
  }

  factory DshSurfaces.dark(AppAccent accent, {bool blurEnabled = false, bool hasWallpaper = false}) {
    final scheme = DshPalette.darkScheme(accent);
    final outlineChrome = scheme.outlineVariant.withValues(alpha: 0.45);
    final outlineCard = scheme.outlineVariant.withValues(alpha: 0.35);
    return DshSurfaces(
      backdropTop: scheme.surface,
      backdropBottom: scheme.surface,
      glowPrimary: Colors.transparent,
      glowSecondary: Colors.transparent,
      userBubble: scheme.primaryContainer,
      onUserBubble: scheme.onPrimaryContainer,
      scrim: const Color(0x66000000),
      accent: accent,
      blurEnabled: false,
      hasWallpaper: false,
      chrome: GlassStyle(
        fill: scheme.surfaceContainerHigh,
        fallbackFill: scheme.surfaceContainerHigh,
        hairline: outlineChrome,
        hairlineWidth: 1,
        rim: Colors.transparent,
      ),
      sheet: GlassStyle(
        fill: scheme.surfaceContainerLow,
        fallbackFill: scheme.surfaceContainerLow,
        hairline: Colors.transparent,
        hairlineWidth: 0,
        rim: Colors.transparent,
      ),
      card: GlassStyle(
        fill: scheme.surfaceContainerLow,
        fallbackFill: scheme.surfaceContainerLow,
        hairline: outlineCard,
        hairlineWidth: 0.5,
        rim: Colors.transparent,
      ),
      pill: GlassStyle(
        fill: scheme.surfaceContainerHigh,
        fallbackFill: scheme.surfaceContainerHigh,
        hairline: outlineChrome,
        hairlineWidth: 1,
        rim: Colors.transparent,
      ),
    );
  }

  @override
  DshSurfaces copyWith({
    Color? backdropTop,
    Color? backdropBottom,
    Color? glowPrimary,
    Color? glowSecondary,
    Color? userBubble,
    Color? onUserBubble,
    Color? scrim,
    GlassStyle? chrome,
    GlassStyle? sheet,
    GlassStyle? card,
    GlassStyle? pill,
    AppAccent? accent,
    bool? blurEnabled,
    bool? hasWallpaper,
    bool? wallpaperGuarded,
  }) {
    return DshSurfaces(
      backdropTop: backdropTop ?? this.backdropTop,
      backdropBottom: backdropBottom ?? this.backdropBottom,
      glowPrimary: glowPrimary ?? this.glowPrimary,
      glowSecondary: glowSecondary ?? this.glowSecondary,
      userBubble: userBubble ?? this.userBubble,
      onUserBubble: onUserBubble ?? this.onUserBubble,
      scrim: scrim ?? this.scrim,
      chrome: chrome ?? this.chrome,
      sheet: sheet ?? this.sheet,
      card: card ?? this.card,
      pill: pill ?? this.pill,
      accent: accent ?? this.accent,
      blurEnabled: false,
      hasWallpaper: false,
      wallpaperGuarded: false,
    );
  }

  @override
  DshSurfaces lerp(ThemeExtension<DshSurfaces>? other, double t) {
    if (other is! DshSurfaces) return this;
    return DshSurfaces(
      backdropTop: Color.lerp(backdropTop, other.backdropTop, t)!,
      backdropBottom: Color.lerp(backdropBottom, other.backdropBottom, t)!,
      glowPrimary: Color.lerp(glowPrimary, other.glowPrimary, t)!,
      glowSecondary: Color.lerp(glowSecondary, other.glowSecondary, t)!,
      userBubble: Color.lerp(userBubble, other.userBubble, t)!,
      onUserBubble: Color.lerp(onUserBubble, other.onUserBubble, t)!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
      chrome: GlassStyle.lerp(chrome, other.chrome, t),
      sheet: GlassStyle.lerp(sheet, other.sheet, t),
      card: GlassStyle.lerp(card, other.card, t),
      pill: GlassStyle.lerp(pill, other.pill, t),
      accent: t < 0.5 ? accent : other.accent,
      blurEnabled: false,
      hasWallpaper: false,
      wallpaperGuarded: false,
    );
  }
}
