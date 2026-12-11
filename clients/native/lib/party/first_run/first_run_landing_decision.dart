/// Whether the "Join your friends' server" panel shows on the home view.
enum FirstRunLanding { hidden, show }

/// Shows the panel only to a signed-in, connected player whose community
/// list has loaded and is empty. Every input that is not known yet keeps
/// it hidden, so it never flashes at startup. An unavailable community (an
/// outage) is not a first run.
FirstRunLanding firstRunLandingFor({
  required bool signedIn,
  required bool gatewayReady,
  required bool guildListLoaded,
  required int guildCount,
  required int unavailableGuildCount,
  required bool singleCommunity,
  required bool dismissed,
}) {
  final bool show =
      signedIn &&
      gatewayReady &&
      guildListLoaded &&
      guildCount == 0 &&
      unavailableGuildCount == 0 &&
      !singleCommunity &&
      !dismissed;
  return show ? FirstRunLanding.show : FirstRunLanding.hidden;
}
