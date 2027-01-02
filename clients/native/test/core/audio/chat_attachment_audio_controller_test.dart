import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/chat_attachment/chat_attachment_audio_controller.dart';
import 'package:fluxer_app/core/audio/chat_attachment/chat_attachment_audio_session.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';

import '../../helpers/fake_audioplayers.dart';

const Attachment _attachment = Attachment(
  id: 'attachment-id',
  url: 'https://example.com/audio.mp3',
  filename: 'audio.mp3',
  size: 1024,
);

ChatAttachmentAudioController _controller() {
  return ChatAttachmentAudioController(
    sourceUrl: _attachment.url,
    attachment: _attachment,
    title: () => _attachment.filename,
  );
}

const String _otherUrl = 'https://example.com/voice.mp3';

ChatAttachmentAudioController _otherController() {
  return ChatAttachmentAudioController(
    sourceUrl: _otherUrl,
    attachment: const Attachment(
      id: 'other-id',
      url: _otherUrl,
      filename: 'voice.mp3',
      size: 1024,
    ),
    title: () => 'voice.mp3',
  );
}

void main() {
  tearDown(ChatAttachmentAudioController.resetForTest);

  test('factory reuses the same controller for a source url', () {
    final ChatAttachmentAudioController first = _controller();
    final ChatAttachmentAudioController second = _controller();

    expect(identical(first, second), isTrue);
  });

  test('detach drops an idle controller', () {
    _controller().detach();

    expect(
      ChatAttachmentAudioController.debugContainsSource(_attachment.url),
      isFalse,
    );
  });

  test('detach keeps a playing controller so remounts can reattach', () {
    final ChatAttachmentAudioController controller = _controller()
      ..debugSetPlaying()
      ..detach();

    expect(
      ChatAttachmentAudioController.debugContainsSource(_attachment.url),
      isTrue,
    );

    final ChatAttachmentAudioController reattached = _controller();
    expect(identical(controller, reattached), isTrue);
    expect(reattached.isPlaying, isTrue);
    expect(reattached.hasStarted, isTrue);
  });

  // No system media controls, as on Windows, macOS and Linux.
  group('without system media controls', () {
    final ChatAttachmentAudioSession session =
        ChatAttachmentAudioSession.instance;
    late FakeAudioplayers audio;

    setUp(() {
      session.resetForTest();
      audio = FakeAudioplayers();
      // Runs before the fake goes away, because it was added later.
      addTearDown(() async {
        ChatAttachmentAudioController.resetForTest();
        session.resetForTest();
        await pumpEventQueue();
      });
    });

    test('leaving the channel stops a clip whose message is gone', () async {
      final ChatAttachmentAudioController controller = _controller();
      await controller.togglePlayback();
      await pumpEventQueue();
      expect(audio.playing, <String>{_attachment.url});
      controller.detach();

      await session.clearActivePlayback();
      await pumpEventQueue();

      expect(audio.playing, isEmpty);
      expect(
        ChatAttachmentAudioController.debugContainsSource(_attachment.url),
        isFalse,
      );
      expect(session.hasActivePlayback, isFalse);
    });

    test('a second clip pauses the first', () async {
      await _controller().togglePlayback();
      await pumpEventQueue();
      await _otherController().togglePlayback();
      await pumpEventQueue();

      expect(audio.playing, <String>{_otherUrl});
      expect(_controller().isPlaying, isFalse);
      expect(_otherController().isPlaying, isTrue);
    });

    test('a clip left while it loads does not start later', () async {
      void listener() {}
      audio.holdSources = true;
      final ChatAttachmentAudioController controller = _controller()
        ..addListener(listener);
      final Future<bool> started = controller.togglePlayback();
      await pumpEventQueue();

      // The channel closes: the audio stops, then the message goes away.
      await session.clearActivePlayback();
      controller
        ..removeListener(listener)
        ..detach();
      audio.releaseSources();
      await started;
      await pumpEventQueue();

      expect(audio.playing, isEmpty);
      expect(session.hasActivePlayback, isFalse);
      expect(
        ChatAttachmentAudioController.debugContainsSource(_attachment.url),
        isFalse,
      );
    });

    test('a clip started during a call plays and stops on leaving', () async {
      await session.clearForVoiceCall();
      await _controller().togglePlayback();
      await pumpEventQueue();
      expect(audio.playing, <String>{_attachment.url});

      await session.clearActivePlayback();
      await pumpEventQueue();

      expect(audio.playing, isEmpty);
    });

    test('the end of a clip gives up its place', () async {
      final ChatAttachmentAudioController controller = _controller();
      await controller.togglePlayback();
      await pumpEventQueue();
      audio.complete(_attachment.url);
      await pumpEventQueue();

      expect(session.hasActivePlayback, isFalse);
    });
  });
}
