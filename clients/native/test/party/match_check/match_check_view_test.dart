import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/match_check/match_check_actions.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';
import 'package:fluxer_app/party/match_check/match_check_navigation.dart';
import 'package:fluxer_app/party/match_check/match_check_view.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:fluxer_app/party/voice_state/self_audio_state.dart';
import 'package:fluxer_app/party/voice_transmit/transmit_decision.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart' show GatewayState;

import 'support/match_check_app.dart';
import 'support/match_check_fakes.dart';

const List<MatchCheckDevice> _devices = <MatchCheckDevice>[
  (id: 'default', label: ''),
  (id: 'h1', label: 'Arctis Nova'),
];

/// Nothing to fix; the player has tested nothing yet.
const MatchCheckInputs _quiet = MatchCheckInputs(
  platform: TargetPlatform.windows,
  inputDevices: _devices,
  outputDevices: _devices,
  gateway: GatewayState.connected,
  gameModeAutoFullScreen: true,
  canDetectFullScreen: true,
);

/// Muted, no key, reconnecting, Game mode off.
const MatchCheckInputs _troubled = MatchCheckInputs(
  platform: TargetPlatform.windows,
  inputDevices: _devices,
  outputDevices: _devices,
  transmitMode: TransmitMode.pushToTalkNoKey,
  selfAudio: SelfAudioState(muted: true),
  gateway: GatewayState.reconnecting,
  notificationsEnabled: false,
);

const MatchCheckInputs _inCall = MatchCheckInputs(
  platform: TargetPlatform.windows,
  inCall: true,
  inputDevices: _devices,
  outputDevices: _devices,
  phase: VoiceConnectionPhase.connected,
  linkLevel: LinkQualityLevel.good,
  gameModeActive: true,
);

/// The check, open over a page with one button.
class _Screen {
  _Screen(this.tester, this.bench);

  final WidgetTester tester;
  final MatchCheckBench bench;
  Future<MatchCheckTarget?>? result;

  static Future<_Screen> open(
    WidgetTester tester,
    MatchCheckInputs inputs, {
    MatchCheckFakes? fakes,
    Size size = const Size(1200, 1400),
    double textScale = 1,
  }) async {
    useViewSize(tester, size);
    final _Screen screen = _Screen(
      tester,
      MatchCheckBench(inputs: inputs, fakes: fakes),
    );
    await tester.pumpWidget(
      matchCheckApp(
        overrides: screen.bench.overrides,
        textScale: textScale,
        child: const _Page(),
      ),
    );
    await screen.reopen();
    return screen;
  }

  Future<void> reopen() async {
    result = openMatchCheck(tester.element(find.byType(_Page)));
    await tester.pumpAndSettle();
  }

  ProviderContainer get container =>
      ProviderScope.containerOf(tester.element(find.byType(_Page)));

  MatchCheckInputs get inputs => container.read(bench.inputs);
  set inputs(MatchCheckInputs next) =>
      container.read(bench.inputs.notifier).value = next;

  FakeMicTest get micTest => bench.micTests.single;

  Finder row(MatchCheckRowId id) => find.byKey(ValueKey<MatchCheckRowId>(id));

  Finder inRow(MatchCheckRowId id, String text) =>
      find.descendant(of: row(id), matching: find.text(text));

  Finder button(MatchCheckRowId id, String label) => find.descendant(
    of: row(id),
    matching: find.widgetWithText(FluxerButton, label),
  );

  Future<void> tap(MatchCheckRowId id, String label) async {
    await tester.ensureVisible(button(id, label));
    await tester.tap(button(id, label));
    await tester.pumpAndSettle();
  }

  bool get isOpen => find.byType(MatchCheckView).evaluate().isNotEmpty;
}

class _Page extends StatelessWidget {
  const _Page();

  @override
  Widget build(BuildContext context) => const Text('page');
}

/// The label of the button that has the keyboard, or null.
String? _focusedLabel() => FocusManager.instance.primaryFocus?.context
    ?.findAncestorWidgetOfExactType<FluxerButton>()
    ?.label;

void main() {
  const MatchCheckRowId output = MatchCheckRowId.output;
  const MatchCheckRowId selfAudio = MatchCheckRowId.selfAudio;

  testWidgets('each status has its word and an icon of its own shape', (
    WidgetTester tester,
  ) async {
    final _Screen screen = await _Screen.open(tester, _troubled);
    final Map<MatchCheckRowId, (String, PhosphorIconData)> expected =
        <MatchCheckRowId, (String, PhosphorIconData)>{
          MatchCheckRowId.microphone: ('OK', PhosphorIconsFill.checkCircle),
          MatchCheckRowId.micLevel: ("Can't tell", PhosphorIconsBold.question),
          output: ("Can't tell", PhosphorIconsBold.question),
          selfAudio: ('Needs attention', PhosphorIconsFill.warning),
        };
    for (final MapEntry<MatchCheckRowId, (String, PhosphorIconData)>(
          key: MatchCheckRowId id,
          value: (String, PhosphorIconData) shown,
        )
        in expected.entries) {
      expect(screen.inRow(id, shown.$1), findsOneWidget);
      final PhosphorIcon icon = tester.widget<PhosphorIcon>(
        find
            .descendant(of: screen.row(id), matching: find.byType(PhosphorIcon))
            .first,
      );
      expect(icon.icon, shown.$2);
    }
    // No key, muted, reconnecting; notifications and Game mode count apart.
    expect(find.text('3 things to fix'), findsOneWidget);
    expect(find.text('2 alert settings to look at'), findsOneWidget);
  });

  testWidgets('a row has at most one button', (WidgetTester tester) async {
    final _Screen screen = await _Screen.open(tester, _troubled);
    for (final MatchCheckRowId id in MatchCheckRowId.values) {
      expect(
        find
            .descendant(of: screen.row(id), matching: find.byType(FluxerButton))
            .evaluate()
            .length,
        lessThanOrEqualTo(1),
        reason: id.name,
      );
    }
  });

  testWidgets('the test sound asks, and takes yes or no', (
    WidgetTester tester,
  ) async {
    final _Screen screen = await _Screen.open(tester, _quiet);
    await screen.tap(output, 'Play test sound');
    expect(screen.inRow(output, 'Did you hear it?'), findsOneWidget);
    for (final String label in <String>['Yes', 'No', 'Play again']) {
      expect(screen.button(output, label), findsOneWidget);
    }
    await screen.tap(output, 'No');
    expect(screen.inRow(output, 'Needs attention'), findsOneWidget);
    expect(screen.button(output, 'Open audio settings'), findsOneWidget);
    expect(screen.bench.announcements, hasLength(1));
    expect(
      screen.bench.announcements.single,
      startsWith('Sound: Needs attention.'),
    );
  });

  group('the microphone test', () {
    testWidgets('its words follow it and it speaks once', (
      WidgetTester tester,
    ) async {
      final _Screen screen = await _Screen.open(tester, _quiet);
      const MatchCheckRowId level = MatchCheckRowId.micLevel;
      screen.micTest
        ..start()
        ..open();
      await tester.pump();
      expect(
        screen.inRow(level, 'Listening. Speak as you would in a match.'),
        findsOneWidget,
      );
      expect(screen.bench.announcements, isEmpty);
      // The controller reads its clock from the zone, so real samples need
      // fake time; the warm-up is over after half a second.
      await tester.pump(const Duration(milliseconds: 600));
      for (final double value in <double>[0.1, 0.5, 0.5, 0.5, 0.5]) {
        screen.micTest.level(value);
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(screen.inRow(level, 'We hear you.'), findsOneWidget);
      expect(screen.inRow(level, 'OK'), findsOneWidget);
      expect(screen.bench.announcements, <String>[
        'Microphone level: OK. We hear you.',
      ]);
    });

    testWidgets('is not built in a call', (WidgetTester tester) async {
      final _Screen screen = await _Screen.open(
        tester,
        _inCall,
        fakes: MatchCheckFakes(session: kJoiningVoice),
      );
      expect(screen.bench.micTests, isEmpty);
      expect(find.byType(FakeMicTestSection), findsNothing);
      expect(screen.row(MatchCheckRowId.micLevel), findsOneWidget);
    });

    testWidgets('goes away when a call starts', (WidgetTester tester) async {
      final _Screen screen = await _Screen.open(tester, _quiet);
      final FakeMicTest test = screen.micTest
        ..start()
        ..open();
      screen.bench.fakes.voice.current = kJoiningVoice;
      screen.inputs = _inCall;
      await tester.pumpAndSettle();
      expect(test.active, isFalse);
      expect(find.byType(FakeMicTestSection), findsNothing);
    });

    testWidgets('stops when the window is hidden, without a frame', (
      WidgetTester tester,
    ) async {
      final _Screen screen = await _Screen.open(tester, _quiet);
      final FakeMicTest test = screen.micTest
        ..start()
        ..open();
      await tester.pump();
      // What a hidden window does: no frame is drawn any more.
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      addTearDown(() {
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.inactive,
        );
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
      });
      expect(tester.binding.framesEnabled, isFalse);
      screen.container.read(screen.bench.fakes.attention.notifier).value =
          WindowAttention.hidden;
      await tester.idle();
      await tester.binding.delayed(const Duration(milliseconds: 1));
      expect(test.active, isFalse);
    });

    testWidgets('stops when the check closes', (WidgetTester tester) async {
      final _Screen screen = await _Screen.open(tester, _quiet);
      final FakeMicTest test = screen.micTest
        ..start()
        ..open();
      await tester.pump();
      await tester.tap(find.widgetWithText(FluxerButton, 'Close'));
      await tester.pumpAndSettle();
      expect(test.active, isFalse);
      expect(screen.isOpen, isFalse);
      expect(await screen.result, isNull);
    });
  });

  group('buttons', () {
    testWidgets('a settings button closes the check with its page', (
      WidgetTester tester,
    ) async {
      final _Screen screen = await _Screen.open(tester, _troubled);
      await screen.tap(MatchCheckRowId.inputMode, 'Choose a key');
      expect(screen.isOpen, isFalse);
      expect(
        await screen.result,
        matchCheckTargetFor(MatchCheckAction.openInputMode),
      );
    });

    testWidgets('a failure is told under its row', (WidgetTester tester) async {
      final _Screen screen = await _Screen.open(tester, _troubled);
      screen.bench.fakes.actions.answer = (_) async =>
          MatchCheckActionResult.failed;
      await screen.tap(selfAudio, 'Unmute');
      expect(
        screen.inRow(selfAudio, "That didn't work. Try again."),
        findsOneWidget,
      );
    });

    testWidgets('only what the player did is spoken', (
      WidgetTester tester,
    ) async {
      final _Screen screen = await _Screen.open(tester, _troubled);
      screen.inputs = _quiet;
      await tester.pumpAndSettle();
      expect(screen.bench.announcements, isEmpty);

      screen.inputs = _troubled;
      await tester.pumpAndSettle();
      await screen.tap(selfAudio, 'Unmute');
      expect(screen.bench.announcements, isEmpty);
      screen.inputs = _quiet;
      await tester.pumpAndSettle();
      expect(screen.bench.announcements, <String>[
        "Mute and deafen: OK. You aren't muted or deafened.",
      ]);
    });

    testWidgets('Check again reads everything again', (
      WidgetTester tester,
    ) async {
      final _Screen screen = await _Screen.open(tester, _quiet);
      expect(screen.bench.fakes.permissionReads, 1);
      await tester.tap(find.widgetWithText(FluxerButton, 'Check again'));
      await tester.pumpAndSettle();
      expect(screen.bench.fakes.permissionReads, 2);
      expect(screen.bench.fakes.devices.refreshes, 2);
    });
  });

  group('keyboard', () {
    testWidgets('starts on the first problem and goes top to bottom', (
      WidgetTester tester,
    ) async {
      await _Screen.open(tester, _troubled);
      expect(_focusedLabel(), 'Choose a key');
      final List<String?> order = <String?>[];
      for (int i = 0; i < 4; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
        order.add(_focusedLabel());
      }
      expect(order, <String>[
        'Unmute',
        'Try now',
        'Open Game mode',
        'Turn on notifications',
      ]);
    });

    testWidgets('starts on Close when nothing needs fixing', (
      WidgetTester tester,
    ) async {
      await _Screen.open(tester, _quiet);
      expect(_focusedLabel(), 'Close');
    });

    testWidgets('stays on the row whose button changes or goes', (
      WidgetTester tester,
    ) async {
      final _Screen screen = await _Screen.open(tester, _troubled);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(_focusedLabel(), 'Unmute');
      final Completer<MatchCheckActionResult> work =
          Completer<MatchCheckActionResult>();
      screen.bench.fakes.actions.answer = (_) => work.future;
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(screen.bench.fakes.actions.runs, <MatchCheckAction>[
        MatchCheckAction.unmute,
      ]);

      // The action works and its button goes away.
      screen.inputs = const MatchCheckInputs(
        platform: TargetPlatform.windows,
        inputDevices: _devices,
        outputDevices: _devices,
        transmitMode: TransmitMode.pushToTalkNoKey,
        gateway: GatewayState.reconnecting,
        notificationsEnabled: false,
      );
      work.complete(MatchCheckActionResult.done);
      await tester.pumpAndSettle();
      expect(screen.button(selfAudio, 'Unmute'), findsNothing);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(_focusedLabel(), 'Try now');
    });

    testWidgets('moves to the first answer after the test sound', (
      WidgetTester tester,
    ) async {
      final _Screen screen = await _Screen.open(tester, _quiet);
      final FocusNode play = Focus.of(
        tester.element(
          find.descendant(
            of: screen.button(output, 'Play test sound'),
            matching: find.text('Play test sound'),
          ),
        ),
      )..requestFocus();
      await tester.pump();
      expect(play.hasFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(_focusedLabel(), 'Yes');
    });

    testWidgets('Escape closes', (WidgetTester tester) async {
      final _Screen screen = await _Screen.open(tester, _troubled);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(screen.isOpen, isFalse);
      expect(await screen.result, isNull);
    });
  });

  testWidgets('a screen reader gets one stop per row and its button', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await _Screen.open(tester, _troubled);
    expect(
      find.bySemanticsLabel('Mute and deafen: Needs attention. You are muted.'),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel('Unmute'), findsOneWidget);
    // The words inside the row are not read a second time.
    expect(find.bySemanticsLabel('You are muted.'), findsNothing);
    handle.dispose();
  });

  testWidgets('a wide row has its button beside, a narrow one below', (
    WidgetTester tester,
  ) async {
    final _Screen wide = await _Screen.open(tester, _troubled);
    final Finder reason = wide.inRow(selfAudio, 'You are muted.');
    expect(
      tester.getTopLeft(wide.button(selfAudio, 'Unmute')).dy,
      lessThan(tester.getBottomLeft(reason).dy),
    );
    tester.view.physicalSize = const Size(400, 900);
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(wide.button(selfAudio, 'Unmute')).dy,
      greaterThanOrEqualTo(tester.getBottomLeft(reason).dy),
    );
    expect(tester.takeException(), isNull);
  });

  for (final (String name, MatchCheckInputs inputs)
      in <(String, MatchCheckInputs)>[
        ('with problems', _troubled),
        ('in a call', _inCall),
      ]) {
    testWidgets('fits 400x420 at 150% text $name', (WidgetTester tester) async {
      final _Screen screen = await _Screen.open(
        tester,
        inputs,
        size: const Size(400, 420),
        textScale: 1.5,
      );
      expect(tester.takeException(), isNull);
      for (final MatchCheckRowId id in MatchCheckRowId.values) {
        await tester.ensureVisible(screen.row(id));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: id.name);
      }
      await screen.tap(output, 'Play test sound');
      expect(tester.takeException(), isNull);
      expect(screen.button(output, 'Play again'), findsOneWidget);
    });
  }
}
