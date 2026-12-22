/// What [QuickMessageGate.tryClaim] decided.
sealed class QuickMessageClaim {
  const QuickMessageClaim();
}

/// The press may send. Give [token] back with [QuickMessageGate.release].
final class QuickMessageClaimed extends QuickMessageClaim {
  const QuickMessageClaimed(this.token);

  final int token;
}

/// The same press reported twice, or a bouncing key.
final class QuickMessageDuplicate extends QuickMessageClaim {
  const QuickMessageDuplicate();
}

/// The previous send has not finished.
final class QuickMessageBusy extends QuickMessageClaim {
  const QuickMessageBusy();
}

/// Too soon after the last send, or too many sends in the last minute.
final class QuickMessageCoolingDown extends QuickMessageClaim {
  const QuickMessageCoolingDown();
}

/// Decides whether a key press may send a quick message: one press sends at
/// most once, sends never overlap, and a stuck or mashed key cannot flood a
/// chat.
///
/// Plain Dart with the time passed in. Call [tryClaim] synchronously in the
/// key handler, before any await. A refusal never extends a wait.
class QuickMessageGate {
  static const Duration duplicateWindow = Duration(milliseconds: 500);
  static const Duration cooldown = Duration(seconds: 3);
  static const Duration rateWindow = Duration(seconds: 60);
  static const int maxPerRateWindow = 5;

  final List<Duration> _claims = <Duration>[];
  int _nextToken = 0;
  int? _inFlight;

  QuickMessageClaim tryClaim(Duration now) {
    final Duration? last = _claims.isEmpty ? null : _claims.last;
    if (last != null && now - last < duplicateWindow) {
      return const QuickMessageDuplicate();
    }
    if (_inFlight != null) {
      return const QuickMessageBusy();
    }
    _claims.removeWhere((Duration claim) => now - claim >= rateWindow);
    if ((last != null && now - last < cooldown) ||
        _claims.length >= maxPerRateWindow) {
      return const QuickMessageCoolingDown();
    }
    _claims.add(now);
    final int token = _nextToken++;
    _inFlight = token;
    return QuickMessageClaimed(token);
  }

  /// Ends the send of [token]. An old token does nothing, so a late result
  /// cannot free a newer send.
  void release(int token) {
    if (_inFlight == token) {
      _inFlight = null;
    }
  }

  /// Forgets everything; for an account change. Old tokens stay invalid.
  void reset() {
    _claims.clear();
    _inFlight = null;
  }
}
