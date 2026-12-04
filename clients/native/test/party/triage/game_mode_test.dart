import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/game_mode_controller.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
import 'package:fluxer_app/party/triage/triage_stats.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/triage_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  GameModeState state(ProviderContainer c) => c.read(gameModeStateProvider);

  test('the settings keep their storage names and defaults', () async {
    final ProviderContainer c = await startTriageContainer();
    expect(kGameModeManual.name, 'party_game_mode_on');
    expect(kGameModeLetThrough.name, 'party_game_mode_let_through');
    expect(kGameModeAutoInVoice.name, 'party_game_mode_auto_in_voice');
    expect(kStreamerBreakthrough.name, 'party_streamer_dm_mention_alerts');
    expect(kGameModeManual.defaultValue, isFalse);
    expect(
      kGameModeLetThrough.defaultValue,
      GameModeLetThrough.callsDmsMentions,
    );
    expect(kGameModeAutoInVoice.defaultValue, isFalse);
    expect(kStreamerBreakthrough.defaultValue, isTrue);
    expect(state(c).active, isFalse);
  });

  test('the manual switch turns it on', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    expect(state(c).active, isTrue);
    expect(state(c).sources, <GameModeSource>{GameModeSource.manual});
  });

  test(
    'voice turns it on only with the switch on and while connected',
    () async {
      final ProviderContainer c = await startTriageContainer();
      fakeVoice(c).connect('v1');
      expect(state(c).active, isFalse, reason: 'switch off');

      setPartySetting(c, kGameModeAutoInVoice, true);
      expect(state(c).active, isTrue);
      expect(state(c).sources, <GameModeSource>{GameModeSource.inVoice});

      fakeVoice(c).disconnect();
      expect(state(c).active, isFalse);
    },
  );

  test('on a phone it stays off, whatever was saved: push notifications '
      'never see Game mode there', () async {
    debugPartySettingsPlatformOverride = PartySettingsPlatform.mobile;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeManual, true);
    setPartySetting(c, kGameModeAutoInVoice, true);
    fakeVoice(c).connect('v1');
    c
        .read(gameModeAutoSourcesProvider.notifier)
        .setSource(GameModeSource.fullScreen, active: true);
    expect(state(c).active, isFalse);
    expect(state(c).sources, isEmpty);

    c.read(gameModeControllerProvider).toggleFromUser();
    expect(state(c).active, isFalse);
  });

  test('a reported full-screen game turns it on', () async {
    final ProviderContainer c = await startTriageContainer();
    c
        .read(gameModeAutoSourcesProvider.notifier)
        .setSource(GameModeSource.fullScreen, active: true);
    expect(state(c).active, isTrue);
    expect(state(c).sources, <GameModeSource>{GameModeSource.fullScreen});
    c
        .read(gameModeAutoSourcesProvider.notifier)
        .setSource(GameModeSource.fullScreen, active: false);
    expect(state(c).active, isFalse);
  });

  test('turning it off in voice pauses voice until the next join', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeAutoInVoice, true);
    fakeVoice(c).connect('v1');
    expect(state(c).active, isTrue);

    c.read(gameModeControllerProvider).toggleFromUser();
    expect(state(c).active, isFalse);
    expect(state(c).pausedSources, <GameModeSource>{GameModeSource.inVoice});

    // Leaving voice clears the pause.
    fakeVoice(c).disconnect();
    expect(state(c).active, isFalse);
    expect(state(c).pausedSources, isEmpty);

    // Joining again turns it back on.
    fakeVoice(c).connect('v2');
    expect(state(c).active, isTrue);
  });

  test('toggling from the user turns manual on and off', () async {
    final ProviderContainer c = await startTriageContainer();
    final GameModeController controller = c.read(gameModeControllerProvider)
      ..toggleFromUser();
    expect(state(c).active, isTrue);
    expect(
      c.read(gameModeStateProvider).sources,
      contains(GameModeSource.manual),
    );
    controller.toggleFromUser();
    expect(state(c).active, isFalse);
    expect(state(c).pausedSources, isEmpty);
  });

  test('turning off while manual and in voice clears both', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeAutoInVoice, true);
    fakeVoice(c).connect('v1');
    final GameModeController controller = c.read(gameModeControllerProvider)
      ..turnOn();
    expect(state(c).sources, <GameModeSource>{
      GameModeSource.manual,
      GameModeSource.inVoice,
    });
    controller.turnOffForNow();
    expect(state(c).active, isFalse);
    // Turning it back on while still in voice resumes voice. It does not
    // switch on the saved manual setting, so leaving voice ends Game mode.
    controller.toggleFromUser();
    expect(state(c).active, isTrue);
    expect(state(c).sources, <GameModeSource>{GameModeSource.inVoice});
    expect(state(c).pausedSources, isEmpty);
    fakeVoice(c).disconnect();
    expect(state(c).active, isFalse);
  });

  test('resuming a paused full-screen game does not turn on manual, so '
      'Game mode ends with the game', () async {
    final ProviderContainer c = await startTriageContainer();
    final GameModeAutoSources auto = c.read(
      gameModeAutoSourcesProvider.notifier,
    )..setSource(GameModeSource.fullScreen, active: true);
    final GameModeController controller = c.read(gameModeControllerProvider)
      ..toggleFromUser();
    expect(state(c).active, isFalse);
    expect(state(c).pausedSources, <GameModeSource>{GameModeSource.fullScreen});

    controller.toggleFromUser();
    expect(state(c).active, isTrue);
    expect(state(c).sources, <GameModeSource>{GameModeSource.fullScreen});
    expect(state(c).pausedSources, isEmpty);
    expect(c.read(partySettingProvider(kGameModeManual)), isFalse);

    // Pausing again works as the first time.
    controller.toggleFromUser();
    expect(state(c).pausedSources, <GameModeSource>{GameModeSource.fullScreen});
    controller.toggleFromUser();
    expect(state(c).active, isTrue);

    auto.setSource(GameModeSource.fullScreen, active: false);
    expect(state(c).active, isFalse);
    expect(c.read(partySettingProvider(kGameModeManual)), isFalse);
  });

  test('the settings switch also resumes a paused voice source instead of '
      'turning on manual', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeAutoInVoice, true);
    fakeVoice(c).connect('v1');
    final GameModeController controller = c.read(gameModeControllerProvider)
      ..turnOffForNow();
    expect(state(c).active, isFalse);

    controller.turnOn();
    expect(state(c).active, isTrue);
    expect(c.read(partySettingProvider(kGameModeManual)), isFalse);

    fakeVoice(c).disconnect();
    expect(state(c).active, isFalse);
  });

  test('turning on with nothing paused still turns on manual', () async {
    final ProviderContainer c = await startTriageContainer();
    c.read(gameModeControllerProvider).turnOn();
    expect(state(c).sources, <GameModeSource>{GameModeSource.manual});
    expect(c.read(partySettingProvider(kGameModeManual)), isTrue);
  });

  test('a voice reconnect is not a new join: the pause holds', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeAutoInVoice, true);
    fakeVoice(c).connect('v1');
    c.read(gameModeControllerProvider).toggleFromUser();
    expect(state(c).active, isFalse);

    fakeVoice(c).recover('v1');
    expect(state(c).active, isFalse, reason: 'recovering');
    expect(state(c).pausedSources, <GameModeSource>{GameModeSource.inVoice});

    fakeVoice(c).recoverConnectingRoom('v1');
    expect(state(c).active, isFalse, reason: 'connecting the new room');
    expect(state(c).pausedSources, <GameModeSource>{GameModeSource.inVoice});

    fakeVoice(c).connect('v1');
    expect(state(c).active, isFalse, reason: 'reconnect is not a new join');
    expect(state(c).pausedSources, <GameModeSource>{GameModeSource.inVoice});
  });

  test('a voice reconnect keeps Game mode on throughout', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeAutoInVoice, true);
    fakeVoice(c).connect('v1');
    final List<bool> seen = <bool>[];
    c.listen<bool>(
      gameModeStateProvider.select((GameModeState s) => s.active),
      (bool? _, bool next) => seen.add(next),
      fireImmediately: true,
    );
    fakeVoice(c).recover('v1');
    expect(state(c).active, isTrue, reason: 'still in the channel');
    fakeVoice(c).recoverConnectingRoom('v1');
    expect(state(c).active, isTrue, reason: 'connecting the new room');
    fakeVoice(c).connect('v1');
    expect(state(c).active, isTrue);
    expect(seen, <bool>[true], reason: 'no off-on flicker');
  });

  test('a voice reconnect does not reset the held counts', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeAutoInVoice, true);
    fakeVoice(c).connect('v1');
    expect(state(c).active, isTrue);
    c
        .read(heldSinceGameModeOnProvider.notifier)
        .recordHeld(channelId: 'c1', isDm: false, isMention: false);
    fakeVoice(c).recover('v1');
    c.read(heldSinceGameModeOnProvider);
    fakeVoice(c).recoverConnectingRoom('v1');
    c.read(heldSinceGameModeOnProvider);
    fakeVoice(c).connect('v1');
    expect(state(c).active, isTrue);
    expect(c.read(heldSinceGameModeOnProvider).total, 1);
  });

  test('a recovery that gives up ends Game mode and the pause', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeAutoInVoice, true);
    fakeVoice(c).connect('v1');
    c.read(gameModeControllerProvider).toggleFromUser();
    fakeVoice(c).recover('v1');
    fakeVoice(c).recoverConnectingRoom('v1');
    fakeVoice(c).disconnect();
    expect(state(c).sources, isEmpty);
    expect(state(c).pausedSources, isEmpty);
    fakeVoice(c).connect('v1');
    expect(state(c).active, isTrue, reason: 'a new join after giving up');
  });

  test('moving to another voice channel ends the pause', () async {
    final ProviderContainer c = await startTriageContainer();
    setPartySetting(c, kGameModeAutoInVoice, true);
    fakeVoice(c).connect('v1');
    c.read(gameModeControllerProvider).toggleFromUser();
    expect(state(c).active, isFalse);
    fakeVoice(c).connect('v2');
    expect(state(c).active, isTrue);
    expect(state(c).pausedSources, isEmpty);
  });
}
