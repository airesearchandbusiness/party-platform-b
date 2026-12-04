import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/window/desktop_window_placement.dart';
import 'package:fluxer_app/features/accessibility/domain/text_scale.dart';
import 'package:fluxer_app/party/narrow_shell/party_window_size.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

const MethodChannel _channel = MethodChannel('window_manager');

TestDefaultBinaryMessenger get _messenger =>
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

/// Fakes the window_manager plugin with a [size] window and records every
/// call by method name.
List<MethodCall> _fakeWindow({
  Size size = const Size(1280, 800),
  bool maximized = false,
  bool fail = false,
}) {
  final List<MethodCall> calls = <MethodCall>[];
  _messenger.setMockMethodCallHandler(_channel, (MethodCall call) async {
    calls.add(call);
    if (fail) {
      throw PlatformException(code: 'broken');
    }
    return switch (call.method) {
      'isMaximized' => maximized,
      'isFullScreen' || 'isMinimized' => false,
      'getBounds' => <String, Object?>{
        'x': 0.0,
        'y': 0.0,
        'width': size.width,
        'height': size.height,
      },
      _ => null,
    };
  });
  addTearDown(() => _messenger.setMockMethodCallHandler(_channel, null));
  return calls;
}

List<MethodCall> _named(List<MethodCall> calls, String method) =>
    calls.where((MethodCall c) => c.method == method).toList();

Size _sizeOf(MethodCall call) {
  final Map<Object?, Object?> args = call.arguments as Map<Object?, Object?>;
  return Size(
    (args['width']! as num).toDouble(),
    (args['height']! as num).toDouble(),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() {
    debugResetPartyWindowMinimum();
    debugDefaultTargetPlatformOverride = null;
  });

  group('minimum size', () {
    test('is 400x420 at 100% and scales with the zoom', () {
      expect(kPartyMinimumWindowSize, const Size(400, 420));
      expect(partyMinimumWindowSize(1), const Size(400, 420));
      expect(partyMinimumWindowSize(1.5), const Size(600, 630));
      expect(partyMinimumWindowSize(2), const Size(800, 840));
      expect(partyMinimumWindowSize(double.nan), const Size(400, 420));
    });

    test('is held to 90% of a small work area at a high zoom', () {
      // A 1366x768 laptop less its taskbar.
      const Rect laptop = Rect.fromLTWH(0, 0, 1366, 728);
      expect(partyMinimumWindowSize(2, workArea: laptop), const Size(800, 655));
      // 1080p at 150% scaling.
      expect(
        partyMinimumWindowSize(
          1.75,
          workArea: const Rect.fromLTWH(0, 0, 1280, 690),
        ),
        const Size(700, 621),
      );
      // A roomy screen changes nothing; a tiny one never goes below 100%.
      expect(
        partyMinimumWindowSize(
          2,
          workArea: const Rect.fromLTWH(0, 0, 2560, 1400),
        ),
        const Size(800, 840),
      );
      expect(
        partyMinimumWindowSize(
          2,
          workArea: const Rect.fromLTWH(0, 0, 300, 300),
        ),
        kPartyMinimumWindowSize,
      );
    });

    test('is the upstream window minimum', () {
      expect(kDesktopWindowMinimumSize, kPartyMinimumWindowSize);
    });

    test('fits a 1080p quadrant at 100% and 125% scaling', () {
      for (final Size quadrant in const <Size>[
        Size(960, 540),
        Size(768, 432),
      ]) {
        expect(
          kPartyMinimumWindowSize.width,
          lessThanOrEqualTo(quadrant.width),
        );
        expect(
          kPartyMinimumWindowSize.height,
          lessThanOrEqualTo(quadrant.height),
        );
      }
    });

    test('keeps the desktop UI at every zoom marker', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      for (final double percent in kAppZoomLevelMarkerPercents) {
        final double zoom = percent / 100;
        expect(
          partyMinimumWindowSize(zoom).width / zoom,
          greaterThanOrEqualTo(desktopPointerUiMinWidth()),
          reason: '$percent%',
        );
      }
    });

    test('fitToWorkArea keeps a 400 px column in a 1080p quadrant', () {
      expect(
        fitToWorkArea(
          const Size(400, 500),
          const Rect.fromLTWH(0, 0, 960, 540),
        ),
        const Size(400, 486),
      );
    });
  });

  group('desktopPointerUiMinWidth', () {
    for (final TargetPlatform platform in const <TargetPlatform>[
      TargetPlatform.windows,
      TargetPlatform.linux,
      TargetPlatform.macOS,
    ]) {
      test('is 400 on ${platform.name}', () {
        debugDefaultTargetPlatformOverride = platform;
        expect(desktopPointerUiMinWidth(), 400);
      });
    }
    for (final TargetPlatform platform in const <TargetPlatform>[
      TargetPlatform.android,
      TargetPlatform.iOS,
    ]) {
      test('stays 640 on ${platform.name}', () {
        debugDefaultTargetPlatformOverride = platform;
        expect(desktopPointerUiMinWidth(), 640);
      });
    }
  });

  group('applying', () {
    PartyWindowMinimum desktop({
      bool windows = false,
      List<(int, int)>? grows,
      bool growResult = true,
      Rect? workArea,
      List<Rect>? asked,
    }) {
      final PartyWindowMinimum minimum = PartyWindowMinimum(
        isDesktop: () => true,
        isWindows: () => windows,
        workAreaFor: (Rect bounds) async {
          asked?.add(bounds);
          return workArea;
        },
        growWithoutActivating:
            ({required int physicalWidth, required int physicalHeight}) {
              grows?.add((physicalWidth, physicalHeight));
              return growResult;
            },
      );
      debugResetPartyWindowMinimum(minimum);
      return minimum;
    }

    test('a zoom before the window exists is only recorded, then applied '
        'once when the window is ready', () async {
      final List<MethodCall> calls = _fakeWindow();
      desktop();
      await applyPartyWindowMinimum(1.5);
      expect(calls, isEmpty);
      expect(partyWindowMinimum.recordedZoom, 1.5);

      await partyApplyRecordedWindowMinimum();
      final List<MethodCall> set = _named(calls, 'setMinimumSize');
      expect(set, hasLength(1));
      expect(_sizeOf(set.single), const Size(600, 630));
      // The window is already larger: it is not resized.
      expect(_named(calls, 'setBounds'), isEmpty);
    });

    test('a zoom on a ready window applies at once and grows a smaller '
        'window without moving it', () async {
      final List<MethodCall> calls = _fakeWindow(size: const Size(500, 900));
      desktop();
      await partyApplyRecordedWindowMinimum();
      calls.clear();

      await applyPartyWindowMinimum(2);
      expect(
        _sizeOf(_named(calls, 'setMinimumSize').single),
        const Size(800, 840),
      );
      final MethodCall grow = _named(calls, 'setBounds').single;
      expect(_sizeOf(grow), const Size(800, 900));
      final Map<Object?, Object?> args =
          grow.arguments as Map<Object?, Object?>;
      expect(args.containsKey('x'), isFalse);
      expect(args.containsKey('y'), isFalse);
    });

    test('on Windows the window grows without activation, never through '
        'window_manager', () async {
      final List<MethodCall> calls = _fakeWindow(size: const Size(500, 500));
      final List<(int, int)> grows = <(int, int)>[];
      desktop(windows: true, grows: grows);
      await partyApplyRecordedWindowMinimum();
      await applyPartyWindowMinimum(2);

      expect(_named(calls, 'setBounds'), isEmpty);
      final double ratio = TestWidgetsFlutterBinding
          .instance
          .platformDispatcher
          .implicitView!
          .devicePixelRatio;
      expect(grows, <(int, int)>[((800 * ratio).ceil(), (840 * ratio).ceil())]);
    });

    test('at 200% on a 1366x728 work area the window grows only to fit '
        'the screen', () async {
      final List<MethodCall> calls = _fakeWindow(size: const Size(500, 500));
      final List<Rect> asked = <Rect>[];
      desktop(workArea: const Rect.fromLTWH(0, 0, 1366, 728), asked: asked);
      await partyApplyRecordedWindowMinimum();
      await applyPartyWindowMinimum(2);
      expect(
        _sizeOf(_named(calls, 'setMinimumSize').last),
        const Size(800, 655),
      );
      expect(_sizeOf(_named(calls, 'setBounds').last), const Size(800, 655));
      expect(asked.last, const Rect.fromLTWH(0, 0, 500, 500));
    });

    test('a work area that cannot be read leaves the zoomed minimum', () async {
      final List<MethodCall> calls = _fakeWindow(size: const Size(500, 500));
      debugResetPartyWindowMinimum(
        PartyWindowMinimum(
          isDesktop: () => true,
          isWindows: () => false,
          workAreaFor: (Rect bounds) => Future<Rect?>.error(StateError('x')),
        ),
      );
      await partyApplyRecordedWindowMinimum();
      await applyPartyWindowMinimum(2);
      expect(
        _sizeOf(_named(calls, 'setMinimumSize').last),
        const Size(800, 840),
      );
    });

    test('a maximised window is left alone', () async {
      final List<MethodCall> calls = _fakeWindow(
        size: const Size(500, 500),
        maximized: true,
      );
      desktop();
      await partyApplyRecordedWindowMinimum();
      await applyPartyWindowMinimum(2);
      expect(_named(calls, 'setMinimumSize'), hasLength(2));
      expect(_named(calls, 'setBounds'), isEmpty);
    });

    test('rapid zoom changes coalesce and end on the last zoom', () async {
      final List<MethodCall> calls = _fakeWindow();
      desktop();
      await partyApplyRecordedWindowMinimum();
      calls.clear();

      final Future<void> first = applyPartyWindowMinimum(1.25);
      final Future<void> second = applyPartyWindowMinimum(1.5);
      final Future<void> third = applyPartyWindowMinimum(1.75);
      await Future.wait(<Future<void>>[first, second, third]);

      final List<Size> sizes = <Size>[
        for (final MethodCall c in _named(calls, 'setMinimumSize')) _sizeOf(c),
      ];
      expect(sizes.length, lessThanOrEqualTo(2));
      expect(sizes.last, partyMinimumWindowSize(1.75));
    });

    test('plugin errors are swallowed', () async {
      _fakeWindow(fail: true);
      desktop();
      await expectLater(partyApplyRecordedWindowMinimum(), completes);
      await expectLater(applyPartyWindowMinimum(2), completes);
    });

    test('does nothing off the desktop', () async {
      final List<MethodCall> calls = _fakeWindow();
      debugResetPartyWindowMinimum(PartyWindowMinimum(isDesktop: () => false));
      await applyPartyWindowMinimum(2);
      await partyApplyRecordedWindowMinimum();
      expect(calls, isEmpty);
      expect(partyWindowMinimum.isReady, isFalse);
    });
  });
}
