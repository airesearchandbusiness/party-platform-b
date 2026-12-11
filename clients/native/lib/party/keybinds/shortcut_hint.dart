import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';
import 'package:fluxer_app/features/input/domain/keybind_resolution.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/custom_keybind_chips.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/keybinds/keybind_issue_lines.dart';
import 'package:fluxer_app/party/keybinds/keybind_issues.dart';
import 'package:fluxer_app/party/keybinds/reserved_keys.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

/// [label] followed by its keys, for example "Mute (Ctrl+Shift+M)", or
/// [label] alone when there are no [chips]. For a label of several lines
/// (a mute tooltip with "Muted by the server" under it) the keys go on the
/// first line, next to the action they run.
String withShortcutHint(
  FluxerLocalizations l10n,
  String label,
  List<String> chips,
) {
  if (chips.isEmpty) {
    return label;
  }
  final int lineEnd = label.indexOf('\n');
  if (lineEnd == -1) {
    return l10n.partyShortcutTooltip(label, chips.join('+'));
  }
  return l10n.partyShortcutTooltip(
        label.substring(0, lineEnd),
        chips.join('+'),
      ) +
      label.substring(lineEnd);
}

/// The combo that runs [action] right now: the player's own bind when there
/// is one, else the built-in default, or null when nothing runs it (no
/// default, a disabled built-in, or built-ins turned off). Code-only and
/// mouse binds count.
KeybindCombo? effectiveComboFor(
  KeybindAction action,
  KeybindPreferencesState prefs,
) {
  for (final DefaultKeybind entry in resolveEffectiveKeybinds(
    defaults: buildDefaultKeybinds(),
    customKeybinds: prefs.customKeybinds,
    disableBuiltinKeybinds: prefs.disableBuiltinKeybinds,
  )) {
    if (entry.action == action && entry.combo.hasTrigger) {
      return entry.combo;
    }
  }
  return null;
}

/// Whether the built-in key of [action] now runs another action, because
/// one of the player's own binds for a different action uses the same keys
/// and own binds win (for example a custom Mute on Ctrl+Shift+S takes that
/// key from Screen share). Uses the same rule as the "Conflicts with"
/// warning in Settings > Shortcuts, so the two never disagree. Only the
/// key-sharing rule matters here, so global input is left out.
bool isDefaultShadowed(
  KeybindAction action,
  KeybindPreferencesState prefs,
  KeybindPlatform platform,
) =>
    detectKeybindIssues(
          defaults: buildDefaultKeybinds(),
          customs: prefs.customKeybinds,
          disableBuiltinKeybinds: prefs.disableBuiltinKeybinds,
          platform: platform,
          globalInputAvailable: false,
          canReportGlobally: (StoredKeybindCombo combo, KeybindAction other) =>
              false,
        )
        .forDefault(action)
        .any((KeybindIssue issue) => issue.kind == KeybindIssueKind.sameKeys);

/// [label] with the keys of [action] for a tooltip, following the
/// "Hide keyboard hints" appearance setting. Keyboard hints are for mouse
/// users on a desktop layout, so touch layouts get [label] alone. A
/// built-in key that one of the player's binds for another action took
/// over is not shown either.
///
/// Only for the tooltip: a screen reader label must stay the bare [label].
String partyTooltipWithKeys(
  BuildContext context,
  WidgetRef ref,
  KeybindAction action,
  String label,
) {
  final bool hidden = ref.watch(
    appearancePreferencesProvider.select(
      (AppearancePreferencesState state) => state.hideKeyboardHints,
    ),
  );
  if (hidden || !usesDesktopPointerUi(context)) {
    return label;
  }
  final KeybindPreferencesState prefs = ref.watch(keybindPreferencesProvider);
  final KeybindCombo? combo = effectiveComboFor(action, prefs);
  if (combo == null) {
    return label;
  }
  // A built-in key that another bind took over runs that other action, so
  // advertising it here would send the player to the wrong key.
  if (isDefaultShadowed(
    action,
    prefs,
    ref.watch(partyKeybindPlatformProvider),
  )) {
    return label;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return withShortcutHint(l10n, label, formatCustomKeybindChips(l10n, combo));
}
