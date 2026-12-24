import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/compact_header/compact_header_fold.dart';

typedef _Id = PartyHeaderActionId;

const double _button = 32;
const double _gap = 8;
const double _searchWidth = 244;

PartyHeaderSlotSpec _icon(_Id id, {double width = _button}) =>
    PartyHeaderSlotSpec(id: id, width: width, foldable: id != _Id.update);

/// A guild text channel: notifications, threads (one icon), pins,
/// favourite, members, search, update (none pending) and inbox.
final List<PartyHeaderSlotSpec> _guildText = <PartyHeaderSlotSpec>[
  _icon(_Id.notifications),
  _icon(_Id.threads),
  _icon(_Id.pins),
  _icon(_Id.favorite),
  _icon(_Id.members),
  _icon(_Id.search, width: _searchWidth),
  _icon(_Id.update, width: 0),
  _icon(_Id.inbox),
];

/// A 1:1 DM: call buttons, pins, create group, favourite, search, update,
/// inbox.
final List<PartyHeaderSlotSpec> _dm = <PartyHeaderSlotSpec>[
  _icon(_Id.dmVoiceCall),
  _icon(_Id.dmVideoCall),
  _icon(_Id.pins),
  _icon(_Id.createGroupDm),
  _icon(_Id.favorite),
  _icon(_Id.search, width: _searchWidth),
  _icon(_Id.update, width: 0),
  _icon(_Id.inbox),
];

PartyHeaderFold _fold(
  List<PartyHeaderSlotSpec> slots, {
  required double rowWidth,
  double leadingWidth = 16,
  double textScale = 1,
  double gap = _gap,
}) => partyHeaderFold(
  slots: slots,
  rowWidth: rowWidth,
  leadingWidth: leadingWidth,
  textScale: textScale,
  gap: gap,
  buttonWidth: _button,
);

void main() {
  test('every action has a priority', () {
    for (final _Id id in _Id.values) {
      expect(kPartyHeaderActionPriority, contains(id));
      expect(partyHeaderActionPriority(id), isA<int>());
    }
    expect(kPartyHeaderActionPriority.values.toSet(), hasLength(13));
    expect(partyHeaderActionPriority(_Id.dmVoiceCall), 0);
    expect(partyHeaderActionPriority(_Id.createGroupDm), 12);
  });

  test('natural width counts a gap between every child', () {
    expect(partyHeaderNaturalWidth(const <PartyHeaderSlotSpec>[], _gap), 0);
    expect(
      partyHeaderNaturalWidth(<PartyHeaderSlotSpec>[_icon(_Id.pins)], 8),
      32,
    );
    // 6 icons + search + a 0 px update = 436 px plus 7 gaps.
    expect(partyHeaderNaturalWidth(_guildText, _gap), 6 * 32 + 244 + 7 * 8);
  });

  test('the name keeps 96 px, scaled with text up to 1.5x', () {
    expect(partyHeaderMinTitleWidth(1), 96);
    expect(partyHeaderMinTitleWidth(1.25), 120);
    expect(partyHeaderMinTitleWidth(1.5), 144);
    expect(partyHeaderMinTitleWidth(3), 144);
    expect(partyHeaderMinTitleWidth(0.8), 96);
  });

  group('identity', () {
    for (final double scale in <double>[1, 1.5]) {
      test('a 720 px row changes nothing at ${scale}x', () {
        final PartyHeaderFold fold = _fold(
          _guildText,
          rowWidth: 720,
          textScale: scale,
        );
        expect(fold, PartyHeaderFold.none);
        expect(fold.active, isFalse);
      });
    }
  });

  test('560 px collapses only the search field', () {
    // natural 492 > 560 - 16 - 96 = 448; collapsed 280 fits.
    final PartyHeaderFold fold = _fold(_guildText, rowWidth: 560);
    expect(fold.searchCollapsed, isTrue);
    expect(fold.folded, isEmpty);
    expect(fold.active, isTrue);
    expect(fold.inlineWidth, 492 - 244 + 32);
  });

  test('480 px only collapses search at 1.0x', () {
    // budget 368: collapsed 280 fits, so search alone.
    expect(
      _fold(_guildText, rowWidth: 480),
      const PartyHeaderFold(searchCollapsed: true, inlineWidth: 280),
    );
  });

  test(
    '480 px at 1.5x collapses search; 420 px folds threads and favourite',
    () {
      // budget 480 - 16 - 144 = 320 >= 280: still only search.
      expect(_fold(_guildText, rowWidth: 480, textScale: 1.5).folded, isEmpty);
      // 420 px: budget 260 < 280: favourite folds, but the More button it
      // adds costs as much as it saves, so threads folds too.
      final PartyHeaderFold fold = _fold(
        _guildText,
        rowWidth: 420,
        textScale: 1.5,
      );
      expect(fold.folded, <_Id>[_Id.threads, _Id.favorite]);
      expect(fold.inlineWidth, 240);
    },
  );

  test('400 px folds several buttons (1.0x and 1.5x)', () {
    // budget 288 at 1.0x: 280 fits after collapsing search.
    expect(_fold(_guildText, rowWidth: 400).folded, isEmpty);
    // 360 px: budget 248: favourite (+More, net 0), threads (-40) -> 240.
    final PartyHeaderFold small = _fold(_guildText, rowWidth: 360);
    expect(small.folded, <_Id>[_Id.threads, _Id.favorite]);
    expect(small.inlineWidth, 240);
    // 1.5x at 400 px: budget 240: same two folds.
    final PartyHeaderFold scaled = _fold(
      _guildText,
      rowWidth: 400,
      textScale: 1.5,
    );
    expect(scaled.folded, <_Id>[_Id.threads, _Id.favorite]);
    expect(scaled.inlineWidth, 240);
  });

  test('the More button is counted once', () {
    // Folding three buttons: 280 + 40 (More) - 3 * 40 = 200.
    final PartyHeaderFold fold = _fold(_guildText, rowWidth: 312);
    expect(fold.folded, hasLength(3));
    expect(fold.inlineWidth, 200);
  });

  test('zero-width slots cost a gap and never fold', () {
    final List<PartyHeaderSlotSpec> slots = <PartyHeaderSlotSpec>[
      _icon(_Id.threads, width: 0),
      _icon(_Id.pins),
      _icon(_Id.members),
    ];
    expect(partyHeaderNaturalWidth(slots, _gap), 0 + 32 + 32 + 2 * 8);
    final PartyHeaderFold fold = _fold(slots, rowWidth: 0);
    expect(fold.folded, isNot(contains(_Id.threads)));
    expect(fold.folded, <_Id>[_Id.pins, _Id.members]);
  });

  test('update never folds, even with a width', () {
    final List<PartyHeaderSlotSpec> slots = <PartyHeaderSlotSpec>[
      _icon(_Id.update),
      _icon(_Id.inbox),
      // A mistaken foldable flag on update is ignored as well.
      const PartyHeaderSlotSpec(id: _Id.update, width: 32),
    ];
    expect(_fold(slots, rowWidth: 0).folded, <_Id>[_Id.inbox]);
  });

  test('DM call buttons are kept longest', () {
    final PartyHeaderFold fold = _fold(_dm, rowWidth: 240);
    expect(fold.folded, isNot(contains(_Id.dmVoiceCall)));
    expect(fold.folded, isNot(contains(_Id.dmVideoCall)));
    expect(fold.folded.first, _Id.pins);
    final PartyHeaderFold tiny = _fold(_dm, rowWidth: 0);
    expect(tiny.folded, contains(_Id.dmVoiceCall));
    expect(tiny.folded, contains(_Id.dmVideoCall));
  });

  test('a back button in leadingWidth narrows the budget', () {
    expect(_fold(_guildText, rowWidth: 400).folded, isEmpty);
    expect(_fold(_guildText, rowWidth: 400, leadingWidth: 48).folded, <_Id>[
      _Id.threads,
      _Id.favorite,
    ]);
  });

  test('text scale is clamped to 1.0 .. 1.5', () {
    expect(
      _fold(_guildText, rowWidth: 400, textScale: 3),
      _fold(_guildText, rowWidth: 400, textScale: 1.5),
    );
    expect(
      _fold(_guildText, rowWidth: 400, textScale: 0.5),
      _fold(_guildText, rowWidth: 400),
    );
  });

  test('unfoldable slots alone overflow without throwing', () {
    final List<PartyHeaderSlotSpec> slots = <PartyHeaderSlotSpec>[
      _icon(_Id.update),
      _icon(_Id.update),
    ];
    final PartyHeaderFold fold = _fold(slots, rowWidth: 50);
    expect(fold.folded, isEmpty);
    expect(fold.searchCollapsed, isFalse);
    expect(fold.active, isFalse);
  });

  test('NaN or negative row width counts as 0', () {
    final PartyHeaderFold zero = _fold(_guildText, rowWidth: 0);
    expect(_fold(_guildText, rowWidth: double.nan), zero);
    expect(_fold(_guildText, rowWidth: -20), zero);
    expect(zero.searchCollapsed, isTrue);
    expect(zero.folded, <_Id>[
      _Id.notifications,
      _Id.threads,
      _Id.pins,
      _Id.favorite,
      _Id.members,
      _Id.search,
      _Id.inbox,
    ]);
    expect(zero.inlineWidth, 32 + 8);
  });

  test('folded output is in toolbar order', () {
    final PartyHeaderFold fold = _fold(_guildText, rowWidth: 250);
    final List<int> indexes = <int>[
      for (final _Id id in fold.folded)
        _guildText.indexWhere((PartyHeaderSlotSpec s) => s.id == id),
    ];
    expect(indexes, orderedEquals(<int>[...indexes]..sort()));
    expect(fold.folded.length, greaterThan(1));
  });

  test('the search threshold agrees with rule (a) at its boundary', () {
    for (final double scale in <double>[1, 1.5]) {
      for (final double leading in <double>[16, 48]) {
        final double edge = partyHeaderSearchInlineMinRowWidth(
          slots: _guildText,
          leadingWidth: leading,
          textScale: scale,
          gap: _gap,
        );
        expect(
          _fold(
            _guildText,
            rowWidth: edge + 0.5,
            leadingWidth: leading,
            textScale: scale,
          ).active,
          isFalse,
        );
        expect(
          _fold(
            _guildText,
            rowWidth: edge - 0.5,
            leadingWidth: leading,
            textScale: scale,
          ).searchCollapsed,
          isTrue,
        );
      }
    }
  });

  test('works with no gap', () {
    // natural 436; budget 400 - 16 - 96 = 288: collapsing search -> 224.
    final PartyHeaderFold fold = _fold(_guildText, rowWidth: 400, gap: 0);
    expect(
      fold,
      const PartyHeaderFold(searchCollapsed: true, inlineWidth: 224),
    );
    // 300 px: budget 188: favourite (+32 -32), threads -> 192, notif -> 160.
    final PartyHeaderFold small = _fold(_guildText, rowWidth: 300, gap: 0);
    expect(small.folded, <_Id>[_Id.notifications, _Id.threads, _Id.favorite]);
    expect(small.inlineWidth, 160);
  });
}
