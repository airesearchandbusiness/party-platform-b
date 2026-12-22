import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/team_picker/team_picker_controller.dart';
import 'package:fluxer_app/party/team_picker/team_picker_draw.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_poster.dart';
import 'package:fluxer_app/party/team_picker/team_picker_text.dart';

String teamPickerModeText(FluxerLocalizations l10n, TeamPickerMode mode) =>
    switch (mode) {
      TeamPickerMode.teams => l10n.partyTeamPickerModeTeams,
      TeamPickerMode.order => l10n.partyTeamPickerModeOrder,
      TeamPickerMode.onePerson => l10n.partyTeamPickerModeOnePerson,
      TeamPickerMode.fromList => l10n.partyTeamPickerModeFromList,
    };

/// What is wrong with a typed list, or null while it is fine or empty: an
/// empty field is not a mistake yet.
String? teamPickerInputError(
  FluxerLocalizations l10n,
  String text,
  ListInputRejection? rejection, {
  int minItems = kTeamPickerMinListItems,
}) => text.trim().isEmpty
    ? null
    : switch (rejection) {
        null => null,
        ListInputRejection.tooFew => l10n.partyTeamPickerInputTooFew(minItems),
        ListInputRejection.tooMany => l10n.partyTeamPickerInputTooMany(
          kTeamPickerMaxListItems,
        ),
        ListInputRejection.tooLong => l10n.partyTeamPickerInputTooLong(
          kTeamPickerMaxListText,
        ),
      };

/// Why "Roll" is off.
String teamPickerRollBlockerText(
  FluxerLocalizations l10n,
  TeamPickerRollBlocker blocker,
  TeamPickerState state,
) => switch (blocker) {
  TeamPickerRollBlocker.noPeople => l10n.partyTeamPickerBlockedNoPeople,
  TeamPickerRollBlocker.tooFewPeople => l10n.partyTeamPickerBlockedTooFewPeople,
  TeamPickerRollBlocker.tooManyPeople =>
    l10n.partyTeamPickerBlockedTooManyPeople(kTeamPickerMaxPeople),
  TeamPickerRollBlocker.badList =>
    state.mode == TeamPickerMode.order
        ? teamPickerInputError(
                l10n,
                state.rolesText,
                parsePickerRoles(state.rolesText).rejection,
                minItems: 1,
              ) ??
              l10n.partyTeamPickerInputTooFew(1)
        : teamPickerInputError(
                l10n,
                state.listText,
                parseListInput(state.listText).rejection,
              ) ??
              l10n.partyTeamPickerInputTooFew(kTeamPickerMinListItems),
};

String teamPickerRollErrorText(
  FluxerLocalizations l10n,
  TeamPickerRollError error, {
  required int teamCount,
}) => switch (error.impossible) {
  null => l10n.partyTeamPickerRandomFailed,
  ImpossibleReason.contradiction => l10n.partyTeamPickerImpossibleContradiction,
  ImpossibleReason.togetherTooLarge =>
    l10n.partyTeamPickerImpossibleTogetherTooLarge,
  ImpossibleReason.noArrangement => l10n.partyTeamPickerImpossibleNoArrangement(
    teamCount,
  ),
};

/// How a post ended, said once when it ends; also "Posting" while it runs.
/// Null before the first attempt.
String? teamPickerPostText(FluxerLocalizations l10n, TeamPickerPost post) {
  if (post.sending) {
    return l10n.partyTeamPickerPosting;
  }
  if (post.retryExpired) {
    return l10n.partyTeamPickerPostUnsureExpired;
  }
  if (post.unsure) {
    return l10n.partyTeamPickerPostUnsure;
  }
  return switch (post.outcome) {
    null => null,
    PostPosted() => l10n.partyTeamPickerPosted,
    PostSlowmode(:final Duration? wait) =>
      wait == null || wait <= Duration.zero
          ? l10n.partyTeamPickerPostSlowmode
          : l10n.partyTeamPickerPostSlowmodeWait(
              (wait.inMilliseconds / 1000).ceil(),
            ),
    PostNotAllowed() => l10n.partyTeamPickerPostNotAllowed,
    PostOffline() => l10n.partyTeamPickerPostUnreachable,
    PostFailed() => l10n.partyTeamPickerPostFailed,
    PostMaybePosted() || PostCancelled() => l10n.partyTeamPickerPostUnsure,
  };
}

/// Where the post stands, for as long as it is on screen. The seconds of a
/// slowmode answer would be false a moment later: while it lasts, the reason
/// Post is off says so, and after that only that nothing was posted.
String? teamPickerPostStatusText(
  FluxerLocalizations l10n,
  TeamPickerPost post,
) => post.slowedDown && !post.unsure
    ? l10n.partyTeamPickerPostSlowmodeOver
    : teamPickerPostText(l10n, post);

/// Why "Post to chat" is off; null when the post itself already says so.
String? teamPickerPostBlockerText(
  FluxerLocalizations l10n,
  TeamPickerPostBlocker blocker,
) => switch (blocker) {
  TeamPickerPostBlocker.alreadyPosted => null,
  TeamPickerPostBlocker.leftCall => l10n.partyTeamPickerPostLeftCall,
  TeamPickerPostBlocker.notAllowed => l10n.partyTeamPickerPostNotAllowed,
  TeamPickerPostBlocker.tooLong => l10n.partyTeamPickerPostTooLong,
  TeamPickerPostBlocker.offline => l10n.partyTeamPickerPostNoConnection,
  TeamPickerPostBlocker.checkingPermission => l10n.partyTeamPickerPostChecking,
  TeamPickerPostBlocker.slowmode => l10n.partyTeamPickerPostSlowmode,
};

/// The toast after a post that did not go through with the dialog closed.
String teamPickerClosedPostText(
  FluxerLocalizations l10n,
  TeamPickerPost post,
) => post.unsure
    ? l10n.partyTeamPickerClosedUnsure
    : l10n.partyTeamPickerClosedNotPosted;
