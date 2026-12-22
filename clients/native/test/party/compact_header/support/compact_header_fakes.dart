// Fakes for the channel header fold tests. The overrides follow
// test/party/narrow_voice/support/narrow_voice_fakes.dart, copied here so
// that file stays untouched.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies -- family providers are overridden at the test root on purpose
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/desktop/updater/oxygen_update_provider.dart';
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
import 'package:fluxer_app/features/chat/presentation/widgets/channel/channel_header.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/member_list_availability.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_geo_provider.dart';
import 'package:fluxer_app/features/mature_content/utils/mature_access_utils.dart';
import 'package:fluxer_app/features/threads/domain/thread_channel.dart';
import 'package:fluxer_app/features/threads/providers/thread_ui_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/compact_header/compact_header_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../helpers/input_modality_override.dart';
import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';

const String kHeaderTestGuildId = 'g1';
const String kHeaderTestMe = 'me';

/// The four headers the fold is tested with.
enum HeaderFixture {
  /// A guild text channel, favourites shown, with unread pins.
  guildText('text-1'),

  /// A guild voice channel.
  guildVoice('voice-1'),

  /// A 1:1 DM: call buttons, pins, new group, favourite, search, inbox.
  dm('dm-1'),

  /// A thread the player joined, with a parent channel.
  thread('thread-1');

  const HeaderFixture(this.channelId);

  final String channelId;
}

const Channel _textChannel = Channel(
  id: 'text-1',
  guildId: kHeaderTestGuildId,
  name: 'general',
  parentId: 'cat1',
);

const Channel _voiceChannel = Channel(
  id: 'voice-1',
  guildId: kHeaderTestGuildId,
  name: 'Lobby',
  type: ChannelType.guildVoice,
  parentId: 'cat1',
);

const Channel _threadChannel = Channel(
  id: 'thread-1',
  guildId: kHeaderTestGuildId,
  name: 'raid night',
  type: ChannelType.publicThread,
  parentId: 'text-1',
);

final DmConversation _dm = DmConversation(
  id: 'dm-1',
  type: ChannelType.dm.wireValue,
  recipientId: 'friend-1',
  recipientName: 'Friend',
  lastMessage: '',
  lastMessageTime: DateTime(2026),
  remoteRecipientIds: const <String>['friend-1'],
);

/// A second DM, for tests that switch between two.
const String kHeaderTestSecondDmId = 'dm-2';

final DmConversation _secondDm = DmConversation(
  id: kHeaderTestSecondDmId,
  type: ChannelType.dm.wireValue,
  recipientId: 'friend-2',
  recipientName: 'Other',
  lastMessage: '',
  lastMessageTime: DateTime(2026),
  remoteRecipientIds: const <String>['friend-2'],
);

Channel? _channelOf(HeaderFixture fixture) => switch (fixture) {
  HeaderFixture.guildText => _textChannel,
  HeaderFixture.guildVoice => _voiceChannel,
  HeaderFixture.dm => null,
  HeaderFixture.thread => _threadChannel,
};

/// Records member-list toggles.
class HeaderTestChannelList extends ChannelListViewModel {
  HeaderTestChannelList(this._state);

  final ChannelListState _state;
  final List<String> toggles = <String>[];

  @override
  ChannelListState build() => _state;

  @override
  void toggleMemberList({
    required String channelId,
    required ChannelType? channelType,
  }) {
    toggles.add(channelId);
  }
}

class _FakeGuildListViewModel extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(
    guilds: <Guild>[Guild(id: kHeaderTestGuildId, name: 'Test Guild')],
  );
}

class _FakeChatViewModel extends ChatViewModel {
  _FakeChatViewModel(this._channelId);

  final String _channelId;

  @override
  ChatViewState build() => ChatViewState(
    channelId: _channelId,
    messages: const <Message>[],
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

class _FakeDmViewModel extends DmViewModel {
  @override
  DmViewState build() => DmViewState(
    conversations: <DmConversation>[_dm, _secondDm],
    friendsList: const [],
    activeTab: FriendsTab.values.first,
    searchQuery: '',
    hasReceivedInitialConversations: true,
  );
}

class _IdleVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();

  @override
  void updateViewerStreamKeys(List<String> viewerStreamKeys) {}
}

class _UpdateAvailable extends OxygenUpdate {
  @override
  OxygenUpdateStatus build() => OxygenUpdateStatus.available;
}

class _NoUpdate extends OxygenUpdate {
  @override
  OxygenUpdateStatus build() => OxygenUpdateStatus.none;
}

/// Sets the test window to [size] logical pixels.
void setHeaderTestViewSize(WidgetTester tester, Size size) {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
}

FluxerDatabase? _testDatabase;

FluxerDatabase _sharedDatabase() {
  if (_testDatabase != null) {
    return _testDatabase!;
  }
  addTearDown(() => _testDatabase = null);
  return _testDatabase = openTestDatabase();
}

/// Overrides for [fixture]. [channelList] receives member-list toggles.
List<Override> headerTestOverrides({
  required HeaderFixture fixture,
  required HeaderTestChannelList channelList,
  bool unreadPins = true,
  bool updateAvailable = false,
  bool touch = false,
}) {
  final String id = fixture.channelId;
  return <Override>[
    fluxerDatabaseProvider.overrideWithValue(_sharedDatabase()),
    matureGeoStatusProvider.overrideWith(
      (Ref ref) => Future<MatureGeoStatus>.value(MatureGeoStatus.none),
    ),
    voiceSessionProvider.overrideWith(_IdleVoiceSession.new),
    guildListViewModelProvider.overrideWith(_FakeGuildListViewModel.new),
    chatViewModelProvider.overrideWith(() => _FakeChatViewModel(id)),
    for (final HeaderFixture other in HeaderFixture.values)
      channelByIdProvider(
        other.channelId,
      ).overrideWith((Ref ref) => Stream<Channel?>.value(_channelOf(other))),
    channelListViewModelProvider.overrideWith(() => channelList),
    channelByIdProvider(
      kHeaderTestSecondDmId,
    ).overrideWith((Ref ref) => Stream<Channel?>.value(null)),
    channelUnreadProvider(
      kHeaderTestSecondDmId,
    ).overrideWith((Ref ref) => Stream<UnreadState>.value(const UnreadState())),
    currentUserIdProvider.overrideWithValue(kHeaderTestMe),
    dmViewModelProvider.overrideWith(_FakeDmViewModel.new),
    for (final HeaderFixture other in HeaderFixture.values)
      channelUnreadProvider(other.channelId).overrideWith(
        (Ref ref) =>
            Stream<UnreadState>.value(UnreadState(hasUnreadPins: unreadPins)),
      ),
    threadMembershipProvider(_threadChannel.id).overrideWith(
      (Ref ref) => Stream<ThreadMembership?>.value(
        const ThreadMembership(flags: 0, muted: false),
      ),
    ),
    oxygenUpdateProvider.overrideWith(
      updateAvailable ? _UpdateAvailable.new : _NoUpdate.new,
    ),
    inputModalityOverride(touch: touch),
  ];
}

/// The channel list state the fixtures share.
HeaderTestChannelList headerTestChannelList() => HeaderTestChannelList(
  const ChannelListState(
    guild: null,
    selectedChannelId: null,
    categories: <ChannelCategory>[
      ChannelCategory(
        id: 'cat1',
        name: 'Channels',
        channels: <Channel>[_textChannel, _voiceChannel, _threadChannel],
      ),
    ],
  ),
);

/// What [pumpChannelHeader] hands back.
class HeaderTestHandle {
  HeaderTestHandle(this.container, this.channelList);

  final ProviderContainer container;
  final HeaderTestChannelList channelList;

  /// Turns Fold header buttons on or off.
  void setCompact({required bool value}) => container
      .read(partySettingProvider(kPartyCompactHeader).notifier)
      .set(value);
}

/// Pumps [ChannelHeader] for [fixture] on [platform] in a window [width] x
/// 600 at [textScale]. The header is [headerWidth] wide (the window width
/// when null), like a header beside the docked rails. Resets the platform on tear-down.
Future<HeaderTestHandle> pumpChannelHeader(
  WidgetTester tester, {
  required HeaderFixture fixture,
  double width = 720,
  double textScale = 1,
  bool? compact,
  bool touch = false,
  bool unreadPins = true,
  bool updateAvailable = false,
  bool memberListAvailable = true,
  bool forceVoiceCallStyle = false,
  double? headerWidth,
  TargetPlatform platform = TargetPlatform.windows,
  List<Override> extraOverrides = const <Override>[],
}) async {
  debugDefaultTargetPlatformOverride = platform;
  addTearDown(() => debugDefaultTargetPlatformOverride = null);
  setHeaderTestViewSize(tester, Size(width, 600));
  addTearDown(tester.view.reset);
  final HeaderTestChannelList channelList = headerTestChannelList();
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[
      ...headerTestOverrides(
        fixture: fixture,
        channelList: channelList,
        unreadPins: unreadPins,
        updateAvailable: updateAvailable,
        touch: touch,
      ),
      ...extraOverrides,
    ],
  );
  addTearDown(container.dispose);
  final HeaderTestHandle handle = HeaderTestHandle(container, channelList);
  if (compact != null) {
    handle.setCompact(value: compact);
  }
  await tester.pumpWidget(
    headerTestApp(
      container: container,
      textScale: textScale,
      child: headerUnderTest(
        channelId: fixture.channelId,
        width: headerWidth ?? width,
        memberListAvailable: memberListAvailable,
        forceVoiceCallStyle: forceVoiceCallStyle,
      ),
    ),
  );
  // Streams in the overrides (thread membership, unread state) arrive over
  // the first few frames.
  for (int i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  return handle;
}

/// The header under test, [width] wide. Pump it again with another width
/// or channel to resize or switch without remounting the header.
Widget headerUnderTest({
  required String channelId,
  required double width,
  bool memberListAvailable = true,
  bool forceVoiceCallStyle = false,
}) => SizedBox(
  width: width,
  child: ChannelMemberListAvailability(
    available: memberListAvailable,
    child: ChannelHeader(
      channelId: channelId,
      forceVoiceCallStyle: forceVoiceCallStyle,
    ),
  ),
);

/// The app around a header under test.
Widget headerTestApp({
  required ProviderContainer container,
  required Widget child,
  double textScale = 1,
}) {
  final FluxerColorTheme colorTheme = buildDarkColorTheme();
  return UncontrolledProviderScope(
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
      builder: (BuildContext context, Widget? app) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: app!,
      ),
      home: Scaffold(
        body: Align(alignment: Alignment.topCenter, child: child),
      ),
    ),
  );
}

/// Lets timers run out and unmounts the tree.
Future<void> endHeaderTest(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 1));
}
