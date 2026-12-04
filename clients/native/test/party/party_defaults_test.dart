import 'dart:ffi';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/build/app_build_environment.dart';
import 'package:fluxer_app/core/desktop/updater/oxygen_updater.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_endpoints.dart';

void main() {
  test('reset and fallback endpoints stay on the Party instance', () {
    final snapshot = InstanceConfigSnapshot.officialDefault();
    expect(snapshot.apiBaseUrl, 'https://65.109.219.246:8443/api/v1');
    expect(snapshot.gatewayUrl, 'wss://65.109.219.246:8443/gateway');
    expect(snapshot.productName, 'Party');
    snapshot.apply();
    for (final endpoint in [
      InstanceEndpoints.media,
      InstanceEndpoints.staticCdn,
      InstanceEndpoints.invite,
      InstanceEndpoints.webApp,
    ]) {
      expect(Uri.parse(endpoint).host, '65.109.219.246');
      expect(Uri.parse(endpoint).port, 8443);
    }
  });

  test('all desktop release channels avoid the upstream update feed', () {
    for (final environment in AppBuildEnvironment.values) {
      for (final abi in [Abi.windowsX64, Abi.macosArm64, Abi.linuxX64]) {
        expect(oxygenUpdateUrl(environment: environment, abi: abi), isNull);
      }
    }
  });
}
