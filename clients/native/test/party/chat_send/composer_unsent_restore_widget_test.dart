import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/channel_textarea.dart';
import 'package:fluxer_app/features/input/presentation/keybind_scope.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_registry.dart';

import '../../helpers/composer_channel_textarea_harness.dart';
import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';

// Binds the composer to the view model's consumed result: the decision
// itself is covered by composer_unsent_restore_test.dart.

Future<ProviderContainer> _pump(WidgetTester tester) async {
  final ProviderContainer container = await pumpComposerChannelTextareaHarness(
    tester,
    extraOverrides: <Override>[inputModalityOverride(touch: false)],
    home: const Scaffold(body: KeybindScope(child: ChannelTextarea())),
  );
  await tester.tap(channelComposerField());
  await tester.pump();
  return container;
}

TextEditingController _composer(WidgetTester tester) =>
    tester.widget<TextField>(channelComposerField()).controller!;

Future<void> _typeAndSend(WidgetTester tester, String text) async {
  await tester.enterText(channelComposerField(), text);
  await tester.pump(const Duration(milliseconds: 50));
  await tester.sendKeyEvent(LogicalKeyboardKey.enter);
  await tester.pump(const Duration(milliseconds: 50));
  await tester.pump(const Duration(milliseconds: 50));
}

Future<void> _release(WidgetTester tester) async {
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pump(const Duration(milliseconds: 400));
  await releaseTestWidgetTree(tester);
  debugDefaultTargetPlatformOverride = null;
}

void main() {
  setUpAll(() async {
    await EmojiRegistry.preload();
  });

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
  });

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('text the client refused to send goes back into the composer', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pump(tester);
    readMutableChatViewModel(container).sendConsumed = false;

    await _typeAndSend(tester, 'push B now');

    expect(readMutableChatViewModel(container).sentTexts, <String?>[
      'push B now',
    ]);
    expect(_composer(tester).text, 'push B now');
    await _release(tester);
  });

  testWidgets('a consumed send leaves the composer empty', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pump(tester);

    await _typeAndSend(tester, 'push B now');

    expect(readMutableChatViewModel(container).sentTexts, <String?>[
      'push B now',
    ]);
    expect(_composer(tester).text, isEmpty);
    await _release(tester);
  });
}
