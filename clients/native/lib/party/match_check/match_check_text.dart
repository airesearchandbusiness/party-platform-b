import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/utils/custom_keybind_chips.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice.dart';
import 'package:fluxer_app/party/keybinds/keybind_issue_lines.dart';
import 'package:fluxer_app/party/keybinds/keybind_issues.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/link_quality/link_quality_indicator.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';

/// The name of a row.
String matchCheckRowTitle(FluxerLocalizations l10n, MatchCheckRowId id) =>
    switch (id) {
      MatchCheckRowId.microphone => l10n.partyMatchCheckRowMicrophone,
      MatchCheckRowId.micLevel => l10n.partyMatchCheckRowMicLevel,
      MatchCheckRowId.output => l10n.partyMatchCheckRowOutput,
      MatchCheckRowId.inputMode => l10n.partyMatchCheckRowInputMode,
      MatchCheckRowId.selfAudio => l10n.partyMatchCheckRowSelfAudio,
      MatchCheckRowId.connection => l10n.partyMatchCheckRowConnection,
      MatchCheckRowId.gameMode => l10n.partyMatchCheckRowGameMode,
      MatchCheckRowId.notifications => l10n.partyMatchCheckRowNotifications,
    };

/// The word next to a row's icon.
String matchCheckStatusLabel(
  FluxerLocalizations l10n,
  MatchCheckStatus status,
) => switch (status) {
  MatchCheckStatus.ok => l10n.partyMatchCheckStatusOk,
  MatchCheckStatus.attention => l10n.partyMatchCheckStatusAttention,
  MatchCheckStatus.unknown => l10n.partyMatchCheckStatusUnknown,
};

/// The headline of the check.
String matchCheckHeadlineText(
  FluxerLocalizations l10n,
  MatchCheckSummary summary,
) => switch (summary.headline) {
  MatchCheckHeadline.ready => l10n.partyMatchCheckSummaryReady,
  MatchCheckHeadline.attention => l10n.partyMatchCheckSummaryAttention(
    summary.count,
  ),
  MatchCheckHeadline.checking => l10n.partyMatchCheckChecking,
  MatchCheckHeadline.unknown => l10n.partyMatchCheckSummaryUnknown(
    summary.count,
  ),
};

/// The label of the button that does [action].
String matchCheckActionLabel(
  FluxerLocalizations l10n,
  MatchCheckAction action,
) => switch (action) {
  MatchCheckAction.requestMicPermission => l10n.partyMatchCheckActionAllowMic,
  MatchCheckAction.openMicSystemSettings ||
  MatchCheckAction.openNotificationSystemSettings =>
    l10n.partyMatchCheckActionSystemSettings,
  MatchCheckAction.openAudioSettings => l10n.partyMatchCheckActionAudioSettings,
  MatchCheckAction.openVoiceProcessing =>
    l10n.partyMatchCheckActionActivationLevel,
  MatchCheckAction.playTestSound => l10n.partyMatchCheckActionPlaySound,
  MatchCheckAction.openInputMode => l10n.partyMatchCheckActionChooseKey,
  MatchCheckAction.openShortcuts => l10n.partyMatchCheckActionShortcuts,
  MatchCheckAction.openVoiceKeys => l10n.partyMatchCheckActionVoiceKeys,
  MatchCheckAction.unmute => l10n.partyMatchCheckActionUnmute,
  MatchCheckAction.undeafen => l10n.partyMatchCheckActionUndeafen,
  MatchCheckAction.retryConnection => l10n.partyMatchCheckActionRetry,
  MatchCheckAction.resumeGameMode => l10n.partyMatchCheckActionResumeGameMode,
  MatchCheckAction.openGameMode => l10n.partyMatchCheckActionGameMode,
  MatchCheckAction.enableNotifications =>
    l10n.partyMatchCheckActionNotifications,
  MatchCheckAction.openStreamerMode => l10n.partyMatchCheckActionStreamerMode,
};

/// Why [row] has its status, as one or two sentences.
String matchCheckReasonText(
  FluxerLocalizations l10n,
  MatchCheckRow row, {
  required String productName,
}) {
  // Null stands for the system default, empty for a device with no name.
  final String? detail = row.detail;
  final String device = detail == null
      ? l10n.audioAndVideoDefaultDeviceLabel
      : detail.isEmpty
      ? l10n.partyAudioDeviceSavedDevice
      : detail;
  final String key = switch (row.keyCombo) {
    final StoredKeybindCombo combo => formatCustomKeybindChips(
      l10n,
      combo.toKeybindCombo(),
    ).join(' + '),
    null => '',
  };
  final KeybindIssue? issue = row.issue;
  return switch (row.reason) {
    MatchCheckReason.checking => l10n.partyMatchCheckChecking,
    MatchCheckReason.micCallFailed => l10n.partyMatchCheckMicCallFailed(
      productName,
    ),
    MatchCheckReason.micSilencedByAndroid => l10n.partyAudioDeviceMicSilenced,
    MatchCheckReason.micPermissionNeeded =>
      l10n.partyMatchCheckMicPermissionNeeded(productName),
    MatchCheckReason.micPermissionBlocked =>
      l10n.partyMatchCheckMicPermissionBlocked(productName),
    MatchCheckReason.micListUnknown => l10n.partyMatchCheckMicListUnknown(
      productName,
    ),
    MatchCheckReason.micPermissionUnknown =>
      l10n.partyMatchCheckMicPermissionUnknown(productName),
    MatchCheckReason.micNotConnected => l10n.partyMatchCheckMicNotConnected(
      device,
    ),
    MatchCheckReason.micNoneFound => l10n.partyMatchCheckMicNoneFound,
    MatchCheckReason.micReady => l10n.partyMatchCheckMicReady(device),
    MatchCheckReason.micConnected => l10n.partyMatchCheckMicConnected(device),
    MatchCheckReason.levelHeardInCall => l10n.partyMatchCheckLevelHeardInCall,
    MatchCheckReason.levelSaySomething => l10n.partyMatchCheckLevelSaySomething,
    MatchCheckReason.levelHeard => l10n.partyMatchCheckLevelHeard,
    MatchCheckReason.levelBelowActivation =>
      l10n.partyMatchCheckLevelBelowActivation,
    MatchCheckReason.levelSilent => l10n.partyMatchCheckLevelSilent,
    MatchCheckReason.levelFailed => l10n.partyMatchCheckLevelFailed,
    MatchCheckReason.levelPermissionDenied =>
      l10n.partyMatchCheckLevelPermissionDenied,
    MatchCheckReason.levelNotRun => l10n.partyMatchCheckLevelNotRun,
    MatchCheckReason.levelStarting => l10n.partyMatchCheckLevelStarting,
    MatchCheckReason.levelListening => l10n.partyMatchCheckLevelListening,
    MatchCheckReason.levelUnclear => l10n.partyMatchCheckLevelUnclear,
    MatchCheckReason.levelNoSamples => l10n.partyMatchCheckLevelNoSamples,
    MatchCheckReason.outputVolumeZero => l10n.partyMatchCheckOutputVolumeZero,
    MatchCheckReason.outputNotConnected =>
      l10n.partyMatchCheckOutputNotConnected(device),
    MatchCheckReason.outputNamedDevice => l10n.partyMatchCheckOutputNamedDevice(
      device,
    ),
    MatchCheckReason.outputNotHeard => l10n.partyMatchCheckOutputNotHeard,
    MatchCheckReason.outputHeard => l10n.partyMatchCheckOutputHeard,
    MatchCheckReason.outputNotTried => l10n.partyMatchCheckOutputNotTried,
    MatchCheckReason.outputAwaiting => l10n.partyMatchCheckOutputQuestion,
    MatchCheckReason.modeVoiceActivity => l10n.partyMatchCheckModeVoiceActivity,
    MatchCheckReason.modeNoKey => l10n.partyMatchCheckModeNoKey,
    MatchCheckReason.modeKeysBlocked => elevatedKeysBlockedText(
      l10n,
      productName: productName,
      programName: detail == null || detail.isEmpty ? null : detail,
    ),
    MatchCheckReason.pttWorks => l10n.partyMatchCheckModeKeyWorks(key),
    MatchCheckReason.pttWorksOutsideCall =>
      l10n.partyMatchCheckModeKeyWorksOutsideCall(key),
    MatchCheckReason.pttKeyIssue => l10n.partyMatchCheckModeKeyIssue(
      key,
      issue == null ? '' : keybindIssueText(l10n, issue),
    ),
    MatchCheckReason.pttNotGlobal => l10n.partyMatchCheckModeKeyNotGlobal(
      key,
      productName,
    ),
    MatchCheckReason.pttKeyNotReportable =>
      l10n.partyMatchCheckModeKeyNotReportable(key),
    MatchCheckReason.pttListenerOff => l10n.partyMatchCheckModeListenerOff(
      key,
      productName,
    ),
    MatchCheckReason.pttFocusedOnlyPlatform =>
      l10n.partyMatchCheckModeFocusedOnlyPlatform(key, productName),
    MatchCheckReason.pttReachUnknown => l10n.partyMatchCheckModeKeyUnknown(
      productName,
    ),
    MatchCheckReason.selfServerMuted => l10n.partyMatchCheckSelfServerMuted,
    MatchCheckReason.selfServerDeafened =>
      l10n.partyMatchCheckSelfServerDeafened,
    MatchCheckReason.selfDeafened => l10n.partyMatchCheckSelfDeafened,
    MatchCheckReason.selfMuted => l10n.partyMatchCheckSelfMuted,
    MatchCheckReason.selfPending => l10n.partyMatchCheckSelfPending,
    MatchCheckReason.selfClear => l10n.partyMatchCheckSelfClear,
    MatchCheckReason.linkRestoring => l10n.partyMatchCheckLinkRestoring,
    MatchCheckReason.linkConnecting => l10n.partyMatchCheckLinkConnecting,
    MatchCheckReason.linkFailed => l10n.partyMatchCheckLinkFailed,
    MatchCheckReason.linkGood => _linkText(l10n, LinkQualityLevel.good, row),
    MatchCheckReason.linkFair => _linkText(l10n, LinkQualityLevel.fair, row),
    MatchCheckReason.linkPoor => _linkText(l10n, LinkQualityLevel.poor, row),
    MatchCheckReason.linkUnknown => l10n.partyMatchCheckLinkUnknown,
    MatchCheckReason.gatewayConnected =>
      l10n.partyMatchCheckLinkGatewayConnected,
    MatchCheckReason.deviceOffline => l10n.partyMatchCheckLinkOffline,
    MatchCheckReason.gatewayConnecting =>
      l10n.partyMatchCheckLinkGatewayConnecting(productName),
    MatchCheckReason.gatewayReconnecting =>
      l10n.partyMatchCheckLinkGatewayReconnecting(productName),
    MatchCheckReason.gatewayFailed => l10n.partyMatchCheckLinkGatewayFailed(
      productName,
    ),
    MatchCheckReason.gatewayUnknown => l10n.partyMatchCheckLinkGatewayUnknown(
      productName,
    ),
    MatchCheckReason.gameModeOn => l10n.partyMatchCheckGameModeOn,
    MatchCheckReason.gameModePaused => l10n.partyMatchCheckGameModePaused,
    MatchCheckReason.gameModeAutoFullScreen =>
      l10n.partyMatchCheckGameModeAutoFullScreen,
    MatchCheckReason.gameModeAutoInVoice =>
      l10n.partyMatchCheckGameModeAutoInVoice,
    MatchCheckReason.gameModeOff => l10n.partyMatchCheckGameModeOff,
    MatchCheckReason.gameModeOffNoDetection =>
      l10n.partyMatchCheckGameModeOffNoDetection,
    MatchCheckReason.notificationsAppOff =>
      l10n.partyMatchCheckNotificationsAppOff(productName),
    MatchCheckReason.notificationsStreamer =>
      l10n.partyMatchCheckNotificationsStreamer,
    MatchCheckReason.notificationsBlocked =>
      l10n.partyMatchCheckNotificationsBlocked(productName),
    MatchCheckReason.notificationsOn => l10n.partyMatchCheckNotificationsOn(
      productName,
    ),
    MatchCheckReason.notificationsUnknown =>
      l10n.partyMatchCheckNotificationsUnknown(productName),
    MatchCheckReason.notificationsUnreadable =>
      l10n.partyMatchCheckNotificationsUnreadable(productName),
  };
}

String _linkText(
  FluxerLocalizations l10n,
  LinkQualityLevel level,
  MatchCheckRow row,
) {
  final String label = linkQualityLevelLabel(l10n, level) ?? '';
  final int? roundTrip = row.roundTripMs;
  return roundTrip == null
      ? l10n.partyMatchCheckLinkQuality(label)
      : l10n.partyMatchCheckLinkQualityRtt(label, roundTrip);
}

/// What a screen reader says for [row].
String matchCheckRowSemantics(
  FluxerLocalizations l10n,
  MatchCheckRow row, {
  required String productName,
}) => l10n.partyMatchCheckRowSemantics(
  matchCheckRowTitle(l10n, row.id),
  matchCheckStatusLabel(l10n, row.status),
  matchCheckReasonText(l10n, row, productName: productName),
);
