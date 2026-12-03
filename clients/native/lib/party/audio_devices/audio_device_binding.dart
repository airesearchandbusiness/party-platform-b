// Wiring between VoiceSession's device-change recovery and the Party audio
// device features:
// - the device list used as the baseline when a desktop call starts
//   (audioDeviceEnumeratorProvider), so the first unplug is seen;
// - the device-change stream that keeps the desktop device pickers current
//   (audioDeviceChangeStreamProvider, bindAudioDeviceListRefresh);
// - planAudioDeviceChange, which adds the player's preferences to a plan;
// - audioDeviceRecoveryHookProvider, which acts on the plan: switches back
//   to a returned device through the normal voice-settings setters and posts
//   the notice;
// - audioDeviceBindingProvider, registered in party_shell_bindings.dart, which
//   keeps the notices and the Android microphone state alive with the shell.

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_media_devices_provider.dart';
import 'package:fluxer_app/party/audio_devices/android_mic_silenced.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';
import 'package:fluxer_app/party/audio_devices/audio_devices_settings_entry.dart';
import 'package:fluxer_app/party/audio_devices/device_change_plan.dart';
import 'package:fluxer_app/party/audio_devices/preferred_audio_devices.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:livekit_client/livekit_client.dart';

/// Lists the media devices now present, or returns null when that is not
/// possible here.
typedef AudioDeviceEnumerator = Future<List<MediaDevice>?> Function();

/// How long the desktop device pickers wait after a device change before
/// reading the list again (one plug often sends several events).
const Duration kAudioDeviceListRefreshDebounce = Duration(milliseconds: 500);

bool get _isDesktop => switch (defaultTargetPlatform) {
  TargetPlatform.windows ||
  TargetPlatform.linux ||
  TargetPlatform.macOS => true,
  TargetPlatform.android ||
  TargetPlatform.iOS ||
  TargetPlatform.fuchsia => false,
};

/// The device list a desktop call takes as its starting point. Null (the
/// default) means the system list; tests give their own.
final Provider<AudioDeviceEnumerator?> audioDeviceEnumeratorProvider =
    Provider<AudioDeviceEnumerator?>((Ref ref) => null);

/// Device-change events for the desktop device pickers; null where the
/// pickers do not list devices (phones). Tests override it.
final Provider<Stream<List<MediaDevice>>?> audioDeviceChangeStreamProvider =
    Provider<Stream<List<MediaDevice>>?>((Ref ref) {
      if (!_isDesktop) {
        return null;
      }
      return Hardware.instance.onDeviceChange.stream;
    });

/// Reads the baseline device list for VoiceSession; null when it cannot.
///
/// [deviceStreamReplaced] is true while a test has replaced VoiceSession's
/// device-change stream: the device list is then the test's to give through
/// [audioDeviceEnumeratorProvider], and without one there is no baseline (the
/// behaviour before the baseline existed).
Future<List<MediaDevice>?> readAudioDevicesForBaseline(
  Ref ref, {
  required bool deviceStreamReplaced,
}) async {
  try {
    final AudioDeviceEnumerator? enumerate = ref.read(
      audioDeviceEnumeratorProvider,
    );
    if (enumerate != null) {
      return await enumerate();
    }
    if (deviceStreamReplaced) {
      return null;
    }
    return await Hardware.instance.enumerateDevices();
  } on Object catch (e) {
    talker.warning('[Party][Audio] Could not list devices: $e');
    return null;
  }
}

/// Calls [refresh] [kAudioDeviceListRefreshDebounce] after the last device
/// change, as long as [hasLoaded] says the list was read before (nobody looks
/// at a list that was never asked for, so it is not read in the background).
/// Called from VoiceMediaDevices.build.
void bindAudioDeviceListRefresh(
  Ref ref, {
  required bool Function() hasLoaded,
  required Future<void> Function() refresh,
}) {
  try {
    final Stream<List<MediaDevice>>? changes = ref.read(
      audioDeviceChangeStreamProvider,
    );
    if (changes == null) {
      return;
    }
    Timer? debounce;
    final StreamSubscription<List<MediaDevice>> subscription = changes.listen((
      List<MediaDevice> _,
    ) {
      debounce?.cancel();
      debounce = Timer(kAudioDeviceListRefreshDebounce, () {
        if (ref.mounted && hasLoaded()) {
          unawaited(refresh());
        }
      });
    });
    ref.onDispose(() {
      debounce?.cancel();
      unawaited(subscription.cancel());
    });
  } on Object catch (e, st) {
    talker.error('[Party][Audio] Device list refresh unavailable: $e', e, st);
  }
}

/// The devices lost during this app run, used to switch back when nothing
/// was ever picked by hand (the hand-picked record is never written here).
class AudioDeviceRecoveryMemory {
  PreferredAudioDevices lost = PreferredAudioDevices.none;
}

final Provider<AudioDeviceRecoveryMemory> audioDeviceRecoveryMemoryProvider =
    Provider<AudioDeviceRecoveryMemory>(
      (Ref ref) => AudioDeviceRecoveryMemory(),
    );

/// [planDesktopDeviceChange] with the player's preferences filled in.
DeviceChangePlan planAudioDeviceChange(
  Ref ref, {
  required Set<String>? previousInputs,
  required Set<String> currentInputs,
  required Set<String>? previousOutputs,
  required Set<String> currentOutputs,
  required VoiceSettingsState settings,
}) {
  PreferredAudioDevices preferred = PreferredAudioDevices.none;
  bool returnToPreferred = kReturnToPreferredAudioDevice.defaultValue;
  try {
    preferred = ref
        .read(preferredAudioDevicesProvider)
        .orElse(ref.read(audioDeviceRecoveryMemoryProvider).lost);
    returnToPreferred = ref.read(
      partySettingProvider(kReturnToPreferredAudioDevice),
    );
  } on Object catch (e) {
    talker.warning('[Party][Audio] Device preferences unavailable: $e');
  }
  return planDesktopDeviceChange(
    previousInputs: previousInputs,
    currentInputs: currentInputs,
    previousOutputs: previousOutputs,
    currentOutputs: currentOutputs,
    activeInputId: settings.inputDeviceId,
    activeOutputId: settings.outputDeviceId,
    preferred: preferred,
    returnToPreferred: returnToPreferred,
  );
}

/// Acts on a device-change plan after VoiceSession's own recovery steps.
final Provider<void Function(DeviceChangePlan plan)>
audioDeviceRecoveryHookProvider = Provider<void Function(DeviceChangePlan)>(
  (Ref ref) =>
      (DeviceChangePlan plan) => applyAudioDeviceChangePlan(ref, plan),
);

/// See [audioDeviceRecoveryHookProvider].
void applyAudioDeviceChangePlan(Ref ref, DeviceChangePlan plan) {
  try {
    final _DeviceLabels labels = _DeviceLabels(ref);
    final AudioDeviceRecoveryMemory memory = ref.read(
      audioDeviceRecoveryMemoryProvider,
    );
    final String? lostInput = plan.lostInputId;
    if (lostInput != null) {
      memory.lost = memory.lost.withInput(lostInput, labels.input(lostInput));
    }
    final String? lostOutput = plan.lostOutputId;
    if (lostOutput != null) {
      memory.lost = memory.lost.withOutput(
        lostOutput,
        labels.output(lostOutput),
      );
    }
    final VoiceSettings settings = ref.read(voiceSettingsProvider.notifier);
    final String? input = plan.inputToSelect;
    if (input != null) {
      unawaited(settings.setInputDeviceId(input));
    }
    final String? output = plan.outputToSelect;
    if (output != null) {
      unawaited(settings.setOutputDeviceId(output));
    }
    final DeviceNotice? notice = plan.notice;
    if (notice != null) {
      final String? inputId = notice.inputId;
      final String? outputId = notice.outputId;
      ref
          .read(audioDeviceNoticesProvider.notifier)
          .post(
            notice.copyWith(
              inputName: inputId == null ? null : labels.input(inputId),
              outputName: outputId == null ? null : labels.output(outputId),
            ),
          );
    }
  } on Object catch (e, st) {
    talker.error('[Party][Audio] Device change follow-up failed: $e', e, st);
  }
}

/// Device names for notices: the current device list first, then the
/// remembered labels. The default device has no name of its own here, so the
/// notice uses "the default microphone" / "the default speakers".
class _DeviceLabels {
  _DeviceLabels(Ref ref)
    : _devices = ref.read(voiceMediaDevicesProvider),
      _remembered = ref
          .read(preferredAudioDevicesProvider)
          .orElse(ref.read(audioDeviceRecoveryMemoryProvider).lost);

  final VoiceMediaDevicesState _devices;
  final PreferredAudioDevices _remembered;

  String? input(String id) => _label(id, _devices.audioInputs);

  String? output(String id) => _label(id, _devices.audioOutputs);

  String? _label(String id, List<VoiceMediaDeviceOption> listed) {
    if (id == kDefaultVoiceDeviceId || id.isEmpty) {
      return null;
    }
    for (final VoiceMediaDeviceOption option in listed) {
      if (option.deviceId == id && option.label.isNotEmpty) {
        return option.label;
      }
    }
    return _remembered.labelFor(id);
  }
}

/// Keeps the device notices and the Android microphone state alive while
/// the shell is mounted, so leaving a call clears them.
final Provider<void> audioDeviceBindingProvider = Provider<void>((Ref ref) {
  try {
    ref
      ..listen<DeviceNotice?>(
        audioDeviceNoticesProvider,
        (DeviceNotice? _, DeviceNotice? _) {},
      )
      ..listen<bool>(androidMicSilencedProvider, (bool? _, bool _) {});
  } on Object catch (e, st) {
    talker.error('[Party][Audio] Device notices unavailable: $e', e, st);
  }
});
