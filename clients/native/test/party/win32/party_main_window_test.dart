import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/win32/party_main_window.dart';

void main() {
  group('findWindowOfProcess', () {
    int Function(int) walk(List<int> windows) => (int previous) {
      final int index = previous == 0 ? 0 : windows.indexOf(previous) + 1;
      return index < windows.length ? windows[index] : 0;
    };

    test('returns the first window this process owns', () {
      final Map<int, int> owners = <int, int>{11: 900, 22: 42, 33: 42};

      expect(
        findWindowOfProcess(
          nextWindow: walk(<int>[11, 22, 33]),
          processIdOf: (int hwnd) => owners[hwnd],
          processId: 42,
        ),
        22,
      );
    });

    test('returns null when no window belongs to this process', () {
      expect(
        findWindowOfProcess(
          nextWindow: walk(<int>[11, 22]),
          processIdOf: (int hwnd) => 900,
          processId: 42,
        ),
        isNull,
      );
    });

    test('skips windows whose owner cannot be read', () {
      expect(
        findWindowOfProcess(
          nextWindow: walk(<int>[11, 22]),
          processIdOf: (int hwnd) => hwnd == 11 ? null : 42,
          processId: 42,
        ),
        22,
      );
    });

    test('stops after a bounded number of windows', () {
      int steps = 0;

      final int? found = findWindowOfProcess(
        nextWindow: (int previous) {
          steps++;
          return previous + 1;
        },
        processIdOf: (int hwnd) => 900,
        processId: 42,
      );

      expect(found, isNull);
      expect(steps, lessThanOrEqualTo(256));
    });
  });

  test('off Windows, nothing is found and user32 is never opened', () {
    expect(findPartyMainWindow(), isNull);
    expect(setPartyMainWindowTopmost(topmost: true), isFalse);
    expect(partyUser32(), isNull);
    expect(debugPartyUser32LoadAttempted, isFalse);
  }, testOn: '!windows');

  group('setPartyMainWindowTopmost', () {
    for (final bool topmost in <bool>[true, false]) {
      test('(topmost: $topmost) moves the found window in the band without '
          'moving, sizing or activating it', () {
        final List<List<int>> calls = <List<int>>[];

        final bool done = setPartyMainWindowTopmost(
          topmost: topmost,
          findWindow: () => 0x1234,
          setWindowPos:
              (int hwnd, int after, int x, int y, int cx, int cy, int flags) {
                calls.add(<int>[hwnd, after, x, y, cx, cy, flags]);
                return 1;
              },
        );

        expect(done, isTrue);
        expect(calls, hasLength(1));
        final List<int> call = calls.single;
        expect(call.sublist(0, 6), <int>[
          0x1234,
          if (topmost) -1 else -2,
          0,
          0,
          0,
          0,
        ]);
        final int flags = call[6];
        expect(flags & 0x10, 0x10, reason: 'SWP_NOACTIVATE');
        expect(flags & 0x3, 0x3, reason: 'SWP_NOSIZE | SWP_NOMOVE');
      });
    }

    test('a failing SetWindowPos returns false', () {
      expect(
        setPartyMainWindowTopmost(
          topmost: true,
          findWindow: () => 0x1234,
          setWindowPos: (int a, int b, int c, int d, int e, int f, int g) => 0,
        ),
        isFalse,
      );
    });

    test('when the window is not found, calls nothing and returns false', () {
      int calls = 0;

      final bool done = setPartyMainWindowTopmost(
        topmost: true,
        findWindow: () => null,
        setWindowPos: (int a, int b, int c, int d, int e, int f, int g) {
          calls++;
          return 1;
        },
      );

      expect(done, isFalse);
      expect(calls, 0);
    });
  });
}
