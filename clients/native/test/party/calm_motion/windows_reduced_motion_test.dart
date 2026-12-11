import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/calm_motion/windows_reduced_motion.dart';

/// Stands in for `SystemParametersInfoW`: the test says what Windows reports.
class _FakeProbe {
  bool? animationsOn = true;
  bool throws = false;
  int calls = 0;

  bool? call() {
    calls++;
    if (throws) {
      throw StateError('user32 unavailable');
    }
    return animationsOn;
  }
}

/// The window's focus notifier, with its listeners visible to the test.
class _FocusNotifier extends ChangeNotifier {
  bool get attached => hasListeners;

  void ping() => notifyListeners();
}

/// A focus source the test moves by hand.
class _Focus {
  final _FocusNotifier listenable = _FocusNotifier();
  bool? focused = true;

  void set({required bool? focused}) {
    this.focused = focused;
    listenable.ping();
  }
}

ProviderContainer _container(_FakeProbe? probe, _Focus focus) {
  final ProviderContainer c = ProviderContainer(
    overrides: [
      partyWindowsAnimationProbeProvider.overrideWithValue(probe?.call),
      partyCalmMotionFocusSourceProvider.overrideWithValue((
        listenable: focus.listenable,
        focused: () => focus.focused,
      )),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  late _FakeProbe probe;
  late _Focus focus;

  setUp(() {
    probe = _FakeProbe();
    focus = _Focus();
  });

  testWidgets('reads Windows once at build', (WidgetTester tester) async {
    probe.animationsOn = false;
    final ProviderContainer c = _container(probe, focus);
    expect(c.read(partyWindowsReducedMotionProvider), isTrue);
    expect(probe.calls, 1);
  });

  testWidgets('a focus gain re-reads and a focus loss does not', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = _container(probe, focus);
    expect(c.read(partyWindowsReducedMotionProvider), isFalse);

    probe.animationsOn = false;
    focus.set(focused: false);
    expect(probe.calls, 1);
    expect(c.read(partyWindowsReducedMotionProvider), isFalse);

    focus.set(focused: true);
    expect(probe.calls, 2);
    expect(c.read(partyWindowsReducedMotionProvider), isTrue);
  });

  testWidgets('resuming the app re-reads', (WidgetTester tester) async {
    final ProviderContainer c = _container(probe, focus);
    expect(c.read(partyWindowsReducedMotionProvider), isFalse);

    probe.animationsOn = false;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    expect(probe.calls, 1);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(probe.calls, 2);
    expect(c.read(partyWindowsReducedMotionProvider), isTrue);
  });

  testWidgets('an unchanged reading does not notify', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = _container(probe, focus);
    int notified = 0;
    c.listen<bool>(
      partyWindowsReducedMotionProvider,
      (bool? previous, bool next) => notified++,
    );
    focus
      ..set(focused: false)
      ..set(focused: true);
    expect(probe.calls, 2);
    expect(notified, 0);
  });

  testWidgets('no probe: false and nothing attached', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = _container(null, focus);
    expect(c.read(partyWindowsReducedMotionProvider), isFalse);
    expect(focus.listenable.attached, isFalse);
  });

  testWidgets('a probe without a reading gives false', (
    WidgetTester tester,
  ) async {
    probe.animationsOn = null;
    final ProviderContainer c = _container(probe, focus);
    expect(c.read(partyWindowsReducedMotionProvider), isFalse);
  });

  testWidgets('a throwing probe gives false and does not crash', (
    WidgetTester tester,
  ) async {
    probe.throws = true;
    final ProviderContainer c = _container(probe, focus);
    expect(c.read(partyWindowsReducedMotionProvider), isFalse);
    focus
      ..set(focused: false)
      ..set(focused: true);
    expect(probe.calls, 2);
    expect(c.read(partyWindowsReducedMotionProvider), isFalse);
  });

  testWidgets('disposing the container removes the listeners', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = ProviderContainer(
      overrides: [
        partyWindowsAnimationProbeProvider.overrideWithValue(probe.call),
        partyCalmMotionFocusSourceProvider.overrideWithValue((
          listenable: focus.listenable,
          focused: () => focus.focused,
        )),
      ],
    )..read(partyWindowsReducedMotionProvider);
    expect(focus.listenable.attached, isTrue);
    c.dispose();
    expect(focus.listenable.attached, isFalse);
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(probe.calls, 1);
  });
}
