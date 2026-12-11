import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';

/// The Readability section of the Gaming settings page.
const PartySettingsEntry kPartyReadabilitySettingsEntry = PartySettingsEntry(
  id: 'party-readability',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[
    _contrastLabel,
    _softerTextLabel,
    _legibleNamesLabel,
    _shapeCuesLabel,
  ],
  settings: <PartySetting<Object?>>[
    kPartyContrastLevel,
    kPartySofterText,
    kPartyLegibleNameColours,
    kPartyShapeCues,
  ],
  builder: partyReadabilityRows,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyReadabilityTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyReadabilityDescription;
String _contrastLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyReadabilityContrastLabel;
String _softerTextLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyReadabilitySofterTextLabel;
String _legibleNamesLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyReadabilityLegibleNamesLabel;
String _shapeCuesLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyReadabilityShapeCuesLabel;

/// The rows of [kPartyReadabilitySettingsEntry].
List<Widget> partyReadabilityRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    PartyChoiceSetting<PartyContrastLevel>(
      setting: kPartyContrastLevel,
      label: l10n.partyReadabilityContrastLabel,
      options: <FluxerRadioItem<PartyContrastLevel>>[
        FluxerRadioItem<PartyContrastLevel>(
          value: PartyContrastLevel.standard,
          label: l10n.partyReadabilityContrastStandard,
          description: l10n.partyReadabilityContrastStandardDescription,
        ),
        FluxerRadioItem<PartyContrastLevel>(
          value: PartyContrastLevel.high,
          label: l10n.partyReadabilityContrastHigh,
          description: l10n.partyReadabilityContrastHighDescription,
        ),
        FluxerRadioItem<PartyContrastLevel>(
          value: PartyContrastLevel.asDesigned,
          label: l10n.partyReadabilityContrastAsDesigned,
          description: l10n.partyReadabilityContrastAsDesignedDescription,
        ),
      ],
    ),
    PartySwitchSetting(
      setting: kPartySofterText,
      label: l10n.partyReadabilitySofterTextLabel,
      description: l10n.partyReadabilitySofterTextDescription,
    ),
    PartySwitchSetting(
      setting: kPartyLegibleNameColours,
      label: l10n.partyReadabilityLegibleNamesLabel,
      description: l10n.partyReadabilityLegibleNamesDescription,
    ),
    PartySwitchSetting(
      setting: kPartyShapeCues,
      label: l10n.partyReadabilityShapeCuesLabel,
      description: l10n.partyReadabilityShapeCuesDescription,
    ),
    const PartyReadabilityNote(),
  ];
}

/// The closing note of the Readability section: says that Party adjusts the
/// theme, and, while the system asks for high contrast, that Standard
/// currently behaves like High (so the stronger colours are not a mystery).
class PartyReadabilityNote extends ConsumerWidget {
  const PartyReadabilityNote({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final bool osHighContrast =
        MediaQuery.maybeHighContrastOf(context) ?? false;
    final bool standard =
        ref.watch(partySettingProvider(kPartyContrastLevel)) ==
        PartyContrastLevel.standard;
    final TextStyle style = context.textStyles.bodySmall.copyWith(
      color: context.colors.textPrimaryMuted,
    );
    return Padding(
      padding: EdgeInsets.only(top: context.layout.s2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(l10n.partyReadabilityNote(productName), style: style),
          if (osHighContrast && standard) ...<Widget>[
            SizedBox(height: context.layout.s1),
            Text(l10n.partyReadabilitySystemHighContrastNote, style: style),
          ],
        ],
      ),
    );
  }
}
