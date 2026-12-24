import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_game_reader.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';

import 'support/match_quiet_test_support.dart';

const String _elden = r'C:\Games\eldenring.exe';

/// An error whose text gives the game away, as Windows errors may.
class _PathError implements Exception {
  @override
  String toString() => 'cannot open $_elden';
}

WatchedGame _watched(int pid, String? path) =>
    WatchedGame(pid: pid, exePath: path, lastInFront: kQuietTestStart);

void main() {
  test('a full-screen game in front, identified once per pid', () {
    final FakeGameProbe fake = FakeGameProbe()..start(1, _elden);
    final MatchQuietGameReader reader = MatchQuietGameReader(fake.probe);
    final GameReading first = reader.read(const <WatchedGame>[])!;
    expect(first.inFront, (pid: 1, exePath: _elden));
    expect(first.running, isEmpty);
    final GameReading second = reader.read(<WatchedGame>[_watched(1, _elden)])!;
    expect(second.inFront, (pid: 1, exePath: _elden));
    expect(second.running, <int>{1});
    expect(fake.identityCalls, 1);
    expect(fake.foregroundCalls, 2);
  });

  test('nothing in front; a closed game is not running', () {
    final FakeGameProbe fake = FakeGameProbe()
      ..start(1, _elden)
      ..exit(1);
    final GameReading reading = MatchQuietGameReader(
      fake.probe,
    ).read(<WatchedGame>[_watched(1, _elden)])!;
    expect(reading.inFront, isNull);
    expect(reading.running, isEmpty);
  });

  test('browsers and players are no game, and are not asked again', () {
    final FakeGameProbe fake = FakeGameProbe()
      ..start(1, r'C:\Program Files\Google\Chrome.EXE');
    final MatchQuietGameReader reader = MatchQuietGameReader(fake.probe);
    for (int i = 0; i < 3; i++) {
      expect(reader.read(const <WatchedGame>[])!.inFront, isNull);
    }
    expect(fake.identityCalls, 1);
  });

  test('a process that refuses is asked once while it stays in front', () {
    final FakeGameProbe fake = FakeGameProbe()..startUnreadable(7);
    final MatchQuietGameReader reader = MatchQuietGameReader(fake.probe);
    for (int i = 0; i < 3; i++) {
      expect(reader.read(<WatchedGame>[_watched(7, null)])!.inFront, (
        pid: 7,
        exePath: null,
      ));
    }
    expect(fake.identityCalls, 1);
    fake.frontPid = null;
    reader.read(const <WatchedGame>[]);
    fake.frontPid = 7;
    reader.read(const <WatchedGame>[]);
    expect(fake.identityCalls, 2);
  });

  test('a pid that runs another exe now is asked again', () {
    final FakeGameProbe fake = FakeGameProbe()..start(1, r'C:\Hades.exe');
    final GameReading reading = MatchQuietGameReader(
      fake.probe,
    ).read(<WatchedGame>[_watched(1, _elden)])!;
    expect(reading.running, isEmpty);
    expect(reading.inFront, (pid: 1, exePath: r'C:\Hades.exe'));
  });

  test('a failing look gives null and is logged once, without the path', () {
    talker.cleanHistory();
    final FakeGameProbe fake = FakeGameProbe()..error = _PathError();
    final MatchQuietGameReader reader = MatchQuietGameReader(fake.probe);
    expect(reader.read(const <WatchedGame>[]), isNull);
    expect(reader.read(<WatchedGame>[_watched(1, _elden)]), isNull);
    final List<String> lines = <String>[
      for (final entry in talker.history) entry.generateTextMessage(),
    ];
    expect(lines.where((String l) => l.contains('[MatchQuiet]')), hasLength(1));
    expect(lines.join('\n'), isNot(contains('eldenring')));
  });

  test('state objects keep the path out of their text', () {
    expect('${_watched(1, _elden)}', isNot(contains('eldenring')));
  });
}
