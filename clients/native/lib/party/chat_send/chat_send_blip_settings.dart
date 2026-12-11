import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Whether a message that failed on a connection error, while the gateway
/// still reads connected, is resent quietly (same nonce, up to three times)
/// and, if it still fails, ends with a toast instead of the error dialog.
/// On by default (a Party choice); off gives upstream's behaviour. A new
/// key: no migration, an absent row reads as the default.
const PartyBoolSetting kPartyChatSendBlipRetry = PartyBoolSetting(
  'party_chat_send_blip_retry',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyChatSendBlipSectionTitle;
String _label(FluxerLocalizations l10n, String productName) =>
    l10n.partyChatSendBlipSwitchLabel;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyChatSendBlipSwitchDescription(productName);

/// The rows of the Sending messages section: one switch.
List<Widget> partyChatSendBlipSettingsRows(
  BuildContext context,
  WidgetRef ref,
) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String productName = ref.watch(
    instanceRuntimeConfigProvider.select((config) => config.productName),
  );
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyChatSendBlipRetry,
      label: l10n.partyChatSendBlipSwitchLabel,
      description: l10n.partyChatSendBlipSwitchDescription(productName),
    ),
  ];
}

/// The Sending messages section of the Gaming settings page. On both
/// platforms: a phone moving between Wi-Fi and mobile data blips too.
const PartySettingsEntry kPartyChatSendBlipSettingsEntry = PartySettingsEntry(
  id: 'party-chat-send-blips',
  title: _title,
  searchTerms: <PartySettingsText>[_label, _description],
  settings: <PartySetting<Object?>>[kPartyChatSendBlipRetry],
  builder: partyChatSendBlipSettingsRows,
);
