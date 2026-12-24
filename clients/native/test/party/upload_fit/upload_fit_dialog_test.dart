import 'dart:async';

import 'package:cross_file/cross_file.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/upload_fit/still_image_probe.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_dialog.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_encoder.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_gate.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_plan.dart';
import 'package:fluxer_app/party/upload_fit/upload_fit_session.dart';

import '../../helpers/core_test_provider_overrides.dart';
import '../../helpers/input_modality_override.dart';
import '../../helpers/test_l10n.dart';
import 'support/upload_fit_fakes.dart';

const int _mb = 1024 * 1024;
const Size _desktop = Size(1200, 800);

/// An open dialog and what came out of it.
class _Dialog {
  _Dialog(this.session, this.worker);

  final UploadFitSession session;
  final FakeUploadFitWorker worker;
  final List<String> announced = <String>[];
  bool closed = false;
  int completions = 0;
  bool? result;

  Future<void> finish(
    WidgetTester tester, [
    UploadFitResult? result,
    int task = 0,
  ]) async {
    worker.tasks[task].completer.complete(
      result ?? doneResult(size: 6 * _mb, width: 3000, height: 1500),
    );
    await _settle(tester);
  }
}

/// The spinner never settles, so step a fixed time instead.
Future<void> _settle(WidgetTester tester) async {
  for (int i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<_Dialog> _open(
  WidgetTester tester, {
  List<XFile>? files,
  List<UploadFitEntry> entries = const <UploadFitEntry>[kTestShrink],
  int fileSize = 31 * _mb,
  Size size = _desktop,
  bool touch = false,
  double textScale = 1,
  TextDirection? direction,
  bool disableAnimations = false,
  bool supportsAnnounce = true,
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      overrides: coreTestProviderOverrides(
        extra: <Override>[inputModalityOverride(touch: touch)],
      ),
      child: MaterialApp(
        navigatorKey: rootNavigatorKey,
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        builder: (BuildContext context, Widget? child) {
          final Widget page = MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(textScale),
              disableAnimations: disableAnimations,
              supportsAnnounce: supportsAnnounce,
            ),
            child: child!,
          );
          return direction == null
              ? page
              : Directionality(textDirection: direction, child: page);
        },
        home: const Scaffold(body: SizedBox.expand()),
      ),
    ),
  );
  final List<XFile> added = files ?? <XFile>[pngFile('shot.png', 200)];
  final FakeUploadFitWorker worker = FakeUploadFitWorker();
  final _Dialog dialog = _Dialog(
    testSession(
      files: added,
      entries: entries,
      worker: worker,
      sizes: List<int>.filled(added.length, fileSize),
    ),
    worker,
  );
  unawaited(
    showUploadFitDialog(
      rootNavigatorKey.currentContext!,
      session: dialog.session,
      maxFileBytes: 25 * _mb,
      announce: dialog.announced.add,
    ).then((bool? result) {
      dialog
        ..closed = true
        ..completions += 1
        ..result = result;
    }),
  );
  await _settle(tester);
  return dialog;
}

Finder _button(String label) => find.widgetWithText(FluxerButton, label);

bool _enabled(WidgetTester tester, String label) =>
    tester.widget<FluxerButton>(_button(label)).onPressed != null;

void main() {
  final String attachOne = testL10n.partyUploadFitAttachOne;

  testWidgets('working, then ready, then attached with Enter', (
    WidgetTester tester,
  ) async {
    final _Dialog d = await _open(tester);
    expect(find.text(testL10n.partyUploadFitDialogTitle), findsOneWidget);
    expect(
      find.text(testL10n.partyUploadFitDialogBody(1, '25 MB')),
      findsOneWidget,
    );
    expect(find.text('shot.png'), findsOneWidget);
    expect(find.text('400 × 200, 31 MB'), findsOneWidget);
    expect(find.text(testL10n.partyUploadFitWorking), findsOneWidget);
    expect(find.byType(FluxerLoadingSpinner), findsOneWidget);
    expect(find.text(testL10n.partyUploadFitOriginalNote), findsOneWidget);
    expect(_enabled(tester, attachOne), isFalse);
    expect(d.announced, isEmpty);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await _settle(tester);
    expect(d.closed, isFalse, reason: 'nothing to agree to yet');

    await d.finish(tester);
    expect(find.text('400 × 200, 31 MB → 3000 × 1500, 6.0 MB'), findsOneWidget);
    expect(find.byType(FluxerLoadingSpinner), findsNothing);
    expect(_enabled(tester, attachOne), isTrue);
    expect(d.announced, <String>[testL10n.partyUploadFitAnnounceReady(1)]);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await _settle(tester);
    expect(d.result, isTrue);
    expect(d.session.buildResult(), hasLength(1));
  });

  testWidgets('several files: waiting, left out, kept', (
    WidgetTester tester,
  ) async {
    final _Dialog d = await _open(
      tester,
      files: <XFile>[
        pngFile('a.png', 200),
        pngFile('b.png', 200),
        videoFile('clip.mp4', 200),
        pngFile('small.png', 20),
        pngFile('tiny.png', 20),
      ],
      entries: const <UploadFitEntry>[
        kTestShrink,
        kTestShrink,
        UploadFitLeaveOut(UploadFitBlock.unsupportedType),
        UploadFitKeep(),
        UploadFitKeep(),
      ],
    );
    expect(find.text(testL10n.partyUploadFitWaiting), findsOneWidget);
    expect(find.text(testL10n.partyUploadFitWorking), findsOneWidget);
    expect(find.text(testL10n.partyUploadFitReasonUnsupported), findsOneWidget);
    expect(find.text(testL10n.partyUploadFitKeptCount(2)), findsOneWidget);
    expect(find.text('small.png'), findsNothing);
    expect(_button(testL10n.partyUploadFitAttachMany(4)), findsOneWidget);

    await d.finish(tester, const UploadFitFailure(UploadFitError.cannotFit));
    expect(find.text(testL10n.partyUploadFitReasonCannotFit), findsOneWidget);
    expect(d.announced, isEmpty, reason: 'one is still being made');
    await d.finish(tester, null, 1);
    expect(d.announced, <String>[testL10n.partyUploadFitAnnounceReady(1)]);
    await tester.tap(_button(testL10n.partyUploadFitAttachMany(3)));
    await _settle(tester);
    expect(d.result, isTrue);
  });

  for (final bool over in <bool>[false, true]) {
    testWidgets(
      'says ${over ? 'each file' : 'only the total'} is over the limit',
      (WidgetTester tester) async {
        await _open(
          tester,
          files: <XFile>[for (int i = 0; i < 3; i++) pngFile('$i.png', 200)],
          entries: const <UploadFitEntry>[
            kTestShrink,
            kTestShrink,
            kTestShrink,
          ],
          fileSize: (over ? 31 : 10) * _mb,
        );
        final Finder each = find.text(
          testL10n.partyUploadFitDialogBody(3, '25 MB'),
        );
        final Finder together = find.text(
          testL10n.partyUploadFitDialogBodyTogether('25 MB'),
        );
        expect(each, over ? findsOneWidget : findsNothing);
        expect(together, over ? findsNothing : findsOneWidget);
      },
    );
  }

  testWidgets('when all fail only Close is left, and Enter closes', (
    WidgetTester tester,
  ) async {
    final _Dialog d = await _open(
      tester,
      files: <XFile>[pngFile('a.png', 200), pngFile('small.png', 20)],
      entries: const <UploadFitEntry>[kTestShrink, UploadFitKeep()],
    );
    await d.finish(tester, const UploadFitFailure(UploadFitError.timedOut));
    expect(find.text(testL10n.partyUploadFitReasonTimedOut), findsOneWidget);
    expect(find.text(testL10n.partyUploadFitAnnounceNone), findsOneWidget);
    expect(find.text(testL10n.partyUploadFitKeptCount(1)), findsNothing);
    expect(find.byType(FluxerButton), findsOneWidget);
    expect(_button(testL10n.uiClose), findsOneWidget);
    expect(d.announced, <String>[testL10n.partyUploadFitAnnounceNone]);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await _settle(tester);
    expect(d.closed, isTrue);
    expect(d.result, isNot(isTrue));
  });

  for (final bool ready in <bool>[false, true]) {
    testWidgets('Esc cancels ${ready ? 'when ready' : 'while working'}', (
      WidgetTester tester,
    ) async {
      final _Dialog d = await _open(tester);
      if (ready) {
        await d.finish(tester);
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _settle(tester);
      expect(d.closed, isTrue);
      expect(d.result, isNot(isTrue));
    });
  }

  final Map<String, Future<void> Function(WidgetTester tester)> exits =
      <String, Future<void> Function(WidgetTester tester)>{
        'a click beside it': (WidgetTester t) => t.tapAt(const Offset(5, 5)),
        'the Cancel button': (WidgetTester t) =>
            t.tap(_button(testL10n.cancel)),
        'system Back': (WidgetTester t) => t.binding.handlePopRoute(),
      };
  for (final MapEntry<String, Future<void> Function(WidgetTester)> exit
      in exits.entries) {
    testWidgets('${exit.key} cancels', (WidgetTester tester) async {
      final _Dialog d = await _open(tester);
      await d.finish(tester);
      await exit.value(tester);
      await _settle(tester);
      expect(d.closed, isTrue);
      expect(d.result, isNot(isTrue));
      expect(d.completions, 1);
    });
  }

  testWidgets('focus the player moved to Cancel stays there', (
    WidgetTester tester,
  ) async {
    final _Dialog d = await _open(tester);
    final Finder cancelFocus = find.descendant(
      of: _button(testL10n.cancel),
      matching: find.byType(Focus),
    );
    bool cancelHasFocus() => cancelFocus.evaluate().any(
      (Element e) => FocusManager.instance.primaryFocus?.context == e,
    );
    bool inCancel() {
      final BuildContext? focused = FocusManager.instance.primaryFocus?.context;
      bool found = false;
      focused?.visitAncestorElements((Element e) {
        final Widget w = e.widget;
        found = w is FluxerButton && w.label == testL10n.cancel;
        return !found;
      });
      return found || cancelHasFocus();
    }

    for (int i = 0; i < 6 && !inCancel(); i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
    }
    expect(inCancel(), isTrue);
    await d.finish(tester);
    expect(_enabled(tester, attachOne), isTrue);
    expect(inCancel(), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await _settle(tester);
    expect(d.closed, isTrue);
    expect(d.result, isNot(isTrue));
  });

  testWidgets('cancelled from outside, only its own route closes', (
    WidgetTester tester,
  ) async {
    final _Dialog d = await _open(tester);
    await d.finish(tester);
    rootNavigatorKey.currentState!.push<void>(
      MaterialPageRoute<void>(builder: (_) => const Text('on top')),
    );
    await _settle(tester);
    d.session.cancel();
    await _settle(tester);
    expect(d.completions, 1);
    expect(d.result, isNot(isTrue));
    expect(find.text('on top'), findsOneWidget);
    rootNavigatorKey.currentState!.pop();
    await _settle(tester);
    expect(find.text(testL10n.partyUploadFitDialogTitle), findsNothing);
  });

  testWidgets('cancelling after it closed does not close anything else', (
    WidgetTester tester,
  ) async {
    final _Dialog d = await _open(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    d.session.cancel();
    await _settle(tester);
    expect(d.completions, 1);
    expect(find.byType(Scaffold), findsOneWidget);
  });

  testWidgets('the gate opens it by default', (WidgetTester tester) async {
    await _open(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _settle(tester);
    final FakeUploadFitWorker worker = FakeUploadFitWorker();
    final UploadFitSession session = testSession(
      files: <XFile>[pngFile('shot.png', 200)],
      entries: const <UploadFitEntry>[kTestShrink],
      worker: worker,
    );
    UploadFitDecision? decision;
    unawaited(
      ProviderScope.containerOf(rootNavigatorKey.currentContext!)
          .read(uploadFitPresenterProvider)(session, maxFileBytes: 25 * _mb)
          .then((UploadFitDecision d) => decision = d),
    );
    await _settle(tester);
    worker.tasks.single.completer.complete(doneResult());
    await _settle(tester);
    await tester.tap(_button(attachOne));
    await _settle(tester);
    expect(decision, UploadFitDecision.confirmed);
  });

  testWidgets('a screen reader hears the file as one node', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final String name = '${'very-long-name-' * 12}.png';
    final _Dialog d = await _open(
      tester,
      files: <XFile>[pngFile(name, 200)],
      supportsAnnounce: false,
    );
    expect(
      find.bySemanticsLabel(
        <String>[
          name,
          testL10n.partyUploadFitBeforeSpoken(400, 200, '31 MB'),
          testL10n.partyUploadFitWorking,
        ].join('\n'),
      ),
      findsOneWidget,
    );
    final Finder live = find.bySemanticsLabel(
      testL10n.partyUploadFitAnnounceReady(1),
    );
    expect(live, findsNothing);
    await d.finish(tester);
    expect(
      find.bySemanticsLabel(
        '$name\n${testL10n.partyUploadFitBeforeAfterSpoken(400, 200, '31 MB', 3000, 1500, '6.0 MB')}',
      ),
      findsOneWidget,
    );
    expect(
      tester.getSemantics(live),
      isSemantics(isLiveRegion: true),
      reason: 'phones have no announcement call',
    );
    expect(tester.takeException(), isNull);
    handle.dispose();
  });

  testWidgets('right to left keeps the old size first', (
    WidgetTester tester,
  ) async {
    final _Dialog d = await _open(tester, direction: TextDirection.rtl);
    await d.finish(tester);
    final Text sizes = tester
        .widgetList<Text>(find.byType(Text))
        .singleWhere(
          (Text t) => t.data == '400 × 200, 31 MB → 3000 × 1500, 6.0 MB',
        );
    expect(sizes.textDirection, TextDirection.ltr);
    expect(sizes.textAlign, TextAlign.right);
    expect(tester.takeException(), isNull);
  });

  testWidgets('with animations off nothing keeps moving', (
    WidgetTester tester,
  ) async {
    await _open(tester, disableAnimations: true);
    await tester.pumpAndSettle();
    expect(find.text(testL10n.partyUploadFitWorking), findsOneWidget);
  });

  for (final bool touch in <bool>[false, true]) {
    testWidgets(
      'ten files with large text fit 400 px, ${touch ? 'phone' : 'desktop'}',
      (WidgetTester tester) async {
        final _Dialog d = await _open(
          tester,
          size: const Size(400, 700),
          touch: touch,
          textScale: 1.5,
          files: <XFile>[
            for (int i = 0; i < 10; i++)
              pngFile('${'a-long-screenshot-name-' * 6}$i.png', 200),
          ],
          entries: <UploadFitEntry>[
            kTestShrink,
            for (final UploadFitBlock reason in UploadFitBlock.values)
              UploadFitLeaveOut(reason),
            kTestShrink,
            const UploadFitKeep(),
            const UploadFitKeep(),
            const UploadFitKeep(),
          ],
        );
        expect(tester.takeException(), isNull);
        await d.finish(tester);
        await d.finish(tester, null, 1);
        expect(tester.takeException(), isNull);
        final Finder attach = _button(testL10n.partyUploadFitAttachMany(5));
        expect(tester.getRect(attach).right, lessThanOrEqualTo(400));
        expect(tester.getRect(attach).bottom, lessThanOrEqualTo(700));
        await tester.tap(attach);
        await _settle(tester);
        expect(d.result, isTrue);
      },
    );
  }

  for (final Size size in const <Size>[
    Size(400, 700),
    Size(400, 500),
    Size(320, 480),
    Size(800, 360),
  ]) {
    for (final bool touch in <bool>[false, true]) {
      for (final double scale in <double>[1, 1.1, 1.25, 1.5, 2]) {
        for (final int count in <int>[1, 10]) {
          testWidgets('$count files fit ${size.width} x ${size.height}, '
              '${touch ? 'touch' : 'mouse'}, text x$scale', (
            WidgetTester tester,
          ) async {
            await _open(
              tester,
              size: size,
              touch: touch,
              textScale: scale,
              files: <XFile>[
                for (int i = 0; i < count; i++) pngFile('shot $i.png', 200),
              ],
              entries: List<UploadFitEntry>.filled(count, kTestShrink),
            );
            expect(tester.takeException(), isNull);
            final String attach = count == 1
                ? attachOne
                : testL10n.partyUploadFitAttachMany(count);
            for (final String label in <String>[attach, testL10n.cancel]) {
              final Rect button = tester.getRect(_button(label));
              // The margin around the dialog and the padding in it.
              expect(button.bottom, lessThanOrEqualTo(size.height - 40));
              expect(button.top, greaterThan(0));
            }
            final Finder list = find.descendant(
              of: find.byType(Dialog),
              matching: find.byType(Scrollable),
            );
            expect(tester.getSize(list.last).height, greaterThan(30));
          });
        }
      }
    }
  }

  test('every reason has its own text and says what happens', () {
    final Set<String> texts = <String>{
      for (final UploadFitReason r in UploadFitReason.values)
        uploadFitReasonText(testL10n, r),
    };
    expect(texts, hasLength(UploadFitReason.values.length));
    for (final String text in texts) {
      expect(text, contains("won't be attached"));
    }
  });

  test('sizes that round to the same text get another decimal', () {
    (String, String) labels(int before, int? after, {int limit = 25 * _mb}) =>
        uploadFitSizeLabels(before: before, after: after, limit: limit);
    expect(labels(31 * _mb, 6 * _mb), ('31 MB', '6.0 MB'));
    expect(labels(31 * _mb, null), ('31 MB', ''));
    expect(labels(12.4 * _mb ~/ 1, 11.8 * _mb ~/ 1), ('12.4 MB', '11.8 MB'));
    expect(labels(25.3 * _mb ~/ 1, 20 * _mb), ('25.3 MB', '20.0 MB'));
    expect(labels(2.54 * _mb ~/ 1, 2.46 * _mb ~/ 1), ('2.54 MB', '2.46 MB'));
  });
}
