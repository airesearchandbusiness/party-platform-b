import 'dart:ui' show FlutterView;

import 'package:fake_async/fake_async.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_announcer.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final FlutterView view =
      TestWidgetsFlutterBinding.instance.platformDispatcher.views.first;

  late List<(String, Assertiveness)> spoken;
  late PartyQuickSwitcherAnnouncer announcer;

  setUp(() {
    spoken = <(String, Assertiveness)>[];
    announcer = PartyQuickSwitcherAnnouncer(
      announce:
          (
            FlutterView v,
            String message,
            TextDirection direction,
            Assertiveness assertiveness,
          ) async {
            spoken.add((message, assertiveness));
          },
    );
  });

  test('speaks once after the delay', () {
    fakeAsync((FakeAsync async) {
      announcer.selectionMoved(
        view: view,
        message: 'Squad',
        textDirection: TextDirection.ltr,
      );
      async.elapse(const Duration(milliseconds: 299));
      expect(spoken, isEmpty);
      expect(announcer.hasPending, isTrue);
      async.elapse(const Duration(milliseconds: 1));
      expect(spoken, <(String, Assertiveness)>[
        ('Squad', Assertiveness.assertive),
      ]);
      expect(announcer.hasPending, isFalse);
    });
  });

  test('repeats collapse to the last message', () {
    fakeAsync((FakeAsync async) {
      for (final String row in <String>['a', 'b', 'c']) {
        announcer.selectionMoved(
          view: view,
          message: row,
          textDirection: TextDirection.ltr,
        );
        async.elapse(const Duration(milliseconds: 100));
      }
      async.elapse(const Duration(seconds: 1));
      expect(spoken, <(String, Assertiveness)>[('c', Assertiveness.assertive)]);
    });
  });

  test('results count is polite, alerts are assertive', () {
    fakeAsync((FakeAsync async) {
      announcer.resultsSettled(
        view: view,
        message: '3 results',
        textDirection: TextDirection.ltr,
      );
      async.elapse(const Duration(seconds: 1));
      announcer.alert(
        view: view,
        message: "Can't join",
        textDirection: TextDirection.ltr,
      );
      async.elapse(const Duration(seconds: 1));
      expect(spoken, <(String, Assertiveness)>[
        ('3 results', Assertiveness.polite),
        ("Can't join", Assertiveness.assertive),
      ]);
    });
  });

  test('dispose cancels a pending message', () {
    fakeAsync((FakeAsync async) {
      announcer
        ..resultsSettled(
          view: view,
          message: '3 results',
          textDirection: TextDirection.ltr,
        )
        ..dispose();
      async.elapse(const Duration(seconds: 1));
      expect(spoken, isEmpty);
    });
  });

  test('no view, nothing said', () {
    fakeAsync((FakeAsync async) {
      announcer.selectionMoved(
        view: null,
        message: 'Squad',
        textDirection: TextDirection.ltr,
      );
      async.elapse(const Duration(seconds: 1));
      expect(spoken, isEmpty);
    });
  });
}
