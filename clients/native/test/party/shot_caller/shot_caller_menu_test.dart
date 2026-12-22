import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/voice_participant_context_menu.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/voice_participant_menu_data.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/participant/participant_menu_capabilities.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_rules.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_settings.dart';
import 'package:fluxer_app/party/shot_caller/shot_callers_provider.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/input_modality_override.dart';
import '../../helpers/open_test_database.dart';
import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_account_user_id.dart';
import '../../helpers/test_l10n.dart';
import '../voice_speaking/support/voice_speaking_fakes.dart';

const Size _kDesktop = Size(1400, 1000);
const Size _kPhone = Size(390, 844);

/// A private call, so the menu loads no community roles.
const VoiceSessionState _inCall = VoiceSessionState(
  isConnected: true,
  channelId: 'voice-1',
  activeConnectionId: 'conn-self',
);

/// What the desktop menu shows for [target], in a plain list: the menu's own
/// panel sizes itself to its content, which the volume slider's LayoutBuilder
/// rejects in debug builds.
class _DesktopMenu extends ConsumerWidget {
  const _DesktopMenu(this.target);

  final VoiceParticipantMenuTarget target;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ListView(
    children: VoiceParticipantContextMenu.buildDesktopItems(
      groups: VoiceParticipantContextMenu.buildGroups(
        ref: ref,
        context: context,
        target: target,
        capabilities: buildVoiceParticipantMenuCapabilities(
          ref: ref,
          target: target,
          voice: target.participant.voice,
        ),
        l10n: testL10n,
        close: () {},
      ),
    ),
  );
}

/// Opens the menu of [userId]: on a phone the real sheet, on desktop
/// [_DesktopMenu].
Future<ProviderContainer> _open(
  WidgetTester tester, {
  String userId = 'lead',
  String channelId = 'voice-1',
  bool phone = false,
  bool stream = false,
  Set<String> blocked = const <String>{},
  void Function(ProviderContainer c)? prepare,
}) async {
  final Size size = phone ? _kPhone : _kDesktop;
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final VoiceState voice = VoiceState(
    userId: userId,
    channelId: channelId,
    connectionId: 'conn-$userId',
    selfStream: stream,
  );
  final VoiceParticipantMenuTarget target = VoiceParticipantMenuTarget(
    participant: VoiceChannelParticipantData(userId: userId, voice: voice),
    tileId: 'tile',
    channelId: channelId,
    tileSource: stream
        ? VoiceParticipantTileSource.screenShare
        : VoiceParticipantTileSource.camera,
  );
  bool open = false;
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        inputModalityOverride(touch: phone),
        voiceSessionProvider.overrideWith(() => FakeVoiceSession(_inCall)),
        blockedUserIdsProvider.overrideWithValue(blocked),
        guildUserDisplayFromDbProvider.overrideWith(
          (Ref ref, (String, String?) args) =>
              const AsyncValue<GuildUserDisplay?>.data(null),
        ),
      ],
      child: MediaQuery(
        data: MediaQueryData(size: size, disableAnimations: true),
        child: Scaffold(
          body: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) => Column(
              children: <Widget>[
                Consumer(
                  builder: (BuildContext context, WidgetRef ref, _) =>
                      TextButton(
                        onPressed: () => phone
                            ? unawaited(
                                VoiceParticipantContextMenu.show(
                                  context,
                                  ref,
                                  target: target,
                                  position: Offset.zero,
                                ),
                              )
                            : setState(() => open = true),
                        child: const Text('open'),
                      ),
                ),
                if (open) Expanded(child: _DesktopMenu(target)),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  final ProviderContainer container = ProviderScope.containerOf(
    tester.element(find.text('open')),
  );
  container
      .read(voiceStatesMapProvider(kTestAccountUserId).notifier)
      .update(voice);
  container.listen(partyShotCallersProvider, (_, _) {});
  prepare?.call(container);
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  // The menu is there at all.
  expect(
    stream
        ? find.text(testL10n.voiceWatchStream)
        : find.text(testL10n.voiceParticipantMenuViewProfile),
    findsOneWidget,
  );
  return container;
}

void _mark(ProviderContainer c, Iterable<String> ids) =>
    ids.forEach(c.read(partyShotCallersProvider.notifier).toggle);

final Finder _item = find.text(testL10n.partyShotCallerMenuItem);
final Finder _clear = find.text(testL10n.partyShotCallerMenuClearAll);

bool _ticked(WidgetTester tester, {required bool phone}) => phone
    ? tester
          .widget<FluxerBottomSheetCheckboxItem>(
            find.ancestor(
              of: _item,
              matching: find.byType(FluxerBottomSheetCheckboxItem),
            ),
          )
          .isChecked
    : tester
          .widget<FluxerMenuCheckboxItem>(
            find.ancestor(
              of: _item,
              matching: find.byType(FluxerMenuCheckboxItem),
            ),
          )
          .isChecked;

void main() {
  for (final bool phone in <bool>[false, true]) {
    final String device = phone ? 'phone' : 'desktop';

    testWidgets('$device: ticks and unticks in the open menu, after the '
        'volume', (WidgetTester tester) async {
      final ProviderContainer c = await _open(tester, phone: phone);
      expect(_ticked(tester, phone: phone), isFalse);
      expect(_clear, findsNothing);
      expect(
        tester.getTopLeft(_item).dy,
        greaterThan(
          tester
              .getTopLeft(find.text(testL10n.voiceParticipantMenuUserVolume))
              .dy,
        ),
      );
      expect(
        tester.getTopLeft(_item).dy,
        lessThan(
          tester.getTopLeft(find.text(testL10n.voiceParticipantMenuReport)).dy,
        ),
      );

      await tester.tap(_item);
      await tester.pumpAndSettle();
      expect(c.read(partyShotCallersProvider).userIds, <String>{'lead'});
      expect(_ticked(tester, phone: phone), isTrue);
      // Only this person is marked: the tick is enough to undo it.
      expect(_clear, findsNothing);

      await tester.tap(_item);
      await tester.pumpAndSettle();
      expect(c.read(partyShotCallersProvider), ShotCallerMarks.none);
      expect(_ticked(tester, phone: phone), isFalse);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('$device: at the limit a sixth person gets a disabled item '
        'that says so', (WidgetTester tester) async {
      final ProviderContainer c = await _open(
        tester,
        phone: phone,
        prepare: (ProviderContainer c) =>
            _mark(c, <String>[for (int i = 0; i < kMaxShotCallers; i++) 'u$i']),
      );
      final Finder limit = find.text(
        testL10n.partyShotCallerMenuLimit(kMaxShotCallers),
      );
      expect(_item, findsNothing);
      expect(limit, findsOneWidget);
      expect(
        phone
            ? tester
                  .widget<FluxerBottomSheetMenuItem>(
                    find.ancestor(
                      of: limit,
                      matching: find.byType(FluxerBottomSheetMenuItem),
                    ),
                  )
                  .enabled
            : !tester
                  .widget<ContextMenuItem>(
                    find.ancestor(
                      of: limit,
                      matching: find.byType(ContextMenuItem),
                    ),
                  )
                  .isDisabled,
        isFalse,
      );

      await tester.ensureVisible(_clear);
      await tester.pumpAndSettle();
      await tester.tap(_clear);
      await tester.pumpAndSettle();
      expect(c.read(partyShotCallersProvider), ShotCallerMarks.none);
      expect(_ticked(tester, phone: phone), isFalse);
      await releaseTestWidgetTree(tester);
    });
  }

  testWidgets('someone marked can still be unticked at the limit', (
    WidgetTester tester,
  ) async {
    await _open(
      tester,
      prepare: (ProviderContainer c) =>
          _mark(c, <String>['lead', 'u1', 'u2', 'u3', 'u4']),
    );
    expect(_ticked(tester, phone: false), isTrue);
    expect(_clear, findsOneWidget);
    await releaseTestWidgetTree(tester);
  });

  final Map<String, Future<void> Function(WidgetTester tester)> absent =
      <String, Future<void> Function(WidgetTester tester)>{
        'the player': (WidgetTester t) => _open(t, userId: kTestAccountUserId),
        'a blocked person': (WidgetTester t) =>
            _open(t, blocked: const <String>{'lead'}),
        'a stream tile': (WidgetTester t) => _open(t, stream: true),
        'another call': (WidgetTester t) => _open(t, channelId: 'voice-2'),
        'the feature off': (WidgetTester t) => _open(
          t,
          prepare: (ProviderContainer c) => c
              .read(partySettingProvider(kPartyShotCaller).notifier)
              .set(false),
        ),
      };
  for (final MapEntry<String, Future<void> Function(WidgetTester tester)>(
        key: String name,
        value: Future<void> Function(WidgetTester tester) open,
      )
      in absent.entries) {
    testWidgets('absent for $name', (WidgetTester tester) async {
      await open(tester);
      expect(_item, findsNothing);
      expect(_clear, findsNothing);
      await releaseTestWidgetTree(tester);
    });
  }
}
