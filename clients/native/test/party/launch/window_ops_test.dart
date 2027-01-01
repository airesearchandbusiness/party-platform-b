import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/launch/launch_presentation.dart';
import 'package:fluxer_app/party/launch/window_ops.dart';

/// Records every window operation, in order.
final class _FakeWindowOps implements PartyWindowOps {
  _FakeWindowOps({
    this.canShowWithoutFocus = true,
    this.restoresMaximizedNatively = false,
  });

  final bool canShowWithoutFocus;
  final bool restoresMaximizedNatively;
  final List<String> calls = <String>[];
  final List<bool> restoreMaximizedRequests = <bool>[];
  final List<VoidCallback> restoreActions = <VoidCallback>[];
  int firstShowMaximizes = 0;

  @override
  Future<void> show() async => calls.add('show');

  @override
  Future<void> focus() async => calls.add('focus');

  @override
  Future<void> maximize() async => calls.add('maximize');

  @override
  Future<MinimizedShow> showMinimizedNoActivate({
    required bool restoreMaximized,
  }) async {
    calls.add('showMinimizedNoActivate');
    restoreMaximizedRequests.add(restoreMaximized);
    if (!canShowWithoutFocus) {
      return MinimizedShow.notShown;
    }
    return restoreMaximized && restoresMaximizedNatively
        ? MinimizedShow.shownRestoresMaximized
        : MinimizedShow.shown;
  }

  @override
  Future<void> refresh() async => calls.add('refresh');

  @override
  void runOnFirstRestore(VoidCallback action) {
    calls.add('runOnFirstRestore');
    restoreActions.add(action);
  }

  @override
  void maximizeOnFirstShow() => firstShowMaximizes++;
}

const MethodChannel _channel = MethodChannel('window_manager');

TestDefaultBinaryMessenger get _messenger =>
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

/// Fakes the window_manager plugin and records the methods called on it.
List<MethodCall> _fakeWindowManager() {
  final List<MethodCall> calls = <MethodCall>[];
  _messenger.setMockMethodCallHandler(_channel, (MethodCall call) async {
    calls.add(call);
    return switch (call.method) {
      'isMinimized' || 'isVisible' || 'isFocused' || 'isMaximized' => false,
      _ => null,
    };
  });
  addTearDown(() => _messenger.setMockMethodCallHandler(_channel, null));
  return calls;
}

Future<void> _sendWindowEvent(String eventName) async {
  await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .handlePlatformMessage(
        _channel.name,
        const StandardMethodCodec().encodeMethodCall(
          MethodCall('onEvent', <String, Object?>{'eventName': eventName}),
        ),
        (ByteData? _) {},
      );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('presentDesktopLaunch', () {
    for (final bool maximized in <bool>[false, true]) {
      test('at login (maximized: $maximized) shows minimised without focus '
          'once and never calls show, focus or maximize', () async {
        final _FakeWindowOps ops = _FakeWindowOps();

        await presentDesktopLaunch(
          presentation: desktopLaunchPresentation(
            launchedAtLogin: true,
            startMinimized: false,
            maximized: maximized,
          ),
          savedMaximized: maximized,
          ops: ops,
        );

        expect(ops.calls, isNot(contains('focus')));
        expect(ops.calls, isNot(contains('maximize')));
        expect(ops.calls, isNot(contains('show')));
        expect(
          ops.calls.where((String c) => c == 'showMinimizedNoActivate'),
          hasLength(1),
        );
        expect(ops.calls.last, 'refresh');
      });
    }

    test('at login with a saved maximised window, maximises on the first '
        'restore and not before', () async {
      final _FakeWindowOps ops = _FakeWindowOps();

      await presentDesktopLaunch(
        presentation: LaunchPresentation.showMinimizedNoActivate,
        savedMaximized: true,
        ops: ops,
      );
      expect(ops.restoreActions, hasLength(1));
      expect(ops.calls, isNot(contains('maximize')));

      ops.restoreActions.single();
      await Future<void>.delayed(Duration.zero);

      expect(ops.calls.last, 'maximize');
      expect(ops.calls, isNot(contains('focus')));
    });

    test(
      'at login with a saved maximised window, asks the platform to '
      'restore maximised and, when it can, registers no second step',
      () async {
        final _FakeWindowOps ops = _FakeWindowOps(
          restoresMaximizedNatively: true,
        );

        await presentDesktopLaunch(
          presentation: LaunchPresentation.showMinimizedNoActivate,
          savedMaximized: true,
          ops: ops,
        );

        expect(ops.restoreMaximizedRequests, <bool>[true]);
        expect(ops.restoreActions, isEmpty);
        expect(ops.calls, <String>['showMinimizedNoActivate', 'refresh']);
      },
    );

    test('at login without a saved maximised window, registers nothing for '
        'the restore', () async {
      final _FakeWindowOps ops = _FakeWindowOps();

      await presentDesktopLaunch(
        presentation: LaunchPresentation.showMinimizedNoActivate,
        savedMaximized: false,
        ops: ops,
      );

      expect(ops.restoreActions, isEmpty);
    });

    test('when the window cannot be shown without focus, it stays hidden '
        'with no activating call', () async {
      final _FakeWindowOps ops = _FakeWindowOps(canShowWithoutFocus: false);

      await presentDesktopLaunch(
        presentation: LaunchPresentation.showMinimizedNoActivate,
        savedMaximized: true,
        ops: ops,
      );

      expect(ops.calls, <String>['showMinimizedNoActivate', 'refresh']);
      expect(ops.restoreActions, isEmpty);
    });

    test('start minimised at login only refreshes the window state', () async {
      final _FakeWindowOps ops = _FakeWindowOps();

      await presentDesktopLaunch(
        presentation: LaunchPresentation.hidden,
        savedMaximized: true,
        ops: ops,
      );

      expect(ops.calls, <String>['refresh']);
    });

    for (final bool maximized in <bool>[false, true]) {
      for (final LaunchPresentation presentation in <LaunchPresentation>[
        LaunchPresentation.hidden,
        LaunchPresentation.showMinimizedNoActivate,
      ]) {
        test('a window left hidden by $presentation (maximized: $maximized) '
            'keeps the saved state for its first reveal', () async {
          final _FakeWindowOps ops = _FakeWindowOps(canShowWithoutFocus: false);

          await presentDesktopLaunch(
            presentation: presentation,
            savedMaximized: maximized,
            ops: ops,
          );

          expect(ops.firstShowMaximizes, maximized ? 1 : 0);
          expect(ops.calls, isNot(contains('maximize')));
        });
      }
    }

    test('a window shown minimised leaves the maximise to its restore, not '
        'to the first reveal', () async {
      final _FakeWindowOps ops = _FakeWindowOps();

      await presentDesktopLaunch(
        presentation: LaunchPresentation.showMinimizedNoActivate,
        savedMaximized: true,
        ops: ops,
      );

      expect(ops.firstShowMaximizes, 0);
    });

    test('a normal launch shows, then focuses', () async {
      final _FakeWindowOps ops = _FakeWindowOps();

      await presentDesktopLaunch(
        presentation: LaunchPresentation.showAndFocus,
        savedMaximized: false,
        ops: ops,
      );

      expect(ops.calls, <String>['show', 'focus', 'refresh']);
    });

    test('a normal launch with a saved maximised window maximises, shows, '
        'then focuses', () async {
      final _FakeWindowOps ops = _FakeWindowOps();

      await presentDesktopLaunch(
        presentation: LaunchPresentation.showMaximizedAndFocus,
        savedMaximized: true,
        ops: ops,
      );

      expect(ops.calls, <String>['maximize', 'show', 'focus', 'refresh']);
    });
  });

  group('DesktopPartyWindowOps', () {
    test('runs the restore action once, on the first restore only', () async {
      _fakeWindowManager();
      int runs = 0;
      const DesktopPartyWindowOps().runOnFirstRestore(() => runs++);

      await _sendWindowEvent('focus');
      expect(runs, 0);

      await _sendWindowEvent('restore');
      await _sendWindowEvent('restore');
      expect(runs, 1);
    });

    test('on Linux, iconifies before mapping and never restores, presents '
        'or focuses', () async {
      final List<MethodCall> calls = _fakeWindowManager();

      final MinimizedShow shown = await const DesktopPartyWindowOps()
          .showMinimizedNoActivate(restoreMaximized: true);

      expect(shown, MinimizedShow.shown);
      expect(calls.map((MethodCall c) => c.method), <String>[
        'minimize',
        'show',
      ]);
    }, testOn: 'linux');
  });
}
