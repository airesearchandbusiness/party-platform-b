import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_message_permissions_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/team_picker/team_picker_controller.dart';
import 'package:fluxer_app/party/team_picker/team_picker_dialog.dart';
import 'package:fluxer_app/party/team_picker/team_picker_message.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_post_actions.dart';
import 'package:fluxer_app/party/team_picker/team_picker_poster.dart';
import 'package:fluxer_app/party/team_picker/team_picker_result_view.dart';
import 'package:fluxer_app/party/team_picker/team_picker_widgets.dart';
import 'package:fluxer_dart/gateway.dart' show GatewayState;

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

/// Presses Tab until the button labelled [text] has the focus.
Future<void> _tabTo(WidgetTester tester, String text) async {
  for (int i = 0; i < 40; i++) {
    if (_focusIsOn(text)) {
      return;
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
  }
  fail('Tab never reached "$text"');
}

/// The part of the screen the dialog's content scrolls in.
Rect _viewport(WidgetTester tester) => tester.getRect(
  find
      .ancestor(
        of: find.byType(TeamPickerBody),
        matching: find.byType(SingleChildScrollView),
      )
      .first,
);

ScrollPosition _scroll(WidgetTester tester) =>
    Scrollable.of(tester.element(find.byType(TeamPickerBody))).position;

/// Whether [finder] is wholly on screen, to the pixel.
void _expectVisible(WidgetTester tester, Finder finder) {
  final Rect port = _viewport(tester);
  final Rect rect = tester.getRect(finder);
  expect(rect.top, greaterThanOrEqualTo(port.top - 1));
  expect(rect.bottom, lessThanOrEqualTo(port.bottom + 1));
}

const TargetPlatformVariant _windows = TargetPlatformVariant(<TargetPlatform>{
  TargetPlatform.windows,
});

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

    testWidgets('the connection drops and comes back', (
      WidgetTester tester,
    ) async {
      final PickerHarness harness = PickerHarness(tester);
      await harness.open();
      await harness.roll();
      expect(_enabled(tester, _post), isTrue);

      harness.link.move(GatewayState.reconnecting);
      await tester.pumpAndSettle();
      expect(find.text(testL10n.partyTeamPickerPostNoConnection), findsOne);
      expect(_enabled(tester, _post), isFalse);

      harness.link.move(GatewayState.connected);
      harness.container.read(gatewaySessionRecoveryProvider.notifier).bump();
      await tester.pumpAndSettle();
      expect(find.text(testL10n.partyTeamPickerPostNoConnection), findsNothing);
      expect(_enabled(tester, _post), isTrue);
      await harness.close();
    });

    testWidgets('a drop that ended while the dialog was closed is forgotten', (
      WidgetTester tester,
    ) async {
      final PickerHarness harness = PickerHarness(tester);
      await harness.open();
      harness.link.move(GatewayState.reconnecting);
      await tester.pumpAndSettle();
      Navigator.of(tester.element(find.byType(TeamPickerBody))).pop();
      await tester.pumpAndSettle();
      expect(find.byType(TeamPickerBody), findsNothing);

      harness.link.move(GatewayState.connected);
      harness.container.read(gatewaySessionRecoveryProvider.notifier).bump();
      await tester.pumpAndSettle();
      showPartyTeamPicker(harness.pageContext, call: kPickerCall).ignore();
      await tester.pumpAndSettle();
      await harness.roll();
      expect(tester.takeException(), isNull);
      expect(_enabled(tester, _post), isTrue);
      await harness.close();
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

    await _tabTo(tester, testL10n.partyTeamPickerRoll);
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
    await tester.pump(kTeamPickerPostDelay);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(harness.poster.posts, hasLength(1));
    // Neither sending nor a failure takes the focus: the next Enter must try
    // again, not roll again. A second press while sending does nothing.
    expect(_focusIsOn(testL10n.partyTeamPickerPost), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(harness.poster.posts, hasLength(1));
    await harness.answer(const PostFailed());
    expect(_focusIsOn(testL10n.partyTeamPickerPostAgain), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(harness.poster.posts, hasLength(2));
    expect(_focusIsOn(testL10n.partyTeamPickerPostAgain), isTrue);
    await harness.answer(const PostPosted());
    // Post is off now, so the focus moves on to its neighbour.
    expect(_enabled(tester, _post), isFalse);
    expect(_focusIsOn(testL10n.partyTeamPickerCopy), isTrue);
    expect(_state(harness).roll!.rollNumber, 2);
    await harness.close();
  });

  testWidgets('a mouse post does not move the keyboard focus', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open();
    await harness.roll();
    await harness.tap(_post);
    await harness.answer(const PostPosted());
    expect(_focusIsOn(testL10n.partyTeamPickerCopy), isFalse);
    await harness.close();
  });

  testWidgets('a slowmode wait is not shown once it is over', (
    WidgetTester tester,
  ) async {
    final StreamController<bool> slowmode = StreamController<bool>();
    addTearDown(slowmode.close);
    slowmode.add(false);
    final PickerHarness harness = PickerHarness(tester);
    await harness.open(
      overrides: harness.overrides(slowmodeChanges: slowmode.stream),
    );
    await harness.roll();
    await harness.tap(_post);
    slowmode.add(true);
    await harness.answer(const PostSlowmode(Duration(seconds: 12)));
    final String wait = testL10n.partyTeamPickerPostSlowmodeWait(12);
    expect(harness.announced.last, wait);
    expect(find.text(testL10n.partyTeamPickerPostSlowmode), findsOneWidget);
    final Finder again = find.widgetWithText(
      FluxerButton,
      testL10n.partyTeamPickerPostAgain,
    );
    expect(_enabled(tester, again), isFalse);

    await tester.pump(const Duration(seconds: 13));
    slowmode.add(false);
    await tester.pumpAndSettle();
    expect(_enabled(tester, again), isTrue);
    expect(find.text(wait), findsNothing);
    expect(find.text(testL10n.partyTeamPickerPostSlowmode), findsNothing);
    expect(find.text(testL10n.partyTeamPickerPostSlowmodeOver), findsOneWidget);
    await harness.close();
  });

  group('closing the dialog while posting:', () {
    Future<PickerHarness> closeWhilePosting(WidgetTester tester) async {
      final PickerHarness harness = PickerHarness(tester);
      await harness.open();
      await harness.roll();
      await tester.ensureVisible(_post);
      await tester.tap(_post);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(TeamPickerBody), findsNothing);
      return harness;
    }

    List<String> toasts(PickerHarness harness) => <String>[
      for (final ToastEntry entry in harness.container.read(toastProvider))
        entry.toast.message,
    ];

    testWidgets('a failure is told in a toast', (WidgetTester tester) async {
      final PickerHarness harness = await closeWhilePosting(tester);
      harness.poster.answer(const PostFailed());
      await tester.pump();
      expect(toasts(harness), <String>[
        testL10n.partyTeamPickerClosedNotPosted,
      ]);
      await harness.close();
    });

    testWidgets('a success is silent and ends the count', (
      WidgetTester tester,
    ) async {
      final PickerHarness harness = await closeWhilePosting(tester);
      harness.poster.answer(const PostPosted());
      await tester.pump();
      expect(toasts(harness), isEmpty);
      showPartyTeamPicker(harness.pageContext, call: kPickerCall).ignore();
      await tester.pumpAndSettle();
      await harness.roll();
      expect(_state(harness).roll!.rollNumber, 1);
      await harness.close();
    });
  });

  testWidgets('Roll is on screen at once for eight people at 1280x720', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open(size: const Size(1280, 720), people: 8);
    _expectVisible(
      tester,
      find.widgetWithText(FluxerButton, testL10n.partyTeamPickerRoll),
    );
    await harness.close();
  }, variant: _windows);

  group('a roll is on screen without scrolling to it:', () {
    // Not PickerHarness.tap and roll: those scroll before they press.
    Future<void> expectShown(WidgetTester tester, Size size) async {
      final PickerHarness harness = PickerHarness(tester);
      await harness.open(size: size, people: 8);
      await tester.ensureVisible(find.text(testL10n.partyTeamPickerRoll));
      await tester.pumpAndSettle();
      await tester.tap(find.text(testL10n.partyTeamPickerRoll));
      await tester.pump();
      await tester.pump();
      _expectVisible(tester, find.byType(TeamPickerResultView));
      _expectVisible(tester, find.byType(TeamPickerPostActions));

      // Rolling again moves nothing.
      final double offset = _scroll(tester).pixels;
      await tester.tap(find.text(testL10n.partyTeamPickerRollAgain));
      await tester.pumpAndSettle();
      expect(_state(harness).roll!.rollNumber, 2);
      expect(_scroll(tester).pixels, offset);

      // Nor is the outcome of a post below the edge.
      await tester.pump(kTeamPickerPostDelay);
      await tester.tap(_post);
      await tester.pump();
      await harness.answer(const PostFailed());
      _expectVisible(tester, find.text(testL10n.partyTeamPickerPostFailed));
      await harness.close();
    }

    testWidgets('1280x720', (WidgetTester tester) async {
      await expectShown(tester, const Size(1280, 720));
    }, variant: _windows);
    testWidgets('1920x1040', (WidgetTester tester) async {
      await expectShown(tester, const Size(1920, 1040));
    }, variant: _windows);
    testWidgets('480x900', (WidgetTester tester) async {
      await expectShown(tester, const Size(480, 900));
    }, variant: _windows);
    testWidgets('phone 400x800', (WidgetTester tester) async {
      await expectShown(tester, const Size(400, 800));
    });
  });

  testWidgets('a result taller than the dialog is shown from Roll down', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open(size: const Size(400, 600), people: 16);
    await harness.roll();
    final Rect port = _viewport(tester);
    expect(
      tester.getSize(find.byType(TeamPickerResultView)).height,
      greaterThan(port.height),
    );
    _expectVisible(
      tester,
      find.widgetWithText(FluxerButton, testL10n.partyTeamPickerRollAgain),
    );
    _expectVisible(tester, find.text(testL10n.partyTeamPickerTeamHeading(1)));
    await harness.close();
  });

  testWidgets('the reason a roll failed is on screen', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open(size: const Size(400, 600), people: 3);
    TeamPickerPerson player(int i) => pickerPerson('p$i', 'Player $i');
    _controller(harness)
      ..addRule(PairRuleKind.together, player(0), player(1))
      ..addRule(PairRuleKind.together, player(1), player(2));
    await tester.pumpAndSettle();
    await harness.roll();
    _expectVisible(
      tester,
      find.text(testL10n.partyTeamPickerImpossibleTogetherTooLarge),
    );
    await harness.close();
  });

  testWidgets('a double press on Roll does not post', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open();
    await harness.tapText(testL10n.partyTeamPickerRoll);
    await tester.ensureVisible(_post);
    await tester.tap(_post);
    await tester.pump(kTeamPickerPostDelay);
    expect(harness.poster.posts, isEmpty);
    await tester.tap(_post);
    await tester.pump();
    expect(harness.poster.posts, hasLength(1));
    await harness.answer(const PostPosted());
    await harness.close();
  });

  group('the whole height of a person row can be pressed:', () {
    Future<void> expectRows(
      WidgetTester tester, {
      required Size size,
      required double height,
    }) async {
      final PickerHarness harness = PickerHarness(tester);
      await harness.open(size: size);
      Finder row(int i) => find
          .ancestor(
            of: find.text('Player $i'),
            matching: find.byType(FluxerTappable),
          )
          .last;
      await tester.ensureVisible(row(0));
      await tester.pumpAndSettle();
      final Rect rect = tester.getRect(row(0));
      expect(rect.height, greaterThanOrEqualTo(height));
      await tester.tapAt(rect.topCenter + const Offset(0, 1));
      await tester.pumpAndSettle();
      expect(_state(harness).ticks['user:p0'], isFalse);
      await tester.tapAt(rect.bottomCenter - const Offset(0, 1));
      await tester.pumpAndSettle();
      expect(_state(harness).ticks['user:p0'], isTrue);
      await harness.close();
    }

    testWidgets('phone', (WidgetTester tester) async {
      await expectRows(tester, size: const Size(400, 800), height: 48);
    });
    testWidgets('desktop', (WidgetTester tester) async {
      await expectRows(tester, size: const Size(1280, 720), height: 36);
    }, variant: _windows);
  });

  for (final (double width, bool columns) in <(double, bool)>[
    (800, true),
    (400, false),
  ]) {
    testWidgets('people at $width wide: two columns is $columns', (
      WidgetTester tester,
    ) async {
      final PickerHarness harness = PickerHarness(tester);
      await harness.open(size: Size(width, 900));
      final Offset first = tester.getTopLeft(find.text('Player 0'));
      final Offset second = tester.getTopLeft(find.text('Player 1'));
      expect(second.dy == first.dy, columns);
      expect(second.dx > first.dx, columns);
      await harness.close();
    });
  }

  testWidgets('a new team count is said once', (WidgetTester tester) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.open();
    Finder button(String label) => find.byWidgetPredicate(
      (Widget w) => w is TeamPickerIconButton && w.label == label,
    );
    await harness.tap(button(testL10n.partyTeamPickerTeamCountMore));
    expect(harness.announced, <String>[testL10n.partyTeamPickerTeamCount(3)]);
    await harness.tap(button(testL10n.partyTeamPickerTeamCountFewer));
    expect(harness.announced, <String>[
      testL10n.partyTeamPickerTeamCount(3),
      testL10n.partyTeamPickerTeamCount(2),
    ]);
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
