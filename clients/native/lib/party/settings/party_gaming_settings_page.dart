import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/wide_settings_content_layout.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// The Gaming settings page: every registered section visible on this
/// device, in registry order, then the reset action.
///
/// Built from the same section, row and spacing widgets as the upstream
/// settings pages, so it reads as one of them.
class PartyGamingSettingsPage extends ConsumerWidget {
  const PartyGamingSettingsPage({super.key, this.scrollController});

  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select(
        (InstanceRuntimeConfig config) => config.productName,
      ),
    );
    final List<({PartySettingsEntry entry, List<Widget> rows})> sections =
        <({PartySettingsEntry entry, List<Widget> rows})>[
          for (final PartySettingsEntry entry
              in visiblePartyGamingSettingsEntries())
            (entry: entry, rows: entry.builder(context, ref)),
        ].where((section) => section.rows.isNotEmpty).toList(growable: false);
    final List<PartySetting<Object?>> settings = allPartyGamingSettings;

    return SingleChildScrollView(
      controller: scrollController,
      padding: settingsScrollPadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Sections are hidden through PartySettingsEntry.isAvailable, which
          // also removes the page from navigation; this line only covers a
          // section whose builder returned no rows, so the page is never a
          // blank pane.
          if (sections.isEmpty)
            Text(
              l10n.partySettingsGamingEmpty,
              style: context.textStyles.bodyMedium.copyWith(
                color: context.colors.textPrimaryMuted,
              ),
            ),
          for (int i = 0; i < sections.length; i++)
            PartySettingsSectionScope(
              entry: sections[i].entry,
              child: FluxerSettingsSection(
                sectionId: sections[i].entry.id,
                title: sections[i].entry.title(l10n, productName),
                description: sections[i].entry.description?.call(
                  l10n,
                  productName,
                ),
                isFirst: i == 0,
                children: groupPartySettingsRows(context, sections[i].rows),
              ),
            ),
          if (settings.isNotEmpty)
            PartySettingsResetSection(settings: settings),
        ],
      ),
    );
  }
}

/// Returns [settings] to their defaults after a confirmation. The page passes
/// every registered Gaming setting, including those of sections hidden on
/// this device or empty right now. The button is disabled while every one of
/// them already has its default value, so its state tells the user whether
/// anything would change.
class PartySettingsResetSection extends ConsumerWidget {
  const PartySettingsResetSection({required this.settings, super.key});

  final List<PartySetting<Object?>> settings;

  Future<void> _confirmReset(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerConfirmModal.show(
      context,
      title: l10n.partySettingsResetConfirmTitle,
      description: l10n.partySettingsResetConfirmDescription,
      confirmLabel: l10n.partySettingsResetConfirmAction,
      isDanger: true,
      onConfirm: () => resetPartySettings(ref.read, settings),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select(
        (InstanceRuntimeConfig config) => config.productName,
      ),
    );
    final bool anyChanged = settings.any(
      (PartySetting<Object?> setting) =>
          !setting.isDefault(ref.watch(partySettingProvider(setting))),
    );
    return FluxerSettingsSection(
      title: l10n.partySettingsResetSectionTitle,
      description: l10n.partySettingsResetSectionDescription(productName),
      children: <Widget>[
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: FluxerButton.secondary(
            size: FluxerButtonSize.compact,
            fitContent: true,
            label: l10n.partySettingsResetButton,
            onPressed: anyChanged
                ? () => unawaited(_confirmReset(context, ref))
                : null,
          ),
        ),
      ],
    );
  }
}
