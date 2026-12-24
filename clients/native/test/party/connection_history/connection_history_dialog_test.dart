import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/audio_devices/device_change_plan.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';
import 'package:fluxer_app/party/connection_history/connection_history_binding.dart';
import 'package:fluxer_app/party/connection_history/connection_history_dialog.dart';
import 'package:fluxer_app/party/connection_history/connection_history_provider.dart';
import 'package:fluxer_app/party/connection_history/connection_history_setting.dart';
import 'package:fluxer_app/party/connection_history/connection_history_strip.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

import '../../helpers/test_l10n.dart';
import 'support/history_app.dart';
import 'support/history_fakes.dart';

/// Records what is copied; with [fails] the clipboard is busy.
List<String> _mockClipboard(WidgetTester tester, {bool fails = false}) {
  final List<String> copied = <String>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (MethodCall call) async {
      if (call.method == 'Clipboard.setData') {
        if (fails) {
          throw PlatformException(code: 'busy');
        }
        copied.add(
          (call.arguments as Map<Object?, Object?>)['text']! as String,
        );
      }
      return null;
    },
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    ),
  );
  return copied;
}

List<FluxerToast> _toasts(ProviderContainer container) => <FluxerToast>[
  for (final ToastEntry entry in container.read(toastProvider)) entry.toast,
];

Future<void> _closeToasts(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 10));
  await tester.pumpAndSettle();
}

/// The widget that has the focus is inside [finder].
bool _focusIn(WidgetTester tester, Finder finder) {
  final BuildContext? focused =
      tester.binding.focusManager.primaryFocus?.context;
  if (focused == null) {
    return false;
  }
  final Set<Element> targets = finder.evaluate().toSet();
  bool found = targets.contains(focused);
  focused.visitAncestorElements((Element ancestor) {
    found = found || targets.contains(ancestor);
    return !found;
  });
  return found;
}

Future<void> _tabTo(WidgetTester tester, Finder finder) async {
  for (int i = 0; i < 25; i++) {
    if (_focusIn(tester, finder)) {
      return;
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
  }
  fail('Tab does not reach $finder');
}

final Finder _strip = find.byType(ConnectionHistoryStrip);

Finder _tappable(String label) => find.byWidgetPredicate(
  (Widget w) => w is FluxerTappable && w.semanticLabel == label,
);

void main() {
  testWidgets('says so before the first call', (WidgetTester tester) async {
    await openHistory(tester, history: FixedHistory(const <CallHistory>[]));
    expect(find.textContaining('No calls yet.'), findsOneWidget);
    expect(find.text(testL10n.partyConnectionHistoryCopy), findsNothing);
    expect(find.text(testL10n.partyConnectionHistoryClear), findsNothing);
  });

  testWidgets('says so when the history is off', (WidgetTester tester) async {
    final ProviderContainer container = await openHistory(
      tester,
      history: FixedHistory(<CallHistory>[richCall()]),
    );
    container
        .read(partySettingProvider(kPartyConnectionHistory).notifier)
        .set(false);
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partyConnectionHistoryOff), findsOneWidget);
    expect(find.byType(ConnectionHistoryStrip), findsNothing);
  });

  testWidgets('shows the verdict, the timeline, the peaks and what happened', (
    WidgetTester tester,
  ) async {
    final FixedHistory history = FixedHistory(<CallHistory>[richCall()]);
    await openHistory(tester, history: history);
    expect(history.refreshes, 1);
    expect(find.textContaining('It was probably your connection'), findsOne);
    expect(find.text(testL10n.partyConnectionHistoryNote), findsOneWidget);
    expect(find.byType(ConnectionHistoryStrip), findsOneWidget);
    expect(find.byType(HistoryStateSwatch), findsNWidgets(6));
    expect(find.text('180 ms'), findsOneWidget);
    expect(find.text('8 %'), findsOneWidget);
    expect(find.text('22.0 ms'), findsOneWidget);
    expect(find.text('1 time, 1 s in total'), findsOneWidget);
    expect(find.textContaining('Headset disconnected'), findsOneWidget);
    expect(find.textContaining('Reconnected after 1 s'), findsOneWidget);
    expect(find.textContaining('Not measured, for example'), findsOneWidget);
    expect(
      find.text(
        testL10n.partyConnectionHistoryMeasuringOff(
          testL10n.partyLinkQualitySwitchLabel,
        ),
      ),
      findsNothing,
    );
  });

  testWidgets('a value that was not measured says so', (
    WidgetTester tester,
  ) async {
    await openHistory(
      tester,
      history: FixedHistory(<CallHistory>[callOf(startedAt: DateTime.now())]),
    );
    expect(
      find.text(testL10n.partyConnectionHistoryVerdictNotEnough),
      findsOneWidget,
    );
    // Round trip, loss and jitter, and the legend.
    expect(find.text('Not measured'), findsNWidgets(4));
    expect(find.text(testL10n.partyConnectionHistoryNote), findsNothing);
    expect(find.text(testL10n.partyConnectionHistoryMomentsNone), findsOne);
  });

  testWidgets('a direct call shows no timeline and no numbers', (
    WidgetTester tester,
  ) async {
    await openHistory(
      tester,
      history: FixedHistory(<CallHistory>[
        callOf(startedAt: DateTime.now(), direct: true),
      ]),
    );
    expect(find.text(testL10n.partyConnectionHistoryVerdictDirect), findsOne);
    expect(find.byType(ConnectionHistoryStrip), findsNothing);
    expect(find.text(testL10n.partyConnectionHistoryPeaksTitle), findsNothing);
  });

  testWidgets('says when measuring is switched off', (
    WidgetTester tester,
  ) async {
    await openHistory(
      tester,
      history: FixedHistory(<CallHistory>[richCall()]),
      overrides: <Override>[
        partyMeasuredLinkQualityEnabledProvider.overrideWithValue(false),
      ],
    );
    expect(
      find.textContaining('“Measure my voice connection” is off'),
      findsOneWidget,
    );
  });

  testWidgets('one call is open at a time, and opening one reads again', (
    WidgetTester tester,
  ) async {
    final FixedHistory history = FixedHistory(<CallHistory>[
      callOf(startedAt: DateTime.now()),
      richCall(ended: true, age: const Duration(minutes: 90)),
    ]);
    await openHistory(tester, history: history);
    expect(
      find.text(testL10n.partyConnectionHistoryVerdictNotEnough),
      findsOneWidget,
    );
    await tester.tap(find.text('Ended 1 h 30 min ago, lasted 40 min'));
    await tester.pumpAndSettle();
    expect(history.refreshes, 2);
    expect(
      find.text(testL10n.partyConnectionHistoryVerdictNotEnough),
      findsNothing,
    );
    expect(find.textContaining('It was probably your connection'), findsOne);
    expect(find.byType(ConnectionHistoryStrip), findsOneWidget);
  });

  testWidgets('the window can be changed and reads again', (
    WidgetTester tester,
  ) async {
    final FixedHistory history = FixedHistory(<CallHistory>[
      callOf(
        startedAt: DateTime.now(),
        elapsed: const Duration(hours: 1),
        slices: const <HistorySlice>[HistorySlice(index: 1, droppedMs: 9000)],
        recentSlices: const <HistorySlice>[
          HistorySlice(index: 335, measuredGoodMs: 300000),
        ],
        dropCount: 1,
      ),
    ]);
    await openHistory(tester, history: history);
    expect(find.text(testL10n.partyConnectionHistoryVerdictClean), findsOne);
    expect(find.text('5 min earlier'), findsOneWidget);
    await tester.tap(find.text(testL10n.partyConnectionHistoryWindowWhole));
    await tester.pumpAndSettle();
    expect(find.textContaining('was lost for 9 s'), findsOneWidget);
    expect(find.text('1 h 0 min earlier'), findsOneWidget);
    expect(history.refreshes, 2);
  });

  testWidgets('copies a report of the open call', (WidgetTester tester) async {
    final List<String> copied = _mockClipboard(tester);
    final FixedHistory history = FixedHistory(<CallHistory>[richCall()]);
    final ProviderContainer container = await openHistory(
      tester,
      history: history,
    );
    final Finder copy = find.text(testL10n.partyConnectionHistoryCopy);
    await tester.ensureVisible(copy);
    await tester.tap(copy);
    await tester.pump();
    expect(history.refreshes, 2);
    expect(copied.single, startsWith('My voice connection\nThis call, 40'));
    expect(copied.single, contains('Last 5 minutes'));
    expect(
      _toasts(container).single.message,
      testL10n.partyConnectionHistoryCopied,
    );
    await _closeToasts(tester);
  });

  testWidgets('copying is beside the open call, clearing after every call', (
    WidgetTester tester,
  ) async {
    await openHistory(
      tester,
      history: FixedHistory(<CallHistory>[
        richCall(),
        richCall(ended: true, age: const Duration(minutes: 90)),
      ]),
    );
    double top(String text) => tester.getTopLeft(find.text(text)).dy;
    const String earlier = 'Ended 1 h 30 min ago, lasted 40 min';
    final double copy = top(testL10n.partyConnectionHistoryCopy);
    expect(copy, greaterThan(top(testL10n.partyConnectionHistoryNote)));
    expect(copy, lessThan(tester.getTopLeft(_strip).dy));
    expect(top(earlier), greaterThan(tester.getTopLeft(_strip).dy));
    expect(
      top(testL10n.partyConnectionHistoryClear),
      greaterThan(top(earlier)),
    );
  });

  testWidgets('Refresh reads again; the open header does not pretend to', (
    WidgetTester tester,
  ) async {
    final FixedHistory history = FixedHistory(<CallHistory>[richCall()]);
    await openHistory(tester, history: history);
    expect(history.refreshes, 1);
    final Finder header = find.text('This call, 40 min so far');
    expect(
      find.ancestor(of: header, matching: find.byType(FluxerTappable)),
      findsNothing,
    );
    await tester.tap(header, warnIfMissed: false);
    await tester.pump();
    expect(history.refreshes, 1);
    await tester.tap(find.text(testL10n.partyConnectionHistoryRefresh));
    await tester.pump();
    expect(history.refreshes, 2);
  });

  testWidgets('a busy clipboard says so', (WidgetTester tester) async {
    _mockClipboard(tester, fails: true);
    final ProviderContainer container = await openHistory(
      tester,
      history: FixedHistory(<CallHistory>[richCall()]),
    );
    final Finder copy = find.text(testL10n.partyConnectionHistoryCopy);
    await tester.ensureVisible(copy);
    await tester.tap(copy);
    await tester.pump();
    final FluxerToast toast = _toasts(container).single;
    expect(toast.message, testL10n.partyConnectionHistoryCopyFailed);
    expect(toast.variant, FluxerToastVariant.danger);
    await _closeToasts(tester);
  });

  testWidgets('clears only after asking', (WidgetTester tester) async {
    final FixedHistory history = FixedHistory(<CallHistory>[richCall()]);
    await openHistory(tester, history: history);
    final Finder clear = find.text(testL10n.partyConnectionHistoryClear);
    await tester.ensureVisible(clear);
    await tester.tap(clear);
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partyConnectionHistoryClearTitle), findsOne);
    await tester.tap(find.text(testL10n.cancel).last);
    await tester.pumpAndSettle();
    expect(history.clears, 0);

    await tester.tap(clear);
    await tester.pumpAndSettle();
    await tester.tap(clear.last);
    await tester.pumpAndSettle();
    expect(history.clears, 1);
    expect(find.textContaining('No calls yet.'), findsOneWidget);
  });

  testWidgets('works with the keyboard alone', (WidgetTester tester) async {
    final List<String> copied = _mockClipboard(tester);
    final FixedHistory history = FixedHistory(<CallHistory>[
      callOf(startedAt: DateTime.now()),
      richCall(ended: true, age: const Duration(minutes: 90)),
    ]);
    await openHistory(tester, history: history);

    await _tabTo(tester, _tappable('Whole call'));
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(
      tester.widget<FluxerTappable>(_tappable('Whole call')).checked,
      isTrue,
    );

    await _tabTo(tester, _tappable('Ended 1 h 30 min ago, lasted 40 min'));
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.textContaining('It was probably your connection'), findsOne);

    // The focus stays with the call that was opened: Copy report is next.
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(
      _focusIn(tester, _tappable(testL10n.partyConnectionHistoryCopy)),
      isTrue,
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(copied, hasLength(1));

    await _tabTo(tester, _tappable(testL10n.partyConnectionHistoryClear));
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partyConnectionHistoryClearTitle), findsOne);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partyConnectionHistoryClearTitle), findsNothing);
    expect(find.byType(ConnectionHistoryView), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(ConnectionHistoryView), findsNothing);
    expect(history.clears, 0);
    await _closeToasts(tester);
  });

  testWidgets('screen readers get names, states and no live updates', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await openHistory(
      tester,
      history: FixedHistory(<CallHistory>[
        richCall(),
        richCall(ended: true, age: const Duration(minutes: 90)),
      ]),
    );
    expect(
      tester.getSemantics(find.text('This call, 40 min so far')),
      isSemantics(
        label: 'This call, 40 min so far',
        isHeader: true,
        isButton: false,
        hasExpandedState: false,
      ),
    );
    expect(
      tester.getSemantics(_tappable('Ended 1 h 30 min ago, lasted 40 min')),
      isSemantics(isButton: true, hasExpandedState: true, isExpanded: false),
    );
    expect(
      tester.getSemantics(_tappable('Last 5 minutes')),
      isSemantics(
        hasCheckedState: true,
        isChecked: true,
        isInMutuallyExclusiveGroup: true,
      ),
    );
    expect(
      find.bySemanticsLabel(
        RegExp(r'^Timeline from oldest to newest\. Good: \d+ %'),
      ),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel(RegExp(r'Packet loss\s+8 %')), findsOneWidget);
    for (final SemanticsNode node in allSemantics(tester)) {
      expect(node.getSemanticsData().flagsCollection.isLiveRegion, isFalse);
    }
    handle.dispose();
  });

  testWidgets('a real call shows no name, address or id', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final FakeHistorySession session = FakeHistorySession();
    final FakeNotices notices = FakeNotices();
    final ProviderContainer container = await openHistory(
      tester,
      history: ConnectionHistoryNotifier(),
      overrides: <Override>[
        ...historyOverrides(
          session: session,
          notices: notices,
          voiceSettings: FakeVoiceSettings(),
          link: FakeLinkRoom(),
          ratings: FakeRatings(),
        ),
        partyHiddenStatsPollingProvider.overrideWithValue(true),
        currentUserIdProvider.overrideWithValue(kSecretUser),
      ],
    );
    container.read(authStateProvider.notifier).setAuthenticated(value: true);
    final ProviderSubscription<void> shell = container.listen<void>(
      connectionHistoryBindingProvider,
      (_, _) {},
    );
    await tester.pump();
    session.current = VoiceSessionState(
      isConnected: true,
      guildId: kSecretGuild,
      channelId: kSecretChannel,
      activeConnectionId: kSecretConnection,
      voiceServerEndpoint: kSecretEndpoint,
      liveKitRoom: FakeRoom(),
    );
    await tester.pump(const Duration(seconds: 10));
    notices.push(
      const DeviceNotice(
        DeviceNoticeKind.headsetLost,
        inputId: kSecretMicrophoneId,
        inputName: kSecretMicrophone,
        outputName: kSecretOutput,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('Headset disconnected'), findsOneWidget);
    expect(find.byType(ConnectionHistoryStrip), findsOneWidget);

    final List<String> shown = <String>[
      for (final RichText text in tester.widgetList<RichText>(
        find.byType(RichText),
      ))
        text.text.toPlainText(),
      for (final SemanticsNode node in allSemantics(tester)) ...<String>[
        node.label,
        node.value,
        node.hint,
        node.tooltip,
      ],
    ];
    expect(shown, isNotEmpty);
    for (final String text in shown) {
      for (final String secret in kSecrets) {
        expect(text, isNot(contains(secret)));
      }
    }
    session.current = const VoiceSessionState();
    await tester.pump();
    shell.close();
    await tester.pumpAndSettle();
    handle.dispose();
  });

  for (final (String name, FluxerColorTheme colors)
      in <(String, FluxerColorTheme)>[
        ('dark', buildDarkColorTheme()),
        ('light', buildLightColorTheme()),
      ]) {
    for (final (Size size, double scale) in <(Size, double)>[
      (kPhone, 1.5),
      (kDesktop, 1),
      (kDesktop, 1.5),
    ]) {
      for (final TextDirection direction in TextDirection.values) {
        testWidgets('fits $size at $scale in $name, ${direction.name}', (
          WidgetTester tester,
        ) async {
          await openHistory(
            tester,
            size: size,
            textScale: scale,
            colors: colors,
            direction: direction,
            overrides: <Override>[
              partyMeasuredLinkQualityEnabledProvider.overrideWithValue(false),
            ],
            history: FixedHistory(<CallHistory>[
              for (int i = 0; i < kHistoryMaxCalls; i++)
                richCall(
                  ended: i > 0,
                  age: Duration(minutes: 90 * i),
                ),
            ]),
          );
          // An overflow fails the test by itself; the end can be reached.
          final Finder clear = find.text(testL10n.partyConnectionHistoryClear);
          await tester.ensureVisible(clear);
          await tester.pumpAndSettle();
          expect(clear.hitTestable(), findsOneWidget);
        });
      }
    }
  }
}
