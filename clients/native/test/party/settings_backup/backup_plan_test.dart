import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/settings_backup/backup_catalogue.dart';
import 'package:fluxer_app/party/settings_backup/backup_document.dart';
import 'package:fluxer_app/party/settings_backup/backup_plan.dart';

import 'support/backup_test_support.dart';

/// Plans a load of [file] on a device at its defaults except for [current].
PartyBackupPlan _plan(
  Map<String, Object?> file, {
  Map<String, Object?> current = const <String, Object?>{},
}) => buildImportPlan(
  groups: partyBackupGroups(),
  document: PartyBackupDocument(settings: file),
  currentJson: (PartyBackupItem item) =>
      current.containsKey(item.name) ? current[item.name] : item.defaultJson,
);

Map<String, PartyBackupChange> _changes(PartyBackupPlan plan) =>
    <String, PartyBackupChange>{
      for (final PartyBackupPlanGroup group in plan.groups)
        for (final PartyBackupChange change in group.changes)
          change.item.name: change,
    };

void main() {
  setUp(() => useBackupPlatform(TargetPlatform.windows));

  test('lists what differs, by section, with old and new value', () {
    final PartyBackupPlan plan = _plan(<String, Object?>{
      'party_contrast_level': 'high',
      'party_softer_text': false,
      'party_self_cue_volume': 80.0,
    });
    expect(plan.groups.map((PartyBackupPlanGroup g) => g.id), <String>[
      'party-readability',
      'party-own-cues',
    ]);
    final PartyBackupChange contrast = _changes(plan)['party_contrast_level']!;
    expect((contrast.current, contrast.next), ('standard', 'high'));
    final PartyBackupChange volume = _changes(plan)['party_self_cue_volume']!;
    expect((volume.current, volume.next), (100, 80));
    expect(plan.unchanged, 1);
    expect(plan.invalid, 0);
    expect(plan.notUsedHere, 0);
    expect(plan.initiallySelected, <String>{
      'party-readability',
      'party-own-cues',
    });
  });

  test('counts what is invalid, dropped and not used here', () {
    final PartyBackupPlan plan = _plan(<String, Object?>{
      'party_self_cue_volume': 80.6,
      'party_softer_text': 'yes',
      'party_highlight_words': <Object?>['tank', 'x', 'tank'],
      // Unknown, excluded, another account's, and for phones only.
      'party_from_the_future': true,
      'party_game_mode_on': true,
      'party_last_voice_channel': <Object?>['1', '2'],
      'party_push_cue.device': true,
      'party_phone_push_sounds': false,
      'keybind_preferences_v1': '{}',
    });
    expect(_changes(plan).keys, <String>['party_highlight_words']);
    expect(plan.invalid, 2);
    expect(plan.droppedEntries, 2);
    expect(plan.notUsedHere, 6);
  });

  test('the full-screen switch is not used on a Mac', () {
    const Map<String, Object?> file = <String, Object?>{
      'party_game_mode_auto_fullscreen': false,
    };
    expect(_changes(_plan(file)), hasLength(1));
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    final PartyBackupPlan plan = _plan(file);
    expect(plan.groups, isEmpty);
    expect(plan.notUsedHere, 1);
  });

  test('a list shows what is added and removed, against the cleaned one', () {
    final PartyBackupChange change = _changes(
      _plan(
        <String, Object?>{
          'party_highlight_words': <Object?>['raid', 'tank'],
        },
        current: <String, Object?>{
          'party_highlight_words': <String>['tank', 'heal', 'z', '\ud800'],
        },
      ),
    )['party_highlight_words']!;
    expect(change.added, <String>['raid']);
    expect(change.removed, <String>['heal']);

    // The same once cleaned is not a change.
    final PartyBackupPlan same = _plan(
      <String, Object?>{
        'party_highlight_words': <Object?>['tank', 'heal'],
      },
      current: <String, Object?>{
        'party_highlight_words': <String>['tank ', 'z', 'heal'],
      },
    );
    expect(same.groups, isEmpty);
    expect(same.unchanged, 1);

    final PartyBackupChange reordered = _changes(
      _plan(
        <String, Object?>{
          'party_highlight_words': <Object?>['heal', 'tank'],
        },
        current: <String, Object?>{
          'party_highlight_words': <String>['tank', 'heal'],
        },
      ),
    )['party_highlight_words']!;
    expect(reordered.added, isEmpty);
    expect(reordered.removed, isEmpty);
  });

  test('a phone neither loads nor saves where quick message keys send', () {
    useBackupPlatform(TargetPlatform.android);
    final PartyBackupPlan plan = _plan(<String, Object?>{
      'party_quick_message_destination': 'currentCall',
      'party_quick_messages': <Object?>['brb'],
    });
    expect(_changes(plan).keys, <String>['party_quick_messages']);
    expect(plan.notUsedHere, 1);
  });

  test('a damaged stored list can be replaced', () {
    final PartyBackupChange change = _changes(
      _plan(
        <String, Object?>{'party_highlight_words': <Object?>[]},
        current: <String, Object?>{
          'party_highlight_words': List<String>.filled(1001, 'tank'),
        },
      ),
    )['party_highlight_words']!;
    expect(change.current, isNull);
    expect(change.next, <String>[]);
  });

  group('review', () {
    test('a switch needs it only when the load turns it on', () {
      for (final MapEntry<String, PartyBackupReviewReason> entry
          in kPartyBackupReview.entries) {
        final bool isSwitch = partyBackupGroups()
            .expand((PartyBackupGroup g) => g.items)
            .any(
              (PartyBackupItem i) =>
                  i.name == entry.key && i.defaultJson is bool,
            );
        if (!isSwitch) {
          continue;
        }
        final PartyBackupPlan on = _plan(
          <String, Object?>{entry.key: true},
          current: <String, Object?>{entry.key: false},
        );
        expect(on.groups.single.review, <PartyBackupReviewReason>{entry.value});
        expect(on.initiallySelected, isEmpty, reason: entry.key);

        final PartyBackupPlan off = _plan(
          <String, Object?>{entry.key: false},
          current: <String, Object?>{entry.key: true},
        );
        expect(off.groups.single.review, isEmpty);
        expect(off.initiallySelected, hasLength(1), reason: entry.key);
      }
    });

    test('lists and choices need it on any change', () {
      for (final Map<String, Object?> file in <Map<String, Object?>>[
        <String, Object?>{
          'party_now_playing_ignored': <Object?>['steam.exe'],
        },
        <String, Object?>{
          'party_now_playing_renames': <Object?>['a.exe=Game'],
        },
        <String, Object?>{
          'party_now_playing_existing_status': 'showThenRestore',
        },
      ]) {
        final PartyBackupPlan plan = _plan(file);
        expect(plan.groups.single.review, <PartyBackupReviewReason>{
          PartyBackupReviewReason.friendsSee,
        });
        expect(plan.initiallySelected, isEmpty);
      }
    });

    test('where quick message keys send needs it, unless it is nowhere', () {
      const String name = 'party_quick_message_destination';
      for (final String to in <String>['currentCall', 'pinnedChannel']) {
        final PartyBackupPlan plan = _plan(<String, Object?>{name: to});
        expect(plan.groups.single.review, <PartyBackupReviewReason>{
          PartyBackupReviewReason.sendsMessages,
        });
        expect(plan.initiallySelected, isEmpty);
      }
      final PartyBackupPlan off = _plan(
        <String, Object?>{name: 'none'},
        current: <String, Object?>{name: 'currentCall'},
      );
      expect(off.groups.single.review, isEmpty);
      expect(off.initiallySelected, hasLength(1));
    });

    test('quick messages alone need none', () {
      final PartyBackupPlan plan = _plan(<String, Object?>{
        'party_quick_messages': <Object?>['brb'],
        'party_quick_message_picker_action': 'send',
        'party_ready_checks': false,
      });
      expect(plan.groups, hasLength(2));
      expect(plan.initiallySelected, hasLength(2));
    });

    test('one such change unticks its whole section, and only that', () {
      final PartyBackupPlan plan = _plan(<String, Object?>{
        'party_now_playing_enabled': true,
        'party_now_playing_renames': <Object?>['a.exe=Game'],
        'party_softer_text': true,
      });
      expect(plan.groups, hasLength(2));
      expect(plan.initiallySelected, <String>{'party-readability'});
    });
  });

  test('switches off first, then lists and choices, then switches on', () {
    PartyBackupWrite write(String name, Object? json) =>
        (item: FakeBackupItem(name), json: json);
    expect(
      applyOrder(<PartyBackupWrite>[
        write('on', true),
        write('choice', 'high'),
        write('off', false),
        write('number', 80),
        write('list', <String>['a']),
        write('on2', true),
      ]).map((PartyBackupWrite w) => w.item.name),
      <String>['off', 'list', 'choice', 'number', 'on', 'on2'],
    );
  });

  test('the undo leaves alone what the player changed since', () {
    final FakeBackupItem kept = FakeBackupItem('party_a');
    final FakeBackupItem edited = FakeBackupItem('party_b');
    final Map<String, Object?> now = <String, Object?>{
      'party_a': <String>['x', 'y'],
      'party_b': 90,
    };
    final List<PartyBackupWrite> writes = undoWrites(
      applied: <PartyBackupApplied>[
        (
          item: kept,
          // Raw values come back as they were, not cleaned.
          before: <String>['z', 'old '],
          after: <String>['x', 'y'],
        ),
        (item: edited, before: 100, after: 80),
      ],
      currentJson: (PartyBackupItem item) => now[item.name],
    );
    expect(writes.single.item, same(kept));
    expect(writes.single.json, <String>['z', 'old ']);
  });
}
