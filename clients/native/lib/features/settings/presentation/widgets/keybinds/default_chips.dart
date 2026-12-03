import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/ui/keybind_hint/fluxer_keybind_hint.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/global_keys/global_keys_settings.dart';

class DefaultShortcutChipList extends StatelessWidget {
  const DefaultShortcutChipList({
    required this.chips,
    this.overridden = false,
    this.disabled = false,
    this.action,
    super.key,
  });

  final List<String> chips;
  final bool overridden;
  final bool disabled;

  /// When set, a "works in games" status follows the chips (Party).
  final KeybindAction? action;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final TextStyle statusStyle = context.textStyles.smallText.copyWith(
      color: context.colors.textTertiary,
    );
    final String? status = overridden
        ? l10n.keybindsChipOverridden
        : disabled
        ? l10n.keybindsChipDisabled
        : null;
    final Widget row = Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (chips.isEmpty)
          Text(l10n.keybindsChipUnassigned, style: statusStyle)
        else
          Opacity(
            opacity: status == null ? 1 : 0.5,
            child: DefaultTextStyle.merge(
              style: TextStyle(
                decoration: status == null ? null : TextDecoration.lineThrough,
              ),
              child: FluxerKeybindHint(
                style: FluxerKeybindHintStyle.settingsList,
                keys: chips,
              ),
            ),
          ),
        if (status != null) ...<Widget>[
          SizedBox(width: context.layout.s2),
          Text(status, style: statusStyle),
        ],
      ],
    );
    final KeybindAction? statusAction = action;
    return statusAction == null
        ? row
        : DefaultKeybindGlobalStatus(action: statusAction, child: row);
  }
}
