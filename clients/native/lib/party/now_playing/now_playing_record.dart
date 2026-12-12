import 'package:flutter/foundation.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_dart/export.dart' show CustomStatusResponse;

/// The status Party set for one account, kept on the device so a run after
/// a crash can clear or restore it.
@immutable
class NowPlayingRecord {
  const NowPlayingRecord({
    required this.userId,
    required this.ownedText,
    required this.expiresAt,
    this.savedPrevious,
  });

  final String userId;

  /// The exact text Party sent.
  final String ownedText;

  /// The expiry Party sent.
  final DateTime expiresAt;

  /// The player's own status, to put back afterwards.
  final CustomStatusResponse? savedPrevious;

  @override
  bool operator ==(Object other) =>
      other is NowPlayingRecord &&
      other.userId == userId &&
      other.ownedText == ownedText &&
      other.expiresAt.isAtSameMomentAs(expiresAt) &&
      _sameStatus(other.savedPrevious, savedPrevious);

  @override
  int get hashCode => Object.hash(
    userId,
    ownedText,
    expiresAt.millisecondsSinceEpoch,
    savedPrevious?.text,
    savedPrevious?.emojiId,
    savedPrevious?.emojiName,
    savedPrevious?.expiresAt?.millisecondsSinceEpoch,
  );

  @override
  String toString() => 'NowPlayingRecord(user: $userId, expires: $expiresAt)';
}

bool _sameStatus(CustomStatusResponse? a, CustomStatusResponse? b) {
  if (a == null || b == null) {
    return a == null && b == null;
  }
  return a.text == b.text &&
      a.emojiId == b.emojiId &&
      a.emojiName == b.emojiName &&
      a.expiresAt?.millisecondsSinceEpoch ==
          b.expiresAt?.millisecondsSinceEpoch;
}

/// The crash record. Device-local; deliberately not listed in the Gaming
/// section, so the page's reset action never wipes it in the middle of a
/// game.
final class NowPlayingRecordSetting extends PartySetting<NowPlayingRecord?> {
  const NowPlayingRecordSetting() : super(_name, defaultValue: null);

  static const String _name = 'party_now_playing_record';

  @override
  NowPlayingRecord? decode(Object? json) {
    if (json is! Map<String, Object?>) {
      return null;
    }
    final Object? userId = json['userId'];
    final Object? ownedText = json['ownedText'];
    final Object? expiresAt = json['expiresAt'];
    if (userId is! String ||
        userId.isEmpty ||
        ownedText is! String ||
        ownedText.isEmpty ||
        expiresAt is! String) {
      return null;
    }
    final DateTime? expires = DateTime.tryParse(expiresAt);
    if (expires == null) {
      return null;
    }
    final Object? saved = json['savedPrevious'];
    CustomStatusResponse? previous;
    if (saved != null) {
      if (saved is! Map<String, Object?>) {
        return null;
      }
      final Object? text = saved['text'];
      final Object? emojiId = saved['emoji_id'];
      final Object? emojiName = saved['emoji_name'];
      final Object? savedExpiry = saved['expires_at'];
      if ((text != null && text is! String) ||
          (emojiId != null && emojiId is! String) ||
          (emojiName != null && emojiName is! String) ||
          (savedExpiry != null && savedExpiry is! String)) {
        return null;
      }
      final DateTime? previousExpiry = savedExpiry is String
          ? DateTime.tryParse(savedExpiry)
          : null;
      if (savedExpiry is String && previousExpiry == null) {
        return null;
      }
      previous = CustomStatusResponse(
        text: text as String?,
        emojiId: emojiId as String?,
        emojiName: emojiName as String?,
        expiresAt: previousExpiry,
        emojiAnimated: false,
      );
    }
    return NowPlayingRecord(
      userId: userId,
      ownedText: ownedText,
      expiresAt: expires,
      savedPrevious: previous,
    );
  }

  @override
  Object? encode(NowPlayingRecord? value) {
    if (value == null) {
      return null;
    }
    final CustomStatusResponse? saved = value.savedPrevious;
    return <String, Object?>{
      'userId': value.userId,
      'ownedText': value.ownedText,
      'expiresAt': value.expiresAt.toUtc().toIso8601String(),
      if (saved != null)
        'savedPrevious': <String, Object?>{
          'text': saved.text,
          'emoji_id': saved.emojiId,
          'emoji_name': saved.emojiName,
          'expires_at': saved.expiresAt?.toUtc().toIso8601String(),
        },
    };
  }
}

/// The crash record setting.
const NowPlayingRecordSetting kNowPlayingRecord = NowPlayingRecordSetting();
