// What "Default" output means for the audio engine on Windows (Party,
// w4-default-output). The engine only plays on a device chosen by its id, so
// Default has to be turned into the id of the device Windows uses as its
// default playback device. This file is the pure decision; the binding in
// default_output_binding.dart reads the inputs and acts on the answer.

import 'package:flutter/foundation.dart' show immutable;
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/audio_route_recovery.dart';

/// Why Default could not be turned into a listed output device.
enum DefaultOutputGap {
  /// Windows gave no default playback device (none present, or the runner
  /// could not ask).
  noSystemDefault,

  /// Windows has a default, but the audio engine does not list it (yet).
  notListed,
}

/// What to do about the output device when the output setting may be Default.
@immutable
sealed class DefaultOutputAction {
  const DefaultOutputAction();
}

/// The output setting names a device: Default plays no part.
final class DefaultOutputNotDefault extends DefaultOutputAction {
  const DefaultOutputNotDefault();

  @override
  bool operator ==(Object other) => other is DefaultOutputNotDefault;

  @override
  int get hashCode => (DefaultOutputNotDefault).hashCode;

  @override
  String toString() => 'NotDefault';
}

/// Play on [deviceId].
final class DefaultOutputSelect extends DefaultOutputAction {
  const DefaultOutputSelect(this.deviceId);

  final String deviceId;

  @override
  bool operator ==(Object other) =>
      other is DefaultOutputSelect && other.deviceId == deviceId;

  @override
  int get hashCode => Object.hash(DefaultOutputSelect, deviceId);

  @override
  String toString() => 'Select($deviceId)';
}

/// [deviceId] is the device already selected for Default: nothing to do.
final class DefaultOutputAlreadyApplied extends DefaultOutputAction {
  const DefaultOutputAlreadyApplied(this.deviceId);

  final String deviceId;

  @override
  bool operator ==(Object other) =>
      other is DefaultOutputAlreadyApplied && other.deviceId == deviceId;

  @override
  int get hashCode => Object.hash(DefaultOutputAlreadyApplied, deviceId);

  @override
  String toString() => 'AlreadyApplied($deviceId)';
}

/// Default cannot be turned into a device now; the output stays as it is.
final class DefaultOutputUnresolved extends DefaultOutputAction {
  const DefaultOutputUnresolved(this.gap);

  final DefaultOutputGap gap;

  @override
  bool operator ==(Object other) =>
      other is DefaultOutputUnresolved && other.gap == gap;

  @override
  int get hashCode => Object.hash(DefaultOutputUnresolved, gap);

  @override
  String toString() => 'Unresolved(${gap.name})';
}

/// Decides which listed output device Default stands for.
///
/// [configuredOutputId] is the output setting (empty counts as Default).
/// [listedOutputIds] are the audio engine's output ids. [systemDefaultEndpointId]
/// is the id of the Windows default playback device (null when unknown).
/// [lastAppliedId] is the device this feature selected last; unless [force],
/// selecting it again is skipped.
///
/// Rules, in order: an explicit setting is left alone; an engine that lists
/// its own 'default' entry gets that entry; without a Windows default nothing
/// can be done; otherwise the listed id equal to the Windows id (exactly,
/// then ignoring case) is the target. There is no other matching, so a wrong
/// device is never picked.
DefaultOutputAction resolveDefaultOutput({
  required String configuredOutputId,
  required List<String> listedOutputIds,
  required String? systemDefaultEndpointId,
  required String? lastAppliedId,
  required bool force,
}) {
  if (isExplicitVoiceDeviceId(configuredOutputId)) {
    return const DefaultOutputNotDefault();
  }
  final String? target = _target(listedOutputIds, systemDefaultEndpointId);
  if (target == null) {
    return DefaultOutputUnresolved(
      systemDefaultEndpointId == null || systemDefaultEndpointId.isEmpty
          ? DefaultOutputGap.noSystemDefault
          : DefaultOutputGap.notListed,
    );
  }
  if (target == lastAppliedId && !force) {
    return DefaultOutputAlreadyApplied(target);
  }
  return DefaultOutputSelect(target);
}

String? _target(List<String> listed, String? systemId) {
  if (listed.contains(kDefaultVoiceDeviceId)) {
    return kDefaultVoiceDeviceId;
  }
  if (systemId == null || systemId.isEmpty) {
    return null;
  }
  if (listed.contains(systemId)) {
    return systemId;
  }
  final String lower = systemId.toLowerCase();
  for (final String id in listed) {
    if (id.toLowerCase() == lower) {
      return id;
    }
  }
  return null;
}
