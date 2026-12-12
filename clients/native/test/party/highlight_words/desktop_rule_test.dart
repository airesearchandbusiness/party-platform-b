import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/notifications/desktop_message_notification_binding.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_dart/export.dart';

MessageResponseSchema _message() =>
    MessageResponseSchema.fromJson(<String, Object?>{
      'id': '1000000000000000001',
      'channel_id': 'c1',
      'author': <String, Object?>{
        'id': 'other',
        'username': 'user-other',
        'discriminator': '0001',
        'flags': 0,
      },
      'content': 'tank?',
      'timestamp': '2020-01-01T00:00:00.000Z',
      'type': 0,
      'flags': 0,
      'pinned': false,
      'mention_everyone': false,
      'tts': false,
      'mentions': <Object?>[],
      'mention_roles': <Object?>[],
    });

const MessagePersistSnapshot _onlyMentions = MessagePersistSnapshot(
  mentionsCurrentUser: false,
  isDm: false,
  acknowledgedByGateway: false,
  notificationLevel: UserNotificationSettings.onlyMentions,
);

bool _show({required bool highlighted, bool selfIsDnd = false}) =>
    shouldShowDesktopMessageNotification(
      message: _message(),
      snapshot: _onlyMentions,
      currentUserId: 'me',
      blockedUserIds: const <String>{},
      selfIsDnd: selfIsDnd,
      popupsEnabled: true,
      windowFocused: false,
      activeChannelId: null,
      highlighted: highlighted,
    );

void main() {
  test('an "Only @mentions" channel shows a highlighted message', () {
    expect(_show(highlighted: false), isFalse);
    expect(_show(highlighted: true), isTrue);
  });

  test('DND still blocks a highlighted message', () {
    expect(_show(highlighted: true, selfIsDnd: true), isFalse);
  });
}
