import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/party/keybinds/keybind_issues.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/match_check/match_check_evaluator.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';
import 'package:fluxer_app/party/match_check/match_check_navigation.dart';
import 'package:fluxer_app/party/match_check/match_check_push_to_talk.dart';
import 'package:fluxer_app/party/match_check/match_check_text.dart';
import 'package:fluxer_app/party/match_check/mic_test_evidence.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_state/self_audio_state.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';
import 'package:fluxer_dart/gateway.dart' show GatewayState;

import '../../helpers/test_l10n.dart';

const TargetPlatform _windows = TargetPlatform.windows;
const TargetPlatform _android = TargetPlatform.android;
const TargetPlatform _mac = TargetPlatform.macOS;
const TargetPlatform _linux = TargetPlatform.linux;

const MatchCheckDevice _default = (id: 'default', label: '');
const MatchCheckDevice _headset = (id: 'h1', label: 'Arctis Nova');
const List<MatchCheckDevice> _devices = <MatchCheckDevice>[_default, _headset];

const StoredKeybindCombo _v = StoredKeybindCombo(key: 'v', code: 'KeyV');

const MatchCheckStatus _ok = MatchCheckStatus.ok;
const MatchCheckStatus _attention = MatchCheckStatus.attention;
const MatchCheckStatus _unknown = MatchCheckStatus.unknown;

/// One line of a table: what goes in and what must come out.
typedef _Case = (
  String name,
  MatchCheckInputs inputs,
  MatchCheckStatus status,
  MatchCheckReason reason,
  MatchCheckAction? action,
);

void _table(
  String group_,
  MatchCheckRow? Function(MatchCheckInputs inputs) evaluate,
  List<_Case> cases,
) {
  group(group_, () {
    for (final (
          String name,
          MatchCheckInputs inputs,
          MatchCheckStatus status,
          MatchCheckReason reason,
          MatchCheckAction? action,
        )
        in cases) {
      test(name, () {
        final MatchCheckRow? row = evaluate(inputs);
        expect(row?.reason, reason);
        expect(row?.status, status);
        expect(row?.action, action);
      });
    }
  });
}

MatchCheckInputs _mic({
  TargetPlatform platform = _windows,
  bool inCall = false,
  bool failed = false,
  bool silenced = false,
  MicPermissionReading permission = MicPermissionReading.unknown,
  MicTestOutcome test = MicTestOutcome.notRun,
  bool heardInCall = false,
  String id = 'default',
  List<MatchCheckDevice> devices = _devices,
  String? savedName,
}) => MatchCheckInputs(
  platform: platform,
  inCall: inCall,
  micCallFailed: failed,
  micSilencedByAndroid: silenced,
  micPermission: permission,
  micTest: test,
  heardInCall: heardInCall,
  inputDeviceId: id,
  inputDevices: devices,
  savedInputName: savedName,
);

MatchCheckInputs _ptt({
  TargetPlatform platform = _windows,
  bool inCall = true,
  bool blocked = false,
  String? program,
  PushToTalkReach reach = PushToTalkReach.worksInGames,
  List<KeybindIssueKind> issues = const <KeybindIssueKind>[],
}) => MatchCheckInputs(
  platform: platform,
  inCall: inCall,
  transmitMode: TransmitMode.pushToTalk,
  keysBlocked: blocked,
  keysBlockedBy: program,
  pushToTalkKeys: <MatchCheckPushToTalkKey>[
    MatchCheckPushToTalkKey(
      combo: _v,
      reach: reach,
      issues: <KeybindIssue>[
        for (final KeybindIssueKind kind in issues) KeybindIssue(kind: kind),
      ],
    ),
  ],
);

MatchCheckInputs _self(SelfAudioState self) =>
    MatchCheckInputs(platform: _windows, selfAudio: self);

MatchCheckInputs _link({
  VoiceConnectionPhase phase = VoiceConnectionPhase.idle,
  LinkQualityLevel level = LinkQualityLevel.hidden,
  int? rtt,
  GatewayState? gateway,
  bool? offline,
}) => MatchCheckInputs(
  platform: _windows,
  phase: phase,
  linkLevel: level,
  roundTripMs: rtt,
  gateway: gateway,
  deviceOffline: offline,
);

MatchCheckInputs _game({
  bool active = false,
  bool paused = false,
  bool autoFullScreen = false,
  bool autoInVoice = false,
  bool canDetect = true,
}) => MatchCheckInputs(
  platform: _windows,
  gameModeActive: active,
  gameModePaused: paused,
  gameModeAutoFullScreen: autoFullScreen,
  gameModeAutoInVoice: autoInVoice,
  canDetectFullScreen: canDetect,
);

MatchCheckInputs _alerts({
  TargetPlatform platform = _android,
  bool enabled = true,
  bool streamer = false,
  bool? allowed,
  bool needsSettings = false,
}) => MatchCheckInputs(
  platform: platform,
  notificationsEnabled: enabled,
  streamerHidesNotifications: streamer,
  notificationsAllowed: allowed,
  notificationsNeedSystemSettings: needsSettings,
);

/// A Windows player with everything working and tested.
const MatchCheckInputs _readyOnWindows = MatchCheckInputs(
  platform: _windows,
  inputDevices: _devices,
  outputDevices: _devices,
  micTest: MicTestOutcome.heard,
  outputAnswer: MatchCheckOutputAnswer.heard,
  gateway: GatewayState.connected,
  gameModeAutoFullScreen: true,
  canDetectFullScreen: true,
);

String _text(MatchCheckRow row) =>
    matchCheckReasonText(testL10n, row, productName: 'Party');

void main() {
  _table('microphone', evaluateMicrophoneRow, <_Case>[
    (
      'the call has no microphone',
      _mic(
        inCall: true,
        failed: true,
        silenced: true,
        permission: MicPermissionReading.denied,
      ),
      _attention,
      MatchCheckReason.micCallFailed,
      MatchCheckAction.openAudioSettings,
    ),
    (
      'a failure left over from a call does not count outside one',
      _mic(failed: true),
      _ok,
      MatchCheckReason.micConnected,
      null,
    ),
    (
      'silenced by Android has nothing to press',
      _mic(
        platform: _android,
        inCall: true,
        silenced: true,
        permission: MicPermissionReading.granted,
      ),
      _attention,
      MatchCheckReason.micSilencedByAndroid,
      null,
    ),
    (
      'permission can still be asked for',
      _mic(platform: _android, permission: MicPermissionReading.denied),
      _attention,
      MatchCheckReason.micPermissionNeeded,
      MatchCheckAction.requestMicPermission,
    ),
    (
      'permission refused',
      _mic(platform: _mac, permission: MicPermissionReading.blocked),
      _attention,
      MatchCheckReason.micPermissionBlocked,
      MatchCheckAction.openMicSystemSettings,
    ),
    (
      'the test was refused on Windows',
      _mic(test: MicTestOutcome.permissionDenied),
      _attention,
      MatchCheckReason.micPermissionBlocked,
      MatchCheckAction.openMicSystemSettings,
    ),
    (
      'Linux has no settings page to open',
      _mic(platform: _linux, test: MicTestOutcome.permissionDenied),
      _attention,
      MatchCheckReason.micPermissionBlocked,
      null,
    ),
    (
      'an empty list was never read',
      _mic(
        permission: MicPermissionReading.granted,
        devices: const <MatchCheckDevice>[],
      ),
      _unknown,
      MatchCheckReason.micListUnknown,
      null,
    ),
    (
      'the saved microphone is gone',
      _mic(id: 'gone', savedName: 'Yeti'),
      _attention,
      MatchCheckReason.micNotConnected,
      MatchCheckAction.openAudioSettings,
    ),
    (
      'a desktop with nothing but Default has no microphone',
      _mic(devices: const <MatchCheckDevice>[_default]),
      _attention,
      MatchCheckReason.micNoneFound,
      MatchCheckAction.openAudioSettings,
    ),
    (
      'a phone lists no microphone and still has one',
      _mic(
        platform: _android,
        permission: MicPermissionReading.granted,
        devices: const <MatchCheckDevice>[_default],
      ),
      _ok,
      MatchCheckReason.micReady,
      null,
    ),
    (
      'Windows without a test is connected, not allowed',
      _mic(),
      _ok,
      MatchCheckReason.micConnected,
      null,
    ),
    (
      'Windows after a heard test is ready',
      _mic(test: MicTestOutcome.heard),
      _ok,
      MatchCheckReason.micReady,
      null,
    ),
    (
      'a phone that gave no answer is never OK',
      _mic(platform: _android),
      _unknown,
      MatchCheckReason.micPermissionUnknown,
      null,
    ),
    (
      'heard in the call proves it',
      _mic(platform: _android, inCall: true, heardInCall: true),
      _ok,
      MatchCheckReason.micReady,
      null,
    ),
  ]);

  test('the microphone row names the device', () {
    expect(evaluateMicrophoneRow(_mic()).detail, isNull);
    expect(evaluateMicrophoneRow(_mic(id: '')).detail, isNull);
    expect(evaluateMicrophoneRow(_mic(id: 'h1')).detail, 'Arctis Nova');
    expect(
      _text(evaluateMicrophoneRow(_mic(id: 'gone', savedName: 'Yeti'))),
      contains('Yeti'),
    );
    expect(
      _text(evaluateMicrophoneRow(_mic(id: 'gone'))),
      contains(testL10n.partyAudioDeviceSavedDevice),
    );
    expect(
      _text(evaluateMicrophoneRow(_mic())),
      startsWith(testL10n.audioAndVideoDefaultDeviceLabel),
    );
  });

  MatchCheckInputs level(MicTestOutcome outcome) =>
      MatchCheckInputs(platform: _windows, micTest: outcome);
  _table('microphone level', evaluateMicLevelRow, <_Case>[
    (
      'heard in the call',
      const MatchCheckInputs(
        platform: _windows,
        inCall: true,
        heardInCall: true,
        micTest: MicTestOutcome.silent,
      ),
      _ok,
      MatchCheckReason.levelHeardInCall,
      null,
    ),
    (
      'in a call an earlier test counts for nothing',
      const MatchCheckInputs(
        platform: _windows,
        inCall: true,
        micTest: MicTestOutcome.heard,
      ),
      _unknown,
      MatchCheckReason.levelSaySomething,
      null,
    ),
    (
      'heard',
      level(MicTestOutcome.heard),
      _ok,
      MatchCheckReason.levelHeard,
      null,
    ),
    (
      'below activation',
      level(MicTestOutcome.belowActivation),
      _attention,
      MatchCheckReason.levelBelowActivation,
      MatchCheckAction.openVoiceProcessing,
    ),
    (
      'silent',
      level(MicTestOutcome.silent),
      _attention,
      MatchCheckReason.levelSilent,
      MatchCheckAction.openAudioSettings,
    ),
    (
      'failed',
      level(MicTestOutcome.failed),
      _attention,
      MatchCheckReason.levelFailed,
      MatchCheckAction.openAudioSettings,
    ),
    (
      'refused: the button is on the microphone row',
      level(MicTestOutcome.permissionDenied),
      _attention,
      MatchCheckReason.levelPermissionDenied,
      null,
    ),
    (
      'not run',
      level(MicTestOutcome.notRun),
      _unknown,
      MatchCheckReason.levelNotRun,
      null,
    ),
    (
      'starting',
      level(MicTestOutcome.starting),
      _unknown,
      MatchCheckReason.levelStarting,
      null,
    ),
    (
      'listening',
      level(MicTestOutcome.listening),
      _unknown,
      MatchCheckReason.levelListening,
      null,
    ),
    (
      'unclear',
      level(MicTestOutcome.unclear),
      _unknown,
      MatchCheckReason.levelUnclear,
      null,
    ),
    (
      'no samples',
      level(MicTestOutcome.noSamples),
      _unknown,
      MatchCheckReason.levelNoSamples,
      null,
    ),
  ]);

  MatchCheckInputs output(
    MatchCheckOutputAnswer answer, {
    String id = 'default',
    int volume = 100,
    List<MatchCheckDevice> devices = _devices,
  }) => MatchCheckInputs(
    platform: _windows,
    outputAnswer: answer,
    outputDeviceId: id,
    outputVolume: volume,
    outputDevices: devices,
    savedOutputName: 'Old headset',
  );
  _table('output', evaluateOutputRow, <_Case>[
    (
      'volume zero comes first',
      output(MatchCheckOutputAnswer.heard, volume: 0, id: 'gone'),
      _attention,
      MatchCheckReason.outputVolumeZero,
      MatchCheckAction.openAudioSettings,
    ),
    (
      'the saved output is gone',
      output(MatchCheckOutputAnswer.heard, id: 'gone'),
      _attention,
      MatchCheckReason.outputNotConnected,
      MatchCheckAction.openAudioSettings,
    ),
    (
      'an unread list does not call it gone',
      output(
        MatchCheckOutputAnswer.heard,
        id: 'gone',
        devices: const <MatchCheckDevice>[],
      ),
      _unknown,
      MatchCheckReason.outputNamedDevice,
      MatchCheckAction.openAudioSettings,
    ),
    (
      'No on the default',
      output(MatchCheckOutputAnswer.notHeard),
      _attention,
      MatchCheckReason.outputNotHeard,
      MatchCheckAction.openAudioSettings,
    ),
    (
      'Yes on the default',
      output(MatchCheckOutputAnswer.heard),
      _ok,
      MatchCheckReason.outputHeard,
      null,
    ),
    (
      'not tried',
      output(MatchCheckOutputAnswer.notTried),
      _unknown,
      MatchCheckReason.outputNotTried,
      MatchCheckAction.playTestSound,
    ),
    (
      'waiting for the answer is not an answer',
      output(MatchCheckOutputAnswer.awaiting),
      _unknown,
      MatchCheckReason.outputAwaiting,
      MatchCheckAction.playTestSound,
    ),
  ]);

  test('a named output device is never OK', () {
    for (final MatchCheckOutputAnswer answer in MatchCheckOutputAnswer.values) {
      final MatchCheckRow row = evaluateOutputRow(output(answer, id: 'h1'));
      expect(row.status, _unknown);
      expect(_text(row), contains('Arctis Nova'));
    }
    expect(
      evaluateOutputRow(
        output(
          MatchCheckOutputAnswer.heard,
          id: 'h1',
          devices: const <MatchCheckDevice>[(id: 'h1', label: '')],
        ),
      ).detail,
      'Old headset',
    );
  });

  _table('input mode', evaluateInputModeRow, <_Case>[
    (
      'voice activity',
      const MatchCheckInputs(platform: _windows, keysBlocked: true),
      _ok,
      MatchCheckReason.modeVoiceActivity,
      null,
    ),
    (
      'no key',
      const MatchCheckInputs(
        platform: _windows,
        transmitMode: TransmitMode.pushToTalkNoKey,
      ),
      _attention,
      MatchCheckReason.modeNoKey,
      MatchCheckAction.openInputMode,
    ),
    (
      'a program keeps the keys',
      _ptt(blocked: true, program: 'game.exe'),
      _attention,
      MatchCheckReason.modeKeysBlocked,
      MatchCheckAction.openVoiceKeys,
    ),
    (
      'no key could be read',
      const MatchCheckInputs(
        platform: _windows,
        transmitMode: TransmitMode.pushToTalk,
      ),
      _unknown,
      MatchCheckReason.pttReachUnknown,
      null,
    ),
    for (final KeybindIssueKind kind in KeybindIssueKind.values)
      if (kind != KeybindIssueKind.quickMessageKey)
        (
          'key issue ${kind.name}',
          _ptt(issues: <KeybindIssueKind>[kind]),
          _attention,
          MatchCheckReason.pttKeyIssue,
          MatchCheckAction.openShortcuts,
        ),
    (
      'the rule for quick message keys is not one for push to talk',
      _ptt(issues: <KeybindIssueKind>[KeybindIssueKind.quickMessageKey]),
      _ok,
      MatchCheckReason.pttWorks,
      null,
    ),
    (
      'not global',
      _ptt(reach: PushToTalkReach.notGlobal),
      _attention,
      MatchCheckReason.pttNotGlobal,
      MatchCheckAction.openShortcuts,
    ),
    (
      'not reportable',
      _ptt(reach: PushToTalkReach.keyNotReportable),
      _attention,
      MatchCheckReason.pttKeyNotReportable,
      MatchCheckAction.openShortcuts,
    ),
    (
      'listener off on Windows leads to its switch',
      _ptt(reach: PushToTalkReach.listenerOff),
      _attention,
      MatchCheckReason.pttListenerOff,
      MatchCheckAction.openVoiceKeys,
    ),
    (
      'listener off on macOS leads to the keybinds',
      _ptt(platform: _mac, reach: PushToTalkReach.listenerOff),
      _attention,
      MatchCheckReason.pttListenerOff,
      MatchCheckAction.openShortcuts,
    ),
    (
      'Linux has no way to fix it',
      _ptt(platform: _linux, reach: PushToTalkReach.focusedOnlyPlatform),
      _attention,
      MatchCheckReason.pttFocusedOnlyPlatform,
      null,
    ),
    (
      'reach unknown',
      _ptt(reach: PushToTalkReach.unknown),
      _unknown,
      MatchCheckReason.pttReachUnknown,
      null,
    ),
    ('works, in a call', _ptt(), _ok, MatchCheckReason.pttWorks, null),
    (
      'works on Windows outside a call, with what was not checked',
      _ptt(inCall: false),
      _ok,
      MatchCheckReason.pttWorksOutsideCall,
      null,
    ),
    (
      'works on macOS outside a call',
      _ptt(platform: _mac, inCall: false),
      _ok,
      MatchCheckReason.pttWorks,
      null,
    ),
  ]);

  test('the push-to-talk texts name the key, the program and the issue', () {
    expect(_text(evaluateInputModeRow(_ptt())), startsWith('V '));
    expect(
      _text(evaluateInputModeRow(_ptt(inCall: false))),
      contains('administrator'),
    );
    expect(
      _text(evaluateInputModeRow(_ptt(blocked: true, program: 'game.exe'))),
      contains('game.exe'),
    );
    expect(
      _text(evaluateInputModeRow(_ptt(blocked: true))),
      testL10n.partyElevatedKeysBlockedUnknown('Party'),
    );
    expect(
      _text(
        evaluateInputModeRow(
          _ptt(issues: <KeybindIssueKind>[KeybindIssueKind.gameKey]),
        ),
      ),
      contains(testL10n.partyKeybindIssueGameKey),
    );
  });

  _table('mute and deafen', evaluateSelfAudioRow, <_Case>[
    (
      'deafened by the server',
      _self(
        const SelfAudioState(
          serverDeafened: true,
          serverMuted: true,
          muted: true,
          deafened: true,
        ),
      ),
      _attention,
      MatchCheckReason.selfServerDeafened,
      null,
    ),
    (
      'muted by the server',
      _self(const SelfAudioState(serverMuted: true, muted: true)),
      _attention,
      MatchCheckReason.selfServerMuted,
      null,
    ),
    (
      'deafened',
      _self(const SelfAudioState(muted: true, deafened: true)),
      _attention,
      MatchCheckReason.selfDeafened,
      MatchCheckAction.undeafen,
    ),
    (
      'muted, even while not confirmed',
      _self(const SelfAudioState(muted: true, pending: true)),
      _attention,
      MatchCheckReason.selfMuted,
      MatchCheckAction.unmute,
    ),
    (
      'pending',
      _self(const SelfAudioState(pending: true)),
      _unknown,
      MatchCheckReason.selfPending,
      null,
    ),
    (
      'not synced',
      _self(const SelfAudioState(unsynced: true)),
      _unknown,
      MatchCheckReason.selfPending,
      null,
    ),
    (
      'clear',
      _self(const SelfAudioState()),
      _ok,
      MatchCheckReason.selfClear,
      null,
    ),
  ]);

  _table('connection', evaluateConnectionRow, <_Case>[
    for (final VoiceConnectionPhase phase in <VoiceConnectionPhase>[
      VoiceConnectionPhase.resuming,
      VoiceConnectionPhase.reconnecting,
      VoiceConnectionPhase.recovering,
    ])
      (
        phase.name,
        _link(phase: phase, level: LinkQualityLevel.good),
        _attention,
        MatchCheckReason.linkRestoring,
        null,
      ),
    (
      'joining',
      _link(
        phase: VoiceConnectionPhase.connecting,
        gateway: GatewayState.connected,
      ),
      _unknown,
      MatchCheckReason.linkConnecting,
      null,
    ),
    (
      'failed',
      _link(
        phase: VoiceConnectionPhase.failed,
        gateway: GatewayState.connected,
      ),
      _attention,
      MatchCheckReason.linkFailed,
      null,
    ),
    (
      'good',
      _link(
        phase: VoiceConnectionPhase.connected,
        level: LinkQualityLevel.good,
      ),
      _ok,
      MatchCheckReason.linkGood,
      null,
    ),
    (
      'fair',
      _link(
        phase: VoiceConnectionPhase.connected,
        level: LinkQualityLevel.fair,
        rtt: 180,
      ),
      _attention,
      MatchCheckReason.linkFair,
      null,
    ),
    (
      'poor',
      _link(
        phase: VoiceConnectionPhase.connected,
        level: LinkQualityLevel.poor,
      ),
      _attention,
      MatchCheckReason.linkPoor,
      null,
    ),
    (
      'not measured',
      _link(
        phase: VoiceConnectionPhase.connected,
        gateway: GatewayState.connected,
      ),
      _unknown,
      MatchCheckReason.linkUnknown,
      null,
    ),
    (
      'connected outside a call beats a stale offline reading',
      _link(gateway: GatewayState.connected, offline: true),
      _ok,
      MatchCheckReason.gatewayConnected,
      null,
    ),
    (
      'offline',
      _link(gateway: GatewayState.reconnecting, offline: true),
      _attention,
      MatchCheckReason.deviceOffline,
      null,
    ),
    (
      'connecting',
      _link(gateway: GatewayState.connecting, offline: false),
      _attention,
      MatchCheckReason.gatewayConnecting,
      null,
    ),
    (
      'reconnecting is the one state a retry helps',
      _link(gateway: GatewayState.reconnecting),
      _attention,
      MatchCheckReason.gatewayReconnecting,
      MatchCheckAction.retryConnection,
    ),
    (
      'gave up',
      _link(gateway: GatewayState.failed),
      _attention,
      MatchCheckReason.gatewayFailed,
      null,
    ),
    (
      'disconnected',
      _link(gateway: GatewayState.disconnected),
      _attention,
      MatchCheckReason.gatewayFailed,
      null,
    ),
    ('no reading', _link(), _unknown, MatchCheckReason.gatewayUnknown, null),
  ]);

  test('the round trip is named only when it was measured', () {
    final MatchCheckInputs measured = _link(
      phase: VoiceConnectionPhase.connected,
      level: LinkQualityLevel.fair,
      rtt: 180,
    );
    expect(_text(evaluateConnectionRow(measured)), contains('180 ms'));
    final MatchCheckInputs estimated = _link(
      phase: VoiceConnectionPhase.connected,
      level: LinkQualityLevel.fair,
    );
    expect(_text(evaluateConnectionRow(estimated)), isNot(contains('ms')));
  });

  _table('Game mode', evaluateGameModeRow, <_Case>[
    (
      'on',
      _game(active: true, paused: true),
      _ok,
      MatchCheckReason.gameModeOn,
      null,
    ),
    (
      'paused',
      _game(paused: true, autoFullScreen: true),
      _attention,
      MatchCheckReason.gameModePaused,
      MatchCheckAction.resumeGameMode,
    ),
    (
      'turns on with the game',
      _game(autoFullScreen: true),
      _ok,
      MatchCheckReason.gameModeAutoFullScreen,
      null,
    ),
    (
      'turns on in voice',
      _game(autoFullScreen: true, autoInVoice: true, canDetect: false),
      _ok,
      MatchCheckReason.gameModeAutoInVoice,
      null,
    ),
    (
      'off',
      _game(),
      _attention,
      MatchCheckReason.gameModeOff,
      MatchCheckAction.openGameMode,
    ),
    (
      'the game switch does nothing without detection',
      _game(autoFullScreen: true, canDetect: false),
      _attention,
      MatchCheckReason.gameModeOffNoDetection,
      MatchCheckAction.openGameMode,
    ),
  ]);

  _table('notifications', evaluateNotificationsRow, <_Case>[
    (
      'off in the app',
      _alerts(enabled: false, streamer: true, allowed: false),
      _attention,
      MatchCheckReason.notificationsAppOff,
      MatchCheckAction.enableNotifications,
    ),
    (
      'off in the app, and the system said ask in its settings',
      _alerts(enabled: false, needsSettings: true),
      _attention,
      MatchCheckReason.notificationsAppOff,
      MatchCheckAction.openNotificationSystemSettings,
    ),
    (
      'hidden by Streamer mode',
      _alerts(streamer: true, allowed: true),
      _attention,
      MatchCheckReason.notificationsStreamer,
      MatchCheckAction.openStreamerMode,
    ),
    (
      'refused, can still be asked',
      _alerts(allowed: false),
      _attention,
      MatchCheckReason.notificationsBlocked,
      MatchCheckAction.enableNotifications,
    ),
    (
      'refused for good',
      _alerts(platform: _mac, allowed: false, needsSettings: true),
      _attention,
      MatchCheckReason.notificationsBlocked,
      MatchCheckAction.openNotificationSystemSettings,
    ),
    (
      'allowed',
      _alerts(allowed: true),
      _ok,
      MatchCheckReason.notificationsOn,
      null,
    ),
    (
      'still loading',
      _alerts(),
      _unknown,
      MatchCheckReason.notificationsUnknown,
      null,
    ),
    (
      'Windows cannot be read',
      _alerts(platform: _windows, allowed: true),
      _unknown,
      MatchCheckReason.notificationsUnreadable,
      MatchCheckAction.openNotificationSystemSettings,
    ),
    (
      'Linux cannot be read and has no page',
      _alerts(platform: _linux, allowed: true),
      _unknown,
      MatchCheckReason.notificationsUnreadable,
      null,
    ),
  ]);

  group('all rows', () {
    test('come in display order, without Game mode where there is none', () {
      expect(
        evaluateMatchCheck(_readyOnWindows).map((MatchCheckRow row) => row.id),
        MatchCheckRowId.values,
      );
      expect(
        evaluateMatchCheck(
          const MatchCheckInputs(platform: _android, showGameMode: false),
        ).map((MatchCheckRow row) => row.id),
        isNot(contains(MatchCheckRowId.gameMode)),
      );
    });

    test('Windows is never said to allow anything', () {
      for (final MicTestOutcome outcome in MicTestOutcome.values) {
        final String text = _text(evaluateMicrophoneRow(_mic(test: outcome)));
        expect(text, isNot(contains('allowed')));
      }
    });
  });

  group('summary', () {
    MatchCheckSummary summary(MatchCheckInputs inputs) =>
        matchCheckSummary(evaluateMatchCheck(inputs));

    test('ready on Windows although notifications cannot be read', () {
      final List<MatchCheckRow> rows = evaluateMatchCheck(_readyOnWindows);
      expect(rows.last.status, _unknown);
      expect(
        matchCheckSummary(rows),
        const MatchCheckSummary(headline: MatchCheckHeadline.ready),
      );
    });

    test('never ready with a voice row that cannot be told', () {
      final List<MatchCheckRow> rows = evaluateMatchCheck(_readyOnWindows);
      for (final MatchCheckRowId id in kMatchCheckVoiceRows) {
        final List<MatchCheckRow> changed = <MatchCheckRow>[
          for (final MatchCheckRow row in rows)
            if (row.id == id)
              MatchCheckRow(id: id, status: _unknown, reason: row.reason)
            else
              row,
        ];
        expect(
          matchCheckSummary(changed),
          const MatchCheckSummary(
            headline: MatchCheckHeadline.unknown,
            count: 1,
          ),
        );
        // A missing row was not checked either.
        expect(
          matchCheckSummary(<MatchCheckRow>[
            for (final MatchCheckRow row in rows)
              if (row.id != id) row,
          ]).headline,
          MatchCheckHeadline.unknown,
        );
      }
    });

    test('counts what to fix, and the alerts apart', () {
      final MatchCheckSummary found = summary(
        const MatchCheckInputs(
          platform: _windows,
          inputDevices: _devices,
          outputVolume: 0,
          selfAudio: SelfAudioState(muted: true),
          gateway: GatewayState.connected,
          notificationsEnabled: false,
        ),
      );
      expect(
        found,
        const MatchCheckSummary(
          headline: MatchCheckHeadline.attention,
          count: 2,
          alertCount: 2,
        ),
      );
      expect(matchCheckHeadlineText(testL10n, found), '2 things to fix');
    });
  });

  group('while the first readings come in', () {
    test('nothing is said to have failed, and nothing is counted', () {
      for (final MatchCheckInputs inputs in <MatchCheckInputs>[
        const MatchCheckInputs(platform: _windows, devicesPending: true),
        const MatchCheckInputs(
          platform: _android,
          inputDevices: _devices,
          micPermission: MicPermissionReading.notRead,
          outputVolume: 0,
        ),
      ]) {
        final MatchCheckRow row = evaluateMicrophoneRow(inputs);
        expect(row.status, _unknown);
        expect(row.reason, MatchCheckReason.checking);
        expect(
          matchCheckHeadlineText(
            testL10n,
            matchCheckSummary(evaluateMatchCheck(inputs)),
          ),
          'Checking.',
        );
      }
    });

    test('a system without that permission has nothing to wait for', () {
      expect(
        evaluateMicrophoneRow(
          _mic(permission: MicPermissionReading.notRead),
        ).reason,
        MatchCheckReason.micConnected,
      );
    });

    test(
      'the notifications row waits too, then says what it could not read',
      () {
        expect(
          evaluateNotificationsRow(
            const MatchCheckInputs(
              platform: _android,
              notificationsPending: true,
            ),
          ).reason,
          MatchCheckReason.checking,
        );
        expect(
          evaluateNotificationsRow(
            const MatchCheckInputs(platform: _android),
          ).reason,
          MatchCheckReason.notificationsUnknown,
        );
      },
    );
  });

  test('a permission that is there wins over an older refused test', () {
    final MatchCheckRow row = evaluateMicrophoneRow(
      _mic(
        platform: _android,
        permission: MicPermissionReading.granted,
        test: MicTestOutcome.permissionDenied,
      ),
    );
    expect(row.status, _ok);
    expect(row.reason, MatchCheckReason.micReady);
  });

  group('text', () {
    test('every reason, action, row and status has words', () {
      final Set<String> reasons = <String>{};
      for (final MatchCheckReason reason in MatchCheckReason.values) {
        final String text = _text(
          MatchCheckRow(
            id: MatchCheckRowId.microphone,
            status: _ok,
            reason: reason,
            detail: 'Yeti',
            keyCombo: _v,
            issue: const KeybindIssue(kind: KeybindIssueKind.gameKey),
          ),
        );
        expect(text.trim(), isNotEmpty, reason: reason.name);
        reasons.add(text);
      }
      // "Not connected" reads the same for both devices, and so does it for
      // no other pair.
      expect(reasons, hasLength(MatchCheckReason.values.length - 1));
      for (final MatchCheckAction action in MatchCheckAction.values) {
        expect(matchCheckActionLabel(testL10n, action), isNotEmpty);
      }
      for (final MatchCheckRowId id in MatchCheckRowId.values) {
        expect(matchCheckRowTitle(testL10n, id), isNotEmpty);
      }
      expect(
        <String>{
          for (final MatchCheckStatus status in MatchCheckStatus.values)
            matchCheckStatusLabel(testL10n, status),
        },
        <String>{'OK', 'Needs attention', "Can't tell"},
      );
    });

    test('a long name is cut to 80 whole characters', () {
      const String family = '\u{1F468}\u200D\u{1F469}\u200D\u{1F467}';
      final String cut = trimMatchCheckDetail('  ${family * 200} ');
      expect(cut.characters.length, kMatchCheckDetailMaxLength);
      expect(cut, '${family * 79}\u2026');
      expect(trimMatchCheckDetail(' Yeti '), 'Yeti');
      expect(trimMatchCheckDetail('a' * 80), 'a' * 80);
    });
  });

  test('every settings button has a target and no other has one', () {
    const Set<MatchCheckAction> leaves = <MatchCheckAction>{
      MatchCheckAction.openAudioSettings,
      MatchCheckAction.openVoiceProcessing,
      MatchCheckAction.openInputMode,
      MatchCheckAction.openShortcuts,
      MatchCheckAction.openVoiceKeys,
      MatchCheckAction.openGameMode,
      MatchCheckAction.openStreamerMode,
    };
    for (final MatchCheckAction action in MatchCheckAction.values) {
      expect(
        matchCheckTargetFor(action),
        leaves.contains(action) ? isNotNull : isNull,
        reason: action.name,
      );
    }
  });

  test('inputs and rows compare by value', () {
    expect(_mic(id: 'h1'), _mic(id: 'h1'));
    expect(_mic(id: 'h1').hashCode, _mic(id: 'h1').hashCode);
    expect(_mic(id: 'h1'), isNot(_mic()));
    expect(_mic(), isNot(_mic(devices: const <MatchCheckDevice>[_default])));
    expect(_ptt(), _ptt());
    expect(_ptt(), isNot(_ptt(reach: PushToTalkReach.unknown)));
    expect(
      evaluateMatchCheck(_readyOnWindows),
      evaluateMatchCheck(_readyOnWindows),
    );
  });
}
