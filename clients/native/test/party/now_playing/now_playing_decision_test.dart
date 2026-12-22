import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/now_playing/now_playing_decision.dart';
import 'package:fluxer_app/party/now_playing/now_playing_settings.dart';
import 'package:fluxer_dart/export.dart' show CustomStatusResponse;

final DateTime _t0 = DateTime.utc(2026, 12, 12, 20);

DateTime _at(int seconds) => _t0.add(Duration(seconds: seconds));

String _text(String game) => 'Playing $game';

const NowPlayingInFront _elden = (
  pid: 100,
  exePath: r'C:\Games\eldenring.exe',
  name: 'ELDEN RING',
);
const NowPlayingInFront _hades = (
  pid: 200,
  exePath: r'C:\Games\Hades.exe',
  name: 'Hades',
);
const NowPlayingInFront _ignoredChrome = (
  pid: 300,
  exePath: r'C:\Chrome\chrome.exe',
  name: null,
);

CustomStatusResponse _status(
  String? text, {
  String? emojiName,
  String? emojiId,
  DateTime? expiresAt,
}) => CustomStatusResponse(
  text: text,
  emojiName: emojiName,
  emojiId: emojiId,
  expiresAt: expiresAt,
  emojiAnimated: false,
);

NowPlayingObservation _obs(
  int seconds, {
  NowPlayingInFront? inFront,
  bool candidateRunning = true,
  bool shownRunning = true,
  bool shownHidden = false,
  bool statusKnown = true,
  CustomStatusResponse? currentStatus,
  bool enabled = true,
  bool signedIn = true,
  bool gatewayReady = true,
  bool invisible = false,
  NowPlayingExistingStatusMode mode = NowPlayingExistingStatusMode.keepMine,
}) => (
  now: _at(seconds),
  inFront: inFront,
  candidateRunning: candidateRunning,
  shownRunning: shownRunning,
  shownHidden: shownHidden,
  statusKnown: statusKnown,
  currentStatus: currentStatus,
  enabled: enabled,
  signedIn: signedIn,
  gatewayReady: gatewayReady,
  invisible: invisible,
  mode: mode,
  statusText: _text,
);

/// Runs a step and, for a send, completes it as [succeeded].
NowPlayingStep _step(
  NowPlayingState state,
  NowPlayingObservation o, {
  bool succeeded = true,
  bool refused = false,
}) {
  final NowPlayingStep step = decideNowPlaying(state, o);
  if (step.action is NowPlayingNoAction ||
      step.action is NowPlayingReleaseAction) {
    return step;
  }
  return (
    state: completeNowPlayingSend(
      step.state,
      succeeded: succeeded && !refused,
      refused: refused,
      now: o.now,
    ),
    action: step.action,
  );
}

/// A state with ELDEN RING shown and owned since [seconds].
NowPlayingState _shownElden({
  int seconds = 30,
  CustomStatusResponse? savedPrevious,
}) {
  NowPlayingState s = const NowPlayingState();
  s = _step(s, _obs(seconds - 30, inFront: _elden)).state;
  final NowPlayingStep step = _step(s, _obs(seconds, inFront: _elden));
  expect(step.action, isA<NowPlayingSetAction>());
  return step.state.copyWith(savedPrevious: () => savedPrevious);
}

CustomStatusResponse _owned(NowPlayingState s) => _status(s.shown!.ownedText);

void main() {
  test('normalizeCustomStatusAt uses the given time', () {
    final CustomStatusResponse status = _status('hi', expiresAt: _at(10));
    expect(normalizeCustomStatusAt(status, _at(9)), same(status));
    expect(normalizeCustomStatusAt(status, _at(10)), isNull);
    expect(normalizeCustomStatusAt(_status('  '), _t0), isNull);
    expect(
      normalizeCustomStatusAt(_status(null, emojiName: '🎮'), _t0),
      isNotNull,
    );
    expect(normalizeCustomStatusAt(null, _t0), isNull);
  });

  group('rule a: gates', () {
    for (final ({String label, NowPlayingObservation o}) c
        in <({String label, NowPlayingObservation o})>[
          (label: 'signed out', o: _obs(30, inFront: _elden, signedIn: false)),
          (
            label: 'gateway not ready',
            o: _obs(30, inFront: _elden, gatewayReady: false),
          ),
          (
            label: 'status unknown',
            o: _obs(30, inFront: _elden, statusKnown: false),
          ),
        ]) {
      test('${c.label}: no send, but the timer keeps running', () {
        final NowPlayingState s = _step(
          const NowPlayingState(),
          _obs(0, inFront: _elden),
        ).state;
        final NowPlayingStep step = decideNowPlaying(s, c.o);
        expect(step.action, isA<NowPlayingNoAction>());
        expect(step.state.candidate!.firstSeen, _t0);
        expect(
          decideNowPlaying(step.state, _obs(40, inFront: _elden)).action,
          isA<NowPlayingSetAction>(),
        );
      });
    }

    test('in flight: nothing else is sent and no hand edit is judged', () {
      final NowPlayingState s = _step(
        const NowPlayingState(),
        _obs(0, inFront: _elden),
      ).state;
      final NowPlayingStep sending = decideNowPlaying(
        s,
        _obs(30, inFront: _elden),
      );
      expect(sending.action, isA<NowPlayingSetAction>());
      final NowPlayingStep echo = decideNowPlaying(
        sending.state,
        _obs(31, inFront: _elden, currentStatus: _status('old')),
      );
      expect(echo.action, isA<NowPlayingNoAction>());
      expect(echo.state.inFlight, isNotNull);
    });

    test('in flight while Party owns the status: a stale or foreign status '
        'is not judged a hand edit', () {
      NowPlayingState s = _shownElden();
      s = _step(s, _obs(40, inFront: _elden, currentStatus: _owned(s))).state;
      final NowPlayingShown before = s.shown!;
      // Rule i: switching to Hades puts a set in flight over an owned status.
      s = _step(s, _obs(50, inFront: _hades, currentStatus: _owned(s))).state;
      final NowPlayingStep switching = decideNowPlaying(
        s,
        _obs(80, inFront: _hades, currentStatus: _owned(s)),
      );
      expect(switching.action, isA<NowPlayingSetAction>());
      final NowPlayingStep echo = decideNowPlaying(
        switching.state,
        _obs(81, inFront: _hades, currentStatus: _status('old status')),
      );
      expect(echo.action, isA<NowPlayingNoAction>());
      expect(echo.state.shown, same(before));
      expect(echo.state.releasedText, isNull);
      // The same while a refresh is in flight (rule j).
      final int late =
          40 + (kNowPlayingStatusLifetime - kNowPlayingRefreshBefore).inSeconds;
      NowPlayingState r = _shownElden();
      r = _step(r, _obs(40, inFront: _elden, currentStatus: _owned(r))).state;
      final NowPlayingStep refreshing = decideNowPlaying(
        r,
        _obs(late, currentStatus: _owned(r)),
      );
      expect(refreshing.action, isA<NowPlayingSetAction>());
      final NowPlayingStep foreign = decideNowPlaying(
        refreshing.state,
        _obs(late + 1, currentStatus: _status('typed elsewhere')),
      );
      expect(foreign.action, isA<NowPlayingNoAction>());
      expect(foreign.state.shown, same(r.shown));
    });
  });

  group('rules c and d: candidate and promotion', () {
    test('promoted at 30 s when in front again, not at 29 s', () {
      NowPlayingState s = _step(
        const NowPlayingState(),
        _obs(0, inFront: _elden),
      ).state;
      final NowPlayingStep early = decideNowPlaying(
        s,
        _obs(29, inFront: _elden),
      );
      expect(early.action, isA<NowPlayingNoAction>());
      s = early.state;
      final NowPlayingStep step = decideNowPlaying(
        s,
        _obs(30, inFront: _elden),
      );
      final NowPlayingSetAction set = step.action as NowPlayingSetAction;
      expect(set.text, 'Playing ELDEN RING');
      expect(set.expiresAt, _at(30).add(kNowPlayingStatusLifetime));
    });

    test('not promoted when only seen at first sight', () {
      NowPlayingState s = _step(
        const NowPlayingState(),
        _obs(0, inFront: _elden),
      ).state;
      for (final int t in <int>[10, 20, 30, 40, 50]) {
        final NowPlayingStep step = decideNowPlaying(s, _obs(t));
        expect(step.action, isA<NowPlayingNoAction>(), reason: 't=$t');
        s = step.state;
      }
      expect(s.candidate, isNotNull);
      expect(
        decideNowPlaying(s, _obs(60, inFront: _elden)).action,
        isA<NowPlayingSetAction>(),
      );
    });

    test('an Alt-Tab to an ignored app keeps the candidate', () {
      NowPlayingState s = _step(
        const NowPlayingState(),
        _obs(0, inFront: _elden),
      ).state;
      s = _step(s, _obs(10, inFront: _ignoredChrome)).state;
      expect(s.candidate!.name, 'ELDEN RING');
      expect(
        decideNowPlaying(s, _obs(30, inFront: _elden)).action,
        isA<NowPlayingSetAction>(),
      );
    });

    test('an ignored app is never a candidate', () {
      NowPlayingState s = const NowPlayingState();
      for (int t = 0; t <= 120; t += 10) {
        final NowPlayingStep step = decideNowPlaying(
          s,
          _obs(t, inFront: _ignoredChrome),
        );
        expect(step.action, isA<NowPlayingNoAction>());
        s = step.state;
      }
      expect(s.candidate, isNull);
    });

    test('a different app replaces the candidate and restarts its timer', () {
      NowPlayingState s = _step(
        const NowPlayingState(),
        _obs(0, inFront: _elden),
      ).state;
      s = _step(s, _obs(20, inFront: _hades)).state;
      expect(s.candidate!.name, 'Hades');
      expect(
        decideNowPlaying(s, _obs(40, inFront: _hades)).action,
        isA<NowPlayingNoAction>(),
      );
      expect(
        decideNowPlaying(s, _obs(50, inFront: _hades)).action,
        isA<NowPlayingSetAction>(),
      );
    });

    test('a candidate that stops running is dropped', () {
      NowPlayingState s = _step(
        const NowPlayingState(),
        _obs(0, inFront: _elden),
      ).state;
      s = _step(s, _obs(10, candidateRunning: false)).state;
      expect(s.candidate, isNull);
      final NowPlayingStep step = decideNowPlaying(
        s,
        _obs(30, inFront: _elden),
      );
      expect(step.action, isA<NowPlayingNoAction>());
    });
  });

  group("rule e: the player's own status", () {
    test('keepMine leaves it and shows the game once it is gone', () {
      NowPlayingState s = _step(
        const NowPlayingState(),
        _obs(0, inFront: _elden),
      ).state;
      final NowPlayingStep step = decideNowPlaying(
        s,
        _obs(30, inFront: _elden, currentStatus: _status('brb')),
      );
      expect(step.action, isA<NowPlayingNoAction>());
      s = step.state;
      expect(s.candidate, isNotNull);
      expect(
        decideNowPlaying(s, _obs(40, inFront: _elden)).action,
        isA<NowPlayingSetAction>(),
      );
    });

    test('an expired own status does not count', () {
      final NowPlayingState s = _step(
        const NowPlayingState(),
        _obs(0, inFront: _elden),
      ).state;
      expect(
        decideNowPlaying(
          s,
          _obs(
            30,
            inFront: _elden,
            currentStatus: _status('brb', expiresAt: _at(5)),
          ),
        ).action,
        isA<NowPlayingSetAction>(),
      );
    });

    test('showThenRestore saves it and sets', () {
      final CustomStatusResponse mine = _status(
        'raid at 9',
        emojiName: '⚔️',
        expiresAt: _at(7200),
      );
      NowPlayingState s = _step(
        const NowPlayingState(),
        _obs(0, inFront: _elden),
      ).state;
      final NowPlayingStep step = _step(
        s,
        _obs(
          30,
          inFront: _elden,
          currentStatus: mine,
          mode: NowPlayingExistingStatusMode.showThenRestore,
        ),
      );
      expect(step.action, isA<NowPlayingSetAction>());
      s = step.state;
      expect(s.savedPrevious, same(mine));
      expect(s.shown!.ownedText, 'Playing ELDEN RING');
    });

    test('a failed set that reached the server is taken back, never saved '
        "as the player's status", () {
      final CustomStatusResponse mine = _status(
        'raid at 9',
        expiresAt: _at(99999),
      );
      NowPlayingState s = _step(
        const NowPlayingState(),
        _obs(0, inFront: _elden),
      ).state;
      s = _step(
        s,
        _obs(
          30,
          inFront: _elden,
          currentStatus: mine,
          mode: NowPlayingExistingStatusMode.showThenRestore,
        ),
        succeeded: false,
      ).state;
      expect(s.shown, isNull);
      // The gateway then shows Party's text: the server applied the set.
      final NowPlayingStep step = _step(
        s,
        _obs(
          60,
          inFront: _elden,
          currentStatus: _status('Playing ELDEN RING'),
          mode: NowPlayingExistingStatusMode.showThenRestore,
        ),
      );
      final NowPlayingSetAction set = step.action as NowPlayingSetAction;
      expect(set.savedPrevious, same(mine));
      expect(step.state.savedPrevious, same(mine));
      expect(step.state.shown!.ownedText, 'Playing ELDEN RING');
    });

    test("keepMine takes back Party's own text after a failed set", () {
      NowPlayingState s = _step(
        const NowPlayingState(),
        _obs(0, inFront: _elden),
      ).state;
      s = _step(s, _obs(30, inFront: _elden), succeeded: false).state;
      final NowPlayingStep step = _step(
        s,
        _obs(60, inFront: _elden, currentStatus: _status('Playing ELDEN RING')),
      );
      final NowPlayingSetAction set = step.action as NowPlayingSetAction;
      expect(set.savedPrevious, isNull);
      expect(step.state.shown, isNotNull);
    });
  });

  group('rule f: hand edits', () {
    test('a different status releases ownership and stops for this game', () {
      NowPlayingState s = _shownElden();
      s = _step(s, _obs(40, inFront: _elden, currentStatus: _owned(s))).state;
      final NowPlayingStep step = decideNowPlaying(
        s,
        _obs(50, inFront: _elden, currentStatus: _status('mine now')),
      );
      expect(step.action, isA<NowPlayingReleaseAction>());
      s = step.state;
      expect(s.shown, isNull);
      expect(s.savedPrevious, isNull);
      for (int t = 60; t <= 200; t += 10) {
        final NowPlayingStep next = decideNowPlaying(
          s,
          _obs(t, inFront: _elden),
        );
        expect(next.action, isA<NowPlayingNoAction>(), reason: 't=$t');
        s = next.state;
      }
      // Another game is shown again.
      s = _step(s, _obs(210, inFront: _hades)).state;
      expect(
        decideNowPlaying(s, _obs(240, inFront: _hades)).action,
        isA<NowPlayingSetAction>(),
      );
    });

    test('the released game started again after it closed is a new game', () {
      NowPlayingState s = _shownElden();
      s = _step(s, _obs(40, inFront: _elden, currentStatus: _owned(s))).state;
      s = decideNowPlaying(
        s,
        _obs(50, inFront: _elden, currentStatus: _status('mine now')),
      ).state;
      expect(s.releasedText, 'Playing ELDEN RING');
      // Alt-Tab away and back while it runs: still released.
      s = _step(s, _obs(60)).state;
      s = _step(s, _obs(100, inFront: _elden)).state;
      expect(s.releasedText, isNotNull);
      // It closes; an hour later it is launched again.
      s = _step(s, _obs(110, candidateRunning: false)).state;
      expect(s.releasedText, isNull);
      const NowPlayingInFront relaunched = (
        pid: 101,
        exePath: r'C:\Games\eldenring.exe',
        name: 'ELDEN RING',
      );
      s = _step(s, _obs(3700, inFront: relaunched)).state;
      expect(
        decideNowPlaying(s, _obs(3730, inFront: relaunched)).action,
        isA<NowPlayingSetAction>(),
      );
    });

    test('a hand edit just after startup adoption blocks that game', () {
      final NowPlayingAdoption adoption = (
        ownedText: 'Playing ELDEN RING',
        expiresAt: _at(9000),
        savedPrevious: null,
      );
      NowPlayingState s = decideNowPlaying(
        NowPlayingState.initial(adoption: adoption),
        _obs(0, currentStatus: _status('Playing ELDEN RING')),
      ).state;
      expect(s.shown, isNotNull);
      final NowPlayingStep released = decideNowPlaying(
        s,
        _obs(5, currentStatus: _status('typed by hand')),
      );
      expect(released.action, isA<NowPlayingReleaseAction>());
      s = released.state;
      for (int t = 10; t <= 120; t += 10) {
        final NowPlayingStep step = decideNowPlaying(
          s,
          _obs(
            t,
            inFront: _elden,
            mode: NowPlayingExistingStatusMode.showThenRestore,
            currentStatus: _status('typed by hand'),
          ),
        );
        expect(step.action, isA<NowPlayingNoAction>(), reason: 't=$t');
        s = step.state;
      }
    });

    test('a cleared status is a hand edit', () {
      NowPlayingState s = _shownElden();
      s = _step(s, _obs(40, inFront: _elden, currentStatus: _owned(s))).state;
      expect(
        decideNowPlaying(s, _obs(50, inFront: _elden)).action,
        isA<NowPlayingReleaseAction>(),
      );
    });

    test('the same text with an emoji is a hand edit', () {
      NowPlayingState s = _shownElden();
      s = _step(s, _obs(40, inFront: _elden, currentStatus: _owned(s))).state;
      expect(
        decideNowPlaying(
          s,
          _obs(
            50,
            inFront: _elden,
            currentStatus: _status('Playing ELDEN RING', emojiName: '🔥'),
          ),
        ).action,
        isA<NowPlayingReleaseAction>(),
      );
    });

    test('a stale echo just after the set is not a hand edit', () {
      final NowPlayingState s = _shownElden();
      expect(
        decideNowPlaying(
          s,
          _obs(35, inFront: _elden, currentStatus: _status('old')),
        ).action,
        isA<NowPlayingNoAction>(),
      );
    });

    test('a status that passed its own expiry is not a hand edit', () {
      NowPlayingState s = _shownElden();
      s = _step(s, _obs(40, inFront: _elden, currentStatus: _owned(s))).state;
      final int after = kNowPlayingStatusLifetime.inSeconds + 30;
      final NowPlayingStep step = decideNowPlaying(
        s,
        _obs(after, inFront: _elden),
      );
      expect(step.action, isA<NowPlayingSetAction>());
    });
  });

  group("the player's own status survives the sent expiry", () {
    final int expired = kNowPlayingStatusLifetime.inSeconds + 3600;
    final CustomStatusResponse mine = _status('streaming at 8');

    test('refused again and again: tried without its emoji, then given up, '
        'and the game in front is shown', () {
      final DateTime mineUntil = _at(expired * 2);
      NowPlayingState s = _shownElden(
        savedPrevious: _status(
          'raid',
          emojiId: '42',
          emojiName: 'gone',
          expiresAt: mineUntil,
        ),
      );
      final List<CustomStatusResponse> tried = <CustomStatusResponse>[];
      int t = expired;
      while (s.shown != null && t < expired + 1000) {
        final NowPlayingStep step = _step(
          s,
          _obs(t, inFront: _elden),
          refused: true,
        );
        if (step.action case NowPlayingRestoreAction(:final status)) {
          tried.add(status);
        }
        s = step.state;
        t += 10;
      }
      expect(tried.map((CustomStatusResponse e) => e.emojiId), <String?>[
        '42',
        '42',
        '42',
        null,
        null,
        null,
      ]);
      expect(tried.last.text, 'raid');
      expect(tried.last.emojiName, isNull);
      expect(tried.last.expiresAt, mineUntil);
      expect(s.shown, isNull);
      expect(s.savedPrevious, isNull);
      expect(
        decideNowPlaying(s, _obs(t + 30, inFront: _elden)).action,
        isA<NowPlayingSetAction>(),
      );
    });

    test('an outage never gives it up', () {
      NowPlayingState s = _shownElden(savedPrevious: mine);
      for (int i = 0; i < 50; i++) {
        final NowPlayingStep step = _step(
          s,
          _obs(expired + i * 30, inFront: _elden),
          succeeded: false,
        );
        expect((step.action as NowPlayingRestoreAction).status, same(mine));
        s = step.state;
      }
    });

    test('refused before the expiry: the game is cleared instead', () {
      NowPlayingState s = _shownElden(savedPrevious: mine);
      final CustomStatusResponse owned = _owned(s);
      NowPlayingObservation gone(int t) =>
          _obs(t, shownRunning: false, currentStatus: owned);
      s = _step(s, gone(40)).state;
      for (final int t in <int>[100, 130, 160]) {
        final NowPlayingStep step = _step(s, gone(t), refused: true);
        expect(step.action, isA<NowPlayingRestoreAction>());
        s = step.state;
      }
      final NowPlayingStep last = _step(s, gone(190));
      expect(last.action, isA<NowPlayingClearAction>());
      expect(last.state.shown, isNull);
    });

    test('game still in front: theirs is put back, then saved again', () {
      NowPlayingState s = _shownElden(savedPrevious: mine);
      s = _step(
        s,
        _obs(
          expired,
          inFront: _elden,
          mode: NowPlayingExistingStatusMode.showThenRestore,
        ),
      ).state;
      final NowPlayingStep again = _step(
        s,
        _obs(
          expired + 10,
          inFront: _elden,
          currentStatus: mine,
          mode: NowPlayingExistingStatusMode.showThenRestore,
        ),
      );
      expect((again.action as NowPlayingSetAction).savedPrevious, same(mine));
    });

    test('game gone: theirs is put back, and a failure is retried', () {
      NowPlayingState s = _shownElden(savedPrevious: mine);
      final NowPlayingStep first = _step(
        s,
        _obs(expired, shownRunning: false, candidateRunning: false),
        succeeded: false,
      );
      expect((first.action as NowPlayingRestoreAction).status, same(mine));
      s = first.state;
      s = _step(s, _obs(expired + 10, shownRunning: false)).state;
      expect(s.lastFailureAt, isNotNull, reason: 'still backing off');
      final NowPlayingStep retry = _step(
        s,
        _obs(expired + 30, shownRunning: false),
      );
      expect((retry.action as NowPlayingRestoreAction).status, same(mine));
      expect(retry.state.shown, isNull);
      expect(retry.state.savedPrevious, isNull);
    });

    test('a status typed meanwhile is left alone and the record dropped', () {
      final NowPlayingStep step = decideNowPlaying(
        _shownElden(savedPrevious: mine),
        _obs(expired, inFront: _elden, currentStatus: _status('At work')),
      );
      expect(step.action, isA<NowPlayingReleaseAction>());
      expect(step.state.shown, isNull);
      expect(step.state.savedPrevious, isNull);
    });

    test('a saved status that expired too is not put back', () {
      final NowPlayingStep step = decideNowPlaying(
        _shownElden(savedPrevious: _status('mine', expiresAt: _at(60))),
        _obs(expired, shownRunning: false, candidateRunning: false),
      );
      expect(step.action, isA<NowPlayingNoAction>());
      expect(step.state.shown, isNull);
      expect(step.state.savedPrevious, isNull);
    });

    test('put back after a restart, once the status is known', () {
      final NowPlayingState s = NowPlayingState.initial(
        adoption: (
          ownedText: 'Playing ELDEN RING',
          expiresAt: _at(9000),
          savedPrevious: mine,
        ),
      );
      expect(
        decideNowPlaying(s, _obs(expired, gatewayReady: false)).state.adoption,
        isNotNull,
      );
      final NowPlayingStep step = _step(s, _obs(expired));
      expect((step.action as NowPlayingRestoreAction).status, same(mine));
      expect(step.state.needsTicks, isFalse);
      // Cleared by hand before the expiry: left alone.
      expect(
        decideNowPlaying(s, _obs(100)).action,
        isA<NowPlayingReleaseAction>(),
      );
    });
  });

  group('rule b: turned off', () {
    test('restores a saved status that is still valid', () {
      final CustomStatusResponse mine = _status('afk', expiresAt: _at(9000));
      NowPlayingState s = _shownElden(savedPrevious: mine);
      s = _step(s, _obs(40, inFront: _elden, currentStatus: _owned(s))).state;
      final NowPlayingStep step = _step(
        s,
        _obs(50, enabled: false, currentStatus: _owned(s)),
      );
      expect((step.action as NowPlayingRestoreAction).status, same(mine));
      expect(step.state.shown, isNull);
      expect(step.state.savedPrevious, isNull);
    });

    test('clears when the saved status has expired', () {
      final CustomStatusResponse mine = _status('afk', expiresAt: _at(45));
      NowPlayingState s = _shownElden(savedPrevious: mine);
      s = _step(s, _obs(40, inFront: _elden, currentStatus: _owned(s))).state;
      expect(
        decideNowPlaying(
          s,
          _obs(50, enabled: false, currentStatus: _owned(s)),
        ).action,
        isA<NowPlayingClearAction>(),
      );
    });

    test('with nothing shown: no send, and the state resets', () {
      final NowPlayingState s = _step(
        const NowPlayingState(),
        _obs(0, inFront: _elden),
      ).state;
      final NowPlayingStep step = decideNowPlaying(s, _obs(10, enabled: false));
      expect(step.action, isA<NowPlayingNoAction>());
      expect(step.state.candidate, isNull);
    });
  });

  test('rule g: invisible never starts a set, but keeps one shown', () {
    NowPlayingState s = _step(
      const NowPlayingState(),
      _obs(0, inFront: _elden),
    ).state;
    expect(
      decideNowPlaying(s, _obs(30, inFront: _elden, invisible: true)).action,
      isA<NowPlayingNoAction>(),
    );
    s = _shownElden();
    final NowPlayingStep step = decideNowPlaying(
      s,
      _obs(40, inFront: _elden, invisible: true, currentStatus: _owned(s)),
    );
    expect(step.action, isA<NowPlayingNoAction>());
    expect(step.state.shown, isNotNull);
  });

  group('hiding the shown game', () {
    test('takes it down at once, with no refresh', () {
      final CustomStatusResponse mine = _status('afk', expiresAt: _at(99999));
      NowPlayingState s = _shownElden(savedPrevious: mine);
      s = _step(s, _obs(40, inFront: _elden, currentStatus: _owned(s))).state;
      const NowPlayingInFront hiddenElden = (
        pid: 100,
        exePath: r'C:\Games\eldenring.exe',
        name: null,
      );
      final NowPlayingStep step = _step(
        s,
        _obs(
          41,
          inFront: hiddenElden,
          shownHidden: true,
          currentStatus: _owned(s),
        ),
      );
      expect((step.action as NowPlayingRestoreAction).status, same(mine));
      s = step.state;
      expect(s.shown, isNull);
      expect(s.candidate, isNull);
      final int late = kNowPlayingStatusLifetime.inSeconds;
      for (final int t in <int>[50, 100, late]) {
        expect(
          decideNowPlaying(
            s,
            _obs(t, inFront: hiddenElden, currentStatus: mine),
          ).action,
          isA<NowPlayingNoAction>(),
          reason: 't=$t',
        );
      }
    });

    test('a candidate hidden while it is timed is dropped', () {
      final NowPlayingState s = _step(
        const NowPlayingState(),
        _obs(0, inFront: _elden),
      ).state;
      const NowPlayingInFront hiddenElden = (
        pid: 100,
        exePath: r'C:\Games\eldenring.exe',
        name: null,
      );
      final NowPlayingStep step = decideNowPlaying(
        s,
        _obs(30, inFront: hiddenElden),
      );
      expect(step.action, isA<NowPlayingNoAction>());
      expect(step.state.candidate, isNull);
    });
  });

  group('rule h: the shown game ends', () {
    test('clears 60 s after it stops running', () {
      NowPlayingState s = _shownElden();
      final CustomStatusResponse owned = _owned(s);
      s = _step(
        s,
        _obs(
          40,
          shownRunning: false,
          candidateRunning: false,
          currentStatus: owned,
        ),
      ).state;
      expect(s.goneSince, _at(40));
      expect(
        decideNowPlaying(
          s,
          _obs(99, shownRunning: false, currentStatus: owned),
        ).action,
        isA<NowPlayingNoAction>(),
      );
      expect(
        decideNowPlaying(
          s,
          _obs(100, shownRunning: false, currentStatus: owned),
        ).action,
        isA<NowPlayingClearAction>(),
      );
    });

    test('running again before the delay cancels it', () {
      NowPlayingState s = _shownElden();
      final CustomStatusResponse owned = _owned(s);
      s = _step(s, _obs(40, shownRunning: false, currentStatus: owned)).state;
      s = _step(s, _obs(99, currentStatus: owned)).state;
      expect(s.goneSince, isNull);
      expect(
        decideNowPlaying(s, _obs(200, currentStatus: owned)).action,
        isA<NowPlayingNoAction>(),
      );
    });

    test('the same game restarted in front cancels it and is tracked', () {
      NowPlayingState s = _shownElden();
      final CustomStatusResponse owned = _owned(s);
      s = _step(
        s,
        _obs(
          40,
          shownRunning: false,
          candidateRunning: false,
          currentStatus: owned,
        ),
      ).state;
      const NowPlayingInFront restarted = (
        pid: 101,
        exePath: r'C:\Games\eldenring.exe',
        name: 'ELDEN RING',
      );
      final NowPlayingStep step = decideNowPlaying(
        s,
        _obs(90, inFront: restarted, shownRunning: false, currentStatus: owned),
      );
      expect(step.action, isA<NowPlayingNoAction>());
      expect(step.state.goneSince, isNull);
      expect(step.state.shown!.pid, 101);
    });

    test('restores the saved status after the delay', () {
      final CustomStatusResponse mine = _status('🍕 lunch', emojiName: '🍕');
      NowPlayingState s = _shownElden(savedPrevious: mine);
      final CustomStatusResponse owned = _owned(s);
      s = _step(s, _obs(40, shownRunning: false, currentStatus: owned)).state;
      final NowPlayingStep step = decideNowPlaying(
        s,
        _obs(100, shownRunning: false, currentStatus: owned),
      );
      expect((step.action as NowPlayingRestoreAction).status, same(mine));
    });
  });

  test('rule i: another game while one is shown sets once, keeping the '
      'saved status', () {
    final CustomStatusResponse mine = _status('afk', expiresAt: _at(99999));
    NowPlayingState s = _shownElden(savedPrevious: mine);
    final CustomStatusResponse owned = _owned(s);
    s = _step(s, _obs(40, inFront: _hades, currentStatus: owned)).state;
    final NowPlayingStep step = _step(
      s,
      _obs(70, inFront: _hades, currentStatus: owned),
    );
    final NowPlayingSetAction set = step.action as NowPlayingSetAction;
    expect(set.text, 'Playing Hades');
    expect(set.savedPrevious, same(mine));
    expect(step.state.savedPrevious, same(mine));
    expect(step.state.shown!.ownedText, 'Playing Hades');
  });

  test('rule j: refresh when less than an hour is left', () {
    final NowPlayingState s = _shownElden();
    final CustomStatusResponse owned = _owned(s);
    final int justBefore =
        30 + (kNowPlayingStatusLifetime - kNowPlayingRefreshBefore).inSeconds;
    expect(
      decideNowPlaying(s, _obs(justBefore, currentStatus: owned)).action,
      isA<NowPlayingNoAction>(),
    );
    final NowPlayingStep step = decideNowPlaying(
      s,
      _obs(justBefore + 1, currentStatus: owned),
    );
    final NowPlayingSetAction set = step.action as NowPlayingSetAction;
    expect(set.text, owned.text);
    expect(set.expiresAt, _at(justBefore + 1).add(kNowPlayingStatusLifetime));
  });

  test('rule k: Alt-Tab to Party keeps the status while the game runs', () {
    NowPlayingState s = _shownElden();
    final CustomStatusResponse owned = _owned(s);
    for (int t = 40; t <= 300; t += 10) {
      final NowPlayingStep step = decideNowPlaying(
        s,
        _obs(t, currentStatus: owned),
      );
      expect(step.action, isA<NowPlayingNoAction>());
      s = step.state;
    }
    expect(s.goneSince, isNull);
  });

  group('rule l: startup adoption', () {
    final NowPlayingAdoption adoption = (
      ownedText: 'Playing ELDEN RING',
      expiresAt: _at(9000),
      savedPrevious: _status('mine', expiresAt: _at(99999)),
    );

    test('a matching status is adopted and cleared after 60 s', () {
      NowPlayingState s = NowPlayingState.initial(adoption: adoption);
      final CustomStatusResponse owned = _status('Playing ELDEN RING');
      expect(
        decideNowPlaying(s, _obs(0, statusKnown: false)).state.adoption,
        isNotNull,
      );
      final NowPlayingStep step = decideNowPlaying(
        s,
        _obs(0, currentStatus: owned),
      );
      expect(step.action, isA<NowPlayingNoAction>());
      s = step.state;
      expect(s.shown!.ownedText, 'Playing ELDEN RING');
      expect(s.shown!.pid, isNull);
      expect(s.goneSince, _t0);
      expect(s.savedPrevious, same(adoption.savedPrevious));
      expect(
        decideNowPlaying(s, _obs(60, currentStatus: owned)).action,
        isA<NowPlayingRestoreAction>(),
      );
    });

    test('the same game seen in front keeps it', () {
      NowPlayingState s = NowPlayingState.initial(adoption: adoption);
      final CustomStatusResponse owned = _status('Playing ELDEN RING');
      s = decideNowPlaying(s, _obs(0, currentStatus: owned)).state;
      s = decideNowPlaying(
        s,
        _obs(30, inFront: _elden, currentStatus: owned),
      ).state;
      expect(s.goneSince, isNull);
      expect(s.shown!.pid, _elden.pid);
      expect(
        decideNowPlaying(s, _obs(120, currentStatus: owned)).action,
        isA<NowPlayingNoAction>(),
      );
    });

    test('a different status releases and drops the record', () {
      final NowPlayingStep step = decideNowPlaying(
        NowPlayingState.initial(adoption: adoption),
        _obs(0, currentStatus: _status('typed by me')),
      );
      expect(step.action, isA<NowPlayingReleaseAction>());
      expect(step.state.adoption, isNull);
      expect(step.state.shown, isNull);
    });
  });

  group('rule m: failures', () {
    test('backoff of 30 s, then stop after 3 failures of one text', () {
      NowPlayingState s = _step(
        const NowPlayingState(),
        _obs(0, inFront: _elden),
      ).state;
      NowPlayingStep step = _step(
        s,
        _obs(30, inFront: _elden),
        succeeded: false,
      );
      expect(step.action, isA<NowPlayingSetAction>());
      s = step.state;
      expect(s.shown, isNull, reason: 'a failed set never takes ownership');
      expect(
        decideNowPlaying(s, _obs(40, inFront: _elden)).action,
        isA<NowPlayingNoAction>(),
      );
      step = _step(s, _obs(60, inFront: _elden), succeeded: false);
      expect(step.action, isA<NowPlayingSetAction>());
      s = step.state;
      step = _step(s, _obs(90, inFront: _elden), succeeded: false);
      expect(step.action, isA<NowPlayingSetAction>());
      s = step.state;
      expect(s.failuresForText, kNowPlayingMaxFailuresPerText);
      for (int t = 120; t <= 600; t += 10) {
        step = decideNowPlaying(s, _obs(t, inFront: _elden));
        expect(step.action, isA<NowPlayingNoAction>(), reason: 't=$t');
        s = step.state;
      }
      // Another game resets the count.
      s = _step(s, _obs(610, inFront: _hades)).state;
      expect(
        decideNowPlaying(s, _obs(640, inFront: _hades)).action,
        isA<NowPlayingSetAction>(),
      );
    });

    test('a failed clear is retried after the backoff', () {
      NowPlayingState s = _shownElden();
      final CustomStatusResponse owned = _owned(s);
      s = _step(s, _obs(40, shownRunning: false, currentStatus: owned)).state;
      NowPlayingStep step = _step(
        s,
        _obs(100, shownRunning: false, currentStatus: owned),
        succeeded: false,
      );
      expect(step.action, isA<NowPlayingClearAction>());
      s = step.state;
      expect(s.shown, isNotNull);
      expect(
        decideNowPlaying(
          s,
          _obs(120, shownRunning: false, currentStatus: owned),
        ).action,
        isA<NowPlayingNoAction>(),
      );
      step = decideNowPlaying(
        s,
        _obs(130, shownRunning: false, currentStatus: owned),
      );
      expect(step.action, isA<NowPlayingClearAction>());
    });
  });
}
