import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_binding.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_directory.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_join.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_presenter.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_settings.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_tracker.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_dart/export.dart' show UserSettingsResponse;
import 'package:fluxer_dart/gateway.dart';

import '../../../helpers/instance_runtime_config_override.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';
import '../../desktop_toasts/support/fake_window_attention.dart';
import '../../quiet_status/quiet_status_test_support.dart'
    show quietTestSettings;
import '../../voice_rejoin/support/rejoin_fakes.dart'
    show FakeGatewayReady, FakeVoiceSession;

const String kSelf = 'me';
const String kAda = 'ada';
const String kSam = 'sam';
const String kStranger = 'zed';
const String kGuildId = 'g1';
const String kSquadId = 'vc-squad';
const String kOtherId = 'vc-other';

const SquadWatchedPerson kAdaPerson = SquadWatchedPerson(
  userId: kAda,
  name: 'Ada',
);
const SquadWatchedPerson kSamPerson = SquadWatchedPerson(
  userId: kSam,
  name: 'Sam',
);
const SquadWatchedChannel kSquadChannel = SquadWatchedChannel(
  guildId: kGuildId,
  channelId: kSquadId,
  name: 'squad',
  guildName: 'Night Raid',
);

const SquadWatchList kFriendsWatch = SquadWatchList(
  people: <SquadWatchedPerson>[kAdaPerson, kSamPerson],
);

VoiceState voiceState(
  String userId, {
  String? channelId = kSquadId,
  String? guildId = kGuildId,
  String? connectionId,
}) => VoiceState(
  userId: userId,
  guildId: guildId,
  channelId: channelId,
  connectionId: connectionId ?? 'conn-$userId',
);

/// A timer that fires when the test says so.
class ManualTimer implements Timer {
  ManualTimer(this.duration, this._callback);

  final Duration duration;
  final void Function() _callback;
  bool cancelled = false;
  bool fired = false;

  @override
  bool get isActive => !cancelled && !fired;

  @override
  int get tick => fired ? 1 : 0;

  @override
  void cancel() => cancelled = true;

  void fire() {
    expect(isActive, isTrue, reason: 'fired a dead timer');
    fired = true;
    _callback();
  }
}

class FakeSquadDirectory implements SquadAlertDirectory {
  final List<SquadAlert> asked = <SquadAlert>[];

  /// When set, a lookup waits for it.
  Completer<void>? gate;

  /// People a lookup drops.
  final Set<String> dropped = <String>{};

  /// Bots this device knows; a lookup drops them too.
  final Set<String> bots = <String>{};

  @override
  Future<Set<String>> botsAmong(Set<String> userIds) async =>
      bots.intersection(userIds);

  /// Called during a lookup, before it answers.
  void Function()? during;

  @override
  Future<SquadAlertNames?> resolve(SquadAlert alert) async {
    asked.add(alert);
    await gate?.future;
    during?.call();
    final List<SquadAlertPerson> people = <SquadAlertPerson>[
      for (final String id in alert.userIds)
        if (!dropped.contains(id) && !bots.contains(id))
          (
            userId: id,
            name: '${id[0].toUpperCase()}${id.substring(1)}',
            storedName: '',
          ),
    ];
    return people.isEmpty
        ? null
        : SquadAlertNames(
            people: people,
            channelName: alert.channelId.replaceFirst('vc-', ''),
            guildName: 'Night Raid',
          );
  }
}

typedef InAppAlert = ({String message, void Function()? onJoin});

class FakeSquadPresenter implements SquadAlertPresenter {
  final List<SquadDesktopAlert> shown = <SquadDesktopAlert>[];
  final List<String> withdrawn = <String>[];
  final List<InAppAlert> inApp = <InAppAlert>[];
  int hides = 0;

  /// Channels with a notification on screen.
  final Set<String> live = <String>{};
  bool inAppLive = false;

  @override
  bool otherToastUp = false;
  bool succeed = true;

  /// When set, a show waits for it.
  Completer<void>? gate;

  int get calls => shown.length + withdrawn.length + inApp.length + hides;

  @override
  Future<bool> showDesktop(SquadDesktopAlert alert) async {
    shown.add(alert);
    await gate?.future;
    if (succeed) {
      live.add(alert.channelId);
    }
    return succeed;
  }

  @override
  void withdrawDesktop(String channelId) {
    withdrawn.add(channelId);
    live.remove(channelId);
  }

  @override
  void showInApp({
    required String message,
    required String joinLabel,
    void Function()? onJoin,
  }) {
    inApp.add((message: message, onJoin: onJoin));
    inAppLive = true;
  }

  @override
  void hideInApp() {
    hides++;
    inAppLive = false;
  }
}

class FakeStreamer extends StreamerMode {
  @override
  StreamerModeState build() => const StreamerModeState(autoEnable: false);

  // Reads like the event it stands for.
  // ignore: use_setters_to_change_properties
  void set(StreamerModeState value) => state = value;
}

class FakeGameMode extends GameModeStateNotifier {
  @override
  GameModeState build() => const GameModeState();

  void set({required bool on}) => state = GameModeState(
    sources: on
        ? const <GameModeSource>{GameModeSource.manual}
        : const <GameModeSource>{},
  );
}

class FakeNotificationPreferences extends NotificationPreferences {
  FakeNotificationPreferences({required this.on});

  final bool on;

  @override
  NotificationPreferencesState build() =>
      NotificationPreferencesState(notificationsEnabled: on);
}

/// The people the player blocked.
class BlockedSource extends Notifier<Set<String>> {
  @override
  Set<String> build() => const <String>{};

  // Reads like the event it stands for.
  // ignore: use_setters_to_change_properties
  void set(Set<String> value) => state = value;
}

final NotifierProvider<BlockedSource, Set<String>> _blockedSource =
    NotifierProvider<BlockedSource, Set<String>>(BlockedSource.new);

/// The user settings the status provider reports.
class StatusSource extends Notifier<UserSettingsResponse?> {
  @override
  UserSettingsResponse? build() => null;

  void set(String status) => state = quietTestSettings(status: status);
}

/// The squad alert binding with everything around it faked, and the account's
/// real watch list, voice map and settings.
class SquadHarness {
  SquadHarness({
    SquadWatchList watch = kFriendsWatch,
    PartySettingsPlatform platform = PartySettingsPlatform.desktop,
    bool ready = true,
    this.linkState = GatewayState.connected,
    bool enabled = true,
    bool notificationsOn = true,
    List<VoiceState> voice = const <VoiceState>[],
    List<Override> extra = const <Override>[],
  }) {
    debugPartySettingsPlatformOverride = platform;
    addTearDown(() => debugPartySettingsPlatformOverride = null);
    final NotifierProvider<StatusSource, UserSettingsResponse?> status =
        NotifierProvider<StatusSource, UserSettingsResponse?>(StatusSource.new);
    _status = status;
    container = ProviderContainer(
      retry: (_, _) => null,
      overrides: <Override>[
        instanceRuntimeConfigOverride(),
        appLocalizationsProvider.overrideWithValue(testL10n),
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        gatewayReadyProvider.overrideWith(
          () => FakeGatewayReady(initial: ready),
        ),
        voiceSessionProvider.overrideWith(() => session),
        streamerModeProvider.overrideWith(FakeStreamer.new),
        gameModeStateProvider.overrideWith(FakeGameMode.new),
        windowAttentionProvider.overrideWith(FakeWindowAttention.new),
        notificationPreferencesProvider.overrideWith(
          () => FakeNotificationPreferences(on: notificationsOn),
        ),
        userSettingsStatusProvider.overrideWith((Ref ref) => ref.watch(status)),
        blockedUserIdsProvider.overrideWith(
          (Ref ref) => ref.watch(_blockedSource),
        ),
        squadAlertClockProvider.overrideWithValue(() => now),
        squadAlertTimerFactoryProvider.overrideWithValue((
          Duration duration,
          void Function() callback,
        ) {
          final ManualTimer timer = ManualTimer(duration, callback);
          timers.add(timer);
          return timer;
        }),
        squadGatewayLinkProvider.overrideWithValue(
          SquadGatewayLink(
            readState: () => linkState,
            stateChanges: linkChanges.stream,
          ),
        ),
        squadAlertDirectoryProvider.overrideWithValue(directory),
        squadAlertPresenterProvider.overrideWithValue(presenter),
        squadJoinActionProvider.overrideWithValue(({
          required String guildId,
          required String channelId,
        }) async {
          joins.add(channelId);
        }),
        ...extra,
      ],
    );
    addTearDown(() async {
      dispose();
      await linkChanges.close();
    });
    signIn(kSelf);
    watchAll(watch);
    if (!enabled) {
      set(kSquadAlertsEnabled, value: false);
    }
    if (voice.isNotEmpty) {
      voiceMap.updateBulk(voice);
    }
  }

  late final ProviderContainer container;
  late final NotifierProvider<StatusSource, UserSettingsResponse?> _status;
  final FakeVoiceSession session = FakeVoiceSession();
  final FakeSquadDirectory directory = FakeSquadDirectory();
  final FakeSquadPresenter presenter = FakeSquadPresenter();
  final StreamController<GatewayState> linkChanges =
      StreamController<GatewayState>.broadcast(sync: true);
  final List<ManualTimer> timers = <ManualTimer>[];
  final List<String> joins = <String>[];
  GatewayState linkState;
  DateTime now = DateTime.utc(2026, 1, 1, 20);
  bool _disposed = false;

  VoiceStatesMap get voiceMap =>
      container.read(voiceStatesMapProvider(kSelf).notifier);

  Iterable<ManualTimer> get activeTimers =>
      timers.where((ManualTimer t) => t.isActive);

  FakeStreamer get streamer =>
      container.read(streamerModeProvider.notifier) as FakeStreamer;

  void signIn(String userId) =>
      container.read(currentUserIdProvider.notifier).set(userId);

  void signOut() => container.invalidate(currentUserIdProvider);

  void watchAll(SquadWatchList watch) {
    final SquadWatchListNotifier notifier = container.read(
      squadWatchListProvider.notifier,
    );
    for (final SquadWatchedPerson p in watch.people) {
      expect(notifier.edit(SquadWatchAddPerson(p)), isNull);
    }
    for (final SquadWatchedChannel c in watch.channels) {
      expect(notifier.edit(SquadWatchAddChannel(c)), isNull);
    }
  }

  void edit(SquadWatchEdit edit) =>
      container.read(squadWatchListProvider.notifier).edit(edit);

  void set(PartySetting<bool> setting, {required bool value}) =>
      container.read(partySettingProvider(setting).notifier).set(value);

  Future<void> start() async {
    container.listen<void>(squadAlertBindingProvider, (_, _) {});
    await settle();
  }

  Future<void> settle() async {
    for (int i = 0; i < 12; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  void join(String userId, {String channelId = kSquadId}) =>
      voiceMap.update(voiceState(userId, channelId: channelId));

  void leave(String userId) =>
      voiceMap.update(voiceState(userId, channelId: null));

  void block(Set<String> userIds) =>
      container.read(_blockedSource.notifier).set(userIds);

  void gameMode({required bool on}) =>
      (container.read(gameModeStateProvider.notifier) as FakeGameMode).set(
        on: on,
      );

  void attention(WindowAttention value) => fakeAttention(container).set(value);

  void dnd({required bool on}) =>
      container.read(_status.notifier).set(on ? 'dnd' : 'online');

  /// The socket's state changes.
  void link(GatewayState state) {
    linkState = state;
    linkChanges.add(state);
  }

  void bumpSession() =>
      container.read(gatewaySessionRecoveryProvider.notifier).bump();

  /// READY as gateway_event_handler.dart handles it: both recoveries, the
  /// cleared map and the new states in one synchronous turn.
  void ready(List<VoiceState> states) {
    bumpSession();
    container.read(gatewayFullRecoveryProvider.notifier).bump();
    voiceMap
      ..clear()
      ..updateBulk(states);
  }

  /// Ends the gather window and lets the alert through.
  Future<void> gather() async {
    now = now.add(kSquadGatherWindow);
    activeTimers.single.fire();
    await settle();
  }

  void dispose() {
    if (!_disposed) {
      _disposed = true;
      container.dispose();
    }
  }
}
