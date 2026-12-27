import 'package:flutter/material.dart';

import '../../feel/feel.dart';

/// Lightweight Material 3 tap wrapper (zero per-pointer AnimationController/spring overhead).
class Pressable extends StatelessWidget {
  const Pressable({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.scale = 1.0,
    this.haptic = true,
    this.enabled = true,
    this.semanticLabel,
    this.behavior = HitTestBehavior.deferToChild,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double scale;
  final bool haptic;
  final bool enabled;
  final String? semanticLabel;
  final HitTestBehavior behavior;

  bool get _ownsTap => onTap != null || onLongPress != null;

  void _tap() {
    final cb = onTap;
    if (cb == null) return;
    haptic ? Feel.unlessFelt(cb) : cb();
  }

  void _longPress() {
    final cb = onLongPress;
    if (cb == null) return;
    haptic ? Feel.unlessFelt(cb, Haptic.press) : cb();
  }

  @override
  Widget build(BuildContext context) {
    if (!_ownsTap) return child;
    return Semantics(
      button: true,
      enabled: enabled,
      label: semanticLabel,
      excludeSemantics: semanticLabel != null,
      onTap: enabled && onTap != null ? _tap : null,
      onLongPress: enabled && onLongPress != null ? _longPress : null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTap: enabled && onTap != null ? _tap : null,
        onLongPress: enabled && onLongPress != null ? _longPress : null,
        child: MouseRegion(
          cursor: enabled && onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
          child: child,
        ),
      ),
    );
  }
}
