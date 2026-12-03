import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/desktop_toasts/taskbar_attention.dart';

/// Window attention the test sets by hand; starts behind a game.
class FakeWindowAttention extends WindowAttentionNotifier {
  @override
  WindowAttention build() => WindowAttention.hidden;

  // A test drives it like the app's own events; a setter would read as
  // configuration.
  // ignore: use_setters_to_change_properties
  void set(WindowAttention value) => state = value;
}

/// One `FlashWindowEx` call.
typedef FlashCall = ({int hwnd, int flags, int count, int timeoutMs});

/// A taskbar backend that records flashes instead of calling user32.
class FakeTaskbar {
  final List<FlashCall> calls = <FlashCall>[];

  /// The window handle found; null means the window cannot be found.
  int? hwnd = 42;

  /// Whether the window is visible (false: hidden to the tray, so it has
  /// no taskbar button).
  bool visible = true;

  /// Whether a full-screen game in front hides the taskbar.
  bool obscured = false;

  TaskbarFlashBackend get backend => (
    flashWindow:
        ({
          required int hwnd,
          required int flags,
          required int count,
          required int timeoutMs,
        }) {
          calls.add((
            hwnd: hwnd,
            flags: flags,
            count: count,
            timeoutMs: timeoutMs,
          ));
          return 0;
        },
    isWindowVisible: (int _) => visible,
    findWindow: () => hwnd,
    taskbarObscured: () => obscured,
  );

  Override get override =>
      taskbarFlashBackendProvider.overrideWithValue(backend);
}

FakeWindowAttention fakeAttention(ProviderContainer container) =>
    container.read(windowAttentionProvider.notifier) as FakeWindowAttention;
