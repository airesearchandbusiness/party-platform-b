import 'dart:async';
import 'dart:io';

import 'package:clock/clock.dart';
import 'package:dio/dio.dart' show DioException;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart'
    show authStateProvider, currentUserIdProvider;
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/profile/domain/custom_status_utils.dart'
    show buildCustomStatusPayload;
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_status_service.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/now_playing/now_playing_decision.dart';
import 'package:fluxer_app/party/now_playing/now_playing_names.dart';
import 'package:fluxer_app/party/now_playing/now_playing_record.dart';
import 'package:fluxer_app/party/now_playing/now_playing_settings.dart';
import 'package:fluxer_app/party/now_playing/windows_process_identity.dart';
import 'package:fluxer_app/party/os_quiet/foreground_fullscreen.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_dart/export.dart'
    show CustomStatusPayload, CustomStatusResponse, UserSettingsResponse;
import 'package:fluxer_dart/gateway.dart' show GatewayConnection, GatewayState;

/// The Windows reads the binding needs: the full-screen app in front with
/// its pid, who a pid is, and whether a pid still runs a given exe.
typedef NowPlayingProbe = ({
  ForegroundProcessReading Function() foreground,
  ProcessIdentity? Function(int pid) identity,
  bool Function(int pid, String exePath) running,
});

/// The probe, or null off Windows (nothing then runs and no library opens).
final Provider<NowPlayingProbe?> nowPlayingProbeProvider =
    Provider<NowPlayingProbe?>(
      (Ref ref) => Platform.isWindows
          ? (
              foreground: windowsForegroundFullScreenProcess,
              identity: windowsProcessIdentity,
              running: windowsProcessRunning,
            )
          : null,
      name: 'nowPlayingProbe',
    );

/// Sets and clears the account's custom status. Each call writes the
/// settings row at once, then asks the server, and rolls the row back and
/// throws when the server refuses.
typedef NowPlayingStatusApi = ({
  Future<void> Function(CustomStatusPayload payload) set,
  Future<void> Function() clear,
});

final Provider<NowPlayingStatusApi> nowPlayingStatusApiProvider =
    Provider<NowPlayingStatusApi>((Ref ref) {
      final UserStatusService service = ref.read(userStatusServiceProvider);
      return (set: service.setCustomStatus, clear: service.clearCustomStatus);
    }, name: 'nowPlayingStatusApi');

/// The signed-in account as the decision needs it. `statusKnown` is false
/// until the account's settings row has loaded.
typedef NowPlayingAccount = ({
  String? userId,
  bool statusKnown,
  bool invisible,
  CustomStatusResponse? customStatus,
});

final Provider<NowPlayingAccount> nowPlayingAccountProvider =
    Provider<NowPlayingAccount>((Ref ref) {
      // The user id stays set after an expired session or a sign-out from
      // the app lock, so it means nothing without the signed-in flag.
      final bool signedIn = ref.watch(authStateProvider);
      final String? account = ref.watch(currentUserIdProvider);
      final String? userId = signedIn ? account : null;
      final UserSettingsResponse? settings = ref.watch(
        userSettingsStatusProvider,
      );
      return (
        userId: userId,
        statusKnown: userId != null && settings != null,
        invisible: settings?.status == 'invisible',
        customStatus: settings?.customStatus,
      );
    }, name: 'nowPlayingAccount');

/// Whether the gateway session is live and its state applied, so the
/// account's settings row is the server's current one. A status set on
/// another device while the socket was down is unknown until then.
final NotifierProvider<_NowPlayingGatewayLive, bool>
_nowPlayingGatewayLiveProvider = NotifierProvider<_NowPlayingGatewayLive, bool>(
  _NowPlayingGatewayLive.new,
  name: 'nowPlayingGatewayLive',
);

/// Backs [nowPlayingGatewayReadyProvider]. [gatewayReadyProvider] alone is
/// not enough: it stays true when the socket drops. The connection reads
/// connected as soon as READY arrives, before its settings are written, so
/// after a drop only the recovery bump, which follows that write, counts.
class _NowPlayingGatewayLive extends Notifier<bool> {
  @override
  bool build() {
    if (!ref.watch(gatewayHasAuthTokenProvider)) {
      return false;
    }
    final GatewayConnection connection = ref.watch(gatewayConnectionProvider);
    bool isLive() =>
        ref.read(gatewayReadyProvider) &&
        connection.state == GatewayState.connected;
    final StreamSubscription<GatewayState> subscription = connection
        .stateChanges
        .listen((GatewayState next) {
          if (next != GatewayState.connected) {
            state = false;
          }
        });
    ref
      ..onDispose(() => unawaited(subscription.cancel()))
      ..listen<bool>(gatewayReadyProvider, (bool? previous, bool next) {
        if (!next) {
          state = false;
        }
      })
      ..listen<int>(
        gatewaySessionRecoveryProvider,
        (int? previous, int next) => state = isLive(),
      );
    return isLive();
  }
}

/// Whether the account's status is known to be the server's current one.
final Provider<bool> nowPlayingGatewayReadyProvider = Provider<bool>(
  (Ref ref) => ref.watch(_nowPlayingGatewayLiveProvider),
  name: 'nowPlayingGatewayReady',
);

/// Whether the socket has been silent for too long to be trusted, as on
/// wake from sleep before the drop is noticed. Read at each decision, since
/// it depends on the clock. It needs no recovery to end: the server's
/// answer arrives after any change it sent before.
final Provider<bool Function()> _nowPlayingGatewayStaleProvider =
    Provider<bool Function()>(
      (Ref ref) =>
          () =>
              ref.read(gatewayHasAuthTokenProvider) &&
              ref.read(gatewayConnectionProvider).isLikelyStale,
      name: 'nowPlayingGatewayStale',
    );

/// Whether the gateway stays connected while Party is minimised or in the
/// tray: "What I'm playing" is on, on a system that supports it. That is
/// when a full-screen game runs, and without a session the account's
/// current status is unknown and nothing could be set, renewed or cleared.
bool shouldKeepGatewayConnectedForNowPlaying(Ref ref) =>
    ref.read(nowPlayingProbeProvider) != null &&
    ref.read(partySettingProvider(kNowPlayingEnabled));

/// Whether [error] means the server turned the content down, rather than
/// being unreachable, busy, failing or asking to sign in again.
bool _isRefusal(Object error) {
  final int? code = error is DioException ? error.response?.statusCode : null;
  return code != null &&
      code >= 400 &&
      code < 500 &&
      code != 401 &&
      code != 408 &&
      code != 429;
}

/// Turns a game name into the status text, in the app's language.
final Provider<String Function(String game)> nowPlayingStatusTemplateProvider =
    Provider<String Function(String game)>((Ref ref) {
      final l10n = ref.watch(appLocalizationsProvider);
      return l10n.partyNowPlayingStatusText;
    }, name: 'nowPlayingStatusTemplate');

/// The clock of the binding.
final Provider<DateTime Function()> nowPlayingClockProvider =
    Provider<DateTime Function()>(
      (Ref ref) => clock.now,
      name: 'nowPlayingClock',
    );

/// Starts the binding's periodic timer.
typedef NowPlayingTimerFactory =
    Timer Function(Duration interval, void Function(Timer timer) onTick);

final Provider<NowPlayingTimerFactory> nowPlayingTimerFactoryProvider =
    Provider<NowPlayingTimerFactory>(
      (Ref ref) => Timer.periodic,
      name: 'nowPlayingTimerFactory',
    );

/// Shell binding: shows the full-screen game in front as the custom status
/// while "What I'm playing" is on (see [decideNowPlaying] for the rules).
/// Does nothing without a probe (off Windows) or while nobody is signed in.
final Provider<void> nowPlayingBindingProvider = Provider<void>((Ref ref) {
  final NowPlayingProbe? probe = ref.watch(nowPlayingProbeProvider);
  if (probe == null) {
    return;
  }
  final _NowPlayingController controller = _NowPlayingController(ref, probe);
  ref.onDispose(controller.dispose);
  controller.start();
}, name: 'nowPlayingBinding');

/// How long a failed identity lookup is remembered for a pid.
const Duration _kIdentityRetryAfter = Duration(minutes: 5);

/// At most this many pids are remembered.
const int _kIdentityCacheSize = 16;

typedef _CachedIdentity = ({ProcessIdentity? identity, DateTime at});

class _NowPlayingController {
  _NowPlayingController(this._ref, this._probe);

  final Ref _ref;
  final NowPlayingProbe _probe;

  NowPlayingState _state = const NowPlayingState.initial();
  String? _userId;
  Timer? _timer;
  Future<void>? _sending;
  bool _disposed = false;
  final Map<int, _CachedIdentity> _identities = <int, _CachedIdentity>{};

  DateTime _now() => _ref.read(nowPlayingClockProvider)();

  bool get _enabled => _ref.read(partySettingProvider(kNowPlayingEnabled));

  bool get _signedIn => _ref.read(nowPlayingAccountProvider).userId != null;

  void start() {
    _ref
      ..listen<bool>(
        partySettingProvider(kNowPlayingEnabled),
        (bool? previous, bool next) => unawaited(_onEnabledChanged(next)),
      )
      ..listen<NowPlayingAccount>(nowPlayingAccountProvider, (
        NowPlayingAccount? previous,
        NowPlayingAccount next,
      ) {
        _evaluate(tick: false);
        _updateTimer();
      })
      ..listen<bool>(
        nowPlayingGatewayReadyProvider,
        // The next tick decides, not this change: the settings row that
        // came with the session may still be on its way here.
        (bool? previous, bool next) => _updateTimer(),
      )
      // Hiding the shown game takes it down at once, not at the next tick.
      ..listen<List<String>>(
        partySettingProvider(kNowPlayingIgnored),
        (List<String>? previous, List<String> next) => _evaluate(tick: false),
      );
    // The first decision may write settings, which a provider must not do
    // while it is being built.
    scheduleMicrotask(() {
      _evaluate(tick: _enabled);
      _updateTimer();
    });
  }

  void dispose() {
    _disposed = true;
    _timer?.cancel();
    _timer = null;
  }

  Future<void> _onEnabledChanged(bool enabled) async {
    if (_disposed) {
      return;
    }
    if (enabled) {
      _evaluate(tick: true);
      _updateTimer();
      return;
    }
    // Turned off: let a send in flight finish, then end what is shown at
    // once, then stop ticking unless that send failed and needs a retry.
    await _sending;
    if (_disposed) {
      return;
    }
    _evaluate(tick: false);
    await _sending;
    if (!_disposed) {
      _updateTimer();
    }
  }

  void _updateTimer() {
    if (_disposed) {
      return;
    }
    final bool want = _signedIn && (_enabled || _state.needsTicks);
    if (want && _timer == null) {
      _timer = _ref.read(nowPlayingTimerFactoryProvider)(
        kNowPlayingPollInterval,
        (Timer timer) {
          _evaluate(tick: _enabled);
          // Nothing keeps this up to date while the shell is gone, such as on
          // the login page, so the tick checks for a sign-out by itself.
          _updateTimer();
        },
      );
    } else if (!want && _timer != null) {
      _timer?.cancel();
      _timer = null;
    }
  }

  /// Starts afresh when the signed-in account changes, adopting this
  /// account's crash record if there is one. A record of another account is
  /// left alone; the next set replaces it.
  void _syncAccount() {
    final String? userId = _ref.read(nowPlayingAccountProvider).userId;
    if (userId == null || userId == _userId) {
      return;
    }
    _userId = userId;
    _identities.clear();
    final NowPlayingRecord? record = _ref.read(
      partySettingProvider(kNowPlayingRecord),
    );
    _state = NowPlayingState.initial(
      adoption: record != null && record.userId == userId
          ? (
              ownedText: record.ownedText,
              expiresAt: record.expiresAt,
              savedPrevious: record.savedPrevious,
            )
          : null,
    );
  }

  ProcessIdentity? _identityOf(int pid, DateTime now) {
    final _CachedIdentity? cached = _identities[pid];
    if (cached != null) {
      final ProcessIdentity? identity = cached.identity;
      if (identity == null) {
        if (now.difference(cached.at) < _kIdentityRetryAfter) {
          return null;
        }
      } else if (_probe.running(pid, identity.exePath)) {
        return identity;
      }
      _identities.remove(pid);
    }
    final ProcessIdentity? identity = _probe.identity(pid);
    if (_identities.length >= _kIdentityCacheSize) {
      _identities.remove(_identities.keys.first);
    }
    _identities[pid] = (identity: identity, at: now);
    return identity;
  }

  NowPlayingInFront? _readInFront(DateTime now) {
    final ForegroundProcessReading reading = _probe.foreground();
    final int? pid = reading.pid;
    if (!reading.fullScreen || pid == null) {
      return null;
    }
    final ProcessIdentity? identity = _identityOf(pid, now);
    if (identity == null) {
      return null;
    }
    final String key = nowPlayingAppKey(identity.exeName);
    _ref
        .read(partySettingProvider(kNowPlayingSeen).notifier)
        .set(
          recordSeen(
            _ref.read(partySettingProvider(kNowPlayingSeen)),
            key,
            identity.productName,
          ),
        );
    return (
      pid: pid,
      exePath: identity.exePath,
      name: friendlyGameName(
        exeName: identity.exeName,
        productName: identity.productName,
        renames: parseRenames(
          _ref.read(partySettingProvider(kNowPlayingRenames)),
        ),
        ignored: _ref.read(partySettingProvider(kNowPlayingIgnored)).toSet(),
      ),
    );
  }

  /// Runs one decision; with [tick] the window in front is read first.
  void _evaluate({required bool tick}) {
    if (_disposed) {
      return;
    }
    try {
      _syncAccount();
      final DateTime now = _now();
      final bool enabled = _enabled;
      final NowPlayingAccount account = _ref.read(nowPlayingAccountProvider);
      final NowPlayingInFront? inFront =
          tick && enabled && account.userId != null ? _readInFront(now) : null;
      final String Function(String) template = _ref.read(
        nowPlayingStatusTemplateProvider,
      );
      final NowPlayingCandidate? candidate = _state.candidate;
      final NowPlayingShown? shown = _state.shown;
      final NowPlayingStep step = decideNowPlaying(_state, (
        now: now,
        inFront: inFront,
        candidateRunning:
            candidate != null &&
            _runs(candidate.pid, candidate.exePath, inFront),
        shownRunning:
            shown != null &&
            shown.pid != null &&
            shown.exePath != null &&
            _runs(shown.pid!, shown.exePath!, inFront),
        shownHidden: shown != null && _isIgnored(shown.exePath),
        statusKnown: account.statusKnown,
        currentStatus: account.customStatus,
        enabled: enabled,
        signedIn: account.userId != null,
        gatewayReady:
            _ref.read(nowPlayingGatewayReadyProvider) &&
            !_ref.read(_nowPlayingGatewayStaleProvider)(),
        invisible: account.invisible,
        mode: _ref.read(partySettingProvider(kNowPlayingExistingStatus)),
        statusText: (String game) => nowPlayingStatusText(template, game),
      ));
      _state = step.state;
      _perform(step.action);
    } on Object catch (error, stackTrace) {
      talker.warning(
        '[NowPlaying] decision failed: ${error.runtimeType}',
        null,
        stackTrace,
      );
    }
  }

  /// Whether the exe at [exePath] is on the player's hidden list.
  bool _isIgnored(String? exePath) {
    if (exePath == null) {
      return false;
    }
    final String key = nowPlayingAppKey(exeNameFromPath(exePath));
    return _ref.read(partySettingProvider(kNowPlayingIgnored)).contains(key);
  }

  bool _runs(int pid, String exePath, NowPlayingInFront? inFront) {
    if (inFront != null &&
        inFront.pid == pid &&
        inFront.exePath.toLowerCase() == exePath.toLowerCase()) {
      return true;
    }
    return _probe.running(pid, exePath);
  }

  void _perform(NowPlayingAction action) {
    switch (action) {
      case NowPlayingNoAction():
        return;
      case NowPlayingReleaseAction():
        _ref.read(partySettingProvider(kNowPlayingRecord).notifier).reset();
        _updateTimer();
      case NowPlayingSetAction():
      case NowPlayingClearAction():
      case NowPlayingRestoreAction():
        final Future<void> sending = _send(action);
        _sending = sending;
        unawaited(sending);
    }
  }

  Future<void> _send(NowPlayingAction action) async {
    final NowPlayingStatusApi api = _ref.read(nowPlayingStatusApiProvider);
    final String? sentFor = _userId;
    bool succeeded = false;
    bool refused = false;
    try {
      switch (action) {
        case NowPlayingSetAction(:final String text, :final DateTime expiresAt):
          final String? userId = _userId;
          if (userId != null) {
            _ref
                .read(partySettingProvider(kNowPlayingRecord).notifier)
                .set(
                  NowPlayingRecord(
                    userId: userId,
                    ownedText: text,
                    expiresAt: expiresAt,
                    savedPrevious: action.savedPrevious,
                  ),
                );
            // Writes are debounced; the record only helps after a crash if
            // it is on disk before the status is.
            await _ref.read(localSettingsStoreProvider).flush();
            // Torn down, or another account signed in, during the flush:
            // nothing may be sent any more.
            if (_disposed || _userId != sentFor) {
              return;
            }
          }
          await api.set(
            buildCustomStatusPayload(
              text: text,
              emojiId: null,
              emojiName: null,
              expiresAt: expiresAt,
            ),
          );
        case NowPlayingRestoreAction(:final CustomStatusResponse status):
          await api.set(
            buildCustomStatusPayload(
              text: status.text,
              emojiId: status.emojiId,
              emojiName: status.emojiName,
              expiresAt: status.expiresAt,
            ),
          );
        case NowPlayingClearAction():
          await api.clear();
        case NowPlayingNoAction() || NowPlayingReleaseAction():
          return;
      }
      succeeded = true;
    } on Object catch (error) {
      refused = _isRefusal(error);
      // Never the status text or the exe path: both name the game.
      talker.warning(
        '[NowPlaying] custom status update failed: ${error.runtimeType}',
      );
    }
    // After dispose, or when another account signed in meanwhile (its
    // state and record start afresh), the result belongs to no one.
    if (_disposed || _userId != sentFor) {
      return;
    }
    _state = completeNowPlayingSend(
      _state,
      succeeded: succeeded,
      now: _now(),
      refused: refused,
    );
    _syncRecord();
    _updateTimer();
  }

  /// Keeps the crash record in step with what Party owns after a send.
  void _syncRecord() {
    final PartySettingNotifier<NowPlayingRecord?> record = _ref.read(
      partySettingProvider(kNowPlayingRecord).notifier,
    );
    final NowPlayingShown? shown = _state.shown;
    final String? userId = _userId;
    if (shown == null || userId == null) {
      record.reset();
      return;
    }
    record.set(
      NowPlayingRecord(
        userId: userId,
        ownedText: shown.ownedText,
        expiresAt: shown.expiresAt,
        savedPrevious: _state.savedPrevious,
      ),
    );
  }
}
