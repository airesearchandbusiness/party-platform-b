import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/audio_devices/windows_default_output_source.dart';

const MethodChannel _channel = MethodChannel(kPartyDefaultAudioOutputChannel);

void _answer(Future<Object?>? Function(MethodCall call)? handler) {
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(_channel, handler);
}

/// Sends [method] from the "runner" to Dart, as the native side would.
Future<void> _fromRunner(String method) async {
  final ByteData message = const StandardMethodCodec().encodeMethodCall(
    MethodCall(method),
  );
  await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .handlePlatformMessage(
        kPartyDefaultAudioOutputChannel,
        message,
        (ByteData? _) {},
      );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() => _answer(null));

  group('currentDefaultOutputId', () {
    test('a null reply gives null', () async {
      final List<String> calls = <String>[];
      _answer((MethodCall call) async {
        calls.add(call.method);
        return null;
      });

      expect(await WindowsDefaultOutputSource().currentDefaultOutputId(), null);
      expect(calls, <String>['getDefaultOutputId']);
    });

    test('a string reply is the endpoint id', () async {
      _answer((MethodCall call) async => '{0.0.0.00000000}.{headset}');

      expect(
        await WindowsDefaultOutputSource().currentDefaultOutputId(),
        '{0.0.0.00000000}.{headset}',
      );
    });

    test('a runner without the channel gives null', () async {
      expect(await WindowsDefaultOutputSource().currentDefaultOutputId(), null);
    });

    test('a native error gives null', () async {
      _answer(
        (MethodCall call) async =>
            throw PlatformException(code: 'failed', message: 'no COM'),
      );

      expect(await WindowsDefaultOutputSource().currentDefaultOutputId(), null);
    });
  });

  group('changes', () {
    test(
      "'onDefaultOutputChanged' from the runner reaches the stream",
      () async {
        final WindowsDefaultOutputSource source = WindowsDefaultOutputSource();
        int events = 0;
        final StreamSubscription<void> subscription = source.changes.listen(
          (_) => events++,
        );
        addTearDown(subscription.cancel);
        addTearDown(() => _channel.setMethodCallHandler(null));

        await _fromRunner('onDefaultOutputChanged');
        await _fromRunner('onDefaultOutputChanged');
        await Future<void>.delayed(Duration.zero);

        expect(events, 2);
      },
    );

    test('an unknown method from the runner is ignored', () async {
      final WindowsDefaultOutputSource source = WindowsDefaultOutputSource();
      int events = 0;
      final StreamSubscription<void> subscription = source.changes.listen(
        (_) => events++,
      );
      addTearDown(subscription.cancel);
      addTearDown(() => _channel.setMethodCallHandler(null));

      await _fromRunner('somethingElse');
      await Future<void>.delayed(Duration.zero);

      expect(events, 0);
    });
  });
}
