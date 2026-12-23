import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_model.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_provider.dart';
import 'package:fluxer_app/party/match_quiet/match_quiet_text.dart';

/// Focuses the first control below [around], if there is one.
void focusFirstInside(FocusNode around) {
  for (final FocusNode node in around.descendants) {
    if (node.canRequestFocus && !node.skipTraversal) {
      node.requestFocus();
      return;
    }
  }
}

/// The player's way of writing times, for [matchQuietTime].
MatchQuietClockStyle watchMatchQuietClockStyle(
  BuildContext context,
  WidgetRef ref,
) => (
  locale: Localizations.localeOf(context).toLanguageTag(),
  use12Hour: ref.watch(use12HourTimeFormatProvider),
);

/// Everything that is quiet on this device, each with its reason, what it
/// held so far and a button to let it alert again.
class MatchQuietList extends ConsumerStatefulWidget {
  const MatchQuietList({
    this.showEmptyState = false,
    this.onEmptied,
    super.key,
  });

  /// Says that nothing is quiet instead of taking no space.
  final bool showEmptyState;

  /// Called after the player removed the last one, to move the focus.
  final VoidCallback? onEmptied;

  @override
  ConsumerState<MatchQuietList> createState() => _MatchQuietListState();
}

class _MatchQuietListState extends ConsumerState<MatchQuietList> {
  final Map<String, FocusNode> _buttons = <String, FocusNode>{};

  @override
  void dispose() {
    for (final FocusNode node in _buttons.values) {
      node.dispose();
    }
    super.dispose();
  }

  FocusNode _nodeFor(String key) => _buttons.putIfAbsent(
    key,
    () => FocusNode(
      debugLabel: 'matchQuietButton',
      canRequestFocus: false,
      skipTraversal: true,
    ),
  );

  void _stop(String key) {
    final List<String> keys = ref.read(matchQuietProvider).quiets.keys.toList();
    final int at = keys.indexOf(key);
    ref.read(matchQuietProvider.notifier).stop(key);
    final List<String> left = keys..remove(key);
    if (left.isEmpty || at < 0) {
      _focusAfterBuild(null);
      return;
    }
    // The next one, or the one before when the last was removed.
    _focusAfterBuild(left[at < left.length ? at : left.length - 1]);
  }

  void _stopAll() {
    ref.read(matchQuietProvider.notifier).stopAll();
    _focusAfterBuild(null);
  }

  /// The button that had the focus goes away with its row; without this a
  /// keyboard or screen reader user would start again from the top.
  void _focusAfterBuild(String? key) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      if (key == null) {
        widget.onEmptied?.call();
        return;
      }
      if (_buttons[key] case final FocusNode node) {
        focusFirstInside(node);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final MatchQuietState state = ref.watch(matchQuietProvider);
    final List<MatchQuiet> quiets = state.quiets.values.toList();
    if (quiets.isEmpty) {
      return widget.showEmptyState
          ? Text(
              l10n.partyMatchQuietEmpty,
              style: context.textStyles.bodySmall.copyWith(
                color: colors.textSecondary,
              ),
            )
          : const SizedBox.shrink();
    }
    final MatchQuietClockStyle clock = watchMatchQuietClockStyle(context, ref);
    final DateTime now = ref.read(matchQuietClockProvider)();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final MatchQuiet quiet in quiets) ...<Widget>[
          _QuietRow(
            key: ValueKey<String>(quiet.target.key),
            quiet: quiet,
            reason: matchQuietReason(
              l10n,
              quiet.timing,
              clock,
              now: now,
              gameClosed: state.gameClosedFor(quiet),
            ),
            communityQuiet: state.communityQuiet(quiet.target),
            buttonNode: _nodeFor(quiet.target.key),
            onStop: () => _stop(quiet.target.key),
          ),
          SizedBox(height: layout.s3),
        ],
        if (quiets.length > 1)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FluxerButton.secondary(
              label: l10n.partyMatchQuietAlertAllAgain,
              size: FluxerButtonSize.compact,
              fitContent: true,
              onPressed: _stopAll,
            ),
          ),
      ],
    );
  }
}

class _QuietRow extends StatelessWidget {
  const _QuietRow({
    required this.quiet,
    required this.reason,
    required this.communityQuiet,
    required this.buttonNode,
    required this.onStop,
    super.key,
  });

  final MatchQuiet quiet;
  final String reason;

  /// Its community is quiet too: ending this one alone changes nothing yet.
  final bool communityQuiet;
  final FocusNode buttonNode;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final String name = matchQuietName(l10n, quiet.target);
    final String? arrived = matchQuietArrived(l10n, quiet.held);
    final TextStyle small = context.textStyles.bodySmall.copyWith(
      color: colors.textSecondary,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        MergeSemantics(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.label.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              Text(matchQuietKindText(l10n, quiet.target.kind), style: small),
              Text(reason, style: small),
              if (communityQuiet)
                Text(l10n.partyMatchQuietCommunityAlsoQuiet, style: small),
              if (arrived != null)
                Text(l10n.partyMatchQuietHeldSoFar(arrived), style: small),
            ],
          ),
        ),
        SizedBox(height: layout.s1),
        Focus(
          focusNode: buttonNode,
          child: FluxerButton.secondary(
            label: l10n.partyMatchQuietAlertAgain,
            semanticLabel: l10n.partyMatchQuietAlertAgainFor(name),
            size: FluxerButtonSize.compact,
            fitContent: true,
            onPressed: onStop,
          ),
        ),
      ],
    );
  }
}
