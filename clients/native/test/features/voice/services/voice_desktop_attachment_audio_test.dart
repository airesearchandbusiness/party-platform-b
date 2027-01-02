import 'package:audio_service/audio_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/chat_attachment/chat_attachment_audio_session.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/services/voice_callkit_coordinator.dart';

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();

  // ignore: use_setters_to_change_properties -- reads as a step in the test
  void become(VoiceSessionState next) => state = next;
}

// The tests run on a desktop platform, which has no CallKit.
void main() {
  test('joining a call on a desktop stops the clip that plays', () async {
    final ChatAttachmentAudioSession audio = ChatAttachmentAudioSession.instance
      ..resetForTest();
    addTearDown(audio.resetForTest);
    final _Session voice = _Session();
    final ProviderContainer container = ProviderContainer(
      overrides: [voiceSessionProvider.overrideWith(() => voice)],
    );
    addTearDown(container.dispose);
    container.read(voiceCallKitCoordinatorProvider);
    int stops = 0;
    Future<void> nothing() async {}
    Future<void> play() => audio.claim(
      hostId: 'clip',
      mediaItem: const MediaItem(id: 'clip', title: 'clip'),
      callbacks: ChatAttachmentAudioHostCallbacks(
        onPauseRequested: nothing,
        onResumeRequested: nothing,
        onSeekRequested: (_) async {},
        onStopRequested: () async => stops++,
      ),
      playing: true,
      position: Duration.zero,
      bufferedPosition: Duration.zero,
      speed: 1,
    );
    await play();

    voice.become(
      const VoiceSessionState(isConnecting: true, channelId: 'room'),
    );
    await container.pump();
    await pumpEventQueue();
    expect(stops, 1);
    expect(audio.isVoiceCallActive, isTrue);

    // A clip started in the call goes on when the call connects or moves.
    await play();
    voice.become(const VoiceSessionState(isConnected: true, channelId: 'room'));
    await container.pump();
    voice.become(
      const VoiceSessionState(isConnected: true, channelId: 'room-2'),
    );
    await container.pump();
    await pumpEventQueue();
    expect(stops, 1);

    voice.become(const VoiceSessionState());
    await container.pump();
    await pumpEventQueue();
    expect(stops, 1);
    expect(audio.isVoiceCallActive, isFalse);
  });
}
