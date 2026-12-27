import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../performance/performance_state.dart';
import '../../state/android_features.dart';
import '../shell/page_frame.dart';
import '../theme/app_icons.dart';
import 'settings_widgets.dart';

String performanceModeLabel(L10n l10n, PerformanceMode mode) => switch (mode) {
  PerformanceMode.auto => l10n.performanceAuto,
  PerformanceMode.full => l10n.performanceFull,
  PerformanceMode.light => l10n.performanceLight,
};

class PerformanceSettingsTile extends ConsumerWidget {
  const PerformanceSettingsTile({super.key, this.tint = 0});
  final int tint;

  @override
  Widget build(BuildContext context, WidgetRef ref) => SettingsTile(
    key: const ValueKey('settings-performance'),
    icon: AppIcons.configure,
    tint: tint,
    spot: SettingsIndex.entry(SettingsPageId.performance),
    value: Text(performanceModeLabel(context.l10n, ref.watch(performancePrefsProvider).mode)),
    onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const PerformancePage())),
  );
}

/// Simplified Performance page for Material You lite mode:
/// refresh rate (`auto` / `max` / `system`) and animations toggle only.
class PerformancePage extends ConsumerWidget {
  const PerformancePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final prefs = ref.watch(performancePrefsProvider);
    final defaults = ref.watch(performanceDefaultsProvider);
    final notifier = ref.read(performancePrefsProvider.notifier);
    final ohos = ref.watch(operatingSystemProvider) == 'ohos';
    return AppPage.list(
      title: l10n.performanceTitle,
      children: [
        if (ref.watch(operatingSystemProvider) != 'ios')
          SettingsSection(
            footer: Text(ohos ? l10n.performanceRefreshHintOhos : l10n.performanceRefreshHint),
            children: [
              SettingsSegmentTile<RefreshRateMode>(
                key: const ValueKey('performance-refresh-rate'),
                spot: Spots.refreshRate,
                segments: [
                  PillSegment(RefreshRateMode.auto, l10n.performanceAuto),
                  PillSegment(RefreshRateMode.max, l10n.performanceRefreshMax),
                  PillSegment(RefreshRateMode.system, l10n.performanceRefreshSystem),
                ],
                selected: prefs.refreshRate,
                onChanged: (mode) => unawaited(notifier.setRefreshRate(mode)),
              ),
            ],
          ),
        SettingsSection(
          title: l10n.performanceEffects,
          children: [
            SettingsSwitchTile(
              key: const ValueKey('performance-animations'),
              spot: Spots.animations,
              subtitle: l10n.performanceSystemMotion,
              value: !defaults.reduceMotion,
              onChanged: (value) => unawaited(notifier.setAnimations(value)),
            ),
          ],
        ),
        const SizedBox(height: 72),
      ],
    );
  }
}
