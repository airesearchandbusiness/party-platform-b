import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart'
    show KeepAliveLink, NotifierProviderFamily;
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/utils/messages/client_nonce.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/team_picker/team_picker_draw.dart';
import 'package:fluxer_app/party/team_picker/team_picker_labels.dart';
import 'package:fluxer_app/party/team_picker/team_picker_lists.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_poster.dart';
import 'package:fluxer_app/party/team_picker/team_picker_random.dart';
import 'package:fluxer_app/party/team_picker/team_picker_roll_ledger.dart';
import 'package:fluxer_app/party/team_picker/team_picker_roster.dart';
import 'package:fluxer_app/party/team_picker/team_picker_text.dart';

/// How long the same post can be tried again. The server remembers a
/// message's nonce for 5 minutes and answers a repeat with the message it
/// already has; the minute less covers a slow request and clock drift.
const Duration kTeamPickerRetryWindow = Duration(minutes: 4);

/// When a request that is still running is given up: a repeat arriving after
/// the server's 5 minutes would be posted a second time.
const Duration kTeamPickerNonceDeadline = Duration(minutes: 4, seconds: 45);

/// Where the post of the current roll stands.
@immutable
final class TeamPickerPost {
  const TeamPickerPost({
    this.sending = false,
    this.outcome,
    this.nonce,
    this.nonceAt,
    this.unsure = false,
    this.retryExpired = false,
  });

  final bool sending;

  /// How the last attempt ended; null before the first one.
  final TeamPickerPostOutcome? outcome;
  final String? nonce;
  final DateTime? nonceAt;

  /// An attempt may have been posted. Stays set until one certainly was, and
  /// every later attempt repeats the same nonce.
  final bool unsure;

  /// [unsure], and too late to try again safely.
  final bool retryExpired;

  bool get posted => outcome is PostPosted;

  /// The last attempt was turned down by slowmode.
  bool get slowedDown => !sending && outcome is PostSlowmode;

  @override
  bool operator ==(Object other) =>
      other is TeamPickerPost &&
      other.sending == sending &&
      other.outcome == outcome &&
      other.nonce == nonce &&
      other.nonceAt == nonceAt &&
      other.unsure == unsure &&
      other.retryExpired == retryExpired;

  @override
  int get hashCode =>
      Object.hash(sending, outcome, nonce, nonceAt, unsure, retryExpired);
}

/// Why the last press of Roll gave nothing. [attempt] sets two equal
/// failures apart, so the second one is announced too.
@immutable
final class TeamPickerRollError {
  const TeamPickerRollError({required this.attempt, this.impossible});

  final int attempt;

  /// Null when no random number could be made.
  final ImpossibleReason? impossible;

  @override
  bool operator ==(Object other) =>
      other is TeamPickerRollError &&
      other.attempt == attempt &&
      other.impossible == impossible;

  @override
  int get hashCode => Object.hash(attempt, impossible);
}

@immutable
final class TeamPickerState {
  const TeamPickerState({
    this.mode = TeamPickerMode.teams,
    this.ticks = const <String, bool>{},
    this.guests = const <TeamPickerPerson>[],
    this.rules = const <PairRule>[],
    this.ruleNames = const <String, String>{},
    this.teamCount = kTeamPickerMinTeams,
    this.listText = '',
    this.rolesText = '',
    this.roll,
    this.post = const TeamPickerPost(),
    this.error,
  });

  final TeamPickerMode mode;

  /// Ticks the player set by hand, by person id. Everyone else follows the
  /// default: named people start ticked, bots do not.
  final Map<String, bool> ticks;
  final List<TeamPickerPerson> guests;
  final List<PairRule> rules;

  /// Names of the people in [rules], for when they have left the call.
  final Map<String, String> ruleNames;

  /// The team count the player asked for; see [effectiveTeamCount].
  final int teamCount;
  final String listText;
  final String rolesText;

  /// The newest roll, the only one that can be posted.
  final TeamPickerRoll? roll;
  final TeamPickerPost post;
  final TeamPickerRollError? error;

  TeamPickerState _with({
    TeamPickerMode? mode,
    Map<String, bool>? ticks,
    List<TeamPickerPerson>? guests,
    List<PairRule>? rules,
    Map<String, String>? ruleNames,
    int? teamCount,
    String? listText,
    String? rolesText,
    TeamPickerRoll? roll,
    TeamPickerPost? post,
    TeamPickerRollError? error,
  }) => TeamPickerState(
    mode: mode ?? this.mode,
    ticks: ticks ?? this.ticks,
    guests: guests ?? this.guests,
    rules: rules ?? this.rules,
    ruleNames: ruleNames ?? this.ruleNames,
    teamCount: teamCount ?? this.teamCount,
    listText: listText ?? this.listText,
    rolesText: rolesText ?? this.rolesText,
    roll: roll ?? this.roll,
    post: post ?? this.post,
    // Any change but one to the post clears the reason the last roll failed.
    error: error ?? (post != null && roll == null ? this.error : null),
  );
}

/// One row of the people list.
typedef TeamPickerEntry = ({TeamPickerPerson person, bool ticked});

/// Everyone who can be shown and drawn: the call, then the guests, with
/// names told apart.
List<TeamPickerEntry> teamPickerEntries(
  TeamPickerState state,
  TeamPickerRoster roster,
) => <TeamPickerEntry>[
  for (final TeamPickerPerson person in disambiguateNames(<TeamPickerPerson>[
    ...roster.people,
    ...state.guests,
  ]))
    (
      person: person,
      ticked: person.hasName && (state.ticks[person.id] ?? !person.isBot),
    ),
];

List<TeamPickerPerson> teamPickerPlaying(
  TeamPickerState state,
  TeamPickerRoster roster,
) => <TeamPickerPerson>[
  for (final TeamPickerEntry entry in teamPickerEntries(state, roster))
    if (entry.ticked) entry.person,
];

/// The most teams [people] can be split into.
int maxTeamCount(int people) =>
    people.clamp(kTeamPickerMinTeams, kTeamPickerMaxTeams);

/// The team count in use: what the player asked for, less while there are
/// too few people for it.
int effectiveTeamCount(TeamPickerState state, int people) =>
    state.teamCount.clamp(kTeamPickerMinTeams, maxTeamCount(people));

/// Roles may repeat: a team can need two of one.
ParsedListInput parsePickerRoles(String text) => text.trim().isEmpty
    ? (items: const <String>[], rejection: null)
    : parseListInput(text, minItems: 1, keepRepeats: true);

/// Why "Roll" is off.
enum TeamPickerRollBlocker { noPeople, tooFewPeople, tooManyPeople, badList }

TeamPickerRollBlocker? rollBlocker(
  TeamPickerState state,
  TeamPickerRoster roster,
) {
  if (state.mode == TeamPickerMode.fromList) {
    return parseListInput(state.listText).rejection == null
        ? null
        : TeamPickerRollBlocker.badList;
  }
  final int people = teamPickerPlaying(state, roster).length;
  if (people == 0) {
    return TeamPickerRollBlocker.noPeople;
  }
  if (people < kTeamPickerMinPeople && state.mode != TeamPickerMode.onePerson) {
    return TeamPickerRollBlocker.tooFewPeople;
  }
  if (people > kTeamPickerMaxPeople) {
    return TeamPickerRollBlocker.tooManyPeople;
  }
  if (state.mode == TeamPickerMode.order &&
      parsePickerRoles(state.rolesText).rejection != null) {
    return TeamPickerRollBlocker.badList;
  }
  return null;
}

/// Everything the picker dialog of one call does. Guests, rules and the
/// result are forgotten when the dialog closes; a post that is still being
/// sent is finished first.
class TeamPickerController extends Notifier<TeamPickerState> {
  TeamPickerController(this.call);

  final TeamPickerCall call;

  int _openDialogs = 0;
  int _lastGuest = 0;
  int _attempts = 0;
  CancelToken? _request;
  Timer? _retryExpiry;

  @override
  TeamPickerState build() {
    ref
      ..onDispose(() {
        _request?.cancel();
        _retryExpiry?.cancel();
      })
      // Kept warm, so a roll reads the same people the dialog shows.
      ..listen(
        teamPickerRosterProvider(call),
        (TeamPickerRoster? previous, TeamPickerRoster next) {},
      );
    return const TeamPickerState();
  }

  /// The dialog opened. While none is open, a post that did not go through
  /// is reported in a toast.
  void dialogOpened() => _openDialogs++;

  void dialogClosed() => _openDialogs--;

  void setMode(TeamPickerMode mode) => state = state._with(mode: mode);

  void setTicked(TeamPickerPerson person, {required bool ticked}) => state =
      state._with(ticks: <String, bool>{...state.ticks, person.id: ticked});

  /// Ticks everyone with a name except bots.
  void tickAll() => _tickEach((TeamPickerPerson person) => !person.isBot);

  void tickNone() => _tickEach((TeamPickerPerson person) => false);

  void _tickEach(bool Function(TeamPickerPerson person) ticked) {
    final TeamPickerRoster roster = ref.read(teamPickerRosterProvider(call));
    state = state._with(
      ticks: <String, bool>{
        ...state.ticks,
        for (final TeamPickerPerson person in <TeamPickerPerson>[
          ...roster.people,
          ...state.guests,
        ])
          if (person.hasName) person.id: ticked(person),
      },
    );
  }

  /// Adds a guest and returns true, or returns false for an empty name or
  /// when there are already [kTeamPickerMaxGuests].
  bool addGuest(String rawName) {
    final String name = cleanPickerText(
      rawName,
      maxCharacters: kTeamPickerMaxNameCharacters,
    );
    if (name.isEmpty || state.guests.length >= kTeamPickerMaxGuests) {
      return false;
    }
    state = state._with(
      guests: <TeamPickerPerson>[
        ...state.guests,
        TeamPickerPerson.guest(number: ++_lastGuest, name: name),
      ],
    );
    return true;
  }

  void removeGuest(TeamPickerPerson guest) => state = state._with(
    guests: <TeamPickerPerson>[
      for (final TeamPickerPerson other in state.guests)
        if (other.id != guest.id) other,
    ],
    ticks: Map<String, bool>.of(state.ticks)..remove(guest.id),
    rules: <PairRule>[
      for (final PairRule rule in state.rules)
        if (!rule.names(guest.id)) rule,
    ],
  );

  void setTeamCount(int count) => state = state._with(
    teamCount: count.clamp(kTeamPickerMinTeams, kTeamPickerMaxTeams),
  );

  /// Adds a rule, replacing one for the same two people. Returns false for
  /// one person twice or when there are already [kTeamPickerMaxRules].
  bool addRule(
    PairRuleKind kind,
    TeamPickerPerson first,
    TeamPickerPerson second,
  ) {
    if (first.id == second.id) {
      return false;
    }
    final PairRule rule = PairRule(
      kind: kind,
      firstId: first.id,
      secondId: second.id,
    );
    final List<PairRule> rules = <PairRule>[
      for (final PairRule other in state.rules)
        if (!other.samePairAs(rule)) other,
    ];
    if (rules.length >= kTeamPickerMaxRules) {
      return false;
    }
    state = state._with(
      rules: <PairRule>[...rules, rule],
      ruleNames: <String, String>{
        ...state.ruleNames,
        first.id: first.name,
        second.id: second.name,
      },
    );
    return true;
  }

  void removeRule(PairRule rule) => state = state._with(
    rules: <PairRule>[
      for (final PairRule other in state.rules)
        if (other != rule) other,
    ],
  );

  void setListText(String text) => state = state._with(listText: text);

  void setRolesText(String text) => state = state._with(rolesText: text);

  /// Looks the names up again after that failed.
  void retryNames() {
    final TeamPickerNamesKey? key = ref
        .read(teamPickerRosterProvider(call))
        .namesKey;
    if (key != null) {
      ref.invalidate(teamPickerNamesProvider(key));
    }
  }

  /// Draws, and counts the roll when it worked. After a failure the previous
  /// roll stays: it is still the newest, and its number is still true.
  void roll() {
    final TeamPickerRoster roster = ref.read(teamPickerRosterProvider(call));
    if (state.post.sending || rollBlocker(state, roster) != null) {
      return;
    }
    final TeamPickerMode mode = state.mode;
    final TeamPickerRandom random = ref.read(teamPickerRandomProvider);
    final List<TeamPickerPerson> people = teamPickerPlaying(state, roster);
    final List<String> items = parseListInput(state.listText).items;
    final TeamPickerResult result;
    try {
      switch (mode) {
        case TeamPickerMode.teams:
          final TeamDraw draw = drawTeams(
            people: people,
            teamCount: effectiveTeamCount(state, people.length),
            rules: state.rules,
            random: random,
          );
          switch (draw) {
            case TeamDrawOk(:final List<List<TeamPickerPerson>> teams):
              result = TeamsResult(teams);
            case TeamDrawImpossible(:final ImpossibleReason reason):
              state = state._with(
                error: TeamPickerRollError(
                  attempt: ++_attempts,
                  impossible: reason,
                ),
              );
              return;
          }
        case TeamPickerMode.order:
          result = drawOrder(
            people: people,
            roles: parsePickerRoles(state.rolesText).items,
            random: random,
          );
        case TeamPickerMode.onePerson:
          result = drawPerson(people: people, random: random);
        case TeamPickerMode.fromList:
          result = drawFromList(items: items, random: random);
      }
      // ignore: avoid_catching_errors -- Random.secure reports a missing source this way
    } on UnsupportedError catch (error, stackTrace) {
      talker.error('[TeamPicker] No secure random source', error, stackTrace);
      state = state._with(error: TeamPickerRollError(attempt: ++_attempts));
      return;
    }
    final DateTime now = ref.read(teamPickerClockProvider)();
    final int number = ref
        .read(teamPickerRollLedgerProvider.notifier)
        .record(_series(mode), now);
    _retryExpiry?.cancel();
    state = state._with(
      roll: TeamPickerRoll(
        result: result,
        mode: mode,
        rollNumber: number,
        at: now,
      ),
      post: const TeamPickerPost(),
    );
    if (mode == TeamPickerMode.fromList) {
      ref.read(teamPickerListsProvider.notifier).use(items, now);
    }
  }

  RollSeriesKey _series(TeamPickerMode mode) =>
      (channelId: call.channelId, mode: mode);

  /// Posts [text], the message of the current roll. Does nothing while a
  /// post is running, when this roll is already in the chat, or when it is
  /// too late to try an unsure post again.
  Future<void> post(String text) async {
    final TeamPickerRoll? roll = state.roll;
    final TeamPickerPost before = state.post;
    if (roll == null ||
        before.sending ||
        before.posted ||
        ref.read(teamPickerAccountProvider) != call.accountUserId) {
      return;
    }
    final DateTime now = ref.read(teamPickerClockProvider)();
    if (before.unsure && !_canRepeat(before, now)) {
      _expireRetry();
      return;
    }
    final String nonce = before.unsure
        ? before.nonce!
        : clientNonceGenerator.next();
    final DateTime nonceAt = before.unsure ? before.nonceAt! : now;
    final CancelToken request = _request = CancelToken();
    // Until the answer is in, also when the dialog closes: the roll series
    // must end and slowmode must be noted.
    final KeepAliveLink link = ref.keepAlive();
    final Timer deadline = Timer(
      kTeamPickerNonceDeadline - now.difference(nonceAt),
      request.cancel,
    );
    bool accountChanged = false;
    // Through the container: a listener of this notifier is paused while the
    // dialog is closed.
    final ProviderSubscription<String?> account = ref.container.listen<String?>(
      teamPickerAccountProvider,
      (String? previous, String? next) {
        if (next != call.accountUserId) {
          accountChanged = true;
          request.cancel();
        }
      },
    );
    _retryExpiry?.cancel();
    state = state._with(
      post: TeamPickerPost(
        sending: true,
        nonce: nonce,
        nonceAt: nonceAt,
        unsure: before.unsure,
      ),
    );
    TeamPickerPostOutcome outcome;
    try {
      outcome = await ref
          .read(teamPickerPosterProvider)
          .post(
            channelId: call.channelId,
            text: text,
            nonce: nonce,
            cancelToken: request,
          );
    } on Object catch (error, stackTrace) {
      talker.error(
        '[TeamPicker] Post failed (${error.runtimeType})',
        null,
        stackTrace,
      );
      outcome = const PostMaybePosted();
    } finally {
      deadline.cancel();
      account.close();
    }
    if (!ref.mounted) {
      return;
    }
    _request = null;
    if (accountChanged ||
        ref.read(teamPickerAccountProvider) != call.accountUserId) {
      // The dialog of the old account closes; the new one is told nothing.
      state = state._with(post: const TeamPickerPost());
      link.close();
      return;
    }
    final bool posted = outcome is PostPosted;
    final bool unsure =
        !posted &&
        (before.unsure ||
            outcome is PostMaybePosted ||
            outcome is PostCancelled);
    if (posted) {
      ref
          .read(teamPickerRollLedgerProvider.notifier)
          .posted(_series(roll.mode));
    }
    final TeamPickerPost after = TeamPickerPost(
      outcome: outcome,
      nonce: nonce,
      nonceAt: nonceAt,
      unsure: unsure,
    );
    state = state._with(post: after);
    if (unsure) {
      final DateTime end = ref.read(teamPickerClockProvider)();
      if (_canRepeat(after, end)) {
        _retryExpiry = Timer(
          kTeamPickerRetryWindow - end.difference(nonceAt),
          _expireRetry,
        );
      } else {
        _expireRetry();
      }
    }
    if (_openDialogs <= 0 && !posted) {
      ref
          .read(toastProvider.notifier)
          .show(
            FluxerToast(
              message: teamPickerClosedPostText(
                ref.read(appLocalizationsProvider),
                state.post,
              ),
              variant: FluxerToastVariant.warning,
            ),
          );
    }
    link.close();
  }

  /// A clock that moved back proves nothing about the time passed, so it
  /// counts as too late.
  bool _canRepeat(TeamPickerPost post, DateTime now) {
    final Duration age = now.difference(post.nonceAt!);
    return !age.isNegative && age < kTeamPickerRetryWindow;
  }

  void _expireRetry() {
    final TeamPickerPost post = state.post;
    if (post.unsure && !post.sending && !post.retryExpired) {
      state = state._with(
        post: TeamPickerPost(
          outcome: post.outcome,
          nonce: post.nonce,
          nonceAt: post.nonceAt,
          unsure: true,
          retryExpired: true,
        ),
      );
    }
  }
}

final NotifierProviderFamily<
  TeamPickerController,
  TeamPickerState,
  TeamPickerCall
>
teamPickerControllerProvider = NotifierProvider.autoDispose
    .family<TeamPickerController, TeamPickerState, TeamPickerCall>(
      TeamPickerController.new,
      name: 'teamPickerController',
    );
