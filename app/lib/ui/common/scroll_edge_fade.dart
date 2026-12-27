import 'package:flutter/material.dart';

/// Zero-cost pass-through replacing full-list ShaderMask/saveLayer edge fading.
class ScrollEdgeFade extends StatelessWidget {
  const ScrollEdgeFade({super.key, required this.child});

  final Widget child;
  static const extent = 12.0;

  @override
  Widget build(BuildContext context) => child;
}
