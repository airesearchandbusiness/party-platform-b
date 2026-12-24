import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/party/spoken_roster/roster_name_source.dart';
import 'package:fluxer_dart/export.dart' show GuildMemberResponse;

import '../../helpers/open_test_database.dart';

GuildMemberResponse _member({String? nick, String? userId, String? global}) =>
    GuildMemberResponse.fromJson(<String, Object?>{
      'nick': ?nick,
      'joined_at': '2026-01-01T00:00:00.000Z',
      if (userId != null)
        'user': <String, Object?>{
          'id': userId,
          'username': 'event-user',
          'discriminator': '0',
          'global_name': global,
          'flags': 0,
        },
    });

void main() {
  late FluxerDatabase database;
  late RosterNameLookup lookup;

  setUp(() {
    database = openTestDatabase();
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[fluxerDatabaseProvider.overrideWithValue(database)],
    );
    addTearDown(container.dispose);
    lookup = container.read(rosterNameLookupProvider);
  });

  Future<void> addUser({String? globalName}) =>
      database.userDao.upsertUsers(<UsersCompanion>[
        UsersCompanion.insert(
          id: 'u-1',
          username: 'ada99',
          globalName: Value<String?>(globalName),
        ),
      ]);
  Future<void> addMember(String? nick) =>
      database.memberDao.upsertMembers(<MembersCompanion>[
        MembersCompanion.insert(
          userId: 'u-1',
          guildId: 'g-1',
          nick: Value<String?>(nick),
        ),
      ]);
  Future<void> addFriend(String nickname) =>
      database.relationshipDao.upsertRelationships(<RelationshipsCompanion>[
        RelationshipsCompanion.insert(
          userId: 'u-1',
          type: 1,
          nickname: Value<String?>(nickname),
        ),
      ]);

  test('server nick, then friend nick, display name and username', () async {
    await addUser();
    expect(await lookup(userId: 'u-1', guildId: 'g-1'), 'ada99');
    await addUser(globalName: 'Ada L');
    expect(await lookup(userId: 'u-1', guildId: 'g-1'), 'Ada L');
    await addFriend('Addie');
    expect(await lookup(userId: 'u-1', guildId: 'g-1'), 'Addie');
    await addMember('Healer');
    expect(await lookup(userId: 'u-1', guildId: 'g-1'), 'Healer');
    // Not in a private call or another server.
    expect(await lookup(userId: 'u-1', guildId: null), 'Addie');
    expect(await lookup(userId: 'u-1', guildId: ''), 'Addie');
    expect(await lookup(userId: 'u-1', guildId: 'g-2'), 'Addie');
    await addMember('  ');
    expect(await lookup(userId: 'u-1', guildId: 'g-1'), 'Addie');
  });

  test('the voice event fills in what the database lacks', () async {
    Future<String?> ask(GuildMemberResponse member) =>
        lookup(userId: 'u-1', guildId: 'g-1', member: member);
    expect(await ask(_member(nick: 'Tank', userId: 'u-1')), 'Tank');
    expect(await ask(_member(userId: 'u-1', global: 'Ada L')), 'Ada L');
    expect(await ask(_member(userId: 'u-1')), 'event-user');
    // A known user whose server profile was never stored.
    await addUser(globalName: 'Ada L');
    expect(await ask(_member(nick: 'Tank', userId: 'u-1')), 'Tank');
  });

  test('a missing or foreign user in the voice event names nobody', () async {
    expect(
      await lookup(userId: 'u-1', guildId: 'g-1', member: _member()),
      isNull,
    );
    expect(
      await lookup(
        userId: 'u-1',
        guildId: 'g-1',
        member: _member(userId: 'u-2', global: 'Sam'),
      ),
      isNull,
    );
  });

  test('an unknown person gives null, not the id', () async {
    expect(await lookup(userId: 'u-1', guildId: 'g-1'), isNull);
  });

  test('a database that fails gives null', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWith(
          (Ref ref) => throw StateError('closed'),
        ),
      ],
    );
    addTearDown(container.dispose);
    expect(
      await container.read(rosterNameLookupProvider)(
        userId: 'u-1',
        guildId: 'g-1',
      ),
      isNull,
    );
  });
}
