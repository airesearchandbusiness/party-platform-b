import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_random.dart';

/// How many plain shuffles are tried against the pair rules before the exact
/// search takes over.
const int kTeamPickerShuffleTries = 500;

/// Team sizes as even as possible, larger teams first.
List<int> teamSizes(int people, int teams) {
  if (teams < 1 || teams > people) {
    throw ArgumentError.value(teams, 'teams', 'must be 1..$people');
  }
  final int base = people ~/ teams;
  final int larger = people % teams;
  return <int>[
    for (int i = 0; i < teams; i++)
      if (i < larger) base + 1 else base,
  ];
}

enum ImpossibleReason {
  /// Two people are kept apart, yet other rules put them together.
  contradiction,

  /// More people are kept together than fit in the largest team.
  togetherTooLarge,

  /// The rules make sense, but no split into this many teams meets them all.
  noArrangement,
}

sealed class TeamDraw {
  const TeamDraw();
}

final class TeamDrawOk extends TeamDraw {
  const TeamDrawOk(this.teams);

  final List<List<TeamPickerPerson>> teams;
}

final class TeamDrawImpossible extends TeamDraw {
  const TeamDrawImpossible(this.reason);

  final ImpossibleReason reason;
}

/// Splits [people] into [teamCount] random teams that meet every rule in
/// [rules]. A rule naming someone who is not in [people] is ignored.
///
/// A shuffle that breaks a rule is thrown away and tried again, so every
/// allowed split is equally likely. Only when [kTeamPickerShuffleTries]
/// shuffles fail does a full search place the people named in rules first; it
/// finds a split whenever one exists.
TeamDraw drawTeams({
  required List<TeamPickerPerson> people,
  required int teamCount,
  required List<PairRule> rules,
  required TeamPickerRandom random,
}) {
  final List<int> sizes = teamSizes(people.length, teamCount);
  final Set<String> ids = <String>{
    for (final TeamPickerPerson person in people) person.id,
  };
  final List<PairRule> active = <PairRule>[
    for (final PairRule rule in rules)
      if (ids.contains(rule.firstId) && ids.contains(rule.secondId)) rule,
  ];
  if (active.isEmpty) {
    return TeamDrawOk(_cut(shuffled(people, random), sizes));
  }

  final _Blocks blocks = _Blocks(ids, active);
  if (blocks.contradicts) {
    return const TeamDrawImpossible(ImpossibleReason.contradiction);
  }
  if (blocks.largest > sizes.first) {
    return const TeamDrawImpossible(ImpossibleReason.togetherTooLarge);
  }

  for (int i = 0; i < kTeamPickerShuffleTries; i++) {
    final List<List<TeamPickerPerson>> teams = _cut(
      shuffled(people, random),
      sizes,
    );
    if (_meetsRules(teams, active)) {
      return TeamDrawOk(teams);
    }
  }

  final Map<String, int>? teamById = _RuleSearch(
    blocks: blocks.constrained,
    apart: blocks.apart,
    sizes: sizes,
    random: random,
  ).solve();
  if (teamById == null) {
    return const TeamDrawImpossible(ImpossibleReason.noArrangement);
  }
  final List<List<TeamPickerPerson>> teams = <List<TeamPickerPerson>>[
    for (int i = 0; i < sizes.length; i++) <TeamPickerPerson>[],
  ];
  final List<TeamPickerPerson> rest = <TeamPickerPerson>[];
  for (final TeamPickerPerson person in people) {
    final int? team = teamById[person.id];
    (team == null ? rest : teams[team]).add(person);
  }
  final Iterator<TeamPickerPerson> free = shuffled(rest, random).iterator;
  for (int i = 0; i < sizes.length; i++) {
    while (teams[i].length < sizes[i] && free.moveNext()) {
      teams[i].add(free.current);
    }
  }
  return TeamDrawOk(<List<TeamPickerPerson>>[
    for (final List<TeamPickerPerson> team in teams) shuffled(team, random),
  ]);
}

/// Everyone in a random order. With [roles], each person also gets one, as
/// far as they go.
OrderResult drawOrder({
  required List<TeamPickerPerson> people,
  required List<String> roles,
  required TeamPickerRandom random,
}) {
  final List<TeamPickerPerson> order = shuffled(people, random);
  final List<String> dealt = shuffled(roles, random);
  return OrderResult(
    <TeamPickerOrderEntry>[
      for (int i = 0; i < order.length; i++)
        (person: order[i], role: i < dealt.length ? dealt[i] : null),
    ],
    unusedRoles: dealt.length > order.length ? dealt.length - order.length : 0,
  );
}

PersonResult drawPerson({
  required List<TeamPickerPerson> people,
  required TeamPickerRandom random,
}) => PersonResult(people[random(people.length)], outOf: people.length);

ListResult drawFromList({
  required List<String> items,
  required TeamPickerRandom random,
}) => ListResult(items[random(items.length)], outOf: items.length);

List<List<TeamPickerPerson>> _cut(
  List<TeamPickerPerson> people,
  List<int> sizes,
) {
  final List<List<TeamPickerPerson>> out = <List<TeamPickerPerson>>[];
  int start = 0;
  for (final int size in sizes) {
    out.add(people.sublist(start, start + size));
    start += size;
  }
  return out;
}

bool _meetsRules(List<List<TeamPickerPerson>> teams, List<PairRule> rules) {
  final Map<String, int> teamById = <String, int>{
    for (int i = 0; i < teams.length; i++)
      for (final TeamPickerPerson person in teams[i]) person.id: i,
  };
  return rules.every((PairRule rule) {
    final bool same = teamById[rule.firstId] == teamById[rule.secondId];
    return same == (rule.kind == PairRuleKind.together);
  });
}

/// People joined by "together" rules, directly or through others, form one
/// block that has to be placed as a whole.
final class _Blocks {
  _Blocks(Set<String> ids, List<PairRule> rules) {
    for (final String id in ids) {
      _parent[id] = id;
    }
    for (final PairRule rule in rules) {
      if (rule.kind == PairRuleKind.together) {
        _parent[_root(rule.firstId)] = _root(rule.secondId);
      }
    }
    final Map<String, List<String>> members = <String, List<String>>{};
    for (final String id in ids) {
      (members[_root(id)] ??= <String>[]).add(id);
    }
    for (final PairRule rule in rules) {
      if (rule.kind != PairRuleKind.apart) {
        continue;
      }
      final String a = _root(rule.firstId);
      final String b = _root(rule.secondId);
      if (a == b) {
        contradicts = true;
        continue;
      }
      (apart[a] ??= <String>{}).add(b);
      (apart[b] ??= <String>{}).add(a);
    }
    for (final List<String> block in members.values) {
      if (block.length > largest) {
        largest = block.length;
      }
    }
    int apartCount(String root) => apart[root]?.length ?? 0;
    constrained =
        <_Block>[
          for (final MapEntry<String, List<String>> entry in members.entries)
            if (entry.value.length > 1 || apartCount(entry.key) > 0)
              (root: entry.key, ids: entry.value),
        ]..sort((_Block a, _Block b) {
          final int bySize = b.ids.length.compareTo(a.ids.length);
          return bySize != 0
              ? bySize
              : apartCount(b.root).compareTo(apartCount(a.root));
        });
  }

  final Map<String, String> _parent = <String, String>{};

  /// Roots of the blocks each block must not share a team with.
  final Map<String, Set<String>> apart = <String, Set<String>>{};

  /// Blocks a rule says something about, hardest to place first.
  late final List<_Block> constrained;
  bool contradicts = false;
  int largest = 0;

  String _root(String id) {
    String root = id;
    while (_parent[root] != root) {
      root = _parent[root]!;
    }
    return root;
  }
}

typedef _Block = ({String root, List<String> ids});

/// Tries every way to place the constrained blocks. Everyone else fits in
/// whatever seats are left, because the seats add up to the people.
final class _RuleSearch {
  _RuleSearch({
    required this.blocks,
    required this.apart,
    required this.sizes,
    required this.random,
  }) : _free = List<int>.of(sizes),
       _placed = <Set<String>>[
         for (int i = 0; i < sizes.length; i++) <String>{},
       ];

  final List<_Block> blocks;
  final Map<String, Set<String>> apart;
  final List<int> sizes;
  final TeamPickerRandom random;
  final List<int> _free;
  final List<Set<String>> _placed;

  /// The team of every person in a constrained block, or null when no
  /// arrangement exists.
  Map<String, int>? solve() {
    if (!_place(0)) {
      return null;
    }
    final Map<String, int> teamByRoot = <String, int>{
      for (int i = 0; i < _placed.length; i++)
        for (final String root in _placed[i]) root: i,
    };
    return <String, int>{
      for (final _Block block in blocks)
        for (final String id in block.ids) id: teamByRoot[block.root]!,
    };
  }

  bool _place(int index) {
    if (index == blocks.length) {
      return true;
    }
    final _Block block = blocks[index];
    final Set<String> enemies = apart[block.root] ?? const <String>{};
    // Empty teams of one size are interchangeable: when one of them fails,
    // so do the others.
    final Set<int> emptySizesTried = <int>{};
    final List<int> order = shuffled(<int>[
      for (int i = 0; i < sizes.length; i++) i,
    ], random);
    for (final int team in order) {
      if (_free[team] < block.ids.length ||
          _placed[team].any(enemies.contains) ||
          (_placed[team].isEmpty && !emptySizesTried.add(sizes[team]))) {
        continue;
      }
      _free[team] -= block.ids.length;
      _placed[team].add(block.root);
      if (_place(index + 1)) {
        return true;
      }
      _free[team] += block.ids.length;
      _placed[team].remove(block.root);
    }
    return false;
  }
}
