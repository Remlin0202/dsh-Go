import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'desktop/ui/mac_window_insets.dart';
import 'l10n/l10n.dart';
import 'performance/performance_state.dart';
import 'performance/refresh_rate.dart';
import 'plugins/native/native_state.dart' show emitNativeLifecycleEvent;
import 'remote/remote_background.dart';
import 'state/app_info.dart';
import 'state/appearance_state.dart';
import 'state/exec_host_bridge_state.dart' show execHostBridgeStatusProvider;
import 'state/live_activity_state.dart' show liveActivityProvider;
import 'state/locale_state.dart';
import 'state/notify_state.dart' show notifyChannelProvider;
import 'state/phone_operator_state.dart' show phoneOperatorBridgeProvider;
import 'state/root_state.dart' show localRootSyncProvider;
import 'state/talk_days_state.dart' show talkDaysProvider;
import 'state/tile_style_state.dart';
import 'state/visit_days_state.dart' show visitDaysProvider;
import 'ui/chat/dsh_ui/dsh_ui_model.dart' show DshUiAppAccent;
import 'ui/chat/run_info.dart' show runActivityProvider;
import 'ui/common/keyboard_motion.dart';
import 'ui/common/side_insets.dart';
import 'ui/launch/launch_overlay.dart';
import 'ui/shell/root_gate.dart';
import 'ui/theme/theme.dart';
import 'ui_config/ui_config_state.dart';

final _appForegroundHooksProvider = Provider<void Function()>((ref) {
  return () => emitNativeLifecycleEvent(ref, 'app.foreground');
});

class DshApp extends ConsumerStatefulWidget {
  const DshApp({super.key, this.home});

  final Widget? home;

  @override
  ConsumerState<DshApp> createState() => _DshAppState();
}

class _DshAppState extends ConsumerState<DshApp> with WidgetsBindingObserver {
  AppAccent? _accent;
  Locale? _locale;
  bool? _instantPages;
  ThemeData? _light;
  ThemeData? _dark;

  Locale? _shown;
  bool _settled = false;
  bool? _reducedBefore;

  final _layers = GlobalKey(debugLabel: 'app layers');

  @override
  void initState() {
    super.initState();
    ref.read(tileStyleProvider);
    // Keep Phase 1 high-refresh-rate service active from launch.
    RefreshRateService.instance.start();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    if (ref.read(appLanguageProvider) != AppLanguage.system) return;
    setState(() {});
    final channel = ref.read(notifyChannelProvider);
    unawaited(channel.status());
    unawaited(channel.refreshChannels());
  }

  @override
  void didChangeAccessibilityFeatures() => setState(() {});

  @override
  void didChangePlatformBrightness() => setState(() {});

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Keep Phase 1 refresh-rate resync on resume.
      RefreshRateService.instance.resync();
      ref.read(_appForegroundHooksProvider)();
    }
  }

  void _themesFor(
    AppAccent accent,
    Locale locale,
    bool instantPages, {
    required bool needDark,
  }) {
    final changed = accent != _accent || locale != _locale || instantPages != _instantPages;
    if (changed) {
      _accent = accent;
      _locale = locale;
      _instantPages = instantPages;
      _light = null;
      _dark = null;
      DshUiAppAccent.set(accent.seed.toARGB32());
    }
    final glyphs = AppLocale.glyphLocaleFor(locale);
    if (needDark) {
      _dark ??= buildDarkTheme(
        accent: accent,
        glyphLocale: glyphs,
        locale: locale,
        glassBlur: false,
        instantPages: instantPages,
      );
    } else {
      _light ??= buildLightTheme(
        accent: accent,
        glyphLocale: glyphs,
        locale: locale,
        glassBlur: false,
        instantPages: instantPages,
      );
    }
  }

  Locale _resolveLocale() {
    final locale = AppLocale.resolve(
      ref.watch(appLanguageProvider).locale,
      WidgetsBinding.instance.platformDispatcher.locales,
    );
    if (locale != _shown) {
      final first = _shown == null;
      _shown = locale;
      AppLocale.use(locale);
      if (!first) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          ref.invalidate(runActivityProvider);
          ref.invalidate(liveActivityProvider);
          unawaited(ref.read(notifyChannelProvider).refreshChannels(locale: locale.languageCode));
          _rebuildAll();
        });
      }
    }
    return locale;
  }

  void _rebuildAll() {
    void mark(Element e) {
      e.markNeedsBuild();
      e.visitChildren(mark);
    }

    if (mounted) (context as Element).visitChildren(mark);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.home == null) ref.watch(remoteBackgroundProvider);
    if (Platform.isAndroid) {
      ref.watch(phoneOperatorBridgeProvider);
      ref.watch(localRootSyncProvider);
    }
    if (Platform.isAndroid || Platform.operatingSystem == 'ohos') {
      ref.listen(execHostBridgeStatusProvider, (_, _) {});
    }
    if (widget.home == null) {
      ref.listen(visitDaysProvider, (_, _) {});
      ref.listen(talkDaysProvider, (_, _) {});
    }
    unawaited(RefreshRateService.instance.setMode(ref.watch(performancePrefsProvider.select((p) => p.refreshRate))));
    final themeMode = ref.watch(uiThemeModeProvider.select((s) => s.value));
    final appearance = ref.watch(appearanceProvider);
    final waiting =
        !appearance.loaded ||
        (appearance.source == AccentSource.wallpaper && ref.watch(wallpaperAccentProvider).isLoading);
    final locale = _resolveLocale();
    final reduceMotion = ref.watch(performanceDefaultsProvider.select((p) => p.reduceMotion));
    final reduced =
        reduceMotion || WidgetsBinding.instance.platformDispatcher.accessibilityFeatures.disableAnimations;
    FrameClock.instance.enabled = false;
    final platformBrightness =
        MediaQuery.maybePlatformBrightnessOf(context) ?? WidgetsBinding.instance.platformDispatcher.platformBrightness;
    final needDark =
        themeMode == ThemeMode.dark || (themeMode == ThemeMode.system && platformBrightness == Brightness.dark);
    final effectiveAccent = ref.watch(uiAccentProvider.select((v) => v.value));
    _themesFor(effectiveAccent, locale, reduced, needDark: needDark);
    if (!waiting && !_settled) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _settled = true);
    }
    final reducedChanged = _reducedBefore != null && _reducedBefore != reduced;
    _reducedBefore = reduced;
    return MaterialApp(
      title: AppInfo.name,
      debugShowCheckedModeBanner: false,
      theme: _light,
      darkTheme: _dark,
      themeMode: themeMode,
      themeAnimationStyle: _settled && !reduced && !reducedChanged
          ? AnimationStyle(duration: AppMotion.standard, curve: AppMotion.std)
          : AnimationStyle(duration: Duration.zero),
      locale: AppLocale.delegateLocale(locale),
      supportedLocales: AppLocale.supported,
      localizationsDelegates: const [L10n.delegate, ...GlobalMaterialLocalizations.delegates],
      builder: (context, child) {
        final media = MediaQuery.of(context);
        return MediaQuery(
          key: _layers,
          data: media.copyWith(disableAnimations: media.disableAnimations || reduceMotion),
          child: AppMotionScope(
            fluid: false,
            child: Stack(
              fit: StackFit.expand,
              children: [
                LaunchUnder(
                  child: MacWindowInsets(
                    child: Platform.operatingSystem == 'ohos'
                        ? EasedKeyboardInset(child: MirroredSideInsets(child: child!))
                        : MirroredSideInsets(child: child!),
                  ),
                ),
                const LaunchLayer(),
              ],
            ),
          ),
        );
      },
      home: widget.home ?? const RootGate(),
    );
  }
}
