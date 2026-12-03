// What a plug or unplug during a call means for the player, worked out
// without side effects: which microphone to capture from now, which device to
// switch back to, and the one notice that says where the sound went.
//
// VoiceSession builds a plan in _recoverAudioAfterDeviceChange from the
// device ids it already tracks, uses effectiveInputId and restartInput for
// its own microphone restart, and hands the plan to
// audioDeviceRecoveryHookProvider (audio_device_binding.dart), which selects
// returned devices and posts the notice.

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/voice/domain/voice_output_route.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';

/// What a device notice says.
enum DeviceNoticeKind {
  /// The chosen microphone is gone; the call uses another one.
  inputLost,

  /// The chosen headphones or speakers are gone.
  outputLost,

  /// Both are gone at once, as when one headset is unplugged.
  headsetLost,

  /// The preferred microphone is back and in use again.
  inputReturned,

  /// The preferred headphones or speakers are back and in use again.
  outputReturned,

  /// Android: headphones are gone and the call now plays on the loudspeaker.
  outputLostToSpeaker,
}

/// One notice about a device change. Names are filled in by the binding
/// (device ids are all the plan knows); a null name reads as a generic phrase
/// such as "the default microphone".
@immutable
class DeviceNotice {
  const DeviceNotice(
    this.kind, {
    this.inputId,
    this.outputId,
    this.inputName,
    this.outputName,
    this.canUseEarpiece = false,
    this.outputRoute,
  });

  final DeviceNoticeKind kind;

  /// The microphone the notice is about (now in use, or returned).
  final String? inputId;

  /// The output the notice is about (now in use, or returned).
  final String? outputId;

  final String? inputName;
  final String? outputName;

  /// Android: whether the "Use earpiece" action applies.
  final bool canUseEarpiece;

  /// Android: the kind of output the call is now on, so a nameless device
  /// still reads as what it is ("your Bluetooth headset", not "the default
  /// speakers").
  final VoiceOutputRoute? outputRoute;

  DeviceNotice copyWith({
    DeviceNoticeKind? kind,
    String? inputName,
    String? outputName,
  }) => DeviceNotice(
    kind ?? this.kind,
    inputId: inputId,
    outputId: outputId,
    inputName: inputName ?? this.inputName,
    outputName: outputName ?? this.outputName,
    canUseEarpiece: canUseEarpiece,
    outputRoute: outputRoute,
  );

  @override
  bool operator ==(Object other) =>
      other is DeviceNotice &&
      other.kind == kind &&
      other.inputId == inputId &&
      other.outputId == outputId &&
      other.inputName == inputName &&
      other.outputName == outputName &&
      other.canUseEarpiece == canUseEarpiece &&
      other.outputRoute == outputRoute;

  @override
  int get hashCode => Object.hash(
    kind,
    inputId,
    outputId,
    inputName,
    outputName,
    canUseEarpiece,
    outputRoute,
  );

  @override
  String toString() =>
      'DeviceNotice(${kind.name}, input: $inputId, output: $outputId)';
}

/// The devices the player last picked by hand (ids and the labels they had
/// then). Any field may be null: nothing picked yet.
@immutable
class PreferredAudioDevices {
  const PreferredAudioDevices({
    this.inputId,
    this.inputLabel,
    this.outputId,
    this.outputLabel,
  });

  /// Reads the stored form `[inputId, inputLabel, outputId, outputLabel]`;
  /// empty strings and missing entries read as null.
  factory PreferredAudioDevices.fromList(List<String> stored) {
    String? at(int index) {
      if (index >= stored.length || stored[index].isEmpty) {
        return null;
      }
      return stored[index];
    }

    return PreferredAudioDevices(
      inputId: at(0),
      inputLabel: at(1),
      outputId: at(2),
      outputLabel: at(3),
    );
  }

  static const PreferredAudioDevices none = PreferredAudioDevices();

  final String? inputId;
  final String? inputLabel;
  final String? outputId;
  final String? outputLabel;

  /// The stored form, see [PreferredAudioDevices.fromList].
  List<String> toList() => <String>[
    inputId ?? '',
    inputLabel ?? '',
    outputId ?? '',
    outputLabel ?? '',
  ];

  PreferredAudioDevices withInput(String id, String? label) =>
      PreferredAudioDevices(
        inputId: id,
        inputLabel: label,
        outputId: outputId,
        outputLabel: outputLabel,
      );

  PreferredAudioDevices withOutput(String id, String? label) =>
      PreferredAudioDevices(
        inputId: inputId,
        inputLabel: inputLabel,
        outputId: id,
        outputLabel: label,
      );

  /// This, with the gaps filled from [other].
  PreferredAudioDevices orElse(PreferredAudioDevices other) {
    final bool ownInput = inputId != null;
    final bool ownOutput = outputId != null;
    return PreferredAudioDevices(
      inputId: ownInput ? inputId : other.inputId,
      inputLabel: ownInput ? inputLabel : other.inputLabel,
      outputId: ownOutput ? outputId : other.outputId,
      outputLabel: ownOutput ? outputLabel : other.outputLabel,
    );
  }

  /// The remembered label of [deviceId], if it is one of these devices.
  String? labelFor(String deviceId) {
    if (deviceId == inputId && inputLabel != null) {
      return inputLabel;
    }
    if (deviceId == outputId && outputLabel != null) {
      return outputLabel;
    }
    return null;
  }

  @override
  bool operator ==(Object other) =>
      other is PreferredAudioDevices &&
      other.inputId == inputId &&
      other.inputLabel == inputLabel &&
      other.outputId == outputId &&
      other.outputLabel == outputLabel;

  @override
  int get hashCode => Object.hash(inputId, inputLabel, outputId, outputLabel);
}

/// What to do after one device change.
@immutable
class DeviceChangePlan {
  const DeviceChangePlan({
    required this.effectiveInputId,
    this.inputToSelect,
    this.outputToSelect,
    this.restartInput = false,
    this.lostInputId,
    this.lostOutputId,
    this.notice,
  });

  /// The microphone to capture from now: the configured one, or
  /// [kDefaultVoiceDeviceId] when the configured one is not connected.
  final String effectiveInputId;

  /// A microphone to store as the setting (through the normal setter).
  final String? inputToSelect;

  /// An output to store as the setting (through the normal setter).
  final String? outputToSelect;

  /// The configured microphone came back and the setting already names it,
  /// so the setter would not restart capture: the session must.
  final bool restartInput;

  /// The configured microphone that has just gone, if any.
  final String? lostInputId;

  /// The configured output that has just gone, if any.
  final String? lostOutputId;

  /// The one notice for this change, if the player should hear about it.
  final DeviceNotice? notice;

  /// This plan with [next] as its notice, when [next] is not null.
  DeviceChangePlan withNotice(DeviceNotice? next) => next == null
      ? this
      : DeviceChangePlan(
          effectiveInputId: effectiveInputId,
          inputToSelect: inputToSelect,
          outputToSelect: outputToSelect,
          restartInput: restartInput,
          lostInputId: lostInputId,
          lostOutputId: lostOutputId,
          notice: next,
        );

  @override
  String toString() =>
      'DeviceChangePlan(input: $effectiveInputId, select: $inputToSelect / '
      '$outputToSelect, restart: $restartInput, notice: $notice)';
}

bool _isExplicit(String? id) =>
    id != null && id.isNotEmpty && id != kDefaultVoiceDeviceId;

bool _vanished(String id, Set<String>? previous, Set<String> current) =>
    _isExplicit(id) &&
    previous != null &&
    previous.contains(id) &&
    !current.contains(id);

bool _appeared(String? id, Set<String>? previous, Set<String> current) =>
    _isExplicit(id) &&
    previous != null &&
    !previous.contains(id) &&
    current.contains(id);

/// Works out a desktop device change.
///
/// [previousInputs] and [previousOutputs] are null until a baseline exists;
/// without one nothing is announced or selected. [activeInputId] and
/// [activeOutputId] are the configured devices before this change (upstream
/// recovery still resets a missing output to Default afterwards).
///
/// A preferred device is switched back to only while the player is on a
/// fallback (the default device, or a configured device that is not
/// connected): a device they chose by hand in the meantime is never replaced.
DeviceChangePlan planDesktopDeviceChange({
  required Set<String>? previousInputs,
  required Set<String> currentInputs,
  required Set<String>? previousOutputs,
  required Set<String> currentOutputs,
  required String activeInputId,
  required String activeOutputId,
  required PreferredAudioDevices preferred,
  required bool returnToPreferred,
}) {
  final bool inputMissing =
      _isExplicit(activeInputId) && !currentInputs.contains(activeInputId);
  final String effectiveInputId = inputMissing
      ? kDefaultVoiceDeviceId
      : activeInputId;
  final bool inputLost = _vanished(
    activeInputId,
    previousInputs,
    currentInputs,
  );
  final bool outputLost = _vanished(
    activeOutputId,
    previousOutputs,
    currentOutputs,
  );

  String? inputBack;
  String? outputBack;
  if (returnToPreferred) {
    final bool onInputFallback =
        !_isExplicit(activeInputId) ||
        !(previousInputs?.contains(activeInputId) ?? true);
    for (final String? candidate in <String?>[
      preferred.inputId,
      activeInputId,
    ]) {
      if (_appeared(candidate, previousInputs, currentInputs) &&
          (onInputFallback || candidate == activeInputId)) {
        inputBack = candidate;
        break;
      }
    }
    final bool onOutputFallback =
        !_isExplicit(activeOutputId) ||
        !(previousOutputs?.contains(activeOutputId) ?? true);
    final String? outputCandidate = preferred.outputId;
    if (!outputLost &&
        _appeared(outputCandidate, previousOutputs, currentOutputs) &&
        (onOutputFallback || outputCandidate == activeOutputId)) {
      outputBack = outputCandidate;
    }
  }

  final DeviceNotice? notice;
  if (inputLost && outputLost) {
    notice = DeviceNotice(
      DeviceNoticeKind.headsetLost,
      inputId: effectiveInputId,
      outputId: kDefaultVoiceDeviceId,
    );
  } else if (inputLost) {
    notice = DeviceNotice(
      DeviceNoticeKind.inputLost,
      inputId: effectiveInputId,
    );
  } else if (outputLost) {
    notice = const DeviceNotice(
      DeviceNoticeKind.outputLost,
      outputId: kDefaultVoiceDeviceId,
    );
  } else if (outputBack != null) {
    notice = DeviceNotice(
      DeviceNoticeKind.outputReturned,
      inputId: inputBack,
      outputId: outputBack,
    );
  } else if (inputBack != null) {
    notice = DeviceNotice(DeviceNoticeKind.inputReturned, inputId: inputBack);
  } else {
    notice = null;
  }

  return DeviceChangePlan(
    effectiveInputId: inputBack ?? effectiveInputId,
    // With switching back off, a lost microphone is replaced in the setting
    // too, so the pickers show what is really in use and a later restart
    // does not quietly go back to the headset.
    inputToSelect: inputLost && !returnToPreferred
        ? kDefaultVoiceDeviceId
        : (inputBack != activeInputId ? inputBack : null),
    outputToSelect: outputBack != activeOutputId ? outputBack : null,
    restartInput: inputBack != null && inputBack == activeInputId,
    lostInputId: inputLost ? activeInputId : null,
    lostOutputId: outputLost ? activeOutputId : null,
    notice: notice,
  );
}

/// Works out the notice for an Android output route change: headphones gone
/// and the call now on the loudspeaker (with the earpiece offered), or on
/// another headset. Nothing when nothing external was lost, without a
/// baseline, or when the call falls back to the earpiece (quiet already).
DeviceNotice? planAndroidOutputNotice({
  required Set<VoiceOutputRoute>? previousRoutes,
  required Set<VoiceOutputRoute> currentRoutes,
  required VoiceOutputRoute preference,
  required VoiceOutputRoute? override,
  required List<VoiceOutputDevice> devices,
}) {
  if (previousRoutes == null) {
    return null;
  }
  final bool lostExternal = previousRoutes.any(
    (VoiceOutputRoute route) =>
        !isBuiltInVoiceOutputRoute(route) && !currentRoutes.contains(route),
  );
  if (!lostExternal) {
    return null;
  }
  final VoiceOutputRoute now = resolveVoiceCallOutputRoute(
    preference: preference,
    override: override != null && currentRoutes.contains(override)
        ? override
        : null,
    available: currentRoutes,
  );
  switch (now) {
    case VoiceOutputRoute.speaker:
      return DeviceNotice(
        DeviceNoticeKind.outputLostToSpeaker,
        canUseEarpiece: currentRoutes.contains(VoiceOutputRoute.earpiece),
      );
    case VoiceOutputRoute.earpiece:
      return null;
    case VoiceOutputRoute.headset:
    case VoiceOutputRoute.bluetooth:
      String? name;
      for (final VoiceOutputDevice device in devices) {
        if (device.route == now && device.name != null) {
          name = device.name;
          break;
        }
      }
      return DeviceNotice(
        DeviceNoticeKind.outputLost,
        outputName: name,
        outputRoute: now,
      );
  }
}
