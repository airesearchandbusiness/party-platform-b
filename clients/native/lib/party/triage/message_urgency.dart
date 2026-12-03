/// How strongly an incoming message may claim the player's attention.
///
/// Ordered from most to least urgent. Game mode and streamer mode use it to
/// decide which alerts still get through; unread badges count every tier.
enum PartyUrgency {
  /// An incoming call. Rings are never held back by Game mode, and the
  /// triage policy does not decide them.
  ring,

  /// A direct message or an @mention of the player by name.
  direct,

  /// A message in the player's voice channel (or the channel read aloud by
  /// text-to-speech). The squad is talking: it keeps its sound and speech.
  team,

  /// Anything else, including role and @everyone mentions.
  normal,

  /// A message in the channel the player is looking at. It needs no alert to
  /// be seen, so Game mode leaves it as it is.
  ambient,
}

/// Classifies one incoming message.
///
/// [viewingChannel] wins over everything: the player already sees it. A DM
/// or a direct @mention of the player is [PartyUrgency.direct]; role and
/// @everyone mentions are deliberately [PartyUrgency.normal], because in a
/// busy server they are exactly the noise Game mode is meant to hold.
PartyUrgency classifyMessageUrgency({
  required bool isDm,
  required bool mentionsMeDirectly,
  required bool viewingChannel,
  required bool isTeamChannel,
}) {
  if (viewingChannel) {
    return PartyUrgency.ambient;
  }
  if (isDm || mentionsMeDirectly) {
    return PartyUrgency.direct;
  }
  if (isTeamChannel) {
    return PartyUrgency.team;
  }
  return PartyUrgency.normal;
}
