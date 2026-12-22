import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_binding.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_controller.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_view.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import '../voice_rejoin/support/rejoin_fakes.dart' show FakeGatewayReady;
import 'support/recent_squad_fakes.dart';

const RecentSquadInviteTarget _target = (guildId: 'g', channelId: 'c');

Map<RecentSquadAction, bool> _actions(
  FriendStatus? status, {
  bool dmsDisabled = false,
  RecentSquadInviteTarget? target = _target,
  bool hereNow = false,
  RecentSquadInviteState inviteState = RecentSquadInviteState.none,
}) => recentSquadActionsFor(
  status: status,
  dmsDisabled: dmsDisabled,
  inviteTarget: target,
  hereNow: hereNow,
  inviteState: inviteState,
);

RecentSquadPerson _person({
  int togetherMs = 42 * kMinute,
  String? guildId = kGuild,
  String? channelName = 'duo-2',
  String? guildName = 'Night Raiders',
  bool hereNow = false,
}) => RecentSquadPerson(
  entry: entryOf('a', togetherMs: togetherMs, guildId: guildId),
  hereNow: hereNow,
  channelName: channelName,
  guildName: guildName,
);

String _detail(RecentSquadPerson person) =>
    recentSquadDetailText(person, testL10n, nowMs: kStart + 2 * kDay);

void main() {
  group('actions', () {
    final Map<FriendStatus?, Map<RecentSquadAction, bool>> table =
        <FriendStatus?, Map<RecentSquadAction, bool>>{
          null: <RecentSquadAction, bool>{
            RecentSquadAction.addFriend: true,
            RecentSquadAction.message: true,
            RecentSquadAction.invite: true,
            RecentSquadAction.removeFromList: true,
          },
          FriendStatus.accepted: <RecentSquadAction, bool>{
            RecentSquadAction.message: true,
            RecentSquadAction.invite: true,
            RecentSquadAction.removeFromList: true,
          },
          FriendStatus.pendingIncoming: <RecentSquadAction, bool>{
            RecentSquadAction.acceptRequest: true,
            RecentSquadAction.message: true,
            RecentSquadAction.invite: true,
            RecentSquadAction.removeFromList: true,
          },
          FriendStatus.pendingOutgoing: <RecentSquadAction, bool>{
            RecentSquadAction.requestSent: false,
            RecentSquadAction.message: true,
            RecentSquadAction.invite: true,
            RecentSquadAction.removeFromList: true,
          },
          FriendStatus.blocked: <RecentSquadAction, bool>{},
        };
    test('cover every relationship', () {
      expect(table.keys.toSet(), <FriendStatus?>{null, ...FriendStatus.values});
      for (final FriendStatus? status in table.keys) {
        expect(_actions(status), table[status], reason: '$status');
      }
    });

    test('nothing that needs direct messages while they are off', () {
      expect(_actions(null, dmsDisabled: true), <RecentSquadAction, bool>{
        RecentSquadAction.removeFromList: true,
      });
    });

    test('invite needs a channel and someone who is not in it', () {
      expect(
        _actions(null, target: null),
        isNot(contains(RecentSquadAction.invite)),
      );
      expect(
        _actions(null, hereNow: true),
        isNot(contains(RecentSquadAction.invite)),
      );
    });

    test('invite is disabled while it is sent and afterwards', () {
      for (final RecentSquadInviteState s in <RecentSquadInviteState>[
        RecentSquadInviteState.sending,
        RecentSquadInviteState.sent,
      ]) {
        expect(
          _actions(null, inviteState: s)[RecentSquadAction.invite],
          isFalse,
        );
      }
    });
  });

  group('detail text', () {
    test('says when, how long and where', () {
      expect(
        _detail(_person()),
        '2 days ago, 42 min in #duo-2 (Night Raiders)',
      );
    });

    test('someone in the call now is not "ago"', () {
      expect(_detail(_person(hereNow: true)), 'In your call now');
      expect(
        _detail(_person(hereNow: true, guildId: null)),
        'In your call now',
      );
    });

    test('names what is known of the place', () {
      expect(_detail(_person(guildName: null)), endsWith(', 42 min in #duo-2'));
      expect(
        _detail(_person(channelName: null)),
        endsWith(', 42 min in a voice channel (Night Raiders)'),
      );
      expect(
        _detail(_person(channelName: null, guildName: null)),
        endsWith(', 42 min in a voice channel'),
      );
      expect(
        _detail(_person(guildId: null)),
        endsWith(', 42 min in a direct call'),
      );
    });

    test('duration', () {
      String text(int ms) => recentSquadDurationText(ms, testL10n);
      expect(text(-1), 'less than a minute');
      expect(text(kMinute - 1), 'less than a minute');
      expect(text(kMinute), '1 min');
      expect(text(kHour), '1 hr');
      expect(text(2 * kHour + 5 * kMinute), '2 hr 5 min');
    });
  });

  test('the first name that is not blank wins', () {
    expect(recentSquadNameOf(<String?>[null, ' ', 'b', 'c']), 'b');
    expect(recentSquadNameOf(<String?>[null, '']), isNull);
  });

  group('the list', () {
    late FluxerDatabase database;
    late FakeFriendRepository friends;

    ProviderContainer start({bool ready = true, Set<String> here = const {}}) {
      final ProviderContainer container = ProviderContainer(
        retry: (_, _) => null,
        overrides: <Override>[
          fluxerDatabaseProvider.overrideWithValue(database),
          recentSquadClockProvider.overrideWithValue(() => kStart),
          friendRepositoryProvider.overrideWithValue(friends),
          gatewayReadyProvider.overrideWith(
            () => FakeGatewayReady(initial: ready),
          ),
          recentSquadRosterProvider.overrideWithValue(
            here.isEmpty ? null : rosterOf(here),
          ),
        ],
      );
      addTearDown(container.dispose);
      container.read(currentUserIdProvider.notifier).set(kMe);
      return container;
    }

    void seed(ProviderContainer container, List<RecentSquadEntry> entries) {
      storeEntries(container, entries);
      container.listen(partyRecentSquadViewProvider, (_, _) {});
    }

    AsyncValue<List<RecentSquadPerson>> read(ProviderContainer c) =>
        c.read(partyRecentSquadViewProvider);

    setUp(() {
      database = openTestDatabase();
      friends = FakeFriendRepository();
    });

    test('an empty friends list before READY keeps it loading', () async {
      final ProviderContainer c = start(ready: false);
      seed(c, <RecentSquadEntry>[entryOf('a')]);
      await settle();
      expect(read(c).isLoading, isTrue);
      expect(read(c).hasValue, isFalse);
      friends.updates.add(<Friend>[friendOf('a', FriendStatus.blocked)]);
      await settle();
      expect(read(c).value, isEmpty);
    });

    test('an error shows nobody', () async {
      friends.listError = StateError('no relationships');
      final ProviderContainer c = start();
      seed(c, <RecentSquadEntry>[entryOf('a')]);
      await settle();
      expect(read(c).hasError, isTrue);
      expect(read(c).hasValue, isFalse);
    });

    test('without entries it is empty before the blocks are known', () {
      final ProviderContainer c = start(ready: false);
      seed(c, <RecentSquadEntry>[]);
      expect(read(c).value, isEmpty);
    });

    test('names, places, relationships and who is here', () async {
      await database.userDao.upsertUsers(<UsersCompanion>[
        userRow('nick', globalName: 'Global'),
        userRow('global', globalName: 'Global'),
        userRow('user', globalName: '  ', username: 'plain'),
      ]);
      await database.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: kChannel,
          guildId: kGuild,
          name: 'duo-2',
          type: const Value<int>(2),
        ),
      );
      await database.guildDao.upsertServer(
        ServersCompanion.insert(id: kGuild, name: 'Night Raiders'),
      );
      friends = FakeFriendRepository(
        friends: <Friend>[
          friendOf('nick', FriendStatus.accepted, nickname: 'Buddy'),
          friendOf('bad', FriendStatus.blocked),
        ],
      );
      final ProviderContainer c = start(here: <String>{'global'});
      seed(c, <RecentSquadEntry>[
        entryOf('nick', togetherMs: 9 * kMinute),
        entryOf('global', togetherMs: 8 * kMinute),
        entryOf('user', togetherMs: 7 * kMinute),
        entryOf('stored', togetherMs: 6 * kMinute, name: 'Kept'),
        entryOf('nameless', togetherMs: 5 * kMinute, name: ''),
        entryOf('bad', togetherMs: 4 * kMinute),
      ]);
      // The database answers on its own time.
      for (
        int i = 0;
        i < 50 &&
            (read(c).value?.first.channelName == null ||
                read(c).value?.first.guildName == null);
        i++
      ) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      await settle();
      final List<RecentSquadPerson> people = read(c).requireValue;
      expect(
        <String>[
          for (final RecentSquadPerson p in people) p.displayName(testL10n),
        ],
        <String>['Buddy', 'Global', 'plain', 'Kept', 'Unknown player'],
      );
      expect(people.first.status, FriendStatus.accepted);
      expect(people[1].status, isNull);
      expect(people[1].hereNow, isTrue);
      expect(people.first.hereNow, isFalse);
      expect(people.first.channelName, 'duo-2');
      expect(people.first.guildName, 'Night Raiders');
    });
  });
}
