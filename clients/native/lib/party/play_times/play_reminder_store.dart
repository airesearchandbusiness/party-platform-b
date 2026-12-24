import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart'
    show authStateProvider;
import 'package:fluxer_app/party/play_times/play_reminder.dart';

/// At most this many reminders per account.
const int kPlayRemindersMax = 50;

const int _kVersion = 1;

/// The reminders of one account on this device:
/// `{"v": 1, "items": [...]}`.
const AccountSettingKey<LocalSettingJson> kPlayRemindersKey =
    AccountSettingKey<LocalSettingJson>(
      'party_play_reminders',
      defaultValue: <String, Object?>{},
      codec: JsonSettingCodec(),
    );

enum AddReminderResult {
  added,

  /// This time of this message already has one.
  duplicate,

  /// [kPlayRemindersMax] are set.
  full,

  /// Signed out, or another account signed in meanwhile.
  accountChanged,
}

enum ChangeRemindersResult { changed, notFound, accountChanged }

/// Reads a stored list. Entries that do not fit are dropped one by one; a
/// version this build does not know reads as empty.
List<PlayReminder> decodePlayReminders(LocalSettingJson json) {
  final Object? items = json['items'];
  if (json['v'] != _kVersion || items is! List<Object?>) {
    return const <PlayReminder>[];
  }
  final Map<String, PlayReminder> byId = <String, PlayReminder>{};
  for (final Object? item in items) {
    final PlayReminder? reminder = PlayReminder.fromJson(item);
    if (reminder != null) {
      byId.putIfAbsent(reminder.id, () => reminder);
    }
  }
  return _sorted(byId.values.take(kPlayRemindersMax));
}

List<PlayReminder> _sorted(Iterable<PlayReminder> reminders) =>
    List<PlayReminder>.unmodifiable(
      reminders.toList()..sort((PlayReminder a, PlayReminder b) {
        final int byFire = a.fireAtUnix.compareTo(b.fireAtUnix);
        return byFire != 0 ? byFire : a.id.compareTo(b.id);
      }),
    );

/// The signed-in account's reminders, the next one first. The local settings
/// store has no change stream, so every write goes through here.
class PlayRemindersNotifier extends Notifier<List<PlayReminder>> {
  String? _userId;

  @override
  List<PlayReminder> build() {
    // The user id stays set after an expired session or a sign-out from the
    // app lock, so it means nothing without the signed-in flag.
    final bool signedIn = ref.watch(authStateProvider);
    final String? account = accountUserIdOrNull(ref, watch: true);
    final String? userId = signedIn ? account : null;
    _userId = userId;
    if (userId == null) {
      return const <PlayReminder>[];
    }
    return decodePlayReminders(
      ref
          .watch(localSettingsStoreProvider)
          .readAccount(kPlayRemindersKey, userId: userId),
    );
  }

  @override
  bool updateShouldNotify(
    List<PlayReminder> previous,
    List<PlayReminder> next,
  ) => !listEquals(previous, next);

  /// Whose reminders [state] holds; null when signed out. Callers that wait
  /// for something pass it back as `userId`.
  String? get userId => _userId;

  bool _isCurrent(String? userId) => _userId != null && userId == _userId;

  /// The reminder [id] of [userId], if that account is signed in.
  PlayReminder? find(String id, {required String? userId}) {
    if (_isCurrent(userId)) {
      for (final PlayReminder reminder in state) {
        if (reminder.id == id) {
          return reminder;
        }
      }
    }
    return null;
  }

  void _write(Iterable<PlayReminder> reminders) {
    final List<PlayReminder> next = _sorted(reminders);
    // Stored before the state changes, so a listener that flushes the store
    // writes this change too.
    ref.read(localSettingsStoreProvider).writeAccount(
      kPlayRemindersKey,
      <String, Object?>{
        'v': _kVersion,
        'items': <Object?>[
          for (final PlayReminder reminder in next) reminder.toJson(),
        ],
      },
      userId: _userId!,
    );
    state = next;
  }

  AddReminderResult add(PlayReminder reminder, {required String? userId}) {
    if (!_isCurrent(userId)) {
      return AddReminderResult.accountChanged;
    }
    if (state.any((PlayReminder other) => other.id == reminder.id)) {
      return AddReminderResult.duplicate;
    }
    if (state.length >= kPlayRemindersMax) {
      return AddReminderResult.full;
    }
    _write(<PlayReminder>[...state, reminder]);
    return AddReminderResult.added;
  }

  /// Removes the reminders with [ids].
  ChangeRemindersResult remove(Set<String> ids, {required String? userId}) {
    if (!_isCurrent(userId)) {
      return ChangeRemindersResult.accountChanged;
    }
    final List<PlayReminder> rest = <PlayReminder>[
      for (final PlayReminder reminder in state)
        if (!ids.contains(reminder.id)) reminder,
    ];
    if (rest.length == state.length) {
      return ChangeRemindersResult.notFound;
    }
    _write(rest);
    return ChangeRemindersResult.changed;
  }

  ChangeRemindersResult removeAll({required String? userId}) {
    if (!_isCurrent(userId)) {
      return ChangeRemindersResult.accountChanged;
    }
    if (state.isEmpty) {
      return ChangeRemindersResult.notFound;
    }
    _write(const <PlayReminder>[]);
    return ChangeRemindersResult.changed;
  }

  /// Records that a system notification was shown for [ids].
  ChangeRemindersResult markNotified(
    Set<String> ids, {
    required String? userId,
  }) {
    if (!_isCurrent(userId)) {
      return ChangeRemindersResult.accountChanged;
    }
    if (!state.any((PlayReminder r) => ids.contains(r.id) && !r.notified)) {
      return ChangeRemindersResult.notFound;
    }
    _write(<PlayReminder>[
      for (final PlayReminder reminder in state)
        if (ids.contains(reminder.id)) reminder.asNotified() else reminder,
    ]);
    return ChangeRemindersResult.changed;
  }

  /// Puts pending changes on disk now instead of after the write delay.
  Future<void> flush() => ref.read(localSettingsStoreProvider).flush();
}

final NotifierProvider<PlayRemindersNotifier, List<PlayReminder>>
playRemindersProvider =
    NotifierProvider<PlayRemindersNotifier, List<PlayReminder>>(
      PlayRemindersNotifier.new,
      name: 'playReminders',
    );
