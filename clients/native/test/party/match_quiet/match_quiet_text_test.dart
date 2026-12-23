import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_text.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../helpers/test_l10n.dart';
import 'support/match_quiet_test_support.dart';

const MatchQuietClockStyle _clock = (locale: 'en', use12Hour: false);

EndedMatchQuiet _ended(
  MatchQuietTarget target,
  MatchQuietEndReason reason, {
  int messages = 0,
  int mentions = 0,
  String? path,
}) => EndedMatchQuiet(
  quietOf(
    target,
    held: MatchQuietHeld(
      messages: messages,
      mentions: mentions,
      firstPath: path,
    ),
  ),
  reason,
);

String? _text(List<EndedMatchQuiet> ended, {bool hideNames = false}) {
  final MatchQuietEndNotice? notice = matchQuietEndNotice(ended);
  return notice == null
      ? null
      : matchQuietEndText(testL10n, notice, hideNames: hideNames);
}

void main() {
  setUpAll(() => initializeDateFormatting('en'));

  group('matchQuietEndNotice', () {
    test('nothing held and an expected end says nothing', () {
      expect(
        matchQuietEndNotice(<EndedMatchQuiet>[
          _ended(kGeneral, MatchQuietEndReason.gameEnded),
          _ended(kBob, MatchQuietEndReason.timeUp),
        ]),
        isNull,
      );
    });

    test('an unexpected end always speaks', () {
      for (final MatchQuietEndReason reason in <MatchQuietEndReason>[
        MatchQuietEndReason.noGameSeen,
        MatchQuietEndReason.safetyMax,
      ]) {
        expect(
          matchQuietEndNotice(<EndedMatchQuiet>[_ended(kGeneral, reason)]),
          isNotNull,
        );
      }
    });

    test('one place opens its first message, several open none', () {
      final EndedMatchQuiet a = _ended(
        kGeneral,
        MatchQuietEndReason.gameEnded,
        messages: 1,
        path: '/a',
      );
      final EndedMatchQuiet b = _ended(
        kBob,
        MatchQuietEndReason.gameEnded,
        messages: 1,
        path: '/b',
      );
      expect(matchQuietEndNotice(<EndedMatchQuiet>[a])!.firstPath, '/a');
      expect(matchQuietEndNotice(<EndedMatchQuiet>[a, b])!.firstPath, isNull);
    });
  });

  group('matchQuietEndText', () {
    const MatchQuietEndReason closed = MatchQuietEndReason.gameEnded;

    test('one place, singular and plural', () {
      expect(
        _text(<EndedMatchQuiet>[
          _ended(kGeneral, closed, messages: 14, mentions: 1),
        ]),
        'While #general was quiet: 14 messages, 1 mention',
      );
      expect(
        _text(<EndedMatchQuiet>[_ended(kBob, closed, messages: 1)]),
        'While Bob was quiet: 1 message',
      );
    });

    test('several places: two names, then others, with totals', () {
      expect(
        _text(<EndedMatchQuiet>[
          _ended(kGeneral, closed, messages: 2),
          _ended(kBob, closed, messages: 3),
        ]),
        'While #general and Bob were quiet: 5 messages',
      );
      expect(
        _text(<EndedMatchQuiet>[
          _ended(kGeneral, closed, messages: 2, mentions: 2),
          _ended(kBob, closed, messages: 3),
          _ended(kSquad, closed, messages: 1),
          _ended(kGuild, closed, messages: 1),
        ]),
        'While #general, Bob and 2 others were quiet: 7 messages, 2 mentions',
      );
    });

    test('no game seen, and the limit', () {
      expect(
        _text(<EndedMatchQuiet>[
          _ended(kGeneral, MatchQuietEndReason.noGameSeen),
        ]),
        'No full-screen game was seen, so #general alerts again.',
      );
      expect(
        _text(<EndedMatchQuiet>[
          _ended(kGeneral, MatchQuietEndReason.safetyMax, messages: 2),
        ]),
        '#general was quiet for 6 hours, so it alerts again. '
        'Arrived meanwhile: 2 messages',
      );
    });

    test('no names while they are hidden', () {
      expect(
        _text(<EndedMatchQuiet>[
          _ended(kGeneral, closed, messages: 1),
        ], hideNames: true),
        'While one chat was quiet: 1 message',
      );
      expect(
        _text(<EndedMatchQuiet>[
          _ended(kGeneral, MatchQuietEndReason.safetyMax),
          _ended(kBob, MatchQuietEndReason.safetyMax),
        ], hideNames: true),
        '2 chats were quiet for 6 hours, so they alert again.',
      );
    });
  });

  group('names', () {
    test('a name of nothing but control characters gets a generic word', () {
      final MatchQuietTarget target = MatchQuietTarget.named(
        kind: MatchQuietKind.channel,
        id: 'c',
        guildId: 'g',
        name: '\u202E\n',
      );
      expect(matchQuietName(testL10n, target), 'an unnamed chat');
    });

    test('the bar shortens a long name and keeps the state', () {
      final MatchQuietTarget target = MatchQuietTarget.named(
        kind: MatchQuietKind.channel,
        id: 'c',
        guildId: 'g',
        name: 'x' * 60,
      );
      final String text = matchQuietBarText(
        testL10n,
        count: 1,
        target: target,
        timing: quietOf(target).timing,
        hideNames: false,
        clock: _clock,
        maxName: kMatchQuietShortName,
      );
      expect(text, '#${'x' * 23}… is quiet until you stop playing');
    });
  });

  test('reason lines', () {
    String reason(MatchQuiet quiet, {Duration after = Duration.zero}) =>
        matchQuietReason(
          testL10n,
          quiet.timing,
          _clock,
          now: kQuietTestStart.add(after),
        );
    expect(reason(quietOf(kGeneral)), 'Waiting for your game (until 20:30)');
    expect(
      reason(quietOf(kGeneral, gameSeen: true)),
      'Until you stop playing (at most until 02:00)',
    );
    expect(
      reason(quietOf(kGeneral), after: const Duration(minutes: 31)),
      'Until you stop playing (at most until 02:00)',
    );
    expect(reason(quietOf(kGeneral, game: false)), 'Until 21:00');
  });

  test('the line after a choice follows the setting and the kind', () {
    String started(
      MatchQuietTarget target, {
      bool game = true,
      bool let = true,
      bool hide = false,
    }) => matchQuietStartedText(
      testL10n,
      quietOf(target, game: game),
      hideNames: hide,
      letMentionsThrough: let,
      clock: _clock,
    );
    expect(
      started(kGeneral),
      '#general is quiet until you stop playing. '
      'Mentions of you still come through.',
    );
    expect(
      started(kGeneral, let: false),
      '#general is quiet until you stop playing.',
    );
    expect(started(kBob, game: false), 'Bob is quiet until 21:00.');
    expect(started(kBob, hide: true), 'Quiet until you stop playing.');
    expect(started(kBob, game: false, hide: true), 'Quiet until 21:00.');
  });

  test('bar: a count for several, or while names are hidden', () {
    String bar(int count, {bool hide = false}) => matchQuietBarText(
      testL10n,
      count: count,
      target: count == 1 ? kGeneral : null,
      timing: count == 1 ? quietOf(kGeneral).timing : null,
      hideNames: hide,
      clock: _clock,
    );
    expect(bar(1), '#general is quiet until you stop playing');
    expect(bar(1, hide: true), '1 quiet on this device');
    expect(bar(3), '3 quiet on this device');
  });
}
