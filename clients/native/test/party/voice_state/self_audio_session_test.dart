import 'dart:async';

import 'package:flutter/foundation.dart' show ChangeNotifier;
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/features/voice/domain/video_quality_caps.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/features/voice/services/mesh/voice_mesh_transport.dart';
import 'package:fluxer_app/features/voice/services/voice_settings_applicator.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';

import '../../helpers/test_account_user_id.dart';
import '../support/voice_session_harness.dart';
import 'support/fake_livekit_microphone.dart';

/// An applicator whose microphone enable waits for [release], so a test can
/// press again while an unmute is still opening the microphone.
class _SlowMicApplicator extends FakeVoiceSettingsApplicator {
  _SlowMicApplicator({super.sequence});

  final Completer<void> release = Completer<void>();

  /// Sequence stamp taken when a held enable call returns.
  int? enableCompletedAt;

  @override
  Future<void> setMicrophoneEnabled({
    required Room room,
    required VoiceSettingsState settings,
    required bool enabled,
    int? channelBitrate,
  }) async {
    await super.setMicrophoneEnabled(
      room: room,
      settings: settings,
      enabled: enabled,
      channelBitrate: channelBitrate,
    );
    if (enabled) {
      await release.future;
      enableCompletedAt = sequence.next();
    }
  }
}

/// An applicator whose capture restart waits for [release], so a test can
/// mute while the microphone is being restarted.
class _SlowRefreshApplicator extends FakeVoiceSettingsApplicator {
  _SlowRefreshApplicator({super.sequence});

  final Completer<void> release = Completer<void>();

  /// Sequence stamp taken when the restart left the microphone open.
  int? refreshCompletedAt;

  @override
  Future<void> refreshMicrophone({
    required Room room,
    required VoiceSettingsState settings,
    required bool microphoneEnabled,
    int? channelBitrate,
  }) async {
    await super.refreshMicrophone(
      room: room,
      settings: settings,
      microphoneEnabled: microphoneEnabled,
      channelBitrate: channelBitrate,
    );
    await release.future;
    refreshCompletedAt = sequence.next();
  }
}

/// An applicator that treats the fake track as LiveKit treats a real one: a
/// mute is skipped when the track is already marked muted, and a restart
/// that was held until [release] leaves capture running.
class _TrackApplicator extends FakeVoiceSettingsApplicator {
  _TrackApplicator(this.track);

  final FakeMicrophoneTrack track;
  final Completer<void> release = Completer<void>();

  @override
  Future<void> setMicrophoneEnabled({
    required Room room,
    required VoiceSettingsState settings,
    required bool enabled,
    int? channelBitrate,
  }) async {
    if (enabled) {
      await track.unmute();
    } else {
      await track.mute();
    }
  }

  @override
  Future<void> refreshMicrophone({
    required Room room,
    required VoiceSettingsState settings,
    required bool microphoneEnabled,
    int? channelBitrate,
  }) async {
    await release.future;
    await track.restartTrack();
  }
}

/// Seeds an unmuted LiveKit call whose room has the applicator's microphone track.
Future<VoiceSessionHarness> _callWithTrack(_TrackApplicator applicator) async {
  final VoiceSessionHarness harness = VoiceSessionHarness.create(
    overrides: <Override>[
      voiceSettingsApplicatorProvider.overrideWithValue(applicator),
    ],
  )..seedConnected(transport: HarnessTransport.none);
  final RoomWithMicrophone room = RoomWithMicrophone(applicator.track);
  addTearDown(room.dispose);
  harness.session.debugSeedState(harness.state.copyWith(liveKitRoom: room));
  await harness.pumpMicrotasks();
  return harness;
}

/// Closes and opens voice activity, as releasing and pressing push-to-talk
/// does.
Future<void> _gateEdge(VoiceSessionHarness harness) async {
  final VoiceTransmitHold hold = harness.container.read(
    voiceTransmitHoldProvider.notifier,
  );
  for (final bool open in <bool>[false, true]) {
    hold.setVoiceActivityOpen(open: open);
    await harness.pumpMicrotasks();
  }
}

/// A mesh whose microphone enable waits for [release].
class _SlowMicMesh extends FakeVoiceMeshTransport {
  _SlowMicMesh({super.sequence});

  final Completer<void> release = Completer<void>();

  @override
  Future<void> setMicrophoneEnabled({
    required bool enabled,
    required AudioCaptureOptions options,
    required double inputGain,
    required int? maxBitrate,
  }) async {
    await super.setMicrophoneEnabled(
      enabled: enabled,
      options: options,
      inputGain: inputGain,
      maxBitrate: maxBitrate,
    );
    if (enabled) {
      await release.future;
    }
  }
}

const VoiceSettingsState _settings = VoiceSettingsState();

/// Restarts capture, as picking another input device does.
Future<void> _changeInputDevice(VoiceSessionHarness harness) =>
    harness.session.debugOnVoiceSettingsChanged(
      _settings,
      _settings.copyWith(inputDeviceId: 'usb-mic'),
    );

/// The call's channel is known and denies everything, Speak included.
class _NoSpeakPermissions extends ChannelPermissionCache {
  @override
  ChannelPermissionCaches build(String accountUserId) =>
      const ChannelPermissionCaches(
        effective: <String, int>{'harness-voice': 0},
      );
}

/// A gateway that reports itself online, so a real join can be sent.
class _OnlineGateway extends FakeGatewayConnection {
  _OnlineGateway({super.sequence});

  @override
  GatewayState get state => GatewayState.connected;
}

List<bool?> _meshMic(VoiceSessionHarness harness) => <bool?>[
  for (final RecordedMeshCall call in harness.mesh!.callsTo(
    FakeVoiceMeshTransport.setMicrophoneEnabledCall,
  ))
    call.value,
];

List<bool?> _liveKitMic(VoiceSessionHarness harness) => <bool?>[
  for (final RecordedApplicatorCall call in harness.applicator.callsTo(
    FakeVoiceSettingsApplicator.setMicrophoneEnabledCall,
  ))
    call.enabled,
];

/// Puts a self echo into the voice-state map and hands it to VoiceSession,
/// as the gateway's VOICE_STATE_UPDATE dispatch does.
void _deliverEcho(
  VoiceSessionHarness harness, {
  required bool selfMute,
  bool selfDeaf = false,
  bool serverMute = false,
}) {
  final VoiceState echo = VoiceState(
    userId: kTestAccountUserId,
    channelId: 'harness-voice',
    guildId: 'harness-guild',
    connectionId: 'harness-connection',
    selfMute: selfMute,
    selfDeaf: selfDeaf,
    mute: serverMute,
  );
  harness.container
      .read(voiceStatesMapProvider(kTestAccountUserId).notifier)
      .update(echo);
  harness.session.handleSelfVoiceStateUpdate(echo);
}

/// A local mesh participant with no camera. Only [hasCamera] is read by the
/// re-send path; anything else fails loudly.
class _NoCameraMeshLocal extends ChangeNotifier
    implements VoiceMeshLocalParticipant {
  @override
  bool get hasCamera => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The shared fake mesh plus a local participant, so the re-send after a
/// lost echo (which reads the camera and the share) can run on the mesh.
class _MeshWithLocal extends FakeVoiceMeshTransport {
  _MeshWithLocal({super.sequence});

  final VoiceMeshLocalParticipant _local = _NoCameraMeshLocal();

  @override
  VoiceMeshLocalParticipant get local => _local;

  @override
  bool get hasScreenShare => false;
}

/// Seeds a connected mesh call whose transport has a local participant.
/// The shared harness's own mesh has none, and the harness must not be
/// edited, so the session state is seeded here with [_MeshWithLocal].
_MeshWithLocal _seedMeshWithLocal(
  VoiceSessionHarness harness, {
  required bool selfMute,
}) {
  harness.seedConnected(selfMute: selfMute, transport: HarnessTransport.none);
  final _MeshWithLocal mesh = _MeshWithLocal(sequence: harness.sequence);
  harness.session.debugSeedState(
    VoiceSessionState(
      isConnected: true,
      channelId: 'harness-voice',
      guildId: 'harness-guild',
      activeConnectionId: 'harness-connection',
      mesh: mesh,
    ),
  );
  return mesh;
}

List<bool?> _micOf(FakeVoiceMeshTransport mesh) => <bool?>[
  for (final RecordedMeshCall call in mesh.callsTo(
    FakeVoiceMeshTransport.setMicrophoneEnabledCall,
  ))
    call.value,
];

/// Lets a mesh microphone reconcile run; it awaits the noise filter first.
Future<void> _settleMeshReconcile(VoiceSessionHarness harness) async {
  await harness.pumpMicrotasks();
  await Future<void>.delayed(const Duration(milliseconds: 300));
  await harness.pumpMicrotasks();
}

const Duration _pastWindow = Duration(milliseconds: 3200);

List<bool> _sentMutes(VoiceSessionHarness harness) => <bool>[
  for (final RecordedVoiceStateUpdate send in harness.gateway.voiceStateUpdates)
    send.update.selfMute,
];

/// Echoes each gateway send into the voice-state map, but only when the
/// gateway reports the send as taken.
void _echoAcceptedSends(VoiceSessionHarness harness) {
  harness.gateway.onVoiceStateUpdate = (GatewayVoiceStateUpdate update) {
    if (!harness.gateway.updateVoiceStateResult) {
      return;
    }
    harness.container
        .read(voiceStatesMapProvider(kTestAccountUserId).notifier)
        .update(
          VoiceState(
            userId: kTestAccountUserId,
            channelId: update.channelId,
            guildId: update.guildId,
            connectionId: update.connectionId,
            selfMute: update.selfMute,
            selfDeaf: update.selfDeaf,
          ),
        );
  };
}

SelfAudioIntent _intent(VoiceSessionHarness harness) =>
    harness.container.read(selfAudioIntentProvider);

SelfAudioState _state(VoiceSessionHarness harness) =>
    harness.container.read(selfAudioStateProvider);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the mute cue is requested and the gate closed before the first '
      'gateway send', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
    );
    final List<({int sequence, FluxerSfxClip clip})> requested =
        <({int sequence, FluxerSfxClip clip})>[];
    final List<int> gateStamps = <int>[];
    debugOnSelfAudioCueRequested = (FluxerSfxClip clip) =>
        requested.add((sequence: harness.sequence.next(), clip: clip));
    addTearDown(() => debugOnSelfAudioCueRequested = null);
    // The harness's gate hook keeps no stamp; record one alongside it.
    final void Function(bool open)? harnessGate =
        VoiceSession.debugOnMicrophoneGateApplied;
    VoiceSession.debugOnMicrophoneGateApplied = (bool open) {
      harnessGate?.call(open);
      gateStamps.add(harness.sequence.next());
    };
    addTearDown(() => VoiceSession.debugOnMicrophoneGateApplied = harnessGate);

    await harness.session.toggleSelfMute();
    await harness.pumpMicrotasks();

    final int send = harness.gateway.voiceStateUpdates.first.sequence;
    expect(requested.first.clip, FluxerSfxClip.mute);
    expect(requested.first.sequence, lessThan(send));
    expect(harness.gateCalls.first, isFalse);
    expect(gateStamps.first, lessThan(send));
    expect(harness.sfx.oneShots, <FluxerSfxClip>[FluxerSfxClip.mute]);
  });

  test('with the gateway down, two presses toggle the choice twice and are '
      'marked unsynced; gateway READY re-sends and clears it', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
    );
    _echoAcceptedSends(harness);
    harness.gateway.updateVoiceStateResult = false;

    await harness.session.toggleSelfMute();
    expect(_state(harness).muted, isTrue);
    await harness.session.toggleSelfMute();
    await harness.pumpMicrotasks();

    expect(_sentMutes(harness), <bool>[true, false]);
    expect(harness.sfx.oneShots, <FluxerSfxClip>[
      FluxerSfxClip.mute,
      FluxerSfxClip.unmutePending,
      FluxerSfxClip.unmute,
    ]);
    expect(_intent(harness).intentMute, isFalse);
    expect(_intent(harness).unsynced, isTrue);
    // The server still shows unmuted, which is also the choice now: nothing
    // others see is out of date, so the controls do not say "not synced".
    expect(_state(harness).unsynced, isFalse);

    // A third press while still offline: the choice is muted and unsent.
    await harness.session.toggleSelfMute();
    await harness.pumpMicrotasks();
    expect(_state(harness).muted, isTrue);
    expect(_state(harness).unsynced, isTrue);
    expect(harness.voiceStates['harness-connection']?.selfMute, isFalse);

    harness.gateway.updateVoiceStateResult = true;
    harness.container.read(gatewayFullRecoveryProvider.notifier).bump();
    await harness.pumpMicrotasks();
    await Future<void>.delayed(const Duration(milliseconds: 3100));
    await harness.pumpMicrotasks();

    final GatewayVoiceStateUpdate resent =
        harness.gateway.voiceStateUpdates.last.update;
    expect(resent.selfMute, isTrue);
    expect(harness.voiceStates['harness-connection']?.selfMute, isTrue);
    expect(_intent(harness).unsynced, isFalse);
    expect(_state(harness).muted, isTrue);
  });

  test('a gateway RESUME re-sends an unsynced choice at once', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
    );
    harness.gateway.updateVoiceStateResult = false;
    await harness.session.toggleSelfMute();
    expect(_intent(harness).unsynced, isTrue);

    harness.gateway.updateVoiceStateResult = true;
    harness.session.handleGatewayResumed();

    expect(_sentMutes(harness), <bool>[true, true]);
    expect(_intent(harness).unsynced, isFalse);
  });

  test('a camera toggle does not undo an unsent mute', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
    );
    harness.gateway.updateVoiceStateResult = false;
    await harness.session.toggleSelfMute();
    harness.gateway.updateVoiceStateResult = true;

    await harness.session.toggleSelfVideo();
    await harness.pumpMicrotasks();

    final GatewayVoiceStateUpdate last =
        harness.gateway.voiceStateUpdates.last.update;
    expect(last.selfVideo, isTrue);
    expect(last.selfMute, isTrue);
  });

  test('a microphone that cannot open: tick, then the mute clip, mic blocked '
      'and muted again on the server; unmute never plays', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create()
      ..seedConnected(selfMute: true);
    harness.applicator.microphoneFailure = Exception('device busy');

    await harness.session.toggleSelfMute();
    await harness.pumpMicrotasks();

    expect(harness.sfx.oneShots, <FluxerSfxClip>[
      FluxerSfxClip.unmutePending,
      FluxerSfxClip.mute,
    ]);
    expect(_sentMutes(harness), <bool>[false, true]);
    expect(_intent(harness).micBlocked, isTrue);
    expect(_state(harness).micBlocked, isTrue);
    expect(_state(harness).muted, isTrue);
    expect(harness.container.read(localVoiceStateProvider).selfMute, isTrue);
  });

  test('a second press 100 ms into a pending unmute re-mutes, and the late '
      'result of the first plays nothing', () async {
    final HarnessSequence sequence = HarnessSequence();
    final _SlowMicApplicator slow = _SlowMicApplicator(sequence: sequence);
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      overrides: <Override>[
        voiceSettingsApplicatorProvider.overrideWithValue(slow),
      ],
    )..seedConnected(selfMute: true);

    final Future<void> first = harness.session.toggleSelfMute();
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(_state(harness).muted, isFalse);
    expect(_state(harness).pending, isTrue);

    await harness.session.toggleSelfMute();
    slow.release.complete();
    await first;
    await harness.pumpMicrotasks();

    expect(harness.sfx.oneShots, <FluxerSfxClip>[
      FluxerSfxClip.unmutePending,
      FluxerSfxClip.mute,
    ]);
    expect(_sentMutes(harness), <bool>[false, true]);
    expect(_state(harness).muted, isTrue);
    // The first enable returned after the second press had already closed
    // the microphone, so it must be closed again after that.
    final int openedLate = slow.enableCompletedAt!;
    expect(
      slow
          .callsTo(FakeVoiceSettingsApplicator.setMicrophoneEnabledCall)
          .where(
            (RecordedApplicatorCall call) =>
                call.enabled == false && call.sequence > openedLate,
          ),
      isNotEmpty,
    );
  });

  test(
    'a stale echo during a pending mute does not revert the choice',
    () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );
      final Future<void> press = harness.session.toggleSelfMute();

      harness.session.handleSelfVoiceStateUpdate(
        const VoiceState(
          userId: kTestAccountUserId,
          channelId: 'harness-voice',
          guildId: 'harness-guild',
          connectionId: 'harness-connection',
        ),
      );

      expect(_intent(harness).intentMute, isTrue);
      expect(_state(harness).muted, isTrue);
      await press;
      await harness.pumpMicrotasks();
    },
  );

  test('unmute while deafened also undeafens, with the undeafen cue', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create()
      ..seedConnected(selfMute: true, selfDeaf: true);

    await harness.session.toggleSelfMute();
    await harness.pumpMicrotasks();

    final GatewayVoiceStateUpdate sent =
        harness.gateway.voiceStateUpdates.single.update;
    expect(sent.selfMute, isFalse);
    expect(sent.selfDeaf, isFalse);
    expect(harness.sfx.oneShots, <FluxerSfxClip>[FluxerSfxClip.undeaf]);
  });

  test('deafen then undeafen restores the unmuted microphone', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
    );

    await harness.session.toggleSelfDeafen();
    await harness.session.toggleSelfDeafen();
    await harness.pumpMicrotasks();

    expect(
      harness.gateway.voiceStateUpdates.map(
        (RecordedVoiceStateUpdate send) =>
            (send.update.selfMute, send.update.selfDeaf),
      ),
      <(bool, bool)>[(true, true), (false, false)],
    );
    expect(harness.sfx.oneShots, <FluxerSfxClip>[
      FluxerSfxClip.deaf,
      FluxerSfxClip.undeaf,
    ]);
  });

  test('setSelfMute compares against the choice, not the echo', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
    );
    harness.gateway.updateVoiceStateResult = false;
    await harness.session.toggleSelfMute();

    await harness.session.setSelfMute(isMuted: true);

    expect(_sentMutes(harness), <bool>[true]);
  });

  test('an accepted unmute whose echo never comes keeps the shown state on '
      'the microphone: re-sent once, then shown as not synced', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create()
      ..seedConnected(selfMute: true);

    await harness.session.toggleSelfMute();
    await harness.pumpMicrotasks();
    expect(_liveKitMic(harness).last, isTrue);

    await Future<void>.delayed(_pastWindow);
    await harness.pumpMicrotasks();
    // The display follows what the microphone does, never the stale echo.
    expect(_state(harness).muted, isFalse);
    expect(_state(harness).unsynced, isTrue);
    expect(_liveKitMic(harness).last, isTrue);
    expect(_sentMutes(harness), <bool>[false, false]);

    await Future<void>.delayed(_pastWindow);
    await harness.pumpMicrotasks();
    expect(_state(harness).muted, isFalse);
    expect(_state(harness).unsynced, isTrue);
    expect(_liveKitMic(harness).last, isTrue);
    expect(_sentMutes(harness), <bool>[false, false]);

    // A newer echo is the server's answer: it replaces the choice. (The
    // harness room is never connected, so the reconcile that then closes
    // the microphone is not observable here; the "lost unmute echo" mesh
    // test covers it.)
    _deliverEcho(harness, selfMute: true);
    await harness.pumpMicrotasks();
    expect(_state(harness).muted, isTrue);
    expect(_state(harness).unsynced, isFalse);
  });

  test('when the server answers the re-send with another state, that state '
      'replaces the choice', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create()
      ..seedConnected(selfMute: true);

    await harness.session.toggleSelfMute();
    await Future<void>.delayed(_pastWindow);
    await harness.pumpMicrotasks();
    expect(_sentMutes(harness), <bool>[false, false]);

    // The answer comes inside the re-send's window, so it is not adopted
    // at once; the window's close adopts it.
    _deliverEcho(harness, selfMute: true);
    await harness.pumpMicrotasks();
    expect(_state(harness).muted, isFalse);

    await Future<void>.delayed(_pastWindow);
    await harness.pumpMicrotasks();
    expect(_state(harness).muted, isTrue);
    expect(_state(harness).unsynced, isFalse);
    expect(_sentMutes(harness), <bool>[false, false]);
  });

  test(
    'a reconcile while a mute is unsent keeps the microphone closed',
    () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(mesh: true)
        ..seedConnected();
      harness.gateway.updateVoiceStateResult = false;

      await harness.session.toggleSelfMute();
      await harness.pumpMicrotasks();
      expect(_intent(harness).unsynced, isTrue);

      // The server's old (unmuted) state is replayed, which reconciles the
      // microphone.
      _deliverEcho(harness, selfMute: false);
      await harness.pumpMicrotasks();
      // The reconcile awaits the noise filter before it reaches the mic.
      await Future<void>.delayed(const Duration(milliseconds: 300));
      await harness.pumpMicrotasks();

      expect(_meshMic(harness), isNotEmpty);
      expect(_meshMic(harness).last, isFalse);
      expect(_state(harness).muted, isTrue);
    },
  );

  test('a real join with a muted saved choice shows muted before any '
      'echo, even after an unmuted call', () async {
    final _OnlineGateway gateway = _OnlineGateway();
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      overrides: <Override>[
        gatewayConnectionProvider.overrideWithValue(gateway),
      ],
    );
    // The intent of an earlier, unmuted call.
    expect(_intent(harness).intentMute, isFalse);
    await harness.container
        .read(localVoiceStateProvider.notifier)
        .setSelfMute(muted: true);

    final bool joined = await harness.session.connectToVoiceChannel(
      guildId: 'harness-guild',
      channelId: 'harness-voice',
      forceJoin: true,
      skipChannelGate: true,
    );

    expect(joined, isTrue);
    expect(harness.state.isConnecting, isTrue);
    expect(harness.state.activeConnectionId, isNull);
    expect(gateway.voiceStateUpdates.single.update.selfMute, isTrue);
    expect(_state(harness).muted, isTrue);
  });

  test('unmuting while the server mutes the player keeps the choice but '
      'plays no unmute cue', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create()
      ..seedConnected(selfMute: true);
    harness.container
        .read(voiceStatesMapProvider(kTestAccountUserId).notifier)
        .update(
          const VoiceState(
            userId: kTestAccountUserId,
            channelId: 'harness-voice',
            guildId: 'harness-guild',
            connectionId: 'harness-connection',
            selfMute: true,
            mute: true,
          ),
        );

    await harness.session.toggleSelfMute();
    await harness.pumpMicrotasks();

    expect(harness.sfx.oneShots, <FluxerSfxClip>[FluxerSfxClip.unmutePending]);
    expect(_sentMutes(harness), <bool>[false]);
    expect(_state(harness).muted, isFalse);
    expect(_state(harness).serverMuted, isTrue);
    expect(_state(harness).pending, isTrue);
    expect(_intent(harness).awaitingMic, isFalse);
  });

  test('unmuting with no connected transport plays no unmute cue', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create()
      ..seedConnected(selfMute: true, transport: HarnessTransport.none);

    await harness.session.toggleSelfMute();
    await harness.pumpMicrotasks();

    expect(harness.sfx.oneShots, <FluxerSfxClip>[FluxerSfxClip.unmutePending]);
    expect(_state(harness).muted, isFalse);
  });
  test('a lost unmute echo, then the old muted echo again: the microphone '
      'closes with the muted icon', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create();
    final _MeshWithLocal mesh = _seedMeshWithLocal(harness, selfMute: true);
    // The muted echo reconciles the microphone, as in production.
    _deliverEcho(harness, selfMute: true);
    await _settleMeshReconcile(harness);
    expect(_micOf(mesh).last, isFalse);

    // Unmute; the gateway takes the send but no echo ever comes.
    await harness.session.toggleSelfMute();
    await _settleMeshReconcile(harness);
    expect(_micOf(mesh).last, isTrue);
    await Future<void>.delayed(_pastWindow);
    await harness.pumpMicrotasks();
    await Future<void>.delayed(_pastWindow);
    await harness.pumpMicrotasks();
    expect(_sentMutes(harness), <bool>[false, false]);
    expect(_state(harness).muted, isFalse);

    // Any later update still carries the server's muted state. It replaces
    // the choice, and the microphone must follow it.
    _deliverEcho(harness, selfMute: true);
    await _settleMeshReconcile(harness);
    expect(_state(harness).muted, isTrue);
    expect(_state(harness).unsynced, isFalse);
    expect(_micOf(mesh).last, isFalse);
  });

  test('a lost mute echo, then the old unmuted echo again: the microphone '
      'follows the unmuted icon', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create();
    final _MeshWithLocal mesh = _seedMeshWithLocal(harness, selfMute: false);
    _deliverEcho(harness, selfMute: false);
    await _settleMeshReconcile(harness);
    expect(_micOf(mesh).last, isTrue);

    await harness.session.toggleSelfMute();
    await _settleMeshReconcile(harness);
    expect(_micOf(mesh).last, isFalse);
    await Future<void>.delayed(_pastWindow);
    await harness.pumpMicrotasks();
    await Future<void>.delayed(_pastWindow);
    await harness.pumpMicrotasks();
    expect(_sentMutes(harness), <bool>[true, true]);
    expect(_state(harness).muted, isTrue);

    _deliverEcho(harness, selfMute: false);
    await _settleMeshReconcile(harness);
    expect(_state(harness).muted, isFalse);
    expect(_micOf(mesh).last, isTrue);
  });

  group('a capture restart follows the choice, not the echo', () {
    for (final bool sent in <bool>[false, true]) {
      test('a settings change keeps a muted microphone closed when the mute '
          '${sent ? 'has no echo yet' : 'could not be sent'}', () async {
        final VoiceSessionHarness harness = VoiceSessionHarness.create(
          inVoice: true,
        );
        harness.gateway.updateVoiceStateResult = sent;
        await harness.session.toggleSelfMute();
        await harness.pumpMicrotasks();
        expect(_state(harness).muted, isTrue);
        harness.applicator.calls.clear();

        await _changeInputDevice(harness);
        await harness.pumpMicrotasks();

        expect(
          harness.applicator.calls.where(
            (RecordedApplicatorCall call) => call.enabled ?? false,
          ),
          isEmpty,
        );
        expect(harness.gateCalls.last, isFalse);
      });
    }

    test('an unsent unmute keeps the microphone open across a settings '
        'change', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create()
        ..seedConnected(selfMute: true);
      harness.gateway.updateVoiceStateResult = false;
      await harness.session.toggleSelfMute();
      await harness.pumpMicrotasks();

      await _changeInputDevice(harness);

      expect(
        harness.applicator
            .callsTo(FakeVoiceSettingsApplicator.refreshMicrophoneCall)
            .single
            .enabled,
        isTrue,
      );
    });

    test('a mute pressed while the microphone restarts wins', () async {
      final HarnessSequence sequence = HarnessSequence();
      final _SlowRefreshApplicator slow = _SlowRefreshApplicator(
        sequence: sequence,
      );
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
        overrides: <Override>[
          voiceSettingsApplicatorProvider.overrideWithValue(slow),
        ],
      );
      final Future<void> restart = _changeInputDevice(harness);
      await harness.pumpMicrotasks();
      await harness.session.toggleSelfMute();
      slow.release.complete();
      await restart;
      await harness.pumpMicrotasks();

      expect(harness.gateCalls.last, isFalse);
      final RecordedApplicatorCall last = slow
          .callsTo(FakeVoiceSettingsApplicator.setMicrophoneEnabledCall)
          .last;
      expect(last.enabled, isFalse);
      expect(last.sequence, greaterThan(slow.refreshCompletedAt!));
    });

    test('muting never re-opens the mesh microphone gate', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
        mesh: true,
      );

      await harness.session.toggleSelfMute();
      await _settleMeshReconcile(harness);

      expect(_meshMic(harness).last, isFalse);
      expect(
        harness.mesh!
            .callsTo(FakeVoiceMeshTransport.setMicrophoneGateCall)
            .map((RecordedMeshCall call) => call.value),
        everyElement(isFalse),
      );
    });

    test('a mute pressed while the camera opens is not undone by the camera '
        'send', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
        echoVoiceStateUpdates: true,
      );
      final Future<void> camera = harness.session.toggleSelfVideo();
      await harness.session.toggleSelfMute();
      await camera;
      await harness.pumpMicrotasks();

      expect(harness.gateway.voiceStateUpdates, hasLength(2));
      expect(_sentMutes(harness), <bool>[true, true]);
      expect(harness.gateway.voiceStateUpdates.last.update.selfVideo, isTrue);
      expect(_liveKitMic(harness), everyElement(isFalse));
    });
  });

  group('an unsent deafen', () {
    test('survives the recovery of the voice transport and is sent with the '
        'rejoin', () async {
      final HarnessSequence sequence = HarnessSequence();
      final _OnlineGateway gateway = _OnlineGateway(sequence: sequence);
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(gateway),
        ],
      );
      gateway.updateVoiceStateResult = false;
      await harness.session.toggleSelfDeafen();
      await harness.pumpMicrotasks();
      expect(_state(harness).unsynced, isTrue);
      gateway.voiceStateUpdates.clear();
      gateway.updateVoiceStateResult = true;

      await harness.emitRoomEvent(RoomDisconnectedEvent());
      for (int i = 0; i < 200 && gateway.voiceStateUpdates.isEmpty; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }

      final GatewayVoiceStateUpdate rejoin =
          gateway.voiceStateUpdates.first.update;
      expect(rejoin.channelId, 'harness-voice');
      expect(rejoin.selfMute, isTrue);
      expect(rejoin.selfDeaf, isTrue);
      expect(_state(harness).deafened, isTrue);
      expect(_state(harness).unsynced, isFalse);
    });

    test('is sent again once a call that was not connected connects', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create()
        ..seedConnected(transport: HarnessTransport.none);
      harness.gateway.updateVoiceStateResult = false;
      await harness.session.toggleSelfDeafen();
      harness.gateway.voiceStateUpdates.clear();
      harness.gateway.updateVoiceStateResult = true;

      harness.session.debugCompleteTransportConnect(
        afterRecovery: true,
        connectionId: 'harness-connection',
      );
      await harness.pumpMicrotasks();

      final GatewayVoiceStateUpdate sent =
          harness.gateway.voiceStateUpdates.single.update;
      expect(sent.selfDeaf, isTrue);
      expect(sent.selfMute, isTrue);
      expect(_intent(harness).unsynced, isFalse);
    });

    test('keeps remote audio off when the old echo comes again', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
        mesh: true,
      );
      harness.gateway.updateVoiceStateResult = false;
      await harness.session.toggleSelfDeafen();
      await harness.pumpMicrotasks();

      _deliverEcho(harness, selfMute: false);
      await _settleMeshReconcile(harness);

      expect(_state(harness).deafened, isTrue);
      expect(
        harness.mesh!
            .callsTo(FakeVoiceMeshTransport.setDeafenedCall)
            .map((RecordedMeshCall call) => call.value),
        everyElement(isTrue),
      );
    });
  });

  group('the LiveKit microphone track', () {
    test('stays closed when the transmit gate opens while muted', () async {
      final FakeMicrophoneTrack track = FakeMicrophoneTrack();
      final VoiceSessionHarness harness = await _callWithTrack(
        _TrackApplicator(track),
      );
      await _gateEdge(harness);
      expect(track.mediaStreamTrack.enabled, isTrue);

      await harness.session.toggleSelfMute();
      await _gateEdge(harness);
      expect(harness.gateCalls.last, isTrue);
      expect(track.mediaStreamTrack.enabled, isFalse);

      await harness.session.toggleSelfMute();
      await harness.pumpMicrotasks();
      expect(track.isActive, isTrue);
      expect(track.mediaStreamTrack.enabled, isTrue);
    });

    test('is stopped when a restart finishes after the mute', () async {
      final FakeMicrophoneTrack track = FakeMicrophoneTrack();
      final _TrackApplicator applicator = _TrackApplicator(track);
      final VoiceSessionHarness harness = await _callWithTrack(applicator);

      final Future<void> restart = _changeInputDevice(harness);
      await harness.pumpMicrotasks();
      await harness.session.toggleSelfMute();
      expect(track.muted, isTrue);
      applicator.release.complete();
      await restart;

      expect(track.restarts, 1);
      expect(track.isActive, isFalse);
      expect(track.mediaStreamTrack.enabled, isFalse);
      await _gateEdge(harness);
      expect(track.mediaStreamTrack.enabled, isFalse);
    });

    test('is stopped when the server muted the player during the '
        'restart', () async {
      final FakeMicrophoneTrack track = FakeMicrophoneTrack();
      final _TrackApplicator applicator = _TrackApplicator(track);
      final VoiceSessionHarness harness = await _callWithTrack(applicator);

      final Future<void> restart = _changeInputDevice(harness);
      await harness.pumpMicrotasks();
      _deliverEcho(harness, selfMute: false, serverMute: true);
      await track.mute();
      applicator.release.complete();
      await restart;

      expect(track.isActive, isFalse);
      expect(track.mediaStreamTrack.enabled, isFalse);
    });

    test('does not transmit after a device change that a mute '
        'overtook', () async {
      final FakeMicrophoneTrack track = FakeMicrophoneTrack();
      final RoomWithMicrophone room = RoomWithMicrophone(track);
      addTearDown(room.dispose);
      track.beforeRestart = track.mute;

      await const VoiceSettingsApplicator(
        unavailableBackends: <NoiseSuppressionBackend>{},
        videoQualityCaps: VideoQualityCaps.base,
      ).refreshMicrophoneAfterRouteChange(room: room, settings: _settings);

      expect(track.restarts, 1);
      expect(track.mediaStreamTrack.enabled, isFalse);
    });
  });

  test('deafening again while an undeafen opens the microphone keeps remote '
      'audio off', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create()
      ..seedConnected(transport: HarnessTransport.none);
    final _SlowMicMesh mesh = _SlowMicMesh(sequence: harness.sequence);
    harness.session.debugSeedState(harness.state.copyWith(mesh: mesh));

    await harness.session.toggleSelfDeafen();
    final Future<void> undeafen = harness.session.toggleSelfDeafen();
    await _settleMeshReconcile(harness);
    expect(_micOf(mesh).last, isTrue);

    await harness.session.toggleSelfDeafen();
    mesh.release.complete();
    await undeafen;
    await _settleMeshReconcile(harness);

    expect(_state(harness).deafened, isTrue);
    expect(
      mesh.callsTo(FakeVoiceMeshTransport.setDeafenedCall).last.value,
      isTrue,
    );
  });

  test('losing Speak while a deafen is unsent keeps the deafen', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
      mesh: true,
      overrides: <Override>[
        channelPermissionCacheProvider(
          kTestAccountUserId,
        ).overrideWith(_NoSpeakPermissions.new),
      ],
    );
    harness.gateway.updateVoiceStateResult = false;
    await harness.session.toggleSelfDeafen();
    await harness.pumpMicrotasks();
    harness.gateway.updateVoiceStateResult = true;
    harness.gateway.voiceStateUpdates.clear();

    _deliverEcho(harness, selfMute: false);
    await _settleMeshReconcile(harness);

    expect(harness.gateway.voiceStateUpdates, isNotEmpty);
    expect(
      harness.gateway.voiceStateUpdates.map(
        (RecordedVoiceStateUpdate send) =>
            (send.update.selfMute, send.update.selfDeaf),
      ),
      everyElement((true, true)),
    );
  });

  test('a watched-streams update sends the choice, not the old echo', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
    );
    await harness.session.toggleSelfMute();

    harness.session.updateViewerStreamKeys(const <String>['stream']);

    expect(_sentMutes(harness), <bool>[true, true]);
  });
}
