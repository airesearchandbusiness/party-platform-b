import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

/// An invite link or code. Streamer mode draws the same words for every
/// invite, so not even its length shows.
class InviteText extends ConsumerWidget {
  const InviteText(
    this.invite, {
    this.style,
    this.maxLines,
    this.overflow,
    super.key,
  });

  final String invite;
  final TextStyle? style;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool hidden = ref.watch(
      streamerModeProvider.select((s) => s.shouldHideInviteLinks),
    );
    return Text(
      hidden ? FluxerLocalizations.of(context).inviteLinkHidden : invite,
      style: style,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
