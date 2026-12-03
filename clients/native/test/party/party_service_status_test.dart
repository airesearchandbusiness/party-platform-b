import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/features/shell/data/service_status_client.dart';
import 'package:fluxer_app/features/shell/providers/service_status/service_status_incident_provider.dart';
import 'package:fluxer_app/features/shell/providers/service_status/service_status_maintenance_provider.dart';
import 'package:fluxer_dart/export.dart';

// Party must never contact Fluxer's status page (fluxerstatus.com) or show
// Fluxer's incidents: they say nothing about Party's server and the request
// reveals the client's address to a host Party's docs never mention.

class _StatusAdapter implements HttpClientAdapter {
  final List<Uri> requests = <Uri>[];

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options.uri);
    return ResponseBody.fromString(
      jsonEncode(<String, dynamic>{
        'activeIncidents': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': 'incident-1',
            'name': 'Fluxer outage',
            'url': 'https://fluxerstatus.com/incident/1',
            'status': 'INVESTIGATING',
          },
        ],
        'activeMaintenances': <Map<String, dynamic>>[],
      }),
      200,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>['application/json'],
      },
    );
  }
}

class _LoadingWellKnown extends WellKnown {
  @override
  Future<WellKnownFluxerResponse> build() =>
      Completer<WellKnownFluxerResponse>().future;
}

const InstanceConfigSnapshot _fluxer = InstanceConfigSnapshot(
  apiBaseUrl: 'https://fluxer.com/api/v1',
  gatewayUrl: 'wss://gateway.fluxer.com',
  displayDomain: 'fluxer.com',
);

({ProviderContainer container, _StatusAdapter adapter}) _setUp() {
  final _StatusAdapter adapter = _StatusAdapter();
  final ProviderContainer container = ProviderContainer(
    overrides: [
      serviceStatusClientProvider.overrideWithValue(
        ServiceStatusClient(dio: Dio()..httpClientAdapter = adapter),
      ),
      wellKnownProvider.overrideWith(_LoadingWellKnown.new),
    ],
  );
  addTearDown(container.dispose);
  return (container: container, adapter: adapter);
}

void main() {
  test('the Party instance never polls the Fluxer status page', () async {
    final (:container, :adapter) = _setUp();

    await container.read(serviceStatusIncidentReadProvider.notifier).refresh();
    await container
        .read(serviceStatusMaintenanceReadProvider.notifier)
        .refresh();

    expect(adapter.requests, isEmpty);
    expect(container.read(serviceStatusIncidentReadProvider), isNull);
    expect(container.read(serviceStatusMaintenanceReadProvider), isNull);
  });

  test('a Fluxer incident is dropped when the instance changes', () async {
    final (:container, :adapter) = _setUp();
    container.read(activeInstanceProvider.notifier).applySnapshot(_fluxer);

    await container.read(serviceStatusIncidentReadProvider.notifier).refresh();
    expect(adapter.requests.single.host, 'fluxerstatus.com');
    expect(
      container.read(serviceStatusIncidentReadProvider)?.name,
      'Fluxer outage',
    );

    container.read(activeInstanceProvider.notifier).resetToOfficialDefault();
    expect(container.read(serviceStatusIncidentReadProvider), isNull);
  });
}
