import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Device-local, desktop only: also keep messages unread while the window is
/// visible but another window (a game) has keyboard focus.
///
/// Off by default: a player reading Party on a second monitor sees those
/// messages, so marking them read is the expected behaviour, also when a
/// full-screen game runs on the other monitor. A minimised or tray-hidden
/// window always holds, whatever this says, and so does a window under a
/// full-screen game that Game mode detected on its monitor, or whose
/// monitor could not be worked out (see
/// [readHoldBehindFullScreenGameProvider]).
const PartyBoolSetting kHoldReadWhileUnfocused = PartyBoolSetting(
  'party_hold_read_visible_unfocused',
  defaultValue: false,
);

/// How long Party must stay in a reading state again (focused, or visible
/// with the hold off) before the open channel is marked read.
///
/// An Alt-Tab pass-through on the way to another window must not mark a
/// whole round's messages read. Tuned by feel; 500 ms is longer than a
/// quick pass and shorter than a deliberate glance.
const Duration kReadHoldRefocusDwell = Duration(milliseconds: 500);

/// Creates the refocus dwell timer. Tests replace it to fire by hand.
typedef ReadHoldTimerFactory =
    Timer Function(Duration duration, void Function() callback);

final Provider<ReadHoldTimerFactory> readHoldTimerFactoryProvider =
    Provider<ReadHoldTimerFactory>((Ref ref) => Timer.new);

/// Whether Game mode's full-screen detection says a game is in front of
/// Party's window.
///
/// The detector only runs on Windows, while Party is not focused and the
/// player left "Turn on in full-screen games" on; everywhere else this is
/// false. It holds when the game's monitor overlaps Party's window, and
/// also when that cannot be worked out (Party's window not found or
/// minimised, or a system call failed): leaving a message unread loses
/// nothing; marking a match's mentions read behind a game does. A window
/// wholly on another monitor beside the game is a visible, unfocused
/// window like any other, and [kHoldReadWhileUnfocused] decides.
final Provider<bool> readHoldBehindFullScreenGameProvider = Provider<bool>(
  (Ref ref) => ref.watch(
    partyOsQuietProvider.select(
      (OsQuietState s) => s.fullScreenGame && !s.gameBesideParty,
    ),
  ),
  name: 'readHoldBehindFullScreenGame',
);

/// Whether the user can be reading the open channel, ignoring the dwell.
///
/// [tracksDesktopWindow] is false on Android and iOS (the app lifecycle
/// already stops acks in the background there) and on a desktop whose window
/// was never tracked, where holding on a guess would leave every message
/// unread for good.
///
/// [behindFullScreenGame] holds a visible, unfocused window: a window left
/// open under a full-screen game on the same monitor (or where the monitor
/// is unknown) is visible to Windows but not to the player. A window beside
/// the game on another monitor passes false here. A focused window always
/// reads, so the detector's grace after the player tabs back cannot hold
/// reads.
bool resolveReadAttention({
  required bool tracksDesktopWindow,
  required WindowAttention attention,
  required bool holdWhileUnfocused,
  bool behindFullScreenGame = false,
}) {
  if (!tracksDesktopWindow) {
    return true;
  }
  return switch (attention) {
    WindowAttention.hidden => false,
    WindowAttention.visibleUnfocused =>
      !holdWhileUnfocused && !behindFullScreenGame,
    WindowAttention.focused => true,
  };
}

final NotifierProvider<PartyReadAttention, bool> partyReadAttentionProvider =
    NotifierProvider<PartyReadAttention, bool>(PartyReadAttention.new);

/// Whether the open channel may be marked read automatically, as far as the
/// window goes. The chat read viewport ANDs it into its foreground flag, so
/// every auto-ack path (the view model, the gateway watermark and the list)
/// honours it.
///
/// A drop applies when [windowAttentionProvider] reports it, which is after
/// that provider's own [kWindowAttentionPauseHold]: a message that arrives in
/// the first 300 ms after a minimise can still be marked read. A rise waits
/// [kReadHoldRefocusDwell].
class PartyReadAttention extends Notifier<bool> {
  Timer? _dwell;

  @override
  bool build() {
    ref.onDispose(_cancelDwell);
    final bool tracked = ref.watch(
      desktopWindowShownProvider.select((bool? shown) => shown != null),
    );
    if (!tracked) {
      _cancelDwell();
      return true;
    }
    ref
      ..listen<WindowAttention>(
        windowAttentionProvider,
        (WindowAttention? previous, WindowAttention next) => _sync(),
      )
      ..listen<WindowAttention>(
        rawWindowAttentionProvider,
        (WindowAttention? previous, WindowAttention next) => _sync(),
      )
      ..listen<bool>(
        partySettingProvider(kHoldReadWhileUnfocused),
        (bool? previous, bool next) => _sync(),
      )
      ..listen<bool>(
        readHoldBehindFullScreenGameProvider,
        (bool? previous, bool next) => _sync(),
      );
    return _target();
  }

  bool _reads(WindowAttention attention) => resolveReadAttention(
    tracksDesktopWindow: true,
    attention: attention,
    holdWhileUnfocused: ref.read(partySettingProvider(kHoldReadWhileUnfocused)),
    behindFullScreenGame: ref.read(readHoldBehindFullScreenGameProvider),
  );

  bool _target() => _reads(ref.read(windowAttentionProvider));

  // The dwell counts only time the window really is back: the held signal
  // would hide a drop for its first 300 ms, so a 200 ms pass would ack.
  bool _rawTarget() => _reads(ref.read(rawWindowAttentionProvider));

  void _sync() {
    if (!_target()) {
      _cancelDwell();
      state = false;
      return;
    }
    if (state) {
      return;
    }
    if (!_rawTarget()) {
      _cancelDwell();
      return;
    }
    _dwell ??= ref.read(readHoldTimerFactoryProvider)(
      kReadHoldRefocusDwell,
      _onDwellElapsed,
    );
  }

  void _onDwellElapsed() {
    _dwell = null;
    if (ref.mounted && _target() && _rawTarget()) {
      state = true;
    }
  }

  void _cancelDwell() {
    _dwell?.cancel();
    _dwell = null;
  }
}
