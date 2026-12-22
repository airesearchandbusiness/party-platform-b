import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_rules.dart';
import 'package:fluxer_app/party/shot_caller/shot_caller_settings.dart';

/// Time since an arbitrary start, never set back by a clock change. Shared by
/// the rejoin grace and the volume ramps.
///
/// It may stand still while the device sleeps, so marks can outlive the
/// grace by the length of a sleep; they still apply to the same call only.
final Provider<Duration Function()> partyShotCallerClockProvider =
    Provider<Duration Function()>((Ref ref) {
      final Stopwatch stopwatch = Stopwatch()..start();
      return () => stopwatch.elapsed;
    }, name: 'partyShotCallerClockProvider');

/// The call a [session] is in, or null outside voice. The app's own recovery
/// keeps the session in voice, so a reconnect is not a change of call.
ShotCallerCallKey? shotCallerCallKeyOf(VoiceSessionState session) =>
    session.isInVoice
    ? ShotCallerCallKey(
        guildId: session.guildId ?? '',
        channelId: session.channelId!,
      )
    : null;

/// Who the player marked as a shot caller in the current call.
///
/// In memory only: never written to disk, logged or sent.
final NotifierProvider<PartyShotCallersNotifier, ShotCallerMarks>
partyShotCallersProvider =
    NotifierProvider<PartyShotCallersNotifier, ShotCallerMarks>(
      PartyShotCallersNotifier.new,
      name: 'partyShotCallersProvider',
    );

class PartyShotCallersNotifier extends Notifier<ShotCallerMarks> {
  @override
  ShotCallerMarks build() {
    // Watched for the rebuild: another account, or none, starts empty.
    accountUserIdOrNull(ref, watch: true);
    ref
      ..listen<ShotCallerCallKey?>(
        voiceSessionProvider.select(shotCallerCallKeyOf),
        (_, ShotCallerCallKey? next) => state = marksAfterCallChange(
          state,
          next: next,
          now: ref.read(partyShotCallerClockProvider)(),
        ),
      )
      ..listen<bool>(partySettingProvider(kPartyShotCaller), (_, bool enabled) {
        if (!enabled) {
          clear();
        }
      });
    return ShotCallerMarks.none;
  }

  /// Marks or unmarks [userId] in the current call. Does nothing outside
  /// voice, with the feature off, for the player's own id, or for a new
  /// person when [kMaxShotCallers] are marked.
  void toggle(String userId) {
    final ShotCallerCallKey? call = shotCallerCallKeyOf(
      ref.read(voiceSessionProvider),
    );
    if (call == null || !ref.read(partySettingProvider(kPartyShotCaller))) {
      return;
    }
    final ShotCallerMarks current =
        state.callKey == call && state.leftAt == null
        ? state
        : ShotCallerMarks(callKey: call);
    final ShotCallerToggleResult result = toggleShotCaller(
      current,
      userId,
      selfUserId: accountUserIdOrNull(ref),
    );
    state = result.marks.userIds.isEmpty ? ShotCallerMarks.none : result.marks;
  }

  /// Removes every mark.
  void clear() => state = ShotCallerMarks.none;
}
