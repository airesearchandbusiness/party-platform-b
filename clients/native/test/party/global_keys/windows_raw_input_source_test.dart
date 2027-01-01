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
      'mouseButtons': <int>[],
    });
  });

  test('setFilter asks for modifiers when the filter does', () async {
    await WindowsRawInputSource().setFilter(
      const GlobalInputFilter(modifiers: true),
    );
    expect(calls.single.arguments, <String, Object>{
      'scanCodes': <int>[],
      'modifiers': true,
      'mouseButtons': <int>[],
    });
  });

  test('setFilter sends only the middle and side buttons', () async {
    await WindowsRawInputSource().setFilter(
      const GlobalInputFilter(mouseButtons: <int>[4, 0, 2, 1, 4, 3]),
    );
    expect(
      (calls.single.arguments as Map<Object?, Object?>)['mouseButtons'],
      <int>[1, 3, 4],
    );
  });

  group('setFilter reply', () {
    Future<GlobalInputFilterResult> filterWithReply(Object? answer) {
      reply = (MethodCall call) => answer;
      return WindowsRawInputSource().setFilter(
        const GlobalInputFilter(mouseButtons: <int>[3]),
      );
    }

    test('a refused mouse listener is reported', () async {
      expect(
        await filterWithReply(<String, Object>{'mouse': 'failed'}),
        GlobalInputFilterResult.mouseButtonsFailed,
      );
    });

    test('only an explicit ok confirms the buttons', () async {
      expect(
        await filterWithReply(<String, Object>{'mouse': 'ok'}),
        GlobalInputFilterResult.mouseButtonsRunning,
      );
    });

    test('everything else is ok', () async {
      for (final Object? answer in <Object?>[
        null,
        <String, Object>{'mouse': 'off'},
        <String, Object>{'mouse': 'idle'},
        <String, Object>{'mouse': 'something new'},
        <String, Object>{},
        'unexpected',
      ]) {
        expect(
          await filterWithReply(answer),
          GlobalInputFilterResult.ok,
          reason: '$answer',
        );
      }
    });

    test('a runner without the channel is ok', () async {
      messenger().setMockMethodCallHandler(_channel, null);
      expect(
        await WindowsRawInputSource().setFilter(
          const GlobalInputFilter(mouseButtons: <int>[3]),
        ),
        GlobalInputFilterResult.ok,
      );
    });

    test('other errors propagate', () async {
      messenger().setMockMethodCallHandler(
        _channel,
        (MethodCall call) async => throw PlatformException(code: 'boom'),
      );
      await expectLater(
        WindowsRawInputSource().setFilter(const GlobalInputFilter()),
        throwsA(isA<PlatformException>()),
      );
    });
  });

  test('start forwards mouse buttons until stop', () async {
    final List<GlobalShortcutMouseEvent> buttons = <GlobalShortcutMouseEvent>[];
    final WindowsRawInputSource source = WindowsRawInputSource();
    await source.start(
      onKey: (_) {},
      onMouse: buttons.add,
      onReleaseAll: () {},
    );

    await fromNative('onMouse', <String, Object>{
      'down': true,
      'button': 3,
      'ctrl': false,
      'alt': true,
      'shift': false,
      'meta': false,
    });
    expect(buttons.single.down, isTrue);
    expect(buttons.single.button, 3);
    expect(buttons.single.modifiers, <KeybindModifier>{KeybindModifier.alt});

    // Left, right, unknown buttons and malformed payloads never reach Dart's
    // matcher, even if a runner sent them.
    for (final Object? payload in <Object?>[
      <String, Object>{'down': true, 'button': 0},
      <String, Object>{'down': true, 'button': 2},
      <String, Object>{'down': true, 'button': 5},
      <String, Object>{'down': 'yes', 'button': 3},
      <String, Object>{'button': 3},
      null,
    ]) {
      await fromNative('onMouse', payload);
    }
    expect(buttons, hasLength(1));

    await source.stop();
    await fromNative('onMouse', <String, Object>{'down': false, 'button': 3});
    expect(buttons, hasLength(1), reason: 'onMouse after stop is ignored');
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

  test('decodes only well-formed reportable mouse payloads', () {
    expect(decodeWindowsGlobalMouseEvent(null), isNull);
    expect(
      decodeWindowsGlobalMouseEvent(<String, Object>{'down': true}),
      isNull,
    );
    for (final int button in <int>[0, 2, 5, -1]) {
      expect(
        decodeWindowsGlobalMouseEvent(<String, Object>{
          'down': true,
          'button': button,
        }),
        isNull,
        reason: 'button $button',
      );
    }
    for (final int button in <int>[1, 3, 4]) {
      expect(
        decodeWindowsGlobalMouseEvent(<String, Object>{
          'down': false,
          'button': button,
        })?.button,
        button,
      );
    }
  });

  test('decodes whether the key typed a character', () {
    for (final Object? sent in <Object?>[true, false, null]) {
      expect(
        decodeWindowsGlobalKeyEvent(<String, Object?>{
          'down': true,
          'scanCode': 0x10,
          'typesCharacter': sent,
        })!.typesCharacter,
        sent ?? false,
      );
    }
  });

  test('ignores malformed key payloads', () {
    expect(decodeWindowsGlobalKeyEvent(null), isNull);
    expect(decodeWindowsGlobalKeyEvent(<String, Object>{'down': true}), isNull);
  });
}
