import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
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
}

FakeWindowAttention fakeAttention(ProviderContainer container) =>
    container.read(windowAttentionProvider.notifier) as FakeWindowAttention;
