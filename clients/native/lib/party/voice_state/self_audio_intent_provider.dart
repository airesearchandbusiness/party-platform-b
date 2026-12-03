// The player's own mute and deafen choice, and the state every control shows.
//
// VoiceSession is the only writer of [selfAudioIntentProvider]. Widgets and
// other packages read [selfAudioStateProvider].

import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_sfx_playback.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/voice_state/self_audio_state.dart';
import 'package:fluxer_dart/gateway.dart';

export 'package:fluxer_app/party/voice_state/self_audio_state.dart';

/// What the player chose in this call, and how far the choice got.
@immutable
class SelfAudioIntent {
  const SelfAudioIntent({
    this.intentMute = false,
    this.intentDeaf = false,
    this.mutedBeforeDeafen = false,
    this.pendingSince,
    this.unsynced = false,
    this.micBlocked = false,
    this.awaitingMic = false,
    this.unmuteGeneration = 0,
  });

  final bool intentMute;
  final bool intentDeaf;

  /// Whether the player was muted before deafening; undeafen restores it.
  final bool mutedBeforeDeafen;

  /// When the choice was last sent to the gateway.
  final DateTime? pendingSince;

  /// The last send failed: the server still has an older state.
  final bool unsynced;

  /// The last unmute could not open the microphone.
  final bool micBlocked;

  /// An unmute is opening the microphone.
  final bool awaitingMic;

  /// Bumped by every unmute, so a late result of an older one is ignored.
  final int unmuteGeneration;

  SelfAudioIntent _copyWith({
    bool? intentMute,
    bool? intentDeaf,
    bool? mutedBeforeDeafen,
    DateTime? pendingSince,
    bool? unsynced,
    bool? micBlocked,
    bool? awaitingMic,
    int? unmuteGeneration,
  }) => SelfAudioIntent(
    intentMute: intentMute ?? this.intentMute,
    intentDeaf: intentDeaf ?? this.intentDeaf,
    mutedBeforeDeafen: mutedBeforeDeafen ?? this.mutedBeforeDeafen,
    pendingSince: pendingSince ?? this.pendingSince,
    unsynced: unsynced ?? this.unsynced,
    micBlocked: micBlocked ?? this.micBlocked,
    awaitingMic: awaitingMic ?? this.awaitingMic,
    unmuteGeneration: unmuteGeneration ?? this.unmuteGeneration,
  );

  @override
  bool operator ==(Object other) =>
      other is SelfAudioIntent &&
      other.intentMute == intentMute &&
      other.intentDeaf == intentDeaf &&
      other.mutedBeforeDeafen == mutedBeforeDeafen &&
      other.pendingSince == pendingSince &&
      other.unsynced == unsynced &&
      other.micBlocked == micBlocked &&
      other.awaitingMic == awaitingMic &&
      other.unmuteGeneration == unmuteGeneration;

  @override
  int get hashCode => Object.hash(
    intentMute,
    intentDeaf,
    mutedBeforeDeafen,
    pendingSince,
    unsynced,
    micBlocked,
    awaitingMic,
    unmuteGeneration,
  );

  @override
  String toString() =>
      'SelfAudioIntent(mute: $intentMute, deaf: $intentDeaf, '
      'mutedBeforeDeafen: $mutedBeforeDeafen, pendingSince: $pendingSince, '
      'unsynced: $unsynced, micBlocked: $micBlocked, '
      'awaitingMic: $awaitingMic, unmuteGeneration: $unmuteGeneration)';
}

final NotifierProvider<SelfAudioIntentNotifier, SelfAudioIntent>
selfAudioIntentProvider =
    NotifierProvider<SelfAudioIntentNotifier, SelfAudioIntent>(
      SelfAudioIntentNotifier.new,
    );

/// Holds [SelfAudioIntent]. Written only by VoiceSession.
class SelfAudioIntentNotifier extends Notifier<SelfAudioIntent> {
  @override
  SelfAudioIntent build() {
    final LocalVoiceStateData local = ref.read(localVoiceStateProvider);
    return SelfAudioIntent(
      intentMute: local.selfMute || local.selfDeaf,
      intentDeaf: local.selfDeaf,
      mutedBeforeDeafen: !local.shouldUnmuteOnUndeafen,
    );
  }

  /// Starts a call with the state the join will send.
  void resetForJoin({
    required bool mute,
    required bool deaf,
    required bool mutedBeforeDeafen,
  }) {
    state = SelfAudioIntent(
      intentMute: mute || deaf,
      intentDeaf: deaf,
      mutedBeforeDeafen: mutedBeforeDeafen,
      unmuteGeneration: state.unmuteGeneration,
    );
  }

  /// Records a new choice before anything is awaited. Returns the unmute
  /// generation the caller checks before playing a late cue.
  int commit(SelfAudioTransition next, {required DateTime now}) {
    final bool opensMic = !next.mute;
    final int generation = opensMic
        ? state.unmuteGeneration + 1
        : state.unmuteGeneration;
    state = state._copyWith(
      intentMute: next.mute,
      intentDeaf: next.deaf,
      mutedBeforeDeafen: next.mutedBeforeDeafen,
      pendingSince: now,
      micBlocked: opensMic ? false : null,
      awaitingMic: opensMic,
      unmuteGeneration: generation,
    );
    return generation;
  }

  /// Puts back the choice before a commit that could not go ahead.
  void revert(SelfAudioIntent previous, {required bool micBlocked}) {
    state = previous._copyWith(
      micBlocked: micBlocked,
      awaitingMic: false,
      unmuteGeneration: state.unmuteGeneration,
    );
  }

  /// A state VoiceSession now believes (an echo from the server, or values
  /// it is about to send). Adopted unless a newer choice is still in flight.
  void adoptObserved({
    required bool mute,
    required bool deaf,
    required DateTime now,
  }) {
    final SelfAudioIntent current = state;
    if (current.intentMute == mute && current.intentDeaf == deaf) {
      return;
    }
    final DateTime? since = current.pendingSince;
    final bool inFlight =
        current.unsynced ||
        current.awaitingMic ||
        (since != null && now.difference(since) < kSelfAudioPendingWindow);
    if (inFlight) {
      return;
    }
    state = current._copyWith(
      intentMute: mute || deaf,
      intentDeaf: deaf,
      mutedBeforeDeafen: deaf && !current.intentDeaf
          ? current.intentMute
          : null,
    );
  }

  /// Records whether the gateway took the last send.
  void markSent({required bool sent, required DateTime now}) {
    state = sent
        ? state._copyWith(unsynced: false, pendingSince: now)
        : state._copyWith(unsynced: true);
  }

  /// The server's echo matches the choice.
  void markSynced() {
    if (state.unsynced) {
      state = state._copyWith(unsynced: false);
    }
  }

  /// The unmute of [generation] opened the microphone.
  void finishUnmute(int generation) {
    if (state.unmuteGeneration == generation && state.awaitingMic) {
      state = state._copyWith(awaitingMic: false);
    }
  }

  /// The unmute of [generation] could not open the microphone. Mutes again
  /// and returns true, unless a newer press already decided otherwise.
  bool failUnmute(int generation) {
    final SelfAudioIntent current = state;
    if (current.unmuteGeneration != generation || current.intentMute) {
      return false;
    }
    state = current._copyWith(
      intentMute: true,
      micBlocked: true,
      awaitingMic: false,
    );
    return true;
  }
}

/// [SelfAudioState] for a call, from the choice and the server's echo.
SelfAudioState resolveSelfAudioInVoice({
  required SelfAudioIntent intent,
  required VoiceState? echo,
  required DateTime now,
}) => resolveSelfAudioState(
  inVoice: true,
  intentMute: intent.intentMute,
  intentDeaf: intent.intentDeaf,
  now: now,
  echoMute: echo?.selfMute,
  echoDeaf: echo?.selfDeaf,
  pendingSince: intent.pendingSince,
  unsynced: intent.unsynced,
  micBlocked: intent.micBlocked,
  awaitingMic: intent.awaitingMic,
  serverMute: (echo?.mute ?? false) || (echo?.suppress ?? false),
  serverDeaf: echo?.deaf ?? false,
);

/// The player's own mute and deafen state, as every control should show it.
///
/// Outside voice it is the saved choice. In voice it is the choice while the
/// server has not caught up (see [resolveSelfAudioState]), then the echo.
final Provider<SelfAudioState> selfAudioStateProvider =
    Provider<SelfAudioState>((Ref ref) {
      final (bool inVoice, String? connectionId) = ref.watch(
        voiceSessionProvider.select(
          (VoiceSessionState s) => (s.isInVoice, s.activeConnectionId),
        ),
      );
      if (!inVoice) {
        final LocalVoiceStateData local = ref.watch(localVoiceStateProvider);
        return resolveSelfAudioState(
          inVoice: false,
          intentMute: local.selfMute,
          intentDeaf: local.selfDeaf,
          now: clock.now(),
        );
      }
      final SelfAudioIntent intent = ref.watch(selfAudioIntentProvider);
      final VoiceState? echo = connectionId == null
          ? null
          : ref.watch(voiceStateForConnectionProvider(connectionId));
      final DateTime now = clock.now();
      final SelfAudioState resolved = resolveSelfAudioInVoice(
        intent: intent,
        echo: echo,
        now: now,
      );
      final DateTime? since = intent.pendingSince;
      if (resolved.pending && since != null) {
        final Duration left = kSelfAudioPendingWindow - now.difference(since);
        if (left > Duration.zero) {
          // Re-resolve when the window closes, so a lost echo stops being
          // hidden behind the choice.
          final Timer timer = Timer(left, ref.invalidateSelf);
          ref.onDispose(timer.cancel);
        }
      }
      return resolved;
    });

/// Test seam: sees each self-audio cue when it is requested, before the
/// sound path awaits anything. Null in production.
@visibleForTesting
void Function(FluxerSfxClip clip)? debugOnSelfAudioCueRequested;

/// Plays a self-audio cue without waiting for it.
void requestSelfAudioCue(Ref ref, FluxerSfxClip clip) {
  debugOnSelfAudioCueRequested?.call(clip);
  unawaited(
    playFluxerSoundEffect(
      prefs: ref.read(soundPreferencesProvider),
      sfx: ref.read(fluxerSfxProvider),
      clip: clip,
    ),
  );
}

/// The clip for [cue].
FluxerSfxClip selfAudioCueClip(SelfAudioCue cue) => switch (cue) {
  SelfAudioCue.mute => FluxerSfxClip.mute,
  SelfAudioCue.unmute => FluxerSfxClip.unmute,
  SelfAudioCue.deaf => FluxerSfxClip.deaf,
  SelfAudioCue.undeaf => FluxerSfxClip.undeaf,
};

/// [base] with a "not synced yet" line when the server may still show the
/// old state. Tooltips also feed the button's Semantics label.
String selfAudioTooltip(
  FluxerLocalizations l10n,
  String base,
  SelfAudioState state,
) => state.unsynced ? '$base\n${l10n.partyVoiceSelfStateNotSynced}' : base;
