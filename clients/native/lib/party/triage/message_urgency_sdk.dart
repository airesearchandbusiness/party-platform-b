import 'package:fluxer_dart/export.dart';

/// Whether [message] mentions the user [uid] by name.
///
/// Only the explicit user mentions count; role and @everyone mentions do not,
/// even when they include the user. Keep these semantics identical wherever
/// a "mentions me" rule is needed for alert routing.
///
/// The triage engine (`PartyTriageEngine` in triage_binding.dart) and
/// `partyToastIsDirect` (desktop_toasts/channel_toast_tracker.dart) also
/// treat a message with one of the player's highlight words
/// (lib/party/highlight_words) as a mention; this function does not.
bool mentionsUserDirectly(MessageResponseSchema message, String uid) =>
    message.mentions.any((UserPartialResponse user) => user.id == uid);
