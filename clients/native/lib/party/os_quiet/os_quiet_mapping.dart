import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/os_quiet/windows_user_notification_state.dart';

/// What one reading of the Windows notification state means for Party.
@immutable
class OsQuietReading {
  const OsQuietReading({this.osQuiet = false, this.gameLikely = false});

  static const OsQuietReading none = OsQuietReading();

  /// Windows asks apps to be quiet (quiet hours or presentation mode):
  /// ordinary message sounds are muted.
  final bool osQuiet;

  /// A full-screen game (or another full-screen app) is most likely in
  /// front: Game mode may turn on.
  final bool gameLikely;

  @override
  bool operator ==(Object other) =>
      other is OsQuietReading &&
      other.osQuiet == osQuiet &&
      other.gameLikely == gameLikely;

  @override
  int get hashCode => Object.hash(osQuiet, gameLikely);

  @override
  String toString() =>
      'OsQuietReading(osQuiet: $osQuiet, gameLikely: $gameLikely)';
}

/// Maps a `SHQueryUserNotificationState` [value] (see [Quns]) and whether
/// the foreground window covers its monitor to an [OsQuietReading].
///
/// - Exclusive Direct3D full screen (3) is a game.
/// - Busy (2) and accepts-notifications (5) are a game only with a
///   full-screen foreground window: borderless games report either,
///   depending on the Windows build.
/// - Presentation mode (4) and quiet time (6) are the user asking Windows
///   for quiet: [OsQuietReading.osQuiet].
/// - A full-screen Store app (7), not present (1), an unknown value or no
///   reading is neither; 7 is logged by the sampler so real-world reports
///   can show whether games ever land there.
OsQuietReading mapQuns(int? value, {required bool foregroundFullScreen}) {
  return switch (value) {
    Quns.runningD3dFullScreen => const OsQuietReading(gameLikely: true),
    Quns.busy || Quns.acceptsNotifications => OsQuietReading(
      gameLikely: foregroundFullScreen,
    ),
    Quns.presentationMode ||
    Quns.quietTime => const OsQuietReading(osQuiet: true),
    _ => OsQuietReading.none,
  };
}
