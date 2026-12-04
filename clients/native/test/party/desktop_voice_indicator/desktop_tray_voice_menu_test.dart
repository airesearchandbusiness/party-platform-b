import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray_actions.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray_menu.dart';
import 'package:fluxer_app/core/desktop/tray/desktop_tray_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/triage/game_mode.dart';
import 'package:fluxer_app/party/voice_state/self_audio_state.dart';
import 'package:fluxer_app/party/voice_status_chip/voice_self_status_chip.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tray_manager/tray_manager.dart';

import '../../helpers/test_l10n.dart';
import 'support/indicator_test_support.dart';

DesktopTrayMenuState _state({
  bool signedIn = true,
  bool inVoice = false,
  bool mute = false,
  bool deaf = false,
  String? imposed,
}) => DesktopTrayMenuState(
  l10n: testL10n,
  productName: 'Party',
  signedIn: signedIn,
  presenceStatus: 'online',
  accounts: const <DesktopTrayAccount>[],
  inVoice: inVoice,
  voiceChannelLabel: inVoice ? 'General' : null,
  selfMute: mute || deaf,
  selfDeaf: deaf,
  updaterEnabled: false,
  updateAvailable: false,
  voiceImposed: imposed,
);

Menu _menu(
  DesktopTrayMenuState state,
  DesktopTrayActions actions, {
  bool gameModeOn = false,
}) => buildDesktopTrayMenu(
  state: state,
  visibilityLabel: 'Show Party',
  onToggleWindow: () {},
  actions: actions,
  gameModeOn: gameModeOn,
);

List<String> _labels(Menu menu) => <String>[
  for (final MenuItem item in menu.items!)
    if (item.type == 'separator') '-' else item.label ?? '',
];

MenuItem _item(Menu menu, String label) =>
    menu.items!.firstWhere((MenuItem i) => i.label == label);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  Future<(ProviderContainer, DesktopTrayActions)> start() async {
    final ProviderContainer c = await startIndicatorContainer();
    return (c, DesktopTrayActions(c, showWindow: () {}, quit: () {}));
  }

  test('the voice block comes first, with constant checked labels', () async {
    final (_, DesktopTrayActions actions) = await start();
    final String mute = testL10n.desktopTrayMuteMic;
    final String deafen = testL10n.desktopTrayDeafen;
    final String gameMode = testL10n.partyVoiceGlanceGameMode;

    final Menu inVoice = _menu(
      _state(inVoice: true, mute: true),
      actions,
      gameModeOn: true,
    );
    expect(_labels(inVoice).take(7), <String>[
      mute,
      deafen,
      testL10n.desktopTrayDisconnectFrom('General'),
      '-',
      gameMode,
      '-',
      'Show Party',
    ]);
    expect(_item(inVoice, mute).checked, isTrue);
    expect(_item(inVoice, deafen).checked, isFalse);
    expect(_item(inVoice, gameMode).checked, isTrue);

    final Menu deafened = _menu(_state(inVoice: true, deaf: true), actions);
    expect(_item(deafened, mute).checked, isTrue);
    expect(_item(deafened, deafen).checked, isTrue);
    expect(_item(deafened, gameMode).checked, isFalse);

    final Menu open = _menu(_state(inVoice: true), actions);
    expect(_item(open, mute).checked, isFalse);
    expect(_labels(open), isNot(contains(testL10n.desktopTrayUnmuteMic)));
    expect(_labels(deafened), isNot(contains(testL10n.desktopTrayUndeafen)));
  });

  test(
    'before joining, mute and deafen are shown without disconnect',
    () async {
      final (_, DesktopTrayActions actions) = await start();
      final Menu menu = _menu(_state(mute: true), actions);
      expect(_labels(menu).take(6), <String>[
        testL10n.desktopTrayMuteMic,
        testL10n.desktopTrayDeafen,
        '-',
        testL10n.partyVoiceGlanceGameMode,
        '-',
        'Show Party',
      ]);
      expect(_item(menu, testL10n.desktopTrayMuteMic).checked, isTrue);
    },
  );

  test('signed out, the menu has no voice block', () async {
    final (_, DesktopTrayActions actions) = await start();
    final Menu menu = _menu(_state(signedIn: false), actions);
    expect(_labels(menu).first, 'Show Party');
    expect(_labels(menu), isNot(contains(testL10n.desktopTrayMuteMic)));
  });

  test('the Game mode item toggles and pauses an automatic source', () async {
    final (ProviderContainer c, DesktopTrayActions actions) = await start();
    c
        .read(gameModeAutoSourcesProvider.notifier)
        .setSource(GameModeSource.fullScreen, active: true);
    expect(c.read(gameModeStateProvider).active, isTrue);

    final Menu menu = _menu(_state(), actions, gameModeOn: true);
    final MenuItem item = _item(menu, testL10n.partyVoiceGlanceGameMode);
    item.onClick!(item);
    await Future<void>.delayed(const Duration(milliseconds: 60));

    expect(c.read(gameModeStateProvider).active, isFalse);
    expect(c.read(gameModeStateProvider).pausedSources, <GameModeSource>{
      GameModeSource.fullScreen,
    });

    // Clicking again resumes the game's Game mode; it does not turn on the
    // saved manual setting, so Game mode still ends with the game.
    item.onClick!(item);
    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect(c.read(gameModeStateProvider).active, isTrue);
    expect(c.read(gameModeStateProvider).sources, <GameModeSource>{
      GameModeSource.fullScreen,
    });
    expect(c.read(gameModeStateProvider).pausedSources, isEmpty);
  });

  test(
    'what Mute and Deafen cannot lift is a greyed-out line above them',
    () async {
      final (_, DesktopTrayActions actions) = await start();
      final String mute = testL10n.desktopTrayMuteMic;
      final Menu menu = _menu(
        _state(
          inVoice: true,
          imposed: testL10n.partyVoiceSelfStatusServerMuted,
        ),
        actions,
      );
      expect(_labels(menu).take(3), <String>[
        testL10n.partyVoiceSelfStatusServerMuted,
        mute,
        testL10n.desktopTrayDeafen,
      ]);
      final MenuItem line = menu.items!.first;
      expect(line.disabled, isTrue);
      expect(line.type, isNot('checkbox'));
      // The check stays the player's own choice: it is what a click toggles.
      expect(_item(menu, mute).checked, isFalse);

      expect(_labels(_menu(_state(inVoice: true), actions)).first, mute);
    },
  );

  test(
    'the menu state names a server mute or deafen and a failed mic',
    () async {
      final ProviderContainer c = await startIndicatorContainer(
        overrides: <Override>[
          selfTransmitViewProvider.overrideWith(
            (Ref ref) => ref.watch(_viewProvider),
          ),
        ],
      );
      indicatorSession(
        c,
      ).set(const VoiceSessionState(isConnected: true, channelId: 'voice-1'));
      String? imposed(SelfTransmitView? view) {
        c.read(_viewProvider.notifier).set(view);
        return c.read(desktopTrayMenuStateProvider).voiceImposed;
      }

      expect(imposed(null), isNull);
      expect(
        imposed(const SelfTransmitView(status: SelfTransmitStatus.live)),
        isNull,
      );
      expect(
        imposed(
          const SelfTransmitView(
            status: SelfTransmitStatus.serverMuted,
            audio: SelfAudioState(serverMuted: true),
          ),
        ),
        testL10n.partyVoiceSelfStatusServerMuted,
      );
      expect(
        imposed(
          const SelfTransmitView(
            status: SelfTransmitStatus.deafened,
            audio: SelfAudioState(serverDeafened: true),
          ),
        ),
        testL10n.partyVoiceTrayServerDeafened,
      );
      expect(
        imposed(
          const SelfTransmitView(
            status: SelfTransmitStatus.micBlocked,
            micFailed: true,
          ),
        ),
        testL10n.partyVoiceSelfStatusMicBlocked,
      );
      // The player's own mute is the checked item, not a line.
      expect(
        imposed(
          const SelfTransmitView(
            status: SelfTransmitStatus.muted,
            audio: SelfAudioState(muted: true),
          ),
        ),
        isNull,
      );
    },
  );
}

final NotifierProvider<_View, SelfTransmitView?> _viewProvider =
    NotifierProvider<_View, SelfTransmitView?>(_View.new);

class _View extends Notifier<SelfTransmitView?> {
  @override
  SelfTransmitView? build() => null;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set(SelfTransmitView? next) => state = next;
}
