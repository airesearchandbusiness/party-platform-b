import 'dart:async';
import 'dart:ui' show FlutterView, TextDirection;

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

/// How long the mention keys must rest before the landing is spoken. Held
/// or quickly repeated keys still jump at once, but a screen reader hears
/// only where they stopped.
const Duration kMentionJumpAnnounceDelay = Duration(milliseconds: 300);

/// What a screen reader says when a mention key lands: who wrote the
/// mention and in which channel, briefly. With [hidePersonalInformation]
/// (streamer mode) neither is named, as the voice indicator and call
/// notification hide them.
String mentionJumpAnnouncement({
  required FluxerLocalizations l10n,
  required bool hidePersonalInformation,
  String? author,
  String? channel,
}) {
  final String name = author?.trim() ?? '';
  final String where = channel?.trim() ?? '';
  if (hidePersonalInformation || name.isEmpty) {
    return l10n.partyMentionJumpAnnouncementPlain;
  }
  return where.isEmpty
      ? l10n.partyMentionJumpAnnouncementFrom(name)
      : l10n.partyMentionJumpAnnouncement(name, where);
}

/// Speaks the latest mention landing once the keys rest, so key repeat does
/// not queue one announcement per press.
class MentionJumpAnnouncer {
  Timer? _timer;

  /// Replaces any pending announcement with [message], spoken assertively
  /// on [view] after [kMentionJumpAnnounceDelay]: the player pressed a key
  /// and is waiting for the answer.
  void schedule({
    required FlutterView view,
    required String message,
    required TextDirection textDirection,
  }) {
    _timer?.cancel();
    _timer = Timer(kMentionJumpAnnounceDelay, () {
      _timer = null;
      unawaited(
        SemanticsService.sendAnnouncement(
          view,
          message,
          textDirection,
          assertiveness: Assertiveness.assertive,
        ),
      );
    });
  }

  /// Drops a pending announcement.
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }
}

final Provider<MentionJumpAnnouncer> mentionJumpAnnouncerProvider =
    Provider<MentionJumpAnnouncer>((Ref ref) {
      final MentionJumpAnnouncer announcer = MentionJumpAnnouncer();
      ref.onDispose(announcer.cancel);
      return announcer;
    }, name: 'mentionJumpAnnouncer');
