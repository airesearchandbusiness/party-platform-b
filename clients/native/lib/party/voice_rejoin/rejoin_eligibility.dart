import 'package:fluxer_app/party/voice_rejoin/last_voice_channel.dart';

/// How long after a voice session the user area still offers to rejoin it.
/// TUNE: a week covers "same squad, next evening" and "next weekend's
/// session" without offering channels from a forgotten past.
const Duration kRejoinMaxAge = Duration(days: 7);

/// Whether to offer rejoining [record]; returns the record to offer, or null.
///
/// Offers only when the player is not in voice, no join is waiting for the
/// connection, the channel still exists, the player may connect to it
/// (the caller re-reads both after READY), the record is younger than
/// [kRejoinMaxAge], and the player has not dismissed the offer since the
/// record was written. Unknown permission bits count as allowed: the
/// server is the final judge and the join shows its answer.
LastVoiceChannel? rejoinOffer({
  required LastVoiceChannel? record,
  required int nowMs,
  required bool inVoice,
  required bool pendingJoin,
  required bool channelExists,
  required bool canConnect,
  required int? dismissedAtMs,
}) {
  if (record == null || inVoice || pendingJoin) {
    return null;
  }
  if (!channelExists || !canConnect) {
    return null;
  }
  final int age = nowMs - record.connectedAtMs;
  // A record from the future (clock moved back) counts as fresh.
  if (age >= kRejoinMaxAge.inMilliseconds) {
    return null;
  }
  if (dismissedAtMs != null && dismissedAtMs >= record.connectedAtMs) {
    return null;
  }
  return record;
}
