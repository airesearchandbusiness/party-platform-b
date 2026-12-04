import 'dart:collection';

/// How long after an alert further direct messages in the same conversation
/// stay quiet during Game mode. TUNE: long enough to cover a typical chat
/// burst, short enough that a conversation resumed after a round alerts
/// again.
const Duration kGameModeConversationQuietWindow = Duration(seconds: 120);

/// Conversations tracked at most; the least recently alerted is forgotten
/// first.
const int kGameModeConversationWindowCapacity = 200;

/// What a direct message in Game mode may do, given the conversation's
/// recent alerts.
enum AlertWindowVerdict {
  /// First direct message of a burst: alert as usual.
  alert,

  /// A follow-up within the quiet window: no toast and no sound. The cue is
  /// dropped, not delayed: a late ding is worse than none, and the unread
  /// badge still counts the message.
  quiet,

  /// The conversation is pressing (a third message within the window, or an
  /// @mention after plain DMs): alert once more and restart the window.
  escalate,
}

class _ConversationState {
  _ConversationState({required this.lastAlert, required this.sawPlain});

  DateTime lastAlert;
  int countSinceAlert = 1;
  bool escalated = false;

  /// Whether a direct message that was not an @mention arrived in this
  /// window.
  bool sawPlain;
}

/// Per-conversation alert pacing for direct messages during Game mode.
///
/// One DM ping is useful; twenty in ten seconds while the player is in a
/// fight is not. The first direct message of a conversation alerts, later
/// ones within [window] are quiet, and the conversation escalates once when
/// it becomes pressing. Not thread-safe; owned by one triage engine.
class ConversationAlertWindow {
  ConversationAlertWindow({
    DateTime Function()? clock,
    this.window = kGameModeConversationQuietWindow,
    this.capacity = kGameModeConversationWindowCapacity,
  }) : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;
  final Duration window;
  final int capacity;

  // Insertion order is recency order: an alert re-inserts its conversation.
  final LinkedHashMap<String, _ConversationState> _states =
      LinkedHashMap<String, _ConversationState>();

  /// Number of conversations currently tracked.
  int get trackedConversations => _states.length;

  /// Records a direct message in [conversationId] and says what it may do.
  /// [isMention] is true when the message @mentions the player by name.
  AlertWindowVerdict register(
    String conversationId, {
    required bool isMention,
  }) {
    final DateTime now = _clock();
    final _ConversationState? state = _states[conversationId];
    if (state == null || now.difference(state.lastAlert) >= window) {
      _remember(
        conversationId,
        _ConversationState(lastAlert: now, sawPlain: !isMention),
      );
      return AlertWindowVerdict.alert;
    }
    state.countSinceAlert++;
    final bool pressing =
        state.countSinceAlert >= 3 || (isMention && state.sawPlain);
    if (!isMention) {
      state.sawPlain = true;
    }
    if (pressing && !state.escalated) {
      state
        ..escalated = true
        ..lastAlert = now
        ..countSinceAlert = 1
        ..sawPlain = !isMention;
      _remember(conversationId, state);
      return AlertWindowVerdict.escalate;
    }
    return AlertWindowVerdict.quiet;
  }

  /// Forgets every conversation, for example when Game mode turns on again.
  void clear() => _states.clear();

  /// Forgets [conversationId], so its next direct message alerts again. Used
  /// when the player opens or replies in the conversation: the answer they
  /// are now waiting for must not be paced as part of the old burst.
  void forget(String conversationId) => _states.remove(conversationId);

  void _remember(String conversationId, _ConversationState state) {
    _states
      ..remove(conversationId)
      ..[conversationId] = state;
    while (_states.length > capacity) {
      _states.remove(_states.keys.first);
    }
  }
}
