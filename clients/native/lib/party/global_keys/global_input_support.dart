import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/permissions/mac_permissions_controller.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_binding.dart';
import 'package:fluxer_app/features/input/domain/keybind_dom_codes.dart';
import 'package:fluxer_app/party/global_keys/global_input_source.dart';
import 'package:fluxer_app/party/global_keys/mac_global_input_source.dart';
import 'package:fluxer_app/party/global_keys/windows_raw_input_source.dart';
import 'package:fluxer_app/party/global_keys/windows_scan_codes.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Windows: whether mute, deafen and push-to-talk keys work while another
/// window, such as a game, is focused. Turning it off stops the system-wide
/// listener; the keys then work only while the app is focused.
const PartyBoolSetting kPartyGlobalVoiceKeys = PartyBoolSetting(
  'party_global_voice_keys',
  defaultValue: true,
);

/// Whether this platform runs Party's Windows system-wide key listener.
bool get isWindowsGlobalInputPlatform =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.windows;

/// Whether keybinds can be made global on this device at all: Windows
/// (Raw Input) and macOS (input hook). Elsewhere a "Global keybind" option
/// would do nothing, so it is not offered.
bool get globalInputSupported =>
    isWindowsGlobalInputPlatform || macPermissions.isSupported;

/// Whether the system-wide listener can report [combo] on this platform.
///
/// The Windows listener reads the keyboard only: a mouse or gamepad button,
/// or a key it has no scan code for, never reaches it. Such a bind must stay
/// with the in-app dispatcher even when marked Global, or a push-to-talk on
/// a mouse side button would stop working altogether once the listener runs
/// for other keys. Elsewhere this changes nothing.
bool globalInputCanReport(StoredKeybindCombo combo) {
  if (!isWindowsGlobalInputPlatform) {
    return true;
  }
  if (combo.mouseButton != null || combo.gamepadButton != null) {
    return false;
  }
  final String? stored = combo.code;
  final String? code = stored != null && stored.isNotEmpty
      ? stored
      : usLayoutKeyToDomCode(combo.key);
  return combo.modifierOnly ||
      (code != null && kWindowsScanCodeForDomCode.containsKey(code));
}

/// Whether the Windows listener can report [binding]: physical keys it
/// knows and modifier-only binds; not mouse buttons.
bool windowsCanListenFor(GlobalShortcutBinding binding) =>
    switch (binding.trigger) {
      KeyShortcutTrigger(:final String code) =>
        kWindowsScanCodeForDomCode.containsKey(code),
      ModifierShortcutTrigger() => true,
      MouseShortcutTrigger() => false,
    };

/// The system-wide key listener for this platform. Kept alive for the app's
/// lifetime; the shortcut provider starts and stops it (and stops it when
/// the provider is disposed).
final Provider<GlobalInputSource> globalInputSourceProvider =
    Provider<GlobalInputSource>(
      (Ref ref) => isWindowsGlobalInputPlatform
          ? WindowsRawInputSource()
          : MacGlobalInputSource(),
      name: 'globalInputSourceProvider',
    );
