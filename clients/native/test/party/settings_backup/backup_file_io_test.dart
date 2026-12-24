import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/settings_backup/backup_document.dart';
import 'package:fluxer_app/party/settings_backup/backup_file_io.dart';

import 'support/backup_test_support.dart';

/// Stands for the plugin and keeps what it was asked.
class _FakePicker extends FilePickerPlatform {
  PlatformFile? picked;
  Uri? savedTo;
  Map<String, Object?> asked = <String, Object?>{};

  @override
  Future<PlatformFile?> pickFile({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    void Function(FilePickerStatus)? onFileLoading,
    int compressionQuality = 0,
    AndroidOptions androidOptions = const AndroidOptions(),
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    asked = <String, Object?>{
      'title': dialogTitle,
      'type': type,
      'extensions': allowedExtensions,
      'windowsLock': windowsOptions.lockParentWindow,
      'linuxLock': linuxOptions.lockParentWindow,
    };
    return picked;
  }

  @override
  Future<Uri?> saveFile({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
    String? dialogTitle,
    String? initialDirectory,
    void Function(FilePickerStatus)? onFileSaving,
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    asked = <String, Object?>{
      'name': fileName,
      'bytes': bytes,
      'mimeType': mimeType,
      'title': dialogTitle,
      'windowsLock': windowsOptions.lockParentWindow,
      'linuxLock': linuxOptions.lockParentWindow,
    };
    return savedTo;
  }
}

/// A picked file whose reported size may be missing or wrong. Anything but
/// lengthSync and the stream throws, as length() and readAsBytes() must not
/// be used.
final class _PickedFile extends PlatformFile {
  _PickedFile({required this.reported, required this.chunks});

  final int? reported;
  final List<Uint8List> chunks;
  int chunksRead = 0;

  @override
  int? lengthSync() => reported;

  @override
  Stream<Uint8List> readAsByteStream() async* {
    for (final Uint8List chunk in chunks) {
      chunksRead++;
      yield chunk;
    }
  }

  @override
  Object? noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('reads everything up to the limit, exactly', () async {
    expect(
      await readAtMost(
        Stream<List<int>>.fromIterable(<List<int>>[
          <int>[1, 2],
          <int>[],
          <int>[3],
        ]),
        3,
      ),
      Uint8List.fromList(<int>[1, 2, 3]),
    );
    expect(await readAtMost(const Stream<List<int>>.empty(), 3), isEmpty);
  });

  test('stops reading once a file runs past the limit', () async {
    int sent = 0;
    bool stopped = false;
    Stream<List<int>> endless() async* {
      try {
        while (true) {
          sent++;
          yield Uint8List(10);
        }
      } finally {
        stopped = true;
      }
    }

    expect(await readAtMost(endless(), 25), isNull);
    expect(sent, 3);
    expect(stopped, isTrue);
  });

  test('passes a read error on', () {
    expect(
      readAtMost(Stream<List<int>>.error(StateError('gone')), 3),
      throwsStateError,
    );
  });

  group('the system file windows', () {
    late _FakePicker picker;
    late PartyBackupFileIo io;
    setUp(() {
      final FilePickerPlatform real = FilePickerPlatform.instance;
      FilePickerPlatform.instance = picker = _FakePicker();
      final ProviderContainer container = ProviderContainer();
      io = container.read(partyBackupFileIoProvider);
      addTearDown(() {
        container.dispose();
        FilePickerPlatform.instance = real;
      });
    });

    test('returns the picked file', () async {
      picker.picked = _PickedFile(
        reported: 3,
        chunks: <Uint8List>[
          Uint8List.fromList(<int>[1, 2]),
          Uint8List.fromList(<int>[3]),
        ],
      );
      final PartyBackupPick pick = await io.open('Load');
      expect((pick as PartyBackupPickBytes).bytes, <int>[1, 2, 3]);
    });

    test('takes a file of exactly the limit', () async {
      picker.picked = _PickedFile(
        reported: kPartyBackupMaxBytes,
        chunks: <Uint8List>[Uint8List(kPartyBackupMaxBytes)],
      );
      expect(await io.open('Load'), isA<PartyBackupPickBytes>());
    });

    for (final int? reported in <int?>[null, 0, 10]) {
      test('stops reading a huge file that reports $reported bytes', () async {
        final _PickedFile file = _PickedFile(
          reported: reported,
          chunks: List<Uint8List>.filled(8, Uint8List(kPartyBackupMaxBytes)),
        );
        picker.picked = file;
        expect(await io.open('Load'), isA<PartyBackupPickTooLarge>());
        expect(file.chunksRead, 2);
      });
    }

    test('does not open a file that says it is too large', () async {
      final _PickedFile file = _PickedFile(
        reported: kPartyBackupMaxBytes + 1,
        chunks: <Uint8List>[Uint8List(1)],
      );
      picker.picked = file;
      expect(await io.open('Load'), isA<PartyBackupPickTooLarge>());
      expect(file.chunksRead, 0);
    });

    test('knows when the player cancelled', () async {
      expect(await io.open('Load'), isA<PartyBackupPickCancelled>());
      expect(await io.save('a.json', Uint8List(1), 'Save'), isFalse);
    });

    for (final (TargetPlatform platform, FileType type, List<String>? only)
        in <(TargetPlatform, FileType, List<String>?)>[
          (TargetPlatform.windows, FileType.custom, <String>['json']),
          (TargetPlatform.macOS, FileType.custom, <String>['json']),
          (TargetPlatform.linux, FileType.custom, <String>['json']),
          (TargetPlatform.android, FileType.any, null),
          (TargetPlatform.iOS, FileType.any, null),
        ]) {
      test('asks for ${type.name} files on ${platform.name}', () async {
        useBackupPlatform(platform);
        await io.open('Load');
        expect(picker.asked, <String, Object?>{
          'title': 'Load',
          'type': type,
          'extensions': only,
          'windowsLock': true,
          'linuxLock': true,
        });
      });
    }

    test('saves as JSON, in front of the app', () async {
      picker.savedTo = Uri.file('/somewhere/a.json', windows: false);
      final Uint8List bytes = Uint8List.fromList(<int>[1, 2, 3]);
      expect(await io.save('a.json', bytes, 'Save'), isTrue);
      expect(picker.asked, <String, Object?>{
        'name': 'a.json',
        'bytes': bytes,
        'mimeType': 'application/json',
        'title': 'Save',
        'windowsLock': true,
        'linuxLock': true,
      });
    });
  });
}
