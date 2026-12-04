import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/channels/providers/channel_sidebar_icon_connect_bits_provider.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/attention/window_attention_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/voice_rejoin/last_voice_channel.dart';
import 'package:fluxer_app/party/voice_rejoin/pending_voice_join.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_eligibility.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_needs_answer_notice.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_settings.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Joins a voice channel the way a click on it does. [skipConfirmation]
/// skips the "confirm before joining" sheet only. [blockPrompt], when given,
/// is asked before any other prompt would open; true cancels the join
/// instead (see `joinVoiceChannelWithConfirmation`).
typedef PartyVoiceJoiner =
    Future<VoiceJoinResult> Function({
      required WidgetRef ref,
      required String guildId,
      required String channelId,
      BuildContext? context,
      Channel? channel,
      bool skipConfirmation,
      bool Function()? blockPrompt,
    });

Future<VoiceJoinResult> _joinWithConfirmation({
  required WidgetRef ref,
  required String guildId,
  required String channelId,
  BuildContext? context,
  Channel? channel,
  bool skipConfirmation = false,
  bool Function()? blockPrompt,
}) => joinVoiceChannelWithConfirmation(
  ref: ref,
  guildId: guildId,
  channelId: channelId,
  context: context,
  channel: channel,
  skipConfirmation: skipConfirmation,
  blockPrompt: blockPrompt,
);

/// The join used by the rejoin slot, its shortcut and rejoin-on-launch:
/// upstream's confirmed join (confirmation, content gate, multi-device
/// prompt and the wait for the connection); overridden in tests.
final Provider<PartyVoiceJoiner> partyVoiceJoinerProvider =
    Provider<PartyVoiceJoiner>((Ref ref) => _joinWithConfirmation);

/// Counts the rejoin slots on screen, so the pending-join notice (see
/// `pending_join_notice.dart`) appears only where no slot shows the
/// pending join. Not reactive: read when a join starts waiting.
class PartyRejoinSlotPresence {
  int _mounted = 0;

  bool get isShown => _mounted > 0;
}

final Provider<PartyRejoinSlotPresence> partyRejoinSlotPresenceProvider =
    Provider<PartyRejoinSlotPresence>((Ref ref) => PartyRejoinSlotPresence());

bool _canConnect(int? bits) =>
    bits == null || hasPermission(bits, Permission.connect);

/// Rejoins the last voice channel if it is on offer: the handler of
/// [KeybindAction.partyVoiceRejoinLast] and of rejoin-on-launch. Returns
/// false, doing nothing, in voice or when there is no offer; otherwise
/// starts the join (which waits for the connection if needed) and returns
/// true without waiting for it.
///
/// An [automatic] rejoin (rejoin-on-launch) that finds no connection waits
/// for it here and, if it does not come up in time, gives up quietly: the
/// player did not click anything just then, so no error dialog interrupts
/// them, and the offer stays in place.
///
/// [fromShortcut] is set by the keybind registration only, never inferred:
/// a click always gets every prompt. A shortcut pressed while Party's window
/// is not focused (the global shortcut, while a game has focus) opens no
/// prompt, since it would open unseen behind the game and the join would
/// hang until the player alt-tabbed:
/// - the key press is the confirmation, as for upstream's global "switch
///   voice channel" key, so the "confirm before joining" sheet is skipped;
/// - a join that needs any other answer (the P2P agreement, "channel full",
///   the other-device chooser) stops instead, with a cue and a notice that
///   waits in Party's window ([PartyRejoinNeedsAnswerNotice]); the offer
///   stays in the slot.
/// Pressed in the focused window, the shortcut works as a click. Focus is
/// read without the animation pause hold, so a key pressed just after
/// alt-tabbing into the game already counts as unfocused.
Future<bool> partyRejoinLastVoiceChannel(
  WidgetRef ref, {
  BuildContext? context,
  bool automatic = false,
  bool fromShortcut = false,
}) async {
  bool inVoice() => ref.read(voiceSessionProvider).isInVoice;
  final LastVoiceChannelMemory memory = ref.read(partyLastVoiceChannelProvider);
  final LastVoiceChannel? record = memory.record;
  if (record == null || inVoice()) {
    return false;
  }
  Channel? channel;
  try {
    final row = await ref
        .read(fluxerDatabaseProvider)
        .channelDao
        .getChannelById(record.channelId);
    channel = row == null ? null : Channel.fromRow(row);
  } on Object catch (error, stackTrace) {
    talker.warning(
      '[Party] Voice rejoin: channel lookup failed',
      error,
      stackTrace,
    );
    return false;
  }
  if (context != null && !context.mounted) {
    return false;
  }
  final String? userId = accountUserIdOrNull(ref);
  final int? bits = userId == null
      ? null
      : ref.read(channelPermissionCacheProvider(userId))[record.channelId];
  final LastVoiceChannel? offer = rejoinOffer(
    record: record,
    nowMs: ref.read(partyRejoinClockProvider)(),
    inVoice: inVoice(),
    pendingJoin: ref.read(partyPendingVoiceJoinProvider) != null,
    channelExists: channel != null,
    canConnect: _canConnect(bits),
    dismissedAtMs: memory.dismissedAtMs,
  );
  if (offer == null) {
    return false;
  }
  final PartyVoiceJoiner joiner = ref.read(partyVoiceJoinerProvider);
  final ProviderContainer? container = context == null
      ? null
      : ProviderScope.containerOf(context, listen: false);
  if (automatic && container != null && !ref.read(gatewayReadyProvider)) {
    unawaited(
      partyJoinWhenGatewayReady<VoiceJoinResult>(
        container,
        channelId: offer.channelId,
        channelName: channel?.name ?? offer.channelName,
        join: () => joiner(
          ref: ref,
          guildId: offer.guildId,
          channelId: offer.channelId,
          context: _mountedOrNull(context),
          channel: channel,
        ),
        onCancelled: VoiceJoinResult.cancelled,
        onTimedOut: () async {
          talker.info(
            '[Party] Rejoin on launch gave up: no connection in time '
            '(channelId=${offer.channelId}).',
          );
          return VoiceJoinResult.failed;
        },
      ),
    );
    return true;
  }
  // Read through the container when there is one: the join can outlive
  // the widget that started it.
  T read<T>(ProviderListenable<T> provider) =>
      container != null ? container.read(provider) : ref.read(provider);
  bool unfocused() =>
      read(rawWindowAttentionProvider) != WindowAttention.focused;
  final bool unattended = fromShortcut && unfocused();
  final String channelName = channel?.name ?? offer.channelName;
  bool blockPrompt() {
    if (!unfocused()) {
      return false;
    }
    read(partyRejoinNeedsAnswerNoticeProvider).notify(
      channelName: channelName,
      rejoin: () {
        if (context == null || context.mounted) {
          unawaited(partyRejoinLastVoiceChannel(ref, context: context));
        }
      },
    );
    return true;
  }

  unawaited(
    joiner(
      ref: ref,
      guildId: offer.guildId,
      channelId: offer.channelId,
      context: context,
      channel: channel,
      skipConfirmation: unattended,
      blockPrompt: unattended ? blockPrompt : null,
    ),
  );
  return true;
}

BuildContext? _mountedOrNull(BuildContext? context) =>
    context != null && context.mounted ? context : null;

/// "Rejoin #squad" in the desktop user area while the player is not in
/// voice, or "Joining #squad when connected…" with Cancel while a join waits
/// for the connection. Also runs rejoin-on-launch, once per launch, on its
/// first mount. Takes no space when there is nothing to show.
class PartyVoiceRejoinSlot extends ConsumerStatefulWidget {
  const PartyVoiceRejoinSlot({super.key});

  @override
  ConsumerState<PartyVoiceRejoinSlot> createState() =>
      _PartyVoiceRejoinSlotState();
}

class _PartyVoiceRejoinSlotState extends ConsumerState<PartyVoiceRejoinSlot> {
  late final PartyRejoinSlotPresence _presence;

  @override
  void initState() {
    super.initState();
    _presence = ref.read(partyRejoinSlotPresenceProvider);
    _presence._mounted++;
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeRejoinOnLaunch());
  }

  @override
  void dispose() {
    _presence._mounted--;
    super.dispose();
  }

  // The rows below are replaced while a join waits, so a join is started
  // with this State's context, which stays mounted for the whole wait.
  void _rejoin() =>
      unawaited(partyRejoinLastVoiceChannel(ref, context: context));

  void _maybeRejoinOnLaunch() {
    // Only the first mount of the launch decides: a setting turned on later
    // takes effect from the next launch, and remounts never rejoin again.
    if (!mounted ||
        !ref.read(partyLaunchRejoinCheckedProvider.notifier).claim()) {
      return;
    }
    if (!ref.read(partySettingProvider(kPartyRejoinOnLaunch)) ||
        ref.read(partyLaunchedAtLoginProvider)) {
      return;
    }
    unawaited(
      partyRejoinLastVoiceChannel(ref, context: context, automatic: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    final PendingVoiceJoin? pending = ref.watch(partyPendingVoiceJoinProvider);
    if (pending != null) {
      return _PendingRow(pending: pending);
    }
    final LastVoiceChannelMemory memory = ref.watch(
      partyLastVoiceChannelProvider,
    );
    final LastVoiceChannel? record = memory.record;
    if (record == null) {
      return const SizedBox.shrink();
    }
    final bool inVoice = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.isInVoice),
    );
    if (inVoice) {
      return const SizedBox.shrink();
    }
    final AsyncValue<Channel?> channel = ref.watch(
      channelByIdProvider(record.channelId),
    );
    if (!channel.hasValue) {
      return const SizedBox.shrink();
    }
    final int? bits = ref
        .watch(channelSidebarIconConnectBitsProvider(record.channelId))
        .value;
    final LastVoiceChannel? offer = rejoinOffer(
      record: record,
      nowMs: ref.read(partyRejoinClockProvider)(),
      inVoice: inVoice,
      pendingJoin: false,
      channelExists: channel.value != null,
      canConnect: _canConnect(bits),
      dismissedAtMs: memory.dismissedAtMs,
    );
    if (offer == null) {
      return const SizedBox.shrink();
    }
    final String liveName = channel.value?.name ?? '';
    return _OfferRow(
      channelName: liveName.isNotEmpty ? liveName : offer.channelName,
      guildName: offer.guildName,
      connected: ref.watch(gatewayReadyProvider),
      onRejoin: _rejoin,
    );
  }
}

class _SlotFrame extends StatelessWidget {
  const _SlotFrame({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            kUserAreaDesktopInnerInset,
            context.layout.s1,
            kUserAreaDesktopInnerInset / 2,
            context.layout.s1,
          ),
          child: Row(children: children),
        ),
        Container(
          height: 1,
          color: context.colors.floatingSurfaceRingColorStrong,
        ),
      ],
    );
  }
}

class _OfferRow extends ConsumerWidget {
  const _OfferRow({
    required this.channelName,
    required this.guildName,
    required this.connected,
    required this.onRejoin,
  });

  final String channelName;
  final String guildName;
  final bool connected;
  final VoidCallback onRejoin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final String label = l10n.partyVoiceRejoinLabel(channelName);
    final String secondary = connected
        ? guildName
        : l10n.partyVoiceRejoinWhenConnected;
    final VoidCallback rejoin = onRejoin;
    return _SlotFrame(
      children: <Widget>[
        Expanded(
          // One spoken label; the tooltip would otherwise repeat the text.
          child: Semantics(
            container: true,
            button: true,
            label: l10n.partyVoiceRejoinSemantics(channelName, guildName),
            onTap: rejoin,
            excludeSemantics: true,
            child: FluxerTooltip(
              message: label,
              keybindAction: KeybindAction.partyVoiceRejoinLast,
              child: FluxerTappable(
                onTap: rejoin,
                builder: (BuildContext context, Set<WidgetState> states) {
                  final bool hovered = states.contains(WidgetState.hovered);
                  return Row(
                    children: <Widget>[
                      PhosphorIcon(
                        PhosphorIconsFill.speakerHigh,
                        size: 16,
                        color: hovered
                            ? colors.textPrimary
                            : colors.textSecondary,
                      ),
                      SizedBox(width: context.layout.s2),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textStyles.categoryName.copyWith(
                                color: colors.textPrimary,
                                decoration: hovered
                                    ? TextDecoration.underline
                                    : TextDecoration.none,
                              ),
                            ),
                            if (secondary.isNotEmpty)
                              Text(
                                secondary,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textStyles.timestamp.copyWith(
                                  color: colors.textSecondary,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
        UserPanelControlButton(
          icon: PhosphorIcon(
            PhosphorIconsBold.x,
            size: 14,
            color: colors.textSecondary,
          ),
          tooltip: l10n.partyVoiceRejoinDismiss,
          onPressed: () =>
              ref.read(partyLastVoiceChannelProvider.notifier).dismiss(),
        ),
      ],
    );
  }
}

class _PendingRow extends ConsumerWidget {
  const _PendingRow({required this.pending});

  final PendingVoiceJoin pending;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final String label = partyPendingVoiceJoinLabel(l10n, pending);
    return _SlotFrame(
      children: <Widget>[
        PhosphorIcon(
          PhosphorIconsFill.speakerHigh,
          size: 16,
          color: colors.statusIdle,
        ),
        SizedBox(width: context.layout.s2),
        Expanded(
          child: Semantics(
            liveRegion: true,
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.categoryName.copyWith(
                color: colors.textPrimary,
              ),
            ),
          ),
        ),
        // Once connected the join is under way and cannot be cancelled.
        if (!pending.connecting)
          TextButton(
            onPressed: () =>
                ref.read(partyPendingVoiceJoinProvider.notifier).cancel(),
            child: Text(l10n.cancel),
          ),
      ],
    );
  }
}
