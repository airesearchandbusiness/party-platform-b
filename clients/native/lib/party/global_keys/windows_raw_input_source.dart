import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_matcher.dart';
import 'package:fluxer_app/features/input/domain/keybind_dom_codes.dart';
import 'package:fluxer_app/party/global_keys/global_input_source.dart';
import 'package:fluxer_app/party/global_keys/windows_scan_codes.dart';

/// The channel the Windows runner's `GlobalInput` class serves
/// (windows/runner/global_input.cpp).
const String kPartyGlobalInputChannel = 'party/global_input';

/// Windows Raw Input behind [GlobalInputSource].
///
/// The runner registers the main window for keyboard Raw Input with
/// `RIDEV_INPUTSINK`, so keys arrive while a game has focus. Keys are never
/// consumed, and the runner drops every key that is not in the filter
/// before anything reaches Dart. It also drops auto-repeat, releases all
/// keys on lock, secure desktop, sleep and keyboard removal, and synthesises
/// a key-up when a key-up was lost.
class WindowsRawInputSource implements GlobalInputSource {
  WindowsRawInputSource({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel(kPartyGlobalInputChannel);

  final MethodChannel _channel;
  void Function(GlobalShortcutKeyEvent event)? _onKey;
  void Function()? _onReleaseAll;

  @override
  GlobalInputKind get kind => GlobalInputKind.windowsRawInput;

  @override
  bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.windows;

  @override
  Future<GlobalInputStartResult> start({
    required void Function(GlobalShortcutKeyEvent event) onKey,
    required void Function(GlobalShortcutMouseEvent event) onMouse,
    required void Function() onReleaseAll,
  }) async {
    _onKey = onKey;
    _onReleaseAll = onReleaseAll;
    _channel.setMethodCallHandler(_handleCall);
    try {
      final String? result = await _channel.invokeMethod<String>('start');
      if (result == 'ok') {
        return GlobalInputStartResult.ok;
      }
      talker.warning('[GlobalInput] Raw Input registration failed: $result');
    } on Object catch (error, stackTrace) {
      // A runner without the channel (MissingPluginException) or a native
      // error both mean the keys work only while the window is focused.
      talker.warning('[GlobalInput] start failed', error, stackTrace);
    }
    _detach();
    return GlobalInputStartResult.failed;
  }

  @override
  Future<void> stop() async {
    _detach();
    try {
      await _channel.invokeMethod<void>('stop');
    } on Object catch (error, stackTrace) {
      talker.warning('[GlobalInput] stop failed', error, stackTrace);
    }
  }

  @override
  Future<void> setFilter(GlobalInputFilter filter) async {
    final List<int> scanCodes = <int>{
      for (final String code in filter.keyCodes)
        ?kWindowsScanCodeForDomCode[code],
    }.toList();
    try {
      await _channel.invokeMethod<void>('setFilter', <String, Object>{
        'scanCodes': scanCodes,
        'modifiers': filter.modifiers,
      });
    } on MissingPluginException catch (error, stackTrace) {
      talker.warning('[GlobalInput] setFilter unavailable', error, stackTrace);
    }
  }

  void _detach() {
    _channel.setMethodCallHandler(null);
    _onKey = null;
    _onReleaseAll = null;
  }

  Future<void> _handleCall(MethodCall call) async {
    switch (call.method) {
      case 'onKey':
        final GlobalShortcutKeyEvent? event = decodeWindowsGlobalKeyEvent(
          call.arguments,
        );
        if (event != null) {
          _onKey?.call(event);
        }
      case 'onReleaseAll':
        _onReleaseAll?.call();
    }
  }
}

/// Decodes the runner's `onKey` payload
/// `{down, scanCode, ctrl, alt, shift, meta}`; null when it is malformed.
@visibleForTesting
GlobalShortcutKeyEvent? decodeWindowsGlobalKeyEvent(Object? arguments) {
  if (arguments is! Map<Object?, Object?>) {
    return null;
  }
  final Object? down = arguments['down'];
  final Object? scanCode = arguments['scanCode'];
  if (down is! bool || scanCode is! int) {
    return null;
  }
  bool flag(String name) => arguments[name] == true;
  return GlobalShortcutKeyEvent(
    down: down,
    keycode: scanCode,
    code: kDomCodeForWindowsScanCode[scanCode],
    modifiers: <KeybindModifier>{
      if (flag('ctrl')) KeybindModifier.ctrl,
      if (flag('alt')) KeybindModifier.alt,
      if (flag('shift')) KeybindModifier.shift,
      if (flag('meta')) KeybindModifier.meta,
    },
  );
}
