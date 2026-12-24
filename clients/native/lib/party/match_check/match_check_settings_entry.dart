import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/match_check/match_check_navigation.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyMatchCheckTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyMatchCheckDescription;
String _run(FluxerLocalizations l10n, String productName) =>
    l10n.partyMatchCheckRun;
String _microphone(FluxerLocalizations l10n, String productName) =>
    l10n.partyMatchCheckRowMicrophone;
String _micLevel(FluxerLocalizations l10n, String productName) =>
    l10n.partyMatchCheckRowMicLevel;
String _output(FluxerLocalizations l10n, String productName) =>
    l10n.partyMatchCheckRowOutput;
String _inputMode(FluxerLocalizations l10n, String productName) =>
    l10n.partyMatchCheckRowInputMode;
String _selfAudio(FluxerLocalizations l10n, String productName) =>
    l10n.partyMatchCheckRowSelfAudio;
String _connection(FluxerLocalizations l10n, String productName) =>
    l10n.partyMatchCheckRowConnection;
String _gameMode(FluxerLocalizations l10n, String productName) =>
    l10n.partyMatchCheckRowGameMode;
String _notifications(FluxerLocalizations l10n, String productName) =>
    l10n.partyMatchCheckRowNotifications;

List<Widget> _rows(BuildContext context, WidgetRef ref) => const <Widget>[
  MatchCheckSettingsRow(),
];

/// The "Pre-match check" section, first on the Gaming settings page. It has
/// no setting: it only opens the check.
const PartySettingsEntry kMatchCheckSettingsEntry = PartySettingsEntry(
  id: 'party-match-check',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[
    _run,
    _microphone,
    _micLevel,
    _output,
    _inputMode,
    _selfAudio,
    _connection,
    _gameMode,
    _notifications,
  ],
  settings: <PartySetting<Object?>>[],
  builder: _rows,
);

/// The button that opens the check from the settings page.
class MatchCheckSettingsRow extends StatelessWidget {
  const MatchCheckSettingsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final MatchCheckNavigateSection? onNavigateSection =
        PartySettingsNavigationScope.maybeOf(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.layout.s2),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: FluxerButton.secondary(
          fitContent: true,
          icon: PhosphorIconsBold.listChecks,
          label: FluxerLocalizations.of(context).partyMatchCheckRun,
          onPressed: () => unawaited(
            openMatchCheckFromSettings(
              context,
              onNavigateSection: onNavigateSection,
            ),
          ),
        ),
      ),
    );
  }
}
