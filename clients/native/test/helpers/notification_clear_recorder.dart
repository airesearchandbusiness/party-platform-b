import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';

import '../party/desktop_toasts/support/fake_windows_notifications.dart';

/// Returns the list that fills with the channels whose notifications are
/// withdrawn until the test ends.
List<String> recordNotificationClears() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final List<String> cleared = <String>[];
  debugDefaultTargetPlatformOverride = TargetPlatform.windows;
  FlutterLocalNotificationsPlatform.instance = FakeWindowsNotifications();
  LocalPushNotifications().desktopChannelToastIds =
      (String channelId, {String? upToMessageId}) {
        if (upToMessageId == null) {
          cleared.add(channelId);
        }
        return const <int>[];
      };
  addTearDown(() {
    LocalPushNotifications().desktopChannelToastIds = null;
    debugDefaultTargetPlatformOverride = null;
  });
  return cleared;
}
