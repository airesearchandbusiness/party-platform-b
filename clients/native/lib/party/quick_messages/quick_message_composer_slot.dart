import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/mobile_composer_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/wide_composer_layout.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo_format.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart'
    show isMobileLayout;
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/global_keys/elevation/elevated_notice_route.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_messages/quick_message.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_binding.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_controller.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_key_policy.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_named_button.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_picker_host.dart';
import 'package:fluxer_app/party/search_panel/search_panel_layout.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

/// What picking a message from the list does.
enum QuickMessagePickerAction {
  /// Puts it in the message box, to change or send.
  insert,

  /// Sends it to the open chat.
  send,
}

const PartyEnumSetting<QuickMessagePickerAction> kQuickMessagePickerAction =
    PartyEnumSetting<QuickMessagePickerAction>(
      'party_quick_message_picker_action',
      values: QuickMessagePickerAction.values,
      defaultValue: QuickMessagePickerAction.insert,
    );

/// Narrowest message box, at 100% text size, that keeps the button while
/// the player types. Below it the button would leave too little of a line
/// to read. A 360 px wide phone gives the box about 186 px.
const double kQuickMessageButtonMinSlotWidth = 180;

/// Below this not even an empty message box has room for the button.
const double kQuickMessageButtonMinEmptySlotWidth = 80;

/// Whether a composer slot of [slotWidth] has room for the button beside
/// the text being typed, at the text scale [textScale]. Without that room
/// the button shows only while the box is empty.
bool quickMessageButtonFits({
  required double slotWidth,
  required double textScale,
}) => slotWidth >= kQuickMessageButtonMinSlotWidth * textScale;

/// The text shown under a message in the list: the key that sends
/// [slot], or null when it has none that works.
String? quickMessageSlotKeyLabel(
  KeybindPreferencesState preferences,
  int? slot,
) {
  if (slot == null) {
    return null;
  }
  final KeybindAction action = kQuickMessageSendActions[slot - 1];
  for (final CustomKeybindEntry entry in preferences.customKeybinds) {
    if (entry.resolvedAction == action &&
        entry.isActive &&
        partyQuickMessageBindAllowed(action, entry.combo)) {
      return formatKeybindComboChips(entry.combo.toKeybindCombo()).join('+');
    }
  }
  return null;
}

/// The message box [child] with a button that opens the list of quick
/// messages.
///
/// With no quick messages it is exactly [child]. Where the box is too
/// narrow to type beside the button, the button makes way as soon as there
/// is text. Adding the first message, typing or resizing the window keeps
/// the field with its focus, caret and draft.
class PartyQuickMessageComposerSlot extends ConsumerStatefulWidget {
  const PartyQuickMessageComposerSlot({
    required this.channelId,
    required this.enabled,
    required this.focusNode,
    required this.draft,
    required this.canInsert,
    required this.onInsert,
    required this.child,
    super.key,
  });

  final String channelId;

  /// Whether the player may write here.
  final bool enabled;

  /// The message box's focus, given back when the list closes.
  final FocusNode focusNode;

  /// The text in the message box.
  final ValueListenable<TextEditingValue> draft;

  /// Whether the message box can take text right now (not while a command
  /// is filled in or a voice message is recorded).
  final bool Function() canInsert;

  /// Puts a text in the message box and focuses it.
  final ValueChanged<String> onInsert;

  final Widget child;

  @override
  ConsumerState<PartyQuickMessageComposerSlot> createState() =>
      _PartyQuickMessageComposerSlotState();
}

class _PartyQuickMessageComposerSlotState
    extends ConsumerState<PartyQuickMessageComposerSlot> {
  final GlobalKey _fieldKey = GlobalKey(debugLabel: 'quick message field');
  final GlobalKey _buttonKey = GlobalKey(debugLabel: 'quick message button');
  late final PartyQuickMessagePickerHost _host;
  bool _open = false;

  @override
  void initState() {
    super.initState();
    _host = ref.read(partyQuickMessagePickerHostProvider)
      ..attach(this, _openFromKey);
  }

  @override
  void dispose() {
    _host.detach(this);
    super.dispose();
  }

  bool _openFromKey() {
    if (!mounted ||
        _open ||
        !widget.enabled ||
        !TickerMode.getValuesNotifier(context).value.enabled ||
        PartySearchCovered.isCovered(context) ||
        !(ModalRoute.of(context)?.isCurrent ?? true)) {
      return false;
    }
    unawaited(_openList());
    return true;
  }

  Rect? _anchorRect() {
    final BuildContext target = _buttonKey.currentContext ?? context;
    final RenderObject? box = target.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return null;
    }
    return box.localToGlobal(Offset.zero) & box.size;
  }

  Future<void> _openList() async {
    if (_open || !widget.enabled) {
      return;
    }
    final Rect? anchor = _anchorRect();
    if (anchor == null) {
      return;
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<QuickMessage> messages = ref.read(
      partySettingProvider(kQuickMessages),
    );
    final bool keys = ref.read(quickMessageKeysSupportedProvider);
    final KeybindPreferencesState preferences = ref.read(
      keybindPreferencesProvider,
    );
    final bool touch = !usesDesktopPointerUi(context);
    // On a touch screen, focus brings up the keyboard; give it back only
    // when it was there.
    final bool refocus = !touch || widget.focusNode.hasFocus;
    final bool pickable = !_inserts() || widget.canInsert();
    final String channelId = widget.channelId;
    QuickMessage? picked;
    bool edit = false;
    _open = true;
    try {
      await FluxerActionMenu.show(
        context,
        position: anchor.topRight,
        anchorRect: anchor,
        placement: FluxerDesktopPlacement.aboveEnd,
        sheetTitle: l10n.partyQuickMessageTitle,
        builder: (BuildContext menuContext, VoidCallback close) =>
            fluxerMenuGroups(<List<Widget>>[
              <Widget>[
                for (final QuickMessage message in messages)
                  FluxerMenuItem(
                    label: message.text,
                    // Shown in full: two callouts can start alike, and a
                    // pick may go out at once.
                    wrapLabel: true,
                    hint: keys
                        ? quickMessageSlotKeyLabel(preferences, message.keySlot)
                        : null,
                    enabled: pickable,
                    onPressed: () {
                      picked = message;
                      close();
                    },
                  ),
              ],
              <Widget>[
                FluxerMenuItem(
                  label: l10n.partyQuickMessageEditList,
                  icon: PhosphorIconsRegular.pencilSimple,
                  onPressed: () {
                    edit = true;
                    close();
                  },
                ),
              ],
            ]),
      );
    } finally {
      _open = false;
    }
    if (!mounted) {
      return;
    }
    if (edit) {
      ref.read(partyOpenGamingSettingsProvider)();
      return;
    }
    final QuickMessage? message = picked;
    // The chat behind the list can change while it is open (a link, a key,
    // a kick). What was picked for one chat never lands in another.
    if (message == null || widget.channelId != channelId || !widget.enabled) {
      if (refocus) {
        widget.focusNode.requestFocus();
      }
      return;
    }
    if (_inserts()) {
      widget.onInsert(message.text);
      return;
    }
    unawaited(
      ref
          .read(quickMessageControllerProvider)
          // The open chat is on screen, so it exists; a guild ID would only
          // matter for a channel that may be gone.
          .sendFromPicker(message, channelId: channelId, guildId: null),
    );
    if (refocus) {
      widget.focusNode.requestFocus();
    }
  }

  /// While a message is being edited, sending a new one from the same box
  /// would be a surprise, so the text goes into the edit.
  bool _inserts() =>
      ref.read(partySettingProvider(kQuickMessagePickerAction)) ==
          QuickMessagePickerAction.insert ||
      ref.read(chatViewModelProvider).editingMessage != null;

  Widget _button(FluxerLocalizations l10n, {required bool mobile}) {
    final VoidCallback? onPressed = widget.enabled
        ? () => unawaited(_openList())
        : null;
    const PhosphorIconData icon = PhosphorIconsFill.lightning;
    if (mobile) {
      return SizedBox(
        width: MobileComposerLayout.buttonExtent,
        height: MobileComposerLayout.sendExtent,
        child: Center(
          child: MobileComposerIconButton(
            icon: icon,
            semanticLabel: l10n.partyQuickMessageButtonLabel,
            onPressed: onPressed,
          ),
        ),
      );
    }
    if (isTouchPrimaryInput(ref)) {
      return FluxerButton.circleAlt(
        icon: icon,
        semanticLabel: l10n.partyQuickMessageButtonLabel,
        onPressed: onPressed,
      );
    }
    return WideComposerMouseButton(
      icon: icon,
      tooltip: l10n.partyQuickMessageButtonLabel,
      keybindAction: KeybindAction.partyQuickMessages,
      onPressed: onPressed,
    );
  }

  /// The button with the gap before it.
  Widget _buttonCell(
    FluxerLocalizations l10n, {
    required bool mobile,
    required bool touch,
  }) => Padding(
    padding: EdgeInsetsDirectional.only(
      start: mobile
          ? MobileComposerLayout.trailingGap
          : touch
          ? WideComposerLayout.actionGap
          : WideComposerLayout.mouseActionGap,
    ),
    child: QuickMessageNamedButton(
      key: _buttonKey,
      label: l10n.partyQuickMessageButtonLabel,
      onPressed: widget.enabled ? () => unawaited(_openList()) : null,
      child: _button(l10n, mobile: mobile),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final Widget field = KeyedSubtree(key: _fieldKey, child: widget.child);
    final bool empty = ref.watch(
      partySettingProvider(
        kQuickMessages,
      ).select((List<QuickMessage> messages) => messages.isEmpty),
    );
    if (empty) {
      return field;
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool mobile = isMobileLayout(context);
    final bool touch = isTouchPrimaryInput(ref);
    final double textScale = MediaQuery.textScalerOf(context).scale(100) / 100;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final Widget cell = _buttonCell(l10n, mobile: mobile, touch: touch);
        return Row(
          // The same alignment as the composer row around it, so the button
          // lines up with its neighbours when the field grows.
          crossAxisAlignment: mobile
              ? CrossAxisAlignment.end
              : touch
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(child: field),
            if (quickMessageButtonFits(slotWidth: width, textScale: textScale))
              cell
            else if (width >= kQuickMessageButtonMinEmptySlotWidth)
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: widget.draft,
                builder:
                    (
                      BuildContext context,
                      TextEditingValue draft,
                      Widget? cell,
                    ) => draft.text.isEmpty && widget.canInsert()
                    ? cell!
                    : const SizedBox.shrink(),
                child: cell,
              ),
          ],
        );
      },
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(FlagProperty('open', value: _open, ifTrue: 'list open'));
  }
}
