import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/party/keybinds/keybind_issues.dart';
import 'package:fluxer_app/party/keybinds/reserved_keys.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// The platform whose reserved keys the warnings use. A seam so widget
/// tests can judge Windows binds on any host.
final Provider<KeybindPlatform> partyKeybindPlatformProvider =
    Provider<KeybindPlatform>(
      (Ref ref) => keybindPlatformFor(defaultTargetPlatform),
      name: 'partyKeybindPlatformProvider',
    );

/// Whether binds marked Global can work while a game has focus on this
/// device: the system-wide listener exists here and, on Windows, the
/// "voice keys in games" setting is on. A seam for widget tests.
final Provider<bool> partyGlobalInputAvailableProvider = Provider<bool>((
  Ref ref,
) {
  if (!globalInputSupported) {
    return false;
  }
  if (isWindowsGlobalInputPlatform) {
    return ref.watch(partySettingProvider(kPartyGlobalVoiceKeys));
  }
  return true;
}, name: 'partyGlobalInputAvailableProvider');

/// Every keybind warning for the player's current binds.
///
/// Reads settings only. It does not watch the global shortcut provider, so
/// opening Settings never starts or touches the native key listener.
final Provider<KeybindIssueReport> partyKeybindIssuesProvider =
    Provider<KeybindIssueReport>((Ref ref) {
      final KeybindPreferencesState preferences = ref.watch(
        keybindPreferencesProvider,
      );
      final KeybindPlatform platform = ref.watch(partyKeybindPlatformProvider);
      final bool available = ref.watch(partyGlobalInputAvailableProvider);
      final bool mouseButtons = ref.watch(
        partySettingProvider(kPartyGlobalMouseButtons),
      );
      return detectKeybindIssues(
        defaults: buildDefaultKeybinds(),
        customs: preferences.customKeybinds,
        disableBuiltinKeybinds: preferences.disableBuiltinKeybinds,
        platform: platform,
        globalInputAvailable: available,
        canReportGlobally: (StoredKeybindCombo combo, KeybindAction action) =>
            globalInputCanReport(
              combo,
              action: action,
              mouseButtons: mouseButtons,
            ),
      );
    }, name: 'partyKeybindIssuesProvider');

/// The display name of [owner].
String reservedKeyOwnerName(FluxerLocalizations l10n, ReservedKeyOwner owner) =>
    switch (owner) {
      ReservedKeyOwner.windows => l10n.partyKeyOwnerWindows,
      ReservedKeyOwner.taskManager => l10n.partyKeyOwnerTaskManager,
      ReservedKeyOwner.xboxGameBar => l10n.partyKeyOwnerXboxGameBar,
      ReservedKeyOwner.steamOverlay => l10n.partyKeyOwnerSteamOverlay,
      ReservedKeyOwner.discordOverlay => l10n.partyKeyOwnerDiscordOverlay,
      ReservedKeyOwner.nvidiaOverlay => l10n.partyKeyOwnerNvidiaOverlay,
      ReservedKeyOwner.amdOverlay => l10n.partyKeyOwnerAmdOverlay,
      ReservedKeyOwner.macos => l10n.partyKeyOwnerMacos,
    };

String _actionLabel(FluxerLocalizations l10n, KeybindAction? action) =>
    action == null
    ? l10n.keybindsUnassignedAction
    : keybindActionLabel(l10n, action);

/// The plain-language line for [issue].
String keybindIssueText(FluxerLocalizations l10n, KeybindIssue issue) {
  final ReservedKeyOwner? owner = issue.owner;
  return switch (issue.kind) {
    KeybindIssueKind.sameKeys => l10n.keybindsConflictsWith(
      _actionLabel(l10n, issue.otherAction),
    ),
    KeybindIssueKind.partOfShortcut => l10n.partyKeybindIssuePartOf(
      (issue.otherChips ?? const <String>[]).join('+'),
      _actionLabel(l10n, issue.otherAction),
    ),
    KeybindIssueKind.systemTakesKey => l10n.partyKeybindIssueSystemTakes(
      reservedKeyOwnerName(l10n, owner ?? ReservedKeyOwner.windows),
    ),
    KeybindIssueKind.otherAppAlsoActs => l10n.partyKeybindIssueOtherAppAlso(
      reservedKeyOwnerName(l10n, owner ?? ReservedKeyOwner.windows),
    ),
    KeybindIssueKind.gameKey => l10n.partyKeybindIssueGameKey,
    KeybindIssueKind.quickMessageKey => l10n.partyQuickMessageKeyRefused,
  };
}

/// The warnings under one keybind row: a warning icon and a line of text
/// each, so the warning never relies on colour alone. One live region for
/// the whole row, so a screen reader announces the row once.
class KeybindIssueLines extends StatelessWidget {
  const KeybindIssueLines({required this.issues, super.key});

  final List<KeybindIssue> issues;

  @override
  Widget build(BuildContext context) {
    if (issues.isEmpty) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final TextStyle style = context.textStyles.smallText.copyWith(
      color: colors.statusWarning,
    );
    return Semantics(
      liveRegion: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        spacing: layout.s1,
        children: <Widget>[
          for (final KeybindIssue issue in issues)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(
                  PhosphorIconsFill.warning,
                  size: 14,
                  color: colors.statusWarning,
                ),
                SizedBox(width: layout.s1),
                Flexible(
                  child: Text(keybindIssueText(l10n, issue), style: style),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
