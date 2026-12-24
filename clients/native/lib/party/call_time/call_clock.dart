import 'package:flutter/foundation.dart';

/// When the player's current call started. One value per stay in a channel:
/// it outlives reconnects, recoveries and region changes, and a new one
/// starts after a leave, a channel switch or a move by a moderator.
@immutable
class CallClock {
  const CallClock({required this.channelId, required this.startedAt});

  final String channelId;
  final DateTime startedAt;

  /// Time in the call at [now], never negative: a system clock set back
  /// reads zero.
  Duration elapsedAt(DateTime now) {
    final Duration elapsed = now.difference(startedAt);
    return elapsed.isNegative ? Duration.zero : elapsed;
  }

  @override
  bool operator ==(Object other) =>
      other is CallClock &&
      other.channelId == channelId &&
      other.startedAt == startedAt;

  @override
  int get hashCode => Object.hash(channelId, startedAt);
}

/// The clock after a change of the voice session.
///
/// Compares channel ids only: the guild id can arrive late on the same call.
/// [isConnected] only matters for starting, because a recovering call is
/// still [isInVoice] but not connected.
CallClock? nextCallClock({
  required CallClock? previous,
  required bool isInVoice,
  required bool isConnected,
  required String? channelId,
  required DateTime now,
}) {
  if (!isInVoice || channelId == null || channelId.isEmpty) {
    return null;
  }
  if (previous != null && previous.channelId == channelId) {
    return previous;
  }
  return isConnected ? CallClock(channelId: channelId, startedAt: now) : null;
}
