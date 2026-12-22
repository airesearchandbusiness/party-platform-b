import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/party/keybinds/keybind_issues.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/match_check/match_check_push_to_talk.dart';
import 'package:fluxer_app/party/match_check/mic_test_evidence.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_state/self_audio_state.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';
import 'package:fluxer_dart/gateway.dart' show GatewayState;

/// The rows of the pre-match check, in the order they are shown.
enum MatchCheckRowId {
  microphone,
  micLevel,
  output,
  inputMode,
  selfAudio,
  connection,
  gameMode,
  notifications,
}

/// The rows that decide whether voice is ready. The headline counts only
/// these; Game mode and notifications have their own line.
const List<MatchCheckRowId> kMatchCheckVoiceRows = <MatchCheckRowId>[
  MatchCheckRowId.microphone,
  MatchCheckRowId.micLevel,
  MatchCheckRowId.output,
  MatchCheckRowId.inputMode,
  MatchCheckRowId.selfAudio,
  MatchCheckRowId.connection,
];

/// What a row found. [unknown] is never shown as [ok].
enum MatchCheckStatus { ok, attention, unknown }

/// Why a row has its status. One value for each sentence the player can
/// read; `match_check_text.dart` turns it into words.
enum MatchCheckReason {
  /// The first reading has not come back yet. Never used for one that
  /// failed.
  checking,

  // Microphone.
  micCallFailed,
  micSilencedByAndroid,
  micPermissionNeeded,
  micPermissionBlocked,
  micListUnknown,
  micPermissionUnknown,
  micNotConnected,
  micNoneFound,

  /// Works: the system allows it, or it was heard.
  micReady,

  /// Listed by the system, which is all that can be told without a test.
  micConnected,

  // Microphone level.
  levelHeardInCall,
  levelSaySomething,
  levelHeard,
  levelBelowActivation,
  levelSilent,
  levelFailed,
  levelPermissionDenied,
  levelNotRun,
  levelStarting,
  levelListening,
  levelUnclear,
  levelNoSamples,

  // Output.
  outputVolumeZero,
  outputNotConnected,
  outputNamedDevice,
  outputNotHeard,
  outputHeard,
  outputNotTried,
  outputAwaiting,

  // Input mode.
  modeVoiceActivity,
  modeNoKey,
  modeKeysBlocked,
  pttWorks,
  pttWorksOutsideCall,
  pttKeyIssue,
  pttNotGlobal,
  pttKeyNotReportable,
  pttListenerOff,
  pttFocusedOnlyPlatform,
  pttReachUnknown,

  // Mute and deafen.
  selfServerMuted,
  selfServerDeafened,
  selfDeafened,
  selfMuted,
  selfPending,
  selfClear,

  // Connection.
  linkRestoring,
  linkConnecting,
  linkFailed,
  linkGood,
  linkFair,
  linkPoor,
  linkUnknown,
  gatewayConnected,
  deviceOffline,
  gatewayConnecting,
  gatewayReconnecting,
  gatewayFailed,
  gatewayUnknown,

  // Game mode.
  gameModeOn,
  gameModePaused,
  gameModeAutoFullScreen,
  gameModeAutoInVoice,
  gameModeOff,
  gameModeOffNoDetection,

  // Notifications.
  notificationsAppOff,
  notificationsStreamer,
  notificationsBlocked,
  notificationsOn,
  notificationsUnknown,
  notificationsUnreadable,
}

/// What a row's one button does.
enum MatchCheckAction {
  requestMicPermission,
  openMicSystemSettings,
  openAudioSettings,
  openVoiceProcessing,
  playTestSound,
  openInputMode,
  openShortcuts,
  openVoiceKeys,
  unmute,
  undeafen,
  retryConnection,
  resumeGameMode,
  openGameMode,
  enableNotifications,
  openNotificationSystemSettings,
  openStreamerMode,
}

/// What the system says about the microphone permission. A reading only: the
/// check never prompts for it by itself.
enum MicPermissionReading {
  granted,

  /// Not allowed yet, and asking is still possible.
  denied,

  /// Refused; only the system's own settings can change it.
  blocked,

  /// The system has no answer, or none that can be trusted (Windows says
  /// yes whatever its privacy switch is set to).
  unknown,

  /// The first reading is still on its way.
  notRead,
}

/// The player's answer to "Did you hear it?" after the test sound. The
/// player's word is the only evidence there is that sound comes out.
enum MatchCheckOutputAnswer { notTried, awaiting, heard, notHeard }

/// One device as the lists report it. The label is empty when the system
/// gives no name.
typedef MatchCheckDevice = ({String id, String label});

/// The longest device or program name a row shows, in characters as the
/// player counts them.
const int kMatchCheckDetailMaxLength = 80;

/// [name] without surrounding space and cut to
/// [kMatchCheckDetailMaxLength], never through the middle of a character.
String trimMatchCheckDetail(String name) {
  final Characters characters = name.trim().characters;
  if (characters.length <= kMatchCheckDetailMaxLength) {
    return characters.string;
  }
  return '${characters.take(kMatchCheckDetailMaxLength - 1).string}\u2026';
}

/// One line of the check. Carries no words: the text layer makes them.
@immutable
class MatchCheckRow {
  const MatchCheckRow({
    required this.id,
    required this.status,
    required this.reason,
    this.action,
    this.detail,
    this.keyCombo,
    this.issue,
    this.roundTripMs,
  });

  final MatchCheckRowId id;
  final MatchCheckStatus status;
  final MatchCheckReason reason;

  /// The one fix this row offers, or null when Party has none.
  final MatchCheckAction? action;

  /// A device or program name, already trimmed by [trimMatchCheckDetail].
  /// Null for the system default device; empty for one without a name.
  final String? detail;

  /// The push-to-talk key the row speaks of.
  final StoredKeybindCombo? keyCombo;

  /// What is wrong with [keyCombo], for [MatchCheckReason.pttKeyIssue].
  final KeybindIssue? issue;

  /// The measured round trip, when there is one.
  final int? roundTripMs;

  MatchCheckRow withAction(MatchCheckAction? action) => MatchCheckRow(
    id: id,
    status: status,
    reason: reason,
    action: action,
    detail: detail,
    keyCombo: keyCombo,
    issue: issue,
    roundTripMs: roundTripMs,
  );

  @override
  bool operator ==(Object other) =>
      other is MatchCheckRow &&
      other.id == id &&
      other.status == status &&
      other.reason == reason &&
      other.action == action &&
      other.detail == detail &&
      other.keyCombo == keyCombo &&
      other.issue == issue &&
      other.roundTripMs == roundTripMs;

  @override
  int get hashCode => Object.hash(
    id,
    status,
    reason,
    action,
    detail,
    keyCombo,
    issue,
    roundTripMs,
  );

  @override
  String toString() =>
      'MatchCheckRow(${id.name}, ${status.name}, ${reason.name}, '
      'action: ${action?.name}, detail: $detail, issue: $issue, '
      'roundTripMs: $roundTripMs)';
}

/// Everything the check knows at one moment, as plain values.
///
/// The evaluator reads nothing else, so a table of these covers every
/// branch without a call, a device or a clock.
@immutable
class MatchCheckInputs {
  const MatchCheckInputs({
    required this.platform,
    this.inCall = false,
    this.micCallFailed = false,
    this.micSilencedByAndroid = false,
    this.micPermission = MicPermissionReading.unknown,
    this.micTest = MicTestOutcome.notRun,
    this.heardInCall = false,
    this.inputDeviceId = 'default',
    this.inputDevices = const <MatchCheckDevice>[],
    this.devicesPending = false,
    this.savedInputName,
    this.outputDeviceId = 'default',
    this.outputDevices = const <MatchCheckDevice>[],
    this.savedOutputName,
    this.outputVolume = 100,
    this.outputAnswer = MatchCheckOutputAnswer.notTried,
    this.transmitMode = TransmitMode.voiceActivity,
    this.pushToTalkKeys = const <MatchCheckPushToTalkKey>[],
    this.keysBlocked = false,
    this.keysBlockedBy,
    this.selfAudio = const SelfAudioState(),
    this.phase = VoiceConnectionPhase.idle,
    this.linkLevel = LinkQualityLevel.hidden,
    this.roundTripMs,
    this.gateway,
    this.deviceOffline,
    this.showGameMode = true,
    this.gameModeActive = false,
    this.gameModePaused = false,
    this.gameModeAutoFullScreen = false,
    this.gameModeAutoInVoice = false,
    this.canDetectFullScreen = false,
    this.notificationsEnabled = true,
    this.streamerHidesNotifications = false,
    this.notificationsAllowed,
    this.notificationsPending = false,
    this.notificationsNeedSystemSettings = false,
  });

  final TargetPlatform platform;

  /// In voice, joining included: from then on the call owns the microphone.
  final bool inCall;

  /// The call has no working microphone, or the last unmute could not open
  /// it.
  final bool micCallFailed;
  final bool micSilencedByAndroid;
  final MicPermissionReading micPermission;
  final MicTestOutcome micTest;

  /// The call has shown this player speaking since the check was opened.
  final bool heardInCall;

  final String inputDeviceId;

  /// Empty when the list was never read or the read failed.
  final List<MatchCheckDevice> inputDevices;

  /// The check's first reading of the device list is still on its way.
  final bool devicesPending;

  /// The last known name of [inputDeviceId], for when it is not connected.
  final String? savedInputName;

  final String outputDeviceId;
  final List<MatchCheckDevice> outputDevices;
  final String? savedOutputName;

  /// Percent.
  final int outputVolume;
  final MatchCheckOutputAnswer outputAnswer;

  final TransmitMode transmitMode;

  /// The active push-to-talk keys, the plain one before the priority one.
  final List<MatchCheckPushToTalkKey> pushToTalkKeys;

  /// A program running as administrator keeps the voice keys from Party.
  /// False proves nothing: it is only looked for while in voice.
  final bool keysBlocked;

  /// That program's name, when it could be read.
  final String? keysBlockedBy;

  final SelfAudioState selfAudio;
  final VoiceConnectionPhase phase;
  final LinkQualityLevel linkLevel;
  final int? roundTripMs;

  /// The connection to the servers; null when there is nothing to read.
  final GatewayState? gateway;

  /// Whether this device has no network; null when that is not known.
  final bool? deviceOffline;

  /// Whether Game mode exists here at all; phones and phone-sized layouts
  /// have none.
  final bool showGameMode;
  final bool gameModeActive;
  final bool gameModePaused;
  final bool gameModeAutoFullScreen;
  final bool gameModeAutoInVoice;

  /// Whether this system can tell that a full-screen game runs.
  final bool canDetectFullScreen;

  /// The app's own notification switch.
  final bool notificationsEnabled;
  final bool streamerHidesNotifications;

  /// The system's notification permission; null while loading or unreadable.
  final bool? notificationsAllowed;

  /// The first reading of that permission is still on its way.
  final bool notificationsPending;
  final bool notificationsNeedSystemSettings;

  bool get isDesktop => switch (platform) {
    TargetPlatform.windows ||
    TargetPlatform.macOS ||
    TargetPlatform.linux => true,
    TargetPlatform.android ||
    TargetPlatform.iOS ||
    TargetPlatform.fuchsia => false,
  };

  List<Object?> get _values => <Object?>[
    platform,
    inCall,
    micCallFailed,
    micSilencedByAndroid,
    micPermission,
    micTest,
    heardInCall,
    inputDeviceId,
    devicesPending,
    savedInputName,
    outputDeviceId,
    savedOutputName,
    outputVolume,
    outputAnswer,
    transmitMode,
    keysBlocked,
    keysBlockedBy,
    selfAudio,
    phase,
    linkLevel,
    roundTripMs,
    gateway,
    deviceOffline,
    showGameMode,
    gameModeActive,
    gameModePaused,
    gameModeAutoFullScreen,
    gameModeAutoInVoice,
    canDetectFullScreen,
    notificationsEnabled,
    streamerHidesNotifications,
    notificationsAllowed,
    notificationsPending,
    notificationsNeedSystemSettings,
  ];

  @override
  bool operator ==(Object other) =>
      other is MatchCheckInputs &&
      listEquals(other._values, _values) &&
      listEquals(other.inputDevices, inputDevices) &&
      listEquals(other.outputDevices, outputDevices) &&
      listEquals(other.pushToTalkKeys, pushToTalkKeys);

  @override
  int get hashCode => Object.hash(
    Object.hashAll(_values),
    Object.hashAll(inputDevices),
    Object.hashAll(outputDevices),
    Object.hashAll(pushToTalkKeys),
  );

  @override
  String toString() =>
      'MatchCheckInputs(${platform.name}, inCall: $inCall, '
      'micPermission: ${micPermission.name}, micTest: ${micTest.name}, '
      'heardInCall: $heardInCall, inputs: ${inputDevices.length}, '
      'outputs: ${outputDevices.length}, '
      'outputAnswer: ${outputAnswer.name}, '
      'transmitMode: ${transmitMode.name}, phase: ${phase.name}, '
      'gateway: ${gateway?.name})';
}

/// The headline kinds of the check.
enum MatchCheckHeadline {
  ready,
  attention,
  unknown,

  /// The first readings are still coming in, so there is nothing to count.
  checking,
}

/// What the top of the check says.
@immutable
class MatchCheckSummary {
  const MatchCheckSummary({
    required this.headline,
    this.count = 0,
    this.alertCount = 0,
  });

  final MatchCheckHeadline headline;

  /// Voice rows to fix, or voice rows not checked; 0 when ready or still
  /// checking.
  final int count;

  /// Game mode and notification rows that need attention, told on a line of
  /// their own.
  final int alertCount;

  @override
  bool operator ==(Object other) =>
      other is MatchCheckSummary &&
      other.headline == headline &&
      other.count == count &&
      other.alertCount == alertCount;

  @override
  int get hashCode => Object.hash(headline, count, alertCount);

  @override
  String toString() =>
      'MatchCheckSummary(${headline.name}, count: $count, '
      'alertCount: $alertCount)';
}
