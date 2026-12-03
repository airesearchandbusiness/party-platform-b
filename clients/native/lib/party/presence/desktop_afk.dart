/// Used when the user's settings have not loaded yet; matches the default of
/// the "push inactive timeout" setting.
const Duration kPartyDefaultAfkTimeout = Duration(minutes: 5);

/// Whether the desktop should tell the server the player is away.
///
/// - [idle] is how long the system has seen no keyboard or mouse input; null
///   means it cannot be measured here, so the desktop never reports away.
/// - In voice the player is at the PC even when silent and still, so the
///   desktop never reports away.
/// - Otherwise the player is away once [idle] reaches [afkTimeout].
bool desktopShouldReportAfk({
  required Duration? idle,
  required Duration afkTimeout,
  required bool inVoice,
}) {
  if (idle == null || inVoice) {
    return false;
  }
  return idle >= afkTimeout;
}

/// The "push inactive timeout" in user settings is stored in seconds.
Duration partyAfkTimeoutFromSeconds(int? seconds) {
  if (seconds == null || seconds <= 0) {
    return kPartyDefaultAfkTimeout;
  }
  return Duration(seconds: seconds);
}
