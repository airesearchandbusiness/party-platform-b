import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart'
    show ProviderFamily, StreamProviderFamily;
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_text.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart';

/// The signed-in account, or null; watched so an account switch is noticed.
final Provider<String?> teamPickerAccountProvider = Provider<String?>(
  (Ref ref) => accountUserIdOrNull(ref, watch: true),
  name: 'teamPickerAccount',
);

/// What everyone in the call can see of a person.
typedef TeamPickerName = ({String name, String? avatarUrl, bool isBot});

/// The people whose names are looked up: a server (null in a DM or group
/// call) and [voiceParticipantUserIdsKey] of their user ids.
typedef TeamPickerNamesKey = ({String? guildId, String idsKey});

/// Names and avatars by user id. A user missing from the map is not stored on
/// this device yet and appears once their row arrives. The private nicknames
/// a player gives friends are never used: they would leak into a post.
final StreamProviderFamily<Map<String, TeamPickerName>, TeamPickerNamesKey>
teamPickerNamesProvider = StreamProvider.autoDispose
    .family<Map<String, TeamPickerName>, TeamPickerNamesKey>(
      (Ref ref, TeamPickerNamesKey key) {
        final List<String> ids = key.idsKey.split(',');
        final db.FluxerDatabase database = ref.watch(fluxerDatabaseProvider);
        return database.userDao
            .watchUsersByIds(ids)
            .asyncMap((List<db.User> users) async {
              final String? guildId = key.guildId;
              final List<db.Member> members = guildId == null
                  ? const <db.Member>[]
                  : await database.memberDao.getMembersByUserIds(guildId, ids);
              final Map<String, db.Member> memberById = <String, db.Member>{
                for (final db.Member member in members) member.userId: member,
              };
              return <String, TeamPickerName>{
                for (final db.User user in users)
                  user.id: _nameOf(user, memberById[user.id], guildId),
              };
            })
            .distinct(mapEquals);
      },
      // A failed lookup stays failed until the player presses Retry.
      retry: (int retryCount, Object error) => null,
      name: 'teamPickerNames',
    );

TeamPickerName _nameOf(db.User user, db.Member? member, String? guildId) {
  final GuildUserDisplay display = resolveGuildUserDisplayFromRows(
    user: user,
    member: member,
    guildId: guildId,
  );
  return (
    name: display.displayName,
    avatarUrl: display.avatarUrl,
    isBot: display.isBot,
  );
}

/// The last names seen while the picker is open. When someone joins, the
/// lookup starts again for the new set of people; until it answers, everyone
/// already listed keeps their name and tick.
final ProviderFamily<Map<String, TeamPickerName>, String?> _seenNamesProvider =
    Provider.autoDispose.family<Map<String, TeamPickerName>, String?>(
      (Ref ref, String? guildId) => <String, TeamPickerName>{},
      name: 'teamPickerSeenNames',
    );

enum TeamPickerNamesStatus { ready, loading, failed }

@immutable
final class TeamPickerRoster {
  const TeamPickerRoster({
    this.people = const <TeamPickerPerson>[],
    this.names = TeamPickerNamesStatus.ready,
    this.namesKey,
  });

  /// Everyone in the call once, by name; people without a name come last.
  final List<TeamPickerPerson> people;

  /// Whether names are still missing, and why.
  final TeamPickerNamesStatus names;

  /// What to look up again when the names failed.
  final TeamPickerNamesKey? namesKey;

  @override
  bool operator ==(Object other) =>
      other is TeamPickerRoster &&
      other.names == names &&
      other.namesKey == namesKey &&
      listEquals(other.people, people);

  @override
  int get hashCode => Object.hash(names, namesKey, Object.hashAll(people));
}

String _idsKey(List<VoiceState> states) => voiceParticipantUserIdsKey(<String>{
  for (final VoiceState state in states) state.userId,
});

/// The people in [TeamPickerCall], live. Empty for any account but the call's
/// own. Muting, cameras and speaking change nothing here.
final ProviderFamily<TeamPickerRoster, TeamPickerCall>
teamPickerRosterProvider = Provider.autoDispose
    .family<TeamPickerRoster, TeamPickerCall>((Ref ref, TeamPickerCall call) {
      // First, because the voice state providers throw when signed out.
      if (ref.watch(teamPickerAccountProvider) != call.accountUserId) {
        return const TeamPickerRoster();
      }
      final String? guildId = call.guildId;
      final String idsKey = guildId == null
          ? ref.watch(
              voiceStatesInPrivateChannelProvider(
                call.channelId,
              ).select(_idsKey),
            )
          : ref.watch(
              voiceStatesInChannelProvider(
                guildId,
                call.channelId,
              ).select(_idsKey),
            );
      if (idsKey.isEmpty) {
        return const TeamPickerRoster();
      }
      final TeamPickerNamesKey namesKey = (guildId: guildId, idsKey: idsKey);
      final Map<String, TeamPickerName> seen = ref.watch(
        _seenNamesProvider(guildId),
      );
      final AsyncValue<Map<String, TeamPickerName>> lookup = ref.watch(
        teamPickerNamesProvider(namesKey),
      );
      final Map<String, TeamPickerName>? found = lookup.value;
      if (found != null) {
        seen.addAll(found);
      }
      final List<TeamPickerPerson> people = <TeamPickerPerson>[
        for (final String id in idsKey.split(','))
          _person(id, found?[id] ?? seen[id]),
      ]..sort(_byName);
      final bool complete = people.every((TeamPickerPerson p) => p.hasName);
      return TeamPickerRoster(
        people: List<TeamPickerPerson>.unmodifiable(people),
        namesKey: namesKey,
        names: complete || (lookup.hasValue && !lookup.hasError)
            ? TeamPickerNamesStatus.ready
            : lookup.hasError
            ? TeamPickerNamesStatus.failed
            : TeamPickerNamesStatus.loading,
      );
    }, name: 'teamPickerRoster');

TeamPickerPerson _person(String userId, TeamPickerName? found) {
  final String name = cleanPickerText(
    found?.name ?? '',
    maxCharacters: kTeamPickerMaxNameCharacters,
  );
  return TeamPickerPerson(
    id: 'user:$userId',
    name: name,
    avatarUrl: found?.avatarUrl,
    isGuest: false,
    isBot: found?.isBot ?? false,
    hasName: name.isNotEmpty,
  );
}

int _byName(TeamPickerPerson a, TeamPickerPerson b) {
  if (a.hasName != b.hasName) {
    return a.hasName ? -1 : 1;
  }
  final int byName = a.name.toLowerCase().compareTo(b.name.toLowerCase());
  return byName != 0 ? byName : comparePickerIds(a.id, b.id);
}
