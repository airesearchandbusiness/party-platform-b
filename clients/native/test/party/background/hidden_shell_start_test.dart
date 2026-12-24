// Party can start with the computer minimised or in the tray, where Flutter
// draws no frames. The signed-in shell, and with it the call ring and the
// squad alerts, must still come up.

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/party/background/hidden_shell_start.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/bindings/party_startup_bindings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// Runs [body] signed in on [platform], with the startup binding read as
  /// a signed-in start reads it.
  void run(
    TargetPlatform platform,
    void Function(FakeAsync async, ProviderContainer c, int Function() frames)
    body,
  ) {
    debugDefaultTargetPlatformOverride = platform;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    fakeAsync((FakeAsync async) {
      int frames = 0;
      final ProviderContainer container = ProviderContainer(
        overrides: [partyHiddenFrameProvider.overrideWithValue(() => frames++)],
      )..read(partyHiddenShellStartProvider);
      container.read(authStateProvider.notifier).setAuthenticated(value: true);
      async.flushMicrotasks();
      body(async, container, () => frames);
      container.dispose();
      expect(async.pendingTimers, isEmpty);
    });
  }

  test('both halves are registered', () {
    expect(partyStartupBindings, contains(partyHiddenShellStartProvider));
    expect(partyShellBindings, contains(partyShellMountedBindingProvider));
  });

  test('draws frames until the shell is up, and again if it goes', () {
    run(TargetPlatform.windows, (async, c, frames) {
      async.elapse(const Duration(seconds: 1));
      expect(frames(), 4);

      final ProviderSubscription<void> shell = c.listen<void>(
        partyShellMountedBindingProvider,
        (_, _) {},
      );
      async
        ..flushMicrotasks()
        ..elapse(const Duration(minutes: 1));
      expect(frames(), 4);
      expect(async.pendingTimers, isEmpty);

      shell.close();
      async
        ..flushMicrotasks()
        ..elapse(const Duration(seconds: 1));
      expect(frames(), 8);
    });
  });

  test('slows down after a minute', () {
    run(TargetPlatform.windows, (async, c, frames) {
      async.elapse(const Duration(minutes: 1));
      expect(frames(), kHiddenShellFastFrames);
      async.elapse(const Duration(minutes: 1));
      expect(frames(), kHiddenShellFastFrames + 30);
    });
  });

  test('stops when signed out', () {
    run(TargetPlatform.windows, (async, c, frames) {
      c.read(authStateProvider.notifier).setAuthenticated(value: false);
      async
        ..flushMicrotasks()
        ..elapse(const Duration(minutes: 1));
      expect(frames(), 0);
      expect(async.pendingTimers, isEmpty);
    });
  });

  for (final TargetPlatform platform in <TargetPlatform>[
    TargetPlatform.macOS,
    TargetPlatform.linux,
    TargetPlatform.android,
  ]) {
    test('does nothing on ${platform.name}, which disconnects', () {
      run(platform, (async, c, frames) {
        async.elapse(const Duration(minutes: 1));
        expect(frames(), 0);
      });
    });
  }

  testWidgets('asks for a frame only while the system keeps Party hidden', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(const SizedBox());
    final HiddenFrame draw = container.read(partyHiddenFrameProvider);

    draw();
    expect(tester.binding.hasScheduledFrame, isFalse);

    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    addTearDown(tester.binding.resetInternalState);
    await tester.pump();
    tester.binding.scheduleFrame();
    expect(tester.binding.hasScheduledFrame, isFalse, reason: 'held back');
    draw();
    expect(tester.binding.hasScheduledFrame, isTrue);
    await tester.pump();
  });
}
