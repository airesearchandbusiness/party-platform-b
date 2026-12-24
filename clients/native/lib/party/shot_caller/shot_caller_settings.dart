import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_rules.dart';
import 'package:fluxer_app/party/shot_caller/shot_callers_provider.dart';

/// Whether the voice menu offers "Shot caller". On adds one menu item and
/// changes no sound until someone is marked.
const PartyBoolSetting kPartyShotCaller = PartyBoolSetting(
  'party_shot_caller',
  defaultValue: true,
);

/// How loud everyone else stays while a shot caller talks, in percent of
/// their own volume. Starts at 5 so nobody is silenced by accident.
const PartyIntSetting kPartyShotCallerOthersPercent = PartyIntSetting(
  'party_shot_caller_others_percent',
  defaultValue: 30,
  min: 5,
  max: 80,
);

/// How soon the others come back after the shot caller's last word.
enum ShotCallerReturn {
  quick(Duration(milliseconds: 300)),
  normal(Duration(milliseconds: 800)),
  slow(Duration(milliseconds: 1500));

  const ShotCallerReturn(this.hold);

  /// How long the others stay down after the last word.
  final Duration hold;
}

const PartyEnumSetting<ShotCallerReturn> kPartyShotCallerReturn =
    PartyEnumSetting<ShotCallerReturn>(
      'party_shot_caller_return',
      values: ShotCallerReturn.values,
      defaultValue: ShotCallerReturn.normal,
    );

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyShotCallerSectionTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyShotCallerSectionDescription;
String _switchTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyShotCallerSwitchLabel;
String _othersTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyShotCallerOthersLabel;
String _returnTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyShotCallerReturnLabel;
String _keywords(FluxerLocalizations l10n, String productName) =>
    l10n.partyShotCallerKeywords;

/// The rows of the "Shot caller" section.
List<Widget> shotCallerSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final bool enabled = ref.watch(partySettingProvider(kPartyShotCaller));
  final int marked = ref.watch(
    partyShotCallersProvider.select(
      (ShotCallerMarks m) => m.isActive ? m.userIds.length : 0,
    ),
  );
  return <Widget>[
    PartySwitchSetting(
      setting: kPartyShotCaller,
      label: l10n.partyShotCallerSwitchLabel,
      description: l10n.partyShotCallerSwitchDescription,
    ),
    PartySliderSetting<int>(
      setting: kPartyShotCallerOthersPercent,
      label: l10n.partyShotCallerOthersLabel,
      description: l10n.partyShotCallerOthersDescription,
      formatValue: l10n.partyShotCallerPercent,
      step: 5,
      enabled: enabled,
    ),
    PartyChoiceSetting<ShotCallerReturn>(
      setting: kPartyShotCallerReturn,
      label: l10n.partyShotCallerReturnLabel,
      enabled: enabled,
      options: <FluxerRadioItem<ShotCallerReturn>>[
        FluxerRadioItem<ShotCallerReturn>(
          value: ShotCallerReturn.quick,
          label: l10n.partyShotCallerReturnQuick,
        ),
        FluxerRadioItem<ShotCallerReturn>(
          value: ShotCallerReturn.normal,
          label: l10n.partyShotCallerReturnNormal,
        ),
        FluxerRadioItem<ShotCallerReturn>(
          value: ShotCallerReturn.slow,
          label: l10n.partyShotCallerReturnSlow,
        ),
      ],
    ),
    if (marked > 0) _MarkedRow(count: marked),
  ];
}

class _MarkedRow extends ConsumerWidget {
  const _MarkedRow({required this.count});

  final int count;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    // A wrap, so the button moves below the text where both do not fit.
    return Wrap(
      spacing: context.layout.s3,
      runSpacing: context.layout.s2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: <Widget>[
        Text(
          l10n.partyShotCallerMarkedCount(count),
          style: context.textStyles.bodySmall.copyWith(
            color: context.colors.textPrimary,
          ),
        ),
        FluxerButton.secondary(
          label: l10n.partyShotCallerClear,
          semanticLabel: l10n.partyShotCallerClearLabel,
          fitContent: true,
          onPressed: () => ref.read(partyShotCallersProvider.notifier).clear(),
        ),
      ],
    );
  }
}

/// The "Shot caller" section of the Gaming settings page.
const PartySettingsEntry kPartyShotCallerSettingsEntry = PartySettingsEntry(
  id: 'party-shot-caller',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[
    _switchTerm,
    _othersTerm,
    _returnTerm,
    _keywords,
  ],
  settings: <PartySetting<Object?>>[
    kPartyShotCaller,
    kPartyShotCallerOthersPercent,
    kPartyShotCallerReturn,
  ],
  builder: shotCallerSettingsRows,
);
