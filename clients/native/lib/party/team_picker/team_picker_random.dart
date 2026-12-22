import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Returns a whole number from 0 up to, not including, [maxExclusive], each
/// equally likely.
typedef TeamPickerRandom = int Function(int maxExclusive);

/// The operating system's secure random source, opened at the first draw. It
/// throws [UnsupportedError] where there is none; callers report that and
/// never fall back to a guessable source.
final Provider<TeamPickerRandom> teamPickerRandomProvider =
    Provider<TeamPickerRandom>((Ref ref) {
      late final Random source = Random.secure();
      return (int maxExclusive) => source.nextInt(maxExclusive);
    }, name: 'teamPickerRandom');

/// A shuffled copy of [items] (Fisher-Yates): every order is equally likely.
List<T> shuffled<T>(List<T> items, TeamPickerRandom random) {
  final List<T> out = List<T>.of(items);
  for (int i = out.length - 1; i > 0; i--) {
    final int j = random(i + 1);
    final T moved = out[i];
    out[i] = out[j];
    out[j] = moved;
  }
  return out;
}
