import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_copy.dart';
import 'package:riverpod/src/framework.dart' show Override;

const String kChannel = 'channel-1';

final DateTime kNow = DateTime.utc(2026, 1, 1, 12);

Message codeMessage(
  String content, {
  String id = 'm1',
  String authorId = 'friend',
  int type = messageTypeDefault,
  MessageDeliveryState deliveryState = MessageDeliveryState.sent,
  DateTime? timestamp,
}) => Message(
  id: id,
  channelId: kChannel,
  authorId: authorId,
  authorName: 'Friend',
  content: content,
  timestamp: timestamp ?? kNow.subtract(const Duration(minutes: 3)),
  type: type,
  deliveryState: deliveryState,
);

/// Records what would reach the clipboard; [onWrite] can delay or throw.
class FakeClipboard {
  final List<String> writes = <String>[];
  Future<void> Function(String text)? onWrite;

  Future<void> write(String text) async {
    writes.add(text);
    await onWrite?.call(text);
  }
}

List<Override> copyOverrides(FakeClipboard clipboard) => <Override>[
  partyCodeClipboardProvider.overrideWithValue(clipboard.write),
  partyCodeClockProvider.overrideWithValue(() => kNow),
];

/// Streamer mode that a test turns on and off. The two "hide" options are
/// off: the chips follow streamer mode itself.
class FakeStreamerMode extends StreamerMode {
  FakeStreamerMode({this.on = false});

  final bool on;

  @override
  StreamerModeState build() => StreamerModeState(
    manualEnabled: on,
    autoEnable: false,
    hidePersonalInformation: false,
    hideInviteLinks: false,
  );

  void setOn({required bool value}) =>
      state = state.copyWith(manualEnabled: value);
}

class FakeChat extends ChatViewModel {
  FakeChat(this.initial);

  final ChatViewState initial;

  @override
  ChatViewState build() => initial;

  ChatViewState get current => state;
  set current(ChatViewState value) => state = value;
}

ChatViewState chatState({
  List<Message> messages = const <Message>[],
  String channelId = kChannel,
  bool isLoading = false,
  bool isSyncing = false,
  bool hasMoreMessages = false,
  bool hasMoreNewerMessages = false,
}) => ChatViewState(
  channelId: channelId,
  messages: messages,
  replyingTo: null,
  replyMentioning: false,
  editingMessage: null,
  messageText: '',
  scrollToBottomSignal: 0,
  isLoading: isLoading,
  isSyncingMessages: isSyncing,
  isLoadingMore: false,
  isLoadingNewer: false,
  hasMoreMessages: hasMoreMessages,
  hasMoreNewerMessages: hasMoreNewerMessages,
  errorMessage: null,
);
