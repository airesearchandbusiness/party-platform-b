@Tags(['slow'])
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_performance_providers.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/data/reaction_write_batcher.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_provider.dart';
import 'package:fluxer_app/shared/services/guild_member_hydration_service.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../../helpers/chat_view_model_pagination_test_harness.dart';
import '../../../../helpers/noop_guild_member_hydration_service.dart';
import '../../../../helpers/open_test_database.dart';
import '../../../../party/quick_messages/support/quick_message_fakes.dart'
    show SwitchableUser;

const String _channelId = 'channel-1';
const String _otherChannelId = 'channel-2';
final String _messageId = paginationSnowflakeForIndex(2);

/// Holds each change of a reaction until the test answers it.
class _ReactionAdapter extends PaginatingAdapter {
  _ReactionAdapter()
    : super(
        messagesByChannel: <String, List<Map<String, Object?>>>{
          _channelId: paginationChannelMessages(_channelId, 3),
          _otherChannelId: paginationChannelMessages(
            _otherChannelId,
            3,
            baseIndex: 100,
          ),
        },
      );

  final List<Completer<int>> requests = <Completer<int>>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (!options.uri.path.contains('/reactions')) {
      return await super.fetch(options, requestStream, cancelFuture);
    }
    final Completer<int> answer = Completer<int>();
    requests.add(answer);
    return ResponseBody.fromString('', await answer.future);
  }
}

void main() {
  late db.FluxerDatabase database;
  late _ReactionAdapter adapter;
  late ProviderContainer container;
  late ChatViewModel notifier;
  late ReactionWriteBatcher batcher;
  late SwitchableUser user;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    database = openTestDatabase();
    adapter = _ReactionAdapter();
    user = SwitchableUser('me');
    final Dio dio = Dio(BaseOptions(baseUrl: 'https://api.fluxer.app/v1'))
      ..httpClientAdapter = adapter;
    container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(database),
        appUiForegroundProvider.overrideWithValue(true),
        fluxerDioProvider.overrideWithValue(dio),
        fluxerClientProvider.overrideWithValue(
          FluxerClient(dio, baseUrl: 'https://api.fluxer.app/v1'),
        ),
        currentUserIdProvider.overrideWith(() => user),
        guildMemberHydrationServiceProvider.overrideWithValue(
          NoopGuildMemberHydrationService(database: database),
        ),
      ],
    );
    addTearDown(container.dispose);
    for (final String id in <String>[_channelId, _otherChannelId]) {
      await database.channelDao.upsertChannel(
        db.ChannelsCompanion.insert(
          id: id,
          guildId: 'guild-1',
          name: id,
          lastMessageId: Value(
            paginationSnowflakeForIndex(id == _channelId ? 2 : 102),
          ),
        ),
      );
    }
    notifier = container.read(chatViewModelProvider.notifier);
    await notifier.switchChannel(_channelId);
    await paginationFlushAsync();
    // The gateway connects the two in the same way.
    batcher = container.read(reactionWriteBatcherProvider)
      ..onFlush = (String channelId, String messageId, String reactionsJson) {
        container
            .read(messageRealtimeBusProvider)
            .emit(
              MessageReactionsChanged(
                channelId: channelId,
                messageId: messageId,
                reactionsJson: reactionsJson,
              ),
            );
      };
  });

  Future<void> othersReact(String emoji, {int times = 1}) async {
    for (int i = 0; i < times; i++) {
      batcher.enqueue(
        messageId: _messageId,
        channelId: _channelId,
        emoji: ReactionEmoji(name: emoji),
        isAdd: true,
        isCurrentUser: false,
      );
    }
    await batcher.flush(_channelId, _messageId);
    await paginationFlushAsync();
  }

  Map<String, (int, bool)> byEmoji(List<Reaction> reactions) =>
      <String, (int, bool)>{
        for (final Reaction reaction in reactions)
          reaction.emoji: (reaction.count, reaction.hasReacted),
      };

  Map<String, (int, bool)> shown() => byEmoji(
    container
        .read(chatViewModelProvider)
        .messages
        .firstWhere((Message message) => message.id == _messageId)
        .reactions,
  );

  Future<Map<String, (int, bool)>> stored() async => byEmoji(
    Message.reactionsFromStorageJson(
      (await database.messageDao.getReactionsJson(_channelId, _messageId))!,
    ),
  );

  Future<void> answer(int request, int status) async {
    adapter.requests[request].complete(status);
    await paginationFlushAsync();
  }

  test('a failed reaction keeps what others added meanwhile', () async {
    await othersReact('✅', times: 2);
    final Future<void> own = notifier.toggleReaction(_messageId, '✅');
    await paginationFlushAsync();
    expect(shown(), <String, (int, bool)>{'✅': (3, true)});

    await othersReact('✅', times: 3);
    await othersReact('❌');
    await answer(0, 400);
    await own;
    await paginationFlushAsync();

    const Map<String, (int, bool)> expected = <String, (int, bool)>{
      '✅': (5, false),
      '❌': (1, false),
    };
    expect(shown(), expected);
    expect(await stored(), expected);
  });

  test('a failed reaction keeps the own one added after it', () async {
    final Future<void> first = notifier.toggleReaction(_messageId, '✅');
    final Future<void> second = notifier.toggleReaction(_messageId, '❌');
    await paginationFlushAsync();
    await answer(1, 204);
    await second;
    await answer(0, 400);
    await first;
    await paginationFlushAsync();

    const Map<String, (int, bool)> expected = <String, (int, bool)>{
      '❌': (1, true),
    };
    expect(shown(), expected);
    expect(await stored(), expected);
  });

  test('a reaction that could not be taken back shows again', () async {
    final Future<void> add = notifier.toggleReaction(_messageId, '✅');
    await paginationFlushAsync();
    await answer(0, 204);
    await add;
    final Future<void> remove = notifier.toggleReaction(_messageId, '✅');
    await paginationFlushAsync();
    expect(shown(), isEmpty);
    await othersReact('✅');
    await answer(1, 400);
    await remove;
    await paginationFlushAsync();

    const Map<String, (int, bool)> expected = <String, (int, bool)>{
      '✅': (2, true),
    };
    expect(shown(), expected);
    expect(await stored(), expected);
  });

  test('a reaction that fails in a channel left since is not kept', () async {
    await othersReact('✅');
    final Future<void> own = notifier.toggleReaction(_messageId, '✅');
    await paginationFlushAsync();
    await notifier.switchChannel(_otherChannelId);
    await paginationFlushAsync();
    await answer(0, 400);
    await own;
    await paginationFlushAsync();

    const Map<String, (int, bool)> expected = <String, (int, bool)>{
      '✅': (1, false),
    };
    expect(await stored(), expected);
    await notifier.switchChannel(_channelId);
    await paginationFlushAsync();
    expect(shown(), expected);
  });

  test("a failure of another account leaves this one's reaction", () async {
    final Future<void> own = notifier.toggleReaction(_messageId, '✅');
    await paginationFlushAsync();
    user.switchTo('someone-else');
    await paginationFlushAsync();
    await notifier.switchChannel(_channelId);
    await paginationFlushAsync();
    await database.messageDao.updateReactions(
      _channelId,
      _messageId,
      '[{"emoji":"✅","emojiId":null,"animated":false,"count":1,'
      '"hasReacted":true}]',
    );
    await answer(0, 400);
    await own;
    await paginationFlushAsync();

    expect(await stored(), <String, (int, bool)>{'✅': (1, true)});
  });

  test('a failed removal of all reactions keeps the new ones', () async {
    await othersReact('✅', times: 2);
    await othersReact('🎉');
    final Future<void> removal = notifier.removeAllReactionsOnMessage(
      _messageId,
    );
    await paginationFlushAsync();
    expect(shown(), isEmpty);
    // A reaction of the player, then one of someone else.
    final Future<void> own = notifier.toggleReaction(_messageId, '✅');
    await paginationFlushAsync();
    await othersReact('❌');
    await answer(1, 204);
    await own;
    await answer(0, 400);
    await removal;
    await paginationFlushAsync();

    const Map<String, (int, bool)> expected = <String, (int, bool)>{
      '✅': (3, true),
      '🎉': (1, false),
      '❌': (1, false),
    };
    expect(shown(), expected);
    expect(await stored(), expected);
  });

  test('a failed removal of all reactions shows them again', () async {
    await othersReact('✅', times: 2);
    final Future<void> removal = notifier.removeAllReactionsOnMessage(
      _messageId,
    );
    await paginationFlushAsync();
    await answer(0, 400);
    await removal;
    await paginationFlushAsync();

    expect(shown(), <String, (int, bool)>{'✅': (2, false)});
  });
}
