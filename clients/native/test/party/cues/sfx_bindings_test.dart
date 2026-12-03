import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/domain/voice_media_participant.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/services/mesh/voice_mesh_transport.dart';
import 'package:fluxer_app/party/cues/self_cue_settings.dart';
import 'package:fluxer_app/party/cues/sfx_bindings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Streamer extends StreamerMode {
  _Streamer({required this.on});

  final bool on;

  @override
  StreamerModeState build() => StreamerModeState(manualEnabled: on);
}

class _Voice extends LocalVoiceState {
  _Voice({required this.deaf});

  final bool deaf;

  @override
  LocalVoiceStateData build() => LocalVoiceStateData(selfDeaf: deaf);
}

class _Participant implements VoiceMediaParticipant {
  @override
  // Only counted, never read.
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Mesh extends ChangeNotifier implements VoiceMeshTransport {
  _Mesh(int count)
    : _participants = List<VoiceMediaParticipant>.generate(
        count,
        (_) => _Participant(),
      );

  final List<VoiceMediaParticipant> _participants;

  @override
  Iterable<VoiceMediaParticipant> get participants => _participants;

  @override
  // Only the participants are read.
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Session extends VoiceSession {
  _Session(this.count);

  final int count;

  @override
  VoiceSessionState build() => VoiceSessionState(mesh: _Mesh(count));
}

final Provider<bool Function(FluxerSfxClip clip)> _suppressor =
    Provider<bool Function(FluxerSfxClip clip)>(partySfxSuppressorFor);

final Provider<double Function(FluxerSfxClip clip)> _scale =
    Provider<double Function(FluxerSfxClip clip)>(partySelfCueScaleFor);

ProviderContainer _container({
  bool streamer = false,
  bool deaf = false,
  int participants = 3,
}) {
  final ProviderContainer container = ProviderContainer(
    overrides: [
      streamerModeProvider.overrideWith(() => _Streamer(on: streamer)),
      localVoiceStateProvider.overrideWith(() => _Voice(deaf: deaf)),
      voiceSessionProvider.overrideWith(() => _Session(participants)),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  group('partySfxSuppressorFor', () {
    test('nothing is held back by default', () {
      final bool Function(FluxerSfxClip) suppress = _container().read(
        _suppressor,
      );
      expect(suppress(FluxerSfxClip.userJoin), isFalse);
      expect(suppress(FluxerSfxClip.message), isFalse);
    });

    test('reads streamer mode: a message is held back', () {
      final bool Function(FluxerSfxClip) suppress = _container(
        streamer: true,
      ).read(_suppressor);
      expect(suppress(FluxerSfxClip.message), isTrue);
      expect(suppress(FluxerSfxClip.mute), isFalse);
    });

    test('reads deafen: a teammate join is held back', () {
      final bool Function(FluxerSfxClip) suppress = _container(
        deaf: true,
      ).read(_suppressor);
      expect(suppress(FluxerSfxClip.userJoin), isTrue);
      expect(suppress(FluxerSfxClip.message), isFalse);
    });

    test('reads the call size: joins stop above the cap', () {
      final bool Function(FluxerSfxClip) suppress = _container(
        participants: 30,
      ).read(_suppressor);
      expect(suppress(FluxerSfxClip.userJoin), isTrue);
    });
  });

  group('partySelfCueScaleFor', () {
    test('reads the own-cue volume setting at play time', () {
      final ProviderContainer container = _container();
      final double Function(FluxerSfxClip) scale = container.read(_scale);
      expect(scale(FluxerSfxClip.mute), 1);

      container
          .read(partySettingProvider(kPartySelfCueVolume).notifier)
          .set(30);

      expect(scale(FluxerSfxClip.mute), closeTo(0.3, 1e-9));
      expect(scale(FluxerSfxClip.pttActive), closeTo(0.3, 1e-9));
      expect(scale(FluxerSfxClip.voiceConnectionLost), 1);
    });
  });
}
