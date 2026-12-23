// Where the elevated-keys notice leads: the Gaming settings page, which holds
// the line that explains the block and its fix. Both the in-app toast's
// action and a tap on the Windows notification open it.

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_tap.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_join.dart';

/// Payload key of a Party notification that opens a Party page on tap.
const String kPartyNotificationRouteKey = 'party_route';

/// [kPartyNotificationRouteKey] value: the Gaming settings page.
const String kPartyRouteGamingSettings = 'gaming_settings';

/// [kPartyNotificationRouteKey] value: Join on a squad alert.
const String kPartyRouteSquadJoin = 'squad_join';

/// The payload of the elevated-keys notification.
const Map<String, String> kElevatedNoticePayload = <String, String>{
  kPartyNotificationRouteKey: kPartyRouteGamingSettings,
};

/// Opens Settings > Gaming over whatever is on screen. Tests replace it.
final Provider<void Function()> partyOpenGamingSettingsProvider =
    Provider<void Function()>(
      (Ref ref) => openPartyGamingSettings,
      name: 'partyOpenGamingSettings',
    );

void openPartyGamingSettings() {
  final BuildContext? context = rootNavigatorKey.currentContext;
  if (context == null || !context.mounted) {
    return;
  }
  unawaited(
    UserSettingsModal.show(
      context,
      initialSection: UserSettingsSection.partyGaming,
    ),
  );
}

/// The Party hook in the notification tap handler: opens the page a Party
/// notification names and returns true, or returns false for any other
/// payload, which the upstream handler then routes as before.
bool handlePartyNotificationTap(Ref ref, Map<String, String> payload) {
  switch (payload[kPartyNotificationRouteKey]) {
    case kPartyRouteGamingSettings:
      ref.read(partyOpenGamingSettingsProvider)();
      return true;
    case kPartyRouteSquadJoin:
      return handleSquadJoinTap(ref, payload);
    case kPartyRouteMessageReminder:
      return handleMessageReminderTap(ref, payload);
    default:
      return false;
  }
}
