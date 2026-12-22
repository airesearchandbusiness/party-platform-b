import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_directory.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_tracker.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';

import '../../helpers/open_test_database.dart';
import 'support/squad_alert_fakes.dart';

const int _friend = 1;
const int _blocked = 2;

void main() {
  late FluxerDatabase db;

  Future<void> user(
    String id, {
    String? globalName,
    bool bot = false,
    int? relationship,
    String? friendNick,
    String? guildNick,
  }) async {
    await db.userDao.upsertUser(
      UsersCompanion.insert(
        id: id,
        username: 'user_$id',
        globalName: Value<String?>(globalName),
        bot: Value<bool>(bot),
      ),
    );
    if (relationship != null) {
      await db.relationshipDao.upsertRelationships(<RelationshipsCompanion>[
        RelationshipsCompanion.insert(
          userId: id,
          type: relationship,
          nickname: Value<String?>(friendNick),
        ),
      ]);
    }
    if (guildNick != null) {
      await db.memberDao.upsertMember(
        MembersCompanion.insert(
          userId: id,
          guildId: kGuildId,
          nick: Value<String?>(guildNick),
        ),
      );
    }
  }

  Future<SquadAlertNames?> resolve(
    List<String> ids, {
    bool fromChannel = false,
    String channelId = kSquadId,
    SquadWatchList watch = kFriendsWatch,
  }) => LocalSquadAlertDirectory(database: db, readWatch: () => watch).resolve(
    SquadAlert(
      guildId: kGuildId,
      channelId: channelId,
      userIds: ids,
      fromChannelWatch: fromChannel,
    ),
  );

  setUp(() async {
    db = openTestDatabase();
    await db.guildDao.upsertServer(
      ServersCompanion.insert(id: kGuildId, name: 'Night Raid'),
    );
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: kSquadId,
        guildId: kGuildId,
        name: 'squad',
        type: const Value<int>(2),
      ),
    );
  });

  test('names: server nickname, friend nickname, global, username', () async {
    await user('a', relationship: _friend, globalName: 'G', guildNick: 'Nick');
    await user('b', relationship: _friend, globalName: 'G', friendNick: 'Pal');
    await user('c', relationship: _friend, globalName: 'Global');
    await user('d', relationship: _friend);
    final SquadAlertNames names = (await resolve(<String>[
      'a',
      'b',
      'c',
      'd',
    ]))!;
    expect(names.people.map((SquadAlertPerson p) => p.name), <String>[
      'Nick',
      'Pal',
      'Global',
      'user_d',
    ]);
    expect(names.channelName, 'squad');
    expect(names.guildName, 'Night Raid');
  });

  test('an unknown person keeps the stored name', () async {
    await db.relationshipDao.upsertRelationships(<RelationshipsCompanion>[
      RelationshipsCompanion.insert(userId: kAda, type: _friend),
    ]);
    final SquadAlertPerson person = (await resolve(<String>[
      kAda,
    ]))!.people.single;
    expect(person.name, isEmpty);
    expect(person.storedName, 'Ada');
  });

  test('blocked people and bots are never named', () async {
    await user('a', relationship: _blocked);
    await user('b', bot: true, relationship: _friend);
    await user('c');
    expect(await resolve(<String>['a', 'b']), isNull);
    expect(
      (await resolve(<String>[
        'a',
        'b',
        'c',
      ], fromChannel: true))!.people.single.userId,
      'c',
    );
  });

  test('tells bots from people', () async {
    await user('a');
    await user('b', bot: true);
    final LocalSquadAlertDirectory directory = LocalSquadAlertDirectory(
      database: db,
      readWatch: () => kFriendsWatch,
    );
    expect(await directory.botsAmong(<String>{'a', 'b', 'unknown'}), <String>{
      'b',
    });
  });

  test('someone who is no longer a friend only counts in a channel', () async {
    await user(kAda);
    expect(await resolve(<String>[kAda]), isNull);
    expect(await resolve(<String>[kAda], fromChannel: true), isNotNull);
  });

  test('a channel this device does not know gives nothing', () async {
    await user(kAda, relationship: _friend);
    expect(await resolve(<String>[kAda], channelId: 'gone'), isNull);
  });
}
