import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';

/// Hidden built-in entries the player has bound themselves (push-to-talk,
/// Disconnect, Rejoin last, Toggle camera, ...), so the shortcuts overview
/// lists the voice keys they actually use. Entries are returned unchanged;
/// the overview shows the player's own keys for them.
///
/// Hidden entries without a bind of the player's stay hidden, including the
/// live ones (Ctrl+, and the zoom keys), as upstream chose.
List<DefaultKeybind> partyCheatsheetExtraEntries(
  List<DefaultKeybind> allDefaults,
  KeybindPreferencesState prefs,
) => <DefaultKeybind>[
  for (final DefaultKeybind entry in allDefaults)
    if (entry.hideFromDefaults && prefs.hasActiveCustom(entry.action)) entry,
];
