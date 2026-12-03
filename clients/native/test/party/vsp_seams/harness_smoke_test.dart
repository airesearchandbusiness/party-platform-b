import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_sfx_playback.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_dart/gateway.dart';

import '../support/voice_session_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the harness drives the real VoiceSession, not a subclass', () {
    final VoiceSessionHarness harness = VoiceSessionHarness.create();

    expect(harness.session.runtimeType, VoiceSession);
    expect(harness.state.isInVoice, isFalse);
    expect(harness.gateway.voiceStateUpdates, isEmpty);
    expect(harness.sfx.played, isEmpty);
  });

  test('seedConnected puts the session in a call on the seeded channel', () {
    final VoiceSessionHarness harness = VoiceSessionHarness.create()
      ..seedConnected(channelId: 'c1', guildId: 'g1', selfMute: true);

    expect(harness.state.isConnected, isTrue);
    expect(harness.state.isInCall(channelId: 'c1', guildId: 'g1'), isTrue);
    expect(harness.state.liveKitRoom, same(harness.room));
    expect(harness.voiceStates.values.single.selfMute, isTrue);
  });

  for (final HarnessTransport transport in HarnessTransport.values) {
    test('toggleSelfMute sends one muted voice state and plays one mute cue '
        '(${transport.name})', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create()
        ..seedConnected(channelId: 'c1', guildId: 'g1', transport: transport);

      await harness.session.toggleSelfMute();
      await harness.pumpMicrotasks();

      final RecordedVoiceStateUpdate send =
          harness.gateway.voiceStateUpdates.single;
      final GatewayVoiceStateUpdate update = send.update;
      expect(update.selfMute, isTrue);
      expect(update.selfDeaf, isFalse);
      expect(update.channelId, 'c1');
      expect(update.guildId, 'g1');
      expect(update.connectionId, 'harness-connection');

      final RecordedSfx cue = harness.sfx.played.single;
      expect(cue.clip, FluxerSfxClip.mute);
      // No ordering assertion: the harness cannot tell whether the cue was
      // requested before or after the send (see the test below).

      expect(harness.container.read(localVoiceStateProvider).selfMute, isTrue);
    });
  }

  test(
    'the LiveKit path asks the applicator to close the microphone',
    () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
      );

      await harness.session.toggleSelfMute();
      await harness.pumpMicrotasks();

      final List<RecordedApplicatorCall> mic = harness.applicator.callsTo(
        FakeVoiceSettingsApplicator.setMicrophoneEnabledCall,
      );
      expect(mic.single.enabled, isFalse);
    },
  );

  test('the mesh path asks the mesh to close the microphone', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
      mesh: true,
    );

    await harness.session.toggleSelfMute();
    await harness.pumpMicrotasks();

    final FakeVoiceMeshTransport mesh = harness.mesh!;
    expect(
      mesh
          .callsTo(FakeVoiceMeshTransport.setMicrophoneEnabledCall)
          .single
          .value,
      isFalse,
    );
  });

  test('echoVoiceStateUpdates lets a second toggle unmute', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
      echoVoiceStateUpdates: true,
    );

    await harness.session.toggleSelfMute();
    expect(harness.voiceStates['harness-connection']?.selfMute, isTrue);
    await harness.session.toggleSelfMute();
    await harness.pumpMicrotasks();

    expect(
      harness.gateway.voiceStateUpdates.map(
        (RecordedVoiceStateUpdate send) => send.update.selfMute,
      ),
      <bool>[true, false],
    );
    // w1-self-audio-truth: unmute plays a pending tick at once, then the
    // unmute cue once the microphone is live.
    expect(harness.sfx.oneShots, <FluxerSfxClip>[
      FluxerSfxClip.mute,
      FluxerSfxClip.unmutePending,
      FluxerSfxClip.unmute,
    ]);
  });

  test('without echo the map keeps the seeded state', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
    );

    await harness.session.toggleSelfMute();

    expect(harness.voiceStates['harness-connection']?.selfMute, isFalse);
  });

  test('a denied microphone permission blocks the unmute', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      grantMediaPermissions: false,
    )..seedConnected(selfMute: true);

    await harness.session.toggleSelfMute();
    await harness.pumpMicrotasks();

    expect(harness.gateway.voiceStateUpdates, isEmpty);
    // w1-self-audio-truth: the press is answered at once with the pending
    // tick, then the mute clip says the microphone stayed closed.
    expect(harness.sfx.oneShots, <FluxerSfxClip>[
      FluxerSfxClip.unmutePending,
      FluxerSfxClip.mute,
    ]);
  });

  test('a reported gateway failure is still recorded', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
    );
    harness.gateway.updateVoiceStateResult = false;

    await harness.session.toggleSelfMute();

    expect(harness.gateway.voiceStateUpdates, hasLength(1));
  });

  test('a cue requested before a send in the same turn still records after '
      'it: the sequence cannot order cue against send', () async {
    // This pins a limit of the harness, not a product behaviour. The cue
    // path awaits the ringer policy before it reaches the recorder, while
    // the gateway send is synchronous, so the request order is lost. If this
    // test starts failing, the sequence can order them and the harness
    // header should say so.
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
    );

    unawaited(
      playFluxerSoundEffect(
        prefs: harness.container.read(soundPreferencesProvider),
        sfx: harness.sfx,
        clip: FluxerSfxClip.mute,
      ),
    );
    harness.gateway.updateVoiceState(
      const GatewayVoiceStateUpdate(
        channelId: 'harness-voice',
        selfMute: true,
        selfDeaf: false,
        selfVideo: false,
        selfStream: false,
      ),
    );
    await harness.pumpMicrotasks();

    expect(
      harness.gateway.voiceStateUpdates.single.sequence,
      lessThan(harness.sfx.played.single.sequence),
    );
  });

  test('a second live harness is refused', () {
    final VoiceSessionHarness first = VoiceSessionHarness.create();

    expect(VoiceSessionHarness.create, throwsStateError);
    // The first harness still owns the hooks and still records.
    VoiceSession.debugOnMicrophoneGateApplied!(false);
    expect(first.gateCalls, <bool>[false]);
  });

  test('dispose clears the static VoiceSession hooks', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create();
    expect(VoiceSession.debugOnMicrophoneGateApplied, isNotNull);
    expect(VoiceSession.debugDeviceChangeStream, isNotNull);

    await harness.dispose();

    expect(VoiceSession.debugOnMicrophoneGateApplied, isNull);
    expect(VoiceSession.debugDeviceChangeStream, isNull);
  });
}
