import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/ui/badge/fluxer_badge.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/narrow_shell/channel_panel_state.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// The text on the channels button's badge: "@ 3", or "@ 99+".
String partyChannelPanelBadgeText(int count) => '@ ${formatBadgeCount(count)}';

/// Opens and closes the drawer of communities and channels in a narrow window.
///
/// The same 32 px control as mute and deafen, beside them, so it is found
/// where the player's hand already goes. Its tooltip names the shortcut the
/// player actually has bound. While the channel list is folded away it
/// carries the taskbar badge's count as "@ n", so a mention is not missed
/// just because the server list is out of sight; the "@" keeps the badge
/// readable without relying on its colour.
class PartyChannelPanelButton extends ConsumerWidget {
  const PartyChannelPanelButton({super.key});

  /// The badge's offset beyond the button's top-end corner.
  static const double badgeOverhang = 8;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool open = ref.watch(partyChannelDrawerProvider);
    final int count = ref.watch(partyChannelPanelMentionCountProvider);
    final String label = open
        ? l10n.partyChannelPanelHideTooltip
        : l10n.partyChannelPanelShowTooltip;
    void toggle() => ref.read(partyChannelDrawerProvider.notifier).toggle();

    final Widget button = UserPanelControlButton(
      icon: PhosphorIcon(
        open
            ? PhosphorIconsFill.sidebarSimple
            : PhosphorIconsRegular.sidebarSimple,
      ),
      isSelected: open,
      tooltip: label,
      tooltipKeybindAction: KeybindAction.partyToggleChannelPanel,
      onPressed: toggle,
    );
    return Semantics(
      container: true,
      button: true,
      expanded: open,
      label: label,
      value: count > 0 ? l10n.partyChannelPanelMentionsLabel(count) : null,
      onTap: toggle,
      excludeSemantics: true,
      // One Stack whatever the count, so the badge coming and going never
      // rebuilds the button (and drops its hover).
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          button,
          if (count > 0)
            PositionedDirectional(
              top: -badgeOverhang,
              start: kUserPanelControlSize - badgeOverhang * 2,
              child: IgnorePointer(
                child: FluxerBadge.label(
                  text: partyChannelPanelBadgeText(count),
                  cutoutColor: context.colors.backgroundSecondary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
