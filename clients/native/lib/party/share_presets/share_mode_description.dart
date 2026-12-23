import 'package:fluxer_app/features/settings/utils/audio_and_video/screen_share_settings_view.dart';
import 'package:fluxer_app/features/settings/utils/audio_and_video/video_quality_labels.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_target.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

/// One plain sentence on what [mode] sends in the current call.
String partyShareModeDescription(
  FluxerLocalizations l10n,
  ScreenShareSettingsView view,
  StreamingMode mode,
) {
  final ScreenShareQuality? quality = view.presetQualities[mode];
  if (quality == null) {
    return l10n.audioAndVideoStreamingModeCustomDescription;
  }
  final String resolution = screenShareResolutionLabel(
    l10n,
    quality.resolution,
  );
  return switch (mode) {
    StreamingMode.gaming => l10n.audioAndVideoStreamingModeGamingDescription(
      quality.frameRate,
      resolution,
    ),
    StreamingMode.screenshare =>
      l10n.audioAndVideoStreamingModeScreenShareDescription(
        resolution,
        quality.frameRate,
      ),
    StreamingMode.light => l10n.partyShareLightDescription(
      resolution,
      quality.frameRate,
    ),
    StreamingMode.custom => l10n.audioAndVideoStreamingModeCustomDescription,
  };
}
