import 'package:flutter/material.dart';

/// Plain text widget replacing the timer-driven character scramble animation.
class TextScramble extends StatelessWidget {
  const TextScramble(
    this.text, {
    super.key,
    this.style,
    this.maxLines = 1,
    this.overflow = TextOverflow.ellipsis,
    this.duration = Duration.zero,
    this.step = Duration.zero,
    this.textAlign,
    this.softWrap,
    this.animateOnMount = false,
  });

  final String text;
  final TextStyle? style;
  final int? maxLines;
  final TextOverflow overflow;
  final Duration duration;
  final Duration step;
  final TextAlign? textAlign;
  final bool? softWrap;
  final bool animateOnMount;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: style,
    maxLines: maxLines,
    overflow: overflow,
    textAlign: textAlign,
    softWrap: softWrap,
  );
}

@visibleForTesting
String scrambleTextFrame(String target, double progress, {Object? random}) => target;
