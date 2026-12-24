import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/compact_user_area/compact_user_area_layout.dart';

const PartyUserAreaForm _full = PartyUserAreaForm.full;
const PartyUserAreaForm _compact = PartyUserAreaForm.compact;

PartyUserAreaForm _resolve(
  double height, {
  double textScale = 1,
  bool enabled = true,
  bool drawer = true,
  bool inVoice = true,
  PartyUserAreaForm previous = _full,
}) => resolvePartyUserAreaForm(
  shellHeight: height,
  textScale: textScale,
  enabled: enabled,
  drawer: drawer,
  inVoice: inVoice,
  previous: previous,
);

void main() {
  group('resolvePartyUserAreaForm', () {
    test('heights against both previous forms, at text scale 1', () {
      // height: (from full, from compact)
      final Map<double, (PartyUserAreaForm, PartyUserAreaForm)> table =
          <double, (PartyUserAreaForm, PartyUserAreaForm)>{
            380: (_compact, _compact),
            419: (_compact, _compact),
            519: (_compact, _compact),
            520: (_full, _compact),
            521: (_full, _compact),
            559: (_full, _compact),
            560: (_full, _full),
            600: (_full, _full),
            900: (_full, _full),
          };
      for (final MapEntry<double, (PartyUserAreaForm, PartyUserAreaForm)> row
          in table.entries) {
        final double height = row.key;
        expect(_resolve(height), row.value.$1, reason: '$height from full');
        expect(
          _resolve(height, previous: _compact),
          row.value.$2,
          reason: '$height from compact',
        );
      }
    });

    test('text scale divides the height, clamped to 1..2', () {
      // At 600 px: 0.8 counts as 1 (600), 1.5 gives 400, 2 and 3 give 300.
      final Map<double, PartyUserAreaForm> at600 = <double, PartyUserAreaForm>{
        0.8: _full,
        1.0: _full,
        1.5: _compact,
        2.0: _compact,
        3.0: _compact,
      };
      for (final MapEntry<double, PartyUserAreaForm> row in at600.entries) {
        expect(
          _resolve(600, textScale: row.key),
          row.value,
          reason: '${row.key}',
        );
      }
      // A broken scale never folds anything.
      expect(_resolve(420, textScale: double.nan), _full);
      expect(_resolve(420, textScale: 0), _full);
      expect(_resolve(420, textScale: -1), _full);
      expect(_resolve(420, textScale: double.infinity), _full);
    });

    test('named rows', () {
      expect(_resolve(420), _compact);
      expect(_resolve(600), _full);
      expect(_resolve(600, textScale: 1.5), _compact); // effective 400
      expect(_resolve(900, textScale: 3), _compact); // clamp: effective 450
      expect(_resolve(1200, textScale: 3), _full); // effective 600
    });

    test('off, docked or not in voice is always full', () {
      for (final double height in <double>[300, 420, 540, 900]) {
        for (final PartyUserAreaForm previous in PartyUserAreaForm.values) {
          expect(
            _resolve(height, enabled: false, previous: previous),
            _full,
            reason: 'disabled $height',
          );
          expect(
            _resolve(height, drawer: false, previous: previous),
            _full,
            reason: 'docked $height',
          );
          expect(
            _resolve(height, inVoice: false, previous: previous),
            _full,
            reason: 'idle $height',
          );
        }
      }
    });

    test('a height that is not a finite positive number is full', () {
      for (final double height in <double>[
        double.nan,
        double.infinity,
        0,
        -10,
      ]) {
        expect(_resolve(height, previous: _compact), _full, reason: '$height');
      }
    });

    test('a drag across the band flips once each way', () {
      PartyUserAreaForm form = _full;
      final List<PartyUserAreaForm> seen = <PartyUserAreaForm>[];
      for (final double height in <double>[515, 540, 565, 540, 515]) {
        form = _resolve(height, previous: form);
        seen.add(form);
      }
      expect(seen, <PartyUserAreaForm>[
        _compact,
        _compact,
        _full,
        _full,
        _compact,
      ]);
    });
  });

  group('partyCompactUserAreaRowHeight', () {
    test('44 at scale 1, taller at 2, no taller at 3', () {
      expect(partyCompactUserAreaRowHeight(1), kPartyCompactUserAreaRowHeight);
      expect(partyCompactUserAreaRowHeight(0.8), 44);
      expect(partyCompactUserAreaRowHeight(2), 52);
      expect(partyCompactUserAreaRowHeight(2), greaterThan(44));
      expect(
        partyCompactUserAreaRowHeight(3),
        partyCompactUserAreaRowHeight(2),
      );
      expect(partyCompactUserAreaRowHeight(double.nan), 44);
    });
  });

  group('partyCompactVoiceStatus', () {
    test('restoring, then connected, then connecting, then disconnected', () {
      const List<(bool, bool, bool, PartyCompactVoiceStatus)> table =
          <(bool, bool, bool, PartyCompactVoiceStatus)>[
            (true, true, false, PartyCompactVoiceStatus.restoring),
            (true, false, true, PartyCompactVoiceStatus.restoring),
            (true, false, false, PartyCompactVoiceStatus.restoring),
            (false, true, false, PartyCompactVoiceStatus.inChat),
            (false, true, true, PartyCompactVoiceStatus.inChat),
            (false, false, true, PartyCompactVoiceStatus.connecting),
            (false, false, false, PartyCompactVoiceStatus.disconnected),
          ];
      for (final (
            bool restoring,
            bool connected,
            bool connecting,
            PartyCompactVoiceStatus expected,
          )
          in table) {
        expect(
          partyCompactVoiceStatus(
            restoring: restoring,
            connected: connected,
            connecting: connecting,
          ),
          expected,
          reason: '$restoring $connected $connecting',
        );
      }
    });
  });
}
