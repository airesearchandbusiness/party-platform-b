import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_transmit_provider.dart';

import '../../helpers/input_modality_override.dart';
import '../support/voice_session_harness.dart';

class _PushToTalk extends KeybindPreferences {
  @override
  KeybindPreferencesState build() => KeybindPreferencesState(
    transmitMode: VoiceTransmitMode.pushToTalk,
    customKeybinds: <CustomKeybindEntry>[
      CustomKeybindEntry(
        id: 'ptt',
        action: keybindActionId(KeybindAction.voicePushToTalk),
        combo: const StoredKeybindCombo(key: 'v', code: 'KeyV'),
      ),
    ],
  );
}

// A desktop with a keyboard (tests default to Android, where a touch
// device falls back to voice activity).
final List<Override> _pushToTalk = <Override>[
  keybindPreferencesProvider.overrideWith(_PushToTalk.new),
  inputModalityOverride(touch: false),
];

const VoiceSettingsState _previous = VoiceSettingsState();

Future<void> _seedVoiceChannel(
  VoiceSessionHarness harness, {
  required int bitrate,
}) async {
  final FluxerDatabase db = harness.container.read(fluxerDatabaseProvider);
  await db.channelDao.upsertChannel(
    ChannelsCompanion.insert(
      id: 'harness-voice',
      guildId: 'harness-guild',
      name: 'voice',
      type: const Value(2),
      bitrate: Value(bitrate),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('push-to-talk gate after a LiveKit microphone restart', () {
    test('a settings republish re-applies the closed gate', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
        overrides: _pushToTalk,
      );
      expect(harness.container.read(voiceMicrophoneGateOpenProvider), isFalse);
      harness.gateCalls.clear();

      await harness.session.debugOnVoiceSettingsChanged(
        _previous,
        _previous.copyWith(inputDeviceId: 'usb-mic'),
      );

      expect(
        harness.applicator.callsTo(
          FakeVoiceSettingsApplicator.refreshMicrophoneCall,
        ),
        hasLength(1),
      );
      expect(harness.gateCalls, <bool>[false]);
    });

    test('a settings republish keeps a held key transmitting', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
        overrides: _pushToTalk,
      );
      harness.container
          .read(voiceTransmitHoldProvider.notifier)
          .pressPushToTalk();
      await harness.pumpMicrotasks();
      harness.gateCalls.clear();

      await harness.session.debugOnVoiceSettingsChanged(
        _previous,
        _previous.copyWith(inputDeviceId: 'usb-mic'),
      );

      expect(harness.gateCalls, <bool>[true]);
    });

    test('a channel bitrate change re-applies the closed gate', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
        overrides: _pushToTalk,
      );
      await _seedVoiceChannel(harness, bitrate: 96000);
      harness.gateCalls.clear();

      await harness.session.handleChannelUpdated('harness-voice');

      expect(
        harness.applicator
            .callsTo(FakeVoiceSettingsApplicator.refreshMicrophoneCall)
            .single
            .enabled,
        isTrue,
      );
      expect(harness.gateCalls, <bool>[false]);
    });
  });

  group('mesh', () {
    test('a settings refresh never opens the mesh gate', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
        mesh: true,
        overrides: _pushToTalk,
      );
      harness.mesh!.calls.clear();

      await harness.session.debugOnVoiceSettingsChanged(
        _previous,
        _previous.copyWith(inputDeviceId: 'usb-mic'),
      );

      // The mesh transport keeps its own gate across a refresh
      // (VoiceMeshTransport.refreshMicrophone re-applies _micGateOpen).
      expect(
        harness.mesh!.callsTo(FakeVoiceMeshTransport.refreshMicrophoneCall),
        hasLength(1),
      );
      expect(
        harness.mesh!.callsTo(FakeVoiceMeshTransport.setMicrophoneGateCall),
        isEmpty,
      );
    });

    test('a channel bitrate change keeps the mesh gate closed', () async {
      final VoiceSessionHarness harness = VoiceSessionHarness.create(
        inVoice: true,
        mesh: true,
        overrides: _pushToTalk,
      );
      await _seedVoiceChannel(harness, bitrate: 96000);
      harness.mesh!.calls.clear();

      await harness.session.handleChannelUpdated('harness-voice');

      expect(
        harness.mesh!
            .callsTo(FakeVoiceMeshTransport.setMicrophoneGateCall)
            .map((RecordedMeshCall call) => call.value),
        <bool?>[false],
      );
    });
  });
}
