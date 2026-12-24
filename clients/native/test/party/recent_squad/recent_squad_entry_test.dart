import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry.dart';

import 'support/recent_squad_fakes.dart';

Map<String, Object?> _json(List<Object?> people, {Object? v = 1}) =>
    <String, Object?>{'v': v, 'people': people};

void main() {
  group('decodeRecentSquad', () {
    final Map<String, Object?> good = entryOf('a').toJson();
    Map<String, Object?> bad(String field, Object? value) => <String, Object?>{
      ...entryOf('b').toJson(),
      field: value,
    };
    final Map<String, Object?> wrongShapes = <String, Object?>{
      'null': null,
      'a string': 'x',
      'a list': <Object?>[good],
      'an empty map': <String, Object?>{},
      'an unknown version': _json(<Object?>[good], v: 2),
      'no version': <String, Object?>{
        'people': <Object?>[good],
      },
      'people as a map': <String, Object?>{'v': 1, 'people': good},
    };
    for (final MapEntry<String, Object?> c in wrongShapes.entries) {
      test('${c.key} reads as empty', () {
        expect(decodeRecentSquad(c.value, nowMs: kStart), isEmpty);
      });
    }

    final Map<String, Object?> badEntries = <String, Object?>{
      'null': null,
      'a string': 'x',
      'missing user': bad('userId', null),
      'empty user': bad('userId', ''),
      'numeric user': bad('userId', 7),
      'long user': bad('userId', '1' * (kRecentSquadIdMax + 1)),
      'missing name': bad('name', null),
      'numeric name': bad('name', 7),
      'empty community': bad('guildId', ''),
      'numeric community': bad('guildId', 7),
      'long community': bad('guildId', '1' * (kRecentSquadIdMax + 1)),
      'missing channel': bad('channelId', null),
      'empty channel': bad('channelId', ''),
      'long channel': bad('channelId', '1' * (kRecentSquadIdMax + 1)),
      'missing time': bad('lastAtMs', null),
      'text time': bad('lastAtMs', '$kStart'),
      'fractional time': bad('lastAtMs', 1.5),
      'missing duration': bad('togetherMs', null),
      'negative duration': bad('togetherMs', -1),
      'expired at exactly 30 days': bad(
        'lastAtMs',
        kStart - kRecentSquadMaxAge.inMilliseconds,
      ),
      'more than a day in the future': bad('lastAtMs', kStart + kDay + 1),
      'a duplicate': <String, Object?>{
        ...entryOf('a', lastAtMs: kStart - 5, name: 'older').toJson(),
      },
    };
    for (final MapEntry<String, Object?> c in badEntries.entries) {
      test('drops ${c.key} and keeps the rest', () {
        final List<RecentSquadEntry> out = decodeRecentSquad(
          _json(<Object?>[c.value, good]),
          nowMs: kStart,
        );
        expect(out, <RecentSquadEntry>[entryOf('a')]);
      });
    }

    test('keeps an entry just inside each limit', () {
      final List<RecentSquadEntry> entries = <RecentSquadEntry>[
        entryOf('1' * kRecentSquadIdMax, lastAtMs: kStart + kDay),
        entryOf('b', lastAtMs: kStart - 30 * kDay + 1, togetherMs: 0),
      ];
      expect(
        decodeRecentSquad(encodeRecentSquad(entries), nowMs: kStart),
        entries,
      );
    });

    test('round-trips through JSON text', () {
      final List<RecentSquadEntry> entries = <RecentSquadEntry>[
        entryOf('a', name: 'Kestrel \u{1F985}'),
        entryOf('b', lastAtMs: kStart - 1, guildId: null, name: ''),
      ];
      expect(
        decodeRecentSquad(
          jsonDecode(jsonEncode(encodeRecentSquad(entries))),
          nowMs: kStart,
        ),
        entries,
      );
    });
  });

  group('normalizeRecentSquad', () {
    test('sorts by last time, then time together, then id', () {
      final List<RecentSquadEntry> out =
          normalizeRecentSquad(<RecentSquadEntry>[
            entryOf('z', lastAtMs: kStart - 2),
            entryOf('d'),
            entryOf('c'),
            entryOf('b', togetherMs: 11 * kMinute),
          ], nowMs: kStart);
      expect(idsOf(out), <String>['b', 'c', 'd', 'z']);
    });

    test('keeps the newest 100 people and drops excluded ones', () {
      final List<RecentSquadEntry> out = normalizeRecentSquad(
        <RecentSquadEntry>[
          for (int i = 0; i < 130; i++) entryOf('$i', lastAtMs: kStart - i),
        ],
        nowMs: kStart,
        excludedIds: <String>{'0', '5'},
      );
      expect(out, hasLength(kRecentSquadMaxPeople));
      expect(out.first.userId, '1');
      expect(out.last.userId, '101');
      expect(idsOf(out), isNot(contains('5')));
      expect(() => out.add(entryOf('x')), throwsUnsupportedError);
    });
  });

  group('cleanRecentSquadName', () {
    test('puts the name on one line', () {
      expect(cleanRecentSquadName('  Kes\ntrel\u0000\u0085x\t'), 'Kes trel x');
    });

    test('clips without splitting an emoji', () {
      final String head = 'a' * (kRecentSquadNameMax - 1);
      expect(cleanRecentSquadName('$head\u{1F985}'), head);
      final String fits = 'a' * (kRecentSquadNameMax - 2);
      expect(cleanRecentSquadName('$fits\u{1F985}bb'), '$fits\u{1F985}');
      expect(cleanRecentSquadName('b' * 200), 'b' * kRecentSquadNameMax);
    });
  });
}
