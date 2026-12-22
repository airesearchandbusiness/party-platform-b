import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Opens the list of quick messages in one composer. Returns false when
/// that composer is not the one in front (covered, disabled, hidden).
typedef QuickMessagePickerOpener = bool Function();

/// Which composers can open the list, so the "Open quick messages" key
/// reaches the one on screen.
class PartyQuickMessagePickerHost {
  final Map<Object, QuickMessagePickerOpener> _openers =
      <Object, QuickMessagePickerOpener>{};

  /// Adds the composer [owner].
  void attach(Object owner, QuickMessagePickerOpener opener) {
    _openers[owner] = opener;
  }

  /// Removes the composer [owner].
  void detach(Object owner) {
    _openers.remove(owner);
  }

  /// Asks the composers, newest first, until one opens the list.
  bool open() {
    for (final QuickMessagePickerOpener opener
        in _openers.values.toList().reversed) {
      if (opener()) {
        return true;
      }
    }
    return false;
  }
}

final Provider<PartyQuickMessagePickerHost>
partyQuickMessagePickerHostProvider = Provider<PartyQuickMessagePickerHost>(
  (Ref ref) => PartyQuickMessagePickerHost(),
  name: 'partyQuickMessagePickerHostProvider',
);
