import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_output_route.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';

import '../../../helpers/test_l10n.dart';

/// Whether the fake session is in voice; flip it with [InVoiceHolder.set].
class InVoiceHolder extends Notifier<bool> {
  @override
  bool build() => true;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set({required bool inVoice}) => state = inVoice;
}

final NotifierProvider<InVoiceHolder, bool> inVoiceHolderProvider =
    NotifierProvider<InVoiceHolder, bool>(InVoiceHolder.new);

/// Records the screen-reader announcements.
class RecordedAnnouncements {
  final List<String> messages = <String>[];
}

/// A [VoiceSettings] that records output route changes.
class RecordingVoiceSettings extends VoiceSettings {
  final List<VoiceOutputRoute> routes = <VoiceOutputRoute>[];

  @override
  VoiceSettingsState build() => const VoiceSettingsState();

  @override
  Future<void> setOutputRoute(VoiceOutputRoute route) async {
    routes.add(route);
  }
}

/// Overrides for the notices and the Android microphone state: in voice
/// per [inVoiceHolderProvider], English text, recorded announcements.
List<Override> audioDeviceNoticeOverrides(RecordedAnnouncements announced) =>
    <Override>[
      audioDevicesInVoiceProvider.overrideWith(
        (Ref ref) => ref.watch(inVoiceHolderProvider),
      ),
      audioDeviceAnnouncerProvider.overrideWithValue(announced.messages.add),
      appLocalizationsProvider.overrideWithValue(testL10n),
    ];
