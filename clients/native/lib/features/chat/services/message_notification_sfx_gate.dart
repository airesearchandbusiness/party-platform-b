import 'package:fluxer_app/features/channels/data/unread_settings_resolver.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_type_utils.dart';
import 'package:fluxer_dart/export.dart';

class MessageNotificationSfxDeduper {
  MessageNotificationSfxDeduper({required this._capacity});

  final int _capacity;
  final List<String> _order = <String>[];
  final Set<String> _set = <String>{};

  void mark(String id) {
    if (_set.contains(id)) {
      return;
    }
    _set.add(id);
    _order.add(id);
    while (_order.length > _capacity) {
      final String removed = _order.removeAt(0);
      _set.remove(removed);
    }
  }

  bool claim(String id) {
    if (_set.contains(id)) {
      return false;
    }
    mark(id);
    return true;
  }

  void release(String id) {
    if (!_set.remove(id)) {
      return;
    }
    _order.remove(id);
  }
}

enum MessageNotificationSfxClipKind {
  message,
  directMessage,
  sameChannelMessage,

  /// Party: a guild message that @mentions the player by name (not a role
  /// or @everyone), so it sounds different from chatter.
  mention,
}

extension MessageNotificationSfxClipKindX on MessageNotificationSfxClipKind {
  String get soundSettingsKey => switch (this) {
    MessageNotificationSfxClipKind.message => kSoundTypeMessage,
    MessageNotificationSfxClipKind.directMessage => kSoundTypeDirectMessage,
    MessageNotificationSfxClipKind.sameChannelMessage =>
      kSoundTypeSameChannelMessage,
    MessageNotificationSfxClipKind.mention => kSoundTypeMention,
  };
}

class MessageNotificationSfxPlayRequest {
  const MessageNotificationSfxPlayRequest({required this.clipKind});

  final MessageNotificationSfxClipKind clipKind;
}

class FluxerMessageNotificationSfxEvaluator {
  static Future<MessageNotificationSfxPlayRequest?> evaluateFromSnapshot({
    required MessageResponseSchema message,
    required MessagePersistSnapshot snapshot,
    required String currentUserId,
    required Set<String> blockedUserIds,
    required bool selfIsDnd,
    required MessageNotificationSfxDeduper deduper,
    required bool foreground,
    required bool viewingChannel,
    required bool hasObscuringOverlay,
    // Party: the message holds one of the player's highlight words
    // (lib/party/highlight_words), so it counts as an @mention.
    bool highlighted = false,
  }) {
    return const FluxerMessageNotificationSfxEvaluator().resolveFromSnapshot(
      message: message,
      snapshot: snapshot,
      currentUserId: currentUserId,
      blockedUserIds: blockedUserIds,
      selfIsDnd: selfIsDnd,
      deduper: deduper,
      foreground: foreground,
      viewingChannel: viewingChannel,
      hasObscuringOverlay: hasObscuringOverlay,
      highlighted: highlighted,
    );
  }

  const FluxerMessageNotificationSfxEvaluator();

  Future<MessageNotificationSfxPlayRequest?> resolveFromSnapshot({
    required MessageResponseSchema message,
    required MessagePersistSnapshot snapshot,
    required String currentUserId,
    required Set<String> blockedUserIds,
    required bool selfIsDnd,
    required MessageNotificationSfxDeduper deduper,
    required bool foreground,
    required bool viewingChannel,
    required bool hasObscuringOverlay,
    // Party: see evaluateFromSnapshot.
    bool highlighted = false,
  }) async {
    if (!isNotifiableMessageAuthor(
      message: message,
      currentUserId: currentUserId,
      blockedUserIds: blockedUserIds,
    )) {
      return null;
    }
    if (!foreground) {
      return null;
    }
    // Party: same rule as mentionsUserDirectly in party/triage, plus
    // highlight words. Computed first so an @me in the open channel still
    // sounds like a mention.
    final bool mentionsMe =
        !snapshot.isDm &&
        (message.mentions.any(
              (UserPartialResponse u) => u.id == currentUserId,
            ) ||
            highlighted);
    final bool isFocusedViewingChannel = viewingChannel && !hasObscuringOverlay;
    if (isFocusedViewingChannel) {
      if (!deduper.claim(message.id)) {
        return null;
      }
      return MessageNotificationSfxPlayRequest(
        clipKind: mentionsMe && !selfIsDnd
            ? MessageNotificationSfxClipKind.mention
            : MessageNotificationSfxClipKind.sameChannelMessage,
      );
    }
    if (!deduper.claim(message.id)) {
      return null;
    }
    if (!passesMessageNotificationRules(
      message: message,
      snapshot: snapshot,
      selfIsDnd: selfIsDnd,
      highlighted: highlighted,
    )) {
      deduper.release(message.id);
      return null;
    }
    if (snapshot.isDm) {
      return const MessageNotificationSfxPlayRequest(
        clipKind: MessageNotificationSfxClipKind.directMessage,
      );
    }
    return MessageNotificationSfxPlayRequest(
      clipKind: mentionsMe
          ? MessageNotificationSfxClipKind.mention
          : MessageNotificationSfxClipKind.message,
    );
  }
}

bool isNotifiableMessageAuthor({
  required MessageResponseSchema message,
  required String currentUserId,
  required Set<String> blockedUserIds,
}) {
  if (message.author.id == currentUserId) {
    return false;
  }
  return !blockedUserIds.contains(message.author.id);
}

bool passesMessageNotificationRules({
  required MessageResponseSchema message,
  required MessagePersistSnapshot snapshot,
  required bool selfIsDnd,
  // Party: a highlight word counts as a mention for "Only @mentions".
  bool highlighted = false,
}) {
  if (selfIsDnd) {
    return false;
  }
  if ((message.flags & messageFlagSuppressNotifications) != 0) {
    return false;
  }
  if (snapshot.isChannelMuted) {
    return false;
  }
  return shouldNotifyMessageBasedOnSettings(
    level: snapshot.notificationLevel ?? UserNotificationSettings.allMessages,
    isMentioned: snapshot.mentionsCurrentUser || highlighted,
    isPrivateChannel: snapshot.isDm,
    isPrivateChannelMuted: false,
  );
}
