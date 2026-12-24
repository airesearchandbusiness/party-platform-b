import 'dart:convert';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_messages/quick_message.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_destination.dart';
import 'package:fluxer_app/party/settings_backup/backup_catalogue.dart';
import 'package:fluxer_app/party/settings_backup/backup_controller.dart';

import 'support/backup_test_support.dart';

const String _name = 'party_quick_messages';
const QuickMessagesBackupItem _item = QuickMessagesBackupItem();

const List<QuickMessage> _mine = <QuickMessage>[
  QuickMessage(id: 'id-brb', text: 'brb', keySlot: 2),
  QuickMessage(id: 'id-gg', text: 'gg', keySlot: 1),
];

List<String> _texts(ProviderContainer c) => <String>[
  for (final QuickMessage m in valueOf(c, kQuickMessages)) m.text,
];

void main() {
  late FakeBackupFileIo io;

  // Two PCs, each with a store of its own.
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);
  tearDownAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = false);

  setUp(() {
    useBackupPlatform(TargetPlatform.windows);
    io = FakeBackupFileIo();
  });

  Future<PartyBackupOutcome> load(
    ProviderContainer device,
    Map<String, Object?> settings,
  ) async {
    io.openReturns(backupFile(settings));
    await controllerOf(device).openFile(dialogTitle: '');
    controllerOf(device).selectAll();
    return await controllerOf(device).apply();
  }

  test('JSON values are compared all the way down', () {
    Object? json(String text) => jsonDecode(text);
    const String value = '[{"id":"a","n":[1,{"x":null}]},"b"]';
    expect(partyBackupJsonEquals(json(value), json(value)), isTrue);
    expect(
      partyBackupJsonEquals(json('{"a":1,"b":2}'), json('{"b":2,"a":1}')),
      isTrue,
    );
    for (final String other in <String>[
      '[{"id":"a","n":[1,{"x":0}]},"b"]',
      '[{"id":"a","n":[1,{"y":null}]},"b"]',
      '[{"id":"a","n":[1]},"b"]',
      '["b",{"id":"a","n":[1,{"x":null}]}]',
      '[]',
      '{}',
      'null',
    ]) {
      expect(partyBackupJsonEquals(json(value), json(other)), isFalse);
      expect(partyBackupJsonEquals(json(other), json(value)), isFalse);
    }
  });

  group('a value', () {
    test('keeps texts only, and counts damaged entries', () {
      final PartyBackupValue value = _item.validate(<Object?>[
        'brb',
        <String, Object?>{'id': 'x', 'text': 'omw', 'keySlot': 1},
        <String, Object?>{'id': 'x', 'text': 'same id'},
        <String, Object?>{'id': 'y', 'text': 5},
        <String, Object?>{'id': 'z'},
        <Object?>['nested'],
        null,
        7,
        '/nick me',
        'BRB',
      ])!;
      expect(value.json, <String>['brb', 'omw', 'same id']);
      expect(value.droppedEntries, 7);
    });

    test('that is no list, or nothing but rubbish, is not valid', () {
      for (final Object? bad in <Object?>[
        null,
        'brb',
        <String, Object?>{'text': 'brb'},
        <Object?>[1, null],
        <Object?>['/nick me'],
        List<Object?>.filled(1001, 'brb'),
        List<Object?>.filled(1001, null),
        <Object?>['a' * 1025],
      ]) {
        expect(_item.validate(bad), isNull);
      }
      expect(_item.validate(<Object?>[])!.json, isEmpty);
    });
  });

  test('a new PC gets the messages in order, without ids or keys', () async {
    final ProviderContainer first = await startBackupDevice(io: io);
    setValue(first, kQuickMessages, _mine);
    await controllerOf(first).export(dialogTitle: '');
    final String file = utf8.decode(io.savedBytes!);
    expect(parsedOf(io.savedBytes!).settings[_name], <String>['brb', 'gg']);
    expect(file, isNot(contains('id-brb')));
    expect(file, isNot(contains('keySlot')));

    final ProviderContainer second = await startBackupDevice(io: io);
    io.openReturns(io.savedBytes!);
    await controllerOf(second).openFile(dialogTitle: '');
    expect(
      await controllerOf(second).apply(),
      isA<PartyBackupLoaded>()
          .having((PartyBackupLoaded o) => o.count, 'count', 1)
          // Checked against the real store.
          .having((PartyBackupLoaded o) => o.kept, 'kept', isTrue),
    );
    final List<QuickMessage> loaded = valueOf(second, kQuickMessages);
    expect(_texts(second), <String>['brb', 'gg']);
    expect(loaded.map((QuickMessage m) => m.keySlot), everyElement(isNull));
    expect(loaded.map((QuickMessage m) => m.id).toSet(), hasLength(2));
    expect(loaded.map((QuickMessage m) => m.id), everyElement(isNotEmpty));

    // Loading it once more finds nothing to do.
    await controllerOf(second).openFile(dialogTitle: '');
    expect(stateOf(second).preview!.plan.groups, isEmpty);
  });

  test(
    'a file cannot put a message on a key or replace the one there',
    () async {
      final ProviderContainer device = await startBackupDevice(io: io);
      setValue(device, kQuickMessages, _mine);
      await load(device, <String, Object?>{
        _name: <Object?>[
          // Poses as the message on key 2.
          <String, Object?>{'id': 'id-brb', 'text': 'I quit', 'keySlot': 2},
          <String, Object?>{'id': 'new', 'text': 'omw', 'keySlot': 3},
          // Word for word the one on key 1, claiming another key.
          <String, Object?>{'id': 'other', 'text': 'gg', 'keySlot': 5},
        ],
      });
      final List<QuickMessage> now = valueOf(device, kQuickMessages);
      expect(_texts(device), <String>['I quit', 'omw', 'gg']);
      expect(quickMessageForSlot(now, 1), _mine[1]);
      for (final int slot in <int>[2, 3, 4, 5]) {
        expect(quickMessageForSlot(now, slot), isNull, reason: 'key $slot');
      }
      expect(now.first.id, isNot('id-brb'));
    },
  );

  test('the undo brings back messages with their keys', () async {
    final ProviderContainer device = await startBackupDevice(io: io);
    setValue(device, kQuickMessages, _mine);
    await load(device, <String, Object?>{
      _name: <Object?>['omw'],
    });
    expect(_texts(device), <String>['omw']);
    expect(device.read(partyBackupUndoCountProvider), 1);
    expect(
      await controllerOf(device).undo(),
      isA<PartyBackupUndone>()
          .having((PartyBackupUndone o) => o.count, 'count', 1)
          .having((PartyBackupUndone o) => o.kept, 'kept', isTrue),
    );
    expect(valueOf(device, kQuickMessages), _mine);
  });

  test('the undo leaves a list alone once a message got a key', () async {
    final ProviderContainer device = await startBackupDevice(io: io);
    await load(device, <String, Object?>{
      _name: <Object?>['omw'],
    });
    final List<QuickMessage> loaded = valueOf(device, kQuickMessages);
    setValue(
      device,
      kQuickMessages,
      assignQuickMessageSlot(loaded, 1, loaded.single.id),
    );
    expect(device.read(partyBackupUndoCountProvider), 0);
    expect(await controllerOf(device).undo(), isA<PartyBackupNothingToUndo>());
    expect(_texts(device), <String>['omw']);
  });

  test('a load that fails puts messages back with their keys', () async {
    final FakeBackupItem bad = FakeBackupItem('party_bad')..throwOnTrue = true;
    final ProviderContainer device = await startBackupDevice(
      io: io,
      groups: () => <PartyBackupGroup>[
        backupGroup('a', <PartyBackupItem>[_item, bad]),
      ],
    );
    setValue(device, kQuickMessages, _mine);
    expect(
      await load(device, <String, Object?>{
        _name: <Object?>['omw'],
        'party_bad': true,
      }),
      isA<PartyBackupFailed>(),
    );
    expect(valueOf(device, kQuickMessages), _mine);
  });

  test(
    '"A channel I pick" loaded without a picked channel sends nowhere',
    () async {
      final ProviderContainer device = await startBackupDevice(io: io);
      await load(device, <String, Object?>{
        'party_quick_message_destination': 'pinnedChannel',
        'party_quick_message_pinned_channel': <String, Object?>{
          'channelId': '1',
          'name': 'general',
        },
      });
      final PinnedQuickMessageChannel? pinned = device.read(
        pinnedQuickMessageChannelProvider,
      );
      expect(pinned, isNull);
      expect(
        resolveQuickMessageDestination(
          mode: device.read(partySettingProvider(kQuickMessageDestinationMode)),
          pinned: pinned,
          callConnected: true,
          callChannelId: '2',
          callGuildId: null,
        ),
        isA<QuickMessageDestinationNotChosen>(),
      );
    },
  );
}
