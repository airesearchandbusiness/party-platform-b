import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_reconnect_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/shell/providers/nagbar/push_notification_permission_status_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_activity_gate_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_media_devices_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/match_check/match_check_actions.dart';
import 'package:fluxer_app/party/match_check/match_check_inputs.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';
import 'package:fluxer_app/party/match_check/mic_test_evidence.dart';
import 'package:fluxer_app/party/match_check/mic_test_monitor.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_user_ids_provider.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';

/// The longest one microphone test may run. The microphone never stays open
/// because the player looked away.
const Duration kMicTestMaxRun = Duration(seconds: 20);

/// The longest a test may take to open the microphone. Long, because the
/// system's own permission question counts as opening.
const Duration kMicTestMaxStart = Duration(seconds: 60);

/// The shortest time between two test sounds.
const Duration kTestSoundGap = Duration(seconds: 1);

/// How soon after the test sound starts an answer counts. An earlier one is
/// the second half of a double press: the answers appear where the play
/// button was, and nobody has heard the sound yet.
const Duration kTestSoundAnswerAfter = Duration(milliseconds: 500);

/// What the open check has gathered itself, next to what it reads from the
/// app. Lives only while the check is open and is never stored.
@immutable
class MatchCheckSession {
  const MatchCheckSession({
    this.micTest = MicTestOutcome.notRun,
    this.outputAnswer = MatchCheckOutputAnswer.notTried,
    this.heardInCall = false,
    this.micPermission = MicPermissionReading.notRead,
    this.devicesRead = false,
    this.deviceOffline,
    this.notificationsNeedSystemSettings = false,
    this.busyRows = const <MatchCheckRowId>{},
    this.failedRows = const <MatchCheckRowId>{},
  });

  final MicTestOutcome micTest;
  final MatchCheckOutputAnswer outputAnswer;

  /// The call showed the player speaking since the check was opened, or
  /// since they joined with it open.
  final bool heardInCall;
  final MicPermissionReading micPermission;

  /// The device list was asked for and the answer, or the failure, is in.
  final bool devicesRead;

  /// Null when it was not read, or the reading failed.
  final bool? deviceOffline;

  /// Turning notifications on needs the system's own settings.
  final bool notificationsNeedSystemSettings;

  /// Rows whose button is working.
  final Set<MatchCheckRowId> busyRows;

  /// Rows whose last button press failed.
  final Set<MatchCheckRowId> failedRows;

  /// The first readings are in, so what the rows say now is meant to stay.
  bool get isRead =>
      devicesRead && micPermission != MicPermissionReading.notRead;

  bool get micTestActive =>
      micTest == MicTestOutcome.starting || micTest == MicTestOutcome.listening;

  MatchCheckSession copyWith({
    MicTestOutcome? micTest,
    MatchCheckOutputAnswer? outputAnswer,
    bool? heardInCall,
    MicPermissionReading? micPermission,
    bool? devicesRead,
    bool? Function()? deviceOffline,
    bool? notificationsNeedSystemSettings,
    Set<MatchCheckRowId>? busyRows,
    Set<MatchCheckRowId>? failedRows,
  }) => MatchCheckSession(
    micTest: micTest ?? this.micTest,
    outputAnswer: outputAnswer ?? this.outputAnswer,
    heardInCall: heardInCall ?? this.heardInCall,
    micPermission: micPermission ?? this.micPermission,
    devicesRead: devicesRead ?? this.devicesRead,
    deviceOffline: deviceOffline == null ? this.deviceOffline : deviceOffline(),
    notificationsNeedSystemSettings:
        notificationsNeedSystemSettings ?? this.notificationsNeedSystemSettings,
    busyRows: busyRows ?? this.busyRows,
    failedRows: failedRows ?? this.failedRows,
  );

  @override
  bool operator ==(Object other) =>
      other is MatchCheckSession &&
      other.micTest == micTest &&
      other.outputAnswer == outputAnswer &&
      other.heardInCall == heardInCall &&
      other.micPermission == micPermission &&
      other.devicesRead == devicesRead &&
      other.deviceOffline == deviceOffline &&
      other.notificationsNeedSystemSettings ==
          notificationsNeedSystemSettings &&
      setEquals(other.busyRows, busyRows) &&
      setEquals(other.failedRows, failedRows);

  @override
  int get hashCode => Object.hash(
    micTest,
    outputAnswer,
    heardInCall,
    micPermission,
    devicesRead,
    deviceOffline,
    notificationsNeedSystemSettings,
    Object.hashAllUnordered(busyRows),
    Object.hashAllUnordered(failedRows),
  );

  @override
  String toString() =>
      'MatchCheckSession(micTest: ${micTest.name}, '
      'outputAnswer: ${outputAnswer.name}, heardInCall: $heardInCall, '
      'micPermission: ${micPermission.name}, devicesRead: $devicesRead, '
      'deviceOffline: $deviceOffline, '
      'busy: $busyRows, failed: $failedRows)';
}

final NotifierProvider<MatchCheckController, MatchCheckSession>
matchCheckControllerProvider =
    NotifierProvider.autoDispose<MatchCheckController, MatchCheckSession>(
      MatchCheckController.new,
      name: 'matchCheckController',
    );

/// Runs the open check: takes the readings, follows the microphone test and
/// ends it whenever the player cannot be looking at it any more.
///
/// The check must keep a subscription that a hidden window does not pause
/// (`listenManual`), because the listeners below are what closes the
/// microphone when the window is hidden.
class MatchCheckController extends Notifier<MatchCheckSession> {
  /// Follows the test section shown in the check.
  late final MicTestMonitor monitor = MicTestMonitor(
    onStarting: _onTestStarting,
    onStarted: _onTestStarted,
    onLevel: _onTestLevel,
    onFailed: _onTestFailed,
    onStopped: _onTestStopped,
  );

  /// False from the moment this build is thrown away, so nothing late is
  /// applied to a closed check or to another account's.
  bool _live = false;

  /// The number of the latest set of readings; older ones are dropped.
  int _reading = 0;

  /// Bumped with each build, so an action started before an account change
  /// reports nowhere.
  int _epoch = 0;

  MicTestEvidence _evidence = const MicTestEvidence();
  Stopwatch? _testClock;
  Duration _testElapsed = Duration.zero;
  Timer? _verdictTimer;
  Timer? _limitTimer;
  DateTime? _lastTestSound;
  bool _readAgainOnFocus = false;
  ProviderSubscription<VoiceSpeakingUserIds>? _speaking;

  /// The full evidence of the last test, for tests.
  @visibleForTesting
  MicTestEvidence get evidence => _evidence;

  @override
  MatchCheckSession build() {
    // Another account starts a new check: its call, its devices' names and
    // its answers are its own.
    final String? userId = accountUserIdOrNull(ref, watch: true);
    _live = true;
    final bool isRestart = ++_epoch > 1;
    _reading++;
    _evidence = const MicTestEvidence();
    _testElapsed = Duration.zero;
    _readAgainOnFocus = false;
    ref
      ..onDispose(_close)
      ..listen<WindowAttention>(rawWindowAttentionProvider, _onAttention)
      ..listen<bool>(
        voiceSessionProvider.select((VoiceSessionState s) => s.isInVoice),
        (bool? previous, bool inCall) => _onInCall(userId, inCall: inCall),
      )
      ..listen<(String, int)>(
        voiceSettingsProvider.select(
          (VoiceSettingsState s) => (s.inputDeviceId, s.inputVolume),
        ),
        ((String, int)? previous, (String, int) next) => _dropTestEvidence(),
      )
      ..listen<(String, int)>(
        voiceSettingsProvider.select(
          (VoiceSettingsState s) => (s.outputDeviceId, s.outputVolume),
        ),
        ((String, int)? previous, (String, int) next) => state = state.copyWith(
          outputAnswer: MatchCheckOutputAnswer.notTried,
        ),
      )
      ..listen<double?>(
        _manualActivationProvider,
        (double? previous, double? next) => _judgeVoiceAgain(),
      );
    if (ref.read(voiceSessionProvider).isInVoice) {
      _followSpeaking(userId);
    }
    if (isRestart) {
      // The view asked for the first account's readings only. Not in build,
      // which may not change its own state.
      scheduleMicrotask(() => unawaited(open()));
    }
    return const MatchCheckSession();
  }

  void _close() {
    _live = false;
    _reading++;
    _cancelTestTimers();
    _speaking?.close();
    _speaking = null;
    _stopTest();
  }

  void _stopTest() => unawaited(
    monitor.stop().catchError((Object error, StackTrace stackTrace) {
      talker.warning(
        '[MatchCheck] Stopping the test failed',
        error,
        stackTrace,
      );
    }),
  );

  // Readings.

  /// Takes every reading that has to be asked for: the device list, the
  /// microphone permission and whether the device is online. Called when the
  /// check opens, when its window is visible again, and by [checkAgain].
  /// None of it asks the player anything or opens the microphone.
  Future<void> open() async {
    if (!_live) {
      return;
    }
    final int reading = ++_reading;
    final int epoch = _epoch;
    bool isCurrent() => _live && reading == _reading;
    state = state.copyWith(
      notificationsNeedSystemSettings: false,
      failedRows: const <MatchCheckRowId>{},
    );
    ref
      ..invalidate(pushNotificationPermissionGrantedProvider)
      ..invalidate(pushNotificationRequiresSystemSettingsProvider);
    await Future.wait(<Future<void>>[
      _readDevices(() => _live && epoch == _epoch),
      _readMicPermission(isCurrent),
      _readConnectivity(isCurrent),
    ]);
  }

  /// What the "Check again" button does: [open], and the test sound can be
  /// tried again too. Turning up a headset or the system volume changes
  /// nothing Party can see, so a "No" would otherwise stay for good.
  Future<void> checkAgain() async {
    if (_live &&
        (state.outputAnswer == MatchCheckOutputAnswer.heard ||
            state.outputAnswer == MatchCheckOutputAnswer.notHeard)) {
      state = state.copyWith(outputAnswer: MatchCheckOutputAnswer.notTried);
    }
    await open();
  }

  Future<void> _readDevices(bool Function() isCurrent) async {
    try {
      await ref.read(voiceMediaDevicesProvider.notifier).refresh();
    } on Object catch (error, stackTrace) {
      talker.warning('[MatchCheck] Device list failed', error, stackTrace);
    }
    if (isCurrent()) {
      state = state.copyWith(devicesRead: true);
    }
  }

  /// [isAfterRefusal] is for the reading a refused test asks for itself. Any
  /// other reading comes later, when the player may have allowed the
  /// microphone since.
  Future<void> _readMicPermission(
    bool Function() isCurrent, {
    bool isAfterRefusal = false,
  }) async {
    final MicTestEvidence before = _evidence;
    MicPermissionReading reading;
    try {
      reading = await ref.read(matchCheckMicPermissionReaderProvider)();
    } on Object catch (error, stackTrace) {
      talker.warning('[MatchCheck] Permission read failed', error, stackTrace);
      reading = MicPermissionReading.unknown;
    }
    if (!isCurrent()) {
      return;
    }
    state = state.copyWith(micPermission: reading);
    if (before.outcome != MicTestOutcome.permissionDenied ||
        !identical(before, _evidence)) {
      return;
    }
    if (isAfterRefusal) {
      if (reading == MicPermissionReading.granted) {
        // Allowed and still refused, so the permission is not the reason.
        _publish(before.copyWith(outcome: MicTestOutcome.failed));
      }
      return;
    }
    // Where the system gives no answer (Windows, Linux), only a new test can
    // tell whether the old refusal still holds.
    if (reading == MicPermissionReading.granted ||
        reading == MicPermissionReading.unknown) {
      _publish(const MicTestEvidence());
    }
  }

  Future<void> _readConnectivity(bool Function() isCurrent) async {
    bool? offline;
    try {
      offline = !await ref.read(gatewayConnectivityCheckProvider)();
    } on Object catch (error, stackTrace) {
      // Not knowing is not the same as being offline.
      talker.warning('[MatchCheck] Connectivity failed', error, stackTrace);
      offline = null;
    }
    if (isCurrent()) {
      state = state.copyWith(deviceOffline: () => offline);
    }
  }

  void _onAttention(WindowAttention? previous, WindowAttention next) {
    if (next == WindowAttention.hidden) {
      _stopTest();
      return;
    }
    if (previous == WindowAttention.hidden ||
        (_readAgainOnFocus && next == WindowAttention.focused)) {
      _readAgainOnFocus = false;
      unawaited(open());
    }
  }

  // In a call.

  void _onInCall(String? userId, {required bool inCall}) {
    _speaking?.close();
    _speaking = null;
    state = state.copyWith(heardInCall: false);
    if (inCall) {
      // The call owns the microphone from here on.
      _stopTest();
      _followSpeaking(userId);
    }
  }

  void _followSpeaking(String? userId) {
    // The speaking list cannot be read in a call without an account.
    if (userId == null) {
      return;
    }
    _speaking = ref.listen<VoiceSpeakingUserIds>(
      voiceSpeakingUserIdsProvider,
      (VoiceSpeakingUserIds? previous, VoiceSpeakingUserIds next) {
        if (!state.heardInCall && next.speaking.contains(userId)) {
          state = state.copyWith(heardInCall: true);
        }
      },
      onError: (Object error, StackTrace stackTrace) => talker.warning(
        '[MatchCheck] Speaking state failed',
        error,
        stackTrace,
      ),
    );
  }

  // The microphone test.

  double? get _manualActivation => ref.read(_manualActivationProvider);

  void _cancelTestTimers() {
    _verdictTimer?.cancel();
    _verdictTimer = null;
    _limitTimer?.cancel();
    _limitTimer = null;
    _testClock?.stop();
    _testClock = null;
  }

  void _publish(MicTestEvidence next) {
    _evidence = next;
    // Only a new outcome rebuilds the check, never a single sample.
    if (state.micTest != next.outcome) {
      state = state.copyWith(micTest: next.outcome);
    }
  }

  void _onTestStarting() {
    if (!_live) {
      return;
    }
    _cancelTestTimers();
    _testElapsed = Duration.zero;
    _limitTimer = Timer(kMicTestMaxStart, _stopTest);
    _publish(
      MicTestEvidence(
        outcome: MicTestOutcome.starting,
        inputDeviceId: ref.read(voiceSettingsProvider).inputDeviceId,
      ),
    );
  }

  void _onTestStarted() {
    if (!_live) {
      return;
    }
    _cancelTestTimers();
    _testClock = clock.stopwatch()..start();
    // A timer rather than the samples decides when to say something, because
    // a microphone may deliver no sample at all.
    _verdictTimer = Timer(kMicVerdictAfter, () => _settle(kMicVerdictAfter));
    _limitTimer = Timer(kMicTestMaxRun, _stopTest);
    _publish(_evidence.copyWith(outcome: MicTestOutcome.listening));
  }

  void _onTestLevel(double level) {
    final Stopwatch? testClock = _testClock;
    if (!_live || testClock == null) {
      return;
    }
    final Duration elapsed = testClock.elapsed;
    final MicTestEvidence next = stepMicEvidence(
      _evidence,
      level,
      elapsed,
      micRiseNeeded(ref.read(matchCheckPlatformProvider)),
      manualThreshold: _manualActivation,
    );
    _publish(
      elapsed >= kMicVerdictAfter
          ? settleMicEvidence(next, elapsed, _manualActivation)
          : next,
    );
  }

  void _settle(Duration elapsed) {
    if (!_live) {
      return;
    }
    _testElapsed = elapsed;
    _publish(settleMicEvidence(_evidence, elapsed, _manualActivation));
  }

  void _onTestFailed({required bool permissionDenied}) {
    if (!_live) {
      return;
    }
    _cancelTestTimers();
    _publish(
      _evidence.copyWith(
        outcome: permissionDenied
            ? MicTestOutcome.permissionDenied
            : MicTestOutcome.failed,
      ),
    );
    if (permissionDenied) {
      // The section asked the system itself, so the reading may be old now.
      final int epoch = _epoch;
      unawaited(
        _readMicPermission(
          () => _live && epoch == _epoch,
          isAfterRefusal: true,
        ),
      );
    }
  }

  void _onTestStopped() {
    if (!_live) {
      return;
    }
    final Duration elapsed = _testClock?.elapsed ?? Duration.zero;
    _cancelTestTimers();
    _settle(elapsed);
  }

  /// Another microphone or another input volume: what the old one showed
  /// says nothing now.
  void _dropTestEvidence() {
    _stopTest();
    _cancelTestTimers();
    _testElapsed = Duration.zero;
    _publish(const MicTestEvidence());
    // The next time the call shows the player speaking sets it again.
    state = state.copyWith(heardInCall: false);
  }

  /// The activation level or the input mode changed after a voice was heard:
  /// the same voice may now be enough, or no longer.
  void _judgeVoiceAgain() {
    if (_testClock == null && _evidence.hasVoice) {
      _publish(settleMicEvidence(_evidence, _testElapsed, _manualActivation));
    }
  }

  // Sound.

  /// Plays the test sound and starts waiting for the player's answer. Extra
  /// presses within [kTestSoundGap] do nothing.
  void playTestSound() {
    if (!_live) {
      return;
    }
    final DateTime now = clock.now();
    final DateTime? last = _lastTestSound;
    if (last != null && now.difference(last).abs() < kTestSoundGap) {
      return;
    }
    _lastTestSound = now;
    // The player reports no result, so nothing is concluded from this call;
    // only the answer counts.
    unawaited(
      ref
          .read(fluxerSfxProvider)
          .playOneShot(
            FluxerSfxClip.userJoin,
            bypassSuppression: true,
            ignoreRingerPolicy: true,
          )
          .catchError((Object error, StackTrace stackTrace) {
            talker.warning('[MatchCheck] Test sound failed', error, stackTrace);
          }),
    );
    state = state.copyWith(outputAnswer: MatchCheckOutputAnswer.awaiting);
  }

  /// The player's answer to "Did you hear it?". Ignored within
  /// [kTestSoundAnswerAfter] of the sound.
  void answerTestSound({required bool heard}) {
    if (!_live || state.outputAnswer != MatchCheckOutputAnswer.awaiting) {
      return;
    }
    final DateTime? played = _lastTestSound;
    if (played != null &&
        clock.now().difference(played).abs() < kTestSoundAnswerAfter) {
      return;
    }
    state = state.copyWith(
      outputAnswer: heard
          ? MatchCheckOutputAnswer.heard
          : MatchCheckOutputAnswer.notHeard,
    );
  }

  // Buttons.

  /// Does what the button of row [id] says. Ignored while that row is still
  /// busy. Never throws: a failure shows as a line under the row.
  Future<void> runAction(MatchCheckRowId id, MatchCheckAction action) async {
    if (!_live || state.busyRows.contains(id)) {
      return;
    }
    if (action == MatchCheckAction.playTestSound) {
      playTestSound();
      return;
    }
    final int epoch = _epoch;
    state = state.copyWith(
      busyRows: <MatchCheckRowId>{...state.busyRows, id},
      failedRows: _without(state.failedRows, id),
    );
    MatchCheckActionResult result;
    try {
      result = await ref.read(matchCheckActionsProvider).run(action);
    } on Object catch (error, stackTrace) {
      talker.warning('[MatchCheck] ${action.name} failed', error, stackTrace);
      result = MatchCheckActionResult.failed;
    }
    if (!_live || epoch != _epoch) {
      return;
    }
    state = state.copyWith(
      busyRows: _without(state.busyRows, id),
      failedRows: result == MatchCheckActionResult.failed
          ? <MatchCheckRowId>{...state.failedRows, id}
          : null,
    );
    switch (action) {
      case MatchCheckAction.requestMicPermission:
        if (result == MatchCheckActionResult.needsSystemSettings) {
          _reading++;
          state = state.copyWith(micPermission: MicPermissionReading.blocked);
        } else {
          await _readMicPermission(() => _live && epoch == _epoch);
        }
      case MatchCheckAction.enableNotifications:
        if (result == MatchCheckActionResult.needsSystemSettings) {
          state = state.copyWith(notificationsNeedSystemSettings: true);
        }
      case MatchCheckAction.openMicSystemSettings ||
          MatchCheckAction.openNotificationSystemSettings:
        // The player comes back with a new answer; the window may never
        // have been hidden in between.
        _readAgainOnFocus = true;
      case MatchCheckAction.openAudioSettings ||
          MatchCheckAction.openVoiceProcessing ||
          MatchCheckAction.playTestSound ||
          MatchCheckAction.openInputMode ||
          MatchCheckAction.openShortcuts ||
          MatchCheckAction.openVoiceKeys ||
          MatchCheckAction.unmute ||
          MatchCheckAction.undeafen ||
          MatchCheckAction.retryConnection ||
          MatchCheckAction.resumeGameMode ||
          MatchCheckAction.openGameMode ||
          MatchCheckAction.openStreamerMode:
        break;
    }
  }

  static Set<MatchCheckRowId> _without(
    Set<MatchCheckRowId> rows,
    MatchCheckRowId id,
  ) => rows.where((MatchCheckRowId row) => row != id).toSet();
}

/// The meter level voice activity needs, when the player set it by hand;
/// null when it does not apply (automatic, or push-to-talk).
final Provider<double?> _manualActivationProvider =
    Provider.autoDispose<double?>((Ref ref) {
      if (ref.watch(voiceTransmitModeProvider) != TransmitMode.voiceActivity) {
        return null;
      }
      return ref.watch(
        voiceSettingsProvider.select(
          (VoiceSettingsState settings) => voiceActivityGateApplies(settings)
              ? voiceActivityThresholdLevel(settings.vadThreshold)
              : null,
        ),
      );
    }, name: 'matchCheckManualActivation');
