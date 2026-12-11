import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_row_label.dart';

import '../../helpers/test_l10n.dart';

void main() {
  final FluxerLocalizations l10n = testL10n;
  final String voiceKind = l10n.partyQuickSwitcherVoiceKind;
  final String textKind = l10n.partyQuickSwitcherTextKind;
  final String hint = l10n.partyQuickSwitcherJoinHint;
  final String unread = l10n.partyQuickSwitcherUnread;

  String label(
    QuickSwitcherResult result, {
    int mentions = 0,
    bool hasUnread = false,
    int people = 0,
    bool inVoice = false,
  }) => partyQuickSwitcherRowLabel(
    l10n: l10n,
    result: result,
    mentionCount: mentions,
    hasUnread: hasUnread,
    voicePeople: people,
    inVoice: inVoice,
  );

  const QuickSwitcherVoiceChannelResult voice = QuickSwitcherVoiceChannelResult(
    title: 'Squad',
    subtitle: 'Night Raid',
    channelId: 'vc',
    guildId: 'g',
  );
  const QuickSwitcherTextChannelResult text = QuickSwitcherTextChannelResult(
    title: 'general',
    subtitle: 'Night Raid',
    channelId: 't',
    guildId: 'g',
  );

  test('English strings read naturally', () {
    expect(l10n.partyQuickSwitcherVoicePeople(1), '1 person in voice');
    expect(l10n.partyQuickSwitcherVoicePeople(3), '3 people in voice');
    expect(l10n.partyQuickSwitcherMentions(1), '1 mention');
    expect(l10n.partyQuickSwitcherMentions(4), '4 mentions');
    expect(l10n.partyQuickSwitcherResultsCount(0), 'No results');
    expect(l10n.partyQuickSwitcherResultsCount(1), '1 result');
    expect(l10n.partyQuickSwitcherResultsCount(7), '7 results');
  });

  final List<({String name, String actual, String expected})>
  cases = <({String name, String actual, String expected})>[
    (
      name: 'voice, empty',
      actual: label(voice),
      expected: 'Squad, Night Raid, $voiceKind, $hint',
    ),
    (
      name: 'voice, already in it: no join hint',
      actual: label(voice, people: 2, inVoice: true),
      expected:
          'Squad, Night Raid, $voiceKind, '
          '${l10n.partyQuickSwitcherVoicePeople(2)}, '
          '${l10n.partyQuickSwitcherInVoice}',
    ),
    (
      name: 'text, inVoice ignored for non-voice',
      actual: label(text, inVoice: true),
      expected: 'general, Night Raid, $textKind',
    ),
    (
      name: 'voice, one person',
      actual: label(voice, people: 1),
      expected:
          'Squad, Night Raid, $voiceKind, '
          '${l10n.partyQuickSwitcherVoicePeople(1)}, $hint',
    ),
    (
      name: 'voice, many people and mentions',
      actual: label(voice, people: 5, mentions: 2, hasUnread: true),
      expected:
          'Squad, Night Raid, $voiceKind, '
          '${l10n.partyQuickSwitcherMentions(2)}, '
          '${l10n.partyQuickSwitcherVoicePeople(5)}, $hint',
    ),
    (
      name: 'text, plain',
      actual: label(text),
      expected: 'general, Night Raid, $textKind',
    ),
    (
      name: 'text, unread without mentions',
      actual: label(text, hasUnread: true),
      expected: 'general, Night Raid, $textKind, $unread',
    ),
    (
      name: 'text, one mention',
      actual: label(text, mentions: 1, hasUnread: true),
      expected:
          'general, Night Raid, $textKind, '
          '${l10n.partyQuickSwitcherMentions(1)}',
    ),
    (
      name: 'text, people ignored for non-voice',
      actual: label(
        const QuickSwitcherTextChannelResult(
          title: 'general',
          subtitle: '',
          channelId: 't',
          guildId: 'g',
        ),
      ),
      expected: 'general, $textKind',
    ),
    (
      name: 'user with mentions',
      actual: label(
        const QuickSwitcherUserResult(
          title: 'Monty',
          subtitle: 'monty',
          userId: 'u',
        ),
        mentions: 3,
        hasUnread: true,
      ),
      expected: 'Monty, monty, ${l10n.partyQuickSwitcherMentions(3)}',
    ),
    (
      name: 'group DM, unread',
      actual: label(
        const QuickSwitcherGroupDmResult(title: 'Squad chat', channelId: 'c'),
        hasUnread: true,
      ),
      expected: 'Squad chat, $unread',
    ),
    (
      name: 'guild',
      actual: label(
        const QuickSwitcherGuildResult(
          title: 'Night Raid',
          guild: Guild(id: 'g', name: 'Night Raid'),
        ),
      ),
      expected: 'Night Raid',
    ),
    (
      name: 'virtual guild',
      actual: label(
        const QuickSwitcherVirtualGuildResult(
          title: 'Home',
          virtualGuildType: QuickSwitcherVirtualGuildType.home,
        ),
      ),
      expected: 'Home',
    ),
    (
      name: 'settings',
      actual: label(
        const QuickSwitcherSettingsResult(
          title: 'Mentions',
          subtitle: 'Quick action',
          target: QuickSwitcherSettingsTarget.mentions,
        ),
      ),
      expected: 'Mentions, Quick action',
    ),
    (
      name: 'link',
      actual: label(const QuickSwitcherLinkResult(title: 'Open', path: '/x')),
      expected: 'Open',
    ),
    (
      name: 'account',
      actual: label(
        const QuickSwitcherAccountResult(
          title: 'alt',
          subtitle: 'other.example',
          account: StoredAccount(
            userId: 'a2',
            isValid: true,
            mediaBaseUrl: 'https://media.invalid',
            username: 'alt',
          ),
        ),
      ),
      expected: 'alt, other.example',
    ),
    (
      name: 'header',
      actual: label(
        const QuickSwitcherHeaderResult(title: 'Voice'),
        mentions: 2,
        people: 3,
      ),
      expected: 'Voice',
    ),
  ];
  for (final c in cases) {
    test(c.name, () => expect(c.actual, c.expected));
  }

  test('the results count skips headers', () {
    expect(
      partyQuickSwitcherResultsAnnouncement(l10n, const <QuickSwitcherResult>[
        QuickSwitcherHeaderResult(title: 'Voice'),
        voice,
        text,
      ]),
      l10n.partyQuickSwitcherResultsCount(2),
    );
    expect(
      partyQuickSwitcherResultsAnnouncement(
        l10n,
        const <QuickSwitcherResult>[],
      ),
      'No results',
    );
  });
}
