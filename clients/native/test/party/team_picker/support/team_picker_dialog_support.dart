import 'dart:ui' show FlutterView;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_length_limits_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_blocked_provider.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_text_chat_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/team_picker/team_picker_announcer.dart';
import 'package:fluxer_app/party/team_picker/team_picker_dialog.dart';
import 'package:fluxer_app/party/team_picker/team_picker_post_actions.dart';
import 'package:fluxer_app/party/team_picker/team_picker_poster.dart';
import 'package:fluxer_app/party/team_picker/team_picker_random.dart';
import 'package:fluxer_app/party/team_picker/team_picker_roster.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_account_user_id.dart';
import '../../../helpers/test_l10n.dart';
import '../../gateway_live/support/fake_gateway_link.dart';
import '../../voice_status_chip/support/chip_test_support.dart';
import 'team_picker_test_support.dart';

class _NoDms extends DmViewModel {
  @override
  DmViewState build() => const DmViewState(
    conversations: <DmConversation>[],
    friendsList: [],
    activeTab: FriendsTab.online,
    searchQuery: '',
  );
}

class _Online extends GatewayReady {
  _Online(this._ready);

  final bool _ready;

  @override
  bool build() => _ready;
}

/// The picker in a call with "Player 0" to "Player 3" and nothing between
/// the player and the chat, unless the test says otherwise.
class PickerHarness {
  PickerHarness(this.tester);

  final WidgetTester tester;
  final FakePoster poster = FakePoster();
  final FakeGatewayLink link = FakeGatewayLink();
  final FakeNames names = FakeNames();
  final ChipTestSession session = ChipTestSession(kChipConnected);
  final List<String> announced = <String>[];
  final List<String> copied = <String>[];
  late final ProviderContainer container;
  late BuildContext pageContext;

  List<Override> overrides({
    bool online = true,
    ChannelMessagePermissions permissions = ChannelMessagePermissions.all,
    bool textChat = true,
    bool slowmode = false,
    Stream<bool>? slowmodeChanges,
    int maxLength = 2000,
  }) => <Override>[
    ...chipCallOverrides(session: session),
    fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
    dmViewModelProvider.overrideWith(_NoDms.new),
    gatewayReadyProvider.overrideWith(() => _Online(online)),
    ...link.overrides,
    maxMessageLengthProvider.overrideWithValue(maxLength),
    channelMessagePermissionsProvider(
      kPickerChannelId,
    ).overrideWith((Ref ref) => permissions),
    voiceChannelTextChatSupportedProvider(
      kPickerChannelId,
    ).overrideWith((Ref ref) => textChat),
    isSlowmodeBlockedProvider(kPickerChannelId).overrideWith(
      (Ref ref) => slowmodeChanges ?? Stream<bool>.value(slowmode),
    ),
    teamPickerPosterProvider.overrideWithValue(poster),
    teamPickerRandomProvider.overrideWithValue(countingRandom()),
    teamPickerNamesProvider.overrideWith(
      (Ref ref, TeamPickerNamesKey key) => names.watch(key),
    ),
    teamPickerAnnounceProvider.overrideWithValue((
      FlutterView view,
      String message,
      TextDirection textDirection,
    ) async {
      announced.add(message);
    }),
  ];

  /// Pumps [home] with the call already running.
  Future<void> pumpPage(
    Widget home, {
    List<Override>? overrides,
    Size size = const Size(800, 900),
    double textScale = 1,
    int people = 4,
  }) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = size;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (MethodCall call) async {
        if (call.method == 'Clipboard.setData') {
          copied.add(
            (call.arguments as Map<Object?, Object?>)['text']! as String,
          );
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    for (int i = 0; i < people; i++) {
      names.put('p$i', 'Player $i');
    }
    await tester.pumpWidget(
      chipTestApp(
        disableAnimations: true,
        overrides: overrides ?? this.overrides(),
        child: Builder(
          builder: (BuildContext context) {
            pageContext = context;
            return home;
          },
        ),
      ),
    );
    container = ProviderScope.containerOf(pageContext)
      ..switchAccount(kTestAccountUserId)
      ..joinCall(<String>[for (int i = 0; i < people; i++) 'p$i']);
    await tester.pumpAndSettle();
  }

  /// Opens the dialog over an empty page.
  Future<void> open({
    List<Override>? overrides,
    Size size = const Size(800, 900),
    double textScale = 1,
    int people = 4,
  }) async {
    await pumpPage(
      const SizedBox.expand(),
      overrides: overrides,
      size: size,
      textScale: textScale,
      people: people,
    );
    showPartyTeamPicker(pageContext, call: kPickerCall).ignore();
    await tester.pumpAndSettle();
    expect(find.byType(TeamPickerBody), findsOneWidget);
  }

  /// Scrolls to [finder] and taps it.
  Future<void> tap(Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> tapText(String text) => tap(find.text(text));

  /// Rolls, for the first time or again.
  Future<void> roll() async {
    final Finder first = find.text(testL10n.partyTeamPickerRoll);
    await tap(
      first.evaluate().isEmpty
          ? find.text(testL10n.partyTeamPickerRollAgain)
          : first,
    );
    // "Post to chat" ignores a press right after a roll.
    await tester.pump(kTeamPickerPostDelay);
  }

  Future<void> answer(TeamPickerPostOutcome outcome) async {
    poster.answer(outcome);
    await tester.pumpAndSettle();
  }

  Future<void> close() async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(minutes: 10));
  }
}

/// Every semantics label on the screen.
Iterable<String> semanticsLabels(WidgetTester tester) sync* {
  final List<SemanticsNode> pending = <SemanticsNode>[
    tester.binding.renderViews.first.owner!.semanticsOwner!.rootSemanticsNode!,
  ];
  while (pending.isNotEmpty) {
    final SemanticsNode node = pending.removeLast();
    yield node.label;
    node.visitChildren((SemanticsNode child) {
      pending.add(child);
      return true;
    });
  }
}
