// The real snapshot over a pretend app: what the check says while its first
// readings are on their way, and once they are in.

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/shell/providers/nagbar/push_notification_permission_status_provider.dart';
import 'package:fluxer_app/party/match_check/match_check_controller.dart';
import 'package:fluxer_app/party/match_check/match_check_inputs.dart';
import 'package:fluxer_app/party/match_check/match_check_model.dart';
import 'package:fluxer_app/party/voice_state/self_audio_intent_provider.dart';

import '../../helpers/core_test_provider_overrides.dart';
import 'support/match_check_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('waits for the first readings, then says what they say', (
    WidgetTester tester,
  ) async {
    final MatchCheckFakes fakes = MatchCheckFakes();
    final Completer<MicPermissionReading> microphone =
        Completer<MicPermissionReading>();
    final Completer<bool> notifications = Completer<bool>();
    final Completer<void> devices = fakes.devices.hold = Completer<void>();
    fakes.readPermission = () => microphone.future;
    final NotifierProvider<TestValue<SelfAudioState>, SelfAudioState> self =
        testValue<SelfAudioState>(const SelfAudioState(muted: true));
    final ProviderContainer container = ProviderContainer(
      overrides: mergeProviderOverrides([
        ...coreTestProviderOverrides(),
        ...fakes.overrides,
        matchCheckPlatformProvider.overrideWithValue(TargetPlatform.android),
        matchCheckGatewayStateProvider.overrideWithBuild(
          (Ref ref, MatchCheckGatewayState _) => null,
        ),
        selfAudioStateProvider.overrideWith((Ref ref) => ref.watch(self)),
        pushNotificationPermissionGrantedProvider.overrideWith(
          (Ref ref) => notifications.future,
        ),
        pushNotificationRequiresSystemSettingsProvider.overrideWith(
          (Ref ref) => Future<bool>.value(false),
        ),
      ]),
    );
    addTearDown(container.dispose);
    container.listen(matchCheckRowsProvider, (_, _) {});
    MatchCheckRow row(MatchCheckRowId id) => container
        .read(matchCheckRowsProvider)
        .singleWhere((MatchCheckRow row) => row.id == id);

    unawaited(container.read(matchCheckControllerProvider.notifier).open());
    await tester.pump();
    expect(row(MatchCheckRowId.microphone).reason, MatchCheckReason.checking);
    expect(
      row(MatchCheckRowId.notifications).reason,
      MatchCheckReason.checking,
    );
    microphone.complete(MicPermissionReading.granted);
    await tester.pump();
    expect(
      row(MatchCheckRowId.microphone).reason,
      MatchCheckReason.checking,
      reason: 'the device list is still missing',
    );
    devices.complete();
    notifications.complete(true);
    await tester.pump();
    await tester.pump();
    expect(row(MatchCheckRowId.microphone).reason, MatchCheckReason.micReady);
    expect(
      row(MatchCheckRowId.notifications).reason,
      MatchCheckReason.notificationsOn,
    );

    // An unmute that the server answers in time never shows "Can't tell".
    container.read(self.notifier).value = const SelfAudioState(pending: true);
    await tester.pump();
    expect(row(MatchCheckRowId.selfAudio).reason, MatchCheckReason.selfMuted);
    container.read(self.notifier).value = const SelfAudioState();
    await tester.pump();
    expect(row(MatchCheckRowId.selfAudio).reason, MatchCheckReason.selfClear);
  });
}
