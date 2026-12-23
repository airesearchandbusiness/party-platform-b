import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_bar.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_game_reader.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_list.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_policy.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_provider.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quiet_status/game_mode_summary_settings_section.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../quiet_status/quiet_status_test_support.dart';
import '../settings/support/example_gaming_sections.dart';
import 'support/match_quiet_test_support.dart';

const MatchQuietChoice _game = MatchQuietChoice.untilGameEnds();
const MatchQuietChoice _hour = MatchQuietChoice.lasting(3600);

Future<ProviderContainer> _pump(
  WidgetTester tester,
  Widget child, {
  Size size = const Size(1400, 900),
  double textScale = 1,
  List<Override> overrides = const <Override>[],
  Alignment alignment = Alignment.bottomLeft,
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        inputModalityOverride(touch: false),
        matchQuietClockProvider.overrideWithValue(() => kQuietTestStart),
        matchQuietProbeProvider.overrideWithValue(FakeGameProbe().probe),
        ...overrides,
      ],
      child: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(size: size, textScaler: TextScaler.linear(textScale)),
          child: Scaffold(
            body: Align(alignment: alignment, child: child),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return ProviderScope.containerOf(tester.element(find.byWidget(child)));
}

void _quiet(
  ProviderContainer c,
  MatchQuietTarget target, [
  MatchQuietChoice choice = _game,
]) => c.read(matchQuietProvider.notifier).quiet(target, choice);

Finder _button(String name) => find.byWidgetPredicate(
  (Widget w) =>
      w is FluxerButton &&
      w.semanticLabel == testL10n.partyMatchQuietAlertAgainFor(name),
);

bool _hasFocusInside(WidgetTester tester, Finder finder) {
  final BuildContext? focused = FocusManager.instance.primaryFocus?.context;
  if (focused == null) {
    return false;
  }
  final Element root = tester.element(finder);
  bool inside = focused == root;
  focused.visitAncestorElements((Element e) {
    inside = inside || e == root;
    return !inside;
  });
  return inside;
}

void main() {
  group('the bar', () {
    const Widget bar = SizedBox(width: 320, child: MatchQuietBar());

    testWidgets('no height while nothing is quiet, then says what and until '
        'when', (WidgetTester tester) async {
      final ProviderContainer c = await _pump(tester, bar);
      expect(tester.getSize(find.byType(MatchQuietBar)).height, 0);

      _quiet(c, kGeneral);
      await tester.pump();
      expect(
        find.text('#general is quiet, waiting for your game'),
        findsOneWidget,
      );
      // The game is seen, then closed.
      final MatchQuietNotifier quiets = c.read(matchQuietProvider.notifier)
        ..advance((inFront: (pid: 1, exePath: r'C:\g.exe'), running: <int>{}));
      await tester.pump();
      expect(
        find.text('#general is quiet until you stop playing'),
        findsOneWidget,
      );
      quiets.advance((inFront: null, running: <int>{}));
      await tester.pump();
      expect(
        find.text('#general alerts again in about a minute'),
        findsOneWidget,
      );
      final Finder icon = find.byWidgetPredicate(
        (Widget w) => w is PhosphorIcon && w.icon == kMatchQuietIcon,
      );
      expect(icon, findsOneWidget);
      _quiet(c, kGeneral, _hour);
      await tester.pump();
      expect(
        find.textContaining(RegExp(r'^#general is quiet until 9:00\sPM$')),
        findsOneWidget,
      );
      _quiet(c, kBob);
      _quiet(c, kGuild);
      await tester.pump();
      expect(find.text('3 quiet on this device'), findsOneWidget);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('names are hidden in streamer mode', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(
        tester,
        bar,
        overrides: <Override>[
          streamerModeProvider.overrideWith(
            () =>
                FixedStreamerMode(const StreamerModeState(manualEnabled: true)),
          ),
        ],
      );
      _quiet(c, kGeneral);
      await tester.pump();
      expect(find.textContaining('general'), findsNothing);
      expect(find.text('1 quiet on this device'), findsOneWidget);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('a held message does not rebuild it', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(tester, bar);
      _quiet(c, kGeneral);
      await tester.pump();
      final Widget before = tester.widget(find.textContaining('is quiet'));
      c
          .read(matchQuietProvider.notifier)
          .recordHeld(kGeneral.key, isMention: false);
      await tester.pump();
      expect(
        identical(tester.widget(find.textContaining('is quiet')), before),
        isTrue,
      );
      await releaseTestWidgetTree(tester);
    });

    testWidgets('a button with the full name for a screen reader', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      final ProviderContainer c = await _pump(tester, bar);
      final String name = 'long-${'x' * 50}';
      _quiet(
        c,
        MatchQuietTarget(
          kind: MatchQuietKind.channel,
          id: 'c9',
          guildId: 'g1',
          name: name,
        ),
      );
      await tester.pump();
      expect(
        tester.getSemantics(
          find.bySemanticsLabel('#$name is quiet, waiting for your game'),
        ),
        isSemantics(isButton: true, hasTapAction: true),
      );
      semantics.dispose();
      await releaseTestWidgetTree(tester);
    });

    testWidgets('readable contrast, and fits 150% text at 220 px', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(
        tester,
        const SizedBox(width: 220, child: MatchQuietBar()),
        size: const Size(400, 600),
        textScale: 1.5,
      );
      _quiet(
        c,
        MatchQuietTarget.named(
          kind: MatchQuietKind.channel,
          id: 'c9',
          guildId: 'g1',
          name: 'looking-for-a-group-tonight-please',
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
      final RenderParagraph text = tester.allRenderObjects
          .whereType<RenderParagraph>()
          .firstWhere(
            (RenderParagraph p) => p.text.toPlainText().contains('looking-for'),
          );
      final BuildContext context = tester.element(find.byType(MatchQuietBar));
      final Color surface = compositeOver(
        context.colors.panelControlBg,
        context.colors.backgroundSecondary.withValues(alpha: 1),
      );
      expect(
        contrastRatio(text.text.style!.color!, surface),
        greaterThanOrEqualTo(kWcagMinimumTextContrast),
      );
      await releaseTestWidgetTree(tester);
    });

    testWidgets('opens the list, which closes itself when nothing is left', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(tester, bar);
      _quiet(c, kGeneral);
      _quiet(c, kBob, _hour);
      c
          .read(matchQuietProvider.notifier)
          .recordHeld(kBob.key, isMention: false);
      await tester.pump();
      await tester.tap(find.byType(MatchQuietBar));
      await tester.pumpAndSettle();

      final Finder popout = find.byType(MatchQuietPopout);
      expect(popout, findsOneWidget);
      expect(
        tester.getBottomLeft(popout).dy,
        lessThanOrEqualTo(tester.getTopLeft(find.byType(MatchQuietBar)).dy),
      );
      Finder inList(Pattern text) =>
          find.descendant(of: popout, matching: find.textContaining(text));
      expect(inList('#general'), findsOneWidget);
      expect(inList(testL10n.partyMatchQuietKindChannel), findsOneWidget);
      expect(
        inList(RegExp(r'^Waiting for a full-screen game \(until 8:30\sPM\)$')),
        findsOneWidget,
      );
      expect(inList(RegExp(r'^Until 9:00\sPM$')), findsOneWidget);
      expect(inList('Held so far: 1 message'), findsOneWidget);

      await tester.tap(_button('#general'));
      await tester.pumpAndSettle();
      expect(c.read(matchQuietProvider).quiets.keys, <String>[kBob.key]);
      expect(popout, findsOneWidget);
      // One left: "all" would say nothing more than its own button.
      expect(find.text(testL10n.partyMatchQuietAlertAllAgain), findsNothing);
      expect(_hasFocusInside(tester, _button('Bob')), isTrue);

      await tester.tap(_button('Bob'));
      await tester.pumpAndSettle();
      expect(popout, findsNothing);
      expect(tester.getSize(find.byType(MatchQuietBar)).height, 0);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('the popout closes when a quiet ends by itself', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(tester, bar);
      _quiet(c, kGeneral);
      await tester.pump();
      await tester.tap(find.byType(MatchQuietBar));
      await tester.pumpAndSettle();
      c.read(matchQuietProvider.notifier).stopAll();
      await tester.pumpAndSettle();
      expect(find.byType(MatchQuietPopout), findsNothing);
      await releaseTestWidgetTree(tester);
    });
  });

  group('the list', () {
    testWidgets('fits 400 px at 150% text with long names', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(
        tester,
        const SingleChildScrollView(
          child: Padding(padding: EdgeInsets.all(16), child: MatchQuietList()),
        ),
        size: const Size(400, 900),
        textScale: 1.5,
        alignment: Alignment.topLeft,
      );
      for (int i = 0; i < 4; i++) {
        _quiet(
          c,
          MatchQuietTarget.named(
            kind: MatchQuietKind.channel,
            id: 'c$i',
            guildId: 'g1',
            name: 'W' * 64,
          ),
        );
      }
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(FluxerButton), findsNWidgets(5));
      await releaseTestWidgetTree(tester);
    });

    testWidgets('says when the community keeps a channel quiet, and when the '
        'game closed', (WidgetTester tester) async {
      final ProviderContainer c = await _pump(
        tester,
        const SizedBox(width: 400, child: MatchQuietList()),
      );
      final Finder also = find.text(testL10n.partyMatchQuietCommunityAlsoQuiet);
      _quiet(c, kGeneral);
      await tester.pump();
      expect(also, findsNothing);
      _quiet(c, kGuild, _hour);
      c.read(matchQuietProvider.notifier)
        ..advance((inFront: (pid: 1, exePath: r'C:\g.exe'), running: <int>{}))
        ..advance((inFront: null, running: <int>{}));
      await tester.pump();
      // On the channel only, not on the community itself.
      expect(also, findsOneWidget);
      expect(
        find.text(testL10n.partyMatchQuietReasonGameClosed),
        findsOneWidget,
      );
      expect(find.textContaining(RegExp('^Until 9:00')), findsOneWidget);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('the last one removed: focus goes to the one before', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(
        tester,
        const SizedBox(width: 400, child: MatchQuietList()),
      );
      _quiet(c, kGeneral);
      _quiet(c, kBob);
      _quiet(c, kSquad);
      await tester.pumpAndSettle();
      await tester.tap(_button('Squad'));
      await tester.pumpAndSettle();
      expect(_hasFocusInside(tester, _button('Bob')), isTrue);
      await tester.tap(find.text(testL10n.partyMatchQuietAlertAllAgain));
      await tester.pumpAndSettle();
      expect(c.read(matchQuietProvider).isEmpty, isTrue);
      await releaseTestWidgetTree(tester);
    });
  });

  group('settings', () {
    test('registered after the Game mode summary, desktop only', () {
      expect(kMatchQuietSettingsEntry.id, 'party-match-quiet');
      expect(kMatchQuietSettingsEntry.platforms, <PartySettingsPlatform>{
        PartySettingsPlatform.desktop,
      });
      expect(kMatchQuietSettingsEntry.settings, <PartySetting<Object?>>[
        kMatchQuietLetMentions,
      ]);
      expect(kMatchQuietLetMentions.defaultValue, isTrue);
      expect(
        partyGamingSettingsRegistry.indexOf(kMatchQuietSettingsEntry),
        greaterThan(
          partyGamingSettingsRegistry.indexOf(kGameModeSummarySettingsEntry),
        ),
      );
    });

    testWidgets('the switch, the list, and focus back on the switch', (
      WidgetTester tester,
    ) async {
      useExampleGamingSections(
        entries: const <PartySettingsEntry>[kMatchQuietSettingsEntry],
      );
      final ProviderContainer c = await _pump(
        tester,
        const PartyGamingSettingsPage(),
        size: const Size(1400, 1600),
      );
      expect(find.text(testL10n.partyMatchQuietEmpty), findsOneWidget);
      expect(
        find.text(
          'Right-click a channel, a community or a DM and choose '
          '"Quiet on this device". "Until I stop playing" needs a full-screen '
          'or borderless game. For a game in a window, choose a length of '
          'time.',
        ),
        findsOneWidget,
      );
      await tester.tap(find.text(testL10n.partyMatchQuietLetMentionsLabel));
      await tester.pumpAndSettle();
      expect(c.read(partySettingProvider(kMatchQuietLetMentions)), isFalse);

      _quiet(c, kGeneral);
      await tester.pumpAndSettle();
      expect(find.text(testL10n.partyMatchQuietEmpty), findsNothing);
      await tester.tap(_button('#general'));
      await tester.pumpAndSettle();
      expect(c.read(matchQuietProvider).isEmpty, isTrue);
      expect(find.text(testL10n.partyMatchQuietEmpty), findsOneWidget);
      expect(_hasFocusInside(tester, find.byType(PartySwitchSetting)), isTrue);
      await releaseTestWidgetTree(tester);
    });
  });
}
