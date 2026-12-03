import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/launch/launch_presentation.dart';
import 'package:fluxer_app/party/launch/window_ops.dart';

/// Records every window operation, in order.
final class _FakeWindowOps implements PartyWindowOps {
  _FakeWindowOps({this.canShowWithoutFocus = true});

  final bool canShowWithoutFocus;
  final List<String> calls = <String>[];
  final List<VoidCallback> restoreActions = <VoidCallback>[];

  @override
  Future<void> show() async => calls.add('show');

  @override
  Future<void> focus() async => calls.add('focus');

  @override
  Future<void> maximize() async => calls.add('maximize');

  @override
  Future<bool> showMinimizedNoActivate() async {
    calls.add('showMinimizedNoActivate');
    return canShowWithoutFocus;
  }

  @override
  Future<void> refresh() async => calls.add('refresh');

  @override
  void runOnFirstRestore(VoidCallback action) {
    calls.add('runOnFirstRestore');
    restoreActions.add(action);
  }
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

      final bool shown = await const DesktopPartyWindowOps()
          .showMinimizedNoActivate();

      expect(shown, isTrue);
      expect(calls.map((MethodCall c) => c.method), <String>[
        'minimize',
        'show',
      ]);
    }, testOn: 'linux');
  });
}
