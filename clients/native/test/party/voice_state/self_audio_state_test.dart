import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/voice_state/self_audio_state.dart';

enum _Echo { match, staleRecent, staleOld, none }

void main() {
  final DateTime now = DateTime.utc(2026, 1, 1, 12);

  group('resolveSelfAudioState', () {
    for (final bool inVoice in <bool>[true, false]) {
      for (final _Echo echo in _Echo.values) {
        for (final bool intentMute in <bool>[true, false]) {
          test('inVoice=$inVoice echo=${echo.name} intentMute=$intentMute', () {
            final bool? echoMute = switch (echo) {
              _Echo.match => intentMute,
              _Echo.staleRecent || _Echo.staleOld => !intentMute,
              _Echo.none => null,
            };
            final DateTime sentAt = switch (echo) {
              _Echo.staleRecent => now.subtract(
                const Duration(milliseconds: 2900),
              ),
              _Echo.staleOld => now.subtract(
                const Duration(milliseconds: 3100),
              ),
              _Echo.match ||
              _Echo.none => now.subtract(const Duration(seconds: 1)),
            };
            final SelfAudioState state = resolveSelfAudioState(
              inVoice: inVoice,
              intentMute: intentMute,
              intentDeaf: false,
              now: now,
              echoMute: echoMute,
              echoDeaf: echoMute == null ? null : false,
              pendingSince: sentAt,
            );
            final bool expectedMuted = !inVoice ? intentMute : intentMute;
            // A sent choice is never hidden behind an older echo: within
            // the window it is pending, after it it is not synced.
            expect(state.muted, expectedMuted);
            expect(state.pending, inVoice && echo == _Echo.staleRecent);
            expect(state.unsynced, inVoice && echo == _Echo.staleOld);
          });
        }
      }
    }

    test('a missing echo (joining or recovering) shows the muted intent', () {
      final SelfAudioState state = resolveSelfAudioState(
        inVoice: true,
        intentMute: true,
        intentDeaf: false,
        now: now,
      );
      expect(state.muted, isTrue);
    });

    test('an unsynced choice wins over an old echo', () {
      final SelfAudioState state = resolveSelfAudioState(
        inVoice: true,
        intentMute: true,
        intentDeaf: false,
        now: now,
        echoMute: false,
        echoDeaf: false,
        pendingSince: now.subtract(const Duration(minutes: 1)),
        unsynced: true,
      );
      expect(state.muted, isTrue);
      expect(state.unsynced, isTrue);
    });

    test('with nothing sent in this call, the echo is shown', () {
      final SelfAudioState state = resolveSelfAudioState(
        inVoice: true,
        intentMute: false,
        intentDeaf: false,
        now: now,
        echoMute: true,
        echoDeaf: false,
      );
      expect(state.muted, isTrue);
      expect(state.unsynced, isFalse);
    });

    test('a matching echo is never reported as not synced', () {
      final SelfAudioState state = resolveSelfAudioState(
        inVoice: true,
        intentMute: true,
        intentDeaf: false,
        now: now,
        echoMute: true,
        echoDeaf: false,
        pendingSince: now.subtract(const Duration(minutes: 1)),
        unsynced: true,
      );
      expect(state.muted, isTrue);
      expect(state.unsynced, isFalse);
    });

    test('deafened implies muted, from the intent and from the echo', () {
      expect(
        resolveSelfAudioState(
          inVoice: false,
          intentMute: false,
          intentDeaf: true,
          now: now,
        ).muted,
        isTrue,
      );
      final SelfAudioState fromEcho = resolveSelfAudioState(
        inVoice: true,
        intentMute: false,
        intentDeaf: false,
        now: now,
        echoMute: false,
        echoDeaf: true,
      );
      expect(fromEcho.deafened, isTrue);
      expect(fromEcho.muted, isTrue);
    });

    test('server mute and deafen are passed through', () {
      final SelfAudioState state = resolveSelfAudioState(
        inVoice: true,
        intentMute: false,
        intentDeaf: false,
        now: now,
        echoMute: false,
        echoDeaf: false,
        serverMute: true,
        serverDeaf: true,
      );
      expect(state.serverMuted, isTrue);
      expect(state.serverDeafened, isTrue);
      expect(state.muted, isFalse);
    });

    test('an unmute opening the microphone is pending', () {
      final SelfAudioState state = resolveSelfAudioState(
        inVoice: true,
        intentMute: false,
        intentDeaf: false,
        now: now,
        echoMute: false,
        echoDeaf: false,
        awaitingMic: true,
      );
      expect(state.pending, isTrue);
    });
  });

  group('transitions (Mumble coupling)', () {
    test('deafen from unmuted then undeafen gives unmuted', () {
      final SelfAudioTransition deafen = nextOnToggleDeafen(
        mute: false,
        deaf: false,
        mutedBeforeDeafen: true,
      );
      expect(deafen.mute, isTrue);
      expect(deafen.deaf, isTrue);
      expect(deafen.cue, SelfAudioCue.deaf);
      final SelfAudioTransition undeafen = nextOnToggleDeafen(
        mute: deafen.mute,
        deaf: deafen.deaf,
        mutedBeforeDeafen: deafen.mutedBeforeDeafen,
      );
      expect(undeafen.mute, isFalse);
      expect(undeafen.deaf, isFalse);
      expect(undeafen.cue, SelfAudioCue.undeaf);
    });

    test('deafen from muted then undeafen gives muted', () {
      final SelfAudioTransition deafen = nextOnToggleDeafen(
        mute: true,
        deaf: false,
        mutedBeforeDeafen: false,
      );
      final SelfAudioTransition undeafen = nextOnToggleDeafen(
        mute: deafen.mute,
        deaf: deafen.deaf,
        mutedBeforeDeafen: deafen.mutedBeforeDeafen,
      );
      expect(undeafen.mute, isTrue);
      expect(undeafen.deaf, isFalse);
    });

    test('unmute while deafened undeafens, unmutes and plays undeaf', () {
      final SelfAudioTransition next = nextOnToggleMute(
        mute: true,
        deaf: true,
        mutedBeforeDeafen: true,
      );
      expect(next.mute, isFalse);
      expect(next.deaf, isFalse);
      expect(next.cue, SelfAudioCue.undeaf);
    });

    test('plain mute and unmute', () {
      expect(
        nextOnToggleMute(mute: false, deaf: false, mutedBeforeDeafen: false),
        const SelfAudioTransition(
          mute: true,
          deaf: false,
          mutedBeforeDeafen: false,
          cue: SelfAudioCue.mute,
        ),
      );
      expect(
        nextOnToggleMute(mute: true, deaf: false, mutedBeforeDeafen: false),
        const SelfAudioTransition(
          mute: false,
          deaf: false,
          mutedBeforeDeafen: false,
          cue: SelfAudioCue.unmute,
        ),
      );
    });
  });
}
