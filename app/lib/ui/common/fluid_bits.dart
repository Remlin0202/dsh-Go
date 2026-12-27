// Lightweight Material 3 replacements for fluid-tier helper widgets.

import 'package:flutter/material.dart';

import '../../feel/feel.dart';

class HoldLift extends StatelessWidget {
  const HoldLift({super.key, required this.child, this.onLongPress, this.behavior});

  final Widget child;
  final VoidCallback? onLongPress;
  final HitTestBehavior? behavior;

  @override
  Widget build(BuildContext context) {
    if (onLongPress == null) return child;
    return GestureDetector(behavior: behavior, onLongPress: feelPress(onLongPress), child: child);
  }
}

class DrawnCheck extends StatelessWidget {
  const DrawnCheck({super.key, this.size, this.color});

  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) => Icon(Icons.check_rounded, size: size, color: color);
}

class FluidTextSwap extends StatelessWidget {
  const FluidTextSwap({super.key, required this.value, required this.child});

  final String value;
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

class FluidFadeIn extends StatelessWidget {
  const FluidFadeIn({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

@visibleForTesting
int? rollingCountValue(String text) => text.endsWith('+')
    ? switch (int.tryParse(text.substring(0, text.length - 1))) {
        final n? => n + 1,
        null => null,
      }
    : int.tryParse(text);

class RollingCount extends StatelessWidget {
  const RollingCount(this.text, {super.key, this.style, this.textScaler});

  final String text;
  final TextStyle? style;
  final TextScaler? textScaler;

  @override
  Widget build(BuildContext context) => Text(text, style: style, textScaler: textScaler);
}

class QuietArc extends StatelessWidget {
  const QuietArc({super.key, this.size = 14, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CircularProgressIndicator(strokeWidth: 1.8, color: color),
  );
}

class BounceToggleIcon extends StatelessWidget {
  const BounceToggleIcon({super.key, required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}
