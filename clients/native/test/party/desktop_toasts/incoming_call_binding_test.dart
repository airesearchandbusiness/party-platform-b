import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/pending_incoming_voice_calls_provider.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/desktop_toasts/incoming_call_binding.dart';
import 'package:fluxer_app/party/desktop_toasts/incoming_call_policy.dart';
import 'package:fluxer_app/party/desktop_toasts/taskbar_attention.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/test_l10n.dart';
import '../support/recording_fluxer_sfx.dart';
import 'support/fake_window_attention.dart';
import 'support/fake_windows_notifications.dart';

class _Pending extends Notifier<List<String>> {
  @override
  List<String> build() => const <String>[];

  // A test drives it like the app's own events; a setter would read as
  // configuration.
  // ignore: use_setters_to_change_properties
  void set(List<String> ids) => state = ids;
}

final NotifierProvider<_Pending, List<String>> _pendingProvider =
    NotifierProvider<_Pending, List<String>>(_Pending.new);

/// What the notification buttons did.
class _Actions {
  int reveals = 0;
  final List<String> answered = <String>[];
  final List<String> declined = <String>[];

  PartyCallToastActions get actions => PartyCallToastActions(
    reveal: () => reveals++,
    answer: (String id) async => answered.add(id),
    decline: (String id) async => declined.add(id),
  );
}

final FakeWindowsNotifications _plugin = FakeWindowsNotifications();

typedef _Harness = ({
  ProviderContainer container,
  FakeTaskbar taskbar,
  _Actions actions,
});

Future<_Harness> _start({
  bool streamer = false,
  bool streamerNotifications = true,
  List<Override> overrides = const <Override>[],
}) async {
  final FluxerDatabase db = FluxerDatabase.forTesting(NativeDatabase.memory());
  final FakeTaskbar taskbar = FakeTaskbar();
  final _Actions actions = _Actions();
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      fluxerDatabaseProvider.overrideWithValue(db),
      instanceRuntimeConfigOverride(),
      pendingIncomingVoiceChannelIdsProvider.overrideWith(
        (Ref ref) => ref.watch(_pendingProvider),
      ),
      windowAttentionProvider.overrideWith(FakeWindowAttention.new),
      taskbar.override,
      partyCallerNameProvider.overrideWithValue((String id) => 'Alex'),
      partyCallToastActionsProvider.overrideWithValue(actions.actions),
      ...overrides,
    ],
  );
  addTearDown(() async {
    container.dispose();
    await db.close();
  });
  await container.read(localSettingsStoreProvider).load();
  if (streamer) {
    final StreamerMode notifier = container.read(streamerModeProvider.notifier);
    await notifier.setManualEnabled(value: true);
    await notifier.setDisableNotifications(value: streamerNotifications);
  }
  return (container: container, taskbar: taskbar, actions: actions);
}

Future<void> _settle() async {
  for (int i = 0; i < 20; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

/// Starts the call alerts as the signed-in shell does.
void _startAlerts(ProviderContainer container) =>
    container.listen(partyCallAlertsShellBindingProvider, (_, _) {});

void _ring(ProviderContainer container, List<String> ids) =>
    container.read(_pendingProvider.notifier).set(ids);

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    FlutterLocalNotificationsPlatform.instance = _plugin;
  });
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    _plugin.reset();
  });
  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
  });

  group('call notification binding', () {
    test('a call behind a game shows a silent call notification', () async {
      final _Harness h = await _start();
      _startAlerts(h.container);
      _ring(h.container, <String>['dm1']);
      await _settle();

      final FakeShown toast = _plugin.shown.single;
      expect(toast.id, partyCallToastId('dm1'));
      expect(toast.title, 'Alex');
      expect(toast.details?.scenario, WindowsNotificationScenario.incomingCall);
      // Party loops its own ring; the notification must not add a second.
      expect(toast.details?.audio?.isSilent, isTrue);
      expect(
        toast.details?.actions.map((WindowsAction a) => a.arguments),
        <String>['party_call_answer:dm1', 'party_call_decline:dm1'],
      );
      expect(
        toast.details?.actions.map((WindowsAction a) => a.content),
        // The same words as the in-window call card.
        <String>[
          testL10n.incomingVoiceCallAccept,
          testL10n.incomingVoiceCallDecline,
        ],
      );
      expect(h.taskbar.calls.single.flags, kFlashwTray);
      expect(h.taskbar.calls.single.count, kPartyCallFlashCount);
    });

    test('nothing while Party is focused', () async {
      final _Harness h = await _start();
      _startAlerts(h.container);
      fakeAttention(h.container).set(WindowAttention.focused);
      _ring(h.container, <String>['dm1']);
      await _settle();

      expect(_plugin.shown, isEmpty);
      expect(h.taskbar.calls, isEmpty);
    });

    test('cancelled, and the flash stopped, when the ring stops', () async {
      final _Harness h = await _start();
      _startAlerts(h.container);
      _ring(h.container, <String>['dm1']);
      await _settle();
      expect(_plugin.live, <int>{partyCallToastId('dm1')});

      _ring(h.container, const <String>[]);
      await _settle();

      expect(_plugin.cancelled, <int>[partyCallToastId('dm1')]);
      expect(_plugin.live, isEmpty);
      expect(h.taskbar.calls.last.flags, kFlashwStop);
    });

    test('looking at Party clears the notification and the flash', () async {
      final _Harness h = await _start();
      _startAlerts(h.container);
      _ring(h.container, <String>['dm1']);
      await _settle();

      fakeAttention(h.container).set(WindowAttention.focused);
      await _settle();

      expect(_plugin.live, isEmpty);
      expect(h.taskbar.calls.last.flags, kFlashwStop);
    });

    test('a call seen in Party is not alerted again on leaving', () async {
      final _Harness h = await _start();
      _startAlerts(h.container);
      _ring(h.container, <String>['dm1']);
      await _settle();
      fakeAttention(h.container).set(WindowAttention.focused);
      await _settle();
      fakeAttention(h.container).set(WindowAttention.hidden);
      await _settle();

      expect(_plugin.shown, hasLength(1));
      expect(_plugin.live, isEmpty);
      expect(
        h.taskbar.calls.where((FlashCall c) => c.flags == kFlashwTray),
        hasLength(1),
      );

      // A new call still alerts.
      _ring(h.container, <String>['dm1', 'dm2']);
      await _settle();
      expect(_plugin.shown.map((FakeShown s) => s.id), <int>[
        partyCallToastId('dm1'),
        partyCallToastId('dm2'),
      ]);
    });

    test('a call that rang while focused is not alerted on leaving', () async {
      final _Harness h = await _start();
      _startAlerts(h.container);
      fakeAttention(h.container).set(WindowAttention.focused);
      _ring(h.container, <String>['dm1']);
      await _settle();
      fakeAttention(h.container).set(WindowAttention.visibleUnfocused);
      await _settle();

      expect(_plugin.shown, isEmpty);
      expect(h.taskbar.calls, isEmpty);
    });

    test('streamer mode hiding notifications flashes only', () async {
      final _Harness h = await _start(streamer: true);
      _startAlerts(h.container);
      _ring(h.container, <String>['dm1']);
      await _settle();

      expect(_plugin.shown, isEmpty);
      expect(h.taskbar.calls.single.flags, kFlashwTray);
    });

    test('hidden personal information keeps the caller off it', () async {
      final _Harness h = await _start(
        streamer: true,
        streamerNotifications: false,
      );
      _startAlerts(h.container);
      _ring(h.container, <String>['dm1']);
      await _settle();

      expect(_plugin.shown.single.title, testL10n.incomingVoiceCallLabel);
      expect(_plugin.shown.single.body, isNot(contains('Alex')));
    });

    Future<_Harness> startNamedStreamer() async {
      final _Harness h = await _start(
        streamer: true,
        streamerNotifications: false,
      );
      await h.container
          .read(streamerModeProvider.notifier)
          .setHidePersonalInformation(value: false);
      return h;
    }

    test('hiding personal information mid-ring redacts it in place', () async {
      final _Harness h = await startNamedStreamer();
      _startAlerts(h.container);
      _ring(h.container, <String>['dm1']);
      await _settle();
      expect(_plugin.shown.single.title, 'Alex');

      // As OBS detection or the switch outside Party's window would.
      await h.container
          .read(streamerModeProvider.notifier)
          .setHidePersonalInformation(value: true);
      await _settle();

      expect(_plugin.shown, hasLength(2));
      final FakeShown again = _plugin.shown.last;
      expect(again.id, partyCallToastId('dm1'));
      expect(again.title, testL10n.incomingVoiceCallLabel);
      expect(again.body, isNot(contains('Alex')));
      // Replaced under the same id; a cancel could race the new one away.
      expect(_plugin.cancelled, isEmpty);
      expect(_plugin.live, <int>{partyCallToastId('dm1')});

      // Turning it back off does not name the caller again.
      await h.container
          .read(streamerModeProvider.notifier)
          .setHidePersonalInformation(value: false);
      await _settle();
      expect(_plugin.shown, hasLength(2));
    });

    test('hiding turned on while the notification shows is caught', () async {
      final _Harness h = await startNamedStreamer();
      _startAlerts(h.container);
      final Completer<void> hold = Completer<void>();
      _plugin.holdShows = hold;
      _ring(h.container, <String>['dm1']);
      await _settle();
      // The named show is still in flight when hiding turns on.
      await h.container
          .read(streamerModeProvider.notifier)
          .setHidePersonalInformation(value: true);
      await _settle();
      hold.complete();
      await _settle();

      expect(_plugin.shown.first.title, 'Alex');
      expect(_plugin.shown.last.id, partyCallToastId('dm1'));
      expect(_plugin.shown.last.title, testL10n.incomingVoiceCallLabel);
      expect(_plugin.live, <int>{partyCallToastId('dm1')});
    });

    test('a failed redacted re-show takes the named one down', () async {
      final _Harness h = await startNamedStreamer();
      _startAlerts(h.container);
      _ring(h.container, <String>['dm1']);
      await _settle();

      _plugin.failShows = true;
      await h.container
          .read(streamerModeProvider.notifier)
          .setHidePersonalInformation(value: true);
      await _settle();

      expect(_plugin.live, isEmpty);
      expect(
        h.container.read(partyIncomingCallToastBindingProvider).toasted,
        isEmpty,
      );
    });

    test('the switches turn the notification and the flash off', () async {
      final _Harness h = await _start();
      h.container
        ..read(partySettingProvider(kPartyCallToastEnabled).notifier).set(false)
        ..read(partySettingProvider(kPartyCallFlashEnabled).notifier).set(false)
        ..listen(partyCallAlertsShellBindingProvider, (_, _) {});
      _ring(h.container, <String>['dm1']);
      await _settle();

      expect(_plugin.shown, isEmpty);
      expect(h.taskbar.calls, isEmpty);
    });

    test('nothing off Windows', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      final _Harness h = await _start();
      _startAlerts(h.container);
      _ring(h.container, <String>['dm1']);
      await _settle();

      expect(_plugin.shown, isEmpty);
      expect(h.taskbar.calls, isEmpty);
    });
  });

  group('notification responses', () {
    test('a call action never reaches the tap handler', () async {
      final _Harness h = await _start();
      _startAlerts(h.container);
      final List<String?> taps = <String?>[];
      await LocalPushNotifications().ensureInitialized(
        onNotificationTap: taps.add,
      );
      _ring(h.container, <String>['dm1']);
      await _settle();

      void respond(String arguments) => _plugin.onResponse!(
        NotificationResponse(
          notificationResponseType:
              NotificationResponseType.selectedNotificationAction,
          actionId: arguments,
          payload: arguments,
        ),
      );

      respond('party_call_answer:dm1');
      respond('party_call_decline:dm1');
      respond('party_call_open:dm1');
      await _settle();

      expect(taps, isEmpty);
      expect(h.actions.answered, <String>['dm1']);
      expect(h.actions.declined, <String>['dm1']);
      // Answer reveals the window first; a click on the body reveals it.
      expect(h.actions.reveals, 2);

      // An ordinary message notification still routes to the tap handler.
      respond('{"channel_id":"c1"}');
      expect(taps, <String?>['{"channel_id":"c1"}']);
    });

    test('a button for a call that stopped ringing does nothing', () async {
      final _Harness h = await _start();
      _startAlerts(h.container);
      await LocalPushNotifications().ensureInitialized();
      _plugin.onResponse!(
        const NotificationResponse(
          notificationResponseType:
              NotificationResponseType.selectedNotificationAction,
          actionId: 'party_call_decline:gone',
          payload: 'party_call_decline:gone',
        ),
      );
      await _settle();
      expect(h.actions.declined, isEmpty);
    });
  });

  group('ring guard', () {
    Future<RecordingFluxerSfx> ringWith(
      _Harness h, {
      required bool ringInStreamerMode,
      WindowAttention attention = WindowAttention.hidden,
    }) async {
      h.container
          .read(partySettingProvider(kPartyRingInStreamerMode).notifier)
          .set(ringInStreamerMode);
      fakeAttention(h.container).set(attention);
      final RecordingFluxerSfx sfx =
          h.container.read(fluxerSfxProvider) as RecordingFluxerSfx;
      // As the app does: the shell keeps the alerts running, and session
      // startup reads the ring binding.
      _startAlerts(h.container);
      h.container.read(fluxerSfxIncomingRingBindingProvider);
      _ring(h.container, <String>['dm1']);
      await _settle();
      return sfx;
    }

    List<FluxerSfxClip> loops(RecordingFluxerSfx sfx) => <FluxerSfxClip>[
      for (final RecordedSfx entry in sfx.played)
        if (entry.kind == RecordingFluxerSfx.loop) entry.clip,
    ];

    Future<_Harness> startStreamer({bool streamerNotifications = false}) =>
        _start(
          streamer: true,
          streamerNotifications: streamerNotifications,
          overrides: <Override>[
            fluxerSfxProvider.overrideWithValue(RecordingFluxerSfx()),
          ],
        );

    test('streamer sounds off with the switch on keeps the ring', () async {
      final _Harness h = await startStreamer();
      final RecordingFluxerSfx sfx = await ringWith(
        h,
        ringInStreamerMode: true,
      );
      expect(_plugin.shown, hasLength(1));
      expect(loops(sfx), <FluxerSfxClip>[FluxerSfxClip.incomingRing]);
    });

    test('switch off with a visible flash skips it', () async {
      final _Harness h = await startStreamer();
      final RecordingFluxerSfx sfx = await ringWith(
        h,
        ringInStreamerMode: false,
      );
      expect(_plugin.shown, hasLength(1));
      expect(loops(sfx), isEmpty);
    });

    test('switch off with no visual (focused) keeps it', () async {
      final _Harness h = await startStreamer();
      final RecordingFluxerSfx sfx = await ringWith(
        h,
        ringInStreamerMode: false,
        attention: WindowAttention.focused,
      );
      expect(_plugin.shown, isEmpty);
      expect(loops(sfx), <FluxerSfxClip>[FluxerSfxClip.incomingRing]);
    });

    test('switch off rings when nothing could be shown', () async {
      final _Harness h = await startStreamer();
      h.container
          .read(partySettingProvider(kPartyCallFlashEnabled).notifier)
          .set(false);
      _plugin.failShows = true;
      final RecordingFluxerSfx sfx = await ringWith(
        h,
        ringInStreamerMode: false,
      );
      expect(_plugin.shown, isEmpty);
      expect(loops(sfx), <FluxerSfxClip>[FluxerSfxClip.incomingRing]);
    });

    test('switch off, hidden to the tray: the ring starts', () async {
      final _Harness h = await startStreamer(streamerNotifications: true);
      h.taskbar.visible = false;
      final RecordingFluxerSfx sfx = await ringWith(
        h,
        ringInStreamerMode: false,
      );
      expect(_plugin.shown, isEmpty);
      expect(h.taskbar.calls, isEmpty);
      expect(loops(sfx), <FluxerSfxClip>[FluxerSfxClip.incomingRing]);
    });

    test(
      'switch off, a full-screen game hides the flash: the ring starts',
      () async {
        final _Harness h = await startStreamer();
        h.taskbar.obscured = true;
        final RecordingFluxerSfx sfx = await ringWith(
          h,
          ringInStreamerMode: false,
        );
        // The flash still runs for when the player alt-tabs, but it does not
        // count as seen, so the call is not left silent and invisible.
        expect(h.taskbar.calls, isNotEmpty);
        expect(h.container.read(partyIncomingRingAllowedProvider), isTrue);
        expect(loops(sfx), <FluxerSfxClip>[FluxerSfxClip.incomingRing]);
      },
    );

    test('switch off, a notification alone does not silence it', () async {
      final _Harness h = await startStreamer();
      h.container
          .read(partySettingProvider(kPartyCallFlashEnabled).notifier)
          .set(false);
      final RecordingFluxerSfx sfx = await ringWith(
        h,
        ringInStreamerMode: false,
      );
      expect(_plugin.shown, hasLength(1));
      expect(loops(sfx), <FluxerSfxClip>[FluxerSfxClip.incomingRing]);
    });

    test('switch off: looking at Party does not start the ring', () async {
      final _Harness h = await startStreamer();
      final RecordingFluxerSfx sfx = await ringWith(
        h,
        ringInStreamerMode: false,
      );
      expect(loops(sfx), isEmpty);

      fakeAttention(h.container).set(WindowAttention.focused);
      await _settle();
      fakeAttention(h.container).set(WindowAttention.hidden);
      await _settle();
      expect(loops(sfx), isEmpty);
    });

    test('switch off: a call that rang while focused keeps ringing', () async {
      final _Harness h = await startStreamer();
      final RecordingFluxerSfx sfx = await ringWith(
        h,
        ringInStreamerMode: false,
        attention: WindowAttention.focused,
      );
      expect(loops(sfx), <FluxerSfxClip>[FluxerSfxClip.incomingRing]);

      fakeAttention(h.container).set(WindowAttention.hidden);
      await _settle();
      expect(sfx.stopLoopCount, 0);
      expect(loops(sfx), hasLength(1));
      expect(h.taskbar.calls, isEmpty);
    });

    test('without streamer mode the switch changes nothing', () async {
      final _Harness h = await _start(
        overrides: <Override>[
          fluxerSfxProvider.overrideWithValue(RecordingFluxerSfx()),
        ],
      );
      final RecordingFluxerSfx sfx = await ringWith(
        h,
        ringInStreamerMode: false,
      );
      expect(_plugin.shown, hasLength(1));
      expect(loops(sfx), <FluxerSfxClip>[FluxerSfxClip.incomingRing]);
    });
  });
}
