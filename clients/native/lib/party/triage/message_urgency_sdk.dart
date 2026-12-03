import 'package:fluxer_dart/export.dart';

/// Whether [message] mentions the user [uid] by name.
///
/// Only the explicit user mentions count; role and @everyone mentions do not,
/// even when they include the user. Keep these semantics identical wherever
/// a "mentions me" rule is needed for alert routing.
bool mentionsUserDirectly(MessageResponseSchema message, String uid) =>
    message.mentions.any((UserPartialResponse user) => user.id == uid);
