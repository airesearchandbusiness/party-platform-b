import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_link.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_list.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyMessageReminderSectionTitle;
String _menuTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyMessageReminderMenu;
String _afterGameTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyMessageReminderAfterGame;
String _keywords(FluxerLocalizations l10n, String productName) =>
    l10n.partyMessageReminderKeywords;

/// The rows of the Message reminders section. There is no switch: nothing
/// happens until the player asks for a reminder.
List<Widget> messageRemindersSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final TextStyle style = context.textStyles.bodySmall.copyWith(
    color: context.colors.textPrimaryMuted,
  );
  final bool canDetectGames = ref.watch(osQuietProbeProvider) != null;
  return <Widget>[
    Text(
      l10n.partyMessageReminderSectionText(
        ref.watch(
          instanceRuntimeConfigProvider.select((config) => config.productName),
        ),
      ),
      style: style,
    ),
    if (canDetectGames &&
        !ref.watch(partySettingProvider(kGameModeAutoFullScreen)))
      Text(l10n.partyMessageReminderNeedsDetection, style: style),
    const _ShowListButton(),
  ];
}

class _ShowListButton extends ConsumerWidget {
  const _ShowListButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) => Align(
    alignment: AlignmentDirectional.centerStart,
    child: FluxerButton.secondary(
      label: FluxerLocalizations.of(context).partyMessageReminderShowListCount(
        watchMessageReminderCounts(ref).total,
      ),
      fitContent: true,
      onPressed: () => unawaited(showMessageReminderList(context)),
    ),
  );
}

/// The Message reminders section of the Gaming settings page.
const PartySettingsEntry kMessageRemindersSettingsEntry = PartySettingsEntry(
  id: 'party-message-reminders',
  title: _title,
  searchTerms: <PartySettingsText>[_menuTerm, _afterGameTerm, _keywords],
  settings: <PartySetting<Object?>>[],
  platforms: <PartySettingsPlatform>{PartySettingsPlatform.desktop},
  builder: messageRemindersSettingsRows,
);
