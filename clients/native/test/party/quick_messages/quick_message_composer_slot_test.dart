import 'dart:ui' show Tristate;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/domain/composer_slash_command.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/channel_textarea.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/composer_input_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/composer_send_and_voice_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/voice_message_recording_controller.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/services/composer_slash_session.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_slash_commands.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice_route.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_messages/quick_message.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_composer_slot.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_picker_host.dart';
import 'package:fluxer_app/party/search_panel/search_panel_layout.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';

import '../../helpers/composer_channel_textarea_harness.dart';
import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import 'support/quick_message_fakes.dart';

const List<QuickMessage> _two = <QuickMessage>[
  QuickMessage(id: 'a', text: 'brb', keySlot: 1),
  QuickMessage(id: 'b', text: 'on my way'),
];

const Size _desktop = Size(1200, 900);

Finder get _button =>
    find.bySemanticsLabel(testL10n.partyQuickMessageButtonLabel);

TextEditingController _text(WidgetTester tester) =>
    tester.widget<TextField>(channelComposerField()).controller!;

bool _focused(WidgetTester tester) =>
    tester.widget<TextField>(channelComposerField()).focusNode!.hasFocus;

/// What the bare slots of a test inserted, as "slot: text".
final List<String> inserted = <String>[];

class _Rig {
  _Rig(this.container, this.quick, this.settingsOpened);

  final ProviderContainer container;
  final QuickMessageRig quick;
  final List<int> settingsOpened;

  void messages(List<QuickMessage> list) =>
      container.read(partySettingProvider(kQuickMessages).notifier).set(list);

  void sendAtOnce() => container
      .read(partySettingProvider(kQuickMessagePickerAction).notifier)
      .set(QuickMessagePickerAction.send);

  bool openByKey() =>
      container.read(partyQuickMessagePickerHostProvider).open();
}

Future<_Rig> _pump(
  WidgetTester tester, {
  Size size = _desktop,
  double textScale = 1,
  bool touch = false,
  List<QuickMessage> messages = _two,
  ChannelMessagePermissions? permissions,
  List<CustomKeybindEntry> binds = const <CustomKeybindEntry>[],
}) async {
  final QuickMessageRig quick = QuickMessageRig();
  final List<int> opened = <int>[];
  final ProviderContainer container = await pumpComposerChannelTextareaHarness(
    tester,
    windowSize: size,
    guildChannelPermissions: permissions,
    extraOverrides: [
      inputModalityOverride(touch: touch),
      keybindPreferencesProvider.overrideWith(
        () => FakeKeybindPreferences(binds),
      ),
      partyOpenGamingSettingsProvider.overrideWithValue(() => opened.add(1)),
      ...quick.overrides,
    ],
    home: Builder(
      builder: (BuildContext context) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: const Scaffold(
          body: Column(children: <Widget>[Spacer(), ChannelTextarea()]),
        ),
      ),
    ),
  );
  final _Rig rig = _Rig(container, quick, opened)..messages(messages);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 50));
  return rig;
}

Future<void> _open(WidgetTester tester) async {
  await tester.tap(_button);
  await _settle(tester);
}

Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  await tester.pump(const Duration(milliseconds: 400));
}

Future<void> _pick(WidgetTester tester, String text) async {
  await tester.tap(find.text(text).last);
  await _settle(tester);
}

Future<void> _release(WidgetTester tester) async {
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pump(const Duration(milliseconds: 400));
  await releaseTestWidgetTree(tester);
  debugDefaultTargetPlatformOverride = null;
}

void main() {
  setUpAll(() async {
    await EmojiRegistry.preload();
  });

  setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.windows);
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('the button needs 180 px of message box, more for larger text', () {
    expect(quickMessageButtonFits(slotWidth: 180, textScale: 1), isTrue);
    expect(quickMessageButtonFits(slotWidth: 179, textScale: 1), isFalse);
    expect(quickMessageButtonFits(slotWidth: 269, textScale: 1.5), isFalse);
    expect(quickMessageButtonFits(slotWidth: 270, textScale: 1.5), isTrue);
  });

  testWidgets('no button without messages', (WidgetTester tester) async {
    final _Rig rig = await _pump(tester, messages: const <QuickMessage>[]);
    expect(_button, findsNothing);
    rig.messages(_two);
    await tester.pump();
    expect(_button, findsOneWidget);
    await _release(tester);
  });

  testWidgets('the first message keeps the draft, the caret and focus', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester, messages: const <QuickMessage>[]);
    await tester.tap(channelComposerField());
    await tester.pump();
    await tester.enterText(channelComposerField(), 'half a draft');
    _text(tester).selection = const TextSelection.collapsed(offset: 4);
    await tester.pump();
    final Element before = tester.element(channelComposerField());

    rig.messages(_two);
    await tester.pump();

    expect(tester.element(channelComposerField()), same(before));
    expect(_text(tester).text, 'half a draft');
    expect(_text(tester).selection.baseOffset, 4);
    expect(_focused(tester), isTrue);
    await _release(tester);
  });

  testWidgets('a pick goes in at the caret, and over a selection', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester);
    await tester.tap(channelComposerField());
    await tester.enterText(channelComposerField(), 'ok then');
    _text(tester).selection = const TextSelection.collapsed(offset: 3);
    await tester.pump();

    await _open(tester);
    await _pick(tester, 'brb');
    expect(_text(tester).text, contains('ok brb'));
    expect(_text(tester).text, endsWith('then'));
    expect(_focused(tester), isTrue, reason: 'typing goes on');
    expect(rig.quick.sent, isEmpty);
    expect(readMutableChatViewModel(rig.container).sentTexts, isEmpty);

    await tester.enterText(channelComposerField(), 'say this now');
    _text(tester).selection = const TextSelection(
      baseOffset: 4,
      extentOffset: 8,
    );
    await tester.pump();
    await _open(tester);
    await _pick(tester, 'on my way');
    expect(_text(tester).text, startsWith('say on my way'));
    expect(_text(tester).text, isNot(contains('this')));
    expect(_text(tester).text, endsWith('now'));
    await _release(tester);
  });

  testWidgets('send at once leaves the draft and goes to the open chat', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester)
      ..sendAtOnce();
    await tester.enterText(channelComposerField(), 'my draft');
    await _open(tester);
    await _pick(tester, 'brb');
    expect(rig.quick.sent, <SentQuickMessage>[
      (channelId: kComposerHarnessChannelA, guildId: null, content: 'brb'),
    ]);
    expect(_text(tester).text, 'my draft');
    await _release(tester);
  });

  testWidgets('while a message is edited, a pick goes into the edit', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(tester)
      ..sendAtOnce();
    readMutableChatViewModel(rig.container).setEditing(
      message: Message(
        id: '1',
        channelId: kComposerHarnessChannelA,
        authorId: kComposerHarnessUserId,
        authorName: 'me',
        content: 'old',
        timestamp: DateTime.utc(2026),
      ),
      messageText: 'old',
    );
    await _settle(tester);
    await _open(tester);
    await _pick(tester, 'brb');
    expect(rig.quick.sent, isEmpty);
    expect(_text(tester).text, contains('brb'));
    await _release(tester);
  });

  for (final bool send in <bool>[false, true]) {
    testWidgets('a pick for a chat that changed does nothing (send: $send)', (
      WidgetTester tester,
    ) async {
      final _Rig rig = await _pump(tester);
      if (send) {
        rig.sendAtOnce();
      }
      await _open(tester);
      readMutableChatViewModel(rig.container).setComposerChannel(
        channelId: kComposerHarnessChannelB,
        messageText: 'draft-b',
      );
      await tester.pump();
      await _pick(tester, 'brb');
      expect(rig.quick.sent, isEmpty);
      expect(_text(tester).text, isNot(contains('brb')));
      await _release(tester);
    });
  }

  testWidgets('by keyboard: the key opens, arrows and Enter pick, Esc goes '
      'back to typing', (WidgetTester tester) async {
    final _Rig rig = await _pump(tester);
    await tester.tap(channelComposerField());
    await tester.pump();
    await tester.enterText(channelComposerField(), '');
    await tester.pump();

    expect(rig.openByKey(), isTrue);
    await _settle(tester);
    expect(find.text('on my way'), findsOneWidget);
    expect(rig.openByKey(), isFalse, reason: 'it is open already');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _settle(tester);
    expect(find.text('on my way'), findsNothing);
    expect(_focused(tester), isTrue);

    expect(rig.openByKey(), isTrue);
    await _settle(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.home);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await _settle(tester);
    expect(_text(tester).text.trim(), 'on my way');
    expect(_focused(tester), isTrue);
    await _release(tester);
  });

  testWidgets('the list shows the keys and leads to the settings', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(
      tester,
      binds: <CustomKeybindEntry>[
        quickBind(
          'k',
          KeybindAction.partyQuickMessage1,
          const StoredKeybindCombo(key: 'F6', code: 'F6'),
        ),
      ],
    );
    await _open(tester);
    expect(find.text('F6'), findsOneWidget);
    await _pick(tester, testL10n.partyQuickMessageEditList);
    expect(rig.settingsOpened, hasLength(1));
    expect(_text(tester).text, 'draft-a');
    await _release(tester);
  });

  testWidgets('a chat where the player cannot write opens no list', (
    WidgetTester tester,
  ) async {
    final _Rig rig = await _pump(
      tester,
      permissions: ChannelMessagePermissions.none,
    );
    expect(rig.openByKey(), isFalse);
    await _release(tester);
  });

  for (final bool touch in <bool>[true, false]) {
    for (final (double width, double scale, bool whileTyping)
        in <(double, double, bool)>[
          (400, 1, true),
          (375, 1, true),
          (360, 1, true),
          (400, 1.5, false),
          (360, 1.5, false),
          (320, 1, false),
          (320, 1.5, false),
        ]) {
      testWidgets('at $width px and ${scale}x text the button opens the list '
          '(touch: $touch)', (WidgetTester tester) async {
        if (touch) {
          debugDefaultTargetPlatformOverride = TargetPlatform.android;
        }
        final _Rig rig = await _pump(
          tester,
          size: Size(width, 800),
          textScale: scale,
          touch: touch,
        );
        expect(tester.takeException(), isNull);
        // Typed next to the button where there is room for both.
        expect(_text(tester).text, 'draft-a');
        expect(_button, whileTyping ? findsOneWidget : findsNothing);

        await tester.tap(channelComposerField());
        await tester.pump();
        final Element before = tester.element(channelComposerField());
        await tester.enterText(channelComposerField(), '');
        await tester.pump();
        expect(tester.takeException(), isNull);
        expect(_button, findsOneWidget, reason: 'there is always a way in');
        expect(tester.element(channelComposerField()), same(before));
        expect(_focused(tester), isTrue);

        await _open(tester);
        expect(tester.takeException(), isNull);
        await _pick(tester, 'on my way');
        expect(_text(tester).text, contains('on my way'));
        expect(tester.element(channelComposerField()), same(before));
        expect(_button, whileTyping ? findsOneWidget : findsNothing);

        expect(rig.openByKey(), isTrue, reason: 'the key needs no button');
        await _settle(tester);
        expect(tester.takeException(), isNull);
        expect(find.text('on my way'), findsWidgets);
        await _release(tester);
      });
    }
  }

  testWidgets('long messages are shown in full', (WidgetTester tester) async {
    const String start =
        'rotate to the north side of the map with the whole squad, then hold '
        'the bridge and wait for the ';
    await _pump(
      tester,
      size: const Size(700, 500),
      messages: const <QuickMessage>[
        QuickMessage(id: 'a', text: '${start}second circle'),
        QuickMessage(id: 'b', text: '${start}supply drop'),
      ],
    );
    await _open(tester);
    for (final String end in <String>['second circle', 'supply drop']) {
      final RenderParagraph row = tester.renderObject<RenderParagraph>(
        find.text('$start$end'),
      );
      expect(row.didExceedMaxLines, isFalse);
      expect(row.maxLines, isNull);
      expect(
        row.size.height,
        greaterThan(row.getFullHeightForCaret(const TextPosition(offset: 0))),
        reason: 'on several lines',
      );
      expect(find.bySemanticsLabel('$start$end'), findsOneWidget);
    }
    await _release(tester);
  });

  testWidgets('Tab reaches the button, named once, with its focus state', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await _pump(tester);
    bool focused() =>
        tester.getSemantics(_button).flagsCollection.isFocused ==
        Tristate.isTrue;
    expect(
      tester.getSemantics(_button).label,
      testL10n.partyQuickMessageButtonLabel,
    );
    expect(focused(), isFalse);
    FocusManager.instance.rootScope.requestFocus();
    for (int i = 0; i < 30 && !focused(); i++) {
      FocusManager.instance.primaryFocus?.nextFocus();
      await tester.pump();
    }
    expect(focused(), isTrue);
    await _release(tester);
    semantics.dispose();
  });

  group('takes no text', () {
    ComposerInputField field(WidgetTester tester) =>
        tester.widget<ComposerInputField>(find.byType(ComposerInputField));

    void expectRowsOff(WidgetTester tester) => expect(
      <(String, bool)>[
        for (final FluxerMenuItem item in tester.widgetList<FluxerMenuItem>(
          find.byType(FluxerMenuItem),
        ))
          (item.label, item.enabled),
        // The same rows on a touch screen.
        for (final FluxerBottomSheetMenuItem item
            in tester.widgetList<FluxerBottomSheetMenuItem>(
              find.byType(FluxerBottomSheetMenuItem),
            ))
          (item.label, item.enabled),
      ],
      <(String, bool)>[
        ('brb', false),
        ('on my way', false),
        (testL10n.partyQuickMessageEditList, true),
      ],
    );

    ComposerActionSlashCommand me() =>
        composerSlashCommands(testL10n).firstWhere(
              (ComposerSlashCommand command) => command.name == '/me',
            )
            as ComposerActionSlashCommand;

    testWidgets('while a command is filled in', (WidgetTester tester) async {
      final _Rig rig = await _pump(tester);
      final ComposerSlashSession slash = field(tester).slashSession
        ..start(me());
      await tester.pump();
      final String before = slash.toWireText();

      expect(rig.openByKey(), isTrue);
      await _settle(tester);
      expectRowsOff(tester);
      await _pick(tester, 'brb');
      expect(slash.isActive, isTrue);
      expect(slash.toWireText(), before);
      expect(rig.quick.sent, isEmpty);
      await _release(tester);
    });

    testWidgets('when a command starts while the list is open', (
      WidgetTester tester,
    ) async {
      await _pump(tester);
      final ComposerSlashSession slash = field(tester).slashSession;
      final TextEditingController text = field(tester).controller;
      await _open(tester);
      slash.start(me());
      await tester.pump();
      final String before = slash.toWireText();
      await _pick(tester, 'brb');
      expect(slash.isActive, isTrue);
      expect(slash.toWireText(), before);
      expect(text.text, isNot(contains('brb')));
      await _release(tester);
    });

    testWidgets('while a voice message is recorded', (
      WidgetTester tester,
    ) async {
      final _Rig rig = await _pump(
        tester,
        size: const Size(400, 800),
        touch: true,
      );
      final VoiceMessageRecordingController recording = tester
          .widget<ComposerSendAndVoiceButton>(
            find.byType(ComposerSendAndVoiceButton),
          )
          .voiceRecording;
      final TextEditingController text = field(tester).controller;
      recording.debugSetActive(value: true);
      // The message box is still fading out here.
      await tester.pump();
      expect(rig.openByKey(), isTrue);
      await _settle(tester);
      expectRowsOff(tester);
      await _pick(tester, 'brb');
      expect(text.text, 'draft-a');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _settle(tester);

      expect(rig.openByKey(), isFalse, reason: 'the message box is gone');
      recording.debugSetActive(value: false);
      await _settle(tester);
      expect(_text(tester).text, 'draft-a');
      await _release(tester);
    });
  });

  group('the key opens the list of the message box in view', () {
    Widget slot(String name, FocusNode focus, {bool active = true}) =>
        TickerMode(
          enabled: active,
          child: PartyQuickMessageComposerSlot(
            key: ValueKey<String>(name),
            channelId: kComposerHarnessChannelA,
            enabled: true,
            focusNode: focus,
            draft: ValueNotifier<TextEditingValue>(TextEditingValue.empty),
            canInsert: () => true,
            onInsert: (String text) => inserted.add('$name: $text'),
            child: Focus(focusNode: focus, child: const Text('box')),
          ),
        );

    Future<_Rig> pumpSlots(WidgetTester tester, List<Widget> slots) async {
      inserted.clear();
      final QuickMessageRig quick = QuickMessageRig();
      final ProviderContainer container =
          await pumpComposerChannelTextareaHarness(
            tester,
            windowSize: _desktop,
            extraOverrides: [
              inputModalityOverride(touch: false),
              keybindPreferencesProvider.overrideWith(
                FakeKeybindPreferences.new,
              ),
              ...quick.overrides,
            ],
            home: Scaffold(body: Column(children: slots)),
          );
      final _Rig rig = _Rig(container, quick, <int>[])..messages(_two);
      await tester.pump();
      return rig;
    }

    FocusNode node() {
      final FocusNode focus = FocusNode();
      addTearDown(focus.dispose);
      return focus;
    }

    testWidgets('not one that is off stage', (WidgetTester tester) async {
      final _Rig rig = await pumpSlots(tester, <Widget>[
        slot('hidden', node(), active: false),
      ]);
      expect(rig.openByKey(), isFalse);
      await _settle(tester);
      expect(find.text('brb'), findsNothing);
      await _release(tester);
    });

    for (final bool hiddenFirst in <bool>[true, false]) {
      testWidgets('the active one of two (hidden first: $hiddenFirst)', (
        WidgetTester tester,
      ) async {
        final Widget hidden = slot('hidden', node(), active: false);
        final Widget shown = slot('shown', node());
        final _Rig rig = await pumpSlots(tester, <Widget>[
          if (hiddenFirst) hidden,
          shown,
          if (!hiddenFirst) hidden,
        ]);
        expect(rig.openByKey(), isTrue);
        await _settle(tester);
        await _pick(tester, 'brb');
        expect(inserted, <String>['shown: brb']);
        await _release(tester);
      });
    }

    testWidgets('not one that search results cover', (
      WidgetTester tester,
    ) async {
      final ValueNotifier<double> searchWidth = ValueNotifier<double>(640);
      addTearDown(searchWidth.dispose);
      final Widget box = slot('box', node());
      final _Rig rig = await pumpSlots(tester, <Widget>[
        Expanded(
          child: ValueListenableBuilder<double>(
            valueListenable: searchWidth,
            builder: (BuildContext context, double width, _) => SizedBox(
              width: width,
              child: PartySearchPanelLayout(
                chat: Align(alignment: Alignment.bottomCenter, child: box),
                searchPanelBuilder:
                    ({
                      required bool coversChat,
                      required Widget? closeButton,
                    }) => const Text('results'),
              ),
            ),
          ),
        ),
      ]);
      await _settle(tester);
      expect(rig.openByKey(), isFalse);
      await _settle(tester);
      expect(find.text('brb'), findsNothing);

      searchWidth.value = 1000;
      await _settle(tester);
      expect(rig.openByKey(), isTrue, reason: 'the results sit beside it');
      await _settle(tester);
      expect(find.text('brb'), findsOneWidget);
      await _release(tester);
    });

    testWidgets('not one under another page', (WidgetTester tester) async {
      final _Rig rig = await pumpSlots(tester, <Widget>[slot('box', node())]);
      final NavigatorState navigator = tester.state<NavigatorState>(
        find.byType(Navigator).first,
      );
      navigator.push<void>(
        DialogRoute<void>(
          context: navigator.context,
          builder: (_) => const Center(child: Text('on top')),
        ),
      );
      await _settle(tester);
      expect(rig.openByKey(), isFalse);
      await _settle(tester);
      expect(find.text('brb'), findsNothing);

      navigator.pop();
      await _settle(tester);
      expect(rig.openByKey(), isTrue);
      await _settle(tester);
      expect(find.text('brb'), findsOneWidget);
      await _release(tester);
    });
  });

  testWidgets('a desktop composer at 150% text does not overflow', (
    WidgetTester tester,
  ) async {
    await _pump(tester, size: const Size(700, 700), textScale: 1.5);
    expect(tester.takeException(), isNull);
    await _release(tester);
  });
}
