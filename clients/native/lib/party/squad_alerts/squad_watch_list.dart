import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';

/// How many people one account can watch.
const int kSquadWatchPeopleMax = 25;

/// How many voice channels one account can watch.
const int kSquadWatchChannelsMax = 10;

/// Longest stored name, in code points. Names are only shown when the live
/// name is unknown.
const int kSquadWatchNameMax = 100;

String _storedName(Object? raw) => raw is String
    ? String.fromCharCodes(raw.runes.take(kSquadWatchNameMax))
    : '';

String? _storedId(Object? raw) => raw is String && raw.isNotEmpty ? raw : null;

/// A friend the player wants to hear about.
@immutable
final class SquadWatchedPerson {
  const SquadWatchedPerson({required this.userId, required this.name});

  /// Reads one stored entry; null when it is not a map with an id.
  static SquadWatchedPerson? fromJson(Object? json) {
    if (json is! Map<String, Object?>) {
      return null;
    }
    final String? userId = _storedId(json['userId']);
    return userId == null
        ? null
        : SquadWatchedPerson(userId: userId, name: _storedName(json['name']));
  }

  final String userId;

  /// The name when they were added; a fallback for display only.
  final String name;

  LocalSettingJson toJson() => <String, Object?>{
    'userId': userId,
    'name': name,
  };

  @override
  bool operator ==(Object other) =>
      other is SquadWatchedPerson &&
      other.userId == userId &&
      other.name == name;

  @override
  int get hashCode => Object.hash(userId, name);
}

/// A voice channel the player wants to hear about.
@immutable
final class SquadWatchedChannel {
  const SquadWatchedChannel({
    required this.guildId,
    required this.channelId,
    required this.name,
    required this.guildName,
  });

  /// Reads one stored entry; null when it is not a map with both ids.
  static SquadWatchedChannel? fromJson(Object? json) {
    if (json is! Map<String, Object?>) {
      return null;
    }
    final String? guildId = _storedId(json['guildId']);
    final String? channelId = _storedId(json['channelId']);
    if (guildId == null || channelId == null) {
      return null;
    }
    return SquadWatchedChannel(
      guildId: guildId,
      channelId: channelId,
      name: _storedName(json['name']),
      guildName: _storedName(json['guildName']),
    );
  }

  final String guildId;
  final String channelId;

  /// The names when it was added; fallbacks for display only.
  final String name;
  final String guildName;

  LocalSettingJson toJson() => <String, Object?>{
    'guildId': guildId,
    'channelId': channelId,
    'name': name,
    'guildName': guildName,
  };

  @override
  bool operator ==(Object other) =>
      other is SquadWatchedChannel &&
      other.guildId == guildId &&
      other.channelId == channelId &&
      other.name == name &&
      other.guildName == guildName;

  @override
  int get hashCode => Object.hash(guildId, channelId, name, guildName);
}

/// Who and what one account watches, in the order they were added.
@immutable
final class SquadWatchList {
  const SquadWatchList({
    this.people = const <SquadWatchedPerson>[],
    this.channels = const <SquadWatchedChannel>[],
  });

  /// Reads the stored value. A wrong shape reads as empty; a malformed
  /// entry, a repeated id and anything past the limit are dropped.
  factory SquadWatchList.fromJson(Object? json) {
    if (json is! Map<String, Object?>) {
      return empty;
    }
    return SquadWatchList(
      people: _decodeList(
        json['people'],
        SquadWatchedPerson.fromJson,
        idOf: (SquadWatchedPerson p) => p.userId,
        max: kSquadWatchPeopleMax,
      ),
      channels: _decodeList(
        json['channels'],
        SquadWatchedChannel.fromJson,
        idOf: (SquadWatchedChannel c) => c.channelId,
        max: kSquadWatchChannelsMax,
      ),
    );
  }

  static const SquadWatchList empty = SquadWatchList();

  final List<SquadWatchedPerson> people;
  final List<SquadWatchedChannel> channels;

  bool get isEmpty => people.isEmpty && channels.isEmpty;

  bool watchesPerson(String userId) =>
      people.any((SquadWatchedPerson p) => p.userId == userId);

  bool watchesChannel(String channelId) =>
      channels.any((SquadWatchedChannel c) => c.channelId == channelId);

  LocalSettingJson toJson() => <String, Object?>{
    'people': <Object?>[for (final SquadWatchedPerson p in people) p.toJson()],
    'channels': <Object?>[
      for (final SquadWatchedChannel c in channels) c.toJson(),
    ],
  };

  @override
  bool operator ==(Object other) =>
      other is SquadWatchList &&
      listEquals(other.people, people) &&
      listEquals(other.channels, channels);

  @override
  int get hashCode =>
      Object.hash(Object.hashAll(people), Object.hashAll(channels));
}

List<T> _decodeList<T extends Object>(
  Object? json,
  T? Function(Object? json) decode, {
  required String Function(T entry) idOf,
  required int max,
}) {
  if (json is! List<Object?>) {
    return List<T>.unmodifiable(<T>[]);
  }
  final List<T> out = <T>[];
  final Set<String> seen = <String>{};
  for (final Object? item in json) {
    if (out.length >= max) {
      break;
    }
    final T? entry = decode(item);
    if (entry != null && seen.add(idOf(entry))) {
      out.add(entry);
    }
  }
  return List<T>.unmodifiable(out);
}

/// Why an edit was turned down.
enum SquadWatchRejection {
  /// [kSquadWatchPeopleMax] people are already watched.
  peopleFull,

  /// [kSquadWatchChannelsMax] channels are already watched.
  channelsFull,

  /// Already on the list.
  duplicate,

  /// The player themselves.
  self,

  /// An id is missing, or no account is signed in.
  invalid,
}

/// One change to a [SquadWatchList].
sealed class SquadWatchEdit {
  const SquadWatchEdit();
}

final class SquadWatchAddPerson extends SquadWatchEdit {
  const SquadWatchAddPerson(this.person);

  final SquadWatchedPerson person;
}

final class SquadWatchRemovePerson extends SquadWatchEdit {
  const SquadWatchRemovePerson(this.userId);

  final String userId;
}

final class SquadWatchAddChannel extends SquadWatchEdit {
  const SquadWatchAddChannel(this.channel);

  final SquadWatchedChannel channel;
}

final class SquadWatchRemoveChannel extends SquadWatchEdit {
  const SquadWatchRemoveChannel(this.channelId);

  final String channelId;
}

/// The list after an edit, or why it was turned down. Exactly one is set.
typedef SquadWatchEditResult = ({
  SquadWatchList? list,
  SquadWatchRejection? rejection,
});

SquadWatchEditResult _rejected(SquadWatchRejection rejection) =>
    (list: null, rejection: rejection);

/// Applies [edit] to [list]. Removing something that is not there gives the
/// same list back. [selfUserId] is the signed-in player, who cannot be added.
SquadWatchEditResult editSquadWatchList(
  SquadWatchList list,
  SquadWatchEdit edit, {
  String? selfUserId,
}) {
  switch (edit) {
    case SquadWatchAddPerson(:final SquadWatchedPerson person):
      if (person.userId.isEmpty) {
        return _rejected(SquadWatchRejection.invalid);
      }
      if (person.userId == selfUserId) {
        return _rejected(SquadWatchRejection.self);
      }
      if (list.watchesPerson(person.userId)) {
        return _rejected(SquadWatchRejection.duplicate);
      }
      if (list.people.length >= kSquadWatchPeopleMax) {
        return _rejected(SquadWatchRejection.peopleFull);
      }
      return (
        list: SquadWatchList(
          people: List<SquadWatchedPerson>.unmodifiable(<SquadWatchedPerson>[
            ...list.people,
            SquadWatchedPerson(
              userId: person.userId,
              name: _storedName(person.name),
            ),
          ]),
          channels: list.channels,
        ),
        rejection: null,
      );
    case SquadWatchAddChannel(:final SquadWatchedChannel channel):
      if (channel.channelId.isEmpty || channel.guildId.isEmpty) {
        return _rejected(SquadWatchRejection.invalid);
      }
      if (list.watchesChannel(channel.channelId)) {
        return _rejected(SquadWatchRejection.duplicate);
      }
      if (list.channels.length >= kSquadWatchChannelsMax) {
        return _rejected(SquadWatchRejection.channelsFull);
      }
      return (
        list: SquadWatchList(
          people: list.people,
          channels:
              List<SquadWatchedChannel>.unmodifiable(<SquadWatchedChannel>[
                ...list.channels,
                SquadWatchedChannel(
                  guildId: channel.guildId,
                  channelId: channel.channelId,
                  name: _storedName(channel.name),
                  guildName: _storedName(channel.guildName),
                ),
              ]),
        ),
        rejection: null,
      );
    case SquadWatchRemovePerson(:final String userId):
      return (
        list: SquadWatchList(
          people: List<SquadWatchedPerson>.unmodifiable(
            list.people.where((SquadWatchedPerson p) => p.userId != userId),
          ),
          channels: list.channels,
        ),
        rejection: null,
      );
    case SquadWatchRemoveChannel(:final String channelId):
      return (
        list: SquadWatchList(
          people: list.people,
          channels: List<SquadWatchedChannel>.unmodifiable(
            list.channels.where(
              (SquadWatchedChannel c) => c.channelId != channelId,
            ),
          ),
        ),
        rejection: null,
      );
  }
}

/// The watch list, stored per account on this device only.
const AccountSettingKey<LocalSettingJson> kSquadWatchListKey =
    AccountSettingKey<LocalSettingJson>(
      'party_squad_watch_list',
      defaultValue: <String, Object?>{},
      codec: JsonSettingCodec(),
    );

/// Owns [kSquadWatchListKey] for the signed-in account. With no account the
/// list is empty and nothing can be added.
class SquadWatchListNotifier extends Notifier<SquadWatchList> {
  String? _userId;

  @override
  SquadWatchList build() {
    final String? userId = accountUserIdOrNull(ref, watch: true);
    _userId = userId;
    if (userId == null) {
      return SquadWatchList.empty;
    }
    final LocalSettingsStore store = ref.watch(localSettingsStoreProvider);
    return SquadWatchList.fromJson(
      store.readAccount(kSquadWatchListKey, userId: userId),
    );
  }

  /// Applies [edit] and stores the list; returns why it was turned down, or
  /// null when it was done.
  SquadWatchRejection? edit(SquadWatchEdit edit) {
    final String? userId = _userId;
    if (userId == null) {
      return SquadWatchRejection.invalid;
    }
    final SquadWatchEditResult result = editSquadWatchList(
      state,
      edit,
      selfUserId: userId,
    );
    final SquadWatchList? next = result.list;
    if (next != null && next != state) {
      ref
          .read(localSettingsStoreProvider)
          .writeAccount(kSquadWatchListKey, next.toJson(), userId: userId);
      state = next;
    }
    return result.rejection;
  }
}

/// Who and what the signed-in account watches.
final NotifierProvider<SquadWatchListNotifier, SquadWatchList>
squadWatchListProvider =
    NotifierProvider<SquadWatchListNotifier, SquadWatchList>(
      SquadWatchListNotifier.new,
      name: 'squadWatchList',
    );
