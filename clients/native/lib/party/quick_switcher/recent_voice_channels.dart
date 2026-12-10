import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';

/// How many recent guild voice channels are kept per account.
const int kPartyRecentVoiceMax = 5;

/// One guild voice channel the player was connected to.
@immutable
final class RecentVoiceEntry {
  const RecentVoiceEntry({
    required this.guildId,
    required this.channelId,
    required this.connectedAtMs,
  });

  /// Reads one stored entry; null when it is not a map of the right shape.
  static RecentVoiceEntry? fromJson(Object? json) {
    if (json is! Map<String, Object?>) {
      return null;
    }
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
    return RecentVoiceEntry(
      guildId: guildId,
      channelId: channelId,
      connectedAtMs: connectedAtMs,
    );
  }

  final String guildId;
  final String channelId;

  /// When the player connected, in milliseconds since the epoch.
  final int connectedAtMs;

  LocalSettingJson toJson() => <String, Object?>{
    'guildId': guildId,
    'channelId': channelId,
    'connectedAtMs': connectedAtMs,
  };

  @override
  bool operator ==(Object other) =>
      other is RecentVoiceEntry &&
      other.guildId == guildId &&
      other.channelId == channelId &&
      other.connectedAtMs == connectedAtMs;

  @override
  int get hashCode => Object.hash(guildId, channelId, connectedAtMs);

  @override
  String toString() => 'RecentVoiceEntry($guildId/$channelId, $connectedAtMs)';
}

/// The recent guild voice channels, newest first, stored per account on this
/// device as `{'entries': [{guildId, channelId, connectedAtMs}, ...]}`.
const AccountSettingKey<LocalSettingJson> kPartyRecentVoiceChannelsKey =
    AccountSettingKey<LocalSettingJson>(
      'party_recent_voice_channels',
      defaultValue: <String, Object?>{},
      codec: JsonSettingCodec(),
    );

/// Puts [next] first, drops an older entry for the same channel and keeps at
/// most [max] entries.
List<RecentVoiceEntry> pushRecentVoice(
  List<RecentVoiceEntry> list,
  RecentVoiceEntry next, {
  int max = kPartyRecentVoiceMax,
}) {
  final List<RecentVoiceEntry> out = <RecentVoiceEntry>[next];
  for (final RecentVoiceEntry entry in list) {
    if (out.length >= max) {
      break;
    }
    if (entry.channelId != next.channelId) {
      out.add(entry);
    }
  }
  return List<RecentVoiceEntry>.unmodifiable(out.take(max));
}

/// Reads the stored value. Anything of the wrong shape reads as empty; a
/// malformed entry is dropped and the rest are kept.
List<RecentVoiceEntry> decodeRecentVoice(Object? json) {
  if (json is! Map<String, Object?>) {
    return const <RecentVoiceEntry>[];
  }
  final Object? entries = json['entries'];
  if (entries is! List<Object?>) {
    return const <RecentVoiceEntry>[];
  }
  final List<RecentVoiceEntry> out = <RecentVoiceEntry>[];
  final Set<String> seen = <String>{};
  for (final Object? item in entries) {
    final RecentVoiceEntry? entry = RecentVoiceEntry.fromJson(item);
    if (entry == null || !seen.add(entry.channelId)) {
      continue;
    }
    out.add(entry);
    if (out.length >= kPartyRecentVoiceMax) {
      break;
    }
  }
  return List<RecentVoiceEntry>.unmodifiable(out);
}

/// The value stored for [entries].
LocalSettingJson encodeRecentVoice(List<RecentVoiceEntry> entries) =>
    <String, Object?>{
      'entries': <Object?>[
        for (final RecentVoiceEntry entry in entries) entry.toJson(),
      ],
    };

/// Owns [kPartyRecentVoiceChannelsKey] for the signed-in account. With no
/// account the list is empty and [record] does nothing.
class RecentVoiceChannelsNotifier extends Notifier<List<RecentVoiceEntry>> {
  String? _userId;

  @override
  List<RecentVoiceEntry> build() {
    final String? userId = accountUserIdOrNull(ref, watch: true);
    _userId = userId;
    if (userId == null) {
      return const <RecentVoiceEntry>[];
    }
    final LocalSettingsStore store = ref.watch(localSettingsStoreProvider);
    return decodeRecentVoice(
      store.readAccount(kPartyRecentVoiceChannelsKey, userId: userId),
    );
  }

  /// Puts [entry] first and stores the list.
  void record(RecentVoiceEntry entry) {
    final String? userId = _userId;
    if (userId == null) {
      return;
    }
    final List<RecentVoiceEntry> next = pushRecentVoice(state, entry);
    if (listEquals(next, state)) {
      return;
    }
    ref
        .read(localSettingsStoreProvider)
        .writeAccount(
          kPartyRecentVoiceChannelsKey,
          encodeRecentVoice(next),
          userId: userId,
        );
    state = next;
  }
}

/// The recent guild voice channels of the signed-in account, newest first.
final NotifierProvider<RecentVoiceChannelsNotifier, List<RecentVoiceEntry>>
partyRecentVoiceChannelsProvider =
    NotifierProvider<RecentVoiceChannelsNotifier, List<RecentVoiceEntry>>(
      RecentVoiceChannelsNotifier.new,
      name: 'partyRecentVoiceChannels',
    );
