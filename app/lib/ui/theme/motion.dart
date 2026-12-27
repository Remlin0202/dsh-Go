// SPDX-FileCopyrightText: 2026 CikeSeven
// SPDX-License-Identifier: MIT
// See THIRD_PARTY_NOTICES.md.

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

/// Crisp Material 3 motion tokens.
abstract final class AppMotion {
  static const press = Duration(milliseconds: 75);
  static const quick = Duration(milliseconds: 150);
  static const standard = Duration(milliseconds: 220);
  static const collapse = Duration(milliseconds: 240);
  static const emphasized = Duration(milliseconds: 300);
  static const sheetIn = Duration(milliseconds: 280);
  static const sheetOut = Duration(milliseconds: 200);
  static const glassIn = Duration.zero;
  static const slow = Duration(milliseconds: 360);
  static const breath = Duration(milliseconds: 2400);

  static const std = Easing.standard;
  static const enter = Easing.emphasizedDecelerate;
  static const exit = Easing.emphasizedAccelerate;
  static const collapseCurve = Curves.easeInOutCubic;
  static const glide = Easing.emphasizedDecelerate;

  static final pressSpring = SpringDescription.withDurationAndBounce(duration: const Duration(milliseconds: 120));
  static final layoutSpring = SpringDescription.withDurationAndBounce(duration: const Duration(milliseconds: 250));
  static final sheetSpring = SpringDescription.withDurationAndBounce(duration: const Duration(milliseconds: 300));
  static final flingSpring = SpringDescription.withDurationAndBounce(duration: const Duration(milliseconds: 300));

  static final releaseSpring = pressSpring;
  static final popSpring = layoutSpring;
  static final thumbSpring = layoutSpring;
  static final riseSpring = layoutSpring;

  static const popCurve = _TimedCurve(Easing.emphasizedDecelerate, standard);
  static const thumbCurve = _TimedCurve(Easing.standard, quick);
  static const riseCurve = _TimedCurve(Easing.emphasizedDecelerate, standard);

  static SpringSimulation settle(
    SpringDescription spring,
    double from,
    double to,
    double velocity, {
    bool landing = true,
    double extent = 1,
  }) {
    var start = velocity;
    if (landing) {
      final limit = (to - from) * spring.damping / (2 * spring.mass);
      start = limit > 0 ? math.min(velocity, limit) : math.max(velocity, limit);
    }
    return SpringSimulation(
      spring,
      from,
      to,
      start,
      snapToEnd: true,
      tolerance: Tolerance(distance: 0.002 * extent, velocity: double.infinity),
    );
  }

  static double rubberBand(double x, {double limit = 48}) => (1 - 1 / (x * 0.55 / limit + 1)) * limit;

  static const page = Duration(milliseconds: 250);
  static const push = Duration(milliseconds: 250);
  static const pushFluid = Duration(milliseconds: 250);
  static const stagger = Duration.zero;
  static const staggerLimit = 0;
  static const rise = 6.0;
  static const pressScale = 0.985;
  static const sheetRise = Easing.emphasizedDecelerate;
  static const sheetFall = Easing.emphasizedAccelerate;

  /// Fluid/blur/shimmer/scramble/dynamic-toolbar tiers are permanently disabled in M3 lite mode.
  static bool fluid(BuildContext context) => false;
  static bool progressiveBlur(BuildContext context) => false;
  static bool textShimmer(BuildContext context) => false;
  static bool textScramble(BuildContext context) => false;
  static bool dynamicToolbar(BuildContext context) => false;

  /// Native platform scroll physics (Android M3 stretch overscroll).
  static ScrollPhysics? scrollPhysics(BuildContext context) => null;

  static bool reduced(BuildContext context) => MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  static Duration of(BuildContext context, Duration duration) => reduced(context) ? Duration.zero : duration;
}

class AppMotionScope extends InheritedWidget {
  const AppMotionScope({
    super.key,
    required this.fluid,
    this.progressiveBlur = false,
    this.textShimmer = false,
    this.textScramble = false,
    this.dynamicToolbar = false,
    required super.child,
  });

  final bool fluid;
  final bool progressiveBlur;
  final bool textShimmer;
  final bool textScramble;
  final bool dynamicToolbar;

  @override
  bool updateShouldNotify(AppMotionScope oldWidget) => false;
}

class SpringCurve extends Curve {
  SpringCurve(SpringDescription spring, {double within = 0.002}) : this._(SpringSimulation(spring, 0, 1, 0), within);
  SpringCurve._(this._simulation, double within) : _seconds = _settleSeconds(_simulation, within);

  final SpringSimulation _simulation;
  final double _seconds;

  Duration get duration => Duration(microseconds: (_seconds * Duration.microsecondsPerSecond).round());

  static double _settleSeconds(SpringSimulation simulation, double within) {
    const step = 0.004;
    var last = step;
    for (var t = step; t < 2; t += step) {
      if ((simulation.x(t) - 1).abs() > within) last = t + step;
    }
    return last;
  }

  @override
  double transformInternal(double t) => _simulation.x(t * _seconds);
}

class _TimedCurve extends Curve {
  const _TimedCurve(this._curve, this.duration);

  final Curve _curve;
  final Duration duration;

  @override
  double transformInternal(double t) => _curve.transform(t);
}
