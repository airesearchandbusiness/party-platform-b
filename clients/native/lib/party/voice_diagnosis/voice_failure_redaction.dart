// Strips anything personal or secret from an error text before it goes into
// the "Copy details" line, which a player pastes into a public chat or a bug
// report: addresses, links (with their access tokens), bearer and JWT
// tokens, long numeric IDs, email addresses and home folder paths.

/// The placeholder that replaces each removed part.
const String kVoiceRedacted = '<redacted>';

final List<RegExp> _kRedactions = <RegExp>[
  // Whole URLs first, so the access_token query and host go with them.
  RegExp(r'\b(?:wss?|https?)://\S+', caseSensitive: false),
  RegExp(r'\bBearer\s+\S+', caseSensitive: false),
  // JWT: three base64url segments, the first starting with "eyJ".
  RegExp(r'\beyJ[A-Za-z0-9_-]*\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]*'),
  RegExp(r'[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'),
  // Home folders: C:\Users\<name>\..., /home/<name>/..., /Users/<name>/...
  RegExp(r'[A-Za-z]:\\Users\\[^\s\\]+(?:\\\S*)?', caseSensitive: false),
  RegExp(r'/(?:home|Users)/[^\s/]+(?:/\S*)?'),
  // IPv6, full or compressed ("fe80::1"), optionally bracketed with a port.
  // Needs two colons and a hex digit, so a lone "::" is left alone.
  RegExp(
    r'(?<![\w:])\[?(?=[0-9A-Fa-f:]*[0-9A-Fa-f])(?:[0-9A-Fa-f]{0,4}:){2,7}'
    r'[0-9A-Fa-f]{0,4}\]?(?::\d{1,5})?(?![\w:])',
  ),
  // IPv4 with an optional port.
  RegExp(r'\b(?:\d{1,3}\.){3}\d{1,3}(?::\d{1,5})?\b'),
  // Snowflake user, guild and channel IDs.
  RegExp(r'\d{15,}'),
];

final RegExp _kWhitespace = RegExp(r'[\r\n\t]+');
final RegExp _kSpaces = RegExp(' {2,}');

/// [raw] with addresses, links, tokens, IDs, emails and home paths replaced
/// by [kVoiceRedacted], line breaks and tabs collapsed to spaces, and the
/// result cut to [maxLength] characters with a trailing '…'.
String redactVoiceErrorText(String raw, {int maxLength = 120}) {
  String text = raw.replaceAll(_kWhitespace, ' ');
  for (final RegExp pattern in _kRedactions) {
    text = text.replaceAll(pattern, kVoiceRedacted);
  }
  text = text.replaceAll(_kSpaces, ' ').trim();
  if (text.length <= maxLength) {
    return text;
  }
  if (maxLength <= 1) {
    return '…';
  }
  return '${text.substring(0, maxLength - 1).trimRight()}…';
}
