import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/chat/providers/messages/message_realtime_events.dart';
import 'package:fluxer_app/features/threads/providers/thread_ui_providers.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_policy.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_provider.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/triage/message_urgency.dart';
import 'package:fluxer_app/party/triage/triage_policy.dart';

/// The triage's answer for a message a quiet holds: no notification, sound
/// or speech.
const TriageDecision kMatchQuietHeldDecision = TriageDecision(
  toast: false,
  sound: false,
  tts: false,
);

/// The quieted server channels, compared by content so a held message does
/// not make the thread map below start over.
@immutable
class _QuietChannels {
  const _QuietChannels(this.pairs);

  factory _QuietChannels.of(MatchQuietState state) =>
      _QuietChannels(<({String guildId, String channelId})>{
        for (final MatchQuiet quiet in state.quiets.values)
          if (quiet.target case MatchQuietTarget(
            kind: MatchQuietKind.channel,
            :final String id,
            :final String guildId,
          ))
            (guildId: guildId, channelId: id),
      });

  final Set<({String guildId, String channelId})> pairs;

  @override
  bool operator ==(Object other) =>
      other is _QuietChannels && setEquals(other.pairs, pairs);

  @override
  int get hashCode => Object.hashAllUnordered(pairs);
}

/// Channels whose thread lookup failure was logged already.
final Provider<Set<String>> _loggedParentsProvider = Provider<Set<String>>(
  (Ref ref) => <String>{},
  name: 'matchQuietLoggedParents',
);

/// The threads of quieted channels: thread id to the id of its channel. A
/// message in a thread carries the thread's id only, and a quiet covers a
/// channel's threads like the synced mute does.
///
/// Opens no query while no channel is quiet. A channel whose threads are
/// still loading or cannot be read has none here, so they alert. The shell
/// binding listens to this; without a listener it does not follow changes.
final Provider<Map<String, String>> matchQuietThreadParentsProvider =
    Provider<Map<String, String>>((Ref ref) {
      final _QuietChannels channels = ref.watch(
        matchQuietProvider.select(_QuietChannels.of),
      );
      final Map<String, String> parents = <String, String>{};
      for (final (:String guildId, :String channelId) in channels.pairs) {
        final AsyncValue<List<Channel>> threads = ref.watch(
          parentThreadsProvider(guildId, channelId),
        );
        if (threads.hasError) {
          if (ref.read(_loggedParentsProvider).add(channelId)) {
            talker.warning(
              '[MatchQuiet] reading the threads of a quiet channel failed: '
              '${threads.error.runtimeType}',
            );
          }
          continue;
        }
        for (final Channel thread in threads.value ?? const <Channel>[]) {
          parents[thread.id] = channelId;
        }
      }
      return parents;
    }, name: 'matchQuietThreadParents');

/// The quiet that holds back the message in [evt], or null when it may
/// alert as usual. Called once per message by the triage.
///
/// Never throws: a bug here can only cost a held alert, never a missed one.
MatchQuiet? partyMatchQuietFor(
  Ref ref, {
  required MessageCreated evt,
  required PartyUrgency urgency,
  required bool mentionsMe,
}) {
  try {
    final MatchQuietState state = ref.read(matchQuietProvider);
    if (state.isEmpty) {
      return null;
    }
    final String channelId = evt.event.message.channelId;
    final MatchQuiet? quiet = matchQuietFor(
      state,
      channelId: channelId,
      guildId: evt.event.guildId,
      parentChannelId: evt.snapshot.isDm
          ? null
          : ref.read(matchQuietThreadParentsProvider)[channelId],
      now: ref.read(matchQuietClockProvider)(),
    );
    if (quiet == null ||
        !matchQuietHolds(
          kind: quiet.target.kind,
          urgency: urgency,
          mentionsMe: mentionsMe,
          letMentionsThrough: ref.read(
            partySettingProvider(kMatchQuietLetMentions),
          ),
        )) {
      return null;
    }
    return quiet;
  } on Object catch (error, stackTrace) {
    talker.error('[MatchQuiet] check failed; alerting', error, stackTrace);
    return null;
  }
}

/// Counts the message in [evt], which [quiet] held back.
void partyMatchQuietRecordHeld(
  Ref ref, {
  required MatchQuiet quiet,
  required MessageCreated evt,
  required bool mentionsMe,
}) {
  final String channelId = evt.event.message.channelId;
  final String messageId = evt.event.message.id;
  final String? guildId = evt.event.guildId;
  ref
      .read(matchQuietProvider.notifier)
      .recordHeld(
        quiet.target.key,
        // Everything in a DM is for the player; a second count of the same
        // messages would only puzzle them.
        isMention: mentionsMe && quiet.target.kind != MatchQuietKind.dm,
        path: evt.snapshot.isDm
            ? RoutePaths.dmChannelMessage(channelId, messageId)
            : guildId == null
            ? null
            : RoutePaths.guildChannelMessage(guildId, channelId, messageId),
      );
}
