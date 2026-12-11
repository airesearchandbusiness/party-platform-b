import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/input/domain/cheatsheet_section.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_section.dart';
import 'package:fluxer_app/features/input/presentation/keyboard_shortcuts_cheatsheet_modal.dart';
import 'package:fluxer_app/features/input/presentation/widgets/cheatsheet/section_card.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../helpers/test_l10n.dart';

class _Keybinds extends KeybindPreferences {
  _Keybinds(this._initial);

  final KeybindPreferencesState _initial;

  @override
  KeybindPreferencesState build() => _initial;
}

CustomKeybindEntry _custom(KeybindAction action, StoredKeybindCombo combo) =>
    CustomKeybindEntry(
      id: 'c-${action.name}',
      action: keybindActionId(action),
      combo: combo,
    );

/// The cheat sheet's key chips overflow with the test font (every glyph is
/// a full square), an upstream layout limit unrelated to these rows.
void _ignoreChipOverflows() {
  final FlutterExceptionHandler? previous = FlutterError.onError;
  FlutterError.onError = (FlutterErrorDetails details) {
    if (details.exception.toString().contains('RenderFlex overflowed')) {
      return;
    }
    previous?.call(details);
  };
  addTearDown(() => FlutterError.onError = previous);
}

Future<KeybindCheatsheetSectionData> _pumpVoiceSection(
  WidgetTester tester,
  KeybindPreferencesState preferences,
) async {
  _ignoreChipOverflows();
  tester.view.physicalSize = const Size(1400, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        keybindPreferencesProvider.overrideWith(() => _Keybinds(preferences)),
      ],
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: const Scaffold(
          body: SingleChildScrollView(child: KeyboardShortcutsCheatsheetBody()),
        ),
      ),
    ),
  );
  await tester.pump();
  final String title = keybindSectionLabel(
    testL10n,
    KeybindSection.voiceAndVideo,
  );
  return tester
      .widgetList<KeybindCheatsheetSectionCard>(
        find.byType(KeybindCheatsheetSectionCard),
      )
      .map((KeybindCheatsheetSectionCard card) => card.section)
      .singleWhere(
        (KeybindCheatsheetSectionData section) => section.title == title,
      );
}

List<String> _labels(KeybindCheatsheetSectionData section) => section.rows
    .map((KeybindCheatsheetRowData row) => row.label)
    .toList(growable: false);

void main() {
  final String ptt = keybindActionLabel(
    testL10n,
    KeybindAction.voicePushToTalk,
  );
  final String disconnect = keybindActionLabel(
    testL10n,
    KeybindAction.voiceDisconnect,
  );

  testWidgets('a bound push-to-talk is listed with its keys', (
    WidgetTester tester,
  ) async {
    final KeybindCheatsheetSectionData section = await _pumpVoiceSection(
      tester,
      KeybindPreferencesState(
        customKeybinds: <CustomKeybindEntry>[
          _custom(
            KeybindAction.voicePushToTalk,
            const StoredKeybindCombo(key: 'v', code: 'KeyV'),
          ),
        ],
      ),
    );
    final KeybindCheatsheetRowData row = section.rows.singleWhere(
      (KeybindCheatsheetRowData row) => row.label == ptt,
    );
    expect(row.groups, <List<String>>[
      <String>['V'],
    ]);
    expect(find.text(ptt), findsOneWidget);
  });

  testWidgets('without a bind push-to-talk is not listed', (
    WidgetTester tester,
  ) async {
    final KeybindCheatsheetSectionData section = await _pumpVoiceSection(
      tester,
      const KeybindPreferencesState(),
    );
    expect(_labels(section), isNot(contains(ptt)));
    expect(_labels(section), isNot(contains(disconnect)));
    expect(find.text(ptt), findsNothing);
  });

  testWidgets('Disconnect keeps its place; push-to-talk comes after the '
      'listed voice actions', (WidgetTester tester) async {
    final KeybindCheatsheetSectionData section = await _pumpVoiceSection(
      tester,
      KeybindPreferencesState(
        customKeybinds: <CustomKeybindEntry>[
          _custom(
            KeybindAction.voicePushToTalk,
            const StoredKeybindCombo(key: 'v', code: 'KeyV'),
          ),
          _custom(
            KeybindAction.voiceDisconnect,
            const StoredKeybindCombo(key: 'F8', code: 'F8'),
          ),
        ],
      ),
    );
    final List<String> labels = _labels(section);
    final String screenShare = keybindActionLabel(
      testL10n,
      KeybindAction.voiceToggleScreenShare,
    );
    final String soundboard = keybindActionLabel(
      testL10n,
      KeybindAction.voiceToggleSoundboard,
    );
    final String decline = keybindActionLabel(
      testL10n,
      KeybindAction.voiceDeclineCall,
    );
    expect(labels.indexOf(disconnect), labels.indexOf(screenShare) + 1);
    expect(labels.indexOf(disconnect), lessThan(labels.indexOf(soundboard)));
    expect(labels.indexOf(ptt), greaterThan(labels.indexOf(decline)));
    expect(labels.last, ptt);
  });
}
