// Party's Android notification channels for direct messages and mentions.
//
// Migration rule: Android fixes a channel's sound and importance the first
// time the channel is created; later createNotificationChannel calls only
// update its name and description, and the player's own edits in system
// settings always win. So a new Party sound or importance needs a new id
// with the next `_vN` suffix, and the old id goes into
// [kPartyRetiredPushChannelIds] so it is deleted on the next start.
// Upstream `fluxer_*` channels are never deleted or recreated here: the
// player's edits to them must survive, and the "Party sounds" setting off
// must bring them back exactly as they were.

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

/// Channel for direct messages that play Party's DM sound.
const String kPartyPushDirectMessageChannelId = 'party_direct_messages_v1';

/// Channel for server messages that mention the player, with Party's
/// mention sound.
const String kPartyPushMentionChannelId = 'party_mentions_v1';

/// The `res/raw` name of Party's DM sound (a byte copy of
/// `assets/sounds/party-direct-message.mp3`).
const String kPartyPushDirectMessageSoundRaw = 'party_direct_message';

/// The `res/raw` name of Party's mention sound (a byte copy of
/// `assets/sounds/party-mention.mp3`).
const String kPartyPushMentionSoundRaw = 'party_mention';

const AndroidNotificationSound kPartyPushDirectMessageAndroidSound =
    RawResourceAndroidNotificationSound(kPartyPushDirectMessageSoundRaw);

const AndroidNotificationSound kPartyPushMentionAndroidSound =
    RawResourceAndroidNotificationSound(kPartyPushMentionSoundRaw);

/// Earlier Party channel ids, deleted when the channels are set up. May only
/// hold `party_` ids that are no longer in use; see the migration rule at
/// the top of this file.
const List<String> kPartyRetiredPushChannelIds = <String>[];

/// The product name in the channel names. The channels are created from
/// the background push isolate too, where the instance's runtime config is
/// not loaded, so this is the build's product name.
const String kPartyPushChannelProductName =
    InstanceConstants.defaultProductName;

/// The name of the Party DM channel in Android's settings.
String partyPushDirectMessageChannelName(FluxerLocalizations l10n) =>
    l10n.partyNotificationChannelDirectMessages(kPartyPushChannelProductName);

/// The name of the Party mention channel in Android's settings.
String partyPushMentionChannelName(FluxerLocalizations l10n) =>
    l10n.partyNotificationChannelMentions(kPartyPushChannelProductName);

/// The description of both Party channels.
String partyPushChannelDescription(FluxerLocalizations l10n) =>
    l10n.partyNotificationChannelDescription(kPartyPushChannelProductName);

/// The Party channels, as created at start-up on Android. They carry the
/// same importance and sound as the notifications posted on them, so a
/// channel created from a notification (if this setup failed) is the same.
List<AndroidNotificationChannel> partyAndroidPushChannels(
  FluxerLocalizations l10n,
) {
  final String description = partyPushChannelDescription(l10n);
  return <AndroidNotificationChannel>[
    AndroidNotificationChannel(
      kPartyPushDirectMessageChannelId,
      partyPushDirectMessageChannelName(l10n),
      description: description,
      importance: Importance.high,
      sound: kPartyPushDirectMessageAndroidSound,
    ),
    AndroidNotificationChannel(
      kPartyPushMentionChannelId,
      partyPushMentionChannelName(l10n),
      description: description,
      importance: Importance.high,
      sound: kPartyPushMentionAndroidSound,
    ),
  ];
}
