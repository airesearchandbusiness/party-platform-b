import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/deep_links/deep_link_path_policy.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/party/first_run/invite_input.dart';

final PartyInviteHosts _defaultHere = PartyInviteHosts.fallback();

final PartyInviteHosts _selfHosted = PartyInviteHosts(
  inviteBases: <Uri>[Uri.parse('https://inv.example.com')],
  webApp: Uri.parse('https://chat.example.com'),
  api: Uri.parse('https://api.example.com/v1'),
);

typedef _Row = (String raw, InviteInput expected, PartyInviteHosts here);

final List<_Row> _rows = <_Row>[
  // a. Trimming, wrappers, punctuation, chat lines, empty input.
  ('', const InviteEmpty(), _defaultHere),
  ('   \n\t ', const InviteEmpty(), _defaultHere),
  ('<>', const InviteEmpty(), _defaultHere),
  ('  abc123  ', const InviteCodeHere('abc123'), _defaultHere),
  (
    '<https://65.109.219.246:8443/invite/abc>',
    const InviteCodeHere('abc'),
    _defaultHere,
  ),
  (
    '"https://65.109.219.246:8443/invite/abc"',
    const InviteCodeHere('abc'),
    _defaultHere,
  ),
  ("'party://invite/abc'", const InviteCodeHere('abc'), _defaultHere),
  ('`abc123`', const InviteCodeHere('abc123'), _defaultHere),
  (
    'https://65.109.219.246:8443/invite/abc.',
    const InviteCodeHere('abc'),
    _defaultHere,
  ),
  (
    '<https://65.109.219.246:8443/invite/abc>.',
    const InviteCodeHere('abc'),
    _defaultHere,
  ),
  (
    '(https://65.109.219.246:8443/invite/abc)',
    const InviteCodeHere('abc'),
    _defaultHere,
  ),
  (
    '(https://65.109.219.246:8443/invite/abc).',
    const InviteCodeHere('abc'),
    _defaultHere,
  ),
  (
    'here https://65.109.219.246:8443/invite/abc).',
    const InviteCodeHere('abc'),
    _defaultHere,
  ),
  (
    'join: https://65.109.219.246:8443/invite/abc!',
    const InviteCodeHere('abc'),
    _defaultHere,
  ),
  (
    'join us tonight\nhttps://65.109.219.246:8443/invite/abc',
    const InviteCodeHere('abc'),
    _defaultHere,
  ),
  ('join us tonight', const InviteUnreadable(), _defaultHere),
  // b. Registration links.
  (
    'https://65.109.219.246:8443/register?registration_url=xyz',
    const InviteSignUpLink(),
    _defaultHere,
  ),
  (
    'chat.example.com/?registration_url=xyz',
    const InviteSignUpLink(),
    _selfHosted,
  ),
  // c. App-protocol links.
  ('party://invite/abc', const InviteCodeHere('abc'), _defaultHere),
  ('party:/invite/abc', const InviteCodeHere('abc'), _defaultHere),
  ('PARTY://INVITE/abc', const InviteCodeHere('abc'), _defaultHere),
  ('party://invite/abc/', const InviteCodeHere('abc'), _defaultHere),
  ('fluxer://invite/AbC-9', const InviteCodeHere('AbC-9'), _defaultHere),
  ('fluxer:/invite/abc', const InviteCodeHere('abc'), _defaultHere),
  ('party://channels/123', const InviteUnreadable(), _defaultHere),
  ('party://invite/a', const InviteUnreadable(), _defaultHere),
  // d. This server's web links.
  (
    'https://65.109.219.246:8443/invite/abc',
    const InviteCodeHere('abc'),
    _defaultHere,
  ),
  (
    'HTTPS://65.109.219.246:8443/invite/abc',
    const InviteCodeHere('abc'),
    _defaultHere,
  ),
  ('65.109.219.246:8443/invite/abc', const InviteCodeHere('abc'), _defaultHere),
  (
    'https://65.109.219.246:8443/invite/abc/',
    const InviteCodeHere('abc'),
    _defaultHere,
  ),
  (
    'https://65.109.219.246:8443/invite/abc?ref=chat#top',
    const InviteCodeHere('abc'),
    _defaultHere,
  ),
  (
    'https://65.109.219.246:9999/invite/abc',
    const InviteOtherServer('65.109.219.246:9999'),
    _defaultHere,
  ),
  (
    'https://65.109.219.246/invite/abc',
    const InviteOtherServer('65.109.219.246'),
    _defaultHere,
  ),
  (
    'https://chat.example.com/invite/abc',
    const InviteCodeHere('abc'),
    _selfHosted,
  ),
  (
    'https://www.Chat.Example.com/invite/abc',
    const InviteCodeHere('abc'),
    _selfHosted,
  ),
  (
    'http://chat.example.com/invite/abc',
    const InviteCodeHere('abc'),
    _selfHosted,
  ),
  ('https://inv.example.com/abc', const InviteCodeHere('abc'), _selfHosted),
  ('inv.example.com/abc', const InviteCodeHere('abc'), _selfHosted),
  (
    'https://chat.example.com:8443/invite/abc',
    const InviteOtherServer('chat.example.com:8443'),
    _selfHosted,
  ),
  (
    'https://chat.example.com/channels/123',
    const InviteUnreadable(),
    _selfHosted,
  ),
  (
    'https://65.109.219.246:8443/invite/${'a' * 33}',
    const InviteUnreadable(),
    _defaultHere,
  ),
  // d. Other servers.
  (
    'https://friends.example.org/invite/abc',
    const InviteOtherServer('friends.example.org'),
    _defaultHere,
  ),
  (
    'friends.example.org:3000/invite/abc',
    const InviteOtherServer('friends.example.org:3000'),
    _defaultHere,
  ),
  ('fluxer.gg/abc', const InviteOtherServer('fluxer.gg'), _defaultHere),
  ('https://fluxer.gg/abc', const InviteOtherServer('fluxer.gg'), _defaultHere),
  (
    'https://fluxer.app/invite/abc',
    const InviteOtherServer('fluxer.app'),
    _defaultHere,
  ),
  ('https://example.org/about', const InviteUnreadable(), _defaultHere),
  ('ftp://example.org/invite/abc', const InviteUnreadable(), _defaultHere),
  // e/f. Bare codes and the rest.
  ('abc', const InviteCodeHere('abc'), _defaultHere),
  ('a', const InviteUnreadable(), _defaultHere),
  ('a' * 32, InviteCodeHere('a' * 32), _defaultHere),
  ('a' * 33, const InviteUnreadable(), _defaultHere),
  ('abc_def', const InviteUnreadable(), _defaultHere),
  ('https://[::1', const InviteUnreadable(), _defaultHere),
];

/// Rows the deep-link handler must read as the same invite path.
const List<(String, String)> _parityRows = <(String, String)>[
  ('party://invite/abc', 'abc'),
  ('party:/invite/abc', 'abc'),
  ('fluxer://invite/AbC-9', 'AbC-9'),
  ('fluxer:/invite/abc', 'abc'),
  ('https://65.109.219.246:8443/invite/abc', 'abc'),
  ('https://65.109.219.246:8443/invite/abc/', 'abc'),
  ('https://65.109.219.246:8443/invite/abc?ref=chat#top', 'abc'),
  ('HTTPS://65.109.219.246:8443/invite/abc', 'abc'),
];

void main() {
  test('the table has at least 40 rows', () {
    expect(_rows.length, greaterThanOrEqualTo(40));
  });

  group('classifyInviteInput', () {
    for (final (String raw, InviteInput expected, PartyInviteHosts here)
        in _rows) {
      test('${raw.replaceAll('\n', r'\n')} -> $expected', () {
        expect(classifyInviteInput(raw, here: here), expected);
      });
    }
  });

  group('deep-link parity', () {
    for (final (String raw, String code) in _parityRows) {
      test('$raw opens the same invite as a deep link', () {
        expect(
          classifyInviteInput(raw, here: _defaultHere),
          InviteCodeHere(code),
        );
        expect(
          normalizeInviteDeepLinkUri(Uri.parse(raw)).path,
          RoutePaths.inviteLink(code),
        );
      });
    }
  });

  group('inviteUrlServerOrigin', () {
    const List<(String, ({String origin, String code})?)> rows =
        <(String, ({String origin, String code})?)>[
          ('https://65.109.219.246:8443', null),
          ('https://chat.example.com/channels/1', null),
          ('https://chat.example.com/invite/abc/extra', null),
          (
            'https://65.109.219.246:8443/invite/abc',
            (origin: 'https://65.109.219.246:8443', code: 'abc'),
          ),
          (
            'http://chat.example.com/invite/abc',
            (origin: 'http://chat.example.com', code: 'abc'),
          ),
          (
            'https://chat.example.com/invite/abc/?ref=1#x',
            (origin: 'https://chat.example.com', code: 'abc'),
          ),
          (
            'chat.example.com/invite/abc',
            (origin: 'https://chat.example.com', code: 'abc'),
          ),
          (
            '  CHAT.example.com:3000/invite/abc  ',
            (origin: 'https://chat.example.com:3000', code: 'abc'),
          ),
          ('party://invite/x', null),
          ('party://invite/abc', null),
          ('abc', null),
          ('', null),
          ('https://chat.example.com/invite/a', null),
        ];
    for (final (String input, ({String origin, String code})? expected)
        in rows) {
      test('"$input" -> $expected', () {
        expect(inviteUrlServerOrigin(input), expected);
      });
    }
  });

  test('PartyInviteHosts compares by value', () {
    expect(PartyInviteHosts.fallback(), PartyInviteHosts.fallback());
    expect(
      PartyInviteHosts.fallback().hashCode,
      PartyInviteHosts.fallback().hashCode,
    );
    expect(PartyInviteHosts.fallback(), isNot(_selfHosted));
  });
}
