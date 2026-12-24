// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/limits/limit_key.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/domain/favorite_meme.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/inline_edit/message_editor.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_item.dart';
import 'package:fluxer_app/features/chat/providers/messages/inline_message_edit_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_translation_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/saved_message_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/emoji_picker_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/favorite_media_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/sticker_picker_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/interface_extras_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_chips.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../helpers/input_modality_override.dart';
import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/message_item_test_overrides.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import 'support/party_code_fakes.dart';

Message _message(String content) => Message(
  id: 'm1',
  channelId: 'c1',
  authorId: '123456789012345678',
  authorName: 'Webhook',
  webhookId: 'wh1',
  content: content,
  timestamp: DateTime.utc(2026, 1, 1, 12),
);

MessageRenderSettings _settings({bool compact = false}) =>
    MessageRenderSettings(
      activeGuildId: null,
      renderEmbeds: false,
      renderReactions: false,
      inlineAttachmentMedia: false,
      renderSpoilers: RenderSpoilers.onClick,
      revealSpoilers: false,
      chatPreferences: const ChatPreferencesState(),
      messageGroupSpacing: 16,
      messageDisplayCompact: compact,
    );

class _DoubleClickOn extends InterfaceExtrasPreferences {
  @override
  InterfaceExtrasState build() =>
      const InterfaceExtrasState(<InterfaceExtraFlag, bool>{
        InterfaceExtraFlag.messageDoubleClickActions: true,
      });
}

void main() {
  late FluxerDatabase database;
  late FakeClipboard clipboard;

  setUp(() {
    database = openTestDatabase();
    clipboard = FakeClipboard();
  });

  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    List<Override> overrides = const <Override>[],
  }) {
    final colorTheme = buildDarkColorTheme();
    return tester.pumpWidget(
      ProviderScope(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(database),
          instanceRuntimeConfigOverride(),
          ...messageItemTestProviderOverrides(),
          ...overrides,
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
          home: Scaffold(body: child),
        ),
      ),
    );
  }

  List<Override> chipOverrides({bool touch = false}) => <Override>[
    ...copyOverrides(clipboard),
    streamerModeProvider.overrideWith(FakeStreamerMode.new),
    inputModalityOverride(touch: touch),
  ];

  final Finder chip = find.descendant(
    of: find.byType(PartyCodeChips),
    matching: find.byType(FluxerTappable),
  );

  messageItemTestWidgets('cozy, compact and grouped rows have the chip', (
    WidgetTester tester,
  ) async {
    for (final bool compact in <bool>[false, true]) {
      for (final bool grouped in <bool>[false, true]) {
        await pump(
          tester,
          MessageItem(
            message: _message('code ABX-291'),
            isGrouped: grouped,
            renderSettings: _settings(compact: compact),
          ),
          overrides: chipOverrides(),
        );
        await tester.pump();
        expect(
          chip,
          findsOneWidget,
          reason: 'compact: $compact, grouped: $grouped',
        );
        await tester.pumpWidget(const SizedBox.shrink());
      }
    }
  });

  messageItemTestWidgets('previews of a message have none', (
    WidgetTester tester,
  ) async {
    await pump(
      tester,
      MessageItem(
        message: _message('code ABX-291'),
        inboxPreviewMode: true,
        renderSettings: _settings(),
      ),
      overrides: chipOverrides(),
    );
    await tester.pump();
    expect(find.byType(PartyCodeChips), findsNothing);
  });

  messageItemTestWidgets('none while the message is edited in place', (
    WidgetTester tester,
  ) async {
    await pump(
      tester,
      MessageItem(
        message: _message('code ABX-291'),
        renderSettings: _settings(),
      ),
      overrides: <Override>[
        ...chipOverrides(),
        // The editor's pickers: their joined database streams outlive a test.
        allGuildEmojisForPickerProvider.overrideWith(
          (ref) =>
              Stream<List<GuildEmojiEntry>>.value(const <GuildEmojiEntry>[]),
        ),
        allGuildStickersForPickerProvider.overrideWith(
          (ref) => Stream<List<StickerEntry>>.value(const <StickerEntry>[]),
        ),
      ],
    );
    await tester.pump();
    ProviderScope.containerOf(
      tester.element(find.byType(MessageItem)),
    ).read(inlineMessageEditProvider.notifier).start(_message('code ABX-291'));
    await tester.pump();
    expect(find.byType(InlineMessageEditor), findsOneWidget);
    expect(find.byType(PartyCodeChips), findsNothing);
  });

  messageItemTestWidgets('a plain message needs nothing new', (
    WidgetTester tester,
  ) async {
    await pump(
      tester,
      MessageItem(message: _message('gg wp'), renderSettings: _settings()),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(PartyCodeChips)), Size.zero);
  });

  messageItemTestWidgets('the chip is its own button, the message is not one', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pump(
      tester,
      MessageItem(
        message: _message('code ABX-291'),
        renderSettings: _settings(),
      ),
      overrides: chipOverrides(),
    );
    await tester.pumpAndSettle();
    final SemanticsNode button = tester.getSemantics(
      find.bySemanticsLabel('Copy ABX-291, lobby code'),
    );
    expect(button, isSemantics(isButton: true, hasTapAction: true));
    final SemanticsNode row = tester.getSemantics(
      find.bySemanticsLabel(RegExp('Webhook.*code ABX-291')),
    );
    expect(row.id, isNot(button.id));
    expect(row.flagsCollection.isButton, isFalse);
    expect(row.label, isNot(contains('Copy')));
    handle.dispose();
  });

  messageItemTestWidgets('one click copies at once with double-click reply '
      'on', (WidgetTester tester) async {
    int replies = 0;
    await pump(
      tester,
      MessageItem(
        message: _message('code ABX-291'),
        onReply: () => replies++,
        renderSettings: _settings(),
      ),
      overrides: <Override>[
        ...chipOverrides(),
        interfaceExtrasPreferencesProvider.overrideWith(_DoubleClickOn.new),
      ],
    );
    await tester.pump();
    // Two quick clicks copy twice, without waiting, and do not reply.
    await tester.tap(chip);
    expect(clipboard.writes, hasLength(1));
    await tester.pump(const Duration(milliseconds: 80));
    await tester.tap(chip);
    expect(clipboard.writes, hasLength(2));
    await tester.pump(const Duration(seconds: 1));
    expect(replies, 0);
    // The same two clicks on the text do reply: the feature is on.
    final Offset text = tester.getTopLeft(chip) - const Offset(0, 12);
    await tester.tapAt(text);
    await tester.pump(const Duration(milliseconds: 80));
    await tester.tapAt(text);
    await tester.pump(const Duration(seconds: 1));
    expect(replies, 1);
    await tester.pump(const Duration(seconds: 6));
  });

  messageItemTestWidgets('a long press on the chip opens the message menu', (
    WidgetTester tester,
  ) async {
    await pump(
      tester,
      MessageItem(
        message: _message('code ABX-291'),
        renderSettings: _settings(),
      ),
      overrides: <Override>[
        ...chipOverrides(touch: true),
        contextualGuildIdProvider.overrideWithValue(null),
        instanceFeatureEnabledProvider(
          LimitKeys.featureGlobalExpressions,
        ).overrideWithValue(false),
        isMessageSavedProvider('m1').overrideWith((ref) => Stream.value(false)),
        favoriteMemesProvider.overrideWith(
          (ref) => Stream<List<FavoriteMeme>>.value(const <FavoriteMeme>[]),
        ),
        messageTranslationAvailableProvider.overrideWith(
          (ref) => Future<bool>.value(false),
        ),
      ],
    );
    await tester.pump();
    await tester.longPress(chip);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(testL10n.chatMessageReply), findsOneWidget);
    expect(clipboard.writes, isEmpty);
  });
}
