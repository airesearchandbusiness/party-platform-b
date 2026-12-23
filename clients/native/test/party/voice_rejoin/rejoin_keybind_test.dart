import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart';
import 'package:fluxer_app/features/input/domain/global_shortcut_resolution.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_section.dart';
import 'package:fluxer_app/features/input/providers/keybind_handler_registry.dart';
import 'package:fluxer_app/features/input/services/keybind_handlers.dart';
import 'package:fluxer_app/features/input/utils/default_shortcuts_display.dart';
import 'package:fluxer_app/features/input/utils/keybind_action_labels.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/notice_slot.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/party/settings/party_settings_registry.dart';
import 'package:fluxer_app/party/voice_rejoin/last_voice_channel.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_needs_answer_notice.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_settings.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_slot.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/rejoin_fakes.dart';

const int _now = 1700000000000;

/// The raw window attention, switchable during a test.
class _RawAttention extends Notifier<WindowAttention> {
  _RawAttention(this._initial);

  final WindowAttention _initial;

  @override
  WindowAttention build() => _initial;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set(WindowAttention next) => state = next;
}

class _FixedAttention extends WindowAttentionNotifier {
  _FixedAttention(this.attention);

  final WindowAttention attention;

  @override
  WindowAttention build() => attention;
}

final NotifierProvider<_RawAttention, WindowAttention> _rawAttentionProvider =
    NotifierProvider<_RawAttention, WindowAttention>(
      () => _RawAttention(WindowAttention.focused),
    );

/// How many times the "needs an answer" cue played in the current test.
final ValueNotifier<int> cues = ValueNotifier<int>(0);

void main() {
  setUp(() => cues.value = 0);

  test('has a label', () {
    expect(
      keybindActionLabel(testL10n, KeybindAction.partyVoiceRejoinLast),
      'Rejoin last voice channel',
    );
  });

  test('round-trips through its stored id', () {
    final String id = keybindActionId(KeybindAction.partyVoiceRejoinLast);
    expect(id, 'party_voice_rejoin_last');
    expect(keybindActionFromId(id), KeybindAction.partyVoiceRejoinLast);
    final CustomKeybindEntry? entry = CustomKeybindEntry.fromJson(
      CustomKeybindEntry(
        id: 'custom-1',
        action: id,
        combo: const StoredKeybindCombo(key: 'F8', code: 'F8'),
      ).toJson(),
    );
    expect(entry?.resolvedAction, KeybindAction.partyVoiceRejoinLast);
  });

  test('sits after disconnect, so Game mode stays the last action', () {
    final int disconnect = KeybindAction.voiceDisconnect.index;
    expect(
      KeybindAction.values[disconnect + 1],
      KeybindAction.partyVoiceRejoinLast,
    );
    expect(KeybindAction.values.last, KeybindAction.partyToggleGameMode);
  });

  test('is unassigned and listed under voice', () {
    final DefaultKeybind entry = buildDefaultKeybinds().singleWhere(
      (DefaultKeybind e) => e.action == KeybindAction.partyVoiceRejoinLast,
    );
    expect(entry.combo.hasTrigger, isFalse);
    expect(entry.section, KeybindSection.voiceAndVideo);
    expect(
      kShortcutSectionDisplayOrder[KeybindSection.voiceAndVideo],
      contains(KeybindAction.partyVoiceRejoinLast),
    );
  });

  test('can be made global but is not global by default', () {
    expect(kGlobalKeybindActions, contains(KeybindAction.partyVoiceRejoinLast));
    expect(
      kGlobalDefaultKeybindActions,
      isNot(contains(KeybindAction.partyVoiceRejoinLast)),
    );
    final DefaultKeybind entry = buildDefaultKeybinds().singleWhere(
      (DefaultKeybind e) => e.action == KeybindAction.partyVoiceRejoinLast,
    );
    expect(entry.global, isFalse);
  });

  test('the Gaming page has a desktop "Rejoin voice" section', () {
    expect(
      partyGamingSettingsRegistry,
      contains(kPartyRejoinVoiceSettingsEntry),
    );
    expect(kPartyRejoinVoiceSettingsEntry.id, 'party-rejoin-voice');
    expect(kPartyRejoinVoiceSettingsEntry.platforms, <PartySettingsPlatform>{
      PartySettingsPlatform.desktop,
    });
    expect(kPartyRejoinVoiceSettingsEntry.settings, <Object>[
      kPartyRejoinOnLaunch,
    ]);
    expect(kPartyRejoinOnLaunch.name, 'party_rejoin_voice_on_launch');
    expect(kPartyRejoinOnLaunch.defaultValue, isFalse);
    expect(
      testL10n.partyRejoinVoiceOnLaunchLabel('Party'),
      'Rejoin my last voice channel when I open Party',
    );
  });

  group('handler', () {
    Future<(ProviderContainer, FakeVoiceSession, List<String>)> pump(
      WidgetTester tester, {
      required VoiceSessionState session,
      WindowAttention attention = WindowAttention.focused,
      WindowAttention? heldAttention,
      List<bool>? skipConfirmations,
      List<bool Function()?>? blockPrompts,
    }) async {
      final FluxerDatabase db = openTestDatabase();
      await tester.runAsync(() => seedSquadChannel(db));
      final FakeVoiceSession voice = FakeVoiceSession(session);
      final List<String> joins = <String>[];
      Future<VoiceJoinResult> join({
        required WidgetRef ref,
        required String guildId,
        required String channelId,
        BuildContext? context,
        Channel? channel,
        bool skipConfirmation = false,
        bool Function()? blockPrompt,
      }) async {
        joins.add(channelId);
        skipConfirmations?.add(skipConfirmation);
        blockPrompts?.add(blockPrompt);
        return VoiceJoinResult.succeeded;
      }

      await tester.pumpWidget(
        pumpFluxerApp(
          overrides: <Override>[
            fluxerDatabaseProvider.overrideWithValue(db),
            voiceSessionProvider.overrideWith(() => voice),
            gatewayReadyProvider.overrideWith(
              () => FakeGatewayReady(initial: true),
            ),
            partyRejoinClockProvider.overrideWithValue(() => _now),
            partyVoiceJoinerProvider.overrideWithValue(join),
            _rawAttentionProvider.overrideWith(() => _RawAttention(attention)),
            rawWindowAttentionProvider.overrideWith(
              (Ref ref) => ref.watch(_rawAttentionProvider),
            ),
            partyRejoinNeedsAnswerCueProvider.overrideWithValue(
              () => cues.value++,
            ),
            windowAttentionProvider.overrideWith(
              () => _FixedAttention(heldAttention ?? attention),
            ),
          ],
          child: Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? child) {
              registerKeybindHandlers(ref: ref, context: context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      final ProviderContainer c = ProviderScope.containerOf(
        tester.element(find.byType(Consumer)),
      );
      c
          .read(partyLastVoiceChannelProvider.notifier)
          .remember(
            const LastVoiceChannel(
              guildId: kTestGuildId,
              channelId: kTestChannelId,
              channelName: kTestChannelName,
              guildName: kTestGuildName,
              connectedAtMs: _now - 1000,
            ),
          );
      return (c, voice, joins);
    }

    Future<bool> invoke(WidgetTester tester, ProviderContainer c) async {
      bool? handled;
      await tester.runAsync(() async {
        handled = await c
            .read(keybindHandlerRegistryProvider)
            .invoke(KeybindAction.partyVoiceRejoinLast);
      });
      return handled!;
    }

    testWidgets('returns false in voice', (WidgetTester tester) async {
      final (ProviderContainer c, _, List<String> joins) = await pump(
        tester,
        session: const VoiceSessionState(
          isConnected: true,
          guildId: kTestGuildId,
          channelId: 'vc-elsewhere',
        ),
      );
      expect(await invoke(tester, c), isFalse);
      expect(joins, isEmpty);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('joins the last channel when an offer exists', (
      WidgetTester tester,
    ) async {
      final (ProviderContainer c, _, List<String> joins) = await pump(
        tester,
        session: const VoiceSessionState(),
      );
      expect(await invoke(tester, c), isTrue);
      expect(joins, <String>[kTestChannelId]);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('pressed in the focused window, the join keeps the '
        'confirmation sheet', (WidgetTester tester) async {
      final List<bool> skips = <bool>[];
      final (ProviderContainer c, _, _) = await pump(
        tester,
        session: const VoiceSessionState(),
        skipConfirmations: skips,
      );
      expect(await invoke(tester, c), isTrue);
      expect(skips, <bool>[false]);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    for (final WindowAttention attention in <WindowAttention>[
      WindowAttention.visibleUnfocused,
      WindowAttention.hidden,
    ]) {
      testWidgets('pressed while a game has focus (${attention.name}), the '
          'key is the confirmation: no sheet opens behind the game', (
        WidgetTester tester,
      ) async {
        final List<bool> skips = <bool>[];
        final (ProviderContainer c, _, List<String> joins) = await pump(
          tester,
          session: const VoiceSessionState(),
          attention: attention,
          skipConfirmations: skips,
        );
        expect(await invoke(tester, c), isTrue);
        expect(joins, <String>[kTestChannelId]);
        expect(skips, <bool>[true]);
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }

    testWidgets('pressed right after alt-tabbing into a game, before the '
        'pause hold lets go, the key still skips the sheet', (
      WidgetTester tester,
    ) async {
      final List<bool> skips = <bool>[];
      final (ProviderContainer c, _, _) = await pump(
        tester,
        session: const VoiceSessionState(),
        attention: WindowAttention.visibleUnfocused,
        heldAttention: WindowAttention.focused,
        skipConfirmations: skips,
      );
      expect(await invoke(tester, c), isTrue);
      expect(skips, <bool>[true]);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('pressed in the focused window, the join may open every '
        'prompt', (WidgetTester tester) async {
      final List<bool Function()?> blocks = <bool Function()?>[];
      final (ProviderContainer c, _, _) = await pump(
        tester,
        session: const VoiceSessionState(),
        blockPrompts: blocks,
      );
      expect(await invoke(tester, c), isTrue);
      expect(blocks, hasLength(1));
      expect(blocks.single, isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('pressed while a game has focus, a join that needs an answer '
        'opens no prompt: a cue plays and a notice waits for the window', (
      WidgetTester tester,
    ) async {
      final List<bool Function()?> blocks = <bool Function()?>[];
      final (ProviderContainer c, _, List<String> joins) = await pump(
        tester,
        session: const VoiceSessionState(),
        attention: WindowAttention.visibleUnfocused,
        blockPrompts: blocks,
      );
      expect(await invoke(tester, c), isTrue);
      expect(joins, <String>[kTestChannelId]);
      final bool Function()? blockPrompt = blocks.single;
      expect(blockPrompt, isNotNull);

      // The join reaches a prompt (P2P agreement, other-device chooser).
      expect(blockPrompt!(), isTrue);
      expect(cues.value, 1);
      expect(
        c.read(toastProvider),
        isEmpty,
        reason:
            'nothing in the window '
            'until the player comes back to it',
      );
      expect(
        c.read(partyRejoinNeedsAnswerNoticeProvider).waitingForFocus,
        isTrue,
      );
      // The offer stays.
      expect(c.read(partyLastVoiceChannelProvider).record, isNotNull);

      c.read(_rawAttentionProvider.notifier).set(WindowAttention.focused);
      // Riverpod recomputes a changed provider on the next frame; no widget
      // here schedules one, so flush it the way that frame would.
      c.read(rawWindowAttentionProvider);
      await tester.pump();
      final List<ToastEntry> toasts = c.read(toastProvider);
      expect(toasts, hasLength(1));
      expect(
        toasts.single.toast.message,
        testL10n.partyVoiceRejoinNeedsAnswer(kTestChannelName),
      );
      expect(
        toasts.single.toast.action?.label,
        testL10n.partyVoiceRejoinNeedsAnswerAction,
      );
      c.read(toastProvider.notifier).hide(toasts.single.toast);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    for (final bool joined in <bool>[false, true]) {
      testWidgets('the notice does not replace the line that is up: it comes '
          'after it${joined ? ', not once in voice' : ''}', (
        WidgetTester tester,
      ) async {
        final (ProviderContainer c, FakeVoiceSession voice, _) = await pump(
          tester,
          session: const VoiceSessionState(),
          attention: WindowAttention.hidden,
        );
        c
            .read(partyRejoinNeedsAnswerNoticeProvider)
            .notify(channelName: kTestChannelName, rejoin: () {});
        c
            .read(toastProvider.notifier)
            .show(
              const FluxerToast(
                message: 'What waited',
                duration: Duration(seconds: 5),
              ),
            );
        c.read(_rawAttentionProvider.notifier).set(WindowAttention.focused);
        c.read(rawWindowAttentionProvider);
        await tester.pump();
        List<String> lines() => <String>[
          for (final ToastEntry e in c.read(toastProvider))
            if (e.isVisible) e.toast.message,
        ];
        await tester.pump(const Duration(seconds: 4));
        expect(lines(), <String>['What waited']);
        if (joined) {
          voice.sessionState = const VoiceSessionState(
            isConnected: true,
            channelId: kTestChannelId,
          );
        }
        await tester.pump(const Duration(seconds: 1));
        await tester.pump(fluxerToastAnimationDuration);
        await tester.pump(kRejoinNoticeGap);
        expect(lines(), <String>[
          if (!joined) testL10n.partyVoiceRejoinNeedsAnswer(kTestChannelName),
        ]);
        expect(
          c.read(partyRejoinNeedsAnswerNoticeProvider).waitingForFocus,
          isFalse,
        );
        await tester.pump(kPartyRejoinNeedsAnswerNoticeDuration);
        await tester.pump(fluxerToastAnimationDuration);
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }

    testWidgets('a global press whose prompt comes after the player is back '
        'in the window lets it open', (WidgetTester tester) async {
      final List<bool Function()?> blocks = <bool Function()?>[];
      final (ProviderContainer c, _, _) = await pump(
        tester,
        session: const VoiceSessionState(),
        attention: WindowAttention.hidden,
        blockPrompts: blocks,
      );
      expect(await invoke(tester, c), isTrue);
      c.read(_rawAttentionProvider.notifier).set(WindowAttention.focused);
      await tester.pump();
      expect(blocks.single!(), isFalse);
      expect(cues.value, 0);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('returns false with no offer (dismissed)', (
      WidgetTester tester,
    ) async {
      final (ProviderContainer c, _, List<String> joins) = await pump(
        tester,
        session: const VoiceSessionState(),
      );
      c.read(partyLastVoiceChannelProvider.notifier).dismiss();
      expect(await invoke(tester, c), isFalse);
      expect(joins, isEmpty);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });
}
