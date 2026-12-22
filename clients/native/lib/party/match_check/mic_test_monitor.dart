/// Follows one microphone test from outside the widget that runs it, and
/// can stop it.
///
/// The test section reports what happens through the callbacks and lends its
/// own stop function with [attach]. Nothing here opens a microphone, and the
/// section behaves the same with no monitor at all.
class MicTestMonitor {
  MicTestMonitor({
    required this.onStarting,
    required this.onStarted,
    required this.onLevel,
    required this.onFailed,
    required this.onStopped,
  });

  /// The player pressed start and nothing has been opened yet.
  final void Function() onStarting;

  /// The microphone is open and the meter runs.
  final void Function() onStarted;

  /// One meter sample, 0 to 1.
  final void Function(double level) onLevel;

  /// The test ended by itself. `permissionDenied` is true when the system
  /// refused the microphone.
  final void Function({required bool permissionDenied}) onFailed;

  /// A test that was starting or running was stopped, by the player or by
  /// [stop], or because its section went away.
  final void Function() onStopped;

  Future<void> Function()? _stop;

  /// Whether a section is on screen for [stop] to act on.
  bool get isAttached => _stop != null;

  /// Lends [stop] to this monitor. A later call replaces an earlier one.
  // A method, not a setter: it pairs with [detach].
  // ignore: use_setters_to_change_properties
  void attach(Future<void> Function() stop) => _stop = stop;

  /// Takes [stop] back. Does nothing when another section has attached
  /// since, so an old section going away cannot cut off a new one.
  void detach(Future<void> Function() stop) {
    if (_stop == stop) {
      _stop = null;
    }
  }

  /// Stops the test, or cancels one that is still starting. Safe at any
  /// time, any number of times.
  Future<void> stop() async {
    await _stop?.call();
  }
}
