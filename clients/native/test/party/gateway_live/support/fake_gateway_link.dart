import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_dart/gateway.dart';

/// A gateway connection that never opens; the test moves its state.
class FakeGatewayLink extends GatewayConnection {
  FakeGatewayLink() : super(token: 'test', dio: Dio());

  final StreamController<GatewayState> _changes =
      StreamController<GatewayState>.broadcast(sync: true);
  GatewayState _current = GatewayState.connected;

  /// Whether the socket has been silent for too long, as after a sleep.
  bool stale = false;

  /// Whether Party put the connection to rest itself, as while hidden.
  bool suspended = false;

  void move(GatewayState next) {
    _current = next;
    _changes.add(next);
  }

  /// A signed-in session on this connection.
  List<Override> get overrides => <Override>[
    gatewayHasAuthTokenProvider.overrideWithValue(true),
    gatewayConnectionProvider.overrideWithValue(this),
  ];

  @override
  GatewayState get state => _current;

  @override
  Stream<GatewayState> get stateChanges => _changes.stream;

  @override
  bool get isReconnectSuspended => suspended;

  @override
  bool get isLikelyStale => stale;
}
