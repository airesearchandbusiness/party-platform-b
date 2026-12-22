import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';

/// How many people are kept per account.
const int kRecentSquadMaxPeople = 100;

/// How long a person stays in the list after the last call with them.
const Duration kRecentSquadMaxAge = Duration(days: 30);

/// Shorter calls are not worth remembering.
const Duration kRecentSquadMinTogether = Duration(seconds: 60);

/// A call in the same channel that starts this soon after the last one ended
/// continues it (a dropped connection, a restart of the app).
const Duration kRecentSquadResumeWindow = Duration(minutes: 10);

/// Longest stored name, in UTF-16 code units.
const int kRecentSquadNameMax = 64;

/// Longest accepted id; anything longer is a damaged row.
const int kRecentSquadIdMax = 32;

/// An entry further in the future than this is a damaged row or a clock that
/// was badly wrong.
const Duration _kFutureSlack = Duration(hours: 24);

const int _kVersion = 1;

/// One person the player shared a call with, and the last call with them.
@immutable
final class RecentSquadEntry {
  const RecentSquadEntry({
    required this.userId,
    required this.name,
    required this.channelId,
    required this.lastAtMs,
    required this.togetherMs,
    this.guildId,
  });

  /// Reads one stored entry; null when any part of it has the wrong shape.
  static RecentSquadEntry? fromJson(Object? json) {
    if (json is! Map<String, Object?>) {
      return null;
    }
    final Object? userId = json['userId'];
    final Object? name = json['name'];
    final Object? guildId = json['guildId'];
    final Object? channelId = json['channelId'];
    final Object? lastAtMs = json['lastAtMs'];
    final Object? togetherMs = json['togetherMs'];
    if (!_isId(userId) ||
        !_isId(channelId) ||
        (guildId != null && !_isId(guildId)) ||
        name is! String ||
        lastAtMs is! int ||
        togetherMs is! int ||
        togetherMs < 0) {
      return null;
    }
    return RecentSquadEntry(
      userId: userId! as String,
      name: cleanRecentSquadName(name),
      guildId: guildId as String?,
      channelId: channelId! as String,
      lastAtMs: lastAtMs,
      togetherMs: togetherMs,
    );
  }

  static bool _isId(Object? value) =>
      value is String && value.isNotEmpty && value.length <= kRecentSquadIdMax;

  final String userId;

  /// Their name during the call, for when the account's cache no longer has
  /// them. May be empty.
  final String name;

  /// Null for direct and group calls.
  final String? guildId;
  final String channelId;

  /// When they were last in the call with the player, in ms since the epoch.
  final int lastAtMs;

  /// Time spent together in that call.
  final int togetherMs;

  LocalSettingJson toJson() => <String, Object?>{
    'userId': userId,
    'name': name,
    if (guildId != null) 'guildId': guildId,
    'channelId': channelId,
    'lastAtMs': lastAtMs,
    'togetherMs': togetherMs,
  };

  @override
  bool operator ==(Object other) =>
      other is RecentSquadEntry &&
      other.userId == userId &&
      other.name == name &&
      other.guildId == guildId &&
      other.channelId == channelId &&
      other.lastAtMs == lastAtMs &&
      other.togetherMs == togetherMs;

  @override
  int get hashCode =>
      Object.hash(userId, name, guildId, channelId, lastAtMs, togetherMs);

  // No name: this can reach a log.
  @override
  String toString() =>
      'RecentSquadEntry($userId, $guildId/$channelId, '
      'last $lastAtMs, together $togetherMs)';
}

/// The people the player shared a call with, stored per account on this
/// device as `{'v': 1, 'people': [...]}`.
const AccountSettingKey<LocalSettingJson> kPartyRecentSquadKey =
    AccountSettingKey<LocalSettingJson>(
      'party_recent_squad',
      defaultValue: <String, Object?>{},
      codec: JsonSettingCodec(),
    );

final RegExp _kControlCharacters = RegExp(
  r'[\u0000-\u001F\u007F-\u009F\u2028\u2029]+',
);

/// [name] on one line, trimmed, and at most [kRecentSquadNameMax] long
/// without cutting an emoji in half.
String cleanRecentSquadName(String name) {
  final String line = name.replaceAll(_kControlCharacters, ' ').trim();
  if (line.length <= kRecentSquadNameMax) {
    return line;
  }
  final bool splitsPair =
      (line.codeUnitAt(kRecentSquadNameMax - 1) & 0xFC00) == 0xD800;
  return line
      .substring(0, splitsPair ? kRecentSquadNameMax - 1 : kRecentSquadNameMax)
      .trimRight();
}

/// Whether [json] is a list this version of the app wrote.
bool isRecentSquadJson(Object? json) =>
    json is Map<String, Object?> &&
    json['v'] == _kVersion &&
    json['people'] is List<Object?>;

/// Reads the stored value. The wrong shape or an unknown version reads as
/// empty; damaged, duplicate, expired and far-future entries are dropped and
/// the rest are kept.
List<RecentSquadEntry> decodeRecentSquad(Object? json, {required int nowMs}) {
  if (!isRecentSquadJson(json)) {
    return const <RecentSquadEntry>[];
  }
  final List<Object?> people =
      (json! as Map<String, Object?>)['people']! as List<Object?>;
  return normalizeRecentSquad(
    people
        .map(RecentSquadEntry.fromJson)
        .nonNulls
        .where(
          (RecentSquadEntry e) =>
              e.lastAtMs - nowMs <= _kFutureSlack.inMilliseconds,
        ),
    nowMs: nowMs,
  );
}

/// The value stored for [entries].
LocalSettingJson encodeRecentSquad(List<RecentSquadEntry> entries) =>
    <String, Object?>{
      'v': _kVersion,
      'people': <Object?>[
        for (final RecentSquadEntry entry in entries) entry.toJson(),
      ],
    };

/// The list as it is kept and shown: without [excludedIds] and expired
/// entries, newest first, one entry per person, at most
/// [kRecentSquadMaxPeople].
List<RecentSquadEntry> normalizeRecentSquad(
  Iterable<RecentSquadEntry> entries, {
  required int nowMs,
  Set<String> excludedIds = const <String>{},
}) {
  final List<RecentSquadEntry> sorted = <RecentSquadEntry>[
    for (final RecentSquadEntry entry in entries)
      if (!excludedIds.contains(entry.userId) &&
          nowMs - entry.lastAtMs < kRecentSquadMaxAge.inMilliseconds)
        entry,
  ]..sort(_compare);
  final Set<String> seen = <String>{};
  return List<RecentSquadEntry>.unmodifiable(
    sorted
        .where((RecentSquadEntry entry) => seen.add(entry.userId))
        .take(kRecentSquadMaxPeople),
  );
}

int _compare(RecentSquadEntry a, RecentSquadEntry b) {
  final int byLast = b.lastAtMs.compareTo(a.lastAtMs);
  if (byLast != 0) {
    return byLast;
  }
  final int byTogether = b.togetherMs.compareTo(a.togetherMs);
  return byTogether != 0 ? byTogether : a.userId.compareTo(b.userId);
}
