import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_list.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_provider.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_text.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Glyph of the bar.
const PhosphorIconData kMatchQuietIcon = PhosphorIconsFill.bellSlash;

/// What the bar shows; the same while messages are only being held.
typedef _BarView = ({
  int count,
  MatchQuietTarget? target,
  MatchQuietTiming? timing,
  bool gameClosed,
});

_BarView _barView(MatchQuietState state) {
  final MatchQuiet? only = state.quiets.length == 1
      ? state.quiets.values.single
      : null;
  return (
    count: state.quiets.length,
    target: only?.target,
    timing: only?.timing,
    gameClosed: only != null && state.gameClosedFor(only),
  );
}

/// A row above the player's name saying what is quiet on this device, and a
/// button that opens the list of it. It takes no space while nothing is
/// quiet, and sits above the account row, so mute, deafen and the gear stay
/// where they are.
class MatchQuietBar extends ConsumerWidget {
  const MatchQuietBar({super.key});

  Future<void> _openList(BuildContext context) => FluxerBottomSheet.show<void>(
    context,
    title: FluxerLocalizations.of(context).partyMatchQuietTitle,
    useRootNavigator: true,
    desktop: FluxerDesktopPresentation(
      surface: FluxerDesktopSurface.popout,
      placement: FluxerDesktopPlacement.aboveStart,
      anchorContext: context,
    ),
    builder: (BuildContext _, VoidCallback close) =>
        MatchQuietPopout(onClose: close),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final _BarView view = ref.watch(matchQuietProvider.select(_barView));
    if (view.count == 0) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final colors = context.colors;
    final MatchQuietClockStyle clock = watchMatchQuietClockStyle(context, ref);
    final bool hideNames = ref.watch(
      streamerModeProvider.select(
        (StreamerModeState s) => s.shouldHidePersonalInformation,
      ),
    );
    String text({int? maxName}) => matchQuietBarText(
      l10n,
      count: view.count,
      target: view.target,
      timing: view.timing,
      gameClosed: view.gameClosed,
      hideNames: hideNames,
      clock: clock,
      maxName: maxName,
    );
    final Color surface = compositeOver(
      colors.panelControlBg,
      colors.backgroundSecondary.withValues(alpha: 1),
    );
    final Color foreground = ensureContrast(
      colors.textPrimary,
      surface,
      kWcagMinimumTextContrast,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        FluxerTappable(
          onTap: () => unawaited(_openList(context)),
          container: true,
          // The full name; the row cuts a long one.
          semanticLabel: text(),
          excludeChildSemantics: true,
          builder: (BuildContext context, Set<WidgetState> states) => Padding(
            padding: EdgeInsets.symmetric(
              horizontal: kUserAreaDesktopInnerInset,
              vertical: layout.s2,
            ),
            child: Row(
              children: <Widget>[
                PhosphorIcon(kMatchQuietIcon, size: 16, color: foreground),
                SizedBox(width: layout.s2),
                Expanded(
                  child: Text(
                    text(maxName: kMatchQuietShortName),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.categoryName.copyWith(
                      color: foreground,
                      decoration: states.contains(WidgetState.hovered)
                          ? TextDecoration.underline
                          : TextDecoration.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(height: 1, color: colors.floatingSurfaceRingColorStrong),
      ],
    );
  }
}

/// The list in the popout of the bar. Closes itself once nothing is quiet.
class MatchQuietPopout extends ConsumerWidget {
  const MatchQuietPopout({required this.onClose, super.key});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<bool>(
      matchQuietProvider.select((MatchQuietState s) => s.isEmpty),
      (bool? _, bool empty) {
        if (empty) {
          onClose();
        }
      },
    );
    return SingleChildScrollView(
      padding: FluxerBottomSheet.scrollViewPadding(
        context,
        padding: EdgeInsets.fromLTRB(
          context.layout.s4,
          0,
          context.layout.s4,
          context.layout.s2,
        ),
      ),
      child: const MatchQuietList(),
    );
  }
}
