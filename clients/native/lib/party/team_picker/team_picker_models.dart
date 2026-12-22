import 'package:flutter/foundation.dart';

/// Fewest and most people in one draw. One person can be picked from one.
const int kTeamPickerMinPeople = 2;
const int kTeamPickerMaxPeople = 64;

/// Most people added by name.
const int kTeamPickerMaxGuests = 20;

const int kTeamPickerMinTeams = 2;
const int kTeamPickerMaxTeams = 10;

/// Most "keep together or apart" rules.
const int kTeamPickerMaxRules = 8;

/// Longest name shown and posted, in characters as the player sees them.
const int kTeamPickerMaxNameCharacters = 32;

const int kTeamPickerMinListItems = 2;
const int kTeamPickerMaxListItems = 50;
const int kTeamPickerMaxItemCharacters = 60;

/// Longest pasted list or roles text, in UTF-16 units.
const int kTeamPickerMaxListText = 4000;

/// Most lists remembered per account.
const int kTeamPickerMaxRecentLists = 8;

/// The voice call a draw belongs to, as one account sees it.
@immutable
final class TeamPickerCall {
  TeamPickerCall({
    required this.accountUserId,
    required this.channelId,
    String? guildId,
  }) : guildId = (guildId == null || guildId.isEmpty) ? null : guildId;

  final String accountUserId;

  /// Null in a DM or group call.
  final String? guildId;
  final String channelId;

  @override
  bool operator ==(Object other) =>
      other is TeamPickerCall &&
      other.accountUserId == accountUserId &&
      other.guildId == guildId &&
      other.channelId == channelId;

  @override
  int get hashCode => Object.hash(accountUserId, guildId, channelId);

  @override
  String toString() => 'TeamPickerCall($guildId/$channelId)';
}

/// Someone who can be drawn: a person in the call, or a guest added by name.
@immutable
final class TeamPickerPerson {
  const TeamPickerPerson({
    required this.id,
    required this.name,
    required this.isGuest,
    required this.isBot,
    required this.hasName,
    this.avatarUrl,
  });

  const TeamPickerPerson.guest({required int number, required this.name})
    : id = 'guest:$number',
      avatarUrl = null,
      isGuest = true,
      isBot = false,
      hasName = true;

  /// `user:<userId>` or `guest:<n>`.
  final String id;

  /// Cleaned name; empty when [hasName] is false.
  final String name;
  final String? avatarUrl;
  final bool isGuest;
  final bool isBot;

  /// False while no name is known. Such a person cannot be drawn, so a raw id
  /// is never shown or posted.
  final bool hasName;

  TeamPickerPerson withName(String next) => next == name
      ? this
      : TeamPickerPerson(
          id: id,
          name: next,
          avatarUrl: avatarUrl,
          isGuest: isGuest,
          isBot: isBot,
          hasName: hasName,
        );

  @override
  bool operator ==(Object other) =>
      other is TeamPickerPerson &&
      other.id == id &&
      other.name == name &&
      other.avatarUrl == avatarUrl &&
      other.isGuest == isGuest &&
      other.isBot == isBot &&
      other.hasName == hasName;

  @override
  int get hashCode => Object.hash(id, name, avatarUrl, isGuest, isBot, hasName);

  @override
  String toString() => 'TeamPickerPerson($id)';
}

enum TeamPickerMode { teams, order, onePerson, fromList }

enum PairRuleKind { together, apart }

/// Two people who must, or must not, share a team. The order of the two does
/// not matter.
@immutable
final class PairRule {
  PairRule({
    required this.kind,
    required String firstId,
    required String secondId,
  }) : assert(firstId != secondId, 'A pair rule needs two people'),
       firstId = firstId.compareTo(secondId) <= 0 ? firstId : secondId,
       secondId = firstId.compareTo(secondId) <= 0 ? secondId : firstId;

  final PairRuleKind kind;
  final String firstId;
  final String secondId;

  bool samePairAs(PairRule other) =>
      other.firstId == firstId && other.secondId == secondId;

  bool names(String personId) => firstId == personId || secondId == personId;

  @override
  bool operator ==(Object other) =>
      other is PairRule && other.kind == kind && samePairAs(other);

  @override
  int get hashCode => Object.hash(kind, firstId, secondId);

  @override
  String toString() => 'PairRule(${kind.name}, $firstId, $secondId)';
}

typedef TeamPickerOrderEntry = ({TeamPickerPerson person, String? role});

sealed class TeamPickerResult {
  const TeamPickerResult();
}

@immutable
final class TeamsResult extends TeamPickerResult {
  const TeamsResult(this.teams);

  final List<List<TeamPickerPerson>> teams;

  @override
  bool operator ==(Object other) {
    if (other is! TeamsResult || other.teams.length != teams.length) {
      return false;
    }
    for (int i = 0; i < teams.length; i++) {
      if (!listEquals(other.teams[i], teams[i])) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode => Object.hashAll(teams.map(Object.hashAll));
}

@immutable
final class OrderResult extends TeamPickerResult {
  const OrderResult(this.entries, {this.unusedRoles = 0});

  final List<TeamPickerOrderEntry> entries;

  /// Roles left over because there were fewer people than roles.
  final int unusedRoles;

  @override
  bool operator ==(Object other) =>
      other is OrderResult &&
      other.unusedRoles == unusedRoles &&
      listEquals(other.entries, entries);

  @override
  int get hashCode => Object.hash(unusedRoles, Object.hashAll(entries));
}

@immutable
final class PersonResult extends TeamPickerResult {
  const PersonResult(this.person, {required this.outOf});

  final TeamPickerPerson person;
  final int outOf;

  @override
  bool operator ==(Object other) =>
      other is PersonResult && other.person == person && other.outOf == outOf;

  @override
  int get hashCode => Object.hash(person, outOf);
}

@immutable
final class ListResult extends TeamPickerResult {
  const ListResult(this.item, {required this.outOf});

  final String item;
  final int outOf;

  @override
  bool operator ==(Object other) =>
      other is ListResult && other.item == item && other.outOf == outOf;

  @override
  int get hashCode => Object.hash(item, outOf);
}

/// One finished draw. A snapshot: it does not change when people join, leave
/// or rename.
@immutable
final class TeamPickerRoll {
  const TeamPickerRoll({
    required this.result,
    required this.mode,
    required this.rollNumber,
    required this.at,
  });

  final TeamPickerResult result;
  final TeamPickerMode mode;

  /// 1 for the first roll of a series, counting up with every reroll.
  final int rollNumber;
  final DateTime at;

  @override
  bool operator ==(Object other) =>
      other is TeamPickerRoll &&
      other.result == result &&
      other.mode == mode &&
      other.rollNumber == rollNumber &&
      other.at == at;

  @override
  int get hashCode => Object.hash(result, mode, rollNumber, at);
}
