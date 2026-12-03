// The microphone and output the player last picked by hand, kept on this
// device so Party can switch back to them when they are plugged in again.
//
// Written only by recordUserDevicePick, from the pickers a player uses (the
// Audio & Video settings page and the desktop call HUD menu). Recovery after
// an unplug changes the voice settings through the same setters, but never
// this record, so a fallback to the default device is never mistaken for a
// choice.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_device_menu.dart';
import 'package:fluxer_app/features/voice/providers/voice_media_devices_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/audio_devices/device_change_plan.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Stored as `[inputId, inputLabel, outputId, outputLabel]`.
const PartyStringListSetting kPreferredAudioDevices = PartyStringListSetting(
  'party_preferred_audio_devices',
  defaultValue: <String>[],
);

/// Reads a provider; `ref.read` of a `Ref`, a `WidgetRef` or a
/// `ProviderContainer` all fit.
typedef AudioDeviceProviderRead = T Function<T>(ProviderListenable<T> provider);

/// Which half of [PreferredAudioDevices] a pick is for.
enum PreferredAudioRole { input, output }

/// The player's last hand-picked devices.
final Provider<PreferredAudioDevices> preferredAudioDevicesProvider =
    Provider<PreferredAudioDevices>(
      (Ref ref) => PreferredAudioDevices.fromList(
        ref.watch(partySettingProvider(kPreferredAudioDevices)),
      ),
    );

/// Records that the player picked [deviceId] for [role] in a device picker.
/// Call it from user-facing pickers only. [connected] is the list the picker
/// showed; the label stored is the device's label there.
///
/// Nothing is recorded for a null [role] (a camera pick) or for an explicit
/// device that is not in [connected] (an entry for an unplugged device).
void recordUserDevicePick(
  AudioDeviceProviderRead read, {
  required PreferredAudioRole? role,
  required String deviceId,
  required List<VoiceMediaDeviceOption> connected,
}) {
  if (role == null) {
    return;
  }
  String? label;
  if (deviceId != kDefaultVoiceDeviceId) {
    VoiceMediaDeviceOption? match;
    for (final VoiceMediaDeviceOption option in connected) {
      if (option.deviceId == deviceId) {
        match = option;
        break;
      }
    }
    if (match == null) {
      return;
    }
    label = match.label.isEmpty ? null : match.label;
  }
  final PreferredAudioDevices current = read(preferredAudioDevicesProvider);
  final PreferredAudioDevices next = switch (role) {
    PreferredAudioRole.input => current.withInput(deviceId, label),
    PreferredAudioRole.output => current.withOutput(deviceId, label),
  };
  read(
    partySettingProvider(kPreferredAudioDevices).notifier,
  ).set(next.toList());
}

/// The [PreferredAudioRole] a desktop HUD device menu picks for; null for
/// the camera.
extension PartyHudAudioRole on VoiceHudDeviceKind {
  PreferredAudioRole? get partyAudioRole => switch (this) {
    VoiceHudDeviceKind.input => PreferredAudioRole.input,
    VoiceHudDeviceKind.output => PreferredAudioRole.output,
    VoiceHudDeviceKind.camera => null,
  };
}

/// [options] plus an entry for [savedId] when it is an explicit device that
/// is not connected, labelled "{label} (not connected)", so the picker shows
/// the player's choice instead of pretending it is Default. Unchanged while
/// the device list has not been read yet ([connected] empty).
List<VoiceMediaDeviceOption> withMissingSavedAudioDevice(
  List<VoiceMediaDeviceOption> options, {
  required List<VoiceMediaDeviceOption> connected,
  required String savedId,
  required PreferredAudioDevices preferred,
  required FluxerLocalizations l10n,
}) {
  if (savedId.isEmpty ||
      savedId == kDefaultVoiceDeviceId ||
      connected.isEmpty ||
      options.any(
        (VoiceMediaDeviceOption option) => option.deviceId == savedId,
      )) {
    return options;
  }
  final String name =
      preferred.labelFor(savedId) ?? l10n.partyAudioDeviceSavedDevice;
  return <VoiceMediaDeviceOption>[
    ...options,
    VoiceMediaDeviceOption(
      deviceId: savedId,
      label: l10n.partyAudioDeviceNotConnected(name),
    ),
  ];
}
