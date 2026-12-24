/// Used when the user's settings have not loaded yet; matches the default of
/// the "push inactive timeout" setting.
const Duration kPartyDefaultAfkTimeout = Duration(minutes: 5);

/// How long a full-screen game keeps a player present without keyboard or
/// mouse input. Past it a paused game or a film left open no longer holds the
/// pings back from the phone (docs/decisions/0003-owner-product-decisions.md).
const Duration kPartyFullScreenPresenceLimit = Duration(hours: 3);

/// Whether the idle rule alone says away: [idle] is known, the player is not
/// in voice, and [idle] has reached [afkTimeout].
///
/// - [idle] is how long the system has seen no keyboard or mouse input; null
///   means it cannot be measured here, so the desktop never reports away.
/// - In voice the player is at the PC even when silent and still, so the
///   desktop never reports away.
///
/// The binding asks whether a full-screen game is in front only when this
/// is true, so the check costs nothing while the player types or clicks.
///
/// Known limit: a player who walks away still connected to voice is never
/// reported away, even once the guild moves them to its AFK channel or they
/// sit self-deafened with no input. Those cases should count as away.
bool desktopAfkIdleReached({
  required Duration? idle,
  required Duration afkTimeout,
  required bool inVoice,
}) {
  if (idle == null || inVoice) {
    return false;
  }
  return idle >= afkTimeout;
}

/// Whether the desktop should tell the server the player is away.
///
/// Away when [desktopAfkIdleReached] and no full-screen game is in front, or
/// when [idle] has reached [kPartyFullScreenPresenceLimit] despite the game.
/// Windows does not count controller input as input, so a controller-only
/// player in a full-screen game looks idle; the game in front says they are
/// playing. [fullScreenGameInFront] null means unknown (no reading, or the
/// reading failed) and counts as no game, so away still works where the
/// game check cannot.
bool desktopShouldReportAfk({
  required Duration? idle,
  required Duration afkTimeout,
  required bool inVoice,
  required bool? fullScreenGameInFront,
}) {
  if (idle == null ||
      !desktopAfkIdleReached(
        idle: idle,
        afkTimeout: afkTimeout,
        inVoice: inVoice,
      )) {
    return false;
  }
  return fullScreenGameInFront != true || idle >= kPartyFullScreenPresenceLimit;
}

/// The "push inactive timeout" in user settings is stored in seconds.
Duration partyAfkTimeoutFromSeconds(int? seconds) {
  if (seconds == null || seconds <= 0) {
    return kPartyDefaultAfkTimeout;
  }
  return Duration(seconds: seconds);
}
