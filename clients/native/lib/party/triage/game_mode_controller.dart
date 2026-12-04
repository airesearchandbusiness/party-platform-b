import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';

/// The one way user actions turn Game mode on or off. The indicator, the
/// keybind and the tray item call [toggleFromUser], and the settings switch
/// calls [turnOn] and [turnOffForNow], so they all behave the same.
class GameModeController {
  GameModeController(Ref ref) : _ref = ref;

  final Ref _ref;

  bool get isActive => _ref.read(gameModeStateProvider).active;

  /// Turns Game mode off when it is on (including automatic sources, which
  /// stay off until they stop and start again), and on otherwise.
  void toggleFromUser() {
    if (isActive) {
      turnOffForNow();
    } else {
      turnOn();
    }
  }

  /// Turns Game mode on. While an automatic source the player paused still
  /// applies (the game is still full screen, the player is still in that
  /// voice channel), this ends the pause and leaves the saved manual
  /// setting alone, so Game mode ends with that source as before the pause.
  /// Otherwise Game mode stays on until the player turns it off.
  void turnOn() {
    final GameModeState state = _ref.read(gameModeStateProvider);
    // The state keeps paused sources a subset of the sources that apply.
    if (state.pausedSources.isNotEmpty) {
      _ref.read(gameModeStateProvider.notifier).resumeAutomaticSources();
      return;
    }
    _ref.read(partySettingProvider(kGameModeManual).notifier).set(true);
  }

  /// Turns Game mode off now. An automatic source that keeps applying (the
  /// player stays in voice, the game stays full screen) does not turn it
  /// back on; the next time that source starts, it does.
  void turnOffForNow() {
    _ref.read(partySettingProvider(kGameModeManual).notifier).set(false);
    _ref.read(gameModeStateProvider.notifier).pauseAutomaticSources();
  }

  /// Keybind handler: toggles and reports the key as handled.
  Future<bool> toggleFromKeybind() async {
    toggleFromUser();
    return true;
  }
}

/// The Game mode controller.
final Provider<GameModeController> gameModeControllerProvider =
    Provider<GameModeController>(
      GameModeController.new,
      name: 'gameModeController',
    );
