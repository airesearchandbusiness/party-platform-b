import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/shell/presentation/shell_sidebar_width.dart';
import 'package:fluxer_app/features/shell/presentation/user_area_popout.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/shell/providers/layout/shell_sidebar_width_provider.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quiet_status/quiet_label.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/game_mode_controller.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/export.dart';

/// The Game mode glyph; the same controller icon as the Gaming settings
/// page, so the two read as one feature.
const IconData kGameModeIndicatorIcon = PhosphorIconsFill.gameController;

/// The paused Game mode glyph: the same controller, outlined, so "paused"
/// differs from "on" by shape as well as colour.
const IconData kGameModePausedIndicatorIcon =
    PhosphorIconsRegular.gameController;

/// The Do Not Disturb glyph.
const IconData kDndIndicatorIcon = PhosphorIconsFill.moon;

/// The streamer mode glyph.
const IconData kStreamerIndicatorIcon = PhosphorIconsFill.broadcast;

/// WCAG 1.4.11 minimum for a state glyph.
const double kGameModeGlyphMinimumContrast = 3;

/// WCAG 1.4.3 minimum for the small text label.
const double kQuietIndicatorTextMinimumContrast = 4.5;

/// The user panel width taken by everything but the text label (box and
/// inner insets, avatar, the name's minimum, the four control buttons and
/// their gaps). The label only shows in what is left.
const double kQuietIndicatorReservedWidth = 326;

/// Narrower than this, the label is dropped and the tooltip carries it.
const double kQuietIndicatorMinTextWidth = 72;

/// The glyph for [kind].
IconData quietIndicatorIcon(QuietKind kind) => switch (kind) {
  QuietKind.gameMode => kGameModeIndicatorIcon,
  QuietKind.gameModePaused => kGameModePausedIndicatorIcon,
  QuietKind.dnd => kDndIndicatorIcon,
  QuietKind.streamer => kStreamerIndicatorIcon,
};

/// The surface the user panel buttons sit on.
Color gameModeIndicatorSurface(FluxerColorTheme colors) =>
    colors.panelControlBg;

Color _panel(FluxerColorTheme colors) =>
    compositeOver(gameModeIndicatorSurface(colors), colors.backgroundSecondary);

/// The active button's fill at rest and while hovered, over the panel
/// (mirrors UserPanelControlButton's active styling).
(Color rest, Color hovered) gameModeIndicatorFills(FluxerColorTheme colors) {
  final Color surface = _panel(colors);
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

/// The inactive button's fill at rest and while hovered (the paused state).
(Color rest, Color hovered) quietIndicatorIdleFills(FluxerColorTheme colors) {
  final Color surface = _panel(colors);
  return (
    surface,
    compositeOver(
      colors.controlButtonNormalText.withValues(alpha: 0.1),
      surface,
    ),
  );
}

final Expando<Color> _activeGlyphCache = Expando<Color>('activeGlyph');
final Expando<Color> _idleGlyphCache = Expando<Color>('idleGlyph');
final Expando<Color> _textCache = Expando<Color>('quietText');

Color _reaching(Color color, (Color, Color) fills, double ratio) =>
    ensureContrast(ensureContrast(color, fills.$1, ratio), fills.$2, ratio);

/// The glyph colour of a quiet state that holds alerts: the active-control
/// colour, moved in tone only as far as needed to reach 3:1 on both fills,
/// so the state is readable at a glance on a second monitor in a dark room.
Color gameModeGlyphColor(FluxerColorTheme colors) =>
    _activeGlyphCache[colors] ??= _reaching(
      colors.controlButtonDangerText,
      gameModeIndicatorFills(colors),
      kGameModeGlyphMinimumContrast,
    );

/// The glyph colour of the paused state, 3:1 on its fills.
Color quietIdleGlyphColor(FluxerColorTheme colors) =>
    _idleGlyphCache[colors] ??= _reaching(
      colors.controlButtonNormalText,
      quietIndicatorIdleFills(colors),
      kGameModeGlyphMinimumContrast,
    );

/// The label colour, 4.5:1 on the panel.
Color quietIndicatorTextColor(FluxerColorTheme colors) =>
    _textCache[colors] ??= ensureContrast(
      colors.textPrimary,
      _panel(colors),
      kQuietIndicatorTextMinimumContrast,
    );

/// What Game mode still lets through, with what a click does; the last
/// line of the Game mode tooltip.
String gameModeIndicatorLabel(
  FluxerLocalizations l10n,
  GameModeLetThrough letThrough,
) => switch (letThrough) {
  GameModeLetThrough.callsDmsMentions => l10n.partyGameModeIndicatorTooltip,
  GameModeLetThrough.callsOnly => l10n.partyGameModeIndicatorTooltipCallsOnly,
};

/// The last tooltip line for [label]: what still gets through and what a
/// click does.
String quietIndicatorHint(
  FluxerLocalizations l10n,
  QuietLabel label,
  GameModeLetThrough letThrough,
) => switch (label.kind) {
  QuietKind.gameMode => gameModeIndicatorLabel(l10n, letThrough),
  QuietKind.gameModePaused => l10n.partyQuietActionResume,
  QuietKind.dnd => l10n.partyQuietActionDnd,
  QuietKind.streamer => l10n.partyQuietActionStreamer,
};

/// How wide the text label may be in a user panel as wide as
/// [panelWidth], or null when it does not fit.
double? quietIndicatorTextWidth(double panelWidth) {
  final double room = panelWidth - kQuietIndicatorReservedWidth;
  return room >= kQuietIndicatorMinTextWidth ? room : null;
}

/// Where the indicator's taps lead, other than Game mode (which goes
/// through `gameModeControllerProvider`). Tests replace it.
class QuietIndicatorActions {
  const QuietIndicatorActions();

  /// Opens the status menu, as a click on the user area does.
  void openStatusMenu(BuildContext context, WidgetRef ref) {
    unawaited(UserAreaPopout.show(context, ref));
  }

  /// Opens the streamer mode settings.
  void openStreamerSettings(BuildContext context) {
    unawaited(
      UserSettingsModal.show(
        context,
        initialSection: UserSettingsSection.lookAndFeel,
        initialFieldId: 'streamer-mode',
      ),
    );
  }
}

/// The indicator's tap targets.
final Provider<QuietIndicatorActions> quietIndicatorActionsProvider =
    Provider<QuietIndicatorActions>(
      (Ref ref) => const QuietIndicatorActions(),
      name: 'quietIndicatorActions',
    );

/// The quiet state shown now, or null.
QuietLabel? watchQuietLabel(
  WidgetRef ref,
  BuildContext context,
  FluxerLocalizations l10n,
) {
  final GameModeState game = ref.watch(gameModeStateProvider);
  final (String? status, DateTime? resetsAt) = ref.watch(
    userSettingsStatusProvider.select(
      (UserSettingsResponse? s) => (s?.status, s?.statusResetsAt),
    ),
  );
  final StreamerModeState streamer = ref.watch(streamerModeProvider);
  return quietLabel(
    game: game,
    status: status,
    statusResetsAt: resetsAt,
    streamer: streamer,
    now: DateTime.now(),
    locale: Localizations.localeOf(context).toLanguageTag(),
    use12Hour: ref.watch(use12HourTimeFormatProvider),
    l10n: l10n,
  );
}

/// Shows, beside mute and deafen, which quiet state holds alerts (Game
/// mode, Do Not Disturb or streamer mode) and why, and leads to turning it
/// off in one click. Takes no space while nothing is quiet. Coded by glyph,
/// a text label when the panel is wide enough, the tooltip and the screen
/// reader label, never by colour alone. Includes its own gap after the
/// button, so it can sit in the control row without spacing of its own.
class PartyGameModeIndicator extends ConsumerWidget {
  const PartyGameModeIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final QuietLabel? quiet = watchQuietLabel(ref, context, l10n);
    if (quiet == null) {
      return const SizedBox.shrink();
    }
    final GameModeLetThrough letThrough = ref.watch(
      partySettingProvider(kGameModeLetThrough),
    );
    final String hint = quietIndicatorHint(l10n, quiet, letThrough);
    final String tooltip = '${quiet.label}\n${quiet.reason}\n$hint';
    final bool holds = quiet.kind != QuietKind.gameModePaused;
    final bool isGameMode =
        quiet.kind == QuietKind.gameMode ||
        quiet.kind == QuietKind.gameModePaused;
    final FluxerColorTheme colors = context.colors;

    void onTap() {
      switch (quiet.kind) {
        case QuietKind.gameMode:
        case QuietKind.gameModePaused:
          ref.read(gameModeControllerProvider).toggleFromUser();
        case QuietKind.dnd:
          ref.read(quietIndicatorActionsProvider).openStatusMenu(context, ref);
        case QuietKind.streamer:
          ref.read(quietIndicatorActionsProvider).openStreamerSettings(context);
      }
    }

    double? textWidth;
    if (usesDesktopPointerUi(context)) {
      final double sidebar =
          ref.watch(shellSidebarWidthProvider) ??
          kShellSidebarWidthDesktopDefault;
      textWidth = quietIndicatorTextWidth(
        context.layout.guildListWidth + sidebar,
      );
    }
    final double? labelWidth = textWidth;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Semantics(
          container: true,
          button: true,
          toggled: isGameMode ? holds : null,
          label: '${quiet.label}. ${quiet.reason}',
          hint: hint,
          onTap: onTap,
          excludeSemantics: true,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              UserPanelControlButton(
                icon: PhosphorIcon(
                  quietIndicatorIcon(quiet.kind),
                  color: holds
                      ? gameModeGlyphColor(colors)
                      : quietIdleGlyphColor(colors),
                ),
                isActive: holds,
                tooltip: tooltip,
                tooltipKeybindAction: isGameMode
                    ? KeybindAction.partyToggleGameMode
                    : null,
                onPressed: onTap,
              ),
              if (labelWidth != null)
                FluxerTappable(
                  onTap: onTap,
                  builder: (BuildContext context, Set<WidgetState> _) =>
                      ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: labelWidth),
                        child: Padding(
                          padding: EdgeInsetsDirectional.only(
                            start: context.layout.s1,
                          ),
                          child: Text(
                            quiet.label,
                            key: const ValueKey<String>('quietIndicatorText'),
                            style: context.textStyles.label.copyWith(
                              color: quietIndicatorTextColor(colors),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            softWrap: false,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                ),
            ],
          ),
        ),
        SizedBox(width: context.layout.s1),
      ],
    );
  }
}

/// The user area's status line while the status is Do Not Disturb: the
/// status with its end time ("Do Not Disturb · until 22:30"), or null for
/// any other status. Shown in place of a custom status, which would
/// otherwise hide that alerts are held.
String? watchDndStatusLine(
  WidgetRef ref,
  BuildContext context,
  FluxerLocalizations l10n, {
  required String status,
}) {
  final DateTime? resetsAt = ref.watch(
    userSettingsStatusProvider.select(
      (UserSettingsResponse? s) => s?.statusResetsAt,
    ),
  );
  return dndLabel(
    status: status,
    statusResetsAt: resetsAt,
    now: DateTime.now(),
    locale: Localizations.localeOf(context).toLanguageTag(),
    use12Hour: ref.watch(use12HourTimeFormatProvider),
    l10n: l10n,
  );
}
