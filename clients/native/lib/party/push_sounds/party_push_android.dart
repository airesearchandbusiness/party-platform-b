// The two places Android's notification code calls into Party: creating
// Party's channels, and picking the channel for one message notification.
// Both take the plugin so tests can drive them through its method channel.

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/push_sounds/party_push_channels.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_policy.dart';
import 'package:fluxer_app/party/push_sounds/party_push_cue_snapshot.dart';

/// Reads the stored snapshot of an account; a seam for tests.
typedef PartyPushCueSnapshotReader =
    Future<PartyPushCueSnapshot?> Function(String? userId);

Future<PartyPushCueSnapshot?> _readSnapshot(String? userId) =>
    readPartyPushCueSnapshot(userId);

/// Creates Party's DM and mention channels and deletes retired Party ids.
/// Runs after upstream's channels; never throws, so a failure here cannot
/// undo upstream's setup.
Future<void> setUpPartyAndroidPushChannels(
  AndroidFlutterLocalNotificationsPlugin android,
  FluxerLocalizations l10n,
) async {
  try {
    for (final AndroidNotificationChannel channel in partyAndroidPushChannels(
      l10n,
    )) {
      await android.createNotificationChannel(channel);
    }
    for (final String retired in kPartyRetiredPushChannelIds) {
      await android.deleteNotificationChannel(channelId: retired);
    }
  } on Object catch (e, st) {
    if (kDebugMode) {
      debugPrint('[Party][PushSounds] channel setup: $e\n$st');
    }
  }
}

/// The channel for one message notification. Reads the account's snapshot
/// and, when there is one, how the player left upstream's channels in
/// Android's settings (one platform call per notification, so a change
/// there applies to the next one). Never throws: any failure gives
/// [PartyPushChannelChoice.upstream].
Future<PartyPushChannelChoice> choosePartyAndroidPushChannel({
  required AndroidFlutterLocalNotificationsPlugin? android,
  required Map<String, String> payload,
  required String? body,
  required bool soundEnabled,
  PartyPushCueSnapshotReader readSnapshot = _readSnapshot,
}) async {
  try {
    final PartyPushCueSnapshot? snapshot = await readSnapshot(
      payload['target_user_id'],
    );
    if (snapshot == null || android == null) {
      return PartyPushChannelChoice.upstream;
    }
    final List<AndroidNotificationChannel> channels =
        await android.getNotificationChannels() ??
        const <AndroidNotificationChannel>[];
    return resolvePartyPushChannel(
      payload: payload,
      body: body,
      soundEnabled: soundEnabled,
      snapshot: snapshot,
      upstreamChannels: partyUpstreamChannelStates(channels),
    );
  } on Object catch (e, st) {
    // Without the channel states Party cannot tell whether the player
    // silenced upstream's channel, so it stays out of the way.
    if (kDebugMode) {
      debugPrint('[Party][PushSounds] channel choice: $e\n$st');
    }
    return PartyPushChannelChoice.upstream;
  }
}
