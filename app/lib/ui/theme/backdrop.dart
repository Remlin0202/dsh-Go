// SPDX-FileCopyrightText: 2026 CikeSeven
// SPDX-License-Identifier: MIT
// See THIRD_PARTY_NOTICES.md.

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Pure Material 3 page backdrop: flat `colorScheme.surface` with a transparent
/// Material host so descendants' ink ripples paint cleanly above the canvas.
class AppBackdrop extends StatelessWidget {
  const AppBackdrop({super.key, required this.child, this.glow = true});

  final Widget child;
  final bool glow;

  @visibleForTesting
  static int softened = 0;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    return ColoredBox(
      color: surface,
      child: Material(type: MaterialType.transparency, child: child),
    );
  }
}

/// Lightweight solid + feathered fade strip matching `colorScheme.surface`.
/// Zero shaders, zero `saveLayer`, zero `BackdropFilter`.
class BackdropVeil extends StatelessWidget {
  const BackdropVeil({
    super.key,
    required this.solidHeight,
    double? feather,
    this.featherListenable,
    this.glow = true,
    this.progressiveBlur = false,
    this.blurSigma = 8,
  }) : _feather = feather ?? 14,
       fromTop = false;

  BackdropVeil.top({
    super.key,
    required double height,
    double? feather,
    this.featherListenable,
    this.glow = true,
    this.progressiveBlur = false,
    this.blurSigma = 8,
  }) : solidHeight = _FixedHeight(height),
       _feather = feather ?? 14,
       fromTop = true;

  static ValueListenable<double> lerpFeather(ValueListenable<double> progress, double begin, double end) =>
      _LerpDoubleListenable(progress, begin, end);

  final ValueListenable<double> solidHeight;
  final double _feather;
  double get feather => featherListenable?.value ?? _feather;
  final ValueListenable<double>? featherListenable;
  final bool glow;
  final bool progressiveBlur;
  final double blurSigma;
  final bool fromTop;

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    final featherSignal = featherListenable ?? _FixedHeight(_feather);
    final listenable = featherSignal is _FixedHeight ? solidHeight : Listenable.merge([solidHeight, featherSignal]);
    return IgnorePointer(
      child: ListenableBuilder(
        listenable: listenable,
        builder: (context, _) {
          final solid = solidHeight.value;
          final f = featherSignal.value;
          final band = solid + f;
          if (band <= 0) return const SizedBox.shrink();
          final stop = (solid / band).clamp(0.0, 1.0);
          return Align(
            alignment: fromTop ? Alignment.topCenter : Alignment.bottomCenter,
            child: SizedBox(
              width: double.infinity,
              height: band,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: fromTop ? Alignment.topCenter : Alignment.bottomCenter,
                    end: fromTop ? Alignment.bottomCenter : Alignment.topCenter,
                    colors: [surface, surface, surface.withValues(alpha: 0)],
                    stops: [0.0, stop, 1.0],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _LerpDoubleListenable implements ValueListenable<double> {
  const _LerpDoubleListenable(this.source, this.begin, this.end);

  final ValueListenable<double> source;
  final double begin;
  final double end;

  @override
  double get value => begin + (end - begin) * source.value;

  @override
  void addListener(VoidCallback listener) => source.addListener(listener);

  @override
  void removeListener(VoidCallback listener) => source.removeListener(listener);

  @override
  bool operator ==(Object other) =>
      other is _LerpDoubleListenable && other.source == source && other.begin == begin && other.end == end;

  @override
  int get hashCode => Object.hash(source, begin, end);
}

class _FixedHeight implements ValueListenable<double> {
  const _FixedHeight(this.value);

  @override
  final double value;

  @override
  void addListener(VoidCallback listener) {}

  @override
  void removeListener(VoidCallback listener) {}

  @override
  bool operator ==(Object other) => other is _FixedHeight && other.value == value;

  @override
  int get hashCode => value.hashCode;
}
