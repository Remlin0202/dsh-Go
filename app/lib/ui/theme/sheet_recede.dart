import 'package:flutter/foundation.dart' show ValueListenable, visibleForTesting;
import 'package:flutter/material.dart';

/// Pass-through replacing iOS sheet recede transform/clipping.
abstract final class SheetRecede {
  static const scale = 1.0;

  @visibleForTesting
  static ValueListenable<double> get amount => _zero;

  static final _zero = ValueNotifier<double>(0);
}

class SheetRecedePage extends StatelessWidget {
  const SheetRecedePage({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

class SheetRecedeSheet extends StatelessWidget {
  const SheetRecedeSheet({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}
