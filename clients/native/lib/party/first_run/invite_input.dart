import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/deep_links/deep_link_path_policy.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/instance/instance_endpoints.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/features/guilds/utils/invites/invite_link_parser.dart';

/// What a pasted invite turned out to be.
///
/// One reading of every form a player pastes (this server's invite URL, a
/// party:// or fluxer:// link, a bare code, a link wrapped in a chat line),
/// shared by the Join dialog, the first-run panel and the join service.
@immutable
sealed class InviteInput {
  const InviteInput();
}

/// An invite to the server the player is signed in to.
final class InviteCodeHere extends InviteInput {
  const InviteCodeHere(this.code);

  final String code;

  @override
  bool operator ==(Object other) =>
      other is InviteCodeHere && other.code == code;

  @override
  int get hashCode => Object.hash(InviteCodeHere, code);

  @override
  String toString() => 'InviteCodeHere($code)';
}

/// An invite link for another server. [host] is for display: no scheme,
/// port kept.
final class InviteOtherServer extends InviteInput {
  const InviteOtherServer(this.host);

  final String host;

  @override
  bool operator ==(Object other) =>
      other is InviteOtherServer && other.host == host;

  @override
  int get hashCode => Object.hash(InviteOtherServer, host);

  @override
  String toString() => 'InviteOtherServer($host)';
}

/// A registration link (`?registration_url=`), not an invite.
final class InviteSignUpLink extends InviteInput {
  const InviteSignUpLink();

  @override
  bool operator ==(Object other) => other is InviteSignUpLink;

  @override
  int get hashCode => (InviteSignUpLink).hashCode;

  @override
  String toString() => 'InviteSignUpLink()';
}

/// Nothing pasted yet.
final class InviteEmpty extends InviteInput {
  const InviteEmpty();

  @override
  bool operator ==(Object other) => other is InviteEmpty;

  @override
  int get hashCode => (InviteEmpty).hashCode;

  @override
  String toString() => 'InviteEmpty()';
}

/// Text that is not an invite in any form Party reads.
final class InviteUnreadable extends InviteInput {
  const InviteUnreadable();

  @override
  bool operator ==(Object other) => other is InviteUnreadable;

  @override
  int get hashCode => (InviteUnreadable).hashCode;

  @override
  String toString() => 'InviteUnreadable()';
}

/// The addresses that mean "this server" when reading a pasted invite.
@immutable
class PartyInviteHosts {
  const PartyInviteHosts({
    required this.inviteBases,
    required this.webApp,
    required this.api,
  });

  /// Built-in instance values, used until well-known discovery answers.
  factory PartyInviteHosts.fallback() => PartyInviteHosts(
    inviteBases: <Uri>[Uri.parse(InstanceEndpoints.defaultInvite)],
    webApp: Uri.parse(InstanceEndpoints.defaultWebApp),
    api: Uri.parse(InstanceConstants.defaultApiBaseUrl),
  );

  final List<Uri> inviteBases;
  final Uri webApp;
  final Uri api;

  @override
  bool operator ==(Object other) =>
      other is PartyInviteHosts &&
      listEquals(other.inviteBases, inviteBases) &&
      other.webApp == webApp &&
      other.api == api;

  @override
  int get hashCode => Object.hash(Object.hashAll(inviteBases), webApp, api);

  @override
  String toString() =>
      'PartyInviteHosts(inviteBases: $inviteBases, webApp: $webApp, '
      'api: $api)';
}

final RegExp _codePattern = RegExp(r'^[A-Za-z0-9-]{2,32}$');
final RegExp _schemePattern = RegExp('^([A-Za-z][A-Za-z0-9+.-]*):');
const String _trailingPunctuation = '.,;:!?)';
const List<(String, String)> _wrappers = <(String, String)>[
  ('<', '>'),
  ('"', '"'),
  ("'", "'"),
  ('`', '`'),
  ('(', ')'),
];

/// Reads what a player pasted as an invite. Never throws.
InviteInput classifyInviteInput(String raw, {required PartyInviteHosts here}) {
  try {
    return _classify(raw, here);
  } on FormatException {
    return const InviteUnreadable();
  }
}

InviteInput _classify(String raw, PartyInviteHosts here) {
  final String token = _extractToken(raw);
  if (token.isEmpty) {
    return const InviteEmpty();
  }
  if (parseRegistrationUrlCode(token) != null) {
    return const InviteSignUpLink();
  }
  final String? scheme = _schemePattern
      .firstMatch(token)
      ?.group(1)
      ?.toLowerCase();
  if (scheme != null && isAppProtocolScheme(scheme)) {
    return _classifyAppProtocol(token);
  }
  if (scheme == 'http' || scheme == 'https') {
    return _classifyWeb(Uri.parse(token), here);
  }
  if (!token.contains('://')) {
    final Uri? schemeless = _schemelessHostUri(token);
    if (schemeless != null) {
      return _classifyWeb(schemeless, here);
    }
  }
  if (_codePattern.hasMatch(token)) {
    return InviteCodeHere(token);
  }
  return const InviteUnreadable();
}

String _extractToken(String raw) {
  final String trimmed = raw.trim();
  String token = trimmed;
  final List<String> words = trimmed.split(RegExp(r'\s+'));
  if (words.length > 1) {
    for (final String word in words) {
      if (word.contains('/invite/') ||
          word.contains('://') ||
          word.contains('registration_url')) {
        token = word;
        break;
      }
    }
  }
  for (int pass = 0; pass < 2; pass++) {
    for (final (String open, String close) in _wrappers) {
      if (token.length >= 2 &&
          token.startsWith(open) &&
          token.endsWith(close)) {
        token = token.substring(1, token.length - 1).trim();
        break;
      }
    }
    token = _stripTrailingPunctuation(token);
  }
  return token;
}

/// Drops trailing `.,;:!?)` one character at a time. A `)` goes only while
/// it has no matching `(`, so `(link).` keeps its pair for the wrapper pass.
String _stripTrailingPunctuation(String token) {
  String result = token;
  while (result.isNotEmpty) {
    final String last = result[result.length - 1];
    if (!_trailingPunctuation.contains(last)) {
      break;
    }
    if (last == ')' &&
        '('.allMatches(result).length >= ')'.allMatches(result).length) {
      break;
    }
    result = result.substring(0, result.length - 1);
  }
  return result;
}

InviteInput _classifyAppProtocol(String token) {
  final Uri parsed = Uri.parse(token);
  final Uri uri = parsed.replace(scheme: parsed.scheme.toLowerCase());
  final Uri normalized = normalizeAppProtocolDeepLinkUri(uri);
  final List<String> segments = _segments(normalized);
  if (segments.length == 2 &&
      segments.first.toLowerCase() == 'invite' &&
      _codePattern.hasMatch(segments[1])) {
    return InviteCodeHere(segments[1]);
  }
  return const InviteUnreadable();
}

/// `host.tld/...` or `host:port/...` typed without a scheme.
Uri? _schemelessHostUri(String token) {
  final Uri? uri = Uri.tryParse('https://$token');
  if (uri == null || uri.host.isEmpty) {
    return null;
  }
  if (!uri.host.contains('.') && !uri.hasPort) {
    return null;
  }
  return uri;
}

InviteInput _classifyWeb(Uri uri, PartyInviteHosts here) {
  if (uri.host.isEmpty) {
    return const InviteUnreadable();
  }
  final List<String> segments = _segments(uri);
  final bool inviteShaped =
      segments.length == 2 && segments.first.toLowerCase() == 'invite';
  final List<Uri> hereHosts = <Uri>[...here.inviteBases, here.webApp, here.api];
  final bool isHere = hereHosts.any((Uri base) => _sameHost(base, uri));
  if (isHere) {
    if (inviteShaped && _codePattern.hasMatch(segments[1])) {
      return InviteCodeHere(segments[1]);
    }
    for (final Uri base in here.inviteBases) {
      if (!_sameHost(base, uri)) {
        continue;
      }
      final List<String> baseSegments = _segments(base);
      if (segments.length == baseSegments.length + 1 &&
          _startsWith(segments, baseSegments) &&
          _codePattern.hasMatch(segments.last)) {
        return InviteCodeHere(segments.last);
      }
    }
    return const InviteUnreadable();
  }
  final String host = _hostKey(uri);
  final bool knownInviteHost =
      kInviteShortLinkHosts.contains(host) ||
      _officialInviteHosts.contains(host);
  final bool hasInviteSegment = segments.any(
    (String s) => s.toLowerCase() == 'invite',
  );
  if (hasInviteSegment || knownInviteHost) {
    return InviteOtherServer(displayHostOf(uri));
  }
  return const InviteUnreadable();
}

/// `host[:port]` for showing a server to the player.
String displayHostOf(Uri uri) {
  final String host = uri.host.toLowerCase();
  return uri.hasPort ? '$host:${uri.port}' : host;
}

final Set<String> _officialInviteHosts = <String>{
  for (final String base in kOfficialInviteUrlBases) _hostKey(Uri.parse(base)),
};

List<String> _segments(Uri uri) =>
    uri.pathSegments.where((String s) => s.isNotEmpty).toList();

bool _startsWith(List<String> list, List<String> prefix) {
  for (int i = 0; i < prefix.length; i++) {
    if (list[i].toLowerCase() != prefix[i].toLowerCase()) {
      return false;
    }
  }
  return true;
}

String _hostKey(Uri uri) {
  final String host = uri.host.toLowerCase();
  return host.startsWith('www.') ? host.substring(4) : host;
}

/// Hosts compare without case and without a leading `www.`. An explicit
/// port must match; a default port (80 or 443, which [Uri] drops) matches
/// another default port, so http and https of one host are one server.
bool _sameHost(Uri a, Uri b) {
  if (_hostKey(a) != _hostKey(b)) {
    return false;
  }
  final int? portA = a.hasPort ? a.port : null;
  final int? portB = b.hasPort ? b.port : null;
  return portA == portB;
}

/// The server origin and code of an invite URL pasted where a server
/// address is expected, such as the sign-in server field. Returns null for
/// anything whose path is not exactly `/invite/<code>`.
({String origin, String code})? inviteUrlServerOrigin(String input) {
  final String trimmed = input.trim();
  if (trimmed.isEmpty) {
    return null;
  }
  final String? scheme = _schemePattern
      .firstMatch(trimmed)
      ?.group(1)
      ?.toLowerCase();
  final Uri? uri;
  if (scheme == 'http' || scheme == 'https') {
    uri = Uri.tryParse(trimmed);
  } else if (!trimmed.contains('://')) {
    uri = _schemelessHostUri(trimmed);
  } else {
    uri = null;
  }
  if (uri == null || uri.host.isEmpty) {
    return null;
  }
  final List<String> segments = _segments(uri);
  if (segments.length != 2 ||
      segments.first.toLowerCase() != 'invite' ||
      !_codePattern.hasMatch(segments[1]) ||
      uri.path.contains('//')) {
    return null;
  }
  final String origin = Uri(
    scheme: uri.scheme.toLowerCase(),
    host: uri.host.toLowerCase(),
    port: uri.hasPort ? uri.port : null,
  ).toString();
  return (origin: origin, code: segments[1]);
}
