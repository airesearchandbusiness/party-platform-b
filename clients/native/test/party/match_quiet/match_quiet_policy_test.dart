import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_game_reader.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_policy.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_provider.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';

import 'support/match_quiet_test_support.dart';

const MatchQuietChoice _game = MatchQuietChoice.untilGameEnds();
const MatchQuietChoice _hour = MatchQuietChoice.lasting(3600);

class _Account extends CurrentUserId {
  @override
  String? build() => 'me';
}

void main() {
  group('matchQuietChoices', () {
    test('game first where one can be seen, then the lengths', () {
      expect(
        matchQuietChoices(desktop: true, canDetectGame: true),
        const <MatchQuietChoice>[_game, _hour, MatchQuietChoice.lasting(10800)],
      );
    });

    test('only the lengths on a desktop that cannot see a game', () {
      expect(
        matchQuietChoices(desktop: true, canDetectGame: false),
        const <MatchQuietChoice>[_hour, MatchQuietChoice.lasting(10800)],
      );
    });

    test('nothing on a phone', () {
      for (final bool canDetect in <bool>[true, false]) {
        expect(
          matchQuietChoices(desktop: false, canDetectGame: canDetect),
          isEmpty,
        );
      }
    });
  });

  group('names', () {
    test('control characters go, spaces collapse', () {
      expect(cleanMatchQuietName('  a\u202Eb\n\tc  '), 'a b c');
    });

    test('cut at 64 units, never inside a surrogate pair', () {
      final String cut = cleanMatchQuietName('${'a' * 63}\u{1F600}b');
      expect(cut, 'a' * 63);
      expect(cleanMatchQuietName('b' * 80), hasLength(64));
    });
  });

  group('matchQuietFor', () {
    MatchQuiet? find(
      MatchQuietState state, {
      String channelId = 'c1',
      String? guildId = 'g1',
      String? parent,
      Duration after = Duration.zero,
    }) => matchQuietFor(
      state,
      channelId: channelId,
      guildId: guildId,
      parentChannelId: parent,
      now: kQuietTestStart.add(after),
    );

    test('the channel itself, and no other', () {
      final MatchQuietState state = stateOf(<MatchQuiet>[quietOf(kGeneral)]);
      expect(find(state)?.target, kGeneral);
      expect(find(state, channelId: 'c2'), isNull);
    });

    test('a thread through its channel', () {
      final MatchQuietState state = stateOf(<MatchQuiet>[quietOf(kGeneral)]);
      expect(find(state, channelId: 't1', parent: 'c1')?.target, kGeneral);
      expect(find(state, channelId: 't1'), isNull);
    });

    test('any channel of a quiet server', () {
      final MatchQuietState state = stateOf(<MatchQuiet>[quietOf(kGuild)]);
      expect(find(state, channelId: 'c9')?.target, kGuild);
      expect(find(state, channelId: 'c9', guildId: 'g2'), isNull);
    });

    test('without a server id no server quiet applies', () {
      final MatchQuietState state = stateOf(<MatchQuiet>[quietOf(kGuild)]);
      expect(find(state, guildId: null), isNull);
    });

    test('the channel wins over the server; when over, the server counts', () {
      final MatchQuietState state = stateOf(<MatchQuiet>[
        quietOf(kGuild),
        quietOf(kGeneral, game: false),
      ]);
      expect(find(state)?.target, kGeneral);
      expect(find(state, after: const Duration(hours: 1))?.target, kGuild);
    });

    test('over at its end, or with the clock set back over a minute', () {
      final MatchQuietState state = stateOf(<MatchQuiet>[
        quietOf(kGeneral, game: false),
      ]);
      expect(find(state, after: const Duration(minutes: 59)), isNotNull);
      expect(find(state, after: const Duration(hours: 1)), isNull);
      expect(find(state, after: const Duration(seconds: -60)), isNotNull);
      expect(find(state, after: const Duration(seconds: -61)), isNull);
    });
  });

  test('matchQuietHolds: every kind, urgency, mention and switch', () {
    for (final MatchQuietKind kind in MatchQuietKind.values) {
      for (final PartyUrgency urgency in PartyUrgency.values) {
        for (final bool mentionsMe in <bool>[true, false]) {
          for (final bool let in <bool>[true, false]) {
            final bool expected = switch (urgency) {
              PartyUrgency.ambient || PartyUrgency.ring => false,
              PartyUrgency.direct || PartyUrgency.team || PartyUrgency.normal =>
                kind == MatchQuietKind.dm || !mentionsMe || !let,
            };
            expect(
              matchQuietHolds(
                kind: kind,
                urgency: urgency,
                mentionsMe: mentionsMe,
                letMentionsThrough: let,
              ),
              expected,
              reason: '$kind $urgency mentions: $mentionsMe let: $let',
            );
          }
        }
      }
    }
  });

  group('matchQuietProvider', () {
    ProviderContainer start({bool probe = true}) {
      final ProviderContainer c = ProviderContainer(
        overrides: [
          currentUserIdProvider.overrideWith(_Account.new),
          matchQuietClockProvider.overrideWithValue(() => kQuietTestStart),
          matchQuietProbeProvider.overrideWithValue(
            probe ? FakeGameProbe().probe : null,
          ),
        ],
      );
      addTearDown(c.dispose);
      return c;
    }

    test('starts, replaces with the counts kept, and stops', () {
      final ProviderContainer c = start();
      final MatchQuietNotifier n = c.read(matchQuietProvider.notifier);
      expect(n.quiet(kGeneral, _game), MatchQuietResult.started);
      MatchQuiet q() => c.read(matchQuietProvider).quiets[kGeneral.key]!;
      expect(q().endsAt, kQuietTestStart.add(const Duration(hours: 6)));
      n.recordHeld(kGeneral.key, isMention: true, path: '/a');
      expect(n.quiet(kGeneral, _hour), MatchQuietResult.replaced);
      expect(q().endsAt, kQuietTestStart.add(const Duration(hours: 1)));
      expect(q().waitsForGameEnd, isFalse);
      expect(
        q().held,
        const MatchQuietHeld(messages: 1, mentions: 1, firstPath: '/a'),
      );
      n.stop(kGeneral.key);
      expect(c.read(matchQuietProvider), MatchQuietState.empty);
    });

    test('at most 25, but one that is quiet can still be changed', () {
      final ProviderContainer c = start();
      final MatchQuietNotifier n = c.read(matchQuietProvider.notifier);
      MatchQuietTarget dm(int i) =>
          MatchQuietTarget(kind: MatchQuietKind.dm, id: '$i', name: '$i');
      for (int i = 0; i < kMatchQuietMaxTargets; i++) {
        expect(n.quiet(dm(i), _hour), MatchQuietResult.started);
      }
      expect(n.quiet(dm(99), _hour), MatchQuietResult.full);
      expect(n.quiet(dm(0), _game), MatchQuietResult.replaced);
      n.stopAll();
      expect(c.read(matchQuietProvider).isEmpty, isTrue);
    });

    test('until I stop playing needs a way to see the game', () {
      final ProviderContainer c = start(probe: false);
      final MatchQuietNotifier n = c.read(matchQuietProvider.notifier);
      expect(n.quiet(kGeneral, _game), MatchQuietResult.unavailable);
      expect(c.read(matchQuietProvider).isEmpty, isTrue);
      expect(n.quiet(kGeneral, _hour), MatchQuietResult.started);
      expect(c.read(matchQuietChoicesProvider), isNot(contains(_game)));
    });

    test('does nothing on a phone', () {
      useQuietTestPhone();
      final ProviderContainer c = start();
      final MatchQuietNotifier n = c.read(matchQuietProvider.notifier);
      expect(n.quiet(kGeneral, _hour), MatchQuietResult.unavailable);
      expect(c.read(matchQuietProvider).isEmpty, isTrue);
      expect(c.read(matchQuietChoicesProvider), isEmpty);
    });

    test('an account switch clears everything', () {
      final ProviderContainer c = start();
      c.read(matchQuietProvider.notifier).quiet(kGeneral, _hour);
      c.read(currentUserIdProvider.notifier).set('someone-else');
      expect(c.read(matchQuietProvider), MatchQuietState.empty);
    });
  });
}
