import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/app_lock/app_lock_biometric_authenticator.dart';
import 'package:fluxer_app/core/app_lock/app_lock_config.dart';
import 'package:fluxer_app/core/app_lock/app_lock_controller.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_reconnect_provider.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/app_lock/presentation/app_lock_screen.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/app_lock_settings_row.dart';
import 'package:fluxer_app/features/shell/presentation/gateway_reconnect_banner.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../helpers/pump_fluxer_app.dart';

const InstanceRuntimeConfig _acme = InstanceRuntimeConfig(
  productName: 'Acme',
  selfHosted: true,
  stripeEnabled: false,
  emailsEnabled: true,
  voiceEnabled: true,
  presignedAttachmentUploads: true,
  gifEnabled: true,
  blueskyEnabled: true,
  gifAttributionRequired: false,
  singleCommunity: false,
  directMessagesDisabled: false,
  registrationClosed: false,
  adminRegistrationUrlsEnabled: false,
  collectDateOfBirth: true,
);

/// Records the reason the lock screen shows in the system biometric prompt
/// and refuses, so nothing is unlocked or stored.
class _RecordingAuthenticator implements AppLockBiometricAuthenticator {
  _RecordingAuthenticator(this.kinds);

  final List<AppLockBiometricKind> kinds;
  final List<String> reasons = <String>[];

  @override
  Future<List<AppLockBiometricKind>> availableKinds() async => kinds;

  @override
  Future<AppLockBiometricResult> authenticate({required String reason}) async {
    reasons.add(reason);
    return AppLockBiometricResult.failed;
  }
}

class _FixedAppLockController extends AppLockController {
  _FixedAppLockController(this._initial);

  final AppLockState _initial;

  @override
  AppLockState build() => _initial;
}

Future<void> _pump(
  WidgetTester tester, {
  required Widget child,
  required AppLockState lock,
  required _RecordingAuthenticator authenticator,
}) async {
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [
        instanceRuntimeConfigProvider.overrideWithValue(_acme),
        appLockBiometricAuthenticatorProvider.overrideWithValue(authenticator),
        appLockControllerProvider.overrideWith(
          () => _FixedAppLockController(lock),
        ),
      ],
      child: Scaffold(body: child),
    ),
  );
  // The lock screen's background animates, so settle by frames instead.
  await pumpFluxerFramesQuick(tester);
}

void main() {
  testWidgets('the lock screen and biometric prompt name the instance '
      'product', (tester) async {
    final _RecordingAuthenticator authenticator = _RecordingAuthenticator(
      const <AppLockBiometricKind>[AppLockBiometricKind.fingerprint],
    );
    await _pump(
      tester,
      child: const AppLockScreen(),
      lock: const AppLockState(
        loaded: true,
        enabled: true,
        biometricEnabled: true,
        isLocked: true,
      ),
      authenticator: authenticator,
    );

    expect(find.text('Unlock Acme'), findsOneWidget);
    expect(find.textContaining('Fluxer'), findsNothing);

    if (authenticator.reasons.isEmpty) {
      // The screen prompts by itself only once the app is resumed.
      await tester.tap(find.text('Use fingerprint'));
      await pumpFluxerFramesQuick(tester);
    }
    expect(authenticator.reasons, isNotEmpty);
    expect(authenticator.reasons.toSet(), <String>{'Unlock Acme'});
  });

  testWidgets('the app lock settings row names the instance product', (
    tester,
  ) async {
    await _pump(
      tester,
      child: const AppLockSettingsRow(),
      lock: const AppLockState(loaded: true),
      authenticator: _RecordingAuthenticator(const <AppLockBiometricKind>[]),
    );

    expect(find.text('Require a PIN to open Acme'), findsOneWidget);
  });

  testWidgets('an immediate lock says it locks on leaving the product', (
    tester,
  ) async {
    await _pump(
      tester,
      child: const AppLockSettingsRow(),
      lock: const AppLockState(
        loaded: true,
        enabled: true,
        timeout: AppLockTimeout.immediately,
      ),
      authenticator: _RecordingAuthenticator(const <AppLockBiometricKind>[]),
    );

    expect(find.text('On. Locks as soon as you leave Acme.'), findsOneWidget);
  });

  testWidgets('the offline banner names the instance product', (tester) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [instanceRuntimeConfigProvider.overrideWithValue(_acme)],
        child: const GatewayReconnectBannerOverlay(child: SizedBox.expand()),
      ),
    );
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(GatewayReconnectBannerOverlay)),
    );
    container
        .read(gatewayDeviceOfflineProvider.notifier)
        .setOffline(value: true);
    container.read(gatewayReconnectBannerProvider.notifier).showReconnecting();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));

    expect(
      find.text("You're offline. Acme reconnects when you're back online."),
      findsOneWidget,
    );
  });
}
