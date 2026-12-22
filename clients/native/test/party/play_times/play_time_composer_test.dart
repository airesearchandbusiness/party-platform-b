import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/domain/composer_slash_command.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/channel_textarea.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/voice_message_recording_controller.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_panel_provider.dart';
import 'package:fluxer_app/features/chat/services/composer_slash_session.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/play_times/play_time_composer.dart';
import 'package:fluxer_app/party/play_times/play_time_picker.dart';
import 'package:fluxer_app/party/play_times/play_time_token.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';
import 'package:fluxer_app/party/play_times/play_times_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

import '../../helpers/composer_channel_textarea_harness.dart';
import '../../helpers/input_modality_override.dart';
import '../../helpers/test_l10n.dart';
import 'support/play_times_app.dart';
import 'support/play_times_support.dart';

const Size _kWide = Size(1000, 800);
const Size _kPhone = Size(400, 900);

final Finder _strip = find.byKey(
  const ValueKey<String>('party-play-time-strip'),
);
final Finder _use = find.widgetWithText(
  FluxerButton,
  testL10n.partyPlayTimeUse,
);
final Finder _dismiss = find.descendant(
  of: _strip,
  matching: find.byType(FluxerTooltip),
);

final int _tonight = unixOf(2026, 7, 15, 19);

/// The real composer.
class _Composer {
  _Composer(this.tester, this.container);

  final WidgetTester tester;
  final ProviderContainer container;

  static Future<_Composer> pump(
    WidgetTester tester, {
    FakeClock? clock,
    Size window = _kWide,
    bool touch = false,
    Widget home = const Scaffold(
      body: Align(alignment: Alignment.bottomCenter, child: ChannelTextarea()),
    ),
    List<Override> overrides = const <Override>[],
  }) async {
    final ProviderContainer container =
        await pumpComposerChannelTextareaHarness(
          tester,
          windowSize: window,
          home: home,
          extraOverrides: <Override>[
            inputModalityOverride(touch: touch),
            playTimeClockProvider.overrideWithValue(
              (clock ?? FakeClock(kTestNow)).now,
            ),
            playTimeOffsetProvider.overrideWithValue(berlinOffset),
            use12HourTimeFormatProvider.overrideWithValue(false),
            ...overrides,
          ],
        );
    return _Composer(tester, container);
  }

  EditableTextState get _editable => tester.state<EditableTextState>(
    find.descendant(
      of: channelComposerField(),
      matching: find.byType(EditableText),
    ),
  );

  TextEditingController get controller => _editable.widget.controller;
  FocusNode get focusNode => _editable.widget.focusNode;
  String get text => controller.text;

  Future<void> type(
    String text, {
    TextRange composing = TextRange.empty,
  }) async {
    if (!focusNode.hasFocus) {
      await tester.showKeyboard(channelComposerField());
    }
    tester.testTextInput.updateEditingValue(
      TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
        composing: composing,
      ),
    );
    await tester.pump(kPlayTimeSuggestionDelay);
    await tester.pumpAndSettle();
  }

  Future<void> tap(Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }
}

void main() {
  group('the suggestion line', () {
    testWidgets('waits for a pause, and changes nothing until pressed', (
      WidgetTester tester,
    ) async {
      final _Composer composer = await _Composer.pump(tester);
      await tester.showKeyboard(channelComposerField());
      const String typed = 'raid tonight at 9 who is in';
      await composer.type('raid tonight at 9');
      expect(_strip, findsOneWidget);
      expect(find.text('Today, 21:00'), findsOneWidget);
      await composer.type(typed);
      expect(composer.text, typed);

      await composer.tap(_use);
      final String token = playTimeInlineToken(_tonight);
      expect(composer.text, 'raid $token who is in');
      expect(
        composer.controller.selection,
        TextSelection.collapsed(offset: 'raid $token'.length),
      );
      expect(composer.focusNode.hasFocus, isTrue);
      expect(_strip, findsNothing);
      expect(
        readMutableChatViewModel(composer.container).state.messageText,
        'raid $token who is in',
        reason: 'the draft follows',
      );
    });

    testWidgets('does not appear before the pause', (
      WidgetTester tester,
    ) async {
      await _Composer.pump(tester);
      await tester.enterText(channelComposerField(), 'tonight at 9');
      await tester.pump(
        kPlayTimeSuggestionDelay - const Duration(milliseconds: 1),
      );
      expect(_strip, findsNothing);
      await tester.pump(const Duration(milliseconds: 1));
      await tester.pump();
      expect(_strip, findsOneWidget);
    });

    testWidgets('what is sent is the token', (WidgetTester tester) async {
      final _Composer composer = await _Composer.pump(tester);
      await composer.type('tonight at 9');
      await composer.tap(_use);
      // No menu opens after the token, so Enter sends.
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(readMutableChatViewModel(composer.container).sentTexts, <String>[
        playTimeInlineToken(_tonight),
      ]);
    });

    testWidgets('goes at once when the words change', (
      WidgetTester tester,
    ) async {
      final _Composer composer = await _Composer.pump(tester);
      await composer.type('tonight at 9');
      tester.testTextInput.enterText('tonight at');
      await tester.pump();
      await tester.pump();
      expect(_strip, findsNothing);
      await tester.pumpAndSettle(kPlayTimeSuggestionDelay);
      expect(composer.text, 'tonight at');
    });

    testWidgets('goes at once when an input method continues the phrase', (
      WidgetTester tester,
    ) async {
      final _Composer composer = await _Composer.pump(tester);
      await composer.type('tomorrow 9:30');
      expect(_strip, findsOneWidget);
      // The keyboard keeps the word open, so no new lookup comes.
      await composer.type(
        'tomorrow 9:30pm',
        composing: const TextRange(start: 13, end: 15),
      );
      await tester.pump(const Duration(seconds: 5));
      expect(_strip, findsNothing);
      expect(composer.text, 'tomorrow 9:30pm');
      // The word ends.
      await composer.type('tomorrow 9:30pm ');
      await composer.tap(_use);
      expect(
        composer.text,
        '${playTimeInlineToken(unixOf(2026, 7, 16, 19, 30))} ',
      );
    });

    testWidgets('goes at once when the field is left within the pause', (
      WidgetTester tester,
    ) async {
      final _Composer composer = await _Composer.pump(tester);
      await composer.type('tonight at 9');
      expect(_strip, findsOneWidget);
      tester.testTextInput.enterText('tonight at 9:30');
      await tester.pump(const Duration(milliseconds: 100));
      expect(_strip, findsNothing, reason: 'it said 21:00');
      composer.focusNode.unfocus();
      await tester.pump(const Duration(seconds: 5));
      expect(_strip, findsNothing);
      expect(composer.text, 'tonight at 9:30');
    });

    testWidgets('a press in the same frame as more typing changes nothing', (
      WidgetTester tester,
    ) async {
      final _Composer composer = await _Composer.pump(tester);
      await composer.type('tonight at 9');
      final VoidCallback use = tester.widget<FluxerButton>(_use).onPressed!;
      tester.testTextInput.enterText('tonight at 9:30');
      use();
      await tester.pumpAndSettle();
      expect(composer.text, 'tonight at 9:30');
      await tester.pump(kPlayTimeSuggestionDelay);
      await tester.pumpAndSettle();
      expect(find.text('Today, 21:30'), findsOneWidget);
    });

    testWidgets('a line that got old shows the new time before using it', (
      WidgetTester tester,
    ) async {
      final FakeClock clock = FakeClock(kTestNow);
      final _Composer composer = await _Composer.pump(tester, clock: clock);
      await composer.type('in 30 min');
      expect(find.text('Today, 14:30'), findsOneWidget);
      clock.advance(const Duration(minutes: 10));
      await composer.tap(_use);
      expect(composer.text, 'in 30 min');
      expect(find.text('Today, 14:40'), findsOneWidget);
      // A minute that ticks over under the pointer does not cost a press.
      clock.advance(const Duration(seconds: 1));
      await composer.tap(_use);
      expect(composer.text, playTimeInlineToken(unixOf(2026, 7, 15, 12, 40)));
    });

    testWidgets('a press after the time passed changes nothing', (
      WidgetTester tester,
    ) async {
      final FakeClock clock = FakeClock(kTestNow);
      final _Composer composer = await _Composer.pump(tester, clock: clock);
      await composer.type('today at 14:05');
      expect(_strip, findsOneWidget);
      clock.advance(const Duration(minutes: 6));
      await composer.tap(_use);
      expect(composer.text, 'today at 14:05');
      expect(_strip, findsNothing);
    });

    testWidgets('dismissed words stay dismissed until the text is cleared', (
      WidgetTester tester,
    ) async {
      final _Composer composer = await _Composer.pump(tester);
      await composer.type('tonight at 9');
      await composer.tap(_dismiss.last);
      expect(_strip, findsNothing);
      expect(composer.text, 'tonight at 9');
      expect(composer.focusNode.hasFocus, isTrue);
      await composer.type('tonight at 9 ok');
      expect(_strip, findsNothing);
      await composer.type('tonight at 9 or tonight at 10');
      expect(_strip, findsOneWidget, reason: 'other words');
      await composer.type('');
      await composer.type('tonight at 9');
      expect(_strip, findsOneWidget);
    });

    testWidgets('another channel starts over', (WidgetTester tester) async {
      final _Composer composer = await _Composer.pump(tester);
      await composer.type('tonight at 9');
      expect(_strip, findsOneWidget);
      readMutableChatViewModel(composer.container).setComposerChannel(
        channelId: kComposerHarnessChannelB,
        messageText: 'draft-b',
      );
      await tester.pumpAndSettle();
      expect(_strip, findsNothing);
      expect(composer.text, 'draft-b');
    });

    testWidgets('off in settings, while composing and while selecting', (
      WidgetTester tester,
    ) async {
      final _Composer composer = await _Composer.pump(tester);
      await composer.type(
        'tonight at 9',
        composing: const TextRange(start: 11, end: 12),
      );
      expect(_strip, findsNothing, reason: 'an input method is at work');
      await composer.type('tonight at 9 ');
      expect(_strip, findsOneWidget);

      composer.controller.selection = const TextSelection(
        baseOffset: 0,
        extentOffset: 7,
      );
      await tester.pump(kPlayTimeSuggestionDelay);
      await tester.pumpAndSettle();
      expect(_strip, findsNothing);

      composer.container
          .read(partySettingProvider(kPlayTimeSuggestions).notifier)
          .set(false);
      await composer.type('tonight at 10');
      expect(_strip, findsNothing);
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('Tab reaches it, and Enter still sends from the field', (
      WidgetTester tester,
    ) async {
      final _Composer composer = await _Composer.pump(tester);
      await composer.type('tonight at 9');
      bool onButton() =>
          FocusManager.instance.primaryFocus?.context
                  ?.findAncestorWidgetOfExactType<PartyPlayTimeComposer>() !=
              null &&
          !composer.focusNode.hasFocus;
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      for (int i = 0; i < 6 && !onButton(); i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
      }
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      expect(onButton(), isTrue);

      composer.focusNode.requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(readMutableChatViewModel(composer.container).sentTexts, <String>[
        'tonight at 9',
      ]);
    });

    testWidgets('is announced once per phrase', (WidgetTester tester) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      final _Composer composer = await _Composer.pump(tester);
      final Finder line = find.bySemanticsLabel(RegExp('^Time found'));
      await composer.type('tonight at 9');
      expect(tester.getSemantics(line), isSemantics(isLiveRegion: true));
      expect(tester.getSemantics(line).label, contains('Wednesday'));
      await composer.type('tonight at');
      await composer.type('tonight at 9');
      expect(tester.getSemantics(line), isSemantics(isLiveRegion: false));
      semantics.dispose();
    });

    testWidgets('editing a message on a phone layout', (
      WidgetTester tester,
    ) async {
      final _Composer composer = await _Composer.pump(
        tester,
        window: _kPhone,
        touch: true,
      );
      await composer.type('tomorrow 20:30');
      expect(_strip, findsOneWidget);
      expect(tester.takeException(), isNull);
      await composer.tap(_use);
      expect(composer.text, playTimeInlineToken(unixOf(2026, 7, 16, 18, 30)));
    });

    testWidgets('leaves the composer exactly as it is without a phrase', (
      WidgetTester tester,
    ) async {
      final _Composer composer = await _Composer.pump(tester, window: _kPhone);
      final Finder field = find.byType(ChannelTextarea);
      final Rect before = tester.getRect(field);
      final Rect inputBefore = tester.getRect(channelComposerField());
      await composer.type('tonight at 9');
      expect(
        tester.getRect(field).height,
        before.height + playTimeStripExtent(TextScaler.noScaling, touch: true),
      );
      await composer.type('hello');
      expect(tester.getRect(field), before);
      expect(tester.getRect(channelComposerField()), inputBefore);
    });

    for (final double scale in <double>[1, 1.5]) {
      testWidgets('a short window at ${scale}x keeps the room', (
        WidgetTester tester,
      ) async {
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final _Composer composer = await _Composer.pump(
          tester,
          window: const Size(400, 420),
        );
        await composer.type('tonight at 9');
        expect(_strip, findsNothing);
        expect(tester.takeException(), isNull);
      });

      testWidgets('one line at ${scale}x in a narrow window', (
        WidgetTester tester,
      ) async {
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final _Composer composer = await _Composer.pump(
          tester,
          window: const Size(400, 700),
        );
        await composer.type('tonight at 9');
        expect(_strip, findsOneWidget);
        expect(tester.takeException(), isNull);
        expect(
          tester.getSize(_strip).height,
          playTimeStripExtent(TextScaler.linear(scale), touch: true),
        );
      });
    }
  });

  group('inserting a picked time', () {
    Future<void> pick(WidgetTester tester) async {
      await tester.enterText(
        find.descendant(
          of: find.byType(FluxerInput),
          matching: find.byType(TextField),
        ),
        '21:00',
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(FluxerButton, testL10n.partyPlayTimeInsertButton),
      );
      await tester.pumpAndSettle();
    }

    final String token = playTimeToken(_tonight);

    testWidgets('from the plus menu, over the selection', (
      WidgetTester tester,
    ) async {
      final _Composer composer = await _Composer.pump(tester);
      await composer.type('raid here please');
      composer.controller.selection = const TextSelection(
        baseOffset: 5,
        extentOffset: 9,
      );
      await composer.tap(
        find.byWidgetPredicate(
          (Widget widget) =>
              widget is FluxerTooltip &&
              widget.message == testL10n.composerPlusMenuOpen,
        ),
      );
      await composer.tap(find.text(testL10n.partyPlayTimeInsert));
      expect(find.text(testL10n.partyPlayTimePickerTitle), findsOneWidget);
      await pick(tester);
      expect(composer.text, 'raid $token please');
      expect(composer.focusNode.hasFocus, isTrue);
      await tester.pump(const Duration(seconds: 1));
    });

    for (final bool touch in <bool>[false, true]) {
      testWidgets('from the menu of a narrow desktop window, touch $touch', (
        WidgetTester tester,
      ) async {
        final _Composer composer = await _Composer.pump(
          tester,
          window: _kPhone,
          touch: touch,
        );
        await composer.type('raid');
        await composer.tap(
          touch
              ? find.byKey(const ValueKey<String>('mobile-composer-attach'))
              : find.byWidgetPredicate(
                  (Widget widget) =>
                      widget is FluxerTooltip &&
                      widget.message == testL10n.composerPlusMenuOpen,
                ),
        );
        expect(
          find.text(testL10n.chatAttachmentSourceGallery),
          touch ? findsOneWidget : findsNothing,
        );
        await composer.tap(find.text(testL10n.partyPlayTimeInsert));
        await pick(tester);
        expect(composer.text, 'raid $token');
        await tester.pump(const Duration(seconds: 1));
      }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
    }

    testWidgets('spaces only where a word touches', (
      WidgetTester tester,
    ) async {
      final _Composer composer = await _Composer.pump(tester);
      VoidCallback open() =>
          partyPlayTimePickerOpener(tester.element(channelComposerField()))!;
      await composer.type('raidtoday');
      composer.controller.selection = const TextSelection.collapsed(offset: 4);
      open()();
      await tester.pumpAndSettle();
      await pick(tester);
      expect(composer.text, 'raid $token today');

      await composer.type('');
      open()();
      await tester.pumpAndSettle();
      await pick(tester);
      expect(composer.text, token);
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('nothing after a channel change', (WidgetTester tester) async {
      final _Composer composer = await _Composer.pump(tester);
      partyPlayTimePickerOpener(tester.element(channelComposerField()))!();
      await tester.pumpAndSettle();
      readMutableChatViewModel(composer.container).setComposerChannel(
        channelId: kComposerHarnessChannelB,
        messageText: 'draft-b',
      );
      await tester.pumpAndSettle();
      await pick(tester);
      expect(composer.text, 'draft-b');
    });

    testWidgets('a request from the phone panel is taken once', (
      WidgetTester tester,
    ) async {
      final _Composer composer = await _Composer.pump(
        tester,
        window: _kPhone,
        touch: true,
        home: const Scaffold(
          body: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[PartyPlayTimeAttachButton(), ChannelTextarea()],
          ),
        ),
      );
      composer.container.read(attachmentPanelProvider.notifier).open();
      await tester.pumpAndSettle();
      expect(
        tester.getSize(find.byType(PartyPlayTimeAttachButton)).shortestSide,
        greaterThanOrEqualTo(40),
      );
      await composer.tap(find.byType(PartyPlayTimeAttachButton));
      expect(composer.container.read(attachmentPanelProvider), isFalse);
      expect(find.text(testL10n.partyPlayTimePickerTitle), findsOneWidget);
      expect(composer.container.read(playTimePickerRequestProvider), isNull);
      await pick(tester);
      expect(find.text(testL10n.partyPlayTimePickerTitle), findsNothing);
      expect(composer.text, contains(token));
      await tester.pump(const Duration(seconds: 1));
    });

    test('a request is dropped when the channel changes', () {
      final ProviderContainer container = ProviderContainer(
        overrides: [
          chatViewModelProvider.overrideWith(MutableChatViewModel.new),
        ],
      );
      addTearDown(container.dispose);
      container.listen(playTimePickerRequestProvider, (_, _) {});
      final PlayTimePickerRequest request = container.read(
        playTimePickerRequestProvider.notifier,
      )..request(kComposerHarnessChannelA);
      expect(request.take(kComposerHarnessChannelB), isFalse);
      readMutableChatViewModel(container).setComposerChannel(
        channelId: kComposerHarnessChannelB,
        messageText: '',
      );
      container.read(chatViewModelProvider);
      expect(container.read(playTimePickerRequestProvider), isNull);
      expect(request.take(kComposerHarnessChannelA), isFalse);
    });
  });

  group('when something else has the input', () {
    late ComposerSlashSession slash;
    late VoiceMessageRecordingController voice;
    late TextEditingController controller;

    Future<void> pump(WidgetTester tester, {bool enabled = true}) async {
      setTestWindow(tester);
      slash = ComposerSlashSession();
      controller = TextEditingController();
      addTearDown(slash.dispose);
      addTearDown(controller.dispose);
      await pumpPlayTimes(
        tester,
        _Bare(
          controller: controller,
          slash: slash,
          enabled: enabled,
          onVoice: (VoiceMessageRecordingController created) => voice = created,
        ),
        clock: FakeClock(kTestNow),
      );
    }

    Future<void> type(WidgetTester tester, String text) async {
      await tester.enterText(find.byType(TextField), text);
      await tester.pump(kPlayTimeSuggestionDelay);
      await tester.pumpAndSettle();
    }

    VoidCallback opener(WidgetTester tester) =>
        partyPlayTimePickerOpener(tester.element(find.byType(TextField)))!;

    for (final (String name, void Function(WidgetTester tester) change)
        in <(String, void Function(WidgetTester))>[
          (
            'sending is disabled',
            (WidgetTester tester) => tester
                .state<_BareState>(find.byType(_Bare))
                .enable(value: false),
          ),
          (
            'a slash command starts',
            (WidgetTester _) => slash.start(
              const ComposerActionSlashCommand(name: '/kick', description: 'd'),
            ),
          ),
          (
            'a voice message starts',
            (WidgetTester _) => voice.debugSetActive(value: true),
          ),
        ]) {
      testWidgets('nothing is inserted when $name with the picker open', (
        WidgetTester tester,
      ) async {
        await pump(tester);
        await type(tester, 'raid ');
        opener(tester)();
        await tester.pumpAndSettle();
        await tester.enterText(
          find.descendant(
            of: find.byType(FluxerInput),
            matching: find.byType(TextField),
          ),
          '21:00',
        );
        await tester.pumpAndSettle();
        change(tester);
        await tester.pumpAndSettle();
        await tester.tap(
          find.widgetWithText(FluxerButton, testL10n.partyPlayTimeInsertButton),
        );
        await tester.pumpAndSettle();
        expect(find.text(testL10n.partyPlayTimePickerTitle), findsNothing);
        expect(controller.text, 'raid ');
      });
    }

    testWidgets('a slash command', (WidgetTester tester) async {
      await pump(tester);
      await type(tester, 'tonight at 9');
      expect(_strip, findsOneWidget);
      slash.start(
        const ComposerActionSlashCommand(name: '/kick', description: 'd'),
      );
      await tester.pumpAndSettle();
      expect(_strip, findsNothing);
      opener(tester)();
      await tester.pumpAndSettle();
      expect(find.text(testL10n.partyPlayTimePickerTitle), findsNothing);
      slash.clear();
      await tester.pump(kPlayTimeSuggestionDelay);
      await tester.pumpAndSettle();
      expect(_strip, findsOneWidget);
    });

    testWidgets('a voice message', (WidgetTester tester) async {
      await pump(tester);
      await type(tester, 'tonight at 9');
      voice.debugSetActive(value: true);
      await tester.pumpAndSettle();
      expect(_strip, findsNothing);
      voice.debugSetActive(value: false);
      await tester.pump(kPlayTimeSuggestionDelay);
      await tester.pumpAndSettle();
      expect(_strip, findsOneWidget);
    });

    testWidgets('no permission to write', (WidgetTester tester) async {
      await pump(tester, enabled: false);
      await type(tester, 'tonight at 9');
      expect(_strip, findsNothing);
      opener(tester)();
      await tester.pumpAndSettle();
      expect(find.text(testL10n.partyPlayTimePickerTitle), findsNothing);
    });
  });

  test('the line is as high as its button, or its text', () {
    expect(playTimeStripExtent(TextScaler.noScaling, touch: false), 40);
    expect(playTimeStripExtent(TextScaler.noScaling, touch: true), 48);
    expect(
      playTimeStripExtent(const TextScaler.linear(3), touch: false),
      greaterThan(63),
    );
    expect(kPlayTimeStripMinimumWindowHeight, greaterThan(420));
  });
}

/// The wrapper around a plain field.
class _Bare extends ConsumerStatefulWidget {
  const _Bare({
    required this.controller,
    required this.slash,
    required this.enabled,
    required this.onVoice,
  });

  final TextEditingController controller;
  final ComposerSlashSession slash;
  final bool enabled;
  final ValueChanged<VoiceMessageRecordingController> onVoice;

  @override
  ConsumerState<_Bare> createState() => _BareState();
}

class _BareState extends ConsumerState<_Bare> {
  final FocusNode _focusNode = FocusNode();
  late final VoiceMessageRecordingController _voice;
  late bool _enabled = widget.enabled;

  void enable({required bool value}) => setState(() => _enabled = value);

  @override
  void initState() {
    super.initState();
    _voice = VoiceMessageRecordingController(ref: ref, onPrepareUi: () {});
    widget.onVoice(_voice);
  }

  @override
  void dispose() {
    _voice.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PartyPlayTimeComposer(
    channelId: 'c1',
    controller: widget.controller,
    focusNode: _focusNode,
    enabled: _enabled,
    slashSession: widget.slash,
    voiceRecording: _voice,
    maxHeight: double.infinity,
    builder: (double _) =>
        TextField(controller: widget.controller, focusNode: _focusNode),
  );
}
