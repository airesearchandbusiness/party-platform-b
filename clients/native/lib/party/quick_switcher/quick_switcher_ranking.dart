import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_unread_channel.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

/// What the player's quick switcher ranks by, taken once per recompute.
@immutable
final class PartySwitcherSignals {
  const PartySwitcherSignals({
    required this.voiceOccupancy,
    required this.recentVoiceChannelIds,
    required this.mentionsByChannelId,
    this.connectedVoiceChannelId,
  });

  /// No signals: the switcher behaves exactly as upstream.
  const PartySwitcherSignals.empty()
    : voiceOccupancy = const <String, int>{},
      recentVoiceChannelIds = const <String>[],
      mentionsByChannelId = const <String, int>{},
      connectedVoiceChannelId = null;

  /// Guild voice channel id to the number of distinct people in it, not
  /// counting the player (see [partyVoiceOccupancy]).
  final Map<String, int> voiceOccupancy;

  /// The player's recent guild voice channels, newest first.
  final List<String> recentVoiceChannelIds;

  /// Channel id to unread mentions of the player, for channels with any.
  final Map<String, int> mentionsByChannelId;

  /// The guild voice channel the player is in now, if any.
  final String? connectedVoiceChannelId;

  bool get isEmpty =>
      voiceOccupancy.isEmpty &&
      recentVoiceChannelIds.isEmpty &&
      mentionsByChannelId.isEmpty;
}

/// Counts distinct people per guild voice channel, leaving out
/// [selfUserId] and direct calls.
///
/// This count deliberately excludes the player, so the channel they sit in
/// alone does not rank as busy. The count shown on a row
/// (`PartyVoiceRowOccupancy`) uses upstream's
/// `guildChannelVoiceParticipantCountProvider`, which includes the player,
/// so it matches the channel list in the sidebar.
Map<String, int> partyVoiceOccupancy(
  Iterable<VoiceState> states, {
  String? selfUserId,
}) {
  final Map<String, Set<String>> users = <String, Set<String>>{};
  for (final VoiceState state in states) {
    final String? guildId = state.guildId;
    final String? channelId = state.channelId;
    if (guildId == null ||
        guildId.isEmpty ||
        channelId == null ||
        channelId.isEmpty ||
        state.userId == selfUserId) {
      continue;
    }
    users.putIfAbsent(channelId, () => <String>{}).add(state.userId);
  }
  return <String, int>{
    for (final MapEntry<String, Set<String>> entry in users.entries)
      entry.key: entry.value.length,
  };
}

// Tiers sit above every upstream weight. Upstream weights are millisecond
// timestamps (below 1e13), and the largest result here stays near 3e15,
// below 2^53, so the order is exact on every platform, web included.
const int _kTier = 1000000000000000; // 1e15
const int _kStep = 10000000000000; // 1e13
const int _kMaxCount = 99;

int _upstream(int weight) => weight.clamp(0, _kStep - 1);

int _voiceWeight(
  QuickSwitcherChannelCandidate candidate,
  PartySwitcherSignals s,
  Map<String, int> recentRank,
) {
  final int people = s.voiceOccupancy[candidate.channelId] ?? 0;
  if (people > 0) {
    return 2 * _kTier +
        people.clamp(0, _kMaxCount) * _kStep +
        _upstream(candidate.sortWeight);
  }
  final int? rank = recentRank[candidate.channelId];
  if (rank != null) {
    return _kTier + rank * _kStep + _upstream(candidate.sortWeight);
  }
  return candidate.sortWeight;
}

int _textWeight(
  QuickSwitcherChannelCandidate candidate,
  PartySwitcherSignals s,
) {
  final int mentions = s.mentionsByChannelId[candidate.channelId] ?? 0;
  if (mentions <= 0) {
    return candidate.sortWeight;
  }
  return _kTier +
      mentions.clamp(0, _kMaxCount) * _kStep +
      _upstream(candidate.sortWeight);
}

QuickSwitcherChannelCandidate _withWeight(
  QuickSwitcherChannelCandidate c,
  int weight,
) {
  if (weight == c.sortWeight) {
    return c;
  }
  return QuickSwitcherChannelCandidate(
    id: c.id,
    title: c.title,
    subtitle: c.subtitle,
    searchValues: c.searchValues,
    sortWeight: weight,
    channelId: c.channelId,
    guildId: c.guildId,
    isVoice: c.isVoice,
    channelType: c.channelType,
  );
}

/// Re-weights voice channels (occupied first, then recent) and text channels
/// and threads (mentioned first) so the upstream matcher sorts them for a
/// player. Never adds or drops a candidate; every other list is passed
/// through as is. Returns [sets] itself when [s] is empty.
QuickSwitcherCandidateSets partyRankCandidateSets(
  QuickSwitcherCandidateSets sets,
  PartySwitcherSignals s,
) {
  if (s.isEmpty) {
    return sets;
  }
  final int recentCount = s.recentVoiceChannelIds.length.clamp(0, _kMaxCount);
  final Map<String, int> recentRank = <String, int>{};
  for (int i = 0; i < recentCount; i++) {
    recentRank.putIfAbsent(s.recentVoiceChannelIds[i], () => recentCount - i);
  }
  return QuickSwitcherCandidateSets(
    users: sets.users,
    groupDms: sets.groupDms,
    textChannels: <QuickSwitcherChannelCandidate>[
      for (final QuickSwitcherChannelCandidate c in sets.textChannels)
        _withWeight(c, _textWeight(c, s)),
    ],
    threads: <QuickSwitcherChannelCandidate>[
      for (final QuickSwitcherChannelCandidate c in sets.threads)
        _withWeight(c, _textWeight(c, s)),
    ],
    voiceChannels: <QuickSwitcherChannelCandidate>[
      for (final QuickSwitcherChannelCandidate c in sets.voiceChannels)
        _withWeight(c, _voiceWeight(c, s, recentRank)),
    ],
    guilds: sets.guilds,
    virtualGuilds: sets.virtualGuilds,
    settings: sets.settings,
    guildMemberIds: sets.guildMemberIds,
  );
}

/// The Party sections of the empty-query list.
enum PartySwitcherSection { mentions, voiceActive, recentVoice }

/// One channel the empty-query list shows in a Party section.
@immutable
final class PartySwitcherPick {
  const PartySwitcherPick({
    required this.channelId,
    required this.section,
    this.guildId,
  });

  final String channelId;
  final String? guildId;
  final PartySwitcherSection section;

  @override
  bool operator ==(Object other) =>
      other is PartySwitcherPick &&
      other.channelId == channelId &&
      other.guildId == guildId &&
      other.section == section;

  @override
  int get hashCode => Object.hash(channelId, guildId, section);

  @override
  String toString() => 'PartySwitcherPick(${section.name}: $channelId)';
}

const int kPartySwitcherMaxMentionPicks = 5;
const int kPartySwitcherMaxVoiceActivePicks = 5;
const int kPartySwitcherMaxRecentVoicePicks = 3;

int _timeOf(QuickSwitcherUnreadChannel entry) =>
    entry.lastMessageTime?.millisecondsSinceEpoch ?? 0;

/// The channels of the Party sections, in order: mentions (most first),
/// voice channels with people in them (most first), then recent voice
/// (newest first). The voice sections leave out the channel the player is
/// already in: there is nothing to switch to. A channel appears
/// once, and [excluded] channels never. Channels are not resolved here; the
/// caller drops those it cannot show.
List<PartySwitcherPick> partyDefaultPicks({
  required List<QuickSwitcherUnreadChannel> unread,
  required PartySwitcherSignals s,
  required Set<String> excluded,
}) {
  final List<PartySwitcherPick> picks = <PartySwitcherPick>[];
  final Set<String> used = <String>{...excluded};

  final List<QuickSwitcherUnreadChannel> mentioned =
      unread
          .where((QuickSwitcherUnreadChannel u) => u.mentionCount > 0)
          .toList()
        ..sort((QuickSwitcherUnreadChannel a, QuickSwitcherUnreadChannel b) {
          final int byCount = b.mentionCount.compareTo(a.mentionCount);
          if (byCount != 0) {
            return byCount;
          }
          final int byTime = _timeOf(b).compareTo(_timeOf(a));
          if (byTime != 0) {
            return byTime;
          }
          return a.channelId.compareTo(b.channelId);
        });
  int taken = 0;
  for (final QuickSwitcherUnreadChannel entry in mentioned) {
    if (taken >= kPartySwitcherMaxMentionPicks) {
      break;
    }
    if (!used.add(entry.channelId)) {
      continue;
    }
    picks.add(
      PartySwitcherPick(
        channelId: entry.channelId,
        guildId: entry.guildId,
        section: PartySwitcherSection.mentions,
      ),
    );
    taken++;
  }

  final List<MapEntry<String, int>> occupied =
      s.voiceOccupancy.entries
          .where((MapEntry<String, int> e) => e.value > 0)
          .toList()
        ..sort((MapEntry<String, int> a, MapEntry<String, int> b) {
          final int byPeople = b.value.compareTo(a.value);
          return byPeople != 0 ? byPeople : a.key.compareTo(b.key);
        });
  taken = 0;
  for (final MapEntry<String, int> entry in occupied) {
    if (taken >= kPartySwitcherMaxVoiceActivePicks) {
      break;
    }
    if (entry.key == s.connectedVoiceChannelId || !used.add(entry.key)) {
      continue;
    }
    picks.add(
      PartySwitcherPick(
        channelId: entry.key,
        section: PartySwitcherSection.voiceActive,
      ),
    );
    taken++;
  }

  taken = 0;
  for (final String channelId in s.recentVoiceChannelIds) {
    if (taken >= kPartySwitcherMaxRecentVoicePicks) {
      break;
    }
    if (channelId == s.connectedVoiceChannelId || !used.add(channelId)) {
      continue;
    }
    picks.add(
      PartySwitcherPick(
        channelId: channelId,
        section: PartySwitcherSection.recentVoice,
      ),
    );
    taken++;
  }
  return picks;
}
