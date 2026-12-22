// The hidden-window saver turns TickerMode off above the whole app. That must
// mute animations only: the shell's background bindings (taskbar badge,
// voice-activity gate, every partyShellBindings entry) keep running while
// Party is minimised, in the tray, or autostarted without a window.

import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override, ProviderListenable;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/badge/app_icon_badge.dart';
import 'package:fluxer_app/core/badge/app_icon_badge_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/push/push_notifications_coordinator.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/shell/presentation/shell_route_listeners.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_noise_filter_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/bindings/party_startup_bindings.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/game_mode_controller.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';

/// A value the test changes; stands in for the store a binding derives from.
class _Source extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state++;
}

final NotifierProvider<_Source, int> _badgeSource =
    NotifierProvider<_Source, int>(_Source.new);

/// The real badge provider is derived with ref.watch; so is this one, so it
/// recomputes only while something keeps it active.
class _DerivedBadge extends AppIconBadge {
  @override
  AppIconBadgeValue? build() =>
      AppIconBadgeValue(count: ref.watch(_badgeSource));
}

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();

  void connect() => state = const VoiceSessionState(
    isConnected: true,
    channelId: 'voice-1',
    guildId: 'guild-1',
    activeConnectionId: 'conn-1',
  );

  void disconnect() => state = const VoiceSessionState();
}

/// Voice activity with a manual threshold: the gate applies.
class _ManualThreshold extends VoiceSettings {
  @override
  VoiceSettingsState build() => const VoiceSettingsState(
    voiceProcessingMode: VoiceProcessingMode.custom,
    vadAutoSensitivity: false,
  );
}

/// Ends the gate's capture start right away, as a host without a microphone
/// would, so the test sees the restart without touching WebRTC.
class _NoCapture extends VoiceNoiseFilter {
  @override
  Future<void> prepareCapture() async => throw StateError('no microphone');
}

/// Stands in for the full-screen sampler: the test says what it settled on.
class _FakeSampler extends OsQuietSampler {
  @override
  OsQuietState build() => OsQuietState.none;

  // A setter would not read like the system report it stands in for.
  // ignore: use_setters_to_change_properties
  void report(OsQuietState value) => state = value;
}

late FluxerDatabase _database;

/// Shell harness whose TickerMode the test flips, as PartyHiddenTickerMode
/// does when the window hides.
class _Harness {
  _Harness(this.tester);

  final WidgetTester tester;
  final ValueNotifier<bool> tickers = ValueNotifier<bool>(true);
  late final ProviderContainer container;

  Future<void> pump({
    required bool visible,
    List<Override> overrides = const <Override>[],
  }) async {
    tickers.value = visible;
    addTearDown(tickers.dispose);
    final GatewayConnection gatewayConnection = GatewayConnection(
      token: 'test-token',
      dio: Dio(),
    );
    addTearDown(gatewayConnection.dispose);
    container = ProviderContainer(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(_database),
        gatewayConnectionProvider.overrideWithValue(gatewayConnection),
        pushNotificationsCoordinatorProvider.overrideWithValue(false),
        instanceRuntimeConfigProvider.overrideWithValue(
          InstanceRuntimeConfig.defaults,
        ),
        ...overrides,
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: ValueListenableBuilder<bool>(
            valueListenable: tickers,
            builder: (BuildContext context, bool enabled, Widget? child) =>
                TickerMode(enabled: enabled, child: child!),
            child: const ShellRouteListeners(child: SizedBox.shrink()),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  Future<void> hide() async {
    tickers.value = false;
    await tester.pump();
  }

  Future<void> unmount() => tester.pumpWidget(const SizedBox.shrink());
}

/// Providers the shell's build may watch: values it renders or gates on,
/// never a background binding. Keep-alive subscriptions belong in initState
/// as listenManual (see `_ShellRouteListenersState.initState`).
const Set<String> _renderedWatches = <String>{
  'premiumStorePurchasesEnabledProvider',
};

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    _database = openTestDatabase();
  });

  test('the shell keeps no background provider alive through ref.watch', () {
    // A ref.watch in the shell's build is paused whenever the hidden-window
    // saver turns TickerMode off, so a provider kept alive only by it stops
    // while Party is hidden. Register background providers in
    // partyShellBindings (or the shell's listenManual list) instead.
    final String source = File(
      'lib/features/shell/presentation/shell_route_listeners.dart',
    ).readAsStringSync();
    final int start = source.indexOf('Widget build(BuildContext context) {');
    expect(start, isNot(-1));
    final String build = source.substring(start);
    final Set<String> watched = <String>{
      for (final RegExpMatch m in RegExp(
        r'\.?watch(?:<[^>]*>)?\(\s*([A-Za-z_][A-Za-z0-9_]*)',
      ).allMatches(build))
        m.group(1)!,
    };
    expect(
      watched.difference(_renderedWatches),
      isEmpty,
      reason:
          'ShellRouteListeners.build watches a provider it does not render; '
          'keep background providers alive with listenManual in initState',
    );
  });

  group('while the window is hidden', () {
    testWidgets('a shell binding stays active and keeps reacting', (
      WidgetTester tester,
    ) async {
      int cancels = 0;
      final List<int> seen = <int>[];
      final NotifierProvider<_Source, int> source =
          NotifierProvider<_Source, int>(_Source.new);
      // A typical binding: derived from app state with ref.watch, acting on
      // each change.
      final Provider<void> probe = Provider.autoDispose<void>((Ref ref) {
        ref.onCancel(() => cancels++);
        seen.add(ref.watch(source));
      });
      partyShellBindings.add(probe);
      addTearDown(() => partyShellBindings.remove(probe));
      final _Harness harness = _Harness(tester);
      await harness.pump(visible: true);

      await harness.hide();
      harness.container.read(source.notifier).bump();
      await tester.pump();
      harness.container.read(source.notifier).bump();
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(cancels, 0, reason: 'the hidden TickerMode paused the binding');
      expect(seen, <int>[0, 1, 2]);
      await harness.unmount();
    });

    testWidgets('a shell mounted hidden (autostart to the tray) runs its '
        'bindings from the start', (WidgetTester tester) async {
      int cancels = 0;
      final List<int> seen = <int>[];
      final NotifierProvider<_Source, int> source =
          NotifierProvider<_Source, int>(_Source.new);
      final Provider<void> probe = Provider.autoDispose<void>((Ref ref) {
        ref.onCancel(() => cancels++);
        seen.add(ref.watch(source));
      });
      partyShellBindings.add(probe);
      addTearDown(() => partyShellBindings.remove(probe));
      final _Harness harness = _Harness(tester);
      await harness.pump(visible: false);

      harness.container.read(source.notifier).bump();
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(cancels, 0);
      expect(seen, <int>[0, 1]);
      await harness.unmount();
    });

    testWidgets('the taskbar badge follows new unread counts', (
      WidgetTester tester,
    ) async {
      final List<int> counts = <int>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('fluxer_app/desktop_badge'),
        (MethodCall call) async {
          if (call.method == 'setCount') {
            counts.add(
              (call.arguments as Map<Object?, Object?>)['count']! as int,
            );
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          const MethodChannel('fluxer_app/desktop_badge'),
          null,
        ),
      );
      final _Harness harness = _Harness(tester);
      await harness.pump(
        visible: true,
        overrides: <Override>[
          currentUserIdProvider.overrideWithValue('user-1'),
          appIconBadgeProvider.overrideWith(_DerivedBadge.new),
        ],
      );
      await harness.hide();

      harness.container.read(_badgeSource.notifier).bump();
      await tester.pump();
      harness.container.read(_badgeSource.notifier).bump();
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(counts.last, 2);
      await harness.unmount();
    }, skip: !(Platform.isLinux || Platform.isWindows));

    testWidgets('a full-screen game reaches Game mode, and the key pauses it', (
      WidgetTester tester,
    ) async {
      final _Harness harness = _Harness(tester);
      await harness.pump(
        visible: true,
        overrides: <Override>[
          osQuietProbeProvider.overrideWithValue(() => const OsQuietSample()),
          osQuietSamplerProvider.overrideWith(_FakeSampler.new),
        ],
      );
      final ProviderContainer c = harness.container;
      // As the session start does.
      for (final ProviderListenable<Object?> p in partyStartupBindings) {
        c.read<Object?>(p);
      }
      await harness.hide();

      final _FakeSampler sampler =
          c.read(osQuietSamplerProvider.notifier) as _FakeSampler
            ..report(const OsQuietState(fullScreenGame: true));
      await tester.pump();
      await tester.pump();
      expect(c.read(gameModeStateProvider).active, isTrue);

      // Toggle Game mode, pressed in the game, pauses it and saves nothing.
      c.read(gameModeControllerProvider).toggleFromUser();
      expect(c.read(gameModeStateProvider).active, isFalse);
      expect(c.read(partySettingProvider(kGameModeManual)), isFalse);

      sampler.report(OsQuietState.none);
      await tester.pump();
      await tester.pump();
      expect(c.read(gameModeAutoSourcesProvider), isEmpty);
      await harness.unmount();
    });

    testWidgets('joining voice starts the voice-activity gate', (
      WidgetTester tester,
    ) async {
      final List<bool> gate = <bool>[];
      final _Harness harness = _Harness(tester);
      await harness.pump(
        visible: false,
        overrides: <Override>[
          voiceSessionProvider.overrideWith(_Session.new),
          voiceSettingsProvider.overrideWith(_ManualThreshold.new),
          voicePushToTalkActiveProvider.overrideWithValue(false),
          voiceNoiseFilterProvider.overrideWith(_NoCapture.new),
        ],
      );
      final ProviderSubscription<bool> hold = harness.container.listen<bool>(
        voiceTransmitHoldProvider.select(
          (VoiceTransmitHoldState state) => state.voiceActivityOpen,
        ),
        (_, bool open) => gate.add(open),
      );
      addTearDown(hold.close);

      (harness.container.read(voiceSessionProvider.notifier) as _Session)
          .connect();
      await tester.pump();

      // The gate closed the mic to start monitoring (then reopened it when
      // the capture failed, as it does on a host without a microphone).
      expect(gate, contains(false));
      await harness.unmount();
    });
  });
}
