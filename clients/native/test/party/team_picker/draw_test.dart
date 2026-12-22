import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/team_picker/team_picker_draw.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_random.dart';

import 'support/team_picker_test_support.dart';

const PairRuleKind _together = PairRuleKind.together;
const PairRuleKind _apart = PairRuleKind.apart;

List<List<TeamPickerPerson>> _teams(TeamDraw draw) => switch (draw) {
  TeamDrawOk(:final List<List<TeamPickerPerson>> teams) => teams,
  TeamDrawImpossible(:final ImpossibleReason reason) => fail(
    'impossible: $reason',
  ),
};

ImpossibleReason? _reason(TeamDraw draw) =>
    draw is TeamDrawImpossible ? draw.reason : null;

/// Whether [teams] keeps every rule; written apart from the code under test.
bool _obeys(List<List<TeamPickerPerson>> teams, List<PairRule> rules) {
  for (final PairRule rule in rules) {
    final bool together = teams.any(
      (List<TeamPickerPerson> team) =>
          team.any((TeamPickerPerson p) => p.id == rule.firstId) &&
          team.any((TeamPickerPerson p) => p.id == rule.secondId),
    );
    if (together != (rule.kind == PairRuleKind.together)) {
      return false;
    }
  }
  return true;
}

/// Tries every way to put [people] in teams of [sizes].
bool _oracle(
  List<TeamPickerPerson> people,
  List<int> sizes,
  List<PairRule> rules,
) {
  final List<List<TeamPickerPerson>> teams = <List<TeamPickerPerson>>[
    for (final int _ in sizes) <TeamPickerPerson>[],
  ];
  bool place(int index) {
    if (index == people.length) {
      return _obeys(teams, rules);
    }
    for (int t = 0; t < sizes.length; t++) {
      if (teams[t].length == sizes[t]) {
        continue;
      }
      teams[t].add(people[index]);
      if (place(index + 1)) {
        return true;
      }
      teams[t].removeLast();
    }
    return false;
  }

  return place(0);
}

void main() {
  test('team sizes differ by at most one and lose nobody', () {
    for (int people = 2; people <= 64; people++) {
      for (int teams = 2; teams <= 10; teams++) {
        if (teams > people) {
          expect(() => teamSizes(people, teams), throwsArgumentError);
          continue;
        }
        final List<int> sizes = teamSizes(people, teams);
        expect(sizes, hasLength(teams));
        expect(sizes.reduce((int a, int b) => a + b), people);
        expect(sizes.first - sizes.last, lessThanOrEqualTo(1));
        expect(sizes.last, greaterThan(0));

        final List<TeamPickerPerson> all = pickerPeople(people);
        final List<List<TeamPickerPerson>> drawn = _teams(
          drawTeams(
            people: all,
            teamCount: teams,
            rules: const <PairRule>[],
            random: countingRandom(people * teams),
          ),
        );
        expect(drawn.map((List<TeamPickerPerson> t) => t.length), sizes);
        expect(
          drawn.expand((List<TeamPickerPerson> t) => t),
          unorderedEquals(all),
        );
      }
    }
  });

  test('the shuffle is Fisher-Yates from the last place down', () {
    final ScriptedRandom random = ScriptedRandom(<int>[0, 1, 0]);
    expect(shuffled(<String>['a', 'b', 'c', 'd'], random.call), <String>[
      'c',
      'd',
      'b',
      'a',
    ]);
    expect(random.asked, <int>[4, 3, 2]);
  });

  test('every order of four people comes up for exactly one outcome', () {
    final Set<String> orders = <String>{};
    for (int a = 0; a < 4; a++) {
      for (int b = 0; b < 3; b++) {
        for (int c = 0; c < 2; c++) {
          orders.add(
            shuffled(<int>[
              1,
              2,
              3,
              4,
            ], ScriptedRandom(<int>[a, b, c]).call).join(),
          );
        }
      }
    }
    expect(orders, hasLength(24));
  });

  test('a rule for someone who is not playing is ignored', () {
    final TeamDraw draw = drawTeams(
      people: pickerPeople(2),
      teamCount: 2,
      rules: <PairRule>[pickerRule(_together, 0, 9)],
      random: identityRandom,
    );
    expect(_teams(draw), hasLength(2));
  });

  group('impossible draws say why', () {
    test('a contradiction, also through a third person', () {
      final TeamDraw draw = drawTeams(
        people: pickerPeople(6),
        teamCount: 2,
        rules: <PairRule>[
          pickerRule(_together, 0, 1),
          pickerRule(_together, 1, 2),
          pickerRule(_apart, 0, 2),
        ],
        random: countingRandom(),
      );
      expect(_reason(draw), ImpossibleReason.contradiction);
    });

    test('a group larger than a team', () {
      final TeamDraw draw = drawTeams(
        people: pickerPeople(4),
        teamCount: 2,
        rules: <PairRule>[
          pickerRule(_together, 0, 1),
          pickerRule(_together, 1, 2),
        ],
        random: countingRandom(),
      );
      expect(_reason(draw), ImpossibleReason.togetherTooLarge);
    });

    test('three people apart in two teams', () {
      final TeamDraw draw = drawTeams(
        people: pickerPeople(6),
        teamCount: 2,
        rules: <PairRule>[
          pickerRule(_apart, 0, 1),
          pickerRule(_apart, 1, 2),
          pickerRule(_apart, 0, 2),
        ],
        random: countingRandom(),
      );
      expect(_reason(draw), ImpossibleReason.noArrangement);
    });
  });

  test('up to seven people agree with trying every split', () {
    final TeamPickerRandom choose = countingRandom(7);
    int impossible = 0;
    int possible = 0;
    for (int round = 0; round < 600; round++) {
      final int count = 2 + choose(6);
      final int teams = 2 + choose((count - 1).clamp(1, 3));
      final List<TeamPickerPerson> people = pickerPeople(count);
      final List<PairRule> rules = <PairRule>[];
      for (int i = choose(9); i > 0; i--) {
        final int a = choose(count);
        final int b = choose(count);
        if (a == b) {
          continue;
        }
        final PairRule rule = pickerRule(
          choose(3) == 0 ? _together : _apart,
          a,
          b,
        );
        if (!rules.any(rule.samePairAs)) {
          rules.add(rule);
        }
      }
      // Half the rounds never get past the first shuffle by luck, so the
      // search has to answer.
      final TeamDraw draw = drawTeams(
        people: people,
        teamCount: teams,
        rules: rules,
        random: round.isEven ? identityRandom : countingRandom(round),
      );
      final bool expected = _oracle(people, teamSizes(count, teams), rules);
      expect(draw is TeamDrawOk, expected, reason: '$count/$teams $rules');
      if (draw is TeamDrawOk) {
        possible++;
        expect(_obeys(draw.teams, rules), isTrue, reason: '$rules');
        expect(
          draw.teams.map((List<TeamPickerPerson> t) => t.length),
          teamSizes(count, teams),
        );
        expect(
          draw.teams.expand((List<TeamPickerPerson> t) => t),
          unorderedEquals(people),
        );
      } else {
        impossible++;
      }
    }
    expect(possible, greaterThan(100));
    expect(impossible, greaterThan(100));
  });

  test('the full search finds a split no shuffle came up with', () {
    // This source leaves every shuffle in order, so p0 and p1 always start
    // on one team and all the tries fail.
    int calls = 0;
    int random(int maxExclusive) {
      calls++;
      return identityRandom(maxExclusive);
    }

    final List<PairRule> rules = <PairRule>[pickerRule(_apart, 0, 1)];
    final List<List<TeamPickerPerson>> teams = _teams(
      drawTeams(
        people: pickerPeople(4),
        teamCount: 2,
        rules: rules,
        random: random,
      ),
    );
    expect(_obeys(teams, rules), isTrue);
    expect(calls, greaterThan(kTeamPickerShuffleTries * 3));
  });

  group('eight rules', () {
    test('four people apart on three teams', () {
      final TeamDraw draw = drawTeams(
        people: pickerPeople(64),
        teamCount: 3,
        rules: <PairRule>[
          for (int a = 0; a < 4; a++)
            for (int b = a + 1; b < 4; b++) pickerRule(_apart, a, b),
          pickerRule(_apart, 10, 11),
          pickerRule(_apart, 12, 13),
        ],
        random: identityRandom,
      );
      expect(_reason(draw), ImpossibleReason.noArrangement);
    });

    test('eight pairs that just fit', () {
      final List<PairRule> rules = <PairRule>[
        for (int i = 0; i < 8; i++) pickerRule(_together, i * 2, i * 2 + 1),
      ];
      // Teams of 5: two pairs and one more person each.
      final List<List<TeamPickerPerson>> teams = _teams(
        drawTeams(
          people: pickerPeople(20).reversed.toList(),
          teamCount: 4,
          rules: rules,
          random: identityRandom,
        ),
      );
      expect(_obeys(teams, rules), isTrue);
    });

    test('eight pairs that do not', () {
      // Six teams of 3 and one of 2 hold one pair each: seven in all.
      final TeamDraw draw = drawTeams(
        people: pickerPeople(20),
        teamCount: 7,
        rules: <PairRule>[
          for (int i = 0; i < 8; i++) pickerRule(_together, i * 2, i * 2 + 1),
        ],
        random: identityRandom,
      );
      expect(_reason(draw), ImpossibleReason.noArrangement);
    });
  });

  test('an order deals roles as far as they go', () {
    final OrderResult few = drawOrder(
      people: pickerPeople(3),
      roles: const <String>['Tank', 'Healer'],
      random: identityRandom,
    );
    expect(few.entries.map((TeamPickerOrderEntry e) => e.role), <String?>[
      'Tank',
      'Healer',
      null,
    ]);
    expect(few.unusedRoles, 0);

    final OrderResult many = drawOrder(
      people: pickerPeople(2),
      roles: const <String>['a', 'b', 'c', 'd'],
      random: identityRandom,
    );
    expect(many.unusedRoles, 2);
  });

  test('one person and one entry take a single random number', () {
    final ScriptedRandom random = ScriptedRandom(<int>[2, 1]);
    final PersonResult person = drawPerson(
      people: pickerPeople(5),
      random: random.call,
    );
    final ListResult item = drawFromList(
      items: const <String>['Ascent', 'Bind', 'Haven'],
      random: random.call,
    );
    expect(person, PersonResult(pickerPerson('p2'), outOf: 5));
    expect(item, const ListResult('Bind', outOf: 3));
    expect(random.asked, <int>[5, 3]);
  });

  test('a pair rule does not care who is named first', () {
    expect(pickerRule(_apart, 1, 2), pickerRule(_apart, 2, 1));
    expect(
      pickerRule(_apart, 1, 2).samePairAs(pickerRule(_together, 2, 1)),
      isTrue,
    );
  });
}
