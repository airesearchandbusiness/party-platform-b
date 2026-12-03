import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_speaking/speaking_avatar_ring.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_user_ids_provider.dart';

import '../../helpers/pump_fluxer_app.dart';
import 'support/voice_speaking_fakes.dart';

/// The own ring's timing: immediate on the local gate, spaced when it
/// follows the voice engine's speaker detection.
void main() {
  Future<ProviderContainer> pumpRing(
    WidgetTester tester, {
    required bool followsGate,
  }) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          partySelfTransmittingProvider.overrideWith(
            (Ref ref) => ref.watch(testGateProvider),
          ),
          partySelfRingFollowsGateProvider.overrideWithValue(followsGate),
        ],
        child: const Center(
          child: PartySelfTransmitRing(child: SizedBox.square(dimension: 32)),
        ),
      ),
    );
    await tester.pump();
    return ProviderScope.containerOf(
      tester.element(find.byType(PartySelfTransmitRing)),
    );
  }

  bool ringShown(WidgetTester tester) =>
      tester
          .widget<AnimatedOpacity>(
            find.descendant(
              of: find.byType(PartySelfTransmitRing),
              matching: find.byType(AnimatedOpacity),
            ),
          )
          .opacity >
      0;

  /// Flips the flag every 50 ms (10 Hz) for 3 s; returns the change times.
  Future<List<int>> drive10Hz(WidgetTester tester, ProviderContainer c) async {
    final List<int> changes = <int>[];
    bool last = ringShown(tester);
    for (int ms = 10; ms <= 3000; ms += 10) {
      if (ms % 50 == 0) {
        final TestValue<bool> gate = c.read(testGateProvider.notifier);
        gate.value = !gate.value;
      }
      await tester.pump(const Duration(milliseconds: 10));
      final bool now = ringShown(tester);
      if (now != last) {
        changes.add(ms);
      }
      last = now;
    }
    return changes;
  }

  int maxInAnySecond(List<int> times) {
    int best = 0;
    for (final int start in times) {
      final int n = times
          .where((int t) => t >= start && t < start + 1000)
          .length;
      if (n > best) {
        best = n;
      }
    }
    return best;
  }

  testWidgets('following speaker detection, a 10 Hz flag gives at most 3 '
      'visible changes per second', (WidgetTester tester) async {
    final ProviderContainer c = await pumpRing(tester, followsGate: false);
    final List<int> changes = await drive10Hz(tester, c);
    expect(changes, isNotEmpty);
    expect(maxInAnySecond(changes), lessThanOrEqualTo(3));
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('following the local gate, every change shows at once', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await pumpRing(tester, followsGate: true);
    final List<int> changes = await drive10Hz(tester, c);
    // 60 flips in 3 s, each visible in the same frame.
    expect(changes.length, 60);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
