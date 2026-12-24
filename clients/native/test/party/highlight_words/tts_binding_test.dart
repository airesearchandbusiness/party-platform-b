import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_provider.dart';
import 'package:fluxer_app/features/settings/domain/tts_notification_mode.dart';
import 'package:fluxer_app/features/settings/providers/preferences/notification_preferences_provider.dart';
import 'package:fluxer_app/features/voice/tts/fluxer_tts_provider.dart';
import 'package:fluxer_app/features/voice/tts/tts_incoming_message_handler.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../triage/support/triage_test_support.dart';

/// Records what the binding hands to the speech service instead of
/// speaking, and never starts the OS engine.
class _RecordingTtsService extends FluxerTtsService {
  final List<TtsIncomingMessageContext> handled = <TtsIncomingMessageContext>[];

  @override
  FluxerTtsSpeakingState build() => const FluxerTtsSpeakingState();

  @override
  Future<void> handleIncomingMessage({
    required TtsIncomingMessageContext context,
    required db.FluxerDatabase database,
  }) async {
    handled.add(context);
  }
}

class _MentionsOnlyTts extends NotificationPreferences {
  @override
  NotificationPreferencesState build() => const NotificationPreferencesState(
    ttsNotificationMode: TtsNotificationMode.directMessagesAndMentions,
  );
}

MessageCreated _says(String id, String content) {
  final MessageCreated base = triageMessage(id);
  final Map<String, Object?> json =
      jsonDecode(jsonEncode(base.event.message.toJson()))
            as Map<String, Object?>
        ..['content'] = content;
  return MessageCreated(
    event: MessageCreateEvent(message: MessageResponseSchema.fromJson(json)),
    snapshot: base.snapshot,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  Future<List<TtsIncomingMessageContext>> run(
    List<String> words,
    String content,
  ) async {
    final _RecordingTtsService service = _RecordingTtsService();
    final ProviderContainer c = await startTriageContainer(
      overrides: <Override>[
        fluxerTtsServiceProvider.overrideWith(() => service),
        notificationPreferencesProvider.overrideWith(_MentionsOnlyTts.new),
      ],
    );
    c.read(currentUserIdProvider.notifier).set(kTriageTestUid);
    setPartySetting(c, kHighlightWords, words);
    c
      ..read(fluxerTtsServiceProvider)
      ..read(fluxerTtsBindingProvider)
      ..read(messageRealtimeBusProvider).emit(_says('1', content));
    for (int i = 0; i < 20 && service.handled.isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    return service.handled;
  }

  // The binding is what reads the list; the speak decision itself is
  // covered by tts_incoming_message_handler_test.dart.
  test('the speech binding passes a highlight word on as urgent', () async {
    final List<TtsIncomingMessageContext> handled = await run(<String>[
      'tank',
    ], 'tank?');
    expect(handled.single.highlighted, isTrue);
  });

  test('without a matching word it passes highlighted false', () async {
    final List<TtsIncomingMessageContext> handled = await run(<String>[
      'tank',
    ], 'tanks?');
    expect(handled.single.highlighted, isFalse);
  });
}
