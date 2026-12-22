import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_settings.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_sheet.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Opens the list from the Friends page's top bar. Takes no space while the
/// list is switched off.
class PartyRecentSquadButton extends ConsumerWidget {
  const PartyRecentSquadButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(partySettingProvider(kPartyRecentSquadEnabled))) {
      return const SizedBox.shrink();
    }
    final String label = FluxerLocalizations.of(
      context,
    ).partyRecentSquadTooltip;
    return FluxerTooltip(
      // Not `message`, nor the button's own tooltip: either would be read
      // out as a second label.
      richMessage: Text(label, textAlign: TextAlign.center),
      child: FluxerButton.desktop(
        icon: PhosphorIconsBold.clockCounterClockwise,
        semanticLabel: label,
        extent: 40,
        iconSize: 24,
        borderRadius: 6,
        color: context.colors.interactiveNormal,
        onPressed: () => unawaited(showPartyRecentSquad(context)),
      ),
    );
  }
}

/// Opens the list from the Add friend page, which is how phones reach it.
/// Takes no space while the list is switched off.
class PartyRecentSquadLink extends ConsumerWidget {
  const PartyRecentSquadLink({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(partySettingProvider(kPartyRecentSquadEnabled))) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    final BorderRadius radius = BorderRadius.circular(12);
    return Padding(
      padding: EdgeInsets.only(top: layout.s4),
      child: FluxerTappable(
        semanticLabel:
            '${l10n.partyRecentSquadTitle}, ${l10n.partyRecentSquadLinkDetail}',
        excludeChildSemantics: true,
        focusRingRadius: radius,
        onTap: () => unawaited(showPartyRecentSquad(context)),
        builder: (BuildContext context, Set<WidgetState> states) =>
            DecoratedBox(
              decoration: BoxDecoration(
                color: states.contains(WidgetState.hovered)
                    ? colors.backgroundModifierHover
                    : colors.backgroundTertiary,
                borderRadius: radius,
              ),
              child: Padding(
                padding: EdgeInsets.all(layout.s4),
                child: Row(
                  children: <Widget>[
                    PhosphorIcon(
                      PhosphorIconsBold.clockCounterClockwise,
                      size: 24,
                      color: colors.textPrimaryMuted,
                    ),
                    SizedBox(width: layout.s3),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            l10n.partyRecentSquadTitle,
                            style: textStyles.username.copyWith(
                              color: colors.textPrimary,
                            ),
                          ),
                          Text(
                            l10n.partyRecentSquadLinkDetail,
                            style: textStyles.bodySmall.copyWith(
                              color: colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: layout.s2),
                    PhosphorIcon(
                      PhosphorIconsBold.caretRight,
                      size: 16,
                      color: colors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
      ),
    );
  }
}
