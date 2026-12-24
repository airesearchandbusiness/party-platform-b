import 'dart:math' as math;

import 'package:fluxer_app/core/limits/limit_defaults.dart'
    show kMaxScreenShareBitrateBps;
import 'package:fluxer_app/features/voice/domain/video_quality_caps.dart'
    show VideoQualityCaps;
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart'
    show ScreenshareResolution;
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_target.dart'
    show ScreenShareBitrateBudget, ScreenShareQuality;

/// What the "Light on my PC" share choice may send, best step first.
const List<ScreenShareQuality> kLightShareLadder = <ScreenShareQuality>[
  (resolution: ScreenshareResolution.medium, frameRate: 30),
  (resolution: ScreenshareResolution.low480p, frameRate: 30),
  (resolution: ScreenshareResolution.low480p, frameRate: 15),
];

/// The step of [kLightShareLadder] to use where [caps] apply.
///
/// [smooth] is what the smooth-motion preset sends under the same caps. Light
/// takes the first allowed step that asks for less than that, so it is never
/// the same share under another name. Where nothing is lighter, it is the
/// last step.
ScreenShareQuality lightShareQuality({
  required ScreenShareQuality smooth,
  required VideoQualityCaps caps,
}) {
  for (final ScreenShareQuality step in kLightShareLadder) {
    final bool allowed =
        caps.allowsScreenShareResolution(step.resolution) &&
        caps.allowsFrameRate(step.frameRate);
    final bool aboveSmooth =
        step.resolution.index > smooth.resolution.index ||
        step.frameRate > smooth.frameRate;
    if (allowed && !aboveSmooth && step != smooth) {
      return step;
    }
  }
  return kLightShareLadder.last;
}

/// The bitrate budget Light works in: the automatic rate at the standard
/// ceiling, or less when the player chose less. A higher chosen bitrate or a
/// higher server ceiling does not raise it.
ScreenShareBitrateBudget lightShareBitrateBudget(
  ScreenShareBitrateBudget budget,
) {
  final int ceiling = math.min(budget.ceilingBps, kMaxScreenShareBitrateBps);
  final int? chosen = budget.chosenBps;
  return ScreenShareBitrateBudget(
    ceilingBps: chosen == null ? ceiling : math.min(ceiling, chosen),
  );
}
