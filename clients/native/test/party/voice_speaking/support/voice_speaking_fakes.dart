import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_user_ids_provider.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';

import '../../../helpers/test_account_user_id.dart';

/// The signed-in user in tests.
const String kSelfUserId = kTestAccountUserId;

const VoiceSessionState idle = VoiceSessionState();

const VoiceSessionState inGuildVoice = VoiceSessionState(
  isConnected: true,
  guildId: 'g-1',
  channelId: 'voice-1',
  activeConnectionId: 'conn-self',
);

class FakeVoiceSession extends VoiceSession {
  FakeVoiceSession(this.initial);

  final VoiceSessionState initial;

  @override
  VoiceSessionState build() => initial;

  VoiceSessionState get value => state;

  set value(VoiceSessionState next) => state = next;
}

class FakeActiveSpeakers extends VoiceActiveSpeakers {
  FakeActiveSpeakers(this.initial);

  final VoiceActiveSpeakersState initial;

  @override
  VoiceActiveSpeakersState build() => initial;

  VoiceActiveSpeakersState get value => state;

  set value(VoiceActiveSpeakersState next) => state = next;
}

class FakeVoiceSettings extends VoiceSettings {
  @override
  VoiceSettingsState build() => const VoiceSettingsState();
}

class TestValue<T> extends Notifier<T> {
  TestValue(this.initial);

  final T initial;

  @override
  T build() => initial;

  T get value => state;

  set value(T next) => state = next;
}

final NotifierProvider<TestValue<bool>, bool> testGateProvider =
    NotifierProvider<TestValue<bool>, bool>(() => TestValue<bool>(false));

final NotifierProvider<TestValue<SelfAudioState>, SelfAudioState>
testSelfAudioProvider =
    NotifierProvider<TestValue<SelfAudioState>, SelfAudioState>(
      () => TestValue<SelfAudioState>(const SelfAudioState()),
    );

/// Stands in for [voiceSpeakingUserIdsProvider] in widget tests.
final NotifierProvider<TestValue<VoiceSpeakingUserIds>, VoiceSpeakingUserIds>
testSpeakingProvider =
    NotifierProvider<TestValue<VoiceSpeakingUserIds>, VoiceSpeakingUserIds>(
      () => TestValue<VoiceSpeakingUserIds>(VoiceSpeakingUserIds.none),
    );
