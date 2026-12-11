// "Copy details" next to a failed voice join: copies one redacted line that
// names the likely cause, so the player can paste it to a server admin
// without retyping an error or leaking an address or token.

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_record_provider.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';

/// A "Copy details" text button, shown only while the voice session shows a
/// failure that has a record. Renders nothing otherwise.
///
/// [code], when given, limits the button to that error code: a banner that
/// shows a specific message passes it, so the button never copies the
/// details of a different error.
class VoiceFailureCopyButton extends ConsumerWidget {
  const VoiceFailureCopyButton({this.code, super.key});

  /// The error code the surrounding surface shows, if it shows one.
  final String? code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final VoiceFailureRecord? record = ref.watch(
      visibleVoiceFailureRecordProvider,
    );
    final String? only = code;
    if (record == null || (only != null && record.code != only)) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return TextButton(
      onPressed: () {
        final String line = formatVoiceFailureLine(
          record,
          platform: defaultTargetPlatform.name,
          productName: ref.read(instanceRuntimeConfigProvider).productName,
        );
        unawaited(
          copyToClipboard(
            context: context,
            value: line,
            message: l10n.partyVoiceErrorDetailsCopied,
          ),
        );
      },
      child: Text(l10n.partyVoiceCopyErrorDetails),
    );
  }
}
