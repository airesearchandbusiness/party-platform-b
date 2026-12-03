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
}
