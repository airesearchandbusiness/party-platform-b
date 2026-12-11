import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/slowmode_indicator.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_immunity_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_indicator_shake_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/test_l10n.dart';

ProviderContainer _container() {
  final ProviderContainer container = ProviderContainer(
    overrides: [
      chatViewModelProvider.overrideWithValue(
        const ChatViewState(
          channelId: 'channel-1',
          messages: <Message>[],
          replyingTo: null,
          replyMentioning: true,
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
        ),
      ),
      channelByIdProvider('channel-1').overrideWith(
        (ref) => Stream<Channel?>.value(
          const Channel(
            id: 'channel-1',
            guildId: 'guild-1',
            name: 'general',
            rateLimitPerUser: 30,
          ),
        ),
      ),
      isSlowmodeImmuneProvider(
        'channel-1',
      ).overrideWith((ref) => Future<bool>.value(false)),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  required bool disableAnimations,
}) async {
  final ProviderContainer container = _container();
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
        home: Builder(
          builder: (BuildContext context) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(disableAnimations: disableAnimations),
            child: const Scaffold(body: Center(child: SlowmodeIndicator())),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
  return container;
}

/// The largest sideways offset of any translate above the pill.
double _maxOffset(WidgetTester tester) {
  double max = 0;
  for (final Transform t in tester.widgetList<Transform>(
    find.ancestor(
      of: find.text('Slowmode is enabled'),
      matching: find.byType(Transform),
    ),
  )) {
    final double dx = t.transform.getTranslation().x.abs();
    if (dx > max) {
      max = dx;
    }
  }
  return max;
}

void _bump(ProviderContainer container) =>
    container.read(slowmodeIndicatorShakeProvider.notifier).requestShake();

void main() {
  test('the nudge is a highlight under reduced motion', () {
    expect(slowmodeNudgeFor(reduceMotion: false), SlowmodeNudge.shake);
    expect(slowmodeNudgeFor(reduceMotion: true), SlowmodeNudge.highlight);
  });

  testWidgets('reduced motion: never moves, shows a still border for 600 ms', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pump(
      tester,
      disableAnimations: true,
    );
    expect(find.byKey(kSlowmodeHighlightKey), findsNothing);
    _bump(container);
    await tester.pump();
    expect(find.byKey(kSlowmodeHighlightKey), findsOneWidget);
    expect(find.text('Slowmode is enabled'), findsOneWidget);
    for (int elapsed = 0; elapsed < 300; elapsed += 16) {
      expect(_maxOffset(tester), 0, reason: '$elapsed ms');
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(find.byKey(kSlowmodeHighlightKey), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 320));
    expect(find.byKey(kSlowmodeHighlightKey), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('the highlight does not remount the pill text or tooltip', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pump(
      tester,
      disableAnimations: true,
    );
    final Finder label = find.text('Slowmode is enabled');
    final Element before = tester.element(label);
    _bump(container);
    await tester.pump();
    expect(find.byKey(kSlowmodeHighlightKey), findsOneWidget);
    expect(identical(tester.element(label), before), isTrue);
    await tester.pump(const Duration(milliseconds: 700));
    expect(find.byKey(kSlowmodeHighlightKey), findsNothing);
    expect(identical(tester.element(label), before), isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('switching reduced motion does not remount the pill', (
    WidgetTester tester,
  ) async {
    final ValueNotifier<bool> reduce = ValueNotifier<bool>(false);
    addTearDown(reduce.dispose);
    final ProviderContainer container = _container();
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
          home: ValueListenableBuilder<bool>(
            valueListenable: reduce,
            builder: (BuildContext context, bool value, Widget? child) =>
                MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(disableAnimations: value),
                  child: child!,
                ),
            child: const Scaffold(body: Center(child: SlowmodeIndicator())),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    final Finder label = find.text('Slowmode is enabled');
    final Element before = tester.element(label);
    reduce.value = true;
    await tester.pump();
    expect(identical(tester.element(label), before), isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('without reduced motion the shake still moves the pill', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pump(
      tester,
      disableAnimations: false,
    );
    _bump(container);
    await tester.pump();
    double seen = 0;
    for (int elapsed = 0; elapsed < 300; elapsed += 16) {
      await tester.pump(const Duration(milliseconds: 16));
      final double dx = _maxOffset(tester);
      if (dx > seen) {
        seen = dx;
      }
    }
    expect(seen, greaterThan(0));
    expect(find.byKey(kSlowmodeHighlightKey), findsNothing);
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
