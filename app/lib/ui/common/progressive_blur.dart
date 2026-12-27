import 'package:flutter/material.dart';

/// Zero-cost pass-through replacing the shader/BackdropFilter progressive blur strip.
class ProgressiveBlur extends StatelessWidget {
  const ProgressiveBlur({
    super.key,
    required this.direction,
    required this.height,
    this.maxSigma = 8,
    this.layers = maxFallbackLayers,
    this.intensity = 1,
    this.occludedEdge = 0,
    this.enabled = true,
    this.child,
  });

  static const maxFallbackLayers = 7;

  final AxisDirection direction;
  final double height;
  final double maxSigma;
  final int layers;
  final double intensity;
  final double occludedEdge;
  final bool enabled;
  final Widget? child;

  static void warmUp() {}

  @visibleForTesting
  static double layerSigma(int index, int count, double maxSigma) => 0;

  @visibleForTesting
  static double layerFraction(int index, int count) => 1.0 - (index / count);

  @override
  Widget build(BuildContext context) => child ?? const SizedBox.shrink();
}
