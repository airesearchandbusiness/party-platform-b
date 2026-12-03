import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/window/desktop_main_window.dart';
import 'package:fluxer_app/core/providers/app/app_memory_trim.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';

void main() {
  group('isAppUiForegroundLifecycle', () {
    test('resumed is foreground from any prior state', () {
      expect(
        isAppUiForegroundLifecycle(
          AppLifecycleState.resumed,
          wasForeground: false,
        ),
        isTrue,
      );
      expect(
        isAppUiForegroundLifecycle(
          AppLifecycleState.resumed,
          wasForeground: true,
        ),
        isTrue,
      );
    });

    test('inactive stays foreground on a brief dip from resumed', () {
      expect(
        isAppUiForegroundLifecycle(
          AppLifecycleState.inactive,
          wasForeground: true,
        ),
        isTrue,
      );
    });

    test('inactive before the first resume is not foreground', () {
      expect(
        isAppUiForegroundLifecycle(
          AppLifecycleState.inactive,
          wasForeground: false,
        ),
        isFalse,
      );
    });

    test('inactive is foreground for an unfocused desktop window', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);

      expect(
        isAppUiForegroundLifecycle(
          AppLifecycleState.inactive,
          wasForeground: false,
        ),
        isTrue,
      );
    });

    test('hidden, paused and detached are never foreground', () {
      for (final AppLifecycleState state in <AppLifecycleState>[
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
        AppLifecycleState.detached,
      ]) {
        expect(isAppUiForegroundLifecycle(state, wasForeground: true), isFalse);
      }
    });
  });

  testWidgets('a background launch reporting inactive is not foreground', (
    WidgetTester tester,
  ) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(appUiForegroundProvider), isFalse);
  });

  testWidgets('a launch already resumed is foreground', (
    WidgetTester tester,
  ) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(appUiForegroundProvider), isTrue);
  });

  // Party: hiding the desktop window to the tray or taskbar.
  group('desktop window hide', () {
    const MethodChannel channel = MethodChannel('window_manager');
    bool visible = true;
    late List<bool> trims;

    setUp(() async {
      visible = true;
      trims = <bool>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall call) async {
            return switch (call.method) {
              'isVisible' => visible,
              'isMinimized' || 'isMaximized' || 'isFullScreen' => false,
              'isFocused' => visible,
              _ => null,
            };
          });
      backgroundMemoryTrim = (WidgetRef ref, {required bool aggressive}) =>
          trims.add(aggressive);
      await desktopMainWindow.attach();
    });

    tearDown(() {
      backgroundMemoryTrim = trimFluxerAppMemory;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
    });

    Future<void> pumpObserver(WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: AppUiLifecycleObserver(child: SizedBox())),
      );
    }

    void hide() {
      visible = false;
      hideDesktopMainWindow();
    }

    void show() {
      visible = true;
      showDesktopMainWindow();
    }

    testWidgets('a hide schedules a soft trim after the background delay, '
        'with no immediate aggressive trim', (WidgetTester tester) async {
      await pumpObserver(tester);
      expect(isDesktopMainWindowHidden(), isFalse);

      hide();
      await tester.pump();
      expect(isDesktopMainWindowHidden(), isTrue);
      expect(trims, isEmpty);

      await tester.pump(
        kBackgroundMemoryTrimDelay - const Duration(milliseconds: 1),
      );
      expect(trims, isEmpty);

      await tester.pump(const Duration(milliseconds: 1));
      expect(trims, <bool>[false]);

      show();
      await tester.pump();
    });

    testWidgets('showing again before the delay cancels the trim', (
      WidgetTester tester,
    ) async {
      await pumpObserver(tester);
      hide();
      await tester.pump(const Duration(seconds: 10));
      show();
      await tester.pump(kBackgroundMemoryTrimDelay);
      expect(trims, isEmpty);
    });

    testWidgets('a hide that also reports the hidden lifecycle trims once', (
      WidgetTester tester,
    ) async {
      await pumpObserver(tester);
      hide();
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      await tester.pump(kBackgroundMemoryTrimDelay);
      await tester.pump(kBackgroundMemoryTrimDelay);
      expect(trims, <bool>[false]);

      // Stop at show(): resuming would move the app to the foreground and
      // start a real well-known refresh. The test binding resets the
      // lifecycle state after each test, so later tests do not start hidden.
      show();
      await tester.pump();
    });
  });
}
