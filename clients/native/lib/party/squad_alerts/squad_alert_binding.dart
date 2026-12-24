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
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/attention/notice_slot.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_policy.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_provider.dart';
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

/// Whether the gateway stays connected while Party is minimised or in the
/// tray: there is somebody to watch for, and without a session nobody's
/// arrival is seen.
///
/// Windows only. There Party reports the player away when they leave the PC
/// (see `bindPartyDesktopAfk`), so the phone still gets the pings. macOS and
/// Linux have no such report yet, and a held connection would keep the pings
/// off the phone.
bool shouldKeepGatewayConnectedForSquadAlerts(Ref ref) =>
    defaultTargetPlatform == TargetPlatform.windows &&
    ref.read(_squadAlertsWantedProvider);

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
  const _Ready({required this.news, required this.alert, required this.names});

  /// The arrivals alone. The decision, the hold and the cooldown are about
  /// them.
  final SquadAlert news;

  /// Everyone the alert names.
  final SquadAlert alert;
  final SquadAlertNames names;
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

  /// Whether the gather timer waits for another toast to go.
  bool _waitsForToast = false;
  bool _disposed = false;

  /// Whether the voice list is current, so a change in it is news.
  bool _live = false;

  /// Counts connection changes. Work started under an older number is stale.
  int _generation = 0;

  /// Blocked people. Kept here because the provider makes a new set for every
  /// change to any relationship.
  Set<String> _blocked = const <String>{};

  /// Bots whose voice state did not say so.
  final Set<String> _bots = <String>{};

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
    _blocked = _ref.read(blockedUserIdsProvider);
    _ref
      ..listen<Set<String>>(
        blockedUserIdsProvider,
        (_, Set<String> next) => _guarded(() => _onBlocked(next)),
        onError: _logError,
      )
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
        (_, _) => _guarded(_onWatchList),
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
      ..listen<String>(
        // Not on every message a quiet holds: only what is quiet.
        matchQuietProvider.select((MatchQuietState s) => s.quiets.keys.join()),
        (_, _) => _guarded(_releaseHeld),
        onError: _logError,
      )
      ..listen<List<ToastEntry>>(
        toastProvider,
        (_, List<ToastEntry> next) => _guarded(() => _onToasts(next)),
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
      _goLive();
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
    excluded: _blocked.union(_bots),
  );

  Set<SquadSeat> _currentSeats() =>
      _seatsOf(_ref.read(voiceStatesMapProvider(_accountId)).values);

  /// Counts the seats again as the new baseline, without arrivals, after a
  /// change in who counts at all.
  void _recount() {
    _tracker.setWatch(
      _ref.read(squadWatchListProvider),
      seats: _live ? _currentSeats() : null,
    );
    _afterSeatsChanged();
  }

  void _onBlocked(Set<String> blocked) {
    if (!setEquals(blocked, _blocked)) {
      _blocked = blocked;
      _recount();
    }
  }

  /// Finds the bots among [userIds] and stops counting them. A bot parked in
  /// a watched channel would otherwise keep it "occupied" for good.
  Future<void> _leaveOutBots(Set<String> userIds) async {
    if (userIds.isEmpty) {
      return;
    }
    try {
      final Set<String> bots = await _directory.botsAmong(userIds);
      if (_alive && bots.difference(_bots).isNotEmpty) {
        _bots.addAll(bots);
        _recount();
      }
    } on Object catch (error, stackTrace) {
      _logError(error, stackTrace);
    }
  }

  void _leaveOutBotsInWatchedChannels() => unawaited(
    _leaveOutBots(<String>{
      for (final SquadWatchedChannel channel
          in _ref.read(squadWatchListProvider).channels)
        ..._tracker.seatedIn(channel.channelId),
    }),
  );

  // Connection.

  void _goLive() {
    _tracker.rebase(_currentSeats());
    _live = true;
    _leaveOutBotsInWatchedChannels();
  }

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
        _goLive();
        _withdrawUnwanted();
        _releaseHeld();
      }),
    );
  }

  // Voice list.

  void _onSnapshot(String guildId, List<VoiceState> states) {
    if (_alive && _live) {
      _releaseMoved(_tracker.adopt(guildId, _seatsOf(states), _now()));
      _afterSeatsChanged();
      _leaveOutBotsInWatchedChannels();
    }
  }

  void _onVoiceStates() {
    if (_live) {
      _releaseMoved(_tracker.observe(_currentSeats(), _now()));
      _afterSeatsChanged();
    }
  }

  void _onWatchList() {
    _recount();
    _leaveOutBotsInWatchedChannels();
  }

  void _afterSeatsChanged() {
    _updateGatherTimer();
    _withdrawUnwanted();
  }

  void _updateGatherTimer() {
    if (!_tracker.hasPending) {
      _gatherTimer?.cancel();
      _gatherTimer = null;
    } else if (_live && _gatherTimer == null) {
      // Never restarted: a busy evening must not push the alert away.
      _waitsForToast = false;
      _gatherTimer = _startTimer(
        kSquadGatherWindow,
        () => _guarded(_onGathered),
      );
    }
  }

  // Delivery.

  SquadDeliveryContext _context(SquadAlert alert) {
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
      quiet:
          matchQuietFor(
            _ref.read(matchQuietProvider),
            channelId: alert.channelId,
            guildId: alert.guildId,
            parentChannelId: null,
            now: _ref.read(matchQuietClockProvider)(),
          ) !=
          null,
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

  /// Someone held for a quiet channel went to another one, which may not be
  /// quiet. If it is, the delivery puts them aside again.
  void _releaseMoved(Set<String> userIds) {
    if (userIds.isNotEmpty) {
      _releaseHeld(only: userIds);
    }
  }

  void _releaseHeld({Set<String>? only}) {
    final bool holding =
        _ref.read(gameModeStateProvider).active &&
        !_ref.read(partySettingProvider(kSquadAlertsInGameMode));
    if (_live && !holding && _tracker.releaseHeld(_now(), only: only)) {
      _updateGatherTimer();
    }
  }

  /// The toast this alert waited for is gone. Not at once: the next one may
  /// be on its way.
  void _onToasts(List<ToastEntry> toasts) {
    if (_waitsForToast && _gatherTimer != null && toasts.isEmpty) {
      _gatherTimer?.cancel();
      _gatherTimer = _startTimer(kSquadNoticeGap, () => _guarded(_onGathered));
    }
  }

  void _onGathered() {
    _gatherTimer = null;
    // An alert held for a match comes 8 seconds after it, on top of the line
    // that says what waited. Whoever joins meanwhile is in the same alert.
    if (_ref.read(windowAttentionProvider) == WindowAttention.focused &&
        _presenter.otherToastUp) {
      _waitsForToast = true;
      _gatherTimer = _startTimer(
        kSquadOtherToastWait,
        () => _guarded(_onGathered),
      );
      return;
    }
    _waitsForToast = false;
    final List<SquadAlert> alerts = _tracker.drain(_now());
    if (alerts.isNotEmpty) {
      unawaited(_deliver(alerts));
    }
  }

  /// The decision for [alert] now, or null when it is not to be shown now.
  /// Puts it aside when Game mode asks for that. [named] is who must still be
  /// there, one of them at least; the people of [alert] when left out.
  SquadDeliveryDecision? _decide(SquadAlert alert, {List<String>? named}) {
    if (!_alive ||
        !_tracker.anySeated(alert.channelId, named ?? alert.userIds)) {
      return null;
    }
    final SquadDeliveryDecision decision = decideSquadDelivery(
      alert,
      _context(alert),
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
      final List<_Ready> ready = <_Ready>[];
      for (final SquadAlert alert in alerts) {
        if (_decide(alert) == null) {
          continue;
        }
        final _Ready? named = await _name(alert);
        if (!_alive || generation != _generation) {
          return;
        }
        if (named != null) {
          ready.add(named);
        }
      }
      // Decided again: looking up names took time, and a player who just
      // went live or opened a game must get the new answer.
      final List<(_Ready, SquadDeliveryDecision)> inApp =
          <(_Ready, SquadDeliveryDecision)>[];
      final List<(_Ready, SquadDeliveryDecision)> desktop =
          <(_Ready, SquadDeliveryDecision)>[];
      for (final _Ready named in ready) {
        final SquadDeliveryDecision? decision = _decide(named.news);
        if (decision != null) {
          (decision.outcome == SquadDeliveryOutcome.inApp ? inApp : desktop)
              .add((named, decision));
        }
      }
      if (inApp.isNotEmpty) {
        _showInApp(inApp);
      }
      for (final (int i, (_Ready named, SquadDeliveryDecision first))
          in desktop.indexed) {
        // The one before it took time to show.
        final SquadDeliveryDecision? decision = i == 0
            ? first
            : _decide(named.news);
        if (decision != null) {
          await _showDesktop(named, redact: decision.redact);
        }
      }
    } on Object catch (error, stackTrace) {
      _logError(error, stackTrace);
    } finally {
      _tracker.finish(alerts);
    }
  }

  /// Looks up the names for [alert]. An earlier alert for the same channel is
  /// replaced by the new one, so its people who are still there are named
  /// too, after the new ones. Null when nobody new may be named.
  Future<_Ready?> _name(SquadAlert alert) async {
    final SquadAlertNames? names = await _resolve(alert);
    if (!_alive) {
      return null;
    }
    // The people who may not be named are not part of it either.
    final Set<String> newIds = <String>{
      for (final SquadAlertPerson p
          in names?.people ?? const <SquadAlertPerson>[])
        p.userId,
    };
    if (alert.fromChannelWatch) {
      unawaited(_leaveOutBots(alert.userIds.toSet().difference(newIds)));
    }
    if (names == null) {
      return null;
    }
    final SquadAlert news = SquadAlert(
      guildId: alert.guildId,
      channelId: alert.channelId,
      userIds: List<String>.unmodifiable(alert.userIds.where(newIds.contains)),
      fromChannelWatch: alert.fromChannelWatch,
      arrivedUserIds: alert.arrivedUserIds.intersection(newIds),
    );
    final List<SquadAlert> earlier = <SquadAlert>[
      ?_desktop[alert.channelId]?.alert,
      for (final _Shown shown in _inApp)
        if (shown.alert.channelId == alert.channelId) shown.alert,
    ];
    final List<String> stillThere = _tracker.seatedAmong(
      alert.channelId,
      <String>{
        for (final SquadAlert e in earlier) ...e.userIds,
      }.difference(newIds),
    );
    if (stillThere.isEmpty) {
      return _Ready(news: news, alert: news, names: names);
    }
    final bool earlierFromChannel = earlier.any(
      (SquadAlert e) => e.fromChannelWatch,
    );
    // Looked up apart, by the rule they were named under: a stranger in a
    // watched channel may be named, a former friend on their own may not.
    final SquadAlertNames? old = await _resolve(
      SquadAlert(
        guildId: alert.guildId,
        channelId: alert.channelId,
        userIds: stillThere,
        fromChannelWatch: earlierFromChannel,
      ),
    );
    final List<SquadAlertPerson> people = <SquadAlertPerson>[
      ...names.people,
      ...?old?.people,
    ];
    return _Ready(
      news: news,
      alert: SquadAlert(
        guildId: alert.guildId,
        channelId: alert.channelId,
        userIds: List<String>.unmodifiable(<String>[
          for (final SquadAlertPerson p in people) p.userId,
        ]),
        fromChannelWatch: alert.fromChannelWatch || earlierFromChannel,
        arrivedUserIds: news.arrivedUserIds,
      ),
      names: SquadAlertNames(
        people: List<SquadAlertPerson>.unmodifiable(people),
        channelName: names.channelName,
        guildName: names.guildName,
        storedChannelName: names.storedChannelName,
        storedGuildName: names.storedGuildName,
      ),
    );
  }

  Future<SquadAlertNames?> _resolve(SquadAlert alert) async {
    try {
      return await _directory.resolve(alert);
    } on Object catch (error, stackTrace) {
      _logError(error, stackTrace);
      return null;
    }
  }

  void _showInApp(List<(_Ready, SquadDeliveryDecision)> alerts) {
    final FluxerLocalizations l10n = _ref.read(appLocalizationsProvider);
    final SquadJoinAction join = _ref.read(squadJoinActionProvider);
    // Toasts replace each other, so several alerts share one; a single Join
    // button could not say which channel it means.
    final SquadAlert? single = alerts.length == 1
        ? alerts.first.$1.alert
        : null;
    _presenter.showInApp(
      message: squadAlertInAppText(
        l10n,
        <SquadAlertNames>[for (final (_Ready ready, _) in alerts) ready.names],
        redact: alerts.any(((_Ready, SquadDeliveryDecision) a) => a.$2.redact),
      ),
      joinLabel: l10n.partySquadAlertJoin,
      onJoin: single == null
          ? null
          : () => unawaited(
              join(guildId: single.guildId, channelId: single.channelId),
            ),
    );
    _inApp = <_Shown>[
      for (final (_Ready ready, SquadDeliveryDecision decision) in alerts)
        _Shown(ready.alert, redacted: decision.redact),
    ];
    for (final (_Ready ready, _) in alerts) {
      _tracker.commit(ready.news, _now());
    }
  }

  Future<void> _showDesktop(_Ready ready, {required bool redact}) async {
    final SquadAlert alert = ready.alert;
    final FluxerLocalizations l10n = _ref.read(appLocalizationsProvider);
    final SquadAlertText text = squadAlertDesktopText(
      l10n,
      ready.names,
      redact: redact,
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
    final _Shown record = _Shown(alert, redacted: redact);
    // Things can change while the system shows it.
    if (_decide(ready.news, named: alert.userIds) == null ||
        !_stillWanted(record)) {
      _desktop.remove(alert.channelId);
      _presenter.withdrawDesktop(alert.channelId);
      return;
    }
    _desktop[alert.channelId] = record;
    _tracker.commit(ready.news, _now());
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
