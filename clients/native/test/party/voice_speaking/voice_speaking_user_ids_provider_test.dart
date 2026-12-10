import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_activity_gate_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/party/audio_devices/android_mic_silenced.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_user_ids_provider.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';

import 'support/voice_speaking_fakes.dart';

void main() {
  group('voiceSpeakingUserIdsProvider', () {
    test('is empty outside voice', () {
      final ProviderContainer c = ProviderContainer(
        overrides: <Override>[
          voiceSessionProvider.overrideWith(() => FakeVoiceSession(idle)),
          voiceActiveSpeakersProvider.overrideWith(
            () => FakeActiveSpeakers(
              const VoiceActiveSpeakersState(speakingKeys: <String>{'user_1'}),
            ),
          ),
        ],
      );
      addTearDown(c.dispose);
      expect(c.read(voiceSpeakingUserIdsProvider), VoiceSpeakingUserIds.none);
    });

    test('maps speaker keys of the connected channel to user ids', () {
      final ProviderContainer c = ProviderContainer(
        overrides: <Override>[
          voiceSessionProvider.overrideWith(
            () => FakeVoiceSession(inGuildVoice),
          ),
          voiceActiveSpeakersProvider.overrideWith(
            () => FakeActiveSpeakers(
              const VoiceActiveSpeakersState(
                speakingKeys: <String>{'user_1', 'PA_sid', 'conn-self'},
                recentlySpokeKeys: <String>{'user_2'},
              ),
            ),
          ),
        ],
      );
      addTearDown(c.dispose);
      final VoiceSpeakingUserIds ids = c.read(voiceSpeakingUserIdsProvider);
      expect(ids.channelId, 'voice-1');
      expect(ids.speaking, <String>{'1', kSelfUserId});
      expect(ids.recent, <String>{'2'});
      expect(
        ids.isSpeakingIn(guildId: 'g-1', channelId: 'voice-1', userId: '1'),
        isTrue,
      );
      expect(
        ids.isSpeakingIn(guildId: 'g-1', channelId: 'voice-2', userId: '1'),
        isFalse,
      );
      expect(
        ids.isSpeakingIn(guildId: 'g-2', channelId: 'voice-1', userId: '1'),
        isFalse,
      );
      expect(
        ids.isSpeakingIn(guildId: 'g-1', channelId: 'voice-1', userId: '2'),
        isFalse,
      );
    });
  });

  group('selfTransmitRingOn', () {
    test('needs voice, no mute and an open gate', () {
      bool on({
        bool inVoice = true,
        bool muted = false,
        bool gateOpen = true,
        bool gateTracksSpeech = true,
        bool engineSaysSpeaking = false,
      }) => selfTransmitRingOn(
        inVoice: inVoice,
        muted: muted,
        gateOpen: gateOpen,
        gateTracksSpeech: gateTracksSpeech,
        engineSaysSpeaking: engineSaysSpeaking,
      );
      expect(on(), isTrue);
      expect(on(inVoice: false), isFalse);
      expect(on(muted: true), isFalse);
      expect(on(gateOpen: false), isFalse);
      // Automatic voice activity keeps the gate open: follow the engine.
      expect(on(gateTracksSpeech: false), isFalse);
      expect(on(gateTracksSpeech: false, engineSaysSpeaking: true), isTrue);
      expect(
        on(muted: true, gateTracksSpeech: false, engineSaysSpeaking: true),
        isFalse,
      );
    });
  });

  group('partySelfTransmittingProvider', () {
    ProviderContainer container({
      required VoiceSessionState session,
      TransmitMode mode = TransmitMode.pushToTalk,
      VoiceActiveSpeakersState speakers = const VoiceActiveSpeakersState(),
      bool micSilenced = false,
    }) {
      final ProviderContainer c = ProviderContainer(
        overrides: <Override>[
          voiceSessionProvider.overrideWith(() => FakeVoiceSession(session)),
          voiceActiveSpeakersProvider.overrideWith(
            () => FakeActiveSpeakers(speakers),
          ),
          selfAudioStateProvider.overrideWith(
            (Ref ref) => ref.watch(testSelfAudioProvider),
          ),
          voiceMicrophoneGateOpenProvider.overrideWith(
            (Ref ref) => ref.watch(testGateProvider),
          ),
          voiceTransmitModeProvider.overrideWithValue(mode),
          voiceSettingsProvider.overrideWith(FakeVoiceSettings.new),
          androidMicSilencedProvider.overrideWith(
            () => _FakeMicSilenced(micSilenced),
          ),
        ],
      );
      addTearDown(c.dispose);
      return c;
    }

    test('follows the local gate in voice, off when muted', () {
      final ProviderContainer c = container(session: inGuildVoice);
      expect(c.read(partySelfTransmittingProvider), isFalse);

      c.read(testGateProvider.notifier).value = true;
      expect(c.read(partySelfTransmittingProvider), isTrue);

      c.read(testSelfAudioProvider.notifier).value = const SelfAudioState(
        muted: true,
      );
      expect(c.read(partySelfTransmittingProvider), isFalse);

      c.read(testSelfAudioProvider.notifier).value = const SelfAudioState();
      c.read(testGateProvider.notifier).value = false;
      expect(c.read(partySelfTransmittingProvider), isFalse);
    });

    test('is off outside voice even with the gate open', () {
      final ProviderContainer c = container(session: idle);
      c.read(testGateProvider.notifier).value = true;
      expect(c.read(partySelfTransmittingProvider), isFalse);
    });

    test('is off when muted by the server', () {
      final ProviderContainer c = container(session: inGuildVoice);
      c.read(testGateProvider.notifier).value = true;
      c.read(testSelfAudioProvider.notifier).value = const SelfAudioState(
        serverMuted: true,
      );
      expect(c.read(partySelfTransmittingProvider), isFalse);
    });

    // Push-to-talk held in each case: the chip says "Deafened" or "Mic not
    // working", and nothing is sent, so the ring must not light.
    test('is off when deafened by the server', () {
      final ProviderContainer c = container(session: inGuildVoice);
      c.read(testGateProvider.notifier).value = true;
      expect(c.read(partySelfTransmittingProvider), isTrue);
      c.read(testSelfAudioProvider.notifier).value = const SelfAudioState(
        serverDeafened: true,
      );
      expect(c.read(partySelfTransmittingProvider), isFalse);
    });

    test('is off while the microphone is not working', () {
      for (final String error in <String>[
        kVoiceSessionErrorMicPublish,
        kVoiceSessionErrorMicPermission,
      ]) {
        final ProviderContainer c = container(
          session: inGuildVoice.copyWith(errorMessage: error),
        );
        c.read(testGateProvider.notifier).value = true;
        expect(c.read(partySelfTransmittingProvider), isFalse, reason: error);
      }

      final ProviderContainer blocked = container(session: inGuildVoice);
      blocked.read(testGateProvider.notifier).value = true;
      blocked.read(testSelfAudioProvider.notifier).value = const SelfAudioState(
        micBlocked: true,
      );
      expect(blocked.read(partySelfTransmittingProvider), isFalse);

      final ProviderContainer silenced = container(
        session: inGuildVoice,
        micSilenced: true,
      );
      silenced.read(testGateProvider.notifier).value = true;
      expect(silenced.read(partySelfTransmittingProvider), isFalse);
    });

    // The chip says "Reconnecting" in each restoring phase; media is down
    // (LiveKit keeps isConnected true through a full reconnect), so a held
    // push-to-talk key must not light the ring. A region swap keeps media
    // flowing and resolves to connected, so it keeps the ring.
    test('is off while the call is being restored', () {
      final List<(String, VoiceSessionState, bool)> cases =
          <(String, VoiceSessionState, bool)>[
            ('connected', inGuildVoice, true),
            (
              'sdk reconnecting',
              inGuildVoice.copyWith(
                isReconnecting: true,
                reconnectKind: VoiceReconnectKind.sdkReconnecting,
              ),
              false,
            ),
            (
              'sdk resuming',
              inGuildVoice.copyWith(
                isReconnecting: true,
                reconnectKind: VoiceReconnectKind.sdkResuming,
              ),
              false,
            ),
            (
              'reconnecting with no kind',
              inGuildVoice.copyWith(isReconnecting: true),
              false,
            ),
            (
              'app recovery',
              inGuildVoice.copyWith(
                isConnected: false,
                isConnecting: true,
                isReconnecting: true,
                reconnectKind: VoiceReconnectKind.appRecovery,
              ),
              false,
            ),
            (
              'region swap',
              inGuildVoice.copyWith(
                isReconnecting: true,
                reconnectKind: VoiceReconnectKind.regionSwap,
              ),
              true,
            ),
          ];
      for (final (String name, VoiceSessionState session, bool lit) in cases) {
        final ProviderContainer c = container(session: session);
        c.read(testGateProvider.notifier).value = true;
        expect(
          c.read(partySelfTransmittingProvider),
          lit,
          reason: '$name: phase ${c.read(voiceConnectionPhaseProvider)}',
        );
      }
    });

    test('lights again when the reconnect ends with the key still held', () {
      final ProviderContainer c = container(
        session: inGuildVoice.copyWith(
          isReconnecting: true,
          reconnectKind: VoiceReconnectKind.sdkReconnecting,
        ),
      );
      c.read(testGateProvider.notifier).value = true;
      expect(c.read(partySelfTransmittingProvider), isFalse);
      (c.read(voiceSessionProvider.notifier) as FakeVoiceSession).value =
          inGuildVoice;
      expect(c.read(partySelfTransmittingProvider), isTrue);
    });

    test('with automatic voice activity follows speaker detection', () {
      final ProviderContainer quiet = container(
        session: inGuildVoice,
        mode: TransmitMode.voiceActivity,
      );
      quiet.read(testGateProvider.notifier).value = true;
      expect(quiet.read(partySelfTransmittingProvider), isFalse);

      final ProviderContainer talking = container(
        session: inGuildVoice,
        mode: TransmitMode.voiceActivity,
        speakers: const VoiceActiveSpeakersState(
          speakingKeys: <String>{'conn-self'},
        ),
      );
      talking.read(testGateProvider.notifier).value = true;
      expect(talking.read(partySelfTransmittingProvider), isTrue);
    });
  });

  test('the fake voice settings use automatic voice activity', () {
    expect(voiceActivityGateApplies(const VoiceSettingsState()), isFalse);
  });
}

class _FakeMicSilenced extends AndroidMicSilenced {
  _FakeMicSilenced(this.initial);

  final bool initial;

  @override
  bool build() => initial;
}
