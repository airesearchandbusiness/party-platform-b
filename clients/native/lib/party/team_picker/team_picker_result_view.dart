import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/team_picker/team_picker_labels.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_widgets.dart';

/// Below this width, measured in the player's text size, team cards stack.
const double _kTwoColumnWidth = 420;

/// The newest roll, under a heading of its own: the choice at the top of the
/// dialog may have changed since.
class TeamPickerResultView extends StatelessWidget {
  const TeamPickerResultView({
    required this.roll,
    required this.private,
    super.key,
  });

  final TeamPickerRoll roll;

  /// Not in the chat, as far as is known.
  final bool private;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Wrap(
          spacing: layout.s2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            TeamPickerHeading(teamPickerModeText(l10n, roll.mode)),
            Text(
              l10n.partyTeamPickerRollNumber(roll.rollNumber),
              style: context.textStyles.bodySmall.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ],
        ),
        if (private) ...<Widget>[
          SizedBox(height: layout.s1),
          TeamPickerNotice(l10n.partyTeamPickerPrivate),
        ],
        SizedBox(height: layout.s2),
        switch (roll.result) {
          final TeamsResult result => _Teams(teams: result.teams),
          final OrderResult result => _Order(result: result),
          PersonResult(:final TeamPickerPerson person, :final int outOf) =>
            _Single(
              text: person.name,
              detail: l10n.partyTeamPickerOutOfPeople(outOf),
            ),
          ListResult(:final String item, :final int outOf) => _Single(
            text: item,
            detail: l10n.partyTeamPickerOutOfItems(outOf),
          ),
        },
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.colors.backgroundTertiary,
      borderRadius: context.layout.radiusMd,
      border: Border.all(color: context.colors.backgroundModifierAccent),
    ),
    child: Padding(padding: const EdgeInsets.all(12), child: child),
  );
}

class _Name extends StatelessWidget {
  const _Name(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    maxLines: 2,
    overflow: TextOverflow.ellipsis,
    style: context.textStyles.bodyMedium.copyWith(
      color: context.colors.textPrimary,
    ),
  );
}

class _Teams extends StatelessWidget {
  const _Teams({required this.teams});

  final List<List<TeamPickerPerson>> teams;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (BuildContext context, BoxConstraints constraints) {
      const double gap = 8;
      final double width = constraints.maxWidth;
      final bool twoColumns =
          width >= MediaQuery.textScalerOf(context).scale(_kTwoColumnWidth);
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: <Widget>[
          for (int i = 0; i < teams.length; i++)
            SizedBox(
              width: twoColumns ? (width - gap) / 2 : width,
              child: _TeamCard(number: i + 1, people: teams[i]),
            ),
        ],
      );
    },
  );
}

class _TeamCard extends StatelessWidget {
  const _TeamCard({required this.number, required this.people});

  final int number;
  final List<TeamPickerPerson> people;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.partyTeamPickerTeamSemantics(number, people.length),
      child: _Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            // The card's own label already says it.
            ExcludeSemantics(
              child: Text(
                l10n.partyTeamPickerTeamHeading(number),
                style: context.textStyles.label.copyWith(
                  color: context.colors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            for (final TeamPickerPerson person in people) ...<Widget>[
              const SizedBox(height: 4),
              _Name(person.name),
            ],
          ],
        ),
      ),
    );
  }
}

class _Order extends StatelessWidget {
  const _Order({required this.result});

  final OrderResult result;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          for (final (int i, TeamPickerOrderEntry entry)
              in result.entries.indexed)
            MergeSemantics(
              child: Padding(
                padding: EdgeInsets.only(top: i == 0 ? 0 : 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 28),
                      child: Text(
                        '${i + 1}',
                        style: context.textStyles.bodyMedium.copyWith(
                          color: context.colors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          _Name(entry.person.name),
                          if (entry.role case final String role)
                            Text(
                              role,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: context.textStyles.bodySmall.copyWith(
                                color: context.colors.textSecondary,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (result.unusedRoles > 0) ...<Widget>[
            const SizedBox(height: 8),
            TeamPickerNotice(
              l10n.partyTeamPickerUnusedRoles(result.unusedRoles),
            ),
          ],
        ],
      ),
    );
  }
}

class _Single extends StatelessWidget {
  const _Single({required this.text, required this.detail});

  final String text;
  final String detail;

  @override
  Widget build(BuildContext context) => _Card(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          text,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: context.textStyles.username.copyWith(
            color: context.colors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          detail,
          style: context.textStyles.bodySmall.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      ],
    ),
  );
}
