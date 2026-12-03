import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/win32/party_main_window.dart';

/// Shows Party's main window minimised on the taskbar without activating it
/// (`ShowWindow(hwnd, SW_SHOWMINNOACTIVE)`), so a game in the foreground
/// keeps focus.
///
/// Returns false when the window cannot be found or user32 is unavailable
/// (always off Windows). The caller must then leave the window hidden rather
/// than fall back to `window_manager`'s `show`, which calls
/// `SetForegroundWindow`.
bool showPartyWindowMinimizedNoActivate({
  @visibleForTesting int? Function() findWindow = findPartyMainWindow,
  @visibleForTesting int Function(int hwnd, int command)? showWindow,
}) {
  final int Function(int, int)? show = showWindow ?? partyUser32()?.showWindow;
  if (show == null) {
    return false;
  }
  final int? hwnd = findWindow();
  if (hwnd == null) {
    return false;
  }
  try {
    // The return value says whether the window was visible before, not
    // whether the call worked, so it is ignored.
    show(hwnd, kSwShowMinNoActive);
    return true;
  } on Object catch (error) {
    debugPrint('Party: showing the window without focus failed: $error');
    return false;
  }
}
