import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_account_user_id.dart';
import 'support/squad_alert_fakes.dart';

SquadWatchedPerson _person(int i) =>
    SquadWatchedPerson(userId: 'u$i', name: 'Name $i');
SquadWatchedChannel _channel(int i) => SquadWatchedChannel(
  guildId: 'g',
  channelId: 'c$i',
  name: 'room $i',
  guildName: 'Guild',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('decode', () {
    test('reads back what it wrote', () {
      const SquadWatchList list = SquadWatchList(
        people: <SquadWatchedPerson>[kAdaPerson, kSamPerson],
        channels: <SquadWatchedChannel>[kSquadChannel],
      );
      final SquadWatchList read = SquadWatchList.fromJson(list.toJson());
      expect(read, list);
      expect(read.hashCode, list.hashCode);
    });

    test('a wrong shape is empty', () {
      for (final Object? json in <Object?>[
        null,
        3,
        'x',
        <Object?>[],
        <String, Object?>{'people': 'x', 'channels': 4},
      ]) {
        expect(SquadWatchList.fromJson(json), SquadWatchList.empty);
      }
    });

    test('malformed and repeated entries go, the rest stays', () {
      final SquadWatchList list = SquadWatchList.fromJson(<String, Object?>{
        'people': <Object?>[
          7,
          const <String, Object?>{'name': 'no id'},
          const <String, Object?>{'userId': ''},
          const <String, Object?>{'userId': kAda, 'name': 5},
          const <String, Object?>{'userId': kAda, 'name': 'again'},
          kSamPerson.toJson(),
        ],
        'channels': <Object?>[
          const <String, Object?>{'channelId': 'c'},
          const <String, Object?>{'guildId': 'g'},
          kSquadChannel.toJson(),
        ],
      });
      expect(list.people, <SquadWatchedPerson>[
        const SquadWatchedPerson(userId: kAda, name: ''),
        kSamPerson,
      ]);
      expect(list.channels, <SquadWatchedChannel>[kSquadChannel]);
    });

    test('entries past the limits go', () {
      final SquadWatchList list = SquadWatchList.fromJson(<String, Object?>{
        'people': <Object?>[for (int i = 0; i < 40; i++) _person(i).toJson()],
        'channels': <Object?>[
          for (int i = 0; i < 40; i++) _channel(i).toJson(),
        ],
      });
      expect(list.people, hasLength(kSquadWatchPeopleMax));
      expect(list.people.first.userId, 'u0');
      expect(list.channels, hasLength(kSquadWatchChannelsMax));
    });

    test('long names are cut by code point', () {
      final SquadWatchedPerson person = SquadWatchedPerson.fromJson(
        <String, Object?>{'userId': 'a', 'name': '\u{1F600}' * 150},
      )!;
      expect(person.name, '\u{1F600}' * 100);
    });
  });

  group('edit', () {
    SquadWatchRejection? rejected(SquadWatchList list, SquadWatchEdit edit) {
      final SquadWatchEditResult result = editSquadWatchList(
        list,
        edit,
        selfUserId: kSelf,
      );
      expect(result.list == null, result.rejection != null);
      return result.rejection;
    }

    test('rejections', () {
      final SquadWatchList full = SquadWatchList(
        people: <SquadWatchedPerson>[
          for (int i = 0; i < kSquadWatchPeopleMax; i++) _person(i),
        ],
        channels: <SquadWatchedChannel>[
          for (int i = 0; i < kSquadWatchChannelsMax; i++) _channel(i),
        ],
      );
      expect(
        rejected(full, const SquadWatchAddPerson(kAdaPerson)),
        SquadWatchRejection.peopleFull,
      );
      expect(
        rejected(full, const SquadWatchAddChannel(kSquadChannel)),
        SquadWatchRejection.channelsFull,
      );
      expect(
        rejected(full, SquadWatchAddPerson(_person(3))),
        SquadWatchRejection.duplicate,
      );
      expect(
        rejected(full, SquadWatchAddChannel(_channel(3))),
        SquadWatchRejection.duplicate,
      );
      expect(
        rejected(
          SquadWatchList.empty,
          const SquadWatchAddPerson(
            SquadWatchedPerson(userId: kSelf, name: 'Me'),
          ),
        ),
        SquadWatchRejection.self,
      );
      expect(
        rejected(
          SquadWatchList.empty,
          const SquadWatchAddPerson(SquadWatchedPerson(userId: '', name: 'x')),
        ),
        SquadWatchRejection.invalid,
      );
      expect(
        rejected(
          SquadWatchList.empty,
          const SquadWatchAddChannel(
            SquadWatchedChannel(
              guildId: '',
              channelId: 'c',
              name: '',
              guildName: '',
            ),
          ),
        ),
        SquadWatchRejection.invalid,
      );
    });

    test('adds at the end, removes, and ignores what is not there', () {
      SquadWatchList list = kFriendsWatch;
      list = editSquadWatchList(
        list,
        const SquadWatchAddChannel(kSquadChannel),
      ).list!;
      list = editSquadWatchList(list, const SquadWatchRemovePerson(kAda)).list!;
      expect(list.people, <SquadWatchedPerson>[kSamPerson]);
      expect(list.watchesChannel(kSquadId), isTrue);
      expect(
        editSquadWatchList(list, const SquadWatchRemovePerson('nobody')).list,
        list,
      );
      list = editSquadWatchList(
        list,
        const SquadWatchRemoveChannel(kSquadId),
      ).list!;
      expect(list.channels, isEmpty);
    });
  });

  group('store', () {
    setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

    test('is kept per account and inert without one', () async {
      accountUserIdTestFallback = null;
      addTearDown(() => accountUserIdTestFallback = kTestAccountUserId);
      final ProviderContainer c = ProviderContainer(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        ],
      );
      addTearDown(c.dispose);
      await c.read(localSettingsStoreProvider).load();
      SquadWatchList list() => c.read(squadWatchListProvider);
      SquadWatchRejection? add(SquadWatchedPerson p) =>
          c.read(squadWatchListProvider.notifier).edit(SquadWatchAddPerson(p));
      void signIn(String id) => c.read(currentUserIdProvider.notifier).set(id);

      expect(list().isEmpty, isTrue);
      expect(add(kAdaPerson), SquadWatchRejection.invalid);
      expect(list().isEmpty, isTrue);

      signIn('one');
      expect(add(kAdaPerson), isNull);
      expect(
        add(const SquadWatchedPerson(userId: 'one', name: 'Me')),
        SquadWatchRejection.self,
      );
      signIn('two');
      expect(list().isEmpty, isTrue);
      expect(add(kSamPerson), isNull);
      signIn('one');
      expect(list().people, <SquadWatchedPerson>[kAdaPerson]);
    });
  });
}
