// Says once, in a short toast, where the call's sound went after a device
// change. The toast is an in-app overlay (icon plus text, 5 seconds): it never
// raises the window or takes focus from a game. The toast overlay is a live
// region, so a screen reader reads it once; no separate announcement is made.
//
// Notices only show while the player is in voice. A burst of changes (a
// Bluetooth headset drops its microphone and its output a moment apart)
// gives one notice: a notice waits kAudioDeviceNoticeSettle before it shows,
// and a lost microphone and a lost output in that time become one "Headset
// disconnected" notice. After that, the same kind within
// kAudioDeviceNoticeCoalesceWindow is dropped.
//
// While the window is hidden (minimised, in the tray, app in the background)
// nothing would see the toast, so the latest notice is held and shown once
// when the window is back. While the window is visible but not focused it may
// be on a second monitor or behind a full-screen game, so the toast shows at
// once and the notice is also held, and shown again when Party is focused.

import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_output_route.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_announcer_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/audio_devices/device_change_plan.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Notices of the same kind closer together than this show once.
const Duration kAudioDeviceNoticeCoalesceWindow = Duration(seconds: 3);

/// How long a device notice stays on screen.
const Duration kAudioDeviceNoticeDuration = Duration(seconds: 5);

/// How long a device notice waits for the rest of its burst before it shows.
/// VoiceSession already waits 800 ms after the last device event; the two
/// halves of a Bluetooth headset can arrive more than that apart, which gives
/// two plans about a second apart. Waiting this long joins them.
const Duration kAudioDeviceNoticeSettle = Duration(milliseconds: 1200);

/// Whether a notice shown now could be seen: false while the window is
/// minimised, hidden to the tray or the app is in the background. Tests
/// override it.
final Provider<bool> audioDevicesWindowShownProvider = Provider<bool>((
  Ref ref,
) {
  try {
    return ref.watch(windowAttentionProvider) != WindowAttention.hidden;
  } on Object catch (e) {
    // Without an attention signal, show at once rather than hold for ever.
    talker.warning('[Party][Audio] Window attention unavailable: $e');
    return true;
  }
});

/// Whether the player is looking at Party now: the focused window. A window
/// that is only visible may be behind a full-screen game. Tests override it.
final Provider<bool> audioDevicesWindowFocusedProvider = Provider<bool>((
  Ref ref,
) {
  try {
    return ref.watch(windowAttentionProvider) == WindowAttention.focused;
  } on Object catch (e) {
    talker.warning('[Party][Audio] Window attention unavailable: $e');
    return true;
  }
});

/// Whether the player is in (or joining) a voice call. Tests override it.
final Provider<bool> audioDevicesInVoiceProvider = Provider<bool>(
  (Ref ref) => ref.watch(
    voiceSessionProvider.select((VoiceSessionState s) => s.isInVoice),
  ),
);

/// Reads a message to the screen reader once (does nothing without one).
/// Used only where nothing on screen is a live region (the Android
/// microphone banner); toasts are read through their live region. Tests
/// override it.
final Provider<void Function(String message)> audioDeviceAnnouncerProvider =
    Provider<void Function(String message)>(
      (Ref ref) =>
          (String message) =>
              ref.read(voiceCallAnnouncerProvider.notifier).announce(message),
    );

/// The text of [notice].
String audioDeviceNoticeText(FluxerLocalizations l10n, DeviceNotice notice) {
  final String microphone =
      notice.inputName ?? l10n.partyAudioDeviceDefaultMicrophone;
  final String speakers =
      notice.outputName ??
      switch (notice.outputRoute) {
        VoiceOutputRoute.bluetooth => l10n.partyAudioDeviceYourBluetoothHeadset,
        VoiceOutputRoute.headset => l10n.partyAudioDeviceYourHeadset,
        VoiceOutputRoute.speaker ||
        VoiceOutputRoute.earpiece ||
        null => l10n.partyAudioDeviceDefaultSpeakers,
      };
  return switch (notice.kind) {
    DeviceNoticeKind.inputLost => l10n.partyAudioDeviceInputLost(microphone),
    DeviceNoticeKind.outputLost => l10n.partyAudioDeviceOutputLost(speakers),
    DeviceNoticeKind.headsetLost => l10n.partyAudioDeviceHeadsetLost(
      microphone,
      speakers,
    ),
    DeviceNoticeKind.inputReturned => l10n.partyAudioDeviceReturned(
      notice.inputName ?? l10n.partyAudioDeviceYourHeadset,
    ),
    DeviceNoticeKind.outputReturned => l10n.partyAudioDeviceReturned(
      notice.outputName ?? l10n.partyAudioDeviceYourHeadset,
    ),
    DeviceNoticeKind.outputLostToSpeaker =>
      l10n.partyAudioDeviceOutputLostToSpeaker,
  };
}

IconData _iconFor(DeviceNoticeKind kind) => switch (kind) {
  DeviceNoticeKind.inputLost => PhosphorIconsBold.microphoneSlash,
  DeviceNoticeKind.outputLostToSpeaker => PhosphorIconsBold.speakerHigh,
  DeviceNoticeKind.outputLost ||
  DeviceNoticeKind.headsetLost ||
  DeviceNoticeKind.inputReturned ||
  DeviceNoticeKind.outputReturned => PhosphorIconsBold.headphones,
};

bool _isLoss(DeviceNoticeKind kind) =>
    kind == DeviceNoticeKind.inputLost ||
    kind == DeviceNoticeKind.outputLost ||
    kind == DeviceNoticeKind.headsetLost;

bool _isReturn(DeviceNoticeKind kind) =>
    kind == DeviceNoticeKind.inputReturned ||
    kind == DeviceNoticeKind.outputReturned;

/// The device notices of the current call.
final NotifierProvider<AudioDeviceNotices, DeviceNotice?>
audioDeviceNoticesProvider =
    NotifierProvider<AudioDeviceNotices, DeviceNotice?>(AudioDeviceNotices.new);

/// One toast to show.
class _Presentation {
  const _Presentation(this.message, {required this.icon, this.action});

  final String message;
  final IconData icon;
  final FluxerToastAction? action;
}

/// Holds the last notice decided on (null before the first and after
/// leaving); it may still be settling or held for a hidden window.
class AudioDeviceNotices extends Notifier<DeviceNotice?> {
  DateTime? _shownAt;
  FluxerToast? _toast;

  /// The notice waiting out [kAudioDeviceNoticeSettle].
  DeviceNotice? _settling;
  Timer? _settleTimer;

  /// What to show when the window is back, and the notice it came from (for
  /// merging a later loss into it).
  _Presentation? _held;
  DeviceNotice? _heldNotice;

  @override
  DeviceNotice? build() {
    ref
      ..onDispose(_cancelSettle)
      ..listen<bool>(audioDevicesInVoiceProvider, (bool? _, bool inVoice) {
        if (!inVoice) {
          _clear();
        }
      })
      ..listen<bool>(audioDevicesWindowShownProvider, (bool? _, bool shown) {
        if (shown) {
          _showHeld();
        }
      })
      ..listen<bool>(audioDevicesWindowFocusedProvider, (
        bool? _,
        bool focused,
      ) {
        if (focused) {
          _showHeld();
        }
      });
    return null;
  }

  /// Shows [notice] after [kAudioDeviceNoticeSettle], joined with the rest
  /// of its burst, unless it repeats or is covered by the one just shown.
  void post(DeviceNotice notice) {
    if (!ref.read(audioDevicesInVoiceProvider)) {
      return;
    }
    final DeviceNotice? settling = _settling;
    if (settling != null) {
      _settling = _merge(settling, notice) ?? settling;
      return;
    }
    final DeviceNotice? merged = _coalesce(notice);
    if (merged == null) {
      return;
    }
    _settling = merged;
    _settleTimer = Timer(kAudioDeviceNoticeSettle, _settled);
  }

  /// Shows a one-off message in the same style (for example "Microphone is
  /// back"), at once; not coalesced.
  void postMessage(String message, {required IconData icon}) {
    if (!ref.read(audioDevicesInVoiceProvider)) {
      return;
    }
    _deliver(_Presentation(message, icon: icon), notice: null);
  }

  /// [next] against the notice shown last, inside the coalesce window.
  DeviceNotice? _coalesce(DeviceNotice next) {
    final DeviceNotice? last = state;
    final DateTime? shownAt = _shownAt;
    if (last == null ||
        shownAt == null ||
        clock.now().difference(shownAt) >= kAudioDeviceNoticeCoalesceWindow) {
      return next;
    }
    return _merge(last, next);
  }

  /// One notice covering [earlier] and [next], or null when [earlier]
  /// already says it all.
  DeviceNotice? _merge(DeviceNotice earlier, DeviceNotice next) {
    if (earlier.kind == next.kind) {
      return null;
    }
    if (_isLoss(earlier.kind) && _isLoss(next.kind)) {
      if (earlier.kind == DeviceNoticeKind.headsetLost) {
        return null;
      }
      // One lost half followed by the other: one headset notice.
      return DeviceNotice(
        DeviceNoticeKind.headsetLost,
        inputId: earlier.inputId ?? next.inputId,
        outputId: earlier.outputId ?? next.outputId,
        inputName: earlier.inputName ?? next.inputName,
        outputName: earlier.outputName ?? next.outputName,
      );
    }
    if (_isReturn(earlier.kind) && _isReturn(next.kind)) {
      return null;
    }
    return next;
  }

  void _settled() {
    _settleTimer = null;
    final DeviceNotice? notice = _settling;
    _settling = null;
    if (notice == null || !ref.mounted) {
      return;
    }
    if (!ref.read(audioDevicesInVoiceProvider)) {
      return;
    }
    _show(notice);
  }

  void _show(DeviceNotice next) {
    final DeviceNotice? held = _heldNotice;
    // Still unseen: a later loss joins the held one whatever the time
    // between them, so the player learns about both halves.
    final DeviceNotice notice = held != null && !_focused()
        ? _merge(held, next) ?? held
        : next;
    final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
    state = notice;
    _shownAt = clock.now();
    _deliver(
      _Presentation(
        audioDeviceNoticeText(l10n, notice),
        icon: _iconFor(notice.kind),
        action:
            notice.kind == DeviceNoticeKind.outputLostToSpeaker &&
                notice.canUseEarpiece
            ? FluxerToastAction(
                label: l10n.partyAudioDeviceUseEarpieceAction,
                onPressed: _useEarpiece,
              )
            : null,
      ),
      notice: notice,
    );
  }

  bool _focused() =>
      ref.read(audioDevicesWindowShownProvider) &&
      ref.read(audioDevicesWindowFocusedProvider);

  /// Shows [presentation] now unless the window is hidden, and holds it (the
  /// latest wins) until Party is focused unless it is focused now: a visible
  /// but unfocused window may be behind a full-screen game.
  void _deliver(_Presentation presentation, {required DeviceNotice? notice}) {
    final bool shown = ref.read(audioDevicesWindowShownProvider);
    if (shown && ref.read(audioDevicesWindowFocusedProvider)) {
      _held = null;
      _heldNotice = null;
    } else {
      _held = presentation;
      _heldNotice = notice;
    }
    if (shown) {
      _present(presentation);
    }
  }

  void _showHeld() {
    final _Presentation? held = _held;
    _held = null;
    _heldNotice = null;
    if (held == null || !ref.read(audioDevicesInVoiceProvider)) {
      return;
    }
    if (state != null) {
      _shownAt = clock.now();
    }
    _present(held);
  }

  void _present(_Presentation presentation) {
    try {
      final FluxerToast toast = FluxerToast(
        message: presentation.message,
        duration: kAudioDeviceNoticeDuration,
        leading: Icon(presentation.icon, size: 20),
        action: presentation.action,
      );
      _toast = toast;
      // The toast overlay is a live region: the screen reader reads it once.
      ref.read(toastProvider.notifier).show(toast);
    } on Object catch (e, st) {
      talker.error('[Party][Audio] Device notice failed: $e', e, st);
    }
  }

  void _useEarpiece() {
    unawaited(
      ref
          .read(voiceSettingsProvider.notifier)
          .setOutputRoute(VoiceOutputRoute.earpiece),
    );
  }

  void _cancelSettle() {
    _settleTimer?.cancel();
    _settleTimer = null;
    _settling = null;
  }

  void _clear() {
    _cancelSettle();
    _held = null;
    _heldNotice = null;
    final FluxerToast? toast = _toast;
    _toast = null;
    _shownAt = null;
    state = null;
    if (toast != null) {
      ref.read(toastProvider.notifier).hide(toast);
    }
  }
}
