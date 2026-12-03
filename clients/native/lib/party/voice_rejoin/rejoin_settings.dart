import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/autostart/desktop_autostart.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Rejoin the last voice channel when the desktop app is opened by the
/// player (never when it starts with the computer). Off by default.
const PartyBoolSetting kPartyRejoinOnLaunch = PartyBoolSetting(
  'party_rejoin_voice_on_launch',
  defaultValue: false,
);

/// Whether this launch was the computer starting the app at sign-in;
/// overridden in tests.
final Provider<bool> partyLaunchedAtLoginProvider = Provider<bool>(
  (Ref ref) => DesktopAutostart.launchedAtLogin,
);

/// Whether the rejoin-on-launch check already ran in this process, so it
/// runs at most once per launch however often the user area remounts.
class LaunchRejoinCheckedNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  /// Marks the check as done; returns false when it already was.
  bool claim() {
    if (state) {
      return false;
    }
    state = true;
    return true;
  }
}

final NotifierProvider<LaunchRejoinCheckedNotifier, bool>
partyLaunchRejoinCheckedProvider =
    NotifierProvider<LaunchRejoinCheckedNotifier, bool>(
      LaunchRejoinCheckedNotifier.new,
    );

String _sectionTitle(FluxerLocalizations l10n, String productName) =>
    l10n.partyVoiceRejoinSectionTitle;
String _switchLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyRejoinVoiceOnLaunchLabel(productName);
String _keybindLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyVoiceRejoinKeybindLabel;

List<Widget> _rows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String productName = ref.watch(
    instanceRuntimeConfigProvider.select((config) => config.productName),
  );
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyRejoinOnLaunch,
      label: l10n.partyRejoinVoiceOnLaunchLabel(productName),
      description: l10n.partyRejoinVoiceOnLaunchDescription(productName),
    ),
  ];
}

/// The "Rejoin voice" section of the Gaming settings page (desktop).
const PartySettingsEntry kPartyRejoinVoiceSettingsEntry = PartySettingsEntry(
  id: 'party-rejoin-voice',
  title: _sectionTitle,
  searchTerms: <PartySettingsText>[_switchLabel, _keybindLabel],
  settings: <PartySetting<Object?>>[kPartyRejoinOnLaunch],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  builder: _rows,
);
