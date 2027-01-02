import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' hide Message;
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/app/app_ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/data/attachment_upload_client.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_upload_session.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/voice_message_recording_controller.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_upload_sessions_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/voice_message_max_duration_provider.dart';
import 'package:fluxer_app/features/chat/providers/upload/attachment_upload_client_provider.dart';
import 'package:fluxer_app/features/chat/providers/upload/user_upload_limits_provider.dart';
import 'package:fluxer_app/features/chat/services/voice_message_recording_service.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/fluxer_localizations_delegates.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/services/guild_member_hydration_service.dart';
import 'package:fluxer_dart/export.dart';

import '../../../../../helpers/noop_guild_member_hydration_service.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../party/quick_messages/support/quick_message_fakes.dart';

/// Finishes [stop] when told to, as a long recording does.
class _HeldRecording implements VoiceMessageRecordingService {
  _HeldRecording({required this.recordingUntilFinished});

  /// The real service still counts as recording while it writes the file, and
  /// no longer while it draws the waveform.
  final bool recordingUntilFinished;
  final Completer<VoiceMessagePreparedRecording?> finished =
      Completer<VoiceMessagePreparedRecording?>();
  bool _recording = false;
  int starts = 0;
  int discards = 0;
  bool disposed = false;

  @override
  Stream<void> get onMaxDurationReached => const Stream<void>.empty();

  @override
  bool get isRecording => _recording;

  @override
  int get capturedDurationMs => 5000;

  @override
  double get liveRmsLevel => 0;

  @override
  Future<void> start({
    required int maxDurationSeconds,
    bool isMicrophoneInUse = false,
  }) async {
    starts++;
    _recording = true;
  }

  @override
  Future<VoiceMessagePreparedRecording?> stop() async {
    _recording = recordingUntilFinished;
    final VoiceMessagePreparedRecording? prepared = await finished.future;
    _recording = false;
    return discards == 0 ? prepared : null;
  }

  @override
  Future<void> discard() async {
    discards++;
    _recording = false;
  }

  @override
  Future<void> dispose() async {
    disposed = true;
    await discard();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

/// Starts each upload and never finishes it.
class _HeldUploadClient extends AttachmentUploadClient {
  _HeldUploadClient() : super(apiDio: Dio(), uploadDio: Dio());

  @override
  Future<AttachmentUploadPlan> requestAttachmentUploadPlan({
    required String channelId,
    required int attachmentId,
    required String filename,
    required int fileSize,
    required String contentType,
    CancelToken? cancelToken,
  }) => Completer<AttachmentUploadPlan>().future;
}

class _NothingAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    options.uri.path.endsWith('/messages') ? '[]' : '{}',
    200,
    headers: <String, List<String>>{
      Headers.contentTypeHeader: <String>[Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}

class _ComposerDouble extends ConsumerStatefulWidget {
  const _ComposerDouble({required this.service, required this.onCreated});

  final _HeldRecording service;
  final ValueChanged<VoiceMessageRecordingController> onCreated;

  @override
  ConsumerState<_ComposerDouble> createState() => _ComposerDoubleState();
}

class _ComposerDoubleState extends ConsumerState<_ComposerDouble> {
  late final VoiceMessageRecordingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VoiceMessageRecordingController(
      ref: ref,
      onPrepareUi: () {},
      recordingService: widget.service,
    );
    widget.onCreated(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox();
}

typedef _Setup = ({
  ProviderContainer container,
  ChatViewModel notifier,
  VoiceMessageRecordingController controller,
  _HeldRecording service,
  VoiceMessagePreparedRecording recording,
});

/// Lets real files and the database finish, then shows the result.
Future<void> _settle(WidgetTester tester) async {
  for (int i = 0; i < 5; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 20));
  }
}

Message _question(String id, String channelId) => Message(
  id: id,
  channelId: channelId,
  authorId: 'asker-$id',
  authorName: 'asker',
  content: 'question',
  timestamp: DateTime.utc(2026, 6, 16, 12),
);

Future<_Setup> _pumpRecording(
  WidgetTester tester, {
  bool recordingUntilFinished = true,
}) async {
  final Directory dir = Directory.systemTemp.createTempSync('voice_channel');
  addTearDown(() => dir.deleteSync(recursive: true));
  final File file = File('${dir.path}/voice.wav')
    ..writeAsBytesSync(<int>[1, 2, 3, 4]);
  final FluxerDatabase database = openTestDatabase();
  final Dio dio = Dio(BaseOptions(baseUrl: 'https://api.fluxer.app/v1'))
    ..httpClientAdapter = _NothingAdapter();
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(database),
      appUiForegroundProvider.overrideWithValue(true),
      fluxerDioProvider.overrideWithValue(dio),
      fluxerClientProvider.overrideWithValue(
        FluxerClient(dio, baseUrl: 'https://api.fluxer.app/v1'),
      ),
      currentUserIdProvider.overrideWith(() => SwitchableUser('me')),
      guildMemberHydrationServiceProvider.overrideWithValue(
        NoopGuildMemberHydrationService(database: database),
      ),
      attachmentUploadClientProvider.overrideWithValue(_HeldUploadClient()),
      maxAttachmentFileBytesProvider.overrideWithValue(25 * 1024 * 1024),
      maxVoiceMessageDurationSecondsProvider.overrideWithValue(60),
      voiceSessionProvider.overrideWith(_NoVoiceSession.new),
    ],
  );
  addTearDown(container.dispose);
  final _HeldRecording service = _HeldRecording(
    recordingUntilFinished: recordingUntilFinished,
  );
  late VoiceMessageRecordingController controller;
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        home: _ComposerDouble(
          service: service,
          onCreated: (VoiceMessageRecordingController value) {
            controller = value;
          },
        ),
      ),
    ),
  );
  final ChatViewModel notifier = container.read(chatViewModelProvider.notifier);
  for (final String id in <String>['channel-a', 'channel-b']) {
    await database.channelDao.upsertChannel(
      ChannelsCompanion.insert(id: id, guildId: '', name: id),
    );
  }
  unawaited(notifier.switchChannel('channel-a'));
  await _settle(tester);
  notifier.startReply(_question('10', 'channel-a'));
  await _settle(tester);
  await controller.startLocked(
    context: tester.element(find.byType(_ComposerDouble)),
    channelId: 'channel-a',
  );
  await tester.pump(const Duration(seconds: 2));
  expect(controller.isRecording, isTrue);
  return (
    container: container,
    notifier: notifier,
    controller: controller,
    service: service,
    recording: VoiceMessagePreparedRecording(
      filePath: file.path,
      duration: 5,
      waveform: 'AA==',
    ),
  );
}

List<MessageUploadSession> _sessions(ProviderContainer container) => container
    .read(messageUploadSessionsProvider(readAccountUserId(container)))
    .values
    .toList();

Future<void> _switchTo(
  WidgetTester tester,
  _Setup setup,
  String channelId,
) async {
  // What the composer does when the open channel changes.
  unawaited(setup.controller.cancel());
  unawaited(setup.notifier.switchChannel(channelId));
  await _settle(tester);
}

Future<void> _finish(WidgetTester tester, _Setup setup) async {
  await tester.pumpWidget(const SizedBox());
  setup.container.dispose();
  await _settle(tester);
}

void main() {
  for (final (String step, bool recordingUntilFinished) in <(String, bool)>[
    ('its file is written', true),
    ('its waveform is drawn', false),
  ]) {
    testWidgets(
      'a recording goes to the channel it was made in, left while $step',
      (WidgetTester tester) async {
        final _Setup setup = await _pumpRecording(
          tester,
          recordingUntilFinished: recordingUntilFinished,
        );

        unawaited(setup.controller.stop(send: true));
        await _switchTo(tester, setup, 'channel-b');
        setup.notifier.startReply(_question('20', 'channel-b'));
        await _settle(tester);
        setup.service.finished.complete(setup.recording);
        await _settle(tester);

        expect(
          _sessions(
            setup.container,
          ).map((MessageUploadSession session) => session.channelId),
          <String>['channel-a'],
        );
        ChatViewState state = setup.container.read(chatViewModelProvider);
        expect(state.channelId, 'channel-b');
        expect(state.messages, isEmpty);
        expect(state.replyingTo?.id, '20');
        expect(setup.controller.isActive, isFalse);
        expect(setup.controller.isSending, isFalse);

        await _switchTo(tester, setup, 'channel-a');
        state = setup.container.read(chatViewModelProvider);
        expect(state.messages.single.channelId, 'channel-a');
        expect(state.messages.single.replyToId, '10');
        expect(state.replyingTo, isNull);
        await _finish(tester, setup);
      },
    );
  }

  testWidgets('a recording still goes out when the composer is closed', (
    WidgetTester tester,
  ) async {
    final _Setup setup = await _pumpRecording(tester);

    unawaited(setup.controller.stop(send: true));
    await tester.pumpWidget(const SizedBox());
    await _settle(tester);
    expect(setup.service.disposed, isFalse);
    setup.service.finished.complete(setup.recording);
    await _settle(tester);

    expect(tester.takeException(), isNull);
    expect(_sessions(setup.container).single.channelId, 'channel-a');
    expect(setup.service.disposed, isTrue);
    await _finish(tester, setup);
  });

  testWidgets('a recording that fails gives its reply back', (
    WidgetTester tester,
  ) async {
    final _Setup setup = await _pumpRecording(tester);

    unawaited(setup.controller.stop(send: true));
    await tester.pump();
    setup.service.finished.completeError(const FileSystemException('full'));
    await _settle(tester);

    expect(_sessions(setup.container), isEmpty);
    expect(setup.container.read(chatViewModelProvider).replyingTo?.id, '10');
    expect(setup.controller.isSending, isFalse);
    expect(setup.controller.isActive, isFalse);
    await _finish(tester, setup);
  });

  testWidgets('a recording is not sent by the next account', (
    WidgetTester tester,
  ) async {
    final _Setup setup = await _pumpRecording(tester);

    unawaited(setup.controller.stop(send: true));
    await tester.pump();
    (setup.container.read(currentUserIdProvider.notifier) as SwitchableUser)
        .switchTo('someone-else');
    await _settle(tester);
    setup.service.finished.complete(setup.recording);
    await _settle(tester);

    expect(_sessions(setup.container), isEmpty);
    final ChatViewState state = setup.container.read(chatViewModelProvider);
    expect(state.messages, isEmpty);
    expect(state.replyingTo, isNull);
    await _finish(tester, setup);
  });
}
