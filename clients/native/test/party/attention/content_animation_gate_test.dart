import 'dart:ui' as ui;

import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/window/desktop_window_focus_provider.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/fluxer_animated_image.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/guild_navbar.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/pause_animations_setting.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/attention/window_attention_scope.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_image_cache.dart';

import '../../helpers/core_test_provider_overrides.dart';
import '../../helpers/pump_fluxer_app.dart';

const Duration _frameDuration = Duration(milliseconds: 50);

/// A looping two-frame animation that counts how often it is asked to decode.
class _CountingCodec implements ui.Codec {
  _CountingCodec(this._image);

  final ui.Image _image;
  int decodes = 0;

  @override
  int get frameCount => 2;

  @override
  int get repetitionCount => -1;

  @override
  Future<ui.FrameInfo> getNextFrame() {
    decodes++;
    return SynchronousFuture<ui.FrameInfo>(_Frame(_image.clone()));
  }

  @override
  void dispose() {}
}

class _Frame implements ui.FrameInfo {
  _Frame(this.image);

  @override
  final ui.Image image;

  @override
  Duration get duration => _frameDuration;
}

class _AnimatedImageProvider extends ImageProvider<_AnimatedImageProvider> {
  _AnimatedImageProvider(this.codec);

  final _CountingCodec codec;

  @override
  Future<_AnimatedImageProvider> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture<_AnimatedImageProvider>(this);

  @override
  ImageStreamCompleter loadImage(
    _AnimatedImageProvider key,
    ImageDecoderCallback decode,
  ) => MultiFrameImageStreamCompleter(
    codec: SynchronousFuture<ui.Codec>(codec),
    scale: 1,
  );
}

class _FakeWindowShown extends DesktopWindowShown {
  @override
  bool? build() => true;
}

class _FakeWindowFocused extends DesktopWindowFocused {
  @override
  bool build() => true;

  // A setter would not read like the platform event it stands in for.
  // ignore: use_setters_to_change_properties
  void set({required bool focused}) => state = focused;
}

void main() {
  group('animated image through the whole chain', () {
    late ui.Image image;

    setUp(() {
      imageCache
        ..clear()
        ..clearLiveImages();
    });

    tearDown(() {
      imageCache
        ..clear()
        ..clearLiveImages();
    });

    Future<
      ({_CountingCodec codec, _FakeWindowFocused focus, ProviderContainer c})
    >
    pump(WidgetTester tester) async {
      image = (await tester.runAsync(() => createTestImage(width: 4)))!;
      addTearDown(image.dispose);
      final _CountingCodec codec = _CountingCodec(image);
      final _FakeWindowFocused focus = _FakeWindowFocused();
      final ProviderContainer container = ProviderContainer(
        overrides: [
          desktopWindowShownProvider.overrideWith(_FakeWindowShown.new),
          desktopWindowFocusedProvider.overrideWith(() => focus),
        ],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: WindowAttentionBinding(
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: PauseWhenUnfocused(
                child: Image(image: _AnimatedImageProvider(codec)),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      return (codec: codec, focus: focus, c: container);
    }

    ui.Image? shownImage(WidgetTester tester) =>
        tester.widget<RawImage>(find.byType(RawImage)).image;

    Future<void> playFor(WidgetTester tester, int frames) async {
      for (int i = 0; i < frames; i++) {
        await tester.pump(_frameDuration);
      }
    }

    testWidgets('holds a still frame while unfocused and resumes on focus', (
      WidgetTester tester,
    ) async {
      final (:codec, :focus, :c) = await pump(tester);
      await playFor(tester, 4);
      expect(codec.decodes, greaterThan(2), reason: 'plays while focused');

      focus.set(focused: false);
      await tester.pump(kWindowAttentionPauseHold);
      await tester.pump();
      expect(c.read(contentAnimationActiveProvider), isFalse);
      await playFor(tester, 2);
      final int pausedAt = codec.decodes;
      final ui.Image? held = shownImage(tester);
      expect(held, isNotNull, reason: 'a still frame, never a blank');

      await playFor(tester, 10);
      expect(codec.decodes, pausedAt, reason: 'no decoding while paused');
      expect(shownImage(tester), same(held));
      expect(tester.binding.hasScheduledFrame, isFalse);

      focus.set(focused: true);
      await tester.pump();
      await playFor(tester, 4);
      expect(codec.decodes, greaterThan(pausedAt), reason: 'resumes at once');
    });

    testWidgets('a quick Alt-Tab does not interrupt playback', (
      WidgetTester tester,
    ) async {
      final (:codec, :focus, :c) = await pump(tester);
      await playFor(tester, 2);
      focus.set(focused: false);
      await tester.pump(const Duration(milliseconds: 100));
      focus.set(focused: true);
      await tester.pump();
      expect(c.read(windowAttentionProvider), WindowAttention.focused);
      final int before = codec.decodes;
      await playFor(tester, 10);
      expect(codec.decodes, greaterThan(before));
    });

    testWidgets('keeps playing while unfocused when the setting is off', (
      WidgetTester tester,
    ) async {
      final (:codec, :focus, :c) = await pump(tester);
      c.read(pauseAnimationsWhenUnfocusedProvider.notifier).set(enabled: false);
      focus.set(focused: false);
      await tester.pump(kWindowAttentionPauseHold);
      await tester.pump();
      expect(c.read(windowAttentionProvider), WindowAttention.visibleUnfocused);
      final int before = codec.decodes;
      await playFor(tester, 6);
      expect(codec.decodes, greaterThan(before));
    });
  });

  group('content gates', () {
    Widget scoped({required bool active, required Widget child}) {
      return WindowAttentionScope(contentAnimationActive: active, child: child);
    }

    bool tickersEnabledAt(WidgetTester tester, Finder finder) =>
        TickerMode.valuesOf(tester.element(finder)).enabled;

    final Finder animatedTicker = find.byKey(
      const ValueKey<String>('fluxer-animated-image-ticker'),
    );

    for (final bool active in <bool>[true, false]) {
      testWidgets('FluxerAnimatedImage keeps the animated source, '
          'tickers ${active ? 'on' : 'off'}', (WidgetTester tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: scoped(
              active: active,
              child: const SizedBox(
                width: 100,
                height: 100,
                child: FluxerAnimatedImage(
                  animatedUrl: 'https://x/a.webp?animated=true',
                  playing: true,
                  fadeInDuration: Duration(milliseconds: 200),
                ),
              ),
            ),
          ),
        );
        expect(tester.widget<TickerMode>(animatedTicker).enabled, active);
        final CachedNetworkImage image = tester.widget<CachedNetworkImage>(
          find.descendant(
            of: animatedTicker,
            matching: find.byType(CachedNetworkImage),
          ),
        );
        expect(image.imageUrl, contains('animated=true'));
        expect(
          image.fadeInDuration,
          active ? const Duration(milliseconds: 200) : Duration.zero,
        );
      });

      testWidgets('animated avatar tickers ${active ? 'on' : 'off'}', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(
          pumpFluxerApp(
            child: scoped(
              active: active,
              child: const FluxerNetworkAvatarImage(
                size: 32,
                imageUrl: 'https://x/avatar.webp?animated=true',
                fadeInDuration: Duration(milliseconds: 200),
              ),
            ),
          ),
        );
        final Finder image = find.byType(CachedNetworkImage);
        expect(tickersEnabledAt(tester, image), active);
        expect(
          tester.widget<CachedNetworkImage>(image).fadeInDuration,
          active ? const Duration(milliseconds: 200) : Duration.zero,
        );
      });

      testWidgets('animated emoji tickers ${active ? 'on' : 'off'}', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: coreTestProviderOverrides(),
            child: MaterialApp(
              home: scoped(
                active: active,
                child: const CachedEmojiImage(
                  emojiId: '123',
                  animated: true,
                  requestSize: 48,
                  size: 32,
                  pauseWhenOffscreen: false,
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        final Finder image = find.byWidgetPredicate(
          (Widget widget) =>
              widget is CachedNetworkImage &&
              widget.imageUrl.contains('animated=true'),
        );
        expect(image, findsOneWidget);
        expect(tickersEnabledAt(tester, image), active);
      });
    }

    testWidgets('a selected guild shows its still icon while unfocused', (
      WidgetTester tester,
    ) async {
      const Guild guild = Guild(id: '42', name: 'Sim Lab', icon: 'a_abc');
      final String? animatedUrl = guild.animatedIconUrl;
      expect(animatedUrl, isNotNull);

      Future<String> shownUrl({required bool active}) async {
        await tester.pumpWidget(
          pumpFluxerApp(
            child: Scaffold(
              body: Center(
                child: scoped(
                  active: active,
                  child: guildListItemForTest(
                    label: 'Sim Lab',
                    isSelected: true,
                    guild: guild,
                    iconUrl: 'https://x/still.webp',
                  ),
                ),
              ),
            ),
          ),
        );
        await pumpFluxerFramesQuick(tester);
        return tester
            .widget<CachedNetworkImage>(find.byType(CachedNetworkImage))
            .imageUrl;
      }

      expect(await shownUrl(active: true), animatedUrl);
      expect(await shownUrl(active: false), 'https://x/still.webp');
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('PauseWhenUnfocused follows the scope', (
      WidgetTester tester,
    ) async {
      Future<bool> enabled({required bool active}) async {
        await tester.pumpWidget(
          scoped(
            active: active,
            child: const PauseWhenUnfocused(child: SizedBox()),
          ),
        );
        return tickersEnabledAt(tester, find.byType(SizedBox));
      }

      expect(await enabled(active: true), isTrue);
      expect(await enabled(active: false), isFalse);
    });

    testWidgets('without a scope content keeps animating', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const PauseWhenUnfocused(child: SizedBox()));
      expect(tickersEnabledAt(tester, find.byType(SizedBox)), isTrue);
    });
  });
}
