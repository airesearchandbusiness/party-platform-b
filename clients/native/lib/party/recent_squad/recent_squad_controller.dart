import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_call.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry.dart';

/// Milliseconds since the epoch; tests replace it.
final Provider<int Function()> recentSquadClockProvider =
    Provider<int Function()>(
      (Ref ref) =>
          () => DateTime.now().millisecondsSinceEpoch,
      name: 'recentSquadClock',
    );

/// The stored list and the account it belongs to.
@immutable
final class RecentSquadState {
  const RecentSquadState({
    this.accountId,
    this.entries = const <RecentSquadEntry>[],
  });

  /// Null while signed out.
  final String? accountId;

  /// Newest first.
  final List<RecentSquadEntry> entries;

  @override
  bool operator ==(Object other) =>
      other is RecentSquadState &&
      other.accountId == accountId &&
      listEquals(other.entries, entries);

  @override
  int get hashCode => Object.hash(accountId, Object.hashAll(entries));
}

/// A call that ended, so that coming back to it within
/// [kRecentSquadResumeWindow] does not bring back people the player removed.
typedef _EndedCall = ({
  int endedAtMs,
  Set<String> removedIds,
  Set<String> mateIds,
});

/// The only reader and writer of [kPartyRecentSquadKey].
///
/// It does not watch the account: a rebuild would make a new instance and
/// lose the running call. It listens instead, and because Riverpod pauses
/// the listeners of a provider nobody listens to, every public method also
/// checks the account first.
class RecentSquadController extends Notifier<RecentSquadState> {
  RecentSquadCall? _call;

  /// The last roster given for [_call].
  RecentSquadRoster? _roster;

  /// Recently ended calls of the current account by call key. More than one:
  /// players step into another channel and back, or a moderator moves them.
  /// The running call's own entry stays while it runs, because `mateIds` are
  /// people who were in the earlier part of the same call.
  final Map<String, _EndedCall> _ended = <String, _EndedCall>{};
  Set<String> _blockedIds = const <String>{};

  /// An account whose list was just deleted: rosters for it are ignored
  /// until its call is over.
  String? _discardedAccountId;

  @override
  RecentSquadState build() {
    ref.listen<String?>(currentUserIdProvider, (_, _) => _syncAccount());
    return _load(accountUserIdOrNull(ref));
  }

  int _now() => ref.read(recentSquadClockProvider)();

  LocalSettingsStore get _store => ref.read(localSettingsStoreProvider);

  /// Starts, advances or ends the running call. Null, or a roster of another
  /// call, ends it.
  void observe(RecentSquadRoster? roster) {
    _syncAccount();
    if (roster == null) {
      _discardedAccountId = null;
      _endCall();
      return;
    }
    if (roster.accountId != state.accountId ||
        roster.accountId == _discardedAccountId) {
      return;
    }
    if (_call?.callKey != roster.callKey) {
      _endCall();
    }
    final int now = _now();
    final RecentSquadCall? before = _call;
    if (before == null) {
      _ended.removeWhere(
        (_, _EndedCall ended) =>
            (now - ended.endedAtMs).abs() >
            kRecentSquadResumeWindow.inMilliseconds,
      );
      _call = RecentSquadCall.start(
        roster,
        nowMs: now,
        baseline: state.entries,
        removedIds: _ended[roster.callKey]?.removedIds ?? const <String>{},
      );
      _roster = roster;
      return;
    }
    final RecentSquadCall next = advanceRecentSquadCall(
      before,
      roster,
      nowMs: now,
    );
    _call = next;
    _roster = roster;
    if (!setEquals(before.presentIds, next.presentIds) ||
        before.botIds.length != next.botIds.length) {
      _save(next, now);
    }
  }

  /// Writes down the running call so far; without one, drops what expired.
  void checkpoint() {
    _syncAccount();
    if (state.accountId == null) {
      return;
    }
    final int now = _now();
    final RecentSquadCall? call = _advanceToNow(now);
    if (call != null) {
      _save(call, now);
    } else {
      _setEntries(
        normalizeRecentSquad(
          state.entries,
          nowMs: now,
          excludedIds: _blockedIds,
        ),
      );
    }
  }

  /// Takes one person off the list. They do not come back during the
  /// running call, nor in a recent call the player returns to shortly.
  void remove(String userId) {
    _syncAccount();
    if (state.accountId == null) {
      return;
    }
    _forget(<String>{userId});
    _dropEntries(<String>{userId});
  }

  /// Empties the list. Nobody who has been in the running call or a recent
  /// one comes back in those calls.
  void clear() {
    _syncAccount();
    if (state.accountId == null) {
      return;
    }
    _ended.updateAll(
      (_, _EndedCall ended) => _withRemoved(ended, ended.mateIds),
    );
    if (_call case final RecentSquadCall call) {
      _call = call.cleared().forget(
        _ended[call.callKey]?.mateIds ?? const <String>{},
      );
    }
    _setEntries(const <RecentSquadEntry>[]);
  }

  /// Keeps blocked people out of everything written from now on, and
  /// removes them from what is stored.
  void setBlocked(Set<String> userIds) {
    _syncAccount();
    if (state.accountId == null) {
      return;
    }
    _blockedIds = Set<String>.unmodifiable(userIds);
    if (userIds.isEmpty) {
      return;
    }
    _forget(userIds);
    _dropEntries(userIds);
  }

  /// The account signed out or was removed: forgets its call and its list
  /// without writing. `forgetPartyRecentSquad` deletes the stored row.
  void discard(String userId) {
    if (_call?.accountId == userId) {
      _call = null;
      _roster = null;
    }
    if (state.accountId == userId) {
      _ended.clear();
      _discardedAccountId = userId;
      _blockedIds = const <String>{};
      state = RecentSquadState(accountId: userId);
    }
  }

  void _syncAccount() {
    final String? accountId = accountUserIdOrNull(ref);
    if (accountId == state.accountId) {
      return;
    }
    // Written under the account that was in the call.
    _endCall();
    _ended.clear();
    _blockedIds = const <String>{};
    _discardedAccountId = null;
    state = _load(accountId);
  }

  RecentSquadState _load(String? accountId) {
    if (accountId == null) {
      return const RecentSquadState();
    }
    final LocalSettingJson raw = _store.readAccount(
      kPartyRecentSquadKey,
      userId: accountId,
    );
    final List<RecentSquadEntry> entries = decodeRecentSquad(
      raw,
      nowMs: _now(),
    );
    // A list from a newer version is left alone until something is recorded.
    if (isRecentSquadJson(raw)) {
      _write(accountId, entries);
    }
    return RecentSquadState(accountId: accountId, entries: entries);
  }

  RecentSquadCall? _advanceToNow(int nowMs) {
    final RecentSquadCall? call = _call;
    final RecentSquadRoster? roster = _roster;
    if (call == null || roster == null) {
      return null;
    }
    return _call = advanceRecentSquadCall(call, roster, nowMs: nowMs);
  }

  void _endCall() {
    final int now = _now();
    final RecentSquadCall? call = _advanceToNow(now);
    if (call == null) {
      return;
    }
    _save(call, now);
    _ended[call.callKey] = (
      endedAtMs: now,
      removedIds: call.removedIds,
      mateIds: <String>{...?_ended[call.callKey]?.mateIds, ...call.mates.keys},
    );
    _call = null;
    _roster = null;
  }

  void _save(RecentSquadCall call, int nowMs) => _setEntries(
    mergeRecentSquad(call, nowMs: nowMs, blockedIds: _blockedIds),
  );

  void _forget(Set<String> userIds) {
    _call = _call?.forget(userIds);
    _ended.updateAll((_, _EndedCall ended) => _withRemoved(ended, userIds));
  }

  static _EndedCall _withRemoved(_EndedCall ended, Set<String> userIds) => (
    endedAtMs: ended.endedAtMs,
    removedIds: <String>{...ended.removedIds, ...userIds},
    mateIds: ended.mateIds,
  );

  void _dropEntries(Set<String> userIds) => _setEntries(
    List<RecentSquadEntry>.unmodifiable(
      state.entries.where((RecentSquadEntry e) => !userIds.contains(e.userId)),
    ),
  );

  /// [_call] and [state] always belong to the same account.
  void _setEntries(List<RecentSquadEntry> entries) {
    final String? accountId = state.accountId;
    if (accountId == null || listEquals(entries, state.entries)) {
      return;
    }
    _write(accountId, entries);
    state = RecentSquadState(accountId: accountId, entries: entries);
  }

  /// The store skips a write that changes nothing.
  void _write(String accountId, List<RecentSquadEntry> entries) {
    if (entries.isEmpty) {
      _store.removeAccount(kPartyRecentSquadKey, userId: accountId);
    } else {
      _store.writeAccount(
        kPartyRecentSquadKey,
        encodeRecentSquad(entries),
        userId: accountId,
      );
    }
  }
}

/// The people the signed-in account shared a call with, newest first.
/// Screens read `partyRecentSquadViewProvider` instead, which leaves out
/// blocked people.
final NotifierProvider<RecentSquadController, RecentSquadState>
partyRecentSquadProvider =
    NotifierProvider<RecentSquadController, RecentSquadState>(
      RecentSquadController.new,
      name: 'partyRecentSquad',
    );
