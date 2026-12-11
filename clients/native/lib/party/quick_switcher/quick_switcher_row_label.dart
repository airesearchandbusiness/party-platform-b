import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

/// The title and subtitle every result shows on screen.
(String title, String? subtitle) partyQuickSwitcherResultText(
  QuickSwitcherResult result,
) => switch (result) {
  QuickSwitcherUserResult(:final title, :final subtitle) => (title, subtitle),
  QuickSwitcherGroupDmResult(:final title, :final subtitle) => (
    title,
    subtitle,
  ),
  QuickSwitcherTextChannelResult(:final title, :final subtitle) => (
    title,
    subtitle,
  ),
  QuickSwitcherVoiceChannelResult(:final title, :final subtitle) => (
    title,
    subtitle,
  ),
  QuickSwitcherGuildResult(:final title, :final subtitle) => (title, subtitle),
  QuickSwitcherVirtualGuildResult(:final title, :final subtitle) => (
    title,
    subtitle,
  ),
  QuickSwitcherSettingsResult(:final title, :final subtitle) => (
    title,
    subtitle,
  ),
  QuickSwitcherLinkResult(:final title, :final subtitle) => (title, subtitle),
  QuickSwitcherAccountResult(:final title, :final subtitle) => (
    title,
    subtitle,
  ),
  QuickSwitcherHeaderResult(:final title) => (title, null),
};

/// What a screen reader hears for one quick switcher row: title, subtitle,
/// kind of channel, mentions or unread, people in voice, and the join key
/// for voice rows. A voice row the player is already in ([inVoice]) says so
/// instead of the join key, because Ctrl+Enter only opens it then. Only
/// names already on screen are spoken, never who is in a voice channel,
/// so streamer mode needs nothing different.
String partyQuickSwitcherRowLabel({
  required FluxerLocalizations l10n,
  required QuickSwitcherResult result,
  required int mentionCount,
  required bool hasUnread,
  int voicePeople = 0,
  bool inVoice = false,
}) {
  final (String title, String? subtitle) = partyQuickSwitcherResultText(result);
  if (result is QuickSwitcherHeaderResult) {
    return title;
  }
  final bool isVoice = result is QuickSwitcherVoiceChannelResult;
  return <String>[
    title,
    if (subtitle != null && subtitle.isNotEmpty) subtitle,
    if (isVoice) l10n.partyQuickSwitcherVoiceKind,
    if (result is QuickSwitcherTextChannelResult)
      l10n.partyQuickSwitcherTextKind,
    if (mentionCount > 0)
      l10n.partyQuickSwitcherMentions(mentionCount)
    else if (hasUnread)
      l10n.partyQuickSwitcherUnread,
    if (voicePeople > 0) l10n.partyQuickSwitcherVoicePeople(voicePeople),
    if (isVoice && inVoice)
      l10n.partyQuickSwitcherInVoice
    else if (isVoice)
      l10n.partyQuickSwitcherJoinHint,
  ].join(', ');
}

/// What a screen reader hears when a search settles: the number of results,
/// not counting section headers.
String partyQuickSwitcherResultsAnnouncement(
  FluxerLocalizations l10n,
  List<QuickSwitcherResult> results,
) => l10n.partyQuickSwitcherResultsCount(
  results.where(isQuickSwitcherExecutable).length,
);
