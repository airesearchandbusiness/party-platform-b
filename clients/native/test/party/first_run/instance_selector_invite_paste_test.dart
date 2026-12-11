import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_config_snapshot.dart';
import 'package:fluxer_app/core/instance/instance_constants.dart';
import 'package:fluxer_app/core/instance/instance_discovery_service.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/features/auth/providers/instance_selector_provider.dart';
import 'package:fluxer_app/features/auth/providers/pending_invite_code_provider.dart';

import '../../helpers/open_test_database.dart';

const InstanceConfigSnapshot _selfHosted = InstanceConfigSnapshot(
  apiBaseUrl: 'https://chat.example.com/api',
  gatewayUrl: 'wss://chat.example.com/gateway',
  displayDomain: 'chat.example.com',
);

Future<ProviderContainer> _container() async {
  final ProviderContainer container = ProviderContainer(
    overrides: [fluxerDatabaseProvider.overrideWithValue(openTestDatabase())],
  );
  addTearDown(container.dispose);
  container.read(activeInstanceProvider.notifier).applySnapshot(_selfHosted);
  await container.read(instanceSelectorProvider.future);
  return container;
}

Future<bool> _connect(ProviderContainer container, String input) =>
    container.read(instanceSelectorProvider.notifier).connectToUrl(input);

void main() {
  test('the default server invite URL connects and keeps the code', () async {
    final ProviderContainer container = await _container();

    final bool connected = await _connect(
      container,
      'https://65.109.219.246:8443/invite/abc',
    );

    final InstanceSelectorState state = container
        .read(instanceSelectorProvider)
        .requireValue;
    expect(connected, isTrue);
    expect(state.status, InstanceDiscoveryStatus.success);
    expect(state.instanceUrl, InstanceConstants.defaultInstanceInputUrl);
    expect(state.instanceUrl, isNot(contains('/invite')));
    expect(container.read(pendingInviteCodeProvider), 'abc');
  });

  test('an official Fluxer invite is refused and stores no code', () async {
    final ProviderContainer container = await _container();

    final bool connected = await _connect(
      container,
      'https://fluxer.app/invite/abc',
    );

    final InstanceSelectorState state = container
        .read(instanceSelectorProvider)
        .requireValue;
    expect(connected, isFalse);
    expect(
      state.discoveryFailureReason,
      InstanceDiscoveryFailureReason.officialFluxerInstance,
    );
    expect(state.instanceUrl, isNot(contains('/invite')));
    expect(container.read(pendingInviteCodeProvider), isNull);
  });

  test('a plain server address stores no code', () async {
    final ProviderContainer container = await _container();

    final bool connected = await _connect(
      container,
      InstanceConstants.defaultInstanceInputUrl,
    );

    expect(connected, isTrue);
    expect(container.read(pendingInviteCodeProvider), isNull);
  });

  test('a plain address after a pasted invite drops that invite', () async {
    final ProviderContainer container = await _container();
    await _connect(container, '65.109.219.246:8443/invite/abc');
    expect(container.read(pendingInviteCodeProvider), 'abc');

    await _connect(container, InstanceConstants.defaultInstanceInputUrl);

    expect(container.read(pendingInviteCodeProvider), isNull);
  });

  test('a plain address keeps an invite stored by a deep link', () async {
    final ProviderContainer container = await _container();
    container.read(pendingInviteCodeProvider.notifier).store('fromlink');

    await _connect(container, InstanceConstants.defaultInstanceInputUrl);

    expect(container.read(pendingInviteCodeProvider), 'fromlink');
  });
}
