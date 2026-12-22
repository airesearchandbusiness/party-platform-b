import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/voice_participant_menu_data.dart';
import 'package:fluxer_app/features/voice/utils/participant/participant_menu_capabilities.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_keep.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_settings.dart';

/// "Keep playing under a game", for the menu of a stream the player is
/// watching. Null when it would do nothing: on any other tile, where no
/// full-screen game can be detected, and while the video saver or the
/// detection is off.
VoiceParticipantMenuGroup? partyKeepStreamMenuGroup({
  required WidgetRef ref,
  required FluxerLocalizations l10n,
  required VoiceParticipantMenuTarget target,
  required VoiceParticipantMenuCapabilities capabilities,
}) {
  if (!capabilities.isScreenShareTile ||
      capabilities.isOwnScreenShare ||
      !capabilities.isWatching ||
      ref.watch(osQuietProbeProvider) == null ||
      !ref.watch(partySettingProvider(kPauseVideoUnderGame)) ||
      !ref.watch(partySettingProvider(kGameModeAutoFullScreen))) {
    return null;
  }
  final String userId = target.participant.userId;
  return VoiceParticipantMenuGroup(
    entries: <VoiceParticipantMenuEntry>[
      VoiceParticipantMenuCheckboxEntry(
        label: l10n.partyStreamSaverKeepLabel,
        isChecked: ref.watch(
          partyKeepStreamProvider.select(
            (Set<String> ids) => ids.contains(userId),
          ),
        ),
        onChanged: (bool keep) =>
            ref.read(partyKeepStreamProvider.notifier).set(userId, keep: keep),
      ),
    ],
  );
}
