import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/services/voice_wakelock_coordinator.dart';
import 'package:fluxer_app/features/voice/utils/connection/wakelock_policy.dart';

import 'support/hidden_budget_harness.dart';

const VoiceSessionState _guildVoice = VoiceSessionState(
  isConnected: true,
  guildId: 'g1',
  channelId: 'v1',
);
const VoiceSessionState _dmVoice = VoiceSessionState(
  isConnected: true,
  channelId: 'dm1',
);
const RouteState _guildVoiceRoute = RouteState(
  location: '/channels/g1/v1',
  activeBranchLocation: '/channels/g1/v1',
  activeBranchIndex: 0,
  kind: RouteKind.chat,
  guildId: 'g1',
  channelId: 'v1',
);
const RouteState _dmCallRoute = RouteState(
  location: '/channels/@me/dm1/call',
  activeBranchLocation: '/channels/@me/dm1',
  activeBranchIndex: 0,
  kind: RouteKind.chat,
  guildId: null,
  channelId: 'dm1',
);
const RouteState _elsewhere = RouteState(
  location: '/channels/@me',
  activeBranchLocation: '/channels/@me',
  activeBranchIndex: 0,
  kind: RouteKind.chat,
  guildId: null,
  channelId: null,
);

class _InVoice extends VoiceSession {
  @override
  VoiceSessionState build() => _guildVoice;
}

class _RouteAt extends RouteStateNotifier {
  @override
  RouteState build() => _guildVoiceRoute;
}

class _Watching extends VoiceScreenShareWatchTile {
  @override
  Set<String> build() => const <String>{'user|screen'};
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a hidden window never keeps the display awake, on any route', () {
    for (final VoiceSessionState voice in <VoiceSessionState>[
      _guildVoice,
      _dmVoice,
    ]) {
      for (final RouteState route in <RouteState>[
        _guildVoiceRoute,
        _dmCallRoute,
        _elsewhere,
      ]) {
        for (final String? watched in <String?>[null, 'user|screen']) {
          for (final bool overlay in <bool>[true, false]) {
            expect(
              voiceWakelockShouldBeEnabled(
                voice: voice,
                watchedTileId: watched,
                route: route,
                showsOverlay: overlay,
                windowShown: false,
              ),
              isFalse,
              reason: '${route.location} watched=$watched overlay=$overlay',
            );
          }
        }
      }
    }
  });

  test('a shown window keeps the upstream rule', () {
    expect(
      voiceWakelockShouldBeEnabled(
        voice: _guildVoice,
        watchedTileId: 'user|screen',
        route: _guildVoiceRoute,
        showsOverlay: true,
      ),
      isTrue,
    );
    expect(
      voiceWakelockShouldBeEnabled(
        voice: _dmVoice,
        watchedTileId: null,
        route: _dmCallRoute,
        showsOverlay: true,
      ),
      isTrue,
    );
  });

  test('the wakelock provider lets the display sleep while hidden with the '
      'saver on, and only then', () {
    final HiddenBudgetInputs inputs = HiddenBudgetInputs(inVoice: true);
    final ProviderContainer container = ProviderContainer(
      overrides: [
        ...inputs.overrides,
        voiceSessionProvider.overrideWith(_InVoice.new),
        routeStateProvider.overrideWith(_RouteAt.new),
        voiceScreenShareWatchTileProvider.overrideWith(_Watching.new),
      ],
    );
    addTearDown(container.dispose);
    bool enabled() => container.read(voiceWakelockEnabledProvider);

    expect(enabled(), isTrue);
    inputs.showUnfocused();
    expect(enabled(), isTrue, reason: 'visible on another monitor');
    inputs.hide();
    expect(enabled(), isFalse);
    inputs.focus();
    expect(enabled(), isTrue);
    inputs
      ..saver(on: false)
      ..hide();
    expect(enabled(), isTrue, reason: 'saver off is upstream behaviour');
  });
}
