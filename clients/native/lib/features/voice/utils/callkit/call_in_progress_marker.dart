import 'package:fluxer_app/features/voice/utils/callkit/callkit_policy.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String kVoiceCallInProgressChannelIdKey =
    'voice_call_in_progress_channel_id';

/// A call the app was still in when it died, and this device's connection to
/// it. The connection is null when the app died before it was known.
typedef InterruptedVoiceCall = ({String channelId, String? connectionId});

Future<void> markVoiceCallInProgress(
  String channelId, {
  String? connectionId,
}) async {
  try {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    // One value, so the two ids can never come from different calls. Neither
    // contains a space.
    await prefs.setString(
      kVoiceCallInProgressChannelIdKey,
      connectionId == null ? channelId : '$channelId $connectionId',
    );
  } on Object {
    return;
  }
}

Future<void> clearVoiceCallInProgress() async {
  try {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(kVoiceCallInProgressChannelIdKey);
  } on Object {
    return;
  }
}

Future<InterruptedVoiceCall?> takeInterruptedVoiceCall() async {
  try {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? marker = prefs.getString(kVoiceCallInProgressChannelIdKey);
    await prefs.remove(kVoiceCallInProgressChannelIdKey);
    if (marker == null || marker.isEmpty) {
      return null;
    }
    final int space = marker.indexOf(' ');
    return space < 0
        ? (channelId: marker, connectionId: null)
        : (
            channelId: marker.substring(0, space),
            connectionId: marker.substring(space + 1),
          );
  } on Object {
    return null;
  }
}

/// Keeps the marker in step with the call. Writes run one after another, so
/// a late one cannot bring the marker back after the player left.
class VoiceCallInProgressRecorder {
  Future<void> _last = Future<void>.value();

  Future<InterruptedVoiceCall?> take() => _enqueue(takeInterruptedVoiceCall);

  Future<void> clear() => _enqueue(clearVoiceCallInProgress);

  Future<void> record(
    VoiceCallKitVoiceSnapshot? previous,
    VoiceCallKitVoiceSnapshot next,
  ) async {
    if (!next.isInVoice) {
      if (previous?.isInVoice ?? false) {
        await clear();
      }
      return;
    }
    final String? connectionId = next.activeConnectionId;
    if (didJoinVoiceCall(previous: previous, next: next) ||
        (connectionId != null &&
            connectionId != previous?.activeConnectionId)) {
      await _enqueue(
        () => markVoiceCallInProgress(
          next.channelId!,
          connectionId: connectionId,
        ),
      );
    }
  }

  Future<T> _enqueue<T>(Future<T> Function() action) {
    final Future<T> result = _last.then((_) => action());
    _last = result;
    return result;
  }
}
