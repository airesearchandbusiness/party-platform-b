// Says once, in a short toast and to the screen reader, where the call's
// sound went after a device change. The toast is an in-app overlay (icon plus
// text, 5 seconds): it never raises the window or takes focus from a game.
//
// Notices only show while the player is in voice. A burst of changes (a
// Bluetooth headset drops its microphone and its output a moment apart)
// gives one notice: the same kind within kAudioDeviceNoticeCoalesceWindow is
// dropped, and a lost microphone and a lost output in that window merge into
// one "Headset disconnected" notice.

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
import 'package:fluxer_app/party/audio_devices/device_change_plan.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Notices of the same kind closer together than this show once.
const Duration kAudioDeviceNoticeCoalesceWindow = Duration(seconds: 3);

/// How long a device notice stays on screen.
const Duration kAudioDeviceNoticeDuration = Duration(seconds: 5);

/// Whether the player is in (or joining) a voice call. Tests override it.
final Provider<bool> audioDevicesInVoiceProvider = Provider<bool>(
  (Ref ref) => ref.watch(
    voiceSessionProvider.select((VoiceSessionState s) => s.isInVoice),
  ),
);

/// Reads a message to the screen reader once (does nothing without one).
/// Tests override it.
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
      notice.outputName ?? l10n.partyAudioDeviceDefaultSpeakers;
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

/// Holds the last notice shown (null before the first and after leaving).
class AudioDeviceNotices extends Notifier<DeviceNotice?> {
  DateTime? _shownAt;
  FluxerToast? _toast;

  @override
  DeviceNotice? build() {
    ref.listen<bool>(audioDevicesInVoiceProvider, (bool? _, bool inVoice) {
      if (!inVoice) {
        _clear();
      }
    });
    return null;
  }

  /// Shows [notice] unless it repeats or is covered by the one just shown.
  void post(DeviceNotice notice) {
    if (!ref.read(audioDevicesInVoiceProvider)) {
      return;
    }
    final DeviceNotice? merged = _coalesce(notice);
    if (merged == null) {
      return;
    }
    _show(merged);
  }

  /// Shows a one-off message in the same style (for example "Microphone is
  /// back"); not coalesced.
  void postMessage(String message, {required IconData icon}) {
    if (!ref.read(audioDevicesInVoiceProvider)) {
      return;
    }
    _present(message, icon: icon);
  }

  DeviceNotice? _coalesce(DeviceNotice next) {
    final DeviceNotice? last = state;
    final DateTime? shownAt = _shownAt;
    if (last == null ||
        shownAt == null ||
        clock.now().difference(shownAt) >= kAudioDeviceNoticeCoalesceWindow) {
      return next;
    }
    if (last.kind == next.kind) {
      return null;
    }
    if (_isLoss(last.kind) && _isLoss(next.kind)) {
      if (last.kind == DeviceNoticeKind.headsetLost) {
        return null;
      }
      // One lost half followed by the other: one headset notice.
      return DeviceNotice(
        DeviceNoticeKind.headsetLost,
        inputId: last.inputId ?? next.inputId,
        outputId: last.outputId ?? next.outputId,
        inputName: last.inputName ?? next.inputName,
        outputName: last.outputName ?? next.outputName,
      );
    }
    if (_isReturn(last.kind) && _isReturn(next.kind)) {
      return null;
    }
    return next;
  }

  void _show(DeviceNotice notice) {
    final FluxerLocalizations l10n = ref.read(appLocalizationsProvider);
    state = notice;
    _shownAt = clock.now();
    _present(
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
    );
  }

  void _present(
    String message, {
    required IconData icon,
    FluxerToastAction? action,
  }) {
    try {
      final FluxerToast toast = FluxerToast(
        message: message,
        duration: kAudioDeviceNoticeDuration,
        leading: Icon(icon, size: 20),
        action: action,
      );
      _toast = toast;
      ref.read(toastProvider.notifier).show(toast);
      ref.read(audioDeviceAnnouncerProvider)(message);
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

  void _clear() {
    final FluxerToast? toast = _toast;
    _toast = null;
    _shownAt = null;
    state = null;
    if (toast != null) {
      ref.read(toastProvider.notifier).hide(toast);
    }
  }
}
