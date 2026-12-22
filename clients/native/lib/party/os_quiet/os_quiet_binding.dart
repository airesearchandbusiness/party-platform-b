import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';

/// Turn Game mode on while a full-screen game has focus, and mute ordinary
/// message sounds during Windows quiet hours and presentation mode. On by
/// default: the Game mode indicator always shows when this turned it on and
/// turns it off in one click. Only Windows can detect either.
const PartyBoolSetting kGameModeAutoFullScreen = PartyBoolSetting(
  'party_game_mode_auto_fullscreen',
  defaultValue: true,
);

/// What the system says, with the player's setting applied: nothing while
/// the setting is off or the platform has no probe (and the sampler is then
/// not running).
final Provider<OsQuietState> partyOsQuietProvider = Provider<OsQuietState>((
  Ref ref,
) {
  if (ref.watch(osQuietProbeProvider) == null) {
    return OsQuietState.none;
  }
  if (!ref.watch(partySettingProvider(kGameModeAutoFullScreen))) {
    return OsQuietState.none;
  }
  return ref.watch(osQuietSamplerProvider);
}, name: 'partyOsQuiet');

/// For the triage context: whether Windows asks for quiet and the player
/// let Party follow it. Never builds the sampler off Windows.
bool readPartyOsQuietForTriage(Ref ref) {
  if (ref.read(osQuietProbeProvider) == null) {
    return false;
  }
  return ref.read(partyOsQuietProvider).osQuiet;
}

/// Shell binding: reports a full-screen game to Game mode as
/// [GameModeSource.fullScreen]. Game mode's own pause rule applies: when
/// the player turns Game mode off during a game, it stays off until the
/// game stops being full screen once.
///
/// It must stay subscribed. A startup binding is only read, and
/// [partyOsQuietProvider] does not follow the sampler while nothing active
/// listens to it, as when Party is minimised or in the tray.
final Provider<void> partyOsQuietBindingProvider = Provider<void>((Ref ref) {
  try {
    if (ref.read(osQuietProbeProvider) == null) {
      return;
    }
    final GameModeAutoSources sources = ref.read(
      gameModeAutoSourcesProvider.notifier,
    );
    void report({required bool active}) =>
        sources.setSource(GameModeSource.fullScreen, active: active);
    ref.listen<bool>(
      partyOsQuietProvider.select((OsQuietState s) => s.fullScreenGame),
      (bool? previous, bool next) => report(active: next),
    );
  } on Object catch (error, stackTrace) {
    talker.error('[OsQuiet] binding failed to start', error, stackTrace);
  }
}, name: 'partyOsQuietBinding');
