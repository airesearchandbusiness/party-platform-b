import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/sqlite_connection.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:path/path.dart' as p;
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

    test('starts fresh when there is no shared database', () async {
      final File target = await copy();

      expect(target.path, p.join(databaseDirectory.path, 'fluxer.db'));
      expect(target.existsSync(), isFalse);
    });
  });
}
