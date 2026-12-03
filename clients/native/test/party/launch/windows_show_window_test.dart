import 'dart:ffi';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/launch/windows_show_window.dart';
import 'package:fluxer_app/party/win32/party_main_window.dart';

void main() {
  test('shows the found window minimised without activating it', () {
    final List<(int, int)> calls = <(int, int)>[];

    final bool shown = showPartyWindowMinimizedNoActivate(
      findWindow: () => 0x1234,
      showWindow: (int hwnd, int command) {
        calls.add((hwnd, command));
        return 0;
      },
    );

    expect(shown, isTrue);
    expect(calls, <(int, int)>[(0x1234, 7)]);
    expect(kSwShowMinNoActive, 7);
  });

  test('when the window is not found, returns false and shows nothing', () {
    int calls = 0;

    final bool shown = showPartyWindowMinimizedNoActivate(
      findWindow: () => null,
      showWindow: (int hwnd, int command) {
        calls++;
        return 0;
      },
    );

    expect(shown, isFalse);
    expect(calls, 0);
  });

  test('off Windows, returns false without opening user32', () {
    expect(showPartyWindowMinimizedNoActivate(), isFalse);
    expect(debugPartyUser32LoadAttempted, isFalse);
  }, testOn: '!windows');

  group('showPartyWindowMinimizedRestoringMaximized', () {
    // A placement GetWindowPlacement might report: normal, with a normal
    // rectangle of (10, 20)-(810, 620).
    const List<int> reported = <int>[44, 0, 1, 0, 0, 0, 0, 10, 20, 810, 620];

    int fakeGet(int hwnd, Pointer<Uint32> placement) {
      expect(placement[0], 44, reason: 'length is set before the call');
      for (int i = 0; i < reported.length; i++) {
        placement[i] = reported[i];
      }
      return 1;
    }

    test('minimises without activating, restores maximised and keeps the '
        'normal rectangle', () {
      final List<(int, List<int>)> sets = <(int, List<int>)>[];

      final bool shown = showPartyWindowMinimizedRestoringMaximized(
        findWindow: () => 0x1234,
        getWindowPlacement: fakeGet,
        setWindowPlacement: (int hwnd, Pointer<Uint32> placement) {
          sets.add((hwnd, <int>[for (int i = 0; i < 11; i++) placement[i]]));
          return 1;
        },
      );

      expect(shown, isTrue);
      expect(sets, hasLength(1));
      final (int hwnd, List<int> words) = sets.single;
      expect(hwnd, 0x1234);
      expect(words[0], 44);
      expect(words[1], kWpfRestoreToMaximized);
      expect(kWpfRestoreToMaximized, 0x2);
      expect(words[2], kSwShowMinNoActive);
      expect(words.sublist(3), reported.sublist(3));
    });

    test('when the placement cannot be read, sets nothing and returns '
        'false', () {
      int sets = 0;

      final bool shown = showPartyWindowMinimizedRestoringMaximized(
        findWindow: () => 0x1234,
        getWindowPlacement: (int hwnd, Pointer<Uint32> placement) => 0,
        setWindowPlacement: (int hwnd, Pointer<Uint32> placement) {
          sets++;
          return 1;
        },
      );

      expect(shown, isFalse);
      expect(sets, 0);
    });

    test('when setting the placement fails, returns false', () {
      expect(
        showPartyWindowMinimizedRestoringMaximized(
          findWindow: () => 0x1234,
          getWindowPlacement: fakeGet,
          setWindowPlacement: (int hwnd, Pointer<Uint32> placement) => 0,
        ),
        isFalse,
      );
    });

    test('when the window is not found, touches nothing', () {
      int calls = 0;

      final bool shown = showPartyWindowMinimizedRestoringMaximized(
        findWindow: () => null,
        getWindowPlacement: (int hwnd, Pointer<Uint32> placement) {
          calls++;
          return 1;
        },
        setWindowPlacement: (int hwnd, Pointer<Uint32> placement) {
          calls++;
          return 1;
        },
      );

      expect(shown, isFalse);
      expect(calls, 0);
    });

    test('off Windows, returns false without opening user32', () {
      expect(showPartyWindowMinimizedRestoringMaximized(), isFalse);
      expect(debugPartyUser32LoadAttempted, isFalse);
    }, testOn: '!windows');
  });
}
