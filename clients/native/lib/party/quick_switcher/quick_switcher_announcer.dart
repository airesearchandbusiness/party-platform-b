import 'dart:async';
import 'dart:ui' show FlutterView;

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_row_label.dart';

/// How long the keys or typing must rest before the switcher speaks, so a
/// held arrow key or fast typing is heard once, where it stopped.
const Duration kPartyQuickSwitcherAnnounceDelay = Duration(milliseconds: 300);

/// Sends one screen reader announcement.
typedef PartyAnnounce =
    Future<void> Function(
      FlutterView view,
      String message,
      TextDirection textDirection,
      Assertiveness assertiveness,
    );

Future<void> _sendAnnouncement(
  FlutterView view,
  String message,
  TextDirection textDirection,
  Assertiveness assertiveness,
) => SemanticsService.sendAnnouncement(
  view,
  message,
  textDirection,
  assertiveness: assertiveness,
);

/// The announcement sender; overridden in tests.
final Provider<PartyAnnounce> partyQuickSwitcherAnnounceProvider =
    Provider<PartyAnnounce>(
      (Ref ref) => _sendAnnouncement,
      name: 'partyQuickSwitcherAnnounce',
    );

/// Speaks quick switcher changes after [kPartyQuickSwitcherAnnounceDelay].
/// A newer message replaces a pending one.
class PartyQuickSwitcherAnnouncer {
  PartyQuickSwitcherAnnouncer({required this.announce});

  /// Sends the announcement; see [partyQuickSwitcherAnnounceProvider].
  final PartyAnnounce announce;
  Timer? _timer;

  /// Whether a message is waiting to be spoken.
  bool get hasPending => _timer != null;

  /// The keyboard moved the selection to the row labelled [message]. Spoken
  /// assertively: the player pressed a key and waits for the answer.
  void selectionMoved({
    required FlutterView? view,
    required String message,
    required TextDirection textDirection,
  }) => _schedule(view, message, textDirection, Assertiveness.assertive);

  /// Something the player asked for did not happen, for example a voice
  /// channel that cannot be joined. Assertive.
  void alert({
    required FlutterView? view,
    required String message,
    required TextDirection textDirection,
  }) => _schedule(view, message, textDirection, Assertiveness.assertive);

  /// A search settled with [message] (the number of results). Polite.
  void resultsSettled({
    required FlutterView? view,
    required String message,
    required TextDirection textDirection,
  }) => _schedule(view, message, textDirection, Assertiveness.polite);

  void _schedule(
    FlutterView? view,
    String message,
    TextDirection textDirection,
    Assertiveness assertiveness,
  ) {
    if (view == null) {
      return;
    }
    _timer?.cancel();
    _timer = Timer(kPartyQuickSwitcherAnnounceDelay, () {
      _timer = null;
      unawaited(announce(view, message, textDirection, assertiveness));
    });
  }

  /// Drops a pending message.
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  void dispose() => cancel();
}

/// The announcer of the open switcher. Kept alive by
/// [PartyQuickSwitcherAnnouncements] while the desktop switcher is shown.
final Provider<PartyQuickSwitcherAnnouncer>
partyQuickSwitcherAnnouncerProvider =
    Provider.autoDispose<PartyQuickSwitcherAnnouncer>((Ref ref) {
      final PartyQuickSwitcherAnnouncer announcer = PartyQuickSwitcherAnnouncer(
        announce: ref.watch(partyQuickSwitcherAnnounceProvider),
      );
      ref.onDispose(announcer.dispose);
      return announcer;
    }, name: 'partyQuickSwitcherAnnouncer');

/// Keeps the announcer alive while the desktop switcher is open and speaks
/// the number of results once typing rests. Nothing is said on open with
/// nothing typed, or while the query is unchanged. Takes no space.
class PartyQuickSwitcherAnnouncements extends ConsumerStatefulWidget {
  const PartyQuickSwitcherAnnouncements({super.key});

  @override
  ConsumerState<PartyQuickSwitcherAnnouncements> createState() =>
      _PartyQuickSwitcherAnnouncementsState();
}

class _PartyQuickSwitcherAnnouncementsState
    extends ConsumerState<PartyQuickSwitcherAnnouncements> {
  String _lastQuery = '';

  @override
  Widget build(BuildContext context) {
    final PartyQuickSwitcherAnnouncer announcer = ref.watch(
      partyQuickSwitcherAnnouncerProvider,
    );
    ref.listen<(String, List<QuickSwitcherResult>)>(
      quickSwitcherProvider.select(
        (QuickSwitcherState s) => (s.query, s.results),
      ),
      (
        (String, List<QuickSwitcherResult>)? previous,
        (String, List<QuickSwitcherResult>) next,
      ) {
        final (String query, List<QuickSwitcherResult> results) = next;
        final bool queryChanged = query != _lastQuery;
        _lastQuery = query;
        if (query.trim().isEmpty) {
          return;
        }
        // Results that arrive later for the same query (warm-up, member
        // search) update a count that is still waiting to be spoken.
        if (!queryChanged && !announcer.hasPending) {
          return;
        }
        announcer.resultsSettled(
          view: View.maybeOf(context),
          message: partyQuickSwitcherResultsAnnouncement(
            FluxerLocalizations.of(context),
            results,
          ),
          textDirection: Directionality.of(context),
        );
      },
    );
    return const SizedBox.shrink();
  }
}
