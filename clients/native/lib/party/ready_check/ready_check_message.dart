import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';

/// U+2705, without a variation selector: the server keys a reaction by its
/// exact text, so both sides must send the same code points.
const String kReadyEmoji = '\u2705';

/// U+274C, without a variation selector.
const String kNotReadyEmoji = '\u274C';

/// What every ready check message starts with, in every language, so a
/// client in another language still recognises it.
const String kReadyCheckMarker = '$kReadyEmoji$kNotReadyEmoji ';

/// Longer messages are not ready checks.
const int kReadyCheckMaxLength = 500;

String readyCheckEmoji(ReadyAnswer answer) => switch (answer) {
  ReadyAnswer.ready => kReadyEmoji,
  ReadyAnswer.notReady => kNotReadyEmoji,
};

/// The message Party posts. It is an ordinary message that anyone can read
/// and answer with a reaction, so it names no person and no channel.
String readyCheckMessageContent(FluxerLocalizations l10n) =>
    '$kReadyCheckMarker${l10n.partyReadyCheckMessage}';

/// Whether [content] has the shape of a ready check. Nothing else is read
/// from the text, and none of it is ever shown in the bar.
bool looksLikeReadyCheck(String content) =>
    content.length <= kReadyCheckMaxLength &&
    content.startsWith(kReadyCheckMarker);
