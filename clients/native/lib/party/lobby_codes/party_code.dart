import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';

/// Longer messages are cut here; a token the cut goes through is dropped.
const int kPartyCodeScanLimit = 4000;

/// How many codes one message can show.
const int kPartyCodesPerMessage = 3;
const int kPartyPasswordMaxLength = 64;
const int kPartyHostMaxLength = 100;

/// How many messages the "copy the latest code" key looks through.
const int kLatestCodeMessageLimit = 200;

enum PartyCodeKind {
  /// A console line: `connect 203.0.113.5:27015; password x`.
  connect,

  /// A server address.
  address,

  /// A lobby, room or map code.
  code,
}

/// Something in a message that a player would otherwise retype.
@immutable
final class PartyCode {
  const PartyCode({
    required this.kind,
    required this.copyText,
    required this.displayText,
    required this.start,
    this.hasPassword = false,
  });

  final PartyCodeKind kind;

  /// Exactly what goes on the clipboard. May hold a server password, so it
  /// is never shown or logged.
  final String copyText;

  /// The code or address. Never holds the password.
  final String displayText;

  final bool hasPassword;

  /// Offset in the message content, in code units.
  final int start;

  @override
  bool operator ==(Object other) =>
      other is PartyCode &&
      other.kind == kind &&
      other.copyText == copyText &&
      other.displayText == displayText &&
      other.hasPassword == hasPassword &&
      other.start == start;

  @override
  int get hashCode =>
      Object.hash(kind, copyText, displayText, hasPassword, start);

  @override
  String toString() =>
      'PartyCode(${kind.name}, start: $start, hasPassword: $hasPassword)';
}

/// Whether codes in [m] count, for the chips and for the key alike. The
/// player's own messages, bots and webhooks do.
bool isPartyCodeEligible(Message m) =>
    m.isUserMessage &&
    !m.isClientSystemMessage &&
    !m.isSending &&
    !m.hasFailed &&
    !m.isCrosspostSourceDeleted &&
    m.content.isNotEmpty;
