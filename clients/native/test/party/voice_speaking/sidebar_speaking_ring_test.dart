// Tests override family providers for one participant list.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/collapsed_voice_participants.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/voice_channel_participants.dart';
import 'package:fluxer_app/features/guilds/providers/guild_permissions_provider.dart';
import 'package:fluxer_app/features/ui/voice/voice_speaking_ring.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/voice_speaking/speaking_avatar_ring.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_settings.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_user_ids_provider.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_account_user_id.dart';
import '../../helpers/test_l10n.dart';
import 'support/voice_speaking_fakes.dart';

const String _guild = 'g-1';
const String _channel = 'voice-1';
const String _otherChannel = 'voice-2';

VoiceSidebarParticipant _participant(String userId, String channelId) =>
    VoiceSidebarParticipant(
      userId: userId,
      displayName: 'User $userId',
      avatarUrl: null,
      primaryVoice: VoiceState(
        userId: userId,
        channelId: channelId,
        connectionId: 'conn-$userId',
      ),
    );

const VoiceSidebarVoiceFlags _noFlags = VoiceSidebarVoiceFlags(
  selfMute: false,
  selfDeaf: false,
  selfVideo: false,
  selfStream: false,
  guildMute: false,
  guildDeaf: false,
);

List<Override> _overrides() {
  final Map<String, List<String>> users = <String, List<String>>{
    _channel: <String>['1', '2', '3'],
    _otherChannel: <String>['4'],
  };
  return <Override>[
    fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
    inputModalityOverride(touch: false),
    guildPermissionsProvider(
      kTestAccountUserId,
    ).overrideWithBuild((Ref ref, GuildPermissions _) => <String, int>{}),
    voiceSpeakingUserIdsProvider.overrideWith(
      (Ref ref) => ref.watch(testSpeakingProvider),
    ),
    for (final MapEntry<String, List<String>> entry in users.entries) ...[
      voiceChannelSidebarParticipantsProvider(
        voiceChannelParticipantsFamilyKey(_guild, entry.key),
      ).overrideWithValue(<VoiceSidebarParticipant>[
        for (final String id in entry.value) _participant(id, entry.key),
      ]),
      for (final String id in entry.value)
        voiceSidebarVoiceFlagsProvider(
          voiceSidebarVoiceFlagsKey(
            guildId: _guild,
            channelId: entry.key,
            userId: id,
          ),
        ).overrideWithValue(_noFlags),
    ],
  ];
}

Widget _desktop(Widget child) => MediaQuery(
  data: const MediaQueryData(size: Size(1400, 900)),
  child: Scaffold(body: SizedBox(width: 240, child: child)),
);

Finder _ringOf(String userId) => find.byWidgetPredicate(
  (Widget w) => w is PartySidebarSpeakingRing && w.userId == userId,
);

bool _ringShown(WidgetTester tester, String userId) {
  final AnimatedOpacity fade = tester.widget<AnimatedOpacity>(
    find.descendant(
      of: _ringOf(userId),
      matching: find.byType(AnimatedOpacity),
    ),
  );
  return fade.opacity > 0;
}

VoiceSpeakingUserIds _speaking(Set<String> users) =>
    VoiceSpeakingUserIds(guildId: _guild, channelId: _channel, speaking: users);

ProviderContainer _container(WidgetTester tester, Finder at) =>
    ProviderScope.containerOf(tester.element(at));

void main() {
  testWidgets('only the speaking user in the connected channel gets the ring', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: _overrides(),
        child: _desktop(
          const Column(
            children: <Widget>[
              VoiceChannelParticipantsList(
                guildId: _guild,
                channelId: _channel,
              ),
              VoiceChannelParticipantsList(
                guildId: _guild,
                channelId: _otherChannel,
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pump();
    for (final String id in <String>['1', '2', '3', '4']) {
      expect(_ringShown(tester, id), isFalse, reason: 'user $id');
    }

    // User 4 "speaking" is impossible to hear from voice-2; the provider
    // only covers the connected channel, so it must not show there.
    _container(tester, _ringOf('1')).read(testSpeakingProvider.notifier).value =
        _speaking(<String>{'2', '4'});
    await tester.pump();

    expect(_ringShown(tester, '1'), isFalse);
    expect(_ringShown(tester, '2'), isTrue);
    expect(_ringShown(tester, '3'), isFalse);
    expect(_ringShown(tester, '4'), isFalse);
    Semantics semanticsOf(String id) => tester.widget<Semantics>(
      find.descendant(of: _ringOf(id), matching: find.byType(Semantics)).first,
    );
    expect(
      semanticsOf('2').properties.value,
      testL10n.voiceParticipantSpeaking,
    );
    expect(semanticsOf('1').properties.value, isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a speaker change rebuilds only the rows whose state changed', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: _overrides(),
        child: _desktop(
          const VoiceChannelParticipantsList(
            guildId: _guild,
            channelId: _channel,
          ),
        ),
      ),
    );
    await tester.pump();

    final Map<String, int> ringBuilds = <String, int>{};
    int tileBuilds = 0;
    debugOnRebuildDirtyWidget = (Element element, bool builtOnce) {
      final Widget widget = element.widget;
      if (widget is PartySidebarSpeakingRing) {
        ringBuilds.update(widget.userId, (int n) => n + 1, ifAbsent: () => 1);
      }
      if (widget.runtimeType.toString() == '_VoiceChannelParticipantTile') {
        tileBuilds++;
      }
    };
    addTearDown(() => debugOnRebuildDirtyWidget = null);

    _container(tester, _ringOf('1')).read(testSpeakingProvider.notifier).value =
        _speaking(<String>{'1'});
    await tester.pump();
    expect(ringBuilds, <String, int>{'1': 1});
    expect(tileBuilds, 0);

    ringBuilds.clear();
    _container(tester, _ringOf('1')).read(testSpeakingProvider.notifier).value =
        _speaking(<String>{'1', '3'});
    await tester.pump();
    expect(ringBuilds, <String, int>{'3': 1});
    expect(tileBuilds, 0);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('with the setting off the channel list shows no ring', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: _overrides(),
        child: _desktop(
          const VoiceChannelParticipantsList(
            guildId: _guild,
            channelId: _channel,
          ),
        ),
      ),
    );
    await tester.pump();
    final ProviderContainer c = _container(tester, _ringOf('1'));
    c.read(testSpeakingProvider.notifier).value = _speaking(<String>{'1'});
    await tester.pump();
    expect(_ringShown(tester, '1'), isTrue);

    c
        .read(partySettingProvider(kPartySidebarSpeakingRings).notifier)
        .set(false);
    await tester.pump();
    expect(
      find.descendant(
        of: _ringOf('1'),
        matching: find.byType(VoiceSpeakingRingOverlay),
      ),
      findsNothing,
    );
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the phone layout of the channel list shows the ring too', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: _overrides(),
        child: const Scaffold(
          body: VoiceChannelParticipantsList(
            guildId: _guild,
            channelId: _channel,
          ),
        ),
      ),
    );
    await tester.pump();
    _container(tester, _ringOf('1')).read(testSpeakingProvider.notifier).value =
        _speaking(<String>{'3'});
    await tester.pump();
    expect(_ringShown(tester, '1'), isFalse);
    expect(_ringShown(tester, '3'), isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the collapsed avatar row shows the ring', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: _overrides(),
        child: _desktop(
          const CollapsedVoiceParticipants(
            guildId: _guild,
            channelIds: <String>[_channel, _otherChannel],
          ),
        ),
      ),
    );
    await tester.pump();
    expect(_ringShown(tester, '2'), isFalse);

    _container(tester, _ringOf('2')).read(testSpeakingProvider.notifier).value =
        _speaking(<String>{'2'});
    await tester.pump();
    expect(_ringShown(tester, '1'), isFalse);
    expect(_ringShown(tester, '2'), isTrue);
    expect(_ringShown(tester, '4'), isFalse);
    // Drawn inside the avatar, where the overlapping stack cannot cut it.
    final PartySidebarSpeakingRing widget = tester.widget(_ringOf('2'));
    expect(widget.outside, isFalse);
    expect(tester.getRect(_ringOf('2')).size, const Size.square(28));
    expect(
      tester.getRect(
        find.descendant(
          of: _ringOf('2'),
          matching: find.byType(AnimatedOpacity),
        ),
      ),
      tester.getRect(_ringOf('2')),
    );
    // Inside the avatar the ring would sit on the picture; a band of the
    // sidebar colour inside it keeps it on a known surface, so its 3:1
    // against the sidebar holds there too.
    final BuildContext context = tester.element(_ringOf('2'));
    final Color sidebar = context.colors.channelSidebarBackground;
    Border borderOf(Finder f) =>
        (tester.widget<DecoratedBox>(f).decoration as BoxDecoration).border!
            as Border;
    final Finder backing = find.descendant(
      of: _ringOf('2'),
      matching: find.byKey(
        const ValueKey<String>('party-speaking-ring-backing'),
      ),
    );
    expect(backing, findsOneWidget);
    expect(borderOf(backing).top.color, sidebar);
    final Border ring = borderOf(
      find
          .descendant(
            of: find.descendant(
              of: _ringOf('2'),
              matching: find.byType(AnimatedOpacity),
            ),
            matching: find.byType(DecoratedBox),
          )
          .first,
    );
    expect(ring.top.width, kPartySpeakingRingWidth);
    expect(
      contrastRatioOver(
        ring.top.color,
        sidebar,
        base: context.colors.backgroundPrimary,
      ),
      greaterThanOrEqualTo(kWcagMinimumNonTextContrast),
    );
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
