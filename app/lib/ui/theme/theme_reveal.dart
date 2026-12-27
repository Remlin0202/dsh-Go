import 'package:flutter/material.dart';

/// Pass-through replacing full-screen `toImageSync` circular theme reveal.
class ThemeRevealHost extends StatelessWidget {
  const ThemeRevealHost({super.key, required this.child});

  final Widget child;

  static bool get active => false;

  static bool presentIn(BuildContext context) => false;

  static Future<void> run(BuildContext context, Future<void> Function() change) => change();

  @override
  Widget build(BuildContext context) => child;
}
