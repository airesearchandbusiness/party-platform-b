import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/domain/tts_notification_mode.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/tts/fluxer_tts_provider.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/triage/speech_quiet_binding.dart';
import 'package:fluxer_dart/export.dart';

import '../../helpers/synced_preferences_test_helpers.dart';
import 'support/triage_test_support.dart';

class _Speech extends FluxerTtsService {
  final List<String> calls = <String>[];

  @override
  FluxerTtsSpeakingState build() => const FluxerTtsSpeakingState();

  @override
  Future<void> stop() async => calls.add('stop');

  @override
  void clearWaiting() => calls.add('clear');
}

class _Streamer extends StreamerMode {
  @override
  StreamerModeState build() => const StreamerModeState(autoEnable: false);

  void turnOn() => state = state.copyWith(manualEnabled: true);
}

class _Notifications extends NotificationPreferences {
  @override
  NotificationPreferencesState build() => const NotificationPreferencesState(
    ttsNotificationMode: TtsNotificationMode.directMessagesAndMentions,
  );

  void turnOff() =>
      state = state.copyWith(ttsNotificationMode: TtsNotificationMode.never);
}

class _Dnd extends Notifier<bool> {
  @override
  bool build() => false;

  void turnOn() => state = true;
}

final NotifierProvider<_Dnd, bool> _dndProvider = NotifierProvider<_Dnd, bool>(
  _Dnd.new,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Speech speech;
  late ProviderContainer container;

  setUp(() async {
    speech = _Speech();
    container = await startTriageContainer(
      overrides: <Override>[
        fluxerTtsServiceProvider.overrideWith(() => speech),
        streamerModeProvider.overrideWith(_Streamer.new),
        notificationPreferencesProvider.overrideWith(_Notifications.new),
        userSettingsStatusProvider.overrideWith(
          (Ref ref) => UserSettingsResponse.fromJson(<String, Object?>{
            ...jsonDecode(
                  jsonEncode(testUserSettingsWithSyncedBlob('').toJson()),
                )
                as Map<String, Object?>,
            'status': ref.watch(_dndProvider) ? 'dnd' : 'online',
          }),
        ),
      ],
    );
    container.read(currentUserIdProvider.notifier).set(kTriageTestUid);
    fakeVoice(container).connect('voice-1');
    container
      ..read(fluxerTtsBindingProvider)
      ..listen<void>(partySpeechQuietBindingProvider, (_, _) {});
    await container.pump();
  });

  test('is a shell binding and does nothing by itself', () {
    expect(partyShellBindings, contains(partySpeechQuietBindingProvider));
    expect(speech.calls, isEmpty);
  });

  test('turning Do Not Disturb on stops speech', () async {
    container.read(_dndProvider.notifier).turnOn();
    await container.pump();
    expect(speech.calls, <String>['stop']);
  });

  test('streamer mode muting sounds stops speech', () async {
    (container.read(streamerModeProvider.notifier) as _Streamer).turnOn();
    await container.pump();
    expect(speech.calls, <String>['stop']);
  });

  test('switching account stops speech', () async {
    container.read(currentUserIdProvider.notifier).set('someone-else');
    await container.pump();
    expect(speech.calls, <String>['stop']);
  });

  test('leaving voice clears what waits; a reconnect does not', () async {
    fakeVoice(container).recover('voice-1');
    await container.pump();
    fakeVoice(container).recoverConnectingRoom('voice-1');
    await container.pump();
    fakeVoice(container).connect('voice-1');
    await container.pump();
    expect(speech.calls, isEmpty);
    fakeVoice(container).disconnect();
    await container.pump();
    expect(speech.calls, <String>['clear']);
  });

  test('turning narration off clears what waits', () async {
    (container.read(notificationPreferencesProvider.notifier) as _Notifications)
        .turnOff();
    await container.pump();
    expect(speech.calls, <String>['clear']);
  });
}
