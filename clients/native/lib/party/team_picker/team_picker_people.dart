import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/team_picker/team_picker_controller.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_roster.dart';
import 'package:fluxer_app/party/team_picker/team_picker_widgets.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

/// Who is playing: everyone in the call to tick, and guests added by name.
class TeamPickerPeople extends ConsumerStatefulWidget {
  const TeamPickerPeople({required this.call, super.key});

  final TeamPickerCall call;

  @override
  ConsumerState<TeamPickerPeople> createState() => _TeamPickerPeopleState();
}

class _TeamPickerPeopleState extends ConsumerState<TeamPickerPeople> {
  final TextEditingController _guest = TextEditingController();
  final FocusNode _guestFocus = FocusNode(debugLabel: 'teamPickerGuest');

  TeamPickerController get _controller =>
      ref.read(teamPickerControllerProvider(widget.call).notifier);

  @override
  void dispose() {
    _guest.dispose();
    _guestFocus.dispose();
    super.dispose();
  }

  void _addGuest() {
    if (_controller.addGuest(_guest.text)) {
      _guest.clear();
    }
    // Enter would leave the field; the next name usually follows.
    _guestFocus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final TeamPickerRoster roster = ref.watch(
      teamPickerRosterProvider(widget.call),
    );
    final TeamPickerState state = ref.watch(
      teamPickerControllerProvider(widget.call),
    );
    final List<TeamPickerEntry> entries = teamPickerEntries(state, roster);
    final int playing = entries.where((TeamPickerEntry e) => e.ticked).length;
    final bool guestsFull = state.guests.length >= kTeamPickerMaxGuests;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        TeamPickerHeading(l10n.partyTeamPickerPeopleHeading(playing)),
        SizedBox(height: layout.s2),
        Wrap(
          spacing: layout.s2,
          runSpacing: layout.s2,
          children: <Widget>[
            FluxerButton.secondary(
              label: l10n.partyTeamPickerSelectAll,
              size: FluxerButtonSize.compact,
              fitContent: true,
              onPressed: _controller.tickAll,
            ),
            FluxerButton.secondary(
              label: l10n.partyTeamPickerSelectNone,
              size: FluxerButtonSize.compact,
              fitContent: true,
              onPressed: _controller.tickNone,
            ),
          ],
        ),
        SizedBox(height: layout.s2),
        TeamPickerColumns(
          runSpacing: 0,
          children: <Widget>[
            for (final TeamPickerEntry entry in entries)
              _PersonRow(
                key: ValueKey<String>(entry.person.id),
                person: entry.person,
                ticked: entry.ticked,
                onTicked: ({required bool ticked}) =>
                    _controller.setTicked(entry.person, ticked: ticked),
                onRemove: entry.person.isGuest
                    ? () => _controller.removeGuest(entry.person)
                    : null,
              ),
          ],
        ),
        if (roster.names == TeamPickerNamesStatus.loading) ...<Widget>[
          SizedBox(height: layout.s2),
          TeamPickerNotice(l10n.partyTeamPickerNamesLoading),
        ],
        if (roster.names == TeamPickerNamesStatus.failed) ...<Widget>[
          SizedBox(height: layout.s2),
          TeamPickerNotice(
            l10n.partyTeamPickerNamesFailed,
            tone: TeamPickerNoticeTone.problem,
          ),
          SizedBox(height: layout.s2),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FluxerButton.secondary(
              label: l10n.partyTeamPickerRetry,
              size: FluxerButtonSize.compact,
              fitContent: true,
              onPressed: _controller.retryNames,
            ),
          ),
        ],
        if (roster.people.length == 1 && state.guests.isEmpty) ...<Widget>[
          SizedBox(height: layout.s2),
          TeamPickerNotice(l10n.partyTeamPickerOnlyYou),
        ],
        SizedBox(height: layout.s3),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            Expanded(
              child: FluxerInput(
                controller: _guest,
                focusNode: _guestFocus,
                label: l10n.partyTeamPickerGuestField,
                hint: l10n.partyTeamPickerGuestHint,
                enabled: !guestsFull,
                autocorrect: false,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.done,
                onSubmitted: (String text) => _addGuest(),
              ),
            ),
            SizedBox(width: layout.s2),
            FluxerButton.secondary(
              label: l10n.partyTeamPickerGuestAdd,
              fitContent: true,
              onPressed: guestsFull ? null : _addGuest,
            ),
          ],
        ),
        if (guestsFull) ...<Widget>[
          SizedBox(height: layout.s2),
          TeamPickerNotice(
            l10n.partyTeamPickerGuestLimit(kTeamPickerMaxGuests),
          ),
        ],
      ],
    );
  }
}

/// Space above and below the 24 pixel tick box. It belongs to the row and
/// takes the press too: a row is 36 high for a mouse and 48 for a finger.
const double _kRowPaddingPointer = 6;
const double _kRowPaddingTouch = 12;

class _PersonRow extends StatelessWidget {
  const _PersonRow({
    required this.person,
    required this.ticked,
    required this.onTicked,
    required this.onRemove,
    super.key,
  });

  final TeamPickerPerson person;
  final bool ticked;
  final void Function({required bool ticked}) onTicked;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final textStyles = context.textStyles;
    final String name = person.hasName
        ? person.name
        : l10n.partyTeamPickerUnknownPerson;
    final String? kind = person.isGuest
        ? l10n.partyTeamPickerGuestLabel
        : person.isBot
        ? l10n.partyTeamPickerBotLabel
        : null;
    final VoidCallback? onRemove = this.onRemove;
    return Row(
      children: <Widget>[
        Expanded(
          child: FluxerTappable(
            onTap: () => onTicked(ticked: !ticked),
            enabled: person.hasName,
            checked: ticked,
            semanticLabel: kind == null ? name : '$name, $kind',
            excludeChildSemantics: true,
            builder: (BuildContext context, Set<WidgetState> states) => Padding(
              padding: EdgeInsets.symmetric(
                vertical: usesDesktopPointerUi(context)
                    ? _kRowPaddingPointer
                    : _kRowPaddingTouch,
              ),
              // Only drawn: the whole row is the control.
              child: ExcludeFocus(
                child: IgnorePointer(
                  child: FluxerCheckbox(
                    value: ticked,
                    onChanged: (bool? value) {},
                    child: Row(
                      children: <Widget>[
                        FluxerAvatar(
                          imageUrl: person.avatarUrl,
                          fallbackText: name,
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: textStyles.bodySmall.copyWith(
                              color: person.hasName
                                  ? colors.textPrimary
                                  : colors.textSecondary,
                            ),
                          ),
                        ),
                        if (kind != null) ...<Widget>[
                          const SizedBox(width: 8),
                          Text(
                            kind,
                            style: textStyles.smallText.copyWith(
                              color: colors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (onRemove != null)
          TeamPickerIconButton(
            icon: PhosphorIconsBold.x,
            label: l10n.partyTeamPickerGuestRemove(name),
            onPressed: onRemove,
          ),
      ],
    );
  }
}
