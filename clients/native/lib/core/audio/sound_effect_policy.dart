import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_type_utils.dart';

const Set<String> kNotificationGatedSoundTypes = <String>{
  kSoundTypeMessage,
  kSoundTypeDirectMessage,
  kSoundTypeMention,
  kSoundTypeSameChannelMessage,
};

bool shouldPlaySoundEffect({
  required SoundPreferencesState soundPrefs,
  required String soundType,
  bool notificationsEnabled = true,
}) {
  if (kNotificationGatedSoundTypes.contains(soundType) &&
      !notificationsEnabled) {
    return false;
  }
  return soundPrefs.isSoundTypeEnabled(soundType);
}
