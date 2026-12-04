import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';

/// Prefix every Party storage name carries, so a Party setting can never
/// collide with a setting upstream adds later.
const String kPartySettingNamePrefix = 'party_';

/// A typed, device-local Party setting.
///
/// Declare each setting once, as a `const`, in the file of the package that
/// owns it. The storage name must start with [kPartySettingNamePrefix]; the
/// default is the owning package's choice.
///
/// Values live in the existing local settings store (one JSON row per
/// setting in the `device` scope). A missing row, a row that is not valid
/// JSON or a value of the wrong shape reads as [defaultValue]. Read and
/// write through [partySettingProvider].
@immutable
abstract class PartySetting<T> {
  const PartySetting(this.name, {required this.defaultValue});

  /// Storage name, for example `party_game_focus_enabled`.
  final String name;

  /// The value used until the user changes it, and after a reset.
  final T defaultValue;

  /// Turns a decoded JSON value into a setting value, or returns null when
  /// the stored value does not fit this setting.
  T? decode(Object? json);

  /// Turns a value into the JSON value that is stored.
  Object? encode(T value);

  /// Brings a value into the allowed range before it is stored or exposed.
  T normalize(T value) => value;

  bool valueEquals(T a, T b) => a == b;

  bool isDefault(T value) => valueEquals(value, defaultValue);

  DeviceSettingKey<Object?> get _storageKey => DeviceSettingKey<Object?>(
    name,
    defaultValue: null,
    codec: const _RawJsonCodec(),
  );

  T _readFrom(LocalSettingsStore store) {
    final Object? stored = store.read(_storageKey);
    if (stored == null) {
      return defaultValue;
    }
    final T? decoded = decode(stored);
    return decoded == null ? defaultValue : normalize(decoded);
  }

  /// The stored value in [store], as [partySettingProvider] would read it.
  /// For code that runs before the provider container exists, such as
  /// window setup at startup.
  T readFrom(LocalSettingsStore store) => _readFrom(store);

  NotifierProvider<PartySettingNotifier<T>, T> _createProvider() =>
      NotifierProvider<PartySettingNotifier<T>, T>(
        () => PartySettingNotifier<T>(this),
        name: 'partySetting($name)',
      );

  @override
  String toString() => '${objectRuntimeType(this, 'PartySetting')}($name)';
}

/// An on/off setting.
final class PartyBoolSetting extends PartySetting<bool> {
  const PartyBoolSetting(super.name, {required super.defaultValue});

  @override
  bool? decode(Object? json) => json is bool ? json : null;

  @override
  Object? encode(bool value) => value;
}

/// A number setting with an inclusive range, shown with a slider.
sealed class PartyNumberSetting<T extends num> extends PartySetting<T> {
  const PartyNumberSetting(
    super.name, {
    required super.defaultValue,
    required this.min,
    required this.max,
  });

  final T min;
  final T max;

  /// Converts a computed number into this setting's type.
  T coerce(num value);

  @override
  T normalize(T value) => coerce(value.clamp(min, max));
}

/// A whole-number setting. Stored values outside [min]..[max] are clamped.
final class PartyIntSetting extends PartyNumberSetting<int> {
  const PartyIntSetting(
    super.name, {
    required super.defaultValue,
    required super.min,
    required super.max,
  });

  @override
  int? decode(Object? json) =>
      json is num && json.isFinite ? json.round() : null;

  @override
  Object? encode(int value) => value;

  @override
  int coerce(num value) => value.round();
}

/// A decimal setting. Stored values outside [min]..[max] are clamped.
final class PartyDoubleSetting extends PartyNumberSetting<double> {
  const PartyDoubleSetting(
    super.name, {
    required super.defaultValue,
    required super.min,
    required super.max,
  });

  @override
  double? decode(Object? json) =>
      json is num && json.isFinite ? json.toDouble() : null;

  @override
  Object? encode(double value) => value;

  @override
  double coerce(num value) {
    final double raw = value.toDouble();
    if (!raw.isFinite) {
      return defaultValue;
    }
    // Drops floating-point noise from stepped values such as 0.1 * 3.
    return (raw * 1e9).roundToDouble() / 1e9;
  }
}

/// One value out of an enum. Stored by name, so reordering the enum keeps
/// the user's choice; a name that no longer exists reads as the default.
final class PartyEnumSetting<E extends Enum> extends PartySetting<E> {
  const PartyEnumSetting(
    super.name, {
    required this.values,
    required super.defaultValue,
  });

  /// Pass the enum's `values`.
  final List<E> values;

  @override
  E? decode(Object? json) {
    if (json is! String) {
      return null;
    }
    for (final E value in values) {
      if (value.name == json) {
        return value;
      }
    }
    return null;
  }

  @override
  Object? encode(E value) => value.name;
}

/// An ordered list of strings, such as process names. A stored list with
/// anything other than strings in it reads as the default.
final class PartyStringListSetting extends PartySetting<List<String>> {
  const PartyStringListSetting(super.name, {required super.defaultValue});

  @override
  List<String>? decode(Object? json) {
    if (json is! List<Object?>) {
      return null;
    }
    final List<String> values = <String>[];
    for (final Object? item in json) {
      if (item is! String) {
        return null;
      }
      values.add(item);
    }
    return values;
  }

  @override
  Object? encode(List<String> value) => value;

  @override
  List<String> normalize(List<String> value) =>
      List<String>.unmodifiable(value);

  @override
  bool valueEquals(List<String> a, List<String> b) => listEquals(a, b);
}

/// Holds the current value of one [PartySetting].
///
/// Reads the stored value synchronously (the store is loaded before the
/// first frame), notifies listeners only when the value really changes, and
/// writes through the store's debounced writer.
final class PartySettingNotifier<T> extends Notifier<T> {
  PartySettingNotifier(this._setting);

  final PartySetting<T> _setting;

  @override
  T build() => _setting._readFrom(ref.watch(localSettingsStoreProvider));

  /// Stores [value] after [PartySetting.normalize]. Does nothing when the
  /// value is unchanged.
  void set(T value) {
    final T next = _setting.normalize(value);
    if (_setting.valueEquals(state, next)) {
      return;
    }
    state = next;
    ref
        .read(localSettingsStoreProvider)
        .write(_setting._storageKey, _setting.encode(next));
  }

  /// Returns to the default and deletes the stored row, so a later change of
  /// the default applies to this device too.
  void reset() {
    state = _setting.defaultValue;
    ref.read(localSettingsStoreProvider).remove(_setting._storageKey);
  }

  @override
  bool updateShouldNotify(T previous, T next) =>
      !_setting.valueEquals(previous, next);
}

typedef _PartySettingBinding = ({
  PartySetting<Object?> setting,
  Object provider,
});

final Map<String, _PartySettingBinding> _bindings =
    <String, _PartySettingBinding>{};

/// The provider for [setting]. The same setting always gets the same
/// provider, so this is safe to call in `build`; hot paths may keep the
/// result in a top-level `final`.
///
/// ```dart
/// final bool enabled = ref.watch(partySettingProvider(kMySetting));
/// ref.read(partySettingProvider(kMySetting).notifier).set(true);
/// ref.watch(partySettingProvider(kMyList).select((l) => l.contains(id)));
/// ```
NotifierProvider<PartySettingNotifier<T>, T> partySettingProvider<T>(
  PartySetting<T> setting,
) {
  final _PartySettingBinding? existing = _bindings[setting.name];
  if (existing != null) {
    assert(
      identical(existing.setting, setting),
      'Two different PartySetting objects use the storage name '
      '"${setting.name}". Declare each setting once, as a const.',
    );
    return existing.provider as NotifierProvider<PartySettingNotifier<T>, T>;
  }
  assert(
    setting.name.startsWith(kPartySettingNamePrefix),
    'Party setting "${setting.name}" must start with '
    '"$kPartySettingNamePrefix".',
  );
  // Created by the setting so the provider carries the setting's own type
  // argument even when the caller only knows PartySetting<Object?>.
  final NotifierProvider<PartySettingNotifier<T>, T> provider = setting
      ._createProvider();
  _bindings[setting.name] = (setting: setting, provider: provider);
  return provider;
}

/// Resets every setting in [settings] to its default.
void resetPartySettings(
  T Function<T>(ProviderListenable<T> provider) read,
  Iterable<PartySetting<Object?>> settings,
) {
  for (final PartySetting<Object?> setting in settings) {
    read(partySettingProvider(setting).notifier).reset();
  }
}

class _RawJsonCodec extends LocalSettingCodec<Object?> {
  const _RawJsonCodec();

  @override
  Object? encode(Object? value) => value;

  @override
  Object? decode(Object? json) => json;
}
