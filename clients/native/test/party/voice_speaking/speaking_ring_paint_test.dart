import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/voice/voice_speaking_ring.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_speaking/speaking_avatar_ring.dart';
import 'package:fluxer_app/party/voice_speaking/speaking_ring_paint.dart';

const Color _ring = Color(0xFF23A55A);

/// What the ring shows: its opacity target, its width and how it fades.
typedef _Look = ({double opacity, double width, Duration duration});

_Look _look(WidgetTester tester) {
  final AnimatedOpacity fade = tester.widget<AnimatedOpacity>(
    find.descendant(
      of: find.byType(VoiceSpeakingRingOverlay),
      matching: find.byType(AnimatedOpacity),
    ),
  );
  final DecoratedBox box = tester.widget<DecoratedBox>(
    find.descendant(
      of: find.byType(AnimatedOpacity),
      matching: find.byType(DecoratedBox),
    ),
  );
  final Border border = (box.decoration as BoxDecoration).border! as Border;
  return (
    opacity: fade.opacity,
    width: border.top.width,
    duration: fade.duration,
  );
}

Widget _host({
  required ValueNotifier<bool> flag,
  bool disableAnimations = false,
  Duration minToggleInterval = kPartySpeakingRingMinToggle,
  Duration? recentHold = kPartySpeakingRecentHold,
}) {
  return ProviderScope(
    child: MediaQuery(
      data: MediaQueryData(disableAnimations: disableAnimations),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SizedBox.square(
            dimension: 28,
            child: ValueListenableBuilder<bool>(
              valueListenable: flag,
              builder: (BuildContext context, bool speaking, Widget? _) =>
                  VoiceSpeakingRingOverlay.speaking(
                    speaking: speaking,
                    circular: true,
                    ringWidth: kPartySpeakingRingWidth,
                    color: _ring,
                    recentHold: recentHold,
                    minToggleInterval: minToggleInterval,
                  ),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Drives [flag] at 10 Hz for [seconds] and returns the times (ms) at which
/// the ring visibly changed.
Future<List<int>> _visibleChangesAt10Hz(
  WidgetTester tester,
  ValueNotifier<bool> flag, {
  int seconds = 3,
}) async {
  final List<int> changes = <int>[];
  _Look last = _look(tester);
  for (int ms = 10; ms <= seconds * 1000; ms += 10) {
    if (ms % 50 == 0) {
      flag.value = !flag.value;
    }
    await tester.pump(const Duration(milliseconds: 10));
    final _Look now = _look(tester);
    if (now.opacity != last.opacity || now.width != last.width) {
      changes.add(ms);
    }
    last = now;
  }
  return changes;
}

int _maxInAnySecond(List<int> times) {
  int best = 0;
  for (int i = 0; i < times.length; i++) {
    final int count = times
        .where((int t) => t >= times[i] && t < times[i] + 1000)
        .length;
    if (count > best) {
      best = count;
    }
  }
  return best;
}

void main() {
  testWidgets('a 10 Hz flag gives at most 3 visible changes per second', (
    WidgetTester tester,
  ) async {
    final ValueNotifier<bool> flag = ValueNotifier<bool>(false);
    addTearDown(flag.dispose);
    await tester.pumpWidget(_host(flag: flag));

    final List<int> changes = await _visibleChangesAt10Hz(tester, flag);

    expect(changes, isNotEmpty);
    expect(_maxInAnySecond(changes), lessThanOrEqualTo(3));
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('without spacing the same flag blinks the ring (control)', (
    WidgetTester tester,
  ) async {
    final ValueNotifier<bool> flag = ValueNotifier<bool>(false);
    addTearDown(flag.dispose);
    await tester.pumpWidget(
      _host(flag: flag, minToggleInterval: Duration.zero, recentHold: null),
    );

    final List<int> changes = await _visibleChangesAt10Hz(tester, flag);

    expect(_maxInAnySecond(changes), greaterThan(3));
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a thin ring stays for a second after talking stops', (
    WidgetTester tester,
  ) async {
    final ValueNotifier<bool> flag = ValueNotifier<bool>(true);
    addTearDown(flag.dispose);
    await tester.pumpWidget(_host(flag: flag));
    expect(_look(tester).opacity, 1);
    expect(_look(tester).width, kPartySpeakingRingWidth);

    await tester.pump(const Duration(milliseconds: 500));
    flag.value = false;
    await tester.pump();
    expect(_look(tester).opacity, 1);
    expect(_look(tester).width, kPartySpeakingRecentRingWidth);
    expect(kPartySpeakingRecentRingWidth, lessThan(kPartySpeakingRingWidth));

    await tester.pump(const Duration(milliseconds: 900));
    expect(_look(tester).opacity, 1);
    await tester.pump(const Duration(milliseconds: 200));
    expect(_look(tester).opacity, 0);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the thin ring still expires after a short word in a pause', (
    WidgetTester tester,
  ) async {
    final ValueNotifier<bool> flag = ValueNotifier<bool>(true);
    addTearDown(flag.dispose);
    await tester.pumpWidget(_host(flag: flag));
    await tester.pump(const Duration(milliseconds: 500));

    flag.value = false;
    await tester.pump(const Duration(milliseconds: 100));
    flag.value = true;
    await tester.pump(const Duration(milliseconds: 100));
    flag.value = false;
    await tester.pump(const Duration(milliseconds: 100));
    expect(_look(tester).width, kPartySpeakingRecentRingWidth);

    await tester.pump(const Duration(seconds: 2));
    expect(_look(tester).opacity, 0);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('reduced motion switches the ring without fading', (
    WidgetTester tester,
  ) async {
    final ValueNotifier<bool> flag = ValueNotifier<bool>(true);
    addTearDown(flag.dispose);
    await tester.pumpWidget(
      _host(flag: flag, disableAnimations: true, recentHold: null),
    );
    expect(_look(tester).opacity, 1);
    expect(_look(tester).duration, Duration.zero);

    flag.value = false;
    await tester.pump();
    expect(_look(tester).opacity, 0);
    expect(_look(tester).duration, Duration.zero);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('with motion the ring fades out as the call tiles do', (
    WidgetTester tester,
  ) async {
    final ValueNotifier<bool> flag = ValueNotifier<bool>(true);
    addTearDown(flag.dispose);
    await tester.pumpWidget(_host(flag: flag, recentHold: null));

    flag.value = false;
    await tester.pump();
    expect(_look(tester).opacity, 0);
    expect(_look(tester).duration, kVoiceSpeakingRingOutDuration);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
