import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/play_times/play_time_token.dart';

const int _now = 1784000000;

List<int> _future(String content) => futurePlayTimes(content, nowUnix: _now);

void main() {
  test('what is inserted is found again', () {
    expect(_future('raid ${playTimeToken(_now + 60)}'), <int>[_now + 60]);
    expect(_future(playTimeInlineToken(_now + 60)), <int>[_now + 60]);
  });

  test('every style, and none', () {
    for (final String style in <String>[
      '', ':t', ':T', ':d', ':D', ':f', ':F', ':s', ':S', ':R', //
    ]) {
      expect(_future('<t:${_now + 60}$style>'), <int>[
        _now + 60,
      ], reason: style);
    }
  });

  test('not a time', () {
    for (final String text in <String>[
      '',
      '<t:0>',
      '<t:-5:R>',
      '<t:+${_now + 60}>',
      '<t:${_now + 60}:x>',
      '<t:${_now + 60}:R:R>',
      '<t:${_now + 60}',
      '<t:99999999999999999999999999:F>',
      '<t:8640000000001:F>',
      '`<t:${_now + 60}:F>`',
      '```\n<t:${_now + 60}:F>\n```',
      '||<t:${_now + 60}:F>||',
      '\\<t:${_now + 60}:F>',
    ]) {
      expect(_future(text), isEmpty, reason: text);
    }
  });

  test('only times ahead, up to a year', () {
    expect(_future('<t:$_now> <t:${_now - 1}>'), isEmpty);
    expect(_future('<t:${_now + kPlayTimeHorizonSeconds}>'), hasLength(1));
    expect(_future('<t:${_now + kPlayTimeHorizonSeconds + 1}>'), isEmpty);
  });

  test('keeps the order, drops duplicates and stops at five', () {
    final String text = <int>[
      7,
      3,
      7,
      9,
      1,
      2,
      4,
    ].map((int n) => '<t:${_now + n}:R>').join(' ');
    expect(_future(text), <int>[
      for (final int n in <int>[7, 3, 9, 1, 2]) _now + n,
    ]);
  });
}
