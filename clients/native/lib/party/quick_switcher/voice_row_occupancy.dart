import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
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

/// A people icon and the number of people in a voice channel, on the
/// quick switcher's voice rows. Nothing when the channel is empty. Hidden
/// from screen readers: the row's label already says it.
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
    if (people <= 0) {
      return const SizedBox.shrink();
    }
    final Color color = context.colors.textPrimaryMuted;
    return ExcludeSemantics(
      child: Padding(
        padding: const EdgeInsetsDirectional.only(start: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            PhosphorIcon(PhosphorIconsFill.users, size: 14, color: color),
            const SizedBox(width: 3),
            Text(
              '$people',
              maxLines: 1,
              style: context.textStyles.timestamp.copyWith(
                fontSize: 12,
                height: 16 / 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
