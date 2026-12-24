import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/gateway.dart';

/// How long a join made before READY waits for the socket to connect.
const Duration kPartyJoinConnectTimeout = Duration(seconds: 20);

/// How long it then waits for READY once the socket is connected.
const Duration kPartyJoinReadyTimeout = Duration(seconds: 10);

const Duration _kPollInterval = Duration(milliseconds: 200);

/// A voice join waiting for the connection to the server.
@immutable
final class PendingVoiceJoin {
  const PendingVoiceJoin({
    required this.channelId,
    required this.channelName,
    required this.generation,
    this.connecting = false,
  });

  final String channelId;

  /// Null while unknown (for example a direct call).
  final String? channelName;

  /// Increases with every new pending join; a join whose generation is no
  /// longer current was superseded or cancelled.
  final int generation;

  /// The connection is up and the join itself is under way (confirmation,
  /// gate, other-device checks, connecting). It can no longer be cancelled
  /// from here, but it is not finished either.
  final bool connecting;

  PendingVoiceJoin _copyWith({String? channelName, bool? connecting}) =>
      PendingVoiceJoin(
        channelId: channelId,
        channelName: channelName ?? this.channelName,
        generation: generation,
        connecting: connecting ?? this.connecting,
      );

  @override
  bool operator ==(Object other) =>
      other is PendingVoiceJoin &&
      other.channelId == channelId &&
      other.channelName == channelName &&
      other.generation == generation &&
      other.connecting == connecting;

  @override
  int get hashCode =>
      Object.hash(channelId, channelName, generation, connecting);
}

/// The one voice join waiting for the connection, or null.
class PendingVoiceJoinNotifier extends Notifier<PendingVoiceJoin?> {
  int _generation = 0;

  @override
  PendingVoiceJoin? build() => null;

  /// Starts a pending join; any earlier one is superseded.
  PendingVoiceJoin begin({required String channelId, String? channelName}) {
    final PendingVoiceJoin next = PendingVoiceJoin(
      channelId: channelId,
      channelName: channelName,
      generation: ++_generation,
    );
    state = next;
    return next;
  }

  /// Fills in the channel name once it is known, if [generation] is still
  /// the current join.
  void nameCurrent(int generation, String channelName) {
    final PendingVoiceJoin? current = state;
    if (current == null || current.generation != generation) {
      return;
    }
    state = current._copyWith(channelName: channelName);
  }

  /// The connection came up for [generation]: the join itself now runs.
  void markConnecting(int generation) {
    final PendingVoiceJoin? current = state;
    if (current == null || current.generation != generation) {
      return;
    }
    state = current._copyWith(connecting: true);
  }

  /// The player cancelled the waiting join. A join that is already
  /// [PendingVoiceJoin.connecting] cannot be cancelled here.
  void cancel() {
    if (state?.connecting ?? false) {
      return;
    }
    state = null;
  }

  /// Clears [generation] if it is still the current join.
  void finish(int generation) {
    if (state?.generation == generation) {
      state = null;
    }
  }
}

final NotifierProvider<PendingVoiceJoinNotifier, PendingVoiceJoin?>
partyPendingVoiceJoinProvider =
    NotifierProvider<PendingVoiceJoinNotifier, PendingVoiceJoin?>(
      PendingVoiceJoinNotifier.new,
    );

/// How a wait for the gateway ended.
enum PartyGatewayWait {
  /// READY arrived; the join can go on.
  ready,

  /// The player cancelled, or a newer join superseded this one.
  cancelled,

  /// The connection did not come up in time.
  timedOut,
}

/// Waits until the gateway is READY: up to [connectTimeout] for the socket
/// to connect, then up to [readyTimeout] for READY. A copy of upstream's
/// `waitUntilGatewayReadyForCall` that takes a [ProviderContainer] and can
/// be cancelled through [cancelled]; upstream stays untouched. Like it,
/// asks a disconnected or suspended gateway to reconnect once.
Future<PartyGatewayWait> partyWaitForGatewayReady(
  ProviderContainer container, {
  Duration connectTimeout = kPartyJoinConnectTimeout,
  Duration readyTimeout = kPartyJoinReadyTimeout,
  Future<void>? cancelled,
}) {
  if (container.read(gatewayReadyProvider)) {
    return Future<PartyGatewayWait>.value(PartyGatewayWait.ready);
  }
  final Completer<PartyGatewayWait> done = Completer<PartyGatewayWait>();
  void finish(PartyGatewayWait result) {
    if (!done.isCompleted) {
      done.complete(result);
    }
  }

  final ProviderSubscription<bool> readySub = container.listen<bool>(
    gatewayReadyProvider,
    (bool? _, bool ready) {
      if (ready) {
        finish(PartyGatewayWait.ready);
      }
    },
  );
  unawaited(cancelled?.then((_) => finish(PartyGatewayWait.cancelled)));
  _kickReconnect(container);

  Duration elapsed = Duration.zero;
  Duration? connectedAt;
  final Timer poll = Timer.periodic(_kPollInterval, (Timer _) {
    elapsed += _kPollInterval;
    if (container.read(gatewayReadyProvider)) {
      finish(PartyGatewayWait.ready);
      return;
    }
    if (connectedAt == null &&
        _gatewayState(container) == GatewayState.connected) {
      connectedAt = elapsed;
    }
    final Duration? since = connectedAt;
    if (since == null
        ? elapsed >= connectTimeout
        : elapsed - since >= readyTimeout) {
      finish(PartyGatewayWait.timedOut);
    }
  });
  return done.future.whenComplete(() {
    poll.cancel();
    readySub.close();
  });
}

GatewayConnection? _connection(ProviderContainer container) {
  try {
    return container.read(gatewayConnectionProvider);
  } on Object {
    // Signed out or no token yet: nothing to connect.
    return null;
  }
}

GatewayState? _gatewayState(ProviderContainer container) =>
    _connection(container)?.state;

void _kickReconnect(ProviderContainer container) {
  final GatewayConnection? connection = _connection(container);
  if (connection == null) {
    return;
  }
  final GatewayState state = connection.state;
  final Future<void> attempt;
  if (connection.isReconnectSuspended) {
    attempt = connection.unsuspendAndReconnect();
  } else if (state == GatewayState.disconnected ||
      state == GatewayState.failed) {
    attempt = connection.reconnectNow();
  } else {
    return;
  }
  unawaited(
    attempt.catchError((Object error, StackTrace stackTrace) {
      talker.warning('[Party] Voice join: reconnect failed', error, stackTrace);
    }),
  );
}

/// Called from `joinVoiceChannelWithConfirmation` when the gateway is not
/// READY: shows "Joining #channel when connected…" at once and waits for
/// the connection.
///
/// On READY it runs [join] (the join started over, so every check runs on
/// fresh state) and keeps the join pending, marked
/// [PendingVoiceJoin.connecting], until [join] returns, so the indicator
/// does not drop back to the offer while the join is still being set up.
/// A newer join, the player's Cancel or a switch to another account ends the
/// wait with [onCancelled]: the join belongs to the account that asked;
/// when the connection does not come up in time, [onTimedOut] runs after
/// the pending state is cleared (its message can name the channel through
/// [partyGatewayNotReadyMessage]).
Future<T> partyJoinWhenGatewayReady<T>(
  ProviderContainer container, {
  required String channelId,
  required Future<T> Function() join,
  required T onCancelled,
  required Future<T> Function() onTimedOut,
  String? channelName,
}) async {
  final PendingVoiceJoinNotifier pending = container.read(
    partyPendingVoiceJoinProvider.notifier,
  );
  final String? knownName = channelName == null || channelName.isEmpty
      ? null
      : channelName;
  final int generation = pending
      .begin(channelId: channelId, channelName: knownName)
      .generation;
  if (knownName == null) {
    unawaited(_nameFromCache(container, channelId, generation));
  }
  final Completer<void> cancelled = Completer<void>();
  final ProviderSubscription<PendingVoiceJoin?> sub = container
      .listen<PendingVoiceJoin?>(partyPendingVoiceJoinProvider, (
        PendingVoiceJoin? _,
        PendingVoiceJoin? next,
      ) {
        if (next?.generation != generation && !cancelled.isCompleted) {
          cancelled.complete();
        }
      });
  // The account that asked, or the first one to load when the join was made
  // before that.
  String? owner = container.read(currentUserIdProvider);
  bool ownerChanged() {
    final String? now = container.read(currentUserIdProvider);
    owner ??= now;
    return now != owner;
  }

  final ProviderSubscription<String?> accountSub = container.listen<String?>(
    currentUserIdProvider,
    (String? _, String? _) {
      if (ownerChanged() && !cancelled.isCompleted) {
        cancelled.complete();
      }
    },
  );
  PartyGatewayWait result;
  try {
    result = await partyWaitForGatewayReady(
      container,
      cancelled: cancelled.future,
    );
  } finally {
    sub.close();
    accountSub.close();
  }
  if (ownerChanged()) {
    result = PartyGatewayWait.cancelled;
  }
  switch (result) {
    case PartyGatewayWait.ready:
      pending.markConnecting(generation);
      try {
        return await join();
      } finally {
        pending.finish(generation);
      }
    case PartyGatewayWait.cancelled:
      pending.finish(generation);
      return onCancelled;
    case PartyGatewayWait.timedOut:
      _lastTimedOutChannelName = container
          .read(partyPendingVoiceJoinProvider)
          ?.channelName;
      pending.finish(generation);
      return await onTimedOut();
  }
}

Future<void> _nameFromCache(
  ProviderContainer container,
  String channelId,
  int generation,
) async {
  try {
    final String? name =
        (await container
                .read(fluxerDatabaseProvider)
                .channelDao
                .getChannelById(channelId))
            ?.name;
    if (name != null && name.isNotEmpty) {
      container
          .read(partyPendingVoiceJoinProvider.notifier)
          .nameCurrent(generation, name);
    }
  } on Object catch (error, stackTrace) {
    talker.warning('[Party] Voice join: name lookup failed', error, stackTrace);
  }
}

/// What a pending join reads as: "Joining #squad when connected…" while it
/// waits, "Joining #squad…" once the connection is up.
String partyPendingVoiceJoinLabel(
  FluxerLocalizations l10n,
  PendingVoiceJoin pending,
) {
  final String? name = pending.channelName;
  if (pending.connecting) {
    return name == null
        ? l10n.partyVoiceJoinConnectingLabelNoChannel
        : l10n.partyVoiceJoinConnectingLabel(name);
  }
  return name == null
      ? l10n.partyVoiceJoinPendingLabelNoChannel
      : l10n.partyVoiceJoinPendingLabel(name);
}

// The join-failure surface maps an error code to text without knowing the
// channel, so the channel of the latest timed-out join is kept here.
String? _lastTimedOutChannelName;

/// The text for `kVoiceSessionErrorGatewayNotReady`, naming the channel of
/// the latest join that timed out when it is known.
String partyGatewayNotReadyMessage(FluxerLocalizations l10n) {
  final String? channel = _lastTimedOutChannelName;
  return channel == null
      ? l10n.partyVoiceJoinGatewayNotReadyNoChannel
      : l10n.partyVoiceJoinGatewayNotReady(channel);
}

@visibleForTesting
void debugResetPartyGatewayNotReadyChannel() {
  _lastTimedOutChannelName = null;
}
