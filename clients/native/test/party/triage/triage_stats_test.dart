import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/bindings/party_startup_bindings.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/game_mode_controller.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';
import 'package:fluxer_app/party/triage/triage_binding.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
import 'package:fluxer_app/party/triage/triage_stats.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/triage_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  void decide(ProviderContainer c, String id, {bool isDm = false}) => c
      .read(partyTriageEngineProvider)
      .decide(
        evt: triageMessage(id, channelId: 'ch-$id', isDm: isDm),
        uid: kTriageTestUid,
      );

  test('held counts start again each time Game mode turns on', () async {
    final ProviderContainer c = await startTriageContainer();
    c.read(gameModeStatsLoggerProvider);
    final GameModeController controller = c.read(gameModeControllerProvider)
      ..turnOn();

    decide(c, '1');
    decide(c, '2');
    expect(
      c.read(heldSinceGameModeOnProvider),
      const GameModeHeldCounts(others: 2, firstHeldChannelId: 'ch-1'),
    );

    // Off keeps the totals for whoever wants to show them...
    controller.turnOffForNow();
    c.read(gameModeStateProvider);
    decide(c, '3');
    expect(c.read(heldSinceGameModeOnProvider).others, 2);

    // ...and the next off-to-on edge starts from zero.
    controller.turnOn();
    c.read(gameModeStateProvider);
    expect(c.read(heldSinceGameModeOnProvider), GameModeHeldCounts.empty);
    decide(c, '4', isDm: true);
    decide(c, '5');
    expect(
      c.read(heldSinceGameModeOnProvider),
      const GameModeHeldCounts(others: 1, firstHeldChannelId: 'ch-5'),
    );
  });

  test('counters split by tier and outcome', () async {
    final ProviderContainer c = await startTriageContainer();
    decide(c, 'off');
    c.read(gameModeControllerProvider).turnOn();
    decide(c, 'held');
    decide(c, 'dm', isDm: true);
    final TriageStats stats = c.read(triageStatsProvider);
    expect(stats.count(PartyUrgency.normal, TriageOutcome.alerted), 1);
    expect(stats.count(PartyUrgency.normal, TriageOutcome.held), 1);
    expect(stats.count(PartyUrgency.direct, TriageOutcome.alerted), 1);
    expect(stats.count(PartyUrgency.direct, TriageOutcome.held), 0);
    expect(
      TriageStats.outcomeOf(
        const TriageDecision(toast: false, sound: false, tts: true),
      ),
      TriageOutcome.held,
    );
  });

  test('the logger is a startup binding', () {
    expect(partyStartupBindings, contains(gameModeStatsLoggerProvider));
  });
}
