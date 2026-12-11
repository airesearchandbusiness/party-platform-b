import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';
import 'package:fluxer_app/features/input/presentation/keyboard_shortcuts_cheatsheet_modal.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/custom_keybind_chips.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/keybinds/shortcut_hint.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// A line at the top of Settings > Shortcuts that names the key for the
/// shortcuts overview, with a button that opens it. Hidden on touch layouts
/// and when nothing opens the overview (unbound, or built-ins turned off).
class PartyShortcutsCheatsheetHint extends ConsumerWidget {
  const PartyShortcutsCheatsheetHint({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!usesDesktopPointerUi(context)) {
      return const SizedBox.shrink();
    }
    final KeybindCombo? combo = effectiveComboFor(
      KeybindAction.systemToggleShortcutsOverlay,
      ref.watch(keybindPreferencesProvider),
    );
    if (combo == null) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final String keys = formatCustomKeybindChips(l10n, combo).join('+');
    return Padding(
      padding: EdgeInsets.only(bottom: layout.s4),
      child: Wrap(
        spacing: layout.s3,
        runSpacing: layout.s2,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(
                PhosphorIconsRegular.keyboard,
                size: 16,
                color: colors.textSecondary,
              ),
              SizedBox(width: layout.s2),
              Flexible(
                child: Text(
                  l10n.partyShortcutsCheatsheetHint(keys),
                  style: context.textStyles.bodySmall.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          FluxerButton.secondary(
            size: FluxerButtonSize.compact,
            fitContent: true,
            label: l10n.partyShortcutsCheatsheetOpen,
            onPressed: () =>
                unawaited(KeyboardShortcutsCheatsheetModal.show(context)),
          ),
        ],
      ),
    );
  }
}
