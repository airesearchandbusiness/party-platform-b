import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/play_times/play_reminder_presenter.dart';
import 'package:fluxer_app/party/play_times/play_reminder_store.dart';
import 'package:fluxer_app/party/play_times/play_times_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';

import '../../helpers/test_l10n.dart';
import 'support/play_times_app.dart';
import 'support/play_times_support.dart';

final int _tonight = unixOf(2026, 7, 15, 19);

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  int reminders = 0,
  bool supported = true,
  Size size = const Size(1000, 800),
  double textScale = 1,
  List<Override> overrides = const <Override>[],
}) async {
  setTestWindow(tester, size: size, textScale: textScale);
  final ProviderContainer container = await pumpPlayTimes(
    tester,
    SingleChildScrollView(
      child: Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? _) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: kPlayTimesSettingsEntry.builder(context, ref),
        ),
      ),
    ),
    clock: FakeClock(kTestNow),
    supported: supported,
    overrides: overrides,
  );
  for (int i = 0; i < reminders; i++) {
    container
        .read(playRemindersProvider.notifier)
        .add(
          testReminder(
            targetUnix: _tonight + i * 3600,
            messageId: 'm$i',
            channelLabel: '#room$i',
          ),
          userId: 'a',
        );
  }
  await tester.pumpAndSettle();
  return container;
}

final Finder _cancel = find.widgetWithText(
  FluxerButton,
  testL10n.partyReminderCancel,
);

/// The nearest button or switch that has the keyboard.
Widget? _focused() {
  final BuildContext? context = FocusManager.instance.primaryFocus?.context;
  return context?.findAncestorWidgetOfExactType<FluxerButton>() ??
      context?.findAncestorWidgetOfExactType<FluxerSettingsSwitchItem>();
}

void main() {
  test('is on the page, and on by default', () {
    expect(partyGamingSettingsRegistry, contains(kPlayTimesSettingsEntry));
    expect(kPlayTimeSuggestions.defaultValue, isTrue);
  });

  testWidgets('phones get the switch and are told where reminders are', (
    WidgetTester tester,
  ) async {
    await _pump(tester, supported: false);
    expect(find.text(testL10n.partyPlayTimeSuggestionsLabel), findsOneWidget);
    expect(find.text(testL10n.partyReminderListDesktopOnly), findsOneWidget);
    expect(find.text(testL10n.partyReminderListTitle), findsNothing);
  });

  testWidgets('the switch, and an empty list', (WidgetTester tester) async {
    final ProviderContainer container = await _pump(tester);
    expect(find.text(testL10n.partyReminderListEmpty), findsOneWidget);
    await tester.tap(find.text(testL10n.partyPlayTimeSuggestionsLabel));
    await tester.pumpAndSettle();
    expect(container.read(partySettingProvider(kPlayTimeSuggestions)), isFalse);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('cancelling keeps the keyboard in the list', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ProviderContainer container = await _pump(tester, reminders: 3);
    expect(_cancel, findsNWidgets(3));
    expect(
      find.bySemanticsLabel(
        RegExp(r'^Cancel reminder for Wednesday, July 15, 2026.*21:00$'),
      ),
      findsOneWidget,
    );
    semantics.dispose();

    await tester.tap(_cancel.at(1));
    await tester.pumpAndSettle();
    expect(find.text('#room1'), findsNothing);
    expect(_focused(), tester.widget(_cancel.at(1)), reason: 'the next row');
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('#room2'), findsNothing);
    expect(_focused(), tester.widget(_cancel), reason: 'the row above');
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(container.read(playRemindersProvider), isEmpty);
    expect(_focused(), isA<FluxerSettingsSwitchItem>());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('Cancel all is there for two or more', (
    WidgetTester tester,
  ) async {
    final Finder all = find.text(testL10n.partyReminderCancelAll);
    final ProviderContainer container = await _pump(tester, reminders: 2);
    await tester.tap(all);
    await tester.pumpAndSettle();
    expect(container.read(playRemindersProvider), isEmpty);
    expect(all, findsNothing);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('hides names while streaming, and opens the message', (
    WidgetTester tester,
  ) async {
    final List<String> opened = <String>[];
    final ProviderContainer container = await _pump(
      tester,
      reminders: 1,
      overrides: <Override>[
        playReminderOpenPathProvider.overrideWithValue(opened.add),
      ],
    );
    expect(find.text('#room0'), findsOneWidget);
    await tester.runAsync(
      () => container
          .read(streamerModeProvider.notifier)
          .setManualEnabled(value: true),
    );
    await tester.pumpAndSettle();
    expect(find.text('#room0'), findsNothing);
    await tester.tap(find.text(testL10n.partyReminderShowMessage));
    expect(opened, <String>['/channels/g1/c1/m0']);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('fits a narrow window with large text', (
    WidgetTester tester,
  ) async {
    await _pump(
      tester,
      reminders: 2,
      size: const Size(400, 420),
      textScale: 1.5,
    );
    expect(tester.takeException(), isNull);
    await tester.pump(const Duration(seconds: 1));
  });
}
