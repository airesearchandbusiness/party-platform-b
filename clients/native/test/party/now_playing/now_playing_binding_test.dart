import 'dart:async';

import 'package:clock/clock.dart';
import 'package:dio/dio.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/party/now_playing/now_playing_binding.dart';
import 'package:fluxer_app/party/now_playing/now_playing_decision.dart';
import 'package:fluxer_app/party/now_playing/now_playing_names.dart';
import 'package:fluxer_app/party/now_playing/now_playing_record.dart';
import 'package:fluxer_app/party/now_playing/now_playing_settings.dart';
import 'package:fluxer_app/party/now_playing/windows_process_identity.dart';
import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_dart/export.dart'
    show CustomStatusPayload, CustomStatusResponse;
import 'package:fluxer_dart/gateway.dart' show GatewayConnection, GatewayState;

const int _eldenPid = 100;
const String _eldenPath = r'C:\Games\ELDEN RING\Game\eldenring.exe';
const String _eldenText = 'Playing ELDEN RING';
const int _hadesPid = 200;
const String _hadesPath = r'C:\Games\Hades\Hades.exe';
const String _hadesText = 'Playing Hades';

/// An in-memory store (never loaded, so nothing reaches a database) that
/// logs each flush with the crash record it would write.
class _RecordingStore extends LocalSettingsStore {
  _RecordingStore(this.log)
    : super(() => throw StateError('no database in this test'));

  final List<String> log;

  /// When set, a flush waits for this before it finishes.
  Completer<void>? flushGate;

  @override
  Future<void> flush() async {
    final NowPlayingRecord? record = kNowPlayingRecord.readFrom(this);
    log.add('flush:${record?.ownedText}');
    await flushGate?.future;
    await super.flush();
  }
}

class _FakeProbe {
  int? frontPid;
  final Map<int, ProcessIdentity> identities = <int, ProcessIdentity>{};
  final Set<int> runningPids = <int>{};
  int foregroundCalls = 0;
  int identityCalls = 0;
  int runningCalls = 0;

  void start(int pid, String path, {String? product, bool inFront = true}) {
    identities[pid] = (
      exePath: path,
      exeName: exeNameFromPath(path),
      productName: product,
    );
    runningPids.add(pid);
    if (inFront) {
      frontPid = pid;
    }
  }

  void exit(int pid) {
    runningPids.remove(pid);
    if (frontPid == pid) {
      frontPid = null;
    }
  }

  NowPlayingProbe get probe => (
    foreground: () {
      foregroundCalls++;
      final int? pid = frontPid;
      return pid == null
          ? kNoForegroundProcessReading
          : (fullScreen: true, pid: pid);
    },
    identity: (int pid) {
      identityCalls++;
      return identities[pid];
    },
    running: (int pid, String path) {
      runningCalls++;
      return runningPids.contains(pid) &&
          identities[pid]?.exePath.toLowerCase() == path.toLowerCase();
    },
  );
}

class _AccountNotifier extends Notifier<NowPlayingAccount> {
  @override
  NowPlayingAccount build() =>
      (userId: 'u1', statusKnown: true, invisible: false, customStatus: null);

  void setStatus(CustomStatusResponse? status) => state = (
    userId: state.userId,
    statusKnown: state.statusKnown,
    invisible: state.invisible,
    customStatus: status,
  );

  // A method, as notifiers in the app change state through methods.
  // ignore: use_setters_to_change_properties
  void update(NowPlayingAccount next) => state = next;
}

final NotifierProvider<_AccountNotifier, NowPlayingAccount> _account =
    NotifierProvider<_AccountNotifier, NowPlayingAccount>(_AccountNotifier.new);

class _GatewayNotifier extends Notifier<bool> {
  @override
  bool build() => true;

  // A method, as notifiers in the app change state through methods.
  // ignore: use_setters_to_change_properties
  void set({required bool ready}) => state = ready;
}

final NotifierProvider<_GatewayNotifier, bool> _gateway =
    NotifierProvider<_GatewayNotifier, bool>(_GatewayNotifier.new);

/// A connection whose state the test sets.
class _FakeConnection extends GatewayConnection {
  _FakeConnection() : super(token: 'test', dio: Dio());

  final StreamController<GatewayState> _changes =
      StreamController<GatewayState>.broadcast();
  GatewayState _current = GatewayState.connected;
  bool stale = false;

  void move(GatewayState next) {
    _current = next;
    _changes.add(next);
  }

  @override
  GatewayState get state => _current;

  @override
  Stream<GatewayState> get stateChanges => _changes.stream;

  @override
  bool get isLikelyStale => stale;
}

CustomStatusResponse _status(
  String? text, {
  String? emojiName,
  DateTime? expiresAt,
}) => CustomStatusResponse(
  text: text,
  emojiName: emojiName,
  expiresAt: expiresAt,
  emojiAnimated: false,
);

class _Harness {
  _Harness({
    bool enabled = true,
    bool withProbe = true,
    NowPlayingExistingStatusMode mode = NowPlayingExistingStatusMode.keepMine,
    List<String>? ignored,
    List<String>? renames,
    NowPlayingRecord? record,
    CustomStatusResponse? status,
    _FakeConnection? connection,
  }) {
    store = _RecordingStore(log);
    container = ProviderContainer(
      overrides: [
        localSettingsStoreProvider.overrideWithValue(store),
        nowPlayingProbeProvider.overrideWithValue(
          withProbe ? fakeProbe.probe : null,
        ),
        nowPlayingStatusApiProvider.overrideWithValue((
          set: _set,
          clear: _clear,
        )),
        nowPlayingAccountProvider.overrideWith(
          (Ref ref) => ref.watch(_account),
        ),
        gatewayHasAuthTokenProvider.overrideWithValue(connection != null),
        if (connection != null)
          gatewayConnectionProvider.overrideWithValue(connection)
        else
          nowPlayingGatewayReadyProvider.overrideWith(
            (Ref ref) => ref.watch(_gateway),
          ),
        nowPlayingStatusTemplateProvider.overrideWithValue(
          (String game) => 'Playing $game',
        ),
      ],
    );
    void set<T>(PartySetting<T> setting, T value) =>
        container.read(partySettingProvider(setting).notifier).set(value);
    set(kNowPlayingEnabled, enabled);
    set(kNowPlayingExistingStatus, mode);
    if (ignored != null) {
      set(kNowPlayingIgnored, ignored);
    }
    if (renames != null) {
      set(kNowPlayingRenames, renames);
    }
    if (record != null) {
      set(kNowPlayingRecord, record);
    }
    if (status != null) {
      account.setStatus(status);
    }
    if (connection != null) {
      container.read(gatewayReadyProvider.notifier).setReady();
    }
    log.clear();
    listen();
  }

  /// Subscribes to the binding, as the shell does.
  void listen() =>
      shell = container.listen<void>(nowPlayingBindingProvider, (_, _) {});

  final List<String> log = <String>[];
  final List<CustomStatusPayload> payloads = <CustomStatusPayload>[];
  final _FakeProbe fakeProbe = _FakeProbe();
  late final _RecordingStore store;
  late final ProviderContainer container;
  late ProviderSubscription<void> shell;

  /// Make the next sends fail.
  bool fail = false;

  /// What the server answered to a failing send, if it did.
  DioException? failure;

  /// When set, a send waits for this before it finishes.
  Completer<void>? gate;

  _AccountNotifier get account => container.read(_account.notifier);

  List<String> get sends =>
      log.where((String e) => !e.startsWith('flush')).toList();

  NowPlayingRecord? get record =>
      container.read(partySettingProvider(kNowPlayingRecord));

  void setEnabled({required bool enabled}) => container
      .read(partySettingProvider(kNowPlayingEnabled).notifier)
      .set(enabled);

  Future<void> _set(CustomStatusPayload payload) async {
    log.add('set:${payload.text.value}');
    payloads.add(payload);
    final CustomStatusResponse? before = account.state.customStatus;
    // The real service writes the settings row before asking the server.
    account.setStatus(
      _status(
        payload.text.value,
        emojiName: payload.emojiName.value,
        expiresAt: payload.expiresAt.value == null
            ? null
            : DateTime.parse(payload.expiresAt.value!),
      ),
    );
    await gate?.future;
    if (fail) {
      account.setStatus(before);
      final DioException? answer = failure;
      if (answer != null) {
        throw answer;
      }
      throw StateError('refused');
    }
  }

  Future<void> _clear() async {
    log.add('clear');
    await gate?.future;
    if (fail) {
      throw StateError('refused');
    }
    account.setStatus(null);
  }

  void dispose() => container.dispose();
}

void _elapse(FakeAsync async, int seconds) =>
    async.elapse(Duration(seconds: seconds));

void main() {
  test('sets at 30 s, not at 29 s, and resolves the identity once', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 29);
      expect(h.sends, isEmpty);
      _elapse(async, 1);
      expect(h.sends, <String>['set:$_eldenText']);
      final DateTime sentExpiry = DateTime.parse(
        h.payloads.single.expiresAt.value!,
      );
      expect(
        sentExpiry.difference(clock.now()).inMinutes,
        kNowPlayingStatusLifetime.inMinutes,
      );
      expect(h.payloads.single.emojiName.value, isNull);
      _elapse(async, 300);
      expect(h.sends, hasLength(1));
      expect(h.fakeProbe.identityCalls, 1);
      expect(h.container.read(partySettingProvider(kNowPlayingSeen)), <String>[
        'eldenring.exe=ELDEN RING',
      ]);
      h.dispose();
    });
  });

  test('no set when the game was in front only at first sight', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      h.fakeProbe.frontPid = null;
      _elapse(async, 120);
      expect(h.sends, isEmpty);
      h.dispose();
    });
  });

  test('clears 60 s after the game exits; none if it is back in time', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 35);
      expect(h.sends, <String>['set:$_eldenText']);
      h.fakeProbe.exit(_eldenPid);
      // Seen gone at the tick at 40 s.
      _elapse(async, 64);
      expect(h.sends, hasLength(1));
      _elapse(async, 1);
      expect(h.sends, <String>['set:$_eldenText', 'clear']);
      expect(h.record, isNull);
      h.dispose();
    });
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 35);
      h.fakeProbe.exit(_eldenPid);
      _elapse(async, 59);
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      _elapse(async, 300);
      expect(h.sends, <String>['set:$_eldenText']);
      h.dispose();
    });
  });

  test('a status set by hand is untouched in keepMine', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(status: _status('brb, dinner'));
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 300);
      h.fakeProbe.exit(_eldenPid);
      _elapse(async, 300);
      expect(h.sends, isEmpty);
      h.dispose();
    });
  });

  test('showThenRestore restores text, emoji and expiry exactly', () {
    fakeAsync((FakeAsync async) {
      final DateTime mineExpiry = clock.now().add(const Duration(hours: 8));
      final _Harness h = _Harness(
        mode: NowPlayingExistingStatusMode.showThenRestore,
        status: _status('raid at 9', emojiName: '⚔️', expiresAt: mineExpiry),
      );
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 30);
      expect(h.sends, <String>['set:$_eldenText']);
      expect(h.record!.savedPrevious!.text, 'raid at 9');
      h.fakeProbe.exit(_eldenPid);
      _elapse(async, 70);
      expect(h.sends, <String>['set:$_eldenText', 'set:raid at 9']);
      final CustomStatusPayload restored = h.payloads.last;
      expect(restored.emojiName.value, '⚔️');
      expect(restored.emojiId.value, isNull);
      expect(DateTime.parse(restored.expiresAt.value!), mineExpiry.toUtc());
      expect(h.record, isNull);
      h.dispose();
    });
  });

  test('a change from another device releases ownership: no clear later', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 45);
      expect(h.sends, <String>['set:$_eldenText']);
      h.account.setStatus(_status('on my phone'));
      // Riverpod delivers the change on a zero-length timer: at once, not
      // at the next tick.
      async.elapse(Duration.zero);
      expect(h.record, isNull);
      _elapse(async, 300);
      h.fakeProbe.exit(_eldenPid);
      _elapse(async, 300);
      expect(h.sends, <String>['set:$_eldenText']);
      h.dispose();
    });
  });

  test('an echo of the old status during an in-flight set does not '
      'release', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()..gate = Completer<void>();
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 30);
      expect(h.sends, <String>['set:$_eldenText']);
      // The gateway echoes the status from before the set.
      h.account.setStatus(_status('old status'));
      _elapse(async, 2);
      h.gate!.complete();
      h.gate = null;
      async.flushMicrotasks();
      _elapse(async, 3);
      // Then the new value arrives.
      h.account.setStatus(_status(_eldenText));
      _elapse(async, 20);
      expect(h.record?.ownedText, _eldenText);
      h.fakeProbe.exit(_eldenPid);
      _elapse(async, 80);
      expect(h.sends, <String>['set:$_eldenText', 'clear']);
      h.dispose();
    });
  });

  test('an echo of the old status while a switch to another game is in '
      'flight does not release the owned status', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 45);
      expect(h.sends, <String>['set:$_eldenText']);
      // Hades goes full screen in front while ELDEN RING keeps running.
      h.gate = Completer<void>();
      h.fakeProbe.start(_hadesPid, _hadesPath, product: 'Hades');
      // First seen at the tick at 50 s, shown at the tick at 80 s.
      _elapse(async, 35);
      expect(h.sends, <String>['set:$_eldenText', 'set:$_hadesText']);
      expect(h.record?.ownedText, _hadesText);
      // The gateway echoes a status from before the switch.
      h.account.setStatus(_status('old status'));
      _elapse(async, 2);
      expect(h.record?.ownedText, _hadesText, reason: 'no release');
      h.gate!.complete();
      h.gate = null;
      async.flushMicrotasks();
      h.account.setStatus(_status(_hadesText));
      _elapse(async, 20);
      expect(h.record?.ownedText, _hadesText);
      h.fakeProbe
        ..exit(_hadesPid)
        ..exit(_eldenPid);
      _elapse(async, 80);
      expect(h.sends, <String>['set:$_eldenText', 'set:$_hadesText', 'clear']);
      h.dispose();
    });
  });

  test('hiding the shown game takes it down at once, with no refresh', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 35);
      expect(h.sends, <String>['set:$_eldenText']);
      h.container.read(partySettingProvider(kNowPlayingIgnored).notifier).set(
        <String>[...kNowPlayingDefaultIgnored, 'eldenring.exe'],
      );
      async.elapse(Duration.zero);
      expect(h.sends, <String>['set:$_eldenText', 'clear']);
      expect(h.record, isNull);
      async.elapse(kNowPlayingStatusLifetime);
      expect(h.sends, hasLength(2));
      h.dispose();
    });
  });

  test('disposing while the record is flushed sends nothing', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.store.flushGate = Completer<void>();
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 30);
      expect(h.log, <String>['flush:$_eldenText']);
      h.dispose();
      h.store.flushGate!.complete();
      async.flushMicrotasks();
      _elapse(async, 60);
      expect(h.sends, isEmpty);
    });
  });

  test('turning off mid-game restores at once and stops polling', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(
        mode: NowPlayingExistingStatusMode.showThenRestore,
        status: _status('afk'),
      );
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 35);
      h.setEnabled(enabled: false);
      async.flushMicrotasks();
      expect(h.sends, <String>['set:$_eldenText', 'set:afk']);
      final int polls = h.fakeProbe.foregroundCalls;
      _elapse(async, 300);
      expect(h.fakeProbe.foregroundCalls, polls);
      expect(h.sends, hasLength(2));
      expect(h.record, isNull);
      h.dispose();
    });
  });

  test('an ignored exe never sets, and is still listed as seen', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.fakeProbe.start(7, r'C:\Program Files\Google\chrome.exe');
      async.flushMicrotasks();
      _elapse(async, 300);
      expect(h.sends, isEmpty);
      expect(h.container.read(partySettingProvider(kNowPlayingSeen)), <String>[
        'chrome.exe',
      ]);
      h.dispose();
    });
  });

  test('a rename is used', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(
        renames: <String>['game-win64-shipping.exe=Satisfactory'],
      );
      h.fakeProbe.start(8, r'D:\S\Game-Win64-Shipping.exe');
      async.flushMicrotasks();
      _elapse(async, 30);
      expect(h.sends, <String>['set:Playing Satisfactory']);
      h.dispose();
    });
  });

  test('the record is flushed before the set and removed after the clear', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 30);
      expect(h.log, <String>['flush:$_eldenText', 'set:$_eldenText']);
      expect(h.record!.userId, 'u1');
      expect(h.record!.ownedText, _eldenText);
      h.fakeProbe.exit(_eldenPid);
      _elapse(async, 80);
      expect(h.sends.last, 'clear');
      expect(h.record, isNull);
      h.dispose();
    });
  });

  group('startup adoption', () {
    NowPlayingRecord record({String userId = 'u1'}) => NowPlayingRecord(
      userId: userId,
      ownedText: _eldenText,
      expiresAt: clock.now().add(const Duration(hours: 2)),
    );

    test('clears after 60 s when the text matches', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(
          record: record(),
          status: _status(_eldenText),
        );
        async.flushMicrotasks();
        _elapse(async, 59);
        expect(h.sends, isEmpty);
        _elapse(async, 1);
        expect(h.sends, <String>['clear']);
        expect(h.record, isNull);
        h.dispose();
      });
    });

    test('with the feature off, clears at once', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(
          enabled: false,
          record: record(),
          status: _status(_eldenText),
        );
        async.flushMicrotasks();
        expect(h.sends, <String>['clear']);
        final int polls = h.fakeProbe.foregroundCalls;
        _elapse(async, 300);
        expect(h.fakeProbe.foregroundCalls, polls);
        h.dispose();
      });
    });

    test('a different status is left alone and the record dropped', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(
          record: record(),
          status: _status('typed by me'),
        );
        async.flushMicrotasks();
        _elapse(async, 300);
        expect(h.sends, isEmpty);
        expect(h.record, isNull);
        h.dispose();
      });
    });

    test("another account's record is left alone", () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(
          record: record(userId: 'someone-else'),
          status: _status(_eldenText),
        );
        async.flushMicrotasks();
        _elapse(async, 300);
        expect(h.sends, isEmpty);
        expect(h.record!.userId, 'someone-else');
        h.dispose();
      });
    });
  });

  test('no send while the gateway is not ready or the status is unknown', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.container.read(_gateway.notifier).set(ready: false);
      h.account.update((
        userId: 'u1',
        statusKnown: false,
        invisible: false,
        customStatus: null,
      ));
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 120);
      expect(h.sends, isEmpty);
      h.container.read(_gateway.notifier).set(ready: true);
      _elapse(async, 60);
      expect(h.sends, isEmpty);
      h.account.update((
        userId: 'u1',
        statusKnown: true,
        invisible: false,
        customStatus: null,
      ));
      _elapse(async, 10);
      expect(h.sends, <String>['set:$_eldenText']);
      h.dispose();
    });
  });

  /// What the app does once READY or RESUMED has been applied.
  void recover(_Harness h) {
    h.container.read(gatewayReadyProvider.notifier).setReady();
    h.container.read(gatewaySessionRecoveryProvider.notifier).bump();
  }

  test('after a dropped socket nothing is sent until the session is applied '
      'again, so a status typed elsewhere survives', () {
    fakeAsync((FakeAsync async) {
      final _FakeConnection connection = _FakeConnection();
      final _Harness h = _Harness(connection: connection);
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 45);
      expect(h.sends, <String>['set:$_eldenText']);
      h.fakeProbe.exit(_eldenPid);
      connection.move(GatewayState.reconnecting);
      _elapse(async, 300);
      // READY has arrived, but its settings are not written yet.
      connection.move(GatewayState.connected);
      _elapse(async, 20);
      expect(h.sends, hasLength(1));
      h.account.setStatus(_status('At work'));
      recover(h);
      _elapse(async, 300);
      expect(h.sends, hasLength(1));
      expect(h.record, isNull);
      h.dispose();
    });
  });

  test('after a dropped socket the clear is sent once the session is back', () {
    fakeAsync((FakeAsync async) {
      final _FakeConnection connection = _FakeConnection();
      final _Harness h = _Harness(connection: connection);
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 45);
      h.fakeProbe.exit(_eldenPid);
      connection.move(GatewayState.reconnecting);
      _elapse(async, 300);
      connection.move(GatewayState.connected);
      recover(h);
      async.elapse(Duration.zero);
      expect(h.sends, hasLength(1), reason: 'the settings row comes first');
      _elapse(async, 10);
      expect(h.sends, <String>['set:$_eldenText', 'clear']);
      h.dispose();
    });
  });

  test('on wake, a socket that is likely dead blocks the overdue tick', () {
    fakeAsync((FakeAsync async) {
      final _FakeConnection connection = _FakeConnection();
      final _Harness h = _Harness(connection: connection);
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 45);
      connection.stale = true;
      h.fakeProbe.exit(_eldenPid);
      _elapse(async, 300);
      expect(h.sends, <String>['set:$_eldenText']);
      connection.stale = false;
      _elapse(async, 10);
      expect(h.sends, <String>['set:$_eldenText', 'clear']);
      h.dispose();
    });
  });

  test('a failed set is retried after 30 s, not on every tick, and stops '
      'after 3', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()..fail = true;
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 30);
      expect(h.sends, hasLength(1));
      _elapse(async, 20);
      expect(h.sends, hasLength(1));
      _elapse(async, 10);
      expect(h.sends, hasLength(2));
      _elapse(async, 600);
      expect(h.sends, hasLength(kNowPlayingMaxFailuresPerText));
      expect(h.record, isNull, reason: 'a failed set never takes ownership');
      h.dispose();
    });
  });

  for (final (int code, bool givenUp) in <(int, bool)>[
    (400, true),
    (401, false),
    (408, false),
    (429, false),
    (503, false),
  ]) {
    test('after the expiry a restore that fails with $code is '
        '${givenUp ? 'given up, record and all' : 'kept'}', () {
      fakeAsync((FakeAsync async) {
        final RequestOptions request = RequestOptions();
        final _Harness h =
            _Harness(
                enabled: false,
                record: NowPlayingRecord(
                  userId: 'u1',
                  ownedText: _eldenText,
                  expiresAt: clock.now().subtract(const Duration(hours: 1)),
                  savedPrevious: _status('raid at 9'),
                ),
              )
              ..fail = true
              ..failure = DioException(
                requestOptions: request,
                response: Response<Object?>(
                  requestOptions: request,
                  statusCode: code,
                ),
              );
        async.flushMicrotasks();
        _elapse(async, 600);
        if (givenUp) {
          expect(h.sends, hasLength(kNowPlayingMaxRestoreRefusals));
          expect(h.record, isNull);
        } else {
          expect(h.sends.length, greaterThan(kNowPlayingMaxRestoreRefusals));
          expect(h.record?.savedPrevious?.text, 'raid at 9');
        }
        h.dispose();
      });
    });
  }

  test('refreshes before the sent expiry', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 30);
      expect(h.sends, hasLength(1));
      final Duration untilRefresh =
          kNowPlayingStatusLifetime - kNowPlayingRefreshBefore;
      async.elapse(untilRefresh - const Duration(seconds: 10));
      expect(h.sends, hasLength(1));
      _elapse(async, 20);
      expect(h.sends, <String>['set:$_eldenText', 'set:$_eldenText']);
      expect(
        DateTime.parse(
          h.payloads.last.expiresAt.value!,
        ).isAfter(DateTime.parse(h.payloads.first.expiresAt.value!)),
        isTrue,
      );
      h.dispose();
    });
  });

  test('without a probe nothing is read or sent', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(withProbe: false);
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 300);
      expect(h.fakeProbe.foregroundCalls, 0);
      expect(h.fakeProbe.identityCalls, 0);
      expect(h.fakeProbe.runningCalls, 0);
      expect(h.log, isEmpty);
      h.dispose();
    });
  });

  for (final bool shellGone in <bool>[false, true]) {
    test('signed out, no game is read or listed'
        '${shellGone ? ', with the shell gone' : ''}', () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness();
        async.flushMicrotasks();
        _elapse(async, 30);
        if (shellGone) {
          h.shell.close();
        }
        h.account.update((
          userId: null,
          statusKnown: false,
          invisible: false,
          customStatus: null,
        ));
        h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
        final int polls = h.fakeProbe.foregroundCalls;
        _elapse(async, 60);
        expect(h.fakeProbe.foregroundCalls, polls);
        expect(
          h.container.read(partySettingProvider(kNowPlayingSeen)),
          isEmpty,
        );
        expect(async.pendingTimers, isEmpty);

        h.account.update((
          userId: 'u1',
          statusKnown: true,
          invisible: false,
          customStatus: null,
        ));
        if (shellGone) {
          h.listen();
        }
        _elapse(async, 60);
        expect(h.sends, <String>['set:$_eldenText']);
        h.dispose();
      });
    });
  }

  test('the account is nobody once signed out, although the user id '
      'stays set', () {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        currentUserIdProvider.overrideWithValue('u1'),
        userSettingsStatusProvider.overrideWithValue(null),
      ],
    );
    addTearDown(container.dispose);
    container.read(authStateProvider.notifier).setAuthenticated(value: true);
    expect(container.read(nowPlayingAccountProvider).userId, 'u1');
    container.read(authStateProvider.notifier).setAuthenticated(value: false);
    expect(container.read(nowPlayingAccountProvider).userId, isNull);
  });

  test('disposing sends nothing', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      h.fakeProbe.start(_eldenPid, _eldenPath, product: 'ELDEN RING');
      async.flushMicrotasks();
      _elapse(async, 30);
      h.dispose();
      h.fakeProbe.exit(_eldenPid);
      _elapse(async, 300);
      expect(h.sends, <String>['set:$_eldenText']);
    });
  });
}
