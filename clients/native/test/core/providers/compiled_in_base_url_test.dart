// The define is what the test build was started with; both lines read it the
// way the app does.
// ignore_for_file: do_not_use_environment

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';

void main() {
  const String party = 'https://party.example/api/v1';
  const String legacy = 'https://legacy.example/api/v1';
  const List<(String, String, String, String)> cases =
      <(String, String, String, String)>[
        ('nothing defined', '', '', ''),
        ('Party name', party, '', party),
        ('upstream name', '', legacy, legacy),
        ('both: Party name first', party, legacy, party),
        ('a blank Party value is not set', '  \n', legacy, legacy),
        ('Party value with spaces', ' $party\n', legacy, party),
        ('upstream value with spaces', '', ' $legacy ', legacy),
        ('only blanks', ' ', ' ', ''),
      ];
  for (final (String name, String partyValue, String legacyValue, String url)
      in cases) {
    test(name, () {
      expect(compiledInBaseUrl(party: partyValue, legacy: legacyValue), url);
    });
  }

  test('this build starts on the instance it was compiled for', () {
    const String partyDefine = String.fromEnvironment('PARTY_BASE_URL');
    const String legacyDefine = String.fromEnvironment('FLUXER_BASE_URL');
    final String defined = compiledInBaseUrl();
    expect(
      defined,
      (partyDefine.trim().isEmpty ? legacyDefine : partyDefine).trim(),
    );

    final ProviderContainer container = ProviderContainer.test();
    final InstanceConfigSnapshot snapshot = container.read(
      activeInstanceProvider,
    );
    expect(
      snapshot.apiBaseUrl,
      defined.isEmpty ? InstanceConstants.defaultApiBaseUrl : defined,
    );
    if (snapshot.apiBaseUrl == InstanceConstants.defaultApiBaseUrl) {
      // Only Party's own address keeps the built-in gateway.
      expect(snapshot.gatewayUrl, InstanceConstants.defaultGatewayUrl);
    }
  });
}
