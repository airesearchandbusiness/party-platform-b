import 'package:fluxer_app/features/voice/domain/video_quality_caps.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/services/voice_settings_applicator.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/p2p_mode.dart';
import 'package:livekit_client/livekit_client.dart';

import 'fake_gateway_connection.dart';

/// One media call seen by [FakeVoiceSettingsApplicator]. `enabled` is the
/// requested microphone state for `setMicrophoneEnabled` and the
/// `microphoneEnabled` argument for `refreshMicrophone`; null otherwise.
typedef RecordedApplicatorCall = ({int sequence, String method, bool? enabled});

/// A [VoiceSettingsApplicator] whose media side effects (getUserMedia,
/// track publish, speaker routing) are recorded instead of performed.
/// Pure helpers such as `resolveProcessing` and `buildAudioCaptureOptions`
/// stay real.
class FakeVoiceSettingsApplicator extends VoiceSettingsApplicator {
  FakeVoiceSettingsApplicator({HarnessSequence? sequence})
    : sequence = sequence ?? HarnessSequence(),
      super(
        unavailableBackends: const <NoiseSuppressionBackend>{},
        videoQualityCaps: VideoQualityCaps.full,
      );

  static const String setMicrophoneEnabledCall = 'setMicrophoneEnabled';
  static const String refreshMicrophoneCall = 'refreshMicrophone';
  static const String refreshMicrophoneAfterRouteChangeCall =
      'refreshMicrophoneAfterRouteChange';
  static const String applySpeakerOutputCall = 'applySpeakerOutput';
  static const String applyInputVolumeCall = 'applyInputVolumeToMicrophone';
  static const String refreshCameraCall = 'refreshCamera';

  final HarnessSequence sequence;
  final List<RecordedApplicatorCall> calls = <RecordedApplicatorCall>[];

  /// When set, `setMicrophoneEnabled(enabled: true)` throws this after
  /// recording the call, modelling a microphone that cannot be opened.
  Exception? microphoneFailure;

  List<RecordedApplicatorCall> callsTo(String method) =>
      <RecordedApplicatorCall>[
        for (final RecordedApplicatorCall call in calls)
          if (call.method == method) call,
      ];

  void _record(String method, {bool? enabled}) {
    calls.add((sequence: sequence.next(), method: method, enabled: enabled));
  }

  /// The real implementation builds a fresh applicator per channel mode; the
  /// fake returns itself so every call stays recorded in one place.
  @override
  VoiceSettingsApplicator forChannelMode(VoiceChannelMode mode) => this;

  @override
  Future<void> setMicrophoneEnabled({
    required Room room,
    required VoiceSettingsState settings,
    required bool enabled,
    int? channelBitrate,
  }) async {
    _record(setMicrophoneEnabledCall, enabled: enabled);
    final Exception? failure = microphoneFailure;
    if (enabled && failure != null) {
      throw failure;
    }
  }

  @override
  Future<void> refreshMicrophone({
    required Room room,
    required VoiceSettingsState settings,
    required bool microphoneEnabled,
    int? channelBitrate,
  }) async {
    _record(refreshMicrophoneCall, enabled: microphoneEnabled);
  }

  @override
  Future<void> refreshMicrophoneAfterRouteChange({
    required Room room,
    required VoiceSettingsState settings,
    int? channelBitrate,
  }) async {
    _record(refreshMicrophoneAfterRouteChangeCall);
  }

  @override
  Future<void> applySpeakerOutput({
    required VoiceSettingsState settings,
  }) async {
    _record(applySpeakerOutputCall);
  }

  @override
  Future<void> applyInputVolumeToMicrophone({
    required LocalParticipant participant,
    required int inputVolumePercent,
  }) async {
    _record(applyInputVolumeCall);
  }

  @override
  Future<void> refreshCamera({
    required Room room,
    required VoiceSettingsState settings,
    required bool cameraEnabled,
  }) async {
    _record(refreshCameraCall, enabled: cameraEnabled);
  }
}
