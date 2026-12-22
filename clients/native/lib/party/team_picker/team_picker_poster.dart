import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/dio_error_message.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/data/message_repository.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_immunity_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_tracker.dart';
import 'package:fluxer_app/features/chat/utils/composer/slowmode_utils.dart';

/// How a post ended.
@immutable
sealed class TeamPickerPostOutcome {
  const TeamPickerPostOutcome();
}

final class PostPosted extends TeamPickerPostOutcome {
  const PostPosted();
}

/// Turned down because of slowmode; [wait] when the time left is known.
final class PostSlowmode extends TeamPickerPostOutcome {
  const PostSlowmode([this.wait]);

  final Duration? wait;

  @override
  bool operator ==(Object other) => other is PostSlowmode && other.wait == wait;

  @override
  int get hashCode => Object.hash(PostSlowmode, wait);
}

final class PostNotAllowed extends TeamPickerPostOutcome {
  const PostNotAllowed();
}

/// The server was never reached, so nothing was posted.
final class PostOffline extends TeamPickerPostOutcome {
  const PostOffline();
}

/// The message may be in the chat: the connection broke after it could have
/// been sent.
final class PostMaybePosted extends TeamPickerPostOutcome {
  const PostMaybePosted();
}

final class PostFailed extends TeamPickerPostOutcome {
  const PostFailed();
}

final class PostCancelled extends TeamPickerPostOutcome {
  const PostCancelled();
}

/// The code the server answers with while an earlier request with the same
/// nonce is still being handled.
const String _kNonceInUseCode = 'RESOURCE_LOCKED';

/// Where RetryInterceptor counts how often it sent this request again.
const String kRetryInterceptorCountKey = '_retryCount';

/// What a failed send means for the player. When in doubt the answer is
/// [PostMaybePosted], which makes the next try reuse the nonce: wrongly
/// saying "nothing was posted" would lead to the result appearing twice.
TeamPickerPostOutcome classifyPostError(Object error) {
  if (error is! DioException) {
    // The request went through and the answer could not be read.
    return const PostMaybePosted();
  }
  if (error.type == DioExceptionType.cancel) {
    return const PostCancelled();
  }
  if (isSlowmodeRateLimitedError(error)) {
    final int? retryAfterMs = slowmodeRetryAfterMsFromError(error);
    return PostSlowmode(
      retryAfterMs == null ? null : Duration(milliseconds: retryAfterMs),
    );
  }
  // RetryInterceptor repeats a send after a broken connection and reports
  // only the last error. An earlier attempt may have reached the server.
  final Object? resent = error.requestOptions.extra[kRetryInterceptorCountKey];
  if ((resent is int && resent > 0) ||
      sendMaybeCreated(error) ||
      apiErrorCodeFromDioException(error) == _kNonceInUseCode) {
    return const PostMaybePosted();
  }
  return switch (error.type) {
    DioExceptionType.connectionTimeout => const PostOffline(),
    // The certificate was refused before anything was sent.
    DioExceptionType.badCertificate => const PostFailed(),
    DioExceptionType.badResponse => switch (error.response?.statusCode) {
      403 => const PostNotAllowed(),
      final int status when status >= 400 && status < 500 => const PostFailed(),
      _ => const PostMaybePosted(),
    },
    _ => const PostMaybePosted(),
  };
}

/// Sends a result to the call's chat.
// ignore: one_member_abstracts -- tests replace the poster as a whole
abstract interface class TeamPickerPoster {
  Future<TeamPickerPostOutcome> post({
    required String channelId,
    required String text,
    required String nonce,
    required CancelToken cancelToken,
  });
}

final Provider<TeamPickerPoster> teamPickerPosterProvider =
    Provider<TeamPickerPoster>(
      MessageTeamPickerPoster.new,
      name: 'teamPickerPoster',
    );

/// Posts through the message repository, the way the share sheet does, so
/// the open draft and a reply in progress are left alone.
class MessageTeamPickerPoster implements TeamPickerPoster {
  MessageTeamPickerPoster(this._ref);

  final Ref _ref;

  @override
  Future<TeamPickerPostOutcome> post({
    required String channelId,
    required String text,
    required String nonce,
    required CancelToken cancelToken,
  }) async {
    // Read now: after an account switch these would be the new account's.
    final MessageRepository repository = _ref.read(messageRepositoryProvider);
    final SlowmodeTracker tracker = _ref.read(slowmodeTrackerProvider.notifier);
    final bool immune;
    try {
      immune = await _isImmune(channelId);
      if (cancelToken.isCancelled) {
        return const PostCancelled();
      }
      if (!immune) {
        final int rate =
            (await _ref
                    .read(fluxerDatabaseProvider)
                    .channelDao
                    .getChannelById(channelId))
                ?.rateLimitPerUser ??
            0;
        if (cancelToken.isCancelled) {
          return const PostCancelled();
        }
        if (isSlowmodeCoolingDown(
          tracker: tracker,
          channelId: channelId,
          rateLimitPerUser: rate,
        )) {
          return PostSlowmode(tracker.remainingFor(channelId, rate));
        }
      }
    } on Object catch (error, stackTrace) {
      if (cancelToken.isCancelled) {
        return const PostCancelled();
      }
      // Nothing was sent yet.
      talker.error('[TeamPicker] Could not prepare a post', error, stackTrace);
      return const PostFailed();
    }

    final DateTime startedAt = DateTime.now();
    final Message sent;
    try {
      sent = await repository.sendMessage(
        channelId: channelId,
        content: text,
        clientNonce: nonce,
        messageFlags: messageFlagSuppressEmbeds,
        cancelToken: cancelToken,
      );
    } on Object catch (error, stackTrace) {
      final TeamPickerPostOutcome outcome = cancelToken.isCancelled
          ? const PostCancelled()
          : classifyPostError(error);
      if (outcome is! PostCancelled) {
        applySlowmodeRateLimitError(
          tracker: tracker,
          channelId: channelId,
          error: error,
        );
        // The type only: the request in the error carries the names.
        talker.error(
          '[TeamPicker] Post ended as ${outcome.runtimeType} '
          '(${_errorSummary(error)})',
          null,
          stackTrace,
        );
      }
      return outcome;
    }
    if (!immune && !cancelToken.isCancelled) {
      tracker.updateSendTimestamp(
        channelId,
        sent.timestamp.isAfter(startedAt) ? sent.timestamp : startedAt,
      );
    }
    return const PostPosted();
  }

  Future<bool> _isImmune(String channelId) async {
    // Listened to, or the provider is disposed before it answers.
    final ProviderSubscription<Future<bool>> immunity = _ref.listen(
      isSlowmodeImmuneProvider(channelId).future,
      (Future<bool>? previous, Future<bool> next) {},
    );
    try {
      return await immunity.read();
    } finally {
      immunity.close();
    }
  }
}

String _errorSummary(Object error) => error is DioException
    ? '${error.type.name} ${error.response?.statusCode ?? ''}'.trim()
    : '${error.runtimeType}';

/// Why "Post to chat" is off.
enum TeamPickerPostBlocker {
  alreadyPosted,
  leftCall,
  notAllowed,
  tooLong,
  offline,
  checkingPermission,
  slowmode,
}

/// The first thing that stops a post, or null. What the player cannot fix by
/// waiting comes before what passes on its own.
TeamPickerPostBlocker? postBlocker({
  required bool posted,
  required bool inCall,
  required bool online,
  required bool permissionResolved,
  required bool canSend,
  required bool tooLong,
  required bool slowmode,
}) {
  if (posted) {
    return TeamPickerPostBlocker.alreadyPosted;
  }
  if (!inCall) {
    return TeamPickerPostBlocker.leftCall;
  }
  if (permissionResolved && !canSend) {
    return TeamPickerPostBlocker.notAllowed;
  }
  if (tooLong) {
    return TeamPickerPostBlocker.tooLong;
  }
  if (!online) {
    return TeamPickerPostBlocker.offline;
  }
  if (!permissionResolved) {
    return TeamPickerPostBlocker.checkingPermission;
  }
  return slowmode ? TeamPickerPostBlocker.slowmode : null;
}
