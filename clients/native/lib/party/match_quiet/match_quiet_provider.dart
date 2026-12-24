import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart'
    show authStateProvider, currentUserIdProvider;
import 'package:fluxer_app/party/match_quiet/match_quiet_advance.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_game_reader.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_policy.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart'
    show currentPartySettingsPlatform;
import 'package:fluxer_app/party/settings/party_settings_entry.dart'
    show PartySettingsPlatform;

/// The clock of this feature; tests replace it.
final Provider<DateTime Function()> matchQuietClockProvider =
    Provider<DateTime Function()>(
      (Ref ref) => clock.now,
      name: 'matchQuietClock',
    );

/// Whether places can be quieted on this device.
bool get matchQuietSupported =>
    currentPartySettingsPlatform == PartySettingsPlatform.desktop;

/// What [MatchQuietNotifier.quiet] did.
enum MatchQuietResult {
  started,

  /// It was quiet already; the new choice counts from now.
  replaced,

  /// [kMatchQuietMaxTargets] places are quiet.
  full,

  /// Not on a desktop, or "until I stop playing" where no game can be seen.
  unavailable,
}

/// The places that are quiet on this device.
///
/// In memory only, on purpose: when Party quits or crashes every place alerts
/// again, so a quiet can never be forgotten. Nothing here is written to disk
/// or sent to the server; the only thing this feature stores is the
/// "Let mentions of me through" switch. A change of account, or signing out,
/// clears it.
class MatchQuietNotifier extends Notifier<MatchQuietState> {
  @override
  MatchQuietState build() {
    // The user id alone stays set after an expired session or a sign-out from
    // the app lock.
    ref
      ..watch(authStateProvider)
      ..watch(currentUserIdProvider);
    return MatchQuietState.empty;
  }

  DateTime _now() => ref.read(matchQuietClockProvider)();

  /// Quiets [target] as [choice] says, from now. A place that is quiet
  /// already keeps its held counts.
  MatchQuietResult quiet(MatchQuietTarget target, MatchQuietChoice choice) {
    if (!matchQuietSupported ||
        (choice.isUntilGameEnds && ref.read(matchQuietProbeProvider) == null)) {
      return MatchQuietResult.unavailable;
    }
    final MatchQuiet? known = state.quiets[target.key];
    if (known == null && state.quiets.length >= kMatchQuietMaxTargets) {
      return MatchQuietResult.full;
    }
    final DateTime now = _now();
    final int? seconds = choice.seconds;
    state = state.withQuiets(<String, MatchQuiet>{
      ...state.quiets,
      target.key: MatchQuiet(
        target: target,
        until: seconds == null ? const UntilGameEnds() : const UntilTime(),
        startedAt: now,
        endsAt: now.add(
          seconds == null ? kMatchQuietSafetyMax : Duration(seconds: seconds),
        ),
        held: known?.held ?? MatchQuietHeld.none,
      ),
    });
    return known == null ? MatchQuietResult.started : MatchQuietResult.replaced;
  }

  /// Lets the place with [key] alert again.
  void stop(String key) {
    if (!matchQuietSupported || !state.quiets.containsKey(key)) {
      return;
    }
    state = state.withQuiets(<String, MatchQuiet>{
      for (final MapEntry<String, MatchQuiet> entry in state.quiets.entries)
        if (entry.key != key) entry.key: entry.value,
    });
  }

  /// Lets every place alert again.
  void stopAll() {
    if (!matchQuietSupported || state.isEmpty) {
      return;
    }
    state = MatchQuietState.empty;
  }

  /// Counts one message held for the place with [key]; [path] opens it.
  void recordHeld(String key, {required bool isMention, String? path}) {
    final MatchQuiet? quiet = state.quiets[key];
    if (!matchQuietSupported || quiet == null) {
      return;
    }
    state = state.withQuiets(<String, MatchQuiet>{
      ...state.quiets,
      key: quiet.copyWith(
        held: quiet.held.plus(
          MatchQuietHeld(
            messages: 1,
            mentions: isMention ? 1 : 0,
            firstPath: path,
          ),
        ),
      ),
    });
  }

  /// Moves on to now with one [reading] of the game, and returns the quiets
  /// that ended.
  List<EndedMatchQuiet> advance(GameReading? reading) {
    if (!matchQuietSupported || state.isEmpty) {
      return const <EndedMatchQuiet>[];
    }
    final ({MatchQuietState state, List<EndedMatchQuiet> ended}) step =
        advanceMatchQuiet(state, reading, _now());
    state = step.state;
    return step.ended;
  }
}

/// What is quiet on this device.
final NotifierProvider<MatchQuietNotifier, MatchQuietState> matchQuietProvider =
    NotifierProvider<MatchQuietNotifier, MatchQuietState>(
      MatchQuietNotifier.new,
      name: 'matchQuiet',
    );

/// What the menu offers on this device.
final Provider<List<MatchQuietChoice>> matchQuietChoicesProvider =
    Provider<List<MatchQuietChoice>>(
      (Ref ref) => matchQuietChoices(
        desktop: matchQuietSupported,
        canDetectGame: ref.watch(matchQuietProbeProvider) != null,
      ),
      name: 'matchQuietChoices',
    );
