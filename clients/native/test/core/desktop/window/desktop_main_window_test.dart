import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';

const MethodChannel _channel = MethodChannel('window_manager');

/// Stands in for the plugin: a window that is hidden until shown.
class _FakeWindow {
  bool visible = false;
  bool maximized = false;
  bool failMaximize = false;
  final List<String> changes = <String>[];

  Future<Object?> handle(MethodCall call) async {
    switch (call.method) {
      case 'isVisible' || 'isFocused':
        return visible;
      case 'isMaximized':
        return maximized;
      case 'isMinimized' || 'isFullScreen':
        return false;
    }
    changes.add(call.method);
    switch (call.method) {
      case 'maximize':
        if (failMaximize) {
          throw PlatformException(code: 'failed');
        }
        maximized = true;
      case 'show':
        visible = true;
      case 'hide':
        visible = false;
    }
    return null;
  }
}

Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 20));

Future<void> _sendWindowEvent(String eventName) async {
  await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .handlePlatformMessage(
        _channel.name,
        const StandardMethodCodec().encodeMethodCall(
          MethodCall('onEvent', <String, Object?>{'eventName': eventName}),
        ),
        (ByteData? _) {},
      );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeWindow window;

  setUp(() async {
    window = _FakeWindow();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, window.handle);
    await desktopMainWindow.attach();
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, null);
  });

  test('a remembered maximised window is maximised before its first reveal, '
      'once', () async {
    desktopMainWindow.maximizeOnFirstShow();
    await _settle();
    expect(window.changes, isEmpty);

    showDesktopMainWindow();
    await _settle();
    expect(window.changes, <String>['maximize', 'show', 'focus']);

    window.changes.clear();
    hideDesktopMainWindow();
    await _settle();
    showDesktopMainWindow();
    await _settle();
    expect(window.changes, <String>['hide', 'show', 'focus']);
  });

  test('a reveal without a remembered maximised state never '
      'maximises', () async {
    showDesktopMainWindow();
    await _settle();

    expect(window.changes, <String>['show', 'focus']);
  });

  test('a failing maximise still shows the window', () async {
    window.failMaximize = true;
    desktopMainWindow.maximizeOnFirstShow();

    showDesktopMainWindow();
    await _settle();

    expect(window.changes, <String>['maximize', 'show', 'focus']);
  });

  test('a window the system brought up, such as by starting Party again, is '
      'maximised when it takes focus', () async {
    desktopMainWindow.maximizeOnFirstShow();

    window.visible = true;
    await _sendWindowEvent('focus');
    await _settle();
    expect(window.changes, <String>['maximize']);

    window.changes.clear();
    window.maximized = false;
    await _sendWindowEvent('focus');
    await _settle();
    expect(window.changes, isEmpty);
  });

  test('a focus event while hidden neither maximises nor uses up the '
      'maximise', () async {
    desktopMainWindow.maximizeOnFirstShow();

    await _sendWindowEvent('focus');
    await _settle();
    expect(window.changes, isEmpty);

    showDesktopMainWindow();
    await _settle();
    expect(window.changes, <String>['maximize', 'show', 'focus']);
  });

  for (final String event in <String>['maximize', 'unmaximize', 'restore']) {
    test('the player changing the window first ($event) wins', () async {
      desktopMainWindow.maximizeOnFirstShow();

      await _sendWindowEvent(event);
      showDesktopMainWindow();
      await _settle();

      expect(window.changes, <String>['show', 'focus']);
    });
  }
}
