import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/threads/providers/thread_ui_providers.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_binding.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_game_reader.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_policy.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_provider.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_triage.dart';
import 'package:fluxer_app/party/quiet_status/game_mode_summary.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/triage_binding.dart';
import 'package:fluxer_app/party/triage/triage_stats.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../os_quiet/os_quiet_test_support.dart';
import '../triage/support/triage_test_support.dart';
import 'support/match_quiet_test_support.dart';

const MatchQuietChoice _game = MatchQuietChoice.untilGameEnds();
const MatchQuietChoice _hour = MatchQuietChoice.lasting(3600);
const Duration _tick = Duration(seconds: 10);
const String _elden = r'C:\Games\eldenring.exe';

class _Harness {
  _Harness(this.c, this.time, this.probe, this.shown, this.opened);

  final ProviderContainer c;
  final FakeQuietTime time;
  final FakeGameProbe probe;
  final List<FluxerToast> shown;
  final List<String> opened;

  MatchQuietNotifier get quiets => c.read(matchQuietProvider.notifier);
  MatchQuietState get state => c.read(matchQuietProvider);
  void attention(WindowAttention value) => fakeAttention(c).set(value);

  void hold(MatchQuietTarget target, {bool isMention = false, String? path}) =>
      quiets.recordHeld(target.key, isMention: isMention, path: path);
}

Future<_Harness> _start({
  WindowAttention attention = WindowAttention.hidden,
  bool canDetect = true,
  bool realTimers = false,
  bool realToasts = false,
  List<Override> overrides = const <Override>[],
}) async {
  final FakeQuietTime time = FakeQuietTime();
  final FakeGameProbe probe = FakeGameProbe();
  final List<FluxerToast> shown = <FluxerToast>[];
  final List<String> opened = <String>[];
  final ProviderContainer c = await startTriageContainer(
    overrides: <Override>[
      windowAttentionProvider.overrideWith(
        () => FakeWindowAttention(attention),
      ),
      matchQuietClockProvider.overrideWithValue(time.clock),
      if (!realTimers)
        matchQuietTimerFactoryProvider.overrideWithValue(time.factory),
      matchQuietProbeProvider.overrideWithValue(canDetect ? probe.probe : null),
      if (!realToasts) matchQuietNoticeProvider.overrideWithValue(shown.add),
      matchQuietOpenPathProvider.overrideWithValue(opened.add),
      ...overrides,
    ],
  );
  c.listen<void>(matchQuietBindingProvider, (_, _) {});
  return _Harness(c, time, probe, shown, opened);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the shell runs it', () {
    expect(partyShellBindings, contains(matchQuietBindingProvider));
  });

  test('keeps the threads of a quiet channel known for the triage', () async {
    final _Harness h = await _start(
      overrides: <Override>[
        parentThreadsProvider.overrideWith(
          (Ref ref, (String, String) args) =>
              Stream<List<Channel>>.value(<Channel>[
                if (args.$2 == kGeneral.id)
                  const Channel(
                    id: 't1',
                    guildId: 'g1',
                    name: 't1',
                    parentId: 'c1',
                    type: ChannelType.publicThread,
                  ),
              ]),
        ),
      ],
    );
    h.quiets.quiet(kGeneral, _hour);
    await pumpEventQueue();
    // Nothing but the binding has read the thread map until here.
    expect(
      h.c
          .read(partyTriageEngineProvider)
          .decide(
            evt: quietMessage('1', channelId: 't1'),
            uid: kTriageTestUid,
          ),
      kMatchQuietHeldDecision,
    );
    expect(heldOf(h.c, kGeneral).messages, 1);
  });

  test(
    'a channel in a quiet community does not claim to alert again',
    () async {
      final _Harness h = await _start(attention: WindowAttention.focused);
      h.quiets
        ..quiet(kGeneral, _game)
        ..quiet(kGuild, _hour);
      h.hold(kGeneral);
      h.time.elapse(const Duration(minutes: 31));
      expect(h.state.quiets.keys, <String>[kGuild.key]);
      expect(
        h.shown.single.message,
        '#general is still quiet on this device. Arrived meanwhile: 1 message',
      );
    },
  );

  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  test('nothing quiet: no timer and no look, focus or not', () async {
    final _Harness h = await _start();
    h.attention(WindowAttention.focused);
    h.time.elapse(const Duration(hours: 1));
    expect(h.time.started, 0);
    expect(h.probe.calls, 0);
  });

  test('a timed quiet never looks for a game, and ends once', () async {
    final _Harness h = await _start(attention: WindowAttention.focused);
    h.quiets.quiet(kGeneral, _hour);
    h.hold(kGeneral, path: '/channels/g1/c1/1');
    h.time.elapse(const Duration(hours: 1, seconds: 5));
    expect(h.probe.calls, 0);
    expect(h.state.isEmpty, isTrue);
    expect(h.shown, hasLength(1));
    expect(h.shown.single.message, 'While #general was quiet: 1 message');
    expect(h.shown.single.duration, kMatchQuietNoticeDuration);
    h.shown.single.action!.onPressed();
    expect(h.opened, <String>['/channels/g1/c1/1']);
    h.time.elapse(const Duration(hours: 1));
    expect(h.shown, hasLength(1));
    expect(h.time.active, 0);
  });

  test('ends about 90 seconds after the game closed; says it once the '
      'player looks', () async {
    final _Harness h = await _start();
    h.probe.start(1, _elden);
    h.quiets.quiet(kGeneral, _game);
    h.time.elapse(const Duration(minutes: 20));
    h.hold(kGeneral, isMention: true);
    h.probe.exit(1);
    h.time.elapse(const Duration(seconds: 80));
    expect(h.state.isEmpty, isFalse);
    h.time.elapse(const Duration(seconds: 25));
    expect(h.state.isEmpty, isTrue);
    expect(h.shown, isEmpty);

    h.attention(WindowAttention.focused);
    expect(h.shown, isEmpty);
    h.time.elapse(const Duration(seconds: 1));
    expect(
      h.shown.single.message,
      'While #general was quiet: 1 message, 1 mention',
    );
    expect(h.shown.single.action, isNull);
  });

  test('a held message does not start the timer again', () async {
    final _Harness h = await _start();
    h.quiets.quiet(kGeneral, _hour);
    final int before = h.time.started;
    h
      ..hold(kGeneral)
      ..hold(kGeneral);
    await pumpEventQueue();
    expect(h.time.started, before);
  });

  test('one timer at a time, none once the last quiet is stopped', () async {
    final _Harness h = await _start();
    h.quiets
      ..quiet(kGeneral, _hour)
      ..quiet(kBob, _game);
    expect(h.time.active, 1);
    h.quiets.stop(kBob.key);
    expect(h.time.active, 1);
    h.quiets.stop(kGeneral.key);
    expect(h.time.active, 0);
    h.time.elapse(const Duration(minutes: 5));
    expect(h.probe.calls, 0);
  });

  test('two rounds before the player looks add up in one line', () async {
    final _Harness h = await _start();
    for (int round = 0; round < 2; round++) {
      h.quiets.quiet(kGeneral, _hour);
      h.hold(kGeneral);
      h.time.elapse(const Duration(hours: 1));
    }
    h.attention(WindowAttention.focused);
    h.time.elapse(const Duration(seconds: 1));
    expect(h.shown.single.message, 'While #general was quiet: 2 messages');
  });

  test('nothing held and an expected end stays silent', () async {
    final _Harness h = await _start(attention: WindowAttention.focused);
    h.quiets.quiet(kGeneral, _hour);
    h.time.elapse(const Duration(hours: 2));
    expect(h.state.isEmpty, isTrue);
    expect(h.shown, isEmpty);
  });

  test('gives up after 30 minutes and says so', () async {
    final _Harness h = await _start(attention: WindowAttention.focused);
    h.quiets.quiet(kGeneral, _game);
    h.time.elapse(const Duration(minutes: 31));
    expect(
      h.shown.single.message,
      'No full-screen game was seen, so #general alerts again.',
    );
  });

  test('coming back to Party catches up on a late timer', () async {
    final _Harness h = await _start();
    h.quiets.quiet(kGeneral, _hour);
    h.hold(kGeneral);
    // The PC slept: the clock moved, the timer did not.
    h.time.now = h.time.now.add(const Duration(hours: 3));
    h.attention(WindowAttention.focused);
    expect(h.state.isEmpty, isTrue);
  });

  test('waits until no other line was shown for a second', () async {
    final _Harness h = await _start(attention: WindowAttention.focused);
    h.quiets.quiet(kGeneral, _hour);
    h.hold(kGeneral);
    final Toast toasts = h.c.read(toastProvider.notifier)
      ..show(const FluxerToast(message: 'other'));
    h.time.elapse(const Duration(hours: 1));
    expect(h.state.isEmpty, isTrue);
    expect(h.shown, isEmpty);
    // The list empties for a moment between two lines.
    toasts.state = <ToastEntry>[];
    h.time.elapse(const Duration(milliseconds: 500));
    toasts.show(const FluxerToast(message: 'next'));
    h.time.elapse(const Duration(seconds: 30));
    expect(h.shown, isEmpty);
    toasts.state = <ToastEntry>[];
    h.time.elapse(const Duration(milliseconds: 900));
    expect(h.shown, isEmpty);
    h.time.elapse(const Duration(milliseconds: 100));
    expect(h.shown, hasLength(1));
  });

  test('looking away again starts the second over', () async {
    final _Harness h = await _start(attention: WindowAttention.focused);
    h.quiets.quiet(kGeneral, _hour);
    h.hold(kGeneral);
    h.time.elapse(const Duration(hours: 1));
    h.attention(WindowAttention.hidden);
    h.time.elapse(const Duration(minutes: 1));
    expect(h.shown, isEmpty);
    h.attention(WindowAttention.focused);
    h.time.elapse(const Duration(seconds: 1));
    expect(h.shown, hasLength(1));
  });

  test('with the Game mode summary and a third line, all are shown', () async {
    final _Harness h = await _start(realTimers: true, realToasts: true);
    h.c.listen<void>(gameModeSummaryBindingProvider, (_, _) {});
    final List<String> seen = <String>[];
    h.c.listen<List<ToastEntry>>(toastProvider, (_, List<ToastEntry> next) {
      for (final ToastEntry e in next) {
        if (e.isVisible && !seen.contains(e.toast.message)) {
          seen.add(e.toast.message);
        }
      }
    });
    fakeAsync((FakeAsync async) {
      void elapse(Duration by) {
        // The clock first: a timer that fires sees at least its due time.
        h.time.now = h.time.now.add(by);
        async.elapse(by);
      }

      // By a game, not by hand: a setting would write to the database, which
      // never finishes in here.
      void gameMode({required bool on}) {
        h.c
            .read(gameModeAutoSourcesProvider.notifier)
            .setSource(GameModeSource.fullScreen, active: on);
        h.c.read(gameModeStateProvider);
      }

      gameMode(on: true);
      h.c
          .read(heldSinceGameModeOnProvider.notifier)
          .recordHeld(channelId: 'x', isDm: false, isMention: false);
      h.quiets.quiet(kGeneral, _hour);
      h.hold(kGeneral);
      elapse(const Duration(hours: 1));
      expect(h.state.isEmpty, isTrue);
      gameMode(on: false);
      expect(seen, isEmpty);

      h.attention(WindowAttention.focused);
      elapse(const Duration(seconds: 2));
      expect(seen, hasLength(1));
      h.c
          .read(toastProvider.notifier)
          .show(const FluxerToast(message: 'other'));
      elapse(const Duration(seconds: 30));
      expect(seen, hasLength(3));
      expect(seen[1], 'other');
      expect(seen[2], 'While #general was quiet: 1 message');
      elapse(const Duration(minutes: 1));
    });
  });

  test('an account switch before the look shows nothing', () async {
    final _Harness h = await _start();
    h.quiets.quiet(kGeneral, _hour);
    h.hold(kGeneral);
    h.time.elapse(const Duration(hours: 1));
    h.c.read(currentUserIdProvider.notifier).set('someone-else');
    h.c.read(matchQuietBindingProvider);
    h.attention(WindowAttention.focused);
    h.time.elapse(const Duration(minutes: 1));
    expect(h.shown, isEmpty);
  });

  test('signing out ends every quiet and the look for the game', () async {
    final _Harness h = await _start();
    h.c.read(authStateProvider.notifier).setAuthenticated(value: true);
    h.quiets.quiet(kGeneral, _game);
    await pumpEventQueue();
    expect(h.time.active, 1);
    // An expired session, or the app lock: the user id stays set.
    h.c.read(authStateProvider.notifier).setAuthenticated(value: false);
    await pumpEventQueue();
    expect(h.state.isEmpty, isTrue);
    expect(h.time.active, 0);
    h.c.read(authStateProvider.notifier).setAuthenticated(value: true);
    expect(h.state.isEmpty, isTrue);
  });

  test('dispose cancels every timer', () async {
    final _Harness h = await _start(attention: WindowAttention.focused);
    h.quiets
      ..quiet(kGeneral, _hour)
      ..quiet(kBob, _game);
    h.hold(kGeneral);
    h.time.elapse(const Duration(hours: 1));
    expect(h.time.active, greaterThan(0));
    await pumpEventQueue();
    h.c.dispose();
    expect(h.time.active, 0);
  });

  test('an error while looking does not stop the next look', () async {
    final _Harness h = await _start();
    h.quiets.quiet(kGeneral, _game);
    h.probe
      ..start(1, _elden)
      ..error = StateError('win32');
    h.time.elapse(_tick * 3);
    expect(h.state.quiets[kGeneral.key]!.gameSeen, isFalse);
    h.probe.error = null;
    h.time.elapse(_tick);
    expect(h.state.quiets[kGeneral.key]!.gameSeen, isTrue);
  });

  test(
    'an error in a wake itself is logged and the next one still set',
    () async {
      bool broken = false;
      final _Harness h = await _start(
        overrides: <Override>[
          matchQuietProvider.overrideWith(
            () => _BreakableNotifier(() => broken),
          ),
        ],
      );
      h.quiets.quiet(kGeneral, _game);
      broken = true;
      h.time.elapse(_tick * 2);
      expect(h.time.active, 1);
      broken = false;
      h.probe.start(1, _elden);
      h.time.elapse(_tick);
      expect(h.state.quiets[kGeneral.key]!.gameSeen, isTrue);
    },
  );

  test('where no game can be seen it is not offered and never polls', () async {
    final _Harness h = await _start(canDetect: false);
    expect(h.quiets.quiet(kGeneral, _game), MatchQuietResult.unavailable);
    expect(h.c.read(matchQuietChoicesProvider), isNot(contains(_game)));
    h.quiets.quiet(kGeneral, _hour);
    h.time.elapse(const Duration(minutes: 30));
    // Every five minutes at most, for the clock only.
    expect(h.time.started, lessThan(10));
    expect(h.probe.calls, 0);
  });

  test('on a phone it does nothing', () async {
    useQuietTestPhone();
    final _Harness h = await _start(attention: WindowAttention.focused);
    h.time.elapse(const Duration(hours: 1));
    expect(h.time.started, 0);
  });
}

class _BreakableNotifier extends MatchQuietNotifier {
  _BreakableNotifier(this._broken);

  final bool Function() _broken;

  @override
  List<EndedMatchQuiet> advance(GameReading? reading) {
    if (_broken()) {
      throw StateError('broken');
    }
    return super.advance(reading);
  }
}
