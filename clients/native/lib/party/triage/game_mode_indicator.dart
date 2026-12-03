import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/game_mode_controller.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// The Game mode glyph; the same controller icon as the Gaming settings
/// page, so the two read as one feature.
const IconData kGameModeIndicatorIcon = PhosphorIconsFill.gameController;

/// WCAG 1.4.11 minimum for a state glyph.
const double kGameModeGlyphMinimumContrast = 3;

/// The surface the user panel buttons sit on.
Color gameModeIndicatorSurface(FluxerColorTheme colors) =>
    colors.panelControlBg;

/// The active button's fill at rest and while hovered, over the panel
/// (mirrors UserPanelControlButton's active styling).
(Color rest, Color hovered) gameModeIndicatorFills(FluxerColorTheme colors) {
  final Color surface = compositeOver(
    gameModeIndicatorSurface(colors),
    colors.backgroundSecondary,
  );
  return (
    compositeOver(
      colors.controlButtonDangerText.withValues(alpha: 0.1),
      surface,
    ),
    compositeOver(
      colors.controlButtonDangerText.withValues(alpha: 0.2),
      surface,
    ),
  );
}

FluxerColorTheme? _cachedFor;
Color? _cachedGlyph;

/// The glyph colour: the active-control colour, moved in tone only as far
/// as needed to reach 3:1 on both fills, so the state is readable at a
/// glance on a second monitor in a dark room.
Color gameModeGlyphColor(FluxerColorTheme colors) {
  if (identical(colors, _cachedFor) && _cachedGlyph != null) {
    return _cachedGlyph!;
  }
  final (Color rest, Color hovered) = gameModeIndicatorFills(colors);
  Color glyph = ensureContrast(
    colors.controlButtonDangerText,
    rest,
    kGameModeGlyphMinimumContrast,
  );
  glyph = ensureContrast(glyph, hovered, kGameModeGlyphMinimumContrast);
  _cachedFor = colors;
  _cachedGlyph = glyph;
  return glyph;
}

/// What the indicator says, for its tooltip and for screen readers.
String gameModeIndicatorLabel(
  FluxerLocalizations l10n,
  GameModeLetThrough letThrough,
) => switch (letThrough) {
  GameModeLetThrough.callsDmsMentions => l10n.partyGameModeIndicatorTooltip,
  GameModeLetThrough.callsOnly => l10n.partyGameModeIndicatorTooltipCallsOnly,
};

/// Shows that Game mode is on, beside mute and deafen, and turns it off in
/// one click. Takes no space while Game mode is off. Includes its own gap
/// after the button, so it can sit in the control row without spacing of
/// its own.
class PartyGameModeIndicator extends ConsumerWidget {
  const PartyGameModeIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool active = ref.watch(
      gameModeStateProvider.select((GameModeState s) => s.active),
    );
    if (!active) {
      return const SizedBox.shrink();
    }
    final GameModeLetThrough letThrough = ref.watch(
      partySettingProvider(kGameModeLetThrough),
    );
    final String label = gameModeIndicatorLabel(
      FluxerLocalizations.of(context),
      letThrough,
    );
    void toggle() => ref.read(gameModeControllerProvider).toggleFromUser();

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Semantics(
          container: true,
          button: true,
          toggled: true,
          label: label,
          onTap: toggle,
          excludeSemantics: true,
          child: UserPanelControlButton(
            icon: PhosphorIcon(
              kGameModeIndicatorIcon,
              color: gameModeGlyphColor(context.colors),
            ),
            isActive: true,
            tooltip: label,
            tooltipKeybindAction: KeybindAction.partyToggleGameMode,
            onPressed: toggle,
          ),
        ),
        SizedBox(width: context.layout.s1),
      ],
    );
  }
}
