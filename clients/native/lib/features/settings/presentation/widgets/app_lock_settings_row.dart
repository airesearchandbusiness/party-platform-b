import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/app_lock/app_lock_biometric_authenticator.dart';
import 'package:fluxer_app/core/app_lock/app_lock_config.dart';
import 'package:fluxer_app/core/app_lock/app_lock_controller.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/app_lock/presentation/app_lock_biometric_label.dart';
import 'package:fluxer_app/features/app_lock/presentation/app_lock_timeout_label.dart';
import 'package:fluxer_app/features/settings/presentation/sheets/app_lock_sheet.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_configure_row.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class AppLockSettingsRow extends ConsumerStatefulWidget {
  const AppLockSettingsRow({super.key});

  @override
  ConsumerState<AppLockSettingsRow> createState() => _AppLockSettingsRowState();
}

class _AppLockSettingsRowState extends ConsumerState<AppLockSettingsRow> {
  late final Future<List<AppLockBiometricKind>> _kinds = ref
      .read(appLockControllerProvider.notifier)
      .availableBiometricKinds();

  String _enabledDescription(
    FluxerLocalizations l10n,
    AppLockTimeout timeout,
    String productName,
  ) {
    if (timeout == AppLockTimeout.immediately) {
      return l10n.appLockRowDescriptionEnabledImmediately(productName);
    }
    return l10n.appLockRowDescriptionEnabled(
      appLockTimeoutLabel(l10n, timeout).toLowerCase(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final AppLockState lock = ref.watch(appLockControllerProvider);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    if (lock.enabled) {
      return FluxerSettingsConfigureRow(
        title: l10n.appLockSettingTitle,
        description: _enabledDescription(l10n, lock.timeout, productName),
        configureLabel: l10n.appLockConfigure,
        onConfigure: () => showAppLockSheet(context),
      );
    }
    return FutureBuilder<List<AppLockBiometricKind>>(
      future: _kinds,
      builder:
          (
            BuildContext context,
            AsyncSnapshot<List<AppLockBiometricKind>> snapshot,
          ) {
            final String? biometricLabel = appLockBiometricLabel(
              l10n,
              snapshot.data ?? const <AppLockBiometricKind>[],
            );
            return FluxerSettingsConfigureRow(
              title: l10n.appLockSettingTitle,
              description: biometricLabel == null
                  ? l10n.appLockRowDescription(productName)
                  : l10n.appLockRowDescriptionWithBiometric(
                      biometricLabel,
                      productName,
                    ),
              configureLabel: l10n.appLockConfigure,
              onConfigure: () => showAppLockSheet(context),
            );
          },
    );
  }
}
