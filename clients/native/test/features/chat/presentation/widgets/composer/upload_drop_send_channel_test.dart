import 'dart:async';

import 'package:desktop_drop/desktop_drop.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/upload_drop_overlay.dart';
import 'package:fluxer_app/features/chat/providers/upload/cloud_upload_controller.dart';
import 'package:fluxer_app/features/chat/utils/attachments/file_upload_validator.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_upload_file.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../helpers/composer_channel_textarea_harness.dart';
import '../../../../../helpers/open_test_database.dart';

/// Takes the files when told to, as checking a large one does.
class _HeldUploads extends CloudUploadController {
  final Completer<FileUploadValidationResult> checked =
      Completer<FileUploadValidationResult>();

  @override
  Future<FileUploadValidationResult> addFiles(
    List<ComposerUploadFile> files, {
    bool offerToFit = true,
  }) => checked.future;
}

void main() {
  for (final bool leaves in <bool>[false, true]) {
    testWidgets(
      leaves
          ? 'files dropped with Shift wait when another channel is opened'
          : 'files dropped with Shift are sent at once',
      (WidgetTester tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.windows;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        final _HeldUploads uploads = _HeldUploads();
        final ProviderContainer container =
            await pumpComposerChannelTextareaHarness(
              tester,
              extraOverrides: <Override>[
                cloudUploadControllerProvider(
                  kComposerHarnessUserId,
                  kComposerHarnessChannelA,
                ).overrideWith(() => uploads),
              ],
              home: const Scaffold(
                body: UploadDropOverlay(
                  channelId: kComposerHarnessChannelA,
                  child: SizedBox(),
                ),
              ),
            );
        final MutableChatViewModel vm = readMutableChatViewModel(container);
        await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);

        tester.widget<DropTarget>(find.byType(DropTarget)).onDragDone!(
          DropDoneDetails(
            files: <DropItem>[
              DropItemFile.fromData(
                Uint8List.fromList(<int>[1, 2, 3]),
                name: 'a.png',
              ),
            ],
            localPosition: Offset.zero,
            globalPosition: Offset.zero,
          ),
        );
        if (leaves) {
          vm.setComposerChannel(
            channelId: kComposerHarnessChannelB,
            messageText: 'draft-b',
          );
        }
        uploads.checked.complete(const FileUploadValidationResult.success());
        await tester.pump(const Duration(milliseconds: 50));

        expect(vm.sentTexts, hasLength(leaves ? 0 : 1));
        await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
        await releaseTestWidgetTree(tester);
        debugDefaultTargetPlatformOverride = null;
      },
    );
  }
}
