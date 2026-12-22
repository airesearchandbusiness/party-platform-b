import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/pause_animations_setting.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings_backup/backup_catalogue.dart';
import 'package:fluxer_app/party/theme/party_comfort_settings.dart';

import '../settings/support/example_gaming_sections.dart';
import 'support/backup_test_support.dart';

const PartyIntSetting _kInt = PartyIntSetting(
  'party_test_volume',
  defaultValue: 100,
  min: 0,
  max: 100,
);
const PartyDoubleSetting _kDouble = PartyDoubleSetting(
  'party_test_scale',
  defaultValue: 1,
  min: 0.5,
  max: 2,
);
const PartyStringListSetting _kUnlistedList = PartyStringListSetting(
  'party_test_list',
  defaultValue: <String>[],
);

final class _CustomSetting extends PartySetting<Duration> {
  const _CustomSetting(super.name, {required super.defaultValue});

  @override
  Duration? decode(Object? json) => json is int ? Duration(days: json) : null;

  @override
  Object? encode(Duration value) => value.inDays;
}

String _title(FluxerLocalizations l10n, String productName) => 'Again';

List<Widget> _noRows(BuildContext context, WidgetRef ref) => const <Widget>[];

List<String> _names() => <String>[
  for (final PartyBackupGroup group in partyBackupGroups())
    for (final PartyBackupItem item in group.items) item.name,
];

void main() {
  group('values', () {
    Object? checked(PartySetting<Object?> setting, Object? json) =>
        validateBackupValue(setting, json)?.json;

    void turnsDown(PartySetting<Object?> setting, List<Object?> values) {
      for (final Object? value in values) {
        expect(
          validateBackupValue(setting, value),
          isNull,
          reason: '${setting.name}: $value',
        );
      }
    }

    test('a switch takes only true and false', () {
      expect(checked(kPartySofterText, true), isTrue);
      expect(checked(kPartySofterText, false), isFalse);
      turnsDown(kPartySofterText, <Object?>[
        null,
        0,
        1,
        'true',
        <Object?>[],
        <String, Object?>{},
      ]);
    });

    test('a whole number is never rounded or clamped', () {
      expect(checked(_kInt, 80), 80);
      expect(checked(_kInt, 80.0), isA<int>());
      expect(checked(_kInt, 0), 0);
      expect(checked(_kInt, 100), 100);
      turnsDown(_kInt, <Object?>[
        null,
        80.6,
        -1,
        101,
        jsonDecode('1e400'),
        double.nan,
        '80',
        true,
        <Object?>[80],
      ]);
    });

    test('a decimal must be finite and in range', () {
      expect(checked(_kDouble, 1.25), 1.25);
      expect(checked(_kDouble, 2), 2.0);
      turnsDown(_kDouble, <Object?>[
        null,
        0.49,
        2.01,
        jsonDecode('1e400'),
        jsonDecode('-1e400'),
        '1',
      ]);
    });

    test('a choice must be a known name', () {
      expect(checked(kPartyContrastLevel, 'high'), 'high');
      turnsDown(kPartyContrastLevel, <Object?>[null, 'High', 'ultra', '', 1]);
    });

    test('a list goes through its policy', () {
      final PartyBackupValue value = validateBackupValue(
        kHighlightWords,
        <Object?>['tank', 'x', 'raid  lead'],
      )!;
      expect(value.json, <String>['tank', 'raid lead']);
      expect(value.droppedEntries, 1);
      expect(checked(kHighlightWords, <Object?>[]), <String>[]);
      turnsDown(kHighlightWords, <Object?>[
        null,
        'tank',
        <Object?>['tank', 1],
        <Object?>[
          <Object?>['tank'],
        ],
        <Object?>[null],
        List<Object?>.filled(1001, 'tank'),
        <Object?>['a' * 1025],
        // Nothing usable: reading it as an empty list would wipe the
        // player's own.
        <Object?>['x', '\ud800'],
      ]);
    });

    test('a list or custom setting without a policy is never valid', () {
      const _CustomSetting custom = _CustomSetting(
        'party_test_custom',
        defaultValue: Duration.zero,
      );
      turnsDown(_kUnlistedList, <Object?>[
        <Object?>['a'],
        <Object?>[],
      ]);
      turnsDown(custom, <Object?>[1, 'a', null]);
      expect(isPartyBackupPortable(_kUnlistedList), isFalse);
      expect(isPartyBackupPortable(custom), isFalse);
      expect(isPartyBackupPortable(_kInt), isTrue);
      expect(isPartyBackupPortable(kHighlightWords), isTrue);
    });
  });

  group('stored rows', () {
    test('a setting at its default leaves none', () {
      const PartySettingBackupItem item = PartySettingBackupItem(_kInt);
      expect(item.storedRowMatches(null, 100), isTrue);
      expect(item.storedRowMatches('100', 100), isFalse);
      expect(item.storedRowMatches('80', 80), isTrue);
      expect(item.storedRowMatches('81', 80), isFalse);
      expect(item.storedRowMatches(null, 80), isFalse);
      expect(item.storedRowMatches('{', 80), isFalse);
      const PartySettingBackupItem list = PartySettingBackupItem(
        kHighlightWords,
      );
      expect(list.storedRowMatches('["a b"]', <String>['a b']), isTrue);
      expect(list.storedRowMatches('["b"]', <String>['a b']), isFalse);
    });

    test('pause animations always leaves one', () {
      const PauseAnimationsBackupItem item = PauseAnimationsBackupItem();
      expect(item.storedRowMatches('true', true), isTrue);
      expect(item.storedRowMatches(null, true), isFalse);
      expect(item.storedRowMatches('false', true), isFalse);
      expect(item.validate(1), isNull);
    });
  });

  group('groups', () {
    test('follow the page, then Other, without empty or repeated ones', () {
      useExampleGamingSections(
        entries: const <PartySettingsEntry>[
          kExampleOverlaySection,
          kExampleDesktopSection,
          kExampleMobileSection,
          kExampleUnavailableSection,
          // Lists the same setting again.
          PartySettingsEntry(
            id: 'party-example-again',
            title: _title,
            settings: <PartySetting<Object?>>[kExampleOverlayEnabled],
            builder: _noRows,
          ),
        ],
      );
      final List<PartyBackupGroup> groups = partyBackupGroups();
      expect(groups.map((PartyBackupGroup g) => g.id), <String>[
        'party-example-overlay',
        'party-example-desktop',
        kPartyBackupOtherGroupId,
      ]);
      expect(groups.first.items.map((PartyBackupItem i) => i.name), <String>[
        kExampleOverlayEnabled.name,
        kExampleOverlayCorner.name,
        kExampleOverlayOpacity.name,
      ]);
      expect(
        groups.last.items.single.name,
        kPauseAnimationsWhenUnfocusedSetting.name,
      );
    });

    test('hold the full-screen switch on Windows only', () {
      useBackupPlatform(TargetPlatform.windows);
      expect(_names(), contains('party_game_mode_auto_fullscreen'));
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      expect(_names(), contains('party_game_mode_auto_in_voice'));
      expect(_names(), isNot(contains('party_game_mode_auto_fullscreen')));
      expect(_names(), isNot(contains('party_global_voice_keys')));
    });

    test('hold no desktop section on a phone', () {
      useBackupPlatform(TargetPlatform.android);
      expect(_names(), contains('party_phone_push_sounds'));
      expect(_names(), isNot(contains('party_window_always_on_top')));
    });
  });

  test('exclusions match whole names, and prefixes that end in a dot', () {
    expect(
      partyBackupExclusionOf('party_push_cue.device'),
      PartyBackupExclusion.accountData,
    );
    expect(partyBackupExclusionOf('party_push_cue'), isNull);
    expect(partyBackupExclusionOf('party_game_mode_on_top'), isNull);
    expect(
      partyBackupExclusionOf('party_game_mode_on'),
      PartyBackupExclusion.momentary,
    );
  });
}
