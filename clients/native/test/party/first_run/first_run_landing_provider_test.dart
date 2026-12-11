import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/add_guild_enabled_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_availability_provider.dart';
import 'package:fluxer_app/party/first_run/first_run_landing_decision.dart';
import 'package:fluxer_app/party/first_run/first_run_landing_provider.dart';

class _Harness {
  _Harness({bool addGuildEnabled = true}) {
    container = ProviderContainer(
      overrides: <Override>[
        partyGuildListProvider.overrideWith((Ref ref) => guilds.stream),
        addGuildEnabledProvider.overrideWithValue(addGuildEnabled),
      ],
    );
    addTearDown(() async {
      container.dispose();
      await guilds.close();
    });
    container.listen<FirstRunLanding>(
      firstRunLandingProvider,
      (_, _) {},
      fireImmediately: true,
    );
    container.read(authStateProvider.notifier).setAuthenticated(value: true);
    container.read(gatewayReadyProvider.notifier).setReady();
  }

  final StreamController<List<Guild>> guilds =
      StreamController<List<Guild>>.broadcast();
  late final ProviderContainer container;

  FirstRunLanding get landing => container.read(firstRunLandingProvider);

  Future<void> emit(List<Guild> value) async {
    // Reading first makes sure the guild stream is subscribed.
    container.read(firstRunLandingProvider);
    guilds.add(value);
    await Future<void>.delayed(Duration.zero);
  }
}

const Guild _guild = Guild(id: 'g1', name: 'Friends');

void main() {
  test(
    'loading, then none, then one community: hidden, show, hidden',
    () async {
      final _Harness h = _Harness();
      expect(h.landing, FirstRunLanding.hidden);

      await h.emit(<Guild>[]);
      expect(h.landing, FirstRunLanding.show);

      await h.emit(<Guild>[_guild]);
      expect(h.landing, FirstRunLanding.hidden);
    },
  );

  test('Not now hides the panel', () async {
    final _Harness h = _Harness();
    await h.emit(<Guild>[]);
    expect(h.landing, FirstRunLanding.show);

    h.container.read(firstRunLandingDismissedProvider.notifier).dismiss();
    expect(h.landing, FirstRunLanding.hidden);
  });

  test('signing out resets Not now for the next sign-in', () async {
    final _Harness h = _Harness();
    await h.emit(<Guild>[]);
    h.container.read(firstRunLandingDismissedProvider.notifier).dismiss();
    expect(h.container.read(firstRunLandingDismissedProvider), isTrue);

    h.container.read(authStateProvider.notifier).setAuthenticated(value: false);
    expect(h.container.read(firstRunLandingDismissedProvider), isFalse);
    expect(h.landing, FirstRunLanding.hidden);

    h.container.read(authStateProvider.notifier).setAuthenticated(value: true);
    await h.emit(<Guild>[]);
    expect(h.landing, FirstRunLanding.show);
  });

  test('a guild stream error hides the panel', () async {
    final _Harness h = _Harness();
    await h.emit(<Guild>[]);
    expect(h.landing, FirstRunLanding.show);

    h.guilds.addError(StateError('database closed'));
    await Future<void>.delayed(Duration.zero);
    expect(h.landing, FirstRunLanding.hidden);
  });

  test('an unavailable community keeps the panel hidden', () async {
    final _Harness h = _Harness();
    await h.emit(<Guild>[]);
    h.container
        .read(guildAvailabilityProvider.notifier)
        .handleGuildAvailability('g1', unavailable: true);
    expect(h.landing, FirstRunLanding.hidden);
  });

  test('a single-community instance never shows it', () async {
    final _Harness h = _Harness(addGuildEnabled: false);
    await h.emit(<Guild>[]);
    expect(h.landing, FirstRunLanding.hidden);
  });

  test('not ready yet keeps it hidden', () async {
    final _Harness h = _Harness();
    await h.emit(<Guild>[]);
    h.container.read(gatewayReadyProvider.notifier).reset();
    expect(h.landing, FirstRunLanding.hidden);
  });
}
