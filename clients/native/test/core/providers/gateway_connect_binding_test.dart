import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_provider.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/party/now_playing/now_playing_binding.dart';
import 'package:fluxer_app/party/now_playing/now_playing_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod/src/framework.dart' show Override;

class _RecordingGatewayConnection extends GatewayConnection {
  _RecordingGatewayConnection() : super(token: 'test', dio: Dio());

  final StreamController<GatewayState> _states =
      StreamController<GatewayState>.broadcast(sync: true);
  int connectCalls = 0;
  int suspendCalls = 0;

  @override
  Stream<GatewayState> get stateChanges => _states.stream;

  void emit(GatewayState value) => _states.add(value);

  @override
  Future<void> connect() async {
    connectCalls++;
  }

  @override
  Future<void> suspend() async {
    suspendCalls++;
  }
}

/// A system where "What I'm playing" works, with nothing in front.
final NowPlayingProbe _probe = (
  foreground: () => (fullScreen: false, pid: null),
  identity: (_) => null,
  running: (_, _) => false,
);

/// Settings in memory only (never loaded, so nothing reaches a database).
LocalSettingsStore _memorySettings() =>
    LocalSettingsStore(() => throw StateError('no database in this test'));

/// A squad list that is already chosen.
class _FixedSquad extends SquadWatchListNotifier {
  _FixedSquad(this._list);

  final SquadWatchList _list;

  @override
  SquadWatchList build() => _list;
}

const SquadWatchList _ada = SquadWatchList(
  people: <SquadWatchedPerson>[SquadWatchedPerson(userId: 'ada', name: 'Ada')],
);

ProviderContainer _container(
  _RecordingGatewayConnection connection, {
  required bool foreground,
  bool callKitIncoming = false,
  bool nowPlaying = false,
  SquadWatchList? squad,
}) {
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      gatewayConnectionProvider.overrideWithValue(connection),
      blockedUserIdsProvider.overrideWithValue(const <String>{}),
      appUiForegroundProvider.overrideWith(AppUiForeground.new),
      if (squad != null) ...<Override>[
        nowPlayingProbeProvider.overrideWithValue(null),
        localSettingsStoreProvider.overrideWithValue(_memorySettings()),
        squadWatchListProvider.overrideWith(() => _FixedSquad(squad)),
      ],
      if (nowPlaying) ...<Override>[
        nowPlayingProbeProvider.overrideWithValue(_probe),
        localSettingsStoreProvider.overrideWithValue(_memorySettings()),
      ],
    ],
  );
  container.read(appUiForegroundProvider.notifier).setResumed(foreground);
  container
      .read(callKitIncomingHoldProvider.notifier)
      .setActive(value: callKitIncoming);
  if (nowPlaying) {
    container.read(partySettingProvider(kNowPlayingEnabled).notifier).set(true);
  }
  return container;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('gatewayConnectBinding', () {
    test('connects when the app starts in the foreground', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(connection, foreground: true);
      addTearDown(container.dispose);

      container.read(gatewayConnectBindingProvider);

      expect(connection.connectCalls, 1);
      expect(connection.suspendCalls, 0);
    });

    test('stays suspended when a push launches the app in background', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(connection, foreground: false);
      addTearDown(container.dispose);

      container.read(gatewayConnectBindingProvider);

      expect(connection.connectCalls, 0);
      expect(connection.suspendCalls, 1);
    });

    test('connects in background for an incoming call', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(
        connection,
        foreground: false,
        callKitIncoming: true,
      );
      addTearDown(container.dispose);

      container.read(gatewayConnectBindingProvider);

      expect(connection.connectCalls, 1);
      expect(connection.suspendCalls, 0);
    });

    test('suspends instead of reconnecting a socket dropped in background', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(connection, foreground: true);
      addTearDown(container.dispose);

      container.read(gatewayConnectBindingProvider);
      connection.emit(GatewayState.connected);
      container.read(appUiForegroundProvider.notifier).setResumed(false);
      connection.emit(GatewayState.reconnecting);

      expect(connection.suspendCalls, 1);
    });

    test('Party: with "What I am playing" on, connects in background and '
        'lets a dropped socket reconnect', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(
        connection,
        foreground: false,
        nowPlaying: true,
      );
      addTearDown(container.dispose);

      container.read(gatewayConnectBindingProvider);
      connection
        ..emit(GatewayState.connected)
        ..emit(GatewayState.reconnecting);

      expect(connection.connectCalls, 1);
      expect(connection.suspendCalls, 0);
    });

    test('Party: with a squad to watch for on Windows, connects in '
        'background and lets a dropped socket reconnect', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final connection = _RecordingGatewayConnection();
      final container = _container(connection, foreground: false, squad: _ada);
      addTearDown(container.dispose);

      container.read(gatewayConnectBindingProvider);
      connection
        ..emit(GatewayState.connected)
        ..emit(GatewayState.reconnecting);

      expect(connection.connectCalls, 1);
      expect(connection.suspendCalls, 0);
    });

    test('lets a foreground socket drop reconnect', () {
      final connection = _RecordingGatewayConnection();
      final container = _container(connection, foreground: true);
      addTearDown(container.dispose);

      container.read(gatewayConnectBindingProvider);
      connection
        ..emit(GatewayState.connected)
        ..emit(GatewayState.reconnecting);

      expect(connection.suspendCalls, 0);
    });
  });

  group('Android engine started without a visible activity', () {
    ProviderContainer startEngine(_RecordingGatewayConnection connection) {
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(connection),
          blockedUserIdsProvider.overrideWithValue(const <String>{}),
        ],
      );
      addTearDown(container.dispose);
      container.read(gatewayConnectBindingProvider);
      return container;
    }

    final TargetPlatformVariant android = TargetPlatformVariant.only(
      TargetPlatform.android,
    );

    testWidgets('no lifecycle yet keeps the gateway offline', (
      WidgetTester tester,
    ) async {
      expect(tester.binding.lifecycleState, isNull);
      final connection = _RecordingGatewayConnection();

      startEngine(connection);

      expect(connection.connectCalls, 0);
      expect(connection.suspendCalls, 1);
    }, variant: android);

    for (final AppLifecycleState state in <AppLifecycleState>[
      AppLifecycleState.detached,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.inactive,
    ]) {
      testWidgets('a start reporting ${state.name} keeps the gateway offline', (
        WidgetTester tester,
      ) async {
        tester.binding.handleAppLifecycleStateChanged(state);
        final connection = _RecordingGatewayConnection();

        startEngine(connection);

        expect(connection.connectCalls, 0);
        expect(connection.suspendCalls, 1);
      }, variant: android);
    }

    testWidgets('a start that is already resumed connects', (
      WidgetTester tester,
    ) async {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      final connection = _RecordingGatewayConnection();

      startEngine(connection);

      expect(connection.connectCalls, 1);
      expect(connection.suspendCalls, 0);
    }, variant: android);

    testWidgets('a socket dropped while hidden is suspended, not resumed', (
      WidgetTester tester,
    ) async {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      final connection = _RecordingGatewayConnection();
      final ProviderContainer container = startEngine(connection);
      expect(connection.connectCalls, 1);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      container.read(appUiForegroundProvider.notifier).setResumed(false);
      connection.emit(GatewayState.reconnecting);

      expect(connection.suspendCalls, 1);
    }, variant: android);
  });

  testWidgets('a launch still reporting inactive keeps the gateway suspended', (
    WidgetTester tester,
  ) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    final connection = _RecordingGatewayConnection();
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        gatewayConnectionProvider.overrideWithValue(connection),
        blockedUserIdsProvider.overrideWithValue(const <String>{}),
      ],
    );
    addTearDown(container.dispose);

    container.read(gatewayConnectBindingProvider);
    expect(connection.connectCalls, 0);
    expect(connection.suspendCalls, 1);
  });
}
