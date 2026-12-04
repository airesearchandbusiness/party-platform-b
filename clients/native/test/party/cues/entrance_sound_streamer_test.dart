import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/entrance_sound_playback.dart';
import 'package:fluxer_dart/gateway.dart';

import '../support/voice_session_harness.dart';

/// Records entrance sounds instead of playing them.
class _RecordingEntrancePlayer implements EntranceSoundPlayer {
  final List<String> played = <String>[];

  @override
  Future<void> play({required String url, double volume = 1}) async {
    played.add(url);
  }

  @override
  Future<void> dispose() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Streamer mode switched on by hand, with its default "Disable all sound
/// effects" on.
class _StreamerOn extends StreamerMode {
  @override
  StreamerModeState build() => const StreamerModeState(manualEnabled: true);
}

const EntranceSoundPlayEvent _event = EntranceSoundPlayEvent(
  userId: 'friend',
  channelId: 'harness-voice',
  soundId: 's1',
  hash: 'h',
  url: 'https://cdn.example/entrance.ogg',
  durationMs: 800,
  contentType: 'audio/ogg',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('an entrance sound plays when streamer mode is off', () {
    final _RecordingEntrancePlayer player = _RecordingEntrancePlayer();
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
      overrides: [entranceSoundPlayerProvider.overrideWithValue(player)],
    );

    harness.session.handleEntranceSoundPlay(_event);

    expect(player.played, <String>[_event.url]);
  });

  test('streamer mode sound muting silences entrance sounds', () {
    final _RecordingEntrancePlayer player = _RecordingEntrancePlayer();
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      inVoice: true,
      overrides: [
        entranceSoundPlayerProvider.overrideWithValue(player),
        streamerModeProvider.overrideWith(_StreamerOn.new),
      ],
    );

    harness.session.handleEntranceSoundPlay(_event);

    expect(player.played, isEmpty);
  });
}
