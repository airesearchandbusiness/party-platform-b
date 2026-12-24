// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'dart:async';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_translation.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/focus_ring/fluxer_focus_ring.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/lobby_codes/party_code.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_chips.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../helpers/core_test_provider_overrides.dart';
import '../../helpers/input_modality_override.dart';
import '../../helpers/rendered_text_test_helpers.dart';
import '../../helpers/test_l10n.dart';
import 'support/party_code_fakes.dart';

const String _three =
    'connect 203.0.113.5:27015; password scrim\n'
    'server: play.example.net:25565\n'
    'lobby code ABX-291';

String _shown(String label, String code) =>
    label.replaceFirst(code, '\u2066$code\u2069');

void main() {
  late FakeClipboard clipboard;
  late FakeStreamerMode streamer;

  setUp(() {
    clipboard = FakeClipboard();
    streamer = FakeStreamerMode();
  });

  Widget app(
    Message message, {
    bool touch = false,
    double textScale = 1,
    TextDirection direction = TextDirection.ltr,
  }) {
    final colorTheme = buildDarkColorTheme();
    return ProviderScope(
      overrides: mergeProviderOverrides([
        ...copyOverrides(clipboard),
        streamerModeProvider.overrideWith(() => streamer),
        inputModalityOverride(touch: touch),
      ]),
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Scaffold(
          body: Builder(
            builder: (BuildContext context) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(textScale)),
              child: Directionality(
                textDirection: direction,
                child: PartyCodeChips(message: message),
              ),
            ),
          ),
        ),
      ),
    );
  }

  ProviderContainer container(WidgetTester tester) =>
      ProviderScope.containerOf(tester.element(find.byType(PartyCodeChips)));

  Finder icon(PhosphorIconData data) =>
      find.byWidgetPredicate((Widget w) => w is PhosphorIcon && w.icon == data);

  Future<void> finish(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 6));
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpWidget(const SizedBox.shrink());
  }

  testWidgets('one chip per code; a tap copies exactly that one', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(app(codeMessage(_three)));
    await tester.pump();
    final List<String> labels = <String>[
      _shown('Copy connect 203.0.113.5:27015', '203.0.113.5:27015'),
      _shown('Copy play.example.net:25565', 'play.example.net:25565'),
      _shown('Copy ABX-291', 'ABX-291'),
    ];
    for (final String label in labels) {
      await tester.tap(find.text(label));
      await tester.pump();
    }
    expect(clipboard.writes, <String>[
      'connect 203.0.113.5:27015; password scrim',
      'play.example.net:25565',
      'ABX-291',
    ]);
    expect(renderedTextContents(tester).join(), isNot(contains('scrim')));
    await finish(tester);
  });

  testWidgets('screen readers get a button that starts with the visible '
      'words and says what it is', (WidgetTester tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(app(codeMessage(_three)));
    await tester.pump();
    for (final String label in <String>[
      'Copy connect 203.0.113.5:27015 + password',
      'Copy play.example.net:25565, server address',
      'Copy ABX-291, lobby code',
    ]) {
      expect(
        tester.getSemantics(find.bySemanticsLabel(label)),
        isSemantics(
          label: label,
          isButton: true,
          isFocusable: true,
          hasTapAction: true,
        ),
      );
    }
    handle.dispose();
    await tester.pumpWidget(app(codeMessage('connect 203.0.113.5')));
    await tester.pump();
    expect(
      find.text(_shown('Copy connect 203.0.113.5', '203.0.113.5')),
      findsOneWidget,
    );
    await finish(tester);
  });

  testWidgets('no code, or a message on its way: nothing at all', (
    WidgetTester tester,
  ) async {
    for (final Message message in <Message>[
      codeMessage('gg'),
      codeMessage(_three, deliveryState: MessageDeliveryState.sending),
      codeMessage(_three, deliveryState: MessageDeliveryState.failed),
    ]) {
      await tester.pumpWidget(app(message));
      expect(find.byType(FluxerTappable), findsNothing);
      expect(tester.getSize(find.byType(PartyCodeChips)).height, 0);
      expect(
        container(tester).read(partySettingProvider(kPartyCodeChips).exists),
        isFalse,
        reason: 'a plain row watches nothing',
      );
    }
    await finish(tester);
  });

  testWidgets('follows streamer mode and the setting live', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(app(codeMessage('lobby code ABX-291')));
    await tester.pump();
    expect(find.byType(FluxerTappable), findsOneWidget);
    streamer.setOn(value: true);
    await tester.pump();
    expect(find.byType(FluxerTappable), findsNothing);
    streamer.setOn(value: false);
    await tester.pump();
    expect(find.byType(FluxerTappable), findsOneWidget);
    final PartySettingNotifier<bool> setting = container(
      tester,
    ).read(partySettingProvider(kPartyCodeChips).notifier)..set(false);
    await tester.pump();
    expect(find.byType(FluxerTappable), findsNothing);
    setting.set(true);
    await tester.pump();
    expect(find.byType(FluxerTappable), findsOneWidget);
    await finish(tester);
  });

  testWidgets('an edit updates the chip and drops the check mark', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(app(codeMessage('lobby code ABX-291')));
    await tester.pump();
    await tester.tap(find.byType(FluxerTappable));
    await tester.pump();
    expect(icon(PhosphorIconsBold.check), findsOneWidget);
    await tester.pumpWidget(app(codeMessage('lobby code ABX-292')));
    expect(find.text(_shown('Copy ABX-292', 'ABX-292')), findsOneWidget);
    expect(icon(PhosphorIconsBold.check), findsNothing);
    await finish(tester);
  });

  testWidgets('a translated message still copies the original code', (
    WidgetTester tester,
  ) async {
    const String content = 'Raumcode: ABX-291';
    final Message message = Message(
      id: 'm1',
      channelId: kChannel,
      authorId: 'friend',
      authorName: 'Friend',
      content: content,
      timestamp: kNow,
      translation: const MessageTranslation(
        translatedContent: 'Room code: ABY-219',
        sourceLanguageCode: 'de',
        sourceContent: content,
        targetLanguageCode: 'en',
      ),
    );
    expect(message.displayedContent, 'Room code: ABY-219');
    await tester.pumpWidget(app(message));
    await tester.pump();
    await tester.tap(find.byType(FluxerTappable));
    expect(clipboard.writes, <String>['ABX-291']);
    await finish(tester);
  });

  testWidgets('a check mark for two seconds, without changing the width', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(app(codeMessage('lobby code ABX-291')));
    await tester.pump();
    final Size before = tester.getSize(find.byType(FluxerTappable));
    await tester.tap(find.byType(FluxerTappable));
    await tester.pump();
    expect(icon(PhosphorIconsBold.check), findsOneWidget);
    expect(tester.getSize(find.byType(FluxerTappable)), before);
    await tester.pump(const Duration(milliseconds: 1500));
    // Another press starts the two seconds again.
    await tester.tap(find.byType(FluxerTappable));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1500));
    expect(icon(PhosphorIconsBold.check), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 600));
    expect(icon(PhosphorIconsBold.check), findsNothing);
    expect(icon(PhosphorIconsBold.copy), findsOneWidget);
    await finish(tester);
  });

  testWidgets('a failed copy shows no check mark', (WidgetTester tester) async {
    clipboard.onWrite = (_) => throw PlatformException(code: 'busy');
    await tester.pumpWidget(app(codeMessage('lobby code ABX-291')));
    await tester.pump();
    await tester.tap(find.byType(FluxerTappable));
    await tester.pump();
    expect(icon(PhosphorIconsBold.check), findsNothing);
    expect(
      container(tester).read(toastProvider).single.toast.message,
      testL10n.partyLobbyCodesCopyFailed,
    );
    await finish(tester);
  });

  testWidgets('leaves no timer behind', (WidgetTester tester) async {
    await tester.pumpWidget(app(codeMessage('lobby code ABX-291')));
    await tester.pump();
    await tester.tap(find.byType(FluxerTappable));
    await tester.pump();
    // The test fails here if the check mark's timer were still pending.
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a copy that ends after the row is gone does nothing more', (
    WidgetTester tester,
  ) async {
    final Completer<void> slow = Completer<void>();
    clipboard.onWrite = (_) => slow.future;
    await tester.pumpWidget(app(codeMessage('lobby code ABX-291')));
    await tester.pump();
    await tester.tap(find.byType(FluxerTappable));
    await tester.pumpWidget(const SizedBox.shrink());
    slow.complete();
    await tester.pump();
    expect(tester.takeException(), isNull);
  });

  testWidgets('keyboard: Tab focuses it with a ring, Enter and Space copy', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(app(codeMessage('lobby code ABX-291')));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(
      tester
          .widgetList<FluxerFocusRing>(find.byType(FluxerFocusRing))
          .any((FluxerFocusRing ring) => ring.focused),
      isTrue,
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(clipboard.writes, <String>['ABX-291', 'ABX-291']);
    await finish(tester);
  });

  testWidgets('a mouse gets the full address in a tooltip, not the '
      'password', (WidgetTester tester) async {
    await tester.pumpWidget(
      app(codeMessage('connect 203.0.113.5:27015; password scrim')),
    );
    await tester.pump();
    expect(tester.getSize(find.byType(FluxerTappable)).height, 28);
    final TestGesture mouse = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
    );
    await mouse.addPointer(location: const Offset(700, 500));
    await mouse.moveTo(tester.getCenter(find.byType(FluxerTappable)));
    await tester.pump(const Duration(seconds: 1));
    expect(
      find.text('\u2066203.0.113.5:27015\u2069, with password'),
      findsOneWidget,
    );
    expect(renderedTextContents(tester).join(), isNot(contains('scrim')));
    await mouse.removePointer();
    await finish(tester);
  });

  testWidgets('touch gets a bigger chip, and no tooltip to take the long '
      'press', (WidgetTester tester) async {
    await tester.pumpWidget(
      app(codeMessage('lobby code ABX-291'), touch: true),
    );
    await tester.pump();
    expect(find.byType(FluxerTooltip), findsNothing);
    expect(tester.getSize(find.byType(FluxerTappable)).height, 44);
    await finish(tester);
  });

  testWidgets('the longest host fits 400 px with 150% text', (
    WidgetTester tester,
  ) async {
    tester.view
      ..physicalSize = const Size(400, 800)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final String host = '${'${'a' * 31}.' * 3}net';
    expect(host.length, lessThanOrEqualTo(kPartyHostMaxLength));
    await tester.pumpWidget(
      app(
        codeMessage('server: $host:27015\nlobby code ABX-291'),
        textScale: 1.5,
      ),
    );
    await tester.pump();
    expect(find.byType(FluxerTappable), findsNWidgets(2));
    expect(tester.takeException(), isNull);
    expect(
      tester.getSize(find.byType(FluxerTappable).first).width,
      lessThanOrEqualTo(400),
    );
    await finish(tester);
  });

  testWidgets('beside an avatar on a phone, the address and the password '
      'mark are both whole', (WidgetTester tester) async {
    await tester.runAsync(() async {
      final FontLoader loader = FontLoader('IBMPlexSans');
      for (final String style in <String>['Regular', 'Medium', 'SemiBold']) {
        loader.addFont(
          Future<ByteData>.value(
            ByteData.sublistView(
              File('assets/fonts/IBMPlexSans-$style.ttf').readAsBytesSync(),
            ),
          ),
        );
      }
      await loader.load();
    });
    tester.view
      ..physicalSize = const Size(280, 800)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final Finder mark = find.text('+ password');
    final Finder label = find.textContaining('Copy connect');
    bool cut(Finder text) =>
        tester.renderObject<RenderParagraph>(text).didExceedMaxLines;
    await tester.pumpWidget(
      app(codeMessage('connect 203.0.113.5:27015; password x')),
    );
    await tester.pump();
    expect(cut(label), isFalse);
    expect(cut(mark), isFalse);

    // Even a host too long for the line leaves the mark.
    await tester.pumpWidget(
      app(
        codeMessage('connect ${'a' * 60}.example.net:27015; password x'),
        textScale: 1.5,
      ),
    );
    await tester.pump();
    expect(cut(label), isTrue);
    expect(cut(mark), isFalse);
    expect(tester.getRect(mark).right, lessThanOrEqualTo(280));
    expect(tester.takeException(), isNull);
    await finish(tester);
  });

  testWidgets('right to left: the code keeps its order', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      app(codeMessage('lobby code 12-AB'), direction: TextDirection.rtl),
    );
    await tester.pump();
    expect(find.text('Copy \u206612-AB\u2069'), findsOneWidget);
    await tester.tap(find.byType(FluxerTappable));
    expect(clipboard.writes, <String>['12-AB']);
    await finish(tester);
  });
}
