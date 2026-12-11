import 'package:fluxer_app/features/quick_switcher/data/quick_switcher_default_input.dart';
import 'package:fluxer_app/features/quick_switcher/data/quick_switcher_result_generators.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_ranking.dart';

String _sectionTitle(
  FluxerLocalizations l10n,
  PartySwitcherSection section,
) => switch (section) {
  PartySwitcherSection.mentions => l10n.partyQuickSwitcherSectionMentions,
  PartySwitcherSection.voiceActive => l10n.partyQuickSwitcherSectionVoiceActive,
  PartySwitcherSection.recentVoice => l10n.partyQuickSwitcherSectionRecentVoice,
};

/// The quick switcher's list with nothing typed: the Party sections
/// (mentions, voice with people in it, recent voice) under short headers,
/// then upstream's recent and unread list without the channels already
/// shown. With no signals, or when no pick resolves to a row, this is
/// exactly `generateQuickSwitcherDefaultResults(upstreamInput)`.
List<QuickSwitcherResult> partyQuickSwitcherDefaultResults(
  QuickSwitcherDefaultInput upstreamInput,
  PartySwitcherSignals signals,
  FluxerLocalizations l10n,
) {
  if (signals.isEmpty) {
    return generateQuickSwitcherDefaultResults(upstreamInput);
  }
  final List<PartySwitcherPick> picks = partyDefaultPicks(
    unread: upstreamInput.unreadChannels,
    s: signals,
    excluded: upstreamInput.excludedChannelIds,
  );
  final List<QuickSwitcherResult> results = <QuickSwitcherResult>[];
  final Set<String> shown = <String>{};
  PartySwitcherSection? currentSection;
  for (final PartySwitcherPick pick in picks) {
    final QuickSwitcherResult? row = upstreamInput.resolver.resultForChannelId(
      pick.channelId,
      viewContext: pick.guildId,
    );
    if (row == null) {
      continue;
    }
    if (pick.section != currentSection) {
      currentSection = pick.section;
      results.add(
        QuickSwitcherHeaderResult(title: _sectionTitle(l10n, pick.section)),
      );
    }
    results.add(row);
    shown.add(pick.channelId);
  }
  if (results.isEmpty) {
    return generateQuickSwitcherDefaultResults(upstreamInput);
  }
  final List<QuickSwitcherResult> remainder =
      generateQuickSwitcherDefaultResults(
        QuickSwitcherDefaultInput(
          resolver: upstreamInput.resolver,
          recentVisits: upstreamInput.recentVisits,
          unreadChannels: upstreamInput.unreadChannels,
          excludedChannelIds: <String>{
            ...upstreamInput.excludedChannelIds,
            ...shown,
          },
        ),
      );
  if (remainder.isNotEmpty) {
    results
      ..add(
        QuickSwitcherHeaderResult(title: l10n.partyQuickSwitcherSectionRecent),
      )
      ..addAll(remainder);
  }
  return results;
}
