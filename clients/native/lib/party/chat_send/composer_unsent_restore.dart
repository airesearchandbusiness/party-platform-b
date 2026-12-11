/// Whether the composer gets back text the client refused to send.
///
/// The composer is cleared before the view model decides. When it then
/// refuses the send (channel or permissions still loading, guild access,
/// no permission, slowmode), the typed text would be lost. It goes back
/// only when the send was not consumed, the player is still in the same
/// channel, has not typed anything new, and there is text to put back.
/// Text the server accepted or rejected is never restored.
bool partyShouldRestoreUnsentText({
  required bool consumed,
  required String sentChannelId,
  required String currentChannelId,
  required String composerWireTextNow,
  required String unsentWireText,
}) =>
    !consumed &&
    sentChannelId == currentChannelId &&
    composerWireTextNow.trim().isEmpty &&
    unsentWireText.trim().isNotEmpty;
