import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_controller.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Whether Party remembers who was in a call with the player. On by default:
/// a list that starts after the match you wanted to remember is no use. Off
/// stops adding people and hides the list; it deletes nothing.
const PartyBoolSetting kPartyRecentSquadEnabled = PartyBoolSetting(
  'party_recent_squad_enabled',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyRecentSquadTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyRecentSquadSectionDescription;
String _switchTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyRecentSquadSwitchLabel;
String _playedWithTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyRecentSquadSearchPlayedWith;
String _teammatesTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyRecentSquadSearchTeammates;
String _recentPlayersTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyRecentSquadSearchRecentPlayers;

/// Asks before emptying the list; true when it was emptied.
Future<bool> confirmClearRecentSquad(
  BuildContext context,
  WidgetRef ref,
) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final RecentSquadController controller = ref.read(
    partyRecentSquadProvider.notifier,
  );
  return await FluxerConfirmModal.show(
        context,
        title: l10n.partyRecentSquadClearConfirmTitle,
        description: l10n.partyRecentSquadClearConfirmBody,
        confirmLabel: l10n.partyRecentSquadClear,
        isDanger: true,
        useRootNavigator: true,
        onConfirm: controller.clear,
      ) ??
      false;
}

/// The rows of the Recent squad section.
List<Widget> recentSquadSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyRecentSquadEnabled,
      label: l10n.partyRecentSquadSwitchLabel,
      description: l10n.partyRecentSquadSwitchDescription,
    ),
    const _ClearRow(),
    Text(
      l10n.partyRecentSquadPrivacy,
      style: context.textStyles.bodySmall.copyWith(
        color: context.colors.textPrimaryMuted,
      ),
    ),
  ];
}

class _ClearRow extends ConsumerWidget {
  const _ClearRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool isEmpty = ref.watch(
      partyRecentSquadProvider.select(
        (RecentSquadState s) => s.entries.isEmpty,
      ),
    );
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: FluxerButton.dangerSecondary(
        label: l10n.partyRecentSquadClear,
        semanticLabel: l10n.partyRecentSquadClearLabel,
        fitContent: true,
        onPressed: isEmpty
            ? null
            : () => unawaited(confirmClearRecentSquad(context, ref)),
      ),
    );
  }
}

/// The Recent squad section of the Gaming settings page.
const PartySettingsEntry kPartyRecentSquadSettingsEntry = PartySettingsEntry(
  id: 'party-recent-squad',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[
    _switchTerm,
    _playedWithTerm,
    _teammatesTerm,
    _recentPlayersTerm,
  ],
  settings: <PartySetting<Object?>>[kPartyRecentSquadEnabled],
  builder: recentSquadSettingsRows,
);
