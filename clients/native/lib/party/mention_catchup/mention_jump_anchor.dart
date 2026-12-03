import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The mention the player last jumped to, and the channel it is in.
typedef MentionJumpAnchor = ({String channelId, String messageId});

final NotifierProvider<MentionJumpAnchorNotifier, MentionJumpAnchor?>
mentionJumpAnchorProvider =
    NotifierProvider<MentionJumpAnchorNotifier, MentionJumpAnchor?>(
      MentionJumpAnchorNotifier.new,
    );

/// Where the player is in the mention trail: the mention they last jumped to,
/// or null when they are back at the present (or never jumped).
///
/// Repeated mention keys step from it, and the jump-to-bottom badge counts
/// only the unread mentions newer than it. Anything that takes the player
/// somewhere else on purpose (jump to present, jump to first unread, another
/// channel) clears it, so the next press starts from where they are.
class MentionJumpAnchorNotifier extends Notifier<MentionJumpAnchor?> {
  @override
  MentionJumpAnchor? build() => null;

  void set({required String channelId, required String messageId}) =>
      state = (channelId: channelId, messageId: messageId);

  void clear() {
    if (state != null) {
      state = null;
    }
  }
}

/// The anchored message id when [anchor] belongs to [channelId], else null.
String? mentionAnchorIdIn(MentionJumpAnchor? anchor, String channelId) =>
    anchor != null && anchor.channelId == channelId ? anchor.messageId : null;
