import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_kind.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_result.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/party/match_check/match_check_actions.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';
import 'package:fluxer_app/party/triage/game_mode_controller.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_dart/gateway.dart' show GatewayState;

import '../support/fake_gateway_connection.dart';
import 'support/match_check_fakes.dart';

class _Gateway extends FakeGatewayConnection {
  _Gateway(this.fakeState);

  GatewayState fakeState;
  int retries = 0;

  @override
  GatewayState get state => fakeState;

  @override
  Future<void> reconnectNow() async => retries++;
}

class _GameMode implements GameModeController {
  int turnedOn = 0;

  @override
  void turnOn() => turnedOn++;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Notifications extends NotificationPreferences {
  _Notifications(this.result);

  final NotificationEnableResult result;
  final List<bool> writes = <bool>[];

  @override
  NotificationPreferencesState build() => const NotificationPreferencesState();

  @override
  Future<NotificationEnableResult> setNotificationsEnabled({
    required bool value,
  }) async {
    writes.add(value);
    return result;
  }
}

class _World {
  _World({
    SelfAudioState self = const SelfAudioState(),
    TargetPlatform platform = TargetPlatform.windows,
    GatewayState gatewayState = GatewayState.reconnecting,
    bool hasToken = true,
    SystemPermissionOutcome permission = SystemPermissionOutcome.granted,
    NotificationEnableResult notifications = NotificationEnableResult.success,
    Future<bool> Function(Uri uri)? launch,
  }) : gateway = _Gateway(gatewayState),
       notifications = _Notifications(notifications) {
    container = fakes.container(
      extra: <Override>[
        selfAudioStateProvider.overrideWith((Ref ref) => ref.watch(selfAudio)),
        gatewayHasAuthTokenProvider.overrideWithValue(hasToken),
        gatewayConnectionProvider.overrideWith(
          (Ref ref) =>
              hasToken ? gateway : throw StateError('no account, no gateway'),
        ),
        gameModeControllerProvider.overrideWithValue(gameMode),
        notificationPreferencesProvider.overrideWith(() => this.notifications),
        _actionsProvider.overrideWith(
          (Ref ref) => MatchCheckActions(
            ref,
            requestPermission: (SystemPermissionKind kind) async {
              requested.add(kind);
              return permission;
            },
            openSystemSettings: (SystemPermissionKind kind) async =>
                opened.add(kind),
            launch: (Uri uri) {
              launched.add(uri);
              return launch?.call(uri) ?? Future<bool>.value(true);
            },
          ),
        ),
      ],
    );
    container
      ..read(selfAudio.notifier).value = self
      ..read(fakes.platform.notifier).value = platform
      ..read(notificationPreferencesProvider)
      ..read(voiceSessionProvider);
  }

  final MatchCheckFakes fakes = MatchCheckFakes();
  final NotifierProvider<TestValue<SelfAudioState>, SelfAudioState> selfAudio =
      testValue<SelfAudioState>(const SelfAudioState());
  final _Gateway gateway;
  final _GameMode gameMode = _GameMode();
  final _Notifications notifications;
  final List<SystemPermissionKind> requested = <SystemPermissionKind>[];
  final List<SystemPermissionKind> opened = <SystemPermissionKind>[];
  final List<Uri> launched = <Uri>[];
  late final ProviderContainer container;

  Future<MatchCheckActionResult> run(MatchCheckAction action) =>
      container.read(_actionsProvider).run(action);
}

final Provider<MatchCheckActions> _actionsProvider =
    Provider<MatchCheckActions>(MatchCheckActions.new);

void main() {
  const MatchCheckActionResult done = MatchCheckActionResult.done;

  group('unmute and undeafen', () {
    test('toggle when the player really is', () async {
      final _World muted = _World(self: const SelfAudioState(muted: true));
      expect(await muted.run(MatchCheckAction.unmute), done);
      expect(muted.fakes.voice.muteToggles, 1);

      final _World deafened = _World(
        self: const SelfAudioState(muted: true, deafened: true),
      );
      expect(await deafened.run(MatchCheckAction.undeafen), done);
      expect(deafened.fakes.voice.deafenToggles, 1);
    });

    test('do nothing when the player was quicker', () async {
      final _World world = _World();
      expect(await world.run(MatchCheckAction.unmute), done);
      expect(await world.run(MatchCheckAction.undeafen), done);
      expect(world.fakes.voice.muteToggles, 0);
      expect(world.fakes.voice.deafenToggles, 0);
    });

    test('do nothing against the server', () async {
      final _World world = _World(
        self: const SelfAudioState(
          muted: true,
          deafened: true,
          serverMuted: true,
        ),
      );
      await world.run(MatchCheckAction.unmute);
      await world.run(MatchCheckAction.undeafen);
      expect(world.fakes.voice.muteToggles, 0);
      expect(world.fakes.voice.deafenToggles, 0);
    });

    test('unmute leaves a deafen that came in between alone', () async {
      final _World world = _World(
        self: const SelfAudioState(muted: true, deafened: true),
      );
      await world.run(MatchCheckAction.unmute);
      expect(world.fakes.voice.muteToggles, 0);
    });
  });

  test('retry only while reconnecting, and never without an account', () async {
    final _World world = _World();
    expect(await world.run(MatchCheckAction.retryConnection), done);
    expect(world.gateway.retries, 1);
    world.gateway.fakeState = GatewayState.connected;
    await world.run(MatchCheckAction.retryConnection);
    expect(world.gateway.retries, 1);

    final _World signedOut = _World(hasToken: false);
    expect(await signedOut.run(MatchCheckAction.retryConnection), done);
    expect(signedOut.gateway.retries, 0);
  });

  test('the microphone question maps to a result', () async {
    const Map<SystemPermissionOutcome, MatchCheckActionResult> expected =
        <SystemPermissionOutcome, MatchCheckActionResult>{
          SystemPermissionOutcome.granted: done,
          SystemPermissionOutcome.denied: done,
          SystemPermissionOutcome.requiresSettings:
              MatchCheckActionResult.needsSystemSettings,
        };
    for (final SystemPermissionOutcome outcome
        in SystemPermissionOutcome.values) {
      final _World world = _World(permission: outcome);
      expect(
        await world.run(MatchCheckAction.requestMicPermission),
        expected[outcome],
      );
      expect(world.requested, <SystemPermissionKind>[
        SystemPermissionKind.microphone,
      ]);
    }
  });

  test('turning notifications on maps to a result', () async {
    const Map<NotificationEnableResult, MatchCheckActionResult> expected =
        <NotificationEnableResult, MatchCheckActionResult>{
          NotificationEnableResult.success: done,
          NotificationEnableResult.permissionDenied:
              MatchCheckActionResult.failed,
          NotificationEnableResult.requiresSystemSettings:
              MatchCheckActionResult.needsSystemSettings,
        };
    for (final NotificationEnableResult result
        in NotificationEnableResult.values) {
      final _World world = _World(notifications: result);
      expect(
        await world.run(MatchCheckAction.enableNotifications),
        expected[result],
      );
      expect(world.notifications.writes, <bool>[true]);
    }
  });

  group('notification settings', () {
    const MatchCheckAction open =
        MatchCheckAction.openNotificationSystemSettings;

    test('Windows opens its own page', () async {
      final _World world = _World();
      expect(await world.run(open), done);
      expect(world.launched, <Uri>[kWindowsNotificationSettings]);
      expect(world.opened, isEmpty);
    });

    test('a page that does not open is a failure, never a throw', () async {
      expect(
        await _World(launch: (_) async => false).run(open),
        MatchCheckActionResult.failed,
      );
      expect(
        await _World(
          launch: (_) async => throw StateError('no handler'),
        ).run(open),
        MatchCheckActionResult.failed,
      );
    });

    test('Linux does nothing', () async {
      final _World world = _World(platform: TargetPlatform.linux);
      expect(await world.run(open), done);
      expect(world.launched, isEmpty);
      expect(world.opened, isEmpty);
    });

    test('phones and macOS use the shared page', () async {
      for (final TargetPlatform platform in <TargetPlatform>[
        TargetPlatform.android,
        TargetPlatform.iOS,
        TargetPlatform.macOS,
      ]) {
        final _World world = _World(platform: platform);
        expect(await world.run(open), done);
        expect(world.opened, <SystemPermissionKind>[
          SystemPermissionKind.notifications,
        ]);
      }
    });
  });

  test('the rest', () async {
    final _World world = _World();
    await world.run(MatchCheckAction.openMicSystemSettings);
    expect(world.opened, <SystemPermissionKind>[
      SystemPermissionKind.microphone,
    ]);
    await world.run(MatchCheckAction.resumeGameMode);
    expect(world.gameMode.turnedOn, 1);
  });
}
