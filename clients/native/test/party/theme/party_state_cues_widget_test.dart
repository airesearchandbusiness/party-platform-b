// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_item.dart';
import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';
import 'package:fluxer_app/party/theme/party_readability_scope.dart';
import 'package:fluxer_app/party/theme/party_state_cues.dart';
import 'package:fluxer_dart/export.dart' show RenderSpoilers;

import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/message_item_test_overrides.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/rendered_text_test_helpers.dart';
import '../../helpers/test_l10n.dart';

const String _kText = 'hello world';

/// One database per test: some tests pump a plain row first and then the
/// row under test, and drift refuses a second database in one test.
late FluxerDatabase _database;

MessageRenderSettings _settings() => const MessageRenderSettings(
  activeGuildId: 'g1',
  renderEmbeds: false,
  renderReactions: false,
  inlineAttachmentMedia: false,
  renderSpoilers: RenderSpoilers.onClick,
  revealSpoilers: false,
  chatPreferences: ChatPreferencesState(),
  messageGroupSpacing: 16,
);

MessageItem _item({
  bool mentioned = false,
  bool jump = false,
  bool inbox = false,
}) => MessageItem(
  message: Message(
    id: '1',
    channelId: 'c1',
    authorId: '123456789012345678',
    authorName: 'Alice',
    content: _kText,
    timestamp: DateTime(2026, 1, 1, 12),
    isMentioned: mentioned,
  ),
  inboxPreviewMode: inbox,
  isJumpHighlighted: jump,
  renderSettings: _settings(),
);

Widget _app(
  Widget child, {
  bool scope = true,
  TextDirection direction = TextDirection.ltr,
}) {
  final FluxerColorTheme colors = buildDarkColorTheme();
  return ProviderScope(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(_database),
      instanceRuntimeConfigOverride(),
      ...messageItemTestProviderOverrides(),
      use12HourTimeFormatProvider.overrideWithValue(false),
    ],
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colors,
        textTheme: FluxerTextTheme.fromColors(colors),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: Directionality(
        textDirection: direction,
        child: Scaffold(
          body: scope ? PartyReadabilityScope(child: child) : child,
        ),
      ),
    ),
  );
}

/// Turns the shape cues switch on or off in the container of the app.
Future<void> _setShapeCues(WidgetTester tester, {required bool on}) async {
  ProviderScope.containerOf(
    tester.element(find.byType(Scaffold)),
  ).read(partySettingProvider(kPartyShapeCues).notifier).set(on);
  await tester.pump();
}

/// The row decoration's start bar, or null for a row without one.
BorderSide? _startBar(WidgetTester tester) {
  for (final DecoratedBox box in tester.widgetList<DecoratedBox>(
    find.descendant(
      of: find.byType(MessageItem),
      matching: find.byType(DecoratedBox),
    ),
  )) {
    final Decoration decoration = box.decoration;
    if (decoration is BoxDecoration && decoration.border is BorderDirectional) {
      return (decoration.border! as BorderDirectional).start;
    }
  }
  return null;
}

/// Where the message text starts, measured from the row's start edge.
double _textStart(WidgetTester tester, {TextDirection? direction}) {
  final Finder text = findRenderedTextContaining(_kText).first;
  final Rect row = tester.getRect(find.byType(MessageItem));
  final Rect rect = tester.getRect(text);
  return direction == TextDirection.rtl
      ? row.right - rect.right
      : rect.left - row.left;
}

Future<double> _plainTextStart(
  WidgetTester tester, {
  bool inbox = false,
  TextDirection direction = TextDirection.ltr,
}) async {
  await tester.pumpWidget(_app(_item(inbox: inbox), direction: direction));
  await tester.pump();
  expect(_startBar(tester), isNull);
  return _textStart(tester, direction: direction);
}

void main() {
  setUp(() => _database = openTestDatabase());

  messageItemTestWidgets(
    'a mention gets a 4 px bar and keeps the text where plain rows have it',
    (WidgetTester tester) async {
      final double plain = await _plainTextStart(tester);

      await tester.pumpWidget(_app(_item(mentioned: true)));
      await tester.pump();
      expect(_startBar(tester)!.width, kPartyMentionBarWidth);
      expect(_textStart(tester), plain);
    },
  );

  messageItemTestWidgets(
    'switch off: the mention bar is 2 px and the row is laid out as upstream',
    (WidgetTester tester) async {
      final double plain = await _plainTextStart(tester);

      await tester.pumpWidget(_app(_item(mentioned: true)));
      await tester.pump();
      await _setShapeCues(tester, on: false);
      expect(_startBar(tester)!.width, 2);
      // Upstream pads a barred row by 14 instead of 16.
      expect(_textStart(tester), plain - 2);
    },
  );

  messageItemTestWidgets('the jump bar is 2 px and placed alike either way', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(_item(mentioned: true, jump: true)));
    await tester.pump();
    final BorderSide on = _startBar(tester)!;
    final double onStart = _textStart(tester);
    expect(on.width, 2);

    await _setShapeCues(tester, on: false);
    final BorderSide off = _startBar(tester)!;
    expect(off.width, 2);
    expect(off.color, on.color);
    expect(_textStart(tester), onStart);
  });

  messageItemTestWidgets(
    'jumping to a mention: the text does not move while the highlight fades',
    (WidgetTester tester) async {
      final double plain = await _plainTextStart(tester);

      await tester.pumpWidget(_app(_item(mentioned: true, jump: true)));
      await tester.pump();
      expect(_textStart(tester), plain);

      await tester.pumpWidget(_app(_item(mentioned: true)));
      final Duration fade = tester
          .element(find.byType(MessageItem))
          .motion
          .slow;
      expect(fade, greaterThan(Duration.zero));
      // Every frame of the fade, then past its end (onEnd swaps the
      // AnimatedContainer for a DecoratedBox).
      for (int frame = 0; frame <= 12; frame++) {
        await tester.pump(fade ~/ 10);
        expect(_textStart(tester), plain, reason: 'frame $frame');
      }
      await tester.pumpAndSettle();
      expect(_startBar(tester)!.width, kPartyMentionBarWidth);
      expect(_textStart(tester), plain);
    },
  );

  messageItemTestWidgets(
    'inbox preview: a mention keeps the text where plain rows have it',
    (WidgetTester tester) async {
      final double plain = await _plainTextStart(tester, inbox: true);

      await tester.pumpWidget(_app(_item(mentioned: true, inbox: true)));
      await tester.pump();
      expect(_startBar(tester)!.width, kPartyMentionBarWidth);
      expect(_textStart(tester), plain);

      await _setShapeCues(tester, on: false);
      expect(_startBar(tester)!.width, 2);
      expect(_textStart(tester), plain - 1);
    },
  );

  messageItemTestWidgets(
    'right to left: the bar is on the right and the text stays put',
    (WidgetTester tester) async {
      final double plain = await _plainTextStart(
        tester,
        direction: TextDirection.rtl,
      );

      await tester.pumpWidget(
        _app(_item(mentioned: true), direction: TextDirection.rtl),
      );
      await tester.pump();
      expect(_startBar(tester)!.width, kPartyMentionBarWidth);
      final Finder barBox = find.descendant(
        of: find.byType(MessageItem),
        matching: find.byWidgetPredicate(
          (Widget widget) =>
              widget is DecoratedBox &&
              widget.decoration is BoxDecoration &&
              (widget.decoration as BoxDecoration).border is BorderDirectional,
        ),
      );
      final BoxBorder border =
          (tester.widget<DecoratedBox>(barBox).decoration as BoxDecoration)
              .border!;
      final EdgeInsets sides = border.dimensions.resolve(
        Directionality.of(tester.element(barBox)),
      );
      expect(sides.right, kPartyMentionBarWidth);
      expect(sides.left, 0);
      expect(
        Directionality.of(tester.element(findRenderedTextContaining(_kText))),
        TextDirection.rtl,
      );
      expect(_textStart(tester, direction: TextDirection.rtl), plain);
    },
  );

  messageItemTestWidgets('without a readability scope the cues are on', (
    WidgetTester tester,
  ) async {
    expect(kPartyShapeCues.defaultValue, isTrue);
    await tester.pumpWidget(_app(_item(mentioned: true), scope: false));
    await tester.pump();
    expect(_startBar(tester)!.width, kPartyMentionBarWidth);
  });
}
