// Live share changes through the real VoiceSession, in a direct call.
//
// NOT COVERED: the LiveKit branch. The harness's Room is never connected, so
// it has no local participant and nothing can be published on it. Both
// branches share the queue, the holding back and the Stop handling tested
// here; only the transport call inside a pass differs.

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/active_screen_share_source_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/services/mesh/voice_mesh_transport.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_target.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';

import '../support/voice_session_harness.dart';

const ScreenShareSource _game = ScreenShareSource(
  id: 'game',
  name: 'Game',
  kind: ScreenShareSourceKind.window,
);
const ScreenShareSource _browser = ScreenShareSource(
  id: 'browser',
  name: 'Browser',
  kind: ScreenShareSourceKind.window,
);

class _Local extends ChangeNotifier implements VoiceMeshLocalParticipant {
  void changed() => notifyListeners();

  @override
  bool get hasCamera => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Shares like the real mesh: a recapture that finishes puts the share back,
/// whatever happened to it meanwhile.
class _SharingMesh extends FakeVoiceMeshTransport {
  _SharingMesh({super.sequence});

  final _Local participant = _Local();
  final List<String> log = <String>[];

  /// While set, a start waits for it.
  Completer<void>? startGate;

  /// One per running settings pass, newest last.
  final List<Completer<void>> passes = <Completer<void>>[];
  bool _sharing = false;

  @override
  String get connectionId => 'harness-connection';

  @override
  String get channelId => 'harness-voice';

  @override
  ({int added, int removed}) syncRoster(Iterable<VoiceState> states) =>
      (added: 0, removed: 0);

  @override
  VoiceMeshLocalParticipant get local => participant;

  @override
  bool get hasScreenShare => _sharing;

  static String _describe(ScreenShareCaptureOptions options) =>
      '${options.params.dimensions.height}p'
      '${options.maxFrameRate?.toInt()}';

  @override
  Future<void> setScreenShare(
    ScreenShareCaptureOptions? options, {
    ScreenShareTargetResolver? target,
  }) async {
    if (options == null) {
      log.add('stop');
      _sharing = false;
    } else {
      log.add('start ${options.deviceId} ${_describe(options)}');
      await startGate?.future;
      _sharing = true;
    }
    participant.changed();
  }

  @override
  Future<void> applyScreenShareTarget({
    required ScreenShareCaptureOptions options,
    required ScreenShareTargetResolver target,
  }) async {
    log.add('apply ${_describe(options)}');
    final Completer<void> pass = Completer<void>();
    passes.add(pass);
    await pass.future;
    _sharing = true;
    participant.changed();
  }

  /// The window was closed, or a republish took the stream down.
  void drop() {
    _sharing = false;
    participant.changed();
  }
}

class _Call {
  _Call._(this.harness, this.mesh);

  static Future<_Call> create({bool sharing = true}) async {
    final VoiceSessionHarness harness = VoiceSessionHarness.create(
      echoVoiceStateUpdates: true,
      overrides: <Override>[
        screenShareCapabilityProvider.overrideWith(
          (Ref ref) => Future<bool>.value(true),
        ),
      ],
    )..seedConnected(transport: HarnessTransport.none);
    harness.container.listen(
      screenShareCapabilityProvider,
      (AsyncValue<bool>? _, AsyncValue<bool> _) {},
    );
    final _SharingMesh mesh = _SharingMesh(sequence: harness.sequence);
    harness.session.debugSeedState(
      VoiceSessionState(
        isConnected: true,
        channelId: 'harness-voice',
        guildId: 'harness-guild',
        activeConnectionId: 'harness-connection',
        mesh: mesh,
      ),
    );
    await harness.pumpMicrotasks();
    final _Call call = _Call._(harness, mesh);
    if (sharing) {
      await call.change(_game);
      expect(call.selfStream, isTrue);
      mesh.log.clear();
    }
    return call;
  }

  final VoiceSessionHarness harness;
  final _SharingMesh mesh;

  Future<void> settle() => harness.pumpMicrotasks();

  Future<void> pick(StreamingMode mode) async {
    await harness.container
        .read(voiceSettingsProvider.notifier)
        .setStreamingMode(mode);
    await settle();
  }

  Future<void> stop() =>
      harness.session.toggleSelfStream(screenShareNotificationText: 'sharing');

  Future<void> change(ScreenShareSource source) =>
      harness.session.changeSelfStreamSource(
        screenShareNotificationText: 'sharing',
        source: source,
      );

  Future<void> finishPass([int index = -1]) async {
    (index < 0 ? mesh.passes.last : mesh.passes[index]).complete();
    await settle();
  }

  Future<void> failPass() async {
    mesh.passes.last.completeError(StateError('capture'));
    await settle();
  }

  bool get selfStream =>
      harness.voiceStates['harness-connection']?.selfStream ?? false;

  ScreenShareSource? get activeSource =>
      harness.container.read(activeScreenShareSourceProvider);

  List<bool> get sentSelfStream => <bool>[
    for (final RecordedVoiceStateUpdate sent
        in harness.gateway.voiceStateUpdates)
      sent.update.selfStream,
  ];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // The test default is Android, where a start waits for a system service.
  setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.linux);
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('quick changes end on the last one, one at a time', () async {
    final _Call call = await _Call.create();
    await call.pick(StreamingMode.gaming);
    await call.pick(StreamingMode.light);
    await call.pick(StreamingMode.screenshare);
    expect(call.mesh.log, <String>['apply 1440p60']);

    await call.finishPass();
    expect(call.mesh.log, <String>['apply 1440p60', 'apply 1080p30']);
    await call.finishPass();
    expect(call.mesh.log, hasLength(2));
    expect(call.selfStream, isTrue);
    expect(call.activeSource, _game);
    expect(call.harness.state.errorMessage, isNull);
  });

  test('Light sends 720p at 30 where the server allows more', () async {
    final _Call call = await _Call.create();
    await call.pick(StreamingMode.light);
    expect(call.mesh.log, <String>['apply 720p30']);
    await call.finishPass();
  });

  for (final bool fails in <bool>[false, true]) {
    test(
      'Stop during a pass that ${fails ? 'fails' : 'works'} stops',
      () async {
        final _Call call = await _Call.create();
        await call.pick(StreamingMode.gaming);
        await call.pick(StreamingMode.light);
        // The gap: the share is down while the new one is captured.
        call.mesh.drop();
        final Future<void> stopped = call.stop();
        await call.settle();
        expect(call.mesh.log, <String>['apply 1440p60']);

        await (fails ? call.failPass() : call.finishPass());
        await stopped;
        await call.settle();

        expect(call.mesh.log, <String>['apply 1440p60', 'stop']);
        expect(call.mesh.hasScreenShare, isFalse);
        expect(call.selfStream, isFalse);
        expect(call.activeSource, isNull);
        expect(call.harness.state.errorMessage, isNull);
      },
    );
  }

  test('a second press while Stop waits does not start again', () async {
    final _Call call = await _Call.create();
    await call.pick(StreamingMode.gaming);
    final List<Future<void>> presses = <Future<void>>[call.stop(), call.stop()];
    await call.finishPass();
    await Future.wait(presses);
    await call.settle();
    expect(call.mesh.log, <String>['apply 1440p60', 'stop']);
  });

  test('a choice made while Stop waits does not come back', () async {
    final _Call call = await _Call.create();
    await call.pick(StreamingMode.gaming);
    final Future<void> stopped = call.stop();
    await call.pick(StreamingMode.light);
    await call.finishPass();
    await stopped;
    await call.settle();
    expect(call.mesh.log, <String>['apply 1440p60', 'stop']);
    expect(call.mesh.hasScreenShare, isFalse);
  });

  test('a pass that ends after Stop gave up waiting is stopped too', () async {
    final _Call call = await _Call.create();
    call.harness.session.debugShareSettingsWait = Duration.zero;
    await call.pick(StreamingMode.gaming);
    await call.stop();
    await call.settle();
    expect(call.mesh.log, <String>['apply 1440p60', 'stop']);
    expect(call.selfStream, isFalse);

    await call.finishPass();
    expect(call.mesh.log, <String>['apply 1440p60', 'stop', 'stop']);
    expect(call.mesh.hasScreenShare, isFalse);
    expect(call.selfStream, isFalse);
    expect(call.activeSource, isNull);
  });

  test('leaving the call ends it without another pass or an error', () async {
    final _Call call = await _Call.create();
    await call.pick(StreamingMode.gaming);
    await call.pick(StreamingMode.light);
    call.harness.session.debugSeedState(const VoiceSessionState());
    await call.failPass();
    expect(call.mesh.log, <String>['apply 1440p60']);
    expect(call.harness.state.errorMessage, isNull);
  });

  test('a capture that hangs does not block the next call', () async {
    final _Call call = await _Call.create();
    await call.pick(StreamingMode.gaming);
    final _SharingMesh next = _SharingMesh(sequence: call.harness.sequence);
    call.harness.session.debugSeedState(
      call.harness.state.copyWith(mesh: next),
    );
    await call.change(_browser);
    expect(next.log, <String>['start browser 1440p60']);
    expect(next.hasScreenShare, isTrue);
  });

  test('a failing pass says so and keeps a share that still runs', () async {
    final _Call call = await _Call.create();
    await call.pick(StreamingMode.gaming);
    await call.failPass();
    expect(call.activeSource, _game);
    expect(call.selfStream, isTrue);
    expect(
      call.harness.state.errorMessage,
      kVoiceSessionErrorScreenShareToggle,
    );
    expect(call.mesh.log, <String>['apply 1440p60']);
  });

  test('a failing pass that lost the share says so', () async {
    final _Call call = await _Call.create();
    await call.pick(StreamingMode.gaming);
    call.mesh.drop();
    await call.failPass();
    expect(
      call.harness.state.errorMessage,
      kVoiceSessionErrorScreenShareToggle,
    );
    expect(call.activeSource, isNull);
    expect(call.selfStream, isFalse);
  });

  test('viewers do not see the gap as an ended stream', () async {
    final _Call call = await _Call.create();
    call.harness.session.debugCompleteTransportConnect(
      afterRecovery: true,
      connectionId: 'harness-connection',
      localParticipant: call.mesh.participant,
    );
    await call.settle();
    call.harness.gateway.voiceStateUpdates.clear();

    await call.pick(StreamingMode.gaming);
    call.mesh.drop();
    await call.settle();
    expect(call.sentSelfStream, isNot(contains(false)));
    await call.finishPass();
    expect(call.sentSelfStream, isNot(contains(false)));
    expect(call.selfStream, isTrue);

    // Outside a pass a stream that ends is reported, as before.
    call.mesh.drop();
    await call.settle();
    expect(call.selfStream, isFalse);
  });

  group('a change while a share starts', () {
    Future<_Call> starting(Completer<void> gate) async {
      final _Call call = await _Call.create(sharing: false);
      call.mesh.startGate = gate;
      unawaited(call.change(_game));
      await call.settle();
      expect(call.mesh.log, <String>['start game 1080p30']);
      return call;
    }

    test('is applied afterwards', () async {
      final Completer<void> gate = Completer<void>();
      final _Call call = await starting(gate);
      await call.pick(StreamingMode.gaming);
      await call.pick(StreamingMode.light);
      expect(call.mesh.log, hasLength(1));
      gate.complete();
      await call.settle();
      expect(call.mesh.log, <String>['start game 1080p30', 'apply 720p30']);
      await call.finishPass();
    });

    test('is dropped when it went back to what was sent', () async {
      final Completer<void> gate = Completer<void>();
      final _Call call = await starting(gate);
      await call.pick(StreamingMode.gaming);
      await call.pick(StreamingMode.screenshare);
      gate.complete();
      await call.settle();
      expect(call.mesh.log, <String>['start game 1080p30']);
    });

    test('is dropped when the start fails', () async {
      final Completer<void> gate = Completer<void>();
      final _Call call = await starting(gate);
      await call.pick(StreamingMode.gaming);
      gate.completeError(StateError('capture'));
      await call.settle();
      expect(call.mesh.log, <String>['start game 1080p30']);
      expect(call.mesh.hasScreenShare, isFalse);
    });
  });

  group('a new source during a pass', () {
    test('waits, then uses the newest settings', () async {
      final _Call call = await _Call.create();
      await call.pick(StreamingMode.gaming);
      call.mesh.drop();
      final Future<void> changed = call.change(_browser);
      await call.settle();
      expect(call.mesh.log, <String>['apply 1440p60']);
      await call.finishPass();
      await changed;
      expect(call.mesh.log, <String>['apply 1440p60', 'start browser 1440p60']);
      expect(call.activeSource, _browser);
    });

    test('is given up when Stop follows', () async {
      final _Call call = await _Call.create();
      await call.pick(StreamingMode.gaming);
      final List<Future<void>> presses = <Future<void>>[
        call.change(_browser),
        call.stop(),
      ];
      await call.finishPass();
      await Future.wait(presses);
      await call.settle();
      expect(call.mesh.log, <String>['apply 1440p60', 'stop']);
      expect(call.mesh.hasScreenShare, isFalse);
    });

    test('says so when the pass takes too long', () async {
      final _Call call = await _Call.create();
      call.harness.session.debugShareSettingsWait = Duration.zero;
      await call.pick(StreamingMode.gaming);
      await call.change(_browser);
      expect(call.mesh.log, <String>['apply 1440p60']);
      expect(
        call.harness.state.errorMessage,
        kVoiceSessionErrorScreenShareToggle,
      );
      await call.finishPass();
    });
  });

  test('an unrelated change applies nothing', () async {
    final _Call call = await _Call.create();
    await call.harness.container
        .read(voiceSettingsProvider.notifier)
        .setOutputVolume(80);
    await call.settle();
    expect(call.mesh.log, isEmpty);
  });

  test('without a share nothing is applied', () async {
    final _Call call = await _Call.create(sharing: false);
    await call.pick(StreamingMode.gaming);
    expect(call.mesh.log, isEmpty);
  });
}
