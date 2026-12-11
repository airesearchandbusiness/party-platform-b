import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/add_guild_enabled_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_availability_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/party/first_run/first_run_landing_decision.dart';

/// The player's communities straight from the database. Stays loading until
/// the first emission, so "not loaded yet" is never read as "none".
final StreamProvider<List<Guild>> partyGuildListProvider =
    StreamProvider<List<Guild>>(
      (Ref ref) => ref.watch(guildRepositoryProvider).watchServers(),
    );

/// "Not now" on the first-run panel. In memory only; any sign-in change or
/// account switch resets it, so the next account is not affected.
class FirstRunLandingDismissed extends Notifier<bool> {
  @override
  bool build() {
    ref
      ..watch(authStateProvider)
      ..watch(currentUserIdProvider);
    return false;
  }

  void dismiss() {
    state = true;
  }
}

final NotifierProvider<FirstRunLandingDismissed, bool>
firstRunLandingDismissedProvider =
    NotifierProvider<FirstRunLandingDismissed, bool>(
      FirstRunLandingDismissed.new,
    );

/// Whether the first-run panel shows now. A guild stream error hides it.
final Provider<FirstRunLanding> firstRunLandingProvider =
    Provider<FirstRunLanding>((Ref ref) {
      final bool signedIn = ref.watch(authStateProvider);
      final bool gatewayReady = ref.watch(gatewayReadyProvider);
      if (!signedIn || !gatewayReady) {
        // Signed out or still connecting: do not open the guild stream yet.
        return FirstRunLanding.hidden;
      }
      final AsyncValue<List<Guild>> guilds = ref.watch(partyGuildListProvider);
      if (guilds.hasError) {
        return FirstRunLanding.hidden;
      }
      return firstRunLandingFor(
        signedIn: signedIn,
        gatewayReady: gatewayReady,
        guildListLoaded: guilds.hasValue,
        guildCount: guilds.value?.length ?? 0,
        unavailableGuildCount: ref.watch(
          guildAvailabilityProvider.select((Set<String> ids) => ids.length),
        ),
        singleCommunity: !ref.watch(addGuildEnabledProvider),
        dismissed: ref.watch(firstRunLandingDismissedProvider),
      );
    });
