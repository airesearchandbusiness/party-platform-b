import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words_settings.dart';
import 'package:fluxer_app/party/quick_messages/quick_message.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/settings_backup/backup_catalogue.dart';
import 'package:fluxer_app/party/settings_backup/backup_controller.dart';
import 'package:fluxer_app/party/settings_backup/backup_file_io.dart';
import 'package:fluxer_app/party/settings_backup/backup_settings_entry.dart';
import 'package:fluxer_app/party/theme/party_comfort_section.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_settings.dart';

import 'package:riverpod/src/framework.dart' show Override;
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/backup_test_support.dart';

const Size _kDesktop = Size(1400, 1000);
const Size _kPhone = Size(400, 860);
const String _kHome = 'home';
const String _kAbove = 'another control';

void _nothing() {}

final TargetPlatformVariant _windows = TargetPlatformVariant.only(
  TargetPlatform.windows,
);

/// Whether the control around [target] has the keyboard focus.
bool _hasFocus(Finder target) {
  final BuildContext? focused = FocusManager.instance.primaryFocus?.context;
  bool inside = false;
  focused?.visitAncestorElements((Element ancestor) {
    inside = target.evaluate().contains(ancestor);
    return !inside;
  });
  return inside;
}

/// Tabs until the control around [target] has the focus.
Future<void> _focus(WidgetTester tester, Finder target) async {
  for (int i = 0; i < 30; i++) {
    await _key(tester, LogicalKeyboardKey.tab);
    if (_hasFocus(target)) {
      return;
    }
  }
  fail('Tab never reached $target');
}

Future<void> _key(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  // Not pumpAndSettle: a busy button spins.
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

Finder _button(String label) => find.widgetWithText(FluxerButton, label);

bool _enabled(WidgetTester tester, String label) =>
    tester.widget<FluxerButton>(_button(label)).onPressed != null;

FluxerToast? _toast(ProviderContainer c) => c
    .read(toastProvider)
    .where((ToastEntry e) => e.isVisible)
    .lastOrNull
    ?.toast;

/// Opens the section as a page over a home screen, so a test can close it.
Future<ProviderContainer> _pump(
  WidgetTester tester,
  FakeBackupFileIo io, {
  Size size = _kDesktop,
  double textScale = 1,
  PartyBackupPersistCheck persistCheck = alwaysKept,
  PartySettingsPlatform platform = PartySettingsPlatform.desktop,
  List<PartyBackupGroup> Function()? groups,
}) async {
  // Readability is what the tests change; the section itself is last.
  debugPartyGamingSettingsOverride = const <PartySettingsEntry>[
    kPartyReadabilitySettingsEntry,
    kPartyRejoinVoiceSettingsEntry,
    kHighlightWordsSettingsEntry,
    kQuickMessagesSettingsEntry,
    kPartySettingsBackupEntry,
  ];
  debugPartySettingsPlatformOverride = platform;
  addTearDown(() {
    debugPartyGamingSettingsOverride = null;
    debugPartySettingsPlatformOverride = null;
  });
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAllTestValues);
  final GlobalKey<NavigatorState> navigator = GlobalKey<NavigatorState>();
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        ...backupOverrides(io: io, persistCheck: persistCheck, groups: groups),
        inputModalityOverride(touch: size == _kPhone),
      ],
      child: MediaQuery.fromView(
        view: tester.view,
        child: Navigator(
          key: navigator,
          onGenerateRoute: (_) => MaterialPageRoute<void>(
            builder: (_) => const Scaffold(body: Text(_kHome)),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  final ProviderContainer container = ProviderScope.containerOf(
    navigator.currentContext!,
  );
  await tester.runAsync(container.read(localSettingsStoreProvider).load);
  navigator.currentState!.push(
    MaterialPageRoute<void>(
      builder: (_) => const Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Stands for the rest of the page.
              TextButton(onPressed: _nothing, child: Text(_kAbove)),
              PartySettingsBackupSection(),
            ],
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

/// Closes the page with the section, as leaving the settings does.
Future<void> _closePage(WidgetTester tester) async {
  tester
      .state<NavigatorState>(
        find
            .ancestor(
              of: find.byType(PartySettingsBackupSection),
              matching: find.byType(Navigator),
            )
            .first,
      )
      .popUntil((Route<Object?> route) => route.isFirst);
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, String label) async {
  await tester.ensureVisible(_button(label));
  await tester.tap(_button(label));
  await tester.pumpAndSettle();
}

final String _contrastChange = testL10n.partySettingsBackupChangeValues(
  testL10n.partyReadabilityContrastStandard,
  testL10n.partyReadabilityContrastHigh,
);
final String _save = testL10n.partySettingsBackupSave;
final String _load = testL10n.partySettingsBackupLoad;
final String _undo = testL10n.partySettingsBackupUndo;
final String _apply = testL10n.partySettingsBackupApply;
final String _stop = testL10n.partySettingsBackupStopWaiting;
final Finder _preview = find.text(testL10n.partySettingsBackupPreviewTitle);

String _group(String title, int count) =>
    testL10n.partySettingsBackupGroupLabel(title, count);

/// Lets notices time out, so no timer outlives the test.
Future<void> _settleToasts(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 10));
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  late FakeBackupFileIo io;
  setUp(() {
    io = FakeBackupFileIo();
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test('the section is registered once, last, on every platform', () {
    expect(partyGamingSettingsRegistry.last, kPartySettingsBackupEntry);
    expect(
      partyGamingSettingsRegistry.where(
        (PartySettingsEntry e) => e.id == 'party-settings-backup',
      ),
      hasLength(1),
    );
    expect(kPartySettingsBackupEntry.platforms, kAllPartySettingsPlatforms);
    expect(kPartySettingsBackupEntry.isAvailable, isNull);
    expect(kPartySettingsBackupEntry.settings, isEmpty);
  });

  testWidgets('shows on the Gaming page with what the file holds', (
    WidgetTester tester,
  ) async {
    debugPartyGamingSettingsOverride = const <PartySettingsEntry>[
      kPartySettingsBackupEntry,
    ];
    addTearDown(() => debugPartyGamingSettingsOverride = null);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: backupOverrides(io: io),
        child: const Scaffold(body: PartyGamingSettingsPage()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partySettingsBackupTitle), findsOneWidget);
    expect(find.textContaining('plain text anyone can read'), findsOneWidget);
    expect(_button(_save), findsOneWidget);
    expect(_button(_load), findsOneWidget);
    expect(_button(_undo), findsNothing);
  }, variant: _windows);

  testWidgets('saves, and says so', (WidgetTester tester) async {
    final ProviderContainer c = await _pump(tester, io);
    await _tap(tester, _save);
    expect(io.savedName, 'party-settings-2026-12-22.json');
    expect(_toast(c)!.message, testL10n.partySettingsBackupSaved);
    await _settleToasts(tester);
  }, variant: _windows);

  testWidgets('loads through the preview, then offers Undo in both places', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester, io);
    setValue(c, kHighlightWords, <String>['old']);
    io.openReturns(
      backupFile(<String, Object?>{
        'party_contrast_level': 'high',
        'party_highlight_words': <String>['tank', 'x'],
        'party_rejoin_voice_on_launch': true,
        'party_from_the_future': 1,
        'party_softer_text': 'yes',
      }),
    );
    await _tap(tester, _load);
    expect(_preview, findsOneWidget);
    expect(find.textContaining('Dec 22, 2026'), findsOneWidget);
    expect(find.text(_contrastChange), findsOneWidget);
    expect(find.text('tank'), findsOneWidget);
    expect(find.text('old'), findsOneWidget);
    expect(
      find.text(testL10n.partySettingsBackupPreviewListNote),
      findsOneWidget,
    );
    for (final String line in <String>[
      testL10n.partySettingsBackupLeftOutNotUsed(1),
      testL10n.partySettingsBackupLeftOutUnreadable(1),
      testL10n.partySettingsBackupLeftOutEntries(1),
    ]) {
      expect(find.text(line), findsOneWidget);
    }
    // Joining voice starts unticked and says why.
    expect(
      <bool>[
        for (final FluxerCheckbox box in tester.widgetList<FluxerCheckbox>(
          find.byType(FluxerCheckbox),
        ))
          box.value,
      ],
      <bool>[true, false, true],
    );
    expect(
      find.textContaining('join voice by itself when it opens'),
      findsOneWidget,
    );

    await _tap(tester, _apply);
    expect(_preview, findsNothing);
    expect(valueOf(c, kPartyContrastLevel), PartyContrastLevel.high);
    expect(valueOf(c, kHighlightWords), <String>['tank']);
    expect(valueOf(c, kPartyRejoinOnLaunch), isFalse);

    final FluxerToast toast = _toast(c)!;
    expect(toast.message, testL10n.partySettingsBackupLoaded(2));
    expect(toast.displayDuration, kPartyBackupUndoNoticeDuration);
    expect(_button(_undo), findsOneWidget);
    await _tap(tester, _undo);
    expect(valueOf(c, kHighlightWords), <String>['old']);
    expect(_button(_undo), findsNothing);
    await _settleToasts(tester);
  }, variant: _windows);

  testWidgets('shows every quick message, its ping, and what keys will do', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester, io);
    setValue(c, kQuickMessages, const <QuickMessage>[
      QuickMessage(id: 'secret-id', text: 'old one'),
    ]);
    io.openReturns(
      backupFile(<String, Object?>{
        'party_quick_messages': <Object?>[
          for (int i = 1; i < kQuickMessagesMax; i++) 'message $i',
          '@everyone last one',
          '/nick me',
        ],
        'party_quick_message_picker_action': 'send',
        'party_quick_message_destination': 'currentCall',
      }),
    );
    await _tap(tester, _load);
    for (int i = 1; i < kQuickMessagesMax; i++) {
      expect(find.text('message $i'), findsOneWidget);
    }
    expect(
      find.text('@everyone last one\n${testL10n.partyQuickMessagePingWarning}'),
      findsOneWidget,
    );
    expect(find.text('old one'), findsOneWidget);
    for (final String line in <String>[
      testL10n.partySettingsBackupListAdded(kQuickMessagesMax),
      testL10n.partySettingsBackupListRemoved(1),
      testL10n.partySettingsBackupLeftOutEntries(1),
      testL10n.partySettingsBackupReviewSends,
      testL10n.partySettingsBackupChangeValues(
        testL10n.partyQuickMessagePickerActionInsert,
        testL10n.partyQuickMessagePickerActionSend,
      ),
      testL10n.partySettingsBackupChangeValues(
        testL10n.partyQuickMessageDestinationNone,
        testL10n.partyQuickMessageDestinationCall,
      ),
    ]) {
      expect(find.text(line), findsOneWidget, reason: line);
    }
    expect(find.textContaining('secret-id'), findsNothing);
    expect(_enabled(tester, _apply), isFalse);
  }, variant: _windows);

  testWidgets('Undo on the notice works after the page is closed', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester, io);
    io.openReturns(backupFile(<String, Object?>{'party_softer_text': true}));
    await _tap(tester, _load);
    await _tap(tester, _apply);
    final FluxerToast toast = _toast(c)!;
    await _closePage(tester);
    expect(find.text(_kHome), findsOneWidget);
    toast.action!.onPressed();
    await tester.pumpAndSettle();
    expect(valueOf(c, kPartySofterText), isFalse);
    await _settleToasts(tester);
  }, variant: _windows);

  testWidgets('the Undo button goes once nothing would come back', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester, io);
    io.openReturns(backupFile(<String, Object?>{'party_softer_text': true}));
    await _tap(tester, _load);
    await _tap(tester, _apply);
    expect(_button(_undo), findsOneWidget);
    setValue(c, kPartySofterText, false);
    await tester.pumpAndSettle();
    expect(_button(_undo), findsNothing);
    await _settleToasts(tester);
  }, variant: _windows);

  testWidgets('says when loaded settings did not reach storage', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(
      tester,
      io,
      persistCheck: (_) async => false,
    );
    io.openReturns(backupFile(<String, Object?>{'party_softer_text': true}));
    await _tap(tester, _load);
    await _tap(tester, _apply);
    expect(_toast(c)!.message, contains('gone after a restart'));
    expect(_toast(c)!.action, isNotNull);
    expect(find.textContaining('gone after a restart'), findsOneWidget);
    await _settleToasts(tester);
  }, variant: _windows);

  testWidgets('a bad file is explained under the buttons, live', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await _pump(tester, io);
    io.onOpen = () async => PartyBackupPickBytes(Uint8List(2));
    await _tap(tester, _load);
    final Finder error = find.textContaining('Nothing was changed.');
    expect(error, findsOneWidget);
    expect(tester.getSemantics(error), isSemantics(isLiveRegion: true));
    expect(_preview, findsNothing);
    // Closing the next file window clears it and says nothing.
    io.onOpen = () async => const PartyBackupPickCancelled();
    await _tap(tester, _load);
    expect(error, findsNothing);
    semantics.dispose();
  }, variant: _windows);

  testWidgets('a file window that never opens does not lock the section', (
    WidgetTester tester,
  ) async {
    await _pump(tester, io);
    io.onOpen = () => Completer<PartyBackupPick>().future;
    await tester.tap(_button(_load));
    await tester.pump();
    expect(_enabled(tester, _save), isFalse);
    expect(_enabled(tester, _load), isFalse);
    expect(tester.widget<FluxerButton>(_button(_load)).isLoading, isTrue);
    expect(find.text(testL10n.partySettingsBackupWaitingHint), findsOneWidget);
    await tester.tap(_button(_stop));
    await tester.pumpAndSettle();
    expect(_button(_stop), findsNothing);
    io.openReturns(backupFile(<String, Object?>{'party_softer_text': true}));
    await _tap(tester, _load);
    expect(_preview, findsOneWidget);
  }, variant: _windows);

  testWidgets('no dialog opens when the page is gone', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester, io);
    final Completer<PartyBackupPick> window = Completer<PartyBackupPick>();
    io.onOpen = () => window.future;
    await tester.tap(_button(_load));
    await tester.pump();
    await _closePage(tester);
    window.complete(
      PartyBackupPickBytes(
        backupFile(<String, Object?>{'party_softer_text': true}),
      ),
    );
    await tester.pumpAndSettle();
    expect(_preview, findsNothing);
    expect(stateOf(c).preview, isNull);
    expect(stateOf(c).busy, isFalse);
  }, variant: _windows);

  testWidgets('switching account closes the preview, not the page', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester, io);
    io.openReturns(backupFile(<String, Object?>{'party_softer_text': true}));
    await _tap(tester, _load);
    expect(_preview, findsOneWidget);
    switchAccount(c, 'user-b');
    await tester.pumpAndSettle();
    expect(_preview, findsNothing);
    expect(find.byType(PartySettingsBackupSection), findsOneWidget);
    expect(valueOf(c, kPartySofterText), isFalse);
  }, variant: _windows);

  testWidgets('every way of closing the preview leaves the page open', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester, io);
    io.openReturns(backupFile(<String, Object?>{'party_softer_text': true}));
    Future<void> check(Future<void> Function() close) async {
      await _tap(tester, _load);
      expect(_preview, findsOneWidget);
      await close();
      await tester.pumpAndSettle();
      expect(_preview, findsNothing);
      expect(find.byType(PartySettingsBackupSection), findsOneWidget);
      expect(stateOf(c).preview, isNull);
    }

    await check(() => tester.sendKeyEvent(LogicalKeyboardKey.escape));
    await check(() => tester.tapAt(const Offset(5, 5)));
    await check(() => tester.tap(_button(testL10n.cancel)));
    expect(valueOf(c, kPartySofterText), isFalse);
  }, variant: _windows);

  testWidgets('Apply needs a tick; the section buttons set them all', (
    WidgetTester tester,
  ) async {
    await _pump(tester, io);
    io.openReturns(
      backupFile(<String, Object?>{
        'party_softer_text': true,
        'party_rejoin_voice_on_launch': true,
      }),
    );
    await _tap(tester, _load);
    List<bool> ticks() => <bool>[
      for (final FluxerCheckbox box in tester.widgetList<FluxerCheckbox>(
        find.byType(FluxerCheckbox),
      ))
        box.value,
    ];
    expect(_enabled(tester, _apply), isTrue);
    await _tap(tester, testL10n.partySettingsBackupSelectNone);
    expect(ticks(), <bool>[false, false]);
    expect(_enabled(tester, _apply), isFalse);
    await _tap(tester, testL10n.partySettingsBackupSelectAll);
    expect(ticks(), <bool>[true, true]);
    expect(_enabled(tester, _apply), isTrue);
    // The reason stays, and does not deny the tick above it.
    expect(
      find.textContaining('join voice by itself when it opens'),
      findsOneWidget,
    );
    expect(find.textContaining('Not ticked'), findsNothing);
  }, variant: _windows);

  for (final (String name, Size size, PartySettingsPlatform platform)
      in <(String, Size, PartySettingsPlatform)>[
        (
          'a narrow window',
          const Size(480, 700),
          PartySettingsPlatform.desktop,
        ),
        ('a phone', _kPhone, PartySettingsPlatform.mobile),
      ]) {
    testWidgets('a load that fails says so in sight, on $name', (
      WidgetTester tester,
    ) async {
      final List<FakeBackupItem> items = <FakeBackupItem>[
        for (int i = 0; i < 14; i++) FakeBackupItem('fake_$i'),
      ];
      items.last.throwOnTrue = true;
      await _pump(
        tester,
        io,
        size: size,
        platform: platform,
        groups: () => <PartyBackupGroup>[
          for (final FakeBackupItem item in items)
            backupGroup(item.name, <PartyBackupItem>[item]),
        ],
      );
      io.openReturns(
        backupFile(<String, Object?>{
          for (final FakeBackupItem item in items) item.name: true,
        }),
      );
      await _tap(tester, _load);
      final Finder failure = find.text(
        testL10n.partySettingsBackupCouldNotApply,
      );
      expect(failure, findsNothing);
      // Twice: the player may scroll back up and try again.
      for (int attempt = 0; attempt < 2; attempt++) {
        final Finder first = find.byType(FluxerCheckbox).first;
        await tester.ensureVisible(first);
        await tester.pumpAndSettle();
        expect(failure.hitTestable(), findsNothing);
        await tester.tap(_button(_apply));
        await tester.pumpAndSettle();
        expect(failure.hitTestable(), findsOneWidget);
        expect(_button(_apply).hitTestable(), findsOneWidget);
      }
      expect(items.any((FakeBackupItem i) => i.value), isFalse);
    }, variant: _windows);
  }

  testWidgets('a file that changes nothing offers only Close', (
    WidgetTester tester,
  ) async {
    await _pump(tester, io);
    io.openReturns(
      backupFile(<String, Object?>{
        'party_softer_text': false,
        'party_from_the_future': 1,
      }),
    );
    await _tap(tester, _load);
    expect(
      find.text(testL10n.partySettingsBackupPreviewMatches),
      findsOneWidget,
    );
    expect(
      find.text(testL10n.partySettingsBackupLeftOutNotUsed(1)),
      findsOneWidget,
    );
    expect(_button(_apply), findsNothing);
    expect(_button(testL10n.partySettingsBackupSelectAll), findsNothing);
    await _tap(tester, testL10n.uiClose);
    expect(_preview, findsNothing);
    expect(find.byType(PartySettingsBackupSection), findsOneWidget);
  }, variant: _windows);

  testWidgets('works with the keyboard alone', (WidgetTester tester) async {
    final ProviderContainer c = await _pump(tester, io);
    io.openReturns(backupFile(<String, Object?>{'party_softer_text': true}));

    await _focus(tester, _button(_load));
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(_preview, findsOneWidget);

    // Enter right after the file window must not apply anything unseen.
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(_preview, findsOneWidget);
    expect(valueOf(c, kPartySofterText), isFalse);

    await _focus(tester, find.byType(FluxerCheckbox));
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pumpAndSettle();
    expect(_enabled(tester, _apply), isFalse);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pumpAndSettle();
    await _focus(tester, _button(_apply));
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(_preview, findsNothing);
    expect(valueOf(c, kPartySofterText), isTrue);
    await _settleToasts(tester);
  }, variant: _windows);

  testWidgets('the keyboard focus stays by the button that was pressed', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester, io);
    late Completer<PartyBackupPick> window;
    io.onOpen = () => (window = Completer<PartyBackupPick>()).future;

    // Cancelled: back on the button.
    await _focus(tester, _button(_load));
    await _key(tester, LogicalKeyboardKey.enter);
    expect(_enabled(tester, _load), isFalse);
    // A second Enter does not reach Stop waiting, but Tab does.
    await _key(tester, LogicalKeyboardKey.enter);
    expect(stateOf(c).busy, isTrue);
    expect(io.openCalls, 1);
    window.complete(const PartyBackupPickCancelled());
    await tester.pumpAndSettle();
    expect(_hasFocus(_button(_load)), isTrue);

    // Given up on: Stop waiting goes away with the focus on it.
    await _key(tester, LogicalKeyboardKey.enter);
    await _key(tester, LogicalKeyboardKey.tab);
    expect(_hasFocus(_button(_stop)), isTrue);
    await _key(tester, LogicalKeyboardKey.enter);
    expect(_button(_stop), findsNothing);
    expect(_hasFocus(_button(_load)), isTrue);

    // Not a settings file.
    await _key(tester, LogicalKeyboardKey.enter);
    window.complete(PartyBackupPickBytes(Uint8List(2)));
    await tester.pumpAndSettle();
    expect(_hasFocus(_button(_load)), isTrue);

    // The preview, closed and then applied.
    final Uint8List file = backupFile(<String, Object?>{
      'party_softer_text': true,
    });
    await _key(tester, LogicalKeyboardKey.enter);
    window.complete(PartyBackupPickBytes(file));
    await tester.pumpAndSettle();
    expect(_preview, findsOneWidget);
    expect(_hasFocus(find.byType(PartySettingsBackupSection)), isFalse);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(_preview, findsNothing);
    expect(_hasFocus(_button(_load)), isTrue);

    await _key(tester, LogicalKeyboardKey.enter);
    window.complete(PartyBackupPickBytes(file));
    await tester.pumpAndSettle();
    await _focus(tester, _button(_apply));
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(valueOf(c, kPartySofterText), isTrue);
    expect(_hasFocus(_button(_load)), isTrue);

    // Undo disappears once used.
    await _focus(tester, _button(_undo));
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(valueOf(c, kPartySofterText), isFalse);
    expect(_button(_undo), findsNothing);
    expect(_hasFocus(_button(_load)), isTrue);

    // Saving, too.
    await _focus(tester, _button(_save));
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(_hasFocus(_button(_save)), isTrue);
    await _settleToasts(tester);
  }, variant: _windows);

  testWidgets('the focus is not taken from where the player put it', (
    WidgetTester tester,
  ) async {
    await _pump(tester, io);
    late Completer<PartyBackupPick> window;
    io.onOpen = () => (window = Completer<PartyBackupPick>()).future;

    // Moved on while waiting.
    await _focus(tester, _button(_load));
    await _key(tester, LogicalKeyboardKey.enter);
    await _focus(tester, find.byType(TextButton));
    window.complete(const PartyBackupPickCancelled());
    await tester.pumpAndSettle();
    expect(_hasFocus(find.byType(TextButton)), isTrue);

    // Started with the mouse.
    await tester.tap(_button(_load));
    await tester.pump();
    window.complete(const PartyBackupPickCancelled());
    await tester.pumpAndSettle();
    expect(_hasFocus(find.byType(TextButton)), isTrue);
  }, variant: _windows);

  testWidgets('screen readers hear each change and each tick box as one', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await _pump(tester, io);
    io.openReturns(
      backupFile(<String, Object?>{
        'party_contrast_level': 'high',
        'party_rejoin_voice_on_launch': true,
      }),
    );
    await _tap(tester, _load);
    expect(
      find.semantics.byLabel(
        '${testL10n.partyReadabilityContrastLabel}\n$_contrastChange',
      ),
      findsOne,
    );
    expect(
      find.semantics.byLabel(_group(testL10n.partyReadabilityTitle, 1)),
      isSemantics(hasCheckedState: true, isChecked: true),
    );
    expect(
      find.semantics.byLabel(_group(testL10n.partyVoiceRejoinSectionTitle, 1)),
      isSemantics(hasCheckedState: true, isChecked: false),
    );
    semantics.dispose();
  }, variant: _windows);

  const PartySettingsPlatform desktop = PartySettingsPlatform.desktop;
  for (final (
        String name,
        Size size,
        double textScale,
        PartySettingsPlatform platform,
      )
      in <(String, Size, double, PartySettingsPlatform)>[
        ('a narrow window, text at 150%', const Size(400, 700), 1.5, desktop),
        ('a small window, text at 200%', const Size(400, 600), 2, desktop),
        ('a wide window, text at 100%', _kDesktop, 1, desktop),
        ('a wide window, text at 150%', _kDesktop, 1.5, desktop),
        ('a phone, text at 150%', _kPhone, 1.5, PartySettingsPlatform.mobile),
      ]) {
    testWidgets('fits $name', (WidgetTester tester) async {
      final ProviderContainer c = await _pump(
        tester,
        io,
        size: size,
        textScale: textScale,
        platform: platform,
      );
      setValue(c, kHighlightWords, <String>[
        for (int i = 0; i < 25; i++) 'old word number $i',
      ]);
      io.openReturns(
        backupFile(<String, Object?>{
          'party_contrast_level': 'high',
          'party_highlight_words': <String>[
            'W' * 32,
            for (int i = 0; i < 12; i++) 'new$i',
          ],
          'party_rejoin_voice_on_launch': true,
          'party_softer_text': 5,
          'party_from_the_future': 1,
        }),
      );
      await _tap(tester, _load);
      // Any overflow fails the test by itself.
      expect(_preview, findsOneWidget);
      expect(
        find.text(testL10n.partySettingsBackupListMore(3)),
        findsOneWidget,
      );
      expect(
        find.text(testL10n.partySettingsBackupListMore(15)),
        findsOneWidget,
      );
      expect(_button(_apply).hitTestable(), findsOneWidget);
      await _tap(tester, _apply);
      expect(valueOf(c, kPartyContrastLevel), PartyContrastLevel.high);
      expect(_button(_undo), findsOneWidget);
      await _settleToasts(tester);
    }, variant: _windows);
  }
}
