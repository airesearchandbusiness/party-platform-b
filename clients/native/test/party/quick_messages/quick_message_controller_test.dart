import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_messages/quick_message.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_controller.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_destination.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_feedback.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_outcome.dart';
import 'package:fluxer_dart/gateway.dart' show GatewayState;

import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import '../gateway_live/support/fake_gateway_link.dart';
import '../voice_rejoin/support/rejoin_fakes.dart' show FakeGatewayReady;
import 'support/quick_message_fakes.dart';

const VoiceSessionState _guildCall = VoiceSessionState(
  isConnected: true,
  channelId: 'voice',
  guildId: 'guild',
);

const FluxerSfxClip _sentCue = FluxerSfxClip.quickMessageSent;
const FluxerSfxClip _notSentCue = FluxerSfxClip.quickMessageNotSent;

const QuickMessage _brb = QuickMessage(id: 'a', text: 'brb', keySlot: 1);
const QuickMessage _push = QuickMessage(id: 'b', text: 'push', keySlot: 2);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late QuickMessageRig rig;
  late FakeGatewayLink link;

  setUp(() {
    rig = QuickMessageRig();
    link = FakeGatewayLink();
  });

  Future<ProviderContainer> start({
    VoiceSessionState call = _guildCall,
    QuickMessageDestinationMode mode = QuickMessageDestinationMode.currentCall,
    bool online = true,
    bool signedIn = true,
    WindowAttention attention = WindowAttention.focused,
    List<CustomKeybindEntry> binds = const <CustomKeybindEntry>[],
  }) async {
    final ProviderContainer c = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        instanceRuntimeConfigOverride(),
        currentUserIdProvider.overrideWith(SwitchableUser.new),
        voiceSessionProvider.overrideWith(() => FixedVoiceSession(call)),
        gatewayReadyProvider.overrideWith(
          () => FakeGatewayReady(initial: online),
        ),
        if (signedIn)
          ...link.overrides
        else
          gatewayHasAuthTokenProvider.overrideWithValue(false),
        windowAttentionProvider.overrideWith(
          () => FixedWindowAttention(attention),
        ),
        keybindPreferencesProvider.overrideWith(
          () => FakeKeybindPreferences(binds),
        ),
        ...rig.overrides,
      ],
    );
    addTearDown(c.dispose);
    await c.read(localSettingsStoreProvider).load();
    c.read(partySettingProvider(kQuickMessages).notifier).set(
      const <QuickMessage>[_brb, _push],
    );
    c
        .read(partySettingProvider(kQuickMessageDestinationMode).notifier)
        .set(mode);
    c.listen(quickMessageControllerProvider, (_, _) {});
    return c;
  }

  QuickMessageController controller(ProviderContainer c) =>
      c.read(quickMessageControllerProvider);

  List<String> toasts(ProviderContainer c) => <String>[
    for (final entry in c.read(toastProvider)) entry.toast.message,
  ];

  group('what stops a key before it sends', () {
    const QuickMessageDestination ready = QuickMessageDestinationReady(
      channelId: 'c',
    );
    QuickMessageResult? decide({
      bool justBound = false,
      bool hasMessage = true,
      QuickMessageDestination destination = ready,
      bool online = true,
    }) => decideQuickKeySend(
      justBound: justBound,
      hasMessage: hasMessage,
      destination: destination,
      online: online,
    );

    test('one reason at a time, what the player must set up first', () {
      expect(decide(), isNull);
      expect(decide(online: false), QuickMessageResult.offline);
      expect(
        decide(
          online: false,
          destination: const QuickMessageDestinationNotInCall(),
        ),
        QuickMessageResult.notInCall,
      );
      expect(
        decide(
          online: false,
          destination: const QuickMessageDestinationNotChosen(),
        ),
        QuickMessageResult.notChosen,
      );
      expect(
        decide(
          online: false,
          hasMessage: false,
          destination: const QuickMessageDestinationNotChosen(),
        ),
        QuickMessageResult.noMessage,
      );
      expect(
        decide(justBound: true, hasMessage: false, online: false),
        QuickMessageResult.justBound,
      );
    });
  });

  test('one press is one message, one sound and one notice', () async {
    final ProviderContainer c = await start();
    await controller(c).sendFromKey(1);
    expect(rig.sent, <SentQuickMessage>[
      (channelId: 'voice', guildId: 'guild', content: 'brb'),
    ]);
    expect(rig.cues, <FluxerSfxClip>[_sentCue]);
    expect(toasts(c), <String>[testL10n.partyQuickMessageToastSent]);
    expect(rig.timers.single.isActive, isFalse, reason: 'no late report');
  });

  test('behind a game a sent message is only heard', () async {
    final ProviderContainer c = await start(attention: WindowAttention.hidden);
    await controller(c).sendFromKey(1);
    expect(rig.cues, <FluxerSfxClip>[_sentCue]);
    expect(toasts(c), isEmpty);
  });

  test('the same press reported twice sends once, without a word', () async {
    final ProviderContainer c = await start();
    await Future.wait(<Future<void>>[
      controller(c).sendFromKey(1),
      controller(c).sendFromKey(1),
    ]);
    expect(rig.texts, <String>['brb']);
    expect(rig.cues, <FluxerSfxClip>[_sentCue]);
  });

  test('a press during a slow send is refused and heard', () async {
    final ProviderContainer c = await start();
    rig.hold = Completer<PartyQuickSendOutcome>();
    final Future<void> slow = controller(c).sendFromKey(1);
    rig.now += const Duration(seconds: 6);
    await controller(c).sendFromKey(2);
    expect(rig.texts, <String>['brb']);
    expect(rig.cues, <FluxerSfxClip>[_notSentCue]);

    rig.hold!.complete(PartyQuickSendOutcome.sent);
    rig.hold = null;
    await slow;
    await controller(c).sendFromKey(2);
    expect(rig.texts, <String>['brb', 'push']);
    expect(rig.cues, <FluxerSfxClip>[_notSentCue, _sentCue, _sentCue]);
  });

  test('offline nothing is tried, and nothing is kept for later', () async {
    final ProviderContainer c = await start(online: false);
    await controller(c).sendFromKey(1);
    expect(rig.sent, isEmpty);
    expect(rig.cues, <FluxerSfxClip>[_notSentCue]);
    expect(toasts(c), <String>[testL10n.partyQuickMessageToastOffline]);
  });

  for (final (String, void Function(FakeGatewayLink)) drop
      in <(String, void Function(FakeGatewayLink))>[
        (
          'the connection dropped',
          (FakeGatewayLink l) => l.move(GatewayState.reconnecting),
        ),
        (
          'the connection went silent, as on wake',
          (FakeGatewayLink l) => l.stale = true,
        ),
      ]) {
    test('a press after ${drop.$1} is dropped, and the next one after it '
        'is back goes out', () async {
      final ProviderContainer c = await start();
      drop.$2(link);
      await controller(c).sendFromKey(1);
      expect(rig.sent, isEmpty);
      expect(rig.cues, <FluxerSfxClip>[_notSentCue]);
      expect(toasts(c), <String>[testL10n.partyQuickMessageToastOffline]);

      link
        ..stale = false
        ..move(GatewayState.connected);
      await controller(c).sendFromKey(2);
      expect(rig.texts, <String>['push']);
    });
  }

  test('a key sends right after the connection is back, before the first '
      'answer on it', () async {
    final ProviderContainer c = await start();
    link.stale = true;
    c.read(gatewaySessionRecoveryProvider.notifier).bump();
    await controller(c).sendFromKey(1);
    expect(rig.texts, <String>['brb']);

    c.read(gatewaySessionRecoveryProvider.notifier).lastAt = DateTime.now()
        .subtract(const Duration(minutes: 2));
    await controller(c).sendFromKey(2);
    expect(rig.texts, <String>['brb']);
  });

  test('a key still sends while Party rests its connection, hidden outside '
      'voice', () async {
    final ProviderContainer c = await start();
    link
      ..suspended = true
      ..move(GatewayState.disconnected);
    await controller(c).sendFromKey(1);
    expect(rig.texts, <String>['brb']);
  });

  test('a key pressed while signed out is refused, not an error', () async {
    final ProviderContainer c = await start(signedIn: false);
    await controller(c).sendFromKey(1);
    expect(rig.sent, isEmpty);
    expect(toasts(c), <String>[testL10n.partyQuickMessageToastOffline]);
  });

  test('a key without a destination says so', () async {
    final ProviderContainer c = await start(
      mode: QuickMessageDestinationMode.none,
    );
    await controller(c).sendFromKey(1);
    expect(toasts(c), <String>[testL10n.partyQuickMessageToastNotChosen]);
    expect(rig.sent, isEmpty);
  });

  test('a key for the call without a call says so', () async {
    final ProviderContainer c = await start(call: const VoiceSessionState());
    await controller(c).sendFromKey(1);
    expect(toasts(c), <String>[testL10n.partyQuickMessageToastNotInCall]);
    expect(rig.sent, isEmpty);
  });

  test('a key without a message says so', () async {
    final ProviderContainer c = await start();
    await controller(c).sendFromKey(5);
    expect(toasts(c), <String>[testL10n.partyQuickMessageToastNoMessage]);
    expect(rig.sent, isEmpty);
  });

  test('a refused press does not start the wait', () async {
    final ProviderContainer c = await start();
    await controller(c).sendFromKey(5);
    await controller(c).sendFromKey(1);
    expect(rig.texts, <String>['brb']);
  });

  test('the press that recorded a key sends nothing', () async {
    final ProviderContainer c = await start();
    (c.read(keybindPreferencesProvider.notifier) as FakeKeybindPreferences)
        .binds = <CustomKeybindEntry>[
      quickBind(
        'k',
        KeybindAction.partyQuickMessage1,
        const StoredKeybindCombo(key: 'F6', code: 'F6'),
      ),
    ];
    // Another slot was not touched and works at once.
    await controller(c).sendFromKey(2);
    expect(rig.texts, <String>['push']);
    rig.now += const Duration(milliseconds: 1999);
    await controller(c).sendFromKey(1);
    expect(rig.texts, <String>['push']);
    expect(rig.cues, <FluxerSfxClip>[_sentCue], reason: 'and says nothing');

    rig.now += const Duration(seconds: 3);
    await controller(c).sendFromKey(1);
    expect(rig.texts, <String>['push', 'brb']);
  });

  test('a send that ends after an account switch is not reported', () async {
    final ProviderContainer c = await start();
    final Completer<PartyQuickSendOutcome> hold =
        Completer<PartyQuickSendOutcome>();
    rig.hold = hold;
    final Future<void> old = controller(c).sendFromKey(1);

    (c.read(currentUserIdProvider.notifier) as SwitchableUser).switchTo('two');
    await pumpEventQueue();
    rig.hold = null;
    // The next account waits for nothing the last one did.
    await controller(c).sendFromKey(2);
    expect(rig.texts, <String>['brb', 'push']);
    expect(rig.cues, <FluxerSfxClip>[_sentCue]);

    hold.complete(PartyQuickSendOutcome.failed);
    await old;
    expect(rig.cues, <FluxerSfxClip>[_sentCue]);
    expect(toasts(c), hasLength(1));
  });

  test('a throwing send is "not sent" and frees the keys', () async {
    final ProviderContainer c = await start();
    rig.error = 'boom';
    await controller(c).sendFromKey(1);
    expect(rig.cues, <FluxerSfxClip>[_notSentCue]);
    rig
      ..error = null
      ..now += const Duration(seconds: 3);
    await controller(c).sendFromKey(1);
    expect(rig.cues, <FluxerSfxClip>[_notSentCue, _sentCue]);
  });

  test('a hanging send reports once after 15 s and frees the keys', () async {
    final ProviderContainer c = await start();
    final Completer<PartyQuickSendOutcome> hold =
        Completer<PartyQuickSendOutcome>();
    rig.hold = hold;
    final Future<void> hanging = controller(c).sendFromKey(1);
    expect(rig.timers.single.delay, const Duration(seconds: 15));
    rig.timers.single.fire();
    await hanging;
    expect(rig.cues, <FluxerSfxClip>[_notSentCue]);
    expect(toasts(c).single, contains('still trying'));

    hold.complete(PartyQuickSendOutcome.sent);
    await pumpEventQueue();
    expect(rig.cues, hasLength(1), reason: 'the late result says nothing');

    rig
      ..hold = null
      ..now += const Duration(seconds: 15);
    await controller(c).sendFromKey(2);
    expect(rig.texts, <String>['brb', 'push']);
  });

  group('from the list', () {
    Future<QuickMessageResult> pick(
      ProviderContainer c,
      QuickMessage message,
    ) =>
        controller(c).sendFromPicker(message, channelId: 'open', guildId: null);

    test('sends to the open chat at once, without sound or notice', () async {
      final ProviderContainer c = await start(online: false);
      expect(await pick(c, _brb), QuickMessageResult.sent);
      expect(await pick(c, _push), QuickMessageResult.sent);
      expect(rig.sent.map((SentQuickMessage m) => m.channelId), <String>[
        'open',
        'open',
      ]);
      expect(rig.cues, isEmpty);
      expect(toasts(c), isEmpty);
    });

    test('says why when it was turned down', () async {
      final ProviderContainer c = await start();
      rig.outcome = PartyQuickSendOutcome.slowmode;
      expect(await pick(c, _brb), QuickMessageResult.slowmode);
      expect(rig.cues, isEmpty);
      expect(toasts(c), <String>[testL10n.partyQuickMessageToastSlowmode]);
    });

    test('a second pick waits for the first to end', () async {
      final ProviderContainer c = await start();
      rig.hold = Completer<PartyQuickSendOutcome>();
      final Future<QuickMessageResult> first = pick(c, _brb);
      expect(await pick(c, _push), QuickMessageResult.busy);
      rig.hold!.complete(PartyQuickSendOutcome.sent);
      expect(await first, QuickMessageResult.sent);
      expect(rig.texts, <String>['brb']);
    });
  });
}
