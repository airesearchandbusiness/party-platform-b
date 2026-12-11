import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_connection_status/voice_signal_strength_icon.dart';
import 'package:fluxer_app/features/voice/providers/voice_connection_stats_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

/// The word for [level] (Good, Fair, Poor), or null for
/// [LinkQualityLevel.hidden].
String? linkQualityLevelLabel(
  FluxerLocalizations l10n,
  LinkQualityLevel level,
) => switch (level) {
  LinkQualityLevel.hidden => null,
  LinkQualityLevel.good => l10n.partyLinkQualityGood,
  LinkQualityLevel.fair => l10n.partyLinkQualityFair,
  LinkQualityLevel.poor => l10n.partyLinkQualityPoor,
};

/// The upstream signal tone that draws [level].
VoiceLatencySignalTone linkQualityTone(LinkQualityLevel level) =>
    switch (level) {
      LinkQualityLevel.good => VoiceLatencySignalTone.green,
      LinkQualityLevel.fair => VoiceLatencySignalTone.yellow,
      LinkQualityLevel.poor => VoiceLatencySignalTone.red,
      LinkQualityLevel.hidden => VoiceLatencySignalTone.loading,
    };

/// The call-bar signal icon for the measured link, with a tooltip that
/// always names the level in words, so colour is never the only cue.
/// Shows [fallback] (the upstream icon) unchanged while nothing is known or
/// the setting is off.
class PartyLinkQualityIndicator extends ConsumerWidget {
  const PartyLinkQualityIndicator({required this.fallback, super.key});

  final Widget fallback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (LinkQualityLevel level, int? rttMs) = ref.watch(
      partyLinkQualityProvider.select(
        (LinkQualityView view) => (view.level, view.rttMs),
      ),
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? levelLabel = linkQualityLevelLabel(l10n, level);
    if (levelLabel == null) {
      return fallback;
    }
    final String message = rttMs == null
        ? l10n.partyLinkQualityTooltipNoRtt(levelLabel)
        : l10n.partyLinkQualityTooltip(
            levelLabel,
            l10n.voiceConnectionLatencyMs(rttMs),
          );
    return Tooltip(
      message: message,
      excludeFromSemantics: true,
      child: Semantics(
        label: message,
        child: ExcludeSemantics(
          child: VoiceSignalStrengthIcon(
            tone: linkQualityTone(level),
            desktop: usesDesktopPointerUi(context),
          ),
        ),
      ),
    );
  }
}
