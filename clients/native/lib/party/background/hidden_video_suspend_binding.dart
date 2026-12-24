import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/utils/media/voice_video_claims.dart';
import 'package:fluxer_app/party/background/hidden_budget.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';

/// Applies [HiddenBudget.suspendRemoteVideo] to [VoiceVideoClaims], which
/// stays the single owner of which video is wanted.
///
/// While suspended, camera and screen-share video that tiles still claim is
/// unsubscribed after the usual grace; screen-share audio keeps playing. On
/// show every live claim subscribes again. A tile that goes away while
/// hidden releases its claim through the normal grace, so nothing is left
/// disabled. Kept alive by the shell bindings and auto-disposed: when the shell
/// goes away the suspension is lifted, so it can never outlive the signed-in
/// shell.
final Provider<void> hiddenVideoSuspendBindingProvider =
    Provider.autoDispose<void>((Ref ref) {
      ref
        ..listen<bool>(
          partyHiddenBudgetProvider.select(
            (HiddenBudget budget) => budget.suspendRemoteVideo,
          ),
          (bool? previous, bool suspend) =>
              VoiceVideoClaims.setHiddenSuspend(suspended: suspend),
          fireImmediately: true,
        )
        ..onDispose(() => VoiceVideoClaims.setHiddenSuspend(suspended: false));
    }, name: 'partyHiddenVideoSuspendBinding');
