import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/shell/utils/shell_popup_navigation.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/play_times/play_reminder.dart';
import 'package:fluxer_app/party/play_times/play_reminder_binding.dart';
import 'package:fluxer_app/party/play_times/play_reminder_presenter.dart';
import 'package:fluxer_app/party/play_times/play_reminder_store.dart';
import 'package:fluxer_app/party/play_times/play_time_labels.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

/// Whether typing a time such as "tonight at 9" offers to insert it as a
/// time everyone sees in their own zone. On by default: it only ever adds a
/// line to press, and nobody would find it otherwise.
const PartyBoolSetting kPlayTimeSuggestions = PartyBoolSetting(
  'party_play_time_suggestions',
  defaultValue: true,
);

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyPlayTimesTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyPlayTimesDescription;
String _suggestionsTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyPlayTimeSuggestionsLabel;
String _remindersTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyReminderListTitle;

/// The rows of the section: on phones the switch and a line that reminders
/// are elsewhere, on the desktop also the reminders that are set.
List<Widget> playTimesSettingsRows(BuildContext context, WidgetRef ref) {
  if (ref.watch(playRemindersSupportedProvider)) {
    return const <Widget>[_PlayTimesSettings()];
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return <Widget>[
    _suggestionsSwitch(l10n),
    Text(
      l10n.partyReminderListDesktopOnly,
      style: context.textStyles.bodySmall.copyWith(
        color: context.colors.textPrimaryMuted,
      ),
    ),
  ];
}

PartySwitchSetting _suggestionsSwitch(FluxerLocalizations l10n) =>
    PartySwitchSetting(
      setting: kPlayTimeSuggestions,
      label: l10n.partyPlayTimeSuggestionsLabel,
      description: l10n.partyPlayTimeSuggestionsDescription,
    );

class _PlayTimesSettings extends ConsumerStatefulWidget {
  const _PlayTimesSettings();

  @override
  ConsumerState<_PlayTimesSettings> createState() => _PlayTimesSettingsState();
}

class _PlayTimesSettingsState extends ConsumerState<_PlayTimesSettings> {
  // Around controls that own their focus; never focused themselves.
  final FocusNode _switchArea = _areaNode();
  final Map<String, FocusNode> _cancelAreas = <String, FocusNode>{};

  static FocusNode _areaNode() =>
      FocusNode(canRequestFocus: false, skipTraversal: true);

  @override
  void dispose() {
    _switchArea.dispose();
    for (final FocusNode node in _cancelAreas.values) {
      node.dispose();
    }
    super.dispose();
  }

  /// Removes [reminder] and keeps the keyboard where it was working: on the
  /// next row, or on the switch above when none is left.
  void _cancel(PlayReminder reminder) {
    final PlayRemindersNotifier store = ref.read(
      playRemindersProvider.notifier,
    );
    final List<String> ids = <String>[
      for (final PlayReminder other in ref.read(playRemindersProvider))
        other.id,
    ];
    final int index = ids.indexOf(reminder.id);
    store.remove(<String>{reminder.id}, userId: store.userId);
    final String? next = index < 0 || ids.length < 2
        ? null
        : ids[index + 1 < ids.length ? index + 1 : index - 1];
    _focusAfterFrame(() => _cancelAreas[next] ?? _switchArea);
  }

  void _cancelAll() {
    final PlayRemindersNotifier store = ref.read(
      playRemindersProvider.notifier,
    );
    store.removeAll(userId: store.userId);
    _focusAfterFrame(() => _switchArea);
  }

  void _focusAfterFrame(FocusNode Function() area) =>
      WidgetsBinding.instance.addPostFrameCallback((Duration _) {
        if (mounted) {
          area().traversalDescendants.firstOrNull?.requestFocus();
        }
      });

  void _open(PlayReminder reminder) {
    final String? path = playReminderPath(reminder);
    if (path != null) {
      // The settings cover the chat the message is in.
      popShellCoveringPages();
      ref.read(playReminderOpenPathProvider)(path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<PlayReminder> reminders = ref.watch(playRemindersProvider);
    final Set<String> ids = <String>{
      for (final PlayReminder reminder in reminders) reminder.id,
    };
    _cancelAreas.removeWhere((String id, FocusNode node) {
      if (ids.contains(id)) {
        return false;
      }
      // Still attached until this build is done.
      WidgetsBinding.instance.addPostFrameCallback(
        (Duration _) => node.dispose(),
      );
      return true;
    });
    final bool hidesNames = ref.watch(
      streamerModeProvider.select(
        (StreamerModeState state) => state.shouldHidePersonalInformation,
      ),
    );
    final PlayTimeLabels labels = PlayTimeLabels(
      l10n: l10n,
      use12Hour: ref.watch(use12HourTimeFormatProvider),
      offsetAt: ref.watch(playTimeOffsetProvider),
    );
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final TextStyle noteStyle = context.textStyles.bodySmall.copyWith(
      color: context.colors.textPrimaryMuted,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: context.layout.s3,
      children: <Widget>[
        Focus(
          focusNode: _switchArea,
          includeSemantics: false,
          child: _suggestionsSwitch(l10n),
        ),
        Semantics(
          header: true,
          child: Text(
            l10n.partyReminderListTitle,
            style: context.textStyles.label.copyWith(
              color: context.colors.textPrimary,
            ),
          ),
        ),
        if (reminders.isEmpty)
          Text(l10n.partyReminderListEmpty, style: noteStyle),
        for (final PlayReminder reminder in reminders)
          _ReminderRow(
            key: ValueKey<String>(reminder.id),
            time: labels.full(reminder.targetUnix),
            place: hidesNames ? '' : reminder.channelLabel,
            cancelArea: _cancelAreas[reminder.id] ??= _areaNode(),
            onShow: () => _open(reminder),
            onCancel: () => _cancel(reminder),
          ),
        if (reminders.length >= 2)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FluxerButton.secondary(
              label: l10n.partyReminderCancelAll,
              size: FluxerButtonSize.small,
              fitContent: true,
              onPressed: _cancelAll,
            ),
          ),
        Text(l10n.partyReminderListNote(productName), style: noteStyle),
      ],
    );
  }
}

class _ReminderRow extends StatelessWidget {
  const _ReminderRow({
    required this.time,
    required this.place,
    required this.cancelArea,
    required this.onShow,
    required this.onCancel,
    super.key,
  });

  final String time;

  /// The channel or person; empty when it is hidden or not known.
  final String place;
  final FocusNode cancelArea;
  final VoidCallback onShow;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: context.layout.s3,
      runSpacing: context.layout.s1,
      children: <Widget>[
        MergeSemantics(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                time,
                style: context.textStyles.bodyMedium.copyWith(
                  color: context.colors.textPrimary,
                ),
              ),
              if (place.isNotEmpty)
                Text(
                  place,
                  style: context.textStyles.bodySmall.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
            ],
          ),
        ),
        Wrap(
          spacing: context.layout.s2,
          runSpacing: context.layout.s1,
          children: <Widget>[
            FluxerButton.secondary(
              label: l10n.partyReminderShowMessage,
              semanticLabel: l10n.partyReminderShowNamed(time),
              size: FluxerButtonSize.small,
              fitContent: true,
              onPressed: onShow,
            ),
            Focus(
              focusNode: cancelArea,
              includeSemantics: false,
              child: FluxerButton.ghost(
                label: l10n.partyReminderCancel,
                semanticLabel: l10n.partyReminderCancelNamed(time),
                size: FluxerButtonSize.small,
                fitContent: true,
                onPressed: onCancel,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// The section of the Gaming settings page about times in messages.
const PartySettingsEntry kPlayTimesSettingsEntry = PartySettingsEntry(
  id: 'party-play-times',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[_suggestionsTerm, _remindersTerm],
  settings: <PartySetting<Object?>>[kPlayTimeSuggestions],
  builder: playTimesSettingsRows,
);
