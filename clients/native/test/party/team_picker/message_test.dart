import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/team_picker/team_picker_message.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';

import '../../helpers/test_l10n.dart';
import 'support/team_picker_test_support.dart';

TeamPickerRoll _roll(
  TeamPickerResult result,
  TeamPickerMode mode, {
  int number = 1,
}) => TeamPickerRoll(
  result: result,
  mode: mode,
  rollNumber: number,
  at: DateTime(2026),
);

final TeamPickerPerson _anna = pickerPerson('1', 'Anna');
final TeamPickerPerson _bob = pickerPerson('2', 'Bob_x');
final TeamPickerPerson _anna2 = pickerPerson('3', 'anna');

final Map<TeamPickerRoll, String> _expected = <TeamPickerRoll, String>{
  _roll(
    TeamsResult(<List<TeamPickerPerson>>[
      <TeamPickerPerson>[_anna, _bob],
      <TeamPickerPerson>[_anna2],
    ]),
    TeamPickerMode.teams,
    number: 2,
  ): 'Random teams (roll 2 of 2)\n'
      r'Team 1: Anna, Bob\_x'
      '\n'
      r'Team 2: anna \(2\)',
  _roll(
    OrderResult(<TeamPickerOrderEntry>[
      (person: _anna, role: 'Tank'),
      (person: _bob, role: null),
    ]),
    TeamPickerMode.order,
  ): 'Random order (roll 1 of 1)\n'
      '1: Anna, Tank\n'
      r'2: Bob\_x',
  _roll(PersonResult(_anna, outOf: 6), TeamPickerMode.onePerson, number: 3):
      'Random pick from 6 people (roll 3 of 3)\n'
      'Picked: Anna',
  _roll(const ListResult('Ascent', outOf: 6), TeamPickerMode.fromList):
      'Random pick from a list (roll 1 of 1)\n'
      'Picked from 6: Ascent',
};

void main() {
  _expected.forEach((TeamPickerRoll roll, String message) {
    test('${roll.mode.name}: the whole message', () {
      expect(buildTeamPickerMessage(testL10n, roll), message);
    });
  });

  test('no line starts with a block marker, whatever the name', () {
    final RegExp marker = RegExp(r'^\s*([#>*+-]|\d+[.)])');
    for (final TeamPickerRoll roll in _expected.keys) {
      for (final String line in buildTeamPickerMessage(
        testL10n,
        roll,
      ).split('\n')) {
        expect(marker.hasMatch(line), isFalse, reason: line);
      }
    }
  });

  test('a screen reader hears it without backslashes', () {
    expect(
      describeTeamPickerRoll(testL10n, _expected.keys.first),
      'Random teams (roll 2 of 2)\nTeam 1: Anna, Bob_x\nTeam 2: anna (2)',
    );
  });

  test('a numbered name that was already at full length stays whole', () {
    final String name = '${'x' * kTeamPickerMaxNameCharacters} (12)';
    expect(
      describeTeamPickerRoll(
        testL10n,
        _roll(
          PersonResult(pickerPerson('1', name), outOf: 1),
          TeamPickerMode.onePerson,
        ),
      ),
      'Random pick from 1 person (roll 1 of 1)\nPicked: $name',
    );
  });

  test('too long is reported in UTF-16 units, nothing is cut', () {
    expect(isTeamPickerMessageTooLong('x' * 10, 10), isFalse);
    expect(isTeamPickerMessageTooLong('x' * 11, 10), isTrue);
    expect(isTeamPickerMessageTooLong('\u{1F600}' * 6, 10), isTrue);
    expect(isTeamPickerMessageTooLong('${'x' * 10}  ', 10), isFalse);
  });
}
