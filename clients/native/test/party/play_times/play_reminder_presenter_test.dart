import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/push/notification/path_resolver.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/party/play_times/play_reminder.dart';
import 'package:fluxer_app/party/play_times/play_reminder_presenter.dart';
import 'package:fluxer_app/party/play_times/play_time_zone.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import '../desktop_toasts/support/fake_windows_notifications.dart';
import '../support/recording_fluxer_sfx.dart';
import 'support/play_times_support.dart';

final FakeWindowsNotifications _plugin = FakeWindowsNotifications();

/// Tonight, 21:00 in Berlin.
final int _target = unixOf(2026, 7, 15, 19);

void main() {
  late RecordingFluxerSfx sfx;
  late List<String> opened;
  late ProviderContainer container;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    FlutterLocalNotificationsPlatform.instance = _plugin;
    await initializeDateFormatting();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    _plugin.reset();
    sfx = RecordingFluxerSfx();
    opened = <String>[];
    container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        instanceRuntimeConfigOverride(),
        currentUserIdProvider.overrideWithValue('me'),
        fluxerSfxProvider.overrideWithValue(sfx),
        playTimeOffsetProvider.overrideWithValue(berlinOffset),
        use12HourTimeFormatProvider.overrideWithValue(false),
        playReminderOpenPathProvider.overrideWithValue(opened.add),
      ],
    );
    addTearDown(container.dispose);
    await container.read(localSettingsStoreProvider).load();
  });
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  PlayReminderPresenter presenter() =>
      container.read(playReminderPresenterProvider);

  Future<FakeShown> notify(
    List<PlayReminder> due, {
    bool redacted = false,
  }) async {
    expect(
      await presenter().notify(due, nowUnix: _target - 600, redacted: redacted),
      isTrue,
    );
    return _plugin.shown.single;
  }

  Map<String, String> payloadOf(FakeShown shown) =>
      (jsonDecode(shown.payload!) as Map<String, Object?>)
          .cast<String, String>();

  test('one silent notification that leads to the message', () async {
    final PlayReminder reminder = testReminder(targetUnix: _target);
    final FakeShown shown = await notify(<PlayReminder>[reminder]);
    expect(shown.id, playReminderNotificationId(<PlayReminder>[reminder]));
    expect(shown.title, 'Starts in 10 min');
    expect(shown.body, '21:00 · #raids');
    expect(shown.details!.audio!.isSilent, isTrue);
    final Map<String, String> payload = payloadOf(shown);
    expect(payload['target_user_id'], 'me');
    expect(resolvePushNotificationPath(payload), '/channels/g1/c1/m1');

    await presenter().cancel(shown.id);
    expect(_plugin.cancelled, <int>[shown.id]);
  });

  test('a direct message leads to the conversation', () async {
    final FakeShown shown = await notify(<PlayReminder>[
      testReminder(targetUnix: _target, guildId: null, channelLabel: 'Alex'),
    ]);
    expect(
      resolvePushNotificationPath(payloadOf(shown)),
      '/channels/@me/c1/m1',
    );
  });

  test('names nobody when redacted, or hiding personal information', () async {
    final PlayReminder reminder = testReminder(targetUnix: _target);
    final FakeShown redacted = await notify(<PlayReminder>[
      reminder,
    ], redacted: true);
    expect(redacted.body, '21:00');

    _plugin.reset();
    await container
        .read(streamerModeProvider.notifier)
        .setManualEnabled(value: true);
    expect((await notify(<PlayReminder>[reminder])).body, '21:00');
    presenter().showInApp(<PlayReminder>[reminder], nowUnix: _target);
    expect(container.read(toastProvider).last.toast.message, 'Starting now');
  });

  test('several share one notification', () async {
    final FakeShown shown = await notify(<PlayReminder>[
      testReminder(targetUnix: _target),
      testReminder(targetUnix: _target, messageId: 'm2'),
      testReminder(
        targetUnix: _target + 300,
        messageId: 'm3',
        channelLabel: '#late',
      ),
    ]);
    expect(shown.title, '3 sessions start soon');
    expect(shown.body, '21:00 · #raids\n21:05 · #late');
    expect(resolvePushNotificationPath(payloadOf(shown)), endsWith('/m1'));
  });

  test('inside Party it opens the message, without a sound', () async {
    presenter().showInApp(<PlayReminder>[
      testReminder(targetUnix: _target),
    ], nowUnix: _target - 120);
    final FluxerToast toast = container.read(toastProvider).last.toast;
    expect(toast.message, 'Starts in 2 min · #raids');
    expect(toast.duration, kPlayReminderToastDuration);
    toast.action!.onPressed();
    expect(opened, <String>['/channels/g1/c1/m1']);
    expect(sfx.played, isEmpty);
    expect(_plugin.shown, isEmpty);

    presenter().showMissed(<PlayReminder>[
      testReminder(targetUnix: _target, guildId: null, messageId: 'm7'),
      testReminder(targetUnix: _target + 60, messageId: 'm8'),
    ]);
    // It replaces the line on screen once that has faded out.
    await Future<void>.delayed(
      fluxerToastAnimationDuration + const Duration(milliseconds: 50),
    );
    final FluxerToast missed = container.read(toastProvider).last.toast;
    expect(missed.message, 'You missed 2 reminders');
    expect(missed.action!.label, testL10n.partyReminderShowMessage);
    missed.action!.onPressed();
    expect(opened.last, '/channels/@me/c1/m7', reason: 'the earliest');
  });

  test('the sound is the mention sound', () async {
    presenter().playSound();
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect(sfx.oneShots, <FluxerSfxClip>[FluxerSfxClip.mention]);
  });
}
