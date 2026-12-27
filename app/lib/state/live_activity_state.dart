// Lightweight live activity state stub (pets removed).

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notify/notify_channel.dart' show LivePush, LiveSystemStatus;

final liveActivityProvider = Provider<Object?>((ref) => null);
final liveActivityBridgeProvider = Provider<void>((ref) {});
final liveSystemStatusProvider = FutureProvider<LiveSystemStatus>((ref) async => const LiveSystemStatus());
final livePushProvider = Provider<LivePush>((ref) => const LivePush(enabled: false));
