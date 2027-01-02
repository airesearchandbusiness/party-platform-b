import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/push_message.dart';
import 'package:fluxer_app/core/push/services/apple_push_service.dart';

import 'support/fake_android_phone.dart';

const Map<String, String> _payload = <String, String>{
  'channel_id': '500',
  'guild_id': '900',
  'message_id': '1001',
  'notification_tag': 'channel:500',
  'url': '/channels/900/500/1001',
  'target_user_id': '11',
};

void main() {
  test(
    'an Android reply carries what its failure notice has to open',
    () async {
      final FakeAndroidPhone phone = await FakeAndroidPhone.install();
      await LocalPushNotifications().showPushMessage(
        PushMessage(
          id: '1001',
          title: 'Ada (#general, Squad)',
          body: 'hi',
          payload: Map<String, String>.of(_payload),
        ),
      );
      final Object? payload = phone.replies.single['payload'];
      expect(payload, phone.shade.single.payload);
      expect(
        jsonDecode(payload! as String),
        allOf(
          containsPair('url', '/channels/900/500/1001'),
          containsPair('target_user_id', '11'),
        ),
      );
    },
  );

  test('a failed iOS reply keeps the text and opens the channel', () async {
    final TestDefaultBinaryMessenger messenger =
        TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
    const MethodChannel plugin = MethodChannel(
      'dexterous.com/flutter/local_notifications',
    );
    const MethodChannel apple = MethodChannel('fluxer_app/apple_push');
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    IOSFlutterLocalNotificationsPlugin.registerWith();
    final List<Map<Object?, Object?>> shown = <Map<Object?, Object?>>[];
    messenger
      ..setMockMethodCallHandler(plugin, (MethodCall call) async {
        if (call.method == 'show') {
          shown.add(call.arguments as Map<Object?, Object?>);
        }
        return call.method == 'initialize' ? true : null;
      })
      ..setMockMethodCallHandler(apple, (MethodCall call) async => null);
    addTearDown(() {
      messenger
        ..setMockMethodCallHandler(plugin, null)
        ..setMockMethodCallHandler(apple, null);
      debugDefaultTargetPlatformOverride = null;
    });

    await ApplePushService.installReplyHandler();
    // No account is stored, so neither reply can be sent.
    for (final String text in <String>['push B now', 'or wait']) {
      await messenger.handlePlatformMessage(
        apple.name,
        apple.codec.encodeMethodCall(
          MethodCall('sendNotificationReply', <String, Object>{
            'text': text,
            'payload': _payload,
          }),
        ),
        (_) {},
      );
    }

    expect(shown.map((Map<Object?, Object?> call) => call['body']), <Matcher>[
      endsWith('\npush B now'),
      endsWith('\nor wait'),
    ]);
    expect(
      shown.map((Map<Object?, Object?> call) => call['id']).toSet(),
      hasLength(2),
      reason: 'the second must not replace the first text',
    );
    for (final Map<Object?, Object?> call in shown) {
      expect(jsonDecode(call['payload']! as String), _payload);
    }
  });
}
