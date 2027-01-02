import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/push/android/conversation/history.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/notification/clear.dart';
import 'package:fluxer_app/core/push/notification/ids.dart';
import 'package:fluxer_app/core/push/push_message.dart';

import 'package:fluxer_app/features/channels/data/read_state_repository.dart';
import 'package:fluxer_app/features/guilds/data/guild_repository.dart';
import 'package:fluxer_dart/export.dart' show FluxerClient;

import '../../helpers/open_test_database.dart';
import 'support/fake_android_phone.dart';

const String _channel = '500';
const String _main = '11';
const String _alt = '22';

Map<String, String> _payload(
  String? userId,
  String messageId, {
  String channelId = _channel,
}) => <String, String>{
  'channel_id': channelId,
  'guild_id': '900',
  'message_id': messageId,
  'notification_tag': 'channel:$channelId',
  'url': '/channels/900/$channelId/$messageId',
  'target_user_id': ?userId,
};

Future<void> _push(
  String? userId,
  String messageId, {
  String channelId = _channel,
}) => LocalPushNotifications().showPushMessage(
  PushMessage(
    id: messageId,
    title: 'Ada (#general, Squad)',
    body: 'text $messageId',
    payload: _payload(userId, messageId, channelId: channelId),
  ),
);

Future<void> _clear(String? userId, String messageId) =>
    PushNotificationClear.handleClearPayload(<String, String>{
      'type': 'notification_clear',
      'channel_id': _channel,
      'message_id': messageId,
      'notification_tag': 'channel:$_channel',
      'target_user_id': ?userId,
    });

void main() {
  late FakeAndroidPhone phone;

  setUp(() async {
    phone = await FakeAndroidPhone.install();
  });

  group('two accounts in one channel', () {
    setUp(() async {
      await phone.storeAccounts(<String, String>{_main: 'Main', _alt: 'Alt'});
      await _push(_main, '1001');
      await _push(_alt, '1001');
      await _push(_alt, '1002');
    });

    test('each has its own notification, lines and name', () {
      expect(phone.shade, hasLength(2));
      expect(phone.shown(_main).texts, <String>['text 1001']);
      expect(phone.shown(_alt).texts, <String>['text 1001', 'text 1002']);
      expect(phone.shown(_main).subText, 'Main');
      expect(phone.shown(_alt).subText, 'Alt');
    });

    test('a reply goes out from the account it is typed under', () {
      for (final String userId in <String>[_main, _alt]) {
        final PostedNotification posted = phone.shown(userId);
        expect(
          phone.replies
              .where(
                (Map<Object?, Object?> reply) =>
                    reply['id'] == posted.id && reply['tag'] == posted.tag,
              )
              .map((Map<Object?, Object?> reply) => reply['userId'])
              .toSet(),
          <String>{userId},
        );
      }
    });

    test('reading it on one account keeps the other notification', () async {
      await _clear(_main, '1002');
      expect(phone.shade, hasLength(1));
      expect(phone.shown(_alt).texts, <String>['text 1001', 'text 1002']);

      await _clear(_alt, '1001');
      expect(phone.shown(_alt).texts, <String>['text 1002']);
      expect(phone.shown(_alt).subText, 'Alt');

      await _clear(_alt, '1002');
      expect(phone.shade, isEmpty);
    });

    test('a deleted message leaves both notifications', () async {
      await LocalPushNotifications().removeMessagesForChannel(
        _channel,
        <String>{'1001'},
      );
      expect(phone.shade, hasLength(1));
      expect(phone.shown(_alt).texts, <String>['text 1002']);
    });
  });

  test('a channel read on one account still notifies the other', () async {
    const String channel = '501';
    PushNotificationClear.debugIsAndroid = true;
    addTearDown(() => PushNotificationClear.debugIsAndroid = null);
    await PushNotificationClear.cancelForChannel(
      channel,
      userId: _main,
      upToMessageId: '1005',
    );
    expect(phone.nativeCalls.single.method, 'cancelForChannel');
    expect(phone.nativeCalls.single.arguments, <String, String>{
      'channelId': channel,
      'messageId': '1005',
      'userId': _main,
    });

    await _push(_main, '1003', channelId: channel);
    expect(phone.shade, isEmpty, reason: 'already read on this account');
    await _push(_alt, '1003', channelId: channel);
    expect(phone.shown(_alt).texts, <String>['text 1003']);
  });

  test('reading or leaving in the app clears for the active account', () async {
    PushNotificationClear.debugIsAndroid = true;
    addTearDown(() => PushNotificationClear.debugIsAndroid = null);
    final FluxerDatabase db = openTestDatabase();
    await db.authSessionDao.saveSessionMetadata(userId: _alt);
    await db.guildDao.upsertServer(
      ServersCompanion.insert(id: '901', name: 'Squad'),
    );
    await db.channelDao.upsertChannels(<ChannelsCompanion>[
      ChannelsCompanion.insert(id: '503', guildId: '901', name: 'general'),
    ]);

    final FluxerClient client = FluxerClient(Dio());
    await ReadStateRepository(client, db).applyLocalAckUpTo('502', '1001');
    await GuildRepository(client, db).removeGuildLocally('901');
    await pumpEventQueue();

    expect(
      <String, Object?>{
        for (final MethodCall call in phone.nativeCalls)
          (call.arguments as Map<Object?, Object?>)['channelId']! as String:
              (call.arguments as Map<Object?, Object?>)['userId'],
      },
      <String, String>{'502': _alt, '503': _alt},
    );
  });

  test('one stored account is not named', () async {
    await phone.storeAccounts(<String, String>{_main: 'Main'});
    await _push(_main, '1001');
    expect(phone.shown(_main).subText, isNull);
  });

  test('reading a channel clears the notification an earlier version '
      'left', () async {
    const String oldTag = 'channel:$_channel';
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: oldTag,
      line: const PushConversationLine(
        messageId: '1001',
        senderName: 'Ada',
        senderKey: 'ada',
        body: 'old',
        timestampMs: 1,
      ),
      payload: _payload(_main, '1001'),
    );
    phone.shade.add((
      id: pushGroupSummaryNotificationId(oldTag),
      tag: oldTag,
      payload: null,
      texts: <String>['old'],
      subText: null,
    ));
    await _push(_main, '1002');
    expect(phone.shade, hasLength(2));

    await _clear(_main, '1002');
    expect(phone.shade, isEmpty);
    expect(await AndroidPushConversationHistoryStore.readState(oldTag), isNull);
  });

  test('a push that names no account is shown and cleared', () async {
    await _push(null, '1001');
    expect(phone.shade.single.tag, 'channel:$_channel');
    await _clear(null, '1001');
    expect(phone.shade, isEmpty);
  });
}
