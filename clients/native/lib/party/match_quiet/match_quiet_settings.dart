import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_list.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_policy.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Mentions of the player still alert in a quieted channel, server or group
/// DM. Read when a message arrives, so a change applies at once to what is
/// already quiet.
const PartyBoolSetting kMatchQuietLetMentions = PartyBoolSetting(
  'party_match_quiet_let_mentions',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyMatchQuietTitle;
String _switchTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyMatchQuietLetMentionsLabel;
String _keywords(FluxerLocalizations l10n, String productName) =>
    l10n.partyMatchQuietKeywords;

/// Around the switch, so it can take focus when the last quiet place is
/// removed and no button of the list is left.
final Provider<FocusNode> _switchFocusProvider =
    Provider.autoDispose<FocusNode>((Ref ref) {
      final FocusNode node = FocusNode(
        debugLabel: 'matchQuietSwitch',
        canRequestFocus: false,
        skipTraversal: true,
      );
      ref.onDispose(node.dispose);
      return node;
    }, name: 'matchQuietSwitchFocus');

/// The rows of the section: the switch, where to find the menu, and what is
/// quiet now.
List<Widget> matchQuietSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final FocusNode switchFocus = ref.watch(_switchFocusProvider);
  final String howTo = l10n.partyMatchQuietHowTo(l10n.partyMatchQuietTitle);
  final bool offersGame = ref
      .watch(matchQuietChoicesProvider)
      .contains(const MatchQuietChoice.untilGameEnds());
  return <Widget>[
    _LetMentionsSwitch(focusNode: switchFocus),
    Text(
      offersGame
          ? l10n.partyMatchQuietTwoSentences(
              howTo,
              l10n.partyMatchQuietHowToGame(l10n.partyMatchQuietUntilGameEnds),
            )
          : howTo,
      style: context.textStyles.bodySmall.copyWith(
        color: context.colors.textSecondary,
      ),
    ),
    MatchQuietList(
      showEmptyState: true,
      onEmptied: () => focusFirstInside(switchFocus),
    ),
  ];
}

/// The switch inside a focus node of its own, still a row that shares a card
/// with its neighbours in a narrow window.
class _LetMentionsSwitch extends StatelessWidget
    implements PartySettingsGroupableRow {
  const _LetMentionsSwitch({required this.focusNode});

  final FocusNode focusNode;

  @override
  bool get groupsAsMenuRow => true;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Focus(
      focusNode: focusNode,
      child: PartySwitchSetting(
        setting: kMatchQuietLetMentions,
        label: l10n.partyMatchQuietLetMentionsLabel,
        description: l10n.partyMatchQuietLetMentionsDescription,
      ),
    );
  }
}

/// The "Quiet on this device" section of the Gaming settings page. Desktop
/// only: a phone's notifications are decided by the server.
const PartySettingsEntry kMatchQuietSettingsEntry = PartySettingsEntry(
  id: 'party-match-quiet',
  title: _title,
  searchTerms: <PartySettingsText>[_switchTerm, _keywords],
  settings: <PartySetting<Object?>>[kMatchQuietLetMentions],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  builder: matchQuietSettingsRows,
);
