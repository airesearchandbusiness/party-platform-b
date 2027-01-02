import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/presentation/keybind_recorder.dart';
import 'package:fluxer_app/features/input/providers/keyboard_mode_provider.dart';
import 'package:fluxer_app/features/ui/focus_ring/fluxer_focus_ring.dart';
import 'package:fluxer_app/l10n/fluxer_localizations_delegates.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Widget _buildTestApp(Widget child) {
  final colorTheme = buildDarkColorTheme();
  return MaterialApp(
    theme: buildFluxerTheme(
      colorTheme: colorTheme,
      textTheme: FluxerTextTheme.fromColors(colorTheme),
      layoutTheme: FluxerLayoutTheme.scaled(),
    ),
    localizationsDelegates: fluxerLocalizationsDelegates,
    supportedLocales: FluxerLocalizations.supportedLocales,
    home: Scaffold(body: Center(child: child)),
  );
}

Future<List<StoredKeybindCombo>> _pumpRecorder(WidgetTester tester) async {
  final List<StoredKeybindCombo> recorded = <StoredKeybindCombo>[];
  await tester.pumpWidget(
    _buildTestApp(
      KeybindRecorder(
        combo: const StoredKeybindCombo(global: true, enabled: true),
        onChanged: recorded.add,
      ),
    ),
  );
  await tester.tap(find.byType(KeybindRecorder));
  await tester.pump();
  expect(KeybindRecorder.isRecording, isTrue);
  return recorded;
}

void main() {
  testWidgets('records a mouse side button while recording', (tester) async {
    final List<StoredKeybindCombo> recorded = await _pumpRecorder(tester);

    final TestGesture gesture = await tester.startGesture(
      tester.getTopLeft(find.byType(Scaffold)) + const Offset(5, 5),
      kind: PointerDeviceKind.mouse,
      buttons: kBackMouseButton,
    );
    await gesture.up();
    await tester.pump();

    expect(recorded, hasLength(1));
    expect(recorded.single.mouseButton, 3);
    expect(recorded.single.global, isTrue);
    expect(recorded.single.hasTriggerInput, isTrue);
    expect(KeybindRecorder.isRecording, isFalse);
  });

  testWidgets('shows a localized label for a mouse binding', (tester) async {
    await tester.pumpWidget(
      _buildTestApp(
        KeybindRecorder(
          combo: const StoredKeybindCombo(mouseButton: 4),
          onChanged: (_) {},
        ),
      ),
    );

    expect(find.text('Mouse forward button'), findsOneWidget);
  });

  testWidgets('left click does not become a keybind', (tester) async {
    final List<StoredKeybindCombo> recorded = await _pumpRecorder(tester);

    final TestGesture gesture = await tester.startGesture(
      tester.getTopLeft(find.byType(Scaffold)) + const Offset(5, 5),
      kind: PointerDeviceKind.mouse,
    );
    await gesture.up();
    await tester.pump();

    expect(recorded, isEmpty);
  });

  group('with the keyboard only', () {
    final Finder recorder = find.byType(KeybindRecorder);
    FocusNode fieldFocus(WidgetTester tester) => Focus.of(
      tester.element(
        find.descendant(of: recorder, matching: find.byType(Text)).first,
      ),
    );

    Future<List<StoredKeybindCombo>> pump(
      WidgetTester tester, {
      bool enabled = true,
    }) async {
      final List<StoredKeybindCombo> recorded = <StoredKeybindCombo>[];
      await tester.pumpWidget(
        ProviderScope(
          child: _buildTestApp(
            KeybindRecorder(
              combo: const StoredKeybindCombo(global: true, enabled: true),
              onChanged: recorded.add,
              enabled: enabled,
            ),
          ),
        ),
      );
      ProviderScope.containerOf(
        tester.element(recorder),
      ).read(keyboardModeProvider.notifier).enter();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      return recorded;
    }

    bool ring(WidgetTester tester) => tester
        .widget<FluxerFocusRing>(
          find.descendant(of: recorder, matching: find.byType(FluxerFocusRing)),
        )
        .focused;

    for (final LogicalKeyboardKey start in <LogicalKeyboardKey>[
      LogicalKeyboardKey.enter,
      LogicalKeyboardKey.numpadEnter,
      LogicalKeyboardKey.space,
    ]) {
      testWidgets('${start.keyLabel} starts, and focus stays', (tester) async {
        final List<StoredKeybindCombo> recorded = await pump(tester);
        expect(fieldFocus(tester).hasPrimaryFocus, isTrue);
        expect(ring(tester), isTrue);

        await tester.sendKeyDownEvent(start);
        await tester.sendKeyRepeatEvent(start);
        await tester.sendKeyUpEvent(start);
        await tester.pump();
        expect(KeybindRecorder.isRecording, isTrue);
        expect(recorded, isEmpty);

        await tester.sendKeyEvent(LogicalKeyboardKey.f8);
        await tester.pump();
        expect(KeybindRecorder.isRecording, isFalse);
        expect(recorded.single.key, 'F8');
        expect(fieldFocus(tester).hasPrimaryFocus, isTrue);
      });
    }

    testWidgets('Enter can be recorded and does not start again', (
      tester,
    ) async {
      final List<StoredKeybindCombo> recorded = await pump(tester);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(recorded.single.key, 'Enter');
      expect(KeybindRecorder.isRecording, isFalse);
    });

    testWidgets('Escape cancels and keeps the focus', (tester) async {
      final List<StoredKeybindCombo> recorded = await pump(tester);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      expect(KeybindRecorder.isRecording, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      expect(KeybindRecorder.isRecording, isFalse);
      expect(recorded, isEmpty);
      expect(fieldFocus(tester).hasPrimaryFocus, isTrue);
    });

    testWidgets('a modifier with Enter does not start', (tester) async {
      await pump(tester);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      expect(KeybindRecorder.isRecording, isFalse);
    });

    testWidgets('a disabled field is skipped', (tester) async {
      await pump(tester, enabled: false);
      expect(fieldFocus(tester).hasFocus, isFalse);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      expect(KeybindRecorder.isRecording, isFalse);
    });

    testWidgets('after a click the focus is given up, as before', (
      tester,
    ) async {
      await pump(tester);
      await tester.tap(recorder);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.f8);
      await tester.pump();
      expect(fieldFocus(tester).hasFocus, isFalse);
    });
  });
}
