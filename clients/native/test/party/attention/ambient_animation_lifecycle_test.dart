import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/ambient_animation_lifecycle.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';

class _Pulse extends StatefulWidget {
  const _Pulse({this.visible = true});

  final bool visible;

  @override
  State<_Pulse> createState() => _PulseState();
}

class _PulseState extends State<_Pulse>
    with SingleTickerProviderStateMixin, AmbientAnimationLifecycle<_Pulse> {
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
  );
  int builds = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    builds++;
    syncAmbientAnimation(
      controller,
      isVisible: widget.visible,
      restingValue: 0.25,
    );
    return const SizedBox();
  }
}

void main() {
  void setLifecycle(AppLifecycleState state) {
    TestWidgetsFlutterBinding.instance.handleAppLifecycleStateChanged(state);
  }

  setUp(() => setLifecycle(AppLifecycleState.resumed));
  tearDown(() => setLifecycle(AppLifecycleState.resumed));

  _PulseState state(WidgetTester tester) => tester.state(find.byType(_Pulse));

  testWidgets('runs while the app is focused', (WidgetTester tester) async {
    await tester.pumpWidget(const _Pulse());
    expect(state(tester).controller.isAnimating, isTrue);
  });

  testWidgets('a quick focus loss within the hold changes nothing', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const _Pulse());
    setLifecycle(AppLifecycleState.inactive);
    await tester.pump(const Duration(milliseconds: 150));
    setLifecycle(AppLifecycleState.resumed);
    await tester.pump(const Duration(seconds: 1));
    expect(state(tester).controller.isAnimating, isTrue);
  });

  testWidgets('stops at its resting value and schedules no frames when '
      'inactive', (WidgetTester tester) async {
    await tester.pumpWidget(const _Pulse());
    final _PulseState pulse = state(tester);
    final int builds = pulse.builds;
    await tester.pump(const Duration(milliseconds: 130));

    setLifecycle(AppLifecycleState.inactive);
    await tester.pump(kWindowAttentionPauseHold);
    expect(pulse.controller.isAnimating, isFalse);
    expect(pulse.controller.value, 0.25);
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse);
    await tester.pump(const Duration(seconds: 2));
    expect(tester.binding.hasScheduledFrame, isFalse);
    expect(pulse.builds, builds, reason: 'no rebuild needed to pause');

    setLifecycle(AppLifecycleState.resumed);
    expect(
      pulse.controller.isAnimating,
      isTrue,
      reason: 'restarts at once, without a rebuild',
    );
    expect(pulse.builds, builds);
  });

  testWidgets('a hidden loop stays stopped when focus returns', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const _Pulse(visible: false));
    final _PulseState pulse = state(tester);
    expect(pulse.controller.isAnimating, isFalse);
    setLifecycle(AppLifecycleState.inactive);
    await tester.pump(kWindowAttentionPauseHold);
    setLifecycle(AppLifecycleState.resumed);
    expect(pulse.controller.isAnimating, isFalse);
    expect(pulse.controller.value, 0);
  });

  testWidgets('starts paused when built while inactive', (
    WidgetTester tester,
  ) async {
    setLifecycle(AppLifecycleState.inactive);
    await tester.pumpWidget(const _Pulse());
    final _PulseState pulse = state(tester);
    expect(pulse.controller.isAnimating, isFalse);
    setLifecycle(AppLifecycleState.resumed);
    expect(pulse.controller.isAnimating, isTrue);
  });

  testWidgets('a disposed widget leaves no hold timer behind', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const _Pulse());
    setLifecycle(AppLifecycleState.inactive);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(kWindowAttentionPauseHold);
  });

  group('desktop window focus', () {
    late ValueNotifier<bool?> windowFocused;

    setUp(() {
      windowFocused = ValueNotifier<bool?>(true);
      debugAmbientWindowFocusSource = (
        listenable: windowFocused,
        focused: () => windowFocused.value,
      );
    });

    tearDown(() {
      debugAmbientWindowFocusSource = null;
      windowFocused.dispose();
    });

    testWidgets('pauses on a window blur even while the lifecycle stays '
        'resumed, and resumes on focus', (WidgetTester tester) async {
      await tester.pumpWidget(const _Pulse());
      final _PulseState pulse = state(tester);
      final int builds = pulse.builds;
      expect(pulse.controller.isAnimating, isTrue);

      windowFocused.value = false;
      await tester.pump(const Duration(milliseconds: 150));
      expect(pulse.controller.isAnimating, isTrue, reason: 'still in hold');
      await tester.pump(kWindowAttentionPauseHold);
      expect(pulse.controller.isAnimating, isFalse);
      expect(pulse.controller.value, 0.25);
      await tester.pump();
      expect(tester.binding.hasScheduledFrame, isFalse);

      windowFocused.value = true;
      expect(pulse.controller.isAnimating, isTrue);
      expect(pulse.builds, builds, reason: 'no rebuild either way');
    });

    testWidgets('a quick blur within the hold changes nothing', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const _Pulse());
      windowFocused.value = false;
      await tester.pump(const Duration(milliseconds: 100));
      windowFocused.value = true;
      await tester.pump(const Duration(seconds: 1));
      expect(state(tester).controller.isAnimating, isTrue);
    });

    testWidgets('an untracked window leaves only the lifecycle', (
      WidgetTester tester,
    ) async {
      windowFocused.value = null;
      await tester.pumpWidget(const _Pulse());
      await tester.pump(const Duration(seconds: 1));
      expect(state(tester).controller.isAnimating, isTrue);
    });

    testWidgets('focus back does not restart while the lifecycle is '
        'inactive', (WidgetTester tester) async {
      await tester.pumpWidget(const _Pulse());
      windowFocused.value = false;
      setLifecycle(AppLifecycleState.inactive);
      await tester.pump(kWindowAttentionPauseHold);
      windowFocused.value = true;
      expect(state(tester).controller.isAnimating, isFalse);
      setLifecycle(AppLifecycleState.resumed);
      expect(state(tester).controller.isAnimating, isTrue);
    });
  });

  testWidgets('FluxerPulsingEllipsis stops drawing while inactive', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const Center(
        child: FluxerPulsingEllipsis(color: Color(0xFFFFFFFF), dotSize: 4),
      ),
    );
    await tester.pump(const Duration(milliseconds: 50));
    expect(tester.binding.hasScheduledFrame, isTrue);

    setLifecycle(AppLifecycleState.inactive);
    await tester.pump(kWindowAttentionPauseHold);
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse);

    setLifecycle(AppLifecycleState.resumed);
    expect(tester.binding.hasScheduledFrame, isTrue);
  });
}
