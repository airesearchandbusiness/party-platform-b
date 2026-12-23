import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/presentation/sheets/mute_duration_sheet.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_bar.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_list.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_policy.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_provider.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_settings.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_text.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

/// How long the line after a choice stays: it may hold two sentences.
const Duration kMatchQuietConfirmDuration = Duration(seconds: 6);

/// Which menu widgets the entry is made of.
enum MatchQuietMenuStyle {
  /// A pointer menu ([FluxerMenuItem]).
  actionMenu,

  /// A bottom sheet, or a pointer menu built from its rows
  /// ([FluxerBottomSheetMenuItem]).
  sheet,
}

/// The "Quiet on this device" entry for [target], to spread into a menu.
///
/// Empty where the entry does not belong: on phones, and for a place that is
/// muted for good anyway ([upstreamMuted]) unless it is also quiet. Menu
/// groups draw a line between their children, so nothing to show must be no
/// child at all, not an empty one.
///
/// [onClose] closes the menu; it is called after the state has changed.
List<Widget> partyMatchQuietMenuItems(
  BuildContext context, {
  required MatchQuietTarget target,
  required VoidCallback onClose,
  required MatchQuietMenuStyle style,
  required bool upstreamMuted,
  bool dividerBefore = false,
}) {
  if (!matchQuietSupported) {
    return const <Widget>[];
  }
  if (upstreamMuted &&
      !ProviderScope.containerOf(
        context,
        listen: false,
      ).read(matchQuietProvider).quiets.containsKey(target.key)) {
    return const <Widget>[];
  }
  return <Widget>[
    if (dividerBefore) const FluxerMenuDivider(),
    _MatchQuietMenuItem(target: target, onClose: onClose, style: style),
  ];
}

/// The DM or group DM [channelId], named as its own menu names it.
MatchQuietTarget partyMatchQuietDmTarget(
  BuildContext context, {
  required String channelId,
  required bool isGroup,
}) {
  final ProviderContainer container = ProviderScope.containerOf(
    context,
    listen: false,
  );
  final DmConversation? dm = container
      .read(dmViewModelProvider)
      .conversations
      .where((DmConversation c) => c.id == channelId)
      .firstOrNull;
  return MatchQuietTarget.named(
    kind: isGroup ? MatchQuietKind.groupDm : MatchQuietKind.dm,
    id: channelId,
    name:
        dm?.displayNameWith(
          isGroup
              ? null
              : container.read(friendNicknameProvider(dm.recipientId)).value,
          l10n: FluxerLocalizations.of(context),
          currentUserId: container.read(currentUserIdProvider),
        ) ??
        '',
  );
}

class _MatchQuietMenuItem extends ConsumerWidget {
  const _MatchQuietMenuItem({
    required this.target,
    required this.onClose,
    required this.style,
  });

  final MatchQuietTarget target;
  final VoidCallback onClose;
  final MatchQuietMenuStyle style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final MatchQuietTiming? timing = ref.watch(
      matchQuietProvider.select(
        (MatchQuietState s) => s.quiets[target.key]?.timing,
      ),
    );
    final bool communityQuiet = ref.watch(
      matchQuietProvider.select(
        (MatchQuietState s) => s.communityQuiet(target),
      ),
    );
    if (timing != null) {
      final bool gameClosed = ref.watch(
        matchQuietProvider.select((MatchQuietState s) {
          final MatchQuiet? quiet = s.quiets[target.key];
          return quiet != null && s.gameClosedFor(quiet);
        }),
      );
      final String reason = matchQuietReason(
        l10n,
        timing,
        watchMatchQuietClockStyle(context, ref),
        now: ref.read(matchQuietClockProvider)(),
        gameClosed: gameClosed,
      );
      return _alertAgainItem(
        l10n,
        // Said before the click: with the community quiet as well, the place
        // stays silent after it.
        hint: communityQuiet
            ? '$reason\n${l10n.partyMatchQuietCommunityAlsoQuiet}'
            : reason,
        onPressed: () {
          ref.read(matchQuietProvider.notifier).stop(target.key);
          onClose();
        },
      );
    }
    final String? hint = communityQuiet
        ? l10n.partyMatchQuietCommunityAlreadyQuiet
        : null;
    final List<MatchQuietChoice> choices = ref.watch(matchQuietChoicesProvider);
    void choose(MatchQuietChoice choice) =>
        _choose(context, ref, choice, onClose: onClose);
    return switch (style) {
      MatchQuietMenuStyle.actionMenu => FluxerMenuSubmenuItem(
        label: l10n.partyMatchQuietTitle,
        hint: hint,
        submenuBuilder: (BuildContext _) => <Widget>[
          for (final MatchQuietChoice choice in choices)
            FluxerMenuItem(
              label: _choiceLabel(l10n, choice),
              hint: _choiceHint(l10n, choice),
              onPressed: () => choose(choice),
            ),
        ],
      ),
      MatchQuietMenuStyle.sheet => FluxerBottomSheetSubmenuItem(
        label: l10n.partyMatchQuietTitle,
        hint: hint,
        onTap: () => unawaited(_openChoices(context, ref, choices)),
        submenuBuilder: (BuildContext _) =>
            _ChoiceList(choices: choices, onChosen: choose),
      ),
    };
  }

  Widget _alertAgainItem(
    FluxerLocalizations l10n, {
    required String hint,
    required VoidCallback onPressed,
  }) => switch (style) {
    MatchQuietMenuStyle.actionMenu => FluxerMenuItem(
      label: l10n.partyMatchQuietAlertAgain,
      hint: hint,
      trailingIcon: kMatchQuietIcon,
      onPressed: onPressed,
    ),
    MatchQuietMenuStyle.sheet => FluxerBottomSheetMenuItem(
      label: l10n.partyMatchQuietAlertAgain,
      hint: hint,
      icon: kMatchQuietIcon,
      onTap: onPressed,
    ),
  };

  /// The choices as a sheet of their own, for a PC used by touch.
  Future<void> _openChoices(
    BuildContext context,
    WidgetRef ref,
    List<MatchQuietChoice> choices,
  ) async {
    final MatchQuietChoice? choice =
        await FluxerBottomSheet.show<MatchQuietChoice>(
          context,
          title: FluxerLocalizations.of(context).partyMatchQuietTitle,
          variant: FluxerBottomSheetVariant.menu,
          builder: (BuildContext sheetContext, _) => FluxerBottomSheetContent(
            child: _ChoiceList(
              choices: choices,
              onChosen: (MatchQuietChoice choice) =>
                  Navigator.of(sheetContext).pop(choice),
            ),
          ),
        );
    // Unmounted: the menu below went away too, so nothing was confirmed on
    // screen and nothing is left to close.
    if (choice != null && context.mounted) {
      _choose(context, ref, choice, onClose: onClose);
    }
  }

  /// Quiets the place, closes the menu, then says what is quiet. Everything
  /// is read first: closing the menu ends [context] and [ref].
  void _choose(
    BuildContext context,
    WidgetRef ref,
    MatchQuietChoice choice, {
    required VoidCallback onClose,
  }) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final MatchQuietNotifier notifier = ref.read(matchQuietProvider.notifier);
    final Toast toasts = ref.read(toastProvider.notifier);
    final MatchQuietClockStyle clock = (
      locale: Localizations.localeOf(context).toLanguageTag(),
      use12Hour: ref.read(use12HourTimeFormatProvider),
    );
    final bool hideNames = ref
        .read(streamerModeProvider)
        .shouldHidePersonalInformation;
    final bool letMentions = ref.read(
      partySettingProvider(kMatchQuietLetMentions),
    );
    final MatchQuietResult result = notifier.quiet(target, choice);
    final MatchQuiet? quiet = ref.read(matchQuietProvider).quiets[target.key];
    onClose();
    final String? message = switch (result) {
      MatchQuietResult.started || MatchQuietResult.replaced =>
        quiet == null
            ? null
            : matchQuietStartedText(
                l10n,
                quiet,
                hideNames: hideNames,
                letMentionsThrough: letMentions,
                clock: clock,
              ),
      MatchQuietResult.full => l10n.partyMatchQuietFull(kMatchQuietMaxTargets),
      // The menu offers only what works here.
      MatchQuietResult.unavailable => null,
    };
    if (message != null) {
      toasts.show(
        FluxerToast(message: message, duration: kMatchQuietConfirmDuration),
      );
    }
  }
}

String _choiceLabel(FluxerLocalizations l10n, MatchQuietChoice choice) =>
    switch (choice.seconds) {
      null => l10n.partyMatchQuietUntilGameEnds,
      final int seconds => muteDurationLabel(seconds, l10n),
    };

/// A game in a window is never seen, so the choice says what it needs before
/// the player relies on it.
String? _choiceHint(FluxerLocalizations l10n, MatchQuietChoice choice) =>
    choice.isUntilGameEnds ? l10n.partyMatchQuietNeedsFullScreen : null;

class _ChoiceList extends StatelessWidget {
  const _ChoiceList({required this.choices, required this.onChosen});

  final List<MatchQuietChoice> choices;
  final ValueChanged<MatchQuietChoice> onChosen;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerBottomSheetGroupColumn(
      children: <Widget>[
        FluxerMenuGroup(
          children: <Widget>[
            for (final MatchQuietChoice choice in choices)
              FluxerBottomSheetMenuItem(
                label: _choiceLabel(l10n, choice),
                hint: _choiceHint(l10n, choice),
                onTap: () => onChosen(choice),
              ),
          ],
        ),
      ],
    );
  }
}
