import 'dart:io';

import 'package:cross_file/cross_file.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/data/attachment_upload_client.dart';
import 'package:fluxer_app/features/chat/data/message_repository.dart';
import 'package:fluxer_app/features/chat/domain/api_attachment_metadata.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/pending_attachment.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_upload_sessions_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_immunity_provider.dart';
import 'package:fluxer_app/features/chat/providers/upload/attachment_upload_client_provider.dart';
import 'package:fluxer_app/features/chat/providers/upload/cloud_upload_controller.dart';
import 'package:fluxer_app/features/chat/providers/upload/user_upload_limits_provider.dart';
import 'package:fluxer_app/features/chat/services/share_media_sender.dart';
import 'package:fluxer_app/features/chat/utils/attachments/file_upload_constants.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_upload_file.dart';

import '../../../helpers/instance_runtime_config_override.dart';
import '../../../helpers/open_test_database.dart';

const String _me = 'me';
const String _channel = 'c1';

void main() {
  testWidgets('sharing leaves a waiting draft attachment in the box', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _Harness.create(tester);
    await h.addDrafts(1);

    expect(await h.share(), 1);

    expect(h.repository.sentFilenames, <List<String>>[
      <String>['shared.png'],
    ]);
    expect(h.draftNames, <String>['draft0.png']);
    expect(h.container.read(messageUploadSessionsProvider(_me)), isEmpty);
  });

  testWidgets('a share that fails leaves the draft attachment in the box', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _Harness.create(tester);
    await h.addDrafts(1);
    h.repository.fails = true;

    expect(await h.share(), 0);

    expect(h.draftNames, <String>['draft0.png']);
    expect(h.container.read(messageUploadSessionsProvider(_me)), isEmpty);
  });

  testWidgets('a full message box does not stop a share', (
    WidgetTester tester,
  ) async {
    final _Harness h = await _Harness.create(tester);
    await h.addDrafts(kMaxAttachmentsPerMessage);

    expect(await h.share(), 1);

    expect(h.repository.sentFilenames.single, <String>['shared.png']);
    expect(h.draftNames, hasLength(kMaxAttachmentsPerMessage));
  });
}

class _Harness {
  _Harness._(this.tester, this.container, this.repository, this._ref, this.dir);

  final WidgetTester tester;
  final ProviderContainer container;
  final _FakeMessages repository;
  final WidgetRef _ref;
  final Directory dir;

  static Future<_Harness> create(WidgetTester tester) async {
    final Directory dir = Directory.systemTemp.createTempSync('share_media');
    final _FakeMessages repository = _FakeMessages();
    final ProviderContainer container = ProviderContainer(
      overrides: [
        instanceRuntimeConfigOverride(),
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        currentUserIdProvider.overrideWithValue(_me),
        maxAttachmentFileBytesProvider.overrideWithValue(1 << 20),
        messageRepositoryProvider.overrideWithValue(repository),
        attachmentUploadClientProvider.overrideWithValue(_InstantUploads()),
        isSlowmodeImmuneProvider(
          _channel,
        ).overrideWith((Ref ref) => Future<bool>.value(true)),
      ],
    );
    addTearDown(() {
      container.dispose();
      dir.deleteSync(recursive: true);
    });
    late final WidgetRef widgetRef;
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: Consumer(
          builder: (BuildContext context, WidgetRef ref, Widget? child) {
            widgetRef = ref;
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    return _Harness._(tester, container, repository, widgetRef, dir);
  }

  XFile _file(String name) {
    final File file = File('${dir.path}/$name')
      ..writeAsBytesSync(<int>[1, 2, 3]);
    return XFile(file.path);
  }

  List<String> get draftNames => <String>[
    for (final PendingAttachment item
        in container.read(cloudUploadControllerProvider(_me, _channel)).items)
      item.filename,
  ];

  Future<void> addDrafts(int count) => tester.runAsync(
    () => container
        .read(cloudUploadControllerProvider(_me, _channel).notifier)
        .addFiles(
          composerUploadFiles(<XFile>[
            for (int i = 0; i < count; i++) _file('draft$i.png'),
          ]),
        ),
  );

  Future<int?> share() => tester.runAsync(
    () => ShareMediaSender(ref: _ref).send(
      channelIds: const <String>[_channel],
      files: <XFile>[_file('shared.png')],
    ),
  );
}

class _FakeMessages implements MessageRepository {
  final List<List<String>> sentFilenames = <List<String>>[];
  bool fails = false;

  @override
  Future<Message> sendMessage({
    required String channelId,
    required String content,
    String? replyToId,
    bool replyMention = true,
    String? clientNonce,
    List<String> stickerIds = const <String>[],
    String? favoriteMemeId,
    List<ApiAttachmentMetadata>? attachmentMetadata,
    List<XFile>? attachmentFiles,
    int? messageFlags,
    bool tts = false,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) async {
    if (fails) {
      throw StateError('offline');
    }
    sentFilenames.add(<String>[
      for (final ApiAttachmentMetadata a in attachmentMetadata!) a.filename,
    ]);
    return Message(
      id: '1',
      channelId: channelId,
      authorId: _me,
      authorName: _me,
      content: content,
      timestamp: DateTime.utc(2026),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _InstantUploads extends AttachmentUploadClient {
  _InstantUploads() : super(apiDio: Dio(), uploadDio: Dio());

  @override
  Future<AttachmentUploadPlan> requestAttachmentUploadPlan({
    required String channelId,
    required int attachmentId,
    required String filename,
    required int fileSize,
    required String contentType,
    CancelToken? cancelToken,
  }) async => SingleAttachmentUploadPlan(
    uploadFilename: 'stored-$filename',
    fileSize: fileSize,
    contentType: contentType,
    uploadUrl: 'https://upload.test/file',
  );

  @override
  Future<void> uploadAttachmentPlan(UploadAttachmentPlanParams params) async =>
      params.onPlanReady?.call(
        uploadFilename: params.plan.uploadFilename,
        fileSize: params.plan.fileSize,
        contentType: params.plan.contentType,
      );
}
