import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';

import '../../../helpers/input_modality_override.dart';
import '../../../helpers/test_l10n.dart';

const String kChipGuildId = 'guild-1';
const String kChipChannelId = 'voice-1';

const VoiceSessionState kChipConnected = VoiceSessionState(
  isConnected: true,
  guildId: kChipGuildId,
  channelId: kChipChannelId,
  activeConnectionId: 'conn-1',
);

class ChipTestSession extends VoiceSession {
  ChipTestSession(this._initial);

  final VoiceSessionState _initial;

  @override
  VoiceSessionState build() => _initial;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set(VoiceSessionState next) => state = next;
}

class ChipTestSettings extends VoiceSettings {
  ChipTestSettings([this._initial = const VoiceSettingsState()]);

  final VoiceSettingsState _initial;

  @override
  VoiceSettingsState build() => _initial;
}

class ChipTestKeybinds extends KeybindPreferences {
  ChipTestKeybinds(this._initial);

  final KeybindPreferencesState _initial;

  @override
  KeybindPreferencesState build() => _initial;
}

/// Push-to-talk on, bound to T.
final KeybindPreferencesState kPttBoundToT = KeybindPreferencesState(
  transmitMode: VoiceTransmitMode.pushToTalk,
  customKeybinds: <CustomKeybindEntry>[
    CustomKeybindEntry(
      id: 'ptt',
      action: keybindActionId(KeybindAction.voicePushToTalk),
      combo: const StoredKeybindCombo(key: 't', code: 'KeyT'),
    ),
  ],
);

/// Voice activity, no keys.
const KeybindPreferencesState kVoiceActivity = KeybindPreferencesState();

/// Settings where the voice-activity gate follows the player's voice.
const VoiceSettingsState kManualVadSettings = VoiceSettingsState(
  voiceProcessingMode: VoiceProcessingMode.custom,
  vadAutoSensitivity: false,
);

/// The player's own audio state, changeable from a test.
final NotifierProvider<ChipTestAudio, SelfAudioState> chipTestAudioProvider =
    NotifierProvider<ChipTestAudio, SelfAudioState>(ChipTestAudio.new);

class ChipTestAudio extends Notifier<SelfAudioState> {
  @override
  SelfAudioState build() => const SelfAudioState();

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set(SelfAudioState next) => state = next;
}

/// Overrides that put the player in a connected call with the real
/// microphone gate, transmit mode and status providers.
List<Override> chipCallOverrides({
  required ChipTestSession session,
  KeybindPreferencesState keybinds = kVoiceActivity,
  VoiceSettingsState settings = const VoiceSettingsState(),
}) => <Override>[
  voiceSessionProvider.overrideWith(() => session),
  voiceSettingsProvider.overrideWith(() => ChipTestSettings(settings)),
  keybindPreferencesProvider.overrideWith(() => ChipTestKeybinds(keybinds)),
  selfAudioStateProvider.overrideWith(
    (Ref ref) => ref.watch(chipTestAudioProvider),
  ),
  // A pointer device, so push-to-talk stays push-to-talk.
  inputModalityOverride(touch: false),
];

ThemeData chipTestTheme([FluxerColorTheme? colors]) {
  final FluxerColorTheme colorTheme = colors ?? buildDarkColorTheme();
  return buildFluxerTheme(
    colorTheme: colorTheme,
    textTheme: FluxerTextTheme.fromColors(colorTheme),
    layoutTheme: FluxerLayoutTheme.scaled(),
  );
}

/// The inline wrapper of the house tests: real MediaQuery, with
/// [disableAnimations] applied on top of it.
Widget chipTestApp({
  required List<Override> overrides,
  required Widget child,
  bool disableAnimations = false,
  ThemeData? theme,
}) => ProviderScope(
  overrides: overrides,
  child: MaterialApp(
    locale: kTestLocale,
    localizationsDelegates: fluxerLocalizationsDelegates,
    supportedLocales: FluxerLocalizations.supportedLocales,
    theme: theme ?? chipTestTheme(),
    builder: (BuildContext context, Widget? child) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(disableAnimations: disableAnimations),
      child: child!,
    ),
    home: Scaffold(body: child),
  ),
);
