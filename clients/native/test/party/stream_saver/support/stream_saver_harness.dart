import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_binding.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_keep.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_policy.dart';

import '../../../helpers/open_test_database.dart';
import '../../background/support/hidden_budget_harness.dart';

const OsQuietState kCovered = OsQuietState(
  fullScreenGame: true,
  gameCoversParty: true,
);

/// Stands in for the full-screen detector; the test says what it settled on.
class FakeSampler extends OsQuietSampler {
  static int builds = 0;

  @override
  OsQuietState build() {
    builds++;
    return OsQuietState.none;
  }

  // A setter would not read like the system report it stands in for.
  // ignore: use_setters_to_change_properties
  void report(OsQuietState value) => state = value;
}

/// The signed-in account, moved by hand.
class FakeAccount extends CurrentUserId {
  @override
  String? build() => 'me';

  void signOut() => state = null;
}

/// One call of the suspend seam.
typedef SuspendCall = ({bool suspended, Set<String> keep});

/// A Windows PC in voice with Party visible under the player's hand: the
/// test moves the window, the game, the settings and the call.
class StreamSaverHarness {
  StreamSaverHarness({
    WindowAttention attention = WindowAttention.visibleUnfocused,
    bool hiddenSaver = true,
    bool inVoice = true,
    bool windows = true,
    bool realSuspend = false,
  }) : inputs = HiddenBudgetInputs(
         attention: attention,
         saver: hiddenSaver,
         inVoice: inVoice,
       ) {
    FakeSampler.builds = 0;
    container = ProviderContainer(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        currentUserIdProvider.overrideWith(FakeAccount.new),
        osQuietProbeProvider.overrideWithValue(
          windows ? () => const OsQuietSample() : null,
        ),
        osQuietSamplerProvider.overrideWith(FakeSampler.new),
        streamSaverTimerFactoryProvider.overrideWithValue((
          Duration duration,
          void Function() callback,
        ) {
          final Timer timer = Timer(duration, callback);
          timers.add(timer);
          return timer;
        }),
        if (!realSuspend)
          streamSaverSuspendProvider.overrideWithValue(({
            required bool suspended,
            Set<String> keepStreamsOf = const <String>{},
          }) {
            calls.add((suspended: suspended, keep: keepStreamsOf));
          }),
        ...inputs.overrides,
      ],
    );
  }

  final HiddenBudgetInputs inputs;
  late final ProviderContainer container;
  final List<SuspendCall> calls = <SuspendCall>[];
  final List<Timer> timers = <Timer>[];
  final List<StreamSaverPhase> phases = <StreamSaverPhase>[];

  bool get timersPending => timers.any((Timer t) => t.isActive);

  StreamSaverPhase get phase => container.read(partyStreamSaverPhaseProvider);

  void listenPhase() => container.listen<StreamSaverPhase>(
    partyStreamSaverPhaseProvider,
    (_, StreamSaverPhase next) => phases.add(next),
  );

  void game(OsQuietState value) =>
      (container.read(osQuietSamplerProvider.notifier) as FakeSampler).report(
        value,
      );

  void setSetting(PartyBoolSetting setting, {required bool on}) =>
      container.read(partySettingProvider(setting).notifier).set(on);

  void keep(String userId, {required bool on}) =>
      container.read(partyKeepStreamProvider.notifier).set(userId, keep: on);
}
