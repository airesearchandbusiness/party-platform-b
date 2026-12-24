import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart'
    show isMobileLayout;
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words.dart';
import 'package:fluxer_app/party/highlight_words/highlight_words_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/settings/party_settings_entry.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

String _title(FluxerLocalizations l10n, String productName) =>
    l10n.partyHighlightWordsTitle;
String _description(FluxerLocalizations l10n, String productName) =>
    l10n.partyHighlightWordsDescription;
String _keywordTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyHighlightWordsSearchKeyword;
String _nicknameTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyHighlightWordsSearchNickname;
String _clanTagTerm(FluxerLocalizations l10n, String productName) =>
    l10n.partyHighlightWordsSearchClanTag;

/// The text shown for [rejection] under the field, or null when nothing
/// should be said (an empty field).
String? highlightWordRejectionText(
  FluxerLocalizations l10n,
  HighlightWordRejection rejection,
) => switch (rejection) {
  HighlightWordRejection.empty => null,
  HighlightWordRejection.tooShort => l10n.partyHighlightWordsErrorTooShort(
    kHighlightWordMinLength,
  ),
  HighlightWordRejection.tooLong => l10n.partyHighlightWordsErrorTooLong(
    kHighlightWordMaxLength,
  ),
  HighlightWordRejection.duplicate => l10n.partyHighlightWordsErrorDuplicate,
  HighlightWordRejection.listFull => l10n.partyHighlightWordsErrorFull(
    kHighlightWordsMax,
  ),
  HighlightWordRejection.unmatchable =>
    l10n.partyHighlightWordsErrorUnmatchable,
};

/// The rows of the Highlight words section.
List<Widget> highlightWordsSettingsRows(BuildContext context, WidgetRef ref) =>
    const <Widget>[HighlightWordsEditor()];

/// Adds and removes highlight words: a field with an Add button (Enter
/// adds too), the words as removable chips, an inline reason when a word is
/// turned down, a count, and what the list does and does not do.
class HighlightWordsEditor extends ConsumerStatefulWidget {
  const HighlightWordsEditor({super.key});

  @override
  ConsumerState<HighlightWordsEditor> createState() =>
      _HighlightWordsEditorState();
}

class _HighlightWordsEditorState extends ConsumerState<HighlightWordsEditor> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  HighlightWordRejection? _rejection;

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _write(List<String> words) =>
      ref.read(partySettingProvider(kHighlightWords).notifier).set(words);

  void _add() {
    final List<String> words = ref.read(highlightWordsProvider);
    final HighlightWordEdit edit = normalizeHighlightWordInput(
      _controller.text,
      words,
    );
    if (edit.word case final String word) {
      _write(<String>[...words, word]);
      _controller.clear();
      setState(() => _rejection = null);
    } else {
      setState(() => _rejection = edit.rejection);
    }
    // Keep the field focused so several words can be typed in a row.
    _focusNode.requestFocus();
  }

  void _remove(String word) {
    final List<String> words = ref.read(highlightWordsProvider);
    _write(<String>[
      for (final String other in words)
        if (other != word) other,
    ]);
    setState(() => _rejection = null);
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<String> words = ref.watch(highlightWordsProvider);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    final String? error = _rejection == null
        ? null
        : highlightWordRejectionText(l10n, _rejection!);
    final TextStyle noteStyle = textStyles.bodySmall.copyWith(
      color: colors.textPrimaryMuted,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          words.isEmpty
              ? l10n.partyHighlightWordsNone
              : l10n.partyHighlightWordsCount(words.length, kHighlightWordsMax),
          style: textStyles.label.copyWith(
            color: colors.textSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: layout.s2),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: FluxerInput(
                controller: _controller,
                focusNode: _focusNode,
                hint: l10n.partyHighlightWordsAddHint,
                textInputAction: TextInputAction.done,
                autocorrect: false,
                enableSuggestions: false,
                onChanged: (_) {
                  if (_rejection != null) {
                    setState(() => _rejection = null);
                  }
                },
                onSubmitted: (_) => _add(),
              ),
            ),
            SizedBox(width: layout.s2),
            FluxerButton.secondary(
              label: l10n.partyHighlightWordsAdd,
              fitContent: true,
              onPressed: _add,
            ),
          ],
        ),
        // Announced by screen readers when it appears or changes.
        Semantics(
          liveRegion: true,
          child: error == null
              ? const SizedBox.shrink()
              : Padding(
                  padding: EdgeInsets.only(top: layout.s1),
                  child: Text(
                    error,
                    style: textStyles.bodySmall.copyWith(
                      color: colors.textDanger,
                    ),
                  ),
                ),
        ),
        if (words.isNotEmpty) ...<Widget>[
          SizedBox(height: layout.s3),
          Wrap(
            spacing: layout.s2,
            runSpacing: layout.s2,
            children: <Widget>[
              for (final String word in words)
                _HighlightWordChip(
                  word: word,
                  removeLabel: l10n.partyHighlightWordsRemove(word),
                  onRemove: () => _remove(word),
                ),
            ],
          ),
        ],
        SizedBox(height: layout.s3),
        Text(l10n.partyHighlightWordsMatchingNote, style: noteStyle),
        SizedBox(height: layout.s1),
        Text(l10n.partyHighlightWordsPrivacy(productName), style: noteStyle),
      ],
    );
  }
}

/// One word with its remove button. The button is focusable, has a tooltip
/// and tells screen readers which word it removes.
class _HighlightWordChip extends StatelessWidget {
  const _HighlightWordChip({
    required this.word,
    required this.removeLabel,
    required this.onRemove,
  });

  final String word;
  final String removeLabel;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    // A bigger target where it is pressed with a finger.
    final double extent = isMobileLayout(context) ? 40 : 28;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.backgroundModifierHover,
        border: Border.all(color: colors.backgroundModifierAccent),
        borderRadius: BorderRadius.circular(extent / 2),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.only(start: layout.s3, end: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              word,
              style: context.textStyles.bodyMedium.copyWith(
                color: colors.textPrimary,
              ),
            ),
            SizedBox(width: layout.s1),
            // One node per button that says which word it removes; the
            // tooltip and the button would otherwise both add the label and
            // merge into the chip.
            Semantics(
              container: true,
              excludeSemantics: true,
              button: true,
              label: removeLabel,
              onTap: onRemove,
              child: FluxerButton.desktop(
                icon: PhosphorIconsBold.x,
                semanticLabel: removeLabel,
                showTooltip: true,
                circle: true,
                extent: extent,
                iconSize: 14,
                onPressed: onRemove,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The Highlight words section of the Gaming settings page, on every
/// platform: on a phone the list still drives the row highlight, mention
/// jumping, sounds and speech while Party is in front.
const PartySettingsEntry kHighlightWordsSettingsEntry = PartySettingsEntry(
  id: 'party-highlight-words',
  title: _title,
  description: _description,
  searchTerms: <PartySettingsText>[_keywordTerm, _nicknameTerm, _clanTagTerm],
  settings: <PartySetting<Object?>>[kHighlightWords],
  builder: highlightWordsSettingsRows,
);
