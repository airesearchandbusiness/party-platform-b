/// How one quick message send ended, as `partySendQuickMessage` reports it.
enum PartyQuickSendOutcome {
  /// The server accepted the message.
  sent,

  /// Not delivered yet, but still being tried: parked until the connection
  /// is back, or resent after a network blip.
  waiting,

  /// The send failed. The message stays in its channel, marked failed, with
  /// Retry; the send pipeline has already said so on screen.
  failed,

  /// Nothing was left to send after the clean-up.
  empty,

  /// The player may not write in that channel.
  noPermission,

  /// Slow mode still runs in that channel.
  slowmode,

  /// The player's permissions there are not known yet.
  notReady,

  /// The guild channel no longer exists.
  channelGone,

  /// The account changed (or the app shut down) while sending. Belongs to
  /// no one, so nothing is reported.
  cancelled,
}
