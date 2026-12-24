import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/party/team_picker/team_picker_lists.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_account_user_id.dart';
import 'support/team_picker_test_support.dart';

TeamPickerList _list(List<String> items, [int at = 1]) =>
    TeamPickerList(name: teamPickerListName(items), items: items, usedAtMs: at);

final DateTime _now = DateTime(2026);

void main() {
  test('a list is named after its first entries', () {
    expect(teamPickerListName(<String>['Ascent', 'Bind']), 'Ascent, Bind');
    expect(teamPickerListName(<String>['a', 'b', 'c', 'd']), 'a, b, c, …');
    expect(
      teamPickerListName(<String>['x' * 60, 'y']).length,
      kTeamPickerMaxNameCharacters,
    );
  });

  test('the same entries in another order or case move to the front', () {
    final List<TeamPickerList> out = pushList(<TeamPickerList>[
      _list(<String>['a', 'b']),
      _list(<String>['c', 'd']),
    ], _list(<String>['D', 'c'], 9));
    expect(out, <TeamPickerList>[
      const TeamPickerList(
        name: 'c, d',
        items: <String>['D', 'c'],
        usedAtMs: 9,
      ),
      _list(<String>['a', 'b']),
    ]);
  });

  test('keeps the newest $kTeamPickerMaxRecentLists', () {
    List<TeamPickerList> lists = const <TeamPickerList>[];
    for (int i = 0; i < 12; i++) {
      lists = pushList(lists, _list(<String>['a$i', 'b$i'], i));
    }
    expect(lists.map((TeamPickerList list) => list.usedAtMs), <int>[
      for (int i = 11; i > 3; i--) i,
    ]);
  });

  test('a stored value comes back as it was', () {
    final List<TeamPickerList> lists = <TeamPickerList>[
      _list(<String>['Ascent', 'Bind'], 5),
    ];
    expect(decodeTeamPickerLists(encodeTeamPickerLists(lists)), lists);
  });

  group('decoding', () {
    final Map<String, Object?> good = _list(<String>['a', 'b']).toJson();
    final Map<String, Object?> wrongShapes = <String, Object?>{
      'null': null,
      'a string': 'x',
      'a list': <Object?>[good],
      'no lists': <String, Object?>{},
      'lists not a list': <String, Object?>{'lists': good},
    };
    for (final MapEntry(key: String name, value: Object? json)
        in wrongShapes.entries) {
      test('$name reads as empty', () {
        expect(decodeTeamPickerLists(json), isEmpty);
      });
    }

    test('bad lists are dropped, the rest are kept', () {
      expect(
        decodeTeamPickerLists(<String, Object?>{
          'lists': <Object?>[
            null,
            7,
            <String, Object?>{'name': 'x', 'items': 'a', 'usedAtMs': 1},
            <String, Object?>{
              'name': 'x',
              'items': <Object?>['a', 'b'],
            },
            <String, Object?>{
              'items': <Object?>['a', 3],
              'usedAtMs': 1,
            },
            good,
            <String, Object?>{
              'items': <Object?>['B', 'a'],
              'usedAtMs': 2,
            },
          ],
        }),
        <TeamPickerList>[
          _list(<String>['a', 'b']),
        ],
      );
    });

    test('limits and cleaning apply to stored values too', () {
      final TeamPickerList list = decodeTeamPickerLists(<String, Object?>{
        'lists': <Object?>[
          <String, Object?>{
            'name': 'n' * 100,
            'items': <Object?>[
              'x\ny',
              'z' * 99,
              for (int i = 0; i < 80; i++) '$i',
            ],
            'usedAtMs': 1,
          },
        ],
      }).single;
      expect(list.items, hasLength(kTeamPickerMaxListItems));
      expect(list.items.first, 'x y');
      expect(list.items[1].length, kTeamPickerMaxItemCharacters);
      expect(list.name.length, kTeamPickerMaxNameCharacters);

      expect(
        decodeTeamPickerLists(<String, Object?>{
          'lists': <Object?>[
            for (int i = 0; i < 20; i++) _list(<String>['a$i', 'b']).toJson(),
          ],
        }),
        hasLength(kTeamPickerMaxRecentLists),
      );
    });
  });

  group('per account', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer(
        overrides: <Override>[
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        ],
      );
      addTearDown(container.dispose);
      container
        ..listen(teamPickerListsProvider, (_, _) {})
        ..switchAccount(kTestAccountUserId);
    });

    TeamPickerLists lists() => container.read(teamPickerListsProvider.notifier);
    List<TeamPickerList> state() => container.read(teamPickerListsProvider);
    Object? stored(String userId) => container
        .read(localSettingsStoreProvider)
        .readAccount(kTeamPickerListsKey, userId: userId);

    test("accounts do not see each other's lists", () {
      lists().use(<String>['a', 'b'], _now);
      container.switchAccount('bob');
      expect(state(), isEmpty);
      lists().use(<String>['c', 'd'], _now);
      container.switchAccount(kTestAccountUserId);
      expect(state().single.items, <String>['a', 'b']);
      expect(decodeTeamPickerLists(stored('bob')).single.items, <String>[
        'c',
        'd',
      ]);
    });

    test('remove and clear are stored', () {
      lists()
        ..use(<String>['a', 'b'], _now)
        ..use(<String>['c', 'd'], _now)
        ..remove(state().last);
      expect(
        decodeTeamPickerLists(stored(kTestAccountUserId)).single.items,
        <String>['c', 'd'],
      );
      lists().clear();
      expect(decodeTeamPickerLists(stored(kTestAccountUserId)), isEmpty);
    });

    test('signed out: empty, and writes do nothing', () {
      lists().use(<String>['a', 'b'], _now);
      container.signOut();
      expect(state(), isEmpty);
      lists().use(<String>['c', 'd'], _now);
      expect(state(), isEmpty);
      expect(
        decodeTeamPickerLists(stored(kTestAccountUserId)).single.items,
        <String>['a', 'b'],
      );
    });
  });
}
