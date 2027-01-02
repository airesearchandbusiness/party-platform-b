@Tags(['slow'])
library;

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/shared/services/guild_member_hydration_service.dart';
import 'package:fluxer_dart/export.dart';

import '../../../../helpers/chat_view_model_pagination_test_harness.dart';
import '../../../../helpers/noop_guild_member_hydration_service.dart';
import '../../../../helpers/open_test_database.dart';
import '../../../../party/quick_messages/support/quick_message_fakes.dart'
    show SwitchableUser;

const String _parent = 'channel-1';
const String _thread = 'channel-2';
const String _plan = 'the long raid plan';

void main() {
  late FluxerDatabase database;
  late SwitchableUser user;
  late ProviderContainer container;
  late ChatViewModel chat;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    database = openTestDatabase();
    user = SwitchableUser('me');
    final Dio dio = Dio(BaseOptions(baseUrl: 'https://api.fluxer.app/v1'))
      ..httpClientAdapter = PaginatingAdapter(
        messagesByChannel: <String, List<Map<String, Object?>>>{
          _parent: paginationChannelMessages(_parent, 2),
          _thread: const <Map<String, Object?>>[],
        },
      );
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
    for (final String id in <String>[_parent, _thread]) {
      await database.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: id,
          guildId: 'guild-1',
          name: id,
          lastMessageId: Value(
            id == _parent ? paginationSnowflakeForIndex(1) : null,
          ),
        ),
      );
    }
    chat = container.read(chatViewModelProvider.notifier);
    await chat.switchChannel(_parent);
    await paginationFlushAsync();
  });

  Future<void> open(String channelId) async {
    await chat.switchChannel(channelId);
    await paginationFlushAsync();
  }

  Future<void> giveBack() async {
    await chat.returnUnsentText(channelId: _thread, text: _plan, userId: 'me');
    await paginationFlushAsync();
  }

  String typed() => container.read(chatViewModelProvider).messageText;

  Future<String?> stored(String channelId) async =>
      (await database.composerDraftDao.getDraft(channelId))?.content;

  test('fills the empty text box of the open channel', () async {
    await open(_thread);
    await giveBack();

    expect(typed(), _plan);
    expect(await stored(_thread), _plan);
    expect(chat.takeReturnedText(_plan), isTrue);
    expect(chat.takeReturnedText(_plan), isFalse);
  });

  test('waits in a channel that is not open', () async {
    chat.updateMessageText('for the parent');
    await giveBack();

    expect(typed(), 'for the parent');
    expect(await stored(_thread), _plan);
    await open(_thread);
    expect(typed(), _plan);
    await open(_parent);
    expect(typed(), 'for the parent');
    await open(_thread);
    expect(typed(), _plan);
  });

  test('does not replace what was typed since', () async {
    await open(_thread);
    chat.updateMessageText('something new');
    await giveBack();
    expect(typed(), 'something new');

    await open(_parent);
    await giveBack();
    expect(await stored(_thread), 'something new');
  });

  test('does not replace a word the keyboard is composing', () async {
    await open(_thread);
    chat.noteComposingText('some');
    await giveBack();

    expect(typed(), isEmpty);
  });

  test('is not given to another account', () async {
    await open(_thread);
    user.switchTo('someone-else');
    await paginationFlushAsync();
    await open(_thread);
    await giveBack();

    expect(typed(), isEmpty);
    expect(await stored(_thread), isNull);
  });
}
