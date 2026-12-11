import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/link_quality/link_quality_indicator.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';

/// The "Your connection" section of the voice connection details popout.
/// Each value that could not be read says "Not measured"; nothing is
/// estimated in its place. Empty while the level is hidden; otherwise it
/// ends with the popout's gap between sections, so the upstream layout is
/// unchanged while it is empty.
///
/// The text styles copy the popout's private section and row widgets
/// (voice_connection_details_popout.dart), so the section looks like the
/// ones around it.
class PartyLinkQualityDetails extends ConsumerWidget {
  const PartyLinkQualityDetails({required this.desktop, super.key});

  /// Whether to use the desktop popout's row style.
  final bool desktop;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final LinkQualityView view = ref.watch(partyLinkQualityProvider);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? level = linkQualityLevelLabel(l10n, view.level);
    if (level == null) {
      return const SizedBox.shrink();
    }
    final String notMeasured = l10n.partyLinkQualityNotMeasured;
    final int? rtt = view.rttMs;
    final double? loss = view.lossPercent;
    final double? jitter = view.jitterMs;
    final List<(String, String)> rows = <(String, String)>[
      (l10n.partyLinkQualityQualityLabel, level),
      (
        l10n.partyLinkQualityRoundTripLabel,
        rtt == null ? notMeasured : l10n.voiceConnectionLatencyMs(rtt),
      ),
      (
        l10n.partyLinkQualityLossLabel,
        loss == null
            ? notMeasured
            : l10n.partyLinkQualityLossValue(loss.toStringAsFixed(1)),
      ),
      (
        l10n.partyLinkQualityJitterLabel,
        jitter == null
            ? notMeasured
            : l10n.voiceConnectionJitterMs(jitter.toStringAsFixed(1)),
      ),
    ];
    final colors = context.colors;
    final TextStyle titleStyle = context.textStyles.smallText.copyWith(
      color: colors.textTertiary,
      fontSize: 11,
      fontWeight: FontWeight.w700,
      height: desktop ? 14 / 11 : null,
      letterSpacing: desktop ? 0 : null,
    );
    final TextStyle labelStyle = context.textStyles.timestamp.copyWith(
      color: colors.textSecondary,
    );
    final TextStyle valueStyle = desktop
        ? context.textStyles.timestamp.copyWith(
            fontWeight: FontWeight.w600,
            color: colors.textPrimary,
          )
        : context.textStyles.smallText.copyWith(color: colors.textPrimary);
    final double rowGap = desktop ? 4 : context.layout.s1;

    return Column(
      crossAxisAlignment: desktop
          ? CrossAxisAlignment.stretch
          : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(l10n.partyLinkQualityDetailsTitle, style: titleStyle),
        SizedBox(height: desktop ? 8 : context.layout.s2),
        for (final (int index, (String label, String value)) in rows.indexed)
          Padding(
            padding: EdgeInsets.only(
              top: desktop && index > 0 ? rowGap : 0,
              bottom: desktop ? 0 : rowGap,
            ),
            child: Row(
              children: <Widget>[
                Text(label, maxLines: 1, style: labelStyle),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                    style: valueStyle,
                  ),
                ),
              ],
            ),
          ),
        if (!view.measured) ...<Widget>[
          SizedBox(height: desktop ? 4 : 0),
          Text(
            l10n.partyLinkQualityEstimatedNote,
            style: context.textStyles.timestamp.copyWith(
              color: colors.textTertiary,
            ),
          ),
        ],
        // The gap the popout puts between its sections.
        SizedBox(height: desktop ? 12 : context.layout.s3),
      ],
    );
  }
}

/// Hides the upstream Ping row while Party shows a measured round trip, so
/// two different pings are never on screen at once.
class PartyUpstreamPingGate extends ConsumerWidget {
  const PartyUpstreamPingGate({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool measuredRtt = ref.watch(
      partyLinkQualityProvider.select(
        (LinkQualityView view) =>
            view.level != LinkQualityLevel.hidden && view.rttMs != null,
      ),
    );
    return measuredRtt ? const SizedBox.shrink() : child;
  }
}
