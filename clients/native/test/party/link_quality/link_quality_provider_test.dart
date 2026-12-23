import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' show StatsReport;
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:fluxer_app/party/link_quality/link_quality_settings.dart';
import 'package:fluxer_app/party/link_quality/link_stats_parser.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:livekit_client/livekit_client.dart' show ConnectionQuality;

import '../../helpers/open_test_database.dart';

/// A call whose stats a test hands out by hand.
class FakeLinkRoomView implements PartyLinkRoomView {
  FakeLinkRoomView({this.connectionQuality = ConnectionQuality.excellent});

  @override
  ConnectionQuality connectionQuality;

  /// What each read returns; null means a read that never completes.
  Future<List<StatsReport>?> Function()? onRead = () async => <StatsReport>[];

  int reads = 0;
  final List<Completer<List<StatsReport>?>> pending =
      <Completer<List<StatsReport>?>>[];

  @override
  Future<List<StatsReport>?> readSenderStats() {
    reads++;
    final Future<List<StatsReport>?> Function()? read = onRead;
    if (read != null) {
      return read();
    }
    final Completer<List<StatsReport>?> completer =
        Completer<List<StatsReport>?>();
    pending.add(completer);
    return completer.future;
  }
}

List<StatsReport> _stats({
  double rttSeconds = 0.04,
  double jitter = 0.005,
  int packetsSent = 100,
}) => <StatsReport>[
  StatsReport('OT1', 'outbound-rtp', 0, <dynamic, dynamic>{
    'kind': 'audio',
    'remoteId': 'RI1',
    'packetsSent': packetsSent,
  }),
  StatsReport('RI1', 'remote-inbound-rtp', 0, <dynamic, dynamic>{
    'roundTripTime': rttSeconds,
    'jitter': jitter,
    'fractionLost': 0.0,
    'packetsLost': 0,
  }),
];

class _Value<T> extends Notifier<T> {
  _Value(this._initial);

  final T _initial;

  @override
  T build() => _initial;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set(T value) => state = value;
}

final NotifierProvider<_Value<PartyLinkRoomView?>, PartyLinkRoomView?>
_viewProvider =
    NotifierProvider<_Value<PartyLinkRoomView?>, PartyLinkRoomView?>(
      () => _Value<PartyLinkRoomView?>(null),
    );
final NotifierProvider<_Value<bool>, bool> _settingProvider =
    NotifierProvider<_Value<bool>, bool>(() => _Value<bool>(true));
final NotifierProvider<_Value<bool>, bool> _pollingProvider =
    NotifierProvider<_Value<bool>, bool>(() => _Value<bool>(true));

class _Foreground extends AppUiForeground {
  @override
  bool build() => true;
}

class _Harness {
  _Harness({PartyLinkRoomView? view, bool settingOn = true}) {
    container = ProviderContainer(
      overrides: <Override>[
        partyLinkRoomViewProvider.overrideWith(
          (Ref ref) => ref.watch(_viewProvider),
        ),
        partyMeasuredLinkQualityEnabledProvider.overrideWith(
          (Ref ref) => ref.watch(_settingProvider),
        ),
        partyHiddenStatsPollingProvider.overrideWith(
          (Ref ref) => ref.watch(_pollingProvider),
        ),
        appUiForegroundProvider.overrideWith(_Foreground.new),
      ],
    );
    container.read(_viewProvider.notifier).set(view);
    container.read(_settingProvider.notifier).set(settingOn);
    container.listen<LinkQualityView>(
      partyLinkQualityProvider,
      (_, LinkQualityView next) => states.add(next),
      fireImmediately: true,
    );
  }

  late final ProviderContainer container;
  final List<LinkQualityView> states = <LinkQualityView>[];

  LinkQualityView get view => container.read(partyLinkQualityProvider);

  void setView(PartyLinkRoomView? view) =>
      container.read(_viewProvider.notifier).set(view);
  void setSetting({required bool on}) =>
      container.read(_settingProvider.notifier).set(on);
  void setPolling({required bool on}) =>
      container.read(_pollingProvider.notifier).set(on);
  void setForeground({required bool on}) =>
      container.read(appUiForegroundProvider.notifier).setResumed(on);

  void dispose() => container.dispose();
}

void main() {
  test('reads at once, then at most once per tick', () {
    fakeAsync((FakeAsync async) {
      final FakeLinkRoomView room = FakeLinkRoomView()
        ..onRead = () async => _stats();
      final _Harness h = _Harness(view: room);
      async.elapse(Duration.zero);
      expect(room.reads, 1);
      expect(h.view.level, LinkQualityLevel.good);
      expect(h.view.rttMs, 40);
      expect(h.view.jitterMs, closeTo(5, 1e-9));
      expect(h.view.measured, isTrue);
      expect(async.periodicTimerCount, 1);

      async.elapse(const Duration(milliseconds: 1999));
      expect(room.reads, 1);
      async.elapse(const Duration(milliseconds: 1));
      expect(room.reads, 2);
      async.elapse(const Duration(seconds: 10));
      expect(room.reads, 7);
      h.dispose();
    });
  });

  test('a native read still running starts no other read; ticks meanwhile '
      'follow ConnectionQuality alone', () {
    fakeAsync((FakeAsync async) {
      final FakeLinkRoomView room = FakeLinkRoomView()..onRead = null;
      final _Harness h = _Harness(view: room);
      async.elapse(Duration.zero);
      expect(room.reads, 1);
      // A hide and show while the read is pending starts no second read.
      h.setPolling(on: false);
      async.elapse(Duration.zero);
      h.setPolling(on: true);
      async.elapse(Duration.zero);
      expect(room.reads, 1);

      // The tick stops waiting after the timeout, but the native call may
      // still be running: no tick stacks another one on it.
      async.elapse(kLinkQualityTick);
      expect(room.reads, 1);
      expect(h.view.level, LinkQualityLevel.good);
      expect(h.view.measured, isFalse);
      room.connectionQuality = ConnectionQuality.lost;
      async.elapse(kLinkQualityTick * 5);
      expect(room.reads, 1);
      expect(h.view.level, LinkQualityLevel.poor);

      // Once the native call returns, the next tick reads again.
      room
        ..connectionQuality = ConnectionQuality.excellent
        ..onRead = () async => _stats();
      room.pending.single.complete(null);
      async.elapse(kLinkQualityTick);
      expect(room.reads, 2);
      expect(h.view.rttMs, 40);
      h.dispose();
    });
  });

  test('a read that never completes is released after the timeout and the '
      'level comes from ConnectionQuality alone', () {
    fakeAsync((FakeAsync async) {
      final FakeLinkRoomView room = FakeLinkRoomView(
        connectionQuality: ConnectionQuality.poor,
      )..onRead = null;
      final _Harness h = _Harness(view: room);
      async.elapse(Duration.zero);
      expect(h.view.level, LinkQualityLevel.hidden);
      async.elapse(kLinkStatsReadTimeout);
      expect(h.view.level, LinkQualityLevel.poor);
      expect(h.view.measured, isFalse);
      expect(h.view.rttMs, isNull);
      async.elapse(const Duration(seconds: 4));
      expect(room.reads, 1);
      h.dispose();
    });
  });

  test('a throwing reader gives a ConnectionQuality-only level', () {
    fakeAsync((FakeAsync async) {
      final FakeLinkRoomView room = FakeLinkRoomView()
        ..onRead = () => Future<List<StatsReport>?>.error(StateError('boom'));
      final _Harness h = _Harness(view: room);
      async.elapse(Duration.zero);
      expect(h.view.level, LinkQualityLevel.good);
      expect(h.view.measured, isFalse);
      expect(h.view.rttMs, isNull);
      expect(h.view.lossPercent, isNull);
      expect(h.view.jitterMs, isNull);
      expect(h.view.serverQuality, ConnectionQuality.excellent);
      h.dispose();
    });
  });

  test('a null view stays hidden and never starts a timer', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      async.elapse(const Duration(seconds: 10));
      expect(h.view, LinkQualityView.hidden);
      expect(async.periodicTimerCount, 0);
      h.dispose();
    });
  });

  test('with the setting off the reader is never called', () {
    fakeAsync((FakeAsync async) {
      final FakeLinkRoomView room = FakeLinkRoomView();
      final _Harness h = _Harness(view: room, settingOn: false);
      async.elapse(const Duration(seconds: 10));
      expect(room.reads, 0);
      expect(h.view, LinkQualityView.hidden);
      expect(async.periodicTimerCount, 0);

      h.setSetting(on: true);
      async.elapse(Duration.zero);
      expect(room.reads, 1);
      expect(async.periodicTimerCount, 1);

      h.setSetting(on: false);
      async.elapse(Duration.zero);
      expect(h.view, LinkQualityView.hidden);
      expect(async.periodicTimerCount, 0);
      h.dispose();
    });
  });

  test(
    'the timer stops when hidden or backgrounded and restarts when shown',
    () {
      fakeAsync((FakeAsync async) {
        final FakeLinkRoomView room = FakeLinkRoomView()
          ..onRead = () async => _stats();
        final _Harness h = _Harness(view: room);
        async.elapse(Duration.zero);
        expect(h.view.level, LinkQualityLevel.good);

        h.setPolling(on: false);
        async.elapse(Duration.zero);
        expect(async.periodicTimerCount, 0);
        expect(h.view, LinkQualityView.hidden);
        final int readsWhileHidden = room.reads;
        async.elapse(const Duration(minutes: 1));
        expect(room.reads, readsWhileHidden);

        h.setPolling(on: true);
        async.elapse(Duration.zero);
        expect(async.periodicTimerCount, 1);
        expect(room.reads, readsWhileHidden + 1);
        expect(h.view.level, LinkQualityLevel.good);

        h.setForeground(on: false);
        async.elapse(Duration.zero);
        expect(async.periodicTimerCount, 0);
        expect(h.view, LinkQualityView.hidden);
        async.elapse(const Duration(minutes: 1));
        expect(room.reads, readsWhileHidden + 1);

        h.setForeground(on: true);
        async.elapse(Duration.zero);
        expect(async.periodicTimerCount, 1);
        expect(room.reads, readsWhileHidden + 2);
        h.dispose();
      });
    },
  );

  test('a quick hide and show does not read twice within a tick', () {
    fakeAsync((FakeAsync async) {
      final FakeLinkRoomView room = FakeLinkRoomView()
        ..onRead = () async => _stats();
      final _Harness h = _Harness(view: room);
      async.elapse(Duration.zero);
      expect(room.reads, 1);
      h.setPolling(on: false);
      async.elapse(Duration.zero);
      h.setPolling(on: true);
      async.elapse(Duration.zero);
      expect(room.reads, 1);
      async.elapse(kLinkQualityTick);
      expect(room.reads, 2);
      h.dispose();
    });
  });

  test('a late result after a view swap is ignored', () {
    fakeAsync((FakeAsync async) {
      final FakeLinkRoomView first = FakeLinkRoomView()..onRead = null;
      final FakeLinkRoomView second = FakeLinkRoomView(
        connectionQuality: ConnectionQuality.good,
      )..onRead = null;
      final _Harness h = _Harness(view: first);
      async.elapse(Duration.zero);
      expect(first.pending, hasLength(1));

      h.setView(second);
      async.elapse(const Duration(milliseconds: 500));
      first.pending.single.complete(_stats(rttSeconds: 0.5));
      async.elapse(Duration.zero);
      expect(h.view, LinkQualityView.hidden);
      expect(h.states.where((LinkQualityView s) => s.rttMs == 500), isEmpty);
      h.dispose();
    });
  });

  test('leaving the call resets to hidden at once', () {
    fakeAsync((FakeAsync async) {
      final FakeLinkRoomView room = FakeLinkRoomView()
        ..onRead = () async => _stats();
      final _Harness h = _Harness(view: room);
      async.elapse(Duration.zero);
      expect(h.view.level, LinkQualityLevel.good);
      h.setView(null);
      async.elapse(Duration.zero);
      expect(h.view, LinkQualityView.hidden);
      expect(async.periodicTimerCount, 0);
      h.dispose();
    });
  });

  test('a lost link shows Poor at once; a worse rtt needs two samples', () {
    fakeAsync((FakeAsync async) {
      final FakeLinkRoomView room = FakeLinkRoomView();
      double rtt = 0.04;
      room.onRead = () async => _stats(rttSeconds: rtt);
      final _Harness h = _Harness(view: room);
      async.elapse(Duration.zero);
      expect(h.view.level, LinkQualityLevel.good);

      rtt = 0.35;
      async.elapse(kLinkQualityTick);
      expect(h.view.level, LinkQualityLevel.good);
      expect(h.view.rttMs, 350);
      async.elapse(kLinkQualityTick);
      expect(h.view.level, LinkQualityLevel.poor);

      rtt = 0.04;
      async.elapse(kLinkQualityTick * 3);
      expect(h.view.level, LinkQualityLevel.good);

      room.connectionQuality = ConnectionQuality.lost;
      async.elapse(kLinkQualityTick);
      expect(h.view.level, LinkQualityLevel.poor);
      h.dispose();
    });
  });

  test('disposing while a read is pending drops the result', () {
    fakeAsync((FakeAsync async) {
      final FakeLinkRoomView room = FakeLinkRoomView()..onRead = null;
      final _Harness h = _Harness(view: room);
      async.elapse(Duration.zero);
      h.dispose();
      room.pending.single.complete(_stats());
      async.elapse(Duration.zero);
      expect(async.periodicTimerCount, 0);
    });
  });

  group('samples', () {
    test('every applied reading is published once, before the hysteresis', () {
      fakeAsync((FakeAsync async) {
        final FakeLinkRoomView room = FakeLinkRoomView();
        double rtt = 0.04;
        int sent = 0;
        bool sending = true;
        room.onRead = () async {
          sent += sending ? 100 : 0;
          return _stats(rttSeconds: rtt, packetsSent: sent);
        };
        final _Harness h = _Harness(view: room);
        final List<PartyLinkSample> samples = <PartyLinkSample>[];
        final void Function() stop = h.container
            .read(partyLinkSampleHubProvider)
            .listen(samples.add);
        async.elapse(Duration.zero);
        expect(samples, hasLength(1));
        expect(samples.single.level, LinkQualityLevel.good);
        expect(samples.single.rttMs, 40);
        expect(samples.single.sending, isNull);

        // Equal readings do not change the view but are published.
        async.elapse(kLinkQualityTick * 2);
        expect(samples, hasLength(3));
        expect(samples.last.sending, isTrue);

        rtt = 0.35;
        sending = false;
        async.elapse(kLinkQualityTick);
        expect(h.view.level, LinkQualityLevel.good);
        expect(samples.last.level, LinkQualityLevel.poor);
        expect(samples.last.serverQuality, ConnectionQuality.excellent);
        expect(samples.last.sending, isFalse);
        // Listening costs no reading.
        expect(room.reads, 4);

        stop();
        async.elapse(kLinkQualityTick);
        expect(samples, hasLength(4));
        h.dispose();
      });
    });

    test('nothing is published for a room that was left or after dispose', () {
      fakeAsync((FakeAsync async) {
        final FakeLinkRoomView first = FakeLinkRoomView()..onRead = null;
        final FakeLinkRoomView second = FakeLinkRoomView()..onRead = null;
        final _Harness h = _Harness(view: first);
        final List<PartyLinkSample> samples = <PartyLinkSample>[];
        h.container.read(partyLinkSampleHubProvider).listen(samples.add);
        async.elapse(Duration.zero);
        h.setView(second);
        async.elapse(const Duration(milliseconds: 500));
        first.pending.single.complete(_stats());
        async.elapse(Duration.zero);
        expect(samples, isEmpty);
        h.dispose();
        for (final Completer<List<StatsReport>?> read in second.pending) {
          read.complete(_stats());
        }
        async.elapse(const Duration(seconds: 10));
        expect(samples, isEmpty);
      });
    });

    test('a listener that throws changes nothing for the others', () {
      fakeAsync((FakeAsync async) {
        final FakeLinkRoomView room = FakeLinkRoomView()
          ..onRead = () async => _stats();
        final _Harness h = _Harness(view: room);
        final List<PartyLinkSample> samples = <PartyLinkSample>[];
        h.container.read(partyLinkSampleHubProvider)
          ..listen((_) => throw StateError('listener'))
          ..listen(samples.add);
        async.elapse(kLinkQualityTick * 2);
        expect(samples, hasLength(3));
        expect(h.view.level, LinkQualityLevel.good);
        expect(async.periodicTimerCount, 1);
        h.dispose();
      });
    });

    test('linkIsSending', () {
      LinkStatsSnapshot sent(int? packets) =>
          LinkStatsSnapshot(packetsSent: packets);
      for (final (
            LinkStatsSnapshot? before,
            LinkStatsSnapshot? now,
            bool? sending,
          )
          in <(LinkStatsSnapshot?, LinkStatsSnapshot?, bool?)>[
            (null, null, null),
            (null, sent(5), null),
            (sent(5), null, null),
            (sent(null), sent(5), null),
            (sent(5), sent(null), null),
            (sent(5), sent(6), true),
            (sent(5), sent(5), false),
            (sent(5), sent(4), null),
          ]) {
        expect(linkIsSending(before, now), sending);
      }
    });
  });

  test('the setting is on by default and the gate follows it', () async {
    final FluxerDatabase db = openTestDatabase();
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[fluxerDatabaseProvider.overrideWithValue(db)],
    );
    addTearDown(container.dispose);
    await container.read(localSettingsStoreProvider).load();
    expect(kPartyMeasuredLinkQuality.name, 'party_measured_link_quality');
    expect(container.read(partyMeasuredLinkQualityEnabledProvider), isTrue);
    container
        .read(partySettingProvider(kPartyMeasuredLinkQuality).notifier)
        .set(false);
    expect(container.read(partyMeasuredLinkQualityEnabledProvider), isFalse);
  });

  group('partyLinkRoomViewProvider', () {
    for (final (String name, VoiceSessionState state)
        in <(String, VoiceSessionState)>[
          ('idle', const VoiceSessionState()),
          (
            'connected without a LiveKit room',
            const VoiceSessionState(
              isConnected: true,
              guildId: 'g1',
              channelId: 'v1',
            ),
          ),
        ]) {
      test('is null when $name', () {
        final ProviderContainer container = ProviderContainer(
          overrides: <Override>[
            voiceSessionProvider.overrideWith(() => _Session(state)),
          ],
        );
        addTearDown(container.dispose);
        expect(container.read(partyLinkRoomViewProvider), isNull);
      });
    }
  });
}

class _Session extends VoiceSession {
  _Session(this._state);

  final VoiceSessionState _state;

  @override
  VoiceSessionState build() => _state;
}
