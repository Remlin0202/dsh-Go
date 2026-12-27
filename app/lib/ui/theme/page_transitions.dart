import 'package:flutter/material.dart';

import 'shapes.dart';

/// Instant page transition builder used when animations are disabled, plus
/// lightweight `CardOrigin` compatibility no-op.
class AppPageTransitionsBuilder extends PageTransitionsBuilder {
  const AppPageTransitionsBuilder() : _instant = false;
  const AppPageTransitionsBuilder.instant() : _instant = true;
  const AppPageTransitionsBuilder.fluid() : _instant = false;

  final bool _instant;

  @override
  Duration get transitionDuration => _instant ? Duration.zero : const Duration(milliseconds: 250);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (_instant) return child;
    return const FadeForwardsPageTransitionsBuilder().buildTransitions(
      route,
      context,
      animation,
      secondaryAnimation,
      child,
    );
  }
}

/// No-op compatibility stub (card-to-page morph animations are removed in M3 lite mode).
abstract final class CardOrigin {
  static void remember(BuildContext card, {double radius = AppShape.lg}) {}
}
