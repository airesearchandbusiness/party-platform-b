import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_tracker.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';
import 'package:fluxer_app/shared/utils/display_name.dart';

/// Someone to name. `name` is what this device knows now, `storedName` what
/// it was when they were added; either can be empty.
typedef SquadAlertPerson = ({String userId, String name, String storedName});

/// The names for one alert, as stored on this device; not cleaned yet.
@immutable
final class SquadAlertNames {
  const SquadAlertNames({
    required this.people,
    required this.channelName,
    required this.guildName,
    this.storedChannelName = '',
    this.storedGuildName = '',
  });

  /// Who may be named, in the alert's order. Never empty from a directory.
  final List<SquadAlertPerson> people;
  final String channelName;
  final String guildName;
  final String storedChannelName;
  final String storedGuildName;
}

/// Finds the names for an alert and drops people it must not name.
abstract interface class SquadAlertDirectory {
  /// Null when nobody is left to name or the channel is unknown here.
  Future<SquadAlertNames?> resolve(SquadAlert alert);

  /// Which of [userIds] are bots. A voice state does not always say so.
  Future<Set<String>> botsAmong(Set<String> userIds);
}

/// Reads this device's database and nothing else: an alert must never cost a
/// request while a game runs.
class LocalSquadAlertDirectory implements SquadAlertDirectory {
  const LocalSquadAlertDirectory({
    required db.FluxerDatabase database,
    required this._readWatch,
  }) : _db = database;

  final db.FluxerDatabase _db;
  final SquadWatchList Function() _readWatch;

  static bool _isBot(db.User user) => user.bot || user.system;

  @override
  Future<Set<String>> botsAmong(Set<String> userIds) async => <String>{
    for (final db.User user in await _db.userDao.getUsersByIds(
      userIds.toList(),
    ))
      if (_isBot(user)) user.id,
  };

  @override
  Future<SquadAlertNames?> resolve(SquadAlert alert) async {
    final SquadWatchList watch = _readWatch();
    final db.Channel? channel = await _db.channelDao.getChannelById(
      alert.channelId,
    );
    if (channel == null) {
      return null;
    }
    final db.Server? guild = await _db.guildDao.getServerById(alert.guildId);
    final Map<String, db.User> users = <String, db.User>{
      for (final db.User user in await _db.userDao.getUsersByIds(alert.userIds))
        user.id: user,
    };
    final Map<String, db.Member> members = <String, db.Member>{
      for (final db.Member member in await _db.memberDao.getMembersByUserIds(
        alert.guildId,
        alert.userIds,
      ))
        member.userId: member,
    };
    final Map<String, Friend> relationships = <String, Friend>{
      for (final db.Relationship row
          in await _db.relationshipDao.getRelationships())
        row.userId: Friend.fromRow(row, users[row.userId]),
    };
    final Map<String, String> storedNames = <String, String>{
      for (final SquadWatchedPerson p in watch.people) p.userId: p.name,
    };
    final List<SquadAlertPerson> people = <SquadAlertPerson>[];
    for (final String id in alert.userIds) {
      final db.User? user = users[id];
      final Friend? relationship = relationships[id];
      final FriendStatus? status = relationship?.friendStatus;
      if (status == FriendStatus.blocked ||
          (user != null && _isBot(user)) ||
          (!alert.fromChannelWatch && status != FriendStatus.accepted)) {
        continue;
      }
      people.add((
        userId: id,
        name: resolveDisplayName(
          guildNickname: members[id]?.nick,
          friendNickname: relationship?.nickname,
          globalName: user?.globalName,
          username: user?.username ?? '',
        ),
        storedName: storedNames[id] ?? '',
      ));
    }
    if (people.isEmpty) {
      return null;
    }
    String storedChannel = '';
    String storedGuild = '';
    for (final SquadWatchedChannel c in watch.channels) {
      if (c.channelId == alert.channelId) {
        storedChannel = c.name;
        storedGuild = c.guildName;
      }
    }
    return SquadAlertNames(
      people: List<SquadAlertPerson>.unmodifiable(people),
      channelName: channel.name,
      guildName: guild?.name ?? '',
      storedChannelName: storedChannel,
      storedGuildName: storedGuild,
    );
  }
}

/// Where alerts get their names. Overridable in tests.
final Provider<SquadAlertDirectory> squadAlertDirectoryProvider =
    Provider<SquadAlertDirectory>(
      (Ref ref) => LocalSquadAlertDirectory(
        database: ref.watch(fluxerDatabaseProvider),
        readWatch: () => ref.read(squadWatchListProvider),
      ),
      name: 'squadAlertDirectory',
    );
