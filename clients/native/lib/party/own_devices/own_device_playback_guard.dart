import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/party/own_devices/own_device_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// The local mutes voice playback uses, with the player's own user id
/// muted while [guardOn].
///
/// Playback only ever reaches remote microphone tracks, so muting the
/// player's own id never touches this device's microphone; it silences only
/// what the player's other devices publish. The result is a new map: [base]
/// (and the saved per-user mutes behind it) is never changed. With the
/// guard off, or no signed-in user, [base] itself is returned.
Map<String, bool> partyLocalMutesWithOwnDevices(
  Map<String, bool> base, {
  required String? currentUserId,
  required bool guardOn,
}) {
  if (!guardOn || currentUserId == null || currentUserId.isEmpty) {
    return base;
  }
  return <String, bool>{...base, currentUserId: true};
}

/// Whether the "Don't play my other devices here" switch is on.
final Provider<bool> partyOwnDevicePlaybackGuardProvider = Provider<bool>(
  (Ref ref) => ref.watch(partySettingProvider(kPartyMuteOwnOtherDevices)),
  name: 'partyOwnDevicePlaybackGuardProvider',
);
