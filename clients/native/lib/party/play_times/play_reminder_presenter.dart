import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/deep_links/deep_link_handler.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/notification/ids.dart';
import 'package:fluxer_app/core/push/notification/path_resolver.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_sfx_playback.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/play_times/play_reminder.dart';
import 'package:fluxer_app/party/play_times/play_time_labels.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';

/// How long a reminder stays on screen inside Party.
const Duration kPlayReminderToastDuration = Duration(seconds: 10);

/// Lines a notification for several sessions lists at most.
const int _kNotificationLines = 3;

/// Opens a reminder's message by its route, the way a notification click
/// does; tests replace it.
final Provider<void Function(String path)> playReminderOpenPathProvider =
    Provider<void Function(String path)>(
      (Ref ref) =>
          (String path) =>
              ref.read(deepLinkHandlerProvider.notifier).handlePath(path),
      name: 'playReminderOpenPath',
    );

/// What a system notification for [reminder] carries, so that pressing it
/// opens the message, in the right account.
Map<String, String> playReminderPayload(
  PlayReminder reminder, {
  required String? userId,
}) => <String, String>{
  'channel_id': reminder.channelId,
  'message_id': reminder.messageId,
  'target_user_id': ?userId,
  'guild_id': ?reminder.guildId,
};

/// The route to the message [reminder] was set on.
String? playReminderPath(PlayReminder reminder) =>
    resolvePushNotificationPath(playReminderPayload(reminder, userId: null));

/// The notification id of a reminder, or of several shown as one.
int playReminderNotificationId(List<PlayReminder> due) =>
    pushMessageNotificationId('party-play-reminder:${due.first.id}');

/// Shows reminders. Every list is not empty and starts with the earliest.
abstract interface class PlayReminderPresenter {
  /// Shows one silent system notification. Whether it was shown.
  Future<bool> notify(
    List<PlayReminder> due, {
    required int nowUnix,
    required bool redacted,
  });

  /// Plays the reminder sound once, under the player's sound settings.
  void playSound();

  /// Says it inside Party, with a way to the message.
  void showInApp(List<PlayReminder> due, {required int nowUnix});

  /// Says that [missed] could not be shown in time, with a way to the
  /// message: they leave the list of reminders with this.
  void showMissed(List<PlayReminder> missed);

  /// Takes a system notification back.
  Future<void> cancel(int notificationId);
}

final Provider<PlayReminderPresenter> playReminderPresenterProvider =
    Provider<PlayReminderPresenter>(
      _SystemPlayReminderPresenter.new,
      name: 'playReminderPresenter',
    );

class _SystemPlayReminderPresenter implements PlayReminderPresenter {
  _SystemPlayReminderPresenter(this._ref);

  final Ref _ref;

  FluxerLocalizations get _l10n => _ref.read(appLocalizationsProvider);

  bool get _hidesNames =>
      _ref.read(streamerModeProvider).shouldHidePersonalInformation;

  String _title(List<PlayReminder> due, int nowUnix) => due.length == 1
      ? playReminderDueText(
          _l10n,
          targetUnix: due.first.targetUnix,
          nowUnix: nowUnix,
        )
      : _l10n.partyReminderSeveral(due.length);

  @override
  Future<bool> notify(
    List<PlayReminder> due, {
    required int nowUnix,
    required bool redacted,
  }) {
    final FluxerLocalizations l10n = _l10n;
    final PlayTimeLabels labels = PlayTimeLabels(
      l10n: l10n,
      use12Hour: _ref.read(use12HourTimeFormatProvider),
      offsetAt: _ref.read(playTimeOffsetProvider),
    );
    final bool hidesNames = redacted || _hidesNames;
    String line(PlayReminder reminder) {
      final String time = labels.clock(reminder.targetUnix);
      return hidesNames || reminder.channelLabel.isEmpty
          ? time
          : l10n.partyReminderNotificationBody(time, reminder.channelLabel);
    }

    return LocalPushNotifications().showDesktopMessage(
      id: playReminderNotificationId(due),
      title: _title(due, nowUnix),
      // Two sessions at the same time in the same place need one line.
      body: due.map(line).toSet().take(_kNotificationLines).join('\n'),
      payload: playReminderPayload(
        due.first,
        userId: accountUserIdOrNull(_ref),
      ),
    );
  }

  @override
  void playSound() {
    unawaited(
      playFluxerSoundEffect(
        prefs: _ref.read(soundPreferencesProvider),
        sfx: _ref.read(fluxerSfxProvider),
        clip: FluxerSfxClip.mention,
        notificationsEnabled: _ref
            .read(notificationPreferencesProvider)
            .notificationsEnabled,
      ).catchError((Object e, StackTrace st) {
        talker.error('[Party] Reminder sound failed: $e', e, st);
      }),
    );
  }

  @override
  void showInApp(List<PlayReminder> due, {required int nowUnix}) {
    final FluxerLocalizations l10n = _l10n;
    final String title = _title(due, nowUnix);
    final String channel = due.first.channelLabel;
    _say(
      due.length > 1 || channel.isEmpty || _hidesNames
          ? title
          : l10n.partyReminderDueInChannel(title, channel),
      opens: due.first,
    );
  }

  @override
  void showMissed(List<PlayReminder> missed) =>
      _say(_l10n.partyReminderMissed(missed.length), opens: missed.first);

  void _say(String message, {required PlayReminder opens}) {
    final String? path = playReminderPath(opens);
    _ref
        .read(toastProvider.notifier)
        .show(
          FluxerToast(
            message: message,
            duration: kPlayReminderToastDuration,
            action: path == null
                ? null
                : FluxerToastAction(
                    label: _l10n.partyReminderShowMessage,
                    onPressed: () =>
                        _ref.read(playReminderOpenPathProvider)(path),
                  ),
          ),
        );
  }

  @override
  Future<void> cancel(int notificationId) =>
      LocalPushNotifications().cancelIds(<int>[notificationId]);
}
