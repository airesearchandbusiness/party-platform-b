import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/party/first_run/invite_input.dart';

/// This server's invite, web app and API addresses, as read by
/// [classifyInviteInput]. Follows well-known discovery and the active
/// instance. An address that does not parse is left out instead of
/// throwing; with no web app address the built-in default stands in.
final Provider<PartyInviteHosts> partyInviteHostsProvider =
    Provider<PartyInviteHosts>((Ref ref) {
      final PartyInviteHosts fallback = PartyInviteHosts.fallback();
      final Uri? invite = _parse(ref.watch(instanceInviteBaseUrlProvider));
      final Uri? webApp = _parse(ref.watch(instanceWebAppBaseUrlProvider));
      final Uri? api = _parse(ref.watch(fluxerBaseUrlProvider));
      return PartyInviteHosts(
        inviteBases: <Uri>[?invite],
        webApp: webApp ?? fallback.webApp,
        api: api ?? webApp ?? fallback.api,
      );
    });

Uri? _parse(String value) {
  final Uri? uri = Uri.tryParse(value.trim());
  if (uri == null || uri.host.isEmpty) {
    return null;
  }
  return uri;
}

/// This server as shown to the player: the web app's `host[:port]`.
String hereDisplayHost(PartyInviteHosts hosts) => displayHostOf(hosts.webApp);
