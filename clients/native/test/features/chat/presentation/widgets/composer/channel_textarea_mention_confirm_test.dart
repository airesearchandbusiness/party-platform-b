import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/channel_textarea.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_message_permissions_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/input/presentation/keybind_scope.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/composer_channel_textarea_harness.dart';
import '../../../../../helpers/input_modality_override.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/test_l10n.dart';

const String _kGuildId = '1000000000000000300';

void main() {
  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
  });

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
  });

  /// Types a message for everyone, sends it and waits for the question.
  Future<ProviderContainer> pumpQuestion(WidgetTester tester) async {
    final ProviderContainer container =
        await pumpComposerChannelTextareaHarness(
          tester,
          windowSize: const Size(1280, 900),
          guildChannelPermissions: ChannelMessagePermissions.all,
          guilds: const <Guild>[
            Guild(id: _kGuildId, name: 'Squad', memberCount: 500),
          ],
          extraOverrides: <Override>[
            inputModalityOverride(touch: false),
            contextualGuildIdProvider.overrideWithValue(_kGuildId),
          ],
          home: const Scaffold(body: KeybindScope(child: ChannelTextarea())),
        );
    container
        .read(channelPermissionCacheProvider(kComposerHarnessUserId).notifier)
        .cacheEffectiveBits(
          channelId: kComposerHarnessChannelA,
          outcome: (value: Permission.mentionEveryone.value, shouldCache: true),
        );
    await tester.tap(channelComposerField());
    await tester.enterText(channelComposerField(), '@everyone raid now');
    await tester.pump(const Duration(milliseconds: 300));
    tester.testTextInput.hide();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    for (int i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.text(testL10n.mentionConfirmTitle), findsOneWidget);
    return container;
  }

  Future<void> confirm(WidgetTester tester) async {
    await tester.tap(find.text(testL10n.mentionConfirmButton));
    for (int i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> release(WidgetTester tester) async {
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump(const Duration(milliseconds: 400));
    await releaseTestWidgetTree(tester);
    debugDefaultTargetPlatformOverride = null;
  }

  testWidgets('a confirmed message for everyone goes out', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await pumpQuestion(tester);

    await confirm(tester);

    expect(readMutableChatViewModel(container).sentTexts, <String?>[
      '@everyone raid now',
    ]);
    await release(tester);
  });

  testWidgets('it does not go out once another channel is open', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await pumpQuestion(tester);
    final MutableChatViewModel vm = readMutableChatViewModel(container)
      ..setComposerChannel(
        channelId: kComposerHarnessChannelB,
        messageText: 'draft-b',
      );
    await tester.pump(const Duration(milliseconds: 300));

    await confirm(tester);

    expect(vm.sentTexts, isEmpty);
    expect(vm.state.messageText, 'draft-b');
    expect(
      tester
          .widget<EditableText>(
            find.descendant(
              of: channelComposerField(),
              matching: find.byType(EditableText),
            ),
          )
          .controller
          .text,
      'draft-b',
    );
    await release(tester);
  });
}
