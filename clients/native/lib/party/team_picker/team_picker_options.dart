import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/team_picker/team_picker_announcer.dart';
import 'package:fluxer_app/party/team_picker/team_picker_controller.dart';
import 'package:fluxer_app/party/team_picker/team_picker_lists.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_roster.dart';
import 'package:fluxer_app/party/team_picker/team_picker_widgets.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// How many teams: minus, the number, plus.
class TeamPickerTeamCount extends ConsumerWidget {
  const TeamPickerTeamCount({required this.call, super.key});

  final TeamPickerCall call;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final TeamPickerState state = ref.watch(teamPickerControllerProvider(call));
    final int people = teamPickerPlaying(
      state,
      ref.watch(teamPickerRosterProvider(call)),
    ).length;
    final int count = effectiveTeamCount(state, people);
    final TeamPickerController controller = ref.read(
      teamPickerControllerProvider(call).notifier,
    );
    // The number is not part of either button's name, so it is said.
    void change(int count) {
      controller.setTeamCount(count);
      announceTeamPicker(context, ref, l10n.partyTeamPickerTeamCount(count));
    }

    return Row(
      children: <Widget>[
        TeamPickerIconButton(
          icon: PhosphorIconsBold.minus,
          label: l10n.partyTeamPickerTeamCountFewer,
          onPressed: count > kTeamPickerMinTeams
              ? () => change(count - 1)
              : null,
        ),
        Flexible(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              l10n.partyTeamPickerTeamCount(count),
              style: context.textStyles.bodyMedium.copyWith(
                color: context.colors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        TeamPickerIconButton(
          icon: PhosphorIconsBold.plus,
          label: l10n.partyTeamPickerTeamCountMore,
          onPressed: count < maxTeamCount(people)
              ? () => change(count + 1)
              : null,
        ),
      ],
    );
  }
}

/// Who must, or must not, share a team. Closed at first; most draws need no
/// rules.
class TeamPickerRules extends ConsumerStatefulWidget {
  const TeamPickerRules({required this.call, super.key});

  final TeamPickerCall call;

  @override
  ConsumerState<TeamPickerRules> createState() => _TeamPickerRulesState();
}

class _TeamPickerRulesState extends ConsumerState<TeamPickerRules> {
  bool _open = false;
  String? _firstId;
  String? _secondId;
  PairRuleKind _kind = PairRuleKind.together;

  TeamPickerController get _controller =>
      ref.read(teamPickerControllerProvider(widget.call).notifier);

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final int count = ref.watch(
      teamPickerControllerProvider(
        widget.call,
      ).select((TeamPickerState state) => state.rules.length),
    );
    final String title = count == 0
        ? l10n.partyTeamPickerRulesTitle
        : '${l10n.partyTeamPickerRulesTitle}, '
              '${l10n.partyTeamPickerRulesCount(count)}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        FluxerTappable(
          onTap: () => setState(() => _open = !_open),
          semanticLabel: title,
          expanded: _open,
          excludeChildSemantics: true,
          builder: (BuildContext context, Set<WidgetState> states) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: <Widget>[
                PhosphorIcon(
                  _open
                      ? PhosphorIconsBold.caretDown
                      : PhosphorIconsBold.caretRight,
                  size: 16,
                  color: colors.textSecondary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    title,
                    style: context.textStyles.label.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Built only while open: hidden fields would still take the Tab key.
        if (_open) ...<Widget>[
          SizedBox(height: layout.s2),
          ..._content(context, l10n),
        ],
      ],
    );
  }

  List<Widget> _content(BuildContext context, FluxerLocalizations l10n) {
    final layout = context.layout;
    final TeamPickerState state = ref.watch(
      teamPickerControllerProvider(widget.call),
    );
    final List<TeamPickerPerson> playing = teamPickerPlaying(
      state,
      ref.watch(teamPickerRosterProvider(widget.call)),
    );
    final Map<String, TeamPickerPerson> byId = <String, TeamPickerPerson>{
      for (final TeamPickerPerson person in playing) person.id: person,
    };
    final TeamPickerPerson? first = byId[_firstId];
    final TeamPickerPerson? second = _secondId == _firstId
        ? null
        : byId[_secondId];
    final bool full = state.rules.length >= kTeamPickerMaxRules;

    Widget personSelect({
      required String label,
      required TeamPickerPerson? value,
      required TeamPickerPerson? other,
      required ValueChanged<String> onChanged,
    }) => FluxerSelect<String>(
      label: label,
      hint: l10n.partyTeamPickerRulePersonHint,
      stretch: true,
      enableSearch: false,
      scrollableSheet: playing.length > 8,
      value: value?.id,
      items: <FluxerSelectItem<String>>[
        for (final TeamPickerPerson person in playing)
          if (person.id != other?.id)
            FluxerSelectItem<String>(value: person.id, label: person.name),
      ],
      onChanged: onChanged,
    );

    return <Widget>[
      personSelect(
        label: l10n.partyTeamPickerRuleFirst,
        value: first,
        other: second,
        onChanged: (String id) => setState(() => _firstId = id),
      ),
      SizedBox(height: layout.s2),
      FluxerSelect<PairRuleKind>(
        label: l10n.partyTeamPickerRuleKind,
        stretch: true,
        enableSearch: false,
        value: _kind,
        items: <FluxerSelectItem<PairRuleKind>>[
          FluxerSelectItem<PairRuleKind>(
            value: PairRuleKind.together,
            label: l10n.partyTeamPickerRuleTogether,
          ),
          FluxerSelectItem<PairRuleKind>(
            value: PairRuleKind.apart,
            label: l10n.partyTeamPickerRuleApart,
          ),
        ],
        onChanged: (PairRuleKind kind) => setState(() => _kind = kind),
      ),
      SizedBox(height: layout.s2),
      personSelect(
        label: l10n.partyTeamPickerRuleSecond,
        value: second,
        other: first,
        onChanged: (String id) => setState(() => _secondId = id),
      ),
      SizedBox(height: layout.s2),
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: FluxerButton.secondary(
          label: l10n.partyTeamPickerRuleAdd,
          size: FluxerButtonSize.small,
          fitContent: true,
          onPressed: first == null || second == null || full
              ? null
              : () {
                  _controller.addRule(_kind, first, second);
                  setState(() {
                    _firstId = null;
                    _secondId = null;
                  });
                },
        ),
      ),
      if (full) ...<Widget>[
        SizedBox(height: layout.s2),
        TeamPickerNotice(l10n.partyTeamPickerRuleLimit(kTeamPickerMaxRules)),
      ],
      for (final PairRule rule in state.rules)
        _RuleRow(
          key: ValueKey<PairRule>(rule),
          rule: rule,
          names: <String, String>{
            ...state.ruleNames,
            for (final TeamPickerPerson person in playing)
              person.id: person.name,
          },
          playing: byId.keys.toSet(),
          onRemove: () => _controller.removeRule(rule),
        ),
    ];
  }
}

class _RuleRow extends StatelessWidget {
  const _RuleRow({
    required this.rule,
    required this.names,
    required this.playing,
    required this.onRemove,
    super.key,
  });

  final PairRule rule;
  final Map<String, String> names;
  final Set<String> playing;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    String nameOf(String id) => names[id] ?? l10n.partyTeamPickerUnknownPerson;
    final String first = nameOf(rule.firstId);
    final String second = nameOf(rule.secondId);
    final String line = switch (rule.kind) {
      PairRuleKind.together => l10n.partyTeamPickerRuleTogetherLine(
        first,
        second,
      ),
      PairRuleKind.apart => l10n.partyTeamPickerRuleApartLine(first, second),
    };
    final String? missing = !playing.contains(rule.firstId)
        ? first
        : !playing.contains(rule.secondId)
        ? second
        : null;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  line,
                  style: context.textStyles.bodySmall.copyWith(
                    color: context.colors.textPrimary,
                  ),
                ),
                if (missing != null)
                  Text(
                    l10n.partyTeamPickerRuleUnused(missing),
                    style: context.textStyles.smallText.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
          TeamPickerIconButton(
            icon: PhosphorIconsBold.x,
            label: l10n.partyTeamPickerRuleRemove(line),
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}

/// Roles dealt along with the order. Optional.
class TeamPickerRoles extends ConsumerStatefulWidget {
  const TeamPickerRoles({required this.call, super.key});

  final TeamPickerCall call;

  @override
  ConsumerState<TeamPickerRoles> createState() => _TeamPickerRolesState();
}

class _TeamPickerRolesState extends ConsumerState<TeamPickerRoles> {
  late final TextEditingController _text = TextEditingController(
    text: ref.read(teamPickerControllerProvider(widget.call)).rolesText,
  );

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerInput.multiline(
      controller: _text,
      label: l10n.partyTeamPickerRolesField,
      hint: l10n.partyTeamPickerRolesHint,
      minLines: 2,
      maxLines: 6,
      autocorrect: false,
      onChanged: ref
          .read(teamPickerControllerProvider(widget.call).notifier)
          .setRolesText,
    );
  }
}

/// The list one entry is picked from, and the lists used before.
class TeamPickerListInput extends ConsumerStatefulWidget {
  const TeamPickerListInput({required this.call, super.key});

  final TeamPickerCall call;

  @override
  ConsumerState<TeamPickerListInput> createState() =>
      _TeamPickerListInputState();
}

class _TeamPickerListInputState extends ConsumerState<TeamPickerListInput> {
  late final TextEditingController _text = TextEditingController(
    text: ref.read(teamPickerControllerProvider(widget.call)).listText,
  );

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _use(TeamPickerList list) {
    _text.text = list.items.join('\n');
    ref
        .read(teamPickerControllerProvider(widget.call).notifier)
        .setListText(_text.text);
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final List<TeamPickerList> recent = ref.watch(teamPickerListsProvider);
    final TeamPickerLists lists = ref.read(teamPickerListsProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        FluxerInput.multiline(
          controller: _text,
          label: l10n.partyTeamPickerListField,
          hint: l10n.partyTeamPickerListHint,
          maxLines: 8,
          autocorrect: false,
          onChanged: ref
              .read(teamPickerControllerProvider(widget.call).notifier)
              .setListText,
        ),
        if (recent.isNotEmpty) ...<Widget>[
          SizedBox(height: layout.s3),
          TeamPickerHeading(l10n.partyTeamPickerRecentLists),
          SizedBox(height: layout.s2),
          Wrap(
            spacing: layout.s2,
            runSpacing: layout.s2,
            children: <Widget>[
              for (final TeamPickerList list in recent)
                _RecentListChip(
                  list: list,
                  onUse: () => _use(list),
                  onRemove: () => lists.remove(list),
                ),
            ],
          ),
          SizedBox(height: layout.s2),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FluxerButton.secondary(
              label: l10n.partyTeamPickerRecentClear,
              size: FluxerButtonSize.compact,
              fitContent: true,
              onPressed: lists.clear,
            ),
          ),
        ],
      ],
    );
  }
}

class _RecentListChip extends StatelessWidget {
  const _RecentListChip({
    required this.list,
    required this.onUse,
    required this.onRemove,
  });

  final TeamPickerList list;
  final VoidCallback onUse;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.backgroundTertiary,
        borderRadius: context.layout.radiusMd,
        border: Border.all(color: colors.backgroundModifierAccent),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Flexible(
            child: FluxerTappable(
              onTap: onUse,
              semanticLabel: l10n.partyTeamPickerRecentUse(list.name),
              excludeChildSemantics: true,
              builder: (BuildContext context, Set<WidgetState> states) =>
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    child: Text(
                      list.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.bodySmall.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
            ),
          ),
          TeamPickerIconButton(
            icon: PhosphorIconsBold.x,
            label: l10n.partyTeamPickerRecentRemove(list.name),
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}
