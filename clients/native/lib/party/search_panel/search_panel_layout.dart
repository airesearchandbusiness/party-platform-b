import 'package:fluxer_app/features/chat/presentation/widgets/channel/search/channel_search_results_panel.dart';
import 'package:fluxer_app/material_ui.dart';

/// The least width the chat keeps beside the search results, just above what
/// the message box needs for its buttons. With less, the results cover the
/// chat instead of squeezing it into a sliver.
const double kPartySearchPanelMinChatWidth = 260;

/// Whether the search results cover the chat when both share [width].
bool partySearchPanelCoversChat(double width) =>
    width < kChannelSearchResultsPanelWidth + kPartySearchPanelMinChatWidth;

/// Lays out [chat] and the search results: side by side as upstream does
/// where both fit, else the results over the chat, across its whole width.
///
/// Both keep their place in the tree, so opening or closing the results and
/// resizing the window never remounts the chat (its draft and scroll
/// position stay) or the open results.
class PartySearchPanelLayout extends StatelessWidget {
  const PartySearchPanelLayout({
    required this.chat,
    required this.searchPanelBuilder,
    super.key,
  });

  final Widget chat;

  /// Builds the results, told whether they cover the chat; null while no
  /// search is open.
  final Widget Function({required bool coversChat})? searchPanelBuilder;

  @override
  Widget build(BuildContext context) {
    final Widget Function({required bool coversChat})? buildPanel =
        searchPanelBuilder;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool covers =
            buildPanel != null &&
            partySearchPanelCoversChat(constraints.maxWidth);
        return Stack(
          fit: StackFit.expand,
          children: <Widget>[
            PositionedDirectional(
              start: 0,
              top: 0,
              bottom: 0,
              end: buildPanel == null || covers
                  ? 0
                  : kChannelSearchResultsPanelWidth,
              // A covered chat takes no keys and is not read out.
              child: ExcludeFocus(
                excluding: covers,
                child: ExcludeSemantics(excluding: covers, child: chat),
              ),
            ),
            if (buildPanel != null)
              PositionedDirectional(
                top: 0,
                bottom: 0,
                end: 0,
                width: covers
                    ? constraints.maxWidth
                    : kChannelSearchResultsPanelWidth,
                child: buildPanel(coversChat: covers),
              ),
          ],
        );
      },
    );
  }
}
