import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/account_data_owner.dart';
import 'package:fluxer_app/core/database/sqlite_connection.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  late Directory root;

  setUp(() {
    root = Directory.systemTemp.createTempSync('fluxer_db_move_');
  });

  tearDown(() {
    root.deleteSync(recursive: true);
  });

  test('moves the iOS database and its WAL out of Documents once', () async {
    final Directory documents = Directory(p.join(root.path, 'Documents'))
      ..createSync();
    final Directory databaseDirectory = Directory(
      p.join(root.path, 'Library', 'Application Support', 'database'),
    );
    final List<int> mainBytes = <int>[1, 2, 3, 4];
    final List<int> walBytes = <int>[5, 6, 7];
    File(p.join(documents.path, 'fluxer.sqlite')).writeAsBytesSync(mainBytes);
    File(
      p.join(documents.path, 'fluxer.sqlite-wal'),
    ).writeAsBytesSync(walBytes);

    final File moved = await moveLegacyIosDatabase(
      legacyDirectory: documents,
      databaseDirectory: databaseDirectory,
    );

    expect(moved.path, p.join(databaseDirectory.path, 'fluxer.sqlite'));
    expect(moved.readAsBytesSync(), mainBytes);
    expect(File('${moved.path}-wal').readAsBytesSync(), walBytes);
    expect(File(p.join(documents.path, 'fluxer.sqlite')).existsSync(), isFalse);
    expect(
      File(p.join(documents.path, 'fluxer.sqlite-wal')).existsSync(),
      isFalse,
    );

    final File again = await moveLegacyIosDatabase(
      legacyDirectory: documents,
      databaseDirectory: databaseDirectory,
    );

    expect(again.path, moved.path);
    expect(again.readAsBytesSync(), mainBytes);
    expect(File('${again.path}-wal').readAsBytesSync(), walBytes);
    expect(documents.listSync(), isEmpty);
  });

  group('copyPartyDatabaseFromSharedLocation', () {
    const String partyApi = 'https://65.109.219.246:8443/api/v1';
    const String officialApi = 'https://api.fluxer.app/v1';
    late File shared;
    late Directory databaseDirectory;

    setUp(() {
      shared = File(p.join(root.path, 'Documents', 'fluxer_app', 'fluxer.db'))
        ..parent.createSync(recursive: true);
      databaseDirectory = Directory(
        p.join(root.path, 'AppData', 'Roaming', 'Party', 'database'),
      );
    });

    String snapshotOn(String api) => InstanceConfigSnapshot(
      apiBaseUrl: api,
      gatewayUrl: '',
      displayDomain: Uri.parse(api).host,
    ).toJson();

    Database openShared(List<String?> snapshots) {
      final Database db = sqlite3.open(shared.path)
        ..execute('PRAGMA journal_mode=WAL;')
        ..execute(
          'CREATE TABLE auth_sessions '
          '(user_id TEXT PRIMARY KEY, instance_snapshot_json TEXT)',
        );
      for (int i = 0; i < snapshots.length; i++) {
        db.execute('INSERT INTO auth_sessions VALUES (?, ?)', <Object?>[
          'user-$i',
          snapshots[i],
        ]);
      }
      return db;
    }

    Future<File> copy() => copyPartyDatabaseFromSharedLocation(
      sharedDatabase: shared,
      databaseDirectory: databaseDirectory,
      partyApiBaseUrl: partyApi,
    );

    List<String> userIds(File file) {
      final Database db = sqlite3.open(file.path, mode: OpenMode.readOnly);
      try {
        return db
            .select('SELECT user_id FROM auth_sessions ORDER BY user_id')
            .map((Row row) => row['user_id'] as String)
            .toList();
      } finally {
        db.close();
      }
    }

    test('starts without Documents and copies once it is back', () async {
      openShared(<String?>[snapshotOn(partyApi)]).close();
      final Directory support = databaseDirectory.parent;
      Future<File> resolve(Future<Directory> Function() findDocuments) =>
          resolvePartyWindowsDatabase(
            support: support,
            findDocuments: findDocuments,
          );

      final File target = await resolve(
        () async => throw MissingPlatformDirectoryException('no Documents'),
      );
      expect(target.existsSync(), isFalse);
      expect(File('${target.path}.copy-pending').existsSync(), isTrue);

      await resolve(() async => Directory(p.join(root.path, 'Documents')));
      expect(userIds(target), <String>['user-0']);
      expect(File('${target.path}.copy-pending').existsSync(), isFalse);

      // Nothing is left to copy, so the folder is no longer needed.
      expect(
        (await resolve(() async => fail('asked for Documents'))).path,
        target.path,
      );
    });

    test(
      'copies a database whose accounts are all on Party, keeping the original',
      () async {
        // Left open, so the rows are still only in the WAL.
        final Database writer = openShared(<String?>[
          snapshotOn(partyApi),
          snapshotOn(partyApi),
        ]);
        addTearDown(writer.close);

        final File target = await copy();

        expect(target.path, p.join(databaseDirectory.path, 'fluxer.db'));
        expect(userIds(target), <String>['user-0', 'user-1']);
        expect(shared.existsSync(), isTrue);
        expect(userIds(shared), <String>['user-0', 'user-1']);
        expect(
          databaseDirectory.listSync().map((e) => p.basename(e.path)),
          <String>['fluxer.db'],
        );
      },
    );

    test('leaves a database with any account elsewhere alone', () async {
      for (final List<String?> sessions in <List<String?>>[
        <String?>[snapshotOn(officialApi)],
        <String?>[snapshotOn(partyApi), snapshotOn(officialApi)],
        <String?>[snapshotOn(partyApi), null],
        <String?>[snapshotOn('http://65.109.219.246:8443/api/v1')],
        <String?>[],
      ]) {
        if (shared.existsSync()) {
          shared.deleteSync();
        }
        openShared(sessions).close();

        final File target = await copy();

        expect(target.existsSync(), isFalse, reason: '$sessions');
        expect(shared.existsSync(), isTrue);
      }
    });

    test('never replaces a database Party already has', () async {
      openShared(<String?>[snapshotOn(partyApi)]).close();
      databaseDirectory.createSync(recursive: true);
      final File existing = File(p.join(databaseDirectory.path, 'fluxer.db'))
        ..writeAsBytesSync(<int>[9, 9]);

      final File target = await copy();

      expect(target.path, existing.path);
      expect(target.readAsBytesSync(), <int>[9, 9]);
    });

    void blockCopy() => Directory(
      p.join(databaseDirectory.path, 'fluxer.db.copying'),
    ).createSync(recursive: true);

    void unblockCopy() => Directory(
      p.join(databaseDirectory.path, 'fluxer.db.copying'),
    ).deleteSync();

    Database openOwn(File file) => sqlite3.open(file.path)
      ..execute('PRAGMA journal_mode=WAL;')
      ..execute(
        'CREATE TABLE IF NOT EXISTS auth_sessions '
        '(user_id TEXT PRIMARY KEY, instance_snapshot_json TEXT)',
      )
      ..execute(
        'CREATE TABLE IF NOT EXISTS local_settings '
        '(scope TEXT, key TEXT, value TEXT, PRIMARY KEY (scope, key))',
      );

    test('a copy that failed is made on a later start', () async {
      openShared(<String?>[snapshotOn(partyApi)]).close();
      blockCopy();

      final File first = await copy();
      openOwn(first).close();
      expect(userIds(first), isEmpty);
      unblockCopy();

      final File second = await copy();

      expect(userIds(second), <String>['user-0']);
      expect(userIds(shared), <String>['user-0']);
      expect(
        databaseDirectory.listSync().map((e) => p.basename(e.path)),
        <String>['fluxer.db'],
      );
    });

    test('a later copy never replaces a database with an account', () async {
      openShared(<String?>[snapshotOn(partyApi)]).close();
      blockCopy();
      final File first = await copy();
      openOwn(first)
        ..execute("INSERT INTO auth_sessions VALUES ('new-user', NULL)")
        ..close();
      unblockCopy();

      expect(userIds(await copy()), <String>['new-user']);

      // Signed out again: the decision to start over stands.
      openOwn(first)
        ..execute('DELETE FROM auth_sessions')
        ..close();
      expect(userIds(await copy()), isEmpty);
    });

    test(
      'a later copy never replaces a database of a player who signed in and out',
      () async {
        openShared(<String?>[snapshotOn(partyApi)]).close();
        blockCopy();
        final File first = await copy();
        openOwn(first)
          ..execute('INSERT INTO local_settings VALUES (?, ?, ?)', <Object?>[
            kAccountDataOwnerSettingId.scope,
            kAccountDataOwnerSettingId.key,
            'new-user',
          ])
          ..close();
        unblockCopy();

        expect(userIds(await copy()), isEmpty);
      },
    );

    test('a shared database that cannot be read is tried again', () async {
      shared.writeAsBytesSync(List<int>.filled(8192, 7));
      final File first = await copy();
      openOwn(first).close();
      shared.deleteSync();
      openShared(<String?>[snapshotOn(partyApi)]).close();

      expect(userIds(await copy()), <String>['user-0']);
    });

    test('documents that cannot be reached are tried again', () async {
      final Directory documents = shared.parent.parent
        ..deleteSync(recursive: true);
      final File first = await copy();
      databaseDirectory.createSync(recursive: true);
      openOwn(first).close();
      Directory(
        p.join(documents.path, 'fluxer_app'),
      ).createSync(recursive: true);
      openShared(<String?>[snapshotOn(partyApi)]).close();

      expect(userIds(await copy()), <String>['user-0']);
    });

    test('stops trying once the shared database is not for Party', () async {
      openShared(<String?>[snapshotOn(partyApi)]).close();
      blockCopy();
      final File first = await copy();
      openOwn(first).close();
      unblockCopy();
      shared.deleteSync();
      openShared(<String?>[snapshotOn(officialApi)]).close();

      await copy();

      expect(
        databaseDirectory.listSync().map((e) => p.basename(e.path)),
        <String>['fluxer.db'],
      );
      expect(userIds(first), isEmpty);
    });

    test('starts fresh when there is no shared database', () async {
      final File target = await copy();

      expect(target.path, p.join(databaseDirectory.path, 'fluxer.db'));
      expect(target.existsSync(), isFalse);
    });
  });
}
