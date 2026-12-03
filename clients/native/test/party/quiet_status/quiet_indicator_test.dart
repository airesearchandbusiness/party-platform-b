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
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/shell/providers/layout/shell_sidebar_width_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/quiet_status/quiet_label.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/game_mode_controller.dart';
import 'package:fluxer_app/party/triage/game_mode_indicator.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/export.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'quiet_status_test_support.dart';

class _RecordingActions extends QuietIndicatorActions {
  int statusMenus = 0;
  int streamerSettings = 0;

  @override
  void openStatusMenu(BuildContext context, WidgetRef ref) => statusMenus++;

  @override
  void openStreamerSettings(BuildContext context) => streamerSettings++;
}

class _FixedSidebar extends ShellSidebarWidth {
  _FixedSidebar(this.width);

  final double? width;

  @override
  double? build() => width;
}

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  UserSettingsResponse? settings,
  StreamerModeState streamer = const StreamerModeState(autoEnable: false),
  _RecordingActions? actions,
  bool desktop = false,
  double? sidebarWidth,
}) async {
  Widget child = const Scaffold(
    body: Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[PartyGameModeIndicator(), Text('gear')],
      ),
    ),
  );
  if (desktop) {
    child = MediaQuery(
      data: const MediaQueryData(size: Size(1400, 900)),
      child: child,
    );
  }
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        userSettingsStatusProvider.overrideWithValue(settings),
        streamerModeProvider.overrideWith(() => FixedStreamerMode(streamer)),
        quietIndicatorActionsProvider.overrideWithValue(
          actions ?? _RecordingActions(),
        ),
        shellSidebarWidthProvider.overrideWith(
          () => _FixedSidebar(sidebarWidth),
        ),
        inputModalityOverride(touch: !desktop),
      ],
      child: child,
    ),
  );
  await tester.pump();
  return ProviderScope.containerOf(
    tester.element(find.byType(PartyGameModeIndicator)),
  );
}

Finder _glyph(IconData icon) =>
    find.byWidgetPredicate((Widget w) => w is PhosphorIcon && w.icon == icon);

UserPanelControlButton _button(WidgetTester tester) =>
    tester.widget(find.byType(UserPanelControlButton));

void main() {
  setUpAll(initializeDateFormatting);

  testWidgets('automatic Game mode: glyph, label, reason and semantics', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ProviderContainer c = await _pump(tester);
    c
        .read(gameModeAutoSourcesProvider.notifier)
        .setSource(GameModeSource.fullScreen, active: true);
    await tester.pump();

    expect(_glyph(kGameModeIndicatorIcon), findsOneWidget);
    final UserPanelControlButton button = _button(tester);
    expect(button.isActive, isTrue);
    expect(button.tooltipKeybindAction, KeybindAction.partyToggleGameMode);
    expect(button.tooltip, contains(testL10n.partyQuietLabelGameModeAutomatic));
    expect(button.tooltip, contains(testL10n.partyQuietReasonFullScreen));
    expect(button.tooltip, contains(testL10n.partyGameModeIndicatorTooltip));
    expect(
      tester.getSemantics(
        find.bySemanticsLabel(
          '${testL10n.partyQuietLabelGameModeAutomatic}. '
          '${testL10n.partyQuietReasonFullScreen}',
        ),
      ),
      isSemantics(
        isButton: true,
        hasToggledState: true,
        isToggled: true,
        hasTapAction: true,
        hint: testL10n.partyGameModeIndicatorTooltip,
      ),
    );

    // One click turns it off, and the paused state says why it stays off.
    await tester.tap(find.byType(UserPanelControlButton));
    await tester.pump();
    expect(c.read(gameModeStateProvider).active, isFalse);
    expect(_glyph(kGameModePausedIndicatorIcon), findsOneWidget);
    expect(_button(tester).isActive, isFalse);
    expect(
      tester.getSemantics(
        find.bySemanticsLabel(
          '${testL10n.partyQuietLabelGameModePaused}. '
          '${testL10n.partyQuietReasonPaused}',
        ),
      ),
      isSemantics(
        isButton: true,
        hasToggledState: true,
        isToggled: false,
        hasTapAction: true,
      ),
    );

    // A click on the paused state turns Game mode back on.
    await tester.tap(find.byType(UserPanelControlButton));
    await tester.pump();
    expect(c.read(gameModeStateProvider).active, isTrue);

    // The game closing ends the pause and the indicator goes.
    c.read(gameModeControllerProvider).turnOffForNow();
    c
        .read(gameModeAutoSourcesProvider.notifier)
        .setSource(GameModeSource.fullScreen, active: false);
    await tester.pump();
    expect(find.byType(UserPanelControlButton), findsNothing);
    semantics.dispose();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Do Not Disturb: moon, end time, opens the status menu', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final _RecordingActions actions = _RecordingActions();
    final DateTime ends = DateTime.now().add(const Duration(minutes: 1));
    await _pump(
      tester,
      settings: quietTestSettings(status: 'dnd', resetsAt: ends),
      actions: actions,
    );

    expect(_glyph(kDndIndicatorIcon), findsOneWidget);
    final UserPanelControlButton button = _button(tester);
    expect(button.isActive, isTrue);
    expect(button.tooltipKeybindAction, isNull);
    expect(button.tooltip, startsWith('${testL10n.statusDnd} · until '));
    expect(button.tooltip, contains(testL10n.partyQuietActionDnd));
    expect(
      tester.getSemantics(
        find.bySemanticsLabel(RegExp('^${RegExp.escape(testL10n.statusDnd)}')),
      ),
      isSemantics(
        isButton: true,
        hasToggledState: false,
        hasTapAction: true,
        hint: testL10n.partyQuietActionDnd,
      ),
    );

    await tester.tap(find.byType(UserPanelControlButton));
    await tester.pump();
    expect(actions.statusMenus, 1);
    expect(actions.streamerSettings, 0);
    semantics.dispose();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('streamer mode: broadcast glyph, opens streamer settings', (
    WidgetTester tester,
  ) async {
    final _RecordingActions actions = _RecordingActions();
    await _pump(
      tester,
      streamer: const StreamerModeState(captureAppDetected: true),
      actions: actions,
    );
    expect(_glyph(kStreamerIndicatorIcon), findsOneWidget);
    expect(_button(tester).tooltip, contains(testL10n.partyQuietLabelStreamer));
    expect(
      _button(tester).tooltip,
      contains(testL10n.partyQuietReasonStreamerAuto),
    );
    await tester.tap(find.byType(UserPanelControlButton));
    await tester.pump();
    expect(actions.streamerSettings, 1);
    expect(actions.statusMenus, 0);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Game mode wins over DND and streamer mode', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(
      tester,
      settings: quietTestSettings(status: 'dnd'),
      streamer: const StreamerModeState(manualEnabled: true),
    );
    expect(_glyph(kDndIndicatorIcon), findsOneWidget);
    c
        .read(gameModeAutoSourcesProvider.notifier)
        .setSource(GameModeSource.fullScreen, active: true);
    await tester.pump();
    expect(_glyph(kGameModeIndicatorIcon), findsOneWidget);
    expect(_glyph(kDndIndicatorIcon), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  final Finder labelText = find.byKey(
    const ValueKey<String>('quietIndicatorText'),
  );

  testWidgets('no text label in the default sidebar', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      settings: quietTestSettings(status: 'dnd'),
      desktop: true,
    );
    expect(_glyph(kDndIndicatorIcon), findsOneWidget);
    expect(labelText, findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a text label in a wide sidebar', (WidgetTester tester) async {
    await _pump(
      tester,
      settings: quietTestSettings(status: 'dnd'),
      desktop: true,
      sidebarWidth: 480,
    );
    expect(labelText, findsOneWidget);
    expect(tester.widget<Text>(labelText).data, testL10n.statusDnd);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('never a text label in the phone layout', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      settings: quietTestSettings(status: 'dnd'),
      sidebarWidth: 480,
    );
    expect(_glyph(kDndIndicatorIcon), findsOneWidget);
    expect(labelText, findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  test('text width leaves the name its room', () {
    expect(quietIndicatorTextWidth(392), isNull);
    expect(quietIndicatorTextWidth(552), 552 - kQuietIndicatorReservedWidth);
  });

  test('every state reaches 3:1 (glyph) and 4.5:1 (text) on every theme', () {
    final Map<String, FluxerColorTheme> themes = <String, FluxerColorTheme>{
      'dark': buildDarkColorTheme(),
      'dark legacy': buildDarkLegacyColorTheme(),
      'light': buildLightColorTheme(),
      'coal': buildCoalColorTheme(),
    };
    for (final MapEntry<String, FluxerColorTheme> theme in themes.entries) {
      final FluxerColorTheme colors = theme.value;
      final (Color rest, Color hovered) = gameModeIndicatorFills(colors);
      final (Color idleRest, Color idleHovered) = quietIndicatorIdleFills(
        colors,
      );
      for (final Color fill in <Color>[rest, hovered]) {
        expect(
          contrastRatioOver(gameModeGlyphColor(colors), fill),
          greaterThanOrEqualTo(kGameModeGlyphMinimumContrast),
          reason: '${theme.key}: holding glyph',
        );
      }
      for (final Color fill in <Color>[idleRest, idleHovered]) {
        expect(
          contrastRatioOver(quietIdleGlyphColor(colors), fill),
          greaterThanOrEqualTo(kGameModeGlyphMinimumContrast),
          reason: '${theme.key}: paused glyph',
        );
      }
      expect(
        contrastRatioOver(quietIndicatorTextColor(colors), idleRest),
        greaterThanOrEqualTo(kQuietIndicatorTextMinimumContrast),
        reason: '${theme.key}: text',
      );
    }
  });

  test('each kind has its own glyph', () {
    expect(
      QuietKind.values.map(quietIndicatorIcon).toSet(),
      hasLength(QuietKind.values.length),
    );
  });

  final Finder badge = find.byKey(
    const ValueKey<String>('quietIndicatorBadge'),
  );

  IconData? badgeIcon(WidgetTester tester) =>
      tester.widget<PhosphorIcon>(badge).icon;

  testWidgets('automatic and by-hand Game mode differ without hover at the '
      'default width', (WidgetTester tester) async {
    final ProviderContainer c = await _pump(tester, desktop: true);
    c
        .read(gameModeAutoSourcesProvider.notifier)
        .setSource(GameModeSource.fullScreen, active: true);
    await tester.pump();
    // No room for the text label at the default sidebar width...
    expect(labelText, findsNothing);
    // ...so the monitor badge says a full-screen game turned it on.
    expect(_glyph(kGameModeIndicatorIcon), findsOneWidget);
    expect(badgeIcon(tester), kQuietFullScreenBadgeIcon);

    // Turned on by hand: the plain glyph, no badge.
    c
        .read(gameModeAutoSourcesProvider.notifier)
        .setSource(GameModeSource.fullScreen, active: false);
    c.read(gameModeControllerProvider).turnOn();
    await tester.pump();
    expect(_glyph(kGameModeIndicatorIcon), findsOneWidget);
    expect(badge, findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('paused Game mode carries a pause badge', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester, desktop: true);
    c
        .read(gameModeAutoSourcesProvider.notifier)
        .setSource(GameModeSource.fullScreen, active: true);
    c.read(gameModeControllerProvider).turnOffForNow();
    await tester.pump();
    expect(_glyph(kGameModePausedIndicatorIcon), findsOneWidget);
    expect(badgeIcon(tester), kQuietPausedBadgeIcon);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  test('badges: paused differs from on by more than fill style', () {
    QuietLabel label(QuietKind kind, QuietReason reason) =>
        QuietLabel(kind: kind, label: '', reasonKind: reason, reason: '');
    final IconData? paused = quietIndicatorBadge(
      label(QuietKind.gameModePaused, QuietReason.paused),
    );
    expect(paused, kQuietPausedBadgeIcon);
    for (final QuietReason reason in <QuietReason>[
      QuietReason.byYou,
      QuietReason.fullScreen,
      QuietReason.inVoice,
    ]) {
      expect(
        quietIndicatorBadge(label(QuietKind.gameMode, reason)),
        isNot(paused),
        reason: reason.name,
      );
    }
    expect(
      quietIndicatorBadge(label(QuietKind.gameMode, QuietReason.inVoice)),
      kQuietInVoiceBadgeIcon,
    );
    expect(
      quietIndicatorBadge(label(QuietKind.streamer, QuietReason.streamingApp)),
      kQuietFullScreenBadgeIcon,
    );
    expect(
      quietIndicatorBadge(label(QuietKind.streamer, QuietReason.byYou)),
      isNull,
    );
    expect(
      quietIndicatorBadge(label(QuietKind.dnd, QuietReason.byYou)),
      isNull,
    );
  });
}
