import 'dart:async';
import 'dart:io';

import 'package:cross_file/cross_file.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/retry_interceptor.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Message;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/chat/data/message_repository.dart';
import 'package:fluxer_app/features/chat/domain/api_attachment_metadata.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_immunity_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_tracker.dart';
import 'package:fluxer_app/party/team_picker/team_picker_poster.dart';

import '../../helpers/open_test_database.dart';
import 'support/team_picker_test_support.dart';

DioException _error(
  DioExceptionType type, {
  int? status,
  String? code,
  int? retryAfter,
  int resent = 0,
}) {
  final RequestOptions options = RequestOptions(
    path: '/channels/c/messages',
    extra: <String, Object?>{if (resent > 0) kRetryInterceptorCountKey: resent},
  );
  return DioException(
    requestOptions: options,
    type: type,
    response: status == null
        ? null
        : Response<Map<String, dynamic>>(
            requestOptions: options,
            statusCode: status,
            data: <String, dynamic>{'code': ?code, 'retry_after': ?retryAfter},
          ),
  );
}

class _FakeRepository extends Fake implements MessageRepository {
  _FakeRepository(this.send);

  final Future<Message> Function() send;
  final List<Map<String, Object?>> calls = <Map<String, Object?>>[];

  @override
  Future<Message> sendMessage({
    required String channelId,
    required String content,
    String? replyToId,
    bool replyMention = true,
    String? clientNonce,
    List<String> stickerIds = const <String>[],
    String? favoriteMemeId,
    List<ApiAttachmentMetadata>? attachmentMetadata,
    List<XFile>? attachmentFiles,
    int? messageFlags,
    bool tts = false,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) {
    calls.add(<String, Object?>{
      'channelId': channelId,
      'content': content,
      'nonce': clientNonce,
      'flags': messageFlags,
      'replyToId': replyToId,
      'tts': tts,
      'token': cancelToken,
    });
    return send();
  }
}

/// A connection that breaks after the first send and is refused later.
class _FlakyAdapter implements HttpClientAdapter {
  int sends = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    sends++;
    return Future<ResponseBody>.error(
      DioException(
        requestOptions: options,
        type: sends == 1
            ? DioExceptionType.connectionError
            : DioExceptionType.connectionTimeout,
        error: sends == 1 ? const SocketException('Connection reset') : null,
      ),
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  group('classifyPostError', () {
    final Map<String, (Object, TeamPickerPostOutcome)> cases =
        <String, (Object, TeamPickerPostOutcome)>{
          'cancelled': (_error(DioExceptionType.cancel), const PostCancelled()),
          'slowmode': (
            _error(
              DioExceptionType.badResponse,
              status: 429,
              code: 'SLOWMODE_RATE_LIMITED',
              retryAfter: 8,
            ),
            const PostSlowmode(Duration(seconds: 8)),
          ),
          'another rate limit': (
            _error(DioExceptionType.badResponse, status: 429, code: 'X'),
            const PostFailed(),
          ),
          'the same nonce still being handled': (
            _error(
              DioExceptionType.badResponse,
              status: 429,
              code: 'RESOURCE_LOCKED',
            ),
            const PostMaybePosted(),
          ),
          'no permission': (
            _error(DioExceptionType.badResponse, status: 403),
            const PostNotAllowed(),
          ),
          'bad request': (
            _error(DioExceptionType.badResponse, status: 400),
            const PostFailed(),
          ),
          'no such channel': (
            _error(DioExceptionType.badResponse, status: 404),
            const PostFailed(),
          ),
          'server error': (
            _error(DioExceptionType.badResponse, status: 502),
            const PostMaybePosted(),
          ),
          'never connected': (
            _error(DioExceptionType.connectionTimeout),
            const PostOffline(),
          ),
          'never connected on a later attempt': (
            _error(DioExceptionType.connectionTimeout, resent: 1),
            const PostMaybePosted(),
          ),
          'refused on a later attempt': (
            _error(DioExceptionType.badResponse, status: 403, resent: 2),
            const PostMaybePosted(),
          ),
          'certificate refused': (
            _error(DioExceptionType.badCertificate),
            const PostFailed(),
          ),
          'connection broke': (
            _error(DioExceptionType.connectionError),
            const PostMaybePosted(),
          ),
          'send timeout': (
            _error(DioExceptionType.sendTimeout),
            const PostMaybePosted(),
          ),
          'receive timeout': (
            _error(DioExceptionType.receiveTimeout),
            const PostMaybePosted(),
          ),
          'unknown': (
            _error(DioExceptionType.unknown),
            const PostMaybePosted(),
          ),
          'an answer that cannot be read': (
            const FormatException('json'),
            const PostMaybePosted(),
          ),
        };
    for (final MapEntry(
          key: String name,
          :(Object, TeamPickerPostOutcome) value,
        )
        in cases.entries) {
      test(name, () => expect(classifyPostError(value.$1), value.$2));
    }

    test('a send the retry interceptor repeated is unsure', () async {
      final _FlakyAdapter adapter = _FlakyAdapter();
      final Dio dio = Dio(BaseOptions(baseUrl: 'https://party.invalid'))
        ..httpClientAdapter = adapter;
      final RetryInterceptor retry = RetryInterceptor(dio: dio, maxRetries: 1);
      dio.interceptors.add(retry);
      try {
        await dio.post<Object?>('/channels/c/messages');
        fail('should not succeed');
      } on DioException catch (error) {
        // On its own the last error says "never connected".
        expect(error.type, DioExceptionType.connectionTimeout);
        expect(classifyPostError(error), const PostMaybePosted());
      }
      expect(adapter.sends, 2);
    });
  });

  group('MessageTeamPickerPoster', () {
    late FluxerDatabase database;
    late _FakeRepository repository;
    late ProviderContainer container;

    void start({
      required Future<Message> Function() send,
      int slowmodeSeconds = 0,
      bool immune = false,
    }) {
      database = openTestDatabase();
      repository = _FakeRepository(send);
      container = ProviderContainer(
        overrides: <Override>[
          fluxerDatabaseProvider.overrideWithValue(database),
          messageRepositoryProvider.overrideWithValue(repository),
          isSlowmodeImmuneProvider(kPickerChannelId).overrideWith((
            Ref ref,
          ) async {
            await Future<void>.delayed(Duration.zero);
            return immune;
          }),
        ],
      );
      addTearDown(container.dispose);
      unawaited(
        database.channelDao.upsertChannel(
          ChannelsCompanion.insert(
            id: kPickerChannelId,
            guildId: kPickerGuildId,
            name: 'squad',
            type: const Value<int>(2),
            rateLimitPerUser: Value<int>(slowmodeSeconds),
          ),
        ),
      );
    }

    Future<TeamPickerPostOutcome> post([CancelToken? token]) => container
        .read(teamPickerPosterProvider)
        .post(
          channelId: kPickerChannelId,
          text: 'Picked: Anna',
          nonce: '42',
          cancelToken: token ?? CancelToken(),
        );

    Duration remaining() => container
        .read(slowmodeTrackerProvider.notifier)
        .remainingFor(kPickerChannelId, 60);

    Message sent() => Message(
      id: '1',
      channelId: kPickerChannelId,
      authorId: 'me',
      authorName: 'me',
      content: 'Picked: Anna',
      timestamp: DateTime.now(),
    );

    test('sends plain text with the nonce and no link previews', () async {
      start(send: () async => sent());
      final CancelToken token = CancelToken();
      expect(await post(token), const PostPosted());
      expect(repository.calls.single, <String, Object?>{
        'channelId': kPickerChannelId,
        'content': 'Picked: Anna',
        'nonce': '42',
        'flags': messageFlagSuppressEmbeds,
        'replyToId': null,
        'tts': false,
        'token': token,
      });
    });

    test('starts the slowmode wait after a post', () async {
      start(send: () async => sent(), slowmodeSeconds: 60);
      expect(await post(), const PostPosted());
      expect(remaining(), greaterThan(const Duration(seconds: 50)));

      final TeamPickerPostOutcome second = await post();
      expect(second, isA<PostSlowmode>());
      expect((second as PostSlowmode).wait, isNotNull);
      expect(repository.calls, hasLength(1));
    });

    test('someone exempt from slowmode is not held back', () async {
      start(send: () async => sent(), slowmodeSeconds: 60, immune: true);
      expect(await post(), const PostPosted());
      expect(await post(), const PostPosted());
      expect(remaining(), Duration.zero);
    });

    test('takes over the wait the server names', () async {
      start(
        send: () async => throw _error(
          DioExceptionType.badResponse,
          status: 429,
          code: 'SLOWMODE_RATE_LIMITED',
          retryAfter: 30,
        ),
        slowmodeSeconds: 60,
      );
      expect(await post(), const PostSlowmode(Duration(seconds: 30)));
      expect(remaining(), greaterThan(const Duration(seconds: 25)));
    });

    test('a cancelled request writes nothing for the next account', () async {
      final Completer<Message> answer = Completer<Message>();
      start(send: () => answer.future, slowmodeSeconds: 60);
      final CancelToken token = CancelToken();
      final Future<TeamPickerPostOutcome> outcome = post(token);
      await pumpEventQueue();
      token.cancel();
      answer.complete(sent());
      await outcome;
      expect(remaining(), Duration.zero);
    });

    test('cancelled before anything was sent', () async {
      start(send: () async => sent());
      final CancelToken token = CancelToken()..cancel();
      expect(await post(token), const PostCancelled());
      expect(repository.calls, isEmpty);
    });
  });

  group('postBlocker', () {
    TeamPickerPostBlocker? blocker({
      bool posted = false,
      bool inCall = true,
      bool online = true,
      bool permissionResolved = true,
      bool canSend = true,
      bool tooLong = false,
      bool slowmode = false,
    }) => postBlocker(
      posted: posted,
      inCall: inCall,
      online: online,
      permissionResolved: permissionResolved,
      canSend: canSend,
      tooLong: tooLong,
      slowmode: slowmode,
    );

    test('each reason alone', () {
      expect(blocker(), isNull);
      expect(blocker(posted: true), TeamPickerPostBlocker.alreadyPosted);
      expect(blocker(inCall: false), TeamPickerPostBlocker.leftCall);
      expect(blocker(online: false), TeamPickerPostBlocker.offline);
      expect(
        blocker(permissionResolved: false),
        TeamPickerPostBlocker.checkingPermission,
      );
      expect(blocker(canSend: false), TeamPickerPostBlocker.notAllowed);
      expect(blocker(tooLong: true), TeamPickerPostBlocker.tooLong);
      expect(blocker(slowmode: true), TeamPickerPostBlocker.slowmode);
    });

    test('what does not pass on its own comes first', () {
      expect(
        blocker(tooLong: true, slowmode: true),
        TeamPickerPostBlocker.tooLong,
      );
      // An unresolved permission is not a refusal.
      expect(
        blocker(permissionResolved: false, canSend: false),
        TeamPickerPostBlocker.checkingPermission,
      );
      expect(
        blocker(posted: true, slowmode: true),
        TeamPickerPostBlocker.alreadyPosted,
      );
    });
  });
}
