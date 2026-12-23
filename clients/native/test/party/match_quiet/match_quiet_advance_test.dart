import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_advance.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';

import 'support/match_quiet_test_support.dart';

const String _elden = r'C:\Games\eldenring.exe';
const String _hades = r'C:\Games\Hades.exe';

GameReading _front(int pid, String? path, {Set<int> running = const <int>{}}) =>
    (inFront: (pid: pid, exePath: path), running: running);
GameReading _none({Set<int> running = const <int>{}}) =>
    (inFront: null, running: running);

/// Steps one state along a time line and keeps what ended.
class _Run {
  _Run(List<MatchQuiet> quiets) : state = stateOf(quiets);

  MatchQuietState state;
  DateTime now = kQuietTestStart;
  final List<EndedMatchQuiet> ended = <EndedMatchQuiet>[];

  void step(Duration by, GameReading? reading) {
    now = now.add(by);
    final step = advanceMatchQuiet(state, reading, now);
    state = step.state;
    ended.addAll(step.ended);
  }

  void add(MatchQuietTarget target) =>
      state = state.withQuiets(<String, MatchQuiet>{
        ...state.quiets,
        target.key: quietOf(target, startedAt: now),
      });

  List<(String, MatchQuietEndReason)> get reasons =>
      <(String, MatchQuietEndReason)>[
        for (final EndedMatchQuiet e in ended) (e.quiet.target.key, e.reason),
      ];
}

const Duration _tick = Duration(seconds: 10);

void main() {
  test('a time that ran out ends as timeUp', () {
    final _Run run = _Run(<MatchQuiet>[quietOf(kGeneral, game: false)])
      ..step(const Duration(minutes: 59), null);
    expect(run.ended, isEmpty);
    run.step(const Duration(minutes: 1), null);
    expect(run.reasons, <Object>[('c:c1', MatchQuietEndReason.timeUp)]);
    expect(run.state.isEmpty, isTrue);
  });

  test('six hours end it even while the game runs or cannot be read', () {
    for (final GameReading? reading in <GameReading?>[
      null,
      _front(1, _elden, running: <int>{1}),
    ]) {
      final _Run run = _Run(<MatchQuiet>[quietOf(kGeneral, gameSeen: true)])
        ..step(const Duration(hours: 6), reading);
      expect(run.reasons, <Object>[('c:c1', MatchQuietEndReason.safetyMax)]);
    }
  });

  test('a clock set back ends it, without claiming six hours', () {
    final _Run run = _Run(<MatchQuiet>[quietOf(kGeneral)])
      ..step(const Duration(minutes: -2), null);
    expect(run.reasons, <Object>[('c:c1', MatchQuietEndReason.timeUp)]);
  });

  test('games are forgotten once no quiet waits for one', () {
    final _Run run = _Run(<MatchQuiet>[
      quietOf(kGeneral),
      quietOf(kBob, game: false),
    ])..step(_tick, _front(1, _elden));
    expect(run.state.games, hasLength(1));
    run
      ..state = run.state.withQuiets(<String, MatchQuiet>{
        kBob.key: run.state.quiets[kBob.key]!,
      })
      ..step(_tick, null);
    expect(run.state.games, isEmpty);
    expect(run.state.goneSince, isNull);
    expect(run.state.quiets.keys, <String>[kBob.key]);
  });

  test('a failed look changes nothing', () {
    final _Run run = _Run(<MatchQuiet>[quietOf(kGeneral)])
      ..step(_tick, _front(1, _elden));
    final MatchQuietState before = run.state;
    run.step(const Duration(hours: 1), null);
    expect(run.state, before);
    expect(run.ended, isEmpty);
  });

  test('ends 90 seconds after the game closed, not before', () {
    final _Run run = _Run(<MatchQuiet>[quietOf(kGeneral)])
      ..step(_tick, _front(1, _elden));
    expect(run.state.quiets[kGeneral.key]!.gameSeen, isTrue);
    run.step(_tick, _none());
    for (int i = 0; i < 8; i++) {
      run.step(_tick, _none());
    }
    expect(run.ended, isEmpty);
    run.step(_tick, _none());
    expect(run.reasons, <Object>[('c:c1', MatchQuietEndReason.gameEnded)]);
  });

  test('an alt-tab of 20 minutes keeps it while the game runs', () {
    final _Run run = _Run(<MatchQuiet>[quietOf(kGeneral)])
      ..step(_tick, _front(1, _elden));
    for (int i = 0; i < 120; i++) {
      run.step(_tick, _none(running: <int>{1}));
    }
    expect(run.ended, isEmpty);
    expect(run.state.goneSince, isNull);
  });

  test('a restart within 90 seconds keeps it', () {
    final _Run run = _Run(<MatchQuiet>[quietOf(kGeneral)])
      ..step(_tick, _front(1, _elden))
      ..step(_tick, _none())
      ..step(const Duration(seconds: 80), _front(2, _elden));
    expect(run.state.goneSince, isNull);
    for (int i = 0; i < 30; i++) {
      run.step(_tick, _none(running: <int>{2}));
    }
    expect(run.ended, isEmpty);
  });

  test('a launcher that hands over to the game keeps it', () {
    final _Run run = _Run(<MatchQuiet>[quietOf(kGeneral)])
      ..step(_tick, _front(1, r'C:\Games\launcher.exe'))
      ..step(_tick, _front(2, _elden, running: <int>{1}))
      ..step(_tick, _front(2, _elden, running: <int>{2}))
      ..step(const Duration(minutes: 5), _none(running: <int>{2}));
    expect(run.state.games.map((WatchedGame g) => g.pid), <int>[2]);
    expect(run.ended, isEmpty);
  });

  test('a second game keeps it until both closed', () {
    final _Run run = _Run(<MatchQuiet>[quietOf(kGeneral)])
      ..step(_tick, _front(1, _elden))
      ..step(_tick, _front(2, _hades, running: <int>{1}))
      ..step(_tick, _none(running: <int>{2}))
      ..step(const Duration(minutes: 3), _none(running: <int>{2}));
    expect(run.ended, isEmpty);
    run
      ..step(_tick, _none())
      ..step(kMatchQuietGoneDelay, _none());
    expect(run.reasons, <Object>[('c:c1', MatchQuietEndReason.gameEnded)]);
  });

  test('an unidentified app counts until 5 minutes after it was in front', () {
    final _Run run = _Run(<MatchQuiet>[quietOf(kGeneral)])
      ..step(_tick, _front(1, null))
      ..step(const Duration(minutes: 5), _none());
    expect(run.state.games, hasLength(1));
    run.step(const Duration(seconds: 1), _none());
    expect(run.state.games, isEmpty);
    expect(run.ended, isEmpty);
    run.step(kMatchQuietGoneDelay, _none());
    expect(run.reasons, <Object>[('c:c1', MatchQuietEndReason.gameEnded)]);
  });

  test('a quiet added between two games waits for the next one', () {
    final _Run run = _Run(<MatchQuiet>[quietOf(kGeneral)])
      ..step(_tick, _front(1, _elden))
      ..step(_tick, _none())
      ..step(_tick, _none())
      ..add(kBob)
      ..step(kMatchQuietGoneDelay, _none());
    expect(run.reasons, <Object>[('c:c1', MatchQuietEndReason.gameEnded)]);
    expect(run.state.quiets.keys, <String>[kBob.key]);
    expect(run.state.goneSince, isNull);
    run
      ..step(_tick, _front(2, _hades))
      ..step(_tick, _none())
      ..step(kMatchQuietGoneDelay, _none());
    expect(run.reasons.last, ('c:d1', MatchQuietEndReason.gameEnded));
  });

  test('a reused pid with another path replaces the old game', () {
    final _Run run = _Run(<MatchQuiet>[quietOf(kGeneral)])
      ..step(_tick, _front(1, _elden))
      ..step(_tick, _front(1, _hades));
    expect(run.state.games.single.exePath, _hades);
  });

  test('a running game keeps its path when it cannot be read once', () {
    final _Run run = _Run(<MatchQuiet>[quietOf(kGeneral)])
      ..step(_tick, _front(1, _elden))
      ..step(_tick, _front(1, null, running: <int>{1}));
    expect(run.state.games.single.exePath, _elden);
  });

  test('at most four games; the one longest out of front goes', () {
    final _Run run = _Run(<MatchQuiet>[quietOf(kGeneral)]);
    for (int pid = 1; pid <= 5; pid++) {
      run.step(
        _tick,
        _front(
          pid,
          'C:\\$pid.exe',
          running: <int>{for (int p = 1; p < pid; p++) p},
        ),
      );
    }
    expect(run.state.games.map((WatchedGame g) => g.pid), <int>[2, 3, 4, 5]);
  });

  test('gives up after 30 minutes without a game', () {
    final _Run run = _Run(<MatchQuiet>[
      quietOf(kGeneral),
      quietOf(kBob, game: false),
    ])..step(const Duration(minutes: 29, seconds: 59), _none());
    expect(run.ended, isEmpty);
    run.step(const Duration(seconds: 1), _none());
    expect(run.reasons, <Object>[('c:c1', MatchQuietEndReason.noGameSeen)]);
    expect(run.state.quiets.keys, <String>[kBob.key]);
  });

  group('matchQuietNextWake', () {
    DateTime at(Duration d) => kQuietTestStart.add(d);

    test('none when nothing is quiet', () {
      expect(matchQuietNextWake(MatchQuietState.empty, at(_tick)), isNull);
    });

    test('10 seconds while waiting for a game, or the nearest end', () {
      final MatchQuietState state = stateOf(<MatchQuiet>[
        quietOf(kGeneral),
        quietOf(kBob, game: false),
      ]);
      expect(matchQuietNextWake(state, kQuietTestStart), at(_tick));
      expect(
        matchQuietNextWake(state, at(const Duration(minutes: 59, seconds: 55))),
        at(const Duration(hours: 1)),
      );
    });

    test('a timed quiet: its end, at most 5 minutes away', () {
      final MatchQuietState state = stateOf(<MatchQuiet>[
        quietOf(kBob, game: false),
      ]);
      expect(
        matchQuietNextWake(state, kQuietTestStart),
        at(const Duration(minutes: 5)),
      );
      expect(
        matchQuietNextWake(state, at(const Duration(minutes: 58))),
        at(const Duration(hours: 1)),
      );
    });
  });
}
