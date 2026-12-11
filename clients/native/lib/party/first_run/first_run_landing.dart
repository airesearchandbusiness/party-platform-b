import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/guilds/domain/add_guild_entry_view.dart';
import 'package:fluxer_app/features/guilds/presentation/modals/add_guild_modal.dart';
import 'package:fluxer_app/features/guilds/providers/add_guild_enabled_provider.dart';
import 'package:fluxer_app/features/guilds/services/join_community_service.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/first_run/first_run_landing_decision.dart';
import 'package:fluxer_app/party/first_run/first_run_landing_provider.dart';
import 'package:fluxer_app/party/first_run/invite_input.dart';
import 'package:fluxer_app/party/first_run/invite_input_messages.dart';
import 'package:fluxer_app/party/first_run/party_invite_hosts.dart';
import 'package:fluxer_app/shared/pages/add_friend_page.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';

/// Joins the community of a pasted invite. Throws [JoinCommunityException]
/// with a message for the player when the input cannot be joined.
typedef JoinInvite =
    Future<void> Function(WidgetRef ref, String raw, FluxerLocalizations l10n);

Future<void> _joinCommunityViaInvite(
  WidgetRef ref,
  String raw,
  FluxerLocalizations l10n,
) => joinCommunityViaInvite(ref: ref, rawInput: raw, l10n: l10n);

/// The home view for a player who is in no community yet: a centred
/// "Join your friends' community" panel above [fallback]. Shows only
/// [fallback] otherwise.
///
/// The panel sits above the fallback rather than replacing it, because the
/// fallback is the friends list the Friends button opens: a pending friend
/// request must stay visible there.
class PartyFirstRunLanding extends ConsumerWidget {
  const PartyFirstRunLanding({
    required this.fallback,
    this.joinInvite,
    super.key,
  });

  final Widget fallback;
  final JoinInvite? joinInvite;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(firstRunLandingProvider) == FirstRunLanding.hidden) {
      return fallback;
    }
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double maxPanelHeight = constraints.hasBoundedHeight
            ? constraints.maxHeight * 0.6
            : double.infinity;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            ConstrainedBox(
              constraints: BoxConstraints(maxHeight: maxPanelHeight),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: context.colors.chatBackground,
                  border: Border(
                    bottom: BorderSide(color: context.colors.borderColor),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 420),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.layout.s6,
                          vertical: context.layout.s4,
                        ),
                        child: _FirstRunPanel(
                          compact: false,
                          joinInvite: joinInvite ?? _joinCommunityViaInvite,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(child: fallback),
          ],
        );
      },
    );
  }
}

/// The same panel, compact, for the top of the phone DM list. Nothing when
/// the panel is hidden.
class PartyFirstRunCard extends ConsumerWidget {
  const PartyFirstRunCard({this.joinInvite, super.key});

  final JoinInvite? joinInvite;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(firstRunLandingProvider) == FirstRunLanding.hidden) {
      return const SizedBox.shrink();
    }
    final double maxHeight = MediaQuery.sizeOf(context).height * 0.6;
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: maxHeight > 0 ? maxHeight : double.infinity,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.colors.chatBackground,
          border: Border(bottom: BorderSide(color: context.colors.borderColor)),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(context.layout.s4),
          child: _FirstRunPanel(
            compact: true,
            joinInvite: joinInvite ?? _joinCommunityViaInvite,
          ),
        ),
      ),
    );
  }
}

class _FirstRunPanel extends ConsumerStatefulWidget {
  const _FirstRunPanel({required this.compact, required this.joinInvite});

  final bool compact;
  final JoinInvite joinInvite;

  @override
  ConsumerState<_FirstRunPanel> createState() => _FirstRunPanelState();
}

class _FirstRunPanelState extends ConsumerState<_FirstRunPanel> {
  final TextEditingController _controller = TextEditingController();
  bool _submitting = false;
  String? _submitError;
  String _lastText = '';

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChanged);
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_onChanged)
      ..dispose();
    super.dispose();
  }

  void _onChanged() {
    // Rebuilds for the live classification. An error from the last submit
    // no longer applies once the text is edited, but a caret move or a
    // click into the field must not wipe it before it has been read.
    final String text = _controller.text;
    final bool edited = text != _lastText;
    _lastText = text;
    setState(() {
      if (edited) {
        _submitError = null;
      }
    });
  }

  InviteInput _classify() => classifyInviteInput(
    _controller.text,
    here: ref.read(partyInviteHostsProvider),
  );

  Future<void> _submit() async {
    if (_submitting) {
      return;
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final InviteInput input = _classify();
    if (input is InviteUnreadable) {
      // Enter on text the reader cannot use says why instead of doing
      // nothing behind a greyed-out Join.
      setState(
        () => _submitError = inviteInputErrorText(
          input,
          l10n,
          hereHost: hereDisplayHost(ref.read(partyInviteHostsProvider)),
        ),
      );
      return;
    }
    if (input is! InviteCodeHere) {
      return;
    }
    final String raw = _controller.text;
    setState(() {
      _submitting = true;
      _submitError = null;
    });
    try {
      await widget.joinInvite(ref, raw, l10n);
    } on JoinCommunityException catch (e) {
      if (!mounted) {
        return;
      }
      setState(() => _submitError = e.message);
    } on Object catch (e) {
      if (!mounted) {
        return;
      }
      await showApiError(context, ApiErrorAction.acceptInvite, e);
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final PartyInviteHosts here = ref.watch(partyInviteHostsProvider);
    final bool canCreate = ref.watch(addGuildEnabledProvider);
    final String inviteBase = ref
        .watch(instanceInviteBaseUrlProvider)
        .replaceAll(RegExp(r'/+$'), '');
    final InviteInput input = classifyInviteInput(_controller.text, here: here);
    final bool canJoin = !_submitting && input is InviteCodeHere;
    final String? liveError =
        input is InviteOtherServer || input is InviteSignUpLink
        ? inviteInputErrorText(input, l10n, hereHost: hereDisplayHost(here))
        : null;
    final String? errorText = _submitError ?? liveError;
    final bool compact = widget.compact;
    final double gap = compact ? context.layout.s2 : context.layout.s3;

    final Widget join = _tapTarget(
      FluxerButton.primary(
        label: l10n.partyFirstRunJoin,
        isLoading: _submitting,
        fitContent: true,
        onPressed: canJoin ? () => unawaited(_submit()) : null,
      ),
    );
    final Widget field = FluxerInput(
      controller: _controller,
      label: l10n.addGuildInviteLinkLabel,
      hint: '$inviteBase/abc123',
      maxLength: 200,
      enabled: !_submitting,
      textInputAction: TextInputAction.go,
      keyboardType: TextInputType.url,
      autocorrect: false,
      enableSuggestions: false,
      onSubmitted: (_) => unawaited(_submit()),
    );
    final List<Widget> secondary = <Widget>[
      _tapTarget(
        FluxerButton.secondary(
          label: l10n.partyFirstRunAddFriend,
          fitContent: true,
          onPressed: () => unawaited(AddFriendPage.show(context)),
        ),
      ),
      if (canCreate)
        _tapTarget(
          FluxerButton.secondary(
            label: l10n.partyFirstRunCreate,
            fitContent: true,
            onPressed: () => unawaited(
              showAddGuildModal(
                context,
                ref,
                initialView: AddGuildEntryView.create,
              ),
            ),
          ),
        ),
      _tapTarget(
        FluxerButton.ghost(
          label: l10n.partyFirstRunNotNow,
          fitContent: true,
          onPressed: () =>
              ref.read(firstRunLandingDismissedProvider.notifier).dismiss(),
        ),
      ),
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: compact
          ? CrossAxisAlignment.stretch
          : CrossAxisAlignment.center,
      children: <Widget>[
        Semantics(
          header: true,
          child: Text(
            l10n.partyFirstRunTitle,
            style: compact
                ? context.textStyles.heading
                : context.textStyles.channelName.copyWith(fontSize: 24),
            textAlign: compact ? TextAlign.start : TextAlign.center,
          ),
        ),
        SizedBox(height: gap),
        Text(
          l10n.partyFirstRunBody('$inviteBase/abc123'),
          style:
              (compact
                      ? context.textStyles.bodySmall
                      : context.textStyles.bodyMedium)
                  .copyWith(color: context.colors.textSecondary),
          textAlign: compact ? TextAlign.start : TextAlign.center,
        ),
        SizedBox(height: gap),
        // Join sits beside the field so the panel stays short enough to
        // leave room for the friends list below it.
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            Expanded(child: field),
            SizedBox(width: context.layout.s2),
            join,
          ],
        ),
        if (errorText != null) ...<Widget>[
          SizedBox(height: context.layout.s2),
          Semantics(
            liveRegion: true,
            child: Text(
              errorText,
              key: const ValueKey<String>('partyFirstRunError'),
              style: context.textStyles.bodySmall.copyWith(
                color: context.colors.textDanger,
              ),
              textAlign: compact ? TextAlign.start : TextAlign.center,
            ),
          ),
        ],
        SizedBox(height: gap),
        Wrap(
          alignment: compact ? WrapAlignment.start : WrapAlignment.center,
          spacing: context.layout.s2,
          runSpacing: context.layout.s2,
          children: secondary,
        ),
      ],
    );
  }
}

/// At least 44 px tall, also where desktop pointer styling draws a shorter
/// button, so the targets stay easy to hit with a glance away from a game.
Widget _tapTarget(Widget button) => ConstrainedBox(
  constraints: const BoxConstraints(minHeight: _kMinTapTarget),
  child: button,
);

const double _kMinTapTarget = 44;
