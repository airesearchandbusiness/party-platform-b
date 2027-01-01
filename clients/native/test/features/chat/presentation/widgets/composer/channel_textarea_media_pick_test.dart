import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/domain/favorite_meme.dart';
import 'package:fluxer_app/features/chat/domain/gif_selection.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/composer_autocomplete_field.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/gif_provider.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../helpers/composer_channel_textarea_harness.dart';
import '../../../../../helpers/open_test_database.dart';

const String _kGif = 'https://gif.example/a';

const GifPickerGif _kSearchedGif = GifPickerGif(
  provider: GifProviderKind.klipy,
  id: 'a',
  title: 'cat',
  url: _kGif,
  src: '',
  proxySrc: '',
  width: 1,
  height: 1,
);

const FavoriteMeme _kUpload = FavoriteMeme(
  id: 'upload-1',
  userId: kComposerHarnessUserId,
  name: 'Meme',
  altText: null,
  tags: <String>[],
  attachmentId: 'attachment-1',
  filename: 'meme.png',
  contentType: 'image/png',
  contentHash: null,
  size: 1,
  width: 100,
  height: 100,
  duration: null,
  isGifv: false,
  url: 'https://cdn.example/meme.png',
  klipySlug: null,
  tenorSlugId: null,
);

Future<ProviderContainer> _pumpComposer(WidgetTester tester) =>
    pumpComposerChannelTextareaHarness(
      tester,
      extraOverrides: <Override>[
        gifSearchProvider.overrideWith(
          (Ref ref, _) =>
              Future<List<GifPickerGif>>.value(const <GifPickerGif>[]),
        ),
      ],
    );

void main() {
  String fieldText(WidgetTester tester) => tester
      .widget<EditableText>(
        find.descendant(
          of: channelComposerField(),
          matching: find.byType(EditableText),
        ),
      )
      .controller
      .text;

  Future<void> settle(WidgetTester tester) async {
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pump(const Duration(milliseconds: 300));
  }

  Future<void> release(WidgetTester tester) async {
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump(const Duration(milliseconds: 400));
    await releaseTestWidgetTree(tester);
  }

  Future<ProviderContainer> pumpEditing(WidgetTester tester) async {
    final ProviderContainer container = await _pumpComposer(tester);
    readMutableChatViewModel(container).setEditing(
      message: Message(
        id: '1000000000000000200',
        channelId: kComposerHarnessChannelA,
        authorId: kComposerHarnessUserId,
        authorName: 'me',
        content: 'old text',
        timestamp: DateTime.utc(2026, 10, 11),
      ),
      messageText: 'old text',
    );
    await settle(tester);
    expect(fieldText(tester), 'old text');
    return container;
  }

  void pickGif(ProviderContainer container) => container
      .read(pendingGifSelectionProvider.notifier)
      .setSelection(const FluxerSelectedGif(url: _kGif, autoSend: true));

  void pickUpload(ProviderContainer container) => container
      .read(pendingFavoriteMemeSelectionProvider.notifier)
      .setSelection(
        const FavoriteMemeSelection(meme: _kUpload, autoSend: true),
      );

  for (final (String name, void Function(ProviderContainer) pick, String sent)
      in <(String, void Function(ProviderContainer), String)>[
        ('a GIF', pickGif, _kGif),
        ('saved media', pickUpload, 'meme:upload-1'),
      ]) {
    testWidgets('picking $name sends it and keeps the typed text', (
      WidgetTester tester,
    ) async {
      final ProviderContainer container = await _pumpComposer(tester);
      await tester.enterText(channelComposerField(), 'hello');
      await settle(tester);

      pick(container);
      await settle(tester);

      final MutableChatViewModel vm = readMutableChatViewModel(container);
      expect(vm.sentOnTheirOwn, <String>[sent]);
      expect(fieldText(tester), 'hello');
      expect(vm.state.messageText, 'hello');
      await release(tester);
    });
  }

  for (final (String name, void Function(ProviderContainer) pick, String link)
      in <(String, void Function(ProviderContainer), String)>[
        ('a GIF', pickGif, _kGif),
        ('saved media', pickUpload, _kUpload.url),
      ]) {
    testWidgets('picking $name during an edit puts its link in the edit', (
      WidgetTester tester,
    ) async {
      final ProviderContainer container = await pumpEditing(tester);

      pick(container);
      await settle(tester);

      final MutableChatViewModel vm = readMutableChatViewModel(container);
      expect(vm.sentOnTheirOwn, isEmpty);
      expect(vm.state.editingMessage, isNotNull);
      expect(fieldText(tester).trim(), 'old text $link');
      expect(vm.state.messageText.trim(), 'old text $link');
      await release(tester);
    });
  }

  testWidgets('a GIF from the typed command replaces that command', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pumpComposer(tester);
    await tester.enterText(channelComposerField(), '/gif cat');
    await settle(tester);

    tester
        .widget<ComposerAutocompleteField>(
          find.byType(ComposerAutocompleteField),
        )
        .onSelectGif!(_kSearchedGif);
    await settle(tester);

    final MutableChatViewModel vm = readMutableChatViewModel(container);
    expect(vm.sentOnTheirOwn, <String>[_kGif]);
    expect(fieldText(tester), isEmpty);
    expect(vm.state.messageText, isEmpty);
    await release(tester);
  });

  testWidgets('the typed GIF command becomes the link during an edit', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await pumpEditing(tester);
    await tester.enterText(channelComposerField(), '/gif cat');
    await settle(tester);

    tester
        .widget<ComposerAutocompleteField>(
          find.byType(ComposerAutocompleteField),
        )
        .onSelectGif!(_kSearchedGif);
    await settle(tester);

    final MutableChatViewModel vm = readMutableChatViewModel(container);
    expect(vm.sentOnTheirOwn, isEmpty);
    expect(vm.state.editingMessage, isNotNull);
    expect(fieldText(tester).trim(), _kGif);
    await release(tester);
  });
}
