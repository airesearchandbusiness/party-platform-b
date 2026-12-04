import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_list_typing_indicator.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/typing_indicator_bar.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/theme/party_readability_scope.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/providers/member_role_color.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import 'support/name_site_harness.dart';

const String _kTyper = '123456789012345678';
const String _kGuild = 'g1';
const String _kName = 'Navy Typer';

class _DefaultAppearance extends AppearancePreferences {
  @override
  AppearancePreferencesState build() => const AppearancePreferencesState();
}

const ChatViewState _chatState = ChatViewState(
  channelId: 'c1',
  messages: <Message>[],
  replyingTo: null,
  replyMentioning: true,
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

ProviderContainer _container() {
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
      chatViewModelProvider.overrideWithValue(_chatState),
      currentUserIdProvider.overrideWithValue('me'),
      contextualGuildIdProvider.overrideWithValue(_kGuild),
      blockedUserIdsProvider.overrideWithValue(const <String>{}),
      appearancePreferencesProvider.overrideWith(_DefaultAppearance.new),
      guildUserDisplayProvider((_kTyper, _kGuild)).overrideWith(
        (Ref ref) => const AsyncValue<GuildUserDisplay?>.data(
          GuildUserDisplay(
            displayName: _kName,
            avatarUrl: null,
            avatarColor: null,
            accountDisplayName: _kName,
          ),
        ),
      ),
      memberRoleColorProvider((_kTyper, _kGuild)).overrideWithValue(kNavyRole),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

Widget _app(ProviderContainer container, Widget body) {
  final FluxerColorTheme colorTheme = coalTheme();
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: Scaffold(body: PartyReadabilityScope(child: body)),
      ),
    ),
  );
}

void _startTyping(ProviderContainer container) => container
    .read(typingIndicatorsProvider(readAccountUserId(container)).notifier)
    .addTyping('c1', _kTyper);

void _stopTyping(ProviderContainer container) => container
    .read(typingIndicatorsProvider(readAccountUserId(container)).notifier)
    .clearAll();

Future<void> _expectLiftedThenRaw(WidgetTester tester) async {
  final Color lifted = drawnTextColor(tester, _kName)!;
  expect(lifted, isNot(kNavyRole));
  expect(drawnContrast(lifted, coalChatSurface), greaterThanOrEqualTo(4.5));

  setLegibleNames(tester.element(find.byType(Scaffold)), enabled: false);
  await tester.pump();
  expect(drawnTextColor(tester, _kName), kNavyRole);
}

void main() {
  setUp(() {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });
  tearDown(() {
    VisibilityDetectorController.instance.updateInterval = const Duration(
      milliseconds: 500,
    );
  });

  testWidgets('typing bar: a navy role name is lifted on coal, raw when off', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = _container();
    await tester.pumpWidget(_app(container, const TypingIndicatorBar()));
    _startTyping(container);
    await tester.pump();
    try {
      await _expectLiftedThenRaw(tester);
    } finally {
      _stopTyping(container);
    }
  });

  testWidgets('channel list typing tooltip: lifted on coal, raw when off', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = _container();
    await tester.pumpWidget(
      _app(
        container,
        const ChannelListTypingIndicator(
          channelId: 'c1',
          guildId: _kGuild,
          isSelected: false,
        ),
      ),
    );
    _startTyping(container);
    await tester.pump();
    try {
      // The names live in the tooltip; render its content in the same
      // theme and scope.
      final Widget tooltip = tester
          .widget<FluxerTooltip>(find.byType(FluxerTooltip))
          .richMessage!;
      await tester.pumpWidget(_app(container, tooltip));
      await tester.pump();
      await _expectLiftedThenRaw(tester);
    } finally {
      _stopTyping(container);
    }
  });
}
