import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/match_check/match_check_actions.dart';
import 'package:fluxer_app/party/match_check/match_check_controller.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';
import 'package:fluxer_app/party/match_check/mic_test_evidence.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_user_ids_provider.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';

import 'support/match_check_fakes.dart';

/// An open check over [fakes], inside fake time.
class _Check {
  _Check(this.async, this.fakes) {
    container = fakes.container();
    subscription = container.listen<MatchCheckSession>(
      matchCheckControllerProvider,
      (MatchCheckSession? _, MatchCheckSession _) {},
    );
    test = FakeMicTest(controller.monitor);
    settle();
  }

  final FakeAsync async;
  final MatchCheckFakes fakes;
  late final ProviderContainer container;
  late final ProviderSubscription<MatchCheckSession> subscription;
  late final FakeMicTest test;

  MatchCheckController get controller =>
      container.read(matchCheckControllerProvider.notifier);
  MatchCheckSession get state => container.read(matchCheckControllerProvider);

  void settle([Duration by = Duration.zero]) {
    async
      ..elapse(by)
      ..flushMicrotasks()
      ..elapse(Duration.zero);
  }

  void startAndOpen() {
    test
      ..start()
      ..open();
  }

  /// One sample every 100 ms.
  void levels(List<double> values) {
    for (final double value in values) {
      settle(const Duration(milliseconds: 100));
      test.level(value);
    }
  }

  void attention(WindowAttention next) {
    container.read(fakes.attention.notifier).value = next;
    settle();
  }

  void voice(VoiceSessionState next) {
    fakes.voice.current = next;
    settle();
  }
}

void _test(
  String name,
  void Function(_Check check) body, {
  MatchCheckFakes Function()? fakes,
}) => test(name, () {
  FakeAsync().run((FakeAsync async) {
    final _Check check = _Check(async, (fakes ?? MatchCheckFakes.new)());
    body(check);
    check.container.dispose();
    check.settle();
    expect(async.nonPeriodicTimerCount, 0, reason: 'a timer was left over');
  });
});

const List<double> _voice = <double>[
  0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.5, 0.5, 0.5, //
];

void main() {
  group('the test follows the section', () {
    _test('starting, listening, heard, and heard after the stop', (
      _Check check,
    ) {
      expect(check.state.micTest, MicTestOutcome.notRun);
      check.test.start();
      expect(check.state.micTest, MicTestOutcome.starting);
      check.test.open();
      expect(check.state.micTest, MicTestOutcome.listening);
      check.levels(_voice);
      expect(check.state.micTest, MicTestOutcome.heard);
      unawaited(check.test.stop());
      check.settle();
      expect(check.state.micTest, MicTestOutcome.heard);
    });

    _test('a verdict comes after four seconds without a single sample', (
      _Check check,
    ) {
      check
        ..startAndOpen()
        ..settle(kMicVerdictAfter);
      expect(check.state.micTest, MicTestOutcome.noSamples);
      expect(check.test.active, isTrue);
    });

    _test('silence is told while running and speech still turns it', (
      _Check check,
    ) {
      check
        ..startAndOpen()
        ..levels(List<double>.filled(45, 0));
      expect(check.state.micTest, MicTestOutcome.silent);
      check.levels(<double>[0.4, 0.4, 0.4]);
      expect(check.state.micTest, MicTestOutcome.heard);
    });

    _test('a stop before the verdict with nothing heard says nothing', (
      _Check check,
    ) {
      check
        ..startAndOpen()
        ..levels(List<double>.filled(10, 0));
      unawaited(check.test.stop());
      check.settle();
      expect(check.state.micTest, MicTestOutcome.notRun);
    });

    _test('single samples rebuild nothing', (_Check check) {
      int changes = 0;
      check.container.listen<MatchCheckSession>(
        matchCheckControllerProvider,
        (MatchCheckSession? _, MatchCheckSession _) => changes++,
      );
      check
        ..startAndOpen()
        ..settle();
      changes = 0;
      check.levels(List<double>.filled(20, 0.3));
      expect(changes, 0);
      expect(check.controller.evidence.sampleCount, greaterThan(10));
    });

    _test('a refusal reads the permission again', (_Check check) {
      check.fakes.readPermission = () async => MicPermissionReading.blocked;
      check.test
        ..start()
        ..fail(permissionDenied: true);
      expect(check.state.micTest, MicTestOutcome.permissionDenied);
      check.settle();
      expect(check.state.micPermission, MicPermissionReading.blocked);
    });

    _test('a refusal that the permission contradicts is a plain failure', (
      _Check check,
    ) {
      check.fakes.readPermission = () async => MicPermissionReading.granted;
      check.test
        ..start()
        ..fail(permissionDenied: true);
      check.settle();
      expect(check.state.micTest, MicTestOutcome.failed);
    });

    _test('allowing the microphone after a refusal clears it', (_Check check) {
      check.fakes.readPermission = () async => MicPermissionReading.denied;
      check.test
        ..start()
        ..fail(permissionDenied: true);
      check.settle();
      expect(check.state.micTest, MicTestOutcome.permissionDenied);

      check.fakes.readPermission = () async => MicPermissionReading.granted;
      unawaited(
        check.controller.runAction(
          MatchCheckRowId.microphone,
          MatchCheckAction.requestMicPermission,
        ),
      );
      check.settle();
      expect(check.state.micPermission, MicPermissionReading.granted);
      expect(check.state.micTest, MicTestOutcome.notRun);
    });

    for (final (String name, MicPermissionReading reading, bool cleared)
        in <(String, MicPermissionReading, bool)>[
          (
            'goes once the system allows it',
            MicPermissionReading.granted,
            true,
          ),
          (
            'goes where the system gives no answer',
            MicPermissionReading.unknown,
            true,
          ),
          (
            'stays while the system still refuses',
            MicPermissionReading.blocked,
            false,
          ),
        ]) {
      _test('checking again after a refusal: it $name', (_Check check) {
        check.fakes.readPermission = () async => MicPermissionReading.unknown;
        check.test
          ..start()
          ..fail(permissionDenied: true);
        check.settle();
        expect(
          check.state.micTest,
          MicTestOutcome.permissionDenied,
          reason: 'the reading after the refusal is not a new answer',
        );
        check.fakes.readPermission = () async => reading;
        unawaited(check.controller.checkAgain());
        check.settle();
        expect(
          check.state.micTest,
          cleared ? MicTestOutcome.notRun : MicTestOutcome.permissionDenied,
        );
      });
    }

    _test('a reading asked for before a refusal does not clear it', (
      _Check check,
    ) {
      final Completer<MicPermissionReading> old =
          Completer<MicPermissionReading>();
      check.fakes.readPermission = () => old.future;
      unawaited(check.controller.open());
      check.fakes.readPermission = () async => MicPermissionReading.unknown;
      check.test
        ..start()
        ..fail(permissionDenied: true);
      old.complete(MicPermissionReading.unknown);
      check.settle();
      expect(check.state.micTest, MicTestOutcome.permissionDenied);
    });

    _test('a failure is told as one', (_Check check) {
      check.test
        ..start()
        ..fail(permissionDenied: false);
      expect(check.state.micTest, MicTestOutcome.failed);
    });
  });

  group('the microphone is closed', () {
    _test('when the window is hidden', (_Check check) {
      check
        ..startAndOpen()
        ..attention(WindowAttention.hidden);
      expect(check.test.active, isFalse);
    });

    _test('not when another window merely has the keyboard', (_Check check) {
      check
        ..startAndOpen()
        ..attention(WindowAttention.visibleUnfocused);
      expect(check.test.active, isTrue);
    });

    _test('when a call starts to connect', (_Check check) {
      check
        ..startAndOpen()
        ..voice(kJoiningVoice);
      expect(check.test.active, isFalse);
    });

    _test('when the account changes, with everything found so far', (
      _Check check,
    ) {
      check
        ..startAndOpen()
        ..levels(_voice)
        ..controller.playTestSound();
      check.fakes.userId.current = 'user-2';
      check.settle();
      expect(check.test.active, isFalse);
      // Nothing of the first account is left, and the readings are taken
      // again without anyone asking.
      expect(
        check.state,
        const MatchCheckSession(
          micPermission: MicPermissionReading.unknown,
          devicesRead: true,
          deviceOffline: false,
        ),
      );
    });

    _test('after twenty seconds', (_Check check) {
      check
        ..startAndOpen()
        ..settle(kMicTestMaxRun - const Duration(milliseconds: 1));
      expect(check.test.active, isTrue);
      check.settle(const Duration(milliseconds: 1));
      expect(check.test.active, isFalse);
    });

    _test('when it takes a minute to open', (_Check check) {
      check.test.start();
      check.settle(kMicTestMaxRun);
      expect(check.test.active, isTrue, reason: 'may be a system question');
      check.settle(kMicTestMaxStart);
      expect(check.test.active, isFalse);
      expect(check.state.micTest, MicTestOutcome.notRun);
    });

    _test('while it is still starting', (_Check check) {
      check.test.start();
      check.attention(WindowAttention.hidden);
      expect(check.test.active, isFalse);
      expect(check.state.micTest, MicTestOutcome.notRun);
    });

    _test('when the check closes', (_Check check) {
      check.startAndOpen();
      check.subscription.close();
      check.settle();
      expect(check.test.active, isFalse);
    });
  });

  group('readings', () {
    _test('opening reads the devices, the permission and the network', (
      _Check check,
    ) {
      check.fakes
        ..readPermission = (() async => MicPermissionReading.granted)
        ..readOnline = () async => false;
      unawaited(check.controller.open());
      check.settle();
      expect(check.fakes.devices.refreshes, 1);
      expect(check.state.micPermission, MicPermissionReading.granted);
      expect(check.state.deviceOffline, isTrue);
    });

    _test('nothing counts as read before its answer is in', (_Check check) {
      expect(check.state.isRead, isFalse);
      final Completer<MicPermissionReading> permission =
          Completer<MicPermissionReading>();
      check.fakes.readPermission = () => permission.future;
      unawaited(check.controller.open());
      check.settle();
      expect(check.state.devicesRead, isTrue);
      expect(check.state.micPermission, MicPermissionReading.notRead);
      expect(check.state.isRead, isFalse);
      permission.complete(MicPermissionReading.granted);
      check.settle();
      expect(check.state.isRead, isTrue);
      // Reading again keeps the last answers until the new ones are in.
      check.fakes.readPermission = () =>
          Completer<MicPermissionReading>().future;
      unawaited(check.controller.open());
      check.settle();
      expect(check.state.isRead, isTrue);
      expect(check.state.micPermission, MicPermissionReading.granted);
    });

    _test('a network check that fails is not "offline"', (_Check check) {
      check.fakes.readOnline = () async => throw StateError('no plugin');
      unawaited(check.controller.open());
      check.settle();
      expect(check.state.deviceOffline, isNull);
    });

    _test('a permission check that fails is unknown', (_Check check) {
      check.fakes.readPermission = () async => throw StateError('no plugin');
      unawaited(check.controller.open());
      check.settle();
      expect(check.state.micPermission, MicPermissionReading.unknown);
    });

    _test('a late answer to an older question is dropped', (_Check check) {
      final Completer<MicPermissionReading> first =
          Completer<MicPermissionReading>();
      check.fakes.readPermission = () => first.future;
      unawaited(check.controller.open());
      check.settle();
      check.fakes.readPermission = () async => MicPermissionReading.granted;
      unawaited(check.controller.open());
      check.settle();
      first.complete(MicPermissionReading.denied);
      check.settle();
      expect(check.state.micPermission, MicPermissionReading.granted);
    });

    _test('an answer after closing is dropped', (_Check check) {
      final Completer<MicPermissionReading> late =
          Completer<MicPermissionReading>();
      check.fakes.readPermission = () => late.future;
      unawaited(check.controller.open());
      check
        ..settle()
        ..subscription.close()
        ..settle();
      late.complete(MicPermissionReading.granted);
      check.settle();
    });

    _test('coming back to the window reads again', (_Check check) {
      check.attention(WindowAttention.hidden);
      expect(check.fakes.permissionReads, 0);
      check.attention(WindowAttention.visibleUnfocused);
      expect(check.fakes.permissionReads, 1);
      check.attention(WindowAttention.focused);
      expect(check.fakes.permissionReads, 1);
    });

    _test('coming back from the system settings reads again', (_Check check) {
      unawaited(
        check.controller.runAction(
          MatchCheckRowId.microphone,
          MatchCheckAction.openMicSystemSettings,
        ),
      );
      check
        ..settle()
        ..attention(WindowAttention.visibleUnfocused);
      expect(check.fakes.permissionReads, 0);
      check.attention(WindowAttention.focused);
      expect(check.fakes.permissionReads, 1);
    });
  });

  group('what was found is dropped', () {
    for (final (String name, VoiceSettingsState next)
        in <(String, VoiceSettingsState)>[
          ('another microphone', const VoiceSettingsState(inputDeviceId: 'x')),
          ('another input volume', const VoiceSettingsState(inputVolume: 40)),
        ]) {
      _test(name, (_Check check) {
        check
          ..startAndOpen()
          ..levels(_voice);
        check.fakes.settings.current = next;
        check.settle();
        expect(check.state.micTest, MicTestOutcome.notRun);
        expect(check.test.active, isFalse);
      });
    }

    for (final (String name, VoiceSettingsState next)
        in <(String, VoiceSettingsState)>[
          ('another output', const VoiceSettingsState(outputDeviceId: 'x')),
          ('another output volume', const VoiceSettingsState(outputVolume: 9)),
        ]) {
      _test(name, (_Check check) {
        check.controller.playTestSound();
        check
          ..settle(kTestSoundAnswerAfter)
          ..controller.answerTestSound(heard: true);
        expect(check.state.outputAnswer, MatchCheckOutputAnswer.heard);
        check.fakes.settings.current = next;
        check.settle();
        expect(check.state.outputAnswer, MatchCheckOutputAnswer.notTried);
      });
    }
  });

  group('a manual activation level', () {
    const VoiceSettingsState manual = VoiceSettingsState(
      voiceProcessingMode: VoiceProcessingMode.custom,
      vadAutoSensitivity: false,
      vadThreshold: 70,
    );

    _test('is applied, and applied again when the player changes it', (
      _Check check,
    ) {
      check
        ..startAndOpen()
        ..levels(_voice);
      expect(check.state.micTest, MicTestOutcome.listening);
      unawaited(check.test.stop());
      check.settle();
      expect(check.state.micTest, MicTestOutcome.belowActivation);

      check.fakes.settings.current = manual.copyWith(vadThreshold: 40);
      check.settle();
      expect(check.state.micTest, MicTestOutcome.heard);
      check.fakes.settings.current = manual;
      check.settle();
      expect(check.state.micTest, MicTestOutcome.belowActivation);
    }, fakes: () => MatchCheckFakes(settings: manual));

    _test('means nothing with push-to-talk', (_Check check) {
      check.container.read(check.fakes.transmitMode.notifier).value =
          TransmitMode.pushToTalk;
      check
        ..settle()
        ..startAndOpen()
        ..levels(_voice);
      expect(check.state.micTest, MicTestOutcome.heard);
    }, fakes: () => MatchCheckFakes(settings: manual));
  });

  group('in a call', () {
    _test('hearing the player speak is kept until the call ends', (
      _Check check,
    ) {
      void speaking(Set<String> ids) {
        check.container.read(check.fakes.speaking.notifier).value =
            VoiceSpeakingUserIds(channelId: 'voice-1', speaking: ids);
        check.settle();
      }

      check.voice(kJoiningVoice);
      speaking(<String>{'someone-else'});
      expect(check.state.heardInCall, isFalse);
      speaking(<String>{'user-1'});
      expect(check.state.heardInCall, isTrue);
      speaking(<String>{});
      expect(check.state.heardInCall, isTrue);
      check.voice(const VoiceSessionState());
      expect(check.state.heardInCall, isFalse);
    });

    for (final (String name, VoiceSettingsState next)
        in <(String, VoiceSettingsState)>[
          ('another microphone', const VoiceSettingsState(inputDeviceId: 'x')),
          ('another input volume', const VoiceSettingsState(inputVolume: 40)),
        ]) {
      _test('$name has to be heard again', (_Check check) {
        void speaking(Set<String> ids) {
          check.container.read(check.fakes.speaking.notifier).value =
              VoiceSpeakingUserIds(channelId: 'voice-1', speaking: ids);
          check.settle();
        }

        check.voice(kJoiningVoice);
        speaking(<String>{'user-1'});
        speaking(<String>{});
        expect(check.state.heardInCall, isTrue);
        check.fakes.settings.current = next;
        check.settle();
        expect(check.state.heardInCall, isFalse);
        speaking(<String>{'user-1'});
        expect(check.state.heardInCall, isTrue);
      });
    }

    _test('a check opened in a call listens from the start', (_Check check) {
      check.container
          .read(check.fakes.speaking.notifier)
          .value = const VoiceSpeakingUserIds(
        channelId: 'voice-1',
        speaking: <String>{'user-1'},
      );
      check.settle();
      expect(check.state.heardInCall, isTrue);
    }, fakes: () => MatchCheckFakes(session: kJoiningVoice));
  });

  group('the test sound', () {
    _test('plays, waits for the answer and takes it', (_Check check) {
      check.controller.playTestSound();
      expect(check.fakes.sfx.oneShots, <FluxerSfxClip>[FluxerSfxClip.userJoin]);
      expect(check.state.outputAnswer, MatchCheckOutputAnswer.awaiting);
      check
        ..settle(kTestSoundAnswerAfter)
        ..controller.answerTestSound(heard: false);
      expect(check.state.outputAnswer, MatchCheckOutputAnswer.notHeard);
    });

    _test('an answer right after it is a double press, not an answer', (
      _Check check,
    ) {
      check.controller.playTestSound();
      check
        ..settle(kTestSoundAnswerAfter - const Duration(milliseconds: 1))
        ..controller.answerTestSound(heard: true);
      expect(check.state.outputAnswer, MatchCheckOutputAnswer.awaiting);
      check
        ..settle(const Duration(milliseconds: 1))
        ..controller.answerTestSound(heard: true);
      expect(check.state.outputAnswer, MatchCheckOutputAnswer.heard);
    });

    for (final bool heard in <bool>[true, false]) {
      _test('an answer of $heard is taken back by checking again only', (
        _Check check,
      ) {
        check.controller.playTestSound();
        check
          ..settle(kTestSoundAnswerAfter)
          ..controller.answerTestSound(heard: heard);
        final MatchCheckOutputAnswer answer = check.state.outputAnswer;
        check
          ..attention(WindowAttention.hidden)
          ..attention(WindowAttention.focused);
        expect(check.state.outputAnswer, answer);
        unawaited(check.controller.checkAgain());
        check.settle();
        expect(check.state.outputAnswer, MatchCheckOutputAnswer.notTried);
      });
    }

    _test('checking again keeps an open question', (_Check check) {
      check.controller.playTestSound();
      unawaited(check.controller.checkAgain());
      check.settle();
      expect(check.state.outputAnswer, MatchCheckOutputAnswer.awaiting);
    });

    _test('plays at most once a second', (_Check check) {
      check.controller
        ..playTestSound()
        ..playTestSound();
      expect(check.fakes.sfx.oneShots, hasLength(1));
      check.settle(kTestSoundGap);
      check.controller.playTestSound();
      expect(check.fakes.sfx.oneShots, hasLength(2));
    });

    _test('an answer without a question is ignored', (_Check check) {
      check.controller.answerTestSound(heard: true);
      expect(check.state.outputAnswer, MatchCheckOutputAnswer.notTried);
    });

    _test('a microphone test never answers it', (_Check check) {
      check
        ..startAndOpen()
        ..levels(_voice);
      expect(check.state.outputAnswer, MatchCheckOutputAnswer.notTried);
    });
  });

  group('buttons', () {
    const MatchCheckRowId row = MatchCheckRowId.connection;
    const MatchCheckAction retry = MatchCheckAction.retryConnection;

    _test('a second press while busy does nothing', (_Check check) {
      final Completer<MatchCheckActionResult> work =
          Completer<MatchCheckActionResult>();
      check.fakes.actions.answer = (_) => work.future;
      unawaited(check.controller.runAction(row, retry));
      unawaited(check.controller.runAction(row, retry));
      expect(check.state.busyRows, <MatchCheckRowId>{row});
      expect(check.fakes.actions.runs, <MatchCheckAction>[retry]);
      work.complete(MatchCheckActionResult.done);
      check.settle();
      expect(check.state.busyRows, isEmpty);
      expect(check.state.failedRows, isEmpty);
    });

    _test('a failure marks the row until the next press', (_Check check) {
      check.fakes.actions.answer = (_) async => throw StateError('broken');
      unawaited(check.controller.runAction(row, retry));
      check.settle();
      expect(check.state.failedRows, <MatchCheckRowId>{row});
      check.fakes.actions.answer = (_) async => MatchCheckActionResult.done;
      unawaited(check.controller.runAction(row, retry));
      expect(check.state.failedRows, isEmpty);
      check.settle();
    });

    _test('a refusal for good turns the button into system settings', (
      _Check check,
    ) {
      check.fakes.actions.answer = (_) async =>
          MatchCheckActionResult.needsSystemSettings;
      unawaited(
        check.controller.runAction(
          MatchCheckRowId.microphone,
          MatchCheckAction.requestMicPermission,
        ),
      );
      unawaited(
        check.controller.runAction(
          MatchCheckRowId.notifications,
          MatchCheckAction.enableNotifications,
        ),
      );
      check.settle();
      expect(check.state.micPermission, MicPermissionReading.blocked);
      expect(check.state.notificationsNeedSystemSettings, isTrue);
      expect(check.state.failedRows, isEmpty);
    });

    _test('a result after closing or for another account is dropped', (
      _Check check,
    ) {
      final Completer<MatchCheckActionResult> work =
          Completer<MatchCheckActionResult>();
      check.fakes.actions.answer = (_) => work.future;
      unawaited(check.controller.runAction(row, retry));
      check.fakes.userId.current = 'user-2';
      check.settle();
      work.complete(MatchCheckActionResult.failed);
      check.settle();
      expect(check.state.busyRows, isEmpty);
      expect(check.state.failedRows, isEmpty);
    });
  });
}
