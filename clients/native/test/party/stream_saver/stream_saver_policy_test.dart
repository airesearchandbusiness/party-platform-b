import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_policy.dart';

const OsQuietState _covers = OsQuietState(
  fullScreenGame: true,
  gameCoversParty: true,
);

/// A game that is not known to cover all of Party: straddling or unknown.
const OsQuietState _partial = OsQuietState(fullScreenGame: true);

const OsQuietState _beside = OsQuietState(
  fullScreenGame: true,
  gameBesideParty: true,
);

bool _pause({
  bool settingOn = true,
  bool inVoice = true,
  WindowAttention attention = WindowAttention.visibleUnfocused,
  OsQuietState quiet = _covers,
  bool pinnedOnTop = false,
  bool alreadyPaused = false,
  bool hiddenSaverOn = true,
}) => shouldPauseCoveredVideo(
  settingOn: settingOn,
  inVoice: inVoice,
  attention: attention,
  quiet: quiet,
  pinnedOnTop: pinnedOnTop,
  alreadyPaused: alreadyPaused,
  hiddenSaverOn: hiddenSaverOn,
);

void main() {
  group('shouldPauseCoveredVideo', () {
    final List<(String, bool, bool)> cases = <(String, bool, bool)>[
      ('covered by a game, in voice', _pause(), true),
      ('already paused stays paused', _pause(alreadyPaused: true), true),
      ('covered, minimised saver off', _pause(hiddenSaverOn: false), true),
      ('setting off', _pause(settingOn: false, alreadyPaused: true), false),
      ('not in voice', _pause(inVoice: false, alreadyPaused: true), false),
      ('straddling or unknown cover', _pause(quiet: _partial), false),
      (
        'straddling lifts an existing pause',
        _pause(quiet: _partial, alreadyPaused: true),
        false,
      ),
      ('beside the game', _pause(quiet: _beside), false),
      ('no game', _pause(quiet: OsQuietState.none), false),
      (
        'a cover without a settled game',
        _pause(quiet: const OsQuietState(gameCoversParty: true)),
        false,
      ),
      ('pinned on top', _pause(pinnedOnTop: true, alreadyPaused: true), false),
      (
        'focused',
        _pause(attention: WindowAttention.focused, alreadyPaused: true),
        false,
      ),
      (
        'hidden, not paused before',
        _pause(attention: WindowAttention.hidden),
        false,
      ),
      (
        'hidden while paused, minimised saver on',
        _pause(attention: WindowAttention.hidden, alreadyPaused: true),
        true,
      ),
      (
        'hidden while paused, minimised saver off',
        _pause(
          attention: WindowAttention.hidden,
          alreadyPaused: true,
          hiddenSaverOn: false,
        ),
        false,
      ),
      (
        'hidden while paused needs no game reading and ignores the pin',
        _pause(
          attention: WindowAttention.hidden,
          alreadyPaused: true,
          quiet: OsQuietState.none,
          pinnedOnTop: true,
        ),
        true,
      ),
    ];
    for (final (String name, bool actual, bool expected) in cases) {
      test('$name: $expected', () => expect(actual, expected));
    }
  });

  group('showStreamSaverNote', () {
    bool note({
      StreamSaverPhase phase = StreamSaverPhase.paused,
      bool kept = false,
      bool videoWanted = true,
      bool hasTrack = false,
      bool connectionFailed = false,
    }) => showStreamSaverNote(
      phase: phase,
      kept: kept,
      videoWanted: videoWanted,
      hasTrack: hasTrack,
      connectionFailed: connectionFailed,
    );

    test('shows while paused and resuming, never while off', () {
      expect(note(), isTrue);
      expect(note(phase: StreamSaverPhase.resuming), isTrue);
      expect(note(phase: StreamSaverPhase.off), isFalse);
    });

    test('needs the pause to be the likely reason', () {
      for (final StreamSaverPhase phase in StreamSaverPhase.values) {
        expect(note(phase: phase, kept: true), isFalse);
        expect(note(phase: phase, videoWanted: false), isFalse);
        expect(note(phase: phase, hasTrack: true), isFalse);
        expect(note(phase: phase, connectionFailed: true), isFalse);
      }
    });
  });

  test('the pause waits longer than a glance and the note outlasts it', () {
    expect(kStreamSaverPauseDwell, const Duration(seconds: 3));
    expect(kStreamSaverResumeNote, const Duration(seconds: 5));
  });
}
