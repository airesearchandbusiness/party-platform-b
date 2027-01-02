import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/push_message.dart';

/// Stands in for the desktop's notification server.
class _FakeLinuxNotifications extends FlutterLocalNotificationsPlatform
    implements LinuxFlutterLocalNotificationsPlugin {
  final List<({String? title, String? body})> shown =
      <({String? title, String? body})>[];

  /// Whether the server reads the body as markup, or null when it does not
  /// answer.
  bool? bodyMarkup;

  @override
  Future<LinuxServerCapabilities> getCapabilities() async {
    final bool? markup = bodyMarkup;
    if (markup == null) {
      throw StateError('no answer');
    }
    return LinuxServerCapabilities(
      otherCapabilities: const <String>{},
      body: true,
      bodyHyperlinks: markup,
      bodyImages: false,
      bodyMarkup: markup,
      iconMulti: false,
      iconStatic: true,
      persistence: true,
      sound: false,
      actions: true,
      actionIcons: false,
    );
  }

  @override
  Future<bool?> initialize({
    required LinuxInitializationSettings settings,
    DidReceiveNotificationResponseCallback? onDidReceiveNotificationResponse,
  }) async => true;

  @override
  Future<NotificationAppLaunchDetails?>
  getNotificationAppLaunchDetails() async => null;

  @override
  Future<void> show({
    required int id,
    String? title,
    String? body,
    LinuxNotificationDetails? notificationDetails,
    String? payload,
  }) async => shown.add((title: title, body: body));

  @override
  // Members the app never calls in these tests; reaching one fails loudly.
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const String typed = 'a <3 b & <https://x.y> &lt;';
  const String escaped = 'a &lt;3 b &amp; &lt;https://x.y&gt; &amp;lt;';
  late _FakeLinuxNotifications server;

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    server = _FakeLinuxNotifications();
    FlutterLocalNotificationsPlatform.instance = server;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
  });

  Future<bool> show() => LocalPushNotifications().showDesktopMessageBound(
    id: 1,
    title: 'Ada & <Bo>',
    body: typed,
    more: '',
    payload: const <String, String>{},
  );

  test('a server that reads markup gets the text escaped', () async {
    server.bodyMarkup = true;
    expect(await show(), isTrue);
    expect(server.shown.single.body, escaped);
    expect(server.shown.single.title, 'Ada & <Bo>');
  });

  test('a server without markup gets the text as typed', () async {
    server.bodyMarkup = false;
    expect(await show(), isTrue);
    expect(server.shown.single.body, typed);
  });

  test('a server that does not answer still shows the message', () async {
    expect(await show(), isTrue);
    expect(server.shown.single.body, typed);
  });

  test('a push shown on Linux is escaped too', () async {
    server.bodyMarkup = true;
    await LocalPushNotifications().showPushMessage(
      const PushMessage(
        id: '1',
        title: 'Ada',
        body: typed,
        payload: <String, String>{},
      ),
    );
    expect(server.shown.single.body, escaped);
  });
}
