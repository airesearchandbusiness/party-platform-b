// Tests override family providers for one participant row.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/voice_channel_participants.dart';
import 'package:fluxer_app/features/guilds/providers/guild_permissions_provider.dart';
import 'package:fluxer_app/features/ui/voice/fluxer_live_badge.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_grid/desktop_tile_nameplate.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_tile_nameplate.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/utils/participant/participant_semantics_label.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_badges/voice_participant_badges.dart';
import 'package:fluxer_app/party/voice_speaking/voice_speaking_user_ids_provider.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_account_user_id.dart';
import '../../helpers/test_l10n.dart';

typedef B = VoiceParticipantBadge;

const String _guild = 'g-1';
const String _channel = 'voice-1';
const Key _lockKey = ValueKey<String>('self-transmit-server-lock');

Finder _badge(B b) =>
    find.byKey(ValueKey<String>('party-voice-badge-${b.name}'));

VoiceSidebarVoiceFlags _flags({
  bool selfMute = false,
  bool selfDeaf = false,
  bool selfVideo = false,
  bool selfStream = false,
  bool guildMute = false,
  bool guildDeaf = false,
}) => VoiceSidebarVoiceFlags(
  selfMute: selfMute,
  selfDeaf: selfDeaf,
  selfVideo: selfVideo,
  selfStream: selfStream,
  guildMute: guildMute,
  guildDeaf: guildDeaf,
);

List<Override> _listOverrides(
  VoiceSidebarVoiceFlags flags, {
  required bool touch,
}) => <Override>[
  fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
  inputModalityOverride(touch: touch),
  guildPermissionsProvider(
    kTestAccountUserId,
  ).overrideWithBuild((Ref ref, GuildPermissions _) => <String, int>{}),
  voiceSpeakingUserIdsProvider.overrideWithValue(VoiceSpeakingUserIds.none),
  voiceChannelSidebarParticipantsProvider(
    voiceChannelParticipantsFamilyKey(_guild, _channel),
  ).overrideWithValue(const <VoiceSidebarParticipant>[
    VoiceSidebarParticipant(
      userId: 'u-alex',
      displayName: 'Alex',
      avatarUrl: null,
      primaryVoice: VoiceState(userId: 'u-alex', connectionId: 'c-alex'),
    ),
  ]),
  voiceSidebarVoiceFlagsProvider(
    voiceSidebarVoiceFlagsKey(
      guildId: _guild,
      channelId: _channel,
      userId: 'u-alex',
    ),
  ).overrideWithValue(flags),
];

Future<void> _pumpList(
  WidgetTester tester,
  VoiceSidebarVoiceFlags flags, {
  required bool touch,
}) async {
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: _listOverrides(flags, touch: touch),
      child: const MediaQuery(
        data: MediaQueryData(size: Size(1400, 900)),
        child: Scaffold(
          body: SizedBox(
            width: 240,
            child: VoiceChannelParticipantsList(
              guildId: _guild,
              channelId: _channel,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

/// The labels of semantics nodes that mention Alex.
List<String> _rowLabels() => <String>[
  for (final SemanticsNode n
      in find.semantics
          .byPredicate((SemanticsNode n) => n.label.contains('Alex'))
          .evaluate())
    n.label,
];

Widget _themed(Widget child, {double width = 400}) {
  final colorTheme = buildDarkColorTheme();
  return MaterialApp(
    locale: kTestLocale,
    localizationsDelegates: fluxerLocalizationsDelegates,
    supportedLocales: FluxerLocalizations.supportedLocales,
    theme: buildFluxerTheme(
      colorTheme: colorTheme,
      textTheme: FluxerTextTheme.fromColors(colorTheme),
      layoutTheme: FluxerLayoutTheme.scaled(),
    ),
    home: Scaffold(
      body: Center(
        child: SizedBox(width: width, child: child),
      ),
    ),
  );
}

void main() {
  group('channel list', () {
    final List<(String, VoiceSidebarVoiceFlags, List<B>, String)>
    rows = <(String, VoiceSidebarVoiceFlags, List<B>, String)>[
      (
        'server mute',
        _flags(guildMute: true, selfMute: true),
        <B>[B.serverMuted],
        'Muted by server',
      ),
      ('self mute', _flags(selfMute: true), <B>[B.selfMuted], 'Muted'),
      (
        'server deafen',
        _flags(guildDeaf: true),
        <B>[B.serverDeafened],
        'Deafened by server',
      ),
      ('self deafen', _flags(selfDeaf: true), <B>[B.selfDeafened], 'Deafened'),
      ('video', _flags(selfVideo: true), <B>[B.video], 'Camera on'),
      ('streaming', _flags(selfStream: true), <B>[B.streaming], 'Streaming'),
      (
        'all at once',
        _flags(
          guildMute: true,
          selfMute: true,
          guildDeaf: true,
          selfDeaf: true,
          selfVideo: true,
          selfStream: true,
        ),
        <B>[B.serverMuted, B.serverDeafened, B.video, B.streaming],
        'Muted by server, Deafened by server, Camera on, Streaming',
      ),
    ];
    for (final bool touch in <bool>[false, true]) {
      final String layout = touch ? 'touch' : 'desktop';
      for (final (
            String name,
            VoiceSidebarVoiceFlags flags,
            List<B> badges,
            String words,
          )
          in rows) {
        testWidgets('$layout: $name', (WidgetTester tester) async {
          final SemanticsHandle handle = tester.ensureSemantics();
          await _pumpList(tester, flags, touch: touch);
          for (final B b in B.values) {
            expect(
              _badge(b),
              badges.contains(b) ? findsOneWidget : findsNothing,
              reason: b.name,
            );
          }
          final bool server =
              badges.contains(B.serverMuted) ||
              badges.contains(B.serverDeafened);
          expect(
            find.byKey(_lockKey),
            server
                ? findsNWidgets(
                    badges.where(voiceParticipantBadgeIsServerImposed).length,
                  )
                : findsNothing,
          );
          if (badges.contains(B.streaming)) {
            expect(find.byType(FluxerLiveBadge), findsOneWidget);
          }
          // The badge words follow the name in the row's label.
          expect(_rowLabels(), <String>['Alex\n$words']);
          // Desktop draws the badges at 16 px, the phone layout at 14.
          final Finder glyphs = find.descendant(
            of: _badge(badges.first),
            matching: find.byType(PhosphorIcon),
          );
          if (glyphs.evaluate().isNotEmpty) {
            expect(
              tester.widget<PhosphorIcon>(glyphs.first).size,
              touch ? 14 : 16,
            );
          }
          handle.dispose();
        });
      }

      testWidgets('$layout: no badges when every flag is off', (
        WidgetTester tester,
      ) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        await _pumpList(tester, _flags(), touch: touch);
        for (final B b in B.values) {
          expect(_badge(b), findsNothing);
        }
        expect(find.byKey(_lockKey), findsNothing);
        expect(_rowLabels(), <String>['Alex']);
        handle.dispose();
      });
    }

    testWidgets('desktop keeps its danger red and muted grey', (
      WidgetTester tester,
    ) async {
      await _pumpList(
        tester,
        _flags(guildMute: true, selfDeaf: true),
        touch: false,
      );
      Color? colorOf(B b) => tester
          .widget<PhosphorIcon>(
            find
                .descendant(of: _badge(b), matching: find.byType(PhosphorIcon))
                .first,
          )
          .color;
      expect(colorOf(B.serverMuted), const Color(0xFFEF4444));
      expect(colorOf(B.selfDeafened), isNot(const Color(0xFFEF4444)));
    });
  });

  group('call tiles', () {
    final Map<String, VoiceState> lockCases = <String, VoiceState>{
      'mute': const VoiceState(userId: 'u', mute: true),
      'suppress': const VoiceState(userId: 'u', suppress: true),
      'deaf': const VoiceState(userId: 'u', deaf: true),
    };
    final Map<String, VoiceState> plainCases = <String, VoiceState>{
      'selfMute': const VoiceState(userId: 'u', selfMute: true),
      'selfDeaf': const VoiceState(userId: 'u', selfDeaf: true),
    };

    Widget touchTile(VoiceState v) =>
        _themed(VoiceTouchTileNameplate(voice: v, display: 'Alex'));
    Widget desktopTile(VoiceState v, {double width = 400}) => _themed(
      VoiceDesktopTileNameplate(
        voice: v,
        display: 'Alex',
        tileWidth: width,
        showConnectionId: false,
      ),
      width: width,
    );

    for (final (String kind, Widget Function(VoiceState) build)
        in <(String, Widget Function(VoiceState))>[
          ('touch', touchTile),
          ('desktop', desktopTile),
        ]) {
      lockCases.forEach((String name, VoiceState v) {
        testWidgets('$kind: lock for $name', (WidgetTester tester) async {
          await tester.pumpWidget(build(v));
          expect(find.byKey(_lockKey), findsOneWidget);
        });
      });
      plainCases.forEach((String name, VoiceState v) {
        testWidgets('$kind: no lock for $name', (WidgetTester tester) async {
          await tester.pumpWidget(build(v));
          expect(find.byKey(_lockKey), findsNothing);
          expect(
            _badge(name == 'selfMute' ? B.selfMuted : B.selfDeafened),
            findsOneWidget,
          );
        });
      });

      testWidgets('$kind: tooltip says "Muted by server"', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(build(lockCases['mute']!));
        await tester.longPress(_badge(B.serverMuted));
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.text('Muted by server'), findsOneWidget);
        expect(find.text('Community muted'), findsNothing);
      });

      testWidgets('$kind: no camera or Live badge on the nameplate', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(
          build(
            const VoiceState(userId: 'u', selfVideo: true, selfStream: true),
          ),
        );
        expect(_badge(B.video), findsNothing);
        expect(_badge(B.streaming), findsNothing);
      });
    }

    for (final double width in <double>[100, 400]) {
      testWidgets('desktop at tile width $width: no overflow', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(
          desktopTile(
            const VoiceState(
              userId: 'u',
              mute: true,
              deaf: true,
              isMobile: true,
            ),
            width: width,
          ),
        );
        expect(tester.takeException(), isNull);
        expect(find.byKey(_lockKey), findsNWidgets(2));
      });
    }
  });

  group('voiceParticipantSemanticsLabel', () {
    test('speaking, server mute and camera', () {
      expect(
        voiceParticipantSemanticsLabel(
          l10n: testL10n,
          display: 'Alex',
          voice: const VoiceState(
            userId: 'u',
            mute: true,
            selfMute: true,
            selfVideo: true,
          ),
          speaking: true,
        ),
        'Alex, Speaking, Muted by server, Camera on',
      );
    });

    test('streaming and self deafen, not speaking', () {
      expect(
        voiceParticipantSemanticsLabel(
          l10n: testL10n,
          display: 'Alex',
          voice: const VoiceState(
            userId: 'u',
            selfDeaf: true,
            selfStream: true,
          ),
          speaking: false,
        ),
        'Alex, Deafened, Streaming',
      );
    });
  });
}
