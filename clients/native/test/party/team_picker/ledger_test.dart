import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_roll_ledger.dart';

import 'support/team_picker_test_support.dart';

const RollSeriesKey _teams = (channelId: 'c', mode: TeamPickerMode.teams);
final DateTime _start = DateTime(2026, 1, 1, 20);

void main() {
  test('rerolls count up, each call and mode on its own', () {
    final RollLedger ledger = const RollLedger()
        .rolled(_teams, _start)
        .rolled(_teams, _start.add(const Duration(minutes: 1)));
    final DateTime now = _start.add(const Duration(minutes: 2));
    expect(ledger.nextRoll(_teams, now), 3);
    expect(
      ledger.nextRoll((channelId: 'c', mode: TeamPickerMode.order), now),
      1,
    );
    expect(
      ledger.nextRoll((channelId: 'd', mode: TeamPickerMode.teams), now),
      1,
    );
  });

  test('more than 30 minutes without a roll starts over', () {
    final RollLedger ledger = const RollLedger().rolled(_teams, _start);
    expect(ledger.nextRoll(_teams, _start.add(kTeamPickerSeriesExpiry)), 2);
    expect(
      ledger.nextRoll(
        _teams,
        _start.add(kTeamPickerSeriesExpiry + const Duration(seconds: 1)),
      ),
      1,
    );
  });

  test('moving the clock back does not hide a reroll', () {
    final RollLedger ledger = const RollLedger().rolled(_teams, _start);
    expect(
      ledger.nextRoll(_teams, _start.subtract(const Duration(days: 1))),
      2,
    );
  });

  test('a post ends the series', () {
    final RollLedger ledger = const RollLedger()
        .rolled(_teams, _start)
        .posted(_teams);
    expect(ledger.nextRoll(_teams, _start), 1);
  });

  test('another account starts with no rolls', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    container.listen(teamPickerRollLedgerProvider, (_, _) {});
    expect(
      container
          .read(teamPickerRollLedgerProvider.notifier)
          .record(_teams, _start),
      1,
    );
    expect(container.read(teamPickerRollLedgerProvider).isEmpty, isFalse);
    container.switchAccount('someone-else');
    expect(container.read(teamPickerRollLedgerProvider).isEmpty, isTrue);
  });
}
