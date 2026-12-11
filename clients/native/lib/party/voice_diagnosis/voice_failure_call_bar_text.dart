// The voice call bar's short wording for a failed voice join. The bar keeps
// two lines for its error, and on a phone or a narrow window that is about
// forty characters, so the full sentences (shown by the join banners, the
// call status overlay and the screen-reader announcer) would be cut off
// before they name the cause. These put the cause first and fit.

import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

/// The error text for the voice call bar: a short, cause-first sentence for
/// each Party connection code, and [resolveVoiceSessionErrorMessage] for
/// everything else.
String partyVoiceCallBarErrorText(String code, FluxerLocalizations l10n) {
  switch (code) {
    case kVoiceSessionErrorPartyNoNetwork:
      return l10n.partyVoiceErrorNoNetworkShort;
    case kVoiceSessionErrorPartyServerUnreachable:
      return l10n.partyVoiceErrorServerUnreachableShort;
    case kVoiceSessionErrorPartyTls:
      return l10n.partyVoiceErrorTlsShort;
    case kVoiceSessionErrorPartyMediaBlocked:
      return l10n.partyVoiceErrorMediaBlockedShort;
    case kVoiceSessionErrorPartyNotAllowed:
      return l10n.partyVoiceErrorNotAllowedShort;
    case kVoiceSessionErrorPartyChatReconnecting:
      return l10n.partyVoiceErrorChatReconnectingShort;
    case kVoiceSessionErrorPartyLostBeforeJoin:
      return l10n.partyVoiceErrorLostBeforeJoinShort;
    case kVoiceSessionErrorPartyNoServerDetails:
      return l10n.partyVoiceErrorNoServerDetailsShort;
    // The full join-timed-out sentence already fits in two lines.
    default:
      return resolveVoiceSessionErrorMessage(code, l10n);
  }
}
