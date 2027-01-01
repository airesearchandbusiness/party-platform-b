import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_picker.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/screen_share_picker/picker_modal.dart';
import 'package:fluxer_app/features/voice/providers/active_screen_share_source_provider.dart';
import 'package:fluxer_app/features/voice/providers/self_screen_sharing_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_capability.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> startOrStopScreenShare(BuildContext context, WidgetRef ref) {
  final bool sharing = ref.read(selfScreenSharingProvider);
  if (!sharing && usesScreenShareSourcePicker) {
    return showVoiceScreenSharePicker(context);
  }
  return _toggleSelfStream(context, ref, stopOnly: sharing);
}

Future<void> stopScreenShare(BuildContext context, WidgetRef ref) async {
  if (ref.read(selfScreenSharingProvider)) {
    await _toggleSelfStream(context, ref, stopOnly: true);
  }
}

Future<void> changeScreenShareSource(BuildContext context, WidgetRef ref) {
  final ScreenShareSource? active = ref.read(activeScreenShareSourceProvider);
  return showVoiceScreenSharePicker(
    context,
    mode: ScreenSharePickerMode.change,
    initialTab: active == null
        ? ScreenSharePickerTab.entireScreen
        : ScreenSharePickerTab.forKind(active.kind),
  );
}

Future<void> _toggleSelfStream(
  BuildContext context,
  WidgetRef ref, {
  required bool stopOnly,
}) {
  return ref
      .read(voiceSessionProvider.notifier)
      .toggleSelfStream(
        screenShareNotificationText: FluxerLocalizations.of(
          context,
        ).voiceScreenShareNotificationText,
        stopOnly: stopOnly,
      );
}
