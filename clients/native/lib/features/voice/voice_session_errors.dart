import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_cause.dart';
import 'package:fluxer_app/party/voice_rejoin/pending_voice_join.dart';

const String kVoiceSessionErrorCameraPermission = 'VOICE_ERR_CAMERA_PERM';

const String kVoiceSessionErrorScreenShareToggle =
    'VOICE_ERR_SCREEN_SHARE_TOGGLE';

/// Party: a running share did not survive a change of voice region. Nothing
/// the player pressed failed.
const String kVoiceSessionErrorScreenShareEnded =
    'VOICE_ERR_PARTY_SCREEN_SHARE_ENDED';

const String kVoiceSessionErrorScreenSharePermissionDenied =
    'VOICE_ERR_SCREEN_SHARE_PERM';

const String kVoiceSessionErrorScreenShareUnsupported =
    'VOICE_ERR_SCREEN_SHARE_UNSUPPORTED';

const String kVoiceSessionErrorE2eeRequired = 'VOICE_ERR_E2EE_REQUIRED';

const String kVoiceSessionErrorP2pConsentRequired =
    'VOICE_ERR_P2P_CONSENT_REQUIRED';

const String kVoiceSessionErrorP2pUnavailable = 'VOICE_ERR_P2P_UNAVAILABLE';

const String kVoiceSessionErrorChannelFull = 'VOICE_ERR_CHANNEL_FULL';

const String kVoiceSessionErrorP2pScreenShareUnavailable =
    'VOICE_ERR_P2P_SCREEN_SHARE_UNAVAILABLE';

const String kVoiceSessionErrorTimedOut = 'VOICE_ERR_TIMED_OUT';

const String kVoiceSessionErrorUnclaimed = 'VOICE_ERR_UNCLAIMED';

const String kVoiceSessionErrorUnclaimedDirectCall =
    'VOICE_ERR_UNCLAIMED_DIRECT_CALL';

const String kVoiceSessionErrorUserLimit = 'VOICE_ERR_USER_LIMIT';

const String kVoiceSessionErrorConnectionLimit = 'VOICE_ERR_CONNECTION_LIMIT';

const String kVoiceSessionErrorChannelUnavailable =
    'VOICE_ERR_CHANNEL_UNAVAILABLE';

const Map<String, String> kVoiceGatewayJoinErrors = <String, String>{
  'VOICE_E2EE_REQUIRED': kVoiceSessionErrorE2eeRequired,
  'VOICE_P2P_CONSENT_REQUIRED': kVoiceSessionErrorP2pConsentRequired,
  'VOICE_P2P_UNAVAILABLE': kVoiceSessionErrorP2pUnavailable,
  'VOICE_CHANNEL_FULL': kVoiceSessionErrorChannelFull,
  'VOICE_MEMBER_TIMED_OUT': kVoiceSessionErrorTimedOut,
  'VOICE_CONNECTION_LIMIT_REACHED': kVoiceSessionErrorConnectionLimit,
  'VOICE_UNCLAIMED_ACCOUNT': kVoiceSessionErrorUnclaimed,
  'VOICE_PERMISSION_DENIED': kVoiceSessionErrorNoConnectPermission,
  'VOICE_CHANNEL_NOT_FOUND': kVoiceSessionErrorChannelUnavailable,
  'VOICE_INVALID_CHANNEL_TYPE': kVoiceSessionErrorChannelUnavailable,
  'VOICE_GUILD_NOT_FOUND': kVoiceSessionErrorChannelUnavailable,
};

const String kVoiceSessionErrorMicPublish = 'VOICE_ERR_MIC_PUBLISH';

const String kVoiceSessionErrorNoConnectPermission =
    'VOICE_ERR_NO_CONNECT_PERM';

const String kVoiceSessionErrorDirectCallNotEligible =
    'VOICE_ERR_DIRECT_CALL_NOT_ELIGIBLE';

const String kVoiceSessionErrorMicPermission = 'VOICE_ERR_MIC_PERM';

const String kVoiceSessionErrorTransportFailed = 'VOICE_ERR_TRANSPORT';

const String kVoiceSessionErrorMultiDeviceDisconnectFailed =
    'VOICE_ERR_MULTI_DEVICE_DISCONNECT';

// Party: a join made before READY gave up waiting for the connection. Not
// kVoiceSessionErrorTimedOut, which means a member time-out.
const String kVoiceSessionErrorGatewayNotReady = 'VOICE_ERR_GATEWAY_NOT_READY';

String resolveVoiceSessionErrorMessage(
  String message,
  FluxerLocalizations l10n,
) {
  switch (message) {
    case kVoiceSessionErrorCameraPermission:
      return l10n.voiceCameraPermissionRequired;
    case kVoiceSessionErrorScreenShareToggle:
      return l10n.voiceErrorScreenShareToggle;
    case kVoiceSessionErrorScreenShareEnded:
      return l10n.partyShareEndedAfterRegionChange;
    case kVoiceSessionErrorScreenSharePermissionDenied:
      return l10n.voiceErrorScreenSharePermissionDenied;
    case kVoiceSessionErrorScreenShareUnsupported:
      return l10n.voiceErrorScreenShareUnsupported;
    case kVoiceSessionErrorE2eeRequired:
      return l10n.voiceE2eeUpdateRequired;
    case kVoiceSessionErrorP2pConsentRequired:
      return l10n.voiceP2pConsentRequiredError;
    case kVoiceSessionErrorP2pUnavailable:
      return l10n.voiceP2pUnavailableError;
    case kVoiceSessionErrorChannelFull:
      return l10n.voiceChannelFullError;
    case kVoiceSessionErrorP2pScreenShareUnavailable:
      return l10n.voiceP2pScreenShareUnavailable;
    case kVoiceSessionErrorMicPublish:
      return l10n.voiceMicPublishFailedStayConnected;
    case kVoiceSessionErrorNoConnectPermission:
      return l10n.voiceChannelNoConnectPermission;
    case kVoiceSessionErrorDirectCallNotEligible:
      return l10n.directVoiceCallNotEligible;
    case kVoiceSessionErrorMicPermission:
      return l10n.voiceMicPermissionRequired;
    case kVoiceSessionErrorTransportFailed:
      return l10n.voiceJoinCallFailed;
    case kVoiceSessionErrorMultiDeviceDisconnectFailed:
      return l10n.voiceMultiDeviceDisconnectFailed;
    case kVoiceSessionErrorTimedOut:
      return l10n.voiceJoinTimedOut;
    case kVoiceSessionErrorUnclaimed:
      return l10n.voiceJoinClaimAccount;
    case kVoiceSessionErrorUnclaimedDirectCall:
      return l10n.voiceJoinClaimAccountDirectCall;
    case kVoiceSessionErrorUserLimit:
      return l10n.voiceJoinUserLimit;
    case kVoiceSessionErrorConnectionLimit:
      return l10n.voiceJoinConnectionLimit;
    case kVoiceSessionErrorChannelUnavailable:
      return l10n.voiceJoinChannelUnavailable;
    case kVoiceSessionErrorGatewayNotReady:
      return partyGatewayNotReadyMessage(l10n);
    // Party: plain connection causes
    case kVoiceSessionErrorPartyNoNetwork:
      return l10n.partyVoiceErrorNoNetwork;
    case kVoiceSessionErrorPartyServerUnreachable:
      return l10n.partyVoiceErrorServerUnreachable;
    case kVoiceSessionErrorPartyTls:
      return l10n.partyVoiceErrorTls;
    case kVoiceSessionErrorPartyMediaBlocked:
      return l10n.partyVoiceErrorMediaBlocked;
    case kVoiceSessionErrorPartyNotAllowed:
      return l10n.partyVoiceErrorNotAllowed;
    case kVoiceSessionErrorPartyChatReconnecting:
      return l10n.partyVoiceErrorChatReconnecting;
    case kVoiceSessionErrorPartyLostBeforeJoin:
      return l10n.partyVoiceErrorLostBeforeJoin;
    case kVoiceSessionErrorPartyJoinTimedOut:
      return l10n.partyVoiceErrorJoinTimedOut;
    case kVoiceSessionErrorPartyNoServerDetails:
      return l10n.partyVoiceErrorNoServerDetails;
    default:
      return message;
  }
}

// Party: plain connection causes
//
// One code per likely cause of a failed voice join, so the player reads
// "Can't reach the voice server" instead of one generic sentence. Set by
// the voice session through partyDiagnoseVoiceFailure
// (lib/party/voice_diagnosis/voice_failure_record_provider.dart).

const String kVoiceSessionErrorPartyNoNetwork = 'VOICE_ERR_PARTY_NO_NETWORK';

const String kVoiceSessionErrorPartyServerUnreachable =
    'VOICE_ERR_PARTY_SERVER_UNREACHABLE';

const String kVoiceSessionErrorPartyTls = 'VOICE_ERR_PARTY_TLS';

const String kVoiceSessionErrorPartyMediaBlocked =
    'VOICE_ERR_PARTY_MEDIA_BLOCKED';

const String kVoiceSessionErrorPartyNotAllowed = 'VOICE_ERR_PARTY_NOT_ALLOWED';

/// The chat connection was not up when the join was asked for. Not
/// [kVoiceSessionErrorGatewayNotReady], which means a pending join gave up
/// waiting and keeps its own wording.
const String kVoiceSessionErrorPartyChatReconnecting =
    'VOICE_ERR_PARTY_CHAT_RECONNECTING';

const String kVoiceSessionErrorPartyLostBeforeJoin =
    'VOICE_ERR_PARTY_LOST_BEFORE_JOIN';

const String kVoiceSessionErrorPartyJoinTimedOut =
    'VOICE_ERR_PARTY_JOIN_TIMED_OUT';

const String kVoiceSessionErrorPartyNoServerDetails =
    'VOICE_ERR_PARTY_NO_SERVER_DETAILS';

/// The error code shown for [cause]. Unknown keeps the upstream
/// [kVoiceSessionErrorTransportFailed] wording whenever the cause is unsure.
String voiceSessionErrorCodeForCause(
  VoiceFailureCause cause,
) => switch (cause) {
  VoiceFailureCause.noNetwork => kVoiceSessionErrorPartyNoNetwork,
  VoiceFailureCause.serverUnreachable =>
    kVoiceSessionErrorPartyServerUnreachable,
  VoiceFailureCause.tlsProblem => kVoiceSessionErrorPartyTls,
  VoiceFailureCause.mediaBlocked => kVoiceSessionErrorPartyMediaBlocked,
  VoiceFailureCause.notAllowed => kVoiceSessionErrorPartyNotAllowed,
  VoiceFailureCause.gatewayNotReady => kVoiceSessionErrorPartyChatReconnecting,
  VoiceFailureCause.lostBeforeJoin => kVoiceSessionErrorPartyLostBeforeJoin,
  VoiceFailureCause.joinTimedOut => kVoiceSessionErrorPartyJoinTimedOut,
  VoiceFailureCause.noServerDetails => kVoiceSessionErrorPartyNoServerDetails,
  VoiceFailureCause.unknown => kVoiceSessionErrorTransportFailed,
};
