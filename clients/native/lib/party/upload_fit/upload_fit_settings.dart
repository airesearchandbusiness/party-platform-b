import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Whether Party offers a smaller copy of a picture that is over the upload
/// limit. On by default (a Party choice): it replaces an error with a
/// question and never attaches anything by itself. Off gives upstream's
/// error. A new key: no migration, an absent row reads as the default.
const PartyBoolSetting kPartyUploadFitOffer = PartyBoolSetting(
  'party_upload_fit_offer',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyUploadFitSectionTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyUploadFitSectionDescription;
String _label(FluxerLocalizations l10n, String productName) =>
    l10n.partyUploadFitOfferLabel;
String _hint(FluxerLocalizations l10n, String productName) =>
    l10n.partyUploadFitOfferHint(productName);
String _searchTerms(FluxerLocalizations l10n, String productName) =>
    l10n.partyUploadFitSearchTerms;

/// The rows of the Sharing screenshots section: one switch.
List<Widget> partyUploadFitSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String productName = ref.watch(
    instanceRuntimeConfigProvider.select((config) => config.productName),
  );
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyUploadFitOffer,
      label: l10n.partyUploadFitOfferLabel,
      description: l10n.partyUploadFitOfferHint(productName),
    ),
  ];
}

/// The Sharing screenshots section of the Gaming settings page.
const PartySettingsEntry kPartyUploadFitSettingsEntry = PartySettingsEntry(
  id: 'party-upload-fit',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[_label, _hint, _searchTerms],
  settings: <PartySetting<Object?>>[kPartyUploadFitOffer],
  builder: partyUploadFitSettingsRows,
);
