// The rules of the pre-match check: one function per row, each a list of
// questions where the first that applies wins. Nothing here reads a
// provider, a clock or the platform, so the tests are tables.
//
// Two rules hold throughout. A row says OK only when something was really
// seen to work or the system said so; anything else is "Can't tell". And a
// row offers a button only when the button can change the answer.

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';
import 'package:fluxer_app/party/match_check/match_check_push_to_talk.dart';
import 'package:fluxer_app/party/match_check/mic_test_evidence.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_state/self_audio_state.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';
import 'package:fluxer_dart/gateway.dart' show GatewayState;

/// Every row that applies to [inputs], in display order.
List<MatchCheckRow> evaluateMatchCheck(MatchCheckInputs inputs) =>
    <MatchCheckRow>[
      evaluateMicrophoneRow(inputs),
      evaluateMicLevelRow(inputs),
      evaluateOutputRow(inputs),
      evaluateInputModeRow(inputs),
      evaluateSelfAudioRow(inputs),
      evaluateConnectionRow(inputs),
      ?evaluateGameModeRow(inputs),
      evaluateNotificationsRow(inputs),
    ];

/// The headline for [rows]. "Ready" takes every voice row being OK; Game
/// mode and notifications are counted apart, because the check often cannot
/// read them and a missing answer there must not hide a working voice setup.
MatchCheckSummary matchCheckSummary(List<MatchCheckRow> rows) {
  int ok = 0;
  int attention = 0;
  int alerts = 0;
  bool checking = false;
  for (final MatchCheckRow row in rows) {
    if (!kMatchCheckVoiceRows.contains(row.id)) {
      alerts += row.status == MatchCheckStatus.attention ? 1 : 0;
      continue;
    }
    checking = checking || row.reason == MatchCheckReason.checking;
    switch (row.status) {
      case MatchCheckStatus.ok:
        ok++;
      case MatchCheckStatus.attention:
        attention++;
      case MatchCheckStatus.unknown:
        break;
    }
  }
  if (checking) {
    // A number that is about to change is worth less than none.
    return MatchCheckSummary(
      headline: MatchCheckHeadline.checking,
      alertCount: alerts,
    );
  }
  final int notChecked = kMatchCheckVoiceRows.length - ok - attention;
  return MatchCheckSummary(
    headline: attention > 0
        ? MatchCheckHeadline.attention
        : notChecked > 0
        ? MatchCheckHeadline.unknown
        : MatchCheckHeadline.ready,
    count: attention > 0 ? attention : notChecked,
    alertCount: alerts,
  );
}

bool _isDefaultDevice(String id) => id.isEmpty || id == 'default';

/// The name of the chosen device: null for the default, empty when it has
/// none.
String? _deviceDetail(String id, List<MatchCheckDevice> devices) {
  if (_isDefaultDevice(id)) {
    return null;
  }
  for (final MatchCheckDevice device in devices) {
    if (device.id == id) {
      return trimMatchCheckDetail(device.label);
    }
  }
  return '';
}

bool _isListed(String id, List<MatchCheckDevice> devices) =>
    devices.any((MatchCheckDevice device) => device.id == id);

/// Whether the system can be asked if the microphone is allowed. Windows
/// says yes whatever its privacy switch says, and Linux has no such switch.
bool _readsMicPermission(TargetPlatform platform) => switch (platform) {
  TargetPlatform.android || TargetPlatform.iOS || TargetPlatform.macOS => true,
  TargetPlatform.windows ||
  TargetPlatform.linux ||
  TargetPlatform.fuchsia => false,
};

MatchCheckRow evaluateMicrophoneRow(MatchCheckInputs inputs) {
  MatchCheckRow row(
    MatchCheckStatus status,
    MatchCheckReason reason, {
    MatchCheckAction? action,
    String? detail,
  }) => MatchCheckRow(
    id: MatchCheckRowId.microphone,
    status: status,
    reason: reason,
    action: action,
    detail: detail,
  );

  if (inputs.inCall && inputs.micCallFailed) {
    return row(
      MatchCheckStatus.attention,
      MatchCheckReason.micCallFailed,
      action: MatchCheckAction.openAudioSettings,
    );
  }
  if (inputs.micSilencedByAndroid) {
    return row(
      MatchCheckStatus.attention,
      MatchCheckReason.micSilencedByAndroid,
    );
  }
  if (inputs.micPermission == MicPermissionReading.denied) {
    return row(
      MatchCheckStatus.attention,
      MatchCheckReason.micPermissionNeeded,
      action: MatchCheckAction.requestMicPermission,
    );
  }
  // A test that was refused is older than a permission that is there now.
  if (inputs.micPermission == MicPermissionReading.blocked ||
      (inputs.micTest == MicTestOutcome.permissionDenied &&
          inputs.micPermission != MicPermissionReading.granted)) {
    return row(
      MatchCheckStatus.attention,
      MatchCheckReason.micPermissionBlocked,
      action: inputs.platform == TargetPlatform.linux
          ? null
          : MatchCheckAction.openMicSystemSettings,
    );
  }
  if (inputs.micPermission == MicPermissionReading.notRead &&
      _readsMicPermission(inputs.platform)) {
    return row(MatchCheckStatus.unknown, MatchCheckReason.checking);
  }
  if (inputs.inputDevices.isEmpty) {
    return row(
      MatchCheckStatus.unknown,
      inputs.devicesPending
          ? MatchCheckReason.checking
          : MatchCheckReason.micListUnknown,
    );
  }
  final String id = inputs.inputDeviceId;
  if (!_isDefaultDevice(id) && !_isListed(id, inputs.inputDevices)) {
    return row(
      MatchCheckStatus.attention,
      MatchCheckReason.micNotConnected,
      action: MatchCheckAction.openAudioSettings,
      detail: trimMatchCheckDetail(inputs.savedInputName ?? ''),
    );
  }
  if (inputs.isDesktop &&
      inputs.inputDevices.every(
        (MatchCheckDevice device) => _isDefaultDevice(device.id),
      )) {
    return row(
      MatchCheckStatus.attention,
      MatchCheckReason.micNoneFound,
      action: MatchCheckAction.openAudioSettings,
    );
  }
  final String? detail = _deviceDetail(id, inputs.inputDevices);
  final bool opened =
      inputs.heardInCall ||
      inputs.micTest == MicTestOutcome.heard ||
      inputs.micTest == MicTestOutcome.belowActivation;
  if (opened || inputs.micPermission == MicPermissionReading.granted) {
    return row(MatchCheckStatus.ok, MatchCheckReason.micReady, detail: detail);
  }
  if (_readsMicPermission(inputs.platform)) {
    return row(MatchCheckStatus.unknown, MatchCheckReason.micPermissionUnknown);
  }
  return row(
    MatchCheckStatus.ok,
    MatchCheckReason.micConnected,
    detail: detail,
  );
}

MatchCheckRow evaluateMicLevelRow(MatchCheckInputs inputs) {
  MatchCheckRow row(
    MatchCheckStatus status,
    MatchCheckReason reason, [
    MatchCheckAction? action,
  ]) => MatchCheckRow(
    id: MatchCheckRowId.micLevel,
    status: status,
    reason: reason,
    action: action,
  );

  if (inputs.inCall) {
    return inputs.heardInCall
        ? row(MatchCheckStatus.ok, MatchCheckReason.levelHeardInCall)
        : row(MatchCheckStatus.unknown, MatchCheckReason.levelSaySomething);
  }
  return switch (inputs.micTest) {
    MicTestOutcome.heard => row(
      MatchCheckStatus.ok,
      MatchCheckReason.levelHeard,
    ),
    MicTestOutcome.belowActivation => row(
      MatchCheckStatus.attention,
      MatchCheckReason.levelBelowActivation,
      MatchCheckAction.openVoiceProcessing,
    ),
    MicTestOutcome.silent => row(
      MatchCheckStatus.attention,
      MatchCheckReason.levelSilent,
      MatchCheckAction.openAudioSettings,
    ),
    MicTestOutcome.failed => row(
      MatchCheckStatus.attention,
      MatchCheckReason.levelFailed,
      MatchCheckAction.openAudioSettings,
    ),
    // The microphone row above has the button.
    MicTestOutcome.permissionDenied => row(
      MatchCheckStatus.attention,
      MatchCheckReason.levelPermissionDenied,
    ),
    MicTestOutcome.notRun => row(
      MatchCheckStatus.unknown,
      MatchCheckReason.levelNotRun,
    ),
    MicTestOutcome.starting => row(
      MatchCheckStatus.unknown,
      MatchCheckReason.levelStarting,
    ),
    MicTestOutcome.listening => row(
      MatchCheckStatus.unknown,
      MatchCheckReason.levelListening,
    ),
    MicTestOutcome.unclear => row(
      MatchCheckStatus.unknown,
      MatchCheckReason.levelUnclear,
    ),
    MicTestOutcome.noSamples => row(
      MatchCheckStatus.unknown,
      MatchCheckReason.levelNoSamples,
    ),
  };
}

MatchCheckRow evaluateOutputRow(MatchCheckInputs inputs) {
  MatchCheckRow row(
    MatchCheckStatus status,
    MatchCheckReason reason, {
    MatchCheckAction? action,
    String? detail,
  }) => MatchCheckRow(
    id: MatchCheckRowId.output,
    status: status,
    reason: reason,
    action: action,
    detail: detail,
  );

  if (inputs.outputVolume <= 0) {
    return row(
      MatchCheckStatus.attention,
      MatchCheckReason.outputVolumeZero,
      action: MatchCheckAction.openAudioSettings,
    );
  }
  final String id = inputs.outputDeviceId;
  if (!_isDefaultDevice(id)) {
    if (inputs.outputDevices.isNotEmpty &&
        !_isListed(id, inputs.outputDevices)) {
      return row(
        MatchCheckStatus.attention,
        MatchCheckReason.outputNotConnected,
        action: MatchCheckAction.openAudioSettings,
        detail: trimMatchCheckDetail(inputs.savedOutputName ?? ''),
      );
    }
    final String listed = _deviceDetail(id, inputs.outputDevices) ?? '';
    // The test sound cannot be sent to a named device, so hearing it would
    // say nothing about this one.
    return row(
      MatchCheckStatus.unknown,
      MatchCheckReason.outputNamedDevice,
      action: MatchCheckAction.openAudioSettings,
      detail: listed.isNotEmpty
          ? listed
          : trimMatchCheckDetail(inputs.savedOutputName ?? ''),
    );
  }
  return switch (inputs.outputAnswer) {
    MatchCheckOutputAnswer.notHeard => row(
      MatchCheckStatus.attention,
      MatchCheckReason.outputNotHeard,
      action: MatchCheckAction.openAudioSettings,
    ),
    MatchCheckOutputAnswer.heard => row(
      MatchCheckStatus.ok,
      MatchCheckReason.outputHeard,
    ),
    MatchCheckOutputAnswer.notTried => row(
      MatchCheckStatus.unknown,
      MatchCheckReason.outputNotTried,
      action: MatchCheckAction.playTestSound,
    ),
    // The row asks "Did you hear it?" with buttons of its own.
    MatchCheckOutputAnswer.awaiting => row(
      MatchCheckStatus.unknown,
      MatchCheckReason.outputAwaiting,
      action: MatchCheckAction.playTestSound,
    ),
  };
}

MatchCheckRow evaluateInputModeRow(MatchCheckInputs inputs) {
  MatchCheckRow row(
    MatchCheckStatus status,
    MatchCheckReason reason, {
    MatchCheckAction? action,
    String? detail,
    PushToTalkVerdict? verdict,
  }) => MatchCheckRow(
    id: MatchCheckRowId.inputMode,
    status: status,
    reason: reason,
    action: action,
    detail: detail,
    keyCombo: verdict?.key.combo,
    issue: verdict?.issue,
  );

  switch (inputs.transmitMode) {
    case TransmitMode.voiceActivity:
      return row(MatchCheckStatus.ok, MatchCheckReason.modeVoiceActivity);
    case TransmitMode.pushToTalkNoKey:
      return row(
        MatchCheckStatus.attention,
        MatchCheckReason.modeNoKey,
        action: MatchCheckAction.openInputMode,
      );
    case TransmitMode.pushToTalk:
      break;
  }
  if (inputs.keysBlocked) {
    final String? program = inputs.keysBlockedBy;
    return row(
      MatchCheckStatus.attention,
      MatchCheckReason.modeKeysBlocked,
      action: MatchCheckAction.openVoiceKeys,
      detail: program == null ? null : trimMatchCheckDetail(program),
    );
  }
  final PushToTalkVerdict? verdict = judgePushToTalk(inputs.pushToTalkKeys);
  if (verdict == null) {
    return row(MatchCheckStatus.unknown, MatchCheckReason.pttReachUnknown);
  }
  switch (verdict.problem) {
    case PushToTalkProblem.systemTakesKey ||
        PushToTalkProblem.sameKeys ||
        PushToTalkProblem.partOfShortcut ||
        PushToTalkProblem.otherAppAlsoActs ||
        PushToTalkProblem.gameKey:
      return row(
        MatchCheckStatus.attention,
        MatchCheckReason.pttKeyIssue,
        action: MatchCheckAction.openShortcuts,
        verdict: verdict,
      );
    case PushToTalkProblem.focusedOnly:
      final (
        MatchCheckReason reason,
        MatchCheckAction? action,
      ) = switch (verdict.key.reach) {
        PushToTalkReach.notGlobal => (
          MatchCheckReason.pttNotGlobal,
          MatchCheckAction.openShortcuts,
        ),
        PushToTalkReach.keyNotReportable => (
          MatchCheckReason.pttKeyNotReportable,
          MatchCheckAction.openShortcuts,
        ),
        // The voice keys section has the switch on Windows only.
        PushToTalkReach.listenerOff => (
          MatchCheckReason.pttListenerOff,
          inputs.platform == TargetPlatform.windows
              ? MatchCheckAction.openVoiceKeys
              : MatchCheckAction.openShortcuts,
        ),
        PushToTalkReach.focusedOnlyPlatform ||
        PushToTalkReach.worksInGames ||
        PushToTalkReach.unknown => (
          MatchCheckReason.pttFocusedOnlyPlatform,
          null,
        ),
      };
      return row(
        MatchCheckStatus.attention,
        reason,
        action: action,
        verdict: verdict,
      );
    case PushToTalkProblem.reachUnknown:
      return row(
        MatchCheckStatus.unknown,
        MatchCheckReason.pttReachUnknown,
        verdict: verdict,
      );
    case PushToTalkProblem.none:
      // Programs running as administrator are only looked for in voice, so
      // outside a call the text says what was not checked.
      return row(
        MatchCheckStatus.ok,
        inputs.platform == TargetPlatform.windows && !inputs.inCall
            ? MatchCheckReason.pttWorksOutsideCall
            : MatchCheckReason.pttWorks,
        verdict: verdict,
      );
  }
}

MatchCheckRow evaluateSelfAudioRow(MatchCheckInputs inputs) {
  MatchCheckRow row(
    MatchCheckStatus status,
    MatchCheckReason reason, [
    MatchCheckAction? action,
  ]) => MatchCheckRow(
    id: MatchCheckRowId.selfAudio,
    status: status,
    reason: reason,
    action: action,
  );

  final SelfAudioState self = inputs.selfAudio;
  if (self.serverDeafened) {
    return row(MatchCheckStatus.attention, MatchCheckReason.selfServerDeafened);
  }
  if (self.serverMuted) {
    return row(MatchCheckStatus.attention, MatchCheckReason.selfServerMuted);
  }
  // A choice that was not confirmed is still the choice, so it counts
  // before "waiting".
  if (self.deafened) {
    return row(
      MatchCheckStatus.attention,
      MatchCheckReason.selfDeafened,
      MatchCheckAction.undeafen,
    );
  }
  if (self.muted) {
    return row(
      MatchCheckStatus.attention,
      MatchCheckReason.selfMuted,
      MatchCheckAction.unmute,
    );
  }
  if (self.unsynced || self.pending) {
    return row(MatchCheckStatus.unknown, MatchCheckReason.selfPending);
  }
  return row(MatchCheckStatus.ok, MatchCheckReason.selfClear);
}

MatchCheckRow evaluateConnectionRow(MatchCheckInputs inputs) {
  MatchCheckRow row(
    MatchCheckStatus status,
    MatchCheckReason reason, {
    MatchCheckAction? action,
    int? roundTripMs,
  }) => MatchCheckRow(
    id: MatchCheckRowId.connection,
    status: status,
    reason: reason,
    action: action,
    roundTripMs: roundTripMs,
  );

  switch (inputs.phase) {
    case VoiceConnectionPhase.resuming ||
        VoiceConnectionPhase.reconnecting ||
        VoiceConnectionPhase.recovering:
      return row(MatchCheckStatus.attention, MatchCheckReason.linkRestoring);
    case VoiceConnectionPhase.connecting:
      return row(MatchCheckStatus.unknown, MatchCheckReason.linkConnecting);
    case VoiceConnectionPhase.failed:
      return row(MatchCheckStatus.attention, MatchCheckReason.linkFailed);
    case VoiceConnectionPhase.connected:
      return switch (inputs.linkLevel) {
        LinkQualityLevel.good => row(
          MatchCheckStatus.ok,
          MatchCheckReason.linkGood,
          roundTripMs: inputs.roundTripMs,
        ),
        LinkQualityLevel.fair => row(
          MatchCheckStatus.attention,
          MatchCheckReason.linkFair,
          roundTripMs: inputs.roundTripMs,
        ),
        LinkQualityLevel.poor => row(
          MatchCheckStatus.attention,
          MatchCheckReason.linkPoor,
          roundTripMs: inputs.roundTripMs,
        ),
        LinkQualityLevel.hidden => row(
          MatchCheckStatus.unknown,
          MatchCheckReason.linkUnknown,
        ),
      };
    case VoiceConnectionPhase.idle:
      break;
  }
  if (inputs.gateway == GatewayState.connected) {
    return row(MatchCheckStatus.ok, MatchCheckReason.gatewayConnected);
  }
  if (inputs.deviceOffline ?? false) {
    return row(MatchCheckStatus.attention, MatchCheckReason.deviceOffline);
  }
  return switch (inputs.gateway) {
    GatewayState.connecting => row(
      MatchCheckStatus.attention,
      MatchCheckReason.gatewayConnecting,
    ),
    GatewayState.reconnecting => row(
      MatchCheckStatus.attention,
      MatchCheckReason.gatewayReconnecting,
      action: MatchCheckAction.retryConnection,
    ),
    GatewayState.failed || GatewayState.disconnected => row(
      MatchCheckStatus.attention,
      MatchCheckReason.gatewayFailed,
    ),
    GatewayState.connected ||
    null => row(MatchCheckStatus.unknown, MatchCheckReason.gatewayUnknown),
  };
}

/// Null where Game mode does not exist, as on phones.
MatchCheckRow? evaluateGameModeRow(MatchCheckInputs inputs) {
  if (!inputs.showGameMode) {
    return null;
  }
  MatchCheckRow row(
    MatchCheckStatus status,
    MatchCheckReason reason, [
    MatchCheckAction? action,
  ]) => MatchCheckRow(
    id: MatchCheckRowId.gameMode,
    status: status,
    reason: reason,
    action: action,
  );

  if (inputs.gameModeActive) {
    return row(MatchCheckStatus.ok, MatchCheckReason.gameModeOn);
  }
  if (inputs.gameModePaused) {
    return row(
      MatchCheckStatus.attention,
      MatchCheckReason.gameModePaused,
      MatchCheckAction.resumeGameMode,
    );
  }
  if (inputs.canDetectFullScreen && inputs.gameModeAutoFullScreen) {
    return row(MatchCheckStatus.ok, MatchCheckReason.gameModeAutoFullScreen);
  }
  if (inputs.gameModeAutoInVoice) {
    return row(MatchCheckStatus.ok, MatchCheckReason.gameModeAutoInVoice);
  }
  return row(
    MatchCheckStatus.attention,
    inputs.canDetectFullScreen
        ? MatchCheckReason.gameModeOff
        : MatchCheckReason.gameModeOffNoDetection,
    MatchCheckAction.openGameMode,
  );
}

MatchCheckRow evaluateNotificationsRow(MatchCheckInputs inputs) {
  MatchCheckRow row(
    MatchCheckStatus status,
    MatchCheckReason reason, [
    MatchCheckAction? action,
  ]) => MatchCheckRow(
    id: MatchCheckRowId.notifications,
    status: status,
    reason: reason,
    action: action,
  );

  final MatchCheckAction turnOn = inputs.notificationsNeedSystemSettings
      ? MatchCheckAction.openNotificationSystemSettings
      : MatchCheckAction.enableNotifications;
  if (!inputs.notificationsEnabled) {
    return row(
      MatchCheckStatus.attention,
      MatchCheckReason.notificationsAppOff,
      turnOn,
    );
  }
  if (inputs.streamerHidesNotifications) {
    return row(
      MatchCheckStatus.attention,
      MatchCheckReason.notificationsStreamer,
      MatchCheckAction.openStreamerMode,
    );
  }
  switch (inputs.platform) {
    case TargetPlatform.android ||
        TargetPlatform.iOS ||
        TargetPlatform.macOS ||
        TargetPlatform.fuchsia:
      return switch (inputs.notificationsAllowed) {
        false => row(
          MatchCheckStatus.attention,
          MatchCheckReason.notificationsBlocked,
          turnOn,
        ),
        true => row(MatchCheckStatus.ok, MatchCheckReason.notificationsOn),
        null => row(
          MatchCheckStatus.unknown,
          inputs.notificationsPending
              ? MatchCheckReason.checking
              : MatchCheckReason.notificationsUnknown,
        ),
      };
    // These systems give no answer that can be trusted.
    case TargetPlatform.windows:
      return row(
        MatchCheckStatus.unknown,
        MatchCheckReason.notificationsUnreadable,
        MatchCheckAction.openNotificationSystemSettings,
      );
    case TargetPlatform.linux:
      return row(
        MatchCheckStatus.unknown,
        MatchCheckReason.notificationsUnreadable,
      );
  }
}
