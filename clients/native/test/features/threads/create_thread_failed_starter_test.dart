import 'dart:async';

import 'package:cross_file/cross_file.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show ComposerDraft, FluxerDatabase;
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/permissions/thread_permissions.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/chat/data/message_repository.dart';
import 'package:fluxer_app/features/chat/domain/api_attachment_metadata.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_length_limits_provider.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/shell/providers/drawer/reveal_side_provider.dart';
import 'package:fluxer_app/features/threads/data/threads_repository.dart';
import 'package:fluxer_app/features/threads/presentation/create_thread_sheet.dart';
import 'package:fluxer_app/features/threads/providers/thread_ui_providers.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:go_router/go_router.dart';

import '../../helpers/core_test_provider_overrides.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';

const String _guildId = '800';
const String _parentId = '1500';
const String _threadId = '1600';

const Channel _parent = Channel(
  id: _parentId,
  guildId: _guildId,
  name: 'fwd-test',
);

Map<String, Object?> _threadJson() => <String, Object?>{
  'id': _threadId,
  'type': 11,
  'guild_id': _guildId,
  'parent_id': _parentId,
  'owner_id': '42',
  'name': 'test',
  'message_count': 0,
  'total_message_sent': 0,
  'member_count': 1,
  'thread_metadata': <String, Object?>{
    'archived': false,
    'auto_archive_duration': 4320,
    'archive_timestamp': '2026-10-14T12:23:00.000Z',
    'locked': false,
    'create_timestamp': '2026-10-14T12:23:00.000Z',
  },
};

class _ThreadsRepository extends ThreadsRepository {
  _ThreadsRepository(FluxerDatabase database)
    : super(FluxerClient(Dio()), database);

  @override
  Future<StartForumThreadResponse> start({
    required String guildId,
    required String channelId,
    required StartThreadRequestBody body,
  }) async => StartForumThreadResponse.fromJson(_threadJson());
}

/// Refuses the starter message once the test says so.
class _RefusingMessages extends Fake implements MessageRepository {
  final Completer<void> refusal = Completer<void>();
  final List<String> sent = <String>[];

  @override
  Future<Message> sendMessage({
    required String channelId,
    required String content,
    String? replyToId,
    bool replyMention = true,
    String? clientNonce,
    List<String> stickerIds = const [],
    String? favoriteMemeId,
    List<ApiAttachmentMetadata>? attachmentMetadata,
    List<XFile>? attachmentFiles,
    int? messageFlags,
    bool tts = false,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) async {
    sent.add(content);
    await refusal.future;
    final RequestOptions request = RequestOptions(path: '/messages');
    throw DioException(
      requestOptions: request,
      type: DioExceptionType.badResponse,
      response: Response<void>(requestOptions: request, statusCode: 400),
    );
  }
}

class _Router extends Fake implements GoRouter {
  @override
  void go(String location, {Object? extra}) {}
}

class _MainRevealSide extends CurrentRevealSide {
  @override
  RevealSide build() => RevealSide.main;
}

/// Opens a channel without loading anything.
class _ChatViewModel extends ChatViewModel {
  @override
  ChatViewState build() => const ChatViewState(
    channelId: _parentId,
    messages: <Message>[],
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

  @override
  Future<void> switchChannel(
    String channelId, {
    String? targetMessageId,
    bool loadMessages = true,
  }) async {
    state = state.copyWith(channelId: channelId, messageText: '');
  }
}

Future<void> _settle(WidgetTester tester) async {
  for (int i = 0; i < 10; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  late FluxerDatabase database;
  late _RefusingMessages messages;
  late ProviderContainer container;

  Future<void> openSheet(WidgetTester tester, {int maxLength = 4000}) async {
    database = openTestDatabase();
    messages = _RefusingMessages();
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      ProviderScope(
        overrides: coreTestProviderOverrides(
          database: database,
          extra: [
            blockedUserIdsProvider.overrideWithValue(const <String>{}),
            threadsRepositoryProvider.overrideWithValue(
              _ThreadsRepository(database),
            ),
            messageRepositoryProvider.overrideWithValue(messages),
            maxMessageLengthProvider.overrideWithValue(maxLength),
            fluxerRouterProvider.overrideWithValue(_Router()),
            chatViewModelProvider.overrideWith(_ChatViewModel.new),
            currentRevealSideProvider.overrideWith(_MainRevealSide.new),
            parentThreadActorProvider(_guildId, _parentId).overrideWithValue(
              ThreadActor(
                permissions:
                    Permission.viewChannel.value |
                    Permission.sendMessages.value |
                    Permission.readMessageHistory.value |
                    Permission.createPublicThreads.value |
                    Permission.sendMessagesInThreads.value,
              ),
            ),
          ],
        ),
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: Scaffold(
            body: Consumer(
              builder: (BuildContext context, WidgetRef ref, _) {
                container = ProviderScope.containerOf(context);
                return Center(
                  child: ElevatedButton(
                    onPressed: () =>
                        showCreateThreadSheet(context, ref, parent: _parent),
                    child: const Text('Open'),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await _settle(tester);
  }

  testWidgets('a refused starter message is in the text box of the thread', (
    WidgetTester tester,
  ) async {
    await openSheet(tester);
    await tester.enterText(find.byType(TextField).first, 'raid');
    await tester.enterText(find.byType(TextField).last, 'the long raid plan');
    await tester.pump();
    await tester.tap(find.text(testL10n.threadCreate).last);
    await _settle(tester);

    expect(messages.sent, <String>['the long raid plan']);
    expect(find.text(testL10n.threadStarterMessage), findsNothing);
    expect(container.read(chatViewModelProvider).channelId, _threadId);

    messages.refusal.complete();
    await _settle(tester);

    expect(
      container.read(chatViewModelProvider).messageText,
      'the long raid plan',
    );
    final ComposerDraft? draft = await tester.runAsync<ComposerDraft?>(
      () => database.composerDraftDao.getDraft(_threadId),
    );
    expect(draft?.content, 'the long raid plan');
    await tester.pump(const Duration(seconds: 10));
    await releaseTestWidgetTree(tester);
  });

  testWidgets('the starter message stops at the length limit', (
    WidgetTester tester,
  ) async {
    await openSheet(tester, maxLength: 10);
    await tester.enterText(find.byType(TextField).last, 'a' * 12);
    await tester.pump();

    expect(
      tester.widget<TextField>(find.byType(TextField).last).controller!.text,
      'a' * 10,
    );
    await releaseTestWidgetTree(tester);
  });
}
