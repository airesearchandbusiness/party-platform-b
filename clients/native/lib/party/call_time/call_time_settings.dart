import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/call_time/break_stretch.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// The minutes beside the microphone status in the sidebar's voice panel.
/// On by default: one line of quiet text that changes once a minute.
const PartyBoolSetting kCallTimeShown = PartyBoolSetting(
  'party_call_time_shown',
  defaultValue: true,
);

/// After how long in calls and games Party suggests a break. Off by default.
const PartyEnumSetting<BreakReminderChoice> kBreakReminder =
    PartyEnumSetting<BreakReminderChoice>(
      'party_break_reminder',
      values: BreakReminderChoice.values,
      defaultValue: BreakReminderChoice.off,
    );

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyCallTimeSectionTitle;
String _shownTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyCallTimeShownLabel;
String _breakTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyBreakSettingLabel;
String _breakDescriptionTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyBreakSettingDescription(productName);
String _keywords(FluxerLocalizations l10n, String productName) =>
    l10n.partyCallTimeKeywords;

String _choiceLabel(FluxerLocalizations l10n, BreakReminderChoice choice) =>
    switch (choice) {
      BreakReminderChoice.off => l10n.partyBreakOptionOff,
      BreakReminderChoice.oneHour => l10n.partyBreakOptionOneHour,
      BreakReminderChoice.ninetyMinutes => l10n.partyBreakOptionNinetyMinutes,
      BreakReminderChoice.twoHours => l10n.partyBreakOptionTwoHours,
      BreakReminderChoice.threeHours => l10n.partyBreakOptionThreeHours,
    };

/// The rows of the Call time and breaks section.
List<Widget> callTimeSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String productName = ref.watch(
    instanceRuntimeConfigProvider.select((config) => config.productName),
  );
  return <Widget>[
    PartySwitchSetting(
      setting: kCallTimeShown,
      label: l10n.partyCallTimeShownLabel,
    ),
    PartyChoiceSetting<BreakReminderChoice>(
      setting: kBreakReminder,
      label: l10n.partyBreakSettingLabel,
      // On this row, not under the section title: the minutes in the row
      // above count differently.
      description: l10n.partyBreakSettingDescription(productName),
      compact: true,
      options: <FluxerRadioItem<BreakReminderChoice>>[
        for (final BreakReminderChoice choice in BreakReminderChoice.values)
          FluxerRadioItem<BreakReminderChoice>(
            value: choice,
            label: _choiceLabel(l10n, choice),
          ),
      ],
    ),
  ];
}

/// The Call time and breaks section of the Gaming settings page.
const PartySettingsEntry kCallTimeSettingsEntry = PartySettingsEntry(
  id: 'party-call-time',
  title: _title,
  searchTerms: <PartySettingsText>[
    _shownTerm,
    _breakTerm,
    _breakDescriptionTerm,
    _keywords,
  ],
  settings: <PartySetting<Object?>>[kCallTimeShown, kBreakReminder],
  builder: callTimeSettingsRows,
);
