import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice_policy.dart';
import 'package:fluxer_app/party/global_keys/elevation/windows_elevation.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../../helpers/pump_fluxer_app.dart';
import '../../../helpers/test_l10n.dart';

final String _kProduct = InstanceRuntimeConfig.defaults.productName;

const ForegroundElevation _game = ForegroundElevation(
  blocked: true,
  pid: 42,
  programName: 'game.exe',
);

class _FakeAttention extends WindowAttentionNotifier {
  _FakeAttention(this._initial);

  final WindowAttention _initial;

  @override
  WindowAttention build() => _initial;

  // Stands in for the platform event; a setter would not read like one.
  // ignore: use_setters_to_change_properties
  void set(WindowAttention value) => state = value;
}

class _Flag extends Notifier<bool> {
  _Flag(this._initial);

  final bool _initial;

  @override
  bool build() => _initial;

  // Stands in for the app state it replaces.
  // ignore: use_setters_to_change_properties
  void set({required bool value}) => state = value;
}

class _FakeProbe implements ElevationProbe {
  ForegroundElevation? next = _game;
  bool? running = true;
  int reads = 0;
  final List<int> runningAsked = <int>[];

  @override
  ForegroundElevation? readForeground() {
    reads++;
    return next;
  }

  @override
  bool? isRunning(int pid) {
    runningAsked.add(pid);
    return running;
  }
}

class _Harness {
  _Harness({
    WindowAttention attention = WindowAttention.focused,
    bool listening = true,
    bool inVoice = true,
  }) {
    _listening = NotifierProvider<_Flag, bool>(() => _Flag(listening));
    _inVoice = NotifierProvider<_Flag, bool>(() => _Flag(inVoice));
    container = ProviderContainer(
      overrides: [
        elevationProbeProvider.overrideWithValue(probe),
        windowAttentionProvider.overrideWith(() => _FakeAttention(attention)),
        elevatedNoticeKeysListeningProvider.overrideWith(
          (Ref ref) => ref.watch(_listening),
        ),
        elevatedNoticeInVoiceProvider.overrideWith(
          (Ref ref) => ref.watch(_inVoice),
        ),
        elevatedNoticePresenterProvider.overrideWithValue((String? name) {
          shown.add(name);
          return Future<void>.value();
        }),
      ],
    );
    container.listen<void>(elevatedNoticeWatcherProvider, (_, _) {});
  }

  final _FakeProbe probe = _FakeProbe();
  final List<String?> shown = <String?>[];
  late final NotifierProvider<_Flag, bool> _listening;
  late final NotifierProvider<_Flag, bool> _inVoice;
  late final ProviderContainer container;

  ElevatedKeysBlock? get block => container.read(elevatedKeysBlockProvider);

  void attention(WindowAttention value) =>
      (container.read(windowAttentionProvider.notifier) as _FakeAttention).set(
        value,
      );

  void listening({required bool value}) =>
      container.read(_listening.notifier).set(value: value);

  void inVoice({required bool value}) =>
      container.read(_inVoice.notifier).set(value: value);
}

const ElevatedKeysBlock _gameBlock = ElevatedKeysBlock(
  pid: 42,
  programName: 'game.exe',
);

void main() {
  test('never reads while Party is focused', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      async.elapse(const Duration(minutes: 1));
      expect(h.probe.reads, 0);
      expect(async.pendingTimers, isEmpty);
      expect(h.shown, isEmpty);
      h.container.dispose();
    });
  });

  test('never reads out of voice or with the listener stopped', () {
    fakeAsync((FakeAsync async) {
      final _Harness out = _Harness(
        attention: WindowAttention.visibleUnfocused,
        inVoice: false,
      );
      final _Harness off = _Harness(
        attention: WindowAttention.hidden,
        listening: false,
      );
      async.elapse(const Duration(minutes: 1));
      expect(out.probe.reads, 0);
      expect(off.probe.reads, 0);
      expect(async.pendingTimers, isEmpty);
      out.container.dispose();
      off.container.dispose();
    });
  });

  test('reads at once when focus leaves, then every 5 seconds', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()
        ..attention(WindowAttention.visibleUnfocused);
      async.flushTimers(flushPeriodicTimers: false);
      expect(h.probe.reads, 1);
      async.elapse(kElevationCheckInterval * 3);
      expect(h.probe.reads, 4);

      // Hidden is still unfocused: the same cadence, no extra timer.
      h.attention(WindowAttention.hidden);
      async.elapse(kElevationCheckInterval);
      expect(h.probe.reads, 5);
      expect(async.pendingTimers, hasLength(1));

      h.attention(WindowAttention.focused);
      async.elapse(const Duration(minutes: 1));
      expect(h.probe.reads, 5);
      expect(async.pendingTimers, isEmpty);
      h.container.dispose();
    });
  });

  test('tells the player once per program, and keeps the line', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(attention: WindowAttention.visibleUnfocused);
      async.elapse(Duration.zero);
      expect(h.shown, <String?>['game.exe']);
      expect(h.block, _gameBlock);

      async.elapse(kElevationCheckInterval * 4);
      expect(h.shown, hasLength(1));

      // Back to Party and into the game again: no second toast.
      h
        ..attention(WindowAttention.focused)
        ..attention(WindowAttention.visibleUnfocused);
      async.elapse(kElevationCheckInterval);
      expect(h.shown, hasLength(1));

      // The same game restarted (new process): still no second toast.
      h.probe.next = const ForegroundElevation(
        blocked: true,
        pid: 43,
        programName: 'GAME.exe',
      );
      async.elapse(kElevationCheckInterval);
      expect(h.shown, hasLength(1));
      expect(
        h.block,
        const ElevatedKeysBlock(pid: 43, programName: 'GAME.exe'),
      );

      // Another program gets its own toast.
      h.probe.next = const ForegroundElevation(
        blocked: true,
        pid: 50,
        programName: 'launcher.exe',
      );
      async.elapse(kElevationCheckInterval);
      expect(h.shown, <String?>['game.exe', 'launcher.exe']);
      h.container.dispose();
    });
  });

  test(
    'a foreground that does not block clears the line; unknown keeps it',
    () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness(
          attention: WindowAttention.visibleUnfocused,
        );
        async.elapse(Duration.zero);
        expect(h.block, _gameBlock);

        h.probe.next = null;
        async.elapse(kElevationCheckInterval);
        expect(h.block, _gameBlock);

        h.probe.next = const ForegroundElevation(blocked: false, pid: 9);
        async.elapse(kElevationCheckInterval);
        expect(h.block, isNull);

        // Back to the game: the line again, no second toast.
        h.probe.next = _game;
        async.elapse(kElevationCheckInterval);
        expect(h.block, _gameBlock);
        expect(h.shown, hasLength(1));
        h.container.dispose();
      });
    },
  );

  test('leaving voice or turning the keys off clears and stops', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(attention: WindowAttention.visibleUnfocused);
      async.elapse(Duration.zero);
      expect(h.block, _gameBlock);

      h.inVoice(value: false);
      async.elapse(Duration.zero);
      expect(h.block, isNull);
      expect(async.pendingTimers, isEmpty);
      final int reads = h.probe.reads;
      async.elapse(const Duration(minutes: 1));
      expect(h.probe.reads, reads);

      h.inVoice(value: true);
      async.elapse(Duration.zero);
      expect(h.block, _gameBlock);
      expect(h.shown, hasLength(1));

      h.listening(value: false);
      async.elapse(Duration.zero);
      expect(h.block, isNull);
      expect(async.pendingTimers, isEmpty);
      h.container.dispose();
    });
  });

  test('on focus the line stays while the program runs and goes after', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(attention: WindowAttention.visibleUnfocused);
      async.elapse(Duration.zero);

      h.attention(WindowAttention.focused);
      expect(h.probe.runningAsked, <int>[42]);
      expect(h.block, _gameBlock);

      h
        ..attention(WindowAttention.visibleUnfocused)
        ..probe.running = false
        ..attention(WindowAttention.focused);
      expect(h.block, isNull);
      h.container.dispose();
    });
  });

  group('presentElevatedNotice', () {
    Future<List<String>> run({
      required bool streamer,
      required bool desktopWorks,
    }) async {
      final List<String> calls = <String>[];
      await presentElevatedNotice(
        title: 'T',
        body: 'B',
        streamerDisablesNotifications: streamer,
        showDesktop: (String title, String body) async {
          calls.add('desktop $title/$body');
          return desktopWorks;
        },
        showInApp: (String message) => calls.add('in-app $message'),
      );
      return calls;
    }

    test('uses a Windows notification', () async {
      expect(await run(streamer: false, desktopWorks: true), <String>[
        'desktop T/B',
      ]);
    });

    test('falls back to the in-app toast when it cannot show', () async {
      expect(await run(streamer: false, desktopWorks: false), <String>[
        'desktop T/B',
        'in-app B',
      ]);
    });

    test('keeps to the in-app toast when streamer mode hides them', () async {
      expect(await run(streamer: true, desktopWorks: true), <String>[
        'in-app B',
      ]);
    });
  });

  test('the notice names the program and the fix', () {
    expect(
      elevatedKeysNoticeText(
        testL10n,
        productName: _kProduct,
        programName: 'game.exe',
      ),
      '${testL10n.partyElevatedKeysBlocked(_kProduct, 'game.exe')} '
      '${testL10n.partyElevatedKeysFix(_kProduct)}',
    );
    expect(
      elevatedKeysNoticeText(
        testL10n,
        productName: _kProduct,
        programName: null,
      ),
      startsWith(testL10n.partyElevatedKeysBlockedUnknown(_kProduct)),
    );
  });

  testWidgets('the settings line shows while blocked, icon plus text', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(child: const Scaffold(body: ElevatedKeysLine())),
    );
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(Scaffold)),
    );
    final String text = elevatedKeysNoticeText(
      testL10n,
      productName: _kProduct,
      programName: 'game.exe',
    );
    expect(find.text(text), findsNothing);

    container.read(elevatedKeysBlockProvider.notifier).set(_gameBlock);
    await tester.pump();
    expect(find.text(text), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (Widget w) => w is Icon && w.icon == PhosphorIconsFill.warning,
      ),
      findsOneWidget,
    );

    container.read(elevatedKeysBlockProvider.notifier).set(null);
    await tester.pump();
    expect(find.text(text), findsNothing);
  });
}
