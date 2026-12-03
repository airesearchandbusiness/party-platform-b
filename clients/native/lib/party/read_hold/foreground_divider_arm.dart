/// Keeps the chat's sticky NEW divider honest across the read hold.
///
/// When the viewport loses the foreground (minimised, tray, or the opt-in
/// unfocused hold) the divider is armed, so the first message that arrives
/// while away gets the NEW line once the player is back. If nothing arrived
/// (the newest loaded message is unchanged on return), the arm goes back to
/// what it was, so the next live message does not get a stale divider.
///
/// The view model feeds every viewport change through [update], whatever
/// else it is doing (a live-tail follow included), and stores the result as
/// its armed flag.
class ForegroundDividerArm {
  bool _wasForeground = false;
  ({bool armed, String? tailId})? _beforeLoss;

  /// The armed flag after a viewport report with [foreground], given the
  /// current [armed] flag and the newest loaded server message [tailId].
  bool update({
    required bool foreground,
    required bool armed,
    required String? tailId,
  }) {
    if (_wasForeground == foreground) {
      return armed;
    }
    _wasForeground = foreground;
    final ({bool armed, String? tailId})? before = _beforeLoss;
    _beforeLoss = null;
    if (!foreground) {
      _beforeLoss = (armed: armed, tailId: tailId);
      return true;
    }
    if (before != null && before.tailId == tailId) {
      return before.armed;
    }
    return armed;
  }
}
