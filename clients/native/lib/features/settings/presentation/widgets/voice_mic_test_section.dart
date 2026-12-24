import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:fluxer_app/core/system_permissions/media_permission_error.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_kind.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_service.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/audio_level_meter.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/system_permissions/media_permission_blocked_modal.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_noise_filter_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/services/voice_settings_applicator.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaker_route.dart';
import 'package:fluxer_app/features/voice/utils/audio/volume_utils.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/audio_devices/default_output_binding.dart';
import 'package:fluxer_app/party/audio_devices/mic_test_output.dart';
import 'package:fluxer_app/party/match_check/mic_test_monitor.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:livekit_client/livekit_client.dart';

class VoiceMicTestSection extends ConsumerStatefulWidget {
  const VoiceMicTestSection({this.monitor, super.key});

  /// Party (w9-match-check): follows the test and can stop it. Null, as on
  /// the audio settings page, changes nothing.
  final MicTestMonitor? monitor;

  @override
  ConsumerState<VoiceMicTestSection> createState() =>
      _VoiceMicTestSectionState();
}

class _VoiceMicTestSectionState extends ConsumerState<VoiceMicTestSection> {
  LocalAudioTrack? _track;
  AudioVisualizer? _visualizer;
  EventsListener<AudioVisualizerEvent>? _visualizerListener;
  RTCVideoRenderer? _playbackRenderer;
  RTCPeerConnection? _loopbackLocalPeerConnection;
  RTCPeerConnection? _loopbackRemotePeerConnection;
  final ValueNotifier<double> _levelNotifier = ValueNotifier<double>(0);
  bool _isRunning = false;

  // Party (w9-match-check): the number of the latest start. Stopping or
  // leaving bumps it, so a start still waiting for the system finds itself
  // out of date and closes what it opened instead of keeping the microphone.
  int _run = 0;

  // Party (w9-match-check): whether run [_run] is starting or running.
  bool _active = false;

  static const double _actionGap = 10;
  static const Map<String, dynamic> _loopbackConfiguration = <String, dynamic>{
    'iceServers': <Map<String, dynamic>>[],
    'sdpSemantics': 'unified-plan',
  };

  // Party (w9-match-check): lends the monitor this section's stop.
  @override
  void initState() {
    super.initState();
    widget.monitor?.attach(_stopTest);
  }

  @override
  void didUpdateWidget(VoiceMicTestSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.monitor, widget.monitor)) {
      oldWidget.monitor?.detach(_stopTest);
      widget.monitor?.attach(_stopTest);
    }
  }

  @override
  void dispose() {
    // Party (w9-match-check): cancel a start in progress too. The report
    // waits a microtask, because providers must not change while the tree is
    // being taken down.
    final MicTestMonitor? monitor = widget.monitor;
    monitor?.detach(_stopTest);
    if (_cancelRun() && monitor != null) {
      scheduleMicrotask(monitor.onStopped);
    }
    unawaited(_disposeTestResources());
    unawaited(releaseNativeVoiceAudioSession(kVoiceMicTestAudioOwner));
    _levelNotifier.dispose();
    super.dispose();
  }

  // Party (w9-match-check): helpers for the run number.
  bool _isStale(int run) => !mounted || run != _run;

  /// Makes the current run out of date. True when one was in progress.
  bool _cancelRun() {
    _run++;
    final bool wasActive = _active;
    _active = false;
    return wasActive;
  }

  void _failRun(int run, {required bool permissionDenied}) {
    if (_isStale(run) || !_active) {
      return;
    }
    _active = false;
    widget.monitor?.onFailed(permissionDenied: permissionDenied);
  }

  Future<void> _releaseSessionUnlessActive() async {
    if (!_active) {
      await releaseNativeVoiceAudioSession(kVoiceMicTestAudioOwner);
    }
  }

  /// Runs one teardown step. A failing step is logged and never skips the
  /// ones after it, so the microphone is always let go.
  Future<void> _teardownStep(FutureOr<void> Function() step) async {
    try {
      await step();
    } on Object catch (error, stackTrace) {
      talker.warning('Mic test teardown step failed', error, stackTrace);
    }
  }

  Future<void> _startTest() async {
    if (_isRunning || _active) {
      return;
    }
    if (ref.read(voiceSessionProvider).isConnected) {
      return;
    }
    // Party (w9-match-check): one numbered run, reported to the monitor.
    final int run = ++_run;
    _active = true;
    widget.monitor?.onStarting();
    try {
      await _openTest(run);
    } on Object catch (error) {
      _failRun(run, permissionDenied: isMediaPermissionDeniedError(error));
      rethrow;
    }
  }

  Future<void> _openTest(int run) async {
    final bool micOk = await ensureSystemPermission(
      context,
      SystemPermissionKind.microphone,
    );
    if (!micOk || _isStale(run)) {
      _failRun(run, permissionDenied: true);
      return;
    }
    await ref.read(voiceNoiseFilterProvider.notifier).prepareCapture();
    if (_isStale(run)) {
      return;
    }
    final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
    final VoiceSettingsApplicator applicator = ref.read(
      voiceSettingsApplicatorProvider,
    );
    try {
      await acquireNativeVoiceAudioSession(kVoiceMicTestAudioOwner);
      if (_isStale(run)) {
        await _releaseSessionUnlessActive();
        return;
      }
      await applicator.applySpeakerOutput(settings: settings);
      if (_isStale(run)) {
        await _releaseSessionUnlessActive();
        return;
      }
      await _configureOutputDevice(settings.outputDeviceId);
      if (_isStale(run)) {
        await _releaseSessionUnlessActive();
        return;
      }
      final LocalAudioTrack track = await LocalAudioTrack.create(
        applicator.buildAudioCaptureOptions(settings),
      );
      if (_isStale(run)) {
        await _teardownStep(track.stop);
        await _releaseSessionUnlessActive();
        return;
      }
      _track = track;
      await track.start();
      if (_isStale(run)) {
        // Starting after a stop marks the track live again.
        await _teardownStep(track.stop);
        await _releaseSessionUnlessActive();
        return;
      }
      await Helper.setVolume(
        inputVoiceVolumePercentToGain(settings.inputVolume),
        track.mediaStreamTrack,
      );
      if (_isStale(run)) {
        await _releaseSessionUnlessActive();
        return;
      }
      final AudioVisualizer visualizer = createVisualizer(
        track,
        options: const AudioVisualizerOptions(barCount: 8),
      );
      _visualizer = visualizer;
      _visualizerListener = visualizer.createListener()
        ..on<AudioVisualizerEvent>((AudioVisualizerEvent event) {
          if (_isStale(run)) {
            return;
          }
          final double level = _readVisualizerLevel(event);
          _levelNotifier.value = level;
          widget.monitor?.onLevel(level);
        });
      await visualizer.start();
      if (_isStale(run)) {
        // A stop before this point found nothing to stop yet.
        await _teardownStep(visualizer.stop);
        await _releaseSessionUnlessActive();
        return;
      }
      await _startPlayback(track, settings, run);
      if (_isStale(run)) {
        await _releaseSessionUnlessActive();
        return;
      }
      setState(() => _isRunning = true);
      widget.monitor?.onStarted();
    } on Object catch (error, stackTrace) {
      if (_isStale(run)) {
        // Party (w9-match-check): closing under a start makes its next step
        // fail; that is the stop working, not an error for the player.
        talker.debug('Cancelled mic test start ended with $error');
        await _releaseSessionUnlessActive();
        return;
      }
      talker.error('Failed to start mic test', error, stackTrace);
      final bool permissionDenied = isMediaPermissionDeniedError(error);
      _failRun(run, permissionDenied: permissionDenied);
      if (permissionDenied) {
        unawaited(
          handleMediaPermissionBlocked(MediaPermissionBlockedKind.microphone),
        );
      }
      await _stopTest();
    }
  }

  Future<void> _configureOutputDevice(String outputDeviceId) async {
    if (AudioManager.instance.canSwitchSpeakerphone) {
      return;
    }
    try {
      // Party (w4-default-output): on Windows, Default plays on the Windows
      // default device (a no-op elsewhere); a named device as before.
      await applyMicTestOutput(
        outputDeviceId: outputDeviceId,
        defaultHook: ref.read(defaultAudioOutputHookProvider),
        select: Helper.selectAudioOutput,
      );
    } on Object catch (error, stackTrace) {
      talker.warning('Failed to set mic test output device', error, stackTrace);
    }
  }

  Future<void> _startPlayback(
    LocalAudioTrack track,
    VoiceSettingsState settings,
    int run,
  ) async {
    final RTCVideoRenderer renderer = RTCVideoRenderer();
    try {
      await renderer.initialize();
    } on Object {
      await _teardownStep(renderer.dispose);
      rethrow;
    }
    // Party (w9-match-check): held only once ready. Disposing a renderer
    // that is still opening would leave its native half behind.
    if (_isStale(run)) {
      await _teardownStep(renderer.dispose);
      return;
    }
    _playbackRenderer = renderer;
    final double outputVolume = boostedVoiceVolumePercentToTrackVolume(
      settings.outputVolume,
    );
    final String? outputDeviceId = _resolveOutputDeviceId(
      settings.outputDeviceId,
    );
    final RTCPeerConnection localPeerConnection = await createPeerConnection(
      _loopbackConfiguration,
    );
    if (_isStale(run)) {
      await _closePeerConnection(localPeerConnection);
      return;
    }
    _loopbackLocalPeerConnection = localPeerConnection;
    final RTCPeerConnection remotePeerConnection = await createPeerConnection(
      _loopbackConfiguration,
    );
    if (_isStale(run)) {
      await _closePeerConnection(remotePeerConnection);
      return;
    }
    _loopbackRemotePeerConnection = remotePeerConnection;
    remotePeerConnection.onTrack = (RTCTrackEvent event) {
      if (!_isStale(run) &&
          event.track.kind == 'audio' &&
          event.streams.isNotEmpty) {
        renderer.srcObject = event.streams.first;
      }
    };
    await localPeerConnection.addTrack(
      track.mediaStreamTrack,
      track.mediaStream,
    );
    if (_isStale(run)) {
      return;
    }
    final RTCSessionDescription offer = await localPeerConnection.createOffer();
    if (_isStale(run)) {
      return;
    }
    await localPeerConnection.setLocalDescription(offer);
    if (_isStale(run)) {
      return;
    }
    await remotePeerConnection.setRemoteDescription(offer);
    if (_isStale(run)) {
      return;
    }
    final RTCSessionDescription answer = await remotePeerConnection
        .createAnswer();
    if (_isStale(run)) {
      return;
    }
    await remotePeerConnection.setLocalDescription(answer);
    if (_isStale(run)) {
      return;
    }
    await localPeerConnection.setRemoteDescription(answer);
    if (_isStale(run)) {
      return;
    }
    if (outputDeviceId != null) {
      await renderer.audioOutput(outputDeviceId);
    }
    if (_isStale(run)) {
      return;
    }
    await renderer.setVolume(outputVolume);
  }

  String? _resolveOutputDeviceId(String outputDeviceId) {
    if (outputDeviceId == kDefaultVoiceDeviceId || outputDeviceId.isEmpty) {
      return null;
    }
    return outputDeviceId;
  }

  double _readVisualizerLevel(AudioVisualizerEvent event) {
    double maxValue = 0;
    for (final Object? entry in event.event) {
      if (entry is num) {
        final double value = entry.toDouble();
        if (value > maxValue) {
          maxValue = value;
        }
      }
    }
    return maxValue.clamp(0, 1);
  }

  Future<void> _stopTest() async {
    // Party (w9-match-check): cancels a start in progress as well.
    if (_cancelRun()) {
      widget.monitor?.onStopped();
    }
    final int run = _run;
    await _disposeTestResources();
    await _releaseSessionUnlessActive();
    if (_isStale(run)) {
      return;
    }
    _levelNotifier.value = 0;
    setState(() => _isRunning = false);
  }

  // Party (w9-match-check): the fields are emptied before anything is
  // awaited, so overlapping calls release each resource once and a newer
  // run's resources are never cleared by an older call.
  Future<void> _disposeTestResources() async {
    final EventsListener<AudioVisualizerEvent>? listener = _visualizerListener;
    final AudioVisualizer? visualizer = _visualizer;
    final LocalAudioTrack? track = _track;
    _visualizerListener = null;
    _visualizer = null;
    _track = null;
    final Future<void> playback = _disposePlayback();
    if (listener != null) {
      await _teardownStep(listener.dispose);
    }
    if (visualizer != null) {
      await _teardownStep(visualizer.stop);
      await _teardownStep(visualizer.dispose);
    }
    await playback;
    if (track != null) {
      await _teardownStep(track.stop);
    }
  }

  Future<void> _disposePlayback() async {
    final RTCPeerConnection? local = _loopbackLocalPeerConnection;
    final RTCPeerConnection? remote = _loopbackRemotePeerConnection;
    final RTCVideoRenderer? renderer = _playbackRenderer;
    _loopbackLocalPeerConnection = null;
    _loopbackRemotePeerConnection = null;
    _playbackRenderer = null;
    if (local != null) {
      await _closePeerConnection(local);
    }
    if (remote != null) {
      await _closePeerConnection(remote);
    }
    if (renderer != null) {
      await _teardownStep(() => renderer.srcObject = null);
      await _teardownStep(renderer.dispose);
    }
  }

  Future<void> _closePeerConnection(RTCPeerConnection connection) async {
    await _teardownStep(connection.close);
    await _teardownStep(connection.dispose);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final colors = context.colors;
    final bool voiceSessionActive = ref.watch(
      voiceSessionProvider.select((VoiceSessionState state) => state.isInVoice),
    );
    final bool canInteract = !voiceSessionActive;
    final String actionLabel = _isRunning
        ? l10n.audioAndVideoMicTestStopLabel
        : l10n.audioAndVideoMicTestStartLabel;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.backgroundSecondary,
        borderRadius: layout.radiusLg,
        border: Border.all(color: colors.backgroundModifierAccent),
      ),
      child: Padding(
        padding: EdgeInsets.all(layout.s3),
        child: Row(
          children: [
            Expanded(
              child: ValueListenableBuilder<double>(
                valueListenable: _levelNotifier,
                builder: (BuildContext context, double level, Widget? child) {
                  return AudioLevelMeter(
                    level: _isRunning ? level : 0,
                    inactiveColor: colors.backgroundModifierAccent,
                    inactiveBorderColor: colors.textPrimary.withValues(
                      alpha: 0.1,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: _actionGap),
            _MicTestActionButton(
              isRunning: _isRunning,
              canInteract: canInteract,
              actionLabel: actionLabel,
              onStart: _startTest,
              onStop: _stopTest,
            ),
          ],
        ),
      ),
    );
  }
}

class _MicTestActionButton extends StatelessWidget {
  const _MicTestActionButton({
    required this.isRunning,
    required this.canInteract,
    required this.actionLabel,
    required this.onStart,
    required this.onStop,
  });

  final bool isRunning;
  final bool canInteract;
  final String actionLabel;
  final Future<void> Function() onStart;
  final Future<void> Function() onStop;

  @override
  Widget build(BuildContext context) {
    if (isRunning) {
      return FluxerButton.secondary(
        isSquare: true,
        size: FluxerButtonSize.small,
        icon: PhosphorIconsFill.stop,
        semanticLabel: actionLabel,
        onPressed: canInteract ? () => unawaited(onStop()) : null,
      );
    }

    return FluxerButton.primary(
      isSquare: true,
      size: FluxerButtonSize.small,
      icon: PhosphorIconsFill.play,
      semanticLabel: actionLabel,
      onPressedAsync: canInteract ? onStart : null,
    );
  }
}
