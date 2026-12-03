import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/background/hidden_budget.dart';
import 'package:fluxer_app/party/background/hidden_ticker_mode.dart';

import 'support/hidden_budget_harness.dart';

/// A spinner-like loop: an [AnimationController] repeating forever.
class _Loop extends StatefulWidget {
  const _Loop();

  @override
  State<_Loop> createState() => _LoopState();
}

class _LoopState extends State<_Loop> with SingleTickerProviderStateMixin {
  late final AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox();
}

void main() {
  late List<bool> trims;
  late HiddenBudgetInputs inputs;

  Future<void> pump(WidgetTester tester, HiddenBudgetInputs given) async {
    inputs = given;
    trims = <bool>[];
    await tester.pumpWidget(
      ProviderScope(
        overrides: inputs.overrides,
        child: PartyHiddenTickerMode(
          trim: (WidgetRef ref, {required bool aggressive}) =>
              trims.add(aggressive),
          child: const _Loop(),
        ),
      ),
    );
  }

  int frameCallbacks() => SchedulerBinding.instance.transientCallbackCount;

  testWidgets('a running loop schedules frames while focused', (
    WidgetTester tester,
  ) async {
    await pump(tester, HiddenBudgetInputs());
    expect(frameCallbacks(), greaterThan(0));
  });

  testWidgets('hidden with the saver on, no ticker asks for a frame; shown '
      'again, the loop resumes in the same frame', (WidgetTester tester) async {
    await pump(tester, HiddenBudgetInputs());

    inputs.hide();
    await tester.pump();
    expect(frameCallbacks(), 0);
    // The frame that applied the change is the last one anything asks for.
    await tester.pump();
    expect(SchedulerBinding.instance.hasScheduledFrame, isFalse);

    inputs.focus();
    await tester.pump();
    expect(frameCallbacks(), greaterThan(0));
  });

  testWidgets('a window visible on another monitor keeps animating', (
    WidgetTester tester,
  ) async {
    await pump(tester, HiddenBudgetInputs());
    inputs.showUnfocused();
    await tester.pump();
    expect(frameCallbacks(), greaterThan(0));
  });

  testWidgets('with the saver off a hidden window keeps the upstream '
      'behaviour', (WidgetTester tester) async {
    await pump(tester, HiddenBudgetInputs(saver: false));
    inputs.hide();
    await tester.pump();
    expect(frameCallbacks(), greaterThan(0));
  });

  testWidgets('the aggressive trim runs once when due, never while shown', (
    WidgetTester tester,
  ) async {
    await pump(tester, HiddenBudgetInputs());
    inputs.hide();
    await tester.pump();
    expect(trims, isEmpty);

    await tester.pump(kHiddenAggressiveTrimAfter);
    expect(trims, <bool>[true]);

    await tester.pump(const Duration(hours: 1));
    expect(trims, <bool>[true]);

    inputs.focus();
    await tester.pump();
    expect(trims, <bool>[true]);
  });

  testWidgets('with the saver off a hide trims aggressively at once, as '
      'upstream did', (WidgetTester tester) async {
    await pump(tester, HiddenBudgetInputs(saver: false));
    inputs.hide();
    await tester.pump();
    expect(trims, <bool>[true]);
  });

  testWidgets('starting hidden does not leave a ticker running', (
    WidgetTester tester,
  ) async {
    await pump(
      tester,
      HiddenBudgetInputs(attention: WindowAttention.hidden, inVoice: true),
    );
    expect(frameCallbacks(), 0);
  });
}
