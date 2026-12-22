import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';

/// A pause longer than this starts a new series of rolls.
const Duration kTeamPickerSeriesExpiry = Duration(minutes: 30);

/// The time the picker works with; overridden in tests.
final Provider<DateTime Function()> teamPickerClockProvider =
    Provider<DateTime Function()>(
      (Ref ref) =>
          () => clock.now(),
      name: 'teamPickerClock',
    );

typedef RollSeriesKey = ({String channelId, TeamPickerMode mode});
typedef RollSeries = ({int count, DateTime lastRollAt});

/// Counts the rolls of each call and mode since the last post, so a posted
/// result says how many it took. Changing the people, rules, team count or
/// list does not start over: otherwise a tick and an untick would hide a
/// reroll.
@immutable
final class RollLedger {
  const RollLedger([this._series = const <RollSeriesKey, RollSeries>{}]);

  final Map<RollSeriesKey, RollSeries> _series;

  bool get isEmpty => _series.isEmpty;

  /// The number the next roll gets. A clock that moved back keeps counting.
  int nextRoll(RollSeriesKey key, DateTime now) {
    final RollSeries? series = _series[key];
    if (series == null ||
        now.difference(series.lastRollAt) > kTeamPickerSeriesExpiry) {
      return 1;
    }
    return series.count + 1;
  }

  RollLedger rolled(RollSeriesKey key, DateTime now) =>
      RollLedger(<RollSeriesKey, RollSeries>{
        ..._series,
        key: (count: nextRoll(key, now), lastRollAt: now),
      });

  /// The result was posted: the next roll is number 1 again.
  RollLedger posted(RollSeriesKey key) =>
      RollLedger(Map<RollSeriesKey, RollSeries>.of(_series)..remove(key));
}

/// Keeps the counts in memory while the app runs, also when the dialog is
/// closed. Another account starts with none.
class TeamPickerRollLedger extends Notifier<RollLedger> {
  @override
  RollLedger build() {
    accountUserIdOrNull(ref, watch: true);
    return const RollLedger();
  }

  /// Counts one finished roll and returns its number.
  int record(RollSeriesKey key, DateTime now) {
    final int number = state.nextRoll(key, now);
    state = state.rolled(key, now);
    return number;
  }

  void posted(RollSeriesKey key) => state = state.posted(key);
}

final NotifierProvider<TeamPickerRollLedger, RollLedger>
teamPickerRollLedgerProvider =
    NotifierProvider<TeamPickerRollLedger, RollLedger>(
      TeamPickerRollLedger.new,
      name: 'teamPickerRollLedger',
    );
