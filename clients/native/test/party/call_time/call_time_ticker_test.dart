import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/call_time/call_time_ticker.dart';

import 'support/call_time_fakes.dart';

class _Counts {
  final List<Duration?> ticks = <Duration?>[];
  int siblings = 0;
}

Future<(CallTimeRig, _Counts)> _pump(
  WidgetTester tester, {
  Duration step = const Duration(minutes: 1),
  bool inCall = true,
}) async {
  final CallTimeRig rig = CallTimeRig(
    session: inCall ? kInCall : kIdle,
    now: tester.binding.clock.now,
  );
  final _Counts counts = _Counts();
  await tester.pumpWidget(
    ProviderScope(
      overrides: rig.overrides,
      child: Column(
        children: <Widget>[
          PartyCallTimeTicker(
            step: step,
            builder: (BuildContext context, Duration? elapsed) {
              counts.ticks.add(elapsed);
              return const SizedBox.shrink();
            },
          ),
          Builder(
            builder: (BuildContext context) {
              counts.siblings++;
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    ),
  );
  await tester.pump();
  return (rig, counts);
}

void main() {
  testWidgets('builds at step edges only, and nothing beside it', (
    WidgetTester tester,
  ) async {
    final (_, _Counts counts) = await _pump(tester);
    expect(counts.ticks, <Duration?>[Duration.zero]);
    await tester.pump(const Duration(seconds: 59));
    expect(counts.ticks, hasLength(1));
    await tester.pump(const Duration(seconds: 1));
    expect(counts.ticks, hasLength(2));
    expect(counts.ticks.last, const Duration(minutes: 1));
    for (int i = 0; i < 3 * 60; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(counts.ticks, hasLength(5));
    expect(counts.siblings, 1);
    await unmount(tester);
  });

  testWidgets('hidden it never builds; shown it is right in one build', (
    WidgetTester tester,
  ) async {
    final (CallTimeRig rig, _Counts counts) = await _pump(tester);
    rig.attention.set(WindowAttention.hidden);
    await tester.pump();
    for (int i = 0; i < 10; i++) {
      await tester.pump(const Duration(minutes: 1));
    }
    expect(counts.ticks, hasLength(1));

    rig.attention.set(WindowAttention.visibleUnfocused);
    await tester.pump();
    expect(counts.ticks, hasLength(2));
    expect(counts.ticks.last, const Duration(minutes: 10));

    // Visible but unfocused keeps ticking.
    await tester.pump(const Duration(minutes: 1));
    expect(counts.ticks, hasLength(3));
    // Focus alone is no step.
    rig.attention.set(WindowAttention.focused);
    await tester.pump();
    expect(counts.ticks, hasLength(3));
    await unmount(tester);
  });

  testWidgets('a call left while hidden is gone when shown again', (
    WidgetTester tester,
  ) async {
    final (CallTimeRig rig, _Counts counts) = await _pump(tester);
    rig.attention.set(WindowAttention.hidden);
    rig.session.go(kIdle);
    await tester.pump();
    expect(counts.ticks, hasLength(1));
    rig.attention.set(WindowAttention.focused);
    await tester.pump();
    expect(counts.ticks.last, isNull);
    await unmount(tester);
  });

  testWidgets('a leave stops it and a join starts it', (
    WidgetTester tester,
  ) async {
    final (CallTimeRig rig, _Counts counts) = await _pump(
      tester,
      inCall: false,
      step: const Duration(seconds: 1),
    );
    expect(counts.ticks, <Duration?>[null]);
    rig.session.go(kInCall);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(counts.ticks.skip(1), <Duration?>[
      Duration.zero,
      const Duration(seconds: 1),
    ]);
    rig.session.go(kIdle);
    await tester.pump();
    expect(counts.ticks.last, isNull);
    final int builds = counts.ticks.length;
    await tester.pump(const Duration(minutes: 5));
    expect(counts.ticks, hasLength(builds));
    await unmount(tester);
  });
}
