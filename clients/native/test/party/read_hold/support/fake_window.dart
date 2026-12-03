import 'package:flutter_riverpod/misc.dart';
import 'package:fluxer_app/core/desktop/window/desktop_window_focus_provider.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';

class _FakeWindowShown extends DesktopWindowShown {
  _FakeWindowShown(this._initial);

  final bool? _initial;

  @override
  bool? build() => _initial;

  // A setter would not read like the platform event it stands in for.
  // ignore: use_setters_to_change_properties
  void set(bool? value) => state = value;
}

class _FakeWindowFocused extends DesktopWindowFocused {
  _FakeWindowFocused(this._initial);

  final bool _initial;

  @override
  bool build() => _initial;

  // A setter would not read like the platform event it stands in for.
  // ignore: use_setters_to_change_properties
  void set({required bool focused}) => state = focused;
}

/// A desktop main window the test minimises, restores and focuses by hand.
/// A null `shown` stands for "no tracked desktop window", as on a phone.
class FakeDesktopWindow {
  FakeDesktopWindow({bool? shown = true, bool focused = true})
    : _shown = _FakeWindowShown(shown),
      _focused = _FakeWindowFocused(focused);

  final _FakeWindowShown _shown;
  final _FakeWindowFocused _focused;

  List<Override> get overrides => <Override>[
    desktopWindowShownProvider.overrideWith(() => _shown),
    desktopWindowFocusedProvider.overrideWith(() => _focused),
  ];

  /// Minimise or hide to the tray ([shown] false), or restore.
  void show({required bool shown}) => _shown.set(shown);

  void focus({required bool focused}) => _focused.set(focused: focused);
}
