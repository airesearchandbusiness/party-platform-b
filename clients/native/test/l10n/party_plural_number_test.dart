import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/own_devices/own_device_conflict.dart';
import 'package:fluxer_app/party/spoken_roster/roster_phrase.dart';
import 'package:fluxer_app/party/spoken_roster/roster_tracker.dart';

/// Each `{variable, plural, ...}` in [message], as the variable and its
/// branches by selector.
List<(String, Map<String, String>)> _plurals(String message) {
  final List<(String, Map<String, String>)> found =
      <(String, Map<String, String>)>[];
  final RegExp head = RegExp(r'\{\s*(\w+)\s*,\s*plural\s*,');
  for (final RegExpMatch match in head.allMatches(message)) {
    final Map<String, String> branches = <String, String>{};
    final RegExp selector = RegExp(r'\s*(=?\w+)\s*\{');
    int at = match.end;
    while (true) {
      final Match? next = selector.matchAsPrefix(message, at);
      if (next == null) {
        break;
      }
      int depth = 1;
      int end = next.end;
      while (depth > 0) {
        depth += switch (message[end]) {
          '{' => 1,
          '}' => -1,
          _ => 0,
        };
        end++;
      }
      branches[next.group(1)!] = message.substring(next.end, end - 1);
      at = end;
    }
    found.add((match.group(1)!, branches));
  }
  return found;
}

void main() {
  // The "one" form also covers 21, 31 and 101 in Russian, and 2, 3 and 5 in
  // Filipino, and the English sentences are shown in those languages too.
  test('no plural hides the number in its one form', () {
    int checked = 0;
    final List<String> wrong = <String>[];
    for (final FileSystemEntity file in Directory('lib/l10n').listSync()) {
      if (!file.path.endsWith('.arb')) {
        continue;
      }
      final Map<String, Object?> arb =
          jsonDecode(File(file.path).readAsStringSync())
              as Map<String, Object?>;
      for (final MapEntry<String, Object?>(:String key, :Object? value)
          in arb.entries) {
        if (value is! String) {
          continue;
        }
        for (final (String variable, Map<String, String> branches) in _plurals(
          value,
        )) {
          checked++;
          final String number = '{$variable}';
          // Upstream languages with a word for exactly one may keep it.
          final bool counts =
              key.startsWith('party') && branches['other']!.contains(number);
          for (final String one in <String>['=1', 'one']) {
            final String? branch = branches[one];
            if (branch != null &&
                (counts || RegExp(r'\b1\b').hasMatch(branch)) &&
                !branch.contains(number)) {
              wrong.add('${file.path} $key: $branch');
            }
          }
        }
      }
    }
    expect(checked, greaterThan(50));
    expect(
      wrong,
      isEmpty,
      reason:
          'Use the placeholder, not 1. For a sentence without a number, '
          'add a second string and pick it in Dart when the count is 1.',
    );
  });

  test('the number shown is the number counted', () {
    for (final String language in <String>['ru', 'uk', 'lt', 'fil', 'fr']) {
      final FluxerLocalizations l10n = lookupFluxerLocalizations(
        Locale(language),
      );
      for (final int count in <int>[2, 5, 21, 101]) {
        for (final String text in <String>[
          l10n.partyGameModeSummaryMentions(count),
          l10n.partyReminderStartsIn(count),
          l10n.partyConnectionHistoryDurationMinutes(count),
          l10n.partyMatchQuietSomeChats(count),
          l10n.partySpokenRosterJoinedPeople(count),
          l10n.discoveryMemberCount(count),
          l10n.relativeTimeMinutes(count),
          l10n.guildMembersJoinedMinutesAgo(count),
          l10n.guildMembersJoinedHoursAgo(count),
        ]) {
          expect(text, contains('$count'), reason: '$language $count');
        }
      }
    }
  });

  test('a sentence without a number is used for exactly one', () {
    for (final String language in <String>['en', 'ru', 'fil']) {
      final FluxerLocalizations l10n = lookupFluxerLocalizations(
        Locale(language),
      );
      String notice(int count, {required bool guardOn}) =>
          partyOwnDeviceNoticeText(
            l10n,
            channelLabel: '#squad',
            count: count,
            guardOn: guardOn,
            productName: 'Party',
          );
      for (final bool guardOn in <bool>[true, false]) {
        expect(
          notice(1, guardOn: guardOn),
          startsWith("You're also in #squad on another device. "),
        );
        for (final int count in <int>[2, 21]) {
          expect(
            notice(count, guardOn: guardOn),
            startsWith("You're also in #squad on $count other devices. "),
          );
        }
      }
      for (final (int people, String text) in <(int, String)>[
        (2, 'Ada and one other joined'),
        (3, 'Ada and 2 others joined'),
        (22, 'Ada and 21 others joined'),
      ]) {
        expect(
          rosterPhrase(
            l10n,
            direction: RosterDirection.joined,
            names: <String?>['Ada', for (int i = 1; i < people; i++) null],
            hideNames: false,
          ),
          text,
          reason: '$language $people',
        );
      }
    }
  });

  test('one still reads as before', () {
    final FluxerLocalizations l10n = lookupFluxerLocalizations(
      const Locale('en'),
    );
    expect(l10n.partyGameModeSummaryMentions(1), '1 mention');
    expect(l10n.partyReminderStartsIn(1), 'Starts in 1 min');
    expect(l10n.partyReminderStartedAgo(1), 'Started 1 min ago');
    expect(l10n.partySettingsBackupGroupLabel('Sounds', 1), 'Sounds, 1 change');
  });
}
