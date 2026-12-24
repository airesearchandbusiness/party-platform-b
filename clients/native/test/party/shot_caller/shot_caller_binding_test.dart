import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_binding.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_settings.dart';
import 'package:fluxer_app/party/shot_caller/voice_duck_table.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_user_ids_provider.dart';
import 'package:fluxer_app/party/voice_state/self_audio_state.dart';

import '../../helpers/open_test_database.dart';
import '../voice_speaking/support/voice_speaking_fakes.dart'
    show testSelfAudioProvider;
import 'support/shot_caller_harness.dart';

VoiceSessionState _drop(VoiceReconnectKind kind) => VoiceSessionState(
  isConnected: kind != VoiceReconnectKind.appRecovery,
  isConnecting: kind == VoiceReconnectKind.appRecovery,
  isReconnecting: true,
  reconnectKind: kind,
  guildId: kGuild,
  channelId: kChannel,
);

void main() {
  late FluxerDatabase database;
  setUp(() => database = openTestDatabase());

  void run(
    void Function(ShotCallerHarness h) body, {
    VoiceSessionState session = kInCall,
  }) => fakeAsync((FakeAsync async) {
    final ShotCallerHarness h = ShotCallerHarness(
      async,
      database: database,
      session: session,
    );
    body(h);
    h.container.dispose();
    async.flushTimers();
  });

  test('registered as a shell binding', () {
    expect(partyShellBindings, contains(shotCallerBindingProvider));
  });

  test('without marks it does nothing and listens to nobody', () {
    run((ShotCallerHarness h) {
      h
        ..bind()
        ..speak(<String>{kLead})
        ..wait(5000);
      expect(h.applied, isEmpty);
      expect(h.speakingBuilds, 0);
      expect(h.async.pendingTimers, isEmpty);
    });
  });

  test('marking someone who is silent touches no volume', () {
    run((ShotCallerHarness h) {
      h
        ..bindMarked()
        ..speak(<String>{'a'})
        ..wait(5000);
      expect(h.applied, isEmpty);
      expect(h.async.pendingTimers, isEmpty);
    });
  });

  test('everyone else drops while the leader talks and comes back', () {
    run((ShotCallerHarness h) {
      h
        ..bindMarked()
        ..duck();
      expect(h.gain, 0.3);
      expect(h.table.gainFor(kLead), 1);
      expect(h.applied.last.gain, 0.3);
      expect(h.applied, hasLength(3));
      // Nothing runs while they keep talking.
      expect(h.async.pendingTimers, isEmpty);
      h.wait(60000);
      expect(h.applied, hasLength(3));

      h
        ..speak(const <String>{})
        ..wait(790);
      expect(h.gain, 0.3);
      h.wait(420);
      expect(h.gain, 1);
      expect(h.applied.last.gain, 1);
      final int calls = h.applied.length;
      // One more apply half a second later, then nothing.
      h.wait(500);
      expect(h.applied, hasLength(calls + 1));
      expect(h.applied.last.gain, 1);
      h.wait(60000);
      expect(h.applied, hasLength(calls + 1));
      expect(h.async.pendingTimers, isEmpty);
    });
  });

  test('works the same in a private call', () {
    run((ShotCallerHarness h) {
      h
        ..arrive(kLead, guildId: null, channelId: 'dm')
        ..bindMarked()
        ..duck();
      expect(h.gain, 0.3);
      expect(h.applied.last.gain, 0.3);
      expect(h.applied.last.exempt, const <String>{kLead});
      // Gone from the call, though still reported as talking.
      h
        ..arrive(kLead, guildId: null, channelId: null)
        ..wait(700);
      expect(h.gain, 0.3);
      h.wait(600);
      expect(h.applied.last.gain, 1);
    }, session: const VoiceSessionState(isConnected: true, channelId: 'dm'));
  });

  test('uses the chosen level and return speed', () {
    run((ShotCallerHarness h) {
      h
        ..bindMarked()
        ..set(kPartyShotCallerOthersPercent, 60)
        ..set(kPartyShotCallerReturn, ShotCallerReturn.quick)
        ..duck();
      expect(h.gain, 0.6);
      // Changed while down: ramps to the new level.
      h
        ..set(kPartyShotCallerOthersPercent, 50)
        ..wait(200);
      expect(h.applied.last.gain, 0.5);
      h
        ..speak(const <String>{})
        ..wait(290);
      expect(h.gain, 0.5);
      h.wait(420);
      expect(h.gain, 1);
    });
  });

  test('someone marked while the others are down comes back up', () {
    run((ShotCallerHarness h) {
      h
        ..bindMarked()
        ..duck();
      final int calls = h.applied.length;
      h.callers.toggle('a');
      h.settle();
      expect(h.applied, hasLength(calls + 1));
      expect(h.applied.last.exempt, <String>{kLead, 'a'});
    });
  });

  group('everyone is back at once, without a ramp, when', () {
    final Map<String, void Function(ShotCallerHarness h)> causes =
        <String, void Function(ShotCallerHarness h)>{
          'the player leaves': (ShotCallerHarness h) =>
              h.setSession(const VoiceSessionState()),
          'the player moves channel': (ShotCallerHarness h) => h.setSession(
            const VoiceSessionState(
              isConnected: true,
              guildId: kGuild,
              channelId: 'voice-2',
            ),
          ),
          for (final VoiceReconnectKind kind in <VoiceReconnectKind>[
            VoiceReconnectKind.sdkResuming,
            VoiceReconnectKind.sdkReconnecting,
            VoiceReconnectKind.appRecovery,
          ])
            'the call drops (${kind.name})': (ShotCallerHarness h) =>
                h.setSession(_drop(kind)),
          'the call fails': (ShotCallerHarness h) => h.setSession(
            const VoiceSessionState(connectFailed: true, errorMessage: 'x'),
          ),
          'the player deafens': (ShotCallerHarness h) {
            h.container.read(testSelfAudioProvider.notifier).value =
                const SelfAudioState(muted: true, deafened: true);
          },
          'the server deafens the player': (ShotCallerHarness h) {
            h.container.read(testSelfAudioProvider.notifier).value =
                const SelfAudioState(serverDeafened: true);
          },
          'the feature is switched off': (ShotCallerHarness h) =>
              h.set(kPartyShotCaller, false),
          'the marks are cleared': (ShotCallerHarness h) => h.callers.clear(),
          'the account changes': (ShotCallerHarness h) =>
              h.container.read(currentUserIdProvider.notifier).set('other'),
          'the speaker report breaks': (ShotCallerHarness h) {
            h
              ..speakingFails = true
              ..container.invalidate(voiceSpeakingUserIdsProvider);
          },
        };
    for (final MapEntry<String, void Function(ShotCallerHarness h)>(
          key: String name,
          value: void Function(ShotCallerHarness h) cause,
        )
        in causes.entries) {
      test(name, () {
        run((ShotCallerHarness h) {
          h
            ..bindMarked()
            ..duck();
          final int calls = h.applied.length;
          final int at = h.async.elapsed.inMilliseconds;
          cause(h);
          h.settle();
          expect(h.gain, 1);
          expect(h.applied, hasLength(calls + 1));
          expect(h.applied.last, (ms: at, gain: 1.0, exempt: const <String>{}));
          // The confirming apply, and nothing after it.
          h.wait(60000);
          expect(h.applied, hasLength(calls + 2));
          expect(h.applied.last.gain, 1);
        });
      });
    }

    test('and an apply that never ends does not hold it up', () {
      run((ShotCallerHarness h) {
        h
          ..bindMarked()
          ..gate = Completer<void>()
          ..duck();
        expect(h.applied, hasLength(1));
        h.callers.clear();
        h.settle();
        expect(h.applied, hasLength(2));
        expect(h.applied.last.gain, 1);
      });
    });
  });

  test('lowers them again once the call is back', () {
    run((ShotCallerHarness h) {
      h
        ..bindMarked()
        ..duck()
        ..setSession(_drop(VoiceReconnectKind.sdkReconnecting))
        ..setSession(kInCall)
        ..wait(200);
      expect(h.applied.last.gain, 0.3);
    });
  });

  group('a leader who cannot be heard ends it the normal way:', () {
    final Map<String, void Function(ShotCallerHarness h)> causes =
        <String, void Function(ShotCallerHarness h)>{
          'left while still reported as talking': (ShotCallerHarness h) =>
              h.arrive(kLead, channelId: null),
          'muted by the player': (ShotCallerHarness h) => h.settings.put(
            const VoiceSettingsState(
              participantLocalMutes: <String, bool>{kLead: true},
            ),
          ),
          'set to 0%': (ShotCallerHarness h) => h.settings.put(
            const VoiceSettingsState(
              participantVolumes: <String, int>{kLead: 0},
            ),
          ),
          'blocked': (ShotCallerHarness h) =>
              h.container.read(testBlockedProvider.notifier).value =
                  const <String>{kLead},
        };
    for (final MapEntry<String, void Function(ShotCallerHarness h)>(
          key: String name,
          value: void Function(ShotCallerHarness h) cause,
        )
        in causes.entries) {
      test(name, () {
        run((ShotCallerHarness h) {
          h
            ..bindMarked()
            ..duck();
          cause(h);
          h
            ..settle()
            ..wait(700);
          expect(h.gain, 0.3);
          h.wait(600);
          expect(h.applied.last.gain, 1);
        });
      });
    }
  });

  test('ramp applies never overlap, and the last value always lands', () {
    run((ShotCallerHarness h) {
      h
        ..bindMarked()
        ..gate = Completer<void>()
        ..duck();
      expect(h.applied, hasLength(1));
      expect(h.applied.last.gain, greaterThan(0.3));
      h.gate!.complete();
      h
        ..gate = null
        ..settle();
      expect(h.applied, hasLength(2));
      expect(h.applied.last.gain, 0.3);
      expect(h.mostRunning, 1);
    });
  });

  test('back at full volume even when a ramp apply never ends', () {
    run((ShotCallerHarness h) {
      h
        ..bindMarked()
        ..duck()
        ..gate = Completer<void>()
        ..speak(const <String>{})
        ..wait(1300);
      expect(h.gain, 1);
      expect(h.applied.last.gain, lessThan(1));
      // The confirming apply goes around it, and the next duck works.
      h.wait(500);
      expect(h.applied.last.gain, 1);
      h
        ..gate = null
        ..duck();
      expect(h.applied.last.gain, 0.3);
    });
  });

  test('clearing the marks still sends a full volume that was waiting', () {
    run((ShotCallerHarness h) {
      h
        ..bindMarked()
        ..duck()
        ..gate = Completer<void>()
        ..speak(const <String>{})
        ..wait(1300);
      expect(h.gain, 1);
      expect(h.applied.last.gain, lessThan(1));
      h.callers.clear();
      h.settle();
      expect(h.applied.last.gain, 1);
    });
  });

  test('an apply that throws ends nothing', () {
    run((ShotCallerHarness h) {
      h
        ..bindMarked()
        ..applyFails = true
        ..duck();
      expect(h.applied.last.gain, 0.3);
      h
        ..speak(const <String>{})
        ..wait(1300);
      expect(h.applied.last.gain, 1);
    });
  });

  test('a new duck cancels the confirming apply', () {
    run((ShotCallerHarness h) {
      h
        ..bindMarked()
        ..duck()
        ..speak(const <String>{})
        ..wait(1300)
        ..duck();
      expect(h.gain, 0.3);
      final int calls = h.applied.length;
      h.wait(2000);
      expect(h.applied, hasLength(calls));
    });
  });

  test('disposing the binding alone brings everyone back', () {
    run((ShotCallerHarness h) {
      h
        ..bindMarked()
        ..duck();
      final int calls = h.applied.length;
      h.container.invalidate(shotCallerBindingProvider);
      // The old runner's apply; the new one then sees the leader talking.
      h.async.flushMicrotasks();
      expect(h.applied, hasLength(calls + 1));
      expect(h.applied.last.gain, 1);
    });
  });

  test('the shell going away mid-duck brings everyone back', () {
    run((ShotCallerHarness h) {
      final ProviderSubscription<void> shell = h.bindMarked();
      h.duck();
      expect(h.gain, 0.3);
      // The container lives on while the reconnecting page shows.
      shell.close();
      h.settle();
      expect(h.gain, 1);
      expect(h.applied.last.gain, 1);

      // Back in the shell with the leader still talking: down again.
      h
        ..bind()
        ..wait(200);
      expect(h.gain, 0.3);
    });
  });

  test('disposing everything mid-duck throws nothing and leaves no timer', () {
    fakeAsync((FakeAsync async) {
      final ShotCallerHarness h = ShotCallerHarness(async, database: database)
        ..bindMarked()
        ..duck()
        ..speak(const <String>{});
      final PartyVoiceDuckTable table = h.table;
      expect(table.gain, 0.3);
      h.container.dispose();
      async.flushMicrotasks();
      expect(table.gain, 1);
      final int calls = h.applied.length;
      async.elapse(const Duration(minutes: 1));
      expect(h.applied, hasLength(calls));
      expect(async.pendingTimers, isEmpty);
    });
  });

  test('the real applier does nothing once its container is gone', () async {
    final ProviderContainer container = ProviderContainer();
    final Future<void> Function() apply = container.read(
      partyVoiceDuckApplierProvider,
    );
    container.dispose();
    await expectLater(apply(), completes);
  });
}
