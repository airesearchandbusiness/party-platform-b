import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;

/// Starts a one-shot timer. Overridden in tests with a manual fake.
typedef PartySendBlipTimerFactory =
    Timer Function(Duration delay, void Function() onDue);

/// The timer factory the send-blip controller uses; [Timer.new] by default.
final Provider<PartySendBlipTimerFactory> partySendBlipTimerFactoryProvider =
    Provider<PartySendBlipTimerFactory>(
      (Ref ref) => Timer.new,
      name: 'partySendBlipTimerFactory',
    );

/// The source of jitter for quiet resends. Tests inject a seeded [Random].
final Provider<Random> partySendBlipRandomProvider = Provider<Random>(
  (Ref ref) => Random(),
  name: 'partySendBlipRandom',
);

/// What Party knows about one own message whose send hit a network blip.
@immutable
final class PartySendBlipEntry {
  const PartySendBlipEntry({
    required this.attempts,
    required this.retryScheduled,
    this.resending = false,
  });

  /// Quiet resends scheduled so far for this message.
  final int attempts;

  /// Whether a quiet resend is waiting on its timer.
  final bool retryScheduled;

  /// Whether a quiet resend has come due and its request is in flight.
  /// Keeps the caption on "trying again" instead of flipping to "waiting for
  /// connection" while the gateway still reads connected.
  final bool resending;

  @override
  bool operator ==(Object other) =>
      other is PartySendBlipEntry &&
      other.attempts == attempts &&
      other.retryScheduled == retryScheduled &&
      other.resending == resending;

  @override
  int get hashCode => Object.hash(attempts, retryScheduled, resending);

  @override
  String toString() =>
      'PartySendBlipEntry(attempts: $attempts, '
      'retryScheduled: $retryScheduled, resending: $resending)';
}

/// Tracks own messages held or resent after a network blip, keyed by the
/// optimistic message id (which is the client nonce for local sends).
///
/// The chat view model drives it; the message row reads it to say in words
/// what a dimmed message is waiting for.
final class PartyChatSendBlips
    extends Notifier<Map<String, PartySendBlipEntry>> {
  final Map<String, Timer> _timers = <String, Timer>{};

  @override
  Map<String, PartySendBlipEntry> build() {
    ref.onDispose(_cancelAllTimers);
    return const <String, PartySendBlipEntry>{};
  }

  /// Quiet resends already scheduled for [id].
  int attemptsFor(String id) => state[id]?.attempts ?? 0;

  /// The message is held until the gateway reconnects (upstream's park).
  /// Keeps the attempt count; no resend timer runs and nothing is in flight.
  void noteParked(String id) {
    _timers.remove(id)?.cancel();
    _put(
      id,
      PartySendBlipEntry(attempts: attemptsFor(id), retryScheduled: false),
    );
  }

  /// Schedules a quiet resend of [id] after [delay]. Replaces any earlier
  /// timer for the same message. When the timer fires the entry stops
  /// showing as scheduled and is marked as resending, then [onDue] runs.
  void scheduleRetry(String id, Duration delay, void Function() onDue) {
    _timers.remove(id)?.cancel();
    _put(
      id,
      PartySendBlipEntry(attempts: attemptsFor(id) + 1, retryScheduled: true),
    );
    late final Timer timer;
    timer = ref.read(partySendBlipTimerFactoryProvider)(delay, () {
      if (!identical(_timers[id], timer)) {
        return;
      }
      _timers.remove(id);
      final PartySendBlipEntry? entry = state[id];
      if (entry != null) {
        _put(
          id,
          PartySendBlipEntry(
            attempts: entry.attempts,
            retryScheduled: false,
            resending: true,
          ),
        );
      }
      onDue();
    });
    _timers[id] = timer;
  }

  /// Stops tracking [id] and cancels its timer.
  void forget(String id) {
    _timers.remove(id)?.cancel();
    if (!state.containsKey(id)) {
      return;
    }
    state = Map<String, PartySendBlipEntry>.unmodifiable(
      Map<String, PartySendBlipEntry>.of(state)..remove(id),
    );
  }

  /// For an owner that is being disposed, where Riverpod forbids changing
  /// another provider's state: cancels every pending resend now and clears
  /// the entries in a microtask, so no caption is left saying it retries.
  void releaseFromDispose() {
    _cancelAllTimers();
    scheduleMicrotask(() {
      if (ref.mounted) {
        forgetAll();
      }
    });
  }

  /// Stops tracking every message, for example on account switch.
  void forgetAll() {
    _cancelAllTimers();
    if (state.isEmpty) {
      return;
    }
    state = const <String, PartySendBlipEntry>{};
  }

  void _put(String id, PartySendBlipEntry entry) {
    if (state[id] == entry) {
      return;
    }
    state = Map<String, PartySendBlipEntry>.unmodifiable(
      <String, PartySendBlipEntry>{...state, id: entry},
    );
  }

  void _cancelAllTimers() {
    for (final Timer timer in _timers.values) {
      timer.cancel();
    }
    _timers.clear();
  }
}

/// The send-blip controller. Kept alive: the chat view model, which is kept
/// alive too, holds its notifier.
final NotifierProvider<PartyChatSendBlips, Map<String, PartySendBlipEntry>>
partyChatSendBlipsProvider =
    NotifierProvider<PartyChatSendBlips, Map<String, PartySendBlipEntry>>(
      PartyChatSendBlips.new,
      name: 'partyChatSendBlips',
    );

/// The entry for one message, or null. Rebuilds only when that entry
/// changes, so a list of messages does not rebuild on every other send.
ProviderListenable<PartySendBlipEntry?> partySendBlipEntryProvider(
  String messageId,
) => partyChatSendBlipsProvider.select(
  (Map<String, PartySendBlipEntry> entries) => entries[messageId],
);
