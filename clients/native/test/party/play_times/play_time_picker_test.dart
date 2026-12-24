import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/play_times/play_time_picker.dart';

import '../../helpers/test_l10n.dart';
import 'support/play_times_app.dart';
import 'support/play_times_support.dart';

/// Opens the picker from a focused button and records what it returns.
class _Opener extends StatefulWidget {
  const _Opener({required this.results, this.initialUnix});

  final List<int?> results;
  final int? initialUnix;

  @override
  State<_Opener> createState() => _OpenerState();
}

class _OpenerState extends State<_Opener> {
  @override
  Widget build(BuildContext context) => TextButton(
    autofocus: true,
    onPressed: () async => widget.results.add(
      await showPlayTimePicker(context, initialUnix: widget.initialUnix),
    ),
    child: const Text('open'),
  );
}

Future<List<int?>> _open(
  WidgetTester tester, {
  required FakeClock clock,
  int? initialUnix,
  bool use12Hour = false,
  bool touch = false,
  bool reducedMotion = true,
  TextDirection textDirection = TextDirection.ltr,
}) async {
  final List<int?> results = <int?>[];
  await pumpPlayTimes(
    tester,
    _Opener(results: results, initialUnix: initialUnix),
    clock: clock,
    use12Hour: use12Hour,
    touch: touch,
    reducedMotion: reducedMotion,
    textDirection: textDirection,
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return results;
}

final Finder _insert = find.widgetWithText(
  FluxerButton,
  testL10n.partyPlayTimeInsertButton,
);

bool _canInsert(WidgetTester tester) =>
    tester.widget<FluxerButton>(_insert).onPressed != null;

/// Lets the pause pass after which the window comments on the text.
Future<void> _settle(WidgetTester tester) async {
  await tester.pump(kPlayTimePickerSettleDelay);
  await tester.pumpAndSettle();
}

Finder _choice(String label) => find.widgetWithText(FluxerButton, label);

void main() {
  late FakeClock clock;
  setUp(() => clock = FakeClock(kTestNow));

  testWidgets('a quick choice, then Insert', (WidgetTester tester) async {
    setTestWindow(tester);
    final List<int?> results = await _open(tester, clock: clock);
    expect(_canInsert(tester), isFalse);
    await tester.tap(_choice('Tonight, 20:00'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Wednesday, July 15, 2026'), findsOneWidget);
    expect(find.text(testL10n.partyPlayTimeEveryoneSees), findsOneWidget);
    await tester.tap(_insert);
    await tester.pumpAndSettle();
    expect(results, <int?>[unixOf(2026, 7, 15, 18)]);
  });

  testWidgets('with the keyboard only', (WidgetTester tester) async {
    setTestWindow(tester);
    final List<int?> results = await _open(tester, clock: clock);
    // The time field has the focus.
    tester.testTextInput.enterText('9');
    await _settle(tester);
    expect(find.text(testL10n.partyPlayTimeErrorAmbiguous), findsOneWidget);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(results, isEmpty, reason: 'Enter does nothing without a time');

    tester.testTextInput.enterText('21:30');
    await tester.pumpAndSettle();
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(results, <int?>[unixOf(2026, 7, 15, 19, 30)]);
    // Focus goes back to where the picker was opened from.
    expect(
      FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<TextButton>(),
      isNotNull,
    );
  });

  testWidgets('Escape closes without a time', (WidgetTester tester) async {
    setTestWindow(tester);
    final List<int?> results = await _open(tester, clock: clock);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(results, <int?>[null]);
  });

  testWidgets('another day, and the errors in words', (
    WidgetTester tester,
  ) async {
    setTestWindow(tester);
    final List<int?> results = await _open(tester, clock: clock);
    await tester.enterText(find.byType(TextField), 'nine');
    await _settle(tester);
    expect(find.text('Type a time such as 21:30.'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '13:00');
    await _settle(tester);
    expect(find.text(testL10n.partyPlayTimeErrorPast), findsOneWidget);
    expect(_canInsert(tester), isFalse);

    await tester.tap(find.text(testL10n.partyPlayTimeToday));
    await tester.pumpAndSettle();
    await tester.tap(find.text(testL10n.partyPlayTimeTomorrow).last);
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partyPlayTimeErrorPast), findsNothing);
    await tester.tap(_insert);
    await tester.pumpAndSettle();
    expect(results, <int?>[unixOf(2026, 7, 16, 11)]);
  });

  testWidgets('12 hour players see and type am and pm', (
    WidgetTester tester,
  ) async {
    setTestWindow(tester);
    final List<int?> results = await _open(
      tester,
      clock: clock,
      use12Hour: true,
    );
    expect(find.text('For example 9:30 PM'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '9pm');
    await tester.pumpAndSettle();
    await tester.tap(_insert);
    await tester.pumpAndSettle();
    expect(results, <int?>[unixOf(2026, 7, 15, 19)]);
  });

  testWidgets('12 hour players are asked which 9:30 they mean', (
    WidgetTester tester,
  ) async {
    setTestWindow(tester);
    final List<int?> results = await _open(
      tester,
      clock: clock,
      use12Hour: true,
    );
    tester.testTextInput.enterText('9:30');
    await tester.pumpAndSettle();
    expect(_canInsert(tester), isFalse);
    // Enter does not wait for the pause to say what is missing.
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(results, isEmpty);
    expect(find.text(testL10n.partyPlayTimeErrorAmbiguous), findsOneWidget);
  });

  for (final bool use12Hour in <bool>[true, false]) {
    testWidgets('the keyboard has what the hint asks for, 12h $use12Hour', (
      WidgetTester tester,
    ) async {
      setTestWindow(tester);
      await _open(tester, clock: clock, use12Hour: use12Hour);
      expect(
        tester.widget<TextField>(find.byType(TextField)).keyboardType,
        use12Hour ? TextInputType.text : TextInputType.datetime,
      );
    });
  }

  for (final (bool use12Hour, List<String> steps) in <(bool, List<String>)>[
    (false, <String>['2', '21', '21:', '21:3', '21:30']),
    (true, <String>['9', '9:', '9:3', '9:30', '9:30 ', '9:30 P', '9:30 PM']),
  ]) {
    testWidgets('typing ${steps.last} shows no error and moves nothing', (
      WidgetTester tester,
    ) async {
      setTestWindow(tester);
      final SemanticsHandle semantics = tester.ensureSemantics();
      await _open(tester, clock: clock, use12Hour: use12Hour);
      final double top = tester.getTopLeft(_insert).dy;
      final Finder live = find.bySemanticsLabel(
        RegExp('${testL10n.partyPlayTimeEveryoneSees}\$'),
      );
      for (final String step in steps) {
        tester.testTextInput.enterText(step);
        await tester.pump();
        await tester.pump();
        expect(
          tester.widget<FluxerInput>(find.byType(FluxerInput)).errorText,
          isNull,
          reason: step,
        );
        expect(tester.getTopLeft(_insert).dy, top, reason: step);
        expect(live, findsNothing, reason: 'nothing is read out at "$step"');
      }
      expect(_canInsert(tester), isTrue, reason: 'without waiting');
      await _settle(tester);
      expect(live, findsOneWidget);
      expect(tester.getTopLeft(_insert).dy, top);

      tester.testTextInput.enterText('nine');
      await _settle(tester);
      expect(
        tester.widget<FluxerInput>(find.byType(FluxerInput)).errorText,
        isNotNull,
      );
      expect(tester.getTopLeft(_insert).dy, top, reason: 'in the same room');
      semantics.dispose();
    });
  }

  testWidgets('leaving the field shows the error without a pause', (
    WidgetTester tester,
  ) async {
    setTestWindow(tester);
    await _open(tester, clock: clock);
    tester.testTextInput.enterText('nine');
    await tester.pumpAndSettle();
    expect(find.text('Type a time such as 21:30.'), findsNothing);
    FocusManager.instance.primaryFocus!.unfocus();
    await tester.pumpAndSettle();
    expect(find.text('Type a time such as 21:30.'), findsOneWidget);
  });

  testWidgets('a time found in the text is preselected', (
    WidgetTester tester,
  ) async {
    setTestWindow(tester);
    final int unix = unixOf(2026, 7, 17, 18, 30);
    final List<int?> results = await _open(
      tester,
      clock: clock,
      initialUnix: unix,
    );
    expect(find.text('20:30'), findsOneWidget);
    expect(_canInsert(tester), isTrue);
    await tester.tap(_insert);
    await tester.pumpAndSettle();
    expect(results, <int?>[unix]);
  });

  testWidgets('the second of two equal times is kept', (
    WidgetTester tester,
  ) async {
    setTestWindow(tester);
    // 02:30 the first time; in an hour it is 02:30 again.
    clock.time = DateTime.utc(2026, 10, 25, 0, 30);
    final List<int?> results = await _open(tester, clock: clock);
    await tester.tap(_choice(testL10n.partyPlayTimeInHours(1)));
    await tester.pumpAndSettle();
    await tester.tap(_insert);
    await tester.pumpAndSettle();
    expect(results, <int?>[unixOf(2026, 10, 25, 1, 30)]);
  });

  testWidgets('a time the clocks skip is explained and moved on', (
    WidgetTester tester,
  ) async {
    setTestWindow(tester);
    clock.time = DateTime.utc(2026, 3, 28, 23, 30); // 00:30 on the day.
    final List<int?> results = await _open(tester, clock: clock);
    await tester.enterText(find.byType(TextField), '02:30');
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partyPlayTimeShifted('03:30')), findsOneWidget);
    await tester.tap(_insert);
    await tester.pumpAndSettle();
    expect(results, <int?>[unixOf(2026, 3, 29, 1, 30)]);
  });

  testWidgets('a time that passes while the window is open is refused', (
    WidgetTester tester,
  ) async {
    setTestWindow(tester);
    final List<int?> results = await _open(tester, clock: clock);
    await tester.enterText(find.byType(TextField), '14:01');
    await tester.pumpAndSettle();
    expect(_canInsert(tester), isTrue);
    // Pressed before the next refresh.
    clock.advance(const Duration(minutes: 2));
    await tester.tap(_insert);
    await tester.pumpAndSettle();
    expect(results, isEmpty);
    expect(find.text(testL10n.partyPlayTimeErrorPast), findsOneWidget);

    await tester.enterText(find.byType(TextField), '14:03');
    await tester.pumpAndSettle();
    clock.advance(const Duration(minutes: 2));
    await tester.pump(kPlayTimePickerRefresh);
    await tester.pump();
    expect(_canInsert(tester), isFalse, reason: 'the refresh noticed');
  });

  testWidgets('screen readers hear the choice and the result', (
    WidgetTester tester,
  ) async {
    setTestWindow(tester);
    final SemanticsHandle semantics = tester.ensureSemantics();
    await _open(tester, clock: clock);
    await tester.tap(_choice('Tonight, 20:00'));
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(find.bySemanticsLabel('Tonight, 20:00')),
      isSemantics(isButton: true, isSelected: true),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Tomorrow, 20:00')),
      isSemantics(isButton: true, isSelected: false),
    );
    final Finder preview = find.bySemanticsLabel(
      RegExp('${testL10n.partyPlayTimeEveryoneSees}\$'),
    );
    expect(tester.getSemantics(preview), isSemantics(isLiveRegion: true));
    final String spoken = tester.getSemantics(preview).label;
    clock.advance(const Duration(minutes: 5));
    await tester.pump(kPlayTimePickerRefresh);
    expect(
      tester.getSemantics(preview).label,
      spoken,
      reason: 'no announcement for the time going by',
    );
    semantics.dispose();
  });

  for (final (Size size, double scale, bool touch, TextDirection direction)
      in <(Size, double, bool, TextDirection)>[
        (const Size(400, 420), 1, false, TextDirection.ltr),
        (const Size(400, 420), 1.5, false, TextDirection.ltr),
        (const Size(400, 420), 1.5, false, TextDirection.rtl),
        (const Size(400, 420), 1.5, true, TextDirection.ltr),
        (const Size(700, 420), 1, false, TextDirection.ltr),
        (const Size(700, 420), 1.5, false, TextDirection.ltr),
        (const Size(700, 420), 1.5, true, TextDirection.ltr),
      ]) {
    testWidgets('fits $size at ${scale}x, touch $touch, ${direction.name}', (
      WidgetTester tester,
    ) async {
      setTestWindow(tester, size: size, textScale: scale);
      final List<int?> results = await _open(
        tester,
        clock: clock,
        touch: touch,
        textDirection: direction,
        initialUnix: unixOf(2026, 7, 17, 18, 30),
      );
      expect(tester.takeException(), isNull);
      expect(_insert.hitTestable(), findsOneWidget);
      await tester.tap(_insert);
      await tester.pumpAndSettle();
      expect(results, <int?>[unixOf(2026, 7, 17, 18, 30)]);
    });
  }

  testWidgets('Insert stays above a phone keyboard', (
    WidgetTester tester,
  ) async {
    setTestWindow(tester, size: const Size(400, 800));
    tester.view.viewInsets = const FakeViewPadding(bottom: 380);
    await _open(
      tester,
      clock: clock,
      touch: true,
      initialUnix: unixOf(2026, 7, 17, 18, 30),
    );
    expect(tester.takeException(), isNull);
    expect(tester.getRect(_insert).bottom, lessThanOrEqualTo(420));
  });

  testWidgets('closing leaves no timer behind', (WidgetTester tester) async {
    setTestWindow(tester);
    await _open(tester, clock: clock, reducedMotion: false);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    // The test framework fails the test if a timer is still pending.
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
