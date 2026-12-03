import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const MethodChannel _channel = MethodChannel('window_manager');

TestDefaultBinaryMessenger get _messenger =>
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

/// Fakes the window_manager plugin for one test and returns the values
/// passed to `setAlwaysOnTop`, in order. With [fail], every call throws.
List<bool> fakeAlwaysOnTopChannel({bool fail = false}) {
  final List<bool> pins = <bool>[];
  _messenger.setMockMethodCallHandler(_channel, (MethodCall call) async {
    if (fail) {
      throw PlatformException(code: 'broken');
    }
    if (call.method == 'setAlwaysOnTop') {
      final Map<Object?, Object?> args =
          call.arguments as Map<Object?, Object?>;
      pins.add(args['isAlwaysOnTop']! as bool);
    }
    return null;
  });
  addTearDown(() => _messenger.setMockMethodCallHandler(_channel, null));
  return pins;
}
