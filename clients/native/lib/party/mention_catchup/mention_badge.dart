import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_list.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/party/mention_catchup/mention_jump_anchor.dart';
import 'package:fluxer_app/party/mention_catchup/mention_navigation.dart';

/// The count on the jump-to-bottom button's @ badge in [channelId]; zero
/// hides the badge.
///
/// After a mention jump the player is at that mention, so only the unread
/// mentions newer than it count: once they have jumped to the last one the
/// badge goes, instead of claiming mentions that are on screen or above.
/// Otherwise (no jump since the present) it is the channel's unread mention
/// count. The list cannot say which messages are on screen after a manual
/// scroll, so the badge's label does not say where the mentions are.
int watchJumpToBottomMentionCount(WidgetRef ref, String channelId) {
  if (channelId.isEmpty) {
    return 0;
  }
  final MessageListUnreadAckFields? readState = ref
      .watch(
        // Reused on purpose: the list's read-state stream, so the badge adds
        // no second database watch.
        // ignore: invalid_use_of_visible_for_testing_member
        messageListReadStateProvider(channelId),
      )
      .asData
      ?.value;
  if (readState == null || readState.mentionCount <= 0) {
    return 0;
  }
  final String? anchorId = mentionAnchorIdIn(
    ref.watch(mentionJumpAnchorProvider),
    channelId,
  );
  if (anchorId == null) {
    return readState.mentionCount;
  }
  final List<Message> messages = ref.watch(
    chatViewModelProvider.select((ChatViewState s) => s.messages),
  );
  return unreadMentionsNewerThan(
    messages: messages,
    anchorId: anchorId,
    ackLastMessageId: readState.lastMessageId,
    currentUserId: ref.watch(currentUserIdProvider),
  );
}
