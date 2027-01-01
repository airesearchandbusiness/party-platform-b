import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Tells the player that the camera went off without them doing it. Apart
/// from VoiceSession because the notices themselves depend on the session.
final Provider<void Function(String Function(FluxerLocalizations l10n) text)>
voiceCameraNoticeProvider =
    Provider<void Function(String Function(FluxerLocalizations l10n) text)>(
      (Ref ref) =>
          (String Function(FluxerLocalizations l10n) text) => ref
              .read(audioDeviceNoticesProvider.notifier)
              .postMessage(
                text(ref.read(appLocalizationsProvider)),
                icon: PhosphorIconsBold.videoCameraSlash,
              ),
    );
