import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/notification/ids.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice_route.dart';

/// How long the toast inside Party stays: long enough to notice between two
/// lines of chat and still press Join.
const Duration kSquadAlertToastDuration = Duration(seconds: 10);

/// How long an alert waits at a time for another notice inside Party to go:
/// one toast replaces the other, and the "what waited" line and the reminders
/// stay for ten seconds. It comes sooner when the notice goes sooner.
const Duration kSquadOtherToastWait = Duration(seconds: 11);

/// Payload key: when the alert was made, in milliseconds since the epoch.
const String kSquadIssuedAtKey = 'issued_at_ms';

/// The notification id for [channelId]: a newer alert replaces the older one
/// for the same channel.
int squadAlertNotificationId(String channelId) =>
    pushMessageNotificationId('party_squad:$channelId');

/// The payload of the notification itself. It is an ordinary channel payload,
/// so a click opens the channel through the existing path without joining.
Map<String, String> squadAlertPayload({
  required String guildId,
  required String channelId,
  required String accountUserId,
}) => <String, String>{
  'channel_id': channelId,
  'guild_id': guildId,
  'target_user_id': accountUserId,
};

/// The payload of the Join button. The time lets an old notification be told
/// from a fresh one.
Map<String, String> squadJoinPayload({
  required String guildId,
  required String channelId,
  required String accountUserId,
  required DateTime issuedAt,
}) => <String, String>{
  ...squadAlertPayload(
    guildId: guildId,
    channelId: channelId,
    accountUserId: accountUserId,
  ),
  kPartyNotificationRouteKey: kPartyRouteSquadJoin,
  kSquadIssuedAtKey: '${issuedAt.millisecondsSinceEpoch}',
};

/// One system notification to show.
@immutable
final class SquadDesktopAlert {
  const SquadDesktopAlert({
    required this.guildId,
    required this.channelId,
    required this.accountUserId,
    required this.title,
    required this.body,
    required this.joinLabel,
    required this.issuedAt,
  });

  final String guildId;
  final String channelId;
  final String accountUserId;
  final String title;
  final String body;
  final String joinLabel;
  final DateTime issuedAt;
}

/// Puts alerts on screen and takes them away. The withdraw and hide methods
/// are called while providers are torn down, so an implementation must not
/// read a `ref` in them.
abstract interface class SquadAlertPresenter {
  /// Shows [alert]; false when it could not be shown.
  Future<bool> showDesktop(SquadDesktopAlert alert);

  /// Removes the notification for [channelId], if there is one.
  void withdrawDesktop(String channelId);

  /// Whether a toast that is not from [showInApp] is up inside Party.
  bool get otherToastUp;

  /// Shows one toast inside Party; it replaces the previous one. [onJoin],
  /// when given, adds a [joinLabel] button.
  void showInApp({
    required String message,
    required String joinLabel,
    void Function()? onJoin,
  });

  /// Removes the toast of [showInApp], if it is still up.
  void hideInApp();
}

/// Silent system notifications and the app's own toast. Party's window is
/// never raised or focused and the taskbar never flashes.
class LocalSquadAlertPresenter implements SquadAlertPresenter {
  LocalSquadAlertPresenter({
    required this._toasts,
    this._visibleToast,
    LocalPushNotifications? notifications,
  }) : _notifications = notifications ?? LocalPushNotifications();

  final Toast _toasts;

  /// The toast that is up inside Party, whoever showed it.
  final FluxerToast? Function()? _visibleToast;
  final LocalPushNotifications _notifications;
  FluxerToast? _toast;

  @override
  Future<bool> showDesktop(SquadDesktopAlert alert) =>
      _notifications.showDesktopMessage(
        id: squadAlertNotificationId(alert.channelId),
        title: alert.title,
        body: alert.body,
        payload: squadAlertPayload(
          guildId: alert.guildId,
          channelId: alert.channelId,
          accountUserId: alert.accountUserId,
        ),
        partyAction: (
          label: alert.joinLabel,
          payload: squadJoinPayload(
            guildId: alert.guildId,
            channelId: alert.channelId,
            accountUserId: alert.accountUserId,
            issuedAt: alert.issuedAt,
          ),
        ),
      );

  @override
  void withdrawDesktop(String channelId) {
    unawaited(
      _notifications.cancelIds(<int>[squadAlertNotificationId(channelId)]),
    );
  }

  @override
  bool get otherToastUp {
    final FluxerToast? up = _visibleToast?.call();
    return up != null && !identical(up, _toast);
  }

  @override
  void showInApp({
    required String message,
    required String joinLabel,
    void Function()? onJoin,
  }) {
    final FluxerToast toast = FluxerToast(
      message: message,
      duration: kSquadAlertToastDuration,
      action: onJoin == null
          ? null
          : FluxerToastAction(label: joinLabel, onPressed: onJoin),
    );
    _toast = toast;
    _toasts.show(toast);
  }

  @override
  void hideInApp() {
    final FluxerToast? toast = _toast;
    _toast = null;
    if (toast != null) {
      _toasts.hide(toast);
    }
  }
}

/// How alerts reach the screen. Overridable in tests.
final Provider<SquadAlertPresenter> squadAlertPresenterProvider =
    Provider<SquadAlertPresenter>(
      (Ref ref) => LocalSquadAlertPresenter(
        toasts: ref.read(toastProvider.notifier),
        // Also one that is fading out: another may be about to replace it.
        visibleToast: () => ref.read(toastProvider).firstOrNull?.toast,
      ),
      name: 'squadAlertPresenter',
    );
