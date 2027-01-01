import 'dart:ui' show Tristate;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/presentation/keybind_recorder.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words_settings.dart';
import 'package:fluxer_app/party/keybinds/keybind_issue_lines.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_messages/quick_message.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_binding.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_composer_slot.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_destination.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_settings.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings_page.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../settings/support/example_gaming_sections.dart';
import 'support/quick_message_fakes.dart';

const Size _desktop = Size(1400, 3200);

const Channel _raid = Channel(id: 'raid', guildId: 'guild', name: 'raid');

const String _raidLabel = '#raid in Raid Squad';

const Map<String, String> _guilds = <String, String>{
  'guild': 'Raid Squad',
  'other': 'Night Shift',
};

/// The system-wide listener of a Windows computer, running.
class _RunningShortcuts extends GlobalShortcuts {
  @override
  GlobalShortcutsState build() =>
      const GlobalShortcutsState(running: true, supported: true);
}

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  Size size = _desktop,
  double textScale = 1,
  bool keys = true,
  bool worksInGames = true,
  String? openChannel,
  Channel? channel = _raid,
  List<QuickMessage> messages = const <QuickMessage>[],
  List<CustomKeybindEntry> binds = const <CustomKeybindEntry>[],
  VoidCallback? onEscape,
}) async {
  useExampleGamingSections(
    entries: const <PartySettingsEntry>[kQuickMessagesSettingsEntry],
  );
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [
        inputModalityOverride(touch: !keys),
        dmViewModelProvider.overrideWith(_NoDms.new),
        quickMessageKeysSupportedProvider.overrideWithValue(keys),
        partyGlobalInputAvailableProvider.overrideWithValue(worksInGames),
        activeChannelIdProvider.overrideWithValue(openChannel),
        channelByIdProvider(
          'raid',
        ).overrideWith((Ref ref) => Stream<Channel?>.value(channel)),
        for (final MapEntry<String, String> guild in _guilds.entries) ...[
          channelByIdProvider('general-${guild.key}').overrideWith(
            (Ref ref) => Stream<Channel?>.value(
              Channel(
                id: 'general-${guild.key}',
                guildId: guild.key,
                name: 'general',
              ),
            ),
          ),
          guildByIdProvider(guild.key).overrideWith(
            (Ref ref) =>
                Future<Guild?>.value(Guild(id: guild.key, name: guild.value)),
          ),
        ],
        globalShortcutsProvider.overrideWith(_RunningShortcuts.new),
        keybindPreferencesProvider.overrideWith(
          () => _StoringPreferences(binds),
        ),
      ],
      child: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(size: size, textScaler: TextScaler.linear(textScale)),
          child: CallbackShortcuts(
            bindings: <ShortcutActivator, VoidCallback>{
              const SingleActivator(LogicalKeyboardKey.escape):
                  onEscape ?? () {},
            },
            child: const Scaffold(body: PartyGamingSettingsPage()),
          ),
        ),
      ),
    ),
  );
  final ProviderContainer c = ProviderScope.containerOf(
    tester.element(find.byType(PartyGamingSettingsPage)),
  );
  c.read(partySettingProvider(kQuickMessages).notifier).set(messages);
  await tester.pumpAndSettle();
  return c;
}

class _NoDms extends DmViewModel {
  @override
  DmViewState build() => const DmViewState(
    conversations: <DmConversation>[],
    friendsList: [],
    activeTab: FriendsTab.online,
    searchQuery: '',
  );
}

/// Keeps binds in memory the way the real notifier does.
class _StoringPreferences extends FakeKeybindPreferences {
  _StoringPreferences(super.initial);

  @override
  Future<void> setPrimaryCombo(
    KeybindAction action,
    StoredKeybindCombo combo,
  ) async => binds = <CustomKeybindEntry>[
    for (final CustomKeybindEntry entry in binds)
      if (entry.resolvedAction != action) entry,
    quickBind(action.name, action, combo),
  ];

  @override
  Future<void> removeCustomKeybindsForAction(KeybindAction action) async =>
      binds = <CustomKeybindEntry>[
        for (final CustomKeybindEntry entry in binds)
          if (entry.resolvedAction != action) entry,
      ];
}

List<String> _texts(ProviderContainer c) => <String>[
  for (final QuickMessage message in c.read(
    partySettingProvider(kQuickMessages),
  ))
    message.text,
];

List<QuickMessage> _list(List<String> texts) => <QuickMessage>[
  for (final String text in texts) QuickMessage(id: 'id-$text', text: text),
];

Finder get _addField => find
    .descendant(
      of: find.byType(QuickMessagesEditor),
      matching: find.byType(EditableText),
    )
    .first;

Finder _label(String label) => find.bySemanticsLabel(label);

Future<void> _add(WidgetTester tester, String text) async {
  await tester.enterText(_addField, text);
  await tester.testTextInput.receiveAction(TextInputAction.done);
  await tester.pumpAndSettle();
}

/// Whether the button [label] has the focus, as a screen reader sees it.
bool _buttonFocused(WidgetTester tester, String label) =>
    // The tooltip of a focused button carries the same text.
    _label(label).evaluate().any(
      (Element element) =>
          tester
              .getSemantics(find.byElementPredicate((e) => e == element))
              .flagsCollection
              .isFocused ==
          Tristate.isTrue,
    );

/// A warning is an icon and readable text, not a colour alone.
void _expectWarning(WidgetTester tester, String text) {
  final Finder line = find.text(text);
  expect(line, findsOneWidget);
  expect(
    find.descendant(
      of: find.ancestor(of: line, matching: find.byType(Row)).first,
      matching: find.byWidgetPredicate(
        (Widget w) => w is PhosphorIcon && w.icon == PhosphorIconsFill.warning,
      ),
    ),
    findsOneWidget,
  );
  expect(
    tester.renderObject<RenderParagraph>(line).text.style?.color,
    tester.element(line).colors.textSecondary,
  );
}

void main() {
  test('is registered after the highlight words, on every platform', () {
    expect(kQuickMessagesSettingsEntry.id, 'party-quick-messages');
    expect(kQuickMessagesSettingsEntry.platforms, kAllPartySettingsPlatforms);
    expect(
      partyGamingSettingsRegistry.indexOf(kQuickMessagesSettingsEntry),
      partyGamingSettingsRegistry.indexOf(kHighlightWordsSettingsEntry) + 1,
    );
    expect(kQuickMessagesSettingsEntry.settings, <PartySetting<Object?>>[
      kQuickMessages,
      kQuickMessagePickerAction,
      kQuickMessageDestinationMode,
    ]);
  });

  testWidgets('starts empty and adds with the button and with Enter', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester);
    expect(find.text(testL10n.partyQuickMessageNone), findsOneWidget);
    await tester.enterText(_addField, '  be  right back ');
    await tester.tap(
      find.widgetWithText(FluxerButton, testL10n.partyQuickMessageAdd),
    );
    await tester.pumpAndSettle();
    await _add(tester, 'push');
    expect(_texts(c), <String>['be right back', 'push']);
    expect(find.text(testL10n.partyQuickMessageCount(2, 20)), findsOneWidget);
    expect(tester.widget<EditableText>(_addField).controller.text, isEmpty);
    expect(
      tester.widget<EditableText>(_addField).focusNode.hasFocus,
      isTrue,
      reason: 'ready for the next one',
    );
  });

  testWidgets('says why a text is refused, until it changes', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(
      tester,
      messages: _list(<String>['push']),
    );
    await _add(tester, 'PUSH');
    final Finder error = find.text(testL10n.partyQuickMessageErrorDuplicate);
    expect(error, findsOneWidget);
    expect(
      find.ancestor(
        of: error,
        matching: find.byWidgetPredicate(
          (Widget w) => w is Semantics && (w.properties.liveRegion ?? false),
        ),
      ),
      findsOneWidget,
    );
    await tester.enterText(_addField, 'x');
    await tester.pumpAndSettle();
    expect(error, findsNothing);
    await _add(tester, '/kick');
    expect(find.text(testL10n.partyQuickMessageErrorCommand), findsOneWidget);
    await _add(tester, 'x' * 201);
    expect(
      find.text(testL10n.partyQuickMessageErrorTooLong(200)),
      findsOneWidget,
    );
    expect(_texts(c), <String>['push']);
  });

  testWidgets('warns that a ping will not be sent, and keeps the text', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(tester);
    await tester.enterText(_addField, '@everyone go');
    await tester.pumpAndSettle();
    _expectWarning(tester, testL10n.partyQuickMessagePingWarning);
    await _add(tester, '@everyone go');
    expect(_texts(c), <String>['@everyone go']);
    expect(find.text(testL10n.partyQuickMessagePingWarning), findsNothing);
  });

  testWidgets('a full list turns the field off and says why', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      messages: _list(<String>[
        for (int i = 0; i < kQuickMessagesMax; i++) 'text $i',
      ]),
    );
    expect(find.text(testL10n.partyQuickMessageErrorFull(20)), findsOneWidget);
    expect(
      tester
          .widget<FluxerButton>(
            find.widgetWithText(FluxerButton, testL10n.partyQuickMessageAdd),
          )
          .onPressed,
      isNull,
    );
  });

  testWidgets('edits in place; Esc gives up without leaving Settings', (
    WidgetTester tester,
  ) async {
    int escapes = 0;
    final ProviderContainer c = await _pump(
      tester,
      messages: _list(<String>['one', 'two']),
      onEscape: () => escapes++,
    );
    final Finder editField = find.descendant(
      of: _label(testL10n.partyQuickMessageEditField),
      matching: find.byType(EditableText),
    );
    await tester.tap(_label(testL10n.partyQuickMessageEdit('two')));
    await tester.pumpAndSettle();
    expect(tester.widget<EditableText>(editField).controller.text, 'two');
    await tester.enterText(editField, 'never');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(escapes, 0);
    expect(editField, findsNothing);
    expect(_texts(c), <String>['one', 'two']);
    expect(
      _buttonFocused(tester, testL10n.partyQuickMessageEdit('two')),
      isTrue,
    );

    await tester.tap(_label(testL10n.partyQuickMessageEdit('two')));
    await tester.pumpAndSettle();
    await tester.enterText(editField, 'ONE');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partyQuickMessageErrorDuplicate), findsOneWidget);
    await tester.enterText(editField, 'three');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(_texts(c), <String>['one', 'three']);
  });

  testWidgets('moves messages; the button in use keeps the focus', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(
      tester,
      messages: _list(<String>['one', 'two', 'three']),
    );
    await tester.tap(_label(testL10n.partyQuickMessageMoveDown('one')));
    await tester.pumpAndSettle();
    expect(_texts(c), <String>['two', 'one', 'three']);
    expect(
      _buttonFocused(tester, testL10n.partyQuickMessageMoveDown('one')),
      isTrue,
    );
    await tester.tap(_label(testL10n.partyQuickMessageMoveDown('one')));
    await tester.pumpAndSettle();
    expect(_texts(c), <String>['two', 'three', 'one']);
    expect(
      _buttonFocused(tester, testL10n.partyQuickMessageMoveUp('one')),
      isTrue,
      reason: 'down is off at the end',
    );
    // Off at the ends.
    await tester.tap(_label(testL10n.partyQuickMessageMoveUp('two')));
    await tester.pumpAndSettle();
    expect(_texts(c), <String>['two', 'three', 'one']);
  });

  testWidgets('delete hands the focus to the next row, then the field', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(
      tester,
      messages: _list(<String>['one', 'two', 'three']),
    );
    await tester.tap(_label(testL10n.partyQuickMessageDelete('two')));
    await tester.pumpAndSettle();
    expect(_texts(c), <String>['one', 'three']);
    expect(
      _buttonFocused(tester, testL10n.partyQuickMessageDelete('three')),
      isTrue,
    );
    await tester.tap(_label(testL10n.partyQuickMessageDelete('three')));
    await tester.pumpAndSettle();
    await tester.tap(_label(testL10n.partyQuickMessageDelete('one')));
    await tester.pumpAndSettle();
    expect(_texts(c), isEmpty);
    expect(tester.widget<EditableText>(_addField).focusNode.hasFocus, isTrue);
  });

  testWidgets('Tab tells a screen reader which button it is on', (
    WidgetTester tester,
  ) async {
    await _pump(tester, messages: _list(<String>['one', 'two']));
    await tester.tap(_addField);
    await tester.pumpAndSettle();
    final List<String> buttons = <String>[
      testL10n.partyQuickMessageEdit('one'),
      testL10n.partyQuickMessageMoveDown('one'),
      testL10n.partyQuickMessageDelete('one'),
      testL10n.partyQuickMessageEdit('two'),
      testL10n.partyQuickMessageMoveUp('two'),
      testL10n.partyQuickMessageDelete('two'),
    ];
    final List<String> reached = <String>[];
    for (int i = 0; i < buttons.length + 2; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      for (final String button in buttons) {
        if (_buttonFocused(tester, button)) {
          reached.add(button);
        }
      }
    }
    expect(reached, buttons);
  });

  group('where keys send', () {
    Future<void> choosePinned(WidgetTester tester) async {
      await tester.tap(find.text(testL10n.partyQuickMessageDestinationPinned));
      await tester.pumpAndSettle();
    }

    testWidgets('nowhere until chosen; the open channel can be picked', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(tester, openChannel: 'raid');
      expect(
        c.read(partySettingProvider(kQuickMessageDestinationMode)),
        QuickMessageDestinationMode.none,
      );
      final Finder use = find.text(
        testL10n.partyQuickMessagePinnedUse(_raidLabel),
      );
      expect(use, findsNothing);
      await choosePinned(tester);
      expect(find.text(testL10n.partyQuickMessagePinnedNone), findsOneWidget);
      await tester.tap(use);
      await tester.pumpAndSettle();
      expect(
        c.read(pinnedQuickMessageChannelProvider),
        const PinnedQuickMessageChannel(
          channelId: 'raid',
          guildId: 'guild',
          name: 'raid',
          guildName: 'Raid Squad',
        ),
      );
      expect(
        find.text(testL10n.partyQuickMessagePinnedCurrent(_raidLabel)),
        findsOneWidget,
      );
      expect(use, findsNothing, reason: 'it is picked already');

      await tester.tap(find.text(testL10n.partyQuickMessagePinnedClear));
      await tester.pumpAndSettle();
      expect(c.read(pinnedQuickMessageChannelProvider), isNull);
    });

    testWidgets('no channel open, nothing to pick', (
      WidgetTester tester,
    ) async {
      await _pump(tester);
      await choosePinned(tester);
      expect(find.textContaining('#'), findsNothing);
    });

    testWidgets('two channels of one name are told apart by community', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(
        tester,
        openChannel: 'general-other',
      );
      c
          .read(pinnedQuickMessageChannelProvider.notifier)
          .pin(
            const PinnedQuickMessageChannel(
              channelId: 'general-guild',
              guildId: 'guild',
              name: 'general',
            ),
          );
      await choosePinned(tester);
      expect(find.text('Sending to #general in Raid Squad'), findsOneWidget);
      await tester.tap(find.text('Use #general in Night Shift'));
      await tester.pumpAndSettle();
      expect(find.text('Sending to #general in Night Shift'), findsOneWidget);
    });

    testWidgets('a picked channel that is gone says so', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(tester, channel: null);
      c
          .read(pinnedQuickMessageChannelProvider.notifier)
          .pin(
            const PinnedQuickMessageChannel(
              channelId: 'raid',
              guildId: 'guild',
              name: 'raid',
              guildName: 'Raid Squad then',
            ),
          );
      await choosePinned(tester);
      expect(
        find.text(
          testL10n.partyQuickMessagePinnedGone('#raid in Raid Squad then'),
        ),
        findsOneWidget,
      );
    });
  });

  group('keys', () {
    Future<void> record(
      WidgetTester tester,
      int slot,
      LogicalKeyboardKey key,
    ) async {
      await tester.tap(find.byType(KeybindRecorder).at(slot - 1));
      await tester.pump();
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
    }

    testWidgets('five rows; an F-key is kept and can be cleared', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(
        tester,
        messages: _list(<String>['one']),
      );
      expect(find.byType(KeybindRecorder), findsNWidgets(5));
      await record(tester, 2, LogicalKeyboardKey.f6);
      final CustomKeybindEntry entry = c
          .read(keybindPreferencesProvider)
          .customKeybinds
          .single;
      expect(entry.resolvedAction, KeybindAction.partyQuickMessage2);
      expect(entry.combo.key, 'F6');
      expect(entry.combo.global, isTrue, reason: 'works behind a game');
      expect(
        find.text(testL10n.partyQuickMessageKeysNoMessage),
        findsOneWidget,
      );

      await tester.tap(_label(testL10n.partyQuickMessageKeyClear(2)));
      await tester.pumpAndSettle();
      expect(c.read(keybindPreferencesProvider).customKeybinds, isEmpty);
    });

    testWidgets('a bare letter is refused, not stored, and explained', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(tester);
      await record(tester, 1, LogicalKeyboardKey.keyJ);
      expect(c.read(keybindPreferencesProvider).customKeybinds, isEmpty);
      expect(find.text(testL10n.partyQuickMessageKeyRefused), findsOneWidget);
      await record(tester, 1, LogicalKeyboardKey.f6);
      expect(find.text(testL10n.partyQuickMessageKeyRefused), findsNothing);
    });

    testWidgets('a key recorded with AltGr is refused; Ctrl+Alt is kept', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(tester);
      Future<void> chord(LogicalKeyboardKey alt, String character) async {
        await tester.tap(find.byType(KeybindRecorder).first);
        await tester.pump();
        await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        await tester.sendKeyDownEvent(alt);
        await tester.sendKeyDownEvent(
          LogicalKeyboardKey.keyE,
          character: character,
        );
        await tester.sendKeyUpEvent(LogicalKeyboardKey.keyE);
        await tester.sendKeyUpEvent(alt);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        await tester.pumpAndSettle();
      }

      await chord(LogicalKeyboardKey.altRight, '€');
      expect(c.read(keybindPreferencesProvider).customKeybinds, isEmpty);
      expect(find.text(testL10n.partyQuickMessageKeyRefused), findsOneWidget);
      expect(KeybindRecorder.isRecording, isFalse);

      await chord(LogicalKeyboardKey.altLeft, '');
      expect(find.text(testL10n.partyQuickMessageKeyRefused), findsNothing);
      expect(
        c.read(keybindPreferencesProvider).customKeybinds.single.combo.code,
        'KeyE',
      );
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

    testWidgets('a message is put on a key with the list', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(
        tester,
        messages: _list(<String>['one', 'two']),
      );
      Future<void> choose(String option) async {
        await tester.tap(find.byType(FluxerSelect<String>).at(2));
        await tester.pumpAndSettle();
        await tester.tap(find.text(option).last);
        await tester.pumpAndSettle();
      }

      final FluxerSelect<String> select = tester.widget<FluxerSelect<String>>(
        find.byType(FluxerSelect<String>).at(2),
      );
      expect(
        select.items.first.label,
        testL10n.partyQuickMessageKeyMessageNone,
      );
      await choose('two');
      await tester.pumpAndSettle();
      expect(
        quickMessageForSlot(
          c.read(partySettingProvider(kQuickMessages)),
          3,
        )?.text,
        'two',
      );
      await choose(testL10n.partyQuickMessageKeyMessageNone);
      await tester.pumpAndSettle();
      expect(
        quickMessageForSlot(c.read(partySettingProvider(kQuickMessages)), 3),
        isNull,
      );
    });

    testWidgets('says when keys only work in the app', (
      WidgetTester tester,
    ) async {
      await _pump(tester, worksInGames: false);
      _expectWarning(
        tester,
        testL10n.partyQuickMessageKeysFocusedOnly(
          InstanceRuntimeConfig.defaults.productName,
        ),
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('a key that is set up but sends nowhere says so', (
      WidgetTester tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      try {
        final ProviderContainer c = await _pump(
          tester,
          binds: <CustomKeybindEntry>[
            quickBind(
              'k',
              KeybindAction.partyQuickMessage1,
              const StoredKeybindCombo(
                key: 'F6',
                code: 'F6',
                enabled: true,
                global: true,
              ),
            ),
          ],
        );
        final Finder nowhere = find.text(
          testL10n.partyQuickMessageKeysNoDestination,
        );
        final Finder works = find.text(testL10n.partyGlobalKeysBadgeWorks);
        void message({required bool onKey}) => c
            .read(partySettingProvider(kQuickMessages).notifier)
            .set(<QuickMessage>[
              QuickMessage(id: 'a', text: 'brb', keySlot: onKey ? 1 : null),
            ]);
        Future<void> choose(QuickMessageDestinationMode mode) async {
          c
              .read(partySettingProvider(kQuickMessageDestinationMode).notifier)
              .set(mode);
          await tester.pumpAndSettle();
        }

        message(onKey: false);
        await tester.pumpAndSettle();
        expect(nowhere, findsNothing, reason: 'the message is missing first');
        expect(works, findsNothing);

        message(onKey: true);
        await tester.pumpAndSettle();
        _expectWarning(tester, testL10n.partyQuickMessageKeysNoDestination);
        expect(works, findsNothing);

        await choose(QuickMessageDestinationMode.pinnedChannel);
        expect(nowhere, findsOneWidget, reason: 'nothing is picked');
        expect(works, findsNothing);
        c
            .read(pinnedQuickMessageChannelProvider.notifier)
            .pin(const PinnedQuickMessageChannel(channelId: 'dm', name: 'Al'));
        await tester.pumpAndSettle();
        expect(nowhere, findsNothing);
        expect(works, findsOneWidget);

        await choose(QuickMessageDestinationMode.currentCall);
        expect(nowhere, findsNothing);
        expect(works, findsOneWidget);
        await tester.pumpWidget(const SizedBox.shrink());
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });
  });

  testWidgets('a phone has the list but no keys', (WidgetTester tester) async {
    await _pump(
      tester,
      keys: false,
      size: const Size(320, 2400),
      textScale: 1.5,
      messages: _list(<String>['a rather long quick message to wrap', 'two']),
    );
    expect(tester.takeException(), isNull);
    expect(find.byType(QuickMessagesEditor), findsOneWidget);
    expect(find.byType(KeybindRecorder), findsNothing);
    expect(find.text(testL10n.partyQuickMessageDestinationLabel), findsNothing);
    expect(find.text(testL10n.partyQuickMessagePrivacyPhone), findsOneWidget);
  });
}
