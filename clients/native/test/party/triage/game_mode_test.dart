import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/game_mode_controller.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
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
    // Turning on by hand works while voice stays paused.
    controller.toggleFromUser();
    expect(state(c).active, isTrue);
  });
}
