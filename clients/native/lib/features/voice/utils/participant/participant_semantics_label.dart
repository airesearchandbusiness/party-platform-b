import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/voice_badges/voice_participant_badges.dart';
import 'package:fluxer_dart/gateway.dart';

String voiceParticipantSemanticsLabel({
  required FluxerLocalizations l10n,
  required String display,
  required VoiceState voice,
  required bool speaking,
}) {
  // Party: one wording for every surface, plus camera and streaming.
  return voiceParticipantStateLabel(
    l10n: l10n,
    display: display,
    badges: resolveVoiceParticipantBadges(
      VoiceBadgeInput.fromVoiceState(voice),
    ),
    speaking: speaking,
  );
}
