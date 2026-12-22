import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal_slot.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/team_picker/team_picker_announcer.dart';
import 'package:fluxer_app/party/team_picker/team_picker_controller.dart';
import 'package:fluxer_app/party/team_picker/team_picker_labels.dart';
import 'package:fluxer_app/party/team_picker/team_picker_message.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_options.dart';
import 'package:fluxer_app/party/team_picker/team_picker_people.dart';
import 'package:fluxer_app/party/team_picker/team_picker_post_actions.dart';
import 'package:fluxer_app/party/team_picker/team_picker_result_view.dart';
import 'package:fluxer_app/party/team_picker/team_picker_roster.dart';
import 'package:fluxer_app/party/team_picker/team_picker_widgets.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

final FluxerModalSlot _slot = FluxerModalSlot();

/// Opens "Teams and random picks" for [call]. While it is open, a second
/// call does nothing.
Future<void> showPartyTeamPicker(
  BuildContext context, {
  required TeamPickerCall call,
}) => _slot.show(
  () => FluxerModal.show<void>(
    context,
    title: FluxerLocalizations.of(context).partyTeamPickerTitle,
    size: FluxerModalSize.medium,
    builder: (BuildContext context, VoidCallback close) => FluxerModalSlotScope(
      slot: _slot,
      child: TeamPickerBody(call: call),
    ),
  ),
);

/// The dialog's content, from top to bottom in the order it is used.
class TeamPickerBody extends ConsumerStatefulWidget {
  const TeamPickerBody({required this.call, super.key});

  final TeamPickerCall call;

  @override
  ConsumerState<TeamPickerBody> createState() => _TeamPickerBodyState();
}

class _TeamPickerBodyState extends ConsumerState<TeamPickerBody> {
  late final TeamPickerController _controller;

  /// "Roll" with everything below it.
  final GlobalKey _outcomeKey = GlobalKey();
  final GlobalKey _postKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _controller = ref.read(teamPickerControllerProvider(widget.call).notifier)
      ..dialogOpened();
  }

  @override
  void dispose() {
    _controller.dialogClosed();
    super.dispose();
  }

  /// Another account, or none: this dialog is about the old one's call.
  /// Removes its own route only, whatever lies above it.
  void _closeForAccountChange() {
    WidgetsBinding.instance
      ..addPostFrameCallback((Duration _) {
        if (!mounted) {
          return;
        }
        final ModalRoute<Object?>? route = ModalRoute.of(context);
        if (route != null && route.isActive) {
          Navigator.of(context).removeRoute(route);
        }
      })
      ..scheduleFrame();
  }

  /// Scrolls the part under [key] into view once it is laid out: a result
  /// below the edge of the dialog looks like a button that did nothing.
  /// Moves no more than needed, so a repeat stays where it is. A part that
  /// does not fit is shown from its top.
  void _reveal(GlobalKey key) {
    WidgetsBinding.instance.addPostFrameCallback((Duration _) {
      final BuildContext? part = key.currentContext;
      if (part == null || !part.mounted) {
        return;
      }
      // Without a duration both jump at once.
      Scrollable.ensureVisible(
        part,
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      );
      Scrollable.ensureVisible(
        part,
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart,
      );
    });
  }

  void _listen(FluxerLocalizations l10n) {
    final teamPicker = teamPickerControllerProvider(widget.call);
    ref
      ..listen<String?>(teamPickerAccountProvider, (
        String? previous,
        String? next,
      ) {
        if (next != widget.call.accountUserId) {
          _closeForAccountChange();
        }
      })
      ..listen<TeamPickerRoll?>(
        teamPicker.select((TeamPickerState s) => s.roll),
        (TeamPickerRoll? previous, TeamPickerRoll? next) {
          if (next != null) {
            announceTeamPicker(
              context,
              ref,
              describeTeamPickerRoll(l10n, next),
            );
            _reveal(_outcomeKey);
          }
        },
      )
      ..listen<TeamPickerRollError?>(
        teamPicker.select((TeamPickerState s) => s.error),
        (TeamPickerRollError? previous, TeamPickerRollError? next) {
          if (next != null) {
            announceTeamPicker(context, ref, _errorText(l10n, next));
            _reveal(_outcomeKey);
          }
        },
      )
      ..listen(teamPicker.select((TeamPickerState s) => s.post), (
        TeamPickerPost? previous,
        TeamPickerPost next,
      ) {
        final String? text = teamPickerPostText(l10n, next);
        if ((previous?.sending ?? false) && !next.sending && text != null) {
          announceTeamPicker(context, ref, text);
        }
        if (text != null) {
          _reveal(_postKey);
        }
      });
  }

  String _errorText(FluxerLocalizations l10n, TeamPickerRollError error) {
    final TeamPickerState state = ref.read(
      teamPickerControllerProvider(widget.call),
    );
    return teamPickerRollErrorText(
      l10n,
      error,
      teamCount: effectiveTeamCount(
        state,
        teamPickerPlaying(
          state,
          ref.read(teamPickerRosterProvider(widget.call)),
        ).length,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    _listen(l10n);
    final layout = context.layout;
    final TeamPickerCall call = widget.call;
    final TeamPickerState state = ref.watch(teamPickerControllerProvider(call));
    final TeamPickerRollBlocker? blocker = rollBlocker(
      state,
      ref.watch(teamPickerRosterProvider(call)),
    );
    final TeamPickerRoll? roll = state.roll;
    final TeamPickerRollError? error = state.error;
    final SizedBox gap = SizedBox(height: layout.s4);
    return FocusTraversalGroup(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          FluxerSelect<TeamPickerMode>(
            label: l10n.partyTeamPickerModeLabel,
            stretch: true,
            enableSearch: false,
            value: state.mode,
            items: <FluxerSelectItem<TeamPickerMode>>[
              for (final TeamPickerMode mode in TeamPickerMode.values)
                FluxerSelectItem<TeamPickerMode>(
                  value: mode,
                  label: teamPickerModeText(l10n, mode),
                ),
            ],
            onChanged: _controller.setMode,
          ),
          gap,
          if (state.mode != TeamPickerMode.fromList) ...<Widget>[
            TeamPickerPeople(call: call),
            gap,
          ],
          ...switch (state.mode) {
            TeamPickerMode.teams => <Widget>[
              TeamPickerTeamCount(call: call),
              SizedBox(height: layout.s2),
              TeamPickerRules(call: call),
              gap,
            ],
            TeamPickerMode.order => <Widget>[TeamPickerRoles(call: call), gap],
            TeamPickerMode.onePerson => const <Widget>[],
            TeamPickerMode.fromList => <Widget>[
              TeamPickerListInput(call: call),
              gap,
            ],
          },
          Column(
            key: _outcomeKey,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Wrap(
                children: <Widget>[
                  // Keeps its place and key, so focus stays on it after a roll.
                  FluxerButton.primary(
                    key: const ValueKey<String>('party-team-picker-roll'),
                    label: roll == null
                        ? l10n.partyTeamPickerRoll
                        : l10n.partyTeamPickerRollAgain,
                    icon: PhosphorIconsBold.shuffle,
                    fitContent: true,
                    onPressed: blocker != null || state.post.sending
                        ? null
                        : _controller.roll,
                  ),
                ],
              ),
              if (blocker != null) ...<Widget>[
                SizedBox(height: layout.s2),
                TeamPickerNotice(
                  teamPickerRollBlockerText(l10n, blocker, state),
                ),
              ],
              if (error != null) ...<Widget>[
                SizedBox(height: layout.s2),
                TeamPickerNotice(
                  _errorText(l10n, error),
                  tone: TeamPickerNoticeTone.problem,
                ),
              ],
              if (roll != null) ...<Widget>[
                gap,
                TeamPickerResultView(
                  roll: roll,
                  private: !state.post.posted && !state.post.unsure,
                ),
                SizedBox(height: layout.s3),
                TeamPickerPostActions(key: _postKey, call: call, roll: roll),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
