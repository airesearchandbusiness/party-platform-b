import 'package:flutter/widgets.dart' show IconData;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

typedef VoiceNotice =
    void Function(String Function(FluxerLocalizations l10n) text);

/// Tells the player that the camera went off without them doing it. Apart
/// from VoiceSession because the notices themselves depend on the session.
final Provider<VoiceNotice> voiceCameraNoticeProvider = _voiceNotice(
  PhosphorIconsBold.videoCameraSlash,
);

/// Tells the player that a microphone they picked is not the one in use.
final Provider<VoiceNotice> voiceMicrophoneNoticeProvider = _voiceNotice(
  PhosphorIconsBold.microphone,
);

Provider<VoiceNotice> _voiceNotice(IconData icon) => Provider<VoiceNotice>(
  (Ref ref) =>
      (String Function(FluxerLocalizations l10n) text) => ref
          .read(audioDeviceNoticesProvider.notifier)
          .postMessage(text(ref.read(appLocalizationsProvider)), icon: icon),
);
