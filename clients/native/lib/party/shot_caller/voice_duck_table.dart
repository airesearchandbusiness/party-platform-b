import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The lowest gain the table accepts. Nobody is ever silenced by it.
const double kMinVoiceDuckGain = 0.05;

/// How loud each person plays right now on top of their own volume.
///
/// The one place a lowered volume exists besides the live tracks of this
/// process. Nothing is written to disk and no saved volume is touched, so
/// after a crash or a kill everyone simply starts at their own volume: there
/// is nothing to repair and nothing to migrate.
///
/// A plain object rather than a notifier, so the binding can reset it while
/// it is being disposed, where no `ref` may be used.
final class PartyVoiceDuckTable {
  double _gain = 1;
  Set<String> _exemptUserIds = const <String>{};

  /// The gain for everyone who is not exempt; 1 leaves them alone.
  double get gain => _gain;

  /// People who always play at their own volume: the shot callers.
  Set<String> get exemptUserIds => _exemptUserIds;

  /// Sets the gain, limited to [kMinVoiceDuckGain]..1 (1 when it is not a
  /// finite number), and who is exempt.
  void set({required double gain, required Set<String> exemptUserIds}) {
    _gain = gain.isFinite ? gain.clamp(kMinVoiceDuckGain, 1.0) : 1;
    _exemptUserIds = Set<String>.unmodifiable(exemptUserIds);
  }

  /// Everyone back to their own volume.
  void reset() {
    _gain = 1;
    _exemptUserIds = const <String>{};
  }

  /// What to multiply [userId]'s track volume with; exactly 1 for no change.
  double gainFor(String userId) =>
      _gain == 1 || _exemptUserIds.contains(userId) ? 1 : _gain;
}

/// The table the voice session reads and the shot caller binding writes.
///
/// Depends on nothing: the session reads it, and the binding depends on the
/// session, so any dependency here would make a cycle.
final Provider<PartyVoiceDuckTable> partyVoiceDuckTableProvider =
    Provider<PartyVoiceDuckTable>(
      (Ref ref) => PartyVoiceDuckTable(),
      name: 'partyVoiceDuckTableProvider',
    );
