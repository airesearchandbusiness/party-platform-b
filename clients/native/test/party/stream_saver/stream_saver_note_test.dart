import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/voice/domain/desktop_tile_presentation.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/domain/voice_media_participant.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_tile_nameplate.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_call_data.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_card_slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_tile_actions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/participant_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/participant_card_data.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_tile.dart';
import 'package:fluxer_app/features/voice/utils/media/video_subscription.dart';
import 'package:fluxer_app/features/voice/utils/pip/pip_morph.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';
import 'package:fluxer_app/party/os_quiet/os_quiet_sampler.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_binding.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_keep.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_note.dart';
import 'package:fluxer_app/party/stream_saver/stream_saver_policy.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:livekit_client/livekit_client.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';

class _Track extends Fake implements VideoTrack {}

class _Participant extends Fake
    with ChangeNotifier
    implements VoiceMediaParticipant {
  VideoTrack? camera;
  VideoTrack? stream;
  bool failed = false;
  int listeners = 0;

  void emit() => notifyListeners();

  @override
  void addListener(VoidCallback listener) {
    listeners++;
    super.addListener(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    listeners--;
    super.removeListener(listener);
  }

  @override
  String get identity => 'user_u1_c1';

  @override
  String? get userId => 'u1';

  @override
  bool get hasCamera => true;

  @override
  bool get hasScreenShare => true;

  @override
  VideoTrack? get cameraTrack => camera;

  @override
  VideoTrack? get screenShareTrack => stream;

  @override
  bool get hasScreenShareAudio => false;

  @override
  AudioTrack? get screenShareAudioTrack => null;

  @override
  VideoDimensions? get screenShareDimensions => null;

  @override
  bool get directConnectionFailed => failed;

  @override
  Future<void> setVideoWanted(
    TrackSource source, {
    required bool wanted,
    VideoQuality? quality,
  }) async {}

  @override
  Future<void> setScreenShareAudioWanted({required bool wanted}) async {}
}

class _Room extends Fake implements VoiceMediaRoom {
  _Room(this.participant);

  final VoiceMediaParticipant participant;

  @override
  VoiceMediaParticipant? participantFor({
    required VoiceState voice,
    required String userId,
    required String? currentUserId,
    required String? localConnectionId,
  }) => participant;
}

class _Phase extends PartyStreamSaverPhaseNotifier {
  @override
  StreamSaverPhase build() => StreamSaverPhase.off;

  // A setter would not read like the pause it stands in for.
  // ignore: use_setters_to_change_properties
  void set(StreamSaverPhase phase) => state = phase;
}

class _Session extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState(
    isConnected: true,
    channelId: 'voice-1',
    activeConnectionId: 'mine',
  );
}

/// A child whose State must survive the note.
class _Probe extends StatefulWidget {
  const _Probe({super.key});

  @override
  State<_Probe> createState() => _ProbeState();
}

class _ProbeState extends State<_Probe> {
  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}

const VoiceState _voice = VoiceState(
  userId: 'u1',
  channelId: 'voice-1',
  connectionId: 'c1',
  selfVideo: true,
  selfStream: true,
);

VoiceParticipantCardData _data(
  VoiceMediaParticipant? participant, {
  bool stream = true,
  bool watching = true,
  bool omit = false,
  VoiceState voice = _voice,
}) => VoiceParticipantCardData(
  tile: VoiceGridTile(
    data: VoiceChannelParticipantData(userId: 'u1', voice: voice),
    source: stream
        ? VoiceParticipantTileSource.screenShare
        : VoiceParticipantTileSource.camera,
  ),
  slot: const VoiceGridCardSlot.desktop(VoiceDesktopTilePresentation.grid),
  voice: voice,
  display: 'Ada',
  userDisplay: null,
  participant: participant,
  isOwnScreenShare: false,
  isWatching: watching,
  isFullscreen: false,
  omitVideoTrack: omit,
);

final Finder _text = find.text(testL10n.partyStreamSaverPausedNote);
final Finder _icon = find.byWidgetPredicate(
  (Widget w) => w is PhosphorIcon && w.icon == PhosphorIconsFill.pause,
);

void main() {
  late _Participant participant;
  late List<String> taps;
  // One for the whole test: some pump more than one tile.
  late FluxerDatabase database;

  setUp(() {
    database = openTestDatabase();
    participant = _Participant();
    taps = <String>[];
  });

  Future<ProviderContainer> pumpTile(
    WidgetTester tester, {
    VoiceParticipantCardData? data,
    Size size = const Size(400, 225),
    double textScale = 1,
    bool windows = true,
    Set<String> blocked = const <String>{},
    String? localConnectionId = 'mine',
    Widget? child,
    Widget media = const SizedBox.expand(),
  }) async {
    final VoiceParticipantCardData card = data ?? _data(participant);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(database),
          voiceSessionProvider.overrideWith(_Session.new),
          partyHiddenBudgetInVoiceProvider.overrideWithValue(true),
          osQuietProbeProvider.overrideWithValue(
            windows ? () => const OsQuietSample() : null,
          ),
          partyStreamSaverPhaseProvider.overrideWith(_Phase.new),
          blockedUserIdsProvider.overrideWithValue(blocked),
        ],
        child: MediaQuery(
          data: MediaQueryData(
            size: const Size(800, 600),
            disableAnimations: true,
            textScaler: TextScaler.linear(textScale),
          ),
          child: Scaffold(
            body: Center(
              child: SizedBox.fromSize(
                size: size,
                child: Semantics(
                  button: true,
                  label: 'Ada',
                  onTap: () => taps.add('semantics'),
                  child: VoiceDesktopTile(
                    presentation: VoiceDesktopTilePresentation.grid,
                    media: media,
                    surfaceColor: const Color(0xFF242427),
                    voice: card.voice,
                    display: 'Ada',
                    isScreenShare: card.isScreenShare,
                    speakingRingEnabled: false,
                    speakingIdentity: 'u1',
                    ringAroundAvatar: false,
                    showConnectionId: false,
                    showMenuButton: false,
                    onTap: () => taps.add('tap'),
                    onContextMenu: (Offset _) => taps.add('menu'),
                    overlay: PartyStreamSaverNote(
                      data: card,
                      localConnectionId: localConnectionId,
                      child: child,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    return ProviderScope.containerOf(
      tester.element(find.byType(PartyStreamSaverNote)),
    );
  }

  Future<void> setPhase(
    WidgetTester tester,
    ProviderContainer c,
    StreamSaverPhase phase,
  ) async {
    (c.read(partyStreamSaverPhaseProvider.notifier) as _Phase).set(phase);
    await tester.pump();
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(kVoiceVideoUnsubscribeGrace);
  }

  testWidgets('shows through pause and resume, and listens to the '
      'participant only then', (WidgetTester tester) async {
    final ProviderContainer c = await pumpTile(tester);
    expect(_text, findsNothing);
    expect(participant.listeners, 0);

    await setPhase(tester, c, StreamSaverPhase.paused);
    expect(_text, findsOneWidget);
    expect(_icon, findsOneWidget);
    expect(participant.listeners, 1);

    await setPhase(tester, c, StreamSaverPhase.resuming);
    expect(_text, findsOneWidget);
    // The picture is back before the 5 seconds are over.
    participant
      ..stream = _Track()
      ..emit();
    await tester.pump();
    expect(_text, findsNothing);
    participant
      ..stream = null
      ..emit();
    await tester.pump();
    expect(_text, findsOneWidget);

    await setPhase(tester, c, StreamSaverPhase.off);
    expect(_text, findsNothing);
    expect(participant.listeners, 0);
    await close(tester);
  });

  testWidgets('a camera tile follows the camera, a stream tile the stream', (
    WidgetTester tester,
  ) async {
    participant.stream = _Track();
    ProviderContainer c = await pumpTile(
      tester,
      data: _data(participant, stream: false),
    );
    await setPhase(tester, c, StreamSaverPhase.paused);
    expect(_text, findsOneWidget);
    await close(tester);

    c = await pumpTile(tester);
    await setPhase(tester, c, StreamSaverPhase.paused);
    expect(_text, findsNothing);
    await close(tester);
  });

  testWidgets('hidden wherever the pause is not the reason', (
    WidgetTester tester,
  ) async {
    const VoiceState cameraOff = VoiceState(userId: 'u1', connectionId: 'c1');
    final Map<String, VoiceParticipantCardData> cases =
        <String, VoiceParticipantCardData>{
          'not watching': _data(participant, watching: false),
          'video omitted': _data(participant, omit: true),
          'no participant': _data(null),
          'camera off': _data(participant, stream: false, voice: cameraOff),
        };
    for (final MapEntry<String, VoiceParticipantCardData> entry
        in cases.entries) {
      final ProviderContainer c = await pumpTile(tester, data: entry.value);
      await setPhase(tester, c, StreamSaverPhase.paused);
      expect(_icon, findsNothing, reason: entry.key);
      await close(tester);
    }

    ProviderContainer c = await pumpTile(tester, blocked: <String>{'u1'});
    await setPhase(tester, c, StreamSaverPhase.paused);
    expect(_icon, findsNothing, reason: 'blocked');
    await close(tester);

    c = await pumpTile(tester, localConnectionId: 'c1');
    await setPhase(tester, c, StreamSaverPhase.paused);
    expect(_icon, findsNothing, reason: 'own connection');
    await close(tester);

    participant.failed = true;
    c = await pumpTile(tester);
    await setPhase(tester, c, StreamSaverPhase.paused);
    expect(_icon, findsNothing, reason: 'connection failed');
    await close(tester);
  });

  testWidgets('a kept stream has no note, but the same person camera does', (
    WidgetTester tester,
  ) async {
    for (final (bool stream, Matcher expected) in <(bool, Matcher)>[
      (true, findsNothing),
      (false, findsOneWidget),
    ]) {
      final ProviderContainer c = await pumpTile(
        tester,
        data: _data(participant, stream: stream),
      );
      c.read(partyKeepStreamProvider.notifier).set('u1', keep: true);
      await setPhase(tester, c, StreamSaverPhase.paused);
      expect(_text, expected);
      await close(tester);
    }
  });

  testWidgets('taps and right-clicks on the note reach the tile', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await pumpTile(tester);
    await setPhase(tester, c, StreamSaverPhase.paused);
    final Offset note = tester.getCenter(_icon);
    await tester.tapAt(note);
    await tester.tapAt(note, buttons: kSecondaryButton);
    await tester.pump(const Duration(milliseconds: 400));
    expect(taps, <String>['tap', 'menu']);
    await close(tester);
  });

  testWidgets('the media and the overlay below keep their State', (
    WidgetTester tester,
  ) async {
    const Key mediaKey = ValueKey<String>('media');
    const Key childKey = ValueKey<String>('child');
    final ProviderContainer c = await pumpTile(
      tester,
      media: const _Probe(key: mediaKey),
      child: const _Probe(key: childKey),
    );
    final State media = tester.state(find.byKey(mediaKey));
    final State child = tester.state(find.byKey(childKey));
    await setPhase(tester, c, StreamSaverPhase.paused);
    expect(_text, findsOneWidget);
    expect(tester.state(find.byKey(mediaKey)), same(media));
    expect(tester.state(find.byKey(childKey)), same(child));
    await setPhase(tester, c, StreamSaverPhase.off);
    expect(tester.state(find.byKey(mediaKey)), same(media));
    expect(tester.state(find.byKey(childKey)), same(child));
    await close(tester);
  });

  testWidgets('clear of the spinner and the name plate, without overflow', (
    WidgetTester tester,
  ) async {
    for (final (Size size, double scale, bool text) in <(Size, double, bool)>[
      (const Size(400, 225), 1, true),
      (const Size(400, 225), 1.5, true),
      (const Size(280, 158), 1, true),
      (const Size(1200, 675), 1.5, true),
      (const Size(160, 160), 1, true),
      (const Size(200, 113), 1, false),
      (const Size(120, 68), 1, false),
      (const Size(120, 160), 1, false),
    ]) {
      final ProviderContainer c = await pumpTile(
        tester,
        size: size,
        textScale: scale,
      );
      await setPhase(tester, c, StreamSaverPhase.paused);
      final String reason = '$size at $scale';
      expect(tester.takeException(), isNull, reason: reason);
      expect(_text, text ? findsOneWidget : findsNothing, reason: reason);
      final Rect tile = tester.getRect(find.byType(VoiceDesktopTile));
      final Rect chip = tester.getRect(
        find.ancestor(of: _icon, matching: find.byType(DecoratedBox)).first,
      );
      final Rect spinner = Rect.fromCenter(
        center: tile.center,
        width: 32,
        height: 32,
      );
      final Rect name = tester.getRect(find.byType(VoiceDesktopTileNameplate));
      expect(chip.overlaps(spinner), isFalse, reason: reason);
      expect(chip.overlaps(name), isFalse, reason: reason);
      expect(tile.contains(chip.topLeft), isTrue, reason: reason);
      expect(tile.contains(chip.bottomRight), isTrue, reason: reason);
      await close(tester);
    }
  });

  testWidgets('a screen reader reads it with the tile, never as an '
      'announcement', (WidgetTester tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    for (final Size size in <Size>[const Size(400, 225), const Size(120, 68)]) {
      taps.clear();
      final ProviderContainer c = await pumpTile(tester, size: size);
      await setPhase(tester, c, StreamSaverPhase.paused);
      final Finder note = find.bySemanticsLabel(
        RegExp(testL10n.partyStreamSaverPausedNote),
      );
      expect(note, findsWidgets, reason: '$size');
      final SemanticsNode node = tester.getSemantics(note.first);
      expect(node.flagsCollection.isLiveRegion, isFalse);
      // The tile itself is still a button that can be pressed.
      tester.semantics.tap(find.semantics.byLabel(RegExp('^Ada')));
      await tester.pump();
      expect(taps, <String>['semantics']);
      await close(tester);
    }
    handle.dispose();
  });

  testWidgets('without a detector only the tile overlay is built', (
    WidgetTester tester,
  ) async {
    const Key childKey = ValueKey<String>('child');
    final ProviderContainer c = await pumpTile(
      tester,
      windows: false,
      child: const _Probe(key: childKey),
    );
    await setPhase(tester, c, StreamSaverPhase.paused);
    expect(find.byKey(childKey), findsOneWidget);
    expect(_icon, findsNothing);
    expect(
      find.descendant(
        of: find.byType(PartyStreamSaverNote),
        matching: find.byType(Stack),
      ),
      findsNothing,
    );
    await close(tester);
  });

  testWidgets('the real call card shows it on stream and camera tiles', (
    WidgetTester tester,
  ) async {
    for (final bool stream in <bool>[true, false]) {
      final VoiceGridTile tile = VoiceGridTile(
        data: const VoiceChannelParticipantData(userId: 'u1', voice: _voice),
        source: stream
            ? VoiceParticipantTileSource.screenShare
            : VoiceParticipantTileSource.camera,
      );
      await tester.pumpWidget(
        pumpFluxerApp(
          overrides: [
            fluxerDatabaseProvider.overrideWithValue(database),
            currentUserIdProvider.overrideWithValue('me'),
            voiceSessionProvider.overrideWith(_Session.new),
            osQuietProbeProvider.overrideWithValue(() => const OsQuietSample()),
            partyStreamSaverPhaseProvider.overrideWith(_Phase.new),
            blockedUserIdsProvider.overrideWithValue(const <String>{}),
            guildUserDisplayFromDbProvider.overrideWith(
              (Ref ref, (String, String?) args) =>
                  const AsyncValue<GuildUserDisplay?>.data(null),
            ),
          ],
          child: Scaffold(
            body: Center(
              child: SizedBox(
                width: 400,
                height: 225,
                child: Consumer(
                  builder: (BuildContext context, WidgetRef ref, Widget? _) =>
                      VoiceParticipantCard(
                        tile: tile,
                        slot: const VoiceGridCardSlot.desktop(
                          VoiceDesktopTilePresentation.grid,
                          size: Size(400, 225),
                        ),
                        call: VoiceGridCallData(
                          guildId: null,
                          channelId: 'voice-1',
                          media: _Room(participant),
                          currentUserId: 'me',
                          localConnectionId: 'mine',
                          baseUrl: null,
                          isConnected: true,
                          watchedTileIds: <String>{tile.tileId},
                          screenShareExpanded: false,
                          featuredTileId: null,
                          pipPhase: VoicePipOverlayPhase.hidden,
                        ),
                        actions: VoiceGridTileActions(
                          ref: ref,
                          guildId: null,
                          channelId: 'voice-1',
                        ),
                      ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      final ProviderContainer c = ProviderScope.containerOf(
        tester.element(find.byType(VoiceParticipantCard)),
      );
      expect(_text, findsNothing);
      await setPhase(tester, c, StreamSaverPhase.paused);
      expect(_text, findsOneWidget, reason: 'stream: $stream');
      await close(tester);
    }
  });
}
