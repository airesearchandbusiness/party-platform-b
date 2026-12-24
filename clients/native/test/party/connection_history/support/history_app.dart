import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/connection_history/connection_history_dialog.dart';
import 'package:fluxer_app/party/connection_history/connection_history_provider.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';

import '../../../helpers/core_test_provider_overrides.dart';
import '../../../helpers/input_modality_override.dart';
import '../../../helpers/test_l10n.dart';
import 'history_fakes.dart';

const Size kDesktop = Size(1400, 900);
const Size kPhone = Size(400, 700);

/// A history the test sets.
class FixedHistory extends ConnectionHistoryNotifier {
  FixedHistory(this._calls);

  final List<CallHistory> _calls;
  int refreshes = 0;
  int clears = 0;

  @override
  ConnectionHistoryState build() => ConnectionHistoryState(calls: _calls);

  @override
  void refresh() => refreshes++;

  @override
  void clear() {
    clears++;
    state = ConnectionHistoryState.empty;
  }
}

/// A call with something of everything, [age] after its end.
CallHistory richCall({
  Duration age = Duration.zero,
  bool ended = false,
  Duration elapsed = const Duration(minutes: 40),
}) {
  final DateTime start = DateTime.now().subtract(age + elapsed);
  final int last = elapsed.inSeconds ~/ 10;
  const HistorySlice poor = HistorySlice(
    index: 0,
    measuredPoorMs: 10000,
    peakRttMs: 180,
    peakLossPercent: 8,
    peakJitterMs: 22,
  );
  final List<HistorySlice> slices = <HistorySlice>[
    HistorySlice(index: last - 28, measuredGoodMs: 10000),
    for (int i = 26; i > 22; i--) poor.merge(poor, index: last - i),
    HistorySlice(index: last - 20, measuredFairMs: 10000),
    HistorySlice(index: last - 15, ratedFineMs: 10000),
    HistorySlice(index: last - 10, measuredGoodMs: 9000, droppedMs: 1000),
  ];
  return callOf(
    startedAt: start,
    elapsed: elapsed,
    ended: ended,
    slices: slices,
    dropCount: 1,
    events: <HistoryEvent>[
      HistoryEvent(
        HistoryEventKind.reconnected,
        offset: elapsed - const Duration(seconds: 100),
        duration: const Duration(seconds: 1),
      ),
      HistoryEvent(
        HistoryEventKind.headsetLost,
        offset: elapsed - const Duration(seconds: 60),
      ),
    ],
  );
}

/// An app with [child] on its page, on a window of [size].
Future<ProviderContainer> pumpHistoryApp(
  WidgetTester tester, {
  required Widget child,
  Size size = kDesktop,
  double textScale = 1,
  FluxerColorTheme? colors,
  TextDirection direction = TextDirection.ltr,
  List<Override> overrides = const <Override>[],
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final FluxerColorTheme colorTheme = colors ?? buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: coreTestProviderOverrides(
        extra: <Override>[
          inputModalityOverride(touch: size.width < 600),
          ...overrides,
        ],
      ),
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        builder: (BuildContext context, Widget? app) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            disableAnimations: true,
            textScaler: TextScaler.linear(textScale),
          ),
          child: Directionality(textDirection: direction, child: app!),
        ),
        home: Scaffold(body: child),
      ),
    ),
  );
  await tester.pump();
  return ProviderScope.containerOf(tester.element(find.byType(Scaffold)));
}

/// Opens the dialog over an empty page.
Future<ProviderContainer> openHistory(
  WidgetTester tester, {
  required ConnectionHistoryNotifier history,
  Size size = kDesktop,
  double textScale = 1,
  FluxerColorTheme? colors,
  TextDirection direction = TextDirection.ltr,
  List<Override> overrides = const <Override>[],
}) async {
  final ProviderContainer container = await pumpHistoryApp(
    tester,
    size: size,
    textScale: textScale,
    colors: colors,
    direction: direction,
    overrides: <Override>[
      connectionHistoryProvider.overrideWith(() => history),
      ...overrides,
    ],
    child: Builder(
      builder: (BuildContext context) => TextButton(
        onPressed: () => unawaited(showConnectionHistory(context)),
        child: const Text('open'),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return container;
}

/// Every semantics node below the root.
List<SemanticsNode> allSemantics(WidgetTester tester) {
  final List<SemanticsNode> nodes = <SemanticsNode>[];
  bool visit(SemanticsNode node) {
    nodes.add(node);
    node.visitChildren(visit);
    return true;
  }

  final SemanticsNode? root =
      tester.binding.renderViews.first.owner?.semanticsOwner?.rootSemanticsNode;
  if (root != null) {
    visit(root);
  }
  return nodes;
}
