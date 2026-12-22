import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/now_playing/now_playing_settings.dart'
    show NowPlayingExistingStatusMode;
import 'package:fluxer_dart/export.dart' show CustomStatusResponse;

/// How often the window in front is read while the feature is on.
const Duration kNowPlayingPollInterval = Duration(seconds: 10);

/// How long a game must have been the full-screen app in front before it is
/// shown: it must be in front again at a tick at least this long after it
/// was first seen.
const Duration kNowPlayingStartDelay = Duration(seconds: 30);

/// How long after the shown game stops running the status is cleared.
const Duration kNowPlayingClearDelay = Duration(seconds: 60);

/// The expiry sent with every status Party sets, so a status left behind by
/// a crash, a sign-out or PC sleep goes away on its own.
const Duration kNowPlayingStatusLifetime = Duration(hours: 3);

/// A shown status is sent again with a new expiry when less than this is
/// left.
const Duration kNowPlayingRefreshBefore = Duration(hours: 1);

/// Nothing is sent for this long after a failed send.
const Duration kNowPlayingRetryBackoff = Duration(seconds: 30);

/// After this many failed sends of one text, that text is not tried again
/// until the game changes (the server may refuse the name).
const int kNowPlayingMaxFailuresPerText = 3;

/// After the server refused the player's own status this many times in a
/// row, it is tried without its emoji (which may have been deleted), and
/// after as many again it is given up.
const int kNowPlayingMaxRestoreRefusals = 3;

/// How long after a set completes a status that does not match yet is not
/// judged a hand edit: the account's settings row may still show the value
/// from before the set for a moment.
const Duration kNowPlayingEchoGrace = Duration(seconds: 10);

/// [status] if it shows anything at [now]: text or an emoji, and not past
/// its expiry. The same rules as upstream's normalizeCustomStatus, against a
/// given time so the decision stays pure.
CustomStatusResponse? normalizeCustomStatusAt(
  CustomStatusResponse? status,
  DateTime now,
) {
  if (status == null) {
    return null;
  }
  final String? text = status.text?.trim();
  final String? emojiName = status.emojiName;
  final bool hasEmoji =
      status.emojiId != null || (emojiName != null && emojiName.isNotEmpty);
  if ((text == null || text.isEmpty) && !hasEmoji) {
    return null;
  }
  final DateTime? expiresAt = status.expiresAt;
  if (expiresAt != null && !expiresAt.toUtc().isAfter(now.toUtc())) {
    return null;
  }
  return status;
}

/// The app that may become the shown game.
@immutable
class NowPlayingCandidate {
  const NowPlayingCandidate({
    required this.pid,
    required this.exePath,
    required this.name,
    required this.firstSeen,
  });

  final int pid;
  final String exePath;
  final String name;
  final DateTime firstSeen;

  bool isProcess(int otherPid, String otherPath) =>
      pid == otherPid && exePath.toLowerCase() == otherPath.toLowerCase();
}

/// The game Party shows as the custom status, and owns.
@immutable
class NowPlayingShown {
  const NowPlayingShown({
    required this.name,
    required this.ownedText,
    required this.expiresAt,
    this.pid,
    this.exePath,
    this.since,
    this.confirmed = false,
  });

  /// Null for a status adopted from the crash record at startup.
  final int? pid;
  final String? exePath;
  final String name;

  /// The exact text Party sent.
  final String ownedText;

  /// The expiry Party sent.
  final DateTime expiresAt;

  /// When the set completed; null for an adopted status.
  final DateTime? since;

  /// Whether the account has shown [ownedText] since the set completed.
  final bool confirmed;

  NowPlayingShown copyWith({
    int? pid,
    String? exePath,
    DateTime? since,
    bool? confirmed,
  }) => NowPlayingShown(
    pid: pid ?? this.pid,
    exePath: exePath ?? this.exePath,
    name: name,
    ownedText: ownedText,
    expiresAt: expiresAt,
    since: since ?? this.since,
    confirmed: confirmed ?? this.confirmed,
  );
}

/// A status Party set in an earlier run and may still own (see rule l).
typedef NowPlayingAdoption = ({
  String ownedText,
  DateTime expiresAt,
  CustomStatusResponse? savedPrevious,
});

/// What the binding should do after one decision.
@immutable
sealed class NowPlayingAction {
  const NowPlayingAction();
}

/// Nothing to send.
final class NowPlayingNoAction extends NowPlayingAction {
  const NowPlayingNoAction();
}

/// Set the custom status to [text] (no emoji) expiring at [expiresAt].
/// On success Party owns [shown] and keeps [savedPrevious].
final class NowPlayingSetAction extends NowPlayingAction {
  const NowPlayingSetAction({required this.shown, required this.savedPrevious});

  final NowPlayingShown shown;
  final CustomStatusResponse? savedPrevious;

  String get text => shown.ownedText;
  DateTime get expiresAt => shown.expiresAt;
}

/// Clear the custom status.
final class NowPlayingClearAction extends NowPlayingAction {
  const NowPlayingClearAction();
}

/// Put the player's own [status] back: same text, emoji and expiry.
final class NowPlayingRestoreAction extends NowPlayingAction {
  const NowPlayingRestoreAction(this.status);

  final CustomStatusResponse status;
}

/// Stop owning the status without sending anything: the player changed it.
final class NowPlayingReleaseAction extends NowPlayingAction {
  const NowPlayingReleaseAction();
}

/// Everything the decision remembers between ticks. Immutable.
@immutable
class NowPlayingState {
  const NowPlayingState({
    this.candidate,
    this.shown,
    this.goneSince,
    this.savedPrevious,
    this.inFlight,
    this.lastFailureAt,
    this.failedText,
    this.failuresForText = 0,
    this.restoreRefusals = 0,
    this.releasedText,
    this.adoption,
  });

  /// The start state; [adoption] is the crash record of this user, if any.
  const NowPlayingState.initial({NowPlayingAdoption? adoption})
    : this(adoption: adoption);

  final NowPlayingCandidate? candidate;
  final NowPlayingShown? shown;

  /// When the shown game was first seen not running.
  final DateTime? goneSince;

  /// The player's own status, put back when the game ends.
  final CustomStatusResponse? savedPrevious;

  /// The send the binding is performing; nothing else is sent meanwhile.
  final NowPlayingAction? inFlight;

  final DateTime? lastFailureAt;
  final String? failedText;
  final int failuresForText;

  /// How often the server has refused [savedPrevious] itself. Failures
  /// that say nothing about the status (no connection, a server error) do
  /// not count, so an outage never loses it.
  final int restoreRefusals;

  /// The status text of the game whose status the player edited by hand.
  /// That game is not shown again until another game becomes the candidate,
  /// or until it stops running and is started again. Compared by text, so a
  /// status adopted at startup (which knows only its text) works the same.
  final String? releasedText;

  /// A record from an earlier run, judged once the status is known.
  final NowPlayingAdoption? adoption;

  /// Whether anything still needs a tick even with the feature off.
  bool get needsTicks => shown != null || adoption != null || inFlight != null;

  NowPlayingState copyWith({
    NowPlayingCandidate? Function()? candidate,
    NowPlayingShown? Function()? shown,
    DateTime? Function()? goneSince,
    CustomStatusResponse? Function()? savedPrevious,
    NowPlayingAction? Function()? inFlight,
    DateTime? Function()? lastFailureAt,
    String? Function()? failedText,
    int? failuresForText,
    int? restoreRefusals,
    String? Function()? releasedText,
    NowPlayingAdoption? Function()? adoption,
  }) => NowPlayingState(
    candidate: candidate == null ? this.candidate : candidate(),
    shown: shown == null ? this.shown : shown(),
    goneSince: goneSince == null ? this.goneSince : goneSince(),
    savedPrevious: savedPrevious == null ? this.savedPrevious : savedPrevious(),
    inFlight: inFlight == null ? this.inFlight : inFlight(),
    lastFailureAt: lastFailureAt == null ? this.lastFailureAt : lastFailureAt(),
    failedText: failedText == null ? this.failedText : failedText(),
    failuresForText: failuresForText ?? this.failuresForText,
    restoreRefusals: restoreRefusals ?? this.restoreRefusals,
    releasedText: releasedText == null ? this.releasedText : releasedText(),
    adoption: adoption == null ? this.adoption : adoption(),
  );
}

/// The full-screen app in front at a tick, with its friendly name (null
/// when the app is ignored).
typedef NowPlayingInFront = ({int pid, String exePath, String? name});

/// What the binding saw at one moment.
///
/// `inFront` is null outside a tick and when no full-screen app is in
/// front. `candidateRunning` and `shownRunning` are whether the processes
/// of the state's candidate and shown game still run. `shownHidden` is
/// whether the player has since hidden the shown game's exe ("Don't show
/// this one"). `statusText` turns a game name into the status text
/// (localized and shortened to fit).
typedef NowPlayingObservation = ({
  DateTime now,
  NowPlayingInFront? inFront,
  bool candidateRunning,
  bool shownRunning,
  bool shownHidden,
  bool statusKnown,
  CustomStatusResponse? currentStatus,
  bool enabled,
  bool signedIn,
  bool gatewayReady,
  bool invisible,
  NowPlayingExistingStatusMode mode,
  String Function(String game) statusText,
});

/// The next state and the one action to perform.
typedef NowPlayingStep = ({NowPlayingState state, NowPlayingAction action});

const NowPlayingAction _none = NowPlayingNoAction();

/// Decides what to do now. Pure: the same state and observation always
/// give the same step. See the rules in docs/GAMING.md, "Show what you're
/// playing".
NowPlayingStep decideNowPlaying(
  NowPlayingState state,
  NowPlayingObservation o,
) {
  final DateTime now = o.now;
  NowPlayingState s = state;

  // Rule c: track the candidate, whatever else happens.
  if (o.enabled) {
    s = _trackCandidate(s, o);
  } else if (s.candidate != null) {
    s = s.copyWith(candidate: () => null);
  }

  // Rule h: track whether the shown game still runs.
  s = _trackShown(s, o);

  // Rule a: no send and no hand-edit judgement without a session, a known
  // status, or while a send is in flight.
  if (!o.signedIn || !o.gatewayReady || !o.statusKnown || s.inFlight != null) {
    return (state: s, action: _none);
  }

  final CustomStatusResponse? current = normalizeCustomStatusAt(
    o.currentStatus,
    now,
  );

  final bool backingOff =
      s.lastFailureAt != null &&
      now.difference(s.lastFailureAt!) < kNowPlayingRetryBackoff;

  // Rule l: adopt a status set by an earlier run, or let it go. One that
  // expired since is adopted too while the player's own can be put back.
  final NowPlayingAdoption? adoption = s.adoption;
  if (adoption != null) {
    if (_isExactly(current, adoption.ownedText) ||
        (current == null &&
            !now.isBefore(adoption.expiresAt) &&
            normalizeCustomStatusAt(adoption.savedPrevious, now) != null)) {
      s = s.copyWith(
        adoption: () => null,
        shown: () => NowPlayingShown(
          name: adoption.ownedText,
          ownedText: adoption.ownedText,
          expiresAt: adoption.expiresAt,
          confirmed: true,
        ),
        goneSince: () => now,
        savedPrevious: () => adoption.savedPrevious,
      );
      s = _trackShown(s, o);
    } else {
      return (
        state: s.copyWith(adoption: () => null),
        action: const NowPlayingReleaseAction(),
      );
    }
  }

  // Rule f: a status that is no longer exactly Party's was edited by hand,
  // unless it simply passed the expiry Party sent.
  final NowPlayingShown? shown = s.shown;
  if (shown != null) {
    if (_isExactly(current, shown.ownedText)) {
      if (!shown.confirmed) {
        s = s.copyWith(shown: () => shown.copyWith(confirmed: true));
      }
    } else if (!now.isBefore(shown.expiresAt)) {
      // Expired, for example during PC sleep. With nothing set since, the
      // player's own status goes back first; a game still in front is then
      // shown again with that status saved.
      if (current == null &&
          normalizeCustomStatusAt(s.savedPrevious, now) != null) {
        return backingOff ? (state: s, action: _none) : _end(s, now);
      }
      s = s.copyWith(
        shown: () => null,
        goneSince: () => null,
        savedPrevious: () => null,
      );
      if (current != null) {
        // Replaced since: drop the record too, so a later start never puts
        // the older status back.
        return (state: s, action: const NowPlayingReleaseAction());
      }
    } else if (!shown.confirmed &&
        shown.since != null &&
        now.difference(shown.since!) < kNowPlayingEchoGrace) {
      return (state: s, action: _none);
    } else {
      // The released game stays the candidate while it runs, so its exit
      // can be seen (and the next launch shown); any other candidate must
      // be seen in front again, as "another game becomes the candidate".
      final int? pid = shown.pid;
      final String? exePath = shown.exePath;
      return (
        state: s.copyWith(
          shown: () => null,
          goneSince: () => null,
          savedPrevious: () => null,
          releasedText: () => shown.ownedText,
          candidate: () => pid == null || exePath == null
              ? null
              : NowPlayingCandidate(
                  pid: pid,
                  exePath: exePath,
                  name: shown.name,
                  firstSeen: now,
                ),
        ),
        action: const NowPlayingReleaseAction(),
      );
    }
  }

  // Rule b: turned off.
  if (!o.enabled) {
    if (s.shown == null) {
      return (state: const NowPlayingState(), action: _none);
    }
    return backingOff ? (state: s, action: _none) : _end(s, now);
  }

  // The player hid the shown game: take it down at once, not after the
  // clear delay, since hiding usually means "friends should not see this".
  if (s.shown != null && o.shownHidden) {
    return backingOff ? (state: s, action: _none) : _end(s, now);
  }

  // Rule h: the shown game has been gone long enough.
  final DateTime? goneSince = s.goneSince;
  if (s.shown != null &&
      goneSince != null &&
      now.difference(goneSince) >= kNowPlayingClearDelay) {
    return backingOff ? (state: s, action: _none) : _end(s, now);
  }

  if (backingOff) {
    return (state: s, action: _none);
  }

  final NowPlayingShown? owned = s.shown;
  final NowPlayingCandidate? candidate = s.candidate;
  final NowPlayingInFront? inFront = o.inFront;
  final bool promotable =
      candidate != null &&
      inFront != null &&
      candidate.isProcess(inFront.pid, inFront.exePath) &&
      now.difference(candidate.firstSeen) >= kNowPlayingStartDelay;

  final String? promotedText = promotable ? o.statusText(candidate.name) : null;
  if (promotable && promotedText != null && promotedText != s.releasedText) {
    final String text = promotedText;
    if (owned != null && owned.ownedText == text) {
      // The shown game itself (perhaps restarted): keep it, track its pid.
      s = s.copyWith(
        shown: () =>
            owned.copyWith(pid: candidate.pid, exePath: candidate.exePath),
      );
    } else if (owned == null &&
        _isExactly(current, text) &&
        !_textBlocked(s, text)) {
      // Party's own text, from a set that failed on this side but reached
      // the server: take it back (never save it as the player's status).
      // Not a new status, so this is allowed while invisible too.
      return _set(s, candidate, text, now, s.savedPrevious);
    } else if (!o.invisible && !_textBlocked(s, text)) {
      if (owned != null) {
        // Rule i: another game while one is shown.
        return _set(s, candidate, text, now, s.savedPrevious);
      }
      // Rule e: the player's own status.
      if (current == null) {
        return _set(s, candidate, text, now, null);
      }
      if (o.mode == NowPlayingExistingStatusMode.showThenRestore) {
        return _set(s, candidate, text, now, current);
      }
    }
  }

  // Rule j: refresh before the sent expiry passes.
  final NowPlayingShown? refreshing = s.shown;
  if (refreshing != null &&
      s.goneSince == null &&
      refreshing.expiresAt.difference(now) < kNowPlayingRefreshBefore &&
      !_textBlocked(s, refreshing.ownedText)) {
    final NowPlayingSetAction action = NowPlayingSetAction(
      shown: NowPlayingShown(
        pid: refreshing.pid,
        exePath: refreshing.exePath,
        name: refreshing.name,
        ownedText: refreshing.ownedText,
        expiresAt: now.add(kNowPlayingStatusLifetime),
      ),
      savedPrevious: s.savedPrevious,
    );
    return (state: s.copyWith(inFlight: () => action), action: action);
  }

  return (state: s, action: _none);
}

/// Updates the state once the binding's send finished. A failed set never
/// takes ownership; any failure starts the backoff. [refused] says the
/// server turned the content down, so sending the same again is no use.
NowPlayingState completeNowPlayingSend(
  NowPlayingState state, {
  required bool succeeded,
  required DateTime now,
  bool refused = false,
}) {
  final NowPlayingAction? sent = state.inFlight;
  final NowPlayingState s = state.copyWith(inFlight: () => null);
  if (sent == null) {
    return s;
  }
  if (!succeeded) {
    final String? text = sent is NowPlayingSetAction ? sent.text : null;
    final bool sameText = text != null && text == s.failedText;
    final NowPlayingState failed = s.copyWith(
      lastFailureAt: () => now,
      failedText: () => text,
      failuresForText: sameText ? s.failuresForText + 1 : 1,
      // The set may still have reached the server. Keep the player's status
      // it carried, so taking Party's text back later (rule e) can still
      // put theirs back afterwards.
      savedPrevious: sent is NowPlayingSetAction && s.shown == null
          ? () => sent.savedPrevious
          : null,
    );
    return refused && sent is NowPlayingRestoreAction
        ? _countRestoreRefusal(failed, sent.status, now)
        : failed;
  }
  final NowPlayingState ok = s.copyWith(
    lastFailureAt: () => null,
    failedText: () => null,
    failuresForText: 0,
    restoreRefusals: 0,
  );
  return switch (sent) {
    NowPlayingSetAction(:final NowPlayingShown shown, :final savedPrevious) =>
      ok.copyWith(
        shown: () => shown.copyWith(since: now),
        savedPrevious: () => savedPrevious,
        goneSince: () => null,
      ),
    NowPlayingClearAction() || NowPlayingRestoreAction() => ok.copyWith(
      shown: () => null,
      savedPrevious: () => null,
      goneSince: () => null,
    ),
    NowPlayingNoAction() || NowPlayingReleaseAction() => ok,
  };
}

/// Counts a refusal of [status], the player's own. At the limit it loses
/// its emoji, or is given up if it had none (or nothing else): a status
/// still shown is then cleared instead, and one past its expiry let go.
NowPlayingState _countRestoreRefusal(
  NowPlayingState s,
  CustomStatusResponse status,
  DateTime now,
) {
  final int refusals = s.restoreRefusals + 1;
  if (refusals < kNowPlayingMaxRestoreRefusals) {
    return s.copyWith(restoreRefusals: refusals);
  }
  final String? emojiName = status.emojiName;
  final bool hasEmoji =
      status.emojiId != null || (emojiName != null && emojiName.isNotEmpty);
  final String? text = status.text?.trim();
  if (hasEmoji && text != null && text.isNotEmpty) {
    return s.copyWith(
      restoreRefusals: 0,
      savedPrevious: () => CustomStatusResponse(
        text: status.text,
        expiresAt: status.expiresAt,
        emojiAnimated: false,
      ),
    );
  }
  final NowPlayingShown? shown = s.shown;
  final bool expired = shown != null && !now.isBefore(shown.expiresAt);
  return s.copyWith(
    restoreRefusals: 0,
    savedPrevious: () => null,
    shown: expired ? () => null : null,
    goneSince: expired ? () => null : null,
  );
}

/// Whether [status] is exactly a status Party set: [text] and no emoji.
bool _isExactly(CustomStatusResponse? status, String text) {
  if (status == null) {
    return false;
  }
  final String? emojiName = status.emojiName;
  return status.text?.trim() == text &&
      status.emojiId == null &&
      (emojiName == null || emojiName.isEmpty);
}

bool _textBlocked(NowPlayingState s, String text) =>
    s.failedText == text && s.failuresForText >= kNowPlayingMaxFailuresPerText;

NowPlayingState _trackCandidate(
  NowPlayingState state,
  NowPlayingObservation o,
) {
  NowPlayingState s = state;
  final NowPlayingCandidate? previous = s.candidate;
  if (previous != null && !o.candidateRunning) {
    // A released game that closed: its next launch is a new game.
    final bool releasedGone = o.statusText(previous.name) == s.releasedText;
    s = s.copyWith(
      candidate: () => null,
      releasedText: releasedGone ? () => null : null,
    );
  }
  final NowPlayingInFront? inFront = o.inFront;
  final String? name = inFront?.name;
  if (inFront == null) {
    return s;
  }
  if (name == null) {
    // The candidate itself was hidden while it was being timed.
    final NowPlayingCandidate? hidden = s.candidate;
    if (hidden != null && hidden.isProcess(inFront.pid, inFront.exePath)) {
      return s.copyWith(candidate: () => null);
    }
    return s;
  }
  final NowPlayingCandidate? candidate = s.candidate;
  if (candidate != null && candidate.isProcess(inFront.pid, inFront.exePath)) {
    if (candidate.name == name) {
      return s;
    }
    // Renamed while it runs: same process, same timer.
    return s.copyWith(
      candidate: () => NowPlayingCandidate(
        pid: candidate.pid,
        exePath: candidate.exePath,
        name: name,
        firstSeen: candidate.firstSeen,
      ),
    );
  }
  final bool otherGame = candidate?.name != name;
  final bool releasedGame = o.statusText(name) == s.releasedText;
  return s.copyWith(
    candidate: () => NowPlayingCandidate(
      pid: inFront.pid,
      exePath: inFront.exePath,
      name: name,
      firstSeen: o.now,
    ),
    releasedText: releasedGame ? null : () => null,
    failedText: otherGame ? () => null : null,
    failuresForText: otherGame ? 0 : null,
  );
}

NowPlayingState _trackShown(NowPlayingState state, NowPlayingObservation o) {
  final NowPlayingShown? shown = state.shown;
  if (shown == null) {
    return state.goneSince == null
        ? state
        : state.copyWith(goneSince: () => null);
  }
  final NowPlayingInFront? inFront = o.inFront;
  final String? name = inFront?.name;
  final bool sameInFront =
      inFront != null && name != null && o.statusText(name) == shown.ownedText;
  if (sameInFront) {
    return state.copyWith(
      shown: () => shown.copyWith(pid: inFront.pid, exePath: inFront.exePath),
      goneSince: () => null,
    );
  }
  if (shown.pid != null && o.shownRunning) {
    return state.goneSince == null
        ? state
        : state.copyWith(goneSince: () => null);
  }
  return state.goneSince == null
      ? state.copyWith(goneSince: () => o.now)
      : state;
}

NowPlayingStep _set(
  NowPlayingState s,
  NowPlayingCandidate candidate,
  String text,
  DateTime now,
  CustomStatusResponse? savedPrevious,
) {
  final NowPlayingSetAction action = NowPlayingSetAction(
    shown: NowPlayingShown(
      pid: candidate.pid,
      exePath: candidate.exePath,
      name: candidate.name,
      ownedText: text,
      expiresAt: now.add(kNowPlayingStatusLifetime),
    ),
    savedPrevious: savedPrevious,
  );
  return (state: s.copyWith(inFlight: () => action), action: action);
}

/// Ends the shown status: the player's own back if it is still valid, else
/// a clear.
NowPlayingStep _end(NowPlayingState s, DateTime now) {
  final CustomStatusResponse? previous = normalizeCustomStatusAt(
    s.savedPrevious,
    now,
  );
  final NowPlayingAction action = previous == null
      ? const NowPlayingClearAction()
      : NowPlayingRestoreAction(previous);
  return (state: s.copyWith(inFlight: () => action), action: action);
}
