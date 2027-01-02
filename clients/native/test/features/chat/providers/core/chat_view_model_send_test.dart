import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui show Locale;

import 'package:cross_file/cross_file.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart'
    show ApplyInterceptor, QueryExecutor, QueryInterceptor, Value;
import 'package:drift/native.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/daos/composer_draft_dao.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Message;
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/data/ack_batcher.dart';
import 'package:fluxer_app/features/channels/providers/ack_batcher_provider.dart';
import 'package:fluxer_app/features/chat/data/attachment_upload_client.dart';
import 'package:fluxer_app/features/chat/domain/favorite_meme.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_read_viewport_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/guild/guild_composer_access_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_upload_sessions_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_immunity_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_tracker.dart';
import 'package:fluxer_app/features/chat/providers/upload/attachment_upload_client_provider.dart';
import 'package:fluxer_app/features/chat/providers/upload/cloud_upload_controller.dart';
import 'package:fluxer_app/features/chat/providers/upload/user_upload_limits_provider.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_command.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_upload_file.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_page_sync.dart';
import 'package:fluxer_app/features/chat/utils/messages/message_send_failure_messages.dart';
import 'package:fluxer_app/features/dm/domain/dm_channel_types.dart';
import 'package:fluxer_app/features/guilds/services/guild_verification.dart';
import 'package:fluxer_app/features/settings/providers/preferences/interface_extras_preferences_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/chat_send/chat_send_blip_policy.dart';
import 'package:fluxer_app/party/chat_send/chat_send_blip_settings.dart';
import 'package:fluxer_app/party/chat_send/chat_send_blips.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_outcome.dart';
import 'package:fluxer_app/shared/services/guild_member_hydration_service.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../helpers/message_realtime_test_helpers.dart';
import '../../../../helpers/noop_guild_member_hydration_service.dart';
import '../../../../helpers/open_test_database.dart';
import '../../../../party/chat_send/support/fake_blip_timers.dart';
import '../../../../party/quick_messages/support/quick_message_fakes.dart';

String _snowflakeForUtc(DateTime utc) {
  final int internal = (utc.millisecondsSinceEpoch - kSnowflakeEpochMs) << 22;
  return internal.toString();
}

Map<String, Object?> _messageJson({
  required String id,
  required String channelId,
  required String authorId,
  String content = 'message',
  String? nonce,
  DateTime? timestamp,
}) => <String, Object?>{
  'id': id,
  'channel_id': channelId,
  'author': <String, Object?>{
    'id': authorId,
    'username': 'user-$authorId',
    'discriminator': '0001',
    'global_name': null,
    'avatar': null,
    'avatar_color': null,
    'flags': 0,
  },
  'type': 0,
  'flags': 0,
  'tts': false,
  'content': content,
  'timestamp':
      (timestamp ?? dateTimeFromUserSnowflakeOrNull(id))?.toIso8601String() ??
      DateTime.utc(2026, 6, 16, 12).toIso8601String(),
  'pinned': false,
  'mention_everyone': false,
  'mentions': <Object?>[],
  'mention_roles': <Object?>[],
  'nonce': ?nonce,
};

Message _msg({
  required String id,
  required String authorId,
  String content = '',
}) => Message(
  id: id,
  channelId: 'channel-1',
  authorId: authorId,
  authorName: 'author',
  content: content,
  timestamp: DateTime.utc(2026, 6, 16, 12),
);

FavoriteMeme _favoriteMeme(String id) => FavoriteMeme(
  id: id,
  userId: 'me',
  name: 'Meme',
  altText: null,
  tags: const <String>[],
  attachmentId: 'attachment-$id',
  filename: 'meme.png',
  contentType: 'image/png',
  contentHash: null,
  size: 1,
  width: 100,
  height: 100,
  duration: null,
  isGifv: false,
  url: 'https://cdn.example/meme.png',
  klipySlug: null,
  tenorSlugId: null,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  Future<(ProviderContainer, _SendAdapter, String)> setUpChannel({
    _SendAdapter? adapter,
    List<Override> overrides = const <Override>[],
    FluxerDatabase? database,
  }) async {
    final db = database ?? openTestDatabase();
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(id: 'channel-1', guildId: '', name: 'dm'),
    );
    final serverMessageId = _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12));
    final _SendAdapter sendAdapter =
        adapter ?? _SendAdapter(serverMessageId: serverMessageId);
    final container = _container(db, sendAdapter, overrides: overrides);
    addTearDown(container.dispose);

    final notifier = container.read(chatViewModelProvider.notifier);
    await notifier.switchChannel('channel-1');
    await _flushAsync();
    return (container, sendAdapter, serverMessageId);
  }

  Future<(ProviderContainer, _SendAdapter, ChatViewModel)>
  setUpDetachedChannel({
    bool holdSend = false,
    bool holdLatestFetch = false,
  }) async {
    final db = openTestDatabase();
    final String historicalId = _snowflakeForUtc(DateTime.utc(2026, 6, 14, 12));
    final String latestId = _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12));
    final String deliveredId = _snowflakeForUtc(DateTime.utc(2026, 6, 17, 12));
    await db.guildDao.upsertServer(
      ServersCompanion.insert(id: 'guild-1', name: 'Guild'),
    );
    await db.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: 'channel-1',
        guildId: 'guild-1',
        name: 'general',
        lastMessageId: Value(latestId),
      ),
    );
    await db.memberDao.upsertMember(
      MembersCompanion.insert(userId: 'me', guildId: 'guild-1'),
    );
    final adapter =
        _SendAdapter(
            serverMessageId: deliveredId,
            aroundMessages: <Map<String, Object?>>[
              _messageJson(
                id: historicalId,
                channelId: 'channel-1',
                authorId: 'other',
              ),
            ],
            latestMessages: <Map<String, Object?>>[
              _messageJson(
                id: latestId,
                channelId: 'channel-1',
                authorId: 'other',
              ),
            ],
          )
          ..holdSend = holdSend
          ..holdLatestFetch = holdLatestFetch;
    final container = _container(db, adapter);
    addTearDown(() {
      adapter
        ..releaseSend()
        ..releaseLatestFetch();
      container.dispose();
    });

    final notifier = container.read(chatViewModelProvider.notifier);
    await notifier.switchChannel('channel-1', targetMessageId: historicalId);
    await _flushAsync();
    return (container, adapter, notifier);
  }

  group('reaction shorthand', () {
    Future<(ProviderContainer, _SendAdapter, String, String)>
    setUpWithHistory() async {
      final String olderId = _snowflakeForUtc(DateTime.utc(2026, 6, 15, 12));
      final String latestId = _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12));
      final _SendAdapter adapter = _SendAdapter(
        serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 17, 12)),
        latestMessages: <Map<String, Object?>>[
          _messageJson(id: latestId, channelId: 'channel-1', authorId: 'other'),
          _messageJson(id: olderId, channelId: 'channel-1', authorId: 'other'),
        ],
      );
      final (container, _, _) = await setUpChannel(adapter: adapter);
      return (container, adapter, olderId, latestId);
    }

    test('reacts to the latest message without sending one', () async {
      final (container, adapter, _, latestId) = await setUpWithHistory();
      final bool reacted = await container
          .read(chatViewModelProvider.notifier)
          .reactWithShorthand(const ReactionShorthandEmoji(emoji: '👍'));
      await _flushAsync();

      expect(reacted, isTrue);
      expect(adapter.messagePostCount, 0);
      expect(adapter.reactionPuts, <String>[
        '/v1/channels/channel-1/messages/$latestId/reactions/👍/@me',
      ]);
    });

    test('reacts to the message being replied to and ends the reply', () async {
      final (container, adapter, olderId, _) = await setUpWithHistory();
      final ChatViewModel notifier = container.read(
        chatViewModelProvider.notifier,
      );
      final Message older = container
          .read(chatViewModelProvider)
          .messages
          .firstWhere((Message m) => m.id == olderId);
      notifier.startReply(older);
      await _flushAsync();

      await notifier.reactWithShorthand(
        const ReactionShorthandEmoji(emoji: 'blobcat', emojiId: '123'),
      );
      await _flushAsync();

      expect(adapter.reactionPuts, <String>[
        '/v1/channels/channel-1/messages/$olderId/reactions/blobcat:123/@me',
      ]);
      expect(container.read(chatViewModelProvider).replyingTo, isNull);
    });

    test('repeating the shorthand keeps the reaction', () async {
      final (container, adapter, _, _) = await setUpWithHistory();
      final ChatViewModel notifier = container.read(
        chatViewModelProvider.notifier,
      );
      await notifier.reactWithShorthand(
        const ReactionShorthandEmoji(emoji: '👍'),
      );
      await _flushAsync();
      await notifier.reactWithShorthand(
        const ReactionShorthandEmoji(emoji: '👍'),
      );
      await _flushAsync();

      expect(adapter.reactionPuts, hasLength(1));
      final Message latest = container
          .read(chatViewModelProvider)
          .messages
          .last;
      expect(latest.reactions.single.hasReacted, isTrue);
    });
  });

  test(
    'own send scrolls once on optimistic insert, not again on delivery',
    () async {
      final (container, _, serverMessageId) = await setUpChannel();
      final notifier = container.read(chatViewModelProvider.notifier);

      final int before = container
          .read(chatViewModelProvider)
          .scrollToBottomSignal;

      await notifier.sendMessage(text: 'hi');

      final ChatViewState afterSend = container.read(chatViewModelProvider);
      expect(
        afterSend.messages.last.deliveryState,
        MessageDeliveryState.sending,
      );

      await _flushAsync();

      final ChatViewState delivered = container.read(chatViewModelProvider);
      expect(delivered.messages.last.id, serverMessageId);
      expect(delivered.messages.last.content, 'hi');
      expect(delivered.messages.last.deliveryState, MessageDeliveryState.sent);
      expect(delivered.scrollToBottomSignal, before + 1);
    },
  );

  test(
    'own send covers the optimistic row with pending auto-ack in the same state',
    () async {
      // The server assigns the id after the optimistic row's nonce, which
      // comes from the wall clock, so a fixed date stops being later.
      final String serverMessageId = _snowflakeForUtc(
        DateTime.now().toUtc().add(const Duration(minutes: 1)),
      );
      final _SendAdapter adapter = _SendAdapter(
        serverMessageId: serverMessageId,
      )..holdSend = true;
      final (container, _, _) = await setUpChannel(adapter: adapter);
      addTearDown(adapter.releaseSend);

      final List<ChatViewState> sendingStates = <ChatViewState>[];
      final ProviderSubscription<ChatViewState> subscription = container.listen(
        chatViewModelProvider,
        (_, ChatViewState next) {
          if (next.messages.any(
            (Message message) =>
                message.deliveryState == MessageDeliveryState.sending,
          )) {
            sendingStates.add(next);
          }
        },
      );
      addTearDown(subscription.close);

      await container
          .read(chatViewModelProvider.notifier)
          .sendMessage(text: 'hi');

      expect(sendingStates, isNotEmpty);
      for (final ChatViewState sendingState in sendingStates) {
        final Message optimistic = sendingState.messages.lastWhere(
          (Message message) =>
              message.deliveryState == MessageDeliveryState.sending,
        );
        expect(sendingState.pendingAutoAckMessageId, optimistic.id);
        expect(sendingState.stickyUnreadMessageId, isNull);
      }

      adapter.releaseSend();
      await _flushAsync();

      final ChatViewState delivered = container.read(chatViewModelProvider);
      expect(delivered.messages.last.id, serverMessageId);
      expect(delivered.pendingAutoAckMessageId, serverMessageId);
    },
  );

  test('gateway echo for an already-delivered message is batched', () async {
    final (container, _, serverMessageId) = await setUpChannel();
    final notifier = container.read(chatViewModelProvider.notifier);

    await notifier.sendMessage(text: 'hi');
    await _flushAsync();

    final ChatViewState delivered = container.read(chatViewModelProvider);
    final Message deliveredMessage = delivered.messages.last;
    expect(deliveredMessage.deliveryState, MessageDeliveryState.sent);
    expect(deliveredMessage.clientNonce, isNotNull);
    final List<Message> before = delivered.messages;

    container
        .read(messageRealtimeBusProvider)
        .emit(
          testMessageCreated(
            MessageCreateEvent(
              message: MessageResponseSchema.fromJson(
                _messageJson(
                  id: serverMessageId,
                  channelId: 'channel-1',
                  authorId: 'me',
                  content: 'hi',
                  nonce: deliveredMessage.clientNonce,
                ),
              ),
            ),
          ),
        );
    await _flushAsync();

    final List<Message> after = container.read(chatViewModelProvider).messages;
    expect(identical(before, after), isTrue);
  });

  test(
    'rapid duplicate sends during async prep produce a single message',
    () async {
      final (container, adapter, _) = await setUpChannel();
      final notifier = container.read(chatViewModelProvider.notifier);

      final Future<void> first = notifier.sendMessage(text: 'hi');
      final Future<void> second = notifier.sendMessage(text: 'hi');
      await Future.wait(<Future<void>>[first, second]);
      await _flushAsync();

      final ChatViewState state = container.read(chatViewModelProvider);
      final List<Message> sent = state.messages
          .where((Message m) => m.content == 'hi')
          .toList();
      expect(sent, hasLength(1));
      expect(adapter.messagePostCount, 1);
    },
  );

  test(
    '@silent prefix strips the flag word and suppresses notifications',
    () async {
      final (container, adapter, _) = await setUpChannel();
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: '@silent hi');
      await _flushAsync();

      expect(adapter.lastBody?['content'], 'hi');
      final int flags = (adapter.lastBody?['flags'] as int?) ?? 0;
      expect(flags & 4096, 4096);
    },
  );

  test('tts send forwards tts:true in the request body', () async {
    final (container, adapter, _) = await setUpChannel();
    final notifier = container.read(chatViewModelProvider.notifier);

    await notifier.sendMessage(text: 'hello', tts: true);
    await _flushAsync();

    expect(adapter.lastBody?['tts'], true);
  });

  test('replace command edits the last own message in place', () async {
    final (container, adapter, _) = await setUpChannel();
    final notifier = container.read(chatViewModelProvider.notifier);

    await notifier.sendMessage(text: 'teh');
    await _flushAsync();
    expect(container.read(chatViewModelProvider).messages.last.content, 'teh');

    await notifier.applyComposerReplace(
      source: 'teh',
      replacement: 'the',
      global: false,
    );
    await _flushAsync();

    expect(adapter.lastEditContent, 'the');
    expect(container.read(chatViewModelProvider).messages.last.content, 'the');
  });

  test(
    'starting a reply while editing drops the edited message text',
    () async {
      final (container, _, _) = await setUpChannel();

      container
          .read(chatViewModelProvider.notifier)
          .startEdit(
            _msg(id: 'm-edit', authorId: 'me', content: 'edited body'),
          );
      expect(
        container.read(chatViewModelProvider).editingMessage?.id,
        'm-edit',
      );
      expect(container.read(chatViewModelProvider).messageText, 'edited body');

      container
          .read(chatViewModelProvider.notifier)
          .startReply(_msg(id: 'm-reply', authorId: 'other', content: 'hi'));
      await _flushAsync();

      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.editingMessage, isNull);
      expect(state.replyingTo?.id, 'm-reply');
      expect(state.messageText, isEmpty);
    },
  );

  test(
    'cancelling an edit restores the draft in the same state change',
    () async {
      final (container, _, _) = await setUpChannel();
      final notifier = container.read(chatViewModelProvider.notifier)
        ..updateMessageText('typed draft')
        ..startEdit(_msg(id: 'm-edit', authorId: 'me', content: 'Test'));
      await _flushAsync();

      final List<ChatViewState> transitions = <ChatViewState>[];
      final subscription = container.listen<ChatViewState>(
        chatViewModelProvider,
        (_, ChatViewState next) => transitions.add(next),
      );
      addTearDown(subscription.close);

      notifier.cancelEdit();
      await _flushAsync();

      final List<String> textsAfterEdit = <String>[
        for (final ChatViewState state in transitions)
          if (state.editingMessage == null) state.messageText,
      ];
      expect(textsAfterEdit, <String>['typed draft']);
    },
  );

  test(
    'the gateway echo of a saved edit does not blank the restored draft',
    () async {
      final (container, adapter, _) = await setUpChannel();
      final String editedId = _snowflakeForUtc(DateTime.utc(2026, 6, 16, 11));
      final notifier = container.read(chatViewModelProvider.notifier)
        ..updateMessageText('typed draft')
        ..startEdit(_msg(id: editedId, authorId: 'me', content: 'Test'));
      await _flushAsync();

      final List<ChatViewState> transitions = <ChatViewState>[];
      final subscription = container.listen<ChatViewState>(
        chatViewModelProvider,
        (_, ChatViewState next) => transitions.add(next),
      );
      addTearDown(subscription.close);

      final Future<void> save = notifier.saveEditedMessage(text: 'Test 2');
      container
          .read(messageRealtimeBusProvider)
          .emit(
            MessageUpdated(
              MessageUpdateEvent(
                message: MessageResponseSchema.fromJson(
                  _messageJson(
                    id: editedId,
                    channelId: 'channel-1',
                    authorId: 'me',
                    content: 'Test 2',
                  ),
                ),
              ),
              mentionsCurrentUser: false,
            ),
          );
      await save;
      await _flushAsync();

      expect(adapter.lastEditContent, 'Test 2');
      final List<String> textsAfterEdit = <String>[
        for (final ChatViewState state in transitions)
          if (state.editingMessage == null) state.messageText,
      ];
      expect(textsAfterEdit, everyElement('typed draft'));
      expect(container.read(chatViewModelProvider).editingMessage, isNull);
      expect(container.read(chatViewModelProvider).messageText, 'typed draft');
    },
  );

  Future<(ProviderContainer, _SendAdapter, ChatViewModel, String)>
  setUpPendingEdit({
    int? editFailureStatus,
    String draft = 'typed draft',
  }) async {
    final String editedId = _snowflakeForUtc(DateTime.utc(2026, 6, 16, 11));
    final _SendAdapter adapter =
        _SendAdapter(
            serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 17, 12)),
            latestMessages: <Map<String, Object?>>[
              _messageJson(
                id: editedId,
                channelId: 'channel-1',
                authorId: 'me',
                content: 'Test',
              ),
            ],
          )
          ..holdEdit = true
          ..editFailureStatus = editFailureStatus;
    final (container, _, _) = await setUpChannel(adapter: adapter);
    addTearDown(adapter.releaseEdit);
    final ChatViewModel notifier = container.read(
      chatViewModelProvider.notifier,
    )..updateMessageText(draft);
    final Message original = container
        .read(chatViewModelProvider)
        .messages
        .firstWhere((Message m) => m.id == editedId);
    notifier.startEdit(original);
    await _flushAsync();
    return (container, adapter, notifier, editedId);
  }

  test(
    'saving an edit leaves edit mode and shows the new text before the server answers',
    () async {
      final (container, adapter, notifier, editedId) = await setUpPendingEdit();

      final Future<void> save = notifier.saveEditedMessage(text: 'Test 2');
      await _flushAsync();

      final ChatViewState pending = container.read(chatViewModelProvider);
      expect(pending.editingMessage, isNull);
      expect(pending.messageText, 'typed draft');
      final Message optimistic = pending.messages.firstWhere(
        (Message m) => m.id == editedId,
      );
      expect(optimistic.content, 'Test 2');
      expect(optimistic.editedTimestamp, isNotNull);

      adapter.releaseEdit();
      await save;
      await _flushAsync();

      final ChatViewState settled = container.read(chatViewModelProvider);
      expect(adapter.lastEditContent, 'Test 2');
      expect(
        settled.messages.firstWhere((Message m) => m.id == editedId).content,
        'Test 2',
      );
      expect(settled.messageText, 'typed draft');
    },
  );

  test('a message sent while an edit is in flight still goes out', () async {
    final (container, adapter, notifier, _) = await setUpPendingEdit();

    final Future<void> save = notifier.sendMessage(text: 'Test 2');
    await _flushAsync();
    expect(container.read(chatViewModelProvider).editingMessage, isNull);

    await notifier.sendMessage(text: 'next message');
    await _flushAsync();

    expect(adapter.messagePostCount, 1);
    expect(
      container
          .read(chatViewModelProvider)
          .messages
          .where((Message m) => m.content == 'next message'),
      hasLength(1),
    );

    adapter.releaseEdit();
    await save;
    await _flushAsync();
    expect(adapter.lastEditContent, 'Test 2');
  });

  test('a failed edit restores the original message text and offers to '
      'edit again', () async {
    final (container, adapter, notifier, editedId) = await setUpPendingEdit(
      editFailureStatus: 500,
    );

    final Future<void> save = notifier.saveEditedMessage(text: 'Test 2');
    await _flushAsync();
    expect(
      container
          .read(chatViewModelProvider)
          .messages
          .firstWhere((Message m) => m.id == editedId)
          .content,
      'Test 2',
    );

    adapter.releaseEdit();
    await save;
    await _flushAsync();

    final FluxerLocalizations l10n = container.read(appLocalizationsProvider);
    final ChatViewState settled = container.read(chatViewModelProvider);
    final Message restored = settled.messages.firstWhere(
      (Message m) => m.id == editedId,
    );
    expect(restored.content, 'Test');
    expect(restored.editedTimestamp, isNull);
    expect(settled.editingMessage, isNull);
    expect(settled.messageText, 'typed draft');
    final FluxerToast toast = container.read(toastProvider).single.toast;
    expect(toast.message, l10n.chatEditFailed);
    expect(toast.variant, FluxerToastVariant.danger);
    expect(toast.action?.label, l10n.chatEditFailedEditAgain);

    toast.action!.onPressed();
    await _flushAsync();
    final ChatViewState reopened = container.read(chatViewModelProvider);
    expect(reopened.editingMessage?.id, editedId);
    expect(reopened.messageText, 'Test 2');

    notifier.cancelEdit();
    await _flushAsync();
    expect(container.read(chatViewModelProvider).messageText, 'typed draft');
  });

  test('a failed edit reopens the editor with the edited text when the '
      'composer is empty', () async {
    final (container, adapter, notifier, editedId) = await setUpPendingEdit(
      editFailureStatus: 500,
      draft: '',
    );

    final Future<void> save = notifier.saveEditedMessage(text: 'Test 2');
    await _flushAsync();
    expect(container.read(chatViewModelProvider).editingMessage, isNull);

    adapter.releaseEdit();
    await save;
    await _flushAsync();

    final ChatViewState settled = container.read(chatViewModelProvider);
    expect(
      settled.messages.firstWhere((Message m) => m.id == editedId).content,
      'Test',
    );
    expect(settled.editingMessage?.id, editedId);
    expect(settled.messageText, 'Test 2');
    final FluxerToast toast = container.read(toastProvider).single.toast;
    expect(
      toast.message,
      container.read(appLocalizationsProvider).chatEditFailed,
    );
    expect(toast.action, isNull);
  });

  test(
    'a failed edit after leaving the channel offers to copy the text',
    () async {
      final (container, adapter, notifier, _) = await setUpPendingEdit(
        editFailureStatus: 500,
        draft: '',
      );
      await container
          .read(fluxerDatabaseProvider)
          .channelDao
          .upsertChannel(
            ChannelsCompanion.insert(id: 'channel-2', guildId: '', name: 'dm2'),
          );

      final Future<void> save = notifier.saveEditedMessage(text: 'Test 2');
      await _flushAsync();
      await notifier.switchChannel('channel-2');
      await _flushAsync();

      adapter.releaseEdit();
      await save;
      await _flushAsync();

      final FluxerLocalizations l10n = container.read(appLocalizationsProvider);
      expect(container.read(chatViewModelProvider).editingMessage, isNull);
      final FluxerToast toast = container.read(toastProvider).single.toast;
      expect(toast.message, l10n.chatEditFailed);
      expect(toast.action?.label, l10n.chatMessageCopyText);
    },
  );

  test('saving again while the draft reloads sends one edit', () async {
    final (container, adapter, notifier, _) = await setUpPendingEdit();

    final Future<void> first = notifier.saveEditedMessage(text: 'Test 2');
    final Future<void> second = notifier.saveEditedMessage(text: 'Test 2');
    await _flushAsync();

    adapter.releaseEdit();
    await Future.wait(<Future<void>>[first, second]);
    await _flushAsync();

    expect(adapter.editRequestCount, 1);
    expect(container.read(chatViewModelProvider).editingMessage, isNull);
  });

  test(
    'starting another edit while a cancel restores the draft keeps it',
    () async {
      final (container, _, _) = await setUpChannel();
      final notifier = container.read(chatViewModelProvider.notifier)
        ..updateMessageText('typed draft')
        ..startEdit(_msg(id: 'm-first', authorId: 'me', content: 'first'));
      await _flushAsync();

      notifier
        ..cancelEdit()
        ..startEdit(_msg(id: 'm-second', authorId: 'me', content: 'second'));
      await _flushAsync();

      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.editingMessage?.id, 'm-second');
      expect(state.messageText, 'second');
    },
  );

  test(
    'switching channels mid-edit abandons the edit and keeps the draft',
    () async {
      final (container, _, _) = await setUpChannel();
      final db = container.read(fluxerDatabaseProvider);
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(id: 'channel-2', guildId: '', name: 'dm2'),
      );
      final notifier = container.read(chatViewModelProvider.notifier)
        ..updateMessageText('typed draft')
        ..startEdit(_msg(id: 'm-edit', authorId: 'me', content: 'old content'));
      await _flushAsync();

      await notifier.switchChannel('channel-2');
      await _flushAsync();
      expect(container.read(chatViewModelProvider).messageText, isEmpty);

      await notifier.switchChannel('channel-1');
      await _flushAsync();

      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.editingMessage, isNull);
      expect(state.messageText, 'typed draft');
    },
  );

  test(
    'returning before the outgoing draft write lands keeps the draft',
    () async {
      final _WriteBehindDraftDatabase db = _WriteBehindDraftDatabase();
      addTearDown(db.close);
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(id: 'channel-1', guildId: '', name: 'dm'),
      );
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-2',
          guildId: 'guild-1',
          name: 'general',
        ),
      );
      final container = _container(
        db,
        _SendAdapter(
          serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
        ),
      );
      addTearDown(container.dispose);
      final notifier = container.read(chatViewModelProvider.notifier);
      await notifier.switchChannel('channel-1');
      await _flushAsync();
      notifier.updateMessageText('a long pasted draft');

      db.drafts.holdWrites = true;
      await notifier.switchChannel('channel-2');
      await _flushAsync();
      final Future<void> returned = notifier.switchChannel('channel-1');
      await _flushAsync();
      db.drafts.releaseWrites();
      await returned;
      await _flushAsync();

      expect(
        container.read(chatViewModelProvider).messageText,
        'a long pasted draft',
      );
    },
  );

  test(
    'reply mention toggle survives leaving and revisiting the channel',
    () async {
      final db = openTestDatabase();
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'general',
        ),
      );
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-2',
          guildId: 'guild-1',
          name: 'offtopic',
        ),
      );
      final Message replyTo = _msg(
        id: 'm-reply',
        authorId: 'other',
        content: 'hi',
      );
      await db.messageDao.upsertMessage(
        MessagesCompanion.insert(
          id: replyTo.id,
          channelId: replyTo.channelId,
          authorId: replyTo.authorId,
          content: replyTo.content,
          timestamp: replyTo.timestamp,
        ),
      );
      final container = _container(
        db,
        _SendAdapter(
          serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
          latestMessages: <Map<String, Object?>>[
            _messageJson(
              id: replyTo.id,
              channelId: replyTo.channelId,
              authorId: replyTo.authorId,
              content: replyTo.content,
            ),
          ],
        ),
      );
      addTearDown(container.dispose);

      final notifier = container.read(chatViewModelProvider.notifier);
      await notifier.switchChannel('channel-1');
      await _flushAsync();

      notifier.startReply(replyTo);
      await _flushAsync();
      expect(container.read(chatViewModelProvider).replyMentioning, isTrue);

      notifier.setReplyMentioning(mentioning: false);
      await _flushAsync();
      expect(container.read(chatViewModelProvider).replyMentioning, isFalse);

      await notifier.switchChannel('channel-2');
      await _flushAsync();

      await notifier.switchChannel('channel-1');
      await _flushAsync();

      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.replyingTo?.id, 'm-reply');
      expect(state.replyMentioning, isFalse);
    },
  );

  test(
    'retrying a failed send resends flags, reply ping choice and tts',
    () async {
      final _SendAdapter adapter = _SendAdapter(
        serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
        failureCode: 'UNKNOWN_CHANNEL',
      );
      final (container, _, _) = await setUpChannel(adapter: adapter);
      final notifier = container.read(chatViewModelProvider.notifier)
        ..startReply(_msg(id: 'm-reply', authorId: 'other', content: 'hi'))
        ..setReplyMentioning(mentioning: false);
      await _flushAsync();

      await notifier.sendMessage(text: '@silent hello', tts: true);
      await _flushAsync();

      final Message failed = container
          .read(chatViewModelProvider)
          .messages
          .firstWhere((Message m) => m.hasFailed);
      final Map<String, dynamic> original = adapter.lastBody!;
      adapter
        ..failureCode = null
        ..lastBody = null;

      await notifier.retryMessageSend(failed.id);
      await _flushAsync();

      final Map<String, dynamic> retried = adapter.lastBody!;
      expect(retried['content'], 'hello');
      expect(retried['flags'], 4096);
      expect(retried['tts'], isTrue);
      expect(retried['message_reference'], <String, dynamic>{
        'message_id': 'm-reply',
      });
      expect(retried['allowed_mentions'], <String, dynamic>{
        'replied_user': false,
      });
      expect(retried, original);
    },
  );

  test('retrying a failed favorite meme send resends the meme id', () async {
    final _SendAdapter adapter = _SendAdapter(
      serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
      failureCode: 'UNKNOWN_CHANNEL',
    );
    final (container, _, _) = await setUpChannel(adapter: adapter);
    final notifier = container.read(chatViewModelProvider.notifier);

    await notifier.sendFavoriteMemeMessage(_favoriteMeme('meme-1'));
    await _flushAsync();

    final Message failed = container
        .read(chatViewModelProvider)
        .messages
        .firstWhere((Message m) => m.hasFailed);
    expect(adapter.lastBody?['favorite_meme_id'], 'meme-1');
    adapter
      ..failureCode = null
      ..lastBody = null;

    await notifier.retryMessageSend(failed.id);
    await _flushAsync();

    expect(adapter.lastBody?['favorite_meme_id'], 'meme-1');
  });

  test(
    'a retried send moves below messages that arrived after the failure',
    () async {
      final DateTime now = DateTime.now().toUtc();
      final String laterId = _snowflakeForUtc(
        now.add(const Duration(minutes: 1)),
      );
      final String retriedId = _snowflakeForUtc(
        now.add(const Duration(minutes: 2)),
      );
      final _SendAdapter adapter = _SendAdapter(
        serverMessageId: retriedId,
        failureCode: 'UNKNOWN_CHANNEL',
      );
      final (container, _, _) = await setUpChannel(adapter: adapter);
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'offline send');
      await _flushAsync();

      final Message failed = container
          .read(chatViewModelProvider)
          .messages
          .firstWhere((Message m) => m.hasFailed);
      container
          .read(messageRealtimeBusProvider)
          .emit(
            testMessageCreated(
              MessageCreateEvent(
                message: MessageResponseSchema.fromJson(
                  _messageJson(
                    id: laterId,
                    channelId: 'channel-1',
                    authorId: 'other',
                    content: 'later',
                  ),
                ),
              ),
            ),
          );
      await _flushAsync();
      adapter.failureCode = null;

      await notifier.retryMessageSend(failed.id);
      await _flushAsync();

      final List<Message> messages = container
          .read(chatViewModelProvider)
          .messages;
      expect(
        messages
            .where((Message m) => !m.isClientSystemMessage)
            .map((Message m) => m.id)
            .toList(),
        <String>[laterId, retriedId],
      );
      expect(messages.last.deliveryState, MessageDeliveryState.sent);
    },
  );

  test(
    'send failure with DM restriction adds Fluxerbot system message',
    () async {
      final FluxerLocalizations l10n = lookupFluxerLocalizations(
        const ui.Locale('fr'),
      );
      final (container, _, _) = await setUpChannel(
        adapter: _SendAdapter(
          serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
          failureCode: apiErrorCodeCannotSendMessagesToUser,
        ),
        overrides: <Override>[appLocalizationsProvider.overrideWithValue(l10n)],
      );
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'test');
      await _flushAsync();

      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.errorMessage, isNull);
      expect(state.messages, hasLength(2));
      expect(state.messages.first.hasFailed, isTrue);
      expect(state.messages.first.content, 'test');
      expect(state.messages.first.sendError, l10n.chatMessageFailedToSend);
      expect(state.messages.last.isClientSystemMessage, isTrue);
      expect(state.messages.last.authorId, fluxerBotUserId);
      expect(
        state.messages.last.content,
        clientSystemMessageForSendError(
          apiErrorCode: apiErrorCodeCannotSendMessagesToUser,
          l10n: l10n,
          selfHosted: false,
        ),
      );
    },
  );

  test(
    'send failure under the new conversation limit shows the server message',
    () async {
      const String serverMessage =
          "You can't start new conversations right now. Please try again later.";
      final (container, _, _) = await setUpChannel(
        adapter: _SendAdapter(
          serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
          failureCode: 'NEW_CONVERSATIONS_LIMITED',
          failureStatus: 403,
          failureMessage: serverMessage,
        ),
      );
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'hi there');
      await _flushAsync();

      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.errorMessage, isNull);
      expect(state.messages, hasLength(2));
      expect(state.messages.first.hasFailed, isTrue);
      expect(state.messages.last.isClientSystemMessage, isTrue);
      expect(state.messages.last.content, serverMessage);
    },
  );

  group('send while the connection is down', () {
    Future<(ProviderContainer, _SendAdapter, String, _StateGatewayConnection)>
    setUpOffline() async {
      final _StateGatewayConnection connection = _StateGatewayConnection();
      addTearDown(connection.dispose);
      final (container, adapter, serverMessageId) = await setUpChannel(
        overrides: <Override>[
          gatewayHasAuthTokenProvider.overrideWithValue(true),
          gatewayConnectionProvider.overrideWithValue(connection),
        ],
      );
      return (container, adapter, serverMessageId, connection);
    }

    test('stays pending and is resent once the gateway is back', () async {
      final (container, adapter, serverMessageId, connection) =
          await setUpOffline();
      connection.current = GatewayState.reconnecting;
      adapter.connectionErrorSends = 1;
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'offline');
      await _flushAsync();

      ChatViewState state = container.read(chatViewModelProvider);
      expect(adapter.messagePostCount, 1);
      expect(state.errorMessage, isNull);
      expect(state.messages.single.isSending, isTrue);

      connection.current = GatewayState.connected;
      container.read(gatewaySessionRecoveryProvider.notifier).bump();
      await _flushAsync();

      state = container.read(chatViewModelProvider);
      expect(adapter.messagePostCount, 2);
      expect(adapter.lastBody?['content'], 'offline');
      expect(state.errorMessage, isNull);
      expect(state.messages.single.id, serverMessageId);
      expect(state.messages.single.hasFailed, isFalse);
    });

    test('a resend that loses the connection again keeps waiting', () async {
      final (container, adapter, serverMessageId, connection) =
          await setUpOffline();
      connection.current = GatewayState.reconnecting;
      adapter.connectionErrorSends = 2;
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'offline');
      await _flushAsync();
      container.read(gatewaySessionRecoveryProvider.notifier).bump();
      await _flushAsync();

      expect(adapter.messagePostCount, 2);
      expect(
        container.read(chatViewModelProvider).messages.single.isSending,
        isTrue,
      );

      connection.current = GatewayState.connected;
      container.read(gatewaySessionRecoveryProvider.notifier).bump();
      await _flushAsync();

      expect(adapter.messagePostCount, 3);
      expect(
        container.read(chatViewModelProvider).messages.single.id,
        serverMessageId,
      );
    });

    test('fails when the gateway is still connected', () async {
      final (container, adapter, _, connection) = await setUpOffline();
      // Party: pins the upstream path; the quiet resend has its own group.
      container
          .read(partySettingProvider(kPartyChatSendBlipRetry).notifier)
          .set(false);
      connection.current = GatewayState.connected;
      adapter.connectionErrorSends = 1;
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'offline');
      await _flushAsync();
      container.read(gatewaySessionRecoveryProvider.notifier).bump();
      await _flushAsync();

      expect(adapter.messagePostCount, 1);
      expect(
        container.read(chatViewModelProvider).messages.single.hasFailed,
        isTrue,
      );
    });

    test('a send parked in another channel is resent on return', () async {
      final (container, adapter, serverMessageId, connection) =
          await setUpOffline();
      final db = container.read(fluxerDatabaseProvider);
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(id: 'channel-2', guildId: '', name: 'dm2'),
      );
      connection.current = GatewayState.reconnecting;
      adapter.connectionErrorSends = 1;
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'offline');
      await _flushAsync();
      await notifier.switchChannel('channel-2');
      await _flushAsync();
      connection.current = GatewayState.connected;
      container.read(gatewaySessionRecoveryProvider.notifier).bump();
      await _flushAsync();

      expect(adapter.messagePostCount, 1);
      expect(container.read(chatViewModelProvider).messages, isEmpty);

      await notifier.switchChannel('channel-1');
      await _flushAsync();

      expect(adapter.messagePostCount, 2);
      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.messages.single.id, serverMessageId);
      expect(state.messages.single.isSending, isFalse);
    });

    test('a resend delivered after leaving stays in its channel', () async {
      final (container, adapter, _, connection) = await setUpOffline();
      final db = container.read(fluxerDatabaseProvider);
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(id: 'channel-2', guildId: '', name: 'dm2'),
      );
      connection.current = GatewayState.reconnecting;
      adapter.connectionErrorSends = 1;
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'offline');
      await _flushAsync();
      adapter.holdSend = true;
      connection.current = GatewayState.connected;
      container.read(gatewaySessionRecoveryProvider.notifier).bump();
      await _flushAsync();
      await notifier.switchChannel('channel-2');
      await _flushAsync();
      adapter.releaseSend();
      await _flushAsync();

      expect(adapter.messagePostCount, 2);
      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.channelId, 'channel-2');
      expect(state.messages, isEmpty);
    });

    test('a cancelled send is not resent after reconnecting', () async {
      final (container, adapter, _, connection) = await setUpOffline();
      connection.current = GatewayState.reconnecting;
      adapter.connectionErrorSends = 1;
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'offline');
      await _flushAsync();
      notifier.cancelSendingMessage(
        container.read(chatViewModelProvider).messages.single.id,
      );
      connection.current = GatewayState.connected;
      container.read(gatewaySessionRecoveryProvider.notifier).bump();
      await _flushAsync();

      expect(adapter.messagePostCount, 1);
      expect(container.read(chatViewModelProvider).messages, isEmpty);
    });
  });

  group('Party: sends during a network blip', () {
    Future<
      (
        ProviderContainer,
        _SendAdapter,
        String,
        _StateGatewayConnection,
        FakeBlipTimers,
      )
    >
    setUpBlip() async {
      final _StateGatewayConnection connection = _StateGatewayConnection()
        ..current = GatewayState.connected;
      addTearDown(connection.dispose);
      final FakeBlipTimers timers = FakeBlipTimers();
      final (container, adapter, serverMessageId) = await setUpChannel(
        overrides: <Override>[
          gatewayHasAuthTokenProvider.overrideWithValue(true),
          gatewayConnectionProvider.overrideWithValue(connection),
          partySendBlipTimerFactoryProvider.overrideWithValue(timers.call),
          partySendBlipRandomProvider.overrideWithValue(Random(42)),
        ],
      );
      return (container, adapter, serverMessageId, connection, timers);
    }

    PartySendBlipEntry? entryFor(ProviderContainer container) {
      final List<Message> messages = container
          .read(chatViewModelProvider)
          .messages;
      if (messages.isEmpty) {
        return null;
      }
      return container.read(partySendBlipEntryProvider(messages.single.id));
    }

    test(
      'one connection error is resent quietly with the same nonce',
      () async {
        final (container, adapter, serverMessageId, _, timers) =
            await setUpBlip();
        adapter.connectionErrorSends = 1;
        final notifier = container.read(chatViewModelProvider.notifier);

        await notifier.sendMessage(text: 'rotate B');
        await _flushAsync();

        final String? firstNonce = adapter.lastBody?['nonce'] as String?;
        expect(firstNonce, isNotNull);
        expect(adapter.messagePostCount, 1);
        expect(
          container.read(chatViewModelProvider).messages.single.isSending,
          isTrue,
        );
        expect(container.read(toastProvider), isEmpty);
        expect(
          entryFor(container),
          const PartySendBlipEntry(attempts: 1, retryScheduled: true),
        );
        expect(
          timers.active.single.delay.inMilliseconds,
          inInclusiveRange(1500, 2500),
        );

        timers.fireAll();
        await _flushAsync();

        final ChatViewState state = container.read(chatViewModelProvider);
        expect(adapter.messagePostCount, 2);
        expect(adapter.lastBody?['nonce'], firstNonce);
        expect(state.messages.single.id, serverMessageId);
        expect(state.messages.single.isSending, isFalse);
        expect(state.messages.single.hasFailed, isFalse);
        expect(container.read(partyChatSendBlipsProvider), isEmpty);
        expect(container.read(toastProvider), isEmpty);
      },
    );

    test('four connection errors in a row end as failed with one toast and '
        'no dialog', () async {
      final (container, adapter, _, _, timers) = await setUpBlip();
      adapter.connectionErrorSends = 4;
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'rotate B');
      await _flushAsync();
      for (int retry = 1; retry <= kPartySendBlipMaxRetries; retry++) {
        expect(entryFor(container)?.attempts, retry);
        timers.fireAll();
        await _flushAsync();
      }

      final ChatViewState state = container.read(chatViewModelProvider);
      expect(adapter.messagePostCount, 4);
      expect(timers.created, hasLength(3));
      expect(timers.active, isEmpty);
      expect(state.messages.single.hasFailed, isTrue);
      expect(container.read(partyChatSendBlipsProvider), isEmpty);
      // The toast replaces the dialog: the dialog path shows no toast (see
      // the 400 case below), so exactly one danger toast here means the
      // dialog was not chosen.
      final FluxerToast toast = container.read(toastProvider).single.toast;
      expect(
        toast.message,
        container.read(appLocalizationsProvider).chatMessageFailedToSend,
      );
      expect(toast.variant, FluxerToastVariant.danger);
    });

    test('a reconnect before the timer resends once; the stale timer then '
        'posts nothing', () async {
      final (container, adapter, serverMessageId, _, timers) =
          await setUpBlip();
      adapter.connectionErrorSends = 1;
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'rotate B');
      await _flushAsync();
      container.read(gatewaySessionRecoveryProvider.notifier).bump();
      await _flushAsync();

      expect(adapter.messagePostCount, 2);
      expect(
        container.read(chatViewModelProvider).messages.single.id,
        serverMessageId,
      );

      timers.created.single.fire(evenIfCancelled: true);
      await _flushAsync();
      expect(adapter.messagePostCount, 2);
    });

    test('cancelling during a scheduled retry stops it', () async {
      final (container, adapter, _, _, timers) = await setUpBlip();
      adapter.connectionErrorSends = 1;
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'rotate B');
      await _flushAsync();
      notifier.cancelSendingMessage(
        container.read(chatViewModelProvider).messages.single.id,
      );
      await _flushAsync();

      expect(timers.created.single.cancelled, isTrue);
      expect(container.read(partyChatSendBlipsProvider), isEmpty);
      timers.created.single.fire(evenIfCancelled: true);
      await _flushAsync();
      expect(adapter.messagePostCount, 1);
      expect(container.read(chatViewModelProvider).messages, isEmpty);
    });

    test(
      'a retry due in another channel waits and is resent on return',
      () async {
        final (container, adapter, serverMessageId, _, timers) =
            await setUpBlip();
        final db = container.read(fluxerDatabaseProvider);
        await db.channelDao.upsertChannel(
          ChannelsCompanion.insert(id: 'channel-2', guildId: '', name: 'dm2'),
        );
        adapter.connectionErrorSends = 1;
        final notifier = container.read(chatViewModelProvider.notifier);

        await notifier.sendMessage(text: 'rotate B');
        await _flushAsync();
        await notifier.switchChannel('channel-2');
        await _flushAsync();
        timers.fireAll();
        await _flushAsync();

        expect(adapter.messagePostCount, 1);
        expect(container.read(chatViewModelProvider).messages, isEmpty);

        container.read(gatewaySessionRecoveryProvider.notifier).bump();
        await _flushAsync();
        expect(adapter.messagePostCount, 1);

        await notifier.switchChannel('channel-1');
        await _flushAsync();

        expect(adapter.messagePostCount, 2);
        final ChatViewState state = container.read(chatViewModelProvider);
        expect(state.messages.single.id, serverMessageId);
        expect(state.messages.single.isSending, isFalse);
      },
    );

    test('a retry due in another channel is resent on return even when the '
        'gateway never drops', () async {
      final (container, adapter, serverMessageId, _, timers) =
          await setUpBlip();
      final db = container.read(fluxerDatabaseProvider);
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(id: 'channel-2', guildId: '', name: 'dm2'),
      );
      adapter.connectionErrorSends = 1;
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'rotate B');
      await _flushAsync();
      await notifier.switchChannel('channel-2');
      await _flushAsync();
      timers.fireAll();
      await _flushAsync();
      expect(adapter.messagePostCount, 1);

      await notifier.switchChannel('channel-1');
      await _flushAsync();

      expect(adapter.messagePostCount, 2);
      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.messages.single.id, serverMessageId);
      expect(state.messages.single.isSending, isFalse);
      expect(container.read(partyChatSendBlipsProvider), isEmpty);
    });

    test('a resend that fails after leaving the channel says so once and '
        'keeps a fresh retry', () async {
      final (container, adapter, _, _, timers) = await setUpBlip();
      final db = container.read(fluxerDatabaseProvider);
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(id: 'channel-2', guildId: '', name: 'dm2'),
      );
      adapter.connectionErrorSends = 2;
      addTearDown(adapter.releaseSend);
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'rotate B');
      await _flushAsync();
      adapter.holdSend = true;
      timers.fireAll();
      await _flushAsync();
      await notifier.switchChannel('channel-2');
      await _flushAsync();
      expect(container.read(toastProvider), isEmpty);
      adapter.releaseSend();
      await _flushAsync();

      expect(
        container.read(toastProvider).single.toast.message,
        container.read(appLocalizationsProvider).chatMessageFailedToSend,
      );
      expect(container.read(partyChatSendBlipsProvider), isEmpty);
      expect(timers.active, isEmpty);

      await notifier.switchChannel('channel-1');
      await _flushAsync();
      expect(
        container.read(chatViewModelProvider).messages.single.hasFailed,
        isTrue,
      );
      expect(adapter.messagePostCount, 2);
    });

    test('a resend in flight shows as resending, not as waiting for the '
        'connection', () async {
      final (container, adapter, _, _, timers) = await setUpBlip();
      adapter.connectionErrorSends = 1;
      addTearDown(adapter.releaseSend);
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'rotate B');
      await _flushAsync();
      adapter.holdSend = true;
      timers.fireAll();
      await _flushAsync();

      expect(adapter.messagePostCount, 2);
      expect(
        entryFor(container),
        const PartySendBlipEntry(
          attempts: 1,
          retryScheduled: false,
          resending: true,
        ),
      );

      adapter.releaseSend();
      await _flushAsync();
      expect(entryFor(container), isNull);
    });

    test('a 400 failure still fails at once with the dialog path', () async {
      final (container, adapter, _, _, timers) = await setUpBlip();
      adapter
        ..failureCode = 'PARTY_TEST_UNKNOWN_ERROR'
        ..failureStatus = 400;
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'rotate B');
      await _flushAsync();

      expect(timers.created, isEmpty);
      expect(adapter.messagePostCount, 1);
      expect(
        container.read(chatViewModelProvider).messages.single.hasFailed,
        isTrue,
      );
      expect(container.read(toastProvider), isEmpty);
    });

    test('with the switch off the message fails at once', () async {
      final (container, adapter, _, _, timers) = await setUpBlip();
      container
          .read(partySettingProvider(kPartyChatSendBlipRetry).notifier)
          .set(false);
      adapter.connectionErrorSends = 1;
      final notifier = container.read(chatViewModelProvider.notifier);

      await notifier.sendMessage(text: 'rotate B');
      await _flushAsync();

      expect(timers.created, isEmpty);
      expect(adapter.messagePostCount, 1);
      expect(
        container.read(chatViewModelProvider).messages.single.hasFailed,
        isTrue,
      );
      expect(container.read(partyChatSendBlipsProvider), isEmpty);
      // Upstream's dialog path, not the Party toast.
      expect(container.read(toastProvider), isEmpty);
    });

    test(
      'a parked send is noted so its caption waits for the connection',
      () async {
        final (container, adapter, _, connection, timers) = await setUpBlip();
        connection.current = GatewayState.reconnecting;
        adapter.connectionErrorSends = 1;
        final notifier = container.read(chatViewModelProvider.notifier);

        await notifier.sendMessage(text: 'rotate B');
        await _flushAsync();

        expect(timers.created, isEmpty);
        expect(
          entryFor(container),
          const PartySendBlipEntry(attempts: 0, retryScheduled: false),
        );
      },
    );

    test('sendMessage reports true for a normal send', () async {
      final (container, _, _, _, _) = await setUpBlip();
      expect(
        await container
            .read(chatViewModelProvider.notifier)
            .sendMessage(text: 'gg'),
        isTrue,
      );
    });

    test('sendMessage reports false before a channel is open', () async {
      final ProviderContainer container = _container(
        openTestDatabase(),
        _SendAdapter(serverMessageId: _snowflakeForUtc(DateTime.utc(2026))),
      );
      addTearDown(container.dispose);
      expect(
        await container
            .read(chatViewModelProvider.notifier)
            .sendMessage(text: 'gg'),
        isFalse,
      );
    });

    test('sendMessage reports false while guild permissions are still '
        'loading', () async {
      final db = openTestDatabase();
      await db.guildDao.upsertServer(
        ServersCompanion.insert(id: 'guild-1', name: 'Guild'),
      );
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'general',
        ),
      );
      final _SendAdapter adapter = _SendAdapter(
        serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
      );
      final container = _container(db, adapter);
      addTearDown(container.dispose);
      final notifier = container.read(chatViewModelProvider.notifier);
      await notifier.switchChannel('channel-1');
      await _flushAsync();

      expect(await notifier.sendMessage(text: 'hi'), isFalse);
      expect(adapter.messagePostCount, 0);
    });
  });

  test('a short send rate limit is retried automatically', () async {
    final (container, adapter, serverMessageId) = await setUpChannel();
    adapter.rateLimitedSends = 1;
    final notifier = container.read(chatViewModelProvider.notifier);

    await notifier.sendMessage(text: 'burst');
    await _flushAsync();
    await Future<void>.delayed(const Duration(milliseconds: 150));
    await _flushAsync();

    final ChatViewState state = container.read(chatViewModelProvider);
    expect(adapter.messagePostCount, 2);
    expect(state.errorMessage, isNull);
    expect(state.messages.single.id, serverMessageId);
    expect(state.messages.single.hasFailed, isFalse);
  });

  test('a send rate limit fails after two automatic retries', () async {
    final (container, adapter, _) = await setUpChannel();
    adapter.rateLimitedSends = 3;
    final notifier = container.read(chatViewModelProvider.notifier);

    await notifier.sendMessage(text: 'burst');
    await _flushAsync();
    await Future<void>.delayed(const Duration(milliseconds: 300));
    await _flushAsync();

    final ChatViewState state = container.read(chatViewModelProvider);
    expect(adapter.messagePostCount, 3);
    expect(state.messages.single.hasFailed, isTrue);
  });

  test('a long send rate limit is not retried automatically', () async {
    final (container, adapter, _) = await setUpChannel();
    adapter
      ..rateLimitedSends = 1
      ..rateLimitRetryAfterSeconds = 60;
    final notifier = container.read(chatViewModelProvider.notifier);

    await notifier.sendMessage(text: 'burst');
    await _flushAsync();

    final ChatViewState state = container.read(chatViewModelProvider);
    expect(adapter.messagePostCount, 1);
    expect(state.messages.single.hasFailed, isTrue);
  });

  test(
    'an attachment send cancelled during a rate limit wait is not resent',
    () async {
      final _SendAdapter adapter =
          _SendAdapter(
              serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
            )
            ..rateLimitedSends = 1
            ..rateLimitRetryAfterSeconds = 0.2;
      final (container, _, _) = await setUpChannel(
        adapter: adapter,
        overrides: <Override>[
          maxAttachmentFileBytesProvider.overrideWithValue(25 * 1024 * 1024),
          attachmentUploadClientProvider.overrideWithValue(
            _ImmediateUploadClient(apiDio: Dio(), uploadDio: Dio()),
          ),
        ],
      );
      final notifier = container.read(chatViewModelProvider.notifier);
      final validation = await container
          .read(
            cloudUploadControllerProvider(
              readAccountUserId(container),
              'channel-1',
            ).notifier,
          )
          .addFiles(<ComposerUploadFile>[
            composerUploadFile(
              XFile.fromData(Uint8List.fromList(<int>[1, 2, 3]), name: 'a.png'),
            ),
          ]);
      expect(validation.isValid, isTrue);

      unawaited(notifier.sendMessage(text: 'pic'));
      await _flushAsync();
      expect(adapter.messagePostCount, 1);
      final Message optimistic = container
          .read(chatViewModelProvider)
          .messages
          .lastWhere(
            (Message m) => m.deliveryState == MessageDeliveryState.sending,
          );

      notifier.cancelSendingMessage(optimistic.id);
      await Future<void>.delayed(const Duration(milliseconds: 400));
      await _flushAsync();

      expect(adapter.messagePostCount, 1);
      expect(
        container
            .read(chatViewModelProvider)
            .messages
            .any((Message m) => m.id == optimistic.id),
        isFalse,
      );
    },
  );

  group('a rate limit wait', () {
    void switchAccount(ProviderContainer container) =>
        (container.read(currentUserIdProvider.notifier) as SwitchableUser)
            .switchTo('someone-else');

    test('does not resend the text from the next account', () async {
      final (container, adapter, _) = await setUpChannel();
      adapter
        ..rateLimitedSends = 1
        ..rateLimitRetryAfterSeconds = 0.2;

      await container
          .read(chatViewModelProvider.notifier)
          .sendMessage(text: 'private');
      await _flushAsync();
      expect(adapter.messagePostCount, 1);

      switchAccount(container);
      await Future<void>.delayed(const Duration(milliseconds: 400));
      await _flushAsync();

      expect(adapter.messagePostCount, 1);
      expect(container.read(chatViewModelProvider).messages, isEmpty);
      expect(container.read(toastProvider), isEmpty);
    });

    test('does not send a forward from the next account', () async {
      final (container, adapter, _) = await setUpChannel();
      await container
          .read(fluxerDatabaseProvider)
          .messageDao
          .upsertMessage(
            MessagesCompanion.insert(
              id: '10',
              channelId: 'channel-1',
              authorId: 'other',
              content: 'original',
              timestamp: DateTime.utc(2026, 6, 15, 12),
            ),
          );
      adapter
        ..rateLimitedSends = 1
        ..rateLimitRetryAfterSeconds = 0.2;
      await container
          .read(chatViewModelProvider.notifier)
          .forwardMessage(
            sourceChannelId: 'channel-1',
            sourceMessageId: '10',
            destinationChannelIds: <String>['channel-1'],
            comment: 'look',
          );
      await _flushAsync();
      expect(adapter.messagePostCount, 1);

      switchAccount(container);
      await Future<void>.delayed(const Duration(milliseconds: 400));
      await _flushAsync();

      expect(adapter.messagePostCount, 1);
    });

    test('ends quietly when the chat is gone', () async {
      final (container, adapter, _) = await setUpChannel();
      adapter
        ..rateLimitedSends = 1
        ..rateLimitRetryAfterSeconds = 0.2;
      await container
          .read(chatViewModelProvider.notifier)
          .sendMessage(text: 'bye');
      await _flushAsync();

      container.dispose();
      await Future<void>.delayed(const Duration(milliseconds: 400));

      expect(adapter.messagePostCount, 1);
    });

    test('does not resend a retried message from the next account', () async {
      final (container, adapter, _) = await setUpChannel();
      final ChatViewModel notifier = container.read(
        chatViewModelProvider.notifier,
      );
      adapter.failureCode = '0';
      await notifier.sendMessage(text: 'private');
      await _flushAsync();
      adapter
        ..failureCode = null
        ..rateLimitedSends = 1
        ..rateLimitRetryAfterSeconds = 0.2;
      unawaited(
        notifier.retryMessageSend(
          container.read(chatViewModelProvider).messages.first.id,
        ),
      );
      await _flushAsync();
      expect(adapter.messagePostCount, 2);

      switchAccount(container);
      await Future<void>.delayed(const Duration(milliseconds: 400));
      await _flushAsync();

      expect(adapter.messagePostCount, 2);
      expect(container.read(chatViewModelProvider).messages, isEmpty);
    });
  });

  group('a message left unsent past the duplicate check of the server', () {
    final DateTime sentAt = DateTime.now().toUtc().subtract(
      const Duration(minutes: 10),
    );
    final String oldNonce = _snowflakeForUtc(sentAt);
    final Map<String, Object?> delivered = _messageJson(
      id: _snowflakeForUtc(sentAt.add(const Duration(seconds: 1))),
      channelId: 'channel-1',
      authorId: 'me',
      content: 'offline',
    );

    /// A failed message from ten minutes ago, as a restart restores it.
    Future<
      (ProviderContainer, _SendAdapter, ChatViewModel, _StateGatewayConnection)
    >
    setUpOldSend({Map<String, Object?> extra = const {}}) async {
      final FluxerDatabase db = openTestDatabase();
      await db.localMessageSendsDao.upsert(
        clientNonce: oldNonce,
        channelId: 'channel-1',
        authorId: 'me',
        payloadJson: jsonEncode(<String, Object?>{
          'content': 'offline',
          'timestamp': sentAt.millisecondsSinceEpoch,
          'maybe_created': false,
          ...extra,
        }),
      );
      final _StateGatewayConnection connection = _StateGatewayConnection()
        ..current = GatewayState.reconnecting;
      addTearDown(connection.dispose);
      final (container, adapter, _) = await setUpChannel(
        database: db,
        overrides: <Override>[
          gatewayHasAuthTokenProvider.overrideWithValue(true),
          gatewayConnectionProvider.overrideWithValue(connection),
        ],
      );
      final ChatViewModel notifier = container.read(
        chatViewModelProvider.notifier,
      );
      expect(
        container.read(chatViewModelProvider).messages.single.hasFailed,
        isTrue,
      );
      return (container, adapter, notifier, connection);
    }

    test('is not posted again when the server has it', () async {
      final (container, adapter, notifier, _) = await setUpOldSend();
      adapter.latestMessages.add(delivered);

      await notifier.retryMessageSend(oldNonce);
      await _flushAsync();

      expect(adapter.messagePostCount, 0);
      final Message message = container
          .read(chatViewModelProvider)
          .messages
          .single;
      expect(message.id, delivered['id']);
      expect(message.hasFailed, isFalse);
    });

    test('is not posted again after the connection returns', () async {
      final (container, adapter, notifier, connection) = await setUpOldSend();
      adapter.connectionErrorSends = 1;
      await notifier.retryMessageSend(oldNonce);
      await _flushAsync();
      expect(adapter.messagePostCount, 1);
      expect(
        container.read(chatViewModelProvider).messages.single.isSending,
        isTrue,
      );

      // It had arrived; only the answer was lost.
      adapter.latestMessages.add(delivered);
      connection.current = GatewayState.connected;
      container.read(gatewaySessionRecoveryProvider.notifier).bump();
      await _flushAsync();

      expect(adapter.messagePostCount, 1);
      expect(
        container.read(chatViewModelProvider).messages.single.id,
        delivered['id'],
      );
    });

    test('is not posted again when recovery has just saved it', () async {
      final (container, adapter, notifier, _) = await setUpOldSend();
      adapter.latestMessages.add(delivered);
      await container
          .read(fluxerDatabaseProvider)
          .messageDao
          .upsertMessage(
            MessagesCompanion.insert(
              id: delivered['id']! as String,
              channelId: 'channel-1',
              authorId: 'me',
              content: 'offline',
              timestamp: sentAt.add(const Duration(seconds: 1)),
            ),
          );

      await notifier.retryMessageSend(oldNonce);
      await _flushAsync();

      expect(adapter.messagePostCount, 0);
      expect(
        container.read(chatViewModelProvider).messages.single.id,
        delivered['id'],
      );
    });

    test('is kept, not posted, while the server cannot be asked', () async {
      final (container, adapter, notifier, connection) = await setUpOldSend();
      connection.current = GatewayState.connected;
      adapter.failLatestFetch = true;

      await notifier.retryMessageSend(oldNonce);
      await _flushAsync();
      expect(adapter.messagePostCount, 0);
      expect(
        container.read(chatViewModelProvider).messages.first.hasFailed,
        isTrue,
      );

      adapter.failLatestFetch = false;
      await notifier.retryMessageSend(oldNonce);
      await _flushAsync();
      expect(adapter.messagePostCount, 1);
      expect(adapter.lastBody?['content'], 'offline');
    });

    for (final bool lookupFails in <bool>[true, false]) {
      test('can be discarded without deleting a message like it, after a '
          'lookup that ${lookupFails ? 'failed' : 'found nothing'}', () async {
        final (container, adapter, notifier, connection) = await setUpOldSend();
        connection.current = GatewayState.connected;
        adapter
          ..failLatestFetch = lookupFails
          ..failureCode = '0';
        await notifier.retryMessageSend(oldNonce);
        await _flushAsync();
        adapter.failLatestFetch = false;

        // The player sends the same words from the phone instead.
        adapter.latestMessages.add(delivered);
        notifier.deleteFailedMessage(
          container.read(chatViewModelProvider).messages.first.id,
        );
        await _flushAsync();

        expect(adapter.deletedPaths, isEmpty);
      });
    }

    test('can be discarded during the lookup without deleting a message like '
        'it', () async {
      final (container, adapter, notifier, connection) = await setUpOldSend();
      connection.current = GatewayState.connected;
      adapter
        ..holdLatestFetch = true
        ..latestMessages.add(delivered);
      final Future<void> retry = notifier.retryMessageSend(oldNonce);
      await pumpEventQueue();

      notifier.cancelSendingMessage(
        container.read(chatViewModelProvider).messages.first.id,
      );
      adapter.releaseLatestFetch();
      await retry;
      await _flushAsync();

      expect(adapter.messagePostCount, 0);
      expect(adapter.deletedPaths, isEmpty);
    });

    test('is not posted again when it is saved media the server has', () async {
      final (container, adapter, notifier, _) = await setUpOldSend(
        extra: <String, Object?>{
          'content': '',
          'reply_mention': true,
          'favorite_meme_id': '77',
          'favorite_meme_filename': 'meme.png',
        },
      );
      adapter.latestMessages.add(<String, Object?>{
        ...delivered,
        'content': '',
        'attachments': <Object?>[
          <String, Object?>{
            'id': '5',
            'filename': 'meme.png',
            'size': 1,
            'flags': 0,
          },
        ],
      });

      await notifier.retryMessageSend(oldNonce);
      await _flushAsync();

      expect(adapter.messagePostCount, 0);
      expect(
        container.read(chatViewModelProvider).messages.single.id,
        delivered['id'],
      );
    });

    test('saved media keeps its filename for a later start', () async {
      final (container, adapter, _) = await setUpChannel();
      adapter.holdSend = true;
      addTearDown(adapter.releaseSend);
      await container
          .read(chatViewModelProvider.notifier)
          .sendFavoriteMemeMessage(
            const FavoriteMeme(
              id: '77',
              userId: 'me',
              name: 'meme',
              altText: null,
              tags: <String>[],
              attachmentId: '5',
              filename: 'meme.png',
              contentType: 'image/png',
              contentHash: null,
              size: 1,
              width: null,
              height: null,
              duration: null,
              isGifv: false,
              url: 'https://media.example/meme.png',
              klipySlug: null,
              tenorSlugId: null,
            ),
          );
      await _flushAsync();

      final rows = await container
          .read(fluxerDatabaseProvider)
          .localMessageSendsDao
          .getForAuthor('me');
      expect(
        (jsonDecode(rows.single.payloadJson)
            as Map<String, dynamic>)['favorite_meme_filename'],
        'meme.png',
      );
    });

    test('a forward goes out without matching another message', () async {
      final (_, adapter, notifier, _) = await setUpOldSend(
        extra: <String, Object?>{
          'content': '',
          'forward': <String, Object?>{
            'channel_id': 'channel-1',
            'message_id': '1',
          },
        },
      );
      adapter.latestMessages.add(<String, Object?>{
        ...delivered,
        'content': '',
      });

      await notifier.retryMessageSend(oldNonce);
      await _flushAsync();

      expect(adapter.messagePostCount, 1);
    });
  });

  group('files still being sent when the account changes', () {
    Future<(ProviderContainer, _SendAdapter, _HeldUploadClient)> setUpUpload({
      bool held = true,
    }) async {
      final _HeldUploadClient client = _HeldUploadClient();
      final (container, adapter, _) = await setUpChannel(
        overrides: <Override>[
          maxAttachmentFileBytesProvider.overrideWithValue(25 * 1024 * 1024),
          attachmentUploadClientProvider.overrideWithValue(
            held
                ? client
                : _ImmediateUploadClient(apiDio: Dio(), uploadDio: Dio()),
          ),
        ],
      );
      addTearDown(adapter.releaseSend);
      await container
          .read(cloudUploadControllerProvider('me', 'channel-1').notifier)
          .addFiles(<ComposerUploadFile>[
            composerUploadFile(
              XFile.fromData(Uint8List.fromList(<int>[1, 2, 3]), name: 'a.png'),
            ),
          ]);
      return (container, adapter, client);
    }

    void switchAccount(ProviderContainer container) =>
        (container.read(currentUserIdProvider.notifier) as SwitchableUser)
            .switchTo('someone-else');

    List<String> toasts(ProviderContainer container) => <String>[
      for (final ToastEntry entry in container.read(toastProvider))
        entry.toast.message,
    ];

    test('are cancelled and the player is told', () async {
      final (container, adapter, client) = await setUpUpload();
      await container
          .read(chatViewModelProvider.notifier)
          .sendMessage(text: 'clip');
      await pumpEventQueue();
      expect(client.tokens, hasLength(1));
      expect(container.read(messageUploadSessionsProvider('me')), hasLength(1));

      switchAccount(container);
      await pumpEventQueue();

      expect(client.tokens.single.isCancelled, isTrue);
      expect(container.read(messageUploadSessionsProvider('me')), isEmpty);
      expect(toasts(container), <String>[
        container.read(appLocalizationsProvider).accountSwitchUploadCancelled,
      ]);
      expect(adapter.messagePostCount, 0);
      expect(container.read(chatViewModelProvider).messages, isEmpty);
    });

    test('are not sent after the files ahead of them', () async {
      final (container, adapter, _) = await setUpUpload(held: false);
      await container
          .read(interfaceExtrasPreferencesProvider.notifier)
          .set(InterfaceExtraFlag.sequentialFileSend, value: true);
      adapter.holdSend = true;
      final ChatViewModel notifier = container.read(
        chatViewModelProvider.notifier,
      );
      await notifier.sendMessage(text: 'first');
      await pumpEventQueue();
      await container
          .read(cloudUploadControllerProvider('me', 'channel-1').notifier)
          .addFiles(<ComposerUploadFile>[
            composerUploadFile(
              XFile.fromData(Uint8List.fromList(<int>[4]), name: 'b.png'),
            ),
          ]);
      await notifier.sendMessage(text: 'second');
      await pumpEventQueue();
      expect(adapter.messagePostCount, 1);

      switchAccount(container);
      adapter.releaseSend();
      await _flushAsync();

      expect(adapter.messagePostCount, 1);
    });

    test('are left alone once the server has all of it', () async {
      final (container, adapter, _) = await setUpUpload(held: false);
      adapter.holdSend = true;
      await container
          .read(chatViewModelProvider.notifier)
          .sendMessage(text: 'clip');
      await pumpEventQueue();
      expect(adapter.messagePostCount, 1);
      container
          .read(cloudUploadControllerProvider('me', 'channel-1').notifier)
          .reportSendProgress(
            container.read(messageUploadSessionsProvider('me')).keys.single,
            10,
            10,
            showProgress: true,
          );

      switchAccount(container);
      adapter.releaseSend();
      await _flushAsync();

      expect(adapter.postedContents, <String>['clip']);
      expect(toasts(container), isEmpty);
      expect(container.read(messageUploadSessionsProvider('me')), isEmpty);
    });

    test('are reported when they were waiting out a rate limit', () async {
      final (container, adapter, _) = await setUpUpload(held: false);
      adapter
        ..rateLimitedSends = 1
        ..rateLimitRetryAfterSeconds = 0.2;
      await container
          .read(chatViewModelProvider.notifier)
          .sendMessage(text: 'clip');
      await pumpEventQueue();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(adapter.messagePostCount, 1);

      switchAccount(container);
      await Future<void>.delayed(const Duration(milliseconds: 400));
      await _flushAsync();

      expect(adapter.messagePostCount, 1);
      expect(toasts(container), <String>[
        container.read(appLocalizationsProvider).accountSwitchUploadCancelled,
      ]);
    });

    test('end without a word when signing out', () async {
      final (container, _, client) = await setUpUpload();
      final ChatViewModel notifier = container.read(
        chatViewModelProvider.notifier,
      );
      await notifier.sendMessage(text: 'clip');
      await pumpEventQueue();

      // As signOutCurrentAccount does.
      notifier.partyEndUploads();
      container
        ..invalidate(currentUserIdProvider)
        ..invalidate(chatViewModelProvider);
      await pumpEventQueue();

      expect(client.tokens.single.isCancelled, isTrue);
      expect(container.read(messageUploadSessionsProvider('me')), isEmpty);
      expect(toasts(container), isEmpty);
    });

    test('end without an error while signing out takes its time', () async {
      final (container, adapter, _) = await setUpUpload(held: false);
      adapter.holdSend = true;
      final ChatViewModel notifier = container.read(
        chatViewModelProvider.notifier,
      );
      await notifier.sendMessage(text: 'clip');
      await pumpEventQueue();
      expect(adapter.messagePostCount, 1);

      // Signing out then waits for the connection to close.
      notifier.partyEndUploads();
      await _flushAsync();

      expect(container.read(chatViewModelProvider).messages, isEmpty);
      expect(toasts(container), isEmpty);
    });

    test('say nothing of a message that had already failed', () async {
      final (container, adapter, _) = await setUpUpload(held: false);
      adapter.failureCode = '0';
      final ChatViewModel notifier = container.read(
        chatViewModelProvider.notifier,
      );
      await notifier.sendMessage(text: 'clip');
      await _flushAsync();
      expect(container.read(messageUploadSessionsProvider('me')), hasLength(1));
      expect(notifier.partyUploadsUnderWay(), isEmpty);

      switchAccount(container);
      await pumpEventQueue();

      expect(toasts(container), isEmpty);
      expect(container.read(messageUploadSessionsProvider('me')), isEmpty);
    });
  });

  test('no-op edit warning uses app locale', () async {
    final FluxerLocalizations l10n = lookupFluxerLocalizations(
      const ui.Locale('fr'),
    );
    final (container, _, _) = await setUpChannel(
      overrides: <Override>[appLocalizationsProvider.overrideWithValue(l10n)],
    );
    final ChatViewModel notifier = container.read(
      chatViewModelProvider.notifier,
    );
    await (notifier
          ..startEdit(_msg(id: 'message-1', authorId: 'me', content: 'same')))
        .saveEditedMessage(text: 'same');

    expect(
      container.read(toastProvider).single.toast.message,
      l10n.chatEditNoChanges,
    );
  });

  test('jump to latest preserves an optimistic sending message', () async {
    final (container, adapter, notifier) = await setUpDetachedChannel(
      holdSend: true,
    );

    await notifier.sendMessage(text: 'pending');
    final Message optimistic = container
        .read(chatViewModelProvider)
        .messages
        .firstWhere(
          (Message message) =>
              message.deliveryState == MessageDeliveryState.sending,
        );

    final bool started = await notifier.jumpToLatestMessages();

    final ChatViewState jumped = container.read(chatViewModelProvider);
    expect(started, isTrue);
    expect(jumped.hasMoreNewerMessages, isFalse);
    expect(
      jumped.messages.any(
        (Message message) =>
            message.id == optimistic.id &&
            message.deliveryState == MessageDeliveryState.sending,
      ),
      isTrue,
    );

    final String latestServerId =
        adapter.latestMessages.single['id']! as String;
    container
        .read(chatReadViewportProvider.notifier)
        .setViewportActive(channelId: 'channel-1', isActive: true);
    await _flushAsync();
    container
        .read(chatReadViewportProvider.notifier)
        .updateViewport(
          channelId: 'channel-1',
          nearLoadedTail: true,
          distanceFromBottom: 0,
          sampledTailId: newestServerBackedMessageId(
            container.read(chatViewModelProvider).messages,
          ),
        );
    await _flushAsync();
    expect(adapter.ackedMessageIds, [latestServerId]);
    expect(adapter.ackedMessageIds, isNot(contains(optimistic.id)));

    adapter.releaseSend();
    await _flushAsync();
  });

  test(
    'jump to latest collapses an optimistic send matched by nonce',
    () async {
      final (container, adapter, notifier) = await setUpDetachedChannel(
        holdSend: true,
      );
      await notifier.sendMessage(text: 'pending');
      await _flushAsync();
      final Message optimistic = container
          .read(chatViewModelProvider)
          .messages
          .firstWhere(
            (Message message) =>
                message.deliveryState == MessageDeliveryState.sending,
          );
      adapter.latestMessages.add(
        _messageJson(
          id: adapter.serverMessageId,
          channelId: 'channel-1',
          authorId: 'me',
          content: 'pending',
          nonce: optimistic.clientNonce,
        ),
      );

      await notifier.jumpToLatestMessages();
      await _flushAsync();

      final List<Message> pending = container
          .read(chatViewModelProvider)
          .messages
          .where((Message message) => message.content == 'pending')
          .toList();
      expect(pending, hasLength(1));
      expect(pending.single.id, adapter.serverMessageId);
      expect(pending.single.deliveryState, MessageDeliveryState.sent);

      adapter.releaseSend();
      await _flushAsync();
      expect(
        container
            .read(chatViewModelProvider)
            .messages
            .where((Message message) => message.content == 'pending'),
        hasLength(1),
      );
    },
  );

  test(
    'gateway create after a page insert keeps a single delivered row',
    () async {
      final (container, adapter, notifier) = await setUpDetachedChannel(
        holdSend: true,
      );
      await notifier.sendMessage(text: 'pending');
      await _flushAsync();
      final Message optimistic = container
          .read(chatViewModelProvider)
          .messages
          .firstWhere(
            (Message message) =>
                message.deliveryState == MessageDeliveryState.sending,
          );
      adapter.latestMessages.add(
        _messageJson(
          id: adapter.serverMessageId,
          channelId: 'channel-1',
          authorId: 'me',
          content: 'pending',
        ),
      );

      await notifier.jumpToLatestMessages();
      await _flushAsync();

      container
          .read(messageRealtimeBusProvider)
          .emit(
            testMessageCreated(
              MessageCreateEvent(
                message: MessageResponseSchema.fromJson(
                  _messageJson(
                    id: adapter.serverMessageId,
                    channelId: 'channel-1',
                    authorId: 'me',
                    content: 'pending',
                    nonce: optimistic.clientNonce,
                  ),
                ),
              ),
            ),
          );
      await _flushAsync();
      await _flushAsync();

      final List<Message> pending = container
          .read(chatViewModelProvider)
          .messages
          .where((Message message) => message.content == 'pending')
          .toList();
      expect(pending.map((Message message) => message.id).toSet(), {
        adapter.serverMessageId,
      });
      expect(pending, hasLength(1));

      adapter.releaseSend();
      await _flushAsync();
    },
  );

  test(
    'http failure after gateway replace does not mark the send failed',
    () async {
      final String serverMessageId = _snowflakeForUtc(
        DateTime.utc(2026, 6, 16, 12),
      );
      final _SendAdapter adapter = _SendAdapter(
        serverMessageId: serverMessageId,
      )..holdSend = true;
      final (container, _, _) = await setUpChannel(adapter: adapter);
      final notifier = container.read(chatViewModelProvider.notifier);
      unawaited(notifier.sendMessage(text: 'hi'));
      await _flushAsync();
      final Message optimistic = container
          .read(chatViewModelProvider)
          .messages
          .lastWhere(
            (Message message) =>
                message.deliveryState == MessageDeliveryState.sending,
          );

      container
          .read(messageRealtimeBusProvider)
          .emit(
            testMessageCreated(
              MessageCreateEvent(
                message: MessageResponseSchema.fromJson(
                  _messageJson(
                    id: serverMessageId,
                    channelId: 'channel-1',
                    authorId: 'me',
                    content: 'hi',
                    nonce: optimistic.clientNonce,
                  ),
                ),
              ),
            ),
          );
      await _flushAsync();
      await _flushAsync();
      expect(
        container.read(chatViewModelProvider).messages.last.id,
        serverMessageId,
      );

      adapter
        ..failureCode = '0'
        ..releaseSend();
      await _flushAsync();

      final ChatViewState state = container.read(chatViewModelProvider);
      expect(
        state.messages.where((Message m) => m.content == 'hi'),
        hasLength(1),
      );
      expect(state.messages.last.id, serverMessageId);
      expect(state.messages.last.deliveryState, MessageDeliveryState.sent);
      expect(state.messages.last.hasFailed, isFalse);
    },
  );

  test(
    'recovery ignores an optimistic tail when checking detached overlap',
    () async {
      final (container, adapter, notifier) = await setUpDetachedChannel(
        holdSend: true,
      );
      await notifier.sendMessage(text: 'pending');
      final List<String> beforeIds = container
          .read(chatViewModelProvider)
          .messages
          .map((Message message) => message.id)
          .toList();
      final String latestServerId =
          adapter.latestMessages.single['id']! as String;

      await notifier.refreshAfterSessionRecovery();
      await _flushAsync();

      final ChatViewState after = container.read(chatViewModelProvider);
      expect(after.messages.map((Message message) => message.id), beforeIds);
      expect(after.messages.any(isLocalOnlyMessage), isTrue);
      expect(
        after.messages.map((Message message) => message.id),
        isNot(contains(latestServerId)),
      );
      expect(after.hasMoreNewerMessages, isTrue);

      adapter.releaseSend();
      await _flushAsync();
    },
  );

  test('jump to latest returns false while a jump is in flight', () async {
    final (container, adapter, notifier) = await setUpDetachedChannel(
      holdLatestFetch: true,
    );

    final Future<bool> firstJump = notifier.jumpToLatestMessages();
    expect(container.read(chatViewModelProvider).isSyncingMessages, isTrue);

    expect(await notifier.jumpToLatestMessages(), isFalse);

    adapter.releaseLatestFetch();
    expect(await firstJump, isTrue);
    expect(container.read(chatViewModelProvider).isSyncingMessages, isFalse);
    await _flushAsync();
  });

  test(
    'slowmode cooldown is not shortened by a device clock ahead of the server',
    () async {
      final DateTime acceptedAt = DateTime.now().toUtc().subtract(
        const Duration(seconds: 30),
      );
      final (container, _, _) = await setUpChannel(
        adapter: _SendAdapter(serverMessageId: _snowflakeForUtc(acceptedAt)),
        overrides: <Override>[
          isSlowmodeImmuneProvider(
            'channel-1',
          ).overrideWith((ref) => Future<bool>.value(false)),
        ],
      );

      await container
          .read(chatViewModelProvider.notifier)
          .sendMessage(text: 'hello');
      await _flushAsync();

      final Duration remaining = container
          .read(slowmodeTrackerProvider.notifier)
          .remainingFor('channel-1', 10);
      expect(remaining, greaterThan(const Duration(seconds: 9)));
      expect(remaining, lessThanOrEqualTo(const Duration(seconds: 10)));
    },
  );

  test(
    'slowmode arms when the gateway reconciles an attachment send first',
    () async {
      final _SendAdapter adapter = _SendAdapter(
        serverMessageId: _snowflakeForUtc(DateTime.now().toUtc()),
      )..holdSend = true;
      final (container, _, serverMessageId) = await setUpChannel(
        adapter: adapter,
        overrides: <Override>[
          maxAttachmentFileBytesProvider.overrideWithValue(25 * 1024 * 1024),
          attachmentUploadClientProvider.overrideWithValue(
            _ImmediateUploadClient(apiDio: Dio(), uploadDio: Dio()),
          ),
          isSlowmodeImmuneProvider(
            'channel-1',
          ).overrideWith((ref) => Future<bool>.value(false)),
        ],
      );
      final notifier = container.read(chatViewModelProvider.notifier);
      final validation = await container
          .read(
            cloudUploadControllerProvider(
              readAccountUserId(container),
              'channel-1',
            ).notifier,
          )
          .addFiles(<ComposerUploadFile>[
            composerUploadFile(
              XFile.fromData(Uint8List.fromList(<int>[1, 2, 3]), name: 'a.png'),
            ),
          ]);
      expect(validation.isValid, isTrue);

      unawaited(notifier.sendMessage(text: 'pic'));
      await pumpEventQueue();
      final Message optimistic = container
          .read(chatViewModelProvider)
          .messages
          .lastWhere(
            (Message m) => m.deliveryState == MessageDeliveryState.sending,
          );

      container
          .read(messageRealtimeBusProvider)
          .emit(
            testMessageCreated(
              MessageCreateEvent(
                message: MessageResponseSchema.fromJson(
                  _messageJson(
                    id: serverMessageId,
                    channelId: 'channel-1',
                    authorId: 'me',
                    content: 'pic',
                    nonce: optimistic.clientNonce,
                  ),
                ),
              ),
            ),
          );
      await _flushAsync();
      await _flushAsync();
      expect(
        container
            .read(chatViewModelProvider)
            .messages
            .any((Message m) => m.id == optimistic.id),
        isFalse,
      );

      adapter.releaseSend();
      await _flushAsync();

      expect(
        container
            .read(slowmodeTrackerProvider.notifier)
            .remainingFor('channel-1', 30),
        greaterThan(Duration.zero),
      );
    },
  );

  group('Party: a quick message', () {
    /// The composer's channel is channel-1; channel-2 is another DM and
    /// guild-channel a guild channel with [everyone] permissions.
    Future<(ProviderContainer, _SendAdapter, ChatViewModel)> setUpQuick({
      _SendAdapter? adapter,
      int? everyone,
      bool member = true,
      int slowmode = 0,
      List<Override> overrides = const <Override>[],
      FluxerDatabase? database,
    }) async {
      final (container, sendAdapter, _) = await setUpChannel(
        adapter: adapter,
        overrides: overrides,
        database: database,
      );
      final FluxerDatabase db = container.read(fluxerDatabaseProvider);
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(id: 'channel-2', guildId: '', name: 'dm2'),
      );
      await db.guildDao.upsertServer(
        ServersCompanion.insert(
          id: 'guild-1',
          name: 'Guild',
          ownerId: const Value('owner'),
        ),
      );
      await db.roleDao.upsertRoles(<RolesCompanion>[
        RolesCompanion.insert(
          id: 'guild-1',
          guildId: 'guild-1',
          name: '@everyone',
          permissions: Value(
            '${everyone ?? Permission.viewChannel.value | Permission.sendMessages.value}',
          ),
        ),
      ]);
      if (member) {
        await db.memberDao.upsertMember(
          MembersCompanion.insert(userId: 'me', guildId: 'guild-1'),
        );
      }
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'guild-channel',
          guildId: 'guild-1',
          name: 'raid',
          rateLimitPerUser: Value(slowmode),
        ),
      );
      return (
        container,
        sendAdapter,
        container.read(chatViewModelProvider.notifier),
      );
    }

    test('goes to a channel that is not open', () async {
      final (container, adapter, notifier) = await setUpQuick();

      final PartyQuickSendOutcome outcome = await notifier
          .partySendQuickMessage(
            channelId: 'guild-channel',
            guildId: 'guild-1',
            content: 'on my way',
          );
      await _flushAsync();

      expect(outcome, PartyQuickSendOutcome.sent);
      expect(adapter.postedChannelIds, <String>['guild-channel']);
      expect(adapter.lastBody?['content'], 'on my way');
      expect(
        container.read(chatViewModelProvider).messages,
        isEmpty,
        reason: 'the open channel shows nothing of it',
      );
      expect(container.read(chatViewModelProvider).channelId, 'channel-1');
    });

    test('shows in the open channel and leaves the composer alone', () async {
      final _SendAdapter held = _SendAdapter(
        serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
      )..holdSend = true;
      final (container, adapter, notifier) = await setUpQuick(
        adapter: held,
        overrides: <Override>[
          maxAttachmentFileBytesProvider.overrideWithValue(25 * 1024 * 1024),
        ],
      );
      addTearDown(adapter.releaseSend);
      final CloudUploadController files = container.read(
        cloudUploadControllerProvider(
          readAccountUserId(container),
          'channel-1',
        ).notifier,
      );
      await files.addFiles(<ComposerUploadFile>[
        composerUploadFile(
          XFile.fromData(Uint8List.fromList(<int>[1, 2, 3]), name: 'a.png'),
        ),
      ]);
      notifier
        ..startReply(_msg(id: '10', authorId: 'other', content: 'q'))
        ..updateMessageText('half a sent');

      final Future<PartyQuickSendOutcome> sending = notifier
          .partySendQuickMessage(
            channelId: 'channel-1',
            guildId: null,
            content: 'brb',
          );
      await _flushAsync();

      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.messages.single.content, 'brb');
      expect(state.messages.single.isSending, isTrue);
      expect(state.replyingTo?.id, '10');
      expect(state.messageText, 'half a sent');
      expect(
        container
            .read(
              cloudUploadControllerProvider(
                readAccountUserId(container),
                'channel-1',
              ),
            )
            .items,
        hasLength(1),
      );

      adapter.releaseSend();
      expect(await sending, PartyQuickSendOutcome.sent);
      expect(adapter.lastBody?['message_reference'], isNull);
      expect(adapter.lastBody?['attachments'], anyOf(isNull, isEmpty));
    });

    test('keeps an edit that is under way', () async {
      final (container, adapter, notifier) = await setUpQuick();
      notifier.startEdit(_msg(id: '10', authorId: 'me', content: 'old'));

      expect(
        await notifier.partySendQuickMessage(
          channelId: 'channel-1',
          guildId: null,
          content: 'brb',
        ),
        PartyQuickSendOutcome.sent,
      );

      await _flushAsync();
      expect(adapter.editRequestCount, 0);
      expect(container.read(chatViewModelProvider).editingMessage?.id, '10');
    });

    test(
      'is refused, unsent and unshown, where the player may not write',
      () async {
        final (container, adapter, notifier) = await setUpQuick(
          everyone: Permission.viewChannel.value,
        );
        expect(
          await notifier.partySendQuickMessage(
            channelId: 'guild-channel',
            guildId: 'guild-1',
            content: 'hi',
          ),
          PartyQuickSendOutcome.noPermission,
        );
        expect(adapter.messagePostCount, 0);
        expect(
          container.read(toastProvider),
          isEmpty,
          reason: 'the caller says it',
        );
      },
    );

    test('is refused while permissions are not known', () async {
      final (_, adapter, notifier) = await setUpQuick(member: false);
      expect(
        await notifier.partySendQuickMessage(
          channelId: 'guild-channel',
          guildId: 'guild-1',
          content: 'hi',
        ),
        PartyQuickSendOutcome.notReady,
      );
      expect(adapter.messagePostCount, 0);
    });

    test('is refused during slow mode', () async {
      final (container, adapter, notifier) = await setUpQuick(slowmode: 30);
      container
          .read(slowmodeTrackerProvider.notifier)
          .updateSendTimestamp('guild-channel', DateTime.now());
      expect(
        await notifier.partySendQuickMessage(
          channelId: 'guild-channel',
          guildId: 'guild-1',
          content: 'hi',
        ),
        PartyQuickSendOutcome.slowmode,
      );
      expect(adapter.messagePostCount, 0);
    });

    test(
      'a deleted guild channel is gone; a DM without a row is sent',
      () async {
        final (_, adapter, notifier) = await setUpQuick();
        expect(
          await notifier.partySendQuickMessage(
            channelId: 'deleted',
            guildId: 'guild-1',
            content: 'hi',
          ),
          PartyQuickSendOutcome.channelGone,
        );
        expect(adapter.messagePostCount, 0);

        expect(
          await notifier.partySendQuickMessage(
            channelId: 'new-dm',
            guildId: null,
            content: 'hi',
          ),
          PartyQuickSendOutcome.sent,
        );
        await _flushAsync();
        expect(adapter.postedChannelIds, <String>['new-dm']);
      },
    );

    test('never pings everyone, also not from a failed copy', () async {
      final _SendAdapter failing = _SendAdapter(
        serverMessageId: '1',
        failureCode: 'MISSING_PERMISSIONS',
        failureStatus: 403,
      );
      final (container, adapter, notifier) = await setUpQuick(adapter: failing);
      expect(
        await notifier.partySendQuickMessage(
          channelId: 'channel-1',
          guildId: null,
          content: '@everyone push <@&42> mid <@7>',
        ),
        PartyQuickSendOutcome.failed,
      );
      await _flushAsync();
      expect(adapter.lastBody?['content'], 'everyone push mid <@7>');
      final Message failed = container
          .read(chatViewModelProvider)
          .messages
          .single;
      expect(failed.hasFailed, isTrue);
      expect(failed.content, 'everyone push mid <@7>');

      expect(
        await notifier.partySendQuickMessage(
          channelId: 'channel-1',
          guildId: null,
          content: '<@&42>',
        ),
        PartyQuickSendOutcome.empty,
      );
      expect(adapter.messagePostCount, 1);
    });

    test('waits for the connection in the open channel', () async {
      final _StateGatewayConnection connection = _StateGatewayConnection()
        ..current = GatewayState.reconnecting;
      addTearDown(connection.dispose);
      final (container, adapter, notifier) = await setUpQuick(
        overrides: <Override>[
          gatewayHasAuthTokenProvider.overrideWithValue(true),
          gatewayConnectionProvider.overrideWithValue(connection),
        ],
      );
      adapter.connectionErrorSends = 1;

      expect(
        await notifier.partySendQuickMessage(
          channelId: 'channel-1',
          guildId: null,
          content: 'brb',
        ),
        PartyQuickSendOutcome.waiting,
      );
      expect(
        container.read(chatViewModelProvider).messages.single.isSending,
        isTrue,
      );
    });

    test('is kept as failed in a channel that is not open', () async {
      final _StateGatewayConnection connection = _StateGatewayConnection()
        ..current = GatewayState.reconnecting;
      addTearDown(connection.dispose);
      final (container, adapter, notifier) = await setUpQuick(
        overrides: <Override>[
          gatewayHasAuthTokenProvider.overrideWithValue(true),
          gatewayConnectionProvider.overrideWithValue(connection),
        ],
      );
      adapter.connectionErrorSends = 1;

      expect(
        await notifier.partySendQuickMessage(
          channelId: 'channel-2',
          guildId: null,
          content: 'brb',
        ),
        PartyQuickSendOutcome.failed,
      );

      await notifier.switchChannel('channel-2');
      await _flushAsync();
      final Message kept = container
          .read(chatViewModelProvider)
          .messages
          .single;
      expect(kept.content, 'brb');
      expect(kept.hasFailed, isTrue);
    });

    test('is dropped when the account changes before it is posted', () async {
      final (container, adapter, notifier) = await setUpQuick();

      final Future<PartyQuickSendOutcome> sending = notifier
          .partySendQuickMessage(
            channelId: 'guild-channel',
            guildId: 'guild-1',
            content: 'hi',
          );
      (container.read(currentUserIdProvider.notifier) as SwitchableUser)
          .switchTo('someone-else');

      expect(await sending, PartyQuickSendOutcome.cancelled);
      await _flushAsync();
      expect(adapter.messagePostCount, 0);
    });

    // One case per wait of the preparation. Without its check, each of the
    // first three would report what the next account may do there, and the
    // last would leave this account's text in the other one's chat.
    group('is dropped when the account changes', () {
      void switchAccount(ProviderContainer container) =>
          (container.read(currentUserIdProvider.notifier) as SwitchableUser)
              .switchTo('someone-else');

      Future<void> expectNothingLeft(
        ProviderContainer container,
        _SendAdapter adapter,
      ) async {
        await _flushAsync();
        expect(adapter.messagePostCount, 0);
        expect(container.read(chatViewModelProvider).messages, isEmpty);
        final FluxerDatabase db = container.read(fluxerDatabaseProvider);
        for (final String user in <String>['me', 'someone-else']) {
          expect(
            await db.localMessageSendsDao.getForAuthor(user),
            isEmpty,
            reason: 'nothing to resend for $user',
          );
        }
      }

      test('while the community access is checked', () async {
        final Completer<GuildComposerAccess> access =
            Completer<GuildComposerAccess>();
        final (container, adapter, notifier) = await setUpQuick(
          overrides: <Override>[
            guildMemberComposerAccessProvider(
              'guild-1',
            ).overrideWith((Ref ref) => access.future),
          ],
        );
        final Future<PartyQuickSendOutcome> sending = notifier
            .partySendQuickMessage(
              channelId: 'guild-channel',
              guildId: 'guild-1',
              content: 'hi',
            );
        await _flushAsync();
        switchAccount(container);
        access.complete(const GuildComposerAccess(canAccess: false));

        expect(await sending, PartyQuickSendOutcome.cancelled);
        await expectNothingLeft(container, adapter);
      });

      for (final (
            String name,
            String table,
            int nth,
            String channelId,
            String? guildId,
          )
          in <(String, String, int, String, String?)>[
            // The first read of the row looks up its community.
            ('the channel is read', 'channels', 2, 'deleted', 'guild-1'),
            ('permissions are read', 'members', 1, 'guild-channel', 'guild-1'),
            ('the author is read', 'users', 1, 'channel-1', null),
          ]) {
        test('while $name', () async {
          final _HeldSelect held = _HeldSelect();
          final FluxerDatabase database = FluxerDatabase.forTesting(
            NativeDatabase.memory().interceptWith(held),
          );
          addTearDown(database.close);
          final (container, adapter, notifier) = await setUpQuick(
            database: database,
            // No member row: the permissions stay unresolved.
            member: table != 'members',
            overrides: <Override>[
              guildMemberComposerAccessProvider('guild-1').overrideWith(
                (Ref ref) => Future<GuildComposerAccess>.value(
                  GuildComposerAccess.allowed,
                ),
              ),
            ],
          );
          held.arm(table, nth: nth);
          final Future<PartyQuickSendOutcome> sending = notifier
              .partySendQuickMessage(
                channelId: channelId,
                guildId: guildId,
                content: 'hi',
              );
          await held.reached.timeout(const Duration(seconds: 2));
          switchAccount(container);
          await _flushAsync();
          held.release();

          expect(await sending, PartyQuickSendOutcome.cancelled);
          await expectNothingLeft(container, adapter);
        });
      }

      test('right after it was shown', () async {
        final (container, adapter, notifier) = await setUpQuick();
        bool switched = false;
        container.listen(chatViewModelProvider, (_, ChatViewState next) {
          if (!switched && next.messages.isNotEmpty) {
            switched = true;
            switchAccount(container);
          }
        });
        expect(
          await notifier.partySendQuickMessage(
            channelId: 'channel-1',
            guildId: null,
            content: 'hi',
          ),
          PartyQuickSendOutcome.cancelled,
        );
        await _flushAsync();
        expect(switched, isTrue);
        expect(adapter.messagePostCount, 0);
        expect(container.read(chatViewModelProvider).messages, isEmpty);
      });
    });

    test('keeps its order and does not hold back a typed message', () async {
      final _SendAdapter held = _SendAdapter(
        serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
      )..holdSend = true;
      final (container, adapter, notifier) = await setUpQuick(adapter: held);
      addTearDown(adapter.releaseSend);

      final Future<PartyQuickSendOutcome> quick = notifier
          .partySendQuickMessage(
            channelId: 'channel-1',
            guildId: null,
            content: 'first',
          );
      await notifier
          .sendMessage(text: 'second')
          .timeout(const Duration(seconds: 2));
      await _flushAsync();

      expect(
        adapter.messagePostCount,
        2,
        reason: 'the typed one is on its way while the quick one hangs',
      );
      expect(
        container
            .read(chatViewModelProvider)
            .messages
            .map((Message m) => m.content),
        <String>['first', 'second'],
      );
      adapter.releaseSend();
      await quick;
      await _flushAsync();
      expect(adapter.postedContents, <String>['first', 'second']);
    });
  });

  group('deleting a message in use by the composer', () {
    Future<(ProviderContainer, ChatViewModel, Message, Message)>
    setUpTwo() async {
      final String theirsId = _snowflakeForUtc(DateTime.utc(2026, 6, 15, 12));
      final String mineId = _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12));
      final (container, _, _) = await setUpChannel(
        adapter: _SendAdapter(
          serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 17, 12)),
          latestMessages: <Map<String, Object?>>[
            _messageJson(
              id: mineId,
              channelId: 'channel-1',
              authorId: 'me',
              content: 'old text',
            ),
            _messageJson(
              id: theirsId,
              channelId: 'channel-1',
              authorId: 'other',
            ),
          ],
        ),
      );
      Message byId(String id) => container
          .read(chatViewModelProvider)
          .messages
          .firstWhere((Message m) => m.id == id);
      return (
        container,
        container.read(chatViewModelProvider.notifier),
        byId(theirsId),
        byId(mineId),
      );
    }

    Future<ComposerDraft?> storedDraft(ProviderContainer container) => container
        .read(fluxerDatabaseProvider)
        .composerDraftDao
        .getDraft('channel-1');

    void emitDeleted(ProviderContainer container, String messageId) => container
        .read(messageRealtimeBusProvider)
        .emit(
          MessageDeleted(
            MessageDeleteEvent(channelId: 'channel-1', messageId: messageId),
          ),
        );

    test('a deleted reply target keeps the typed answer', () async {
      final (container, notifier, theirs, _) = await setUpTwo();
      notifier
        ..updateMessageText('long answer')
        ..startReply(theirs);
      await _flushAsync();
      expect(container.read(chatViewModelProvider).replyingTo?.id, theirs.id);

      emitDeleted(container, theirs.id);
      await _flushAsync();

      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.messages.any((Message m) => m.id == theirs.id), isFalse);
      expect(state.replyingTo, isNull);
      expect(state.replyMentioning, isFalse);
      expect(state.messageText, 'long answer');
      final ComposerDraft? draft = await storedDraft(container);
      expect(draft?.content, 'long answer');
      expect(draft?.replyToMessageId, isNull);
    });

    test('a deleted edited message gives the unsent draft back', () async {
      final (container, notifier, theirs, mine) = await setUpTwo();
      notifier
        ..updateMessageText('unsent draft')
        ..startReply(theirs);
      await _flushAsync();
      notifier
        ..startEdit(mine)
        ..updateMessageText('new text');
      await _flushAsync();

      emitDeleted(container, mine.id);
      await _flushAsync();

      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.messages.any((Message m) => m.id == mine.id), isFalse);
      expect(state.editingMessage, isNull);
      expect(state.messageText, 'unsent draft');
      expect(state.replyingTo?.id, theirs.id);
      final ComposerDraft? draft = await storedDraft(container);
      expect(draft?.content, 'unsent draft');
      expect(draft?.replyToMessageId, theirs.id);
    });

    test('the draft comes back without a reply deleted along with the edited '
        'message', () async {
      final (container, notifier, theirs, mine) = await setUpTwo();
      notifier
        ..updateMessageText('unsent draft')
        ..startReply(theirs);
      await _flushAsync();
      notifier.startEdit(mine);
      await _flushAsync();

      container
          .read(messageRealtimeBusProvider)
          .emit(
            MessagesDeletedBulk(
              MessageDeleteBulkEvent(
                channelId: 'channel-1',
                ids: <String>[mine.id, theirs.id],
              ),
            ),
          );
      await _flushAsync();

      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.editingMessage, isNull);
      expect(state.messageText, 'unsent draft');
      expect(state.replyingTo, isNull);
      expect(state.replyMentioning, isFalse);
      final ComposerDraft? draft = await storedDraft(container);
      expect(draft?.content, 'unsent draft');
      expect(draft?.replyToMessageId, isNull);
    });

    test('deleting the message you are editing keeps the draft', () async {
      final (container, notifier, _, mine) = await setUpTwo();
      notifier
        ..updateMessageText('unsent draft')
        ..startEdit(mine);
      await _flushAsync();

      await notifier.deleteMessage(mine.id);
      await _flushAsync();

      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.editingMessage, isNull);
      expect(state.messageText, 'unsent draft');
      expect((await storedDraft(container))?.content, 'unsent draft');
    });
  });

  group('a picked GIF or saved media', () {
    Future<(ProviderContainer, _SendAdapter, ChatViewModel)>
    setUpComposer() async {
      final (container, adapter, _) = await setUpChannel(
        overrides: <Override>[
          maxAttachmentFileBytesProvider.overrideWithValue(25 * 1024 * 1024),
        ],
      );
      return (
        container,
        adapter,
        container.read(chatViewModelProvider.notifier),
      );
    }

    test('is a new message while an edit is open', () async {
      final (container, adapter, notifier) = await setUpComposer();
      notifier.startEdit(_msg(id: '10', authorId: 'me', content: 'old'));

      await notifier.sendStandaloneMessage('https://gif.example/a');
      await notifier.sendFavoriteMemeMessage(_favoriteMeme('meme-1'));
      await _flushAsync();

      expect(adapter.editRequestCount, 0);
      expect(adapter.postedContents.first, 'https://gif.example/a');
      expect(adapter.messagePostCount, 2);
      expect(adapter.lastBody?['favorite_meme_id'], 'meme-1');
      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.editingMessage?.id, '10');
      expect(state.messageText, 'old');
      expect(container.read(toastProvider), isEmpty);
    });

    test('leaves the typed text, its draft and the files', () async {
      final (container, adapter, notifier) = await setUpComposer();
      final cloudUploads = cloudUploadControllerProvider(
        readAccountUserId(container),
        'channel-1',
      );
      await container.read(cloudUploads.notifier).addFiles(<ComposerUploadFile>[
        composerUploadFile(
          XFile.fromData(Uint8List.fromList(<int>[1, 2, 3]), name: 'a.png'),
        ),
      ]);
      notifier
        ..updateMessageText('half a sentence')
        ..startReply(_msg(id: '10', authorId: 'other'));
      await _flushAsync();

      await notifier.sendFavoriteMemeMessage(_favoriteMeme('meme-1'));
      await notifier.sendStandaloneMessage('https://gif.example/a');
      await _flushAsync();

      expect(adapter.messagePostCount, 2);
      expect(adapter.lastBody?['attachments'], anyOf(isNull, isEmpty));
      expect(container.read(cloudUploads).items, hasLength(1));
      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.messageText, 'half a sentence');
      expect(state.replyingTo, isNull, reason: 'the first one answered it');
      final ComposerDraft? draft = await container
          .read(fluxerDatabaseProvider)
          .composerDraftDao
          .getDraft('channel-1');
      expect(draft?.content, 'half a sentence');
      expect(draft?.replyToMessageId, isNull);
    });
  });

  group('a send that is still being prepared', () {
    /// Two open chats, with the first preparation held at its first read.
    Future<(ProviderContainer, _SendAdapter, ChatViewModel, _HeldSelect)>
    setUpHeld({Message? reply}) async {
      final _HeldSelect held = _HeldSelect();
      final FluxerDatabase database = FluxerDatabase.forTesting(
        NativeDatabase.memory().interceptWith(held),
      );
      addTearDown(database.close);
      await database.channelDao.upsertChannel(
        ChannelsCompanion.insert(id: 'channel-2', guildId: '', name: 'dm2'),
      );
      final (container, adapter, _) = await setUpChannel(database: database);
      final ChatViewModel notifier = container.read(
        chatViewModelProvider.notifier,
      );
      if (reply != null) {
        // Picking a reply reads the channel too, so before the hold.
        notifier.startReply(reply);
        await _flushAsync();
      }
      held.arm('channels', nth: 1);
      return (container, adapter, notifier, held);
    }

    Future<void> reached(_HeldSelect held) =>
        held.reached.timeout(const Duration(seconds: 2));

    Future<ComposerDraft?> storedDraft(
      ProviderContainer container,
      String channelId,
    ) => container
        .read(fluxerDatabaseProvider)
        .composerDraftDao
        .getDraft(channelId);

    test('goes to the channel it was typed in, queued or not', () async {
      final (container, adapter, notifier, held) = await setUpHeld();
      unawaited(notifier.sendMessage(text: 'first'));
      await reached(held);
      notifier
        ..startReply(_msg(id: '10', authorId: 'other'))
        ..updateMessageText('for A');
      await _flushAsync();
      unawaited(notifier.sendMessage(text: 'for A'));

      await notifier.switchChannel('channel-2');
      await _flushAsync();
      notifier.startReply(_msg(id: '20', authorId: 'someone'));
      await _flushAsync();
      held.release();
      await _flushAsync();

      expect(adapter.postedContents, <String>['first', 'for A']);
      expect(adapter.postedChannelIds, <String>['channel-1', 'channel-1']);
      expect(adapter.postedReplies.last, '10');
      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.channelId, 'channel-2');
      expect(state.replyingTo?.id, '20');
      expect(
        state.messages.where((Message m) => m.channelId == 'channel-1'),
        isEmpty,
      );
      expect(await storedDraft(container, 'channel-1'), isNull);

      await notifier.switchChannel('channel-1');
      await _flushAsync();
      expect(container.read(chatViewModelProvider).messageText, isEmpty);
      expect(container.read(chatViewModelProvider).replyingTo, isNull);
    });

    test('does not swallow the same text in the next channel', () async {
      final (_, adapter, notifier, held) = await setUpHeld();
      unawaited(notifier.sendMessage(text: 'gg'));
      await reached(held);
      await notifier.switchChannel('channel-2');
      unawaited(notifier.sendMessage(text: 'gg'));
      held.release();
      await _flushAsync();

      expect(adapter.postedChannelIds, <String>['channel-1', 'channel-2']);
    });

    test('takes its reply along, so the next one does not reply too', () async {
      final (container, adapter, notifier, held) = await setUpHeld(
        reply: _msg(id: '10', authorId: 'other'),
      );
      final Future<void> first = notifier.sendMessage(text: 'one');
      await reached(held);
      final Future<void> second = notifier.sendMessage(text: 'two');
      held.release();
      await Future.wait(<Future<void>>[first, second]);
      await _flushAsync();

      expect(adapter.postedContents, <String>['one', 'two']);
      expect(adapter.postedReplies, <String?>['10', null]);
      expect(await storedDraft(container, 'channel-1'), isNull);
    });

    test('keeps a reply picked after it', () async {
      final (container, adapter, notifier, held) = await setUpHeld(
        reply: _msg(id: '10', authorId: 'other'),
      );
      notifier.updateMessageText('one');
      unawaited(notifier.sendMessage(text: 'one'));
      await reached(held);
      notifier.startReply(_msg(id: '11', authorId: 'other'));
      await _flushAsync();
      held.release();
      await _flushAsync();

      expect(adapter.postedReplies.last, '10');
      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.replyingTo?.id, '11');
      expect(state.messageText, isEmpty);
      final ComposerDraft? draft = await storedDraft(container, 'channel-1');
      expect(draft?.replyToMessageId, '11');
      expect(draft?.content, isEmpty);
    });

    test('is not posted by the next account', () async {
      final (container, adapter, notifier, held) = await setUpHeld();
      unawaited(notifier.sendMessage(text: 'first'));
      await reached(held);
      unawaited(notifier.sendMessage(text: 'second'));
      (container.read(currentUserIdProvider.notifier) as SwitchableUser)
          .switchTo('someone-else');
      await _flushAsync();
      held.release();
      await _flushAsync();

      expect(adapter.messagePostCount, 0);
      expect(container.read(chatViewModelProvider).messages, isEmpty);
      expect(container.read(toastProvider), isEmpty);
    });

    test('keeps what is typed after it, and its draft', () async {
      final (container, adapter, notifier, held) = await setUpHeld();
      notifier.updateMessageText('hi');
      unawaited(notifier.sendMessage(text: 'hi'));
      await reached(held);
      notifier.updateMessageText('next');
      held.release();
      await _flushAsync();

      expect(adapter.postedContents, <String>['hi']);
      expect(container.read(chatViewModelProvider).messageText, 'next');
      expect((await storedDraft(container, 'channel-1'))?.content, 'next');
    });

    test('keeps the same text typed again', () async {
      final (container, _, notifier, held) = await setUpHeld();
      notifier.updateMessageText('hi');
      unawaited(notifier.sendMessage(text: 'hi'));
      await reached(held);
      notifier.updateMessageText('hi');
      held.release();
      await _flushAsync();

      expect(container.read(chatViewModelProvider).messageText, 'hi');
      expect((await storedDraft(container, 'channel-1'))?.content, 'hi');
    });

    test('clears the text when the same send was pressed twice', () async {
      final (container, adapter, notifier, held) = await setUpHeld();
      notifier.updateMessageText('hi');
      unawaited(notifier.sendMessage(text: 'hi'));
      await reached(held);
      notifier.updateMessageText('hi');
      unawaited(notifier.sendMessage(text: 'hi'));
      held.release();
      await _flushAsync();

      expect(adapter.messagePostCount, 1);
      expect(container.read(chatViewModelProvider).messageText, isEmpty);
      expect(await storedDraft(container, 'channel-1'), isNull);
    });

    test('leaves an edit opened after it alone', () async {
      final (container, adapter, notifier, held) = await setUpHeld();
      notifier.updateMessageText('hi');
      unawaited(notifier.sendMessage(text: 'hi'));
      await reached(held);
      notifier.startEdit(_msg(id: '10', authorId: 'me', content: 'old'));
      held.release();
      await _flushAsync();

      expect(adapter.postedContents, <String>['hi']);
      expect(container.read(chatViewModelProvider).messageText, 'old');
      notifier.cancelEdit();
      await _flushAsync();
      expect(container.read(chatViewModelProvider).messageText, isEmpty);
    });

    test('keeps the text typed after it when the channel changes', () async {
      final (container, adapter, notifier, held) = await setUpHeld();
      notifier.updateMessageText('hi');
      unawaited(notifier.sendMessage(text: 'hi'));
      await reached(held);
      notifier.updateMessageText('next');
      await notifier.switchChannel('channel-2');
      await _flushAsync();
      held.release();
      await _flushAsync();

      expect(adapter.postedChannelIds, <String>['channel-1']);
      expect((await storedDraft(container, 'channel-1'))?.content, 'next');
      await notifier.switchChannel('channel-1');
      await _flushAsync();
      expect(container.read(chatViewModelProvider).messageText, 'next');
    });
  });

  group('a refused send', () {
    /// guild-1's permissions stay unresolved, so a send there is refused.
    Future<(ProviderContainer, _SendAdapter, ChatViewModel)>
    setUpRefused() async {
      final FluxerDatabase db = openTestDatabase();
      await db.guildDao.upsertServer(
        ServersCompanion.insert(id: 'guild-1', name: 'Guild'),
      );
      for (final (String id, String guildId) in <(String, String)>[
        ('channel-1', 'guild-1'),
        ('channel-2', ''),
      ]) {
        await db.channelDao.upsertChannel(
          ChannelsCompanion.insert(id: id, guildId: guildId, name: id),
        );
      }
      final _SendAdapter adapter = _SendAdapter(
        serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
        latestMessages: <Map<String, Object?>>[
          _messageJson(id: '10', channelId: 'channel-1', authorId: 'other'),
        ],
      );
      final ProviderContainer container = _container(db, adapter);
      addTearDown(container.dispose);
      final ChatViewModel notifier = container.read(
        chatViewModelProvider.notifier,
      );
      await notifier.switchChannel('channel-1');
      await _flushAsync();
      notifier
        ..updateMessageText('answer')
        ..startReply(_msg(id: '10', authorId: 'other'));
      await _flushAsync();
      return (container, adapter, notifier);
    }

    test('gets its text and reply back', () async {
      final (container, adapter, notifier) = await setUpRefused();
      final bool mentioned = container
          .read(chatViewModelProvider)
          .replyMentioning;

      expect(await notifier.sendMessage(text: 'answer'), isFalse);
      await _flushAsync();

      expect(adapter.messagePostCount, 0);
      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.messageText, 'answer');
      expect(state.replyingTo?.id, '10');
      expect(state.replyMentioning, mentioned);
      final ComposerDraft? draft = await container
          .read(fluxerDatabaseProvider)
          .composerDraftDao
          .getDraft('channel-1');
      expect(draft?.content, 'answer');
      expect(draft?.replyToMessageId, '10');
    });

    test('does not replace a reply picked meanwhile', () async {
      final (container, _, notifier) = await setUpRefused();
      final Future<bool> sending = notifier.sendMessage(text: 'answer');
      notifier.startReply(_msg(id: '11', authorId: 'other'));

      expect(await sending, isFalse);
      await _flushAsync();
      expect(container.read(chatViewModelProvider).replyingTo?.id, '11');
    });

    test('does not hang its reply on what is typed after it', () async {
      final (container, _, notifier) = await setUpRefused();
      final Future<bool> sending = notifier.sendMessage(text: 'answer');
      notifier.updateMessageText('anyone up for a match');

      expect(await sending, isFalse);
      await _flushAsync();
      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.messageText, 'anyone up for a match');
      expect(state.replyingTo, isNull);
      expect(state.replyMentioning, isFalse);
      // Typed text is saved after a short pause.
      await Future<void>.delayed(const Duration(milliseconds: 500));
      final ComposerDraft? draft = await container
          .read(fluxerDatabaseProvider)
          .composerDraftDao
          .getDraft('channel-1');
      expect(draft?.content, 'anyone up for a match');
      expect(draft?.replyToMessageId, isNull);
    });

    test('nor on a word the keyboard is still composing', () async {
      final (container, _, notifier) = await setUpRefused();
      final Future<bool> sending = notifier.sendMessage(text: 'answer');
      notifier.noteTextBox('anyone');

      expect(await sending, isFalse);
      expect(container.read(chatViewModelProvider).replyingTo, isNull);
    });

    test('gets its reply back when its own word was still composing', () async {
      final (container, _, notifier) = await setUpRefused();
      notifier.noteTextBox('answer');

      expect(await notifier.sendMessage(text: 'answer'), isFalse);
      expect(container.read(chatViewModelProvider).replyingTo?.id, '10');
    });

    test('gets its reply back when a half-typed word was left behind in '
        'another channel', () async {
      final (container, _, notifier) = await setUpRefused();
      final Future<bool> sending = notifier.sendMessage(text: 'answer');
      unawaited(notifier.switchChannel('channel-2'));
      notifier.noteTextBox('any');
      unawaited(notifier.switchChannel('channel-1'));

      expect(await sending, isFalse);
      expect(container.read(chatViewModelProvider).replyingTo?.id, '10');
    });

    test('gets its reply back when what was typed is gone again', () async {
      final (container, _, notifier) = await setUpRefused();
      final Future<bool> sending = notifier.sendMessage(text: 'answer');
      notifier
        ..noteTextBox('any')
        ..updateMessageText('any')
        ..updateMessageText('');

      expect(await sending, isFalse);
      expect(container.read(chatViewModelProvider).replyingTo?.id, '10');
    });

    test('gets its reply back when the text after it was sent too', () async {
      final (container, adapter, notifier) = await setUpRefused();
      final Future<bool> first = notifier.sendMessage(text: 'answer');
      notifier
        ..updateMessageText('second')
        // Enter empties the text box at once.
        ..noteTextBox('');
      final Future<bool> second = notifier.sendMessage(text: 'second');

      expect(await first, isFalse);
      expect(container.read(chatViewModelProvider).replyingTo?.id, '10');
      expect(await second, isFalse);
      expect(container.read(chatViewModelProvider).replyingTo?.id, '10');
      expect(adapter.messagePostCount, 0);
    });

    test('does not hang its reply on a second text sent before leaving and '
        'shown again', () async {
      final (container, _, notifier) = await setUpRefused();
      final Future<bool> sending = notifier.sendMessage(text: 'answer');
      notifier
        ..updateMessageText('second')
        ..noteTextBox('');
      final Future<bool> second = notifier.sendMessage(text: 'second');
      unawaited(notifier.switchChannel('channel-2'));
      unawaited(notifier.switchChannel('channel-1'));

      expect(await sending, isFalse);
      expect(await second, isFalse);
      await _flushAsync();
      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.messageText, 'second');
      expect(state.replyingTo, isNull);
    });

    test(
      'a GIF picked meanwhile does not hide a word still composing',
      () async {
        final (container, _, notifier) = await setUpRefused();
        final Future<bool> sending = notifier.sendMessage(text: 'answer');
        notifier.noteTextBox('any');
        final Future<void> gif = notifier.sendStandaloneMessage(
          'https://gif.example/a',
        );

        expect(await sending, isFalse);
        await gif;
        expect(container.read(chatViewModelProvider).replyingTo, isNull);
      },
    );

    test('does not hang its reply on a draft typed before leaving', () async {
      final (container, _, notifier) = await setUpRefused();
      final Future<bool> sending = notifier.sendMessage(text: 'answer');
      notifier.updateMessageText('anyone up for a match');
      await notifier.switchChannel('channel-2');

      expect(await sending, isFalse);
      await _flushAsync();
      await notifier.switchChannel('channel-1');
      await _flushAsync();
      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.messageText, 'anyone up for a match');
      expect(state.replyingTo, isNull);
    });

    test('a refused GIF gives the typed text its reply back', () async {
      final (container, _, notifier) = await setUpRefused();
      final Future<void> sending = notifier.sendStandaloneMessage(
        'https://gif.example/a',
      );
      notifier.updateMessageText('answer, longer');

      await sending;
      await _flushAsync();
      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.messageText, 'answer, longer');
      expect(state.replyingTo?.id, '10');
    });

    test('is a draft with its reply after leaving the channel', () async {
      final (container, _, notifier) = await setUpRefused();
      final Future<bool> sending = notifier.sendMessage(text: 'answer');
      await notifier.switchChannel('channel-2');

      expect(await sending, isFalse);
      await _flushAsync();
      expect(container.read(chatViewModelProvider).replyingTo, isNull);

      await notifier.switchChannel('channel-1');
      await _flushAsync();
      final ChatViewState state = container.read(chatViewModelProvider);
      expect(state.messageText, 'answer');
      expect(state.replyingTo?.id, '10');
    });
  });

  group('forward', () {
    Future<(ProviderContainer, _SendAdapter, ChatViewModel)> setUpForward({
      _SendAdapter? adapter,
    }) async {
      final db = openTestDatabase();
      for (final String id in <String>['channel-1', 'channel-2']) {
        await db.channelDao.upsertChannel(
          ChannelsCompanion.insert(id: id, guildId: '', name: id),
        );
      }
      await db.messageDao.upsertMessage(
        MessagesCompanion.insert(
          id: 'src-1',
          channelId: 'channel-1',
          authorId: 'other',
          content: 'original',
          timestamp: DateTime.utc(2026, 6, 15, 12),
        ),
      );
      final _SendAdapter sendAdapter =
          adapter ??
          _SendAdapter(
            serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
            latestMessages: <Map<String, Object?>>[
              _messageJson(
                id: 'src-1',
                channelId: 'channel-1',
                authorId: 'other',
                content: 'original',
              ),
            ],
          );
      final container = _container(db, sendAdapter);
      addTearDown(() {
        sendAdapter.releaseSend();
        container.dispose();
      });
      final notifier = container.read(chatViewModelProvider.notifier);
      await notifier.switchChannel('channel-1');
      await _flushAsync();
      return (container, sendAdapter, notifier);
    }

    List<Message> localSends(ProviderContainer container) => container
        .read(chatViewModelProvider)
        .messages
        .where(isLocalSendPlaceholder)
        .toList();

    test(
      'shows the forward and its comment while they are still sending',
      () async {
        final (container, _, notifier) = await setUpForward(
          adapter: _SendAdapter(
            serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
            latestMessages: <Map<String, Object?>>[
              _messageJson(
                id: 'src-1',
                channelId: 'channel-1',
                authorId: 'other',
                content: 'original',
              ),
            ],
          )..holdSend = true,
        );

        await notifier
            .forwardMessage(
              sourceChannelId: 'channel-1',
              sourceMessageId: 'src-1',
              destinationChannelIds: <String>['channel-1'],
              comment: 'look at this',
            )
            .timeout(const Duration(seconds: 1));
        await _flushAsync();

        final List<Message> sending = localSends(container);
        expect(sending, hasLength(2));
        expect(sending.first.isSending, isTrue);
        expect(sending.first.messageReference?.isForward, isTrue);
        expect(sending.first.messageReference?.messageId, 'src-1');
        expect(sending.first.messageSnapshots.single.content, 'original');
        expect(sending.last.isSending, isTrue);
        expect(sending.last.content, 'look at this');
      },
    );

    test('shows a forward still sending when its destination opens', () async {
      final (container, _, notifier) = await setUpForward(
        adapter: _SendAdapter(
          serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
        )..holdSend = true,
      );

      await notifier.forwardMessage(
        sourceChannelId: 'channel-1',
        sourceMessageId: 'src-1',
        destinationChannelIds: <String>['channel-2'],
      );
      await notifier.switchChannel('channel-2');
      await _flushAsync();

      final Message forward = localSends(container).single;
      expect(forward.channelId, 'channel-2');
      expect(forward.isSending, isTrue);
      expect(forward.messageReference?.isForward, isTrue);
    });

    test(
      'keeps a forward that failed elsewhere failed when its destination opens',
      () async {
        final (container, _, notifier) = await setUpForward(
          adapter: _SendAdapter(
            serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
            failureCode: 'UNKNOWN_CHANNEL',
          ),
        );

        await notifier.forwardMessage(
          sourceChannelId: 'channel-1',
          sourceMessageId: 'src-1',
          destinationChannelIds: <String>['channel-2'],
        );
        await _flushAsync();

        expect(
          container.read(toastProvider).single.toast.message,
          container.read(appLocalizationsProvider).chatMessageFailedToSend,
        );

        await notifier.switchChannel('channel-2');
        await _flushAsync();

        final Message forward = localSends(container).single;
        expect(forward.channelId, 'channel-2');
        expect(forward.hasFailed, isTrue);
        expect(forward.messageReference?.isForward, isTrue);
      },
    );

    test('a cancelled forward stays gone when its send later fails', () async {
      final (container, adapter, notifier) = await setUpForward(
        adapter: _SendAdapter(
          serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
          failureCode: 'UNKNOWN_CHANNEL',
        )..holdSend = true,
      );

      await notifier.forwardMessage(
        sourceChannelId: 'channel-1',
        sourceMessageId: 'src-1',
        destinationChannelIds: <String>['channel-1'],
      );
      await _flushAsync();
      notifier.cancelSendingMessage(localSends(container).single.id);
      adapter.releaseSend();
      await _flushAsync();
      await notifier.switchChannel('channel-2');
      await _flushAsync();
      await notifier.switchChannel('channel-1');
      await _flushAsync();

      expect(localSends(container), isEmpty);
    });

    test('a cancelled comment is not sent after its forward lands', () async {
      final (container, adapter, notifier) = await setUpForward(
        adapter: _SendAdapter(
          serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
        )..holdSend = true,
      );

      await notifier.forwardMessage(
        sourceChannelId: 'channel-1',
        sourceMessageId: 'src-1',
        destinationChannelIds: <String>['channel-1'],
        comment: 'look at this',
      );
      await _flushAsync();
      notifier.cancelSendingMessage(localSends(container).last.id);
      adapter.releaseSend();
      await _flushAsync();

      expect(adapter.messagePostCount, 1);
    });

    test(
      'a failed forward fails its comment and retries with the forward reference',
      () async {
        final (container, adapter, notifier) = await setUpForward(
          adapter: _SendAdapter(
            serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
            failureCode: 'UNKNOWN_CHANNEL',
          ),
        );

        await notifier.forwardMessage(
          sourceChannelId: 'channel-1',
          sourceMessageId: 'src-1',
          sourceGuildId: 'guild-1',
          destinationChannelIds: <String>['channel-1'],
          attachmentIds: <String>['att-1'],
          comment: 'look at this',
        );
        await _flushAsync();

        final List<Message> failed = localSends(container);
        expect(failed, hasLength(2));
        expect(failed.every((Message m) => m.hasFailed), isTrue);
        expect(adapter.messagePostCount, 1);

        adapter
          ..failureCode = null
          ..lastBody = null;
        await notifier.retryMessageSend(failed.first.id);
        await _flushAsync();

        expect(adapter.lastBody?['nonce'], failed.first.clientNonce);
        expect(adapter.lastBody?['message_reference'], <String, dynamic>{
          'type': 1,
          'channel_id': 'channel-1',
          'message_id': 'src-1',
          'guild_id': 'guild-1',
          'attachment_ids': <String>['att-1'],
        });
      },
    );
  });

  test(
    'send in a guild channel with unresolved permissions makes no request',
    () async {
      final db = openTestDatabase();
      await db.guildDao.upsertServer(
        ServersCompanion.insert(id: 'guild-1', name: 'Guild'),
      );
      await db.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: 'channel-1',
          guildId: 'guild-1',
          name: 'general',
        ),
      );
      final adapter = _SendAdapter(
        serverMessageId: _snowflakeForUtc(DateTime.utc(2026, 6, 16, 12)),
      );
      final container = _container(db, adapter);
      addTearDown(container.dispose);
      final notifier = container.read(chatViewModelProvider.notifier);
      await notifier.switchChannel('channel-1');
      await _flushAsync();

      await notifier.sendMessage(text: 'hi');
      await _flushAsync();

      expect(adapter.messagePostCount, 0);
      expect(
        container.read(toastProvider).single.toast.message,
        container.read(appLocalizationsProvider).chatChannelNotReady,
      );
    },
  );
}

ProviderContainer _container(
  FluxerDatabase db,
  _SendAdapter adapter, {
  List<Override> overrides = const <Override>[],
}) {
  final dio = Dio(BaseOptions(baseUrl: 'https://api.fluxer.app/v1'))
    ..httpClientAdapter = adapter;
  final client = FluxerClient(dio, baseUrl: 'https://api.fluxer.app/v1');
  return ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(db),
      appUiForegroundProvider.overrideWithValue(true),
      fluxerDioProvider.overrideWithValue(dio),
      fluxerClientProvider.overrideWithValue(client),
      currentUserIdProvider.overrideWith(() => SwitchableUser('me')),
      ackBatcherProvider.overrideWith((ref) {
        final batcher = AckBatcher(client: client, batchDelay: Duration.zero);
        ref.onDispose(() {
          unawaited(batcher.dispose());
        });
        return batcher;
      }),
      guildMemberHydrationServiceProvider.overrideWithValue(
        NoopGuildMemberHydrationService(database: db),
      ),
      ...overrides,
    ],
  );
}

Future<void> _flushAsync() async {
  for (var i = 0; i < 8; i++) {
    await pumpEventQueue();
  }
  SchedulerBinding.instance.handleBeginFrame(Duration.zero);
  SchedulerBinding.instance.handleDrawFrame();
}

/// Holds back the answer of one chosen database read.
class _HeldSelect extends QueryInterceptor {
  String? _table;
  int _left = 0;
  final Completer<void> _reached = Completer<void>();
  final Completer<void> _released = Completer<void>();

  /// Holds the [nth] read from [table] from now on.
  void arm(String table, {required int nth}) {
    _table = '"$table"';
    _left = nth;
  }

  Future<void> get reached => _reached.future;

  void release() => _released.complete();

  @override
  Future<List<Map<String, Object?>>> runSelect(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) async {
    final String? table = _table;
    if (table != null &&
        !_reached.isCompleted &&
        statement.contains('FROM $table') &&
        --_left == 0) {
      _reached.complete();
      await _released.future;
    }
    return await executor.runSelect(statement, args);
  }
}

class _SendAdapter implements HttpClientAdapter {
  _SendAdapter({
    required this.serverMessageId,
    this.failureCode,
    this.failureStatus = 400,
    this.failureMessage = 'Cannot send message',
    this.aroundMessages = const <Map<String, Object?>>[],
    List<Map<String, Object?>>? latestMessages,
  }) : latestMessages = latestMessages ?? <Map<String, Object?>>[];

  final String serverMessageId;
  String? failureCode;
  int failureStatus;
  String failureMessage;
  int rateLimitedSends = 0;
  int connectionErrorSends = 0;
  double rateLimitRetryAfterSeconds = 0.05;
  final List<Map<String, Object?>> aroundMessages;
  final List<Map<String, Object?>> latestMessages;
  final List<String> ackedMessageIds = <String>[];
  String? lastSentNonce;
  Map<String, dynamic>? lastBody;
  int messagePostCount = 0;

  /// The channel of each message posted, in order.
  final List<String> postedChannelIds = <String>[];

  /// The text of each message posted, in order.
  final List<String?> postedContents = <String?>[];

  /// The message each one posted answers, in order.
  final List<String?> postedReplies = <String?>[];
  final List<String> reactionPuts = <String>[];
  final List<String> deletedPaths = <String>[];
  String? lastEditContent;
  int editRequestCount = 0;
  bool holdSend = false;
  bool holdLatestFetch = false;
  bool failLatestFetch = false;
  bool holdEdit = false;
  int? editFailureStatus;
  Completer<void>? _sendCompleter;
  Completer<void>? _latestFetchCompleter;
  Completer<void>? _editCompleter;

  void releaseEdit() {
    holdEdit = false;
    final Completer<void>? completer = _editCompleter;
    _editCompleter = null;
    if (completer != null && !completer.isCompleted) {
      completer.complete();
    }
  }

  void releaseSend() {
    holdSend = false;
    final Completer<void>? completer = _sendCompleter;
    _sendCompleter = null;
    if (completer != null && !completer.isCompleted) {
      completer.complete();
    }
  }

  void releaseLatestFetch() {
    holdLatestFetch = false;
    final Completer<void>? completer = _latestFetchCompleter;
    _latestFetchCompleter = null;
    if (completer != null && !completer.isCompleted) {
      completer.complete();
    }
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final String path = options.uri.path;
    final bool isMessages = RegExp(
      r'/channels/([^/]+)/messages$',
    ).hasMatch(path);
    if (options.method == 'GET' && isMessages) {
      final bool isAround = options.uri.queryParameters.containsKey('around');
      if (!isAround && holdLatestFetch) {
        _latestFetchCompleter ??= Completer<void>();
        await _latestFetchCompleter!.future;
      }
      if (!isAround && failLatestFetch) {
        return ResponseBody.fromString('', 503);
      }
      return _json(isAround ? aroundMessages : latestMessages);
    }
    if (options.method == 'DELETE') {
      deletedPaths.add(path);
    }
    if (options.method == 'GET') {
      for (final Map<String, Object?> row in latestMessages) {
        if (path.endsWith('/messages/${row['id']}')) {
          return _json(row);
        }
      }
    }
    if (options.method == 'POST' && isMessages) {
      messagePostCount++;
      postedChannelIds.add(options.uri.pathSegments.reversed.elementAt(1));
      if (holdSend) {
        _sendCompleter ??= Completer<void>();
        await _sendCompleter!.future;
      }
      final String? raw = await _readRequestBody(requestStream, options.data);
      final Map<String, dynamic> body = raw == null || raw.isEmpty
          ? <String, dynamic>{}
          : jsonDecode(raw) as Map<String, dynamic>;
      lastSentNonce = body['nonce'] as String?;
      lastBody = body;
      postedContents.add(body['content'] as String?);
      postedReplies.add(
        (body['message_reference'] as Map<String, dynamic>?)?['message_id']
            as String?,
      );
      if (connectionErrorSends > 0) {
        connectionErrorSends--;
        throw DioException.connectionError(
          requestOptions: options,
          reason: 'Connection refused',
        );
      }
      if (rateLimitedSends > 0) {
        rateLimitedSends--;
        return ResponseBody.fromString(
          jsonEncode(<String, Object?>{
            'code': 'RATE_LIMITED',
            'message': 'You are being rate limited.',
            'global': false,
            'retry_after': rateLimitRetryAfterSeconds,
          }),
          429,
          headers: {
            Headers.contentTypeHeader: ['application/json'],
            'retry-after': ['${rateLimitRetryAfterSeconds.ceil()}'],
            'x-ratelimit-reset-after': ['$rateLimitRetryAfterSeconds'],
          },
        );
      }
      if (failureCode != null) {
        return ResponseBody.fromString(
          jsonEncode(<String, Object?>{
            'code': failureCode,
            'message': failureMessage,
          }),
          failureStatus,
          headers: {
            Headers.contentTypeHeader: ['application/json'],
          },
        );
      }
      final Map<String, Object?> sent = _messageJson(
        id: serverMessageId,
        channelId: postedChannelIds.last,
        authorId: 'me',
        content: body['content'] as String? ?? '',
        nonce: lastSentNonce,
      );
      if (!latestMessages.any(
        (Map<String, Object?> row) => row['id'] == sent['id'],
      )) {
        latestMessages.add(sent);
      }
      return _json(sent);
    }
    if (options.method == 'PUT' && path.contains('/reactions/')) {
      reactionPuts.add(Uri.decodeComponent(path));
      return ResponseBody.fromString('', 204);
    }
    if (options.method == 'POST' && path.endsWith('/read-states/ack')) {
      final String? raw = await _readRequestBody(requestStream, options.data);
      if (raw != null && raw.isNotEmpty) {
        final Map<String, dynamic> body =
            jsonDecode(raw) as Map<String, dynamic>;
        final List<dynamic> entries =
            body['read_states'] as List<dynamic>? ?? const <dynamic>[];
        for (final dynamic entry in entries) {
          ackedMessageIds.add(
            (entry as Map<String, dynamic>)['message_id']! as String,
          );
        }
      }
      return ResponseBody.fromString(
        '{"read_states":[],"read_state_proto":""}',
        200,
        statusMessage: 'OK',
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    }
    if (options.method == 'POST' &&
        (path.endsWith('/ack') || path.endsWith('/read-states/ack-bulk'))) {
      final RegExpMatch? channelAck = RegExp(
        r'/channels/[^/]+/messages/([^/]+)/ack$',
      ).firstMatch(path);
      if (channelAck != null) {
        ackedMessageIds.add(channelAck.group(1)!);
      }
      return ResponseBody.fromString('', 204, statusMessage: 'No Content');
    }
    if (options.method == 'PATCH') {
      final RegExpMatch? editMatch = RegExp(
        r'/channels/[^/]+/messages/([^/]+)$',
      ).firstMatch(path);
      if (editMatch != null) {
        final String? raw = await _readRequestBody(requestStream, options.data);
        final RegExpMatch? contentMatch = raw == null
            ? null
            : RegExp(
                r'name="content"\r?\n\r?\n([\s\S]*?)\r?\n--',
              ).firstMatch(raw);
        lastEditContent = contentMatch?.group(1);
        editRequestCount++;
        if (holdEdit) {
          _editCompleter ??= Completer<void>();
          await _editCompleter!.future;
        }
        final int? failureStatus = editFailureStatus;
        if (failureStatus != null) {
          return ResponseBody.fromString(
            jsonEncode(<String, Object?>{
              'code': 'INTERNAL_SERVER_ERROR',
              'message': 'Internal server error',
            }),
            failureStatus,
            headers: {
              Headers.contentTypeHeader: ['application/json'],
            },
          );
        }
        return _json(
          _messageJson(
            id: editMatch.group(1)!,
            channelId: 'channel-1',
            authorId: 'me',
            content: lastEditContent ?? '',
          ),
        );
      }
    }
    return ResponseBody.fromString('Not found', 404);
  }

  ResponseBody _json(Object data) => ResponseBody.fromString(
    jsonEncode(data),
    200,
    headers: {
      Headers.contentTypeHeader: ['application/json'],
    },
  );

  @override
  void close({bool force = false}) {}
}

Future<String?> _readRequestBody(
  Stream<Uint8List>? requestStream,
  dynamic data,
) async {
  if (requestStream != null) {
    final chunks = await requestStream.toList();
    if (chunks.isEmpty) {
      return null;
    }
    final totalLength = chunks.fold<int>(0, (sum, c) => sum + c.length);
    final bytes = Uint8List(totalLength);
    var offset = 0;
    for (final chunk in chunks) {
      bytes.setRange(offset, offset + chunk.length, chunk);
      offset += chunk.length;
    }
    return utf8.decode(bytes);
  }
  if (data is String) {
    return data;
  }
  if (data is Map<String, dynamic>) {
    return jsonEncode(data);
  }
  return null;
}

class _StateGatewayConnection extends GatewayConnection {
  _StateGatewayConnection() : super(token: 'test', dio: Dio());

  GatewayState current = GatewayState.disconnected;

  @override
  GatewayState get state => current;

  @override
  bool get isLikelyStale => false;
}

/// Starts each upload and never finishes it.
class _HeldUploadClient extends AttachmentUploadClient {
  _HeldUploadClient() : super(apiDio: Dio(), uploadDio: Dio());

  final List<CancelToken> tokens = <CancelToken>[];

  @override
  Future<AttachmentUploadPlan> requestAttachmentUploadPlan({
    required String channelId,
    required int attachmentId,
    required String filename,
    required int fileSize,
    required String contentType,
    CancelToken? cancelToken,
  }) async {
    tokens.add(cancelToken!);
    throw await cancelToken.whenCancel;
  }
}

class _ImmediateUploadClient extends AttachmentUploadClient {
  _ImmediateUploadClient({required super.apiDio, required super.uploadDio});

  @override
  Future<AttachmentUploadPlan> requestAttachmentUploadPlan({
    required String channelId,
    required int attachmentId,
    required String filename,
    required int fileSize,
    required String contentType,
    CancelToken? cancelToken,
  }) async {
    return SingleAttachmentUploadPlan(
      uploadFilename: 'stored-$filename',
      fileSize: fileSize,
      contentType: contentType,
      uploadUrl: 'https://upload.test/file',
    );
  }

  @override
  Future<void> uploadAttachmentPlan(UploadAttachmentPlanParams params) async {
    params.onPlanReady?.call(
      uploadFilename: params.plan.uploadFilename,
      fileSize: params.plan.fileSize,
      contentType: params.plan.contentType,
    );
  }
}

class _WriteBehindDraftDatabase extends FluxerDatabase {
  _WriteBehindDraftDatabase() : super.forTesting(NativeDatabase.memory());

  late final _WriteBehindComposerDraftDao drafts = _WriteBehindComposerDraftDao(
    this,
  );

  @override
  ComposerDraftDao get composerDraftDao => drafts;
}

class _WriteBehindComposerDraftDao extends ComposerDraftDao {
  _WriteBehindComposerDraftDao(super.attachedDatabase);

  bool holdWrites = false;
  final List<Completer<void>> _heldWrites = <Completer<void>>[];

  void releaseWrites() {
    holdWrites = false;
    for (final Completer<void> held in _heldWrites) {
      held.complete();
    }
    _heldWrites.clear();
  }

  Future<void> _writeSlot() {
    if (!holdWrites) {
      return Future<void>.value();
    }
    final Completer<void> held = Completer<void>();
    _heldWrites.add(held);
    return held.future;
  }

  @override
  Future<void> upsertDraft({
    required String channelId,
    required String content,
    String? replyToMessageId,
    bool? replyMentioning,
  }) async {
    await _writeSlot();
    await super.upsertDraft(
      channelId: channelId,
      content: content,
      replyToMessageId: replyToMessageId,
      replyMentioning: replyMentioning,
    );
  }

  @override
  Future<void> deleteDraft(String channelId) async {
    await _writeSlot();
    await super.deleteDraft(channelId);
  }
}
