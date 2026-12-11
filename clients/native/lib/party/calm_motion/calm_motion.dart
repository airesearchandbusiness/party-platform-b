import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';

/// Reduced motion from the Windows "Animation effects" switch, read through
/// `SPI_GETCLIENTAREAANIMATION`: animations on means no reduced motion.
/// Null (no reading) stays null so the caller can tell it apart from "off".
bool? windowsReducedMotionFromProbe(bool? clientAreaAnimationsOn) {
  if (clientAreaAnimationsOn == null) {
    return null;
  }
  return !clientAreaAnimationsOn;
}

/// The platform's reduced-motion signal with the Windows reading added.
///
/// An OR: the Windows reading can only add a signal, never remove one the
/// engine (MediaQuery) or the Android animator scale already reported.
bool partyPlatformReducedMotion({
  required bool upstream,
  required bool? windowsReducedMotion,
}) => upstream || (windowsReducedMotion ?? false);

/// Whether calm motion applies now: the player opted in and a full-screen
/// game is running, on Party's monitor or beside it. Quiet hours alone do
/// not count, and [OsQuietState.none] (detection off, or no probe) never
/// does.
bool calmMotionDuringGame({
  required bool settingOn,
  required OsQuietState quiet,
}) => settingOn && quiet.fullScreenGame;

/// The app's reduced-motion flag: what upstream resolved from the system and
/// the Accessibility settings, plus calm motion during a game. Party only
/// adds calm; it never clears what upstream resolved.
bool appReducedMotion({
  required bool upstreamResolved,
  required bool calmDuringGame,
}) => upstreamResolved || calmDuringGame;

/// What the calm motion row offers.
enum CalmMotionRowState {
  /// The switch works.
  available,

  /// Full-screen game detection is off, so a game is never seen: the row
  /// is disabled and says what to turn on. The stored choice is kept.
  needsDetection,
}

/// The calm motion row's state for the detection setting. Hiding the row
/// off Windows is the section's `isAvailable`, not this.
CalmMotionRowState calmMotionRowState({required bool detectionOn}) =>
    detectionOn
    ? CalmMotionRowState.available
    : CalmMotionRowState.needsDetection;
