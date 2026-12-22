// Tests override family providers for one participant list.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/core/theme/themes/light.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/collapsed_voice_participants.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/voice_channel_participants.dart';
import 'package:fluxer_app/features/guilds/providers/guild_permissions_provider.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_marker.dart';
import 'package:fluxer_app/party/shot_caller/shot_callers_provider.dart';
import 'package:fluxer_app/party/theme/contrast.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_settings.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_user_ids_provider.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_account_user_id.dart';
import '../../helpers/test_l10n.dart';
import '../voice_speaking/support/voice_speaking_fakes.dart';

const String _guild = 'g-1';
const String _channel = 'voice-1';
const String _otherChannel = 'voice-2';

final Finder _glyph = find.byIcon(PhosphorIconsFill.megaphone);

Finder _markerOf(String userId, [String channelId = _channel]) =>
    find.byWidgetPredicate(
      (Widget w) =>
          w is PartyShotCallerMarker &&
          w.userId == userId &&
          w.channelId == channelId,
    );

Finder _glyphOf(String userId, [String channelId = _channel]) =>
    find.descendant(of: _markerOf(userId, channelId), matching: _glyph);

List<Override> _overrides() => <Override>[
  fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
  inputModalityOverride(touch: false),
  voiceSessionProvider.overrideWith(() => FakeVoiceSession(inGuildVoice)),
  guildPermissionsProvider(
    kTestAccountUserId,
  ).overrideWithBuild((Ref ref, GuildPermissions _) => <String, int>{}),
  voiceSpeakingUserIdsProvider.overrideWith(
    (Ref ref) => ref.watch(testSpeakingProvider),
  ),
  for (final String channel in <String>[_channel, _otherChannel]) ...<Override>[
    voiceChannelSidebarParticipantsProvider(
      voiceChannelParticipantsFamilyKey(_guild, channel),
    ).overrideWithValue(<VoiceSidebarParticipant>[
      for (final String id in <String>['1', '2'])
        VoiceSidebarParticipant(
          userId: id,
          displayName: 'User $id',
          avatarUrl: null,
          primaryVoice: VoiceState(
            userId: id,
            channelId: channel,
            connectionId: 'conn-$channel-$id',
          ),
        ),
    ]),
    for (final String id in <String>['1', '2'])
      voiceSidebarVoiceFlagsProvider(
        voiceSidebarVoiceFlagsKey(
          guildId: _guild,
          channelId: channel,
          userId: id,
        ),
      ).overrideWithValue(
        const VoiceSidebarVoiceFlags(
          selfMute: false,
          selfDeaf: false,
          selfVideo: false,
          selfStream: false,
          guildMute: false,
          guildDeaf: false,
        ),
      ),
  ],
];

const Widget _lists = Column(
  children: <Widget>[
    VoiceChannelParticipantsList(guildId: _guild, channelId: _channel),
    VoiceChannelParticipantsList(guildId: _guild, channelId: _otherChannel),
  ],
);

Future<ProviderContainer> _pump(
  WidgetTester tester,
  Widget child, {
  bool desktop = true,
}) async {
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: _overrides(),
      child: MediaQuery(
        data: MediaQueryData(
          size: desktop ? const Size(1400, 900) : const Size(390, 844),
          disableAnimations: true,
        ),
        child: Scaffold(body: SizedBox(width: 240, child: child)),
      ),
    ),
  );
  await tester.pump();
  return ProviderScope.containerOf(tester.element(find.byType(Scaffold)));
}

void _toggle(ProviderContainer c, String id) =>
    c.read(partyShotCallersProvider.notifier).toggle(id);

void main() {
  for (final bool desktop in <bool>[true, false]) {
    testWidgets('${desktop ? 'desktop' : 'phone'}: only the marked person in '
        'the current call has it, and nothing moves', (
      WidgetTester tester,
    ) async {
      final ProviderContainer c = await _pump(tester, _lists, desktop: desktop);
      expect(_glyph, findsNothing);
      final Rect avatar = tester.getRect(_markerOf('1'));
      final Rect name = tester.getRect(find.text('User 1').first);
      final Element avatarElement = tester.element(
        find.descendant(
          of: _markerOf('1'),
          matching: find.byType(FluxerAvatar),
        ),
      );

      _toggle(c, '1');
      await tester.pump();
      expect(_glyphOf('1'), findsOneWidget);
      expect(_glyph, findsOneWidget);
      expect(tester.getRect(_markerOf('1')), avatar);
      expect(tester.getRect(find.text('User 1').first), name);
      // The avatar was not mounted again.
      expect(avatarElement.mounted, isTrue);
      final Rect glyph = tester.getRect(_glyphOf('1'));
      expect(glyph.size, const Size.square(kPartyShotCallerGlyphSize));
      expect(glyph.center.dx, greaterThan(avatar.center.dx));
      expect(glyph.center.dy, greaterThan(avatar.center.dy));
      expect(glyph.right, lessThan(name.left));

      _toggle(c, '1');
      await tester.pump();
      expect(_glyph, findsNothing);
      expect(avatarElement.mounted, isTrue);
      await releaseTestWidgetTree(tester);
    });
  }

  testWidgets('read once, with the name', (WidgetTester tester) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ProviderContainer c = await _pump(tester, _lists);
    _toggle(c, '1');
    await tester.pump();
    expect(
      find.bySemanticsLabel(
        RegExp(RegExp.escape(testL10n.partyShotCallerMarkerLabel)),
      ),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate(
        (Widget w) =>
            w is Semantics &&
            w.properties.label == testL10n.partyShotCallerMarkerLabel,
      ),
      findsOneWidget,
    );
    semantics.dispose();
    await releaseTestWidgetTree(tester);
  });

  testWidgets('shown with the speaking rings off', (WidgetTester tester) async {
    final ProviderContainer c = await _pump(tester, _lists);
    c
        .read(partySettingProvider(kPartySidebarSpeakingRings).notifier)
        .set(false);
    _toggle(c, '2');
    await tester.pump();
    expect(_glyphOf('2'), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('not on the overlapping avatars of a collapsed list', (
    WidgetTester tester,
  ) async {
    final ProviderContainer c = await _pump(
      tester,
      const CollapsedVoiceParticipants(
        guildId: _guild,
        channelIds: <String>[_channel],
      ),
    );
    _toggle(c, '1');
    await tester.pump();
    expect(find.byType(FluxerAvatar), findsWidgets);
    expect(_glyph, findsNothing);
    await releaseTestWidgetTree(tester);
  });

  for (final (String name, FluxerColorTheme colors)
      in <(String, FluxerColorTheme)>[
        ('dark', buildDarkColorTheme()),
        ('light', buildLightColorTheme()),
      ]) {
    testWidgets('$name: on the left of the avatar in right-to-left text, and '
        'readable on its circle', (WidgetTester tester) async {
      await tester.pumpWidget(
        pumpFluxerApp(
          theme: buildFluxerTheme(
            colorTheme: colors,
            textTheme: FluxerTextTheme.fromColors(colors),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          overrides: _overrides(),
          child: const Directionality(
            textDirection: TextDirection.rtl,
            child: Center(
              child: PartyShotCallerMarker(
                guildId: _guild,
                channelId: _channel,
                userId: '1',
                child: SizedBox.square(dimension: 24),
              ),
            ),
          ),
        ),
      );
      _toggle(ProviderScope.containerOf(tester.element(_markerOf('1'))), '1');
      await tester.pump();
      expect(
        tester.getCenter(_glyphOf('1')).dx,
        lessThan(tester.getCenter(_markerOf('1')).dx),
      );
      final Color? glyph = tester.widget<PhosphorIcon>(_glyphOf('1')).color;
      final BoxDecoration circle =
          tester
                  .widget<Container>(
                    find.descendant(
                      of: _markerOf('1'),
                      matching: find.byType(Container),
                    ),
                  )
                  .decoration!
              as BoxDecoration;
      expect(circle.color!.a, 1);
      expect(
        contrastRatioOver(glyph!, circle.color!),
        greaterThanOrEqualTo(kWcagMinimumNonTextContrast),
      );
      await releaseTestWidgetTree(tester);
    });
  }
}
