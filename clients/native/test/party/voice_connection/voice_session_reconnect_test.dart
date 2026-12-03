// Drives the real VoiceSession through reconnects and checks what the player
// sees (the phase) and hears (the cues).

import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_cue_controller.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';

import '../../helpers/test_account_user_id.dart';
import '../support/voice_session_harness.dart';

/// Only the identity is read by the session's participant handlers.
// ignore: avoid_implementing_value_types -- never compared; RemoteParticipant has no public constructor, so the test stands in for one.
class _Teammate implements RemoteParticipant {
  @override
  String get identity => 'user_teammate';

  @override
  // The session reads nothing else; anything more should fail loudly.
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A mesh that reports one peer added on every roster sync.
class _RosterMesh extends FakeVoiceMeshTransport {
  _RosterMesh({super.sequence});

  int syncs = 0;

  @override
  String get connectionId => 'harness-connection';

  @override
  String get channelId => 'harness-voice';

  @override
  ({int added, int removed}) syncRoster(Iterable<VoiceState> states) {
    syncs++;
    return (added: 1, removed: 0);
  }
}

extension on VoiceSessionHarness {
  VoiceConnectionPhase get phase =>
      container.read(voiceConnectionPhaseProvider);

  /// Runs one frame so post-frame callbacks (the own join cue) fire.
  Future<void> runFrame() async {
    SchedulerBinding.instance
      ..handleBeginFrame(Duration.zero)
      ..handleDrawFrame();
    await pumpMicrotasks();
  }

  Future<void> participantLeaves() =>
      emitRoomEvent(ParticipantDisconnectedEvent(participant: _Teammate()));

  _RosterMesh seedMesh({bool reconnecting = false}) {
    final _RosterMesh mesh = _RosterMesh(sequence: sequence);
    session.debugSeedState(
      VoiceSessionState(
        isConnected: true,
        isReconnecting: reconnecting,
        channelId: 'harness-voice',
        guildId: 'harness-guild',
        activeConnectionId: 'harness-connection',
        mesh: mesh,
      ),
    );
    return mesh;
  }

  /// Changes the own p2p voice state, which makes the session sync the mesh
  /// roster.
  Future<void> rosterChanges({required bool selfMute}) async {
    container
        .read(voiceStatesMapProvider(kTestAccountUserId).notifier)
        .update(
          VoiceState(
            userId: kTestAccountUserId,
            channelId: 'harness-voice',
            guildId: 'harness-guild',
            connectionId: 'harness-connection',
            selfMute: selfMute,
            p2p: true,
          ),
        );
    await pumpMicrotasks();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SDK reconnect events', () {
    test('RoomResumingEvent marks the call as resuming', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );

      await harness.emitRoomEvent(const RoomResumingEvent());

      expect(harness.state.isReconnecting, isTrue);
      expect(harness.state.reconnectKind, VoiceReconnectKind.sdkResuming);
      expect(harness.phase, VoiceConnectionPhase.resuming);
    });

    test('a full reconnect reads as reconnecting with its attempt, and '
        'reconnected clears both', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );

      await harness.emitRoomEvent(const RoomReconnectingEvent());
      await harness.emitRoomEvent(
        const RoomAttemptReconnectEvent(
          attempt: 2,
          maxAttemptsRetry: 10,
          nextRetryDelaysInMs: 300,
        ),
      );

      expect(harness.state.isConnected, isTrue);
      expect(harness.phase, VoiceConnectionPhase.reconnecting);
      expect(harness.state.reconnectAttempt, 2);
      expect(harness.container.read(voiceReconnectAttemptProvider), 2);

      await harness.emitRoomEvent(const RoomReconnectedEvent());

      expect(harness.state.isReconnecting, isFalse);
      expect(harness.state.reconnectKind, VoiceReconnectKind.none);
      expect(harness.state.reconnectAttempt, isNull);
      expect(harness.phase, VoiceConnectionPhase.connected);
    });
  });

  group('teammate leave cue', () {
    test('plays when a teammate leaves a settled call', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );

      await harness.participantLeaves();

      expect(harness.sfx.oneShots, <FluxerSfxClip>[FluxerSfxClip.userLeave]);
    });

    test('is silent while the call is reconnecting', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );
      await harness.emitRoomEvent(const RoomReconnectingEvent());

      await harness.participantLeaves();

      expect(harness.sfx.oneShots, isEmpty);
    });
  });

  group('own join cue', () {
    test('plays when a call connects', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );

      harness.session.debugCompleteTransportConnect(afterRecovery: false);
      await harness.runFrame();

      expect(harness.sfx.oneShots, contains(FluxerSfxClip.userJoin));
    });

    test('does not play when a recovery completes', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );

      harness.session.debugCompleteTransportConnect(afterRecovery: true);
      await harness.runFrame();

      expect(harness.sfx.oneShots, isNot(contains(FluxerSfxClip.userJoin)));
    });
  });

  group('leaving after a drop', () {
    test('a normal leave plays the disconnect sound', () async {
      // No room: the disconnect sound does not depend on the transport, and
      // tearing down a never-connected room waits for a LiveKit timeout.
      final VoiceSessionHarness harness = VoiceSessionHarness.create()
        ..seedConnected(transport: HarnessTransport.none);
      harness.container.listen<void>(
        voiceConnectionCueControllerProvider,
        (void _, void _) {},
      );

      await harness.session.leaveVoice(endCall: false);
      await harness.pumpMicrotasks();

      expect(harness.sfx.oneShots, contains(FluxerSfxClip.voiceDisconnect));
    });

    test('after the lost cue, leaving adds no disconnect sound', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );
      harness.container.listen<void>(
        voiceConnectionCueControllerProvider,
        (void _, void _) {},
      );
      await harness.emitRoomEvent(const RoomReconnectingEvent());
      await Future<void>.delayed(
        kVoiceLossCueDelay + const Duration(milliseconds: 100),
      );
      await harness.pumpMicrotasks();
      expect(harness.sfx.oneShots, <FluxerSfxClip>[
        FluxerSfxClip.voiceConnectionLost,
      ]);

      await harness.session.leaveVoice(endCall: false);
      await harness.pumpMicrotasks();

      expect(harness.sfx.oneShots, <FluxerSfxClip>[
        FluxerSfxClip.voiceConnectionLost,
      ]);
    });
  });

  group('mesh roster cue', () {
    test('plays for a roster change in a settled call', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create();
      final _RosterMesh mesh = harness.seedMesh();

      await harness.rosterChanges(selfMute: false);

      expect(mesh.syncs, 1);
      expect(harness.sfx.oneShots, <FluxerSfxClip>[FluxerSfxClip.userJoin]);
    });

    test('is silent while reconnecting', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create();
      final _RosterMesh mesh = harness.seedMesh(reconnecting: true);

      await harness.rosterChanges(selfMute: false);

      expect(mesh.syncs, 1);
      expect(harness.sfx.oneShots, isEmpty);
    });

    test('is silent for the first sync after a recovery only', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create()
        ..seedMesh()
        ..session.debugCompleteTransportConnect(
          afterRecovery: true,
          connectionId: 'harness-connection',
        );
      await harness.pumpMicrotasks();
      harness.sfx.played.clear();

      await harness.rosterChanges(selfMute: false);
      expect(harness.sfx.oneShots, isEmpty);

      await harness.rosterChanges(selfMute: true);
      expect(harness.sfx.oneShots, <FluxerSfxClip>[FluxerSfxClip.userJoin]);
    });
  });
}
