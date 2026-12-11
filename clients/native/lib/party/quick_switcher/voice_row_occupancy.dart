import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// People in the voice channel of [result], counting the player, as the
/// channel list in the sidebar does; 0 for any other row.
int partyWatchVoiceRowPeople(WidgetRef ref, QuickSwitcherResult result) {
  if (result case QuickSwitcherVoiceChannelResult(
    :final String guildId,
    :final String channelId,
  )) {
    return ref.watch(
      guildChannelVoiceParticipantCountProvider(guildId, channelId),
    );
  }
  return 0;
}

/// Whether the player is connected to [guildId]'s voice channel
/// [channelId]. Rebuilds only when that answer changes.
bool partyWatchInVoice(WidgetRef ref, String guildId, String channelId) =>
    ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) =>
            s.isInVoice && s.guildId == guildId && s.channelId == channelId,
      ),
    );

/// Whether the player is in the voice channel of [result]; false for any
/// other row.
bool partyWatchInVoiceRow(WidgetRef ref, QuickSwitcherResult result) {
  if (result case QuickSwitcherVoiceChannelResult(
    :final String guildId,
    :final String channelId,
  )) {
    return partyWatchInVoice(ref, guildId, channelId);
  }
  return false;
}

/// A people icon and the number of people in a voice channel, on the
/// quick switcher's voice rows, plus a "Connected" marker (icon and word,
/// not colour alone) on the channel the player is already in. Nothing when
/// the channel is empty and the player is elsewhere. Hidden from screen
/// readers: the row's label already says both.
class PartyVoiceRowOccupancy extends ConsumerWidget {
  const PartyVoiceRowOccupancy({
    required this.guildId,
    required this.channelId,
    super.key,
  });

  final String guildId;
  final String channelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final int people = ref.watch(
      guildChannelVoiceParticipantCountProvider(guildId, channelId),
    );
    final bool inVoice = partyWatchInVoice(ref, guildId, channelId);
    if (people <= 0 && !inVoice) {
      return const SizedBox.shrink();
    }
    final Color color = context.colors.textPrimaryMuted;
    final TextStyle style = context.textStyles.timestamp.copyWith(
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w600,
      color: color,
    );
    return ExcludeSemantics(
      child: Padding(
        padding: const EdgeInsetsDirectional.only(start: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (inVoice) ...<Widget>[
              PhosphorIcon(
                PhosphorIconsFill.speakerHigh,
                size: 14,
                color: context.colors.textPositive,
              ),
              const SizedBox(width: 3),
              Text(
                FluxerLocalizations.of(
                  context,
                ).partyQuickSwitcherConnectedBadge,
                maxLines: 1,
                style: style.copyWith(color: context.colors.textPositive),
              ),
              if (people > 0) const SizedBox(width: 8),
            ],
            if (people > 0) ...<Widget>[
              PhosphorIcon(PhosphorIconsFill.users, size: 14, color: color),
              const SizedBox(width: 3),
              Text('$people', maxLines: 1, style: style),
            ],
          ],
        ),
      ),
    );
  }
}
