import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/party/lobby_codes/party_code.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_detector.dart';

/// What the "copy the latest code" key found in the open channel.
sealed class LatestPartyCode {
  const LatestPartyCode();
}

final class LatestPartyCodeFound extends LatestPartyCode {
  const LatestPartyCodeFound({required this.code, required this.message});

  final PartyCode code;
  final Message message;
}

final class LatestPartyCodeNone extends LatestPartyCode {
  const LatestPartyCodeNone();
}

/// The channel is still loading, so nothing can be said yet.
final class LatestPartyCodeStillLoading extends LatestPartyCode {
  const LatestPartyCodeStillLoading();
}

/// The player is reading history: a loaded code may be an old one.
final class LatestPartyCodeNewerNotLoaded extends LatestPartyCode {
  const LatestPartyCodeNewerNotLoaded();
}

/// The newest code in [messages], which are oldest first as the chat holds
/// them. Messages for which [isHidden] is true (a blocked person, a marked
/// spammer) never count.
LatestPartyCode findLatestPartyCode({
  required List<Message> messages,
  required bool hasMoreNewerMessages,
  required bool isLoading,
  required bool Function(Message) isHidden,
}) {
  if (isLoading && messages.isEmpty) {
    return const LatestPartyCodeStillLoading();
  }
  if (hasMoreNewerMessages) {
    return const LatestPartyCodeNewerNotLoaded();
  }
  int checked = 0;
  for (final Message message in messages.reversed) {
    if (!isPartyCodeEligible(message) || isHidden(message)) {
      continue;
    }
    final List<PartyCode> codes = detectPartyCodes(message.content);
    if (codes.isNotEmpty) {
      return LatestPartyCodeFound(code: codes.first, message: message);
    }
    checked++;
    if (checked >= kLatestCodeMessageLimit) {
      break;
    }
  }
  return const LatestPartyCodeNone();
}
