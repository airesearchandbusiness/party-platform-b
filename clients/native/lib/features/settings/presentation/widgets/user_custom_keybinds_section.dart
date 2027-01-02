import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/presentation/keybind_recorder.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/custom_keybind_chips.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/keybinds/options_button.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/keybinds/row_menus.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/global_keys/global_keys_settings.dart';
import 'package:fluxer_app/party/keybinds/keybind_issue_lines.dart';
import 'package:fluxer_app/party/keybinds/keybind_issues.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_key_policy.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

const Set<KeybindAction> _kUnassignableActions = <KeybindAction>{
  KeybindAction.dndStart,
  KeybindAction.dndMoveUp,
  KeybindAction.dndMoveDown,
  KeybindAction.dndDrop,
  KeybindAction.dndCancel,
  KeybindAction.miscOpenContextMenu,
};

List<KeybindAction> assignableKeybindActions() => KeybindAction.values
    .where((KeybindAction action) => !_kUnassignableActions.contains(action))
    .toList(growable: false);

class UserCustomKeybindsSection extends ConsumerWidget {
  const UserCustomKeybindsSection({required this.searchQuery, super.key});

  final String searchQuery;

  Future<void> _confirmReset(
    BuildContext context,
    KeybindPreferences notifier,
  ) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerConfirmModal.show(
      context,
      title: l10n.keybindsResetAllTitle,
      description: l10n.keybindsResetAllDescription,
      confirmLabel: l10n.keybindsResetToDefaults,
      isDanger: true,
      onConfirm: () => unawaited(notifier.resetAllKeybinds()),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final KeybindPreferencesState preferences = ref.watch(
      keybindPreferencesProvider,
    );
    final KeybindPreferences notifier = ref.read(
      keybindPreferencesProvider.notifier,
    );
    final String query = searchQuery.trim().toLowerCase();
    final List<CustomKeybindEntry> customs = preferences.customKeybinds
        .where((CustomKeybindEntry entry) => !entry.isBuiltinDisableMarker)
        .toList(growable: false);
    final List<CustomKeybindEntry> entries = customs
        .where((CustomKeybindEntry entry) {
          if (query.isEmpty) {
            return true;
          }
          final KeybindAction? action = entry.resolvedAction;
          if (action != null &&
              keybindActionLabel(l10n, action).toLowerCase().contains(query)) {
            return true;
          }
          return entry.combo.hasTriggerInput &&
              formatCustomKeybindChips(
                l10n,
                entry.combo.toKeybindCombo(),
              ).any((String chip) => chip.toLowerCase().contains(query));
        })
        .toList(growable: false);
    // Party: every warning for the player's binds (same keys, keys Windows
    // or an overlay uses, game keys); lib/party/keybinds/keybind_issues.dart.
    final KeybindIssueReport issues = ref.watch(partyKeybindIssuesProvider);
    final bool hasOverrides =
        preferences.customKeybinds.isNotEmpty ||
        preferences.disableBuiltinKeybinds;
    final layout = context.layout;
    final TextStyle emptyStyle = context.textStyles.bodySmall.copyWith(
      color: context.colors.textTertiary,
    );
    return FluxerSettingsSection(
      title: l10n.keybindsCustomSectionTitle,
      description:
          '${l10n.keybindsCustomSectionDescription} ${l10n.keybindsPausedWhileRecording}',
      isFirst: true,
      children: [
        if (customs.isEmpty)
          Padding(
            padding: EdgeInsets.only(bottom: layout.s3),
            child: Text(l10n.keybindsNoCustomYet, style: emptyStyle),
          )
        else if (entries.isEmpty)
          Padding(
            padding: EdgeInsets.only(bottom: layout.s3),
            child: Text(l10n.keybindsNoCustomMatch, style: emptyStyle),
          ),
        for (final CustomKeybindEntry entry in entries) ...[
          _CustomKeybindRow(
            key: ValueKey<String>(entry.id),
            entry: entry,
            issues: issues.forCustom(entry.id),
          ),
          SizedBox(height: layout.s3),
        ],
        Wrap(
          spacing: layout.s2,
          runSpacing: layout.s2,
          children: <Widget>[
            FluxerButton.secondary(
              size: FluxerButtonSize.compact,
              fitContent: true,
              icon: PhosphorIconsBold.plus,
              label: l10n.keybindsAddKeybind,
              onPressed: () => unawaited(notifier.addCustomKeybind()),
            ),
            if (hasOverrides)
              FluxerButton.secondary(
                size: FluxerButtonSize.compact,
                fitContent: true,
                label: l10n.keybindsResetToDefaults,
                onPressed: () => unawaited(_confirmReset(context, notifier)),
              ),
          ],
        ),
        SizedBox(height: layout.s4),
        FluxerSettingsSwitchItem(
          label: l10n.keybindsDisableBuiltinLabel,
          description: l10n.keybindsDisableBuiltinDescription,
          value: preferences.disableBuiltinKeybinds,
          onChanged: (bool value) =>
              unawaited(notifier.setDisableBuiltinKeybinds(value: value)),
        ),
        FluxerSettingsSwitchItem(
          label: l10n.keybindsSyncAcrossDevicesLabel,
          description: l10n.keybindsSyncAcrossDevicesDescription,
          value: preferences.syncAcrossDevices,
          onChanged: (bool value) =>
              unawaited(notifier.setSyncAcrossDevices(value: value)),
        ),
      ],
    );
  }
}

class _CustomKeybindRow extends ConsumerStatefulWidget {
  const _CustomKeybindRow({
    required this.entry,
    required this.issues,
    super.key,
  });

  final CustomKeybindEntry entry;
  final List<KeybindIssue> issues;

  @override
  ConsumerState<_CustomKeybindRow> createState() => _CustomKeybindRowState();
}

class _CustomKeybindRowState extends ConsumerState<_CustomKeybindRow> {
  /// Party: the last key tried typed a character with AltGr and was refused.
  bool _refused = false;

  void _setRefused(bool value) {
    if (_refused != value) {
      setState(() => _refused = value);
    }
  }

  // Party: such a press never sends, so the key would seem dead.
  bool _refuseTyping(KeyEvent event) {
    final KeybindAction? action = widget.entry.resolvedAction;
    final bool refused =
        action != null &&
        partyKeyPostsToOthers(action) &&
        partyKeyTypesWithAltGr(event);
    _setRefused(refused);
    return refused;
  }

  @override
  Widget build(BuildContext context) {
    final CustomKeybindEntry entry = widget.entry;
    final List<KeybindIssue> issues = widget.issues;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final KeybindPreferences notifier = ref.read(
      keybindPreferencesProvider.notifier,
    );
    final layout = context.layout;
    final colors = context.colors;
    final KeybindAction? action = entry.resolvedAction;
    final TextStyle hintStyle = context.textStyles.smallText.copyWith(
      color: colors.textTertiary,
    );
    return Opacity(
      opacity: entry.enabled ? 1 : 0.6,
      child: Container(
        padding: EdgeInsets.all(layout.s3),
        decoration: BoxDecoration(
          color: colors.backgroundSecondary,
          borderRadius: layout.radiusMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Wrap(
              spacing: layout.s3,
              runSpacing: layout.s2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: 240,
                  child: FluxerSelect<KeybindAction>(
                    value: action,
                    hint: l10n.keybindsChooseAction,
                    searchHint: l10n.keybindsSearchShortcuts,
                    items: [
                      for (final KeybindAction option
                          in assignableKeybindActions())
                        FluxerSelectItem<KeybindAction>(
                          value: option,
                          label: keybindActionLabel(l10n, option),
                        ),
                    ],
                    onChanged: (KeybindAction value) {
                      _setRefused(false);
                      unawaited(
                        notifier.updateCustomKeybind(
                          entry.copyWith(action: keybindActionId(value)),
                        ),
                      );
                    },
                  ),
                ),
                KeybindRecorder(
                  combo: entry.combo,
                  refuseKey: _refuseTyping,
                  onChanged: (StoredKeybindCombo combo) => unawaited(
                    notifier.updateCustomKeybind(entry.copyWith(combo: combo)),
                  ),
                ),
                if (entry.combo.hasTriggerInput)
                  FluxerButton.ghost(
                    size: FluxerButtonSize.compact,
                    isSquare: true,
                    icon: PhosphorIconsBold.x,
                    semanticLabel: l10n.keybindRecorderClear,
                    onPressed: () => unawaited(
                      notifier.updateCustomKeybind(
                        entry.copyWith(combo: entry.combo.cleared()),
                      ),
                    ),
                  ),
                FluxerToggleSwitch(
                  value: entry.enabled,
                  onChanged: (bool value) => unawaited(
                    notifier.updateCustomKeybind(
                      entry.copyWith(enabled: value),
                    ),
                  ),
                ),
                KeybindOptionsButton(
                  semanticLabel: l10n.keybindsCustomOptions,
                  onOpen: (Offset position) => showCustomKeybindRowMenu(
                    context,
                    ref,
                    position: position,
                    entry: entry,
                  ),
                ),
              ],
            ),
            if (action == null) ...<Widget>[
              SizedBox(height: layout.s2),
              Text(l10n.keybindsChooseActionHint, style: hintStyle),
            ],
            Semantics(
              liveRegion: true,
              child: _refused
                  ? Padding(
                      padding: EdgeInsets.only(top: layout.s2),
                      child: Text(
                        l10n.partyQuickMessageKeyRefused,
                        style: hintStyle.copyWith(color: colors.textDanger),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            CustomKeybindGlobalStatus(entry: entry),
            // Party: warnings, each an icon and a line of text.
            if (issues.isNotEmpty) ...<Widget>[
              SizedBox(height: layout.s2),
              KeybindIssueLines(issues: issues),
            ],
          ],
        ),
      ),
    );
  }
}
