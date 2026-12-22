import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/chat_fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/play_times/play_reminder.dart';
import 'package:fluxer_app/party/play_times/play_reminder_binding.dart';
import 'package:fluxer_app/party/play_times/play_reminder_store.dart';
import 'package:fluxer_app/party/play_times/play_time_labels.dart';
import 'package:fluxer_app/party/play_times/play_time_token.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';

/// The two menus a message has: the desktop context menu and the sheet.
enum PlayTimeMenuStyle { contextMenu, sheet }

/// Everything a reminder needs besides its time.
typedef _Place = ({
  String channelId,
  String messageId,
  String? guildId,
  String label,
});

/// The reminder item of [message]'s menu, or nothing when the message holds
/// no time that is still ahead.
///
/// [closeMenu] closes the menu; [hostContext] is a context that outlives it,
/// by default the navigator the menu is on.
List<Widget> partyPlayTimeMenuItems({
  required BuildContext context,
  required WidgetRef ref,
  required Message message,
  required MessageActionPermissions permissions,
  required PlayTimeMenuStyle style,
  required VoidCallback closeMenu,
  BuildContext? hostContext,
  String? knownGuildId,
}) {
  if (!ref.watch(playRemindersSupportedProvider) ||
      permissions.isPreviewing ||
      !message.isUserMessage ||
      message.isSending ||
      message.hasFailed) {
    return const <Widget>[];
  }
  final int nowUnix = unixSecondsOf(ref.read(playTimeClockProvider)());
  final List<int> ahead = futurePlayTimes(message.content, nowUnix: nowUnix);
  if (ahead.isEmpty) {
    return const <Widget>[];
  }
  final Set<String> set = <String>{
    for (final PlayReminder reminder in ref.watch(playRemindersProvider))
      reminder.id,
  };
  bool isSet(int time) => set.contains(playReminderId(message.id, time));
  final List<int> times = <int>[
    for (final int time in ahead)
      if (isSet(time) ||
          planReminder(targetUnix: time, nowUnix: nowUnix) != null)
        time,
  ];
  final _Place? place = _placeOf(
    context,
    ref,
    message: message,
    isDm: permissions.isDmChannel,
    knownGuildId: knownGuildId,
  );
  if (times.isEmpty || place == null) {
    return const <Widget>[];
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final int first = times.first;
  final bool cancels = times.length == 1 && isSet(first);
  final String label = times.length > 1
      ? l10n.partyReminderChoose
      : cancels
      ? l10n.partyReminderCancel
      : (planReminder(targetUnix: first, nowUnix: nowUnix)?.atStart ?? true)
      ? l10n.partyReminderAtStart
      : l10n.partyReminderBefore(kPlayReminderLeadSeconds ~/ 60);
  void onTap() {
    // Read before the menu, and this ref with it, goes away.
    final _ReminderActions actions = _ReminderActions.of(ref, l10n, place);
    final BuildContext host = hostContext ?? Navigator.of(context).context;
    closeMenu();
    if (times.length == 1) {
      actions.toggle(first, on: !cancels);
    } else if (host.mounted) {
      unawaited(_showReminderSwitches(host, times: times, place: place));
    }
  }

  final PhosphorIconData icon = cancels
      ? PhosphorIconsFill.bellSlash
      : PhosphorIconsFill.bell;
  return <Widget>[
    switch (style) {
      PlayTimeMenuStyle.contextMenu => ContextMenuItem(
        label: label,
        icon: icon,
        onTap: onTap,
      ),
      PlayTimeMenuStyle.sheet => FluxerBottomSheetMenuItem(
        label: label,
        icon: icon,
        onTap: onTap,
      ),
    },
  ];
}

/// Where [message] is, or null for a server message whose server is not
/// known: its reminder could not open it.
_Place? _placeOf(
  BuildContext context,
  WidgetRef ref, {
  required Message message,
  required bool isDm,
  required String? knownGuildId,
}) {
  final String channelId = message.channelId;
  if (isDm) {
    final DmConversation? dm = findDmById(
      ref.watch(
        dmViewModelProvider.select((DmViewState state) => state.conversations),
      ),
      channelId,
    );
    return (
      channelId: channelId,
      messageId: message.id,
      guildId: null,
      label:
          dm?.displayNameWith(null, l10n: FluxerLocalizations.of(context)) ??
          '',
    );
  }
  final Channel? channel = ref.watch(channelByIdProvider(channelId)).value;
  // The open server is only this message's server in the open channel; a
  // search result can come from elsewhere.
  final String? guildId = <String?>[
    channel?.guildId,
    knownGuildId,
    if (ref.watch(activeChannelIdProvider) == channelId)
      ref.watch(contextualGuildIdProvider),
  ].nonNulls.where((String id) => id.isNotEmpty).firstOrNull;
  if (guildId == null) {
    return null;
  }
  final String name = channel?.name ?? '';
  return (
    channelId: channelId,
    messageId: message.id,
    guildId: guildId,
    label: name.isEmpty ? '' : '#$name',
  );
}

/// Sets and cancels the reminders of one message and says so. Holds no
/// widget, so Undo works long after the menu is gone.
class _ReminderActions {
  _ReminderActions({
    required this.reminders,
    required this.userId,
    required this.toasts,
    required this.now,
    required this.labels,
    required this.place,
  });

  factory _ReminderActions.of(
    WidgetRef ref,
    FluxerLocalizations l10n,
    _Place place,
  ) {
    final PlayRemindersNotifier reminders = ref.read(
      playRemindersProvider.notifier,
    );
    return _ReminderActions(
      reminders: reminders,
      userId: reminders.userId,
      toasts: ref.read(toastProvider.notifier),
      now: ref.read(playTimeClockProvider),
      labels: PlayTimeLabels(
        l10n: l10n,
        use12Hour: ref.read(use12HourTimeFormatProvider),
        offsetAt: ref.read(playTimeOffsetProvider),
      ),
      place: place,
    );
  }

  final PlayRemindersNotifier reminders;

  /// Whose menu it was. Nothing is changed for another account.
  final String? userId;
  final Toast toasts;
  final DateTime Function() now;
  final PlayTimeLabels labels;
  final _Place place;

  FluxerLocalizations get _l10n => labels.l10n;

  void toggle(int targetUnix, {required bool on}) =>
      on ? _add(targetUnix) : _cancel(targetUnix);

  void _add(int targetUnix) {
    final PlayReminderPlan? plan = planReminder(
      targetUnix: targetUnix,
      nowUnix: unixSecondsOf(now()),
    );
    if (plan == null) {
      _warn(_l10n.partyReminderPassed);
      return;
    }
    final PlayReminder reminder = PlayReminder(
      channelId: place.channelId,
      messageId: place.messageId,
      guildId: place.guildId,
      channelLabel: place.label,
      targetUnix: targetUnix,
      fireAtUnix: plan.fireAtUnix,
    );
    switch (reminders.add(reminder, userId: userId)) {
      case AddReminderResult.added || AddReminderResult.duplicate:
        _say(
          _l10n.partyReminderSet(labels.short(plan.fireAtUnix, now: now())),
          undo: () => reminders.remove(<String>{reminder.id}, userId: userId),
        );
      case AddReminderResult.full:
        _warn(_l10n.partyReminderFull(kPlayRemindersMax));
      case AddReminderResult.accountChanged:
        return;
    }
  }

  void _cancel(int targetUnix) {
    final PlayReminder? reminder = reminders.find(
      playReminderId(place.messageId, targetUnix),
      userId: userId,
    );
    if (reminder != null) {
      cancelReminder(reminder);
    }
  }

  void cancelReminder(PlayReminder reminder) {
    if (reminders.remove(<String>{reminder.id}, userId: userId) ==
        ChangeRemindersResult.changed) {
      _say(
        _l10n.partyReminderCancelled,
        undo: () {
          if (reminder.targetUnix <= unixSecondsOf(now())) {
            _warn(_l10n.partyReminderPassed);
          } else {
            reminders.add(reminder, userId: userId);
          }
        },
      );
    }
  }

  void _say(String message, {required VoidCallback undo}) => toasts.show(
    FluxerToast(
      message: message,
      variant: FluxerToastVariant.success,
      duration: const Duration(seconds: 5),
      action: FluxerToastAction(
        label: _l10n.partyReminderUndo,
        onPressed: undo,
      ),
    ),
  );

  void _warn(String message) => toasts.show(
    FluxerToast(message: message, variant: FluxerToastVariant.warning),
  );
}

/// Opens one switch per time, for a message that proposes several.
Future<void> _showReminderSwitches(
  BuildContext context, {
  required List<int> times,
  required _Place place,
}) => FluxerModal.show<void>(
  context,
  title: FluxerLocalizations.of(context).partyReminderModalTitle,
  builder: (BuildContext context, VoidCallback _) =>
      _ReminderSwitches(times: times, place: place),
);

class _ReminderSwitches extends ConsumerWidget {
  const _ReminderSwitches({required this.times, required this.place});

  final List<int> times;
  final _Place place;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final _ReminderActions actions = _ReminderActions.of(ref, l10n, place);
    final Map<String, PlayReminder> set = <String, PlayReminder>{
      for (final PlayReminder reminder in ref.watch(playRemindersProvider))
        reminder.id: reminder,
    };
    final int nowUnix = unixSecondsOf(actions.now());
    String describe(int time) {
      final PlayReminder? reminder = set[playReminderId(place.messageId, time)];
      final int? fireAtUnix =
          reminder?.fireAtUnix ??
          planReminder(targetUnix: time, nowUnix: nowUnix)?.fireAtUnix;
      return fireAtUnix == time
          ? l10n.partyReminderAtStart
          : l10n.partyReminderBefore(kPlayReminderLeadSeconds ~/ 60);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (final int time in times)
          FluxerSettingsSwitchItem(
            label: actions.labels.full(time),
            description: describe(time),
            value: set.containsKey(playReminderId(place.messageId, time)),
            onChanged: (bool on) => actions.toggle(time, on: on),
          ),
      ],
    );
  }
}
