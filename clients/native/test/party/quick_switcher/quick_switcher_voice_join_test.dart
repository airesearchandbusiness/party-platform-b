import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/features/voice/providers/voice_join_eligibility_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_voice_join.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

const QuickSwitcherVoiceChannelResult _squad = QuickSwitcherVoiceChannelResult(
  title: 'Squad',
  channelId: 'vc',
  guildId: 'g',
);
const Channel _channel = Channel(
  id: 'vc',
  guildId: 'g',
  name: 'Squad',
  type: ChannelType.guildVoice,
);

class _Run {
  final List<String> events = <String>[];
  final List<String> announcements = <String>[];
  final List<(String, Channel)> joins = <(String, Channel)>[];
  late BuildContext context;
  late WidgetRef ref;

  Future<void> call({
    Future<VoiceJoinEligibility> Function()? eligibility,
    Future<Channel?> Function()? channel,
  }) => joinVoiceFromQuickSwitcher(
    context: context,
    ref: ref,
    result: _squad,
    onClose: () => events.add('close'),
    announce: (String message) {
      events.add('announce');
      announcements.add(message);
    },
    readEligibility: (WidgetRef _, String id) {
      expect(id, 'vc');
      return (eligibility ??
          () async => const VoiceJoinEligibility(canJoin: true))();
    },
    loadChannel: (WidgetRef _, String id) =>
        (channel ?? () async => _channel)(),
    joiner:
        ({
          required BuildContext context,
          required WidgetRef ref,
          required ProviderContainer container,
          required String guildId,
          required Channel channel,
        }) async {
          events.add('join');
          joins.add((guildId, channel));
        },
  );
}

Future<_Run> _pump(WidgetTester tester) async {
  final _Run run = _Run();
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [fluxerDatabaseProvider.overrideWithValue(openTestDatabase())],
      child: Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? _) {
          run
            ..context = context
            ..ref = ref;
          return const SizedBox.shrink();
        },
      ),
    ),
  );
  return run;
}

void main() {
  setUp(debugResetPartyQuickSwitcherJoin);

  final String unavailable = testL10n.partyQuickSwitcherVoiceJoinUnavailable(
    'Squad',
  );

  testWidgets('ineligible: stays open, no join, one announcement', (
    WidgetTester tester,
  ) async {
    final _Run run = await _pump(tester);
    await run(
      eligibility: () async => const VoiceJoinEligibility(
        canJoin: false,
        blockReason: VoiceJoinBlockReason.userLimit,
      ),
    );
    expect(run.events, <String>['announce']);
    expect(run.announcements, <String>[unavailable]);
    expect(unavailable, "Can't join Squad right now");
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('eligibility that throws counts as cannot join', (
    WidgetTester tester,
  ) async {
    final _Run run = await _pump(tester);
    await run(eligibility: () async => throw StateError('offline'));
    expect(run.events, <String>['announce']);
    expect(run.announcements, <String>[unavailable]);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('missing channel: stays open, no join, one announcement', (
    WidgetTester tester,
  ) async {
    final _Run run = await _pump(tester);
    await run(channel: () async => null);
    expect(run.events, <String>['announce']);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('eligible: closes once, then joins once', (
    WidgetTester tester,
  ) async {
    final _Run run = await _pump(tester);
    await run();
    expect(run.events, <String>['close', 'join']);
    expect(run.joins, <(String, Channel)>[('g', _channel)]);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a second call while the first is checking is ignored', (
    WidgetTester tester,
  ) async {
    final _Run run = await _pump(tester);
    final Completer<VoiceJoinEligibility> gate =
        Completer<VoiceJoinEligibility>();
    final Future<void> first = run(eligibility: () => gate.future);
    await run();
    expect(run.events, isEmpty);
    gate.complete(const VoiceJoinEligibility(canJoin: true));
    await first;
    expect(run.events, <String>['close', 'join']);
    // The guard is released afterwards.
    await run();
    expect(run.events, <String>['close', 'join', 'close', 'join']);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
