import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/voice/fluxer_live_badge.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_style.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/voice_badges/voice_badges_settings.dart';
import 'package:fluxer_app/party/voice_badges/voice_participant_badge_icons.dart';
import 'package:fluxer_app/party/voice_badges/voice_participant_badges.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';

/// The participant whose video [tileId] shows, or null when [tileId] does
/// not parse or nobody matches. The same match as the picture-in-picture
/// video uses: the tile id built from each participant's connection and
/// the tile's source.
VoiceChannelParticipantData? resolvePipParticipant(
  List<VoiceChannelParticipantData> participants,
  String tileId,
) {
  final ({String identity, VoiceParticipantTileSource source})? parsed =
      parseVoiceParticipantTileId(tileId);
  if (parsed == null) {
    return null;
  }
  for (final VoiceChannelParticipantData participant in participants) {
    if (voiceParticipantTileId(
          voice: participant.voice,
          userId: participant.userId,
          source: parsed.source,
        ) ==
        tileId) {
      return participant;
    }
  }
  return null;
}

/// The picture-in-picture's screen-reader label: [returnLabel] alone, or
/// followed by the person's [stateLabel].
String partyPipSemanticsLabel({
  required String returnLabel,
  String? stateLabel,
}) {
  if (stateLabel == null || stateLabel.isEmpty) {
    return returnLabel;
  }
  return '$returnLabel, $stateLabel';
}

typedef _PipPerson = ({VoiceChannelParticipantData participant, String name});

/// The person shown in [tileId] of the current call, with their display
/// name, or null when there is none or the name is empty.
_PipPerson? _watchPipPerson(WidgetRef ref, String tileId) {
  final String? key = ref.watch(
    voiceSessionProvider.select(voiceSessionParticipantsKey),
  );
  if (key == null) {
    return null;
  }
  final String? guildId = ref.watch(
    voiceSessionProvider.select((VoiceSessionState s) => s.guildId),
  );
  final VoiceChannelParticipantData? participant = resolvePipParticipant(
    ref.watch(voiceChannelParticipantsProvider(key)),
    tileId,
  );
  if (participant == null) {
    return null;
  }
  final GuildUserDisplay? display = watchGuildScopedUserDisplay(
    ref: ref,
    userId: participant.userId,
    guildId: guildId,
    currentUserId: ref.watch(currentUserIdProvider),
  );
  final String name = display?.displayName ?? participant.user?.username ?? '';
  if (name.isEmpty) {
    return null;
  }
  return (participant: participant, name: name);
}

/// A small name tag for the picture-in-picture video: whose video it is,
/// with their mute and deafen badges. Behind [kPartyPipNames]. Silent and
/// not hit-testable: the picture-in-picture's own label says the same.
class PartyPipNameTag extends ConsumerWidget {
  const PartyPipNameTag({required this.tileId, super.key});

  final String tileId;

  static const double _kFontSize = 11;
  static const double _kBadgeSize = 12;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(partySettingProvider(kPartyPipNames))) {
      return const SizedBox.shrink();
    }
    final _PipPerson? person = _watchPipPerson(ref, tileId);
    if (person == null) {
      return const SizedBox.shrink();
    }
    final List<VoiceParticipantBadge> badges = resolveVoiceParticipantBadges(
      VoiceBadgeInput.fromVoiceState(person.participant.voice),
      includeMedia: false,
    );
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: ExcludeSemantics(
        child: IgnorePointer(
          child: Align(
            alignment: AlignmentDirectional.bottomStart,
            child: DecoratedBox(
              decoration: voiceTileHudChipDecoration(color: kVoiceHudSurface),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 4,
                  children: <Widget>[
                    Flexible(
                      child: Text(
                        person.name,
                        maxLines: 1,
                        softWrap: false,
                        overflow: TextOverflow.ellipsis,
                        style: context.textStyles.bodySmall.copyWith(
                          color: Colors.white,
                          fontSize: _kFontSize,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    PartyVoiceBadgeRow(
                      badges: badges,
                      size: _kBadgeSize,
                      mutedColor: Colors.white,
                      dangerColor: context.colors.statusDanger,
                      semantics: false,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The picture-in-picture's semantics: a button that returns to the call,
/// labelled with the person in it and their mute and deafen state. Not
/// behind [kPartyPipNames]: screen readers always get the name. Speaking is
/// left out so the label does not change every few hundred milliseconds.
class PartyPipSemantics extends ConsumerWidget {
  const PartyPipSemantics({
    required this.tileId,
    required this.returnLabel,
    required this.onTap,
    required this.child,
    super.key,
  });

  final String tileId;
  final String returnLabel;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final _PipPerson? person = _watchPipPerson(ref, tileId);
    final String? stateLabel = person == null
        ? null
        : voiceParticipantStateLabel(
            l10n: FluxerLocalizations.of(context),
            display: person.name,
            badges: resolveVoiceParticipantBadges(
              VoiceBadgeInput.fromVoiceState(person.participant.voice),
              includeMedia: false,
            ),
            speaking: false,
          );
    return Semantics(
      container: true,
      button: true,
      label: partyPipSemanticsLabel(
        returnLabel: returnLabel,
        stateLabel: stateLabel,
      ),
      onTap: onTap,
      excludeSemantics: true,
      child: child,
    );
  }
}
