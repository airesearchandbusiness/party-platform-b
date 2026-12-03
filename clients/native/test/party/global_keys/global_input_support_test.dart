import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_resolution.dart';
import 'package:fluxer_app/party/global_keys/global_input_source.dart';
import 'package:fluxer_app/party/global_keys/global_input_support.dart';
import 'package:fluxer_app/party/global_keys/mac_global_input_source.dart';
import 'package:fluxer_app/party/global_keys/windows_raw_input_source.dart';

const StoredKeybindCombo _kMouse4 = StoredKeybindCombo(
  mouseButton: 4,
  global: true,
);
const StoredKeybindCombo _kV = StoredKeybindCombo(
  key: 'v',
  code: 'KeyV',
  global: true,
);

bool _pttGlobal(StoredKeybindCombo combo) =>
    resolveEffectiveKeybinds(
          defaults: buildDefaultKeybinds(),
          customKeybinds: <CustomKeybindEntry>[
            CustomKeybindEntry(
              id: 'ptt',
              action: keybindActionId(KeybindAction.voicePushToTalk),
              combo: combo,
            ),
          ],
          disableBuiltinKeybinds: false,
        )
        .firstWhere(
          (DefaultKeybind e) => e.action == KeybindAction.voicePushToTalk,
        )
        .global;

GlobalInputSource _source() {
  final ProviderContainer container = ProviderContainer();
  addTearDown(container.dispose);
  return container.read(globalInputSourceProvider);
}

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('Windows keeps mouse binds with the in-app dispatcher', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    expect(globalInputCanReport(_kMouse4), isFalse);
    expect(globalInputCanReport(_kV), isTrue);
    expect(
      globalInputCanReport(
        const StoredKeybindCombo(
          key: 'Control',
          code: 'ControlRight',
          modifierOnly: true,
        ),
      ),
      isTrue,
    );
    expect(_pttGlobal(_kMouse4), isFalse);
    expect(_pttGlobal(_kV), isTrue);
    debugDefaultTargetPlatformOverride = null;
  });

  test('other platforms keep upstream globality', () {
    expect(globalInputCanReport(_kMouse4), isTrue);
    expect(_pttGlobal(_kMouse4), isTrue);
  });

  test('the platform picks its source', () {
    final GlobalInputSource other = _source();
    expect(other, isA<MacGlobalInputSource>());
    expect(other.kind, GlobalInputKind.macHook);
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final GlobalInputSource windows = _source();
    expect(windows, isA<WindowsRawInputSource>());
    expect(windows.isSupported, isTrue);
    debugDefaultTargetPlatformOverride = null;
  });
}
