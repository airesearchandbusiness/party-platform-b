// What the Android background push isolate needs to pick a Party sound,
// mirrored from the UI isolate (which owns the settings) into
// SharedPreferences, as upstream mirrors its sound switches in
// core/push/notification/sound_settings.dart.
//
// Stored in two parts: the per-account part (Mention switch, which syncs per
// account, and the player's names) under 'party_push_cue.<userId>', and the
// device part (streamer mode and the Gaming setting, both device-local)
// under 'party_push_cue.device'. So a push to another signed-in account
// follows streamer mode as it is now, not as it was when that account was
// last active.

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The player's sound choices and names, as the push isolate reads them:
/// one account's part joined with this device's part.
@immutable
class PartyPushCueSnapshot {
  const PartyPushCueSnapshot({
    required this.userId,
    required this.partySounds,
    required this.mentionSound,
    required this.streamerMutesSounds,
    required this.username,
    this.globalName,
    this.guildNicknames = const <String, String>{},
  });

  /// The account this snapshot belongs to.
  final String userId;

  /// The Gaming setting "Party sounds for DMs and mentions" (device part).
  final bool partySounds;

  /// The Mention switch in Settings > Notifications > Sounds (after its
  /// inheritance from Message and "disable all sounds").
  final bool mentionSound;

  /// Streamer mode is on with "Disable all sound effects" (device part).
  final bool streamerMutesSounds;

  final String username;
  final String? globalName;

  /// The player's nickname per guild id, for guilds where one is set.
  final Map<String, String> guildNicknames;

  /// The per-account part, stored under [partyPushCueSnapshotKey].
  Map<String, Object?> accountToJson() => <String, Object?>{
    'user_id': userId,
    'mention_sound': mentionSound,
    'username': username,
    'global_name': globalName,
    'guild_nicknames': guildNicknames,
  };

  /// The device part, stored under [kPartyPushCueDeviceKey].
  Map<String, Object?> deviceToJson() => <String, Object?>{
    'party_sounds': partySounds,
    'streamer_mutes_sounds': streamerMutesSounds,
  };

  /// The snapshot made of the [account] and [device] parts, or null when a
  /// field of either is missing or has the wrong type.
  static PartyPushCueSnapshot? fromJson({
    required Object? account,
    required Object? device,
  }) {
    if (account is! Map<String, Object?> || device is! Map<String, Object?>) {
      return null;
    }
    if (device case {
      'party_sounds': final bool partySounds,
      'streamer_mutes_sounds': final bool streamerMutesSounds,
    }) {
      if (account case {
        'user_id': final String userId,
        'mention_sound': final bool mentionSound,
        'username': final String username,
        'global_name': final String? globalName,
        'guild_nicknames': final Map<String, Object?> rawNicknames,
      }) {
        final Map<String, String> nicknames = <String, String>{};
        for (final MapEntry<String, Object?> entry in rawNicknames.entries) {
          final Object? nick = entry.value;
          if (nick is! String) {
            return null;
          }
          nicknames[entry.key] = nick;
        }
        return PartyPushCueSnapshot(
          userId: userId,
          partySounds: partySounds,
          mentionSound: mentionSound,
          streamerMutesSounds: streamerMutesSounds,
          username: username,
          globalName: globalName,
          guildNicknames: Map<String, String>.unmodifiable(nicknames),
        );
      }
    }
    return null;
  }

  @override
  bool operator ==(Object other) =>
      other is PartyPushCueSnapshot &&
      other.userId == userId &&
      other.partySounds == partySounds &&
      other.mentionSound == mentionSound &&
      other.streamerMutesSounds == streamerMutesSounds &&
      other.username == username &&
      other.globalName == globalName &&
      mapEquals(other.guildNicknames, guildNicknames);

  @override
  int get hashCode => Object.hash(
    userId,
    partySounds,
    mentionSound,
    streamerMutesSounds,
    username,
    globalName,
    Object.hashAllUnordered(
      guildNicknames.entries.map(
        (MapEntry<String, String> e) => Object.hash(e.key, e.value),
      ),
    ),
  );

  @override
  String toString() =>
      'PartyPushCueSnapshot(${jsonEncode(accountToJson())}, '
      '${jsonEncode(deviceToJson())})';
}

/// The SharedPreferences key of [userId]'s part of the snapshot.
String partyPushCueSnapshotKey(String userId) => 'party_push_cue.$userId';

/// The SharedPreferences key of the device part of the snapshot, shared by
/// every account on this device.
const String kPartyPushCueDeviceKey = 'party_push_cue.device';

/// Reads one string from SharedPreferences; a seam for tests.
typedef PartyPushCueStringReader = Future<String?> Function(String key);

/// Writes one string to SharedPreferences; a seam for tests.
typedef PartyPushCueStringWriter =
    Future<void> Function(String key, String value);

Future<String?> _readString(String key) =>
    SharedPreferencesAsync().getString(key);

Future<void> _writeString(String key, String value) =>
    SharedPreferencesAsync().setString(key, value);

Object? _decodeJson(String? raw) {
  if (raw == null || raw.isEmpty) {
    return null;
  }
  try {
    return jsonDecode(raw);
  } on FormatException {
    return null;
  }
}

/// The snapshot stored as the [account] and [device] strings, or null when
/// either is missing or not valid.
PartyPushCueSnapshot? decodePartyPushCueSnapshot({
  required String? account,
  required String? device,
}) => PartyPushCueSnapshot.fromJson(
  account: _decodeJson(account),
  device: _decodeJson(device),
);

/// The stored snapshot of [userId], with this device's part. Null (upstream
/// behaviour) for a null or empty id, a missing or broken value, or any
/// storage error; never throws.
Future<PartyPushCueSnapshot?> readPartyPushCueSnapshot(
  String? userId, {
  PartyPushCueStringReader readString = _readString,
}) async {
  if (userId == null || userId.isEmpty) {
    return null;
  }
  try {
    final PartyPushCueSnapshot? snapshot = decodePartyPushCueSnapshot(
      account: await readString(partyPushCueSnapshotKey(userId)),
      device: await readString(kPartyPushCueDeviceKey),
    );
    return snapshot?.userId == userId ? snapshot : null;
  } on Object {
    return null;
  }
}

/// Stores [snapshot]: its account part under its account, its device part
/// for every account. Storage errors are swallowed, as in upstream's
/// writePushNotificationSoundSettings: the push isolate then keeps the
/// previous snapshot or upstream behaviour.
Future<void> writePartyPushCueSnapshot(
  PartyPushCueSnapshot snapshot, {
  PartyPushCueStringWriter writeString = _writeString,
}) async {
  try {
    await writeString(
      kPartyPushCueDeviceKey,
      jsonEncode(snapshot.deviceToJson()),
    );
    await writeString(
      partyPushCueSnapshotKey(snapshot.userId),
      jsonEncode(snapshot.accountToJson()),
    );
  } on Object {
    return;
  }
}

/// Deletes [userId]'s part of the snapshot. The device part names nobody and
/// stays.
Future<void> deletePartyPushCueSnapshot(String userId) =>
    SharedPreferencesAsync().remove(partyPushCueSnapshotKey(userId));

/// Stores a snapshot; [writePartyPushCueSnapshot] in the app.
typedef PartyPushCueSnapshotWriter =
    Future<void> Function(PartyPushCueSnapshot snapshot);

/// Writes a snapshot only when it differs from the last one written, so a
/// rebuild that changes nothing costs no disk write.
class PartyPushCueSnapshotMirror {
  PartyPushCueSnapshotMirror(this._write);

  final PartyPushCueSnapshotWriter _write;
  PartyPushCueSnapshot? _last;

  /// Writes [next] unless it is null, has no account or equals the last
  /// snapshot written.
  void sync(PartyPushCueSnapshot? next) {
    if (next == null || next.userId.isEmpty || next == _last) {
      return;
    }
    _last = next;
    unawaited(_write(next));
  }
}
