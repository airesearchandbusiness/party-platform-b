import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_matcher.dart';
import 'package:fluxer_app/features/input/domain/keybind_dom_codes.dart';
import 'package:fluxer_app/party/global_keys/global_input_source.dart';
import 'package:fluxer_app/party/global_keys/windows_raw_input_source.dart';

const MethodChannel _channel = MethodChannel(kPartyGlobalInputChannel);
const StandardMethodCodec _codec = StandardMethodCodec();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late List<MethodCall> calls;
  late Object? Function(MethodCall call) reply;

  TestDefaultBinaryMessenger messenger() =>
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  setUp(() {
    calls = <MethodCall>[];
    reply = (MethodCall call) => call.method == 'start' ? 'ok' : null;
    messenger().setMockMethodCallHandler(_channel, (MethodCall call) async {
      calls.add(call);
      return reply(call);
    });
    addTearDown(() => messenger().setMockMethodCallHandler(_channel, null));
  });

  Future<void> fromNative(String method, [Object? arguments]) =>
      messenger().handlePlatformMessage(
        kPartyGlobalInputChannel,
        _codec.encodeMethodCall(MethodCall(method, arguments)),
        (_) {},
      );

  test('setFilter sends exactly the bound scan codes', () async {
    await WindowsRawInputSource().setFilter(
      const GlobalInputFilter(
        keyCodes: <String>['KeyM', 'NumpadEnter', 'KeyM', 'NotAKey'],
      ),
    );
    expect(calls.single.method, 'setFilter');
    expect(calls.single.arguments, <String, Object>{
      'scanCodes': <int>[0x32, 0xE01C],
      'modifiers': false,
    });
  });

  test('setFilter asks for modifiers when the filter does', () async {
    await WindowsRawInputSource().setFilter(
      const GlobalInputFilter(modifiers: true),
    );
    expect(calls.single.arguments, <String, Object>{
      'scanCodes': <int>[],
      'modifiers': true,
    });
  });

  test('start reports ok and forwards keys and release-all', () async {
    final List<GlobalShortcutKeyEvent> keys = <GlobalShortcutKeyEvent>[];
    int releases = 0;
    final GlobalInputStartResult result = await WindowsRawInputSource().start(
      onKey: keys.add,
      onMouse: (_) {},
      onReleaseAll: () => releases++,
    );
    expect(result, GlobalInputStartResult.ok);

    await fromNative('onKey', <String, Object>{
      'down': true,
      'scanCode': 0xE01D,
      'ctrl': true,
      'alt': false,
      'shift': true,
      'meta': false,
    });
    await fromNative('onReleaseAll');

    expect(keys.single.down, isTrue);
    expect(keys.single.keycode, 0xE01D);
    expect(keys.single.code, 'ControlRight');
    expect(keys.single.modifiers, <KeybindModifier>{
      KeybindModifier.ctrl,
      KeybindModifier.shift,
    });
    expect(releases, 1);
  });

  test('a refused registration or a missing runner reports failed', () async {
    reply = (MethodCall call) => 'failed';
    expect(
      await WindowsRawInputSource().start(
        onKey: (_) {},
        onMouse: (_) {},
        onReleaseAll: () {},
      ),
      GlobalInputStartResult.failed,
    );

    messenger().setMockMethodCallHandler(_channel, null);
    expect(
      await WindowsRawInputSource().start(
        onKey: (_) {},
        onMouse: (_) {},
        onReleaseAll: () {},
      ),
      GlobalInputStartResult.failed,
    );
  });

  test('ignores malformed key payloads', () {
    expect(decodeWindowsGlobalKeyEvent(null), isNull);
    expect(decodeWindowsGlobalKeyEvent(<String, Object>{'down': true}), isNull);
  });
}
