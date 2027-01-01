import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/database/account_data_owner.dart';
import 'package:fluxer_app/core/database/local_data_notice.dart';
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
    if (_pendingCopyMarker(file).existsSync()) {
      await recordLocalDataNotice(LocalDataNotice.notBroughtOver);
    }
    if (_setAsideDamagedDatabase(file)) {
      await recordLocalDataNotice(LocalDataNotice.damaged);
    }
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
    return await resolvePartyWindowsDatabase(
      support: support,
      findDocuments: getApplicationDocumentsDirectory,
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

/// Asks for Documents only while there may be something to copy: Windows
/// reports an error when that folder is on a share or drive that is away.
@visibleForTesting
Future<File> resolvePartyWindowsDatabase({
  required Directory support,
  required Future<Directory> Function() findDocuments,
}) async {
  final Directory directory = Directory(p.join(support.path, 'database'));
  final File target = File(p.join(directory.path, _desktopDatabaseFileName));
  if (target.existsSync() && !_pendingCopyMarker(target).existsSync()) {
    return target;
  }
  Directory? documents;
  try {
    documents = await findDocuments();
  } on Object catch (error) {
    talker.warning('[Database] Documents not found: ${_describe(error)}');
  }
  return await copyPartyDatabaseFromSharedLocation(
    sharedDatabase: documents == null
        ? null
        : File(p.join(documents.path, 'fluxer_app', _desktopDatabaseFileName)),
    databaseDirectory: directory,
    partyApiBaseUrl: InstanceConstants.defaultApiBaseUrl,
  );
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

const int _kSqliteBusyTimeoutMs = 1000;
const List<Duration> _kCopyRetryDelays = <Duration>[
  Duration(milliseconds: 250),
  Duration(seconds: 1),
];

/// Left next to Party's database while the shared one still has to be copied.
File _pendingCopyMarker(File database) => File('${database.path}.copy-pending');

/// Returns Party's own desktop database, first copying the database at the
/// location Party used to share with upstream if that one demonstrably holds
/// Party's data: it has saved accounts and every one of them is on Party's
/// instance. The shared file is only read, never moved or deleted, since it
/// may belong to the upstream app. Without a copy Party starts signed out.
///
/// A [sharedDatabase] of null means that its folder cannot be reached. A copy
/// that fails is made on a later start, unless the player has signed in
/// to the new database meanwhile.
@visibleForTesting
Future<File> copyPartyDatabaseFromSharedLocation({
  required File? sharedDatabase,
  required Directory databaseDirectory,
  required String partyApiBaseUrl,
}) async {
  final File target = File(
    p.join(databaseDirectory.path, _desktopDatabaseFileName),
  );
  final File pending = _pendingCopyMarker(target);
  if (target.existsSync()) {
    if (!pending.existsSync()) {
      return target;
    }
    try {
      if (_hasBeenSignedInTo(target)) {
        pending.deleteSync();
        return target;
      }
    } on Object catch (error) {
      talker.warning(
        '[Database] Not replacing the new database: ${_describe(error)}',
      );
      return target;
    }
  }
  final File partial = File('${target.path}.copying');
  try {
    // A Documents folder on a network share or in the cloud can be away.
    if (sharedDatabase == null ||
        (!sharedDatabase.existsSync() &&
            !sharedDatabase.parent.parent.existsSync())) {
      throw const FileSystemException('Documents cannot be reached');
    }
    if (sharedDatabase.existsSync() &&
        await _copySharedDatabase(
          sharedDatabase: sharedDatabase,
          partial: partial,
          target: target,
          partyApi: Uri.parse(partyApiBaseUrl),
        )) {
      talker.info('[Database] Copied Party data out of the shared database');
    }
    if (pending.existsSync()) {
      pending.deleteSync();
    }
  } on Object catch (error) {
    talker.warning(
      '[Database] Shared database not copied, trying again on the next start: '
      '${_describe(error)}',
    );
    _leaveCopyPending(partial: partial, pending: pending);
  }
  return target;
}

void _leaveCopyPending({required File partial, required File pending}) {
  // The partial file first: it may be what fills the disk.
  for (final void Function() step in <void Function()>[
    () {
      if (partial.existsSync()) {
        partial.deleteSync();
      }
    },
    () => pending.createSync(recursive: true),
  ]) {
    try {
      step();
    } on Object catch (error) {
      talker.warning('[Database] After the failed copy: ${_describe(error)}');
    }
  }
}

/// Returns false, without copying, if the shared database is not Party's.
Future<bool> _copySharedDatabase({
  required File sharedDatabase,
  required File partial,
  required File target,
  required Uri partyApi,
}) async {
  for (int attempt = 0; ; attempt++) {
    try {
      final Database source = sqlite3.open(
        sharedDatabase.path,
        mode: OpenMode.readOnly,
      );
      try {
        source.execute('PRAGMA busy_timeout=$_kSqliteBusyTimeoutMs;');
        if (!_holdsOnlyAccountsOn(source, partyApi)) {
          return false;
        }
        await target.parent.create(recursive: true);
        if (partial.existsSync()) {
          partial.deleteSync();
        }
        // A consistent snapshot even if the other app is writing, WAL included.
        source.execute('VACUUM INTO ?', <Object?>[partial.path]);
      } finally {
        source.close();
      }
      await partial.rename(target.path);
      return true;
    } on Object catch (error) {
      if (attempt >= _kCopyRetryDelays.length || !_mayPassSoon(error)) {
        rethrow;
      }
      await Future<void>.delayed(_kCopyRetryDelays[attempt]);
    }
  }
}

bool _mayPassSoon(Object error) => switch (error) {
  SqliteException(:final int resultCode) =>
    resultCode != SqlError.SQLITE_FULL && !_isDamageCode(resultCode),
  FileSystemException() => true,
  _ => false,
};

/// Also folds the WAL into the file when it returns false, because the file is
/// then replaced and a WAL must not outlive its database.
bool _hasBeenSignedInTo(File file) {
  final Database database = sqlite3.open(file.path);
  try {
    database.execute('PRAGMA busy_timeout=$_kSqliteBusyTimeoutMs;');
    final bool signedIn =
        (_hasTable(database, 'auth_sessions') &&
            database
                .select('SELECT 1 FROM auth_sessions LIMIT 1')
                .isNotEmpty) ||
        (_hasTable(database, 'local_settings') &&
            database.select(
              'SELECT 1 FROM local_settings WHERE scope = ? AND key = ?',
              <Object?>[
                kAccountDataOwnerSettingId.scope,
                kAccountDataOwnerSettingId.key,
              ],
            ).isNotEmpty);
    if (!signedIn) {
      database.execute('PRAGMA journal_mode=DELETE;');
    }
    return signedIn;
  } finally {
    database.close();
  }
}

/// Renames a database SQLite cannot read, so that Party can start with a new
/// one. Nothing is deleted: drafts and device settings exist nowhere else.
bool _setAsideDamagedDatabase(File file) {
  if (!_isDamaged(file)) {
    return false;
  }
  try {
    String kept = '${file.path}.damaged';
    for (
      int i = 2;
      _sqliteFileSuffixes.any(
        (String suffix) => File('$kept$suffix').existsSync(),
      );
      i++
    ) {
      kept = '${file.path}.damaged$i';
    }
    for (final String suffix in _sqliteFileSuffixes) {
      final File part = File('${file.path}$suffix');
      if (part.existsSync()) {
        part.renameSync('$kept$suffix');
      }
    }
    // Without a file here, the next start could import an older database.
    file.createSync();
    talker.error('[Database] Damaged database set aside, starting a new one');
    return true;
  } on Object catch (error) {
    talker.error(
      '[Database] Damaged database not set aside: ${_describe(error)}',
    );
    return false;
  }
}

bool _isDamaged(File file) {
  if (!file.existsSync()) {
    return false;
  }
  try {
    final Database database = sqlite3.open(file.path, mode: OpenMode.readOnly);
    try {
      database.select('SELECT count(*) FROM sqlite_master');
    } finally {
      database.close();
    }
    return false;
  } on SqliteException catch (error) {
    return _isDamageCode(error.resultCode);
  }
}

bool _isDamageCode(int resultCode) =>
    resultCode == SqlError.SQLITE_NOTADB ||
    resultCode == SqlError.SQLITE_CORRUPT;

/// Without the error's own text, which names the player's folders.
String _describe(Object error) => switch (error) {
  SqliteException(:final int extendedResultCode) =>
    'SQLite error $extendedResultCode',
  FileSystemException(:final OSError? osError) =>
    'file error ${osError?.errorCode}',
  _ => '${error.runtimeType}',
};

bool _hasTable(Database database, String name) => database.select(
  "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?",
  <Object?>[name],
).isNotEmpty;

bool _holdsOnlyAccountsOn(Database database, Uri instanceApi) {
  if (!_hasTable(database, 'auth_sessions')) {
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
