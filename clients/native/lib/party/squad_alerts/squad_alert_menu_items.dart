import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/scope.dart';
import 'package:fluxer_app/features/profile/utils/user_menu_state.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_settings.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_text.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';
import 'package:fluxer_app/shared/utils/display_name.dart';

bool get _onDesktop =>
    currentPartySettingsPlatform == PartySettingsPlatform.desktop;

/// "Alert me when they join voice" in a person's menu, ticked while they are
/// watched. Only offered for friends; someone already watched always gets it,
/// so they can be taken off the list again. Null when it does not apply.
Widget? buildSquadAlertUserItem(UserMenuScope scope) {
  if (!_onDesktop) {
    return null;
  }
  final UserMenuState state = scope.state;
  final String userId = state.userId;
  final bool watched = scope.ref
      .read(squadWatchListProvider)
      .watchesPerson(userId);
  final bool canAdd =
      !state.isSelf &&
      !state.target.isBot &&
      !state.isRestricted &&
      state.friendStatus == FriendStatus.accepted;
  if (!watched && !canAdd) {
    return null;
  }
  // The menu's row can be gone by the time the item is pressed; the container
  // outlives it.
  final ProviderContainer container = scope.ref.container;
  final String name = resolveDisplayName(
    friendNickname: state.relationship?.nickname,
    globalName: state.user.globalName,
    username: state.user.username,
  );
  return FluxerMenuCheckboxItem(
    label: scope.l10n.partySquadAlertMenuPerson,
    isChecked: watched,
    onPressed: () {
      scope.close();
      _toggle(
        container,
        watched: watched,
        add: SquadWatchAddPerson(
          SquadWatchedPerson(userId: userId, name: name),
        ),
        remove: SquadWatchRemovePerson(userId),
        addedText: (FluxerLocalizations l10n, {required bool switchedOn}) =>
            switchedOn
            ? l10n.partySquadAlertAddedPersonSwitchedOn(_person(l10n, name))
            : l10n.partySquadAlertAddedPerson(_person(l10n, name)),
        removedText: (FluxerLocalizations l10n) =>
            l10n.partySquadAlertRemovedPerson(_person(l10n, name)),
      );
    },
  );
}

/// "Alert me when someone joins" for a voice channel's right-click menu, with
/// the divider before it. Empty for any other channel and off desktop.
List<Widget> squadAlertChannelMenuItems(
  WidgetRef ref, {
  required Channel channel,
  required Guild guild,
  required VoidCallback close,
}) {
  if (!_onDesktop || channel.type != ChannelType.guildVoice) {
    return const <Widget>[];
  }
  final ProviderContainer container = ref.container;
  final bool watched = container
      .read(squadWatchListProvider)
      .watchesChannel(channel.id);
  return <Widget>[
    const FluxerMenuDivider(),
    FluxerMenuCheckboxItem(
      label: container
          .read(appLocalizationsProvider)
          .partySquadAlertMenuChannel,
      isChecked: watched,
      onPressed: () {
        close();
        _toggle(
          container,
          watched: watched,
          add: SquadWatchAddChannel(
            SquadWatchedChannel(
              guildId: channel.guildId,
              channelId: channel.id,
              name: channel.name,
              guildName: guild.name,
            ),
          ),
          remove: SquadWatchRemoveChannel(channel.id),
          addedText: (FluxerLocalizations l10n, {required bool switchedOn}) =>
              switchedOn
              ? l10n.partySquadAlertAddedChannelSwitchedOn(
                  _channel(l10n, channel.name),
                )
              : l10n.partySquadAlertAddedChannel(_channel(l10n, channel.name)),
          removedText: (FluxerLocalizations l10n) =>
              l10n.partySquadAlertRemovedChannel(_channel(l10n, channel.name)),
        );
      },
    ),
  ];
}

String _person(FluxerLocalizations l10n, String raw) {
  final String name = cleanSquadName(raw, max: kSquadPersonNameMax);
  return name.isEmpty ? l10n.partySquadAlertUnknownPerson : name;
}

String _channel(FluxerLocalizations l10n, String raw) {
  final String name = cleanSquadName(raw, max: kSquadPlaceNameMax);
  return name.isEmpty ? l10n.partySquadAlertUnknownChannel : name;
}

/// Adds or removes, and says what happened. Adding while the feature is off
/// turns it on, because the player just asked for an alert; removing never
/// touches the switch.
void _toggle(
  ProviderContainer container, {
  required bool watched,
  required SquadWatchEdit add,
  required SquadWatchEdit remove,
  required String Function(FluxerLocalizations l10n, {required bool switchedOn})
  addedText,
  required String Function(FluxerLocalizations l10n) removedText,
}) {
  final FluxerLocalizations l10n = container.read(appLocalizationsProvider);
  final SquadWatchRejection? rejection = container
      .read(squadWatchListProvider.notifier)
      .edit(watched ? remove : add);
  final String message;
  if (rejection != null) {
    message = squadWatchRejectionText(l10n, rejection);
  } else if (watched) {
    message = removedText(l10n);
  } else {
    final bool switchedOn = !container.read(
      partySettingProvider(kSquadAlertsEnabled),
    );
    if (switchedOn) {
      container
          .read(partySettingProvider(kSquadAlertsEnabled).notifier)
          .set(true);
    }
    message = addedText(l10n, switchedOn: switchedOn);
  }
  container
      .read(toastProvider.notifier)
      .show(
        FluxerToast(
          message: message,
          variant: rejection == null
              ? FluxerToastVariant.success
              : FluxerToastVariant.warning,
        ),
      );
}
