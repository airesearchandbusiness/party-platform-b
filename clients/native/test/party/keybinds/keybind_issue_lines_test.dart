import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/keybinds/keybind_issue_lines.dart';
import 'package:fluxer_app/party/keybinds/keybind_issues.dart';
import 'package:fluxer_app/party/keybinds/reserved_keys.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../helpers/test_l10n.dart';

const Map<ReservedKeyOwner, String> _ownerNames = <ReservedKeyOwner, String>{
  ReservedKeyOwner.windows: 'Windows',
  ReservedKeyOwner.taskManager: 'Task Manager',
  ReservedKeyOwner.xboxGameBar: 'Xbox Game Bar',
  ReservedKeyOwner.steamOverlay: 'Steam overlay',
  ReservedKeyOwner.discordOverlay: 'Discord overlay',
  ReservedKeyOwner.nvidiaOverlay: 'NVIDIA overlay',
  ReservedKeyOwner.amdOverlay: 'AMD overlay',
  ReservedKeyOwner.macos: 'macOS',
};

const List<KeybindIssue> _oneOfEachKind = <KeybindIssue>[
  KeybindIssue(
    kind: KeybindIssueKind.sameKeys,
    otherAction: KeybindAction.voiceToggleMute,
  ),
  KeybindIssue(
    kind: KeybindIssueKind.partOfShortcut,
    otherAction: KeybindAction.navQuickSwitcher,
    otherChips: <String>['Ctrl', 'K'],
  ),
  KeybindIssue(
    kind: KeybindIssueKind.systemTakesKey,
    owner: ReservedKeyOwner.xboxGameBar,
  ),
  KeybindIssue(
    kind: KeybindIssueKind.otherAppAlsoActs,
    owner: ReservedKeyOwner.steamOverlay,
  ),
  KeybindIssue(kind: KeybindIssueKind.gameKey),
  KeybindIssue(kind: KeybindIssueKind.quickMessageKey),
];

Widget _wrap(Widget child) {
  final colorTheme = buildDarkColorTheme();
  return MaterialApp(
    locale: kTestLocale,
    localizationsDelegates: fluxerLocalizationsDelegates,
    supportedLocales: FluxerLocalizations.supportedLocales,
    theme: buildFluxerTheme(
      colorTheme: colorTheme,
      textTheme: FluxerTextTheme.fromColors(colorTheme),
      layoutTheme: FluxerLayoutTheme.scaled(),
    ),
    home: Scaffold(body: child),
  );
}

void main() {
  test('every owner has its English name', () {
    for (final ReservedKeyOwner owner in ReservedKeyOwner.values) {
      expect(reservedKeyOwnerName(testL10n, owner), _ownerNames[owner]);
    }
  });

  test('every kind has its English line', () {
    expect(
      keybindIssueText(testL10n, _oneOfEachKind[0]),
      'Conflicts with Mute',
    );
    expect(
      keybindIssueText(testL10n, _oneOfEachKind[1]),
      'Pressing Ctrl+K for ${testL10n.keybindActionToggleQuickSwitcher} also '
      'triggers this bind.',
    );
    expect(
      keybindIssueText(testL10n, _oneOfEachKind[2]),
      'Xbox Game Bar uses this key, so the bind may never fire.',
    );
    expect(
      keybindIssueText(testL10n, _oneOfEachKind[3]),
      'Steam overlay uses this key by default. In a game, pressing it also '
      'does that.',
    );
    expect(
      keybindIssueText(testL10n, _oneOfEachKind[4]),
      'Games use this key. Pressing it in a game also runs this bind.',
    );
    expect(
      keybindIssueText(testL10n, _oneOfEachKind[5]),
      testL10n.partyQuickMessageKeyRefused,
    );
  });

  test('an unassigned other bind keeps the old label', () {
    expect(
      keybindIssueText(
        testL10n,
        const KeybindIssue(kind: KeybindIssueKind.sameKeys),
      ),
      testL10n.keybindsConflictsWith(testL10n.keybindsUnassignedAction),
    );
  });

  test('each owner reads in both owner lines', () {
    for (final ReservedKeyOwner owner in ReservedKeyOwner.values) {
      expect(
        keybindIssueText(
          testL10n,
          KeybindIssue(kind: KeybindIssueKind.systemTakesKey, owner: owner),
        ),
        startsWith(_ownerNames[owner]!),
      );
      expect(
        keybindIssueText(
          testL10n,
          KeybindIssue(kind: KeybindIssueKind.otherAppAlsoActs, owner: owner),
        ),
        startsWith(_ownerNames[owner]!),
      );
    }
  });

  testWidgets('no issues render nothing', (WidgetTester tester) async {
    await tester.pumpWidget(
      _wrap(const KeybindIssueLines(issues: <KeybindIssue>[])),
    );
    expect(
      find.byWidgetPredicate(
        (Widget widget) =>
            widget is Semantics && (widget.properties.liveRegion ?? false),
      ),
      findsNothing,
    );
    expect(find.byIcon(PhosphorIconsFill.warning), findsNothing);
  });

  for (final KeybindIssue issue in _oneOfEachKind) {
    testWidgets('${issue.kind.name} shows an icon and its text in one live '
        'region', (WidgetTester tester) async {
      await tester.pumpWidget(
        _wrap(KeybindIssueLines(issues: <KeybindIssue>[issue])),
      );
      final String text = keybindIssueText(testL10n, issue);
      expect(find.text(text), findsOneWidget);
      expect(find.byIcon(PhosphorIconsFill.warning), findsOneWidget);
      final Finder live = find.byWidgetPredicate(
        (Widget widget) =>
            widget is Semantics && (widget.properties.liveRegion ?? false),
      );
      expect(live, findsOneWidget);
      expect(
        find.descendant(of: live, matching: find.text(text)),
        findsOneWidget,
      );
    });
  }

  testWidgets('several issues share one live region', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _wrap(const KeybindIssueLines(issues: _oneOfEachKind)),
    );
    final Finder live = find.byWidgetPredicate(
      (Widget widget) =>
          widget is Semantics && (widget.properties.liveRegion ?? false),
    );
    expect(live, findsOneWidget);
    expect(
      find.descendant(
        of: live,
        matching: find.byIcon(PhosphorIconsFill.warning),
      ),
      findsNWidgets(_oneOfEachKind.length),
    );
  });
}
