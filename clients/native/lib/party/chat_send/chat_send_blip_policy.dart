import 'dart:math';

import 'package:fluxer_app/core/api/retry_interceptor.dart'
    show jitteredBackoff;

/// How many quiet resends Party makes after a connection error while the
/// gateway still reads connected, before the message is shown as failed.
const int kPartySendBlipMaxRetries = 3;

/// Base delay of the first quiet resend; each later one doubles, up to
/// [kPartySendBlipMaxDelay], with upstream's ±25% jitter.
const Duration kPartySendBlipBaseDelay = Duration(seconds: 2);

/// Longest wait between two quiet resends.
const Duration kPartySendBlipMaxDelay = Duration(seconds: 8);

/// A resend must land at least this long before the server's nonce dedupe
/// window closes, so a copy the server already has is still dropped.
const Duration kPartySendBlipWindowMargin = Duration(seconds: 30);

/// What to do with a send that just failed.
enum PartySendBlipAction {
  /// Leave the failure to upstream (park, maybe-created, or fail).
  upstream,

  /// Keep the message sending and resend it after [PartySendBlipDecision.delay].
  retryAfterDelay,
}

/// The outcome of [decidePartySendBlip]. Immutable.
final class PartySendBlipDecision {
  const PartySendBlipDecision.upstream()
    : action = PartySendBlipAction.upstream,
      delay = null;

  const PartySendBlipDecision.retryAfter(Duration this.delay)
    : action = PartySendBlipAction.retryAfterDelay;

  final PartySendBlipAction action;

  /// Set only for [PartySendBlipAction.retryAfterDelay].
  final Duration? delay;

  @override
  String toString() => 'PartySendBlipDecision($action, $delay)';
}

/// Decides whether a failed plain-text send is resent quietly.
///
/// Only a transient connection error on a send without attachments that
/// upstream would not park qualifies, at most [kPartySendBlipMaxRetries]
/// times, and only while the resend still lands inside the nonce dedupe
/// window minus [kPartySendBlipWindowMargin]. Everything else keeps its
/// upstream path (4xx, 429, slowmode, 5xx and timeouts included).
PartySendBlipDecision decidePartySendBlip({
  required bool enabled,
  required bool isTransientConnectionError,
  required bool hasAttachments,
  required bool upstreamWouldAwaitReconnect,
  required int attemptsSoFar,
  required Duration? sinceNonce,
  required Duration dedupeWindow,
  required Random random,
}) {
  if (!enabled ||
      !isTransientConnectionError ||
      hasAttachments ||
      upstreamWouldAwaitReconnect ||
      attemptsSoFar >= kPartySendBlipMaxRetries ||
      sinceNonce == null) {
    return const PartySendBlipDecision.upstream();
  }
  final Duration delay = jitteredBackoff(
    attempt: attemptsSoFar + 1,
    base: kPartySendBlipBaseDelay,
    cap: kPartySendBlipMaxDelay,
    random: random,
  );
  if (sinceNonce + delay >= dedupeWindow - kPartySendBlipWindowMargin) {
    return const PartySendBlipDecision.upstream();
  }
  return PartySendBlipDecision.retryAfter(delay);
}

/// The words shown under an own message that is still sending.
enum PartySendPendingState {
  /// No caption: a normal send in flight.
  none,

  /// Held until the connection is back.
  waitingForConnection,

  /// A quiet resend is scheduled or in flight.
  retryingSoon,
}

/// Picks the caption for an own message.
///
/// [hasEntry] is whether the send-blip controller tracks the message, and
/// [retryScheduled] whether a quiet resend is pending for it, and
/// [resending] whether that resend has come due and is in flight. A resend
/// in flight reads as "trying again", never as "waiting for connection",
/// because the client is not waiting for anything: it is sending.
PartySendPendingState partySendPendingCaptionFor({
  required bool isSending,
  required bool hasEntry,
  required bool retryScheduled,
  required bool resending,
  required bool gatewayConnected,
}) {
  if (!isSending) {
    return PartySendPendingState.none;
  }
  if (retryScheduled || resending) {
    return PartySendPendingState.retryingSoon;
  }
  if (hasEntry || !gatewayConnected) {
    return PartySendPendingState.waitingForConnection;
  }
  return PartySendPendingState.none;
}

/// Whether a final send failure shows a toast instead of the error dialog.
///
/// Only connection errors qualify: a dialog over a game for a dropped
/// connection costs more attention than the failed bubble plus a toast.
/// Rate limits and server errors keep the dialog.
bool partyShouldSuppressSendErrorDialog({
  required bool enabled,
  required bool isTransientConnectionError,
}) => enabled && isTransientConnectionError;
