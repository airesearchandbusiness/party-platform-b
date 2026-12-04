// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_preview.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_item.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_mention.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/messages/channel_message_stream_provider.dart';
import 'package:fluxer_app/features/chat/utils/messages/channel_message_stream.dart';
import 'package:fluxer_app/features/guilds/providers/role_providers.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/settings/providers/preferences/chat_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/theme/party_comfort_colors.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';
import 'package:fluxer_app/party/theme/party_readability_scope.dart';
import 'package:fluxer_app/shared/providers/member_role_color.dart';
import 'package:fluxer_dart/export.dart';

import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/message_item_test_overrides.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import 'support/name_site_harness.dart';

const String _kGuild = 'g1';
const String _kAuthor = '123456789012345678';
const String _kParentAuthor = '223456789012345678';

MessageRenderSettings _settings({required bool compact}) =>
    MessageRenderSettings(
      activeGuildId: _kGuild,
      renderEmbeds: false,
      renderReactions: false,
      inlineAttachmentMedia: false,
      renderSpoilers: RenderSpoilers.onClick,
      revealSpoilers: false,
      chatPreferences: const ChatPreferencesState(),
      messageGroupSpacing: 16,
      messageDisplayCompact: compact,
    );

Message _message({bool mentioned = false}) => Message(
  id: '1',
  channelId: 'c1',
  authorId: _kAuthor,
  authorName: 'Alice',
  content: 'hello world',
  timestamp: DateTime(2026, 1, 1, 12),
  isMentioned: mentioned,
);

ChatViewState _chatState(List<Message> messages) => ChatViewState(
  channelId: 'channel-1',
  messages: messages,
  replyingTo: null,
  replyMentioning: false,
  editingMessage: null,
  messageText: '',
  scrollToBottomSignal: 0,
  isLoading: false,
  isSyncingMessages: false,
  isLoadingMore: false,
  isLoadingNewer: false,
  hasMoreMessages: false,
  hasMoreNewerMessages: false,
  errorMessage: null,
);

Widget _app(
  Widget child, {
  FluxerColorTheme? colors,
  List<Override> overrides = const <Override>[],
}) {
  final FluxerColorTheme colorTheme = colors ?? coalTheme();
  return ProviderScope(
    overrides: <Override>[
      ...overrides,
      fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
      instanceRuntimeConfigOverride(),
      ...messageItemTestProviderOverrides(),
      use12HourTimeFormatProvider.overrideWithValue(false),
      memberRoleColorProvider((_kAuthor, _kGuild)).overrideWithValue(kNavyRole),
      memberRoleColorProvider((
        _kParentAuthor,
        _kGuild,
      )).overrideWithValue(kNavyRole),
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
      home: Scaffold(body: PartyReadabilityScope(child: child)),
    ),
  );
}

/// The start-bar colour of the mention highlight on the message row.
Color _mentionBarColor(WidgetTester tester) {
  for (final DecoratedBox box in tester.widgetList<DecoratedBox>(
    find.byType(DecoratedBox),
  )) {
    final Decoration decoration = box.decoration;
    if (decoration is BoxDecoration && decoration.border is BorderDirectional) {
      return (decoration.border! as BorderDirectional).start.color;
    }
  }
  throw StateError('no mention start bar found');
}

Future<void> _expectNameLiftedThenRaw(
  WidgetTester tester,
  String name, {
  double opacity = 1,
}) async {
  final Color lifted = drawnTextColor(tester, name)!;
  expect(lifted, isNot(kNavyRole.withValues(alpha: opacity)));
  expect(drawnContrast(lifted, coalChatSurface), greaterThanOrEqualTo(4.5));

  setLegibleNames(tester.element(find.byType(Scaffold)), enabled: false);
  await tester.pump();
  expect(drawnTextColor(tester, name), kNavyRole.withValues(alpha: opacity));
}

void main() {
  for (final bool compact in <bool>[false, true]) {
    final String layout = compact ? 'compact' : 'cozy';
    messageItemTestWidgets(
      'MessageItem $layout: the author name is lifted on coal, raw when off',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          _app(
            MessageItem(
              message: _message(),
              renderSettings: _settings(compact: compact),
            ),
          ),
        );
        await tester.pump();
        await _expectNameLiftedThenRaw(tester, 'Alice');
      },
    );
  }

  messageItemTestWidgets(
    'MessageItem on light: the mention bar uses the readable accent',
    (WidgetTester tester) async {
      final FluxerColorTheme light = buildLightColorTheme();
      await tester.pumpWidget(
        _app(
          MessageItem(
            message: _message(mentioned: true),
            renderSettings: _settings(compact: false),
          ),
          colors: light,
        ),
      );
      await tester.pump();

      final Color bar = _mentionBarColor(tester);
      expect(bar, partyMentionAccent(light));
      expect(bar, isNot(kPartyMentionYellow));
      expect(contrastRatio(bar, light.chatBackground), greaterThanOrEqualTo(3));
    },
  );

  messageItemTestWidgets(
    'MessageItem on light, theme as designed: the mention bar is upstream '
    'yellow',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        _app(
          MessageItem(
            message: _message(mentioned: true),
            renderSettings: _settings(compact: false),
          ),
          colors: buildLightColorTheme(),
        ),
      );
      await tester.pump();
      setContrastLevel(
        tester.element(find.byType(Scaffold)),
        PartyContrastLevel.asDesigned,
      );
      await tester.pump();

      expect(_mentionBarColor(tester), kPartyMentionYellow);
    },
  );

  testWidgets(
    'reply preview: the author name reaches 4.5:1 as drawn at 64% opacity '
    'on coal, raw when off',
    (WidgetTester tester) async {
      final Message parent = Message(
        id: 'parent-1',
        channelId: 'channel-1',
        authorId: _kParentAuthor,
        authorName: 'Navy Parent',
        content: 'hello',
        timestamp: DateTime.utc(2026),
      );
      final Message reply = Message(
        id: 'reply-1',
        channelId: 'channel-1',
        authorId: '1002',
        authorName: 'August',
        content: 'hi',
        timestamp: DateTime.utc(2026),
        type: messageTypeReply,
        replyToId: 'parent-1',
        messageReference: const MessageReference(
          channelId: 'channel-1',
          messageId: 'parent-1',
          type: MessageReferenceType.valueDefault,
        ),
      );
      await tester.pumpWidget(
        _app(
          InlineReplyPreview(
            message: reply,
            guildId: _kGuild,
            messageDisplayCompact: true,
          ),
          overrides: <Override>[
            chatViewModelProvider.overrideWithValue(
              _chatState(<Message>[parent]),
            ),
            activeGuildIdProvider.overrideWithValue(_kGuild),
            currentUserIdProvider.overrideWithValue(null),
            channelCollapseContextProvider.overrideWithValue(
              ChannelCollapseContext(
                treatSpam: true,
                currentUserId: null,
                blockedUserIds: const <String>{},
                isUserMarkedAsSpammer: (_, _) => false,
              ),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      await _expectNameLiftedThenRaw(tester, 'Navy Parent', opacity: 0.64);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    },
  );

  testWidgets('role mention: the role name is lifted on coal, raw when off', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _app(
        const RoleMention(roleId: 'r1'),
        overrides: <Override>[
          roleByIdProvider('r1').overrideWith(
            (Ref ref) => MemberRole(
              id: 'r1',
              name: 'Navy',
              color: kNavyRole.toARGB32() & 0xFFFFFF,
              position: 1,
            ),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await _expectNameLiftedThenRaw(tester, '@Navy');
  });
}
