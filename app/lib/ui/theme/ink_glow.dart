import 'package:flutter/material.dart';

/// Lightweight M3 ripple replacement for the custom radial-gradient `AppInkGlow`.
abstract final class AppInkGlow {
  static const InteractiveInkFeatureFactory splashFactory = InkRipple.splashFactory;
}

InteractiveInkFeatureFactory rowSplash(BuildContext context) => NoSplash.splashFactory;
