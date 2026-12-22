import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/ready_check/ready_check_controller.dart';
import 'package:fluxer_app/party/ready_check/ready_check_message.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';
import 'package:fluxer_app/party/ready_check/ready_check_reactions.dart';
import 'package:fluxer_app/party/ready_check/ready_check_seams.dart';
import 'package:fluxer_app/party/ready_check/ready_check_settings.dart';
import 'package:fluxer_app/shared/utils/snowflake_time.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';

const String me = 'me';
const String ana = 'ana';
const String ben = 'ben';
const String squadChannel = 'vc-squad';
const String squadGuild = 'g1';

const ReadyCheckCall squadCall = ReadyCheckCall(
  accountId: me,
  guildId: squadGuild,
  channelId: squadChannel,
);

final DateTime testStart = DateTime(2030, 5, 4, 20);

/// A server id for a message sent at [at]; [seq] keeps ids apart.
String messageIdAt(DateTime at, [int seq = 0]) =>
    (BigInt.parse(snowflakeFromDateTime(at)) + BigInt.from(seq)).toString();

ReadyCheckRoster rosterOf(List<String> ids) =>
    ReadyCheckRoster(<ReadyCheckPerson>[
      for (final String id in ids) ReadyCheckPerson(id: id, name: 'Name-$id'),
    ]);

DioException httpError(int? status, {Object? body}) {
  final RequestOptions options = RequestOptions(path: '/x');
  return DioException(
    requestOptions: options,
    type: status == null
        ? DioExceptionType.receiveTimeout
        : DioExceptionType.badResponse,
    response: status == null
        ? null
        : Response<Object?>(
            requestOptions: options,
            statusCode: status,
            data: body,
          ),
  );
}

GatewayEvent reactionAdd(
  String messageId,
  String userId,
  ReadyAnswer answer, {
  String channelId = squadChannel,
}) => MessageReactionAddEvent(
  channelId: channelId,
  messageId: messageId,
  userId: userId,
  emoji: ReactionEmoji(name: readyCheckEmoji(answer)),
);

GatewayEvent reactionRemove(
  String messageId,
  String userId,
  ReadyAnswer answer,
) => MessageReactionRemoveEvent(
  channelId: squadChannel,
  messageId: messageId,
  userId: userId,
  emoji: ReactionEmoji(name: readyCheckEmoji(answer)),
);

/// What the server sends when several people react at about the same time.
GatewayEvent reactionAddMany(
  String messageId,
  Map<String, ReadyAnswer> answers,
) => MessageReactionAddManyEvent(
  channelId: squadChannel,
  messageId: messageId,
  reactions: <Map<String, dynamic>>[
    for (final MapEntry<String, ReadyAnswer>(
          key: String userId,
          value: ReadyAnswer answer,
        )
        in answers.entries)
      <String, dynamic>{
        'user_id': userId,
        'emoji': <String, dynamic>{'name': readyCheckEmoji(answer)},
      },
  ],
);

GatewayEvent messageCreate(
  String id, {
  String author = ana,
  String? content,
  String channelId = squadChannel,
  String? guildId = squadGuild,
  String? nonce,
  String? webhookId,
  bool? bot,
  bool? system,
  MessageType type = MessageType.valueDefault,
}) => MessageCreateEvent(
  guildId: guildId,
  message: MessageResponseSchema(
    id: id,
    channelId: channelId,
    author: UserPartialResponse(
      id: author,
      username: author,
      discriminator: '0',
      globalName: null,
      avatar: null,
      avatarColor: null,
      flags: 0,
      bot: bot,
      system: system,
    ),
    type: type,
    flags: 0,
    content: content ?? readyCheckMessageContent(testL10n),
    timestamp: testStart,
    pinned: false,
    mentionEveryone: false,
    tts: false,
    mentions: const <UserPartialResponse>[],
    mentionRoles: const <String>[],
    webhookId: webhookId,
    nonce: nonce,
  ),
);

/// Records every request in order. Each kind can be made to wait or fail.
class FakeReadyCheckApi implements ReadyCheckApi {
  final List<String> calls = <String>[];

  /// Answers one request; the default succeeds at once.
  Future<String> Function(String nonce) onSend = (_) async => 'unset';
  Future<void> Function(ReadyAnswer answer) onReact = (_) async {};
  Future<void> Function(ReadyAnswer answer) onUnreact = (_) async {};
  Future<void> Function() onDelete = () async {};
  Future<List<String>> Function(ReadyAnswer answer) onReactors = (_) async =>
      const <String>[];
  Future<String?> Function() onFindSent = () async => null;

  final List<String> sentContents = <String>[];

  int count(String prefix) =>
      calls.where((String c) => c.startsWith(prefix)).length;

  @override
  Future<String> send({
    required String channelId,
    required String content,
    required String nonce,
  }) {
    calls.add('send $channelId');
    sentContents.add(content);
    return onSend(nonce);
  }

  @override
  Future<void> react({
    required String channelId,
    required String messageId,
    required ReadyAnswer answer,
  }) {
    calls.add('react ${answer.name}');
    return onReact(answer);
  }

  @override
  Future<void> unreact({
    required String channelId,
    required String messageId,
    required ReadyAnswer answer,
  }) {
    calls.add('unreact ${answer.name}');
    return onUnreact(answer);
  }

  @override
  Future<void> delete({required String channelId, required String messageId}) {
    calls.add('delete $messageId');
    return onDelete();
  }

  @override
  Future<List<String>> reactors({
    required String channelId,
    required String messageId,
    required ReadyAnswer answer,
  }) {
    calls.add('reactors ${answer.name}');
    return onReactors(answer);
  }

  @override
  Future<String?> findSent({
    required String channelId,
    required String content,
    required String nonce,
  }) {
    calls.add('findSent');
    return onFindSent();
  }
}

class FakeTimer implements Timer {
  FakeTimer(this.delay, this.run);

  final Duration delay;
  final void Function() run;
  bool _active = true;

  void fire() {
    expect(_active, isTrue, reason: 'a cancelled timer cannot fire');
    _active = false;
    run();
  }

  @override
  void cancel() => _active = false;

  @override
  bool get isActive => _active;

  @override
  int get tick => 0;
}

class RecordingToast extends Toast {
  final List<String> messages = <String>[];

  @override
  List<ToastEntry> build() => <ToastEntry>[];

  @override
  void show(FluxerToast toast) => messages.add(toast.message);
}

class FixedStreamerMode extends StreamerMode {
  FixedStreamerMode({required this.on});

  final bool on;

  @override
  StreamerModeState build() => StreamerModeState(manualEnabled: on);
}

/// A value that a test can change.
class TestValue<T> extends Notifier<T> {
  TestValue(this._initial);

  final T _initial;

  @override
  T build() => _initial;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set(T next) => state = next;
}

NotifierProvider<TestValue<T>, T> testValue<T>(T initial) =>
    NotifierProvider<TestValue<T>, T>(() => TestValue<T>(initial));

/// The controller with every seam replaced: no server, no database rows, no
/// real time.
class ReadyCheckHarness {
  ReadyCheckHarness({
    ReadyCheckCall? call = squadCall,
    List<String> people = const <String>[me, ana, ben],
    this.streaming = false,
  }) : callValue = testValue<ReadyCheckCall?>(call),
       rosterValue = testValue<ReadyCheckRoster>(rosterOf(people)) {
    api.onSend = (_) async => ownMessageId;
  }

  final NotifierProvider<TestValue<ReadyCheckCall?>, ReadyCheckCall?> callValue;
  final NotifierProvider<TestValue<ReadyCheckRoster>, ReadyCheckRoster>
  rosterValue;
  final NotifierProvider<TestValue<bool>, bool> connectedValue =
      testValue<bool>(true);
  final NotifierProvider<TestValue<Set<String>>, Set<String>> blockedValue =
      testValue<Set<String>>(const <String>{});
  final bool streaming;

  final FakeReadyCheckApi api = FakeReadyCheckApi();
  final RecordingToast toasts = RecordingToast();
  final StreamController<GatewayEvent> events =
      StreamController<GatewayEvent>.broadcast(sync: true);
  final StreamController<ReadyCheckOwnReactions> ownReactions =
      StreamController<ReadyCheckOwnReactions>.broadcast(sync: true);
  final List<FakeTimer> timers = <FakeTimer>[];
  final List<String> announcements = <String>[];
  final List<ReadyCheckCall> syncs = <ReadyCheckCall>[];

  DateTime now = testStart;
  bool online = true;
  bool mayAnnounce = true;
  int _nonces = 0;

  final String ownMessageId = messageIdAt(testStart);

  ReadyCheckStartContext context = (
    permissionBits: -1,
    composerAllowed: true,
    recipientIsBotOrSystem: false,
    slowModeRemaining: Duration.zero,
  );
  Future<ReadyCheckStartContext> Function()? onContext;

  late final ProviderContainer container;

  List<Override> get overrides => <Override>[
    appLocalizationsProvider.overrideWithValue(testL10n),
    fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
    toastProvider.overrideWith(() => toasts),
    streamerModeProvider.overrideWith(() => FixedStreamerMode(on: streaming)),
    blockedUserIdsProvider.overrideWith((Ref ref) => ref.watch(blockedValue)),
    readyCheckCallProvider.overrideWith((Ref ref) => ref.watch(callValue)),
    readyCheckConnectedProvider.overrideWith(
      (Ref ref) => ref.watch(connectedValue) && ref.watch(callValue) != null,
    ),
    readyCheckRosterProvider.overrideWith((Ref ref) => ref.watch(rosterValue)),
    readyCheckOthersInCallProvider.overrideWith(
      (Ref ref) =>
          ref.watch(rosterValue).ids.where((String id) => id != me).length,
    ),
    readyCheckOnlineProvider.overrideWithValue(() => online),
    // Every request, wanted or not: whether one goes out is decided in the
    // live provider, which has its own tests.
    readyCheckGuildSyncProvider.overrideWithValue(syncs.add),
    readyCheckEventsProvider.overrideWithValue(events.stream),
    readyCheckApiProvider.overrideWithValue(api),
    readyCheckOwnReactionsProvider.overrideWithValue(
      (_, _) => ownReactions.stream,
    ),
    readyCheckStartContextProvider.overrideWithValue(
      (_) => onContext?.call() ?? Future<ReadyCheckStartContext>.value(context),
    ),
    readyCheckMayAnnounceProvider.overrideWithValue(() => mayAnnounce),
    readyCheckAnnouncerProvider.overrideWithValue(announcements.add),
    readyCheckClockProvider.overrideWithValue(() => now),
    readyCheckTimerProvider.overrideWithValue((
      Duration delay,
      void Function() run,
    ) {
      final FakeTimer timer = FakeTimer(delay, run);
      timers.add(timer);
      return timer;
    }),
    readyCheckNonceProvider.overrideWithValue(() => 'nonce-${++_nonces}'),
  ];

  /// Builds the container and lets the controller attach to the call.
  Future<void> boot() async {
    container = ProviderContainer(overrides: overrides);
    addTearDown(() async {
      container.dispose();
      await events.close();
      await ownReactions.close();
    });
    container.listen<void>(readyCheckBindingProvider, (_, _) {});
    await settle();
  }

  Future<void> settle() async {
    for (int i = 0; i < 5; i++) {
      await Future<void>.delayed(Duration.zero);
      await container.pump();
    }
  }

  ReadyCheckController get controller =>
      container.read(readyCheckControllerProvider.notifier);
  ReadyCheckState get state => container.read(readyCheckControllerProvider);
  ReadyCheck? get check => state.check;
  List<FakeTimer> get active => <FakeTimer>[
    for (final FakeTimer t in timers)
      if (t.isActive) t,
  ];

  ReadyAnswer? answerOf(String userId) => check?.votes.of(userId).latest;

  /// A check from [author], sent [age] ago; returns its message id.
  String receive({
    String author = ana,
    Duration age = Duration.zero,
    int seq = 1,
  }) {
    final String id = messageIdAt(now.subtract(age), seq);
    events.add(messageCreate(id, author: author));
    return id;
  }

  void setPeople(List<String> ids) =>
      container.read(rosterValue.notifier).set(rosterOf(ids));

  void setCall(ReadyCheckCall? call) =>
      container.read(callValue.notifier).set(call);

  void setSetting({required bool on}) =>
      container.read(partySettingProvider(kPartyReadyChecks).notifier).set(on);

  void recover() =>
      container.read(gatewaySessionRecoveryProvider.notifier).bump();
}
