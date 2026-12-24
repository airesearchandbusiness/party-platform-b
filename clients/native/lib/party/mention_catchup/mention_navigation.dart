import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';

/// Whether [message] is a mention the player can be taken to: it mentions
/// them (or [alsoCounts] says it should count, as for a highlight word), it
/// is on the server (not a send still in flight or a client-only notice),
/// and they did not write it themselves.
bool isNavigableMention(
  Message message, {
  required String? currentUserId,
  bool Function(Message message)? alsoCounts,
}) =>
    (message.isMentioned || (alsoCounts?.call(message) ?? false)) &&
    !isLocalOnlyMessage(message) &&
    (currentUserId == null || message.authorId != currentUserId);

/// The id of the next mention older ([older] true) or newer than [anchorId]
/// among the loaded [messages], or null when there is none in that
/// direction in what is loaded.
///
/// With [includeAnchor] a mention at [anchorId] itself counts, which is what
/// a first press from the newest loaded message wants. A null [anchorId]
/// stands for "below everything loaded": older gives the newest mention and
/// newer gives null. [messages] may be in any order. [alsoCounts] makes
/// more messages stops, as in [isNavigableMention].
String? adjacentMentionId({
  required Iterable<Message> messages,
  required String? anchorId,
  required bool older,
  required String? currentUserId,
  bool includeAnchor = false,
  bool Function(Message message)? alsoCounts,
}) {
  String? best;
  for (final Message message in messages) {
    if (!isNavigableMention(
      message,
      currentUserId: currentUserId,
      alsoCounts: alsoCounts,
    )) {
      continue;
    }
    final String id = message.id;
    if (anchorId != null) {
      final int fromAnchor = compareSnowflakeIds(id, anchorId);
      final bool onSide = older ? fromAnchor < 0 : fromAnchor > 0;
      if (!onSide && !(includeAnchor && fromAnchor == 0)) {
        continue;
      }
    } else if (!older) {
      return null;
    }
    if (best == null) {
      best = id;
      continue;
    }
    final int fromBest = compareSnowflakeIds(id, best);
    if (older ? fromBest > 0 : fromBest < 0) {
      best = id;
    }
  }
  return best;
}

/// How many loaded mentions are both unread (newer than the read boundary
/// [ackLastMessageId]) and newer than [anchorId], the mention the player last
/// jumped to. These are the mentions still below them.
///
/// Server mentions only: highlight words do not count here, because the
/// badge built on this mirrors the server's mention count.
int unreadMentionsNewerThan({
  required Iterable<Message> messages,
  required String anchorId,
  required String? ackLastMessageId,
  required String? currentUserId,
}) {
  var count = 0;
  for (final Message message in messages) {
    if (!isNavigableMention(message, currentUserId: currentUserId) ||
        compareSnowflakeIds(message.id, anchorId) <= 0) {
      continue;
    }
    if (ackLastMessageId != null &&
        ackLastMessageId.isNotEmpty &&
        compareSnowflakeIds(message.id, ackLastMessageId) <= 0) {
      continue;
    }
    count++;
  }
  return count;
}
