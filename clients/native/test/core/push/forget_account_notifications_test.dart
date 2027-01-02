import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/account/lifecycle.dart';
import 'package:fluxer_app/core/push/android/conversation/history.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/notification/ids.dart';
import 'package:fluxer_app/core/push/push_message.dart';

import 'support/fake_android_phone.dart';

const String _main = '11';
const String _alt = '22';

Map<String, String> _payload(String userId, String messageId, String channel) =>
    <String, String>{
      'channel_id': channel,
      'message_id': messageId,
      'notification_tag': 'channel:$channel',
      'target_user_id': userId,
    };

Future<void> _push(String userId, String messageId, {String channel = '500'}) =>
    LocalPushNotifications().showPushMessage(
      PushMessage(
        id: messageId,
        title: 'Ada',
        body: 'secret of $userId',
        payload: _payload(userId, messageId, channel),
      ),
    );

final Provider<Ref> _ref = Provider<Ref>((Ref ref) => ref);

Future<void> _forget(String userId) {
  final ProviderContainer container = ProviderContainer();
  addTearDown(container.dispose);
  return PushAccountLifecycle.forgetStoredAccount(container.read(_ref), userId);
}

void main() {
  late FakeAndroidPhone phone;

  setUp(() async {
    phone = await FakeAndroidPhone.install();
    await phone.storeAccounts(<String, String>{_main: 'Main', _alt: 'Alt'});
  });

  String history() => File(
    '${phone.directory.path}/push_conversation_history.json',
  ).readAsStringSync();

  Future<void> addOldConversation(String userId, String channel) async {
    final String tag = 'channel:$channel';
    await AndroidPushConversationHistoryStore.appendLine(
      conversationTag: tag,
      line: PushConversationLine(
        messageId: '1',
        senderName: 'Ada',
        senderKey: 'ada',
        body: 'secret of $userId',
        timestampMs: 1,
      ),
      payload: _payload(userId, '1', channel),
    );
    phone.shade.add((
      id: pushGroupSummaryNotificationId(tag),
      tag: tag,
      payload: null,
      texts: const <String>[],
      subText: null,
    ));
  }

  test('removing an account takes its messages off the phone', () async {
    await _push(_main, '1001');
    await _push(_alt, '1001');
    await _push(_alt, '1002', channel: '600');

    await _forget(_alt);

    expect(phone.shade.single, phone.shown(_main));
    expect(history(), isNot(contains('secret of $_alt')));
    expect(history(), contains('secret of $_main'));
    final MethodCall shortcuts = phone.nativeCalls.singleWhere(
      (MethodCall call) => call.method == 'removeAccountShortcuts',
    );
    expect(shortcuts.arguments, <String, Object>{
      'userId': _alt,
      'keepIds': <String>[phone.shown(_main).tag],
    });
  });

  test('what an earlier version left goes too', () async {
    await addOldConversation(_alt, '700');
    await addOldConversation(_main, '701');

    await _forget(_alt);

    expect(phone.shade.single.tag, 'channel:701');
    expect(history(), isNot(contains('secret of $_alt')));
  });

  test('a notification missing from the history goes too', () async {
    await _push(_alt, '1001');
    const String failedReply = 'fluxer_reply_failed:channel:500:user:$_alt';
    phone.shade.add((
      id: 5,
      tag: failedReply,
      payload: null,
      texts: const <String>[],
      subText: null,
    ));
    await AndroidPushConversationHistoryStore.clearAll();

    await _forget(_alt);

    expect(phone.shade, isEmpty);
  });

  test('a push still loading when the account goes is not shown', () async {
    final Future<void> loading = _push(_alt, '1001');
    await _forget(_alt);
    await loading;
    expect(phone.shade, isEmpty);

    await _push(_alt, '1002');
    expect(phone.shade, hasLength(1), reason: 'signed in again');
  });

  test('a failure does not stop the account from being removed', () async {
    await _push(_alt, '1001');
    phone.failCancels = true;
    await _forget(_alt);
    expect(history(), isNot(contains('secret of $_alt')));
  });
}
