import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/now_playing/now_playing_names.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// What to do when the player already has a custom status of their own.
enum NowPlayingExistingStatusMode {
  /// Leave it; show the game only once it is gone (the default).
  keepMine,

  /// Show the game, then put the player's own status back.
  showThenRestore,
}

/// Show the game in front as the custom status. Off by default.
const PartyBoolSetting kNowPlayingEnabled = PartyBoolSetting(
  'party_now_playing_enabled',
  defaultValue: false,
);

/// See [NowPlayingExistingStatusMode].
const PartyEnumSetting<NowPlayingExistingStatusMode> kNowPlayingExistingStatus =
    PartyEnumSetting<NowPlayingExistingStatusMode>(
      'party_now_playing_existing_status',
      values: NowPlayingExistingStatusMode.values,
      defaultValue: NowPlayingExistingStatusMode.keepMine,
    );

/// Lower-case exe names never shown.
const PartyStringListSetting kNowPlayingIgnored = PartyStringListSetting(
  'party_now_playing_ignored',
  defaultValue: kNowPlayingDefaultIgnored,
);

/// "exe=Name" rows: the names the player chose (see [parseRenames]).
const PartyStringListSetting kNowPlayingRenames = PartyStringListSetting(
  'party_now_playing_renames',
  defaultValue: <String>[],
);

/// The full-screen apps seen while the feature is on, most recent first,
/// ignored ones included so they can be shown again (see [recordSeen]).
const PartyStringListSetting kNowPlayingSeen = PartyStringListSetting(
  'party_now_playing_seen',
  defaultValue: <String>[],
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyNowPlayingSectionTitle;
String _switchLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyNowPlayingSwitch;
String _modeLabel(FluxerLocalizations l10n, String productName) =>
    l10n.partyNowPlayingExistingLabel;
String _seenTitle(FluxerLocalizations l10n, String productName) =>
    l10n.partyNowPlayingSeenTitle(productName);

/// Only Windows can tell which game is full screen in front. A top-level
/// function because `isAvailable` cannot read providers.
bool _nowPlayingAvailable() => defaultTargetPlatform == TargetPlatform.windows;

/// The rows of the What I'm playing section.
List<Widget> nowPlayingSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final bool enabled = ref.watch(partySettingProvider(kNowPlayingEnabled));
  return <Widget>[
    PartySwitchSetting(
      setting: kNowPlayingEnabled,
      label: l10n.partyNowPlayingSwitch,
      description: l10n.partyNowPlayingSwitchSubtitle,
    ),
    PartyChoiceSetting<NowPlayingExistingStatusMode>(
      setting: kNowPlayingExistingStatus,
      label: l10n.partyNowPlayingExistingLabel,
      enabled: enabled,
      options: <FluxerRadioItem<NowPlayingExistingStatusMode>>[
        FluxerRadioItem<NowPlayingExistingStatusMode>(
          value: NowPlayingExistingStatusMode.keepMine,
          label: l10n.partyNowPlayingExistingKeepMine,
        ),
        FluxerRadioItem<NowPlayingExistingStatusMode>(
          value: NowPlayingExistingStatusMode.showThenRestore,
          label: l10n.partyNowPlayingExistingRestore,
        ),
      ],
    ),
    const _PrivacyNote(),
    const NowPlayingSeenApps(),
  ];
}

class _PrivacyNote extends StatelessWidget {
  const _PrivacyNote();

  @override
  Widget build(BuildContext context) => Text(
    FluxerLocalizations.of(context).partyNowPlayingPrivacy,
    style: context.textStyles.bodySmall.copyWith(
      color: context.colors.textPrimaryMuted,
    ),
  );
}

/// "Apps Party has seen": each app with its friendly name and exe name, a
/// switch to never show it and a button to rename it; then the reset of
/// the ignored list.
class NowPlayingSeenApps extends ConsumerWidget {
  const NowPlayingSeenApps({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select(
        (InstanceRuntimeConfig config) => config.productName,
      ),
    );
    final List<NowPlayingSeenApp> seen = parseSeen(
      ref.watch(partySettingProvider(kNowPlayingSeen)),
    );
    final List<String> ignored = ref.watch(
      partySettingProvider(kNowPlayingIgnored),
    );
    final Map<String, String> renames = parseRenames(
      ref.watch(partySettingProvider(kNowPlayingRenames)),
    );
    final layout = context.layout;
    return FluxerSettingsSubsection(
      title: l10n.partyNowPlayingSeenTitle(productName),
      children: <Widget>[
        if (seen.isEmpty)
          Text(
            l10n.partyNowPlayingSeenEmpty(productName),
            style: context.textStyles.bodySmall.copyWith(
              color: context.colors.textPrimaryMuted,
            ),
          ),
        for (final NowPlayingSeenApp app in seen)
          _SeenAppRow(
            key: ValueKey<String>('party-now-playing-seen-${app.exe}'),
            app: app,
            name:
                friendlyGameName(
                  exeName: app.exe,
                  productName: app.productName,
                  renames: renames,
                  ignored: const <String>{},
                ) ??
                app.exe,
            hidden: ignored.contains(app.exe),
            renamed: renames.containsKey(app.exe),
          ),
        Padding(
          padding: EdgeInsets.only(top: layout.s2),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: FluxerButton.secondary(
              size: FluxerButtonSize.compact,
              fitContent: true,
              label: l10n.partyNowPlayingResetIgnored,
              onPressed: kNowPlayingIgnored.isDefault(ignored)
                  ? null
                  : () => ref
                        .read(partySettingProvider(kNowPlayingIgnored).notifier)
                        .reset(),
            ),
          ),
        ),
      ],
    );
  }
}

class _SeenAppRow extends ConsumerWidget {
  const _SeenAppRow({
    required this.app,
    required this.name,
    required this.hidden,
    required this.renamed,
    super.key,
  });

  final NowPlayingSeenApp app;
  final String name;
  final bool hidden;
  final bool renamed;

  void _setHidden(WidgetRef ref, {required bool hide}) {
    final PartySettingNotifier<List<String>> notifier = ref.read(
      partySettingProvider(kNowPlayingIgnored).notifier,
    );
    final List<String> current = ref.read(
      partySettingProvider(kNowPlayingIgnored),
    );
    notifier.set(<String>[
      for (final String exe in current)
        if (exe != app.exe) exe,
      if (hide) app.exe,
    ]);
  }

  Future<void> _rename(BuildContext context, WidgetRef ref) async {
    final _RenameResult? result = await FluxerModal.show<_RenameResult>(
      context,
      title: FluxerLocalizations.of(context).partyNowPlayingRenameTitle,
      centered: true,
      builder: (BuildContext dialogContext, VoidCallback close) =>
          _RenameForm(initial: renamed ? name : '', showReset: renamed),
    );
    if (result == null || !context.mounted) {
      return;
    }
    final Map<String, String> renames = parseRenames(
      ref.read(partySettingProvider(kNowPlayingRenames)),
    );
    switch (result) {
      case _RenameSave(:final String name):
        renames[app.exe] = name;
      case _RenameReset():
        renames.remove(app.exe);
    }
    ref
        .read(partySettingProvider(kNowPlayingRenames).notifier)
        .set(formatRenames(renames));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: '$name, ${app.exe}',
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: layout.s1),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ExcludeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    name,
                    style: context.textStyles.bodyMedium.copyWith(
                      color: context.colors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    app.exe,
                    style: context.textStyles.bodySmall.copyWith(
                      color: context.colors.textPrimaryMuted,
                    ),
                  ),
                ],
              ),
            ),
            FluxerSettingsSwitchItem(
              label: l10n.partyNowPlayingHide,
              value: hidden,
              onChanged: (bool next) => _setHidden(ref, hide: next),
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: FluxerButton.secondary(
                size: FluxerButtonSize.compact,
                fitContent: true,
                label: l10n.partyNowPlayingRename,
                onPressed: () => unawaited(_rename(context, ref)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

sealed class _RenameResult {
  const _RenameResult();
}

final class _RenameSave extends _RenameResult {
  const _RenameSave(this.name);

  final String name;
}

final class _RenameReset extends _RenameResult {
  const _RenameReset();
}

/// The rename dialog's body: a labelled field (focused at once), Save
/// (disabled while blank), "Use the app's name" when a rename exists, and
/// Cancel.
class _RenameForm extends StatefulWidget {
  const _RenameForm({required this.initial, required this.showReset});

  final String initial;
  final bool showReset;

  @override
  State<_RenameForm> createState() => _RenameFormState();
}

class _RenameFormState extends State<_RenameForm> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initial,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _cleaned => cleanAppName(_controller.text);

  void _save() {
    final String name = _cleaned;
    if (name.isEmpty) {
      return;
    }
    Navigator.of(context).pop(_RenameSave(name));
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final bool canSave = _cleaned.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        FluxerInput(
          controller: _controller,
          label: l10n.partyNowPlayingRenameTitle,
          autofocus: true,
          maxLength: kNowPlayingNameMaxLength,
          textInputAction: TextInputAction.done,
          onChanged: (String _) => setState(() {}),
          onSubmitted: (String _) => _save(),
        ),
        SizedBox(height: layout.s4),
        Wrap(
          spacing: layout.s2,
          runSpacing: layout.s2,
          alignment: WrapAlignment.end,
          children: <Widget>[
            if (widget.showReset)
              FluxerButton.secondary(
                fitContent: true,
                label: l10n.partyNowPlayingRenameReset,
                onPressed: () =>
                    Navigator.of(context).pop(const _RenameReset()),
              ),
            FluxerButton.secondary(
              fitContent: true,
              label: l10n.cancel,
              onPressed: () => Navigator.of(context).pop(),
            ),
            FluxerButton.primary(
              fitContent: true,
              label: l10n.partyNowPlayingRenameSave,
              onPressed: canSave ? _save : null,
            ),
          ],
        ),
      ],
    );
  }
}

/// The What I'm playing section of the Gaming settings page (Windows).
///
/// The crash record (`party_now_playing_record`) is deliberately not listed:
/// the page's reset action must never wipe it in the middle of a game.
const PartySettingsEntry kNowPlayingSettingsEntry = PartySettingsEntry(
  id: 'party-now-playing',
  title: _title,
  searchTerms: <PartySettingsText>[_switchLabel, _modeLabel, _seenTitle],
  settings: <PartySetting<Object?>>[
    kNowPlayingEnabled,
    kNowPlayingExistingStatus,
    kNowPlayingIgnored,
    kNowPlayingRenames,
    kNowPlayingSeen,
  ],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  isAvailable: _nowPlayingAvailable,
  builder: nowPlayingSettingsRows,
);
