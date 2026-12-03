import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';

/// The guild voice channel the player was last connected to, per account.
@immutable
final class LastVoiceChannel {
  const LastVoiceChannel({
    required this.guildId,
    required this.channelId,
    required this.channelName,
    required this.guildName,
    required this.connectedAtMs,
  });

  /// Reads a stored record; null when it is missing or of the wrong shape.
  static LastVoiceChannel? fromJson(LocalSettingJson json) {
    final Object? guildId = json['guildId'];
    final Object? channelId = json['channelId'];
    final Object? connectedAtMs = json['connectedAtMs'];
    if (guildId is! String ||
        guildId.isEmpty ||
        channelId is! String ||
        channelId.isEmpty ||
        connectedAtMs is! int) {
      return null;
    }
    final Object? channelName = json['channelName'];
    final Object? guildName = json['guildName'];
    return LastVoiceChannel(
      guildId: guildId,
      channelId: channelId,
      channelName: channelName is String ? channelName : '',
      guildName: guildName is String ? guildName : '',
      connectedAtMs: connectedAtMs,
    );
  }

  final String guildId;
  final String channelId;

  /// The channel's name when it was recorded; the live name wins on screen.
  final String channelName;
  final String guildName;

  /// When the player was connected, in milliseconds since the epoch.
  final int connectedAtMs;

  LocalSettingJson toJson() => <String, Object?>{
    'guildId': guildId,
    'channelId': channelId,
    'channelName': channelName,
    'guildName': guildName,
    'connectedAtMs': connectedAtMs,
  };

  @override
  bool operator ==(Object other) =>
      other is LastVoiceChannel &&
      other.guildId == guildId &&
      other.channelId == channelId &&
      other.channelName == channelName &&
      other.guildName == guildName &&
      other.connectedAtMs == connectedAtMs;

  @override
  int get hashCode =>
      Object.hash(guildId, channelId, channelName, guildName, connectedAtMs);

  @override
  String toString() =>
      'LastVoiceChannel($guildId/$channelId "#$channelName", $connectedAtMs)';
}

/// The last guild voice channel, stored per account on this device.
const AccountSettingKey<LocalSettingJson> kPartyLastVoiceChannelKey =
    AccountSettingKey<LocalSettingJson>(
      'party_last_voice_channel',
      defaultValue: <String, Object?>{},
      codec: JsonSettingCodec(),
    );

/// When the player last dismissed the rejoin offer (milliseconds since the
/// epoch; 0 for never). A dismissal hides only the record it was made on:
/// the next connection writes a newer record and the offer returns.
const AccountSettingKey<int> kPartyLastVoiceDismissedAtKey =
    AccountSettingKey<int>(
      'party_last_voice_dismissed_at_ms',
      defaultValue: 0,
      codec: IntSettingCodec(),
    );

/// The current time in milliseconds since the epoch; overridden in tests.
final Provider<int Function()> partyRejoinClockProvider =
    Provider<int Function()>(
      (Ref ref) =>
          () => DateTime.now().millisecondsSinceEpoch,
    );

/// The stored record and its dismissal, for the signed-in account.
@immutable
final class LastVoiceChannelMemory {
  const LastVoiceChannelMemory({this.record, this.dismissedAtMs});

  final LastVoiceChannel? record;

  /// Null when the offer was never dismissed.
  final int? dismissedAtMs;

  @override
  bool operator ==(Object other) =>
      other is LastVoiceChannelMemory &&
      other.record == record &&
      other.dismissedAtMs == dismissedAtMs;

  @override
  int get hashCode => Object.hash(record, dismissedAtMs);
}

/// Owns [kPartyLastVoiceChannelKey] and [kPartyLastVoiceDismissedAtKey]:
/// the store has no change stream, so every read and write goes through
/// here.
class LastVoiceChannelNotifier extends Notifier<LastVoiceChannelMemory> {
  String? _userId;

  LocalSettingsStore get _store => ref.read(localSettingsStoreProvider);

  @override
  LastVoiceChannelMemory build() {
    final String? userId = accountUserIdOrNull(ref, watch: true);
    _userId = userId;
    if (userId == null) {
      return const LastVoiceChannelMemory();
    }
    final LocalSettingsStore store = ref.watch(localSettingsStoreProvider);
    final int dismissedAt = store.readAccount(
      kPartyLastVoiceDismissedAtKey,
      userId: userId,
    );
    return LastVoiceChannelMemory(
      record: LastVoiceChannel.fromJson(
        store.readAccount(kPartyLastVoiceChannelKey, userId: userId),
      ),
      dismissedAtMs: dismissedAt > 0 ? dismissedAt : null,
    );
  }

  /// Remembers [record] as the last voice channel.
  void remember(LastVoiceChannel record) {
    final String? userId = _userId;
    if (userId == null || state.record == record) {
      return;
    }
    _store.writeAccount(
      kPartyLastVoiceChannelKey,
      record.toJson(),
      userId: userId,
    );
    state = LastVoiceChannelMemory(
      record: record,
      dismissedAtMs: state.dismissedAtMs,
    );
  }

  /// Hides the offer for the current record.
  void dismiss() {
    final String? userId = _userId;
    if (userId == null) {
      return;
    }
    final int now = ref.read(partyRejoinClockProvider)();
    _store.writeAccount(kPartyLastVoiceDismissedAtKey, now, userId: userId);
    state = LastVoiceChannelMemory(record: state.record, dismissedAtMs: now);
  }
}

/// The last voice channel of the signed-in account and its dismissal.
final NotifierProvider<LastVoiceChannelNotifier, LastVoiceChannelMemory>
partyLastVoiceChannelProvider =
    NotifierProvider<LastVoiceChannelNotifier, LastVoiceChannelMemory>(
      LastVoiceChannelNotifier.new,
    );
