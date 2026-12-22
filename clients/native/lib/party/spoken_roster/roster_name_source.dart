import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_dart/export.dart';

/// Finds the name to say for someone in the player's call. [guildId] is null
/// or empty in a private call; [member] is what the voice event itself said
/// about the person. Null when no name is known; never the user id.
typedef RosterNameLookup =
    Future<String?> Function({
      required String userId,
      required String? guildId,
      GuildMemberResponse? member,
    });

/// Looks names up in the local database: the server nickname, the player's
/// own nickname for a friend, the display name, the username. What the
/// database lacks is filled in from the voice event. Overridden in tests.
final Provider<RosterNameLookup> rosterNameLookupProvider =
    Provider<RosterNameLookup>(
      (Ref ref) =>
          ({
            required String userId,
            required String? guildId,
            GuildMemberResponse? member,
          }) async {
            try {
              return await _lookUp(
                ref.read(fluxerDatabaseProvider),
                userId: userId,
                guildId: guildId,
                eventMember: member,
              );
            } on Object catch (error) {
              // Only the kind of error: its text could hold a name or an id.
              talker.debug(
                '[Party][SpokenRoster] No name: ${error.runtimeType}',
              );
              return null;
            }
          },
      name: 'rosterNameLookup',
    );

Future<String?> _lookUp(
  db.FluxerDatabase database, {
  required String userId,
  required String? guildId,
  required GuildMemberResponse? eventMember,
}) async {
  final db.User? user = await database.userDao.getUserById(userId);
  final db.Member? member = guildId == null || guildId.isEmpty
      ? null
      : await database.memberDao.getMemberByUserId(userId, guildId);
  final db.Relationship? friend = await database.relationshipDao
      .getRelationship(userId);
  // The SDK fills a missing user with empty strings, and someone else's
  // name would be worse than none.
  final UserPartialResponse? eventUser = eventMember?.user.id == userId
      ? eventMember?.user
      : null;
  for (final String? candidate in <String?>[
    if (member == null) eventMember?.nick else member.nick,
    friend?.nickname,
    user?.globalName,
    if (user == null) eventUser?.globalName,
    user?.username,
    eventUser?.username,
  ]) {
    final String? name = candidate?.trim();
    if (name != null && name.isNotEmpty) {
      return name;
    }
  }
  return null;
}
