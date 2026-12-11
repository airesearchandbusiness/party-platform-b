// "Default" output on Windows (Party, w4-default-output).
//
// The audio engine (flutter_webrtc) plays on a device chosen by id only, and
// keeps that choice for the whole app run. Upstream therefore did nothing
// for Default: the call kept playing on the last device picked by name, and
// a change of the Windows default during a call was not followed.
//
// Here Default is turned into the id of the device Windows uses as its
// default playback device and selected through the same call an explicit
// device uses (Helper.selectAudioOutput):
// - defaultAudioOutputHookProvider: VoiceSession and the mic test call it
//   wherever upstream returned early for Default (join, reconnect, region
//   change, picking Default, the reset to Default after an unplug, the start
//   of the mic test);
// - defaultOutputBindingProvider, registered in party_shell_bindings.dart:
//   follows a change of the Windows default while in a call.
// Off Windows there is no source, and both do nothing.

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' show Helper;
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/audio_route_recovery.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_binding.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';
import 'package:fluxer_app/party/audio_devices/default_output.dart';
import 'package:fluxer_app/party/audio_devices/windows_default_output_source.dart';
import 'package:livekit_client/livekit_client.dart' show Hardware, MediaDevice;

/// Where the system's default playback device comes from.
abstract class SystemDefaultOutputSource {
  /// The id of the default playback device, or null when there is none or
  /// it cannot be read.
  Future<String?> currentDefaultOutputId();

  /// Fires whenever the system changes its default playback device.
  Stream<void> get changes;
}

/// The default playback device source: Windows only, null elsewhere (which
/// turns this whole feature off).
final Provider<SystemDefaultOutputSource?> systemDefaultOutputSourceProvider =
    Provider<SystemDefaultOutputSource?>((Ref ref) {
      if (kIsWeb || defaultTargetPlatform != TargetPlatform.windows) {
        return null;
      }
      return WindowsDefaultOutputSource();
    });

/// Selects the audio engine's playout device by id.
typedef AudioOutputSelector = Future<void> Function(String deviceId);

/// The playout selection call; tests record it instead.
final Provider<AudioOutputSelector> audioOutputSelectorProvider =
    Provider<AudioOutputSelector>((Ref ref) => Helper.selectAudioOutput);

/// How long to wait after a change of the Windows default before acting:
/// Windows sends bursts (one per role, and again when a device settles).
const Duration kDefaultOutputChangeDebounce = Duration(milliseconds: 300);

/// Turns Default into the Windows default device and selects it.
///
/// One instance per container ([defaultOutputApplierProvider]), so the hook
/// and the binding share [lastAppliedId]. It never writes the voice settings,
/// the preferred-device record or the device recovery memory.
class DefaultOutputApplier {
  DefaultOutputApplier(this._ref);

  final Ref _ref;

  /// The device this applier selected last, if any.
  String? get lastAppliedId => _lastAppliedId;
  String? _lastAppliedId;

  Completer<void>? _running;
  bool _rerun = false;
  bool _rerunForce = false;

  /// Whether every call folded into the next run allows the list retry;
  /// null while none is folded.
  bool? _rerunRetry;

  /// Completes the list-retry wait early when another call arrives.
  Completer<bool>? _retryWake;

  /// Selects the Windows default device when the output is Default.
  ///
  /// [force] selects it even when it is [lastAppliedId] (another selection
  /// may have moved the engine since). [retryWhenUnlisted] waits
  /// [kAudioDeviceListRefreshDebounce] and lists the devices once more when
  /// the default is not listed yet: only the follow binding asks for it,
  /// because the engine's list can lag behind a change event. The hook does
  /// not, so a join or reconnect never waits for it before the microphone
  /// starts.
  ///
  /// A call made while one runs cuts a list-retry wait short and is folded
  /// into one more run at the end, which retries only when every folded
  /// call asked for it; its future completes with that run.
  Future<void> apply({required bool force, required bool retryWhenUnlisted}) {
    final Completer<void>? running = _running;
    if (running != null) {
      _rerun = true;
      _rerunForce = _rerunForce || force;
      _rerunRetry = (_rerunRetry ?? true) && retryWhenUnlisted;
      final Completer<bool>? wake = _retryWake;
      if (wake != null && !wake.isCompleted) {
        wake.complete(false);
      }
      return running.future;
    }
    final Completer<void> completer = Completer<void>();
    _running = completer;
    unawaited(
      _run(
        force: force,
        retryWhenUnlisted: retryWhenUnlisted,
        completer: completer,
      ),
    );
    return completer.future;
  }

  Future<void> _run({
    required bool force,
    required bool retryWhenUnlisted,
    required Completer<void> completer,
  }) async {
    bool nextForce = force;
    bool nextRetry = retryWhenUnlisted;
    try {
      while (true) {
        await _applyOnce(force: nextForce, retryWhenUnlisted: nextRetry);
        if (!_rerun || !_ref.mounted) {
          break;
        }
        nextForce = _rerunForce;
        nextRetry = _rerunRetry ?? false;
        _rerun = false;
        _rerunForce = false;
        _rerunRetry = null;
      }
    } on Object catch (e, st) {
      talker.error('[Party][Audio] Default output failed: $e', e, st);
    } finally {
      _rerun = false;
      _rerunForce = false;
      _rerunRetry = null;
      _running = null;
      completer.complete();
    }
  }

  /// Waits for the engine's device list to catch up. Returns false when
  /// another call cut the wait short (its run lists the devices again).
  Future<bool> _waitForListRefresh() async {
    final Completer<bool> wake = Completer<bool>();
    _retryWake = wake;
    final Timer timer = Timer(kAudioDeviceListRefreshDebounce, () {
      if (!wake.isCompleted) {
        wake.complete(true);
      }
    });
    try {
      return await wake.future;
    } finally {
      timer.cancel();
      _retryWake = null;
    }
  }

  Future<void> _applyOnce({
    required bool force,
    required bool retryWhenUnlisted,
  }) async {
    final SystemDefaultOutputSource? source = _ref.read(
      systemDefaultOutputSourceProvider,
    );
    if (source == null) {
      return;
    }
    final String? systemId = await source.currentDefaultOutputId();
    if (!_ref.mounted) {
      return;
    }
    List<String>? listed = await _listOutputs();
    if (listed == null || !_ref.mounted) {
      return;
    }
    DefaultOutputAction action = _decide(listed, systemId, force: force);
    if (action case DefaultOutputUnresolved(
      gap: DefaultOutputGap.notListed,
    ) when retryWhenUnlisted) {
      // The engine's device list can lag behind Windows: try once more.
      final bool waited = await _waitForListRefresh();
      if (!waited || !_ref.mounted) {
        return;
      }
      listed = await _listOutputs();
      if (listed == null || !_ref.mounted) {
        return;
      }
      action = _decide(listed, systemId, force: force);
    }
    switch (action) {
      case DefaultOutputNotDefault():
      case DefaultOutputAlreadyApplied():
        return;
      case DefaultOutputUnresolved(:final DefaultOutputGap gap):
        talker.info(
          '[Party][Audio] Default output left as it is (${gap.name})',
        );
      case DefaultOutputSelect(:final String deviceId):
        try {
          await _ref.read(audioOutputSelectorProvider)(deviceId);
          _lastAppliedId = deviceId;
        } on Object catch (e) {
          talker.warning('[Party][Audio] Could not select default output: $e');
        }
    }
  }

  /// Reads the output setting now, so a device picked by name while the
  /// reads above were pending wins.
  DefaultOutputAction _decide(
    List<String> listed,
    String? systemId, {
    required bool force,
  }) => resolveDefaultOutput(
    configuredOutputId: _ref.read(voiceSettingsProvider).outputDeviceId,
    listedOutputIds: listed,
    systemDefaultEndpointId: systemId,
    lastAppliedId: _lastAppliedId,
    force: force,
  );

  Future<List<String>?> _listOutputs() async {
    try {
      final AudioDeviceEnumerator? enumerate = _ref.read(
        audioDeviceEnumeratorProvider,
      );
      final List<MediaDevice>? devices = enumerate != null
          ? await enumerate()
          : await Hardware.instance.enumerateDevices();
      if (devices == null) {
        talker.info('[Party][Audio] No device list for the default output');
        return null;
      }
      return <String>[
        for (final MediaDevice device in devices)
          if (device.kind == 'audiooutput') device.deviceId,
      ];
    } on Object catch (e) {
      talker.warning('[Party][Audio] Could not list devices: $e');
      return null;
    }
  }
}

/// The one [DefaultOutputApplier] of the app run.
final Provider<DefaultOutputApplier> defaultOutputApplierProvider =
    Provider<DefaultOutputApplier>(DefaultOutputApplier.new);

/// What VoiceSession and the mic test run when the output is Default:
/// selects the Windows default device (always, even when it was selected
/// before). It never waits for the list retry: VoiceSession awaits it
/// before the microphone starts. Elsewhere it completes at once and does
/// nothing.
final Provider<Future<void> Function()> defaultAudioOutputHookProvider =
    Provider<Future<void> Function()>((Ref ref) {
      if (ref.watch(systemDefaultOutputSourceProvider) == null) {
        return () async {};
      }
      final DefaultOutputApplier applier = ref.watch(
        defaultOutputApplierProvider,
      );
      return () => applier.apply(force: true, retryWhenUnlisted: false);
    });

/// Follows a change of the Windows default device during a call while the
/// output is Default. Registered in party_shell_bindings.dart.
final Provider<void> defaultOutputBindingProvider = Provider<void>((Ref ref) {
  try {
    final SystemDefaultOutputSource? source = ref.read(
      systemDefaultOutputSourceProvider,
    );
    if (source == null) {
      return;
    }
    Timer? debounce;
    final StreamSubscription<void> subscription = source.changes.listen((_) {
      debounce?.cancel();
      debounce = Timer(kDefaultOutputChangeDebounce, () {
        if (!ref.mounted ||
            !ref.read(audioDevicesInVoiceProvider) ||
            isExplicitVoiceDeviceId(
              ref.read(voiceSettingsProvider).outputDeviceId,
            )) {
          return;
        }
        unawaited(
          ref
              .read(defaultOutputApplierProvider)
              .apply(force: false, retryWhenUnlisted: true),
        );
      });
    });
    ref.onDispose(() {
      debounce?.cancel();
      unawaited(subscription.cancel());
    });
  } on Object catch (e, st) {
    talker.error('[Party][Audio] Default output follow unavailable: $e', e, st);
  }
});
