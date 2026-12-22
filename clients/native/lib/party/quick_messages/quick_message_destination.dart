import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Where a key sends a quick message. Never the open channel: behind a game
/// the player cannot see which one that is.
enum QuickMessageDestinationMode {
  /// Nowhere; the keys do nothing until the player chooses.
  none,

  /// The text chat of the call the player is in.
  currentCall,

  /// One channel the player picked ([PinnedQuickMessageChannel]).
  pinnedChannel,
}

const PartyEnumSetting<QuickMessageDestinationMode>
kQuickMessageDestinationMode = PartyEnumSetting<QuickMessageDestinationMode>(
  'party_quick_message_destination',
  values: QuickMessageDestinationMode.values,
  defaultValue: QuickMessageDestinationMode.none,
);

/// The channel the player picked for the keys.
@immutable
final class PinnedQuickMessageChannel {
  const PinnedQuickMessageChannel({
    required this.channelId,
    required this.name,
    this.guildId,
    this.guildName = '',
  });

  /// Reads a stored record; null when it is missing or of the wrong shape.
  static PinnedQuickMessageChannel? fromJson(LocalSettingJson json) {
    final Object? channelId = json['channelId'];
    final Object? guildId = json['guildId'];
    final Object? name = json['name'];
    final Object? guildName = json['guildName'];
    if (channelId is! String ||
        channelId.isEmpty ||
        (guildId != null && guildId is! String)) {
      return null;
    }
    return PinnedQuickMessageChannel(
      channelId: channelId,
      guildId: guildId is String && guildId.isNotEmpty ? guildId : null,
      name: name is String ? name : '',
      guildName: guildName is String ? guildName : '',
    );
  }

  final String channelId;

  /// Null for a direct message or a group.
  final String? guildId;

  /// The name when it was picked; the live name wins on screen.
  final String name;

  /// The name of its community when it was picked; empty when there is none
  /// or it was not known.
  final String guildName;

  LocalSettingJson toJson() => <String, Object?>{
    'channelId': channelId,
    'guildId': ?guildId,
    'name': name,
    if (guildName.isNotEmpty) 'guildName': guildName,
  };

  @override
  bool operator ==(Object other) =>
      other is PinnedQuickMessageChannel &&
      other.channelId == channelId &&
      other.guildId == guildId &&
      other.name == name &&
      other.guildName == guildName;

  @override
  int get hashCode => Object.hash(channelId, guildId, name, guildName);
}

/// The picked channel, stored per account on this device, so one account can
/// never send to another account's channel.
const AccountSettingKey<LocalSettingJson> kQuickMessagePinnedChannelKey =
    AccountSettingKey<LocalSettingJson>(
      'party_quick_message_pinned_channel',
      defaultValue: <String, Object?>{},
      codec: JsonSettingCodec(),
    );

/// Owns [kQuickMessagePinnedChannelKey]: the store has no change stream, so
/// every read and write goes through here.
class PinnedQuickMessageChannelNotifier
    extends Notifier<PinnedQuickMessageChannel?> {
  String? _userId;

  LocalSettingsStore get _store => ref.read(localSettingsStoreProvider);

  @override
  PinnedQuickMessageChannel? build() {
    final String? userId = accountUserIdOrNull(ref, watch: true);
    _userId = userId;
    if (userId == null) {
      return null;
    }
    return PinnedQuickMessageChannel.fromJson(
      ref
          .watch(localSettingsStoreProvider)
          .readAccount(kQuickMessagePinnedChannelKey, userId: userId),
    );
  }

  /// Sends to [channel] from now on; null forgets the picked channel.
  void pin(PinnedQuickMessageChannel? channel) {
    final String? userId = _userId;
    if (userId == null || state == channel) {
      return;
    }
    _store.writeAccount(
      kQuickMessagePinnedChannelKey,
      channel?.toJson() ?? const <String, Object?>{},
      userId: userId,
    );
    state = channel;
  }
}

final NotifierProvider<
  PinnedQuickMessageChannelNotifier,
  PinnedQuickMessageChannel?
>
pinnedQuickMessageChannelProvider =
    NotifierProvider<
      PinnedQuickMessageChannelNotifier,
      PinnedQuickMessageChannel?
    >(
      PinnedQuickMessageChannelNotifier.new,
      name: 'pinnedQuickMessageChannelProvider',
    );

/// Where a key press would send right now.
@immutable
sealed class QuickMessageDestination {
  const QuickMessageDestination();
}

final class QuickMessageDestinationReady extends QuickMessageDestination {
  const QuickMessageDestinationReady({required this.channelId, this.guildId});

  final String channelId;

  /// Null for a direct message or a group.
  final String? guildId;

  @override
  bool operator ==(Object other) =>
      other is QuickMessageDestinationReady &&
      other.channelId == channelId &&
      other.guildId == guildId;

  @override
  int get hashCode => Object.hash(channelId, guildId);

  @override
  String toString() => 'QuickMessageDestinationReady($guildId/$channelId)';
}

/// The player has not said where the keys send.
final class QuickMessageDestinationNotChosen extends QuickMessageDestination {
  const QuickMessageDestinationNotChosen();
}

/// The keys send to the call's chat and there is no connected call.
final class QuickMessageDestinationNotInCall extends QuickMessageDestination {
  const QuickMessageDestinationNotInCall();
}

/// Resolves the destination from the setting, the picked channel and the
/// call. A call counts only once it is connected.
QuickMessageDestination resolveQuickMessageDestination({
  required QuickMessageDestinationMode mode,
  required PinnedQuickMessageChannel? pinned,
  required bool callConnected,
  required String? callChannelId,
  required String? callGuildId,
}) {
  switch (mode) {
    case QuickMessageDestinationMode.none:
      return const QuickMessageDestinationNotChosen();
    case QuickMessageDestinationMode.currentCall:
      if (!callConnected || callChannelId == null || callChannelId.isEmpty) {
        return const QuickMessageDestinationNotInCall();
      }
      return QuickMessageDestinationReady(
        channelId: callChannelId,
        guildId: _nonEmpty(callGuildId),
      );
    case QuickMessageDestinationMode.pinnedChannel:
      if (pinned == null) {
        return const QuickMessageDestinationNotChosen();
      }
      return QuickMessageDestinationReady(
        channelId: pinned.channelId,
        guildId: _nonEmpty(pinned.guildId),
      );
  }
}

String? _nonEmpty(String? value) =>
    value == null || value.isEmpty ? null : value;
