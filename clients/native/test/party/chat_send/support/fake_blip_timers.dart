import 'dart:async';

/// A manual timer factory for the send-blip controller: timers fire only
/// when a test calls [FakeBlipTimers.fireAll] or [FakeBlipTimer.fire].
class FakeBlipTimers {
  final List<FakeBlipTimer> created = <FakeBlipTimer>[];

  Timer call(Duration delay, void Function() onDue) {
    final FakeBlipTimer timer = FakeBlipTimer(delay, onDue);
    created.add(timer);
    return timer;
  }

  /// Timers that have neither fired nor been cancelled.
  List<FakeBlipTimer> get active => <FakeBlipTimer>[
    for (final FakeBlipTimer timer in created)
      if (timer.isActive) timer,
  ];

  /// Fires every active timer once, in creation order.
  void fireAll() {
    for (final FakeBlipTimer timer in active) {
      timer.fire();
    }
  }
}

class FakeBlipTimer implements Timer {
  FakeBlipTimer(this.delay, this._onDue);

  final Duration delay;
  final void Function() _onDue;
  bool _active = true;
  bool cancelled = false;
  int fireCount = 0;

  /// Runs the callback as the real timer would, even after a cancel, so a
  /// test can check that a stale callback does nothing.
  void fire({bool evenIfCancelled = false}) {
    if (!_active && !evenIfCancelled) {
      return;
    }
    _active = false;
    fireCount++;
    _onDue();
  }

  @override
  void cancel() {
    _active = false;
    cancelled = true;
  }

  @override
  bool get isActive => _active;

  @override
  int get tick => fireCount;
}
