import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/push/notification/ids.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Show an incoming call as a Windows call notification (Accept, Reject)
/// while Party is not the focused window.
const PartyBoolSetting kPartyCallToastEnabled = PartyBoolSetting(
  'party_call_toast_enabled',
  defaultValue: true,
);

/// Flash Party's taskbar button while a call rings and Party is not the
/// focused window.
const PartyBoolSetting kPartyCallFlashEnabled = PartyBoolSetting(
  'party_call_flash_enabled',
  defaultValue: true,
);

/// Keep one notification per channel and update it in place, instead of
/// one notification per message.
const PartyBoolSetting kPartyChannelToastCollapse = PartyBoolSetting(
  'party_channel_toast_collapse',
  defaultValue: true,
);

/// Keep ringing for calls when streamer mode mutes sounds. When off, and the
/// taskbar button visibly flashed for the call, the ring stays silent.
const PartyBoolSetting kPartyRingInStreamerMode = PartyBoolSetting(
  'party_ring_in_streamer_mode',
  defaultValue: true,
);

/// How an incoming call may claim the player's attention outside Party's
/// window.
@immutable
class CallAlertDecision {
  const CallAlertDecision({
    required this.toast,
    required this.flash,
    required this.redact,
  });

  /// Nothing outside the window: no call is ringing, or Party is focused and
  /// its own call sheet is on screen.
  static const CallAlertDecision none = CallAlertDecision(
    toast: false,
    flash: false,
    redact: false,
  );

  /// Show the Windows call notification.
  final bool toast;

  /// Flash the taskbar button.
  final bool flash;

  /// The notification must not name the caller (streamer mode hides
  /// personal information).
  final bool redact;

  /// Whether anything visible reaches the player.
  bool get visual => toast || flash;

  @override
  bool operator ==(Object other) =>
      other is CallAlertDecision &&
      other.toast == toast &&
      other.flash == flash &&
      other.redact == redact;

  @override
  int get hashCode => Object.hash(toast, flash, redact);

  @override
  String toString() =>
      'CallAlertDecision(toast: $toast, flash: $flash, redact: $redact)';
}

/// Decides how a ringing call reaches a player whose eyes are on a game.
///
/// While Party is focused nothing is added: the in-window call sheet is
/// already in front of them. Streamer mode hiding notifications leaves only
/// the flash, which shows nothing on stream. Hiding personal information
/// keeps the notification but drops the caller's name.
CallAlertDecision decideCallAlert({
  required bool pending,
  required WindowAttention attention,
  required bool streamerDisablesNotifications,
  required bool hidePersonalInfo,
  required bool callToastEnabled,
  required bool flashEnabled,
}) {
  if (!pending || attention == WindowAttention.focused) {
    return CallAlertDecision.none;
  }
  return CallAlertDecision(
    toast: callToastEnabled && !streamerDisablesNotifications,
    flash: flashEnabled,
    redact: hidePersonalInfo,
  );
}

/// Whether Party's own ring may loop for an incoming call.
///
/// Only false when streamer mode mutes sounds, the player turned off
/// "Ring for calls in streamer mode", and a visual the app can confirm
/// reached them for this call (a taskbar flash on a visible button with no
/// full-screen game hiding the taskbar; a call notification may be held
/// back by Windows during a game). A call is never
/// left both silent and invisible.
bool incomingCallRingAllowed({
  required bool streamerDisablesSounds,
  required bool ringInStreamerMode,
  required bool visualDelivered,
}) => !(streamerDisablesSounds && !ringInStreamerMode && visualDelivered);

/// What the player picked on a call notification.
enum PartyCallToastAction {
  /// The Answer button.
  answer('party_call_answer'),

  /// The Decline button.
  decline('party_call_decline'),

  /// A click on the notification itself.
  open('party_call_open');

  const PartyCallToastAction(this.id);

  /// The notification action id, also the prefix of its arguments.
  final String id;
}

/// One response to a call notification.
typedef PartyCallToastResponse = ({
  PartyCallToastAction action,
  String channelId,
});

/// The activation arguments for [action] on the call in [channelId]. On
/// Windows the plugin reports these as both the action id and the payload.
String partyCallToastArguments(PartyCallToastAction action, String channelId) =>
    '${action.id}:$channelId';

/// The call response encoded in [value], or null when [value] is not one
/// (a message notification's payload, or a reply action).
PartyCallToastResponse? parsePartyCallToastArguments(String? value) {
  if (value == null) {
    return null;
  }
  for (final PartyCallToastAction action in PartyCallToastAction.values) {
    final String prefix = '${action.id}:';
    if (value.startsWith(prefix) && value.length > prefix.length) {
      return (action: action, channelId: value.substring(prefix.length));
    }
  }
  return null;
}

/// The stable notification id of the call notification for [channelId].
int partyCallToastId(String channelId) =>
    pushMessageNotificationId('party_call:$channelId');
