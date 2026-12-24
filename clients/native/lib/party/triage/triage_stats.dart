import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart'
    show currentUserIdProvider;
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';

/// What the triage did with one message, for the counters.
enum TriageOutcome {
  /// At least the toast or the sound went through.
  alerted,

  /// Toast and sound were held (speech may still have read it).
  held,
}

/// Counters per urgency tier and outcome, for this session. Only messages
/// that would have alerted without Party's triage are counted.
class TriageStats {
  final Map<(PartyUrgency, TriageOutcome), int> _counts =
      <(PartyUrgency, TriageOutcome), int>{};

  int count(PartyUrgency urgency, TriageOutcome outcome) =>
      _counts[(urgency, outcome)] ?? 0;

  void record(PartyUrgency urgency, TriageDecision decision) {
    final TriageOutcome outcome = outcomeOf(decision);
    _counts.update(
      (urgency, outcome),
      (int value) => value + 1,
      ifAbsent: () => 1,
    );
  }

  static TriageOutcome outcomeOf(TriageDecision decision) =>
      decision.toast || decision.sound
      ? TriageOutcome.alerted
      : TriageOutcome.held;
}

/// Session-wide triage counters.
final Provider<TriageStats> triageStatsProvider = Provider<TriageStats>(
  (Ref ref) => TriageStats(),
  name: 'triageStats',
);

/// What Game mode held back since it last turned on.
@immutable
class GameModeHeldCounts {
  const GameModeHeldCounts({
    this.dms = 0,
    this.mentions = 0,
    this.others = 0,
    this.firstHeldChannelId,
    this.highlights = 0,
    this.firstHighlightPath,
  });

  static const GameModeHeldCounts empty = GameModeHeldCounts();

  final int dms;
  final int mentions;
  final int others;

  /// The channel of the first held message, to jump to after the match.
  final String? firstHeldChannelId;

  /// How many of [mentions] counted only because of a highlight word
  /// (lib/party/highlight_words). The server's Mentions inbox does not list
  /// them.
  final int highlights;

  /// The route of the first held highlight-word message, to open it after
  /// the match.
  final String? firstHighlightPath;

  /// Mentions the server knows about: [mentions] less [highlights].
  int get serverMentions => mentions - highlights;

  int get total => dms + mentions + others;

  @override
  bool operator ==(Object other) =>
      other is GameModeHeldCounts &&
      other.dms == dms &&
      other.mentions == mentions &&
      other.others == others &&
      other.firstHeldChannelId == firstHeldChannelId &&
      other.highlights == highlights &&
      other.firstHighlightPath == firstHighlightPath;

  @override
  int get hashCode => Object.hash(
    dms,
    mentions,
    others,
    firstHeldChannelId,
    highlights,
    firstHighlightPath,
  );

  @override
  String toString() =>
      'GameModeHeldCounts(dms: $dms, mentions: $mentions, others: $others, '
      'first: $firstHeldChannelId, highlights: $highlights, '
      'firstHighlight: $firstHighlightPath)';
}

/// Counts messages held during the current (or last) Game mode session, and
/// starts again from zero each time Game mode turns on and for each account.
class GameModeHeldNotifier extends Notifier<GameModeHeldCounts> {
  @override
  GameModeHeldCounts build() {
    // Rebuilt, so emptied, on an account switch: Game mode belongs to the
    // device and can stay on across one.
    ref
      ..watch(currentUserIdProvider)
      ..listen<bool>(
        gameModeStateProvider.select((GameModeState s) => s.active),
        (bool? previous, bool next) {
          if (next && !(previous ?? false)) {
            state = GameModeHeldCounts.empty;
          }
        },
      );
    return GameModeHeldCounts.empty;
  }

  /// Records one held message in [channelId]. [isHighlight] marks a
  /// mention that counted only because of a highlight word; with
  /// [guildId] and [messageId] it also remembers where the first one is.
  void recordHeld({
    required String channelId,
    required bool isDm,
    required bool isMention,
    bool isHighlight = false,
    String? guildId,
    String? messageId,
  }) {
    final GameModeHeldCounts c = state;
    final bool highlight = !isDm && isMention && isHighlight;
    state = GameModeHeldCounts(
      dms: c.dms + (isDm ? 1 : 0),
      mentions: c.mentions + (!isDm && isMention ? 1 : 0),
      others: c.others + (!isDm && !isMention ? 1 : 0),
      firstHeldChannelId: c.firstHeldChannelId ?? channelId,
      highlights: c.highlights + (highlight ? 1 : 0),
      firstHighlightPath:
          c.firstHighlightPath ??
          (highlight && guildId != null && messageId != null
              ? RoutePaths.guildChannelMessage(guildId, channelId, messageId)
              : null),
    );
  }
}

/// What Game mode held since it last turned on.
final NotifierProvider<GameModeHeldNotifier, GameModeHeldCounts>
heldSinceGameModeOnProvider =
    NotifierProvider<GameModeHeldNotifier, GameModeHeldCounts>(
      GameModeHeldNotifier.new,
      name: 'heldSinceGameModeOn',
    );

/// Startup binding: keeps the held counters alive from session start and
/// logs what Game mode held each time it turns off.
final Provider<void> gameModeStatsLoggerProvider = Provider<void>((Ref ref) {
  try {
    ref
      ..read(heldSinceGameModeOnProvider)
      ..listen<bool>(
        gameModeStateProvider.select((GameModeState s) => s.active),
        (bool? previous, bool next) {
          if ((previous ?? false) && !next) {
            final GameModeHeldCounts held = ref.read(
              heldSinceGameModeOnProvider,
            );
            talker.info(
              '[GameMode] off; held ${held.dms} DMs, ${held.mentions} '
              'mentions, ${held.others} other messages',
            );
          }
        },
      );
  } on Object catch (error, stackTrace) {
    talker.error('[GameMode] stats logger failed to start', error, stackTrace);
  }
}, name: 'gameModeStatsLogger');
