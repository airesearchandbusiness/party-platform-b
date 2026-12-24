import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Tells the channel header that the search changed outside its field.
///
/// The header's search field owns its text and never reads it back. While
/// the results cover a call page the player types in the results' own field,
/// and Close search on covering results closes a search the header started.
/// Each step here makes the header catch up with `channelHeaderSearchProvider`:
/// its field takes over the text, or, when no search is left, empties and
/// folds away. The wide layout never announces anything, so there the header
/// works exactly as upstream's.
class PartySearchSync extends Notifier<int> {
  @override
  int build() => 0;

  void announce() => state++;
}

final partySearchSyncProvider = NotifierProvider<PartySearchSync, int>(
  PartySearchSync.new,
);
