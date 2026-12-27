// Stubbed live activity artwork (pet sprites removed).

import 'package:flutter/foundation.dart';

const liveArtSide = 180;

@immutable
class LiveArt {
  const LiveArt({required this.key, required this.png, required this.pixelArt});
  final String key;
  final Uint8List png;
  final bool pixelArt;
}
