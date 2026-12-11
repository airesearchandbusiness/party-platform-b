import 'dart:async';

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

  /// What [setFilter] answers. When null, it answers like the Windows
  /// runner: [GlobalInputFilterResult.mouseButtonsRunning] for a filter with
  /// mouse buttons while the listener runs, and
  /// [GlobalInputFilterResult.ok] otherwise.
  GlobalInputFilterResult? filterResult;

  /// When set, [setFilter] answers only once this completes (a runner that
  /// is still starting the mouse listener).
  Completer<void>? filterGate;
  int starts = 0;
  int stops = 0;
  bool running = false;
  final List<GlobalInputFilter> filters = <GlobalInputFilter>[];
  late void Function(GlobalShortcutKeyEvent event) _onKey;
  late void Function(GlobalShortcutMouseEvent event) _onMouse;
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
    _onMouse = onMouse;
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
  Future<GlobalInputFilterResult> setFilter(GlobalInputFilter filter) async {
    filters.add(filter);
    final Completer<void>? gate = filterGate;
    if (gate != null) {
      await gate.future;
    }
    return filterResult ??
        (running && filter.mouseButtons.isNotEmpty
            ? GlobalInputFilterResult.mouseButtonsRunning
            : GlobalInputFilterResult.ok);
  }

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

  /// Sends a mouse button the way the Windows runner reports it.
  void mouse(
    int button, {
    required bool down,
    Set<KeybindModifier> modifiers = const <KeybindModifier>{},
  }) => _onMouse(
    GlobalShortcutMouseEvent(down: down, button: button, modifiers: modifiers),
  );

  void releaseAll() => _onReleaseAll();
}
