// Stored by index: append new values at the end only.
enum TtsNotificationMode {
  forAllChannels,
  forCurrentChannel,
  never,

  /// Party: direct messages and @mentions of the user, in any channel.
  directMessagesAndMentions,
}
