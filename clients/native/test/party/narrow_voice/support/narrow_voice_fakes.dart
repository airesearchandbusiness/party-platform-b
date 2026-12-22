// Fakes for the voice page in the narrow-window tests. The overrides follow
// test/features/voice/presentation/voice_channel_page_view_test.dart and
// participant_grid_test.dart, copied here so those upstream tests stay
// untouched.
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_geo_provider.dart';
import 'package:fluxer_app/features/mature_content/utils/mature_access_utils.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/presentation/voice_channel_page_view.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_text_chat_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_desktop_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/narrow_voice/narrow_voice_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/input_modality_override.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';

const String kNarrowTestGuildId = 'g1';
const String kNarrowTestChannelId = 'voice-1';
const String kNarrowTestMe = 'me';

/// A person in the call: audio only unless [camera] or [stream].
VoiceChannelParticipantData narrowTestParticipant(
  String userId, {
  bool camera = false,
  bool stream = false,
}) => VoiceChannelParticipantData(
  userId: userId,
  voice: VoiceState(
    userId: userId,
    guildId: kNarrowTestGuildId,
    channelId: kNarrowTestChannelId,
    connectionId: 'conn-$userId',
    selfVideo: camera,
    selfStream: stream,
  ),
);

/// [count] people: me and `friend-1` .. `friend-<count - 1>`, audio only.
List<VoiceChannelParticipantData> narrowTestAudioParticipants(int count) =>
    <VoiceChannelParticipantData>[
      for (int i = 0; i < count; i++)
        narrowTestParticipant(i == 0 ? kNarrowTestMe : 'friend-$i'),
    ];

/// The screen-share tile id of [participant].
String narrowTestStreamTileId(VoiceChannelParticipantData participant) =>
    voiceParticipantTileId(
      voice: participant.voice,
      userId: participant.userId,
      source: VoiceParticipantTileSource.screenShare,
    );

/// The camera (or avatar) tile id of [participant].
String narrowTestCameraTileId(VoiceChannelParticipantData participant) =>
    voiceParticipantTileId(
      voice: participant.voice,
      userId: participant.userId,
      source: VoiceParticipantTileSource.camera,
    );

/// A voice session whose state the test sets.
class NarrowTestVoiceSession extends VoiceSession {
  NarrowTestVoiceSession({VoiceSessionState initial = kNarrowTestConnected})
    : _sessionState = initial;

  VoiceSessionState _sessionState;

  @override
  VoiceSessionState build() => _sessionState;

  void setSession(VoiceSessionState next) {
    _sessionState = next;
    state = next;
  }

  @override
  void updateViewerStreamKeys(List<String> viewerStreamKeys) {}
}

const VoiceSessionState kNarrowTestConnected = VoiceSessionState(
  isConnected: true,
  guildId: kNarrowTestGuildId,
  channelId: kNarrowTestChannelId,
  activeConnectionId: 'conn-$kNarrowTestMe',
);

/// Full screen on, without touching the window.
class NarrowTestFullscreen extends VoiceDesktopFullscreen {
  @override
  bool build() => true;
}

/// Pumps the voice page on Windows with a mouse (or [touch] input) at [size] and [textScale].
/// Returns the provider container. Resets the platform on tear-down.
Future<ProviderContainer> pumpNarrowVoicePage(
  WidgetTester tester, {
  Size size = const Size(400, 600),
  double textScale = 1,
  List<VoiceChannelParticipantData>? participants,
  VoiceSessionState session = kNarrowTestConnected,
  bool textChatSupported = true,
  bool? narrowSetting,
  bool fullScreen = false,
  bool touch = false,
  TargetPlatform platform = TargetPlatform.windows,
  List<Override> extraOverrides = const <Override>[],
  Widget Function(Widget page)? wrapPage,
}) async {
  debugDefaultTargetPlatformOverride = platform;
  addTearDown(() => debugDefaultTargetPlatformOverride = null);
  setNarrowTestViewSize(tester, size);
  addTearDown(tester.view.reset);

  final FluxerDatabase db = _testDatabase ??= _openSharedTestDatabase();
  final List<VoiceChannelParticipantData> people =
      participants ?? narrowTestAudioParticipants(3);
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      ..._voicePageOverrides(
        db: db,
        session: NarrowTestVoiceSession(initial: session),
        textChatSupported: textChatSupported,
        participants: people,
      ),
      inputModalityOverride(touch: touch),
      if (fullScreen)
        voiceDesktopFullscreenProvider.overrideWith(NarrowTestFullscreen.new),
      ...extraOverrides,
    ],
  );
  addTearDown(container.dispose);
  if (narrowSetting != null) {
    container
        .read(partySettingProvider(kPartyNarrowVoicePage).notifier)
        .set(narrowSetting);
  }
  final FluxerColorTheme colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        builder: (BuildContext context, Widget? child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: Scaffold(
          body: (wrapPage ?? _unwrapped)(
            const VoiceChannelPageView(
              guildId: kNarrowTestGuildId,
              channelId: kNarrowTestChannelId,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  return container;
}

Widget _unwrapped(Widget page) => page;

FluxerDatabase? _testDatabase;

/// One database per test, however often the test pumps the page: drift
/// refuses a second open database.
FluxerDatabase _openSharedTestDatabase() {
  addTearDown(() => _testDatabase = null);
  return openTestDatabase();
}

/// Sets the test window to [size] logical pixels.
void setNarrowTestViewSize(WidgetTester tester, Size size) {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
}

/// Lets timers run out and unmounts the page.
Future<void> endNarrowVoicePage(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 4));
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 1));
}

List<Override> _voicePageOverrides({
  required FluxerDatabase db,
  required NarrowTestVoiceSession session,
  required bool textChatSupported,
  required List<VoiceChannelParticipantData> participants,
}) {
  const Channel channel = Channel(
    id: kNarrowTestChannelId,
    guildId: kNarrowTestGuildId,
    name: 'Lobby',
    type: ChannelType.guildVoice,
    parentId: 'cat1',
  );
  final String participantKey = voiceChannelParticipantsFamilyKey(
    kNarrowTestGuildId,
    kNarrowTestChannelId,
  );
  return <Override>[
    fluxerDatabaseProvider.overrideWithValue(db),
    matureGeoStatusProvider.overrideWith(
      (Ref ref) => Future<MatureGeoStatus>.value(MatureGeoStatus.none),
    ),
    voiceSessionProvider.overrideWith(() => session),
    guildListViewModelProvider.overrideWith(_FakeGuildListViewModel.new),
    chatViewModelProvider.overrideWith(_FakeChatViewModel.new),
    channelByIdProvider(
      kNarrowTestChannelId,
    ).overrideWith((Ref ref) => Stream<Channel?>.value(channel)),
    channelListViewModelProvider.overrideWith(
      () => _FakeChannelListViewModel(
        const ChannelListState(
          guild: null,
          selectedChannelId: null,
          categories: <ChannelCategory>[
            ChannelCategory(
              id: 'cat1',
              name: 'Voice',
              channels: <Channel>[channel],
            ),
          ],
        ),
      ),
    ),
    currentUserIdProvider.overrideWithValue(kNarrowTestMe),
    localVoiceStateProvider.overrideWithValue(const LocalVoiceStateData()),
    guildUserDisplayFromDbProvider.overrideWith(
      (Ref ref, (String, String?) args) =>
          const AsyncValue<GuildUserDisplay?>.data(null),
    ),
    voiceJoinEligibilityProvider(
      kNarrowTestChannelId,
    ).overrideWith((Ref ref) => const VoiceJoinEligibility(canJoin: true)),
    voiceChannelTextChatSupportedProvider(
      kNarrowTestChannelId,
    ).overrideWith((Ref ref) => textChatSupported),
    channelUnreadProvider(
      kNarrowTestChannelId,
    ).overrideWith((Ref ref) => Stream<UnreadState>.value(const UnreadState())),
    screenShareCapabilityProvider.overrideWith(
      (Ref ref) => Future<bool>.value(true),
    ),
    voiceChannelGridStructureProvider(participantKey).overrideWith(
      (Ref ref) => participants
          .map((VoiceChannelParticipantData p) => p.userId)
          .join(','),
    ),
    voiceChannelParticipantsProvider(
      participantKey,
    ).overrideWith((Ref ref) => participants),
  ];
}

class _FakeChannelListViewModel extends ChannelListViewModel {
  _FakeChannelListViewModel(this._state);

  final ChannelListState _state;

  @override
  ChannelListState build() => _state;
}

class _FakeGuildListViewModel extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(
    guilds: <Guild>[
      Guild(
        id: kNarrowTestGuildId,
        name: 'Test Guild',
        features: <String>['VOICE_E2EE'],
      ),
    ],
  );
}

class _FakeChatViewModel extends ChatViewModel {
  @override
  ChatViewState build() => const ChatViewState(
    channelId: kNarrowTestChannelId,
    messages: <Message>[],
    replyingTo: null,
    replyMentioning: false,
    editingMessage: null,
    messageText: '',
    scrollToBottomSignal: 0,
    isLoading: false,
    isSyncingMessages: false,
    isLoadingMore: false,
    isLoadingNewer: false,
    hasMoreMessages: false,
    hasMoreNewerMessages: false,
    errorMessage: null,
  );

  @override
  Future<void> switchChannel(
    String channelId, {
    String? targetMessageId,
    bool loadMessages = true,
  }) async {}
}
