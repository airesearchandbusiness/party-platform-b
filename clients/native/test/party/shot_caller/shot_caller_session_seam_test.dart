// The SDK's participant and publication have no public constructors, so the
// fakes stand in for them; nothing compares them.
// ignore_for_file: avoid_implementing_value_types

// The real VoiceSession, reading the real duck table: what each track's
// volume becomes on the platform.

import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_media_participant.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/participant_volume_utils.dart';
import 'package:fluxer_app/party/shot_caller/voice_duck_table.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';

import '../support/voice_session_harness.dart';
import 'support/fake_voice_media.dart';

class _Teammate extends Fake implements RemoteParticipant {
  @override
  String get identity => 'user_42_phone';
}

class _Publication extends Fake implements RemoteTrackPublication<RemoteTrack> {
  _Publication(this.source, this.track);

  @override
  final TrackSource source;

  @override
  final RemoteTrack track;

  @override
  final RemoteParticipant participant = _Teammate();
}

/// Lets the session start another join.
class _OnlineGateway extends FakeGatewayConnection {
  @override
  GatewayState get state => GatewayState.connected;
}

double _saved(int percent) => resolveParticipantTrackVolume(
  participantVolumePercent: percent,
  outputVolumePercent: 100,
);

extension on VoiceSessionHarness {
  PartyVoiceDuckTable get table => container.read(partyVoiceDuckTableProvider);

  VoiceSettings get settings => container.read(voiceSettingsProvider.notifier);

  void seedMesh(List<VoiceMediaParticipant> people) => session.debugSeedState(
    VoiceSessionState(
      isConnected: true,
      channelId: 'harness-voice',
      guildId: 'harness-guild',
      activeConnectionId: 'harness-connection',
      mesh: PeopledMesh(people),
    ),
  );

  Future<void> subscribeTrack(TrackSource source, String trackId) {
    final RemoteAudioTrack track = FakeRemoteAudio(trackId);
    return emitRoomEvent(
      TrackSubscribedEvent(
        participant: _Teammate(),
        publication: _Publication(source, track),
        track: track,
      ),
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late VolumeChannel channel;
  setUp(() => channel = VolumeChannel.install());

  group('peer-to-peer call', () {
    late VoiceSessionHarness h;
    setUp(() async {
      h = VoiceSessionHarness.create();
      await h.settings.setParticipantVolume('7', 60);
      await h.settings.setParticipantVolume('9', 150);
      await h.settings.setParticipantLocalMuted('8', muted: true);
      await h.settings.setStreamVolume('stream', 40);
      h.seedMesh(<VoiceMediaParticipant>[
        FakeMediaParticipant('7', <String>['t7']),
        FakeMediaParticipant('8', <String>['t8']),
        FakeMediaParticipant('9', <String>['t9']),
      ]);
      await h.pumpMicrotasks();
      channel.calls.clear();
    });

    test('the table lowers everyone but the exempt person, and no saved '
        'volume changes', () async {
      final VoiceSettingsState before = h.container.read(voiceSettingsProvider);
      h.table.set(gain: 0.3, exemptUserIds: const <String>{'9'});
      await h.session.applyAllParticipantVolumes();
      expect(channel.last, <String, double>{
        't7': _saved(60) * 0.3,
        't8': 0,
        't9': _saved(150),
      });
      // The single-person path, as when a peer's track arrives.
      channel.calls.clear();
      await h.session.applyParticipantVolume('7');
      expect(channel.calls, <(String, double)>[('t7', _saved(60) * 0.3)]);

      h.table.reset();
      await h.session.applyAllParticipantVolumes();
      expect(channel.last, <String, double>{
        't7': _saved(60),
        't8': 0,
        't9': _saved(150),
      });
      final VoiceSettingsState after = h.container.read(voiceSettingsProvider);
      expect(after.participantVolumes, before.participantVolumes);
      expect(after.participantLocalMutes, before.participantLocalMutes);
      expect(after.streamAudioVolumes, before.streamAudioVolumes);
    });

    test('a volume dragged while lowered lands lowered', () async {
      h.table.set(gain: 0.3, exemptUserIds: const <String>{'9'});
      await h.settings.setParticipantVolume('7', 90);
      await h.pumpMicrotasks();
      expect(channel.last['t7'], _saved(90) * 0.3);
    });
  });

  group('voice server call, when a track arrives', () {
    late VoiceSessionHarness h;
    setUp(() async {
      h = VoiceSessionHarness.create(
        inVoice: true,
        overrides: <Override>[
          gatewayConnectionProvider.overrideWithValue(_OnlineGateway()),
        ],
      );
      await h.settings.setParticipantVolume('42', 60);
      await h.pumpMicrotasks();
      channel.calls.clear();
    });

    test('the saved volume applies', () async {
      await h.subscribeTrack(TrackSource.microphone, 'mic');
      expect(channel.calls, <(String, double)>[('mic', _saved(60))]);
    });

    test('someone who joins while others are lowered is lowered', () async {
      h.table.set(gain: 0.3, exemptUserIds: const <String>{'9'});
      await h.subscribeTrack(TrackSource.microphone, 'mic');
      expect(channel.calls, <(String, double)>[('mic', _saved(60) * 0.3)]);
    });

    test('someone the player muted stays muted', () async {
      await h.settings.setParticipantLocalMuted('42', muted: true);
      await h.pumpMicrotasks();
      await h.subscribeTrack(TrackSource.microphone, 'mic');
      expect(channel.calls, <(String, double)>[('mic', 0)]);
    });

    test('the sound of a shared screen is left alone', () async {
      h.table.set(gain: 0.3, exemptUserIds: const <String>{});
      await h.subscribeTrack(TrackSource.screenShareAudio, 'stream');
      expect(channel.calls, isEmpty);
    });

    test('a room the player has moved on from changes nothing', () async {
      await h.subscribeTrack(TrackSource.microphone, 'mic');
      expect(channel.calls, hasLength(1));
      channel.calls.clear();
      // Idle first: tearing down a room that never connected waits for a
      // LiveKit timeout. The old room's listener stays bound.
      h.session.debugSeedState(const VoiceSessionState());
      final bool joining = await h.session.connectToVoiceChannel(
        guildId: 'harness-guild',
        channelId: 'other-voice',
        forceJoin: true,
        skipChannelGate: true,
      );
      expect(joining, isTrue);
      await h.subscribeTrack(TrackSource.microphone, 'late');
      expect(channel.calls, isEmpty);
    });

    test('a room that is being closed on purpose changes nothing', () async {
      // Leaving with no room keeps the session closing without the LiveKit
      // timeout; the room is then bound as the current one.
      h.session.debugSeedState(const VoiceSessionState());
      await h.session.leaveVoice(endCall: false);
      h.seedConnected();
      await h.subscribeTrack(TrackSource.microphone, 'late');
      expect(channel.calls, isEmpty);
    });
  });
}
