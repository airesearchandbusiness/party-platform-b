import 'package:fluxer_app/features/guilds/services/join_community_service.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/first_run/invite_input.dart';
import 'package:fluxer_app/party/first_run/party_invite_hosts.dart';

/// The message for a pasted invite that cannot be joined here, or null when
/// there is nothing to say ([InviteCodeHere], [InviteEmpty]).
String? inviteInputErrorText(
  InviteInput input,
  FluxerLocalizations l10n, {
  required String hereHost,
}) {
  return switch (input) {
    InviteCodeHere() || InviteEmpty() => null,
    InviteOtherServer(:final String host) => l10n.partyInviteOtherServer(
      host,
      hereHost,
    ),
    InviteSignUpLink() => l10n.partyInviteIsSignUpLink,
    InviteUnreadable() => l10n.addGuildInviteInvalid,
  };
}

/// The invite code to send to this server, or a [JoinCommunityException]
/// carrying the message for the player.
String partyInviteCodeOrThrow(
  String raw, {
  required PartyInviteHosts here,
  required FluxerLocalizations l10n,
}) {
  final InviteInput input = classifyInviteInput(raw, here: here);
  if (input is InviteCodeHere) {
    return input.code;
  }
  throw JoinCommunityException(
    message:
        inviteInputErrorText(input, l10n, hereHost: hereDisplayHost(here)) ??
        l10n.addGuildInviteInvalid,
  );
}
