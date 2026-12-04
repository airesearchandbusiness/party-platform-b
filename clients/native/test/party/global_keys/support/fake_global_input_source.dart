import 'package:fluxer_app/features/input/domain/global_shortcut_matcher.dart';
import 'package:fluxer_app/features/input/domain/keybind_dom_codes.dart';
import 'package:fluxer_app/party/global_keys/global_input_source.dart';
import 'package:fluxer_app/party/global_keys/windows_scan_codes.dart';

/// A [GlobalInputSource] the test drives by hand.
class FakeGlobalInputSource implements GlobalInputSource {
  FakeGlobalInputSource({this.kind = GlobalInputKind.windowsRawInput});

  @override
  final GlobalInputKind kind;

  @override
  bool isSupported = true;

  GlobalInputStartResult result = GlobalInputStartResult.ok;
  int starts = 0;
  int stops = 0;
  bool running = false;
  final List<GlobalInputFilter> filters = <GlobalInputFilter>[];
  late void Function(GlobalShortcutKeyEvent event) _onKey;
  late void Function() _onReleaseAll;

  GlobalInputFilter? get filter => filters.isEmpty ? null : filters.last;

  @override
  Future<GlobalInputStartResult> start({
    required void Function(GlobalShortcutKeyEvent event) onKey,
    required void Function(GlobalShortcutMouseEvent event) onMouse,
    required void Function() onReleaseAll,
  }) async {
    starts++;
    _onKey = onKey;
    _onReleaseAll = onReleaseAll;
    running = result == GlobalInputStartResult.ok;
    return result;
  }

  @override
  Future<void> stop() async {
    stops++;
    running = false;
  }

  @override
  Future<void> setFilter(GlobalInputFilter filter) async => filters.add(filter);

  /// Sends a key the way the Windows runner reports it.
  void key(
    String code, {
    required bool down,
    Set<KeybindModifier> modifiers = const <KeybindModifier>{},
  }) => _onKey(
    GlobalShortcutKeyEvent(
      down: down,
      keycode: kWindowsScanCodeForDomCode[code]!,
      code: code,
      modifiers: modifiers,
    ),
  );

  void releaseAll() => _onReleaseAll();
}
