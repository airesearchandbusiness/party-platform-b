import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/call_time/call_clock.dart';
import 'package:fluxer_app/party/call_time/call_clock_provider.dart';
import 'package:fluxer_app/party/call_time/call_time_format.dart';

/// Rebuilds [builder] each time the call gets one [step] longer, and nothing
/// around it. The builder gets null outside a call.
///
/// It keeps one one-shot timer, and none while Party is hidden: minimised,
/// in the tray or in the background. On a second monitor it keeps counting.
class PartyCallTimeTicker extends ConsumerStatefulWidget {
  const PartyCallTimeTicker({
    required this.step,
    required this.builder,
    super.key,
  });

  final Duration step;
  final Widget Function(BuildContext context, Duration? elapsed) builder;

  @override
  ConsumerState<PartyCallTimeTicker> createState() =>
      _PartyCallTimeTickerState();
}

class _PartyCallTimeTickerState extends ConsumerState<PartyCallTimeTicker> {
  // Manual listens: the hidden-window saver's TickerMode pauses ref.watch,
  // so a watch could miss the very change to hidden that stops the timer.
  late final ProviderSubscription<CallClock?> _clock;
  late final ProviderSubscription<WindowAttention> _attention;
  Timer? _timer;

  /// The whole steps last built, null for no call.
  int? _shownSteps;

  @override
  void initState() {
    super.initState();
    _clock = ref.listenManual<CallClock?>(
      partyCallClockProvider,
      (CallClock? previous, CallClock? next) => _refresh(),
    );
    _attention = ref.listenManual<WindowAttention>(
      windowAttentionProvider,
      (WindowAttention? previous, WindowAttention next) => _refresh(),
    );
    _schedule();
  }

  @override
  void didUpdateWidget(PartyCallTimeTicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.step != widget.step) {
      _schedule();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Duration? _elapsed() =>
      _clock.read()?.elapsedAt(ref.read(partyCallTimeNowProvider)());

  int? _steps(Duration? elapsed) => elapsed == null
      ? null
      : elapsed.inMicroseconds ~/ widget.step.inMicroseconds;

  bool get _hidden => _attention.read() == WindowAttention.hidden;

  void _refresh() {
    if (!mounted) {
      return;
    }
    if (!_hidden && _steps(_elapsed()) != _shownSteps) {
      setState(() {});
    }
    _schedule();
  }

  void _schedule() {
    _timer?.cancel();
    _timer = null;
    final Duration? elapsed = _elapsed();
    if (elapsed == null || _hidden) {
      return;
    }
    _timer = Timer(untilNextStep(elapsed, widget.step), _refresh);
  }

  @override
  Widget build(BuildContext context) {
    final Duration? elapsed = _elapsed();
    _shownSteps = _steps(elapsed);
    return widget.builder(context, elapsed);
  }
}
