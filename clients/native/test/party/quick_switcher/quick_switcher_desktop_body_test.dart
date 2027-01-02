// Family-provider overrides need no dependencies here: nothing is scoped.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'dart:ui' show FlutterView;

import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/presentation/keybind_scope.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/quick_switcher_desktop_body.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/voice/providers/pending_incoming_voice_calls_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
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

  /// What a recompute would leave behind after the player typed [query].
  void seed(String query, List<QuickSwitcherResult> results) =>
      state = state.copyWith(query: query, results: results);
}

class _Harness {
  _Harness({
    this.session = const VoiceSessionState(),
    this.refuseWith,
    this.ringing = false,
  });

  /// Puts the app's shortcuts around the switcher, with a call ringing.
  final bool ringing;

  final VoiceSessionState session;

  /// When set, the fake join reports this instead of joining.
  final String? refuseWith;
  final List<(String, Assertiveness)> spoken = <(String, Assertiveness)>[];
  final List<String> joins = <String>[];
  int closes = 0;

  _Seeded switcher(WidgetTester tester) =>
      ProviderScope.containerOf(
            tester.element(find.byType(QuickSwitcherDesktopBody)),
          ).read(quickSwitcherProvider.notifier)
          as _Seeded;

  Future<void> pump(WidgetTester tester) async {
    final Widget body = Scaffold(
      body: QuickSwitcherDesktopBody(onClose: () => closes++),
    );
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
          quickSwitcherProvider.overrideWith(_Seeded.new),
          voiceSessionProvider.overrideWith(() => FakeVoiceSession(session)),
          if (ringing)
            pendingIncomingVoiceChannelIdsProvider.overrideWithValue(
              const <String>['friend'],
            ),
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
            final String? refusal = refuseWith;
            if (refusal != null) {
              announce(refusal);
              return;
            }
            joins.add(result.channelId);
          }),
        ],
        child: ringing ? KeybindScope(child: body) : body,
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

  testWidgets('Ctrl+Enter while a call rings does one thing', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness(ringing: true);
    await h.pump(tester);
    final ProviderContainer c = ProviderScope.containerOf(
      tester.element(find.byType(QuickSwitcherDesktopBody)),
    );
    int answered = 0;
    c.read(keybindHandlerRegistryProvider).register(
      KeybindAction.voiceAnswerCall,
      () async {
        answered++;
        return true;
      },
    );
    Future<void> ctrlEnter() async {
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();
    }

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await ctrlEnter();
    expect(h.joins, <String>['vc']);
    expect(answered, 0, reason: 'the call keeps ringing');

    // No voice row selected: the key answers.
    c.read(quickSwitcherProvider.notifier).setSelectedIndex(3);
    await ctrlEnter();
    expect(h.joins, <String>['vc']);
    expect(answered, 1);

    // A voice row, but the keyboard is elsewhere: the key answers.
    c.read(quickSwitcherProvider.notifier).setSelectedIndex(1);
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump();
    await ctrlEnter();
    expect(h.joins, <String>['vc']);
    expect(answered, 2);
    await tester.pumpWidget(const SizedBox.shrink());
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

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

  group('results count', () {
    testWidgets('nothing is said on open with nothing typed', (
      WidgetTester tester,
    ) async {
      final _Harness h = _Harness();
      await h.pump(tester);
      await tester.pump(kPartyQuickSwitcherAnnounceDelay * 3);
      expect(h.spoken, isEmpty);

      // Clearing a typed query goes back to the default list: no count.
      h.switcher(tester).seed('sq', const <QuickSwitcherResult>[_squad]);
      await tester.pump(const Duration(milliseconds: 50));
      h.switcher(tester).seed('  ', const <QuickSwitcherResult>[
        _squad,
        _empty,
        _general,
      ]);
      await tester.pump(kPartyQuickSwitcherAnnounceDelay * 3);
      expect(h.spoken, isEmpty);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('a settled search says the count once, headers excluded', (
      WidgetTester tester,
    ) async {
      final _Harness h = _Harness();
      await h.pump(tester);
      h.switcher(tester).seed('sq', const <QuickSwitcherResult>[
        QuickSwitcherHeaderResult(title: 'Voice'),
        _squad,
        _general,
      ]);
      await tester.pump(kPartyQuickSwitcherAnnounceDelay);
      await tester.pump();
      expect(h.spoken, <(String, Assertiveness)>[
        (testL10n.partyQuickSwitcherResultsCount(2), Assertiveness.polite),
      ]);

      // Later results for the same query, after the count was spoken.
      h.switcher(tester).seed('sq', const <QuickSwitcherResult>[
        _squad,
        _empty,
        _general,
      ]);
      await tester.pump(kPartyQuickSwitcherAnnounceDelay * 2);
      expect(h.spoken, hasLength(1));
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('later results for a pending query update the count', (
      WidgetTester tester,
    ) async {
      final _Harness h = _Harness();
      await h.pump(tester);
      h.switcher(tester).seed('sq', const <QuickSwitcherResult>[_squad]);
      await tester.pump(const Duration(milliseconds: 100));
      h.switcher(tester).seed('sq', const <QuickSwitcherResult>[
        _squad,
        _empty,
        _general,
      ]);
      await tester.pump(kPartyQuickSwitcherAnnounceDelay);
      await tester.pump();
      expect(h.spoken, <(String, Assertiveness)>[
        (testL10n.partyQuickSwitcherResultsCount(3), Assertiveness.polite),
      ]);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('fast typing is heard once, for the last query', (
      WidgetTester tester,
    ) async {
      final _Harness h = _Harness();
      await h.pump(tester);
      h.switcher(tester).seed('s', const <QuickSwitcherResult>[
        _squad,
        _empty,
        _general,
      ]);
      await tester.pump(const Duration(milliseconds: 150));
      h.switcher(tester).seed('sq', const <QuickSwitcherResult>[_squad]);
      await tester.pump(kPartyQuickSwitcherAnnounceDelay);
      await tester.pump();
      expect(h.spoken, <(String, Assertiveness)>[
        (testL10n.partyQuickSwitcherResultsCount(1), Assertiveness.polite),
      ]);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });

  testWidgets('the join key is shown while voice rows are listed', (
    WidgetTester tester,
  ) async {
    final _Harness h = _Harness();
    await h.pump(tester);
    final Finder hint = find.text(testL10n.partyQuickSwitcherJoinFooterHint);
    expect(hint, findsOneWidget);

    h.switcher(tester).seed('gen', const <QuickSwitcherResult>[_general]);
    await tester.pump();
    expect(hint, findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a refused join is shown on screen and spoken', (
    WidgetTester tester,
  ) async {
    final String refusal = testL10n.partyQuickSwitcherVoiceJoinUnavailable(
      'Squad',
    );
    final _Harness h = _Harness(refuseWith: refusal);
    await h.pump(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(kPartyQuickSwitcherAnnounceDelay);
    h.spoken.clear();

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
    expect(find.text(refusal), findsOneWidget);
    expect(
      find.text(testL10n.partyQuickSwitcherJoinFooterHint),
      findsNothing,
      reason: 'the refusal replaces the hint',
    );
    expect(h.closes, 0);
    await tester.pump(kPartyQuickSwitcherAnnounceDelay);
    expect(h.spoken, <(String, Assertiveness)>[
      (refusal, Assertiveness.assertive),
    ]);

    // It stays until the player moves on.
    await tester.pump(const Duration(seconds: 5));
    expect(find.text(refusal), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(find.text(refusal), findsNothing);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pump();
    expect(find.text(refusal), findsOneWidget);
    h.switcher(tester).seed('x', const <QuickSwitcherResult>[_squad]);
    await tester.pump();
    expect(find.text(refusal), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the channel the player is in says so instead of the join key', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final _Harness h = _Harness(
      session: const VoiceSessionState(
        isConnected: true,
        guildId: 'g',
        channelId: 'vc',
      ),
    );
    await h.pump(tester);
    expect(
      find.bySemanticsLabel(
        'Squad, Night Raid, ${testL10n.partyQuickSwitcherVoiceKind}, '
        '${testL10n.partyQuickSwitcherVoicePeople(3)}, '
        '${testL10n.partyQuickSwitcherInVoice}',
      ),
      findsOneWidget,
    );
    final Finder occupancy = find.byType(PartyVoiceRowOccupancy);
    expect(
      find.descendant(
        of: occupancy.first,
        matching: find.text(testL10n.partyQuickSwitcherConnectedBadge),
      ),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.partyQuickSwitcherConnectedBadge),
      findsOneWidget,
      reason: 'only the channel the player is in',
    );
    semantics.dispose();
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
