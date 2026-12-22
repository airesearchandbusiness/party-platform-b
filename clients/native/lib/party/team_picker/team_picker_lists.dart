import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/party/team_picker/team_picker_models.dart';
import 'package:fluxer_app/party/team_picker/team_picker_text.dart';

/// A list the player drew from, such as maps.
@immutable
final class TeamPickerList {
  const TeamPickerList({
    required this.name,
    required this.items,
    required this.usedAtMs,
  });

  /// Reads one stored list; null when it does not have the right shape or no
  /// longer has enough entries.
  static TeamPickerList? fromJson(Object? json) {
    if (json is! Map<String, Object?>) {
      return null;
    }
    final Object? name = json['name'];
    final Object? items = json['items'];
    final Object? usedAtMs = json['usedAtMs'];
    if (items is! List<Object?> || usedAtMs is! int) {
      return null;
    }
    final List<String> cleaned = <String>[];
    final Set<String> seen = <String>{};
    for (final Object? item in items) {
      final String text = item is String
          ? cleanPickerText(item, maxCharacters: kTeamPickerMaxItemCharacters)
          : '';
      if (text.isNotEmpty &&
          cleaned.length < kTeamPickerMaxListItems &&
          seen.add(text.toLowerCase())) {
        cleaned.add(text);
      }
    }
    if (cleaned.length < kTeamPickerMinListItems) {
      return null;
    }
    final String cleanName = name is String
        ? cleanPickerText(name, maxCharacters: kTeamPickerMaxNameCharacters)
        : '';
    return TeamPickerList(
      name: cleanName.isEmpty ? teamPickerListName(cleaned) : cleanName,
      items: List<String>.unmodifiable(cleaned),
      usedAtMs: usedAtMs,
    );
  }

  final String name;
  final List<String> items;
  final int usedAtMs;

  /// The entries ignoring case and order: what makes two lists the same.
  Set<String> get _key => <String>{
    for (final String item in items) item.toLowerCase(),
  };

  bool sameItemsAs(TeamPickerList other) => setEquals(_key, other._key);

  LocalSettingJson toJson() => <String, Object?>{
    'name': name,
    'items': items,
    'usedAtMs': usedAtMs,
  };

  @override
  bool operator ==(Object other) =>
      other is TeamPickerList &&
      other.name == name &&
      other.usedAtMs == usedAtMs &&
      listEquals(other.items, items);

  @override
  int get hashCode => Object.hash(name, usedAtMs, Object.hashAll(items));
}

/// A name made of the first entries, so a list can be recognised without
/// asking the player to name it.
String teamPickerListName(List<String> items) => cleanPickerText(
  items.length > 3 ? '${items.take(3).join(', ')}, …' : items.join(', '),
  maxCharacters: kTeamPickerMaxNameCharacters,
);

/// The recently used lists, newest first, stored per account on this device
/// as `{'lists': [{name, items, usedAtMs}, ...]}`.
const AccountSettingKey<LocalSettingJson> kTeamPickerListsKey =
    AccountSettingKey<LocalSettingJson>(
      'party_team_picker_lists',
      defaultValue: <String, Object?>{},
      codec: JsonSettingCodec(),
    );

/// Puts [next] first. A list with the same entries moves up instead of
/// appearing twice, and keeps its name.
List<TeamPickerList> pushList(List<TeamPickerList> lists, TeamPickerList next) {
  final List<TeamPickerList> rest = <TeamPickerList>[];
  String name = next.name;
  for (final TeamPickerList list in lists) {
    if (list.sameItemsAs(next)) {
      name = list.name;
    } else {
      rest.add(list);
    }
  }
  return List<TeamPickerList>.unmodifiable(
    <TeamPickerList>[
      TeamPickerList(name: name, items: next.items, usedAtMs: next.usedAtMs),
      ...rest,
    ].take(kTeamPickerMaxRecentLists),
  );
}

List<TeamPickerList> removeList(
  List<TeamPickerList> lists,
  TeamPickerList gone,
) => List<TeamPickerList>.unmodifiable(
  lists.where((TeamPickerList list) => !list.sameItemsAs(gone)),
);

/// Reads the stored value. Anything of the wrong shape reads as empty; a bad
/// list is dropped and the rest are kept.
List<TeamPickerList> decodeTeamPickerLists(Object? json) {
  final Object? lists = json is Map<String, Object?> ? json['lists'] : null;
  if (lists is! List<Object?>) {
    return const <TeamPickerList>[];
  }
  final List<TeamPickerList> out = <TeamPickerList>[];
  for (final Object? item in lists) {
    final TeamPickerList? list = TeamPickerList.fromJson(item);
    if (list != null && !out.any(list.sameItemsAs)) {
      out.add(list);
    }
    if (out.length >= kTeamPickerMaxRecentLists) {
      break;
    }
  }
  return List<TeamPickerList>.unmodifiable(out);
}

LocalSettingJson encodeTeamPickerLists(
  List<TeamPickerList> lists,
) => <String, Object?>{
  'lists': <Object?>[for (final TeamPickerList list in lists) list.toJson()],
};

/// Owns [kTeamPickerListsKey] for the signed-in account. With no account the
/// lists are empty and writes do nothing.
class TeamPickerLists extends Notifier<List<TeamPickerList>> {
  String? _userId;

  @override
  List<TeamPickerList> build() {
    final String? userId = accountUserIdOrNull(ref, watch: true);
    _userId = userId;
    if (userId == null) {
      return const <TeamPickerList>[];
    }
    return decodeTeamPickerLists(
      ref
          .watch(localSettingsStoreProvider)
          .readAccount(kTeamPickerListsKey, userId: userId),
    );
  }

  /// Remembers [items], which a roll was just made from.
  void use(List<String> items, DateTime now) => _store(
    pushList(
      state,
      TeamPickerList(
        name: teamPickerListName(items),
        items: List<String>.unmodifiable(items),
        usedAtMs: now.millisecondsSinceEpoch,
      ),
    ),
  );

  void remove(TeamPickerList list) => _store(removeList(state, list));

  void clear() => _store(const <TeamPickerList>[]);

  void _store(List<TeamPickerList> next) {
    final String? userId = _userId;
    if (userId == null || listEquals(next, state)) {
      return;
    }
    ref
        .read(localSettingsStoreProvider)
        .writeAccount(
          kTeamPickerListsKey,
          encodeTeamPickerLists(next),
          userId: userId,
        );
    state = next;
  }
}

final NotifierProvider<TeamPickerLists, List<TeamPickerList>>
teamPickerListsProvider =
    NotifierProvider<TeamPickerLists, List<TeamPickerList>>(
      TeamPickerLists.new,
      name: 'teamPickerLists',
    );
