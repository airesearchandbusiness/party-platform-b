import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/desktop_voice_indicator/desktop_voice_indicator_binding.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';

/// The voice inputs of the indicator, set by hand.
class FakeVoiceInputs extends Notifier<(VoiceConnectionPhase, SelfAudioState)> {
  @override
  (VoiceConnectionPhase, SelfAudioState) build() =>
      (VoiceConnectionPhase.idle, const SelfAudioState());

  void set(
    VoiceConnectionPhase phase, {
    bool muted = false,
    bool deaf = false,
  }) => state = (phase, SelfAudioState(muted: muted || deaf, deafened: deaf));
}

final NotifierProvider<FakeVoiceInputs, (VoiceConnectionPhase, SelfAudioState)>
fakeVoiceInputsProvider =
    NotifierProvider<FakeVoiceInputs, (VoiceConnectionPhase, SelfAudioState)>(
      FakeVoiceInputs.new,
    );

class _IdleVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

/// Records what the binding applies.
class RecordingIndicatorSink implements DesktopVoiceIndicatorSink {
  final List<String> titles = <String>[];
  final List<(int, String?)> overlays = <(int, String?)>[];

  @override
  void setWindowTitle(String title) => titles.add(title);

  @override
  Future<void> setTaskbarVoiceOverlay({
    required int kind,
    required String? description,
  }) async => overlays.add((kind, description));
}

/// A container with a loaded settings store, fake voice inputs and a
/// recording sink.
Future<ProviderContainer> startIndicatorContainer({
  RecordingIndicatorSink? sink,
  String? channelName = 'General',
  List<Override> overrides = const <Override>[],
}) async {
  final FluxerDatabase db = FluxerDatabase.forTesting(NativeDatabase.memory());
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(db),
      voiceSessionProvider.overrideWith(_IdleVoiceSession.new),
      voiceConnectionPhaseProvider.overrideWith(
        (Ref ref) => ref.watch(fakeVoiceInputsProvider).$1,
      ),
      selfAudioStateProvider.overrideWith(
        (Ref ref) => ref.watch(fakeVoiceInputsProvider).$2,
      ),
      desktopVoiceChannelNameProvider.overrideWithValue(channelName),
      if (sink != null)
        desktopVoiceIndicatorSinkProvider.overrideWithValue(sink),
      ...overrides,
    ],
  );
  addTearDown(() async {
    container.dispose();
    await db.close();
  });
  await container.read(localSettingsStoreProvider).load();
  return container;
}

void setSetting<T>(ProviderContainer c, PartySetting<T> setting, T value) =>
    c.read(partySettingProvider(setting).notifier).set(value);

FakeVoiceInputs voiceInputs(ProviderContainer c) =>
    c.read(fakeVoiceInputsProvider.notifier);
