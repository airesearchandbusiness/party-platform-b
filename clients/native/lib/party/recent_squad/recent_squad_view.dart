import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show StreamProviderFamily;
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_binding.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_call.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_controller.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_relationships.dart';
import 'package:fluxer_app/shared/utils/relative_time.dart';

/// One row of the list.
@immutable
final class RecentSquadPerson {
  const RecentSquadPerson({
    required this.entry,
    required this.hereNow,
    this.name,
    this.avatarUrl,
    this.avatarColor,
    this.status,
    this.channelName,
    this.guildName,
  });

  final RecentSquadEntry entry;

  /// Null when no name is known at all.
  final String? name;
  final String? avatarUrl;
  final int? avatarColor;

  /// Null for a stranger.
  final FriendStatus? status;

  /// Null when the channel is gone or not visible any more.
  final String? channelName;
  final String? guildName;

  /// In the player's call right now.
  final bool hereNow;

  String get userId => entry.userId;

  String displayName(FluxerLocalizations l10n) =>
      name ?? l10n.partyRecentSquadUnknownPlayer;

  @override
  bool operator ==(Object other) =>
      other is RecentSquadPerson &&
      other.entry == entry &&
      other.name == name &&
      other.avatarUrl == avatarUrl &&
      other.avatarColor == avatarColor &&
      other.status == status &&
      other.channelName == channelName &&
      other.guildName == guildName &&
      other.hereNow == hereNow;

  @override
  int get hashCode => Object.hash(
    entry,
    name,
    avatarUrl,
    avatarColor,
    status,
    channelName,
    guildName,
    hereNow,
  );
}

/// The first of [candidates] that is not blank.
String? recentSquadNameOf(List<String?> candidates) {
  for (final String? candidate in candidates) {
    final String name = cleanRecentSquadName(candidate ?? '');
    if (name.isNotEmpty) {
      return name;
    }
  }
  return null;
}

/// What a row can offer.
enum RecentSquadAction {
  message,
  addFriend,
  acceptRequest,

  /// Not an action but its result: a request is waiting for an answer.
  requestSent,
  invite,
  removeFromList,
}

/// The guild voice channel the player is in and may invite people to.
typedef RecentSquadInviteTarget = ({String guildId, String channelId});

/// How far an invitation to the current call is.
enum RecentSquadInviteState { none, sending, sent }

/// The actions a row shows and, for each, whether it can be used now. An
/// absent key is not shown. A blocked person has no row, so no actions.
Map<RecentSquadAction, bool> recentSquadActionsFor({
  required FriendStatus? status,
  required bool dmsDisabled,
  required RecentSquadInviteTarget? inviteTarget,
  required bool hereNow,
  required RecentSquadInviteState inviteState,
}) {
  if (status == FriendStatus.blocked) {
    return const <RecentSquadAction, bool>{};
  }
  return <RecentSquadAction, bool>{
    // Like the Friends page, no new requests where direct messages are off.
    if (status == null && !dmsDisabled) RecentSquadAction.addFriend: true,
    if (status == FriendStatus.pendingIncoming)
      RecentSquadAction.acceptRequest: true,
    if (status == FriendStatus.pendingOutgoing)
      RecentSquadAction.requestSent: false,
    if (!dmsDisabled) RecentSquadAction.message: true,
    if (inviteTarget != null && !dmsDisabled && !hereNow)
      RecentSquadAction.invite: inviteState == RecentSquadInviteState.none,
    RecentSquadAction.removeFromList: true,
  };
}

/// Whole hours and minutes in [ms], rounded down.
({int hours, int minutes}) splitTogether(int ms) {
  final Duration time = Duration(milliseconds: ms < 0 ? 0 : ms);
  return (hours: time.inHours, minutes: time.inMinutes % 60);
}

/// "2 hr 5 min", or "less than a minute".
String recentSquadDurationText(int ms, FluxerLocalizations l10n) {
  final (:int hours, :int minutes) = splitTogether(ms);
  if (hours == 0 && minutes == 0) {
    return l10n.partyRecentSquadUnderMinute;
  }
  if (hours == 0) {
    return l10n.partyRecentSquadMinutes(minutes);
  }
  if (minutes == 0) {
    return l10n.partyRecentSquadHours(hours);
  }
  return l10n.partyRecentSquadHoursMinutes(
    l10n.partyRecentSquadHours(hours),
    l10n.partyRecentSquadMinutes(minutes),
  );
}

/// When, how long and where: "2 days ago, 42 min in #duo-2 (Night Raiders)".
/// The time comes first because it tells matches apart and the end of a long
/// line is cut off. Someone in the call now has not been "last seen" at all,
/// so for them it says just that.
String recentSquadDetailText(
  RecentSquadPerson person,
  FluxerLocalizations l10n, {
  required int nowMs,
}) {
  if (person.hereNow) {
    return l10n.partyRecentSquadDetailHereNow;
  }
  final RecentSquadEntry entry = person.entry;
  final String duration = recentSquadDurationText(entry.togetherMs, l10n);
  final String when = relativeTime(
    DateTime.fromMillisecondsSinceEpoch(entry.lastAtMs),
    l10n,
    now: DateTime.fromMillisecondsSinceEpoch(nowMs),
  );
  if (entry.guildId == null) {
    return l10n.partyRecentSquadDetailDirect(duration, when);
  }
  return switch ((person.channelName, person.guildName)) {
    (final String channel, final String guild) => l10n.partyRecentSquadDetail(
      duration,
      channel,
      guild,
      when,
    ),
    (final String channel, null) => l10n.partyRecentSquadDetailNoCommunity(
      duration,
      channel,
      when,
    ),
    (null, final String guild) => l10n.partyRecentSquadDetailUnknownChannel(
      duration,
      guild,
      when,
    ),
    (null, null) => l10n.partyRecentSquadDetailUnknownPlace(duration, when),
  };
}

String _joinIds(Iterable<String> ids) =>
    (ids.toSet().toList()..sort()).join(',');

List<String> _splitIds(String ids) =>
    ids.isEmpty ? const <String>[] : ids.split(',');

// One provider each, not a family: while the list changes, the last names
// stay available instead of flickering back to the stored ones.
final StreamProvider<Map<String, db.User>> _usersProvider =
    StreamProvider.autoDispose<Map<String, db.User>>((Ref ref) {
      final String ids = ref.watch(
        partyRecentSquadProvider.select(
          (RecentSquadState s) =>
              _joinIds(s.entries.map((RecentSquadEntry e) => e.userId)),
        ),
      );
      return ref
          .watch(fluxerDatabaseProvider)
          .userDao
          .watchUsersByIds(_splitIds(ids))
          .map(
            (List<db.User> rows) => <String, db.User>{
              for (final db.User row in rows) row.id: row,
            },
          );
    }, name: 'recentSquadUsers');

final StreamProvider<Map<String, String>> _channelNamesProvider =
    StreamProvider.autoDispose<Map<String, String>>((Ref ref) {
      final String ids = ref.watch(
        partyRecentSquadProvider.select(
          (RecentSquadState s) =>
              _joinIds(s.entries.map((RecentSquadEntry e) => e.channelId)),
        ),
      );
      return ref
          .watch(fluxerDatabaseProvider)
          .channelDao
          .watchChannelsByIds(_splitIds(ids))
          .map(
            (List<db.Channel> rows) => <String, String>{
              for (final db.Channel row in rows) row.id: row.name,
            },
          );
    }, name: 'recentSquadChannelNames');

final StreamProviderFamily<String?, String> _guildNameProvider = StreamProvider
    .autoDispose
    .family<String?, String>(
      (Ref ref, String guildId) => ref
          .watch(fluxerDatabaseProvider)
          .guildDao
          .watchServerById(guildId)
          .map((db.Server? row) => row?.name),
      name: 'recentSquadGuildName',
    );

/// Who is in the player's call, as a value. A failure only means nobody is
/// marked as here.
final Provider<String> _hereNowProvider = Provider.autoDispose<String>((
  Ref ref,
) {
  try {
    final RecentSquadRoster? roster = ref.watch(recentSquadRosterProvider);
    return _joinIds(roster?.people.keys ?? const <String>[]);
  } on Object catch (error, stackTrace) {
    talker.error('[RecentSquad] roster failed', error, stackTrace);
    return '';
  }
}, name: 'recentSquadHereNow');

/// The list as it is shown: the signed-in account's people, newest first,
/// without anyone blocked. It stays loading until the relationships are
/// known, so a blocked person never flashes up.
final Provider<AsyncValue<List<RecentSquadPerson>>>
partyRecentSquadViewProvider =
    Provider.autoDispose<AsyncValue<List<RecentSquadPerson>>>((Ref ref) {
      final String? accountId = accountUserIdOrNull(ref, watch: true);
      final RecentSquadState squad = ref.watch(partyRecentSquadProvider);
      if (accountId == null ||
          (squad.accountId == accountId && squad.entries.isEmpty)) {
        return const AsyncValue<List<RecentSquadPerson>>.data(
          <RecentSquadPerson>[],
        );
      }
      if (squad.accountId != accountId) {
        return const AsyncValue<List<RecentSquadPerson>>.loading();
      }
      final AsyncValue<Map<String, Friend>> relationships = ref.watch(
        recentSquadRelationshipsProvider,
      );
      switch (relationships) {
        case AsyncError<Map<String, Friend>>(
          :final Object error,
          :final StackTrace stackTrace,
        ):
          return AsyncValue<List<RecentSquadPerson>>.error(error, stackTrace);
        case AsyncData<Map<String, Friend>>(:final Map<String, Friend> value):
          return AsyncValue<List<RecentSquadPerson>>.data(
            _people(ref, squad.entries, value),
          );
        default:
          return const AsyncValue<List<RecentSquadPerson>>.loading();
      }
    }, name: 'partyRecentSquadView');

List<RecentSquadPerson> _people(
  Ref ref,
  List<RecentSquadEntry> entries,
  Map<String, Friend> relationships,
) {
  final Map<String, db.User> users =
      ref.watch(_usersProvider).value ?? const <String, db.User>{};
  final Map<String, String> channelNames =
      ref.watch(_channelNamesProvider).value ?? const <String, String>{};
  final Set<String> hereNow = _splitIds(ref.watch(_hereNowProvider)).toSet();
  return List<RecentSquadPerson>.unmodifiable(<RecentSquadPerson>[
    for (final RecentSquadEntry entry in entries)
      if (relationships[entry.userId]?.friendStatus != FriendStatus.blocked)
        _person(
          ref,
          entry,
          friend: relationships[entry.userId],
          user: users[entry.userId],
          channelName: channelNames[entry.channelId],
          hereNow: hereNow.contains(entry.userId),
        ),
  ]);
}

RecentSquadPerson _person(
  Ref ref,
  RecentSquadEntry entry, {
  required Friend? friend,
  required db.User? user,
  required String? channelName,
  required bool hereNow,
}) {
  final String? guildId = entry.guildId;
  return RecentSquadPerson(
    entry: entry,
    hereNow: hereNow,
    name: recentSquadNameOf(<String?>[
      friend?.nickname,
      user?.globalName,
      user?.username,
      entry.name,
    ]),
    avatarUrl: FluxerMediaUrl.userAvatar(
      userId: entry.userId,
      hash: user?.avatar,
    ),
    avatarColor: user?.avatarColor,
    status: friend?.friendStatus,
    channelName: recentSquadNameOf(<String?>[channelName]),
    guildName: guildId == null
        ? null
        : recentSquadNameOf(<String?>[
            ref.watch(_guildNameProvider(guildId)).value,
          ]),
  );
}
