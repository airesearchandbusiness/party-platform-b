import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/themes/coal.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/dark_legacy.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/game_mode_controller.dart';
import 'package:fluxer_app/party/triage/game_mode_indicator.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

class _RecordingController extends GameModeController {
  _RecordingController(super.ref);

  int toggles = 0;

  @override
  void toggleFromUser() => toggles++;
}

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  List<Override> overrides = const <Override>[],
}) async {
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        ...overrides,
      ],
      child: const Scaffold(
        body: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[PartyGameModeIndicator(), Text('gear')],
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  return ProviderScope.containerOf(
    tester.element(find.byType(PartyGameModeIndicator)),
  );
}

Future<void> _turnOn(WidgetTester tester, ProviderContainer c) async {
  c.read(partySettingProvider(kGameModeManual).notifier).set(true);
  await tester.pump();
}

void main() {
  testWidgets('takes no space while Game mode is off', (
    WidgetTester tester,
  ) async {
    await _pump(tester);
    expect(find.byType(UserPanelControlButton), findsNothing);
    expect(tester.getSize(find.byType(PartyGameModeIndicator)), Size.zero);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('stays hidden on a phone even with Game mode saved on', (
    WidgetTester tester,
  ) async {
    debugPartySettingsPlatformOverride = PartySettingsPlatform.mobile;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    final ProviderContainer c = await _pump(tester);
    await _turnOn(tester, c);
    expect(find.byType(UserPanelControlButton), findsNothing);
    expect(find.byIcon(kGameModeIndicatorIcon), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('shows the glyph, tooltip and spoken label while on', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ProviderContainer c = await _pump(tester);
    await _turnOn(tester, c);

    expect(find.byIcon(kGameModeIndicatorIcon), findsOneWidget);
    final UserPanelControlButton button = tester.widget(
      find.byType(UserPanelControlButton),
    );
    expect(button.tooltip, contains(testL10n.partyGameModeIndicatorTooltip));
    expect(button.isActive, isTrue);
    expect(button.tooltipKeybindAction, KeybindAction.partyToggleGameMode);
    expect(
      tester.getSemantics(
        find.bySemanticsLabel(
          '${testL10n.partyGameModeTitle}. ${testL10n.partyQuietReasonByYou}',
        ),
      ),
      isSemantics(
        hint: testL10n.partyGameModeIndicatorTooltip,
        isButton: true,
        hasToggledState: true,
        isToggled: true,
        hasTapAction: true,
      ),
    );
    // Its own gap keeps the next control from touching it.
    expect(
      tester.getSize(find.byType(PartyGameModeIndicator)).width,
      greaterThan(kUserPanelControlSize),
    );

    // The label matches what still gets through.
    c
        .read(partySettingProvider(kGameModeLetThrough).notifier)
        .set(GameModeLetThrough.callsOnly);
    await tester.pump();
    expect(
      tester.getSemantics(
        find.bySemanticsLabel(
          '${testL10n.partyGameModeTitle}. ${testL10n.partyQuietReasonByYou}',
        ),
      ),
      isSemantics(hint: testL10n.partyGameModeIndicatorTooltipCallsOnly),
    );
    semantics.dispose();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a tap turns Game mode off through the controller', (
    WidgetTester tester,
  ) async {
    late _RecordingController recording;
    final ProviderContainer c = await _pump(
      tester,
      overrides: <Override>[
        gameModeControllerProvider.overrideWith(
          (Ref ref) => recording = _RecordingController(ref),
        ),
      ],
    );
    await _turnOn(tester, c);
    await tester.tap(find.byType(UserPanelControlButton));
    await tester.pump();
    expect(recording.toggles, 1);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the real controller hides it again', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester);
    await _turnOn(tester, c);
    await tester.tap(find.byType(UserPanelControlButton));
    await tester.pump();
    expect(find.byType(UserPanelControlButton), findsNothing);
    expect(c.read(gameModeStateProvider).active, isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  test('the glyph reaches 3:1 on every theme, at rest and hovered', () {
    final Map<String, FluxerColorTheme> themes = <String, FluxerColorTheme>{
      'dark': buildDarkColorTheme(),
      'dark legacy': buildDarkLegacyColorTheme(),
      'light': buildLightColorTheme(),
      'coal': buildCoalColorTheme(),
    };
    for (final MapEntry<String, FluxerColorTheme> theme in themes.entries) {
      final Color glyph = gameModeGlyphColor(theme.value);
      final (Color rest, Color hovered) = gameModeIndicatorFills(theme.value);
      for (final Color fill in <Color>[rest, hovered]) {
        expect(
          contrastRatioOver(glyph, fill),
          greaterThanOrEqualTo(kGameModeGlyphMinimumContrast),
          reason: theme.key,
        );
      }
    }
  });
}
