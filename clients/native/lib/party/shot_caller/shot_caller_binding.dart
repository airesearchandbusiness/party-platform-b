// Makes everyone else quieter while a marked shot caller talks.
//
// The lowered volume exists only in PartyVoiceDuckTable and in the live tracks
// of this process. Saved volumes are never touched, so a crash or a kill needs
// no recovery: the next start begins with everyone at their own volume.

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_rules.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_settings.dart';
import 'package:fluxer_app/party/shot_caller/shot_callers_provider.dart';
import 'package:fluxer_app/party/shot_caller/voice_duck_envelope.dart';
import 'package:fluxer_app/party/shot_caller/voice_duck_table.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_user_ids_provider.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

/// How long after everyone is back at their own volume it is set once more,
/// so one failed platform call cannot leave someone quiet.
const Duration kShotCallerConfirmDelay = Duration(milliseconds: 500);

/// Everything the volume of the others depends on.
@immutable
class ShotCallerInputs {
  const ShotCallerInputs({
    required this.marks,
    required this.allowed,
    required this.callerSpeaking,
    required this.targetGain,
    required this.timing,
  });

  /// Nobody marked, not in the call, or something is wrong: leave volumes
  /// alone.
  static const ShotCallerInputs inactive = ShotCallerInputs(
    marks: ShotCallerMarks.none,
    allowed: false,
    callerSpeaking: false,
    targetGain: 1,
    timing: VoiceDuckTiming(hold: Duration.zero),
  );

  final ShotCallerMarks marks;

  /// See [shotCallerDuckAllowed].
  final bool allowed;

  /// Whether a marked person the player can hear is talking.
  final bool callerSpeaking;

  /// The gain for everyone else while they do.
  final double targetGain;
  final VoiceDuckTiming timing;

  bool get isActive => allowed && marks.isActive;

  @override
  bool operator ==(Object other) =>
      other is ShotCallerInputs &&
      other.marks == marks &&
      other.allowed == allowed &&
      other.callerSpeaking == callerSpeaking &&
      other.targetGain == targetGain &&
      other.timing == timing;

  @override
  int get hashCode =>
      Object.hash(marks, allowed, callerSpeaking, targetGain, timing);
}

/// [ShotCallerInputs] for the current call.
///
/// Reads the marks first and stops there when there are none, so a player who
/// never uses the feature adds no speaking, roster or settings subscriptions.
final Provider<ShotCallerInputs>
partyShotCallerInputsProvider = Provider<ShotCallerInputs>((Ref ref) {
  final ShotCallerMarks marks = ref.watch(partyShotCallersProvider);
  if (!marks.isActive) {
    return ShotCallerInputs.inactive;
  }
  // The speaking and roster providers throw without a signed-in user.
  final String? selfUserId = accountUserIdOrNull(ref, watch: true);
  if (selfUserId == null) {
    return ShotCallerInputs.inactive;
  }
  final bool allowed = shotCallerDuckAllowed(
    enabled: ref.watch(partySettingProvider(kPartyShotCaller)),
    phase: ref.watch(voiceConnectionPhaseProvider),
    selfDeafened: ref.watch(
      selfAudioStateProvider.select((SelfAudioState s) => s.speakerOff),
    ),
  );
  if (!allowed) {
    return ShotCallerInputs.inactive;
  }
  final ShotCallerCallKey call = marks.callKey!;
  final List<VoiceState> roster = call.guildId.isEmpty
      ? ref.watch(voiceStatesInPrivateChannelProvider(call.channelId))
      : ref.watch(voiceStatesInChannelProvider(call.guildId, call.channelId));
  final Set<String> callers = audibleSpeakingCallers(
    marked: marks.userIds,
    speaking: ref.watch(
      voiceSpeakingUserIdsProvider.select(
        (VoiceSpeakingUserIds s) => s.speaking,
      ),
    ),
    present: <String>{for (final VoiceState v in roster) v.userId},
    selfUserId: selfUserId,
    localMutes: ref.watch(
      voiceSettingsProvider.select(
        (VoiceSettingsState s) => s.participantLocalMutes,
      ),
    ),
    blocked: ref.watch(blockedUserIdsProvider),
    volumes: ref.watch(
      voiceSettingsProvider.select(
        (VoiceSettingsState s) => s.participantVolumes,
      ),
    ),
  );
  return ShotCallerInputs(
    marks: marks,
    allowed: true,
    callerSpeaking: callers.isNotEmpty,
    targetGain:
        ref.watch(partySettingProvider(kPartyShotCallerOthersPercent)) / 100,
    timing: VoiceDuckTiming(
      hold: ref.watch(partySettingProvider(kPartyShotCallerReturn)).hold,
    ),
  );
}, name: 'partyShotCallerInputsProvider');

/// Sets every live track to its volume, with the duck table's gains.
/// Overridden in tests.
final Provider<Future<void> Function()> partyVoiceDuckApplierProvider =
    Provider<Future<void> Function()>(
      (Ref ref) => () async {
        if (!ref.mounted) {
          return;
        }
        await ref
            .read(voiceSessionProvider.notifier)
            .applyAllParticipantVolumes();
      },
      name: 'partyVoiceDuckApplierProvider',
    );

/// Shell binding: runs the duck while the signed-in shell is on screen.
///
/// Auto-disposed: without the shell, a provider that is kept alive is not
/// disposed but no longer kept up to date, and would leave everyone else
/// quiet.
final Provider<void> shotCallerBindingProvider = Provider.autoDispose<void>((
  Ref ref,
) {
  try {
    final ShotCallerDuckRunner runner = ShotCallerDuckRunner(
      table: ref.watch(partyVoiceDuckTableProvider),
      apply: ref.watch(partyVoiceDuckApplierProvider),
      clock: ref.watch(partyShotCallerClockProvider),
    );
    ref
      ..onDispose(runner.dispose)
      ..listen<ShotCallerInputs>(
        partyShotCallerInputsProvider,
        (_, ShotCallerInputs next) => runner.update(next),
        onError: (Object error, StackTrace stackTrace) {
          talker.warning(
            '[Party] Shot caller inputs failed',
            error,
            stackTrace,
          );
          runner.update(ShotCallerInputs.inactive);
        },
        fireImmediately: true,
      );
  } on Object catch (error, stackTrace) {
    // Optional: a bug here must not break the shell.
    talker.warning('[Party] Shot caller failed', error, stackTrace);
  }
}, name: 'shotCallerBindingProvider');

/// Turns [ShotCallerInputs] into gains in the table and calls to [apply].
@visibleForTesting
class ShotCallerDuckRunner {
  ShotCallerDuckRunner({
    required this.table,
    required this.apply,
    required this.clock,
  });

  final PartyVoiceDuckTable table;
  final Future<void> Function() apply;
  final Duration Function() clock;

  ShotCallerInputs _inputs = ShotCallerInputs.inactive;
  VoiceDuckState _state = VoiceDuckState.idle;
  Timer? _wake;
  Timer? _confirm;

  /// Bumped to let go of a ramp apply that is still in flight.
  int _generation = 0;
  bool _rampApplying = false;

  /// The table changed after the ramp apply in flight read it.
  bool _dirty = false;
  bool _disposed = false;

  void update(ShotCallerInputs next) {
    if (_disposed) {
      return;
    }
    final ShotCallerInputs previous = _inputs;
    _inputs = next;
    _guarded(() {
      if (!next.isActive || next.marks.callKey != previous.marks.callKey) {
        _restoreNow();
      }
      if (next.isActive) {
        _step();
      }
    });
  }

  void _guarded(void Function() body) {
    try {
      body();
    } on Object catch (error, stackTrace) {
      talker.warning('[Party] Shot caller step failed', error, stackTrace);
      _restoreNow();
    }
  }

  void _step() {
    _wake?.cancel();
    _wake = null;
    final Duration now = clock();
    _state = stepVoiceDuck(
      _state,
      now: now,
      callerSpeaking: _inputs.callerSpeaking,
      targetGain: _inputs.targetGain,
      timing: _inputs.timing,
    );
    if (_state.phase == VoiceDuckPhase.attack) {
      _confirm?.cancel();
      _confirm = null;
    }
    final double before = table.gain;
    final Set<String> exemptBefore = table.exemptUserIds;
    table.set(gain: _state.gain, exemptUserIds: _inputs.marks.userIds);
    // Who is exempt matters only while the others are lowered.
    if (table.gain != before ||
        (table.gain != 1 && !setEquals(table.exemptUserIds, exemptBefore))) {
      _applyRamp();
    }
    if (table.gain == 1 && before != 1) {
      _armConfirm();
    }
    final Duration? wake = nextVoiceDuckWake(
      _state,
      now: now,
      timing: _inputs.timing,
    );
    if (wake != null) {
      _wake = Timer(wake, () => _guarded(_step));
    }
  }

  /// Everyone back to their own volume at once, without a ramp.
  void _restoreNow() {
    _wake?.cancel();
    _wake = null;
    _state = VoiceDuckState.idle;
    final bool lowered = table.gain != 1;
    table.reset();
    if (!lowered && !_dirty) {
      return;
    }
    _applyPastRamp();
    if (lowered) {
      _armConfirm();
    }
  }

  void _armConfirm() {
    _confirm?.cancel();
    _confirm = Timer(kShotCallerConfirmDelay, () {
      _confirm = null;
      _applyPastRamp();
    });
  }

  /// One ramp apply at a time. A change during one is applied when it ends,
  /// with the values of then, so slow platform calls cannot pile up.
  void _applyRamp() {
    if (_rampApplying) {
      _dirty = true;
      return;
    }
    unawaited(_runRampApplies());
  }

  Future<void> _runRampApplies() async {
    final int generation = _generation;
    _rampApplying = true;
    do {
      _dirty = false;
      await _applySafely();
      if (_disposed || generation != _generation) {
        return;
      }
    } while (_dirty);
    _rampApplying = false;
  }

  /// Applies without waiting for a ramp apply in flight: a platform call that
  /// never answers must not keep people quiet, or stop the next duck. Safe,
  /// because each apply reads the table and sends every volume in one turn,
  /// so the later one wins.
  void _applyPastRamp() {
    _generation++;
    _rampApplying = false;
    _dirty = false;
    unawaited(_applySafely());
  }

  Future<void> _applySafely() async {
    try {
      await apply();
    } on Object catch (error, stackTrace) {
      talker.debug('[Party] Shot caller volumes: $error', error, stackTrace);
    }
  }

  /// Runs inside `onDispose`, where Riverpod forbids every use of a `ref`,
  /// also the one inside [apply]. So the last apply waits for a microtask. By
  /// then a container that went away altogether has unmounted the applier,
  /// which returns at once.
  void dispose() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    _wake?.cancel();
    _confirm?.cancel();
    final bool lowered = table.gain != 1 || _dirty;
    table.reset();
    if (lowered) {
      scheduleMicrotask(() => unawaited(_applySafely()));
    }
  }
}
