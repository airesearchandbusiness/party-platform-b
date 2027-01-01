import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/desktop/window/desktop_window_state.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:window_manager/window_manager.dart';

const MethodChannel _channel = MethodChannel('window_manager');

TestDefaultBinaryMessenger get _messenger =>
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

void main() {
  const Rect bounds = Rect.fromLTWH(3900, 100, 1280, 800);

  void fakeWindowManager({required bool maximized}) {
    _messenger.setMockMethodCallHandler(_channel, (MethodCall call) async {
      return switch (call.method) {
        'isMaximized' => maximized,
        'isFullScreen' || 'isMinimized' => false,
        // As the plugin does: physical pixels over the ratio passed in.
        'getBounds' => <String, double>{
          'x': 3000 / _ratioOf(call),
          'y': 150 / _ratioOf(call),
          'width': 1500 / _ratioOf(call),
          'height': 1200 / _ratioOf(call),
        },
        _ => null,
      };
    });
    addTearDown(() => _messenger.setMockMethodCallHandler(_channel, null));
  }

  testWidgets('a move saves the bounds with the ratio they were read at', (
    WidgetTester tester,
  ) async {
    fakeWindowManager(maximized: false);
    final FluxerDatabase db = FluxerDatabase.forTesting(
      NativeDatabase.memory(),
    );
    final LocalSettingsStore store = LocalSettingsStore(() => db);
    DesktopWindowStateTracker(
      bounds,
      store,
      devicePixelRatio: 1,
    ).onWindowMove();
    await tester.pump(const Duration(milliseconds: 600));

    final DesktopWindowState saved = readDesktopWindowState(store)!;
    final double ratio = windowManager.getDevicePixelRatio();
    expect(ratio, isNot(1));
    expect(saved.devicePixelRatio, ratio);
    expect(saved.bounds.left * ratio, closeTo(3000, 0.001));
    expect(saved.bounds.width * ratio, closeTo(1500, 0.001));
    await tester.pump(const Duration(seconds: 5));
    await tester.runAsync(db.close);
  });

  testWidgets('a maximised window keeps its normal bounds with their own '
      'ratio', (WidgetTester tester) async {
    fakeWindowManager(maximized: true);
    final FluxerDatabase db = FluxerDatabase.forTesting(
      NativeDatabase.memory(),
    );
    final LocalSettingsStore store = LocalSettingsStore(() => db);
    DesktopWindowStateTracker(
      bounds,
      store,
      devicePixelRatio: 1,
    ).onWindowMaximize();
    await tester.pump(const Duration(milliseconds: 600));

    final DesktopWindowState saved = readDesktopWindowState(store)!;
    expect(saved.maximized, isTrue);
    expect(saved.bounds, bounds);
    expect(saved.devicePixelRatio, 1);
    await tester.pump(const Duration(seconds: 5));
    await tester.runAsync(db.close);
  });

  test('a state saved before the ratio was kept still reads, without '
      'one', () {
    final DesktopWindowState state = DesktopWindowState.fromJson(
      <String, Object>{'x': 1, 'y': 2, 'width': 300, 'height': 400},
    )!;

    expect(state.bounds, const Rect.fromLTWH(1, 2, 300, 400));
    expect(state.devicePixelRatio, isNull);
    expect(state.toJson().containsKey('devicePixelRatio'), isFalse);
  });
}

double _ratioOf(MethodCall call) =>
    (call.arguments as Map<Object?, Object?>)['devicePixelRatio']! as double;
