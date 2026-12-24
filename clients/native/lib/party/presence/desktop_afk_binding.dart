import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/gateway_lifecycle_presence.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/party/presence/desktop_afk.dart';
import 'package:fluxer_app/party/presence/desktop_afk_fullscreen.dart';
import 'package:fluxer_app/party/presence/windows_idle_time.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

/// Reads how long the system has seen no keyboard or mouse input, or null
/// when that cannot be measured.
typedef PartyIdleSource = Duration? Function();

/// How often idle time is read while the player is at the PC. Being marked
/// away up to this much later than the timeout costs nothing noticeable.
const Duration kPartyDesktopAfkPollPresent = Duration(seconds: 15);

/// How often idle time is read while the player is marked away, so the phone
/// stops getting pushes within this long of the player coming back.
const Duration kPartyDesktopAfkPollAway = Duration(seconds: 2);

/// The system idle source. Windows only; tests override it.
final Provider<PartyIdleSource> partyDesktopIdleSourceProvider =
    Provider<PartyIdleSource>((Ref ref) => windowsIdleDuration);

/// Whether the player is in (or joining) a voice channel right now.
///
/// Reads the voice session only if it already exists, so binding desktop AFK
/// never starts the voice engine. Tests override it.
final Provider<bool Function()> partyDesktopInVoiceProvider =
    Provider<bool Function()>((Ref ref) {
      return () =>
          ref.read(voiceSessionProvider.exists) &&
          ref.read(voiceSessionProvider).isInVoice;
    });

/// Tells the gateway the player is away from the Windows PC, so the server
/// stops holding DMs and mentions for the desktop and pushes them to the
/// phone instead.
///
/// The player is away when Windows has seen no keyboard or mouse input for
/// the user's "push inactive timeout" (default 5 minutes), they are not in
/// voice and no full-screen game is in front. Windows does not count
/// controller input, so a controller-only player in a game looks idle; the
/// game in front keeps them present, for at most
/// [kPartyFullScreenPresenceLimit] without input. The game check runs only
/// once the timeout has passed (see [partyDesktopFullScreenGameProvider]),
/// and a game brought to the front while away, before that limit, ends away
/// on the next poll.
///
/// Only the `afk` flag changes: the visible status (online, idle, do not
/// disturb, invisible) is always the one in the user's settings.
///
/// A no-op on every platform other than Windows: Android and iOS use the app
/// lifecycle (see `bindGatewayPresenceCoordinator`), and Linux and macOS have
/// no idle source here yet.
///
/// Until the player first goes away nothing is sent, so start-up traffic and
/// the identify payload stay as they were. From then on the presence is kept
/// in step like the mobile path: re-sent on settings changes, a new gateway
/// connection and session recovery, de-duplicated with
/// [sameGatewayPresence].
void bindPartyDesktopAfk(
  Ref ref, {
  PartyIdleSource? idleSource,
  bool Function()? inVoice,
  PartyFullScreenGameSource? fullScreenGame,
}) {
  if (defaultTargetPlatform != TargetPlatform.windows) {
    return;
  }
  final PartyIdleSource readIdle =
      idleSource ?? ref.read(partyDesktopIdleSourceProvider);
  final bool Function() readInVoice =
      inVoice ?? ref.read(partyDesktopInVoiceProvider);
  final PartyFullScreenGameSource readFullScreenGame =
      fullScreenGame ?? ref.read(partyDesktopFullScreenGameProvider);

  GatewayPresence? lastSent;
  GatewayConnection? lastConnection;
  bool engaged = false;
  bool afk = false;
  Timer? poll;

  void sync() {
    final UserSettingsResponse? settings = ref.read(userSettingsStatusProvider);
    final Duration? idle = readIdle();
    final Duration afkTimeout = partyAfkTimeoutFromSeconds(
      settings?.afkTimeout,
    );
    final bool inVoice = readInVoice();
    final bool idleReached = desktopAfkIdleReached(
      idle: idle,
      afkTimeout: afkTimeout,
      inVoice: inVoice,
    );
    afk = desktopShouldReportAfk(
      idle: idle,
      afkTimeout: afkTimeout,
      inVoice: inVoice,
      // Asked only past the timeout, so a player at the keyboard costs no
      // Windows call.
      fullScreenGameInFront: idleReached ? readFullScreenGame() : null,
    );
    if (!ref.read(gatewayHasAuthTokenProvider)) {
      return;
    }
    // A new connection has not had this presence yet. The connection listener
    // below also resets the dedupe, but Riverpod pauses that listener while
    // nothing else watches the connection, so the poll checks too.
    final GatewayConnection connection = ref.read(gatewayConnectionProvider);
    if (!identical(connection, lastConnection)) {
      lastConnection = connection;
      lastSent = null;
    }
    // Without settings the visible status is unknown; sending a guess could
    // show an invisible player as online.
    if (settings == null) {
      return;
    }
    if (!engaged && !afk) {
      return;
    }
    final GatewayPresence presence = buildGatewayLifecyclePresence(
      isForeground: !afk,
      status: settings.status,
      customStatus: gatewayCustomStatusFromSettings(settings.customStatus),
      mobile: false,
      markAfkWhenBackgrounded: true,
    );
    final GatewayPresence? previous = lastSent;
    if (previous != null && sameGatewayPresence(previous, presence)) {
      return;
    }
    engaged = true;
    lastSent = presence;
    connection.updatePresence(presence);
  }

  // A failed read (say, the voice session in an error state) must not stop
  // polling for the rest of the session; the next poll tries again.
  void safeSync() {
    try {
      sync();
    } on Object catch (error) {
      debugPrint('Party: desktop away check failed: $error');
    }
  }

  void schedule() {
    poll?.cancel();
    poll = Timer(
      afk ? kPartyDesktopAfkPollAway : kPartyDesktopAfkPollPresent,
      () {
        if (!ref.mounted) {
          return;
        }
        safeSync();
        schedule();
      },
    );
  }

  void syncAndReschedule() {
    safeSync();
    schedule();
  }

  ref
    ..onDispose(() => poll?.cancel())
    ..listen<UserSettingsResponse?>(
      userSettingsStatusProvider,
      (_, _) => syncAndReschedule(),
    )
    ..listen<GatewayConnection>(gatewayConnectionProvider, (_, _) {
      lastSent = null;
      syncAndReschedule();
    })
    ..listen<int>(gatewaySessionRecoveryProvider, (_, _) {
      lastSent = null;
      syncAndReschedule();
    });
  syncAndReschedule();
}
