import 'dart:convert';
import 'dart:ui' as ui;

import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:file/file.dart';
import 'package:file/memory.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/window/desktop_window_focus_provider.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/fluxer_animated_image.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/guild_navbar.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_guild_acronym.dart';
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

final Uint8List _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
);

/// Serves the same small PNG for every URL, recording what was asked for.
class _MemoryCacheManager implements BaseCacheManager {
  final MemoryFileSystem _fs = MemoryFileSystem();
  final List<String> requests = <String>[];

  @override
  Stream<FileResponse> getFileStream(
    String url, {
    String? key,
    Map<String, String>? headers,
    bool withProgress = false,
  }) async* {
    requests.add(url);
    final File file = _fs.file('/image_${requests.length}')
      ..writeAsBytesSync(_png);
    yield FileInfo(
      file,
      FileSource.Online,
      DateTime.now().add(const Duration(days: 1)),
      url,
    );
  }

  @override
  Future<FileInfo?> getFileFromCache(
    String key, {
    bool ignoreMemCache = false,
  }) async => null;

  @override
  Future<void> removeFile(String key) async {}

  @override
  Future<void> emptyCache() async {}

  @override
  Future<void> dispose() async {}

  @override
  Future<File> putFile(
    String url,
    List<int> fileBytes, {
    String? key,
    String? eTag,
    Duration maxAge = const Duration(days: 30),
    String fileExtension = 'file',
  }) => throw UnimplementedError();
}

Future<void> _settleLoad(WidgetTester tester) async {
  for (int i = 0; i < 5; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump();
  }
}

ui.Image? _firstShownImage(WidgetTester tester) => tester
    .widgetList<RawImage>(find.byType(RawImage))
    .map((RawImage image) => image.image)
    .firstWhere((ui.Image? image) => image != null, orElse: () => null);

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

  group('first built while paused', () {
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

    testWidgets('an image that arrives while unfocused shows its first '
        'frame, then holds it', (WidgetTester tester) async {
      final ui.Image image = (await tester.runAsync(
        () => createTestImage(width: 4),
      ))!;
      addTearDown(image.dispose);
      final _CountingCodec codec = _CountingCodec(image);

      Widget build({required bool active}) => Directionality(
        textDirection: TextDirection.ltr,
        child: WindowAttentionScope(
          contentAnimationActive: active,
          child: PauseWhenUnfocused(
            child: Image(image: _AnimatedImageProvider(codec)),
          ),
        ),
      );

      await tester.pumpWidget(build(active: false));
      await tester.pump();
      final ui.Image? first = tester
          .widget<RawImage>(find.byType(RawImage))
          .image;
      expect(first, isNotNull, reason: 'a still frame, never a blank');
      final int decoded = codec.decodes;
      expect(decoded, greaterThanOrEqualTo(1));

      for (int i = 0; i < 10; i++) {
        await tester.pump(_frameDuration);
      }
      expect(codec.decodes, decoded, reason: 'stops after the first frame');
      expect(tester.widget<RawImage>(find.byType(RawImage)).image, same(first));
      expect(tester.binding.hasScheduledFrame, isFalse);

      await tester.pumpWidget(build(active: true));
      for (int i = 0; i < 4; i++) {
        await tester.pump(_frameDuration);
      }
      expect(codec.decodes, greaterThan(decoded), reason: 'plays on focus');
    });

    testWidgets('FluxerAnimatedImage built while unfocused shows the image '
        'at once, without a fade', (WidgetTester tester) async {
      final BaseCacheManager previous =
          CachedNetworkImageProvider.defaultCacheManager;
      CachedNetworkImageProvider.defaultCacheManager = _MemoryCacheManager();
      addTearDown(
        () => CachedNetworkImageProvider.defaultCacheManager = previous,
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: WindowAttentionScope(
            contentAnimationActive: false,
            child: SizedBox(
              width: 100,
              height: 100,
              child: FluxerAnimatedImage(
                animatedUrl: 'https://media.test/new.webp?animated=true',
                playing: true,
                fadeInDuration: Duration(milliseconds: 200),
              ),
            ),
          ),
        ),
      );
      await _settleLoad(tester);

      expect(_firstShownImage(tester), isNotNull);
      for (final FadeTransition fade in tester.widgetList<FadeTransition>(
        find.ancestor(
          of: find.byType(RawImage),
          matching: find.byType(FadeTransition),
        ),
      )) {
        expect(fade.opacity.value, 1, reason: 'not stuck on a paused fade');
      }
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

    testWidgets('a selected guild keeps its animated icon on screen across '
        'a focus drop, holding the frame', (WidgetTester tester) async {
      final BaseCacheManager previous =
          CachedNetworkImageProvider.defaultCacheManager;
      final _MemoryCacheManager manager = _MemoryCacheManager();
      CachedNetworkImageProvider.defaultCacheManager = manager;
      addTearDown(
        () => CachedNetworkImageProvider.defaultCacheManager = previous,
      );
      const Guild guild = Guild(id: '42', name: 'Sim Lab', icon: 'a_abc');
      final String? animatedUrl = guild.animatedIconUrl;
      expect(animatedUrl, isNotNull);

      Widget build({required bool active}) => pumpFluxerApp(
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
      );
      final Finder icon = find.byType(CachedNetworkImage);

      // The acronym placeholder stays mounted behind a finished fade-out, so
      // "shown" means its nearest fade is not at zero.
      bool backupIconShown(WidgetTester tester) =>
          find.byType(FluxerGuildAcronym).evaluate().any((Element acronym) {
            final Finder fades = find.ancestor(
              of: find.byElementPredicate((Element e) => e == acronym),
              matching: find.byType(FadeTransition),
            );
            final Iterable<FadeTransition> nearest = tester
                .widgetList<FadeTransition>(fades)
                .take(1);
            return nearest.isEmpty || nearest.first.opacity.value > 0;
          });

      await tester.pumpWidget(build(active: true));
      await _settleLoad(tester);
      await tester.pump(const Duration(seconds: 1));
      expect(tester.widget<CachedNetworkImage>(icon).imageUrl, animatedUrl);
      expect(tickersEnabledAt(tester, icon), isTrue);
      final ui.Image? shown = _firstShownImage(tester);
      expect(shown, isNotNull);
      expect(backupIconShown(tester), isFalse);
      final State iconState = tester.state(icon);
      final int requests = manager.requests.length;

      await tester.pumpWidget(build(active: false));
      await tester.pump();
      final CachedNetworkImage paused = tester.widget(icon);
      expect(paused.imageUrl, animatedUrl, reason: 'no URL swap');
      expect(paused.fadeInDuration, Duration.zero);
      expect(tickersEnabledAt(tester, icon), isFalse);
      expect(tester.state(icon), same(iconState), reason: 'not remounted');
      expect(_firstShownImage(tester), same(shown), reason: 'never a blank');
      expect(backupIconShown(tester), isFalse);
      expect(manager.requests, hasLength(requests), reason: 'no reload');

      await tester.pumpWidget(build(active: true));
      await tester.pump();
      expect(tickersEnabledAt(tester, icon), isTrue);
      expect(_firstShownImage(tester), same(shown));
      expect(backupIconShown(tester), isFalse);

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
