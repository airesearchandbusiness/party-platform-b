import 'dart:async';

import 'package:flutter_riverpod/misc.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/read_hold/read_hold.dart';

import 'fake_window.dart';

class _FakeAttention extends WindowAttentionNotifier {
  @override
  WindowAttention build() => WindowAttention.focused;

  // A setter would not read like the platform event it stands in for.
  // ignore: use_setters_to_change_properties
  void set(WindowAttention value) => state = value;
}

class _ManualTimer implements Timer {
  _ManualTimer(this._callback);

  void Function()? _callback;

  @override
  bool get isActive => _callback != null;

  @override
  int get tick => 0;

  @override
  void cancel() => _callback = null;

  void fire() {
    final void Function()? callback = _callback;
    _callback = null;
    callback?.call();
  }
}

/// Drives the read hold in tests that run in real time (database-backed
/// view-model tests): the window attention is set directly, skipping the
/// attention hold, and the refocus dwell fires only when [elapseDwell] is
/// called.
class ReadHoldDriver {
  final _FakeAttention _attention = _FakeAttention();
  final FakeDesktopWindow _window = FakeDesktopWindow();
  final List<_ManualTimer> _timers = <_ManualTimer>[];

  List<Override> get overrides => <Override>[
    ..._window.overrides,
    windowAttentionProvider.overrideWith(() => _attention),
    readHoldTimerFactoryProvider.overrideWithValue(_createTimer),
  ];

  Timer _createTimer(Duration duration, void Function() callback) {
    final _ManualTimer timer = _ManualTimer(callback);
    _timers.add(timer);
    return timer;
  }

  /// Minimised or hidden to the tray, once the attention hold has run out.
  void hide() => _attention.set(WindowAttention.hidden);

  /// Minimised, still inside the attention hold: the raw window signal says
  /// hidden while the held one still says focused. [hide] ends the hold.
  void minimiseWithinHold() => _window.show(shown: false);

  /// On screen while a game has focus.
  void unfocus() => _attention.set(WindowAttention.visibleUnfocused);

  void focus() => _attention.set(WindowAttention.focused);

  /// Whether a refocus dwell is waiting.
  bool get dwellPending => _timers.any((_ManualTimer t) => t.isActive);

  /// Lets every pending refocus dwell run out.
  void elapseDwell() {
    final List<_ManualTimer> due = List<_ManualTimer>.of(_timers);
    _timers.clear();
    for (final _ManualTimer timer in due) {
      timer.fire();
    }
  }
}
