import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/team_picker/team_picker_controller.dart';
import 'package:fluxer_app/party/team_picker/team_picker_draw.dart';
import 'package:fluxer_app/party/team_picker/team_picker_lists.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_poster.dart';
import 'package:fluxer_app/party/team_picker/team_picker_random.dart';
import 'package:fluxer_app/party/team_picker/team_picker_roll_ledger.dart';
import 'package:fluxer_app/party/team_picker/team_picker_roster.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_account_user_id.dart';
import '../../helpers/test_l10n.dart';
import 'support/team_picker_test_support.dart';

void main() {
  late FluxerDatabase database;
  late FakePoster poster;
  late ProviderContainer container;
  late ProviderSubscription<TeamPickerState> dialog;
  late DateTime now;
  late TeamPickerRandom random;

  setUp(() => database = openTestDatabase());

  /// Sets up a call with five people inside [async] and opens the picker.
  void start(FakeAsync async) {
    now = DateTime(2026, 1, 1, 20);
    random = countingRandom();
    poster = FakePoster();
    final FakeNames names = FakeNames();
    for (int i = 0; i < 5; i++) {
      names.put('p$i', 'Player $i');
    }
    container = ProviderContainer(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(database),
        appLocalizationsProvider.overrideWithValue(testL10n),
        teamPickerPosterProvider.overrideWithValue(poster),
        teamPickerNamesProvider.overrideWith(
          (Ref ref, TeamPickerNamesKey key) => names.watch(key),
        ),
        teamPickerRandomProvider.overrideWithValue((int max) => random(max)),
        teamPickerClockProvider.overrideWithValue(() => now),
      ],
    );
    addTearDown(container.dispose);
    container
      ..switchAccount(kTestAccountUserId)
      ..joinCall(<String>[for (int i = 0; i < 5; i++) 'p$i']);
    dialog = container.listen(
      teamPickerControllerProvider(kPickerCall),
      (_, _) {},
    );
    async.flushMicrotasks();
  }

  TeamPickerController controller() =>
      container.read(teamPickerControllerProvider(kPickerCall).notifier);
  TeamPickerState state() =>
      container.read(teamPickerControllerProvider(kPickerCall));
  void post() => unawaited(controller().post('text'));
  int nextRoll([TeamPickerMode mode = TeamPickerMode.teams]) => container
      .read(teamPickerRollLedgerProvider)
      .nextRoll((channelId: kPickerChannelId, mode: mode), now);
  List<String> toasts() => <String>[
    for (final entry in container.read(toastProvider)) entry.toast.message,
  ];

  void inCall(String name, void Function(FakeAsync async) body) => test(
    name,
    () => fakeAsync((FakeAsync async) {
      start(async);
      controller().dialogOpened();
      body(async);
      // Lets the timers of the test run out.
      async.elapse(const Duration(minutes: 10));
    }),
  );

  /// Moves both the clock and the timers.
  void pass(FakeAsync async, Duration time) {
    now = now.add(time);
    async.elapse(time);
  }

  void answer(FakeAsync async, TeamPickerPostOutcome outcome) {
    poster.answer(outcome);
    async.flushMicrotasks();
  }

  inCall('rolls count up; a post ends the series', (FakeAsync async) {
    controller().roll();
    expect(state().roll!.rollNumber, 1);
    controller().roll();
    expect(state().roll!.rollNumber, 2);
    post();
    expect(state().post.sending, isTrue);
    answer(async, const PostPosted());
    expect(state().post.posted, isTrue);
    expect(nextRoll(), 1);
  });

  inCall('changing the setup or the mode does not hide rerolls', (
    FakeAsync async,
  ) {
    controller()
      ..roll()
      ..addGuest('Gus')
      ..setTeamCount(3)
      ..addRule(
        PairRuleKind.apart,
        pickerPerson('p0', 'Player 0'),
        pickerPerson('p1', 'Player 1'),
      )
      ..setMode(TeamPickerMode.order)
      ..roll();
    expect(state().roll!.rollNumber, 1);
    controller()
      ..setMode(TeamPickerMode.teams)
      ..roll();
    expect(state().roll!.rollNumber, 2);
    expect((state().roll!.result as TeamsResult).teams, hasLength(3));
  });

  inCall('pressing Post twice sends once', (FakeAsync async) {
    controller().roll();
    post();
    post();
    expect(poster.posts, hasLength(1));
    answer(async, const PostPosted());
    post();
    expect(poster.posts, hasLength(1));
  });

  inCall('no roll while a post is running', (FakeAsync async) {
    controller().roll();
    post();
    final TeamPickerRoll before = state().roll!;
    controller().roll();
    expect(state().roll, same(before));
    answer(async, const PostPosted());
    controller().roll();
    expect(state().roll!.rollNumber, 1);
    expect(state().post, const TeamPickerPost());
  });

  inCall('an unsure post is tried again with the same nonce', (
    FakeAsync async,
  ) {
    controller().roll();
    post();
    answer(async, const PostMaybePosted());
    expect(state().post.unsure, isTrue);
    expect(nextRoll(), 2);

    pass(async, const Duration(minutes: 1));
    post();
    // Refused this time: the first one may still be in the chat.
    answer(async, const PostNotAllowed());
    expect(state().post.unsure, isTrue);
    post();
    answer(async, const PostPosted());
    expect(state().post.unsure, isFalse);
    expect(state().post.posted, isTrue);
    expect(<String>{for (final sent in poster.posts) sent.nonce}, hasLength(1));
    expect(poster.posts, hasLength(3));
  });

  inCall('a refused post is tried again with a new nonce', (FakeAsync async) {
    controller().roll();
    post();
    answer(async, const PostSlowmode(Duration(seconds: 3)));
    expect(state().post.unsure, isFalse);
    post();
    expect(<String>{for (final sent in poster.posts) sent.nonce}, hasLength(2));
    answer(async, const PostPosted());
  });

  inCall('after 4 minutes an unsure post cannot be tried again', (
    FakeAsync async,
  ) {
    controller().roll();
    post();
    answer(async, const PostMaybePosted());
    pass(async, const Duration(minutes: 3, seconds: 59));
    expect(state().post.retryExpired, isFalse);
    pass(async, const Duration(seconds: 1));
    expect(state().post.retryExpired, isTrue);
    post();
    expect(poster.posts, hasLength(1));
  });

  inCall('sleep past the window refuses the retry when pressed', (
    FakeAsync async,
  ) {
    controller().roll();
    post();
    answer(async, const PostMaybePosted());
    // The computer slept: the clock moved, the timer did not.
    now = now.add(const Duration(minutes: 6));
    post();
    expect(poster.posts, hasLength(1));
    expect(state().post.retryExpired, isTrue);
  });

  inCall('a clock moved back refuses the retry too', (FakeAsync async) {
    controller().roll();
    post();
    answer(async, const PostMaybePosted());
    now = now.subtract(const Duration(hours: 1));
    post();
    expect(poster.posts, hasLength(1));
  });

  inCall('a request is given up before the server forgets its nonce', (
    FakeAsync async,
  ) {
    controller().roll();
    post();
    pass(async, const Duration(minutes: 4, seconds: 44));
    expect(poster.posts.single.token.isCancelled, isFalse);
    pass(async, const Duration(seconds: 1));
    expect(poster.posts.single.token.isCancelled, isTrue);
    expect(state().post.sending, isFalse);
    expect(state().post.unsure, isTrue);
    expect(state().post.retryExpired, isTrue);
  });

  inCall('closing the dialog while posting still ends the series', (
    FakeAsync async,
  ) {
    controller().roll();
    post();
    controller().dialogClosed();
    dialog.close();
    async.elapse(const Duration(seconds: 1));
    expect(poster.posts.single.token.isCancelled, isFalse);
    expect(nextRoll(), 2);
    answer(async, const PostPosted());
    expect(nextRoll(), 1);
    expect(toasts(), isEmpty);
  });

  inCall('a failure with the dialog closed is told in a toast', (
    FakeAsync async,
  ) {
    controller().roll();
    post();
    controller().dialogClosed();
    dialog.close();
    async.flushMicrotasks();
    answer(async, const PostFailed());
    expect(toasts(), <String>[testL10n.partyTeamPickerClosedNotPosted]);
    expect(nextRoll(), 2);
  });

  inCall('an unsure post with the dialog closed says to check the chat', (
    FakeAsync async,
  ) {
    controller().roll();
    post();
    controller().dialogClosed();
    dialog.close();
    async.flushMicrotasks();
    answer(async, const PostMaybePosted());
    expect(toasts(), <String>[testL10n.partyTeamPickerClosedUnsure]);
  });

  inCall('a failure with the dialog open is not a toast', (FakeAsync async) {
    controller().roll();
    post();
    answer(async, const PostFailed());
    expect(toasts(), isEmpty);
    expect(state().post.outcome, const PostFailed());
  });

  inCall('closing the dialog forgets guests, rules and the result', (
    FakeAsync async,
  ) {
    controller()
      ..addGuest('Gus')
      ..roll()
      ..dialogClosed();
    dialog.close();
    async.elapse(const Duration(seconds: 1));
    expect(state().guests, isEmpty);
    expect(state().roll, isNull);
    // The count is not forgotten, or reopening would hide a reroll.
    expect(nextRoll(), 2);
  });

  inCall('switching account cancels the request and says nothing', (
    FakeAsync async,
  ) {
    controller().roll();
    post();
    controller().dialogClosed();
    dialog.close();
    async.elapse(const Duration(seconds: 1));
    container.switchAccount('bob');
    async.elapse(const Duration(seconds: 1));
    expect(poster.posts.single.token.isCancelled, isTrue);
    expect(toasts(), isEmpty);
    expect(container.read(teamPickerRollLedgerProvider).isEmpty, isTrue);
  });

  inCall('without random numbers the previous roll stays postable', (
    FakeAsync async,
  ) {
    controller().roll();
    final TeamPickerRoll before = state().roll!;
    random = (int max) => throw UnsupportedError('no source');
    controller().roll();
    expect(state().roll, same(before));
    expect(state().error, const TeamPickerRollError(attempt: 1));
    expect(nextRoll(), 2);
    post();
    expect(poster.posts, hasLength(1));
    answer(async, const PostPosted());
  });

  inCall('impossible rules are not counted as a roll', (FakeAsync async) {
    final List<TeamPickerPerson> people = container
        .read(teamPickerRosterProvider(kPickerCall))
        .people;
    controller()
      ..addRule(PairRuleKind.apart, people[0], people[1])
      ..addRule(PairRuleKind.apart, people[1], people[2])
      ..addRule(PairRuleKind.apart, people[0], people[2])
      ..roll();
    expect(state().roll, isNull);
    expect(state().error!.impossible, ImpossibleReason.noArrangement);
    expect(nextRoll(), 1);
    // Any change to the setup clears it.
    controller().setTeamCount(3);
    expect(state().error, isNull);
    controller().roll();
    expect(state().roll!.rollNumber, 1);
  });

  inCall('a rule replaces the one for the same two people', (FakeAsync async) {
    final TeamPickerPerson a = pickerPerson('p0');
    final TeamPickerPerson b = pickerPerson('p1');
    expect(controller().addRule(PairRuleKind.together, a, b), isTrue);
    expect(controller().addRule(PairRuleKind.apart, b, a), isTrue);
    expect(state().rules.single.kind, PairRuleKind.apart);
    expect(controller().addRule(PairRuleKind.apart, a, a), isFalse);
  });

  inCall('limits: 20 guests, 8 rules; removing a guest removes its rules', (
    FakeAsync async,
  ) {
    expect(controller().addGuest(' \u200B '), isFalse);
    for (int i = 0; i < kTeamPickerMaxGuests; i++) {
      expect(controller().addGuest('Guest'), isTrue);
    }
    expect(controller().addGuest('One more'), isFalse);
    final List<TeamPickerPerson> guests = state().guests;
    for (int i = 1; i <= kTeamPickerMaxRules; i++) {
      expect(
        controller().addRule(PairRuleKind.apart, guests[0], guests[i]),
        isTrue,
      );
    }
    expect(
      controller().addRule(PairRuleKind.apart, guests[10], guests[11]),
      isFalse,
    );
    controller().removeGuest(guests[0]);
    expect(state().rules, isEmpty);
    expect(state().guests, hasLength(kTeamPickerMaxGuests - 1));
  });

  inCall('fewer people means fewer teams, without forgetting the choice', (
    FakeAsync async,
  ) {
    final List<TeamPickerPerson> people = container
        .read(teamPickerRosterProvider(kPickerCall))
        .people;
    controller()
      ..setTeamCount(5)
      ..setTicked(people[0], ticked: false)
      ..setTicked(people[1], ticked: false);
    expect(effectiveTeamCount(state(), 3), 3);
    controller().roll();
    expect((state().roll!.result as TeamsResult).teams, hasLength(3));
    controller()
      ..tickAll()
      ..roll();
    expect((state().roll!.result as TeamsResult).teams, hasLength(5));
  });

  inCall('what keeps Roll off', (FakeAsync async) {
    TeamPickerRollBlocker? blocker() => rollBlocker(
      state(),
      container.read(teamPickerRosterProvider(kPickerCall)),
    );
    expect(blocker(), isNull);
    controller().tickNone();
    expect(blocker(), TeamPickerRollBlocker.noPeople);
    controller().roll();
    expect(state().roll, isNull);
    controller().addGuest('Gus');
    expect(blocker(), TeamPickerRollBlocker.tooFewPeople);
    controller().setMode(TeamPickerMode.onePerson);
    expect(blocker(), isNull);
    controller().setMode(TeamPickerMode.fromList);
    expect(blocker(), TeamPickerRollBlocker.badList);
    controller().setListText('a, b');
    expect(blocker(), isNull);
    controller()
      ..tickAll()
      ..setMode(TeamPickerMode.order)
      ..setRolesText('x' * 4001);
    expect(blocker(), TeamPickerRollBlocker.badList);
    controller().setRolesText('Tank');
    expect(blocker(), isNull);

    container.joinCall(<String>[for (int i = 5; i < 70; i++) 'p$i']);
    final TeamPickerRoster crowd = TeamPickerRoster(people: pickerPeople(65));
    expect(rollBlocker(state(), crowd), TeamPickerRollBlocker.tooManyPeople);
  });

  inCall('a list is remembered once it was used, guests never are', (
    FakeAsync async,
  ) {
    controller()
      ..addGuest('Secret friend')
      ..roll()
      ..setMode(TeamPickerMode.fromList)
      ..setListText('Ascent\nBind');
    expect(container.read(teamPickerListsProvider), isEmpty);
    controller().roll();
    final List<TeamPickerList> lists = container.read(teamPickerListsProvider);
    expect(lists.single.items, <String>['Ascent', 'Bind']);
    expect(
      encodeTeamPickerLists(lists).toString(),
      isNot(contains('Secret friend')),
    );
  });
}
