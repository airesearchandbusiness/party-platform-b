import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' show StatsReport;
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/audio_devices/audio_device_notices.dart';
import 'package:fluxer_app/party/audio_devices/device_change_plan.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';
import 'package:fluxer_app/party/connection_history/call_rating_source.dart';
import 'package:fluxer_app/party/connection_history/connection_history_binding.dart';
import 'package:fluxer_app/party/connection_history/connection_history_provider.dart';
import 'package:fluxer_app/party/connection_history/connection_history_setting.dart';
import 'package:fluxer_app/party/connection_history/history_models.dart';
import 'package:fluxer_app/party/link_quality/link_quality_classifier.dart';
import 'package:fluxer_app/party/link_quality/link_quality_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/voice_connection/voice_connection_phase.dart';
import 'package:livekit_client/livekit_client.dart'
    show ConnectionQuality, Room;

import '../../../helpers/open_test_database.dart';
import '../../support/voice_session_harness.dart' show FakeVoiceMeshTransport;

/// Texts that must never get into the history, a report or the dialog.
const String kSecretGuild = '111122223333444455';
const String kSecretChannel = '666677778888999900';
const String kSecretConnection = 'conn-secret-7f3a';
const String kSecretEndpoint = 'wss://eu-1.voice.secret.example';
const String kSecretUser = '123456789012345678';
const String kSecretMicrophone = 'Kestrel Pro Mic';
const String kSecretMicrophoneId = '{0.0.1.00000000}.secret-mic';
const String kSecretOutput = 'Kestrel Headphones';
const List<String> kSecrets = <String>[
  kSecretGuild,
  kSecretChannel,
  kSecretConnection,
  kSecretEndpoint,
  kSecretUser,
  kSecretMicrophone,
  kSecretMicrophoneId,
  kSecretOutput,
];

/// A room that only has an identity.
class FakeRoom extends Fake implements Room {}

/// A session whose state the test sets.
class FakeHistorySession extends VoiceSession {
  FakeHistorySession([this._initial = const VoiceSessionState()]);

  final VoiceSessionState _initial;

  @override
  VoiceSessionState build() => _initial;

  VoiceSessionState get current => state;
  set current(VoiceSessionState next) => state = next;
}

class FakeNotices extends AudioDeviceNotices {
  @override
  DeviceNotice? build() => null;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void push(DeviceNotice? notice) => state = notice;
}

class FakeVoiceSettings extends VoiceSettings {
  @override
  VoiceSettingsState build() => const VoiceSettingsState();

  void choose({String? input, String? output}) =>
      state = state.copyWith(inputDeviceId: input, outputDeviceId: output);
}

class FakeRatings implements CallRatingSource {
  final StreamController<void> _changes = StreamController<void>.broadcast(
    sync: true,
  );

  @override
  ConnectionQuality own = ConnectionQuality.unknown;

  @override
  ({int rated, int poor}) others = (rated: 0, poor: 0);

  /// Pushes a rating, as the voice server does.
  void push(ConnectionQuality quality, {int rated = 0, int poor = 0}) {
    own = quality;
    others = (rated: rated, poor: poor);
    _changes.add(null);
  }

  @override
  Stream<void> get changes => _changes.stream;

  @override
  void dispose() {}
}

class ThrowingRatings implements CallRatingSource {
  int reads = 0;

  @override
  ConnectionQuality get own {
    reads++;
    throw StateError('no rating');
  }

  @override
  ({int rated, int poor}) get others => throw StateError('no rating');

  @override
  Stream<void> get changes => const Stream<void>.empty();

  @override
  void dispose() {}
}

/// The microphone's statistics, as the test sets them.
class FakeLinkRoom implements PartyLinkRoomView {
  int reads = 0;
  double rttSeconds = 0.04;
  double lossFraction = 0;

  /// Whether packets leave between two reads.
  bool sending = true;
  int _sent = 100;

  @override
  ConnectionQuality connectionQuality = ConnectionQuality.unknown;

  @override
  Future<List<StatsReport>?> readSenderStats() async {
    reads++;
    if (sending) {
      _sent += 100;
    }
    return <StatsReport>[
      StatsReport('OT1', 'outbound-rtp', 0, <dynamic, dynamic>{
        'kind': 'audio',
        'remoteId': 'RI1',
        'packetsSent': _sent,
      }),
      StatsReport('RI1', 'remote-inbound-rtp', 0, <dynamic, dynamic>{
        'roundTripTime': rttSeconds,
        'jitter': 0.005,
        'fractionLost': lossFraction,
        'packetsLost': 0,
      }),
    ];
  }
}

class _Foreground extends AppUiForeground {
  @override
  bool build() => true;
}

class _Flag extends Notifier<bool> {
  @override
  bool build() => true;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set({required bool on}) => state = on;
}

final NotifierProvider<_Flag, bool> _pollingProvider =
    NotifierProvider<_Flag, bool>(_Flag.new);

/// The binding with every source faked and the store, the sampler and the
/// gates real.
class HistoryHarness {
  HistoryHarness({
    CallRatingSource? ratings,
    bool signedIn = true,
    List<Override> overrides = const <Override>[],
  }) : ratingSource = ratings ?? FakeRatings() {
    container = ProviderContainer(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        ...historyOverrides(
          session: session,
          notices: notices,
          voiceSettings: voiceSettings,
          link: link,
          ratings: ratingSource,
        ),
        partyHiddenStatsPollingProvider.overrideWith(
          (Ref ref) => ref.watch(_pollingProvider),
        ),
        appUiForegroundProvider.overrideWith(_Foreground.new),
        ...overrides,
      ],
    );
    if (signedIn) {
      signIn(kSecretUser);
    }
  }

  late final ProviderContainer container;
  final FakeHistorySession session = FakeHistorySession();
  final FakeNotices notices = FakeNotices();
  final FakeVoiceSettings voiceSettings = FakeVoiceSettings();
  final FakeLinkRoom link = FakeLinkRoom();
  final CallRatingSource ratingSource;
  final Room room = FakeRoom();
  ProviderSubscription<void>? _shell;

  FakeRatings get ratings => ratingSource as FakeRatings;

  List<CallHistory> get calls =>
      container.read(connectionHistoryProvider).calls;

  /// The newest call, brought up to now.
  CallHistory get call {
    container.read(connectionHistoryProvider.notifier).refresh();
    return calls.first;
  }

  List<HistoryEventKind> get events => <HistoryEventKind>[
    for (final HistoryEvent event in call.events) event.kind,
  ];

  void signIn(String userId) {
    container.read(currentUserIdProvider.notifier).set(userId);
    container.read(authStateProvider.notifier).setAuthenticated(value: true);
  }

  void signOut() =>
      container.read(authStateProvider.notifier).setAuthenticated(value: false);

  void setSetting({required bool on}) => container
      .read(partySettingProvider(kPartyConnectionHistory).notifier)
      .set(on);

  void setPolling({required bool on}) =>
      container.read(_pollingProvider.notifier).set(on: on);

  /// Subscribes as the shell does.
  void mountShell() => _shell = container.listen<void>(
    connectionHistoryBindingProvider,
    (_, _) {},
    onError: (Object error, StackTrace stackTrace) =>
        fail('the binding threw: $error'),
  );

  void unmountShell() {
    _shell?.close();
    _shell = null;
  }

  VoiceSessionState connectedState({
    String channelId = kSecretChannel,
    Room? room,
    bool mesh = false,
  }) => VoiceSessionState(
    isConnected: true,
    guildId: kSecretGuild,
    channelId: channelId,
    activeConnectionId: kSecretConnection,
    voiceServerEndpoint: kSecretEndpoint,
    liveKitRoom: mesh ? null : room ?? this.room,
    mesh: mesh ? FakeVoiceMeshTransport() : null,
  );

  void connect({String channelId = kSecretChannel, bool mesh = false}) =>
      session.current = connectedState(channelId: channelId, mesh: mesh);

  void reconnecting(VoiceReconnectKind kind) => session.current = session
      .current
      .copyWith(isReconnecting: true, reconnectKind: kind);

  /// The app rejoins: no room for a while.
  void recovering() => session.current = session.current.copyWith(
    isConnecting: true,
    isConnected: false,
    isReconnecting: true,
    reconnectKind: VoiceReconnectKind.appRecovery,
    clearRoom: true,
  );

  void leave() => session.current = const VoiceSessionState();

  void dispose() {
    unmountShell();
    container.dispose();
  }
}

/// Fakes for everything outside `lib/party/connection_history`.
List<Override> historyOverrides({
  required FakeHistorySession session,
  required FakeNotices notices,
  required FakeVoiceSettings voiceSettings,
  required FakeLinkRoom link,
  required CallRatingSource ratings,
}) => <Override>[
  voiceSessionProvider.overrideWith(() => session),
  audioDeviceNoticesProvider.overrideWith(() => notices),
  voiceSettingsProvider.overrideWith(() => voiceSettings),
  partyLinkRoomViewProvider.overrideWith((Ref ref) {
    final (Room? room, bool connected) = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => (s.liveKitRoom, s.isConnected),
      ),
    );
    return room == null || !connected ? null : link;
  }),
  callRatingSourceProvider.overrideWith((Ref ref) {
    final Room? room = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.liveKitRoom),
    );
    return room == null ? null : ratings;
  }),
];

/// A reading in the middle of [level].
PartyLinkSample sampleOf(
  LinkQualityLevel level, {
  bool? sending = true,
  ConnectionQuality server = ConnectionQuality.unknown,
}) => PartyLinkSample(
  level: level,
  rttMs: level == LinkQualityLevel.hidden ? null : 40,
  lossPercent: switch (level) {
    LinkQualityLevel.hidden => null,
    LinkQualityLevel.good => 0,
    LinkQualityLevel.fair => 3,
    LinkQualityLevel.poor => 8,
  },
  jitterMs: level == LinkQualityLevel.hidden ? null : 4,
  serverQuality: server,
  sending: sending,
);

/// A call for the pure tables: [slices] with the default width.
CallHistory callOf({
  Duration elapsed = const Duration(minutes: 5),
  List<HistorySlice> slices = const <HistorySlice>[],
  List<HistorySlice>? recentSlices,
  Duration sliceWidth = kHistoryBaseSlice,
  List<HistoryEvent> events = const <HistoryEvent>[],
  int omittedEvents = 0,
  int dropCount = 0,
  bool direct = false,
  bool restoring = false,
  DateTime? startedAt,
  bool ended = false,
}) {
  final DateTime start = startedAt ?? DateTime.utc(2026, 1, 2, 18);
  return CallHistory(
    startedAt: start,
    endedAt: ended ? start.add(elapsed) : null,
    elapsed: elapsed,
    slices: slices,
    recentSlices: recentSlices ?? slices,
    sliceWidth: sliceWidth,
    events: events,
    omittedEvents: omittedEvents,
    dropCount: dropCount,
    droppedTotal: Duration(
      milliseconds: slices.fold<int>(
        0,
        (int sum, HistorySlice slice) => sum + slice.droppedMs,
      ),
    ),
    direct: direct,
    restoring: restoring,
  );
}
