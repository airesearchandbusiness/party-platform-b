import 'dart:async';

import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/features/shell/data/service_status_client.dart';
import 'package:fluxer_app/features/shell/domain/service_status_maintenance.dart';
import 'package:fluxer_app/features/shell/utils/service_status_poll_delay.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'service_status_maintenance_provider.g.dart';

@Riverpod(keepAlive: true)
class ServiceStatusMaintenanceRead extends _$ServiceStatusMaintenanceRead {
  Timer? _pollTimer;
  bool _refreshInFlight = false;
  bool _refreshQueued = false;

  @override
  ServiceStatusMaintenance? build() {
    // Rebuilding on an instance change drops the poll and any stale state.
    ref.watch(isActiveInstanceOfficialProvider);
    ref
      ..onDispose(_cancelPoll)
      ..listen<AsyncValue<WellKnownFluxerResponse>>(wellKnownProvider, (
        _,
        AsyncValue<WellKnownFluxerResponse> next,
      ) {
        next.whenData((_) => unawaited(refresh()));
      }, fireImmediately: true);
    return null;
  }

  Future<void> refresh() async {
    if (_refreshInFlight) {
      _refreshQueued = true;
      return;
    }
    _refreshInFlight = true;
    try {
      // Fluxer's status page is for the official Fluxer service only. Do not
      // rely on well-known self_hosted alone: it defaults to false on the
      // server and is unknown while well-known loads or after it fails.
      if (!ref.read(isActiveInstanceOfficialProvider)) {
        _cancelPoll();
        state = null;
        return;
      }
      final AsyncValue<WellKnownFluxerResponse> wellKnown = ref.read(
        wellKnownProvider,
      );
      final bool isSelfHosted = wellKnown.maybeWhen(
        data: (WellKnownFluxerResponse response) =>
            response.features.selfHosted,
        orElse: () => false,
      );
      if (isSelfHosted) {
        _cancelPoll();
        state = null;
        return;
      }
      final ServiceStatusMaintenance? next = await ref
          .read(serviceStatusClientProvider)
          .fetchScheduledMaintenance();
      if (!ref.mounted) {
        return;
      }
      state = next;
      _scheduleNextPoll(next);
    } finally {
      _refreshInFlight = false;
      if (_refreshQueued && ref.mounted) {
        _refreshQueued = false;
        unawaited(refresh());
      }
    }
  }

  void _scheduleNextPoll(ServiceStatusMaintenance? maintenance) {
    _cancelPoll();
    final Duration delay = computeServiceStatusPollDelay(maintenance);
    _pollTimer = Timer(delay, () {
      unawaited(refresh());
    });
  }

  void _cancelPoll() {
    _pollTimer?.cancel();
    _pollTimer = null;
  }
}
