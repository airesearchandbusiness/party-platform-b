import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_message_permissions_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/team_picker/team_picker_controller.dart';
import 'package:fluxer_app/party/team_picker/team_picker_dialog.dart';
import 'package:fluxer_app/party/team_picker/team_picker_message.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_poster.dart';
import 'package:fluxer_app/party/team_picker/team_picker_widgets.dart';

import '../../helpers/test_l10n.dart';
import 'support/team_picker_dialog_support.dart';
import 'support/team_picker_test_support.dart';

final Finder _post = find.widgetWithText(
  FluxerButton,
  testL10n.partyTeamPickerPost,
);

bool _enabled(WidgetTester tester, Finder button) =>
    tester.widget<FluxerButton>(button).onPressed != null;

TeamPickerState _state(PickerHarness harness) =>
    harness.container.read(teamPickerControllerProvider(kPickerCall));

TeamPickerController _controller(PickerHarness harness) =>
    harness.container.read(teamPickerControllerProvider(kPickerCall).notifier);

/// Whether the keyboard focus is on the button labelled [text].
bool _focusIsOn(String text) {
  final BuildContext? focused = primaryFocus?.context;
  return find
      .ancestor(
        of: find.byElementPredicate((Element e) => e == focused),
        matching: find.widgetWithText(FluxerButton, text),
      )
      .evaluate()
      .isNotEmpty;
}

void main() {
  testWidgets('roll, post, and what is said at each step', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open();
    expect(find.text(testL10n.partyTeamPickerPeopleHeading(4)), findsOneWidget);
    expect(_post, findsNothing);

    await harness.roll();
    final String message = buildTeamPickerMessage(
      testL10n,
      _state(harness).roll!,
    );
    expect(harness.announced, <String>[
      describeTeamPickerRoll(testL10n, _state(harness).roll!),
    ]);
    expect(find.text(testL10n.partyTeamPickerRollNumber(1)), findsOneWidget);
    expect(find.text(testL10n.partyTeamPickerPrivate), findsOneWidget);
    expect(harness.poster.posts, isEmpty);

    await harness.roll();
    expect(harness.announced, hasLength(2));
    expect(find.text(testL10n.partyTeamPickerRollNumber(2)), findsOneWidget);

    await tester.ensureVisible(_post);
    await tester.tap(_post);
    await tester.pump();
    expect(find.text(testL10n.partyTeamPickerPosting), findsOneWidget);
    expect(harness.poster.posts.single.channelId, kPickerChannelId);
    expect(harness.poster.posts.single.text, isNot(message));
    expect(harness.poster.posts.single.text, contains('(roll 2 of 2)'));

    await harness.answer(const PostPosted());
    expect(find.text(testL10n.partyTeamPickerPosted), findsOneWidget);
    expect(find.text(testL10n.partyTeamPickerPrivate), findsNothing);
    expect(_enabled(tester, _post), isFalse);
    expect(harness.announced, hasLength(3));
    expect(harness.announced.last, testL10n.partyTeamPickerPosted);
    await harness.close();
  });

  testWidgets('Copy puts the exact message on the clipboard', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open();
    await harness.roll();
    await harness.tapText(testL10n.partyTeamPickerCopy);
    expect(harness.copied, <String>[
      buildTeamPickerMessage(testL10n, _state(harness).roll!),
    ]);
    await harness.close();
  });

  testWidgets('a second open does nothing', (WidgetTester tester) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open();
    showPartyTeamPicker(harness.pageContext, call: kPickerCall).ignore();
    await tester.pumpAndSettle();
    expect(find.byType(TeamPickerBody), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(TeamPickerBody), findsNothing);

    showPartyTeamPicker(harness.pageContext, call: kPickerCall).ignore();
    await tester.pumpAndSettle();
    expect(find.byType(TeamPickerBody), findsOneWidget);
    await harness.close();
  });

  group('Post is off and says why:', () {
    Future<void> expectBlocked(
      WidgetTester tester,
      PickerHarness harness,
      String reason,
    ) async {
      await harness.roll();
      expect(find.text(reason), findsOneWidget);
      expect(_enabled(tester, _post), isFalse);
      expect(
        _enabled(
          tester,
          find.widgetWithText(FluxerButton, testL10n.partyTeamPickerCopy),
        ),
        isTrue,
      );
      await harness.close();
    }

    testWidgets('offline', (WidgetTester tester) async {
      final PickerHarness harness = PickerHarness(tester);
      await harness.open(overrides: harness.overrides(online: false));
      await expectBlocked(
        tester,
        harness,
        testL10n.partyTeamPickerPostNoConnection,
      );
    });

    testWidgets('no permission', (WidgetTester tester) async {
      final PickerHarness harness = PickerHarness(tester);
      await harness.open(
        overrides: harness.overrides(
          permissions: ChannelMessagePermissions.none,
        ),
      );
      await expectBlocked(
        tester,
        harness,
        testL10n.partyTeamPickerPostNotAllowed,
      );
    });

    testWidgets('permission not known yet', (WidgetTester tester) async {
      final PickerHarness harness = PickerHarness(tester);
      await harness.open(
        overrides: harness.overrides(
          permissions: ChannelMessagePermissions.unresolved,
        ),
      );
      await expectBlocked(
        tester,
        harness,
        testL10n.partyTeamPickerPostChecking,
      );
    });

    testWidgets('a call without a chat', (WidgetTester tester) async {
      final PickerHarness harness = PickerHarness(tester);
      await harness.open(overrides: harness.overrides(textChat: false));
      await expectBlocked(
        tester,
        harness,
        testL10n.partyTeamPickerPostNotAllowed,
      );
    });

    testWidgets('slowmode', (WidgetTester tester) async {
      final PickerHarness harness = PickerHarness(tester);
      await harness.open(overrides: harness.overrides(slowmode: true));
      await expectBlocked(
        tester,
        harness,
        testL10n.partyTeamPickerPostSlowmode,
      );
    });

    testWidgets('too long', (WidgetTester tester) async {
      final PickerHarness harness = PickerHarness(tester);
      await harness.open(overrides: harness.overrides(maxLength: 20));
      await expectBlocked(tester, harness, testL10n.partyTeamPickerPostTooLong);
    });

    testWidgets('left the call; reconnecting is not leaving', (
      WidgetTester tester,
    ) async {
      final PickerHarness harness = PickerHarness(tester);
      await harness.open();
      await harness.roll();
      harness.session.set(
        const VoiceSessionState(
          isReconnecting: true,
          guildId: kPickerGuildId,
          channelId: kPickerChannelId,
        ),
      );
      await tester.pumpAndSettle();
      expect(_enabled(tester, _post), isTrue);

      harness.session.set(const VoiceSessionState());
      await tester.pumpAndSettle();
      expect(find.text(testL10n.partyTeamPickerRollNumber(1)), findsOneWidget);
      expect(find.text(testL10n.partyTeamPickerPostLeftCall), findsOneWidget);
      expect(_enabled(tester, _post), isFalse);
      await harness.close();
    });
  });

  testWidgets('an unsure post offers Try again', (WidgetTester tester) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open();
    await harness.roll();
    await tester.ensureVisible(_post);
    await tester.tap(_post);
    await tester.pump();
    await harness.answer(const PostMaybePosted());
    expect(find.text(testL10n.partyTeamPickerPostUnsure), findsOneWidget);
    expect(harness.announced.last, testL10n.partyTeamPickerPostUnsure);
    // It may be in the chat, so this would no longer be true.
    expect(find.text(testL10n.partyTeamPickerPrivate), findsNothing);

    final Finder again = find.widgetWithText(
      FluxerButton,
      testL10n.partyTeamPickerPostAgain,
    );
    await tester.tap(again);
    await tester.pump();
    expect(harness.poster.posts, hasLength(2));
    expect(harness.poster.posts.last.nonce, harness.poster.posts.first.nonce);
    await harness.answer(const PostPosted());
    await harness.close();
  });

  testWidgets('switching account closes this dialog only', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open();
    await harness.roll();
    // Something opened above it must stay.
    showDialog<void>(
      context: harness.pageContext,
      builder: (BuildContext context) => const Text('above'),
    ).ignore();
    await tester.pumpAndSettle();
    harness.container.switchAccount('bob');
    await tester.pumpAndSettle();
    expect(find.byType(TeamPickerBody), findsNothing);
    expect(find.text('above'), findsOneWidget);
    await harness.close();
  });

  testWidgets('signing out closes it without an error', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open();
    await harness.roll();
    harness.container.signOut();
    await tester.pumpAndSettle();
    expect(find.byType(TeamPickerBody), findsNothing);
    await harness.close();
  });

  testWidgets('rolls and posts with the keyboard alone', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open();

    Future<void> tabTo(String text) async {
      for (int i = 0; i < 40; i++) {
        if (_focusIsOn(text)) {
          return;
        }
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
      }
      fail('Tab never reached "$text"');
    }

    await tabTo(testL10n.partyTeamPickerRoll);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(_state(harness).roll, isNotNull);
    // Focus stays, so Enter rolls again.
    expect(_focusIsOn(testL10n.partyTeamPickerRollAgain), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(_state(harness).roll!.rollNumber, 2);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(_focusIsOn(testL10n.partyTeamPickerPost), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(harness.poster.posts, hasLength(1));
    await harness.answer(const PostPosted());
    await harness.close();
  });

  testWidgets('screen reader labels', (WidgetTester tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final PickerHarness harness = PickerHarness(tester);
    await harness.open(people: 5);
    _controller(harness).addGuest('Gus');
    await tester.pumpAndSettle();
    await harness.roll();
    final List<String> labels = semanticsLabels(tester).toList();
    // Exact labels: a name read twice would not match.
    expect(
      labels,
      containsAll(<String>[
        testL10n.partyTeamPickerTeamSemantics(1, 3),
        testL10n.partyTeamPickerTeamSemantics(2, 3),
        testL10n.partyTeamPickerGuestRemove('Gus'),
        testL10n.partyTeamPickerTeamCountFewer,
        testL10n.partyTeamPickerTeamCountMore,
      ]),
    );
    expect(labels.where((String l) => l == 'Gus, Guest'), hasLength(1));
    semantics.dispose();
    await harness.close();
  });

  testWidgets('guests are added one after another from the keyboard', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open(people: 1);
    expect(find.text(testL10n.partyTeamPickerOnlyYou), findsOneWidget);
    expect(
      find.text(testL10n.partyTeamPickerBlockedTooFewPeople),
      findsOneWidget,
    );
    final Finder field = find.byType(EditableText);
    await tester.ensureVisible(field);
    for (final String name in <String>['Gus', 'Ida']) {
      await tester.enterText(field, name);
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(tester.widget<EditableText>(field).controller.text, isEmpty);
      expect(tester.widget<EditableText>(field).focusNode.hasFocus, isTrue);
    }
    expect(find.text('Gus'), findsOneWidget);
    expect(find.text('Ida'), findsOneWidget);
    expect(find.text(testL10n.partyTeamPickerPeopleHeading(3)), findsOneWidget);
    await harness.close();
  });

  testWidgets('a pair rule is set, shown and removed', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open();
    Future<void> choose(String select, String option) async {
      await harness.tap(
        find.descendant(
          of: find.byWidgetPredicate(
            (Widget w) => w is FluxerSelect && w.label == select,
          ),
          matching: find.byType(FluxerTappable),
        ),
      );
      await tester.tap(find.text(option).last);
      await tester.pumpAndSettle();
    }

    await harness.tapText(testL10n.partyTeamPickerRulesTitle);
    await choose(testL10n.partyTeamPickerRuleFirst, 'Player 0');
    await choose(
      testL10n.partyTeamPickerRuleKind,
      testL10n.partyTeamPickerRuleApart,
    );
    await choose(testL10n.partyTeamPickerRuleSecond, 'Player 2');
    await harness.tapText(testL10n.partyTeamPickerRuleAdd);

    final String line = testL10n.partyTeamPickerRuleApartLine(
      'Player 0',
      'Player 2',
    );
    expect(find.text(line), findsOneWidget);
    for (int i = 0; i < 5; i++) {
      await harness.roll();
      final TeamsResult result = _state(harness).roll!.result as TeamsResult;
      expect(
        result.teams.map(
          (List<TeamPickerPerson> team) => team
              .where(
                (TeamPickerPerson p) =>
                    p.name == 'Player 0' || p.name == 'Player 2',
              )
              .length,
        ),
        <int>[1, 1],
      );
    }

    harness.container.leaveCall('p2');
    await tester.pumpAndSettle();
    expect(
      find.text(testL10n.partyTeamPickerRuleUnused('Player 2')),
      findsOneWidget,
    );
    await harness.tap(
      find.byWidgetPredicate(
        (Widget w) =>
            w is TeamPickerIconButton &&
            w.label == testL10n.partyTeamPickerRuleRemove(line),
      ),
    );
    expect(find.text(line), findsNothing);
    await harness.close();
  });

  testWidgets('one entry from a list: people hidden, list remembered', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open();
    _controller(harness).setMode(TeamPickerMode.fromList);
    await tester.pumpAndSettle();
    expect(find.text('Player 0'), findsNothing);
    expect(find.text(testL10n.partyTeamPickerInputTooFew(2)), findsOneWidget);
    await tester.enterText(find.byType(EditableText), 'Ascent, Bind');
    await tester.pumpAndSettle();
    await harness.roll();
    expect(find.text(testL10n.partyTeamPickerOutOfItems(2)), findsOneWidget);
    expect(find.text('Ascent, Bind'), findsWidgets);

    await tester.enterText(find.byType(EditableText), '');
    await tester.pumpAndSettle();
    await harness.tapText('Ascent, Bind');
    expect(_state(harness).listText, 'Ascent\nBind');

    // The result keeps its own heading when the choice above changes.
    _controller(harness).setMode(TeamPickerMode.order);
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partyTeamPickerModeFromList), findsOneWidget);
    await harness.close();
  });

  testWidgets('rules that cannot be met say so and draw nothing', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open();
    TeamPickerPerson player(int i) => pickerPerson('p$i', 'Player $i');
    _controller(harness)
      ..addRule(PairRuleKind.together, player(0), player(1))
      ..addRule(PairRuleKind.together, player(1), player(2));
    await tester.pumpAndSettle();
    await harness.roll();
    expect(
      find.text(testL10n.partyTeamPickerImpossibleTogetherTooLarge),
      findsOneWidget,
    );
    expect(harness.announced, <String>[
      testL10n.partyTeamPickerImpossibleTogetherTooLarge,
    ]);
    expect(_post, findsNothing);
    await harness.close();
  });

  for (final TeamPickerMode mode in TeamPickerMode.values) {
    testWidgets('fits 400x600 at 150% text: ${mode.name}', (
      WidgetTester tester,
    ) async {
      final PickerHarness harness = PickerHarness(tester);
      await harness.open(size: const Size(400, 600), textScale: 1.5);
      harness.names.put('p0', 'W' * 32);
      _controller(harness)
        ..addGuest('M' * 32)
        ..setMode(mode)
        ..setRolesText('${'R' * 60}, Healer, a, b, c, d, e')
        ..setListText('${'L' * 60}, Bind');
      await tester.pumpAndSettle();
      if (mode == TeamPickerMode.teams) {
        await harness.tapText(testL10n.partyTeamPickerRulesTitle);
        _controller(harness).addRule(
          PairRuleKind.apart,
          pickerPerson('p0', 'W' * 32),
          _state(harness).guests.single,
        );
        await tester.pumpAndSettle();
      }
      await harness.roll();
      expect(_state(harness).roll, isNotNull);
      await harness.tap(_post);
      await harness.answer(const PostMaybePosted());
      expect(find.text(testL10n.partyTeamPickerPostUnsure), findsOneWidget);
      expect(tester.takeException(), isNull);
      await harness.close();
    });
  }

  testWidgets('cards sit in two columns when there is room', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open();
    await harness.roll();
    final Offset first = tester.getTopLeft(
      find.text(testL10n.partyTeamPickerTeamHeading(1)),
    );
    final Offset second = tester.getTopLeft(
      find.text(testL10n.partyTeamPickerTeamHeading(2)),
    );
    expect(second.dy, first.dy);
    expect(second.dx, greaterThan(first.dx));
    await harness.close();
  });
}
