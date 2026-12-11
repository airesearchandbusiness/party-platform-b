import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/guilds/services/join_community_service.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/first_run/invite_input.dart';
import 'package:fluxer_app/party/first_run/invite_input_messages.dart';

void main() {
  final FluxerLocalizations l10n = lookupFluxerLocalizations(
    const Locale('en'),
  );
  final PartyInviteHosts here = PartyInviteHosts.fallback();
  const String hereHost = '65.109.219.246:8443';

  group('inviteInputErrorText', () {
    final List<(InviteInput, String?)> rows = <(InviteInput, String?)>[
      (const InviteCodeHere('abc'), null),
      (const InviteEmpty(), null),
      (
        const InviteOtherServer('friends.example.org'),
        "This invite is for another server, friends.example.org. You're "
            'signed in to 65.109.219.246:8443. Ask your friend for an invite '
            'to this server, or sign in to friends.example.org.',
      ),
      (const InviteSignUpLink(), l10n.partyInviteIsSignUpLink),
      (const InviteUnreadable(), l10n.addGuildInviteInvalid),
    ];
    for (final (InviteInput input, String? expected) in rows) {
      test('$input', () {
        expect(inviteInputErrorText(input, l10n, hereHost: hereHost), expected);
      });
    }
  });

  group('partyInviteCodeOrThrow', () {
    test('returns the code of party://invite/abc', () {
      expect(
        partyInviteCodeOrThrow('party://invite/abc', here: here, l10n: l10n),
        'abc',
      );
    });

    final List<(String, String)> rows = <(String, String)>[
      (
        'https://friends.example.org/invite/abc',
        l10n.partyInviteOtherServer('friends.example.org', hereHost),
      ),
      (
        'https://65.109.219.246:8443/register?registration_url=x',
        l10n.partyInviteIsSignUpLink,
      ),
      ('not an invite at all', l10n.addGuildInviteInvalid),
      ('', l10n.addGuildInviteInvalid),
    ];
    for (final (String raw, String message) in rows) {
      test('"$raw" throws "$message"', () {
        expect(
          () => partyInviteCodeOrThrow(raw, here: here, l10n: l10n),
          throwsA(
            isA<JoinCommunityException>().having(
              (JoinCommunityException e) => e.message,
              'message',
              message,
            ),
          ),
        );
      });
    }
  });
}
