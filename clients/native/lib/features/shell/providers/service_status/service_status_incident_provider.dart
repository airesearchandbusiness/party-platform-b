import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/features/shell/data/service_status_client.dart';
import 'package:fluxer_app/features/shell/domain/service_status_incident.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'service_status_incident_provider.g.dart';

@Riverpod(keepAlive: true)
class ServiceStatusIncidentRead extends _$ServiceStatusIncidentRead {
  @override
  ServiceStatusIncident? build() {
    // Clears an incident fetched for another instance when it changes.
    ref.watch(isActiveInstanceOfficialProvider);
    return null;
  }

  Future<void> refresh() async {
    // The status page describes the official Fluxer service only. Any other
    // instance (Party's own included) never contacts it or shows its
    // incidents.
    if (!ref.read(isActiveInstanceOfficialProvider)) {
      state = null;
      return;
    }
    final ServiceStatusClient client = ref.read(serviceStatusClientProvider);
    final ServiceStatusIncident? next = await client.fetchActiveIncident();
    if (!ref.mounted) {
      return;
    }
    state = next;
  }
}
