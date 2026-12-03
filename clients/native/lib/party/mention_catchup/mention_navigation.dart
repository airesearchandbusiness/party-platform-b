import 'package:fluxer_app/features/channels/data/read_state_utils.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';

/// Whether [message] is a mention the player can be taken to: it mentions
/// them, it is on the server (not a send still in flight or a client-only
/// notice), and they did not write it themselves.
bool isNavigableMention(Message message, {required String? currentUserId}) =>
    message.isMentioned &&
    !isLocalOnlyMessage(message) &&
    (currentUserId == null || message.authorId != currentUserId);

/// The id of the next mention older ([older] true) or newer than [anchorId]
/// among the loaded [messages], or null when there is none in that
/// direction in what is loaded.
///
/// With [includeAnchor] a mention at [anchorId] itself counts, which is what
/// a first press from the newest loaded message wants. A null [anchorId]
/// stands for "below everything loaded": older gives the newest mention and
/// newer gives null. [messages] may be in any order.
String? adjacentMentionId({
  required Iterable<Message> messages,
  required String? anchorId,
  required bool older,
  required String? currentUserId,
  bool includeAnchor = false,
}) {
  String? best;
  for (final Message message in messages) {
    if (!isNavigableMention(message, currentUserId: currentUserId)) {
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

/// The id of the oldest loaded mention after the read boundary
/// [ackLastMessageId], or null when no unread mention is loaded (or the
/// boundary is unknown).
String? oldestUnreadMentionId({
  required Iterable<Message> messages,
  required String? ackLastMessageId,
  required String? currentUserId,
}) {
  if (ackLastMessageId == null || ackLastMessageId.isEmpty) {
    return null;
  }
  return adjacentMentionId(
    messages: messages,
    anchorId: ackLastMessageId,
    older: false,
    currentUserId: currentUserId,
  );
}
