import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry.dart';

/// How often a running call is written down.
const Duration kRecentSquadCheckpoint = Duration(minutes: 5);

/// The most time one gap between two observations can add: a minute above
/// [kRecentSquadCheckpoint]. A PC that slept for the night, or a clock that
/// jumped, adds this at most.
const Duration kRecentSquadMaxStep = Duration(minutes: 6);

typedef RecentSquadRosterPerson = ({String name, bool bot});

/// Who is in the player's current call right now, without the player.
@immutable
final class RecentSquadRoster {
  RecentSquadRoster({
    required this.accountId,
    required this.callKey,
    required this.channelId,
    required this.accruing,
    required Map<String, RecentSquadRosterPerson> people,
    this.guildId,
  }) : people = Map<String, RecentSquadRosterPerson>.unmodifiable(people);

  final String accountId;

  /// Which call this is; a different key is a different call.
  final String callKey;
  final String? guildId;
  final String channelId;

  /// Whether time counts: false while connecting or reconnecting, when the
  /// player hears nobody.
  final bool accruing;

  /// User id to name and kind.
  final Map<String, RecentSquadRosterPerson> people;

  @override
  bool operator ==(Object other) =>
      other is RecentSquadRoster &&
      other.accountId == accountId &&
      other.callKey == callKey &&
      other.guildId == guildId &&
      other.channelId == channelId &&
      other.accruing == accruing &&
      mapEquals(other.people, people);

  @override
  int get hashCode => Object.hash(
    accountId,
    callKey,
    guildId,
    channelId,
    accruing,
    Object.hashAllUnordered(people.keys),
  );
}

/// What the running call knows about one person.
typedef RecentSquadMate = ({String name, int togetherMs, int lastAtMs});

/// The running call, as a value: every change makes a new one.
@immutable
final class RecentSquadCall {
  const RecentSquadCall._({
    required this.accountId,
    required this.callKey,
    required this.guildId,
    required this.channelId,
    required this.startedAtMs,
    required this.baseline,
    required this.mates,
    required this.botIds,
    required this.presentIds,
    required this.accruing,
    required this.lastObservedMs,
    required this.removedIds,
  });

  /// Starts a call. [baseline] is the stored list at this moment;
  /// [removedIds] are people the player already took off the list during the
  /// call this one continues.
  factory RecentSquadCall.start(
    RecentSquadRoster roster, {
    required int nowMs,
    required List<RecentSquadEntry> baseline,
    Set<String> removedIds = const <String>{},
  }) => advanceRecentSquadCall(
    RecentSquadCall._(
      accountId: roster.accountId,
      callKey: roster.callKey,
      guildId: roster.guildId,
      channelId: roster.channelId,
      startedAtMs: nowMs,
      baseline: baseline,
      mates: const <String, RecentSquadMate>{},
      botIds: const <String>{},
      presentIds: const <String>{},
      accruing: false,
      lastObservedMs: nowMs,
      removedIds: removedIds,
    ),
    roster,
    nowMs: nowMs,
  );

  final String accountId;
  final String callKey;
  final String? guildId;
  final String channelId;
  final int startedAtMs;

  /// The stored list when the call began. Results are always computed from
  /// it, so writing the list twice does not count time twice.
  final List<RecentSquadEntry> baseline;

  /// Everyone who has been in the call, without bots.
  final Map<String, RecentSquadMate> mates;
  final Set<String> botIds;

  /// Who was in the call, without bots, when it was last observed.
  final Set<String> presentIds;
  final bool accruing;
  final int lastObservedMs;

  /// People the player took off the list; they stay off for this call.
  final Set<String> removedIds;

  /// The call after the player cleared the list: nobody who has been in it
  /// comes back; someone who joins later is recorded as usual.
  RecentSquadCall cleared() => _copyWith(
    baseline: const <RecentSquadEntry>[],
    removedIds: Set<String>.unmodifiable(<String>{
      ...removedIds,
      ...mates.keys,
    }),
  );

  /// Takes [userIds] off the list for the rest of the call.
  RecentSquadCall forget(Set<String> userIds) => _copyWith(
    baseline: List<RecentSquadEntry>.unmodifiable(
      baseline.where((RecentSquadEntry e) => !userIds.contains(e.userId)),
    ),
    removedIds: Set<String>.unmodifiable(<String>{...removedIds, ...userIds}),
  );

  RecentSquadCall _copyWith({
    List<RecentSquadEntry>? baseline,
    Set<String>? removedIds,
    Map<String, RecentSquadMate>? mates,
    Set<String>? botIds,
    Set<String>? presentIds,
    bool? accruing,
    int? lastObservedMs,
  }) => RecentSquadCall._(
    accountId: accountId,
    callKey: callKey,
    guildId: guildId,
    channelId: channelId,
    startedAtMs: startedAtMs,
    baseline: baseline ?? this.baseline,
    mates: mates ?? this.mates,
    botIds: botIds ?? this.botIds,
    presentIds: presentIds ?? this.presentIds,
    accruing: accruing ?? this.accruing,
    lastObservedMs: lastObservedMs ?? this.lastObservedMs,
    removedIds: removedIds ?? this.removedIds,
  );
}

/// Counts the time since [call] was last observed for everyone who was
/// present then, and takes over who is present now from [roster].
RecentSquadCall advanceRecentSquadCall(
  RecentSquadCall call,
  RecentSquadRoster roster, {
  required int nowMs,
}) {
  final Set<String> botIds = Set<String>.unmodifiable(<String>{
    ...call.botIds,
    for (final MapEntry<String, RecentSquadRosterPerson> person
        in roster.people.entries)
      if (person.value.bot) person.key,
  });
  final Map<String, RecentSquadMate> mates = <String, RecentSquadMate>{
    for (final MapEntry<String, RecentSquadMate> mate in call.mates.entries)
      if (!botIds.contains(mate.key)) mate.key: mate.value,
  };

  if (call.accruing) {
    final int step = (nowMs - call.lastObservedMs).clamp(
      0,
      kRecentSquadMaxStep.inMilliseconds,
    );
    // After a long gap this is when they were last known to be there, not
    // the moment the computer woke up.
    final int seenAtMs = math.min(nowMs, call.lastObservedMs + step);
    for (final String userId in call.presentIds) {
      final RecentSquadMate? mate = mates[userId];
      if (mate != null) {
        mates[userId] = (
          name: mate.name,
          togetherMs: mate.togetherMs + step,
          lastAtMs: seenAtMs,
        );
      }
    }
  }

  final Set<String> presentIds = <String>{};
  for (final MapEntry<String, RecentSquadRosterPerson> person
      in roster.people.entries) {
    if (botIds.contains(person.key)) {
      continue;
    }
    presentIds.add(person.key);
    final RecentSquadMate? mate = mates[person.key];
    final String name = cleanRecentSquadName(person.value.name);
    mates[person.key] = (
      name: name.isEmpty ? mate?.name ?? '' : name,
      togetherMs: mate?.togetherMs ?? 0,
      lastAtMs: mate == null || roster.accruing ? nowMs : mate.lastAtMs,
    );
  }

  return call._copyWith(
    mates: Map<String, RecentSquadMate>.unmodifiable(mates),
    botIds: botIds,
    presentIds: Set<String>.unmodifiable(presentIds),
    accruing: roster.accruing,
    lastObservedMs: nowMs,
  );
}

/// The list as it should be stored now: the call's baseline with everyone
/// who spent long enough in [call]. Always computed from the baseline, so
/// calling it again gives the same result.
List<RecentSquadEntry> mergeRecentSquad(
  RecentSquadCall call, {
  required int nowMs,
  Set<String> blockedIds = const <String>{},
}) {
  final Map<String, RecentSquadEntry> byId = <String, RecentSquadEntry>{
    for (final RecentSquadEntry entry in call.baseline)
      if (!call.botIds.contains(entry.userId)) entry.userId: entry,
  };
  for (final MapEntry<String, RecentSquadMate> item in call.mates.entries) {
    final RecentSquadMate mate = item.value;
    if (mate.togetherMs <= 0) {
      continue;
    }
    final RecentSquadEntry? before = byId[item.key];
    final bool resumed =
        before != null &&
        before.channelId == call.channelId &&
        (call.startedAtMs - before.lastAtMs).abs() <=
            kRecentSquadResumeWindow.inMilliseconds;
    if (!resumed && mate.togetherMs < kRecentSquadMinTogether.inMilliseconds) {
      continue;
    }
    byId[item.key] = RecentSquadEntry(
      userId: item.key,
      name: mate.name.isEmpty ? before?.name ?? '' : mate.name,
      guildId: call.guildId,
      channelId: call.channelId,
      lastAtMs: resumed
          ? math.max(before.lastAtMs, mate.lastAtMs)
          : mate.lastAtMs,
      togetherMs: mate.togetherMs + (resumed ? before.togetherMs : 0),
    );
  }
  return normalizeRecentSquad(
    byId.values,
    nowMs: nowMs,
    excludedIds: <String>{...call.removedIds, ...blockedIds},
  );
}
