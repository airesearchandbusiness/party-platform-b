import 'dart:async';

import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/services/voice_settings_applicator.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';

import '../../helpers/test_account_user_id.dart';
import '../support/voice_session_harness.dart';

/// An applicator whose microphone enable waits for [release], so a test can
/// press again while an unmute is still opening the microphone.
class _SlowMicApplicator extends FakeVoiceSettingsApplicator {
  _SlowMicApplicator({super.sequence});

  final Completer<void> release = Completer<void>();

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
    }
  }
}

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
    expect(_state(harness).unsynced, isTrue);

    // A third press while still offline: the choice is muted and unsent.
    await harness.session.toggleSelfMute();
    await harness.pumpMicrotasks();
    expect(_state(harness).muted, isTrue);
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
    expect(
      slow
          .callsTo(FakeVoiceSettingsApplicator.setMicrophoneEnabledCall)
          .last
          .enabled,
      isFalse,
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
}
