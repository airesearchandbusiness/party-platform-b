import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';
import 'package:fluxer_app/party/keybinds/reserved_keys.dart';

ReservedChord? _stored(StoredKeybindCombo combo, KeybindPlatform platform) {
  final NormalizedChord? chord = normalizeStoredChord(combo, platform);
  return chord == null ? null : reservedChordFor(chord, platform);
}

ReservedChord? _default(KeybindCombo combo, KeybindPlatform platform) {
  final NormalizedChord? chord = normalizeDefaultChord(combo, platform);
  return chord == null ? null : reservedChordFor(chord, platform);
}

void main() {
  group('keybindPlatformFor', () {
    test('maps desktop platforms and leaves the rest as other', () {
      expect(
        keybindPlatformFor(TargetPlatform.windows, isWeb: false),
        KeybindPlatform.windows,
      );
      expect(
        keybindPlatformFor(TargetPlatform.macOS, isWeb: false),
        KeybindPlatform.macos,
      );
      expect(
        keybindPlatformFor(TargetPlatform.linux, isWeb: false),
        KeybindPlatform.linux,
      );
      expect(
        keybindPlatformFor(TargetPlatform.android, isWeb: false),
        KeybindPlatform.other,
      );
      expect(
        keybindPlatformFor(TargetPlatform.iOS, isWeb: false),
        KeybindPlatform.other,
      );
      expect(
        keybindPlatformFor(TargetPlatform.windows, isWeb: true),
        KeybindPlatform.other,
      );
    });
  });

  group('normalize', () {
    test('ctrlOrMeta is Ctrl on Windows and Linux, Cmd on macOS', () {
      const KeybindCombo combo = KeybindCombo(key: 'q', ctrlOrMeta: true);
      expect(
        normalizeDefaultChord(combo, KeybindPlatform.windows),
        const NormalizedChord(code: 'KeyQ', ctrl: true),
      );
      expect(
        normalizeDefaultChord(combo, KeybindPlatform.linux),
        const NormalizedChord(code: 'KeyQ', ctrl: true),
      );
      expect(
        normalizeDefaultChord(combo, KeybindPlatform.macos),
        const NormalizedChord(code: 'KeyQ', meta: true),
      );
    });

    test('a stored code and a default key for the same key compare equal', () {
      expect(
        normalizeStoredChord(
          const StoredKeybindCombo(
            key: 'S',
            code: 'KeyS',
            ctrl: true,
            shift: true,
          ),
          KeybindPlatform.windows,
        ),
        normalizeDefaultChord(
          const KeybindCombo(key: 's', ctrlOrMeta: true, shift: true),
          KeybindPlatform.windows,
        ),
      );
    });

    test('a modifier-only bind keeps its modifier as the key', () {
      expect(
        normalizeStoredChord(
          const StoredKeybindCombo(
            key: 'Control',
            code: 'ControlLeft',
            modifierOnly: true,
          ),
          KeybindPlatform.windows,
        ),
        const NormalizedChord(
          code: 'ControlLeft',
          ctrl: true,
          modifierOnly: true,
        ),
      );
    });

    test('mouse, gamepad and empty combos have no chord', () {
      for (final KeybindPlatform platform in KeybindPlatform.values) {
        expect(
          normalizeStoredChord(
            const StoredKeybindCombo(mouseButton: 3),
            platform,
          ),
          isNull,
        );
        expect(
          normalizeStoredChord(
            const StoredKeybindCombo(gamepadButton: 1),
            platform,
          ),
          isNull,
        );
        expect(
          normalizeStoredChord(const StoredKeybindCombo(), platform),
          isNull,
        );
        expect(
          normalizeDefaultChord(const KeybindCombo(key: ''), platform),
          isNull,
        );
        expect(
          normalizeDefaultChord(
            const KeybindCombo(key: '', mouseButton: 4),
            platform,
          ),
          isNull,
        );
      }
    });
  });

  group('reservedChordFor', () {
    const StoredKeybindCombo shiftTab = StoredKeybindCombo(
      key: 'Tab',
      code: 'Tab',
      shift: true,
    );

    test('Shift+Tab is the Steam overlay on Windows and macOS only', () {
      final ReservedChord? windows = _stored(shiftTab, KeybindPlatform.windows);
      expect(windows?.owner, ReservedKeyOwner.steamOverlay);
      expect(windows?.effect, ReservedKeyEffect.otherAppAlsoActs);
      expect(
        _stored(shiftTab, KeybindPlatform.macos)?.owner,
        ReservedKeyOwner.steamOverlay,
      );
      expect(_stored(shiftTab, KeybindPlatform.linux), isNull);
      expect(_stored(shiftTab, KeybindPlatform.other), isNull);
    });

    test('Win+G is Game Bar; other Win chords and Win alone are Windows', () {
      expect(
        _stored(
          const StoredKeybindCombo(key: 'g', code: 'KeyG', meta: true),
          KeybindPlatform.windows,
        )?.owner,
        ReservedKeyOwner.xboxGameBar,
      );
      final ReservedChord? winShiftS = _stored(
        const StoredKeybindCombo(
          key: 'S',
          code: 'KeyS',
          meta: true,
          shift: true,
        ),
        KeybindPlatform.windows,
      );
      expect(winShiftS?.owner, ReservedKeyOwner.windows);
      expect(winShiftS?.effect, ReservedKeyEffect.systemTakesKey);
      expect(
        _stored(
          const StoredKeybindCombo(
            key: 'Meta',
            code: 'MetaLeft',
            modifierOnly: true,
          ),
          KeybindPlatform.windows,
        )?.owner,
        ReservedKeyOwner.windows,
      );
    });

    test('Ctrl+Shift+Esc is Task Manager', () {
      final ReservedChord? row = _stored(
        const StoredKeybindCombo(
          key: 'Escape',
          code: 'Escape',
          ctrl: true,
          shift: true,
        ),
        KeybindPlatform.windows,
      );
      expect(row?.owner, ReservedKeyOwner.taskManager);
      expect(row?.effect, ReservedKeyEffect.systemTakesKey);
    });

    test('Alt+Tab is Windows', () {
      expect(
        _stored(
          const StoredKeybindCombo(key: 'Tab', code: 'Tab', alt: true),
          KeybindPlatform.windows,
        )?.owner,
        ReservedKeyOwner.windows,
      );
    });

    test('ctrlOrMeta+Q is Cmd+Q on macOS and free on Windows', () {
      const StoredKeybindCombo combo = StoredKeybindCombo(
        key: 'q',
        code: 'KeyQ',
        ctrlOrMeta: true,
      );
      expect(
        _stored(combo, KeybindPlatform.macos)?.owner,
        ReservedKeyOwner.macos,
      );
      expect(_stored(combo, KeybindPlatform.windows), isNull);
    });

    test('the Backquote code wins over a non-US key label', () {
      expect(
        _stored(
          const StoredKeybindCombo(key: '^', code: 'Backquote', shift: true),
          KeybindPlatform.windows,
        )?.owner,
        ReservedKeyOwner.discordOverlay,
      );
    });

    test('overlay rows on Windows', () {
      expect(
        _stored(
          const StoredKeybindCombo(key: 'z', code: 'KeyZ', alt: true),
          KeybindPlatform.windows,
        )?.owner,
        ReservedKeyOwner.nvidiaOverlay,
      );
      expect(
        _stored(
          const StoredKeybindCombo(key: 'r', code: 'KeyR', alt: true),
          KeybindPlatform.windows,
        )?.owner,
        ReservedKeyOwner.amdOverlay,
      );
      expect(
        _stored(
          const StoredKeybindCombo(key: 'F12', code: 'F12'),
          KeybindPlatform.windows,
        )?.owner,
        ReservedKeyOwner.steamOverlay,
      );
    });

    test('mouse, gamepad and empty combos are never reserved', () {
      expect(
        _stored(
          const StoredKeybindCombo(mouseButton: 3, meta: true),
          KeybindPlatform.windows,
        ),
        isNull,
      );
      expect(
        _stored(
          const StoredKeybindCombo(gamepadButton: 0),
          KeybindPlatform.windows,
        ),
        isNull,
      );
      expect(
        _stored(const StoredKeybindCombo(), KeybindPlatform.windows),
        isNull,
      );
    });

    test('platform other has no rows', () {
      expect(
        _stored(
          const StoredKeybindCombo(key: 'Tab', code: 'Tab', alt: true),
          KeybindPlatform.other,
        ),
        isNull,
      );
      expect(
        _stored(
          const StoredKeybindCombo(key: 'g', code: 'KeyG', meta: true),
          KeybindPlatform.other,
        ),
        isNull,
      );
    });

    test('Ctrl+Shift+M and Ctrl+Shift+S are free everywhere', () {
      for (final KeybindPlatform platform in KeybindPlatform.values) {
        expect(
          _default(
            const KeybindCombo(key: 'm', ctrlOrMeta: true, shift: true),
            platform,
          ),
          isNull,
          reason: '$platform',
        );
        expect(
          _default(
            const KeybindCombo(key: 's', ctrlOrMeta: true, shift: true),
            platform,
          ),
          isNull,
          reason: '$platform',
        );
      }
    });
  });
}
