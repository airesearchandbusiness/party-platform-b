// What upstream's quick switcher files call into. They import this one file,
// so each upstream edit stays a single import plus the call sites.

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_result_unread_state.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/quick_switcher_desktop_body.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_announcer.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_keys.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_row_label.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_voice_join.dart';

export 'package:fluxer_app/party/quick_switcher/quick_switcher_announcer.dart'
    show PartyQuickSwitcherAnnouncements;
export 'package:fluxer_app/party/quick_switcher/quick_switcher_default_sections.dart'
    show partyQuickSwitcherDefaultResults;
export 'package:fluxer_app/party/quick_switcher/quick_switcher_ranking.dart'
    show PartySwitcherSignals, partyRankCandidateSets;
export 'package:fluxer_app/party/quick_switcher/quick_switcher_row_label.dart'
    show partyQuickSwitcherRowLabel;
export 'package:fluxer_app/party/quick_switcher/quick_switcher_signals.dart'
    show partyQuickSwitcherSignals;
export 'package:fluxer_app/party/quick_switcher/voice_row_occupancy.dart'
    show PartyVoiceRowOccupancy, partyWatchInVoiceRow, partyWatchVoiceRowPeople;

QuickSwitcherResult? _selected(QuickSwitcherState state) {
  final int index = state.selectedIndex;
  return index >= 0 && index < state.results.length
      ? state.results[index]
      : null;
}

bool _isInVoiceChannel(WidgetRef ref, QuickSwitcherVoiceChannelResult row) {
  final VoiceSessionState session = ref.read(voiceSessionProvider);
  return session.isInVoice &&
      session.guildId == row.guildId &&
      session.channelId == row.channelId;
}

PartySwitcherKeyAction _keyAction(
  WidgetRef ref,
  KeyEvent event,
  QuickSwitcherResult? selected,
) {
  final HardwareKeyboard keyboard = HardwareKeyboard.instance;
  return partySwitcherKeyAction(
    key: event.logicalKey,
    isRepeat: event is KeyRepeatEvent,
    ctrl: keyboard.isControlPressed,
    shift: keyboard.isShiftPressed,
    alt: keyboard.isAltPressed,
    meta: keyboard.isMetaPressed,
    selected: selected,
    inThatVoiceChannel:
        selected is QuickSwitcherVoiceChannelResult &&
        _isInVoiceChannel(ref, selected),
  );
}

/// Whether [event] is one of Party's keys in the desktop switcher's search
/// field, so that no app shortcut runs on it as well: Ctrl+Enter also
/// answers a ringing call.
bool partyQuickSwitcherClaimsKeyEvent(WidgetRef ref, KeyEvent event) {
  final BuildContext? focused = FocusManager.instance.primaryFocus?.context;
  if (focused == null ||
      focused.findAncestorWidgetOfExactType<EditableText>() == null ||
      focused.findAncestorWidgetOfExactType<QuickSwitcherDesktopBody>() ==
          null) {
    return false;
  }
  return _keyAction(ref, event, _selected(ref.read(quickSwitcherProvider))) !=
      PartySwitcherKeyAction.none;
}

/// Party keys of the desktop switcher's search field, checked before
/// upstream's. Returns null for any key that is not Party's, so upstream
/// handles it as before (plain Enter included).
KeyEventResult? partyQuickSwitcherHandleKey({
  required BuildContext context,
  required WidgetRef ref,
  required KeyEvent event,
  required VoidCallback onClose,
  required void Function(QuickSwitcherResult result) execute,
}) {
  if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
    return null;
  }
  final QuickSwitcherResult? selected = _selected(
    ref.read(quickSwitcherProvider),
  );
  switch (_keyAction(ref, event, selected)) {
    case PartySwitcherKeyAction.none:
      return null;
    case PartySwitcherKeyAction.swallow:
      return KeyEventResult.handled;
    case PartySwitcherKeyAction.openOnly:
      execute(selected!);
      return KeyEventResult.handled;
    case PartySwitcherKeyAction.joinVoice:
      final PartyQuickSwitcherAnnouncer announcer = ref.read(
        partyQuickSwitcherAnnouncerProvider,
      );
      unawaited(
        ref.read(partyQuickSwitcherJoinActionProvider)(
          context: context,
          ref: ref,
          result: selected! as QuickSwitcherVoiceChannelResult,
          onClose: onClose,
          announce: (String message) {
            if (!context.mounted) {
              return;
            }
            announcer.alert(
              view: View.maybeOf(context),
              message: message,
              textDirection: Directionality.of(context),
            );
          },
        ),
      );
      return KeyEventResult.handled;
  }
}

/// Speaks the row the keyboard just selected. Called only for key moves,
/// never for pointer hover.
void partyQuickSwitcherSelectionMoved(BuildContext context, WidgetRef ref) {
  final QuickSwitcherState state = ref.read(quickSwitcherProvider);
  final QuickSwitcherResult? selected = _selected(state);
  if (selected == null) {
    return;
  }
  final QuickSwitcherResultUnreadState unread =
      quickSwitcherUnreadStateForResult(
        result: selected,
        unreadByChannelId: state.unreadByChannelId,
        isActive: false,
      );
  final int people = switch (selected) {
    QuickSwitcherVoiceChannelResult(:final guildId, :final channelId) =>
      ref.read(guildChannelVoiceParticipantCountProvider(guildId, channelId)),
    _ => 0,
  };
  ref
      .read(partyQuickSwitcherAnnouncerProvider)
      .selectionMoved(
        view: View.maybeOf(context),
        message: partyQuickSwitcherRowLabel(
          l10n: FluxerLocalizations.of(context),
          result: selected,
          mentionCount: unread.mentionCount,
          hasUnread: unread.hasUnread,
          voicePeople: people,
          inVoice:
              selected is QuickSwitcherVoiceChannelResult &&
              _isInVoiceChannel(ref, selected),
        ),
        textDirection: Directionality.of(context),
      );
}
