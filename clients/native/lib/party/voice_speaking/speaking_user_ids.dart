// Maps the voice engine's speaker keys to user ids.
//
// Kept free of SDK types (plain records and strings) so the mapping can be
// tested as a table. voice_speaking_user_ids_provider.dart feeds it.

import 'package:fluxer_app/features/voice/utils/audio/participant_volume_utils.dart';

/// The user ids behind a set of speaker keys.
///
/// Each entry of [speakers] is a speaker key as the voice engine reports it,
/// with the user id when the caller already knows it (the local participant).
/// Otherwise the user id is taken, in this order, from a LiveKit identity
/// (`user_<id>...`, via [parseUserIdFromParticipantIdentity]) or from
/// [meshConnectionToUser], which maps a peer-to-peer connection id to its
/// user id (from the channel's voice states). Keys that match neither, such
/// as LiveKit participant sids, are skipped: the same speaker is also
/// reported under its identity.
Set<String> speakingUserIds(
  Iterable<(String identity, String? userId)> speakers, {
  Map<String, String> meshConnectionToUser = const <String, String>{},
}) {
  final Set<String> out = <String>{};
  for (final (String identity, String? userId) in speakers) {
    final String? resolved = (userId != null && userId.isNotEmpty)
        ? userId
        : parseUserIdFromParticipantIdentity(identity) ??
              meshConnectionToUser[identity];
    if (resolved != null && resolved.isNotEmpty) {
      out.add(resolved);
    }
  }
  return out;
}
