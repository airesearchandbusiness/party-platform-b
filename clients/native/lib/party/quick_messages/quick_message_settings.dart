import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/default_keybinds.dart'
    show isDesktopKeybindPlatform;
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/presentation/keybind_recorder.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart'
    show isMobileLayout;
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/global_keys/global_keys_settings.dart'
    show CustomKeybindGlobalStatus;
import 'package:fluxer_app/party/keybinds/keybind_issue_lines.dart';
import 'package:fluxer_app/party/keybinds/keybind_issues.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/quick_messages/quick_message.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_binding.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_channel_name.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_composer_slot.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_destination.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_key_policy.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_mentions.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_named_button.dart';
import 'package:fluxer_app/party/settings/party_setting_rows.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyQuickMessageTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    isDesktopKeybindPlatform
    ? l10n.partyQuickMessageDescription
    : l10n.partyQuickMessageDescriptionPhone;
String _macroTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyQuickMessageSearchMacro;
String _cannedTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyQuickMessageSearchCanned;
String _calloutTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyQuickMessageSearchCallout;

/// The text shown for [rejection] under the field, or null when nothing
/// should be said (an empty field).
String? quickMessageRejectionText(
  FluxerLocalizations l10n,
  QuickMessageRejection rejection,
) => switch (rejection) {
  QuickMessageRejection.empty => null,
  QuickMessageRejection.tooLong => l10n.partyQuickMessageErrorTooLong(
    kQuickMessageMaxLength,
  ),
  QuickMessageRejection.duplicate => l10n.partyQuickMessageErrorDuplicate,
  QuickMessageRejection.listFull => l10n.partyQuickMessageErrorFull(
    kQuickMessagesMax,
  ),
  QuickMessageRejection.command => l10n.partyQuickMessageErrorCommand,
};

/// The rows of the Quick messages section. Keys, and where they send, only
/// on a computer.
List<Widget> quickMessagesSettingsRows(BuildContext context, WidgetRef ref) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final bool keys = ref.watch(quickMessageKeysSupportedProvider);
  return <Widget>[
    const QuickMessagesEditor(),
    PartyChoiceSetting<QuickMessagePickerAction>(
      setting: kQuickMessagePickerAction,
      label: l10n.partyQuickMessagePickerActionLabel,
      options: <FluxerRadioItem<QuickMessagePickerAction>>[
        FluxerRadioItem<QuickMessagePickerAction>(
          value: QuickMessagePickerAction.insert,
          label: l10n.partyQuickMessagePickerActionInsert,
          description: l10n.partyQuickMessagePickerActionInsertDescription,
        ),
        FluxerRadioItem<QuickMessagePickerAction>(
          value: QuickMessagePickerAction.send,
          label: l10n.partyQuickMessagePickerActionSend,
          description: l10n.partyQuickMessagePickerActionSendDescription,
        ),
      ],
    ),
    if (keys) ...<Widget>[
      PartyChoiceSetting<QuickMessageDestinationMode>(
        setting: kQuickMessageDestinationMode,
        label: l10n.partyQuickMessageDestinationLabel,
        options: <FluxerRadioItem<QuickMessageDestinationMode>>[
          FluxerRadioItem<QuickMessageDestinationMode>(
            value: QuickMessageDestinationMode.none,
            label: l10n.partyQuickMessageDestinationNone,
            description: l10n.partyQuickMessageDestinationNoneDescription,
          ),
          FluxerRadioItem<QuickMessageDestinationMode>(
            value: QuickMessageDestinationMode.currentCall,
            label: l10n.partyQuickMessageDestinationCall,
            description: l10n.partyQuickMessageDestinationCallDescription,
          ),
          FluxerRadioItem<QuickMessageDestinationMode>(
            value: QuickMessageDestinationMode.pinnedChannel,
            label: l10n.partyQuickMessageDestinationPinned,
            description: l10n.partyQuickMessageDestinationPinnedDescription,
          ),
        ],
      ),
      const QuickMessagePinnedChannelRow(),
      const QuickMessageKeysEditor(),
    ],
    Text(
      keys ? l10n.partyQuickMessagePrivacy : l10n.partyQuickMessagePrivacyPhone,
      style: context.textStyles.bodySmall.copyWith(
        color: context.colors.textPrimaryMuted,
      ),
    ),
  ];
}

/// The four buttons of one row, so focus can move on when the pressed one
/// goes away.
class _RowFocus {
  final FocusNode edit = _anchor('edit');
  final FocusNode up = _anchor('up');
  final FocusNode down = _anchor('down');
  final FocusNode delete = _anchor('delete');

  // Not focusable itself: it marks where the button below it is.
  static FocusNode _anchor(String name) => FocusNode(
    debugLabel: 'quick message $name',
    canRequestFocus: false,
    skipTraversal: true,
  );

  void dispose() {
    edit.dispose();
    up.dispose();
    down.dispose();
    delete.dispose();
  }
}

/// Adds, edits, orders and deletes quick messages.
class QuickMessagesEditor extends ConsumerStatefulWidget {
  const QuickMessagesEditor({super.key});

  @override
  ConsumerState<QuickMessagesEditor> createState() =>
      _QuickMessagesEditorState();
}

class _QuickMessagesEditorState extends ConsumerState<QuickMessagesEditor> {
  final TextEditingController _addController = TextEditingController();
  final FocusNode _addFocus = FocusNode();
  final TextEditingController _editController = TextEditingController();
  final FocusNode _editFocus = FocusNode();
  final Map<String, _RowFocus> _rowFocus = <String, _RowFocus>{};
  QuickMessageRejection? _addRejection;
  QuickMessageRejection? _editRejection;
  String? _editingId;

  @override
  void dispose() {
    _addController.dispose();
    _addFocus.dispose();
    _editController.dispose();
    _editFocus.dispose();
    for (final _RowFocus focus in _rowFocus.values) {
      focus.dispose();
    }
    super.dispose();
  }

  _RowFocus _focusOf(String id) => _rowFocus.putIfAbsent(id, _RowFocus.new);

  List<QuickMessage> _read() => ref.read(partySettingProvider(kQuickMessages));

  void _write(List<QuickMessage> messages) =>
      ref.read(partySettingProvider(kQuickMessages).notifier).set(messages);

  /// Focuses the button under [anchor] once the rows are laid out again.
  void _focusButton(FocusNode Function() anchor) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      for (final FocusNode node in anchor().descendants) {
        if (node.canRequestFocus && !node.skipTraversal) {
          node.requestFocus();
          return;
        }
      }
    });
  }

  void _add() {
    final List<QuickMessage> messages = _read();
    final QuickMessageEdit edit = normalizeQuickMessageInput(
      _addController.text,
      existing: messages,
    );
    if (edit.text case final String text) {
      _write(<QuickMessage>[
        ...messages,
        QuickMessage(id: ref.read(quickMessageIdProvider)(), text: text),
      ]);
      _addController.clear();
    }
    setState(() => _addRejection = edit.rejection);
    // Keep the field focused so several messages can be typed in a row.
    _addFocus.requestFocus();
  }

  void _startEdit(QuickMessage message) {
    _editController.value = TextEditingValue(
      text: message.text,
      selection: TextSelection.collapsed(offset: message.text.length),
    );
    setState(() {
      _editingId = message.id;
      _editRejection = null;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _editFocus.requestFocus();
      }
    });
  }

  void _endEdit() {
    final String? id = _editingId;
    if (id == null) {
      return;
    }
    setState(() {
      _editingId = null;
      _editRejection = null;
    });
    _focusButton(() => _focusOf(id).edit);
  }

  void _saveEdit() {
    final String? id = _editingId;
    if (id == null) {
      return;
    }
    final List<QuickMessage> messages = _read();
    final QuickMessageEdit edit = normalizeQuickMessageInput(
      _editController.text,
      existing: messages,
      editingId: id,
    );
    final String? text = edit.text;
    if (text == null) {
      setState(() => _editRejection = edit.rejection);
      _editFocus.requestFocus();
      return;
    }
    _write(<QuickMessage>[
      for (final QuickMessage message in messages)
        if (message.id == id) message.copyWith(text: text) else message,
    ]);
    _endEdit();
  }

  void _move(QuickMessage message, int delta) {
    final List<QuickMessage> next = moveQuickMessage(
      _read(),
      message.id,
      delta,
    );
    _write(next);
    final int index = next.indexWhere((QuickMessage m) => m.id == message.id);
    // At an end the pressed button is off; the other one takes the focus.
    final bool up = index == next.length - 1 || (delta < 0 && index != 0);
    _focusButton(
      () => up ? _focusOf(message.id).up : _focusOf(message.id).down,
    );
  }

  void _delete(QuickMessage message) {
    final List<QuickMessage> before = _read();
    final int index = before.indexWhere((QuickMessage m) => m.id == message.id);
    if (index == -1) {
      return;
    }
    final List<QuickMessage> after = <QuickMessage>[
      for (final QuickMessage other in before)
        if (other.id != message.id) other,
    ];
    _write(after);
    setState(() {
      _addRejection = null;
      if (_editingId == message.id) {
        _editingId = null;
        _editRejection = null;
      }
    });
    if (after.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _addFocus.requestFocus();
        }
      });
    } else {
      final String next = after[index.clamp(0, after.length - 1)].id;
      _focusButton(() => _focusOf(next).delete);
    }
  }

  /// Drops the focus anchors of rows that are gone, after their widgets.
  void _forgetRows(List<QuickMessage> messages) {
    final Set<String> ids = <String>{
      for (final QuickMessage message in messages) message.id,
    };
    final List<String> gone = <String>[
      for (final String id in _rowFocus.keys)
        if (!ids.contains(id)) id,
    ];
    if (gone.isEmpty) {
      return;
    }
    final List<_RowFocus> old = <_RowFocus>[
      for (final String id in gone) _rowFocus.remove(id)!,
    ];
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (final _RowFocus focus in old) {
        focus.dispose();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<QuickMessage> messages = ref.watch(
      partySettingProvider(kQuickMessages),
    );
    _forgetRows(messages);
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    final bool full = messages.length >= kQuickMessagesMax;
    final QuickMessageRejection? rejection = full
        ? QuickMessageRejection.listFull
        : _addRejection;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          messages.isEmpty
              ? l10n.partyQuickMessageNone
              : l10n.partyQuickMessageCount(messages.length, kQuickMessagesMax),
          style: textStyles.label.copyWith(
            color: colors.textSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: layout.s2),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: FluxerInput(
                controller: _addController,
                focusNode: _addFocus,
                enabled: !full,
                hint: l10n.partyQuickMessageAddHint,
                textInputAction: TextInputAction.done,
                onChanged: (_) => setState(() => _addRejection = null),
                onSubmitted: (_) => _add(),
              ),
            ),
            SizedBox(width: layout.s2),
            FluxerButton.secondary(
              label: l10n.partyQuickMessageAdd,
              fitContent: true,
              onPressed: full ? null : _add,
            ),
          ],
        ),
        _FieldNotes(
          error: rejection == null
              ? null
              : quickMessageRejectionText(l10n, rejection),
          pingWarning: hasMassMention(_addController.text),
        ),
        if (messages.isNotEmpty) SizedBox(height: layout.s3),
        for (int i = 0; i < messages.length; i++)
          Padding(
            key: ValueKey<String>('quick-message-${messages[i].id}'),
            padding: EdgeInsets.only(bottom: layout.s2),
            child: messages[i].id == _editingId
                ? _editRow(l10n)
                : _QuickMessageRow(
                    message: messages[i],
                    focus: _focusOf(messages[i].id),
                    onEdit: () => _startEdit(messages[i]),
                    onUp: i == 0 ? null : () => _move(messages[i], -1),
                    onDown: i == messages.length - 1
                        ? null
                        : () => _move(messages[i], 1),
                    onDelete: () => _delete(messages[i]),
                  ),
          ),
      ],
    );
  }

  Widget _editRow(FluxerLocalizations l10n) {
    final layout = context.layout;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        // Escape leaves the row, not Settings.
        CallbackShortcuts(
          bindings: <ShortcutActivator, VoidCallback>{
            const SingleActivator(LogicalKeyboardKey.escape): _endEdit,
          },
          child: Row(
            children: <Widget>[
              Expanded(
                child: Semantics(
                  label: l10n.partyQuickMessageEditField,
                  child: FluxerInput(
                    controller: _editController,
                    focusNode: _editFocus,
                    textInputAction: TextInputAction.done,
                    onChanged: (_) => setState(() => _editRejection = null),
                    onSubmitted: (_) => _saveEdit(),
                  ),
                ),
              ),
              SizedBox(width: layout.s1),
              _RowButton(
                icon: PhosphorIconsBold.check,
                label: l10n.partyQuickMessageEditSave,
                onPressed: _saveEdit,
              ),
              _RowButton(
                icon: PhosphorIconsBold.x,
                label: l10n.partyQuickMessageEditCancel,
                onPressed: _endEdit,
              ),
            ],
          ),
        ),
        _FieldNotes(
          error: _editRejection == null
              ? null
              : quickMessageRejectionText(l10n, _editRejection!),
          pingWarning: hasMassMention(_editController.text),
        ),
      ],
    );
  }
}

/// What is wrong with the text above, and what will not be sent of it.
/// Announced by screen readers when it appears or changes.
class _FieldNotes extends StatelessWidget {
  const _FieldNotes({required this.error, required this.pingWarning});

  final String? error;
  final bool pingWarning;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final TextStyle style = context.textStyles.bodySmall;
    final EdgeInsets padding = EdgeInsets.only(top: context.layout.s1);
    return Semantics(
      liveRegion: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (error case final String error)
            Padding(
              padding: padding,
              child: Text(
                error,
                style: style.copyWith(color: colors.textDanger),
              ),
            ),
          if (pingWarning)
            Padding(
              padding: padding,
              child: _WarningLine(
                FluxerLocalizations.of(context).partyQuickMessagePingWarning,
              ),
            ),
        ],
      ),
    );
  }
}

/// A warning that does not rely on colour: an icon, and text in a colour
/// that stays readable in the light theme.
class _WarningLine extends StatelessWidget {
  const _WarningLine(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Padding(
        padding: const EdgeInsets.only(top: 2),
        child: PhosphorIcon(
          PhosphorIconsFill.warning,
          size: 14,
          color: context.colors.statusWarning,
        ),
      ),
      SizedBox(width: context.layout.s1),
      Flexible(
        child: Text(
          text,
          style: context.textStyles.bodySmall.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      ),
    ],
  );
}

/// One icon button that tells screen readers which message it acts on.
class _RowButton extends StatelessWidget {
  const _RowButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.anchor,
  });

  final PhosphorIconData icon;
  final String label;
  final VoidCallback? onPressed;
  final FocusNode? anchor;

  @override
  Widget build(BuildContext context) {
    // A bigger target where it is pressed with a finger.
    final double extent = isMobileLayout(context) ? 40 : 28;
    final Widget button = QuickMessageNamedButton(
      label: label,
      onPressed: onPressed,
      child: FluxerButton.desktop(
        icon: icon,
        semanticLabel: label,
        showTooltip: true,
        extent: extent,
        onPressed: onPressed,
      ),
    );
    return anchor == null
        ? button
        : Focus(
            focusNode: anchor,
            canRequestFocus: false,
            skipTraversal: true,
            includeSemantics: false,
            child: button,
          );
  }
}

class _QuickMessageRow extends StatelessWidget {
  const _QuickMessageRow({
    required this.message,
    required this.focus,
    required this.onEdit,
    required this.onUp,
    required this.onDown,
    required this.onDelete,
  });

  final QuickMessage message;
  final _RowFocus focus;
  final VoidCallback onEdit;
  final VoidCallback? onUp;
  final VoidCallback? onDown;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final String text = message.text;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.backgroundSecondary,
        borderRadius: layout.radiusMd,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: layout.s3,
          end: layout.s1,
          top: layout.s1,
          bottom: layout.s1,
        ),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                text,
                style: context.textStyles.bodyMedium.copyWith(
                  color: colors.textPrimary,
                ),
              ),
            ),
            SizedBox(width: layout.s1),
            _RowButton(
              icon: PhosphorIconsBold.pencilSimple,
              label: l10n.partyQuickMessageEdit(text),
              onPressed: onEdit,
              anchor: focus.edit,
            ),
            _RowButton(
              icon: PhosphorIconsBold.arrowUp,
              label: l10n.partyQuickMessageMoveUp(text),
              onPressed: onUp,
              anchor: focus.up,
            ),
            _RowButton(
              icon: PhosphorIconsBold.arrowDown,
              label: l10n.partyQuickMessageMoveDown(text),
              onPressed: onDown,
              anchor: focus.down,
            ),
            _RowButton(
              icon: PhosphorIconsBold.trash,
              label: l10n.partyQuickMessageDelete(text),
              onPressed: onDelete,
              anchor: focus.delete,
            ),
          ],
        ),
      ),
    );
  }
}

/// Which channel the keys send to while "A channel I pick" is chosen, and
/// the button that picks the one open behind Settings.
class QuickMessagePinnedChannelRow extends ConsumerWidget {
  const QuickMessagePinnedChannelRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(partySettingProvider(kQuickMessageDestinationMode)) !=
        QuickMessageDestinationMode.pinnedChannel) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final PinnedQuickMessageChannel? pinned = ref.watch(
      pinnedQuickMessageChannelProvider,
    );
    final String? openId = ref.watch(activeChannelIdProvider);
    final QuickMessageChannelName? open =
        openId == null || openId.isEmpty || openId == pinned?.channelId
        ? null
        : watchQuickMessageChannelName(ref, l10n, openId);

    String status = l10n.partyQuickMessagePinnedNone;
    bool attention = true;
    if (pinned != null) {
      final QuickMessageChannelName? live = watchQuickMessageChannelName(
        ref,
        l10n,
        pinned.channelId,
      );
      final String label = QuickMessageChannelName(
        name: live?.name ?? pinned.name,
        guildId: pinned.guildId,
        guildName: live == null || live.guildName.isEmpty
            ? pinned.guildName
            : live.guildName,
      ).label(l10n);
      attention =
          pinned.guildId != null &&
          watchQuickMessageChannelMissing(ref, pinned.channelId);
      status = attention
          ? l10n.partyQuickMessagePinnedGone(label)
          : l10n.partyQuickMessagePinnedCurrent(label);
    }
    final PinnedQuickMessageChannelNotifier notifier = ref.read(
      pinnedQuickMessageChannelProvider.notifier,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Semantics(
          liveRegion: true,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (attention) ...<Widget>[
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: PhosphorIcon(
                    PhosphorIconsFill.warning,
                    size: 14,
                    color: colors.statusWarning,
                  ),
                ),
                SizedBox(width: layout.s1),
              ],
              Flexible(
                child: Text(
                  status,
                  style: context.textStyles.bodyMedium.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (open != null || pinned != null) ...<Widget>[
          SizedBox(height: layout.s2),
          Wrap(
            spacing: layout.s2,
            runSpacing: layout.s2,
            children: <Widget>[
              if (open != null && openId != null)
                FluxerButton.secondary(
                  size: FluxerButtonSize.compact,
                  fitContent: true,
                  label: l10n.partyQuickMessagePinnedUse(open.label(l10n)),
                  onPressed: () => notifier.pin(
                    PinnedQuickMessageChannel(
                      channelId: openId,
                      guildId: open.guildId,
                      name: open.name,
                      guildName: open.guildName,
                    ),
                  ),
                ),
              if (pinned != null)
                FluxerButton.ghost(
                  size: FluxerButtonSize.compact,
                  label: l10n.partyQuickMessagePinnedClear,
                  onPressed: () => notifier.pin(null),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

/// The five keys: which message each sends, and the key itself.
class QuickMessageKeysEditor extends ConsumerWidget {
  const QuickMessageKeysEditor({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final bool worksInGames = ref.watch(partyGlobalInputAvailableProvider);
    final bool sendsNowhere = _keysSendNowhere(ref);
    final List<QuickMessage> messages = ref.watch(
      partySettingProvider(kQuickMessages),
    );
    // Said while setting the keys up, not by a "not sent" sound mid-match.
    final bool anyKeyReady = ref.watch(
      keybindPreferencesProvider.select(
        (KeybindPreferencesState state) =>
            Iterable<int>.generate(
              kQuickMessageKeySlots,
              (int index) => index + 1,
            ).any(
              (int slot) =>
                  quickMessageForSlot(messages, slot) != null &&
                  _hasKey(state.primaryFor(kQuickMessageSendActions[slot - 1])),
            ),
      ),
    );
    return FluxerSettingsSubsection(
      title: l10n.partyQuickMessageKeysLabel,
      description: l10n.partyQuickMessageKeysDescription,
      children: <Widget>[
        if (!worksInGames)
          _WarningLine(l10n.partyQuickMessageKeysFocusedOnly(productName)),
        Semantics(
          liveRegion: true,
          child: sendsNowhere && anyKeyReady
              ? _WarningLine(l10n.partyQuickMessageKeysNoDestination)
              : const SizedBox.shrink(),
        ),
        for (int slot = 1; slot <= kQuickMessageKeySlots; slot++)
          _KeyRow(
            key: ValueKey<int>(slot),
            slot: slot,
            sendsNowhere: sendsNowhere,
          ),
      ],
    );
  }
}

bool _hasKey(CustomKeybindEntry? entry) =>
    entry != null && entry.combo.hasTriggerInput;

/// Whether a key press has no place to send to, call or not.
bool _keysSendNowhere(WidgetRef ref) =>
    resolveQuickMessageDestination(
          mode: ref.watch(partySettingProvider(kQuickMessageDestinationMode)),
          pinned: ref.watch(pinnedQuickMessageChannelProvider),
          callConnected: false,
          callChannelId: null,
          callGuildId: null,
        )
        is QuickMessageDestinationNotChosen;

class _KeyRow extends ConsumerStatefulWidget {
  const _KeyRow({required this.slot, required this.sendsNowhere, super.key});

  final int slot;

  /// No destination is chosen, so this key does nothing yet.
  final bool sendsNowhere;

  @override
  ConsumerState<_KeyRow> createState() => _KeyRowState();
}

class _KeyRowState extends ConsumerState<_KeyRow> {
  static const String _none = '';

  /// The last key tried was turned down.
  bool _refused = false;

  KeybindAction get _action => kQuickMessageSendActions[widget.slot - 1];

  void _assign(String id) {
    final List<QuickMessage> messages = ref.read(
      partySettingProvider(kQuickMessages),
    );
    ref
        .read(partySettingProvider(kQuickMessages).notifier)
        .set(
          assignQuickMessageSlot(
            messages,
            widget.slot,
            id == _none ? null : id,
          ),
        );
  }

  void _record(StoredKeybindCombo combo) {
    final bool refused = quickMessageKeyProblem(combo) != null;
    setState(() => _refused = refused);
    if (!refused) {
      unawaited(
        ref
            .read(keybindPreferencesProvider.notifier)
            .setPrimaryCombo(_action, combo),
      );
    }
  }

  /// A key pressed with AltGr types a character, so it would be refused at
  /// every press; say so now.
  bool _refuseTyping(KeyEvent event) {
    final bool refused = partyKeyTypesWithAltGr(event);
    if (refused) {
      setState(() => _refused = true);
    }
    return refused;
  }

  void _clear() {
    setState(() => _refused = false);
    unawaited(
      ref
          .read(keybindPreferencesProvider.notifier)
          .removeCustomKeybindsForAction(_action),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final int slot = widget.slot;
    final List<QuickMessage> messages = ref.watch(
      partySettingProvider(kQuickMessages),
    );
    final CustomKeybindEntry? entry = ref.watch(
      keybindPreferencesProvider.select(
        (KeybindPreferencesState state) => state.primaryFor(_action),
      ),
    );
    final List<KeybindIssue> issues = entry == null
        ? const <KeybindIssue>[]
        : ref.watch(partyKeybindIssuesProvider).forCustom(entry.id);
    final String? messageId = quickMessageForSlot(messages, slot)?.id;
    final bool hasKey = _hasKey(entry);
    final String label = l10n.partyQuickMessageKeyRow(slot);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: label,
      child: Container(
        padding: EdgeInsets.all(layout.s3),
        decoration: BoxDecoration(
          color: colors.backgroundSecondary,
          borderRadius: layout.radiusMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ExcludeSemantics(
              child: Text(
                label,
                style: context.textStyles.label.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ),
            SizedBox(height: layout.s2),
            Wrap(
              spacing: layout.s3,
              runSpacing: layout.s2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                SizedBox(
                  width: 240,
                  child: FluxerSelect<String>(
                    value: messageId ?? _none,
                    // Read by screen readers as the name of the list.
                    hint: label,
                    sheetTitle: label,
                    stretch: true,
                    items: <FluxerSelectItem<String>>[
                      FluxerSelectItem<String>(
                        value: _none,
                        label: l10n.partyQuickMessageKeyMessageNone,
                      ),
                      for (final QuickMessage message in messages)
                        FluxerSelectItem<String>(
                          value: message.id,
                          label: message.text,
                        ),
                    ],
                    onChanged: _assign,
                  ),
                ),
                KeybindRecorder(
                  combo:
                      entry?.combo ??
                      const StoredKeybindCombo(enabled: true, global: true),
                  onChanged: _record,
                  refuseKey: _refuseTyping,
                ),
                if (hasKey)
                  FluxerButton.ghost(
                    size: FluxerButtonSize.compact,
                    isSquare: true,
                    icon: PhosphorIconsBold.x,
                    semanticLabel: l10n.partyQuickMessageKeyClear(slot),
                    onPressed: _clear,
                  ),
              ],
            ),
            Semantics(
              liveRegion: true,
              child: _refused
                  ? Padding(
                      padding: EdgeInsets.only(top: layout.s2),
                      child: Text(
                        l10n.partyQuickMessageKeyRefused,
                        style: context.textStyles.smallText.copyWith(
                          color: colors.textDanger,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            if (hasKey && messageId == null)
              Padding(
                padding: EdgeInsets.only(top: layout.s2),
                child: Text(
                  l10n.partyQuickMessageKeysNoMessage,
                  style: context.textStyles.smallText.copyWith(
                    color: colors.textTertiary,
                  ),
                ),
              ),
            // "Works in games" only for a key that sends something.
            if (entry != null &&
                hasKey &&
                messageId != null &&
                !widget.sendsNowhere)
              CustomKeybindGlobalStatus(entry: entry),
            if (issues.isNotEmpty) ...<Widget>[
              SizedBox(height: layout.s2),
              KeybindIssueLines(issues: issues),
            ],
          ],
        ),
      ),
    );
  }
}

/// The Quick messages section of the Gaming settings page, on every
/// platform. Reset empties the list and the two choices; it leaves the key
/// binds (they belong to Shortcuts) and the picked channel.
const PartySettingsEntry kQuickMessagesSettingsEntry = PartySettingsEntry(
  id: 'party-quick-messages',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[_macroTerm, _cannedTerm, _calloutTerm],
  settings: <PartySetting<Object?>>[
    kQuickMessages,
    kQuickMessagePickerAction,
    kQuickMessageDestinationMode,
  ],
  builder: quickMessagesSettingsRows,
);
