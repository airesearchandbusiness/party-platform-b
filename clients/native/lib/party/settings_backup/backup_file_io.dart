import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings_backup/backup_document.dart';

/// What the player picked.
sealed class PartyBackupPick {
  const PartyBackupPick();
}

final class PartyBackupPickCancelled extends PartyBackupPick {
  const PartyBackupPickCancelled();
}

/// Larger than any settings file; not read to the end.
final class PartyBackupPickTooLarge extends PartyBackupPick {
  const PartyBackupPickTooLarge();
}

final class PartyBackupPickBytes extends PartyBackupPick {
  const PartyBackupPickBytes(this.bytes);

  final Uint8List bytes;
}

/// The system's save and open windows. Both calls may throw, and on Windows
/// may never complete: the plugin opens the window in an isolate whose
/// failures it does not report.
abstract interface class PartyBackupFileIo {
  /// False when the player cancelled.
  Future<bool> save(String fileName, Uint8List bytes, String dialogTitle);

  Future<PartyBackupPick> open(String dialogTitle);
}

final Provider<PartyBackupFileIo> partyBackupFileIoProvider =
    Provider<PartyBackupFileIo>(
      (Ref ref) => const _PickerFileIo(),
      name: 'partyBackupFileIo',
    );

class _PickerFileIo implements PartyBackupFileIo {
  const _PickerFileIo();

  // Keeps the file window in front of Party, also while Party is pinned on
  // top.
  static const WindowsOptions _windows = WindowsOptions(lockParentWindow: true);
  static const LinuxOptions _linux = LinuxOptions(lockParentWindow: true);

  @override
  Future<bool> save(
    String fileName,
    Uint8List bytes,
    String dialogTitle,
  ) async {
    final Uri? saved = await FilePicker.saveFile(
      fileName: fileName,
      bytes: bytes,
      mimeType: 'application/json',
      dialogTitle: dialogTitle,
      windowsOptions: _windows,
      linuxOptions: _linux,
    );
    return saved != null;
  }

  @override
  Future<PartyBackupPick> open(String dialogTitle) async {
    // Some phone file providers give JSON a generic type, which a filter
    // would grey out.
    final bool filter =
        currentPartySettingsPlatform == PartySettingsPlatform.desktop;
    final PlatformFile? file = await FilePicker.pickFile(
      dialogTitle: dialogTitle,
      type: filter ? FileType.custom : FileType.any,
      allowedExtensions: filter ? const <String>['json'] : null,
      windowsOptions: _windows,
      linuxOptions: _linux,
    );
    if (file == null) {
      return const PartyBackupPickCancelled();
    }
    // Often null; length() is no substitute, it reports 0 on an error.
    final int? size = file.lengthSync();
    if (size != null && size > kPartyBackupMaxBytes) {
      return const PartyBackupPickTooLarge();
    }
    final Uint8List? bytes = await readAtMost(
      file.readAsByteStream(),
      kPartyBackupMaxBytes,
    );
    return bytes == null
        ? const PartyBackupPickTooLarge()
        : PartyBackupPickBytes(bytes);
  }
}

/// All of [stream], or null as soon as it runs past [limit] bytes. The size
/// a picker reports may be missing or wrong, so this is what keeps a huge
/// file out of memory.
Future<Uint8List?> readAtMost(Stream<List<int>> stream, int limit) async {
  final BytesBuilder bytes = BytesBuilder(copy: false);
  await for (final List<int> chunk in stream) {
    if (bytes.length + chunk.length > limit) {
      return null;
    }
    bytes.add(chunk);
  }
  return bytes.takeBytes();
}
