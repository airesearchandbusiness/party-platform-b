import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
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
    test('toggleSelfMute sends one muted voice state, then plays one mute cue '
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
      // Today's order: the gateway send happens before the cue plays.
      expect(send.sequence, lessThan(cue.sequence));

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
    expect(harness.sfx.oneShots, <FluxerSfxClip>[
      FluxerSfxClip.mute,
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
    expect(harness.sfx.played, isEmpty);
  });

  test('a reported gateway failure is still recorded', () async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
    );
    harness.gateway.updateVoiceStateResult = false;

    await harness.session.toggleSelfMute();

    expect(harness.gateway.voiceStateUpdates, hasLength(1));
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
