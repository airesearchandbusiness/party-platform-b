import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';

/// One comparable line per result, since results have no value equality.
List<String> describeResults(List<QuickSwitcherResult> results) => <String>[
  for (final QuickSwitcherResult r in results)
    switch (r) {
      QuickSwitcherHeaderResult(:final title) => 'header:$title',
      QuickSwitcherUserResult(:final dmChannelId, :final userId) =>
        'user:${dmChannelId ?? userId}',
      QuickSwitcherGroupDmResult(:final channelId) => 'group:$channelId',
      QuickSwitcherTextChannelResult(:final channelId) => 'text:$channelId',
      QuickSwitcherVoiceChannelResult(:final channelId) => 'voice:$channelId',
      QuickSwitcherGuildResult(:final guild) => 'guild:${guild.id}',
      QuickSwitcherVirtualGuildResult(:final virtualGuildType) =>
        'virtual:${virtualGuildType.name}',
      QuickSwitcherSettingsResult(:final target) => 'settings:${target.name}',
      QuickSwitcherLinkResult(:final path) => 'link:$path',
      QuickSwitcherAccountResult(:final title) => 'account:$title',
    },
];
