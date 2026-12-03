import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/permissions/mac_permissions_controller.dart';
import 'package:fluxer_app/core/desktop/permissions/mac_permissions_provider.dart';
import 'package:fluxer_app/core/desktop/permissions/mac_permissions_state.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_binding.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_matcher.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_resolution.dart';
import 'package:fluxer_app/features/input/presentation/keybind_recorder.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/party/global_keys/global_defaults_consent.dart';
import 'package:fluxer_app/party/global_keys/global_input_source.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_macos/fluxer_macos.dart' show MacPermissionKind;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'global_shortcuts_provider.g.dart';

typedef GlobalShortcutListener =
    void Function(GlobalShortcutTransition transition);

@immutable
class GlobalShortcutsState {
  const GlobalShortcutsState({
    this.running = false,
    this.startFailed = false,
    this.supported = false,
    this.pendingDefaultConsent = false,
  });

  final bool running;
  final bool startFailed;

  /// Whether system-wide shortcuts are available and turned on here.
  final bool supported;

  /// Windows: default global chords exist that wait for the player's
  /// consent before they work while another window is focused.
  final bool pendingDefaultConsent;

  GlobalShortcutsState copyWith({
    bool? running,
    bool? startFailed,
    bool? supported,
    bool? pendingDefaultConsent,
  }) => GlobalShortcutsState(
    running: running ?? this.running,
    startFailed: startFailed ?? this.startFailed,
    supported: supported ?? this.supported,
    pendingDefaultConsent: pendingDefaultConsent ?? this.pendingDefaultConsent,
  );

  @override
  bool operator ==(Object other) =>
      other is GlobalShortcutsState &&
      other.running == running &&
      other.startFailed == startFailed &&
      other.supported == supported &&
      other.pendingDefaultConsent == pendingDefaultConsent;

  @override
  int get hashCode =>
      Object.hash(running, startFailed, supported, pendingDefaultConsent);
}

@Riverpod(keepAlive: true)
class GlobalShortcuts extends _$GlobalShortcuts {
  final GlobalShortcutMatcher _matcher = GlobalShortcutMatcher();
  List<GlobalShortcutBinding> _bindings = const <GlobalShortcutBinding>[];
  GlobalShortcutListener? _listener;
  late GlobalInputSource _source;
  bool _sourceUsed = false;
  bool _pendingDefaultConsent = false;
  Future<void> _queue = Future<void>.value();

  @override
  GlobalShortcutsState build() {
    _source = ref.read(globalInputSourceProvider);
    if (!_source.isSupported) {
      return const GlobalShortcutsState();
    }
    ref
      ..listen<KeybindPreferencesState>(
        keybindPreferencesProvider,
        (_, KeybindPreferencesState next) => _applyPreferences(next),
      )
      ..onDispose(() {
        _listener = null;
        unawaited(_stopSource());
      });
    if (_requiresPermission) {
      ref.listen<bool>(
        macPermissionStatusesProvider.select(
          (MacPermissionsState state) =>
              state.isGranted(MacPermissionKind.inputMonitoring),
        ),
        (_, _) => _enqueueSync(),
      );
    }
    if (_isWindowsSource) {
      for (final PartyBoolSetting setting in <PartyBoolSetting>[
        kPartyGlobalVoiceKeys,
        kPartyGlobalDefaultsConfirmed,
      ]) {
        ref.listen<bool>(
          partySettingProvider(setting),
          (_, _) => _applyPreferences(ref.read(keybindPreferencesProvider)),
        );
      }
    }
    final GlobalDefaultsConsentSplit split = _resolve(
      ref.read(keybindPreferencesProvider),
    );
    return GlobalShortcutsState(
      supported: _enabled,
      pendingDefaultConsent: _enabled && split.awaitingConsent.isNotEmpty,
    );
  }

  void attach(GlobalShortcutListener listener) {
    if (!_source.isSupported) {
      return;
    }
    _listener = listener;
    _applyPreferences(ref.read(keybindPreferencesProvider));
  }

  void detach(GlobalShortcutListener listener) {
    if (_listener != listener) {
      return;
    }
    // The listener is cleared and the hook stop queued even if the listener
    // throws while handling the releases: a hook left running would keep
    // feeding a dead listener.
    final List<GlobalShortcutTransition> transitions = _matcher.releaseAll();
    _listener = null;
    try {
      transitions.forEach(listener);
    } finally {
      _enqueueSync();
    }
  }

  bool get _requiresPermission => _source.kind == GlobalInputKind.macHook;

  bool get _isWindowsSource => _source.kind == GlobalInputKind.windowsRawInput;

  /// The Party kill switch applies to the Windows listener only.
  bool get _enabled =>
      !_isWindowsSource ||
      ref.read(partySettingProvider(kPartyGlobalVoiceKeys));

  GlobalDefaultsConsentSplit _resolve(KeybindPreferencesState preferences) =>
      splitGlobalDefaultsConsent(
        resolveGlobalShortcutBindings(
          defaults: buildDefaultKeybinds(),
          customKeybinds: preferences.customKeybinds,
          disableBuiltinKeybinds: preferences.disableBuiltinKeybinds,
          isMacOS: defaultTargetPlatform == TargetPlatform.macOS,
        ),
        requiresConsent: _isWindowsSource,
        confirmed:
            _isWindowsSource &&
            ref.read(partySettingProvider(kPartyGlobalDefaultsConfirmed)),
      );

  void _applyPreferences(KeybindPreferencesState preferences) {
    final GlobalDefaultsConsentSplit split = _resolve(preferences);
    // The Windows listener reads the keyboard only: binds it cannot report
    // (mouse buttons) stay with the in-app dispatcher, and must not start a
    // system-wide listener on their own.
    _bindings = _isWindowsSource
        ? split.effective.where(windowsCanListenFor).toList()
        : split.effective;
    _pendingDefaultConsent = split.awaitingConsent.isNotEmpty;
    _emit(_matcher.setBindings(_bindings));
    // State changes wait for the sync: attach runs during a widget build.
    _enqueueSync();
  }

  bool get _wantsHook =>
      _listener != null &&
      _bindings.isNotEmpty &&
      _enabled &&
      (!_requiresPermission ||
          macPermissions.state.isGranted(MacPermissionKind.inputMonitoring));

  void _enqueueSync() {
    _queue = _queue.then((_) => _sync());
  }

  Future<void> _sync() async {
    if (!ref.mounted) {
      return;
    }
    _setState(
      state.copyWith(
        supported: _enabled,
        pendingDefaultConsent: _enabled && _pendingDefaultConsent,
      ),
    );
    try {
      if (!_wantsHook) {
        if (state.running) {
          await _stopSource();
          _emit(_matcher.releaseAll());
        }
        _setState(state.copyWith(running: false, startFailed: false));
        return;
      }
      _sourceUsed = true;
      await _source.setFilter(
        GlobalInputFilter(
          keyCodes: _filterKeyCodes(),
          mouseButtons: _filterButtons(),
          modifiers: _bindings.any(
            (GlobalShortcutBinding binding) =>
                binding.trigger is ModifierShortcutTrigger,
          ),
        ),
      );
      if (!ref.mounted || state.running) {
        return;
      }
      final GlobalInputStartResult result = await _source.start(
        onKey: _handleKey,
        onMouse: _handleMouse,
        onReleaseAll: _handleReleaseAll,
      );
      if (result != GlobalInputStartResult.ok) {
        talker.warning('[GlobalShortcuts] Hook did not start: ${result.name}');
      }
      _setState(
        state.copyWith(
          running: result == GlobalInputStartResult.ok,
          startFailed: result == GlobalInputStartResult.failed,
        ),
      );
    } on Object catch (error, stackTrace) {
      talker.warning('[GlobalShortcuts] Sync failed', error, stackTrace);
      _setState(state.copyWith(running: false, startFailed: true));
    }
  }

  Future<void> _stopSource() async {
    if (!_sourceUsed) {
      return;
    }
    try {
      await _source.stop();
    } on Object catch (error, stackTrace) {
      talker.warning('[GlobalShortcuts] Stop failed', error, stackTrace);
    }
  }

  List<String> _filterKeyCodes() => <String>[
    for (final GlobalShortcutBinding binding in _bindings)
      if (binding.trigger case KeyShortcutTrigger(:final String code)) code,
  ];

  List<int> _filterButtons() => <int>[
    for (final GlobalShortcutBinding binding in _bindings)
      if (binding.trigger case MouseShortcutTrigger(:final int button)) button,
  ];

  void _handleKey(GlobalShortcutKeyEvent event) => _emit(
    _matcher.handleKey(event, releaseOnly: KeybindRecorder.isRecording),
  );

  void _handleMouse(GlobalShortcutMouseEvent event) => _emit(
    _matcher.handleMouse(event, releaseOnly: KeybindRecorder.isRecording),
  );

  void _handleReleaseAll() => _emit(_matcher.releaseAll());

  void _emit(List<GlobalShortcutTransition> transitions) {
    final GlobalShortcutListener? listener = _listener;
    if (listener != null) {
      transitions.forEach(listener);
    }
  }

  void _setState(GlobalShortcutsState next) {
    if (ref.mounted && next != state) {
      state = next;
    }
  }
}
