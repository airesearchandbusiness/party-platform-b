// Which Android channel, and so which sound, a message notification uses.
// Pure: the caller reads the snapshot, this decides.

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fluxer_app/core/push/android/channels.dart';
import 'package:fluxer_app/core/push/notification/localization.dart';
import 'package:fluxer_app/core/push/notification/payload.dart';
import 'package:fluxer_app/core/push/notification/sound.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/push_sounds/party_push_channels.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_snapshot.dart';

/// Where a message notification goes on Android.
enum PartyPushChannelChoice {
  /// Upstream's own channel and sound, exactly as without Party.
  upstream,

  /// The Party DM channel, with Party's DM sound.
  partyDirectMessage,

  /// The Party mention channel, with Party's mention sound.
  partyMention,

  /// Upstream's silent DM channel: shown, no sound.
  silentDirectMessage,

  /// Upstream's silent message channel: shown, no sound.
  silentMessage,
}

/// How the player left one of upstream's sounding channels in Android's
/// settings.
enum PartyUpstreamChannelState {
  /// As upstream created it, or not created yet.
  standard,

  /// Still sounds, but with another sound or without vibration.
  customised,

  /// Turned off, lowered below default importance (no sound, no pop-up),
  /// or set to no sound.
  quietened,
}

/// Upstream's sounding channels a Party channel stands in for, with the
/// sound each was created with.
const Map<String, String> _kUpstreamChannelSounds = <String, String>{
  kAndroidPushMessageChannelId: kPushNotificationMessageSoundRaw,
  kAndroidPushDirectMessageChannelId: kPushNotificationDirectMessageSoundRaw,
  kAndroidPushForumThreadCreatedChannelId: kPushNotificationMessageSoundRaw,
};

/// The state of each of upstream's sounding channels in [channels] (as
/// `getNotificationChannels` reports them). Channels not listed are
/// [PartyUpstreamChannelState.standard].
Map<String, PartyUpstreamChannelState> partyUpstreamChannelStates(
  Iterable<AndroidNotificationChannel> channels,
) {
  final Map<String, PartyUpstreamChannelState> states =
      <String, PartyUpstreamChannelState>{};
  for (final AndroidNotificationChannel channel in channels) {
    final String? createdSound = _kUpstreamChannelSounds[channel.id];
    if (createdSound == null) {
      continue;
    }
    final int importance = channel.importance.value;
    final bool lowered =
        importance != Importance.unspecified.value &&
        importance < Importance.defaultImportance.value;
    final AndroidNotificationSound? sound = channel.sound;
    if (lowered || !channel.playSound) {
      states[channel.id] = PartyUpstreamChannelState.quietened;
    } else if (sound is! RawResourceAndroidNotificationSound ||
        sound.sound != createdSound ||
        !channel.enableVibration) {
      states[channel.id] = PartyUpstreamChannelState.customised;
    } else {
      states[channel.id] = PartyUpstreamChannelState.standard;
    }
  }
  return states;
}

/// Picks the channel for a message notification.
///
/// [upstreamChannels] is how the player left upstream's channels in
/// Android's settings ([partyUpstreamChannelStates]); the one that counts
/// is the channel upstream would post this notification on.
///
/// In order:
/// 1. [PartyPushChannelChoice.upstream] for a clear payload, when upstream
///    already mutes it ([soundEnabled] false: the Message or DM sound switch
///    is off), without a snapshot, or when the snapshot belongs to another
///    account.
/// 2. Upstream when the player turned that upstream channel off, lowered it
///    or took its sound away: Party never brings back a notification or a
///    sound the player removed there.
/// 3. Silent when streamer mode mutes sounds, whatever the Party sounds
///    setting (upstream's silent channels need no Party channel).
/// 4. Upstream when Party sounds are turned off, or when the player gave
///    that upstream channel another sound or took its vibration away.
/// 5. A DM uses the Party DM channel.
/// 6. A new forum post stays upstream.
/// 7. A server message whose text names the player uses the Party mention
///    channel, or is silent when the Mention sound is off (as on desktop).
/// 8. Anything else stays upstream.
///
/// Known limit: with the Message sound off and Mention explicitly on, a
/// mention stays silent on the phone, because rule 1 defers to upstream's
/// per-type switch, which only knows Message and DM.
PartyPushChannelChoice resolvePartyPushChannel({
  required Map<String, String> payload,
  required String? body,
  required bool soundEnabled,
  required PartyPushCueSnapshot? snapshot,
  required Map<String, PartyUpstreamChannelState> upstreamChannels,
}) {
  if (isNotificationClearPayload(payload) ||
      !soundEnabled ||
      snapshot == null ||
      snapshot.userId != payload['target_user_id']) {
    return PartyPushChannelChoice.upstream;
  }
  final PartyUpstreamChannelState upstreamState =
      upstreamChannels[androidPushChannelId(payload)] ??
      PartyUpstreamChannelState.standard;
  if (upstreamState == PartyUpstreamChannelState.quietened) {
    return PartyPushChannelChoice.upstream;
  }
  final bool directMessage = isDmPushPayload(payload);
  if (snapshot.streamerMutesSounds) {
    return directMessage
        ? PartyPushChannelChoice.silentDirectMessage
        : PartyPushChannelChoice.silentMessage;
  }
  if (!snapshot.partySounds ||
      upstreamState == PartyUpstreamChannelState.customised) {
    return PartyPushChannelChoice.upstream;
  }
  if (directMessage) {
    return PartyPushChannelChoice.partyDirectMessage;
  }
  if (isForumThreadCreatedPushPayload(payload)) {
    return PartyPushChannelChoice.upstream;
  }
  if (pushBodyMentionsPlayer(
    body,
    partyPushNamesFor(snapshot, payload['guild_id']),
  )) {
    return snapshot.mentionSound
        ? PartyPushChannelChoice.partyMention
        : PartyPushChannelChoice.silentMessage;
  }
  return PartyPushChannelChoice.upstream;
}

/// The names the player can be mentioned by in [guildId].
///
/// The server renders a mention with the guild nickname when there is one,
/// so in a guild where the player has a nickname only that counts: there
/// `@username` or `@global name` is almost always another member with the
/// same name. Elsewhere, the global name and username, without nulls or
/// repeats.
List<String> partyPushNamesFor(PartyPushCueSnapshot snapshot, String? guildId) {
  final String? nickname = guildId == null
      ? null
      : snapshot.guildNicknames[guildId];
  if (nickname != null && nickname.trim().isNotEmpty) {
    return <String>[nickname];
  }
  return <String>{
    snapshot.username,
    ?snapshot.globalName,
  }.toList(growable: false);
}

final RegExp _kNameCharacter = RegExp(r'[\p{L}\p{N}_]', unicode: true);

/// Whether [body] mentions one of [names] as `@name`.
///
/// The server renders a user mention as `@` plus the name it shows (guild
/// nickname, else global name, else username), so this looks for that text,
/// ignoring case. The name must end there: the next character is the end
/// of the text or anything but a letter, digit or `_`, where dots directly
/// after the name only count as punctuation when no letter, digit or `_`
/// follows them (`@name.` matches, `@name.x` does not). Blank names, and
/// `everyone` and `here`, are ignored, so `@everyone` and `@here` never
/// match.
///
/// Known false positive: a role mention renders the same way, so a role
/// named exactly like the player matches.
bool pushBodyMentionsPlayer(String? body, Iterable<String> names) {
  if (body == null || body.isEmpty) {
    return false;
  }
  final String text = body.toLowerCase();
  for (final String name in names) {
    if (name.trim().isEmpty) {
      continue;
    }
    final String lower = name.toLowerCase();
    if (lower == 'everyone' || lower == 'here') {
      continue;
    }
    final String needle = '@$lower';
    int from = 0;
    while (true) {
      final int at = text.indexOf(needle, from);
      if (at < 0) {
        break;
      }
      if (_nameEndsAt(text, at + needle.length)) {
        return true;
      }
      from = at + 1;
    }
  }
  return false;
}

bool _nameEndsAt(String text, int index) {
  int next = index;
  while (next < text.length && text.codeUnitAt(next) == 0x2E) {
    next++;
  }
  return next >= text.length ||
      _kNameCharacter.matchAsPrefix(text, next) == null;
}

/// One Android channel as a notification uses it. `sound` is the sound to
/// play when the notification alerts; null plays none.
typedef PartyAndroidPushChannel = ({
  String id,
  String name,
  String description,
  AndroidNotificationSound? sound,
});

/// The channel, name, description and sound for [choice]. The upstream and
/// silent choices map to upstream's channels exactly.
PartyAndroidPushChannel partyAndroidPushChannelFor(
  PartyPushChannelChoice choice,
  Map<String, String> payload,
) {
  final FluxerLocalizations l10n = pushNotificationLocalizations();
  final String upstreamDescription = l10n.notificationChannelDescription;
  return switch (choice) {
    PartyPushChannelChoice.upstream => (
      id: androidPushChannelId(payload),
      name: androidPushChannelName(payload),
      description: upstreamDescription,
      sound: resolvePushNotificationAndroidSound(payload),
    ),
    PartyPushChannelChoice.silentDirectMessage => (
      id: kAndroidPushSilentDirectMessageChannelId,
      name: l10n.notificationChannelDirectMessagesSilent,
      description: upstreamDescription,
      sound: null,
    ),
    PartyPushChannelChoice.silentMessage => (
      id: kAndroidPushSilentMessageChannelId,
      name: l10n.notificationChannelMessagesSilent,
      description: upstreamDescription,
      sound: null,
    ),
    PartyPushChannelChoice.partyDirectMessage => (
      id: kPartyPushDirectMessageChannelId,
      name: partyPushDirectMessageChannelName(l10n),
      description: partyPushChannelDescription(l10n),
      sound: kPartyPushDirectMessageAndroidSound,
    ),
    PartyPushChannelChoice.partyMention => (
      id: kPartyPushMentionChannelId,
      name: partyPushMentionChannelName(l10n),
      description: partyPushChannelDescription(l10n),
      sound: kPartyPushMentionAndroidSound,
    ),
  };
}
