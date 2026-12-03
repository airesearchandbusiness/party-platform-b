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
}
