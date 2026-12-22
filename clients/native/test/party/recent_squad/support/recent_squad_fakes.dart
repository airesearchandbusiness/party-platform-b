import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart' show Fake;
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/features/friends/data/friend_repository.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_actions.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_call.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_controller.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry.dart';

const int kSecond = 1000;
const int kMinute = 60 * kSecond;
const int kHour = 60 * kMinute;
const int kDay = 24 * kHour;

/// A fixed "now", far from zero so that times before it stay positive.
const int kStart = 1700000000000;

const String kMe = 'me';
const String kGuild = 'g-1';
const String kChannel = 'vc-1';

class FakeClock {
  int now = kStart;

  int call() => now;

  void advance(int ms) => now += ms;
}

RecentSquadEntry entryOf(
  String userId, {
  int lastAtMs = kStart,
  int togetherMs = 10 * kMinute,
  String? name,
  String? guildId = kGuild,
  String channelId = kChannel,
}) => RecentSquadEntry(
  userId: userId,
  name: name ?? 'name-$userId',
  guildId: guildId,
  channelId: channelId,
  lastAtMs: lastAtMs,
  togetherMs: togetherMs,
);

RecentSquadRoster rosterOf(
  Iterable<String> userIds, {
  String accountId = kMe,
  String channelId = kChannel,
  String? guildId = kGuild,
  bool accruing = true,
  Set<String> bots = const <String>{},
  Map<String, String> names = const <String, String>{},
}) => RecentSquadRoster(
  accountId: accountId,
  callKey: '${guildId ?? 'private'}|$channelId',
  guildId: guildId,
  channelId: channelId,
  accruing: accruing,
  people: <String, RecentSquadRosterPerson>{
    for (final String id in userIds)
      id: (name: names[id] ?? 'name-$id', bot: bots.contains(id)),
  },
);

List<String> idsOf(Iterable<RecentSquadEntry> entries) => <String>[
  for (final RecentSquadEntry e in entries) e.userId,
];

/// What the store holds for [userId], without the controller.
List<String> storedIds(
  ProviderContainer container, {
  String userId = kMe,
  int nowMs = kStart,
}) => idsOf(
  decodeRecentSquad(
    container
        .read(localSettingsStoreProvider)
        .readAccount(kPartyRecentSquadKey, userId: userId),
    nowMs: nowMs,
  ),
);

/// What a restarted app would read from [database] for [userId].
Future<List<String>> storedIdsAfterRestart(
  FluxerDatabase database, {
  String userId = kMe,
  int nowMs = kStart,
}) async {
  final LocalSettingsStore store = LocalSettingsStore(() => database);
  await store.load();
  final List<String> ids = idsOf(
    decodeRecentSquad(
      store.readAccount(kPartyRecentSquadKey, userId: userId),
      nowMs: nowMs,
    ),
  );
  store.dispose();
  return ids;
}

void storeEntries(
  ProviderContainer container,
  List<RecentSquadEntry> entries, {
  String userId = kMe,
}) => container
    .read(localSettingsStoreProvider)
    .writeAccount(
      kPartyRecentSquadKey,
      encodeRecentSquad(entries),
      userId: userId,
    );

RecentSquadController controllerOf(ProviderContainer container) =>
    container.read(partyRecentSquadProvider.notifier);

Friend friendOf(String id, FriendStatus status, {String? nickname}) => Friend(
  id: id,
  username: 'user-$id',
  friendStatus: status,
  nickname: nickname,
);

UsersCompanion userRow(
  String id, {
  String? username,
  String? globalName,
  bool bot = false,
  bool system = false,
}) => UsersCompanion.insert(
  id: id,
  username: username ?? 'user-$id',
  globalName: Value<String?>(globalName),
  bot: Value<bool>(bot),
  system: Value<bool>(system),
);

/// Lets streams and queued microtasks run.
Future<void> settle() async {
  for (int i = 0; i < 20; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

/// Remembers toasts instead of timing them out.
class RecordingToast extends Toast {
  final List<String> messages = <String>[];

  @override
  List<ToastEntry> build() => const <ToastEntry>[];

  @override
  void show(FluxerToast toast) => messages.add(toast.message);
}

/// Friend requests that wait for [gate], when set, and can fail.
class FakeFriendRepository extends Fake implements FriendRepository {
  FakeFriendRepository({this.friends = const <Friend>[]});

  final List<Friend> friends;
  // ignore: close_sinks, a test's fake lives as long as the test
  final StreamController<List<Friend>> updates =
      StreamController<List<Friend>>.broadcast();
  final List<String> requested = <String>[];
  final List<String> accepted = <String>[];
  Completer<void>? gate;
  StateError? error;

  /// Makes the relationships fail to load, as often as they are asked for.
  StateError? listError;

  @override
  Stream<List<Friend>> watchRelationships() async* {
    if (listError case final StateError error) {
      throw error;
    }
    yield friends;
    yield* updates.stream;
  }

  @override
  Future<void> sendFriendRequest(String userId) async {
    requested.add(userId);
    await gate?.future;
    if (error case final StateError error) {
      throw error;
    }
  }

  @override
  Future<void> acceptFriendRequest(String userId) async {
    accepted.add(userId);
    await gate?.future;
    if (error case final StateError error) {
      throw error;
    }
  }
}

/// An invitation whose steps the test lets through one by one.
class FakeInviteSender implements RecentSquadInviteSender {
  final Completer<String> dm = Completer<String>();
  final Completer<String> link = Completer<String>();
  final Completer<void> sent = Completer<void>();
  final List<String> calls = <String>[];

  /// Lets every step through at once.
  void allowAll() {
    dm.complete('dm-1');
    link.complete('https://invite.example/abc');
    sent.complete();
  }

  @override
  Future<String> openDm(String userId) {
    calls.add('dm $userId');
    return dm.future;
  }

  @override
  Future<String> createInviteLink(String channelId) {
    calls.add('invite $channelId');
    return link.future;
  }

  @override
  Future<void> sendLink({required String dmChannelId, required String link}) {
    calls.add('send $dmChannelId $link');
    return sent.future;
  }
}
