import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/voice/voice_channel_control_panel_settings.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_control_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_control_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_more_options_menu.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_capability_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/team_picker/team_picker_dialog.dart';
import 'package:fluxer_app/party/team_picker/team_picker_entry_points.dart';

import '../../helpers/test_l10n.dart';
import 'support/team_picker_dialog_support.dart';
import 'support/team_picker_test_support.dart';

/// Shows [child] until the test takes it away.
class _Removable extends StatefulWidget {
  const _Removable({required this.child, super.key});

  final Widget child;

  @override
  State<_Removable> createState() => _RemovableState();
}

class _RemovableState extends State<_Removable> {
  bool _shown = true;

  void remove() => setState(() => _shown = false);

  @override
  Widget build(BuildContext context) =>
      _shown ? widget.child : const SizedBox.shrink();
}

List<Override> _barOverrides(PickerHarness harness) => <Override>[
  ...harness.overrides(),
  activeSelfVoiceStateProvider.overrideWith((Ref ref) => null),
  screenShareCapabilityProvider.overrideWith(
    (Ref ref) => Future<bool>.value(true),
  ),
];

const Widget _panel = SingleChildScrollView(
  child: VoiceChannelControlPanelSettings(channelId: kPickerChannelId),
);

final Finder _moreOptions = find.byWidgetPredicate(
  (Widget widget) =>
      widget is VoiceHudControlButton &&
      widget.tooltip == testL10n.voiceControlMoreOptions,
);

final Finder _entry = find.text(testL10n.partyTeamPickerTitle);

void main() {
  testWidgets('desktop: More options opens it, above the unchanged menu', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.pumpPage(
      const Center(child: VoiceDesktopControlBar()),
      overrides: _barOverrides(harness),
    );
    await tester.tap(_moreOptions);
    await tester.pumpAndSettle();
    expect(_entry, findsOneWidget);
    expect(
      tester.getTopLeft(_entry).dy,
      lessThan(tester.getTopLeft(find.byType(VoiceHudMoreOptionsMenu)).dy),
    );
    await tester.tap(_entry);
    await tester.pumpAndSettle();
    expect(find.byType(VoiceHudMoreOptionsMenu), findsNothing);
    expect(find.byType(TeamPickerBody), findsOneWidget);
    expect(find.text('Player 0'), findsOneWidget);
    await harness.close();
  });

  testWidgets('desktop: nothing happens when the bar is gone', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    final GlobalKey<_RemovableState> key = GlobalKey<_RemovableState>();
    await harness.pumpPage(
      _Removable(
        key: key,
        child: const Center(child: VoiceDesktopControlBar()),
      ),
      overrides: _barOverrides(harness),
    );
    await tester.tap(_moreOptions);
    await tester.pumpAndSettle();
    final PartyTeamPickerMenu menu = tester.widget(
      find.byType(PartyTeamPickerMenu),
    );
    key.currentState!.remove();
    await tester.pumpAndSettle();
    expect(find.byType(VoiceDesktopControlBar), findsNothing);
    menu.onOpen();
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(TeamPickerBody), findsNothing);
    await harness.close();
  });

  testWidgets('phone: the first row of the call panel opens it', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.pumpPage(_panel, size: const Size(400, 900));
    expect(
      tester.getTopLeft(_entry).dy,
      lessThan(tester.getTopLeft(find.byKey(kVoiceControlPanelViewModeKey)).dy),
    );
    await harness.tap(_entry);
    expect(find.byType(TeamPickerBody), findsOneWidget);
    await harness.close();
  });

  testWidgets('phone: not offered outside the call, and takes no room', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    await harness.pumpPage(
      const PartyTeamPickerPanelRow(channelId: kPickerChannelId),
    );
    final Finder row = find.byType(PartyTeamPickerPanelRow);
    expect(_entry, findsOneWidget);

    harness.session.set(
      const VoiceSessionState(
        isConnected: true,
        guildId: kPickerGuildId,
        channelId: 'another',
      ),
    );
    await tester.pumpAndSettle();
    expect(_entry, findsNothing);
    expect(tester.getSize(row).height, 0);

    harness.session.set(const VoiceSessionState());
    await tester.pumpAndSettle();
    expect(_entry, findsNothing);
    await harness.close();
  });

  testWidgets('opening outside a call or signed out does nothing', (
    WidgetTester tester,
  ) async {
    final PickerHarness harness = PickerHarness(tester);
    late BuildContext context;
    late WidgetRef ref;
    await harness.pumpPage(
      Consumer(
        builder: (BuildContext c, WidgetRef r, Widget? child) {
          context = c;
          ref = r;
          r.watch(voiceSessionProvider);
          return const SizedBox.shrink();
        },
      ),
    );
    harness.session.set(const VoiceSessionState());
    partyOpenTeamPicker(context, ref);
    await tester.pumpAndSettle();
    expect(find.byType(TeamPickerBody), findsNothing);

    harness.session.set(
      const VoiceSessionState(
        isConnected: true,
        guildId: kPickerGuildId,
        channelId: kPickerChannelId,
      ),
    );
    harness.container.signOut();
    partyOpenTeamPicker(context, ref);
    await tester.pumpAndSettle();
    expect(find.byType(TeamPickerBody), findsNothing);
    await harness.close();
  });
}
