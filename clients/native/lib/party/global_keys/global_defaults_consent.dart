import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_binding.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_resolution.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/keybind_menu_shortcut.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// Windows: whether the player agreed that the built-in mute and deafen
/// chords (Ctrl+Shift+M, Ctrl+Shift+D) also work while another window is
/// focused. Off by default, because the same chords are browser and
/// meeting-app shortcuts and must not be taken over silently.
const PartyBoolSetting kPartyGlobalDefaultsConfirmed = PartyBoolSetting(
  'party_global_default_keys_confirmed',
  defaultValue: false,
);

/// Whether the player answered the question about
/// [kPartyGlobalDefaultsConfirmed] ("Use in games" or closing it), so it is
/// never asked again on its own. A question that only timed out or was
/// replaced by another notice does not set it.
const PartyBoolSetting kPartyGlobalDefaultsPromptShown = PartyBoolSetting(
  'party_global_default_keys_prompt_shown',
  defaultValue: false,
);

/// Source id prefix of the bindings built from the built-in defaults
/// (see `resolveGlobalShortcutBindings`).
const String kDefaultGlobalBindingPrefix = 'default:';

bool isDefaultGlobalBinding(GlobalShortcutBinding binding) =>
    binding.sourceId.startsWith(kDefaultGlobalBindingPrefix);

/// The global bindings split by consent.
@immutable
class GlobalDefaultsConsentSplit {
  const GlobalDefaultsConsentSplit({
    required this.effective,
    required this.awaitingConsent,
  });

  /// Bindings the system-wide listener may report.
  final List<GlobalShortcutBinding> effective;

  /// Built-in default bindings held back until the player agrees.
  final List<GlobalShortcutBinding> awaitingConsent;
}

/// Holds the built-in default chords back from the system-wide listener
/// until [confirmed], where the platform [requiresConsent] (Windows). A
/// custom binding the player marked Global is their own choice and always
/// passes. Elsewhere every binding passes, as upstream.
GlobalDefaultsConsentSplit splitGlobalDefaultsConsent(
  List<GlobalShortcutBinding> bindings, {
  required bool requiresConsent,
  required bool confirmed,
}) {
  if (!requiresConsent || confirmed) {
    return GlobalDefaultsConsentSplit(
      effective: bindings,
      awaitingConsent: const <GlobalShortcutBinding>[],
    );
  }
  return GlobalDefaultsConsentSplit(
    effective: <GlobalShortcutBinding>[
      for (final GlobalShortcutBinding binding in bindings)
        if (!isDefaultGlobalBinding(binding)) binding,
    ],
    awaitingConsent: <GlobalShortcutBinding>[
      for (final GlobalShortcutBinding binding in bindings)
        if (isDefaultGlobalBinding(binding)) binding,
    ],
  );
}

/// The actions whose built-in chord would work system-wide on Windows but
/// waits for consent, given the player's keybind [preferences]. Empty when
/// built-in keybinds are off or the player rebound both actions.
List<KeybindAction> defaultGlobalActionsAwaitingConsent(
  KeybindPreferencesState preferences,
) => <KeybindAction>[
  for (final GlobalShortcutBinding binding in splitGlobalDefaultsConsent(
    resolveGlobalShortcutBindings(
      defaults: buildDefaultKeybinds(),
      customKeybinds: preferences.customKeybinds,
      disableBuiltinKeybinds: preferences.disableBuiltinKeybinds,
      isMacOS: false,
    ),
    requiresConsent: true,
    confirmed: false,
  ).awaitingConsent)
    binding.action,
];

/// The player said yes: the default chords work in games from now on, and
/// the question is never asked again.
void confirmGlobalDefaultKeys(
  T Function<T>(ProviderListenable<T> provider) read,
) {
  read(partySettingProvider(kPartyGlobalDefaultsConfirmed).notifier).set(true);
  read(
    partySettingProvider(kPartyGlobalDefaultsPromptShown).notifier,
  ).set(true);
}

/// The player said not now by closing the question: it is not asked again
/// on its own; settings still offer the choice.
void markGlobalDefaultKeysPromptShown(
  T Function<T>(ProviderListenable<T> provider) read,
) {
  read(
    partySettingProvider(kPartyGlobalDefaultsPromptShown).notifier,
  ).set(true);
}

/// The label of the built-in chord of [action] as shown elsewhere in the
/// app (for example "Ctrl+Shift+M"), or null when it has none.
String? defaultGlobalKeyLabel(KeybindAction action) {
  for (final DefaultKeybind entry in buildDefaultKeybinds()) {
    if (entry.action == action) {
      final KeybindCombo combo = entry.combo;
      return combo.hasTrigger ? formatKeybindComboLabel(combo) : null;
    }
  }
  return null;
}
