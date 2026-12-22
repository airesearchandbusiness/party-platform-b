import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/voice_participant_menu_data.dart';
import 'package:fluxer_app/features/voice/utils/participant/participant_menu_capabilities.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_rules.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_settings.dart';
import 'package:fluxer_app/party/shot_caller/shot_callers_provider.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// "Shot caller", for the menu of a person in the player's voice channel.
///
/// Shown where their volume is ([VoiceParticipantMenuCapabilities.showVolume]:
/// another person, in the current channel, not blocked, not a stream tile),
/// so null for everyone else and while the feature is off.
VoiceParticipantMenuGroup? partyShotCallerMenuGroup({
  required WidgetRef ref,
  required VoiceParticipantMenuTarget target,
  required VoiceParticipantMenuCapabilities capabilities,
  required FluxerLocalizations l10n,
}) {
  if (!capabilities.showVolume ||
      !ref.watch(partySettingProvider(kPartyShotCaller))) {
    return null;
  }
  final String userId = target.participant.userId;
  final ShotCallerMarks marks = ref.watch(partyShotCallersProvider);
  final Set<String> marked = marks.isActive ? marks.userIds : const <String>{};
  final bool isMarked = marked.contains(userId);
  return VoiceParticipantMenuGroup(
    entries: <VoiceParticipantMenuEntry>[
      if (!isMarked && marked.length >= kMaxShotCallers)
        VoiceParticipantMenuActionEntry(
          label: l10n.partyShotCallerMenuLimit(kMaxShotCallers),
          icon: PhosphorIconsFill.megaphone,
          enabled: false,
          onPressed: () {},
        )
      else
        VoiceParticipantMenuCheckboxEntry(
          label: l10n.partyShotCallerMenuItem,
          icon: PhosphorIconsFill.megaphone,
          isChecked: isMarked,
          onChanged: (_) =>
              ref.read(partyShotCallersProvider.notifier).toggle(userId),
        ),
      if (marked.any((String id) => id != userId))
        VoiceParticipantMenuActionEntry(
          label: l10n.partyShotCallerMenuClearAll,
          icon: PhosphorIconsFill.eraser,
          onPressed: () => ref.read(partyShotCallersProvider.notifier).clear(),
        ),
    ],
  );
}
