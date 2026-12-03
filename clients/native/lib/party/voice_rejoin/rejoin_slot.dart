import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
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
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/voice_rejoin/last_voice_channel.dart';
import 'package:fluxer_app/party/voice_rejoin/pending_voice_join.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_eligibility.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_settings.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

/// Joins a voice channel the way a click on it does.
typedef PartyVoiceJoiner =
    Future<VoiceJoinResult> Function({
      required WidgetRef ref,
      required String guildId,
      required String channelId,
      BuildContext? context,
      Channel? channel,
    });

Future<VoiceJoinResult> _joinWithConfirmation({
  required WidgetRef ref,
  required String guildId,
  required String channelId,
  BuildContext? context,
  Channel? channel,
}) => joinVoiceChannelWithConfirmation(
  ref: ref,
  guildId: guildId,
  channelId: channelId,
  context: context,
  channel: channel,
);

/// The join used by the rejoin slot, its shortcut and rejoin-on-launch:
/// upstream's confirmed join (confirmation, content gate, multi-device
/// prompt and the wait for the connection); overridden in tests.
final Provider<PartyVoiceJoiner> partyVoiceJoinerProvider =
    Provider<PartyVoiceJoiner>((Ref ref) => _joinWithConfirmation);

bool _canConnect(int? bits) =>
    bits == null || hasPermission(bits, Permission.connect);

/// Rejoins the last voice channel if it is on offer: the handler of
/// [KeybindAction.partyVoiceRejoinLast] and of rejoin-on-launch. Returns
/// false, doing nothing, in voice or when there is no offer; otherwise
/// starts the join (which waits for the connection if needed) and returns
/// true without waiting for it.
Future<bool> partyRejoinLastVoiceChannel(
  WidgetRef ref, {
  BuildContext? context,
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
  unawaited(
    ref.read(partyVoiceJoinerProvider)(
      ref: ref,
      guildId: offer.guildId,
      channelId: offer.channelId,
      context: context,
      channel: channel,
    ),
  );
  return true;
}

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
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeRejoinOnLaunch());
  }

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
    unawaited(partyRejoinLastVoiceChannel(ref, context: context));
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
  });

  final String channelName;
  final String guildName;
  final bool connected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final String label = l10n.partyVoiceRejoinLabel(channelName);
    final String secondary = connected
        ? guildName
        : l10n.partyVoiceRejoinWhenConnected;
    void rejoin() =>
        unawaited(partyRejoinLastVoiceChannel(ref, context: context));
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
    final String? name = pending.channelName;
    final String label = name == null
        ? l10n.partyVoiceJoinPendingLabelNoChannel
        : l10n.partyVoiceJoinPendingLabel(name);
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
        TextButton(
          onPressed: () =>
              ref.read(partyPendingVoiceJoinProvider.notifier).cancel(),
          child: Text(l10n.cancel),
        ),
      ],
    );
  }
}
