import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// Lightweight Material 3 typing indicator (zero shader/orb overhead).
class TypingIndicator extends StatelessWidget {
  const TypingIndicator({super.key, this.size = 16, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tint = color ?? Theme.of(context).colorScheme.primary;
    return SizedBox(
      height: size,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox.square(
            dimension: size * 0.85,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppMotion.reduced(context) ? tint.withValues(alpha: 0.6) : tint,
              value: AppMotion.reduced(context) ? 0.6 : null,
            ),
          ),
        ],
      ),
    );
  }
}
