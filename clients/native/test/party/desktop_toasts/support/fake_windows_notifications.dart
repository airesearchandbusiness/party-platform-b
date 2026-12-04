import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' show TZDateTime;

/// One `show` the fake saw.
typedef FakeShown = ({
  int id,
  String? title,
  String? body,
  String? payload,
  WindowsNotificationDetails? details,
});

/// One `updateBindings` the fake saw.
typedef FakeUpdate = ({int id, Map<String, String> bindings});

/// Stands in for the Windows notification plugin (tests run on Linux with
/// the target platform overridden to Windows). Records every call and never
/// opens the native library: the real class opens its DLL on construction,
/// so this implements its interface instead of extending it.
class FakeWindowsNotifications extends FlutterLocalNotificationsPlatform
    implements FlutterLocalNotificationsWindows {
  final List<FakeShown> shown = <FakeShown>[];
  final List<FakeUpdate> updates = <FakeUpdate>[];
  final List<int> cancelled = <int>[];

  /// Ids of notifications on screen: shown, not cancelled.
  final Set<int> live = <int>{};

  /// The response callback the app registered.
  DidReceiveNotificationResponseCallback? onResponse;

  /// When true, `show` throws, as the native plugin does on failure.
  bool failShows = false;

  /// When set, `show` waits for it before it records the notification, so
  /// a test can change things while a show is in flight.
  Completer<void>? holdShows;

  void reset() {
    shown.clear();
    updates.clear();
    cancelled.clear();
    live.clear();
    failShows = false;
    holdShows = null;
  }

  @override
  Future<bool> initialize({
    required WindowsInitializationSettings settings,
    DidReceiveNotificationResponseCallback? onDidReceiveNotificationResponse,
  }) async {
    onResponse = onDidReceiveNotificationResponse;
    return true;
  }

  @override
  Future<NotificationAppLaunchDetails?>
  getNotificationAppLaunchDetails() async => null;

  @override
  Future<void> show({
    required int id,
    String? title,
    String? body,
    String? payload,
    WindowsNotificationDetails? notificationDetails,
  }) async {
    await holdShows?.future;
    if (failShows) {
      throw Exception('show failed');
    }
    shown.add((
      id: id,
      title: title,
      body: body,
      payload: payload,
      details: notificationDetails,
    ));
    live.add(id);
  }

  @override
  Future<NotificationUpdateResult> updateBindings({
    required int id,
    required Map<String, String> bindings,
  }) async {
    if (!live.contains(id)) {
      return NotificationUpdateResult.notFound;
    }
    updates.add((id: id, bindings: Map<String, String>.of(bindings)));
    return NotificationUpdateResult.success;
  }

  @override
  Future<void> cancel({required int id}) async {
    cancelled.add(id);
    live.remove(id);
  }

  @override
  Future<void> cancelAll() async {
    live.clear();
  }

  @override
  void dispose() {}

  @override
  Future<void> periodicallyShow({
    required int id,
    required RepeatInterval repeatInterval,
    String? title,
    String? body,
    String? payload,
    WindowsNotificationDetails? notificationDetails,
  }) => throw UnsupportedError('not used');

  @override
  Future<void> zonedSchedule({
    required int id,
    required TZDateTime scheduledDate,
    String? title,
    String? body,
    String? payload,
    DateTimeComponents? matchDateTimeComponents,
    WindowsNotificationDetails? notificationDetails,
  }) => throw UnsupportedError('not used');

  @override
  // Members the app never calls in these tests; reaching one fails loudly.
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
