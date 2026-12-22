// Watches who gets on voice and tells the player, once, when it is someone
// they asked about. Registered in lib/party/bindings/party_shell_bindings.dart,
// so it also runs while Party is hidden behind a game.
//
// The hard part is not to cry wolf. A reconnect, a restart and a server that
// loads late all make the voice list fill up at once, and none of that is
// anyone arriving. So arrivals only count while the connection is "live": from
// the microtask after READY or RESUMED has been handled in full, until the
// socket drops. Everything outside that becomes the new baseline.

import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_gaming_settings.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_directory.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_join.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_policy.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_presenter.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_settings.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_text.dart';
import 'package:fluxer_app/party/squad_alerts/squad_alert_tracker.dart';
import 'package:fluxer_app/party/squad_alerts/squad_presence.dart';
import 'package:fluxer_app/party/squad_alerts/squad_voice_snapshot_sink.dart';
import 'package:fluxer_app/party/squad_alerts/squad_watch_list.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/triage/triage_binding.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';
import 'package:fluxer_dart/gateway.dart';

/// The time, for the arrival rules and the age of a notification.
final Provider<DateTime Function()> squadAlertClockProvider =
    Provider<DateTime Function()>(
      (Ref ref) =>
          () => clock.now(),
      name: 'squadAlertClock',
    );

typedef SquadTimerFactory =
    Timer Function(Duration duration, void Function() callback);

/// Makes the gather timer.
final Provider<SquadTimerFactory> squadAlertTimerFactoryProvider =
    Provider<SquadTimerFactory>(
      (Ref ref) => Timer.new,
      name: 'squadAlertTimerFactory',
    );

/// The connection, as far as "is the voice list current" goes.
class SquadGatewayLink {
  const SquadGatewayLink({required this.readState, required this.stateChanges});

  final GatewayState Function() readState;
  final Stream<GatewayState> stateChanges;
}

/// The current connection; null when signed out, because
/// [gatewayConnectionProvider] throws without a token.
final Provider<SquadGatewayLink?> squadGatewayLinkProvider =
    Provider<SquadGatewayLink?>((Ref ref) {
      if (!ref.watch(gatewayHasAuthTokenProvider)) {
        return null;
      }
      final GatewayConnection connection = ref.watch(gatewayConnectionProvider);
      return SquadGatewayLink(
        readState: () => connection.state,
        stateChanges: connection.stateChanges,
      );
    }, name: 'squadGatewayLink');

/// Whether there is anything to watch for: the switch is on and the list is
/// not empty.
final Provider<bool> _squadAlertsWantedProvider = Provider<bool>(
  (Ref ref) =>
      ref.watch(partySettingProvider(kSquadAlertsEnabled)) &&
      ref.watch(
        squadWatchListProvider.select((SquadWatchList w) => !w.isEmpty),
      ),
  name: 'squadAlertsWanted',
);

/// Shell binding for the squad alerts. On a phone, with the switch off or
/// with an empty list it starts nothing.
final Provider<void> squadAlertBindingProvider = Provider<void>((Ref ref) {
  // A binding that throws in build breaks the whole shell.
  try {
    if (currentPartySettingsPlatform != PartySettingsPlatform.desktop) {
      return;
    }
    // Watched: an account switch starts over with that account's list.
    final String? accountId = accountUserIdOrNull(ref, watch: true);
    if (accountId == null || !ref.watch(_squadAlertsWantedProvider)) {
      return;
    }
    final SquadGatewayLink? link = ref.watch(squadGatewayLinkProvider);
    if (link == null) {
      return;
    }
    final _SquadAlertSession session = _SquadAlertSession(
      ref,
      accountId: accountId,
      link: link,
    );
    ref.onDispose(session.dispose);
    session.start();
  } on Object catch (error, stackTrace) {
    talker.error('[SquadAlerts] binding failed', error, stackTrace);
  }
}, name: 'squadAlertBinding');

/// An alert on screen.
class _Shown {
  const _Shown(this.alert, {required this.redacted});

  final SquadAlert alert;
  final bool redacted;
}

/// An alert with its names, ready to be shown.
class _Ready {
  const _Ready(this.alert, this.names, {required this.redact});

  final SquadAlert alert;
  final SquadAlertNames names;
  final bool redact;
}

/// One account on one connection.
class _SquadAlertSession {
  _SquadAlertSession(this._ref, {required this._accountId, required this._link})
    : _now = _ref.read(squadAlertClockProvider),
      _startTimer = _ref.read(squadAlertTimerFactoryProvider),
      _directory = _ref.watch(squadAlertDirectoryProvider),
      _presenter = _ref.read(squadAlertPresenterProvider),
      _sink = _ref.read(squadVoiceSnapshotSinkProvider),
      _tracker = SquadAlertTracker(watch: _ref.read(squadWatchListProvider));

  final Ref _ref;
  final String _accountId;
  final SquadGatewayLink _link;
  final DateTime Function() _now;
  final SquadTimerFactory _startTimer;
  final SquadAlertDirectory _directory;

  /// Kept for [dispose], where [_ref] can no longer be read.
  final SquadAlertPresenter _presenter;
  final SquadVoiceSnapshotSink _sink;
  final SquadAlertTracker _tracker;

  StreamSubscription<GatewayState>? _stateSubscription;
  SquadVoiceSnapshotHandler? _handler;
  Timer? _gatherTimer;
  bool _disposed = false;

  /// Whether the voice list is current, so a change in it is news.
  bool _live = false;

  /// Counts connection changes. Work started under an older number is stale.
  int _generation = 0;

  /// Notifications on screen, by channel.
  final Map<String, _Shown> _desktop = <String, _Shown>{};

  /// What the toast inside Party says; empty when there is none.
  List<_Shown> _inApp = const <_Shown>[];

  bool get _alive => !_disposed && _ref.mounted;

  void start() {
    final SquadVoiceSnapshotHandler handler = _onSnapshot;
    _handler = handler;
    _sink.handler = handler;
    _stateSubscription = _link.stateChanges.listen(
      (GatewayState state) => _guarded(() => _onLinkState(state)),
      onError: _logError,
    );
    _ref
      ..listen<int>(
        gatewaySessionRecoveryProvider,
        (_, _) => _guarded(_onSessionRecovery),
        onError: _logError,
      )
      ..listen<Map<String, VoiceState>>(
        voiceStatesMapProvider(_accountId),
        (_, _) => _guarded(_onVoiceStates),
        onError: _logError,
      )
      ..listen<SquadWatchList>(
        squadWatchListProvider,
        (_, SquadWatchList next) => _guarded(() => _onWatchList(next)),
        onError: _logError,
      )
      ..listen<bool>(
        gameModeStateProvider.select((GameModeState s) => s.active),
        (_, _) => _guarded(_releaseHeld),
        onError: _logError,
      )
      ..listen<bool>(
        partySettingProvider(kSquadAlertsInGameMode),
        (_, _) => _guarded(_releaseHeld),
        onError: _logError,
      )
      ..listen<StreamerModeState>(
        streamerModeProvider,
        (_, _) => _guarded(_withdrawUnwanted),
        onError: _logError,
      )
      ..listen<String?>(
        voiceSessionProvider.select(_sessionChannelId),
        (_, _) => _guarded(_withdrawUnwanted),
        onError: _logError,
      );
    if (_ref.read(gatewayReadyProvider) &&
        _link.readState() == GatewayState.connected) {
      _tracker.rebase(_currentSeats());
      _live = true;
    }
  }

  void dispose() {
    _disposed = true;
    _gatherTimer?.cancel();
    _gatherTimer = null;
    unawaited(_stateSubscription?.cancel());
    if (identical(_sink.handler, _handler)) {
      _sink.handler = null;
    }
    // Names of one account must not stay up under another.
    try {
      _desktop.keys.forEach(_presenter.withdrawDesktop);
      if (_inApp.isNotEmpty) {
        _presenter.hideInApp();
      }
    } on Object catch (error, stackTrace) {
      _logError(error, stackTrace);
    }
    _desktop.clear();
    _inApp = const <_Shown>[];
  }

  void _logError(Object error, StackTrace stackTrace) =>
      talker.error('[SquadAlerts] update failed', error, stackTrace);

  void _guarded(void Function() body) {
    if (!_alive) {
      return;
    }
    try {
      body();
    } on Object catch (error, stackTrace) {
      _logError(error, stackTrace);
    }
  }

  Set<SquadSeat> _seatsOf(Iterable<VoiceState> states) => squadSeats(
    states,
    watch: _ref.read(squadWatchListProvider),
    selfUserId: _accountId,
  );

  Set<SquadSeat> _currentSeats() =>
      _seatsOf(_ref.read(voiceStatesMapProvider(_accountId)).values);

  // Connection.

  void _goOffline() {
    _live = false;
    _generation++;
    _gatherTimer?.cancel();
    _gatherTimer = null;
    _tracker.clearPending();
  }

  void _onLinkState(GatewayState state) {
    // `connected` alone says nothing: it is set before the queued events
    // have been handled. READY and RESUMED bump the session recovery.
    if (state != GatewayState.connected) {
      _goOffline();
    }
  }

  /// READY or RESUMED is being handled. The voice list is only complete once
  /// this synchronous turn is over.
  void _onSessionRecovery() {
    _goOffline();
    final int generation = _generation;
    scheduleMicrotask(
      () => _guarded(() {
        if (generation != _generation ||
            _link.readState() != GatewayState.connected) {
          return;
        }
        _tracker.rebase(_currentSeats());
        _live = true;
        _withdrawUnwanted();
        _releaseHeld();
      }),
    );
  }

  // Voice list.

  void _onSnapshot(String guildId, List<VoiceState> states) {
    if (_alive && _live) {
      _tracker.adopt(guildId, _seatsOf(states), _now());
      _afterSeatsChanged();
    }
  }

  void _onVoiceStates() {
    if (_live) {
      _tracker.observe(_currentSeats(), _now());
      _afterSeatsChanged();
    }
  }

  void _onWatchList(SquadWatchList watch) {
    _tracker.setWatch(watch, seats: _live ? _currentSeats() : null);
    _afterSeatsChanged();
  }

  void _afterSeatsChanged() {
    _updateGatherTimer();
    _withdrawUnwanted();
  }

  void _updateGatherTimer() {
    if (!_tracker.hasPending) {
      _gatherTimer?.cancel();
      _gatherTimer = null;
    } else if (_live) {
      // Never restarted: a busy evening must not push the alert away.
      _gatherTimer ??= _startTimer(
        kSquadGatherWindow,
        () => _guarded(_onGathered),
      );
    }
  }

  // Delivery.

  SquadDeliveryContext _context() {
    final TriageContext triage = readTriageContext(_ref);
    return SquadDeliveryContext(
      enabled: _ref.read(partySettingProvider(kSquadAlertsEnabled)),
      live: _live,
      selfDnd: triage.selfDnd,
      streamerDisablesNotifications: triage.streamerDisablesNotifications,
      hidePersonalInfo: _ref
          .read(streamerModeProvider)
          .shouldHidePersonalInformation,
      gameMode: triage.gameMode,
      alsoInGameMode: _ref.read(partySettingProvider(kSquadAlertsInGameMode)),
      notificationsEnabled: _ref
          .read(notificationPreferencesProvider)
          .notificationsEnabled,
      attention: _ref.read(windowAttentionProvider),
      ownVoiceChannelIds: _ownVoiceChannelIds(),
    );
  }

  static String? _sessionChannelId(VoiceSessionState session) =>
      session.isInVoice ? session.channelId : null;

  /// The channels the player is in, on this device (connecting included) or
  /// on another one.
  Set<String> _ownVoiceChannelIds() => <String>{
    ?_sessionChannelId(_ref.read(voiceSessionProvider)),
    for (final VoiceState state
        in _ref.read(voiceStatesMapProvider(_accountId)).values)
      if (state.userId == _accountId) ?state.channelId,
  };

  void _releaseHeld() {
    final bool holding =
        _ref.read(gameModeStateProvider).active &&
        !_ref.read(partySettingProvider(kSquadAlertsInGameMode));
    if (_live && !holding && _tracker.releaseHeld(_now())) {
      _updateGatherTimer();
    }
  }

  void _onGathered() {
    _gatherTimer = null;
    final List<SquadAlert> alerts = _tracker.drain(_now());
    if (alerts.isNotEmpty) {
      unawaited(_deliver(alerts));
    }
  }

  /// The decision for [alert] now, or null when it is not to be shown now.
  /// Puts it aside when Game mode asks for that.
  SquadDeliveryDecision? _decide(SquadAlert alert) {
    if (!_alive || !_tracker.anySeated(alert.channelId, alert.userIds)) {
      return null;
    }
    final SquadDeliveryDecision decision = decideSquadDelivery(
      alert,
      _context(),
    );
    switch (decision.outcome) {
      case SquadDeliveryOutcome.drop:
        return null;
      case SquadDeliveryOutcome.hold:
        _tracker.hold(<SquadAlert>[alert]);
        return null;
      case SquadDeliveryOutcome.inApp:
      case SquadDeliveryOutcome.desktop:
        return decision;
    }
  }

  Future<void> _deliver(List<SquadAlert> alerts) async {
    try {
      final int generation = _generation;
      final List<(SquadAlert, SquadAlertNames)> named =
          <(SquadAlert, SquadAlertNames)>[];
      for (final SquadAlert alert in alerts) {
        if (_decide(alert) == null) {
          continue;
        }
        final SquadAlertNames? names = await _resolve(alert);
        if (!_alive || generation != _generation) {
          return;
        }
        if (names != null) {
          // The people who may not be named are not part of it either.
          final Set<String> ids = <String>{
            for (final SquadAlertPerson p in names.people) p.userId,
          };
          named.add((
            SquadAlert(
              guildId: alert.guildId,
              channelId: alert.channelId,
              userIds: List<String>.unmodifiable(
                alert.userIds.where(ids.contains),
              ),
              fromChannelWatch: alert.fromChannelWatch,
              arrivedUserIds: alert.arrivedUserIds.intersection(ids),
            ),
            names,
          ));
        }
      }
      // Decided again: looking up names took time, and a player who just
      // went live or opened a game must get the new answer.
      final List<_Ready> inApp = <_Ready>[];
      final List<_Ready> desktop = <_Ready>[];
      for (final (SquadAlert alert, SquadAlertNames names) in named) {
        final SquadDeliveryDecision? decision = _decide(alert);
        if (decision != null) {
          (decision.outcome == SquadDeliveryOutcome.inApp ? inApp : desktop)
              .add(_Ready(alert, names, redact: decision.redact));
        }
      }
      if (inApp.isNotEmpty) {
        _showInApp(inApp);
      }
      for (final (int i, _Ready ready) in desktop.indexed) {
        if (i == 0) {
          await _showDesktop(ready);
          continue;
        }
        // The one before it took time to show.
        final SquadDeliveryDecision? decision = _decide(ready.alert);
        if (decision != null) {
          await _showDesktop(
            _Ready(ready.alert, ready.names, redact: decision.redact),
          );
        }
      }
    } on Object catch (error, stackTrace) {
      _logError(error, stackTrace);
    }
  }

  Future<SquadAlertNames?> _resolve(SquadAlert alert) async {
    try {
      return await _directory.resolve(alert);
    } on Object catch (error, stackTrace) {
      _logError(error, stackTrace);
      return null;
    }
  }

  void _showInApp(List<_Ready> alerts) {
    final FluxerLocalizations l10n = _ref.read(appLocalizationsProvider);
    final SquadJoinAction join = _ref.read(squadJoinActionProvider);
    // Toasts replace each other, so several alerts share one; a single Join
    // button could not say which channel it means.
    final SquadAlert? single = alerts.length == 1 ? alerts.first.alert : null;
    _presenter.showInApp(
      message: squadAlertInAppText(l10n, <SquadAlertNames>[
        for (final _Ready ready in alerts) ready.names,
      ], redact: alerts.any((_Ready r) => r.redact)),
      joinLabel: l10n.partySquadAlertJoin,
      onJoin: single == null
          ? null
          : () => unawaited(
              join(guildId: single.guildId, channelId: single.channelId),
            ),
    );
    _inApp = <_Shown>[
      for (final _Ready ready in alerts)
        _Shown(ready.alert, redacted: ready.redact),
    ];
    for (final _Ready ready in alerts) {
      _tracker.commit(ready.alert, _now());
    }
  }

  Future<void> _showDesktop(_Ready ready) async {
    final SquadAlert alert = ready.alert;
    final FluxerLocalizations l10n = _ref.read(appLocalizationsProvider);
    final SquadAlertText text = squadAlertDesktopText(
      l10n,
      ready.names,
      redact: ready.redact,
      productName: _ref.read(instanceRuntimeConfigProvider).productName,
    );
    bool shown = false;
    try {
      shown = await _presenter.showDesktop(
        SquadDesktopAlert(
          guildId: alert.guildId,
          channelId: alert.channelId,
          accountUserId: _accountId,
          title: text.title,
          body: text.body,
          joinLabel: l10n.partySquadAlertJoin,
          issuedAt: _now(),
        ),
      );
    } on Object catch (error, stackTrace) {
      _logError(error, stackTrace);
    }
    if (!shown) {
      // No cooldown: the player was not told, so the next time counts.
      talker.warning('[SquadAlerts] a notification could not be shown');
      return;
    }
    final _Shown record = _Shown(alert, redacted: ready.redact);
    // Things can change while the system shows it.
    if (_decide(alert) == null || !_stillWanted(record)) {
      _desktop.remove(alert.channelId);
      _presenter.withdrawDesktop(alert.channelId);
      return;
    }
    _desktop[alert.channelId] = record;
    _tracker.commit(alert, _now());
  }

  /// Whether an alert on screen still tells the player something true that
  /// they want to see.
  bool _stillWanted(_Shown shown) {
    final SquadAlert alert = shown.alert;
    final StreamerModeState streamer = _ref.read(streamerModeProvider);
    final SquadWatchList watch = _ref.read(squadWatchListProvider);
    return !streamer.shouldDisableNotifications &&
        (shown.redacted || !streamer.shouldHidePersonalInformation) &&
        (alert.userIds.any(watch.watchesPerson) ||
            (alert.fromChannelWatch &&
                watch.watchesChannel(alert.channelId))) &&
        !_ownVoiceChannelIds().contains(alert.channelId) &&
        // Offline, nobody knows who is there; the reconnect answers that.
        (!_live || _tracker.anySeated(alert.channelId, alert.userIds));
  }

  void _withdrawUnwanted() {
    for (final MapEntry<String, _Shown> entry in _desktop.entries.toList()) {
      if (!_stillWanted(entry.value)) {
        _desktop.remove(entry.key);
        _presenter.withdrawDesktop(entry.key);
      }
    }
    if (_inApp.isEmpty) {
      return;
    }
    final StreamerModeState streamer = _ref.read(streamerModeProvider);
    final bool mustHide =
        streamer.shouldDisableNotifications ||
        (streamer.shouldHidePersonalInformation &&
            _inApp.any((_Shown s) => !s.redacted));
    if (mustHide || !_inApp.any(_stillWanted)) {
      _inApp = const <_Shown>[];
      _presenter.hideInApp();
    }
  }
}
