// Stubbed live activity types (pets removed; preserves LivePush for NotifyChannel).

import 'package:flutter/foundation.dart';

enum LiveKind { running, waiting, done, failed }

@immutable
class LiveActivity {
  const LiveActivity();

  Map<String, Object?> toMap() => const {};
}

@immutable
class LivePush {
  const LivePush({
    required this.enabled,
    this.packId,
    this.activity,
    this.focusChip,
    this.requestId,
    this.approveLabel,
    this.declineLabel,
    this.hasActiveRuns = false,
    this.canStop,
    this.accentArgb,
    this.badgeCount,
    this.locale,
  });

  final bool enabled;
  final String? packId;
  final Object? activity;
  final String? focusChip;
  final String? requestId;
  final String? approveLabel;
  final String? declineLabel;
  final bool hasActiveRuns;
  final bool? canStop;
  final int? accentArgb;
  final int? badgeCount;
  final String? locale;

  Map<String, Object?> toJson() => {'enabled': false};
}
