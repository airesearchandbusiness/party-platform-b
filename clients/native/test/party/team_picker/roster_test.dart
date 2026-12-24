import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/party/team_picker/team_picker_controller.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_roster.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_account_user_id.dart';
import 'support/team_picker_test_support.dart';

void main() {
  late FluxerDatabase database;
  late ProviderContainer container;

  Future<void> addUser(
    String id,
    String username, {
    String? globalName,
    bool bot = false,
  }) => database.userDao.upsertUser(
    UsersCompanion.insert(
      id: id,
      username: username,
      globalName: Value<String?>(globalName),
      bot: Value<bool>(bot),
    ),
  );

  void start({List<Override> overrides = const <Override>[]}) {
    database = openTestDatabase();
    container = ProviderContainer(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(database),
        ...overrides,
      ],
    );
    addTearDown(container.dispose);
    container.switchAccount(kTestAccountUserId);
  }

  TeamPickerRoster roster([TeamPickerCall? call]) =>
      container.read(teamPickerRosterProvider(call ?? kPickerCall));

  Future<TeamPickerRoster> settled([TeamPickerCall? call]) async {
    final ProviderSubscription<TeamPickerRoster> subscription = container
        .listen(teamPickerRosterProvider(call ?? kPickerCall), (_, _) {});
    addTearDown(subscription.close);
    await pumpEventQueue();
    return subscription.read();
  }

  List<String> names(TeamPickerRoster roster) => <String>[
    for (final TeamPickerPerson person in roster.people) person.name,
  ];

  List<String> ticked() => <String>[
    for (final TeamPickerPerson person in teamPickerPlaying(
      container.read(teamPickerControllerProvider(kPickerCall)),
      roster(),
    ))
      person.name,
  ];

  test('a server call uses the server nickname, sorted by name', () async {
    start();
    await addUser('1', 'zed', globalName: 'Zed');
    await addUser('2', 'bob');
    await database.memberDao.upsertMember(
      MembersCompanion.insert(
        userId: '1',
        guildId: kPickerGuildId,
        nick: const Value<String?>('Ace'),
      ),
    );
    container.joinCall(<String>['1', '2']);

    final TeamPickerRoster result = await settled();
    expect(names(result), <String>['Ace', 'bob']);
    expect(result.names, TeamPickerNamesStatus.ready);
  });

  test('a DM call uses account names', () async {
    start();
    await addUser('1', 'zed', globalName: 'Zed');
    container.voiceStates.update(pickerVoice('1', guildId: null));
    final TeamPickerCall call = TeamPickerCall(
      accountUserId: kTestAccountUserId,
      guildId: '',
      channelId: kPickerChannelId,
    );
    expect(call.guildId, isNull);
    expect(names(await settled(call)), <String>['Zed']);
  });

  test('a private friend nickname is never used', () async {
    start();
    await addUser('1', 'zed', globalName: 'Zed');
    await database.relationshipDao.upsertRelationships(<RelationshipsCompanion>[
      RelationshipsCompanion.insert(
        userId: '1',
        type: 1,
        nickname: const Value<String?>('My secret crush'),
      ),
    ]);
    container.joinCall(<String>['1']);
    expect(names(await settled()), <String>['Zed']);
  });

  test('one person on two devices is listed once', () async {
    start();
    await addUser('1', 'zed');
    container.voiceStates
      ..update(pickerVoice('1', connectionId: 'pc'))
      ..update(pickerVoice('1', connectionId: 'phone'));
    expect(names(await settled()), <String>['zed']);
  });

  test('a row that arrives later brings the name and the tick', () async {
    start();
    await addUser('1', 'zed');
    container.joinCall(<String>['1', '2']);
    final TeamPickerRoster before = await settled();
    expect(before.people.last.hasName, isFalse);
    expect(before.people.last.name, isEmpty);
    expect(ticked(), <String>['zed']);

    await addUser('2', 'late');
    await pumpEventQueue();
    expect(ticked(), <String>['late', 'zed']);
  });

  test('bots start unticked and can be ticked', () async {
    start();
    await addUser('1', 'zed');
    await addUser('9', 'jukebox', bot: true);
    container.joinCall(<String>['1', '9']);
    await settled();
    container.listen(teamPickerControllerProvider(kPickerCall), (_, _) {});
    expect(ticked(), <String>['zed']);

    final TeamPickerPerson bot = roster().people.first;
    expect(bot.isBot, isTrue);
    container
        .read(teamPickerControllerProvider(kPickerCall).notifier)
        .setTicked(bot, ticked: true);
    expect(ticked(), <String>['jukebox', 'zed']);
  });

  test('newcomers start ticked; an untick survives leaving', () async {
    start();
    await addUser('1', 'ann');
    await addUser('2', 'bob');
    await addUser('3', 'cleo');
    container.joinCall(<String>['1', '2']);
    await settled();
    container.listen(teamPickerControllerProvider(kPickerCall), (_, _) {});
    container
        .read(teamPickerControllerProvider(kPickerCall).notifier)
        .setTicked(roster().people.last, ticked: false);

    container.leaveCall('2');
    await pumpEventQueue();
    expect(names(roster()), <String>['ann']);

    container.joinCall(<String>['2', '3']);
    await pumpEventQueue();
    expect(names(roster()), <String>['ann', 'bob', 'cleo']);
    expect(ticked(), <String>['ann', 'cleo']);
  });

  test('someone joining does not take the names of the others away', () async {
    start();
    await addUser('1', 'ann');
    container.joinCall(<String>['1']);
    await settled();
    container.joinCall(<String>['2']);
    // Before the new lookup has answered.
    expect(names(roster()), <String>['ann', '']);
    expect(roster().names, TeamPickerNamesStatus.loading);
  });

  test('muting or a camera rebuilds nothing', () async {
    start();
    await addUser('1', 'ann');
    container.joinCall(<String>['1']);
    await settled();
    int changes = 0;
    container.listen(
      teamPickerRosterProvider(kPickerCall),
      (_, _) => changes++,
    );
    container.voiceStates.update(pickerVoice('1', selfMute: true));
    await pumpEventQueue();
    expect(changes, 0);
  });

  test('a failed lookup says so and Retry repairs it', () async {
    bool broken = true;
    start(
      overrides: <Override>[
        teamPickerNamesProvider.overrideWith(
          (Ref ref, TeamPickerNamesKey key) => broken
              ? Stream<Map<String, TeamPickerName>>.error(StateError('disk'))
              : Stream<Map<String, TeamPickerName>>.value(
                  <String, TeamPickerName>{
                    '1': (name: 'ann', avatarUrl: null, isBot: false),
                  },
                ),
        ),
      ],
    );
    container.joinCall(<String>['1']);
    expect((await settled()).names, TeamPickerNamesStatus.failed);

    broken = false;
    container.listen(teamPickerControllerProvider(kPickerCall), (_, _) {});
    container
        .read(teamPickerControllerProvider(kPickerCall).notifier)
        .retryNames();
    await pumpEventQueue();
    expect(names(roster()), <String>['ann']);
    expect(roster().names, TeamPickerNamesStatus.ready);
  });

  test(
    'signing out or switching account empties it without an error',
    () async {
      start();
      await addUser('1', 'ann');
      container.joinCall(<String>['1']);
      await settled();
      container.switchAccount('bob');
      expect(roster(), const TeamPickerRoster());
      container.signOut();
      expect(roster(), const TeamPickerRoster());
    },
  );
}
