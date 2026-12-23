import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_double_tap_exemption.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/lobby_codes/party_code.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_copy.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_detector.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

/// How long a chip shows a check mark after it copied.
const Duration kPartyCodeCopiedMark = Duration(seconds: 2);

/// "Copy ABX-291" buttons under a message with a lobby code, a server
/// address or a console connect line.
///
/// A message without one, almost every message, builds to nothing and
/// watches no provider.
class PartyCodeChips extends ConsumerStatefulWidget {
  const PartyCodeChips({required this.message, super.key});

  final Message message;

  @override
  ConsumerState<PartyCodeChips> createState() => _PartyCodeChipsState();
}

class _PartyCodeChipsState extends ConsumerState<PartyCodeChips> {
  /// From the original text, so a translation cannot alter a code.
  late List<PartyCode> _codes = detectPartyCodes(widget.message.content);

  /// The code whose chip shows the check mark.
  PartyCode? _copied;
  Timer? _copiedTimer;

  @override
  void didUpdateWidget(PartyCodeChips oldWidget) {
    super.didUpdateWidget(oldWidget);
    final bool edited = oldWidget.message.content != widget.message.content;
    if (edited) {
      _codes = detectPartyCodes(widget.message.content);
    }
    if (edited || oldWidget.message.id != widget.message.id) {
      _copiedTimer?.cancel();
      _copied = null;
    }
  }

  @override
  void dispose() {
    _copiedTimer?.cancel();
    super.dispose();
  }

  Future<void> _copy(PartyCode code) async {
    final Message message = widget.message;
    final bool copied = await copyPartyCode(
      ref: ref,
      context: context,
      code: code,
    );
    if (!copied ||
        !mounted ||
        widget.message.id != message.id ||
        widget.message.content != message.content) {
      return;
    }
    _copiedTimer?.cancel();
    _copiedTimer = Timer(kPartyCodeCopiedMark, () {
      setState(() => _copied = null);
    });
    setState(() => _copied = code);
  }

  @override
  Widget build(BuildContext context) {
    if (_codes.isEmpty || !isPartyCodeEligible(widget.message)) {
      return const SizedBox.shrink();
    }
    final bool shown = ref.watch(partySettingProvider(kPartyCodeChips));
    final bool streaming = ref.watch(
      streamerModeProvider.select((StreamerModeState s) => s.enabled),
    );
    if (!shown || streaming) {
      return const SizedBox.shrink();
    }
    final bool touch = ref.watch(inputModalityProvider);
    return MessageDoubleTapExempt(
      child: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Wrap(
          spacing: 6,
          runSpacing: 4,
          children: <Widget>[
            for (final PartyCode code in _codes)
              _PartyCodeChip(
                code: code,
                copied: code == _copied,
                touch: touch,
                onCopy: () => unawaited(_copy(code)),
              ),
          ],
        ),
      ),
    );
  }
}

/// [text] kept in left-to-right order inside a right-to-left sentence. For
/// shown text only: the marks must never reach the clipboard.
String _isolated(String text) => '\u2066$text\u2069';

class _PartyCodeChip extends StatelessWidget {
  const _PartyCodeChip({
    required this.code,
    required this.copied,
    required this.touch,
    required this.onCopy,
  });

  final PartyCode code;
  final bool copied;
  final bool touch;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final FluxerColorTheme colors = context.colors;
    final BorderRadius radius = BorderRadius.circular(8);
    final String shown = _isolated(code.displayText);
    final TextStyle style = context.textStyles.label.copyWith(
      color: colors.textPrimary,
    );
    final Widget chip = FluxerTappable(
      onTap: onCopy,
      // Its own button inside the message's semantics node, not a trait of
      // the whole message.
      container: true,
      excludeChildSemantics: true,
      semanticLabel: switch (code.kind) {
        PartyCodeKind.connect =>
          code.hasPassword
              ? l10n.partyLobbyCodesCopyConnectWithPassword(code.displayText)
              : l10n.partyLobbyCodesCopyConnect(code.displayText),
        PartyCodeKind.address => l10n.partyLobbyCodesCopyAddressSemantics(
          code.displayText,
        ),
        PartyCodeKind.code => l10n.partyLobbyCodesCopyCodeSemantics(
          code.displayText,
        ),
      },
      minSize: Size(0, touch ? 44 : 28),
      focusRingRadius: radius,
      builder: (BuildContext context, Set<WidgetState> states) => DecoratedBox(
        decoration: BoxDecoration(
          color: states.contains(WidgetState.hovered)
              ? Color.alphaBlend(
                  colors.backgroundModifierHover,
                  colors.backgroundHeaderSecondary,
                )
              : colors.backgroundHeaderSecondary,
          borderRadius: radius,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              // Swapped, not animated: a check mark differs from the copy
              // icon by shape, and the chip keeps its width.
              PhosphorIcon(
                copied ? PhosphorIconsBold.check : PhosphorIconsBold.copy,
                size: 14,
                color: copied ? colors.textPrimary : colors.textSecondary,
              ),
              const SizedBox(width: 6),
              Flexible(
                // A narrow column moves the password mark to a second line, so
                // it is never what gets cut off.
                child: Wrap(
                  spacing: 4,
                  children: <Widget>[
                    Text(
                      code.kind == PartyCodeKind.connect
                          ? l10n.partyLobbyCodesCopyConnect(shown)
                          : l10n.partyLobbyCodesCopy(shown),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: style,
                    ),
                    if (code.hasPassword)
                      Text(l10n.partyLobbyCodesPasswordMark, style: style),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (touch) {
      // A tooltip would take the long press that opens the message menu.
      return chip;
    }
    return FluxerTooltip(
      // Not `message`, which would add the code to the message's own
      // screen reader label a second time.
      richMessage: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: Text(
          code.hasPassword
              ? l10n.partyLobbyCodesTooltipWithPassword(shown)
              : shown,
          textAlign: TextAlign.center,
        ),
      ),
      child: chip,
    );
  }
}
