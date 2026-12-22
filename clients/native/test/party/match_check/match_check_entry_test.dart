import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/user_audio_and_video.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_section_scroll.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_more_options_menu.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';
import 'package:fluxer_app/party/match_check/match_check_navigation.dart';
import 'package:fluxer_app/party/match_check/match_check_settings_entry.dart';
import 'package:fluxer_app/party/match_check/match_check_view.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';
import 'package:fluxer_dart/gateway.dart' show GatewayState;

import '../../helpers/core_test_provider_overrides.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';
import 'support/match_check_app.dart';

const List<MatchCheckDevice> _devices = <MatchCheckDevice>[
  (id: 'default', label: ''),
  (id: 'h1', label: 'Arctis Nova'),
];

/// Game mode is off, and push-to-talk has no key.
const MatchCheckInputs _inputs = MatchCheckInputs(
  platform: TargetPlatform.windows,
  inputDevices: _devices,
  outputDevices: _devices,
  transmitMode: TransmitMode.pushToTalkNoKey,
  gateway: GatewayState.connected,
);

String _tallTitle(FluxerLocalizations l10n, String productName) => 'Tall';
String _gameModeTitle(FluxerLocalizations l10n, String productName) =>
    'Stands in for Game mode';
List<Widget> _tallRows(BuildContext context, WidgetRef ref) => const <Widget>[
  SizedBox(height: 1500),
];
List<Widget> _gameModeRows(BuildContext context, WidgetRef ref) =>
    const <Widget>[Text('game mode rows')];

/// The check, a section taller than the window, then the Game mode section.
const List<PartySettingsEntry> _sections = <PartySettingsEntry>[
  kMatchCheckSettingsEntry,
  PartySettingsEntry(
    id: 'party-example-tall',
    title: _tallTitle,
    settings: <PartySetting<Object?>>[],
    builder: _tallRows,
  ),
  PartySettingsEntry(
    id: 'party-game-mode',
    title: _gameModeTitle,
    settings: <PartySetting<Object?>>[],
    builder: _gameModeRows,
  ),
];

Future<void> _pump(
  WidgetTester tester,
  Widget child, {
  Size size = const Size(1400, 900),
}) async {
  useViewSize(tester, size);
  await tester.pumpWidget(
    matchCheckApp(
      navigatorKey: rootNavigatorKey,
      overrides: <Override>[
        ...coreTestProviderOverrides(),
        ...MatchCheckBench(inputs: _inputs).overrides,
      ],
      child: child,
    ),
  );
  await tester.pumpAndSettle();
}

Finder get _run =>
    find.widgetWithText(FluxerButton, testL10n.partyMatchCheckRun);

Future<void> _openAndPress(WidgetTester tester, String label) async {
  await tester.tap(_run);
  await tester.pumpAndSettle();
  final Finder button = find.descendant(
    of: find.byType(MatchCheckView),
    matching: find.widgetWithText(FluxerButton, label),
  );
  await tester.ensureVisible(button);
  await tester.pumpAndSettle();
  await tester.tap(button);
  await tester.pumpAndSettle();
}

void main() {
  test('comes first on the Gaming page, on every platform', () {
    expect(partyGamingSettingsRegistry.first, kMatchCheckSettingsEntry);
    expect(kMatchCheckSettingsEntry.settings, isEmpty);
    expect(
      kMatchCheckSettingsEntry.platforms,
      PartySettingsPlatform.values.toSet(),
    );
  });

  test('settings search finds it by what it checks', () {
    useExampleGamingSections(entries: _sections);
    for (final String query in <String>[
      'pre-match',
      'run the check',
      'microphone level',
    ]) {
      expect(
        searchVisibleUserSettings(
          l10n: testL10n,
          query: query,
          showBilling: false,
          isTouchPrimary: false,
        ).where(
          (UserSettingsSearchHit hit) =>
              hit.section == UserSettingsSection.partyGaming,
        ),
        isNotEmpty,
        reason: query,
      );
    }
  });

  group('from the Gaming page', () {
    testWidgets('a Gaming target scrolls the page that is there', (
      WidgetTester tester,
    ) async {
      useExampleGamingSections(entries: _sections);
      final List<UserSettingsSection> moved = <UserSettingsSection>[];
      await _pump(
        tester,
        PartySettingsNavigationScope(
          onNavigateSection: (UserSettingsSection section, [String? fieldId]) =>
              moved.add(section),
          child: const PartyGamingSettingsPage(),
        ),
      );
      expect(
        tester.getTopLeft(find.text('game mode rows')).dy,
        greaterThan(900),
      );
      await _openAndPress(tester, testL10n.partyMatchCheckActionGameMode);
      expect(tester.takeException(), isNull);
      expect(find.byType(MatchCheckView), findsNothing);
      expect(find.byType(PartyGamingSettingsPage), findsOneWidget);
      expect(tester.getTopLeft(find.text('game mode rows')).dy, lessThan(900));
      expect(moved, isEmpty);
    });

    testWidgets('any other target moves the same settings window', (
      WidgetTester tester,
    ) async {
      useExampleGamingSections(entries: _sections);
      final List<(UserSettingsSection, String?)> moved =
          <(UserSettingsSection, String?)>[];
      await _pump(
        tester,
        PartySettingsNavigationScope(
          onNavigateSection: (UserSettingsSection section, [String? fieldId]) =>
              moved.add((section, fieldId)),
          child: const PartyGamingSettingsPage(),
        ),
      );
      await _openAndPress(tester, testL10n.partyMatchCheckActionChooseKey);
      expect(find.byType(MatchCheckView), findsNothing);
      expect(moved, <(UserSettingsSection, String?)>[
        (UserSettingsSection.audioAndVideo, kMatchCheckInputModeField),
      ]);
      expect(find.byType(UserAudioAndVideo), findsNothing);
    });

    testWidgets('in the real settings window it moves to the section', (
      WidgetTester tester,
    ) async {
      // The real page, except for its length.
      useExampleGamingSections(entries: _sections);
      await _pump(tester, const SizedBox());
      unawaited(
        UserSettingsModal.show(
          rootNavigatorKey.currentContext!,
          initialSection: UserSettingsSection.partyGaming,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(PartyGamingSettingsPage), findsOneWidget);
      final State settings = tester.state(find.byType(UserSettingsModal));

      await _openAndPress(tester, testL10n.partyMatchCheckActionChooseKey);
      expect(tester.takeException(), isNull);
      expect(find.byType(MatchCheckView), findsNothing);
      expect(
        tester.state(find.byType(UserSettingsModal)),
        same(settings),
        reason: 'one window, and still the first',
      );
      expect(find.byType(PartyGamingSettingsPage), findsNothing);
      expect(find.byType(UserAudioAndVideo), findsOneWidget);
      for (final String field in <String>[
        kMatchCheckInputModeField,
        kMatchCheckVoiceProcessingField,
      ]) {
        expect(
          UserSettingsSectionScrollKeys.keyFor(field).currentContext,
          isNotNull,
          reason: field,
        );
      }
      final Rect page = tester.getRect(find.byType(UserAudioAndVideo));
      final Rect inputMode = tester.getRect(
        find.byKey(
          UserSettingsSectionScrollKeys.keyFor(kMatchCheckInputModeField),
        ),
      );
      expect(inputMode.top, inInclusiveRange(page.top, page.center.dy));
      expect(
        Scrollable.of(
          UserSettingsSectionScrollKeys.keyFor(
            kMatchCheckInputModeField,
          ).currentContext!,
        ).position.pixels,
        greaterThan(0),
      );
    });

    testWidgets('on a phone the section opens as its own sheet', (
      WidgetTester tester,
    ) async {
      useExampleGamingSections(entries: _sections);
      await _pump(
        tester,
        const PartySettingsNavigationScope(
          onNavigateSection: null,
          child: PartyGamingSettingsPage(),
        ),
        size: const Size(420, 900),
      );
      await _openAndPress(tester, testL10n.partyMatchCheckActionChooseKey);
      expect(find.byType(MatchCheckView), findsNothing);
      expect(find.byType(UserAudioAndVideo), findsOneWidget);
    });
  });

  group('from a call', () {
    testWidgets('the More options menu closes itself and opens the check', (
      WidgetTester tester,
    ) async {
      int closes = 0;
      await _pump(
        tester,
        SingleChildScrollView(
          child: SizedBox(
            width: 280,
            child: VoiceHudMoreOptionsMenu(
              onClose: () => closes++,
              onSwitchToStandard: () {},
              onCopyDiagnostics: () {},
              onOpenSettings: () {},
            ),
          ),
        ),
      );
      await tester.tap(find.text(testL10n.partyMatchCheckMenuItem));
      await tester.pumpAndSettle();
      expect(closes, 1);
      expect(find.byType(MatchCheckView), findsOneWidget);
    });

    testWidgets('opening twice shows one check, and closing allows another', (
      WidgetTester tester,
    ) async {
      await _pump(tester, const SizedBox());
      unawaited(openMatchCheckFromCall());
      unawaited(openMatchCheckFromCall());
      await tester.pumpAndSettle();
      expect(find.byType(MatchCheckView), findsOneWidget);
      await tester.tap(find.widgetWithText(FluxerButton, testL10n.uiClose));
      await tester.pumpAndSettle();
      expect(find.byType(MatchCheckView), findsNothing);
      unawaited(openMatchCheckFromCall());
      await tester.pumpAndSettle();
      expect(find.byType(MatchCheckView), findsOneWidget);
    });
  });
}
