// Family-provider overrides need no dependencies here: nothing is scoped.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'dart:ui' show FlutterView;

import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/quick_switcher_desktop_body.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_announcer.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_voice_join.dart';
import 'package:fluxer_app/party/quick_switcher/voice_row_occupancy.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../voice_rejoin/support/rejoin_fakes.dart' show FakeVoiceSession;

const QuickSwitcherVoiceChannelResult _squad = QuickSwitcherVoiceChannelResult(
  title: 'Squad',
  subtitle: 'Night Raid',
  channelId: 'vc',
  guildId: 'g',
);
const QuickSwitcherVoiceChannelResult _empty = QuickSwitcherVoiceChannelResult(
  title: 'Empty room',
  subtitle: 'Night Raid',
  channelId: 'vc-empty',
  guildId: 'g',
);
const QuickSwitcherTextChannelResult _general = QuickSwitcherTextChannelResult(
  title: 'general',
  subtitle: 'Night Raid',
  channelId: 't',
  guildId: 'g',
);

class _Seeded extends QuickSwitcher {
  @override
  QuickSwitcherState build() => QuickSwitcherState(
    isOpen: true,
    l10n: testL10n,
    results: const <QuickSwitcherResult>[
      QuickSwitcherHeaderResult(title: 'Voice'),
      _squad,
      _empty,
      _general,
    ],
  );
}

class _Harness {
  final List<(String, Assertiveness)> spoken = <(String, Assertiveness)>[];
  final List<String> joins = <String>[];
  int closes = 0;

  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          quickSwitcherProvider.overrideWith(_Seeded.new),
          voiceSessionProvider.overrideWith(FakeVoiceSession.new),
          guildChannelVoiceParticipantCountProvider(
            'g',
            'vc',
          ).overrideWithValue(3),
          guildChannelVoiceParticipantCountProvider(
            'g',
            'vc-empty',
          ).overrideWithValue(0),
          partyQuickSwitcherAnnounceProvider.overrideWithValue((
            FlutterView view,
            String message,
            TextDirection direction,
            Assertiveness assertiveness,
          ) async {
            spoken.add((message, assertiveness));
          }),
          partyQuickSwitcherJoinActionProvider.overrideWithValue(({
            required BuildContext context,
            required WidgetRef ref,
            required QuickSwitcherVoiceChannelResult result,
            required VoidCallback onClose,
            required void Function(String message) announce,
          }) async {
            joins.add(result.channelId);
          }),
        ],
        child: Scaffold(
          body: QuickSwitcherDesktopBody(onClose: () => closes++),
        ),
      ),
    );
    await tester.pump();
  }
}

void main() {
  testWidgets('voice rows say the people count and the join key', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final _Harness h = _Harness();
    await h.pump(tester);

    final String squadLabel =
        'Squad, Night Raid, ${testL10n.partyQuickSwitcherVoiceKind}, '
        '${testL10n.partyQuickSwitcherVoicePeople(3)}, '
        '${testL10n.partyQuickSwitcherJoinHint}';
    expect(find.bySemanticsLabel(squadLabel), findsOneWidget);
    expect(
      find.bySemanticsLabel(
        'general, Night Raid, ${testL10n.partyQuickSwitcherTextKind}',
      ),
      findsOneWidget,
    );

    // The count shows on the busy row only.
    final Finder occupancy = find.byType(PartyVoiceRowOccupancy);
    expect(occupancy, findsNWidgets(2));
    expect(
      find.descendant(of: occupancy.first, matching: find.text('3')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: occupancy.last, matching: find.byType(SizedBox)),
      findsOneWidget,
    );
    expect(
      find.descendant(of: occupancy.last, matching: find.byType(Text)),
      findsNothing,
    );
    semantics.dispose();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('ArrowDown speaks the selected row once', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness();
    await h.pump(tester);
    expect(h.spoken, isEmpty);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(kPartyQuickSwitcherAnnounceDelay);
    await tester.pump();
    expect(h.spoken, hasLength(1));
    expect(h.spoken.single.$1, startsWith('Squad, Night Raid'));
    expect(h.spoken.single.$2, Assertiveness.assertive);

    // Hover selection never speaks.
    h.spoken.clear();
    final ProviderContainer c = ProviderScope.containerOf(
      tester.element(find.byType(QuickSwitcherDesktopBody)),
    );
    c.read(quickSwitcherProvider.notifier).setSelectedIndex(3);
    await tester.pump(const Duration(seconds: 1));
    expect(h.spoken, isEmpty);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Ctrl+Enter on a voice row joins; plain Enter does not', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness();
    await h.pump(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
    expect(h.joins, <String>['vc']);
    expect(h.closes, 0, reason: 'the join closes the switcher itself');

    // Ctrl+Enter on a text row is upstream's.
    final ProviderContainer c = ProviderScope.containerOf(
      tester.element(find.byType(QuickSwitcherDesktopBody)),
    );
    c.read(quickSwitcherProvider.notifier).setSelectedIndex(3);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
    expect(h.joins, <String>['vc']);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a held Ctrl+Enter is swallowed', (WidgetTester tester) async {
    final _Harness h = _Harness();
    await h.pump(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
    expect(h.joins, <String>['vc']);
    expect(h.closes, 0);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('plain Enter on a voice row stays upstream', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness();
    await h.pump(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(h.joins, isEmpty);
    expect(h.closes, 1, reason: 'upstream closes, then navigates');
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
