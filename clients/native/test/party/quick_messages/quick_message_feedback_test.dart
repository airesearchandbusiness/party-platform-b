import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_feedback.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_outcome.dart';

import '../../helpers/test_l10n.dart';

void main() {
  const Set<QuickMessageResult> silent = <QuickMessageResult>{
    QuickMessageResult.duplicate,
    QuickMessageResult.justBound,
    QuickMessageResult.cancelled,
  };

  test('sent rises, and adds a notice only on a visible window', () {
    for (final WindowAttention attention in WindowAttention.values) {
      expect(
        quickMessageFeedback(QuickMessageResult.sent, attention),
        QuickMessageFeedback(
          cue: QuickMessageCue.sent,
          toast: attention != WindowAttention.hidden,
        ),
      );
    }
  });

  test('every other press says "not sent" or nothing at all', () {
    for (final QuickMessageResult result in QuickMessageResult.values) {
      if (result == QuickMessageResult.sent) {
        continue;
      }
      final QuickMessageFeedback feedback = quickMessageFeedback(
        result,
        WindowAttention.hidden,
      );
      if (silent.contains(result)) {
        expect(feedback, QuickMessageFeedback.silent, reason: result.name);
      } else {
        expect(feedback.cue, QuickMessageCue.notSent, reason: result.name);
        expect(
          feedback.toast,
          result != QuickMessageResult.failed,
          reason: '${result.name}: a failure has its own notice already',
        );
      }
    }
  });

  test('a notice always has a reason, and each its own', () {
    final Set<String> texts = <String>{};
    for (final QuickMessageResult result in QuickMessageResult.values) {
      final String? text = quickMessageToastText(testL10n, 'Party', result);
      if (quickMessageFeedback(result, WindowAttention.focused).toast) {
        expect(text, isNotNull, reason: result.name);
        expect(texts.add(text!), isTrue, reason: result.name);
      } else {
        expect(text, isNull, reason: result.name);
      }
    }
    expect(
      quickMessageToastText(testL10n, 'Party', QuickMessageResult.waiting),
      contains('still trying'),
    );
  });

  test('only a delivered message looks like a success', () {
    expect(
      quickMessageToast('x', QuickMessageResult.sent).variant,
      FluxerToastVariant.success,
    );
    expect(
      quickMessageToast('x', QuickMessageResult.waiting).variant,
      FluxerToastVariant.warning,
    );
  });

  test('every outcome of a send has its result', () {
    for (final PartyQuickSendOutcome outcome in PartyQuickSendOutcome.values) {
      expect(QuickMessageResult.fromOutcome(outcome).name, outcome.name);
    }
  });

  test('the cues are the player own feedback, not notifications', () {
    for (final FluxerSfxClip clip in <FluxerSfxClip>[
      FluxerSfxClip.quickMessageSent,
      FluxerSfxClip.quickMessageNotSent,
    ]) {
      expect(clip.lane, SfxLane.feedback);
      expect(clip.respectsRinger, isFalse);
    }
  });
}
