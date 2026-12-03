import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_setting_key.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';

/// Device-local: pause animated content while Party is not the focused window.
const DeviceFlag kPauseAnimationsWhenUnfocusedSetting = DeviceFlag(
  'party_pause_animations_when_unfocused',
  defaultValue: true,
);

/// The switch is only offered where window focus differs from being in the
/// foreground. On Android and iOS a foreground app is the focused one, and
/// Flutter stops drawing in the background anyway, so a switch there would do
/// nothing.
bool get isPauseAnimationsWhenUnfocusedAvailable => isFluxerDesktopOs;

final NotifierProvider<PauseAnimationsWhenUnfocused, bool>
pauseAnimationsWhenUnfocusedProvider =
    NotifierProvider<PauseAnimationsWhenUnfocused, bool>(
      PauseAnimationsWhenUnfocused.new,
    );

/// Owns [kPauseAnimationsWhenUnfocusedSetting]; read and write it only here.
class PauseAnimationsWhenUnfocused extends Notifier<bool> {
  @override
  bool build() {
    final LocalSettingsStore store = ref.watch(localSettingsStoreProvider);
    return store.read(kPauseAnimationsWhenUnfocusedSetting);
  }

  void set({required bool enabled}) {
    state = enabled;
    ref
        .read(localSettingsStoreProvider)
        .write(kPauseAnimationsWhenUnfocusedSetting, enabled);
  }
}
