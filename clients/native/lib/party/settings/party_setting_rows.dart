import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart'
    show isMobileLayout;
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Marks the rows below it as belonging to [entry]. The Gaming page puts one
/// around each section; in debug builds each Party row checks that its
/// setting is listed in [PartySettingsEntry.settings], so the reset action
/// covers everything the page shows.
class PartySettingsSectionScope extends InheritedWidget {
  const PartySettingsSectionScope({
    required this.entry,
    required super.child,
    super.key,
  });

  final PartySettingsEntry entry;

  @override
  bool updateShouldNotify(PartySettingsSectionScope oldWidget) =>
      !identical(entry, oldWidget.entry);
}

/// Debug check used by the Party rows; always true outside a section scope.
bool _debugCheckSettingListed(
  BuildContext context,
  PartySetting<Object?> setting,
) {
  final PartySettingsSectionScope? scope = context
      .getInheritedWidgetOfExactType<PartySettingsSectionScope>();
  if (scope == null ||
      scope.entry.settings.any(
        (PartySetting<Object?> listed) => listed.name == setting.name,
      )) {
    return true;
  }
  throw FlutterError(
    'Party setting "${setting.name}" is shown in Gaming section '
    '"${scope.entry.id}" but is not listed in its settings.\n'
    'Add it to the PartySettingsEntry settings list so the reset action '
    'covers it.',
  );
}

/// A Party row that may share a rounded card with its neighbours on phones,
/// the way upstream switch and select rows do.
abstract interface class PartySettingsGroupableRow {
  bool get groupsAsMenuRow;
}

/// Groups runs of menu rows into one card on phones, as upstream settings
/// pages look; returns [rows] unchanged on wider layouts.
List<Widget> groupPartySettingsRows(BuildContext context, List<Widget> rows) {
  if (!isMobileLayout(context)) {
    return rows;
  }
  final List<Widget> result = <Widget>[];
  List<Widget> run = <Widget>[];
  void flush() {
    if (run.isNotEmpty) {
      result.add(FluxerMenuGroup(children: run));
      run = <Widget>[];
    }
  }

  for (final Widget row in rows) {
    if (_isMenuRow(row)) {
      run.add(row);
    } else {
      flush();
      result.add(row);
    }
  }
  flush();
  return result;
}

bool _isMenuRow(Widget row) => switch (row) {
  PartySettingsGroupableRow(:final bool groupsAsMenuRow) => groupsAsMenuRow,
  FluxerSettingsSwitchItem() ||
  FluxerSettingsConfigureRow() ||
  FluxerSettingsCompactSelectRow<Object?>() ||
  FluxerSettingsAccessoryRow() ||
  FluxerSwitchGroupItem() ||
  FluxerBottomSheetMenuItem() ||
  FluxerBottomSheetSubmenuItem() => true,
  _ => false,
};

/// An on/off row bound to a [PartyBoolSetting].
///
/// Screen readers hear the label, the description and the on/off state.
class PartySwitchSetting extends ConsumerWidget
    implements PartySettingsGroupableRow {
  const PartySwitchSetting({
    required this.setting,
    required this.label,
    this.description,
    this.enabled = true,
    super.key,
  });

  final PartyBoolSetting setting;
  final String label;
  final String? description;
  final bool enabled;

  @override
  bool get groupsAsMenuRow => true;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    assert(
      _debugCheckSettingListed(context, setting),
      'Setting not listed in its Gaming section.',
    );
    final bool value = ref.watch(partySettingProvider(setting));
    return FluxerSettingsSwitchItem(
      label: label,
      description: description,
      value: value,
      enabled: enabled,
      onChanged: (bool next) =>
          ref.read(partySettingProvider(setting).notifier).set(next),
    );
  }
}

/// A choice between a few options, bound to any [PartySetting] (usually a
/// [PartyEnumSetting]).
///
/// By default every option stays visible as a radio list, which suits two
/// to four options: the current choice is readable at a glance and any
/// other is one tap away. Set [compact] for longer lists; that shows the
/// upstream select row instead. Screen readers hear the label, each option
/// and which one is selected.
class PartyChoiceSetting<T> extends ConsumerWidget
    implements PartySettingsGroupableRow {
  const PartyChoiceSetting({
    required this.setting,
    required this.label,
    required this.options,
    this.description,
    this.enabled = true,
    this.compact = false,
    super.key,
  });

  final PartySetting<T> setting;
  final String label;
  final String? description;
  final List<FluxerRadioItem<T>> options;
  final bool enabled;
  final bool compact;

  @override
  bool get groupsAsMenuRow => compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    assert(
      _debugCheckSettingListed(context, setting),
      'Setting not listed in its Gaming section.',
    );
    final T value = ref.watch(partySettingProvider(setting));
    void select(T next) =>
        ref.read(partySettingProvider(setting).notifier).set(next);

    if (compact) {
      return FluxerSettingsCompactSelectRow<T>(
        label: label,
        description: description,
        value: value,
        enabled: enabled,
        items: <FluxerSelectItem<T>>[
          for (final FluxerRadioItem<T> option in options)
            FluxerSelectItem<T>(
              value: option.value,
              label: option.label,
              description: option.description,
              enabled: option.enabled,
            ),
        ],
        onChanged: select,
      );
    }
    return FluxerSettingsSubsection(
      title: label,
      description: description,
      children: <Widget>[
        Semantics(
          container: true,
          label: label,
          child: FluxerRadioGroup<T>(
            value: value,
            onChanged: select,
            items: <FluxerRadioItem<T>>[
              for (final FluxerRadioItem<T> option in options)
                FluxerRadioItem<T>(
                  value: option.value,
                  label: option.label,
                  description: option.description,
                  labelColor: option.labelColor,
                  leading: option.leading,
                  enabled: enabled && option.enabled,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// A stepped slider with the current value printed beside its label, bound
/// to a [PartyIntSetting] or [PartyDoubleSetting].
///
/// The slider snaps to stops from `min` to `max` every [step] (1 for whole
/// numbers; required for decimals). Keep it to about twenty stops. Labels
/// under the track show [labelledStops], by default the minimum, the
/// default (in the positive colour) and the maximum. Arrow keys and screen
/// reader gestures move one stop; screen readers hear the label and the
/// value as [formatValue] writes it.
class PartySliderSetting<T extends num> extends ConsumerWidget {
  const PartySliderSetting({
    required this.setting,
    required this.label,
    required this.formatValue,
    this.description,
    this.step,
    this.labelledStops,
    this.enabled = true,
    super.key,
  });

  final PartyNumberSetting<T> setting;
  final String label;
  final String? description;
  // Typed so callers format an int or a double without casting; the widget
  // is never used through a wider type argument.
  // ignore: unsafe_variance
  final String Function(T value) formatValue;
  final T? step;
  final List<T>? labelledStops;
  final bool enabled;

  List<T> _stops() {
    final num stepSize = step ?? 1;
    assert(stepSize > 0, 'PartySliderSetting needs a positive step.');
    final num span = setting.max - setting.min;
    final int count = stepSize <= 0 ? 0 : (span / stepSize + 1e-9).floor();
    final List<T> stops = <T>[
      for (int i = 0; i <= count; i++)
        setting.coerce(setting.min + stepSize * i),
    ];
    if (stops.isEmpty || stops.last < setting.max) {
      stops.add(setting.max);
    }
    return stops;
  }

  static int _closestIndex<T extends num>(List<T> stops, T value) {
    int best = 0;
    for (int i = 1; i < stops.length; i++) {
      if ((stops[i] - value).abs() < (stops[best] - value).abs()) {
        best = i;
      }
    }
    return best;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    assert(
      _debugCheckSettingListed(context, setting),
      'Setting not listed in its Gaming section.',
    );
    final T value = ref.watch(partySettingProvider(setting));
    final List<T> stops = _stops();
    final int valueIndex = _closestIndex(stops, value);
    final int defaultIndex = _closestIndex(stops, setting.defaultValue);
    final List<T> labelled =
        labelledStops ?? <T>[setting.min, stops[defaultIndex], setting.max];
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    final TextStyle headerStyle = textStyles.label.copyWith(
      color: colors.textSecondary,
      fontWeight: FontWeight.bold,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        ExcludeSemantics(
          child: Row(
            children: <Widget>[
              Expanded(child: Text(label, style: headerStyle)),
              SizedBox(width: layout.s2),
              Text(
                formatValue(value),
                style: headerStyle.copyWith(
                  color: colors.textPrimary,
                  fontFeatures: const <FontFeature>[
                    FontFeature.tabularFigures(),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (description case final String text) ...<Widget>[
          SizedBox(height: layout.s1),
          Text(
            text,
            style: textStyles.bodySmall.copyWith(
              color: colors.textPrimaryMuted,
            ),
          ),
        ],
        SizedBox(height: layout.s2),
        FluxerSlider(
          defaultValue: valueIndex.toDouble(),
          value: valueIndex.toDouble(),
          factoryDefaultValue: defaultIndex.toDouble(),
          maxValue: (stops.length - 1).toDouble(),
          markers: <double>[
            for (int i = 0; i < stops.length; i++) i.toDouble(),
          ],
          equidistant: true,
          stickToMarkers: true,
          disabled: !enabled,
          markerPosition: FluxerSliderMarkerPosition.below,
          markerLabelWidth: 40,
          // The labels need more room when the player's text is larger.
          markerAreaHeight: math.max(
            26,
            MediaQuery.textScalerOf(context).scale(26),
          ),
          shrinkMarkerLabels: false,
          semanticLabel: label,
          semanticValue: (double index) => formatValue(stops[index.round()]),
          onMarkerRender: (double index) {
            final int i = index.round();
            if (!labelled.contains(stops[i])) {
              return const SizedBox.shrink();
            }
            return Text(
              formatValue(stops[i]),
              style: textStyles.smallText.copyWith(
                color: i == defaultIndex
                    ? colors.textPositive
                    : colors.textSecondary,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
            );
          },
          onValueChange: (double index) => ref
              .read(partySettingProvider(setting).notifier)
              .set(stops[index.round()]),
        ),
      ],
    );
  }
}
