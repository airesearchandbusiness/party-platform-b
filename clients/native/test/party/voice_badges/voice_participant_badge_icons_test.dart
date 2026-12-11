import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/ui/voice/fluxer_live_badge.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_badges/voice_participant_badge_icons.dart';
import 'package:fluxer_app/party/voice_badges/voice_participant_badges.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/test_l10n.dart';

typedef B = VoiceParticipantBadge;

const Key _lockKey = ValueKey<String>('self-transmit-server-lock');
const Color _muted = Color(0xFF888888);
const Color _danger = Color(0xFFEF4444);

Finder _badge(B b) =>
    find.byKey(ValueKey<String>('party-voice-badge-${b.name}'));

Widget _app(
  Widget child, {
  TextDirection direction = TextDirection.ltr,
  TextScaler textScaler = TextScaler.noScaling,
}) {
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
    builder: (BuildContext context, Widget? c) => MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: textScaler),
      child: Directionality(textDirection: direction, child: c!),
    ),
    home: Scaffold(body: Center(child: child)),
  );
}

Widget _row(
  List<B> badges, {
  bool semantics = true,
  double spacing = 4,
  double size = 16,
}) => PartyVoiceBadgeRow(
  badges: badges,
  size: size,
  spacing: spacing,
  mutedColor: _muted,
  dangerColor: _danger,
  semantics: semantics,
);

void main() {
  group('PartyVoiceBadgeIcon', () {
    for (final B b in B.values) {
      testWidgets('${b.name}: lock only when server imposed', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(
          _app(PartyVoiceBadgeIcon(badge: b, size: 16, color: _danger)),
        );
        expect(_badge(b), findsOneWidget);
        final bool server = b == B.serverMuted || b == B.serverDeafened;
        expect(
          find.descendant(of: _badge(b), matching: find.byKey(_lockKey)),
          server ? findsOneWidget : findsNothing,
        );
        if (b == B.streaming) {
          expect(
            find.descendant(
              of: _badge(b),
              matching: find.byType(FluxerLiveBadge),
            ),
            findsOneWidget,
          );
        } else {
          final PhosphorIcon glyph = tester.widget<PhosphorIcon>(
            find
                .descendant(of: _badge(b), matching: find.byType(PhosphorIcon))
                .first,
          );
          expect(glyph.icon, voiceParticipantBadgeGlyph(b));
          expect(glyph.color, _danger);
        }
      });
    }

    testWidgets('tooltip after a long press, and silent for screen readers', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      await tester.pumpWidget(
        _app(
          const PartyVoiceBadgeIcon(
            badge: B.serverMuted,
            size: 16,
            color: _danger,
            tooltip: 'Muted by server',
          ),
        ),
      );
      expect(find.bySemanticsLabel('Muted by server'), findsNothing);
      await tester.longPress(_badge(B.serverMuted));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Muted by server'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('tooltip on mouse hover', (WidgetTester tester) async {
      await tester.pumpWidget(
        _app(
          const PartyVoiceBadgeIcon(
            badge: B.selfDeafened,
            size: 16,
            color: _muted,
            tooltip: 'Deafened',
          ),
        ),
      );
      final TestGesture mouse = await tester.createGesture(
        kind: PointerDeviceKind.mouse,
      );
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(tester.getCenter(_badge(B.selfDeafened)));
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Deafened'), findsOneWidget);
    });

    for (final TextDirection direction in TextDirection.values) {
      testWidgets('lock sits at the end of the glyph (${direction.name})', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(
          _app(
            const PartyVoiceBadgeIcon(
              badge: B.serverMuted,
              size: 18,
              color: _danger,
            ),
            direction: direction,
          ),
        );
        final Rect glyph = tester.getRect(
          find
              .descendant(
                of: _badge(B.serverMuted),
                matching: find.byType(PhosphorIcon),
              )
              .first,
        );
        final Rect lock = tester.getRect(find.byKey(_lockKey));
        final Rect outer = tester.getRect(_badge(B.serverMuted));
        if (direction == TextDirection.rtl) {
          expect(lock.left, lessThan(glyph.left));
          expect(lock.left, closeTo(outer.left, 0.01));
        } else {
          expect(lock.right, greaterThan(glyph.right));
          expect(lock.right, closeTo(outer.right, 0.01));
        }
      });
    }
  });

  group('PartyVoiceBadgeRow', () {
    final Map<List<B>, String> labels = <List<B>, String>{
      <B>[B.serverMuted]: 'Muted by server',
      <B>[B.selfMuted]: 'Muted',
      <B>[B.serverDeafened]: 'Deafened by server',
      <B>[B.selfDeafened]: 'Deafened',
      <B>[B.video]: 'Camera on',
      <B>[B.streaming]: 'Streaming',
      <B>[B.serverMuted, B.selfDeafened, B.video, B.streaming]:
          'Muted by server, Deafened, Camera on, Streaming',
    };
    for (final MapEntry<List<B>, String> row in labels.entries) {
      final List<B> badges = row.key;
      final String label = row.value;
      testWidgets('reads "$label"', (WidgetTester tester) async {
        final SemanticsHandle handle = tester.ensureSemantics();
        await tester.pumpWidget(_app(_row(badges)));
        expect(find.bySemanticsLabel(label), findsOneWidget);
        // The Live badge's own text is not read on top.
        expect(find.bySemanticsLabel('LIVE'), findsNothing);
        await tester.pumpWidget(_app(_row(badges, semantics: false)));
        expect(find.bySemanticsLabel(label), findsNothing);
        expect(find.bySemanticsLabel(RegExp('.+')), findsNothing);
        handle.dispose();
      });
    }

    testWidgets('server badges use the danger colour, the rest muted', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _app(_row(<B>[B.serverMuted, B.selfDeafened, B.video])),
      );
      Color colorOf(B b) => tester
          .widget<PhosphorIcon>(
            find
                .descendant(of: _badge(b), matching: find.byType(PhosphorIcon))
                .first,
          )
          .color!;
      expect(colorOf(B.serverMuted), _danger);
      expect(colorOf(B.selfDeafened), _muted);
      expect(colorOf(B.video), _muted);
    });

    testWidgets('empty badges build nothing', (WidgetTester tester) async {
      await tester.pumpWidget(_app(_row(const <B>[])));
      expect(find.byType(Row), findsNothing);
    });

    testWidgets('the lock never draws over the next icon', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _app(_row(<B>[B.serverMuted, B.serverDeafened, B.video], spacing: 0)),
      );
      final Rect firstLock = tester.getRect(
        find.descendant(
          of: _badge(B.serverMuted),
          matching: find.byKey(_lockKey),
        ),
      );
      final Rect secondLock = tester.getRect(
        find.descendant(
          of: _badge(B.serverDeafened),
          matching: find.byKey(_lockKey),
        ),
      );
      final Rect second = tester.getRect(_badge(B.serverDeafened));
      final Rect third = tester.getRect(_badge(B.video));
      expect(firstLock.right, lessThanOrEqualTo(second.left + 0.01));
      expect(secondLock.right, lessThanOrEqualTo(third.left + 0.01));
    });

    for (final double scale in <double>[1, 2]) {
      testWidgets('no overflow at size 14 in 60 px, text scale $scale', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(
          _app(
            SizedBox(
              width: 60,
              child: Row(
                children: <Widget>[
                  const Expanded(child: SizedBox(height: 14)),
                  _row(<B>[B.serverMuted, B.serverDeafened, B.video], size: 14),
                ],
              ),
            ),
            textScaler: TextScaler.linear(scale),
          ),
        );
        expect(tester.takeException(), isNull);
      });
    }
  });
}
