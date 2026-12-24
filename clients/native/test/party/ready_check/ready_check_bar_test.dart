import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_fonts.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/audio_devices/android_mic_silenced.dart';
import 'package:fluxer_app/party/call_time/break_reminder_card.dart';
import 'package:fluxer_app/party/call_time/break_reminder_controller.dart';
import 'package:fluxer_app/party/ready_check/ready_check_bar.dart';
import 'package:fluxer_app/party/ready_check/ready_check_controller.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import '../audio_devices/support/audio_device_test_support.dart';
import 'support/ready_check_test_support.dart';

const ReadyAnswer _yes = ReadyAnswer.ready;
const ReadyAnswer _no = ReadyAnswer.notReady;

/// A break suggestion that waits for an answer.
class _DueBreak extends BreakReminderController {
  @override
  BreakReminderView build() =>
      const BreakReminderView(visible: true, played: Duration(hours: 2));
}

/// Counts how often its State is created.
class _Child extends StatefulWidget {
  const _Child(this.created);

  final List<int> created;

  @override
  State<_Child> createState() => _ChildState();
}

class _ChildState extends State<_Child> {
  @override
  void initState() {
    super.initState();
    widget.created.add(1);
  }

  @override
  Widget build(BuildContext context) => const Center(child: Text('call'));
}

Future<ReadyCheckHarness> _pump(
  WidgetTester tester, {
  Widget child = const Center(child: Text('call')),
  bool streaming = false,
  bool touch = false,
  double textScale = 1,
  Size size = const Size(800, 600),
  List<String> people = const <String>[me, ana, ben],
  List<Override> extra = const <Override>[],
  Widget Function(Widget area)? around,
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final ReadyCheckHarness h = ReadyCheckHarness(
    streaming: streaming,
    people: people,
  );
  final Widget area = PartyReadyCheckArea(child: child);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: <Override>[
        ...h.overrides,
        inputModalityOverride(touch: touch),
        ...extra,
      ],
      child: MediaQuery(
        data: MediaQueryData(
          size: size,
          disableAnimations: true,
          textScaler: TextScaler.linear(textScale),
        ),
        child: Scaffold(body: around == null ? area : around(area)),
      ),
    ),
  );
  h.container = ProviderScope.containerOf(
    tester.element(find.byType(PartyReadyCheckArea)),
  );
  h.container.listen<void>(readyCheckBindingProvider, (_, _) {});
  await tester.pump();
  await tester.pump();
  return h;
}

Finder _button(String label) => find.bySemanticsLabel(label);

Finder _tooltip(String message) => find.byWidgetPredicate(
  (Widget w) => w is FluxerTooltip && w.message == message,
);

Finder get _ready => find.text(testL10n.partyReadyCheckReadyButton);
Finder get _notReady => find.text(testL10n.partyReadyCheckNotReadyButton);

/// Presses Tab until the focused control contains [label].
Future<void> _tabTo(WidgetTester tester, Finder label) async {
  for (int i = 0; i < 10; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    final BuildContext? focused = FocusManager.instance.primaryFocus?.context;
    if (focused != null &&
        find
            .descendant(
              of: find.byElementPredicate((Element e) => e == focused),
              matching: label,
            )
            .evaluate()
            .isNotEmpty) {
      return;
    }
  }
  fail('Tab did not reach $label');
}

/// The test font has other glyph widths; where a line breaks depends on them.
Future<void> _loadAppFont() async {
  final FontLoader loader = FontLoader(FluxerFonts.sans);
  for (final String weight in <String>['Regular', 'Medium', 'SemiBold']) {
    final Uint8List bytes = File(
      'assets/fonts/IBMPlexSans-$weight.ttf',
    ).readAsBytesSync();
    loader.addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

void main() {
  setUpAll(_loadAppFont);

  testWidgets('without a check there is only the call', (
    WidgetTester tester,
  ) async {
    await _pump(tester);
    expect(find.byType(PartyReadyCheckBar), findsNothing);
    expect(tester.getTopLeft(find.byType(Center).first), Offset.zero);
  });

  testWidgets('shows who asks and the counts, and takes an answer', (
    WidgetTester tester,
  ) async {
    final ReadyCheckHarness h = await _pump(tester);
    h.receive();
    await tester.pump();
    expect(find.text('Ready check from Name-ana'), findsOneWidget);
    expect(find.text('1 of 3 ready · 2 waiting'), findsOneWidget);
    await tester.tap(_ready);
    await tester.pump();
    await tester.pump();
    expect(h.api.calls, <String>['react ready']);
    expect(find.text('2 of 3 ready · 1 waiting'), findsOneWidget);
    expect(
      tester.getSemantics(_button(testL10n.partyReadyCheckReadyButton)),
      isSemantics(
        isButton: true,
        hasToggledState: true,
        isToggled: true,
        isEnabled: true,
        hasEnabledState: true,
        hasTapAction: true,
      ),
    );
    expect(
      tester.getSemantics(_button(testL10n.partyReadyCheckNotReadyButton)),
      isSemantics(isButton: true, hasToggledState: true, isToggled: false),
    );
  });

  for (final Size size in const <Size>[Size(400, 700), Size(1200, 800)]) {
    testWidgets('a due break suggestion makes room for the bar and comes back '
        'after it (${size.width.toInt()} px wide)', (
      WidgetTester tester,
    ) async {
      final ReadyCheckHarness h = await _pump(
        tester,
        size: size,
        extra: <Override>[
          breakReminderProvider.overrideWith(_DueBreak.new),
          handheldVoiceImmersiveProvider.overrideWithValue(false),
        ],
        // As in AppLayout.
        around: (Widget area) =>
            Stack(children: <Widget>[area, const PartyBreakReminderLayer()]),
      );
      final Finder suggestion = find.text(testL10n.partyBreakGotIt);
      expect(suggestion, findsOneWidget);
      h.receive();
      await tester.pump();
      expect(suggestion, findsNothing);
      expect(_ready.hitTestable(), findsOneWidget);
      expect(
        find.text('1 of 3 ready · 2 waiting').hitTestable(),
        findsOneWidget,
      );
      h.controller.hide();
      await tester.pump();
      expect(find.byType(PartyReadyCheckBar), findsNothing);
      expect(suggestion, findsOneWidget);
    });
  }

  testWidgets('the starter cancels instead of answering', (
    WidgetTester tester,
  ) async {
    final ReadyCheckHarness h = await _pump(tester);
    await h.controller.start();
    await tester.pump();
    expect(find.text(testL10n.partyReadyCheckTitleOwn), findsOneWidget);
    expect(_ready, findsNothing);
    expect(_notReady, findsNothing);
    await tester.tap(find.text(testL10n.partyReadyCheckCancelButton));
    await tester.pump();
    expect(find.byType(PartyReadyCheckBar), findsNothing);
    expect(h.api.calls.last, startsWith('delete'));
  });

  testWidgets("the starter's other device only watches", (
    WidgetTester tester,
  ) async {
    final ReadyCheckHarness h = await _pump(tester);
    h.receive(author: me);
    await tester.pump();
    expect(find.text(testL10n.partyReadyCheckTitleOwn), findsOneWidget);
    expect(_ready, findsNothing);
    expect(find.text(testL10n.partyReadyCheckCancelButton), findsNothing);
  });

  testWidgets('the three results', (WidgetTester tester) async {
    final ReadyCheckHarness h = await _pump(tester);
    String id = h.receive();
    h.events
      ..add(reactionAdd(id, me, _yes))
      ..add(reactionAdd(id, ben, _no));
    await tester.pump();
    expect(find.text('2 of 3 ready · 1 not ready'), findsOneWidget);
    h.events
      ..add(reactionAdd(id, ben, _yes))
      ..add(reactionRemove(id, ben, _no));
    await tester.pump();
    expect(find.text(testL10n.partyReadyCheckEveryoneReady), findsOneWidget);
    id = h.receive(author: ben, seq: 3);
    await tester.pump();
    h.now = h.now.add(kReadyCheckTimeout);
    h.active.single.fire();
    await tester.pump();
    expect(
      find.text('Time is up · 1 of 3 ready · 2 did not answer'),
      findsOneWidget,
    );
  });

  testWidgets('the names open in place under headings', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ReadyCheckHarness h = await _pump(tester);
    h.container
        .read(h.rosterValue.notifier)
        .set(
          const ReadyCheckRoster(<ReadyCheckPerson>[
            ReadyCheckPerson(id: me, name: 'Myself'),
            ReadyCheckPerson(id: ana, name: 'Name-ana'),
            ReadyCheckPerson(id: ben),
          ]),
        );
    final String id = h.receive();
    h.events.add(reactionAdd(id, me, _no));
    await tester.pump();
    final Finder tally = _button('1 of 3 ready · 1 not ready · 1 waiting');
    expect(
      tester.getSemantics(tally),
      isSemantics(isButton: true, hasExpandedState: true, isExpanded: false),
    );
    expect(find.text('Name-ana'), findsNothing);
    await tester.tap(tally);
    await tester.pump();
    expect(
      tester.getSemantics(tally),
      isSemantics(hasExpandedState: true, isExpanded: true),
    );
    expect(find.text('Name-ana'), findsOneWidget);
    expect(find.text('Myself'), findsOneWidget);
    expect(find.text(testL10n.partyReadyCheckUnknownName), findsOneWidget);
    expect(find.text(testL10n.partyReadyCheckHeadingWaiting), findsOneWidget);
    expect(find.byType(ModalBarrier), findsOneWidget, reason: 'no pop-up');
    semantics.dispose();
  });

  testWidgets('a long list of names stays small and scrolls by key', (
    WidgetTester tester,
  ) async {
    final ReadyCheckHarness h = await _pump(
      tester,
      people: <String>[me, ana, for (int i = 0; i < 80; i++) 'p$i'],
    );
    h.receive();
    await tester.pump();
    await tester.tap(find.text('1 of 82 ready · 81 waiting'));
    await tester.pump();
    await tester.pump();
    expect(
      tester.getSize(find.byType(SingleChildScrollView).last).height,
      lessThanOrEqualTo(200),
    );
    final Finder first = find.text(testL10n.partyReadyCheckHeadingReady).last;
    final double before = tester.getTopLeft(first).dy;
    await _tabTo(tester, first);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(tester.getTopLeft(first).dy, lessThan(before));
  });

  testWidgets('streaming hides every name, on screen and in semantics', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ReadyCheckHarness h = await _pump(tester, streaming: true);
    h.receive();
    await tester.pump();
    expect(find.text(testL10n.partyReadyCheckTitle), findsOneWidget);
    expect(find.text('1 of 3 ready · 2 waiting'), findsOneWidget);
    expect(find.textContaining('Name-'), findsNothing);
    expect(find.bySemanticsLabel(RegExp('Name-')), findsNothing);
    expect(_button(testL10n.partyReadyCheckHidePersonButton(10)), findsWidgets);
    await tester.tap(find.text('1 of 3 ready · 2 waiting'));
    await tester.pump();
    expect(find.textContaining('Name-'), findsNothing);
    semantics.dispose();
  });

  for (final double scale in <double>[1, 1.5]) {
    testWidgets('fits 400 px at ${(scale * 100).round()}% text, with names', (
      WidgetTester tester,
    ) async {
      final ReadyCheckHarness h = await _pump(
        tester,
        size: const Size(400, 640),
        textScale: scale,
        touch: true,
        people: <String>[me, ana, 'a-person-with-a-very-long-name-indeed-yes'],
      );
      final String id = h.receive();
      h.events.add(reactionAdd(id, me, _no));
      await tester.pump();
      expect(tester.takeException(), isNull);
      for (final Finder button in <Finder>[_ready, _notReady]) {
        expect(button.hitTestable(), findsOneWidget);
      }
      for (final String label in <String>[
        testL10n.partyReadyCheckReadyButton,
        testL10n.partyReadyCheckNotReadyButton,
        testL10n.partyReadyCheckHideFromButton('Name-ana', 10),
      ]) {
        final Size size = tester.getSize(_button(label).first);
        expect(size.height, greaterThanOrEqualTo(44), reason: label);
        expect(size.width, greaterThanOrEqualTo(44), reason: label);
      }
      await tester.tap(find.text('1 of 3 ready · 1 not ready · 1 waiting'));
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(find.text('call'), findsOneWidget);
    });
  }

  for (final bool touch in <bool>[false, true]) {
    for (final double width in <double>[400, 460, 520, 700, 800, 1200]) {
      testWidgets('answers from others move no button at ${width.round()} px, '
          '${touch ? 'touch' : 'mouse'}', (WidgetTester tester) async {
        final ReadyCheckHarness h = await _pump(
          tester,
          size: Size(width, 640),
          touch: touch,
          people: const <String>[me, ana, ben, 'cat', 'dan'],
        );
        final String id = h.receive();
        await tester.pump();
        final Finder bar = find.byType(PartyReadyCheckBar);
        List<Rect> buttons() => <Rect>[
          tester.getRect(_button(testL10n.partyReadyCheckReadyButton)),
          tester.getRect(_button(testL10n.partyReadyCheckNotReadyButton)),
        ];
        final List<Rect> before = buttons();
        final double height = tester.getSize(bar).height;
        expect(before.first.top, before.last.top, reason: 'on one line');

        // Aimed before the vote, clicked after it.
        final Offset aim = tester.getCenter(_notReady);
        h.events.add(reactionAdd(id, ben, _no));
        await tester.pump();
        expect(buttons(), before);
        expect(tester.getSize(bar).height, height);
        h.events.add(reactionAdd(id, 'cat', _yes));
        await tester.pump();
        expect(buttons(), before);
        expect(tester.getSize(bar).height, height);
        await tester.tapAt(aim);
        await tester.pump();
        await tester.pump();
        expect(h.api.calls, <String>['react notReady']);
        expect(buttons(), before);
        expect(tester.getSize(bar).height, height);

        // The result is a longer text, and answers still count then.
        h.active.single.fire();
        await tester.pump();
        expect(find.textContaining('Time is up'), findsOneWidget);
        expect(buttons(), before);
      });
    }
  }

  testWidgets('the cross says when it also keeps the person away', (
    WidgetTester tester,
  ) async {
    final String mutes = testL10n.partyReadyCheckHideFromButton('Name-ana', 10);
    final String plain = testL10n.partyReadyCheckHideButton;
    expect(mutes, 'Hide ready checks from Name-ana for 10 minutes');
    final ReadyCheckHarness h = await _pump(tester);
    final String id = h.receive();
    await tester.pump();
    expect(_tooltip(mutes), findsOneWidget);
    expect(_button(mutes), findsWidgets);
    expect(_button(plain), findsNothing);

    // A finished one, then an own one: closing it has no such effect.
    h.events.add(
      reactionAddMany(id, <String, ReadyAnswer>{me: _yes, ben: _no}),
    );
    await tester.pump();
    expect(_button(mutes), findsNothing);
    expect(_tooltip(plain), findsOneWidget);
    await h.controller.start();
    await tester.pump();
    expect(h.check?.isLive, isTrue);
    expect(_button(mutes), findsNothing);
    expect(_button(plain), findsWidgets);
  });

  testWidgets('fits a very small window', (WidgetTester tester) async {
    final ReadyCheckHarness h = await _pump(
      tester,
      size: const Size(320, 160),
      textScale: 1.5,
    );
    h.receive();
    await tester.pump();
    expect(tester.takeException(), isNull);
  });

  testWidgets('works without a bounded height', (WidgetTester tester) async {
    final ReadyCheckHarness h = await _pump(
      tester,
      child: const SizedBox(height: 50, child: Text('call')),
      around: (Widget area) => SingleChildScrollView(child: area),
    );
    h.receive();
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.byType(PartyReadyCheckBar), findsOneWidget);
  });

  testWidgets('never takes the focus, and Tab, Enter and Space work', (
    WidgetTester tester,
  ) async {
    final FocusNode field = FocusNode();
    addTearDown(field.dispose);
    final ReadyCheckHarness h = await _pump(
      tester,
      child: Center(child: TextField(focusNode: field)),
    );
    field.requestFocus();
    await tester.pump();
    h.receive();
    await tester.pump();
    expect(field.hasPrimaryFocus, isTrue);

    await _tabTo(tester, _ready);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(h.api.calls, <String>['react ready']);
    await _tabTo(tester, _notReady);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(h.api.calls, contains('react notReady'));

    // The bar goes while one of its buttons has the focus.
    h.controller.hide();
    await tester.pump();
    await tester.pump();
    final FocusNode? now = FocusManager.instance.primaryFocus;
    expect(now, isNotNull);
    expect(now!.context?.mounted, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(field.hasPrimaryFocus, isTrue);
  });

  testWidgets('the call keeps its state and the bar schedules no frames', (
    WidgetTester tester,
  ) async {
    final List<int> created = <int>[];
    final ReadyCheckHarness h = await _pump(tester, child: _Child(created));
    h.receive();
    await tester.pump();
    expect(find.byType(PartyReadyCheckBar), findsOneWidget);
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse);
    h.controller.hide();
    await tester.pump();
    expect(created, hasLength(1));
  });

  testWidgets('is not a live region', (WidgetTester tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ReadyCheckHarness h = await _pump(tester);
    h.receive();
    await tester.pump();
    expect(countLiveRegions(tester, '1 of 3 ready'), 0);
    expect(countLiveRegions(tester, 'Ready check'), 0);
    semantics.dispose();
  });

  testWidgets('stands below the microphone notice', (
    WidgetTester tester,
  ) async {
    final ReadyCheckHarness h = await _pump(
      tester,
      extra: <Override>[
        androidMicSilencedProvider.overrideWith(_AlwaysSilenced.new),
      ],
      around: (Widget area) => PartyMicSilencedArea(child: area),
    );
    h.receive();
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(
      tester.getTopLeft(find.byType(PartyReadyCheckBar)).dy,
      greaterThanOrEqualTo(
        tester.getBottomLeft(find.byType(PartyMicSilencedBanner)).dy,
      ),
    );
    expect(find.text('call'), findsOneWidget);
  });
}

class _AlwaysSilenced extends AndroidMicSilenced {
  @override
  bool build() => true;
}
