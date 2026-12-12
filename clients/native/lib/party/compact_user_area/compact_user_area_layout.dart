// When the bottom bar of a short drawer-mode window folds the voice panel
// into one row, and what that row says. Pure, so it is tested as a table.

import 'dart:math' as math;

/// Which form the bottom bar of the narrow shell takes.
enum PartyUserAreaForm {
  /// Upstream's user area: the whole voice section above the account row.
  full,

  /// One row: link quality, status, mute, deafen, disconnect and Expand.
  compact,
}

/// Below this effective shell height (logical pixels divided by the text
/// scale) a drawer-mode window in a call folds the voice panel into one
/// row. At the 420 px minimum window height the full panel and the account
/// row leave the voice page little room; at 520 px and up they fit.
const double kPartyCompactUserAreaBelowHeight = 520;

/// From this effective shell height the full panel comes back. The 40 px
/// gap keeps a window dragged around 520 px from flipping form on every
/// frame, the same pattern as the 600/640 band of the narrow voice page.
const double kPartyCompactUserAreaFullFromHeight = 560;

/// The compact row's height at text scale 1: the 32 px control buttons with
/// 6 px above and below, close to a desktop list row and a comfortable
/// pointer target band.
const double kPartyCompactUserAreaRowHeight = 44;

/// The text scale the decision and the row height honour: 1 to 2. Below 1
/// the layout stays as at 1; above 2 the row does not keep growing, and a
/// very large scale does not make every window count as short.
double _clampedTextScale(double textScale) =>
    textScale.isFinite && textScale > 0 ? textScale.clamp(1.0, 2.0) : 1.0;

/// The form for a shell [shellHeight] logical pixels high at [textScale].
///
/// Full whenever the setting is off ([enabled] false; also used for phones
/// and tablets, which have no drawer shell), the channel list is docked or
/// the shell is collapsed ([drawer] false), the player is not in a call
/// ([inVoice] false: a failed connection keeps upstream's retry row and the
/// rejoin slot), or a size is not a finite positive number.
///
/// Otherwise the height is divided by the text scale (clamped to 1..2), so
/// larger text folds the panel sooner: compact below
/// [kPartyCompactUserAreaBelowHeight], full from
/// [kPartyCompactUserAreaFullFromHeight], and [previous] in between.
PartyUserAreaForm resolvePartyUserAreaForm({
  required double shellHeight,
  required double textScale,
  required bool enabled,
  required bool drawer,
  required bool inVoice,
  PartyUserAreaForm previous = PartyUserAreaForm.full,
}) {
  if (!enabled || !drawer || !inVoice) {
    return PartyUserAreaForm.full;
  }
  if (!shellHeight.isFinite ||
      shellHeight <= 0 ||
      !textScale.isFinite ||
      textScale <= 0) {
    return PartyUserAreaForm.full;
  }
  final double effective = shellHeight / textScale.clamp(1.0, 2.0);
  if (effective < kPartyCompactUserAreaBelowHeight) {
    return PartyUserAreaForm.compact;
  }
  if (effective >= kPartyCompactUserAreaFullFromHeight) {
    return PartyUserAreaForm.full;
  }
  return previous;
}

/// The compact row's least height at [textScale]: the one-line status
/// (line height 18 px at scale 1) with 8 px above and below, and never
/// less than [kPartyCompactUserAreaRowHeight]. The scale is clamped to
/// 1..2, as the decision clamps it.
double partyCompactUserAreaRowHeight(double textScale) => math.max(
  kPartyCompactUserAreaRowHeight,
  18 * _clampedTextScale(textScale) + 2 * 8,
);

/// What the compact row's status line says.
enum PartyCompactVoiceStatus {
  /// A dropped call is being restored ("Reconnecting to voice").
  restoring,

  /// The call is up ("In voice chat").
  inChat,

  /// Joining, or the SDK is reconnecting without a known drop.
  connecting,

  /// Neither: "Disconnected".
  disconnected,
}

/// The status line for the compact row, in upstream's order
/// (voice_connection_status.dart): a call being restored wins over
/// [connected], then connected, then [connecting] (pass
/// `isConnecting || isReconnecting`), else disconnected.
PartyCompactVoiceStatus partyCompactVoiceStatus({
  required bool restoring,
  required bool connected,
  required bool connecting,
}) {
  if (restoring) {
    return PartyCompactVoiceStatus.restoring;
  }
  if (connected) {
    return PartyCompactVoiceStatus.inChat;
  }
  if (connecting) {
    return PartyCompactVoiceStatus.connecting;
  }
  return PartyCompactVoiceStatus.disconnected;
}
