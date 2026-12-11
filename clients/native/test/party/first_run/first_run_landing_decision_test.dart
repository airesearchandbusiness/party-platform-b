import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/first_run/first_run_landing_decision.dart';

class _Inputs {
  const _Inputs({
    this.signedIn = true,
    this.gatewayReady = true,
    this.guildListLoaded = true,
    this.guildCount = 0,
    this.unavailableGuildCount = 0,
    this.singleCommunity = false,
    this.dismissed = false,
  });

  final bool signedIn;
  final bool gatewayReady;
  final bool guildListLoaded;
  final int guildCount;
  final int unavailableGuildCount;
  final bool singleCommunity;
  final bool dismissed;

  FirstRunLanding decide() => firstRunLandingFor(
    signedIn: signedIn,
    gatewayReady: gatewayReady,
    guildListLoaded: guildListLoaded,
    guildCount: guildCount,
    unavailableGuildCount: unavailableGuildCount,
    singleCommunity: singleCommunity,
    dismissed: dismissed,
  );
}

void main() {
  final List<(String, _Inputs, FirstRunLanding)>
  rows = <(String, _Inputs, FirstRunLanding)>[
    ('a new player with no community', const _Inputs(), FirstRunLanding.show),
    ('signed out', const _Inputs(signedIn: false), FirstRunLanding.hidden),
    (
      'gateway not ready yet',
      const _Inputs(gatewayReady: false),
      FirstRunLanding.hidden,
    ),
    (
      'guild list not yet loaded (no flash at startup)',
      const _Inputs(guildListLoaded: false),
      FirstRunLanding.hidden,
    ),
    ('in one community', const _Inputs(guildCount: 1), FirstRunLanding.hidden),
    (
      'an unavailable guild during an outage',
      const _Inputs(unavailableGuildCount: 1),
      FirstRunLanding.hidden,
    ),
    (
      'single-community instance',
      const _Inputs(singleCommunity: true),
      FirstRunLanding.hidden,
    ),
    (
      'dismissed with Not now',
      const _Inputs(dismissed: true),
      FirstRunLanding.hidden,
    ),
  ];
  for (final (String name, _Inputs inputs, FirstRunLanding expected) in rows) {
    test(name, () => expect(inputs.decide(), expected));
  }
}
