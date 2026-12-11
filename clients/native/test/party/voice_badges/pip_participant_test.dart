// Tests override family providers for one call.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as database;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/voice_badges/pip_participant.dart';
import 'package:fluxer_app/party/voice_badges/voice_badges_settings.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;

import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';

const String _guild = 'g1';
const String _channel = 'v1';
const Key _lockKey = ValueKey<String>('self-transmit-server-lock');

const VoiceChannelParticipantData _alex = VoiceChannelParticipantData(
  userId: 'u-alex',
  voice: VoiceState(
    userId: 'u-alex',
    guildId: _guild,
    channelId: _channel,
    connectionId: 'c-alex',
    mute: true,
  ),
);

const VoiceChannelParticipantData _sam = VoiceChannelParticipantData(
  userId: 'u-sam',
  voice: VoiceState(
    userId: 'u-sam',
    guildId: _guild,
    channelId: _channel,
    connectionId: 'c-sam',
    selfDeaf: true,
  ),
);

class _InCall extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState(
    isConnected: true,
    guildId: _guild,
    channelId: _channel,
  );
}

class _NotInCall extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

GuildUserDisplay? _displayFor(String userId) => switch (userId) {
  'u-alex' => const GuildUserDisplay(
    displayName: 'Alex',
    accountDisplayName: 'Alex',
    avatarUrl: null,
    avatarColor: null,
  ),
  'u-sam' => const GuildUserDisplay(
    displayName: 'Sam the very long display name that will not fit',
    accountDisplayName: 'Sam',
    avatarUrl: null,
    avatarColor: null,
  ),
  _ => null,
};

List<Override> _overrides({
  List<VoiceChannelParticipantData> participants =
      const <VoiceChannelParticipantData>[_alex, _sam],
  bool inCall = true,
}) => <Override>[
  fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
  voiceSessionProvider.overrideWith(inCall ? _InCall.new : _NotInCall.new),
  voiceChannelParticipantsProvider(
    voiceChannelParticipantsFamilyKey(_guild, _channel),
  ).overrideWith((Ref ref) => participants),
  guildUserDisplayProvider.overrideWith(
    (Ref ref, (String, String?) args) =>
        AsyncValue<GuildUserDisplay?>.data(_displayFor(args.$1)),
  ),
  guildUserDisplayFromDbProvider.overrideWith(
    (Ref ref, (String, String?) args) =>
        AsyncValue<GuildUserDisplay?>.data(_displayFor(args.$1)),
  ),
];

Widget _app(
  Widget child, {
  List<Override>? overrides,
  TextScaler textScaler = TextScaler.noScaling,
}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: overrides ?? _overrides(),
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      builder: (BuildContext context, Widget? c) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: textScaler),
        child: c!,
      ),
      home: Scaffold(
        body: Center(child: SizedBox(width: 120, height: 68, child: child)),
      ),
    ),
  );
}

VoiceState _voice({
  required String userId,
  String? connectionId,
  String? sessionId,
}) => VoiceState(
  userId: userId,
  connectionId: connectionId,
  sessionId: sessionId,
);

void main() {
  group('resolvePipParticipant', () {
    final VoiceChannelParticipantData phone = VoiceChannelParticipantData(
      userId: 'u1',
      voice: _voice(userId: 'u1', connectionId: 'c-phone'),
    );
    final VoiceChannelParticipantData pc = VoiceChannelParticipantData(
      userId: 'u1',
      voice: _voice(userId: 'u1', connectionId: 'c-pc'),
    );
    final VoiceChannelParticipantData noConnection =
        VoiceChannelParticipantData(
          userId: 'u2',
          voice: _voice(userId: 'u2', sessionId: 's2'),
        );
    final List<VoiceChannelParticipantData> list =
        <VoiceChannelParticipantData>[phone, pc, noConnection];

    test('no match', () {
      expect(resolvePipParticipant(list, 'c-other|camera'), isNull);
      expect(
        resolvePipParticipant(
          const <VoiceChannelParticipantData>[],
          'c|camera',
        ),
        isNull,
      );
    });

    test('a tile id that does not parse', () {
      expect(resolvePipParticipant(list, 'c-phone'), isNull);
      expect(resolvePipParticipant(list, 'c-phone|mic'), isNull);
      expect(resolvePipParticipant(list, '|camera'), isNull);
    });

    test('camera and screen-share tiles of the same person', () {
      expect(resolvePipParticipant(list, 'c-pc|camera'), same(pc));
      expect(resolvePipParticipant(list, 'c-pc|screen'), same(pc));
    });

    test('two connections of one person resolve to the right one', () {
      expect(resolvePipParticipant(list, 'c-phone|camera'), same(phone));
      expect(resolvePipParticipant(list, 'c-pc|camera'), same(pc));
    });

    test('falls back to the session id like the tile id does', () {
      expect(resolvePipParticipant(list, 's2|camera'), same(noConnection));
    });
  });

  group('partyPipSemanticsLabel', () {
    test('rows', () {
      expect(
        partyPipSemanticsLabel(returnLabel: 'Return to call'),
        'Return to call',
      );
      expect(
        partyPipSemanticsLabel(returnLabel: 'Return to call', stateLabel: ''),
        'Return to call',
      );
      expect(
        partyPipSemanticsLabel(
          returnLabel: 'Return to call',
          stateLabel: 'Alex, Muted by server',
        ),
        'Return to call, Alex, Muted by server',
      );
    });
  });

  group('PartyPipNameTag', () {
    testWidgets('names the camera tile, with the server lock', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _app(const PartyPipNameTag(tileId: 'c-alex|camera')),
      );
      await tester.pump();
      expect(find.text('Alex'), findsOneWidget);
      expect(
        find.byKey(const ValueKey<String>('party-voice-badge-serverMuted')),
        findsOneWidget,
      );
      expect(find.byKey(_lockKey), findsOneWidget);
    });

    testWidgets('names a screen-share tile, no lock for a self deafen', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _app(const PartyPipNameTag(tileId: 'c-sam|screen')),
      );
      await tester.pump();
      expect(find.textContaining('Sam the very long'), findsOneWidget);
      expect(
        find.byKey(const ValueKey<String>('party-voice-badge-selfDeafened')),
        findsOneWidget,
      );
      expect(find.byKey(_lockKey), findsNothing);
    });

    testWidgets('silent for screen readers and not hit-testable', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      await tester.pumpWidget(
        _app(const PartyPipNameTag(tileId: 'c-alex|camera')),
      );
      await tester.pump();
      expect(find.bySemanticsLabel(RegExp('Alex')), findsNothing);
      expect(
        find.descendant(
          of: find.byType(PartyPipNameTag),
          matching: find.byType(IgnorePointer),
        ),
        findsWidgets,
      );
      handle.dispose();
    });

    final Map<String, Widget Function()> nothing = <String, Widget Function()>{
      'an unknown tile id': () =>
          _app(const PartyPipNameTag(tileId: 'c-nobody|camera')),
      'an empty participant list': () => _app(
        const PartyPipNameTag(tileId: 'c-alex|camera'),
        overrides: _overrides(
          participants: const <VoiceChannelParticipantData>[],
        ),
      ),
      'no participants key (not in a call)': () => _app(
        const PartyPipNameTag(tileId: 'c-alex|camera'),
        overrides: _overrides(inCall: false),
      ),
      'a participant with no name': () => _app(
        const PartyPipNameTag(tileId: 'c-x|camera'),
        overrides: _overrides(
          participants: const <VoiceChannelParticipantData>[
            VoiceChannelParticipantData(
              userId: 'u-x',
              voice: VoiceState(userId: 'u-x', connectionId: 'c-x'),
            ),
          ],
        ),
      ),
    };
    for (final MapEntry<String, Widget Function()> row in nothing.entries) {
      final String name = row.key;
      final Widget Function() build = row.value;
      testWidgets('nothing for $name', (WidgetTester tester) async {
        await tester.pumpWidget(build());
        await tester.pump();
        expect(
          find.descendant(
            of: find.byType(PartyPipNameTag),
            matching: find.byType(DecoratedBox),
          ),
          findsNothing,
        );
        expect(find.byType(Text), findsNothing);
      });
    }

    testWidgets('falls back to the username', (WidgetTester tester) async {
      await tester.pumpWidget(
        _app(
          const PartyPipNameTag(tileId: 'c-x|camera'),
          overrides: _overrides(
            participants: const <VoiceChannelParticipantData>[
              VoiceChannelParticipantData(
                userId: 'u-x',
                user: database.User(
                  id: 'u-x',
                  username: 'xuser',
                  discriminator: '0',
                  bot: false,
                  system: false,
                  status: 'offline',
                  mobile: false,
                  hiddenProfileBadgesJson: '[]',
                ),
                voice: VoiceState(userId: 'u-x', connectionId: 'c-x'),
              ),
            ],
          ),
        ),
      );
      await tester.pump();
      expect(find.text('xuser'), findsOneWidget);
    });

    testWidgets('nothing with the setting off', (WidgetTester tester) async {
      await tester.pumpWidget(
        _app(const PartyPipNameTag(tileId: 'c-alex|camera')),
      );
      await tester.pump();
      expect(find.text('Alex'), findsOneWidget);
      ProviderScope.containerOf(
        tester.element(find.byType(PartyPipNameTag)),
      ).read(partySettingProvider(kPartyPipNames).notifier).set(false);
      await tester.pump();
      expect(find.text('Alex'), findsNothing);
      expect(find.byKey(_lockKey), findsNothing);
    });

    testWidgets('no overflow in a 120x68 PiP at text scale 2', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _app(
          const Stack(
            fit: StackFit.expand,
            children: <Widget>[
              PositionedDirectional(
                start: 6,
                end: 6,
                bottom: 6,
                child: PartyPipNameTag(tileId: 'c-sam|screen'),
              ),
            ],
          ),
          textScaler: const TextScaler.linear(2),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(find.textContaining('Sam the very long'), findsOneWidget);
      final Rect tag = tester.getRect(
        find
            .descendant(
              of: find.byType(PartyPipNameTag),
              matching: find.byType(DecoratedBox),
            )
            .first,
      );
      expect(tag.width, lessThanOrEqualTo(108));
    });
  });

  group('PartyPipSemantics', () {
    Widget pip({required String tileId, required VoidCallback onTap}) =>
        PartyPipSemantics(
          tileId: tileId,
          returnLabel: testL10n.voicePipReturnToCallLabel,
          onTap: onTap,
          child: const ColoredBox(color: Color(0xFF222222)),
        );

    testWidgets('names the person and their state', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      int taps = 0;
      await tester.pumpWidget(
        _app(pip(tileId: 'c-alex|camera', onTap: () => taps++)),
      );
      await tester.pump();
      expect(
        find.bySemanticsLabel('Return to call, Alex, Muted by server'),
        findsOneWidget,
      );
      tester.semantics.tap(
        find.semantics.byLabel('Return to call, Alex, Muted by server'),
      );
      expect(taps, 1);
      handle.dispose();
    });

    testWidgets('names the person with the setting off too', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      await tester.pumpWidget(_app(pip(tileId: 'c-sam|camera', onTap: () {})));
      await tester.pump();
      ProviderScope.containerOf(
        tester.element(find.byType(PartyPipSemantics)),
      ).read(partySettingProvider(kPartyPipNames).notifier).set(false);
      await tester.pump();
      expect(
        find.bySemanticsLabel(
          'Return to call, Sam the very long display name that will not '
          'fit, Deafened',
        ),
        findsOneWidget,
      );
      handle.dispose();
    });

    testWidgets('only "Return to call" without a participant', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      await tester.pumpWidget(
        _app(pip(tileId: 'c-nobody|camera', onTap: () {})),
      );
      await tester.pump();
      expect(find.bySemanticsLabel('Return to call'), findsOneWidget);
      handle.dispose();
    });
  });
}
