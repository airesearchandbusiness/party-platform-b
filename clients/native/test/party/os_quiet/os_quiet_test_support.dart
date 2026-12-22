import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/os_quiet/fullscreen_placement.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/os_quiet/windows_user_notification_state.dart';

/// Window attention the test moves by hand.
class FakeWindowAttention extends WindowAttentionNotifier {
  FakeWindowAttention([this._initial = WindowAttention.focused]);

  final WindowAttention _initial;

  @override
  WindowAttention build() => _initial;

  // A setter would not read like the platform event it stands in for.
  // ignore: use_setters_to_change_properties
  void set(WindowAttention value) => state = value;
}

/// A probe that returns [next] and counts its calls.
class FakeProbe {
  OsQuietSample next = const OsQuietSample(quns: Quns.acceptsNotifications);
  int calls = 0;

  OsQuietSample call() {
    calls++;
    return next;
  }

  void game() => next = const OsQuietSample(quns: Quns.runningD3dFullScreen);

  void normal() => next = const OsQuietSample(quns: Quns.acceptsNotifications);

  void quietHours() => next = const OsQuietSample(quns: Quns.quietTime);

  /// An exclusive Direct3D game on another monitor than Party's window.
  void gameBeside() => next = const OsQuietSample(
    quns: Quns.runningD3dFullScreen,
    placement: FullScreenPlacement.besideParty,
  );

  /// A borderless full-screen game on another monitor than Party's window.
  void borderlessBeside() => next = const OsQuietSample(
    quns: Quns.busy,
    foregroundFullScreen: true,
    placement: FullScreenPlacement.besideParty,
  );

  /// An exclusive Direct3D game on Party's monitor.
  void gameCovering() => next = const OsQuietSample(
    quns: Quns.runningD3dFullScreen,
    placement: FullScreenPlacement.coversParty,
  );

  /// A borderless full-screen game on Party's monitor.
  void borderlessCovering() => next = const OsQuietSample(
    quns: Quns.busy,
    foregroundFullScreen: true,
    placement: FullScreenPlacement.coversParty,
  );

  /// An exclusive Direct3D game on one of the monitors Party reaches over.
  void gameStraddling() => next = const OsQuietSample(
    quns: Quns.runningD3dFullScreen,
    placement: FullScreenPlacement.overlapsParty,
  );

  /// A borderless full-screen game whose monitor could not be compared.
  void borderlessUnknown() =>
      next = const OsQuietSample(quns: Quns.busy, foregroundFullScreen: true);

  /// No game, though the window in front fills Party's whole monitor.
  void normalCovering() => next = const OsQuietSample(
    quns: Quns.acceptsNotifications,
    placement: FullScreenPlacement.coversParty,
  );

  /// No game, while the foreground window is on another monitor.
  void normalBeside() => next = const OsQuietSample(
    quns: Quns.acceptsNotifications,
    placement: FullScreenPlacement.besideParty,
  );
}

FakeWindowAttention fakeAttention(ProviderContainer container) =>
    container.read(windowAttentionProvider.notifier) as FakeWindowAttention;
