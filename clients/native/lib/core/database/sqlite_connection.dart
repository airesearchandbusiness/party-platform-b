import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/database/query_stats_interceptor.dart';
import 'package:fluxer_app/core/database/sqlite_pragmas.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

const int kSqliteReadPoolSize = 2;

QueryExecutor openFluxerSqliteConnection({int readPool = kSqliteReadPoolSize}) {
  final QueryExecutor executor = LazyDatabase(() async {
    final File file = await _resolveDatabaseFile();
    await file.parent.create(recursive: true);
    return NativeDatabase.createInBackground(
      file,
      setup: driftSqliteSetup(isMobile: isFluxerNativeMobileOs),
      readPool: readPool,
    );
  });
  if (!kFluxerQueryStatsEnabled) {
    return executor;
  }
  return executor.interceptWith(QueryStatsInterceptor(log: talker.info));
}

const String _iosDatabaseFileName = 'fluxer.sqlite';
const String _desktopDatabaseFileName = 'fluxer.db';
const List<String> _sqliteFileSuffixes = <String>[
  '-wal',
  '-shm',
  '-journal',
  '',
];

Future<File> _resolveDatabaseFile() async {
  if (Platform.isWindows) {
    // Documents\fluxer_app is shared with upstream's Windows build, which
    // signs Party out (and the other way round) since tokens are per app.
    // The support directory is Party's own (named from Runner.rc), next to
    // its token store.
    final Directory support = await getApplicationSupportDirectory();
    final Directory documents = await getApplicationDocumentsDirectory();
    return await copyPartyDatabaseFromSharedLocation(
      sharedDatabase: File(
        p.join(documents.path, 'fluxer_app', _desktopDatabaseFileName),
      ),
      databaseDirectory: Directory(p.join(support.path, 'database')),
      partyApiBaseUrl: InstanceConstants.defaultApiBaseUrl,
    );
  }
  if (isFluxerDesktopOs) {
    final Directory dir = await getApplicationDocumentsDirectory();
    return File(p.join(dir.path, 'fluxer_app', _desktopDatabaseFileName));
  }
  if (Platform.isIOS) {
    final Directory support = await getApplicationSupportDirectory();
    final Directory documents = await getApplicationDocumentsDirectory();
    return await moveLegacyIosDatabase(
      legacyDirectory: documents,
      databaseDirectory: Directory(p.join(support.path, 'database')),
    );
  }
  final Directory dir = await getApplicationDocumentsDirectory();
  return File(p.join(dir.path, 'fluxer.sqlite'));
}

@visibleForTesting
Future<File> moveLegacyIosDatabase({
  required Directory legacyDirectory,
  required Directory databaseDirectory,
}) async {
  final File target = File(
    p.join(databaseDirectory.path, _iosDatabaseFileName),
  );
  final File legacy = File(p.join(legacyDirectory.path, _iosDatabaseFileName));
  if (target.existsSync() || !legacy.existsSync()) {
    return target;
  }
  await databaseDirectory.create(recursive: true);
  for (final String suffix in _sqliteFileSuffixes) {
    final File source = File('${legacy.path}$suffix');
    if (source.existsSync()) {
      await source.rename('${target.path}$suffix');
    }
  }
  return target;
}

/// Returns Party's own desktop database, first copying the database at the
/// location Party used to share with upstream if that one demonstrably holds
/// Party's data: it has saved accounts and every one of them is on Party's
/// instance. The shared file is only read, never moved or deleted, since it
/// may belong to the upstream app. Without a copy Party starts signed out.
@visibleForTesting
Future<File> copyPartyDatabaseFromSharedLocation({
  required File sharedDatabase,
  required Directory databaseDirectory,
  required String partyApiBaseUrl,
}) async {
  final File target = File(
    p.join(databaseDirectory.path, _desktopDatabaseFileName),
  );
  if (target.existsSync() || !sharedDatabase.existsSync()) {
    return target;
  }
  final File partial = File('${target.path}.copying');
  try {
    final Database source = sqlite3.open(
      sharedDatabase.path,
      mode: OpenMode.readOnly,
    );
    try {
      if (!_holdsOnlyAccountsOn(source, Uri.parse(partyApiBaseUrl))) {
        return target;
      }
      await databaseDirectory.create(recursive: true);
      if (partial.existsSync()) {
        partial.deleteSync();
      }
      // A consistent snapshot even if the other app is writing, WAL included.
      source.execute('VACUUM INTO ?', <Object?>[partial.path]);
    } finally {
      source.close();
    }
    await partial.rename(target.path);
    talker.info('[Database] Copied Party data out of the shared database');
  } on Object catch (error) {
    talker.warning('[Database] Not copying the shared database: $error');
    if (partial.existsSync()) {
      partial.deleteSync();
    }
  }
  return target;
}

bool _holdsOnlyAccountsOn(Database database, Uri instanceApi) {
  final bool hasSessions = database
      .select(
        "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'auth_sessions'",
      )
      .isNotEmpty;
  if (!hasSessions) {
    return false;
  }
  final ResultSet sessions = database.select(
    'SELECT instance_snapshot_json FROM auth_sessions',
  );
  if (sessions.isEmpty) {
    return false;
  }
  for (final Row session in sessions) {
    final Object? json = session['instance_snapshot_json'];
    if (json is! String || json.isEmpty) {
      return false;
    }
    final Uri? api = Uri.tryParse(
      InstanceConfigSnapshot.fromJson(json).apiBaseUrl,
    );
    if (api == null ||
        api.scheme != instanceApi.scheme ||
        api.authority != instanceApi.authority) {
      return false;
    }
  }
  return true;
}
