import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';

/// How long Party must stay hidden, outside voice, before the aggressive
/// memory trim runs. A quick look at the tray between rounds keeps every
/// cache warm, so the window comes back at once.
const Duration kHiddenAggressiveTrimAfter = Duration(minutes: 5);

/// What Party may spend while its window is hidden behind a game.
///
/// Every field is true when nothing is reduced, apart from
/// [aggressiveTrimDue], which asks for one aggressive memory trim.
@immutable
final class HiddenBudget {
  const HiddenBudget({
    required this.tickersEnabled,
    required this.statsPolling,
    required this.suspendRemoteVideo,
    required this.displayWakelockAllowed,
    required this.aggressiveTrimDue,
  });

  /// Nothing reduced: the upstream behaviour.
  static const HiddenBudget unrestricted = HiddenBudget(
    tickersEnabled: true,
    statsPolling: true,
    suspendRemoteVideo: false,
    displayWakelockAllowed: true,
    aggressiveTrimDue: false,
  );

  /// Whether animation tickers (and so the frames they schedule) may run.
  final bool tickersEnabled;

  /// Whether the voice connection stats may poll.
  final bool statsPolling;

  /// Whether received camera and screen-share video should be unsubscribed.
  /// Stream audio is never part of this.
  final bool suspendRemoteVideo;

  /// Whether the voice call may keep the display awake.
  final bool displayWakelockAllowed;

  /// Whether one aggressive memory trim should run now.
  final bool aggressiveTrimDue;

  /// Whether anything is held back from the upstream behaviour.
  bool get isReduced =>
      !tickersEnabled ||
      !statsPolling ||
      suspendRemoteVideo ||
      !displayWakelockAllowed;

  @override
  bool operator ==(Object other) =>
      other is HiddenBudget &&
      other.tickersEnabled == tickersEnabled &&
      other.statsPolling == statsPolling &&
      other.suspendRemoteVideo == suspendRemoteVideo &&
      other.displayWakelockAllowed == displayWakelockAllowed &&
      other.aggressiveTrimDue == aggressiveTrimDue;

  @override
  int get hashCode => Object.hash(
    tickersEnabled,
    statsPolling,
    suspendRemoteVideo,
    displayWakelockAllowed,
    aggressiveTrimDue,
  );

  @override
  String toString() =>
      'HiddenBudget(tickers: $tickersEnabled, stats: $statsPolling, '
      'suspendVideo: $suspendRemoteVideo, wakelock: $displayWakelockAllowed, '
      'trim: $aggressiveTrimDue)';
}

/// The budget for [attention], from the "save resources while minimised"
/// setting ([saverEnabled]), whether the user is in voice ([inVoice]) and
/// how long the window has been hidden ([hiddenFor]).
///
/// Only [WindowAttention.hidden] reduces anything: a window that is visible
/// on another monitor, focused or not, keeps the upstream behaviour.
///
/// With the saver off, a hide asks for the aggressive trim at once, as
/// upstream did when the window was hidden; nothing else changes. With the
/// saver on, animations, stats polling, received video and the display
/// wakelock stop, and the aggressive trim waits for
/// [kHiddenAggressiveTrimAfter] outside voice, so a quick restore (or a call)
/// finds its caches warm.
HiddenBudget resolveHiddenBudget({
  required WindowAttention attention,
  required bool saverEnabled,
  required bool inVoice,
  required Duration hiddenFor,
}) {
  if (attention != WindowAttention.hidden) {
    return HiddenBudget.unrestricted;
  }
  if (!saverEnabled) {
    return const HiddenBudget(
      tickersEnabled: true,
      statsPolling: true,
      suspendRemoteVideo: false,
      displayWakelockAllowed: true,
      aggressiveTrimDue: true,
    );
  }
  return HiddenBudget(
    tickersEnabled: false,
    statsPolling: false,
    suspendRemoteVideo: true,
    displayWakelockAllowed: false,
    aggressiveTrimDue: !inVoice && hiddenFor >= kHiddenAggressiveTrimAfter,
  );
}
