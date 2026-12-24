// Turns "who sits where" snapshots into arrivals worth telling the player
// about. No clock, timer or provider here: the caller passes the time in, so
// every rule can be tested as a table.

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/squad_alerts/squad_presence.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';

/// Someone back within this time never left, as far as alerts go.
const Duration kSquadRejoinGrace = Duration(minutes: 2);

/// The quiet time per person since they were last named, and per watched
/// channel since its last alert.
const Duration kSquadAlertCooldown = Duration(minutes: 10);

/// How long arrivals are gathered into one alert, from the first one.
const Duration kSquadGatherWindow = Duration(seconds: 8);

/// The most alerts one gather window can give.
const int kSquadAlertsPerDrain = 3;

/// "These people are in this channel", ready to be shown.
@immutable
final class SquadAlert {
  const SquadAlert({
    required this.guildId,
    required this.channelId,
    required this.userIds,
    required this.fromChannelWatch,
    this.arrivedUserIds = const <String>{},
  });

  final String guildId;
  final String channelId;

  /// Who to name, watched people first.
  final List<String> userIds;

  /// Whether the watched channel itself got busy. Then everyone in it is
  /// named, friend or not.
  final bool fromChannelWatch;

  /// The watched people whose own arrival is part of this alert.
  final Set<String> arrivedUserIds;

  @override
  bool operator ==(Object other) =>
      other is SquadAlert &&
      other.guildId == guildId &&
      other.channelId == channelId &&
      other.fromChannelWatch == fromChannelWatch &&
      listEquals(other.userIds, userIds) &&
      setEquals(other.arrivedUserIds, arrivedUserIds);

  @override
  int get hashCode => Object.hash(
    guildId,
    channelId,
    fromChannelWatch,
    Object.hashAll(userIds),
    Object.hashAllUnordered(arrivedUserIds),
  );

  @override
  String toString() =>
      'SquadAlert($guildId/$channelId, $userIds, '
      'channel: $fromChannelWatch, arrived: $arrivedUserIds)';
}

/// Arrivals waiting for something: the gather window or the end of a match.
/// Keyed by watched person and watched channel, so the watch limits bound it.
@immutable
final class SquadArrivals {
  const SquadArrivals({
    this.people = const <String, SquadSeat>{},
    this.channelIds = const <String>{},
  });

  static const SquadArrivals none = SquadArrivals();

  /// Where each arrived person sits now.
  final Map<String, SquadSeat> people;

  /// Watched channels that got busy.
  final Set<String> channelIds;

  bool get isEmpty => people.isEmpty && channelIds.isEmpty;
  bool get isNotEmpty => !isEmpty;
}

/// Everything the tracker remembers.
@immutable
final class SquadTrackerState {
  const SquadTrackerState({
    this.seats = const <SquadSeat>{},
    this.pending = SquadArrivals.none,
    this.held = SquadArrivals.none,
    this.inFlight = const <SquadAlert>[],
    this.personLeftAt = const <String, DateTime>{},
    this.channelEmptiedAt = const <String, DateTime>{},
    this.personNamedAt = const <String, DateTime>{},
    this.channelAlertedAt = const <String, DateTime>{},
  });

  /// The baseline every change is compared with.
  final Set<SquadSeat> seats;
  final SquadArrivals pending;

  /// Waiting for the end of a match. An entry stays here while it is also
  /// pending, until the drain, so that a dropped connection in between does
  /// not lose it.
  final SquadArrivals held;

  /// Drained alerts whose delivery is not over: the player may not have been
  /// told yet.
  final List<SquadAlert> inFlight;
  final Map<String, DateTime> personLeftAt;
  final Map<String, DateTime> channelEmptiedAt;
  final Map<String, DateTime> personNamedAt;
  final Map<String, DateTime> channelAlertedAt;

  SquadTrackerState copyWith({
    Set<SquadSeat>? seats,
    SquadArrivals? pending,
    SquadArrivals? held,
    List<SquadAlert>? inFlight,
    Map<String, DateTime>? personLeftAt,
    Map<String, DateTime>? channelEmptiedAt,
    Map<String, DateTime>? personNamedAt,
    Map<String, DateTime>? channelAlertedAt,
  }) => SquadTrackerState(
    seats: seats ?? this.seats,
    pending: pending ?? this.pending,
    held: held ?? this.held,
    inFlight: inFlight ?? this.inFlight,
    personLeftAt: personLeftAt ?? this.personLeftAt,
    channelEmptiedAt: channelEmptiedAt ?? this.channelEmptiedAt,
    personNamedAt: personNamedAt ?? this.personNamedAt,
    channelAlertedAt: channelAlertedAt ?? this.channelAlertedAt,
  );
}

/// Whether [at] is less than [span] before [now]. A time in the future (the
/// PC's clock was set back) does not count, or it could silence alerts for
/// hours.
bool _within(DateTime? at, DateTime now, Duration span) {
  if (at == null) {
    return false;
  }
  final Duration age = now.difference(at);
  return !age.isNegative && age < span;
}

Map<String, DateTime> _unexpired(
  Map<String, DateTime> times,
  DateTime now,
  Duration span,
) => <String, DateTime>{
  for (final MapEntry<String, DateTime> e in times.entries)
    if (_within(e.value, now, span)) e.key: e.value,
};

Map<String, Set<SquadSeat>> _byUser(Set<SquadSeat> seats) {
  final Map<String, Set<SquadSeat>> out = <String, Set<SquadSeat>>{};
  for (final SquadSeat seat in seats) {
    (out[seat.userId] ??= <SquadSeat>{}).add(seat);
  }
  return out;
}

Set<String> _occupied(Set<SquadSeat> seats) => <String>{
  for (final SquadSeat seat in seats) seat.channelId,
};

/// The seat to report for someone in [after]: the one they just took, else
/// the first by channel id so that the answer never depends on set order.
SquadSeat _pickSeat(Set<SquadSeat> before, Set<SquadSeat> after) {
  final Set<SquadSeat> fresh = after.difference(before);
  final List<SquadSeat> from = (fresh.isEmpty ? after : fresh).toList()
    ..sort((SquadSeat a, SquadSeat b) => a.channelId.compareTo(b.channelId));
  return from.first;
}

/// Moves the baseline of [state] to [seats]. Waiting entries follow people to
/// their new channel and go away with those who left. With [arrivals], people
/// and channels that got busy start waiting; without it they are only taken
/// note of.
SquadTrackerState _advance(
  SquadTrackerState state, {
  required SquadWatchList watch,
  required Set<SquadSeat> seats,
  required DateTime now,
  required bool arrivals,
}) {
  final Map<String, Set<SquadSeat>> usersBefore = _byUser(state.seats);
  final Map<String, Set<SquadSeat>> usersAfter = _byUser(seats);
  final Map<String, DateTime> leftAt = _unexpired(
    state.personLeftAt,
    now,
    kSquadRejoinGrace,
  );
  final Set<String> peopleInFlight = <String>{
    for (final SquadAlert alert in state.inFlight) ...alert.arrivedUserIds,
  };
  final Set<String> channelsInFlight = <String>{
    for (final SquadAlert alert in state.inFlight)
      if (alert.fromChannelWatch) alert.channelId,
  };
  final Map<String, SquadSeat> pendingPeople = <String, SquadSeat>{};
  final Map<String, SquadSeat> heldPeople = <String, SquadSeat>{};
  for (final SquadWatchedPerson person in watch.people) {
    final String id = person.userId;
    final Set<SquadSeat> before = usersBefore[id] ?? const <SquadSeat>{};
    final Set<SquadSeat> after = usersAfter[id] ?? const <SquadSeat>{};
    final SquadSeat? pending = state.pending.people[id];
    final SquadSeat? held = state.held.people[id];
    if (after.isEmpty) {
      // Someone the player was never told about gets no grace: their return
      // is still news.
      if (before.isNotEmpty &&
          pending == null &&
          held == null &&
          !peopleInFlight.contains(id)) {
        leftAt[id] = now;
      }
      continue;
    }
    if (pending != null) {
      pendingPeople[id] = after.contains(pending)
          ? pending
          : _pickSeat(before, after);
    }
    if (held != null) {
      heldPeople[id] = after.contains(held) ? held : _pickSeat(before, after);
    }
    if (before.isEmpty) {
      final bool neverLeft = leftAt.remove(id) != null;
      if (arrivals &&
          !neverLeft &&
          pending == null &&
          held == null &&
          !_within(state.personNamedAt[id], now, kSquadAlertCooldown)) {
        pendingPeople[id] = _pickSeat(before, after);
      }
    }
  }

  final Set<String> busyBefore = _occupied(state.seats);
  final Set<String> busyAfter = _occupied(seats);
  final Map<String, DateTime> emptiedAt = _unexpired(
    state.channelEmptiedAt,
    now,
    kSquadRejoinGrace,
  );
  final Set<String> pendingChannels = <String>{};
  final Set<String> heldChannels = <String>{};
  for (final SquadWatchedChannel channel in watch.channels) {
    final String id = channel.channelId;
    final bool pending = state.pending.channelIds.contains(id);
    final bool held = state.held.channelIds.contains(id);
    if (!busyAfter.contains(id)) {
      if (busyBefore.contains(id) &&
          !pending &&
          !held &&
          !channelsInFlight.contains(id)) {
        emptiedAt[id] = now;
      }
      continue;
    }
    if (pending) {
      pendingChannels.add(id);
    }
    if (held) {
      heldChannels.add(id);
    }
    if (!busyBefore.contains(id)) {
      final bool neverEmptied = emptiedAt.remove(id) != null;
      if (arrivals &&
          !neverEmptied &&
          !pending &&
          !held &&
          !_within(state.channelAlertedAt[id], now, kSquadAlertCooldown)) {
        pendingChannels.add(id);
      }
    }
  }
  return state.copyWith(
    seats: Set<SquadSeat>.unmodifiable(seats),
    pending: SquadArrivals(people: pendingPeople, channelIds: pendingChannels),
    held: SquadArrivals(people: heldPeople, channelIds: heldChannels),
    personLeftAt: leftAt,
    channelEmptiedAt: emptiedAt,
    personNamedAt: _unexpired(state.personNamedAt, now, kSquadAlertCooldown),
    channelAlertedAt: _unexpired(
      state.channelAlertedAt,
      now,
      kSquadAlertCooldown,
    ),
  );
}

/// Compares [seats] with the baseline and adds what is new to the pending
/// arrivals.
///
/// A watched person arrives when they go from no voice at all to a seat, so
/// moving between channels is not an arrival. A watched channel arrives when
/// it goes from empty to occupied, so later joiners are not.
SquadTrackerState squadObserve(
  SquadTrackerState state, {
  required SquadWatchList watch,
  required Set<SquadSeat> seats,
  required DateTime now,
}) => _advance(state, watch: watch, seats: seats, now: now, arrivals: true);

/// Replaces the baseline of one server with a snapshot's [seats]: whoever is
/// new in it was there already, only unknown to this device.
SquadTrackerState squadAdopt(
  SquadTrackerState state, {
  required SquadWatchList watch,
  required String guildId,
  required Set<SquadSeat> seats,
  required DateTime now,
}) => _advance(
  state,
  watch: watch,
  seats: <SquadSeat>{
    for (final SquadSeat seat in state.seats)
      if (seat.guildId != guildId) seat,
    for (final SquadSeat seat in seats)
      if (seat.guildId == guildId) seat,
  },
  now: now,
  arrivals: false,
);

SquadArrivals _keepSeated(
  SquadArrivals arrivals,
  SquadWatchList watch,
  Set<SquadSeat>? seats,
) {
  final Set<String>? busy = seats == null ? null : _occupied(seats);
  return SquadArrivals(
    people: <String, SquadSeat>{
      for (final MapEntry<String, SquadSeat> e in arrivals.people.entries)
        if (watch.watchesPerson(e.key) && (seats?.contains(e.value) ?? true))
          e.key: e.value,
    },
    channelIds: <String>{
      for (final String id in arrivals.channelIds)
        if (watch.watchesChannel(id) && (busy?.contains(id) ?? true)) id,
    },
  );
}

/// Starts over from [seats], as after a reconnect. Held entries survive while
/// their people still sit in that channel, so a network blip during a match
/// does not lose a waiting alert. Cooldowns stay.
SquadTrackerState squadRebase(
  SquadTrackerState state, {
  required SquadWatchList watch,
  required Set<SquadSeat> seats,
}) => state.copyWith(
  seats: Set<SquadSeat>.unmodifiable(seats),
  pending: SquadArrivals.none,
  held: _keepSeated(state.held, watch, seats),
  personLeftAt: const <String, DateTime>{},
  channelEmptiedAt: const <String, DateTime>{},
);

/// The alerts for [arrivals], and how many did not fit.
({List<SquadAlert> alerts, int cut}) squadAlertsFor(
  SquadArrivals arrivals, {
  required SquadTrackerState state,
  required SquadWatchList watch,
  required DateTime now,
}) {
  final Map<String, Set<String>> arrivedByChannel = <String, Set<String>>{};
  arrivals.people.forEach((String id, SquadSeat seat) {
    if (state.seats.contains(seat) &&
        !_within(state.personNamedAt[id], now, kSquadAlertCooldown)) {
      (arrivedByChannel[seat.channelId] ??= <String>{}).add(id);
    }
  });
  final Set<String> busyChannels = <String>{
    for (final String id in arrivals.channelIds)
      if (!_within(state.channelAlertedAt[id], now, kSquadAlertCooldown)) id,
  };
  final List<SquadAlert> alerts = <SquadAlert>[];
  for (final String channelId in <String>{
    ...arrivedByChannel.keys,
    ...busyChannels,
  }) {
    final Set<SquadSeat> here = <SquadSeat>{
      for (final SquadSeat seat in state.seats)
        if (seat.channelId == channelId) seat,
    };
    if (here.isEmpty) {
      continue;
    }
    final bool fromChannel = busyChannels.contains(channelId);
    final Set<String> arrived = arrivedByChannel[channelId] ?? const <String>{};
    final Set<String> named = fromChannel
        ? <String>{for (final SquadSeat seat in here) seat.userId}
        : arrived;
    alerts.add(
      SquadAlert(
        guildId: here.first.guildId,
        channelId: channelId,
        userIds: List<String>.unmodifiable(<String>[
          for (final SquadWatchedPerson p in watch.people)
            if (named.contains(p.userId)) p.userId,
          ...named.where((String id) => !watch.watchesPerson(id)).toList()
            ..sort(),
        ]),
        fromChannelWatch: fromChannel,
        arrivedUserIds: Set<String>.unmodifiable(arrived),
      ),
    );
  }
  alerts.sort((SquadAlert a, SquadAlert b) {
    final int bySize = b.userIds.length.compareTo(a.userIds.length);
    return bySize != 0 ? bySize : a.channelId.compareTo(b.channelId);
  });
  return (
    alerts: List<SquadAlert>.unmodifiable(alerts.take(kSquadAlertsPerDrain)),
    cut: alerts.length <= kSquadAlertsPerDrain
        ? 0
        : alerts.length - kSquadAlertsPerDrain,
  );
}

/// Holds the current [SquadTrackerState] and applies the transitions above.
class SquadAlertTracker {
  SquadAlertTracker({this._watch = SquadWatchList.empty});

  SquadWatchList _watch;
  SquadTrackerState _state = const SquadTrackerState();

  @visibleForTesting
  SquadTrackerState get state => _state;

  bool get hasPending => _state.pending.isNotEmpty;

  /// See [squadRebase].
  void rebase(Set<SquadSeat> seats) {
    _state = squadRebase(_state, watch: _watch, seats: seats);
  }

  /// Uses a changed watch list. [seats], computed with [watch], becomes the
  /// baseline, so someone added while already in voice is not an arrival;
  /// without it (not connected) the next [rebase] does that. Arrivals of
  /// people and channels still on the list keep waiting.
  void setWatch(SquadWatchList watch, {Set<SquadSeat>? seats}) {
    _watch = watch;
    _state = _state.copyWith(
      seats: seats == null ? null : Set<SquadSeat>.unmodifiable(seats),
      pending: _keepSeated(_state.pending, watch, seats),
      held: _keepSeated(_state.held, watch, seats),
    );
  }

  /// See [squadAdopt].
  ///
  /// Returns the held people whose seat is now in another channel; the reason
  /// they were held for may not apply there.
  Set<String> adopt(String guildId, Set<SquadSeat> seats, DateTime now) =>
      _moveTo(
        squadAdopt(
          _state,
          watch: _watch,
          guildId: guildId,
          seats: seats,
          now: now,
        ),
      );

  /// See [squadObserve]. Returns the same as [adopt].
  Set<String> observe(Set<SquadSeat> seats, DateTime now) =>
      _moveTo(squadObserve(_state, watch: _watch, seats: seats, now: now));

  Set<String> _moveTo(SquadTrackerState next) {
    final Map<String, SquadSeat> before = _state.held.people;
    _state = next;
    return <String>{
      for (final MapEntry<String, SquadSeat> e in next.held.people.entries)
        if (before[e.key] != e.value) e.key,
    };
  }

  /// Forgets arrivals that wait for the gather window, except those that had
  /// already waited for the end of a match: they stay held.
  void clearPending() {
    _state = _state.copyWith(pending: SquadArrivals.none);
  }

  /// Takes the pending arrivals as alerts, one per channel, the biggest
  /// groups first, at most [kSquadAlertsPerDrain]. Each one counts as not
  /// announced yet until [finish].
  List<SquadAlert> drain(DateTime now) {
    final ({List<SquadAlert> alerts, int cut}) result = squadAlertsFor(
      _state.pending,
      state: _state,
      watch: _watch,
      now: now,
    );
    final SquadArrivals drained = _state.pending;
    _state = _state.copyWith(
      pending: SquadArrivals.none,
      held: SquadArrivals(
        people: <String, SquadSeat>{
          for (final MapEntry<String, SquadSeat> e
              in _state.held.people.entries)
            if (!drained.people.containsKey(e.key)) e.key: e.value,
        },
        channelIds: _state.held.channelIds.difference(drained.channelIds),
      ),
      inFlight: List<SquadAlert>.unmodifiable(<SquadAlert>[
        ..._state.inFlight,
        ...result.alerts,
      ]),
    );
    if (result.cut > 0) {
      talker.info('[SquadAlerts] left out ${result.cut} channels at once');
    }
    return result.alerts;
  }

  /// The delivery of [alerts], as [drain] gave them, is over, shown or not.
  void finish(List<SquadAlert> alerts) {
    _state = _state.copyWith(
      inFlight: List<SquadAlert>.unmodifiable(
        _state.inFlight.where(
          (SquadAlert a) => !alerts.any((SquadAlert b) => identical(a, b)),
        ),
      ),
    );
  }

  /// Keeps [alerts] for the end of the match, as far as their people are
  /// still there.
  void hold(Iterable<SquadAlert> alerts) {
    final Map<String, SquadSeat> people = <String, SquadSeat>{
      ..._state.held.people,
    };
    final Set<String> channelIds = <String>{..._state.held.channelIds};
    for (final SquadAlert alert in alerts) {
      for (final String id in alert.arrivedUserIds) {
        people[id] = SquadSeat(
          userId: id,
          guildId: alert.guildId,
          channelId: alert.channelId,
        );
      }
      if (alert.fromChannelWatch) {
        channelIds.add(alert.channelId);
      }
    }
    _state = _state.copyWith(
      held: _keepSeated(
        SquadArrivals(people: people, channelIds: channelIds),
        _watch,
        _state.seats,
      ),
    );
  }

  /// Puts what was held back in the queue, except what was announced in the
  /// meantime. It stays held as well until the next [drain]. With [only],
  /// just those people go back. Returns whether anything is pending.
  bool releaseHeld(DateTime now, {Set<String>? only}) {
    final SquadArrivals held = SquadArrivals(
      people: <String, SquadSeat>{
        for (final MapEntry<String, SquadSeat> e in _state.held.people.entries)
          if (!_within(_state.personNamedAt[e.key], now, kSquadAlertCooldown))
            e.key: e.value,
      },
      channelIds: <String>{
        for (final String id in _state.held.channelIds)
          if (!_within(_state.channelAlertedAt[id], now, kSquadAlertCooldown))
            id,
      },
    );
    _state = _state.copyWith(
      held: held,
      pending: SquadArrivals(
        people: <String, SquadSeat>{
          for (final MapEntry<String, SquadSeat> e in held.people.entries)
            if (only == null || only.contains(e.key)) e.key: e.value,
          ..._state.pending.people,
        },
        channelIds: only == null
            ? held.channelIds.union(_state.pending.channelIds)
            : _state.pending.channelIds,
      ),
    );
    return hasPending;
  }

  /// Starts the cooldowns for an alert the player was shown.
  void commit(SquadAlert alert, DateTime now) {
    _state = _state.copyWith(
      personNamedAt: <String, DateTime>{
        ..._state.personNamedAt,
        for (final String id in alert.userIds)
          if (_watch.watchesPerson(id)) id: now,
      },
      channelAlertedAt: alert.fromChannelWatch
          ? <String, DateTime>{..._state.channelAlertedAt, alert.channelId: now}
          : null,
    );
  }

  /// Whether at least one of [userIds] sits in [channelId].
  bool anySeated(String channelId, Iterable<String> userIds) =>
      seatedAmong(channelId, userIds).isNotEmpty;

  /// Those of [userIds] who sit in [channelId], in the same order.
  List<String> seatedAmong(String channelId, Iterable<String> userIds) {
    final Set<String> here = seatedIn(channelId);
    return <String>[
      for (final String id in userIds)
        if (here.contains(id)) id,
    ];
  }

  /// Everyone counted as sitting in [channelId].
  Set<String> seatedIn(String channelId) => <String>{
    for (final SquadSeat seat in _state.seats)
      if (seat.channelId == channelId) seat.userId,
  };
}
