import 'dart:async';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_dart/gateway.dart';

const String kTestGuildId = 'g-squad';
const String kTestChannelId = 'vc-squad';
const String kTestChannelName = 'squad';
const String kTestGuildName = 'Night Raid';

/// A voice session whose state the test sets, and which records joins
/// instead of connecting.
class FakeVoiceSession extends VoiceSession {
  FakeVoiceSession([this._initial = const VoiceSessionState()]);

  final VoiceSessionState _initial;
  final List<String> joinedChannelIds = <String>[];

  /// When set, a join records itself and then waits for this before it
  /// returns, like a connect that takes a while.
  Completer<void>? connectGate;

  /// When set, a join fails with this error, like one to a full channel.
  String? connectError;

  @override
  VoiceSessionState build() => _initial;

  VoiceSessionState get sessionState => state;
  set sessionState(VoiceSessionState next) => state = next;

  @override
  Future<bool> connectToVoiceChannel({
    required String? guildId,
    required String channelId,
    bool startOutgoingCall = false,
    bool ringSilently = false,
    List<String>? outboundRingRecipients,
    bool initialSelfMute = false,
    bool initialSelfDeaf = false,
    bool initialSelfVideo = false,
    bool forceJoin = false,
    bool skipChannelGate = false,
    bool p2p = false,
  }) async {
    joinedChannelIds.add(channelId);
    await connectGate?.future;
    if (connectError case final String error) {
      state = VoiceSessionState(errorMessage: error);
      return false;
    }
    return true;
  }
}

/// READY as the test sets it.
class FakeGatewayReady extends GatewayReady {
  FakeGatewayReady({this.initial = false});

  final bool initial;

  @override
  bool build() => initial;
}

/// A gateway socket that never opens; its state is whatever the test sets.
class FakeConnectingGateway extends GatewayConnection {
  FakeConnectingGateway({this.fakeState = GatewayState.connecting})
    : super(
        token: 'rejoin-token',
        dio: Dio(BaseOptions(baseUrl: 'https://rejoin.invalid')),
      );

  GatewayState fakeState;
  int reconnects = 0;

  @override
  GatewayState get state => fakeState;

  @override
  bool get isReconnectSuspended => false;

  @override
  String? get sessionId => 'rejoin-session';

  @override
  Future<void> reconnectNow() async {
    reconnects++;
  }

  @override
  bool updateVoiceState(GatewayVoiceStateUpdate update) => true;
}

/// Puts the test guild and its voice channel in the cache.
Future<void> seedSquadChannel(FluxerDatabase db) async {
  await db.guildDao.upsertServer(
    ServersCompanion.insert(id: kTestGuildId, name: kTestGuildName),
  );
  await db.channelDao.upsertChannel(
    ChannelsCompanion.insert(
      id: kTestChannelId,
      guildId: kTestGuildId,
      name: kTestChannelName,
      type: const Value(2),
    ),
  );
}
