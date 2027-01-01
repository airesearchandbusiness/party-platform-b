import 'dart:io';
import 'dart:math';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/database/local_data_notice.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory root;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    SharedPreferences.setMockInitialValues(<String, Object>{});
    root = Directory.systemTemp.createTempSync('fluxer_db_damaged_');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => root.path,
        );
  });

  tearDown(() {
    root.deleteSync(recursive: true);
  });

  List<File> files() =>
      root.listSync(recursive: true).whereType<File>().toList(growable: false);

  File databaseFile() => files().singleWhere(
    (File file) =>
        <String>['fluxer.db', 'fluxer.sqlite'].contains(p.basename(file.path)),
  );

  // Drift closes its reading connections after close() returns, and a WAL they
  // leave behind would repair the damage these tests do.
  Future<void> closeAndSettle(FluxerDatabase database) async {
    await database.close();
    final String path = databaseFile().path;
    for (int i = 0; i < 100 && File('$path-wal').existsSync(); i++) {
      sqlite3.open(path)
        ..select('SELECT count(*) FROM sqlite_master')
        ..close();
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
  }

  Future<List<AuthSession>> openAndRead() async {
    final FluxerDatabase database = FluxerDatabase();
    final List<AuthSession> sessions = await database.authSessionDao
        .getAllSessions();
    await closeAndSettle(database);
    return sessions;
  }

  Future<File> createDatabase() async {
    final FluxerDatabase database = FluxerDatabase();
    await database.authSessionDao.saveSessionMetadata(userId: 'user-1');
    await closeAndSettle(database);
    return databaseFile();
  }

  List<File> damagedFiles() =>
      files().where((File file) => file.path.contains('.damaged')).toList();

  test('an error from the database is known as one', () async {
    final FluxerDatabase database = FluxerDatabase();
    await database.customStatement('DROP TABLE auth_sessions');
    Object? error;
    try {
      await database.authSessionDao.getAllSessions();
    } on Object catch (e) {
      error = e;
    }
    await database.close();

    expect(isLocalDatabaseError(error!), isTrue);
    expect(isLocalDatabaseError(StateError('network')), isFalse);
  });

  test('a healthy database is left as it is', () async {
    await createDatabase();

    expect((await openAndRead()).single.userId, 'user-1');
    expect(damagedFiles(), isEmpty);
    expect(await takeLocalDataNotice(), isNull);
  });

  test('a copy that is still to be made is reported', () async {
    final File file = await createDatabase();
    File('${file.path}.copy-pending').createSync();

    await openAndRead();

    expect(await takeLocalDataNotice(), LocalDataNotice.notBroughtOver);
  });

  for (final (String name, List<int> bytes) in <(String, List<int>)>[
    ('random bytes', List<int>.generate(8192, (_) => Random(1).nextInt(256))),
    ('zeros', List<int>.filled(8192, 0)),
  ]) {
    test('a database overwritten with $name is set aside', () async {
      final File file = await createDatabase();
      file.writeAsBytesSync(bytes);

      expect(await openAndRead(), isEmpty);

      expect(await takeLocalDataNotice(), LocalDataNotice.damaged);
      expect(damagedFiles().single.readAsBytesSync(), bytes);
      expect(await openAndRead(), isEmpty);
      expect(damagedFiles(), hasLength(1));
    });
  }

  test('a truncated database is set aside and keeps its WAL', () async {
    final File file = await createDatabase();
    final List<int> bytes = file.readAsBytesSync().sublist(0, 8192);
    file.writeAsBytesSync(bytes);
    File('${file.path}-wal').writeAsBytesSync(<int>[1, 2, 3]);

    expect(await openAndRead(), isEmpty);

    expect(File('${file.path}.damaged').readAsBytesSync(), bytes);
    expect(File('${file.path}.damaged-wal').readAsBytesSync(), <int>[1, 2, 3]);
  });

  test('a second damaged database does not replace the first', () async {
    final File file = await createDatabase();
    file.writeAsBytesSync(List<int>.filled(8192, 1));
    await openAndRead();
    file.writeAsBytesSync(List<int>.filled(8192, 2));
    await openAndRead();

    expect(
      damagedFiles().map((File file) => file.readAsBytesSync().first).toSet(),
      <int>{1, 2},
    );
  });

  test('a database another program holds is not set aside', () async {
    final File file = await createDatabase();
    final Database holder = sqlite3.open(file.path)
      ..execute('PRAGMA journal_mode=DELETE;')
      ..execute('BEGIN EXCLUSIVE');

    await expectLater(openAndRead(), throwsA(anything));
    holder
      ..execute('ROLLBACK')
      ..close();

    expect(damagedFiles(), isEmpty);
    expect((await openAndRead()).single.userId, 'user-1');
  });
}
