import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';
import 'package:fluxer_app/features/input/domain/keybind_dom_codes.dart';

/// The desktop family a keybind is judged for. Phones, tablets and the web
/// map to [other], which has no reserved keys.
enum KeybindPlatform { windows, macos, linux, other }

/// The [KeybindPlatform] for [platform]. Pure: callers pass the platform, so
/// tests can judge a Windows bind on any host.
KeybindPlatform keybindPlatformFor(
  TargetPlatform platform, {
  bool isWeb = kIsWeb,
}) {
  if (isWeb) {
    return KeybindPlatform.other;
  }
  return switch (platform) {
    TargetPlatform.windows => KeybindPlatform.windows,
    TargetPlatform.macOS => KeybindPlatform.macos,
    TargetPlatform.linux => KeybindPlatform.linux,
    TargetPlatform.android ||
    TargetPlatform.iOS ||
    TargetPlatform.fuchsia => KeybindPlatform.other,
  };
}

/// Who else reacts to a key.
enum ReservedKeyOwner {
  windows,
  taskManager,
  xboxGameBar,
  steamOverlay,
  discordOverlay,
  nvidiaOverlay,
  amdOverlay,
  macos,
}

/// What the other owner does with the key.
enum ReservedKeyEffect {
  /// The system keeps the key; it may never reach Party.
  systemTakesKey,

  /// Another app, with its default settings, acts on the key too. Party
  /// still sees it (the Raw Input listener never swallows keys).
  otherAppAlsoActs,
}

/// One physical chord that someone else uses. [code] is a DOM key code
/// (`KeyG`, `Tab`, `Backquote`); an empty [code] matches any key held with
/// the given modifiers (the Windows key wildcard).
@immutable
class ReservedChord {
  const ReservedChord({
    required this.owner,
    required this.effect,
    required this.platforms,
    required this.code,
    this.ctrl = false,
    this.alt = false,
    this.shift = false,
    this.meta = false,
  });

  final ReservedKeyOwner owner;
  final ReservedKeyEffect effect;
  final Set<KeybindPlatform> platforms;
  final String code;
  final bool ctrl;
  final bool alt;
  final bool shift;
  final bool meta;

  bool _matches(NormalizedChord chord) =>
      chord.code == code &&
      chord.ctrl == ctrl &&
      chord.alt == alt &&
      chord.shift == shift &&
      chord.meta == meta;
}

/// A chord with the platform's command key resolved and the key as a DOM
/// code, so a stored custom (often a code) and a built-in default (often a
/// layout key) compare equal when they are the same physical keys.
@immutable
class NormalizedChord {
  const NormalizedChord({
    required this.code,
    this.ctrl = false,
    this.alt = false,
    this.shift = false,
    this.meta = false,
    this.modifierOnly = false,
  });

  final String code;
  final bool ctrl;
  final bool alt;
  final bool shift;
  final bool meta;

  /// The bind fires on the modifier itself; [code] is the modifier's code.
  final bool modifierOnly;

  bool get hasModifiers => ctrl || alt || shift || meta;

  @override
  bool operator ==(Object other) =>
      other is NormalizedChord &&
      other.code == code &&
      other.ctrl == ctrl &&
      other.alt == alt &&
      other.shift == shift &&
      other.meta == meta &&
      other.modifierOnly == modifierOnly;

  @override
  int get hashCode => Object.hash(code, ctrl, alt, shift, meta, modifierOnly);

  @override
  String toString() =>
      'NormalizedChord($code, ctrl: $ctrl, alt: $alt, shift: $shift, '
      'meta: $meta, modifierOnly: $modifierOnly)';
}

const Map<String, String> _kModifierKeyCodes = <String, String>{
  'Control': 'ControlLeft',
  'Alt': 'AltLeft',
  'Shift': 'ShiftLeft',
  'Meta': 'MetaLeft',
};

String? _codeFor(String key, String? code) {
  if (code != null && code.isNotEmpty) {
    return code;
  }
  return usLayoutKeyToDomCode(key);
}

NormalizedChord? _normalize({
  required String key,
  required String? code,
  required bool ctrlOrMeta,
  required bool ctrl,
  required bool alt,
  required bool shift,
  required bool meta,
  required bool modifierOnly,
  required KeybindPlatform platform,
}) {
  final bool mac = platform == KeybindPlatform.macos;
  bool withCtrl = ctrl || (ctrlOrMeta && !mac);
  bool withAlt = alt;
  bool withShift = shift;
  bool withMeta = meta || (ctrlOrMeta && mac);
  if (modifierOnly) {
    final String? resolved =
        (code != null && code.isNotEmpty ? code : null) ??
        _kModifierKeyCodes[key];
    final KeybindModifier? own = modifierForDomCode(resolved);
    if (resolved == null || own == null) {
      return null;
    }
    switch (own) {
      case KeybindModifier.ctrl:
        withCtrl = true;
      case KeybindModifier.alt:
        withAlt = true;
      case KeybindModifier.shift:
        withShift = true;
      case KeybindModifier.meta:
        withMeta = true;
    }
    return NormalizedChord(
      code: resolved,
      ctrl: withCtrl,
      alt: withAlt,
      shift: withShift,
      meta: withMeta,
      modifierOnly: true,
    );
  }
  final String? resolved = _codeFor(key, code);
  if (resolved == null || resolved.isEmpty) {
    return null;
  }
  return NormalizedChord(
    code: resolved,
    ctrl: withCtrl,
    alt: withAlt,
    shift: withShift,
    meta: withMeta,
  );
}

/// [combo] as physical keys on [platform], or null for a mouse, gamepad,
/// empty or unmappable bind.
NormalizedChord? normalizeStoredChord(
  StoredKeybindCombo combo,
  KeybindPlatform platform,
) {
  if (combo.mouseButton != null ||
      combo.gamepadButton != null ||
      !combo.hasTriggerInput) {
    return null;
  }
  return _normalize(
    key: combo.key,
    code: combo.code,
    ctrlOrMeta: combo.ctrlOrMeta,
    ctrl: combo.ctrl,
    alt: combo.alt,
    shift: combo.shift,
    meta: combo.meta,
    modifierOnly: combo.modifierOnly,
    platform: platform,
  );
}

/// [combo] (a built-in default) as physical keys on [platform], or null for
/// a mouse, empty or unmappable combo.
NormalizedChord? normalizeDefaultChord(
  KeybindCombo combo,
  KeybindPlatform platform,
) {
  if (combo.mouseButton != null || !combo.hasTrigger) {
    return null;
  }
  return _normalize(
    key: combo.key,
    code: combo.code,
    ctrlOrMeta: combo.ctrlOrMeta,
    ctrl: combo.ctrl,
    alt: combo.alt,
    shift: combo.shift,
    meta: combo.meta,
    modifierOnly: false,
    platform: platform,
  );
}

const Set<KeybindPlatform> _windows = <KeybindPlatform>{
  KeybindPlatform.windows,
};
const Set<KeybindPlatform> _macos = <KeybindPlatform>{KeybindPlatform.macos};
const Set<KeybindPlatform> _windowsAndMac = <KeybindPlatform>{
  KeybindPlatform.windows,
  KeybindPlatform.macos,
};

/// Keys Windows, macOS and common game overlays use with their default
/// settings. Not a promise: players can rebind overlays, and this list is
/// checked against real machines only by hand (docs/GAMING.md).
const List<ReservedChord> kReservedChords = <ReservedChord>[
  // Windows keeps these.
  ReservedChord(
    owner: ReservedKeyOwner.windows,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _windows,
    code: 'Tab',
    alt: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.windows,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _windows,
    code: 'Tab',
    alt: true,
    shift: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.windows,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _windows,
    code: 'Escape',
    alt: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.windows,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _windows,
    code: 'F4',
    alt: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.windows,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _windows,
    code: 'Escape',
    ctrl: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.windows,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _windows,
    code: 'Delete',
    ctrl: true,
    alt: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.taskManager,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _windows,
    code: 'Escape',
    ctrl: true,
    shift: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.xboxGameBar,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _windows,
    code: 'KeyG',
    meta: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.xboxGameBar,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _windows,
    code: 'KeyR',
    alt: true,
    meta: true,
  ),
  // Overlays that act on the key too.
  ReservedChord(
    owner: ReservedKeyOwner.steamOverlay,
    effect: ReservedKeyEffect.otherAppAlsoActs,
    platforms: _windowsAndMac,
    code: 'Tab',
    shift: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.steamOverlay,
    effect: ReservedKeyEffect.otherAppAlsoActs,
    platforms: _windowsAndMac,
    code: 'F12',
  ),
  ReservedChord(
    owner: ReservedKeyOwner.discordOverlay,
    effect: ReservedKeyEffect.otherAppAlsoActs,
    platforms: _windows,
    code: 'Backquote',
    shift: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.nvidiaOverlay,
    effect: ReservedKeyEffect.otherAppAlsoActs,
    platforms: _windows,
    code: 'KeyZ',
    alt: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.nvidiaOverlay,
    effect: ReservedKeyEffect.otherAppAlsoActs,
    platforms: _windows,
    code: 'F1',
    alt: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.nvidiaOverlay,
    effect: ReservedKeyEffect.otherAppAlsoActs,
    platforms: _windows,
    code: 'F9',
    alt: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.nvidiaOverlay,
    effect: ReservedKeyEffect.otherAppAlsoActs,
    platforms: _windows,
    code: 'F10',
    alt: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.amdOverlay,
    effect: ReservedKeyEffect.otherAppAlsoActs,
    platforms: _windows,
    code: 'KeyR',
    alt: true,
  ),
  // macOS keeps these.
  ReservedChord(
    owner: ReservedKeyOwner.macos,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _macos,
    code: 'Tab',
    meta: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.macos,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _macos,
    code: 'Space',
    meta: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.macos,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _macos,
    code: 'KeyQ',
    meta: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.macos,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _macos,
    code: 'KeyH',
    meta: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.macos,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _macos,
    code: 'KeyM',
    meta: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.macos,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _macos,
    code: 'Space',
    ctrl: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.macos,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _macos,
    code: 'Digit3',
    shift: true,
    meta: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.macos,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _macos,
    code: 'Digit4',
    shift: true,
    meta: true,
  ),
  ReservedChord(
    owner: ReservedKeyOwner.macos,
    effect: ReservedKeyEffect.systemTakesKey,
    platforms: _macos,
    code: 'Digit5',
    shift: true,
    meta: true,
  ),
];

/// Any other chord with the Windows key, the Windows key alone included:
/// Windows uses most of them (Win+D, Win+L, Win+Shift+S, ...).
const ReservedChord kWindowsKeyReservedChord = ReservedChord(
  owner: ReservedKeyOwner.windows,
  effect: ReservedKeyEffect.systemTakesKey,
  platforms: _windows,
  code: '',
  meta: true,
);

/// Who else uses [chord] on [platform], or null. An exact row wins over the
/// Windows key wildcard.
ReservedChord? reservedChordFor(
  NormalizedChord chord,
  KeybindPlatform platform,
) {
  for (final ReservedChord row in kReservedChords) {
    if (row.platforms.contains(platform) && row._matches(chord)) {
      return row;
    }
  }
  if (platform == KeybindPlatform.windows && chord.meta) {
    return kWindowsKeyReservedChord;
  }
  return null;
}
