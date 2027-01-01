import 'dart:convert';

import 'package:cross_file/cross_file.dart';
import 'package:fluxer_app/core/utils/uri_decode.dart';
import 'package:fluxer_app/features/chat/utils/attachments/attachment_mime_utils.dart';
import 'package:path/path.dart' as path_lib;

final RegExp _genericImagePickerTempBasenamePattern = RegExp(
  r'^image_picker(?:[._][^./\\]+)?\.\w+$',
  caseSensitive: false,
);

bool isGenericImagePickerTempBasename(String basename) {
  final String trimmed = basename.trim();
  if (trimmed.isEmpty) {
    return false;
  }
  return _genericImagePickerTempBasenamePattern.hasMatch(trimmed);
}

String rawUploadFilenameForSanitization({
  required String name,
  required String path,
  String? explicitName,
}) {
  final String explicit = explicitName?.trim() ?? '';
  if (explicit.isNotEmpty) {
    return explicit;
  }
  final String fromName = name.trim();
  final String fromPath = path.trim().isNotEmpty
      ? path_lib.basename(path.trim())
      : '';
  if (fromPath.isNotEmpty && !isGenericImagePickerTempBasename(fromPath)) {
    return fromPath;
  }
  if (fromName.isNotEmpty && !isGenericImagePickerTempBasename(fromName)) {
    return fromName;
  }
  String candidate = fromName.isNotEmpty ? fromName : fromPath;
  final String lower = candidate.toLowerCase();
  final String pathLower = fromPath.toLowerCase();
  if (!lower.contains('image_picker') && pathLower.contains('image_picker')) {
    candidate = fromPath;
  }
  return candidate.isNotEmpty ? candidate : 'attachment.bin';
}

String resolveUploadFilename({required XFile file, String? explicitName}) {
  return sanitizeAttachmentFilename(
    rawUploadFilenameForSanitization(
      name: file.name,
      path: file.path,
      explicitName: explicitName,
    ),
    mimeType: file.mimeType,
  );
}

String? uploadFilenameOverrideFromPickerXFile(XFile file) {
  final String basename = path_lib.basename(file.path.trim());
  if (basename.isEmpty || isGenericImagePickerTempBasename(basename)) {
    return null;
  }
  return basename;
}

final RegExp _unsafeFilenameCharacters = RegExp(r'[/\\:*?"<>|\x00-\x1f\x7f]');
final RegExp _dotsOnly = RegExp(r'^\.+$');

String stripUnsafeFilenameCharacters(String name) {
  final String replaced = name
      .replaceAll(_unsafeFilenameCharacters, '_')
      .trim();
  if (_dotsOnly.hasMatch(replaced)) {
    return '';
  }
  return replaced;
}

/// Bytes, as most file systems allow 255 for a whole name.
const int _kMaxDownloadFilenameBytes = 200;

final RegExp _whitespaceRun = RegExp(r'\s+');
// C1 controls, and the zero-width and direction characters that can make
// "exe.png" read as another name.
final RegExp _invisibleFilenameCharacters = RegExp(
  '[\u0080-\u009f\u00ad\u061c\u200b-\u200f\u202a-\u202e'
  '\u2060-\u206f\ufeff]',
);
final RegExp _trailingDotsAndSpaces = RegExp(r'[. ]+$');
final RegExp _windowsReservedName = RegExp(
  r'^(?:con|prn|aux|nul|conin\$|conout\$|(?:com|lpt)[0-9\u00b9\u00b2\u00b3]) *(?:\.|$)',
  caseSensitive: false,
);
final RegExp _filenameExtension = RegExp(r'\.[A-Za-z0-9]{1,10}$');

/// [name] as a file name every system accepts, empty when nothing is left.
String safeDownloadFilename(String name) {
  final String cleaned = stripUnsafeFilenameCharacters(
    name
        .replaceAll(_invisibleFilenameCharacters, '')
        .replaceAll(_whitespaceRun, ' '),
  ).replaceFirst(_trailingDotsAndSpaces, '');
  final String allowed = _windowsReservedName.hasMatch(cleaned)
      ? '_$cleaned'
      : cleaned;
  return _shortenFilename(allowed);
}

String _shortenFilename(String name) {
  if (utf8.encode(name).length <= _kMaxDownloadFilenameBytes) {
    return name;
  }
  final String extension = _filenameExtension.stringMatch(name) ?? '';
  final StringBuffer stem = StringBuffer();
  int room = _kMaxDownloadFilenameBytes - extension.length;
  for (final int rune
      in name.substring(0, name.length - extension.length).runes) {
    final String character = String.fromCharCode(rune);
    room -= utf8.encode(character).length;
    if (room < 0) {
      break;
    }
    stem.write(character);
  }
  return '${stem.toString().replaceFirst(_trailingDotsAndSpaces, '')}$extension';
}

const Set<String> _mediaExtensions = <String>{
  'jpg', 'jpeg', 'png', 'gif', 'webp', 'heic', 'heif', 'avif', 'bmp', 'jxl', //
  'mp4', 'webm', 'mov', 'm4v', 'mkv', //
  'mp3', 'wav', 'ogg', 'oga', 'opus', 'm4a', 'flac', 'aac',
};

/// [name] with the extension of the media at [url], unless it has one. A dot
/// alone is no extension: an embed title can be "Patch 1.2".
String withMediaExtension(
  String name, {
  required String url,
  String? contentType,
}) {
  if (_isMediaExtension(_filenameExtension.stringMatch(name.trim()))) {
    return name;
  }
  final Uri? uri = Uri.tryParse(url);
  // A proxy can convert the image, whatever its original type was.
  final String? format = uri == null
      ? null
      : decodeQueryParameters(uri)?['format'];
  final String fromType = attachmentExtensionForMime(
    contentType?.split(';').first.trim(),
  );
  for (final String? extension in <String?>[
    if (format != null) '.$format',
    fromType,
    _filenameExtension.stringMatch(uri?.path ?? ''),
  ]) {
    if (_isMediaExtension(extension)) {
      return '$name${extension!.toLowerCase()}';
    }
  }
  return name;
}

bool _isMediaExtension(String? dotted) =>
    dotted != null &&
    dotted.isNotEmpty &&
    _mediaExtensions.contains(dotted.substring(1).toLowerCase());

String sanitizeAttachmentFilename(String name, {String? mimeType}) {
  final String trimmed = stripUnsafeFilenameCharacters(name);
  if (!isGenericImagePickerTempBasename(trimmed)) {
    return filenameForMimeType(trimmed, mimeType: mimeType);
  }
  final String ext = _extensionFromFilename(trimmed);
  final String fromMime = attachmentExtensionForMime(mimeType);
  final String effectiveExt = ext.isNotEmpty ? ext : fromMime;
  final bool asVideo =
      _isVideoMime(mimeType) || _isVideoExtension(effectiveExt);
  final String prefix = asVideo ? 'video' : 'image';
  final String resolved = effectiveExt.isNotEmpty
      ? '$prefix$effectiveExt'
      : (asVideo ? 'video.mp4' : 'image.jpg');
  return filenameForMimeType(resolved, mimeType: mimeType);
}

String filenameForMimeType(
  String name, {
  String? mimeType,
  String defaultStem = 'attachment',
}) {
  final String trimmed = stripUnsafeFilenameCharacters(name);
  if (mimeType == null || mimeType.isEmpty) {
    return trimmed.isNotEmpty ? trimmed : '$defaultStem.bin';
  }
  final String dottedExt = attachmentExtensionForMime(mimeType);
  if (dottedExt.isEmpty) {
    return trimmed.isNotEmpty ? trimmed : defaultStem;
  }
  final String base = trimmed.isNotEmpty ? trimmed : defaultStem;
  final String currentExt = _extensionFromFilename(base);
  if (currentExt.isEmpty) {
    return '$base$dottedExt';
  }
  if (currentExt == '.bin') {
    final int dot = base.lastIndexOf('.');
    final String stem = dot > 0 ? base.substring(0, dot) : defaultStem;
    return '$stem$dottedExt';
  }
  return base;
}

String _extensionFromFilename(String name) {
  final int dot = name.lastIndexOf('.');
  if (dot <= 0 || dot >= name.length - 1) {
    return '';
  }
  final String ext = name.substring(dot).toLowerCase();
  if (ext.length > 12) {
    return '';
  }
  return ext;
}

bool _isVideoMime(String? mimeType) {
  if (mimeType == null) {
    return false;
  }
  return mimeType.toLowerCase().startsWith('video/');
}

bool _isVideoExtension(String extLower) {
  switch (extLower) {
    case '.mp4':
    case '.mov':
    case '.m4v':
    case '.webm':
    case '.mkv':
      return true;
    default:
      return false;
  }
}
