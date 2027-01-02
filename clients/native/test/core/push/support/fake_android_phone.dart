import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/push/android/conversation/history.dart';

/// One notification the fake phone has on screen.
typedef PostedNotification = ({
  int id,
  String tag,
  String? payload,
  List<String> texts,
  String? subText,
});

/// Stands in for Android's side of the method channels: it keeps what is in
/// the notification shade and every call Party made.
class FakeAndroidPhone {
  FakeAndroidPhone._(this.directory);

  final Directory directory;
  final List<PostedNotification> shade = <PostedNotification>[];
  final List<Map<Object?, Object?>> replies = <Map<Object?, Object?>>[];
  final List<MethodCall> nativeCalls = <MethodCall>[];

  /// When true, taking a notification away fails.
  bool failCancels = false;

  static const MethodChannel _plugin = MethodChannel(
    'dexterous.com/flutter/local_notifications',
  );
  static const MethodChannel _native = MethodChannel(
    'fluxer_app/android_notifications',
  );
  static const MethodChannel _reply = MethodChannel(
    'fluxer_app/notification_reply',
  );
  static const MethodChannel _paths = MethodChannel(
    'plugins.flutter.io/path_provider',
  );

  /// Installs the phone for the current test.
  static Future<FakeAndroidPhone> install() async {
    final TestDefaultBinaryMessenger messenger =
        TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
    final Directory directory = await Directory.systemTemp.createTemp(
      'fluxer_android_phone_',
    );
    final FakeAndroidPhone phone = FakeAndroidPhone._(directory);
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    AndroidPushConversationHistoryStore.testRoot = directory;
    messenger
      ..setMockMethodCallHandler(_plugin, phone._onPlugin)
      ..setMockMethodCallHandler(_native, (MethodCall call) async {
        phone.nativeCalls.add(call);
        return call.method == 'publishConversationShortcut' ? true : null;
      })
      ..setMockMethodCallHandler(_reply, (MethodCall call) async {
        phone.replies.add(call.arguments as Map<Object?, Object?>);
        return true;
      })
      ..setMockMethodCallHandler(
        _paths,
        (MethodCall call) async => directory.path,
      );
    addTearDown(() async {
      for (final MethodChannel channel in <MethodChannel>[
        _plugin,
        _native,
        _reply,
        _paths,
      ]) {
        messenger.setMockMethodCallHandler(channel, null);
      }
      AndroidPushConversationHistoryStore.testRoot = null;
      debugDefaultTargetPlatformOverride = null;
      await directory.delete(recursive: true);
    });
    return phone;
  }

  /// Stores [names] (user id to display name) as accounts on the phone.
  Future<void> storeAccounts(Map<String, String> names) async {
    final FluxerDatabase database = FluxerDatabase.shortLived();
    try {
      for (final MapEntry<String, String> entry in names.entries) {
        await database.authSessionDao.saveSessionMetadata(
          userId: entry.key,
          username: entry.value,
        );
      }
    } finally {
      await database.close();
    }
  }

  PostedNotification shown(String userId) => shade.singleWhere(
    (PostedNotification posted) =>
        posted.payload?.contains('"target_user_id":"$userId"') ?? false,
  );

  Future<Object?> _onPlugin(MethodCall call) async {
    switch (call.method) {
      case 'initialize':
        return true;
      case 'show':
        final Map<Object?, Object?> arguments =
            call.arguments as Map<Object?, Object?>;
        final Map<Object?, Object?> details =
            arguments['platformSpecifics']! as Map<Object?, Object?>;
        final Map<Object?, Object?> style =
            details['styleInformation']! as Map<Object?, Object?>;
        final int id = arguments['id']! as int;
        final String tag = details['tag'] as String? ?? '';
        _remove(id, tag);
        shade.add((
          id: id,
          tag: tag,
          payload: arguments['payload'] as String?,
          texts: <String>[
            for (final Object? message
                in style['messages'] as List<Object?>? ?? const <Object?>[])
              (message! as Map<Object?, Object?>)['text']! as String,
          ],
          subText: details['subText'] as String?,
        ));
      case 'cancel':
        if (failCancels) {
          throw PlatformException(code: 'cancel');
        }
        final Map<Object?, Object?> arguments =
            call.arguments as Map<Object?, Object?>;
        _remove(arguments['id']! as int, arguments['tag'] as String? ?? '');
      case 'getActiveNotifications':
        return <Map<String, Object?>>[
          for (final PostedNotification posted in shade)
            <String, Object?>{'id': posted.id, 'tag': posted.tag},
        ];
      case 'getNotificationChannels':
        return <Map<String, Object?>>[];
    }
    return null;
  }

  void _remove(int id, String tag) => shade.removeWhere(
    (PostedNotification posted) => posted.id == id && posted.tag == tag,
  );
}
