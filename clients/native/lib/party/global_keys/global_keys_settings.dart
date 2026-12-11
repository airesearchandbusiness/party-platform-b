import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_binding.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_resolution.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/global_shortcuts_provider.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice.dart';
import 'package:fluxer_app/party/global_keys/global_defaults_consent.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/party/global_keys/global_keys_first_join_prompt.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Whether a bind works while a game is focused, as the keybind settings
/// show it next to the bind (Windows only).
enum GlobalKeybindStatus {
  /// The system-wide listener is running and reports this key.
  worksInGames,

  /// The listener could not start, or cannot report this kind of key: the
  /// bind works only while the app is focused.
  focusedOnly,

  /// A built-in chord that waits for the player's consent.
  askToUseInGames,
}

/// The status of one global bind, or null when nothing should be shown
/// (not Windows, the bind is not global, or the listener simply has not
/// been asked to start yet). With the kill switch off ([enabled] false) a
/// global bind works only while the app is focused, and says so.
/// [mouseFailed] is true for a mouse bind while Windows refuses the mouse
/// listener: that bind, too, works only while the app is focused.
GlobalKeybindStatus? globalKeybindStatus({
  required bool global,
  required bool builtInDefault,
  required bool listenable,
  required bool enabled,
  required bool defaultsConfirmed,
  required GlobalShortcutsState shortcuts,
  bool mouseFailed = false,
}) {
  if (!isWindowsGlobalInputPlatform || !global) {
    return null;
  }
  if (!enabled) {
    return GlobalKeybindStatus.focusedOnly;
  }
  if (builtInDefault && !defaultsConfirmed) {
    return GlobalKeybindStatus.askToUseInGames;
  }
  if (!listenable || shortcuts.startFailed || mouseFailed) {
    return GlobalKeybindStatus.focusedOnly;
  }
  return shortcuts.running ? GlobalKeybindStatus.worksInGames : null;
}

/// Shows the status of the built-in chord of [action] after [child] (the
/// chord's chips in the keybind list); just [child] when there is none.
class DefaultKeybindGlobalStatus extends ConsumerWidget {
  const DefaultKeybindGlobalStatus({
    required this.action,
    required this.child,
    super.key,
  });

  final KeybindAction action;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!isWindowsGlobalInputPlatform ||
        !kGlobalDefaultKeybindActions.contains(action)) {
      return child;
    }
    final KeybindPreferencesState preferences = ref.watch(
      keybindPreferencesProvider,
    );
    final GlobalKeybindStatus? status = globalKeybindStatus(
      global:
          !preferences.disableBuiltinKeybinds &&
          !preferences.isBuiltinDisabled(action) &&
          !preferences.hasActiveCustom(action),
      builtInDefault: true,
      listenable: true,
      enabled: ref.watch(partySettingProvider(kPartyGlobalVoiceKeys)),
      defaultsConfirmed: ref.watch(
        partySettingProvider(kPartyGlobalDefaultsConfirmed),
      ),
      shortcuts: ref.watch(globalShortcutsProvider),
    );
    if (status == null) {
      return child;
    }
    return Wrap(
      alignment: WrapAlignment.end,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: context.layout.s2,
      runSpacing: context.layout.s1,
      children: <Widget>[
        child,
        GlobalKeybindStatusBadge(status: status),
      ],
    );
  }
}

/// The status line under a custom bind in the keybind list; empty when
/// there is nothing to show.
class CustomKeybindGlobalStatus extends ConsumerWidget {
  const CustomKeybindGlobalStatus({required this.entry, super.key});

  final CustomKeybindEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final KeybindAction? action = entry.resolvedAction;
    if (!isWindowsGlobalInputPlatform || action == null) {
      return const SizedBox.shrink();
    }
    final GlobalShortcutBinding? binding = GlobalShortcutBinding.fromStored(
      sourceId: entry.id,
      action: action,
      combo: entry.combo,
      isMacOS: false,
    );
    final GlobalShortcutsState shortcuts = ref.watch(globalShortcutsProvider);
    final GlobalKeybindStatus? status = globalKeybindStatus(
      global: entry.isActive && isGlobalCustomKeybind(entry) && binding != null,
      builtInDefault: false,
      listenable:
          binding != null &&
          windowsCanListenFor(binding, mouseButtons: shortcuts.mouseOptIn),
      enabled: ref.watch(partySettingProvider(kPartyGlobalVoiceKeys)),
      defaultsConfirmed: true,
      shortcuts: shortcuts,
      mouseFailed:
          binding?.trigger is MouseShortcutTrigger &&
          shortcuts.mouseButtonsFailed,
    );
    if (status == null) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: EdgeInsets.only(top: context.layout.s2),
      child: GlobalKeybindStatusBadge(status: status),
    );
  }
}

/// Icon plus text, so the state reads without colour. "Ask to use in
/// games" is a button that asks the same question as the first-join
/// notice.
class GlobalKeybindStatusBadge extends ConsumerWidget {
  const GlobalKeybindStatusBadge({required this.status, super.key});

  final GlobalKeybindStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final colors = context.colors;
    if (status == GlobalKeybindStatus.askToUseInGames) {
      return FluxerButton.ghost(
        size: FluxerButtonSize.compact,
        icon: PhosphorIconsBold.gameController,
        label: l10n.partyGlobalKeysBadgeAsk,
        onPressed: () => unawaited(showGlobalDefaultKeysConsent(context, ref)),
      );
    }
    final bool works = status == GlobalKeybindStatus.worksInGames;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(
          works ? PhosphorIconsBold.gameController : PhosphorIconsFill.warning,
          size: 14,
          color: works ? colors.textSecondary : colors.statusWarning,
        ),
        SizedBox(width: context.layout.s1),
        Flexible(
          child: Text(
            works
                ? l10n.partyGlobalKeysBadgeWorks
                : l10n.partyGlobalKeysBadgeFocusedOnly(productName),
            style: context.textStyles.smallText.copyWith(
              color: colors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}

/// Asks whether the built-in mute and deafen chords should work in games;
/// the settings counterpart of the first-join notice.
Future<void> showGlobalDefaultKeysConsent(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String productName = ref.read(
    instanceRuntimeConfigProvider.select((config) => config.productName),
  );
  final List<KeybindAction> actions = defaultGlobalActionsAwaitingConsent(
    ref.read(keybindPreferencesProvider),
  );
  return FluxerConfirmModal.show(
    context,
    title:
        globalKeysPromptMessage(l10n, actions) ??
        l10n.partyGlobalDefaultKeysLabel,
    description: l10n.partyGlobalKeysConsentDescription(productName),
    confirmLabel: l10n.partyGlobalKeysUseInGames,
    onConfirm: () => confirmGlobalDefaultKeys(ref.read),
  );
}

/// One warning line, shown on Windows when the system-wide listener could
/// not start; empty otherwise.
class GlobalKeysStartFailedLine extends ConsumerWidget {
  const GlobalKeysStartFailedLine({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!isWindowsGlobalInputPlatform ||
        !ref.watch(
          globalShortcutsProvider.select(
            (GlobalShortcutsState state) =>
                state.supported && state.startFailed,
          ),
        )) {
      return const SizedBox.shrink();
    }
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final colors = context.colors;
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: context.layout.s2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(
              PhosphorIconsFill.warning,
              size: 16,
              color: colors.statusWarning,
            ),
            SizedBox(width: context.layout.s2),
            Expanded(
              child: Text(
                FluxerLocalizations.of(
                  context,
                ).partyGlobalKeysStartFailed(productName),
                style: context.textStyles.smallText.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One warning line, shown on Windows when Mouse buttons in games is on but
/// Windows refused the mouse listener; empty otherwise.
class GlobalMouseButtonsFailedLine extends ConsumerWidget {
  const GlobalMouseButtonsFailedLine({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!isWindowsGlobalInputPlatform ||
        !ref.watch(
          globalShortcutsProvider.select(
            (GlobalShortcutsState state) =>
                state.supported && state.mouseOptIn && state.mouseButtonsFailed,
          ),
        )) {
      return const SizedBox.shrink();
    }
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final colors = context.colors;
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: context.layout.s2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(
              PhosphorIconsFill.warning,
              size: 16,
              color: colors.statusWarning,
            ),
            SizedBox(width: context.layout.s2),
            Expanded(
              child: Text(
                FluxerLocalizations.of(
                  context,
                ).partyGlobalMouseButtonsFailed(productName),
                style: context.textStyles.smallText.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Whether the push-to-talk key works while a game is focused: on Windows,
/// the listener runs and the active push-to-talk bind is global and one the
/// listener can report (a key, or a middle or side mouse button while the
/// mouse listener works).
bool watchPushToTalkWorksInGames(WidgetRef ref) {
  if (!isWindowsGlobalInputPlatform) {
    return false;
  }
  final bool running = ref.watch(
    globalShortcutsProvider.select((GlobalShortcutsState s) => s.running),
  );
  final bool mouseButtons = ref.watch(
    globalShortcutsProvider.select(
      (GlobalShortcutsState s) => s.mouseButtonsActive,
    ),
  );
  final CustomKeybindEntry? primary = ref.watch(
    keybindPreferencesProvider.select(
      (KeybindPreferencesState s) =>
          s.primaryFor(KeybindAction.voicePushToTalk),
    ),
  );
  return running &&
      primary != null &&
      primary.isActive &&
      isGlobalCustomKeybind(primary) &&
      globalInputCanReport(
        primary.combo,
        action: KeybindAction.voicePushToTalk,
        mouseButtons: mouseButtons,
      );
}

/// Windows: whether the built-in chord of [action] would be global but
/// waits for the player's consent, as the "Global keybind" tick of its row
/// shows it. False elsewhere and for rebound actions.
bool defaultGlobalKeyAwaitsConsent(
  WidgetRef ref,
  KeybindPreferencesState preferences,
  KeybindAction action,
) =>
    isWindowsGlobalInputPlatform &&
    kGlobalDefaultKeybindActions.contains(action) &&
    preferences.primaryFor(action) == null &&
    !ref.read(partySettingProvider(kPartyGlobalDefaultsConfirmed));

String _sectionTitle(FluxerLocalizations l10n, String productName) =>
    l10n.partyGlobalVoiceKeysSectionTitle;
String _switchLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyGlobalVoiceKeysLabel;
String _defaultsLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyGlobalDefaultKeysLabel;
String _mouseButtonsLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyGlobalMouseButtonsLabel;

bool _isWindows() => isWindowsGlobalInputPlatform;

List<Widget> _rows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String productName = ref.watch(
    instanceRuntimeConfigProvider.select((config) => config.productName),
  );
  final bool enabled = ref.watch(partySettingProvider(kPartyGlobalVoiceKeys));
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyGlobalVoiceKeys,
      label: l10n.partyGlobalVoiceKeysLabel,
      description: l10n.partyGlobalVoiceKeysDescription(productName),
    ),
    PartySwitchSetting(
      setting: kPartyGlobalDefaultsConfirmed,
      label: l10n.partyGlobalDefaultKeysLabel,
      description: l10n.partyGlobalDefaultKeysDescription,
      enabled: enabled,
    ),
    PartySwitchSetting(
      setting: kPartyGlobalMouseButtons,
      label: l10n.partyGlobalMouseButtonsLabel,
      description: l10n.partyGlobalMouseButtonsDescription(productName),
      enabled: enabled,
    ),
    const GlobalKeysStartFailedLine(),
    const GlobalMouseButtonsFailedLine(),
    const ElevatedKeysLine(),
  ];
}

/// The "Voice keys in games" section of the Gaming settings page (Windows).
const PartySettingsEntry kGlobalVoiceKeysSettingsEntry = PartySettingsEntry(
  id: 'party-global-voice-keys',
  title: _sectionTitle,
  searchTerms: <PartySettingsText>[
    _switchLabel,
    _defaultsLabel,
    _mouseButtonsLabel,
  ],
  settings: <PartySetting<Object?>>[
    kPartyGlobalVoiceKeys,
    kPartyGlobalDefaultsConfirmed,
    kPartyGlobalMouseButtons,
  ],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  isAvailable: _isWindows,
  builder: _rows,
);
