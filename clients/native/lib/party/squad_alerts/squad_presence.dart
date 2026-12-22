import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';
import 'package:fluxer_dart/gateway.dart';

/// One person in one server voice channel, however many devices they use.
@immutable
final class SquadSeat {
  const SquadSeat({
    required this.userId,
    required this.guildId,
    required this.channelId,
  });

  final String userId;
  final String guildId;
  final String channelId;

  @override
  bool operator ==(Object other) =>
      other is SquadSeat &&
      other.userId == userId &&
      other.guildId == guildId &&
      other.channelId == channelId;

  @override
  int get hashCode => Object.hash(userId, guildId, channelId);

  @override
  String toString() => 'SquadSeat($userId in $guildId/$channelId)';
}

/// The seats [watch] cares about: those of watched people anywhere, and
/// everyone in a watched channel. The player, bots and direct calls (which
/// ring already) are left out.
Set<SquadSeat> squadSeats(
  Iterable<VoiceState> states, {
  required SquadWatchList watch,
  required String selfUserId,
}) {
  final Set<String> people = <String>{
    for (final SquadWatchedPerson p in watch.people) p.userId,
  };
  final Set<String> channels = <String>{
    for (final SquadWatchedChannel c in watch.channels) c.channelId,
  };
  final Set<SquadSeat> seats = <SquadSeat>{};
  for (final VoiceState state in states) {
    final String? guildId = state.guildId;
    final String? channelId = state.channelId;
    if (state.userId == selfUserId ||
        guildId == null ||
        guildId.isEmpty ||
        channelId == null ||
        channelId.isEmpty ||
        (state.member?.user.bot ?? false)) {
      continue;
    }
    if (people.contains(state.userId) || channels.contains(channelId)) {
      seats.add(
        SquadSeat(userId: state.userId, guildId: guildId, channelId: channelId),
      );
    }
  }
  return seats;
}
