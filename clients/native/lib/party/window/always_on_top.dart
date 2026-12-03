import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/win32/party_main_window.dart';
import 'package:window_manager/window_manager.dart';

/// Keeps Party's window above other windows, such as a windowed or
/// borderless game. Device-local; off by default.
const PartyBoolSetting kPartyAlwaysOnTop = PartyBoolSetting(
  'party_window_always_on_top',
  defaultValue: false,
);

/// Puts the main window in or out of the always-on-top band. Desktop only;
/// does nothing elsewhere. Errors are logged and swallowed: a pin that
/// cannot be applied must never break startup or the shell.
///
/// On Windows it uses `SetWindowPos` with `SWP_NOACTIVATE`, so applying a
/// stored pin at startup never takes focus from a game; it falls back to
/// `window_manager` only when the window cannot be found.
Future<void> applyPartyAlwaysOnTop({required bool onTop}) async {
  if (!isFluxerDesktopOs) {
    return;
  }
  try {
    if (Platform.isWindows && setPartyMainWindowTopmost(topmost: onTop)) {
      return;
    }
    await windowManager.setAlwaysOnTop(onTop);
  } on Object catch (error, stackTrace) {
    talker.warning(
      '[Party] Keeping the window on top failed',
      error,
      stackTrace,
    );
  }
}

/// Applies [kPartyAlwaysOnTop] now and whenever it changes, including a
/// reset from the Gaming page, which unpins. Kept alive by the shell
/// bindings and by the title-bar pin button.
final Provider<void> partyAlwaysOnTopBindingProvider = Provider<void>((
  Ref ref,
) {
  ref.listen<bool>(
    partySettingProvider(kPartyAlwaysOnTop),
    (bool? previous, bool next) =>
        unawaited(applyPartyAlwaysOnTop(onTop: next)),
    fireImmediately: true,
  );
}, name: 'partyAlwaysOnTopBinding');
