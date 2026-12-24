import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/daos/message_dao.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/notifications/data/mention_header_loader.dart';
import 'package:fluxer_app/features/notifications/domain/mention_header.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/mention_inbox_card.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_game_watch.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_labels.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_opener.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_presenter.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_remove.dart';
import 'package:fluxer_app/party/message_reminders/message_reminder_store.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// How long the list waits for one message this device does not have.
const Duration kMessageReminderListFetchTimeout = Duration(seconds: 10);

/// Marks the navigators the list is open on.
final Expando<bool> _openOn = Expando<bool>('messageReminderList');

/// Opens the account's message reminders. Does nothing while they are open.
Future<void> showMessageReminderList(BuildContext context) async {
  final NavigatorState navigator = Navigator.of(context, rootNavigator: true);
  if (_openOn[navigator] ?? false) {
    return;
  }
  _openOn[navigator] = true;
  try {
    await FluxerBottomSheet.showScrollable<void>(
      context,
      title: FluxerLocalizations.of(context).partyMessageReminderSectionTitle,
      subtitle: const _CountLine(),
      useRootNavigator: true,
      builder:
          (
            BuildContext sheetContext,
            ScrollController scrollController,
            VoidCallback close,
          ) => MessageReminderList(scrollController: scrollController),
    );
  } finally {
    _openOn[navigator] = null;
  }
}

/// "3 of 25", so that a full list is no surprise.
class _CountLine extends ConsumerWidget {
  const _CountLine();

  @override
  Widget build(BuildContext context, WidgetRef ref) => Text(
    FluxerLocalizations.of(context).partyMessageReminderCount(
      ref.watch(
        messageRemindersProvider.select(
          (MessageRemindersState s) => s.reminders.length,
        ),
      ),
      kMessageRemindersMax,
    ),
    style: context.textStyles.bodySmall.copyWith(
      color: context.colors.textPrimaryMuted,
    ),
  );
}

enum _RowState { loading, message, deleted, failed }

/// What a row shows besides its time.
@immutable
class _RowContent {
  const _RowContent({
    this.state = _RowState.loading,
    this.message,
    this.place,
    this.header,
  });

  final _RowState state;
  final Message? message;
  final MessageReminderPlace? place;
  final MentionHeaderResult? header;

  _RowContent withMessage(Message value) => _RowContent(
    state: _RowState.message,
    message: value,
    place: place,
    header: header,
  );

  _RowContent withState(_RowState value) =>
      _RowContent(state: value, place: place, header: header);
}

/// The rows of the list, or a line on how to add one.
class MessageReminderList extends ConsumerStatefulWidget {
  const MessageReminderList({required this.scrollController, super.key});

  final ScrollController scrollController;

  @override
  ConsumerState<MessageReminderList> createState() =>
      _MessageReminderListState();
}

class _MessageReminderListState extends ConsumerState<MessageReminderList> {
  final Map<String, _RowContent> _contents = <String, _RowContent>{};

  /// Around each row's Remove button, to move focus there.
  final Map<String, FocusNode> _removeAreas = <String, FocusNode>{};

  /// Message ids in the order the list opened with. One that comes due stays
  /// where it is, so that no button moves from under the pointer.
  List<String> _order = const <String>[];
  String? _accountId;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _accountId = ref.read(messageRemindersProvider).accountId;
    unawaited(_load());
  }

  @override
  void dispose() {
    for (final FocusNode node in _removeAreas.values) {
      node.dispose();
    }
    super.dispose();
  }

  FocusNode _removeArea(String messageId) => _removeAreas.putIfAbsent(
    messageId,
    () => FocusNode(
      debugLabel: 'MessageReminderRemove',
      canRequestFocus: false,
      skipTraversal: true,
    ),
  );

  void _put(String messageId, _RowContent content) =>
      setState(() => _contents[messageId] = content);

  /// Fills the rows that have no content yet: first from this device, then
  /// what is missing from the server, one at a time. Stops when the list
  /// closes or the account changes.
  Future<void> _load() async {
    if (_loading) {
      return;
    }
    _loading = true;
    final String? accountId = _accountId;
    bool isCurrent() => mounted && _accountId == accountId;
    try {
      for (;;) {
        final List<MessageReminder> missing = <MessageReminder>[
          for (final MessageReminder reminder
              in ref.read(messageRemindersProvider).reminders)
            if (!_contents.containsKey(reminder.messageId)) reminder,
        ];
        if (missing.isEmpty || accountId == null) {
          return;
        }
        await _loadFromDevice(missing, isCurrent);
        for (final MessageReminder reminder in missing) {
          if (!isCurrent()) {
            return;
          }
          final _RowContent content =
              _contents[reminder.messageId] ?? const _RowContent();
          if (content.state == _RowState.loading) {
            await _fetch(reminder, content, isCurrent);
          }
        }
        if (!isCurrent()) {
          return;
        }
      }
    } finally {
      _loading = false;
      if (mounted && _accountId != accountId) {
        unawaited(_load());
      }
    }
  }

  Future<void> _loadFromDevice(
    List<MessageReminder> reminders,
    bool Function() isCurrent,
  ) async {
    final db.FluxerDatabase database = ref.read(fluxerDatabaseProvider);
    final Map<String, Message> messages = <String, Message>{};
    try {
      for (final db.Message row
          in await database.messageDao.getMessagesByKeys(<MessageKey>[
            for (final MessageReminder reminder in reminders)
              (channelId: reminder.channelId, id: reminder.messageId),
          ])) {
        messages[row.id] = Message.fromRow(row);
      }
    } on Object catch (e, st) {
      talker.error('[MessageReminders] list not read', e, st);
    }
    final Map<String, _RowContent> loaded = <String, _RowContent>{};
    for (final MessageReminder reminder in reminders) {
      MessageReminderPlace? place;
      MentionHeaderResult? header;
      try {
        place = await loadMessageReminderPlace(database, reminder);
        if (place != null) {
          header = await loadMentionHeaderForChannelId(
            database,
            reminder.channelId,
          );
        }
      } on Object catch (e, st) {
        talker.error('[MessageReminders] place not read', e, st);
      }
      final _RowContent content = _RowContent(place: place, header: header);
      final Message? message = messages[reminder.messageId];
      loaded[reminder.messageId] = message == null
          ? content
          : content.withMessage(message);
    }
    if (isCurrent()) {
      setState(() => _contents.addAll(loaded));
    }
  }

  Future<void> _fetch(
    MessageReminder reminder,
    _RowContent content,
    bool Function() isCurrent,
  ) async {
    _RowContent next;
    try {
      next = content.withMessage(
        await ref
            .read(messageReminderFetchProvider)(
              channelId: reminder.channelId,
              messageId: reminder.messageId,
            )
            .timeout(kMessageReminderListFetchTimeout),
      );
    } on Object catch (e) {
      next = content.withState(
        isMessageGone(e) ? _RowState.deleted : _RowState.failed,
      );
    }
    if (isCurrent()) {
      _put(reminder.messageId, next);
    }
  }

  /// The rows where they already are; a new one goes to the end.
  List<MessageReminder> _rows(
    MessageRemindersState state,
    bool Function(MessageReminder) isDue,
  ) {
    final Map<String, MessageReminder> byId = <String, MessageReminder>{
      // Already by time.
      for (final MessageReminder reminder in state.reminders.where(isDue))
        reminder.messageId: reminder,
      for (final MessageReminder reminder in state.reminders)
        reminder.messageId: reminder,
    };
    _order = <String>{..._order.where(byId.containsKey), ...byId.keys}.toList();
    return <MessageReminder>[for (final String id in _order) byId[id]!];
  }

  /// The row that takes the focus when [messageId]'s goes: the next one,
  /// else the previous one.
  String? _neighbourOf(String messageId) {
    final int index = _order.indexOf(messageId);
    return index < 0 || _order.length < 2
        ? null
        : _order[index + 1 < _order.length ? index + 1 : index - 1];
  }

  void _remove(MessageReminder reminder) {
    final String? neighbour = _neighbourOf(reminder.messageId);
    // With Undo: the rows below move up, so a double click takes the next
    // one along.
    removeMessageReminder(
      reminder,
      store: ref.read(messageRemindersProvider.notifier),
      accountId: _accountId,
      toasts: ref.read(toastProvider.notifier),
      l10n: FluxerLocalizations.of(context),
    );
    _focusAfterFrame(neighbour);
  }

  Future<void> _open(MessageReminder reminder) async {
    final String? accountId = _accountId;
    if (accountId == null) {
      return;
    }
    final String? neighbour = _neighbourOf(reminder.messageId);
    await ref
        .read(messageReminderOpenerProvider)
        .open(reminder, accountId: accountId);
    // Still here: the message was gone, and its row with it.
    if (mounted &&
        ref.read(messageRemindersProvider).find(reminder.messageId) == null &&
        (ModalRoute.of(context)?.isCurrent ?? false)) {
      _focusAfterFrame(neighbour);
    }
  }

  void _focusAfterFrame(String? messageId) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final FocusNode? area = messageId == null
          ? null
          : _removeAreas[messageId];
      final FocusNode? button = area?.context == null
          ? null
          : area!.traversalDescendants.firstOrNull;
      if (button != null) {
        button.requestFocus();
        return;
      }
      // Nothing left: the Close button.
      ReadingOrderTraversalPolicy()
          .findFirstFocus(FocusScope.of(context), ignoreCurrentFocus: true)
          ?.requestFocus();
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  void _onReminders(
    MessageRemindersState? previous,
    MessageRemindersState next,
  ) {
    if (next.accountId != _accountId) {
      setState(() {
        _accountId = next.accountId;
        _contents.clear();
        _order = const <String>[];
      });
    }
    unawaited(_load());
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(messageRemindersProvider, _onReminders);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final MessageRemindersState state = ref.watch(messageRemindersProvider);
    final Set<String> dueKeys = ref.watch(messageRemindersDueProvider);
    final MessageReminderLabels labels = MessageReminderLabels.watch(ref, l10n);
    final DateTime now = ref.read(messageReminderClockProvider)();
    bool isDue(MessageReminder reminder) => isListedAsDue(reminder, dueKeys);
    final List<MessageReminder> rows = _rows(state, isDue);
    final EdgeInsets padding = FluxerBottomSheet.scrollViewPadding(
      context,
      padding: EdgeInsets.symmetric(
        horizontal: context.layout.s4,
        vertical: context.layout.s2,
      ),
    );
    if (rows.isEmpty) {
      return ListView(
        controller: widget.scrollController,
        padding: padding,
        children: <Widget>[
          Semantics(
            container: true,
            liveRegion: true,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: context.layout.s8),
              child: Column(
                children: <Widget>[
                  Text(
                    l10n.partyMessageReminderEmptyTitle,
                    textAlign: TextAlign.center,
                    style: context.textStyles.username.copyWith(
                      color: context.colors.textPrimary,
                    ),
                  ),
                  SizedBox(height: context.layout.s2),
                  Text(
                    l10n.partyMessageReminderEmptyBody,
                    textAlign: TextAlign.center,
                    style: context.textStyles.bodySmall.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }
    return ListView.builder(
      controller: widget.scrollController,
      padding: padding,
      itemCount: rows.length,
      findChildIndexCallback: (Key key) {
        final int index = key is ValueKey<String>
            ? _order.indexOf(key.value)
            : -1;
        return index < 0 ? null : index;
      },
      itemBuilder: (BuildContext context, int index) {
        final MessageReminder reminder = rows[index];
        final bool due = isDue(reminder);
        return _ReminderRow(
          key: ValueKey<String>(reminder.messageId),
          reminder: reminder,
          content: _contents[reminder.messageId] ?? const _RowContent(),
          isDue: due,
          status: labels.status(reminder, isDue: due, now: now),
          removeArea: _removeArea(reminder.messageId),
          onOpen: () => _open(reminder),
          onRemove: () => _remove(reminder),
        );
      },
    );
  }
}

class _ReminderRow extends StatelessWidget {
  const _ReminderRow({
    required this.reminder,
    required this.content,
    required this.isDue,
    required this.status,
    required this.removeArea,
    required this.onOpen,
    required this.onRemove,
    super.key,
  });

  final MessageReminder reminder;
  final _RowContent content;
  final bool isDue;
  final String status;
  final FocusNode removeArea;
  final Future<void> Function() onOpen;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final TextStyle small = context.textStyles.bodySmall;
    final String place =
        content.place?.label(l10n) ?? l10n.partyMessageReminderUnknownPlace;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: layout.s3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              // A due one differs by icon and weight too, not by colour alone.
              PhosphorIcon(
                isDue
                    ? PhosphorIconsFill.bellRinging
                    : PhosphorIconsRegular.clock,
                size: 16,
                color: isDue ? colors.textPrimary : colors.textPrimaryMuted,
              ),
              SizedBox(width: layout.s2),
              Expanded(
                child: Text(
                  status,
                  style: isDue
                      ? small.copyWith(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w600,
                        )
                      : small.copyWith(color: colors.textPrimaryMuted),
                ),
              ),
            ],
          ),
          if (content.message case final Message message)
            MentionInboxCard(
              messageId: reminder.messageId,
              message: message,
              header: content.header?.header,
              previewGuildId: content.header?.guildIdForPreview,
              title: MentionInboxCardTitle.plain,
              isUnread: true,
              removeLabel: l10n.partyMessageReminderRemove,
              onJump: (Message _) => unawaited(onOpen()),
              onRemove: (String _) => onRemove(),
            )
          else
            Padding(
              padding: EdgeInsets.symmetric(vertical: layout.s2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    place,
                    style: small.copyWith(color: colors.textSecondary),
                  ),
                  Text(switch (content.state) {
                    _RowState.deleted => l10n.partyMessageReminderRowDeleted,
                    _RowState.failed => l10n.partyMessageReminderRowFailed,
                    _RowState.loading ||
                    _RowState.message => l10n.partyMessageReminderRowLoading,
                  }, style: small.copyWith(color: colors.textPrimaryMuted)),
                ],
              ),
            ),
          SizedBox(height: layout.s1),
          Wrap(
            spacing: layout.s2,
            runSpacing: layout.s2,
            children: <Widget>[
              FluxerButton.secondary(
                label: l10n.partyMessageReminderOpen,
                semanticLabel: l10n.partyMessageReminderOpenLabel(
                  place,
                  status,
                ),
                size: FluxerButtonSize.compact,
                fitContent: true,
                onPressedAsync: content.state == _RowState.deleted
                    ? null
                    : onOpen,
              ),
              Focus(
                focusNode: removeArea,
                includeSemantics: false,
                child: FluxerButton.secondary(
                  label: l10n.partyMessageReminderRemove,
                  semanticLabel: l10n.partyMessageReminderRemoveLabel(
                    place,
                    status,
                  ),
                  size: FluxerButtonSize.compact,
                  fitContent: true,
                  onPressed: onRemove,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
