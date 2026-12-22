import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_rules.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_settings.dart';
import 'package:fluxer_app/party/shot_caller/shot_callers_provider.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';

import '../../helpers/open_test_database.dart';
import 'support/shot_caller_harness.dart';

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
    )..container.listen(partyShotCallersProvider, (_, _) {});
    body(h);
    h.container.dispose();
    async.flushTimers();
  });

  test('marks and unmarks, up to the limit, never the player', () {
    run((ShotCallerHarness h) {
      h.callers.toggle(kMe);
      expect(h.marks, ShotCallerMarks.none);
      for (int i = 0; i <= kMaxShotCallers; i++) {
        h.callers.toggle('u$i');
      }
      expect(h.marks.userIds, <String>{
        for (int i = 0; i < kMaxShotCallers; i++) 'u$i',
      });
      expect(
        h.marks.callKey,
        const ShotCallerCallKey(guildId: kGuild, channelId: kChannel),
      );
      h.callers.toggle('u0');
      expect(h.marks.userIds, hasLength(kMaxShotCallers - 1));
      h.callers.clear();
      expect(h.marks, ShotCallerMarks.none);
      // Unmarking the last person leaves nothing behind.
      h.callers
        ..toggle(kLead)
        ..toggle(kLead);
      expect(h.marks, ShotCallerMarks.none);
    });
  });

  test('ignored outside voice and with the feature off', () {
    run((ShotCallerHarness h) {
      h.callers.toggle(kLead);
      expect(h.marks, ShotCallerMarks.none);
      h
        ..setSession(kInCall)
        ..set(kPartyShotCaller, false)
        ..callers.toggle(kLead);
      expect(h.marks, ShotCallerMarks.none);
    }, session: const VoiceSessionState());
  });

  test('switching the feature off clears the marks', () {
    run((ShotCallerHarness h) {
      h.callers.toggle(kLead);
      h
        ..set(kPartyShotCaller, false)
        ..set(kPartyShotCaller, true);
      expect(h.marks, ShotCallerMarks.none);
    });
  });

  test('another account starts empty', () {
    run((ShotCallerHarness h) {
      h.callers.toggle(kLead);
      h.container.read(currentUserIdProvider.notifier).set('other');
      h.settle();
      expect(h.marks, ShotCallerMarks.none);
    });
  });

  test('kept through a reconnect of the same call', () {
    run((ShotCallerHarness h) {
      h.callers.toggle(kLead);
      h
        ..setSession(
          const VoiceSessionState(
            isConnecting: true,
            isReconnecting: true,
            reconnectKind: VoiceReconnectKind.appRecovery,
            guildId: kGuild,
            channelId: kChannel,
          ),
        )
        ..setSession(kInCall);
      expect(h.marks.userIds, <String>{kLead});
      expect(h.marks.leftAt, isNull);
    });
  });

  test('kept for ten minutes after leaving, in the same call only', () {
    for (final (Duration away, VoiceSessionState back, bool kept)
        in <(Duration, VoiceSessionState, bool)>[
          (const Duration(minutes: 9, seconds: 59), kInCall, true),
          (const Duration(minutes: 10, seconds: 1), kInCall, false),
          (
            const Duration(seconds: 1),
            const VoiceSessionState(
              isConnected: true,
              guildId: kGuild,
              channelId: 'voice-2',
            ),
            false,
          ),
        ]) {
      run((ShotCallerHarness h) {
        h.callers.toggle(kLead);
        h.setSession(const VoiceSessionState());
        expect(h.marks.isActive, isFalse);
        h.async.elapse(away);
        h.setSession(back);
        expect(h.marks.isActive, kept, reason: '${back.channelId} after $away');
      });
    }
  });

  test('moving to another channel clears the marks', () {
    run((ShotCallerHarness h) {
      h.callers.toggle(kLead);
      h
        ..setSession(
          const VoiceSessionState(
            isConnected: true,
            guildId: kGuild,
            channelId: 'voice-2',
          ),
        )
        ..setSession(kInCall);
      expect(h.marks, ShotCallerMarks.none);
    });
  });
}
