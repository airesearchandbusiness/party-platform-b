import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/quick_switcher/domain/quick_switcher_types.dart';
import 'package:fluxer_app/party/quick_switcher/quick_switcher_keys.dart';

const QuickSwitcherVoiceChannelResult _voice = QuickSwitcherVoiceChannelResult(
  title: 'Squad',
  channelId: 'vc',
  guildId: 'g',
);
const QuickSwitcherTextChannelResult _text = QuickSwitcherTextChannelResult(
  title: 'general',
  channelId: 't',
  guildId: 'g',
);
const QuickSwitcherUserResult _user = QuickSwitcherUserResult(
  title: 'Monty',
  userId: 'u',
);
const QuickSwitcherHeaderResult _header = QuickSwitcherHeaderResult(
  title: 'Voice',
);

typedef _Case = ({
  String name,
  LogicalKeyboardKey key,
  bool repeat,
  bool ctrl,
  bool shift,
  bool alt,
  bool meta,
  QuickSwitcherResult? selected,
  bool inChannel,
  PartySwitcherKeyAction expected,
});

_Case _c(
  String name,
  PartySwitcherKeyAction expected, {
  LogicalKeyboardKey key = LogicalKeyboardKey.enter,
  bool repeat = false,
  bool ctrl = true,
  bool shift = false,
  bool alt = false,
  bool meta = false,
  QuickSwitcherResult? selected = _voice,
  bool inChannel = false,
}) => (
  name: name,
  key: key,
  repeat: repeat,
  ctrl: ctrl,
  shift: shift,
  alt: alt,
  meta: meta,
  selected: selected,
  inChannel: inChannel,
  expected: expected,
);

void main() {
  final List<_Case> cases = <_Case>[
    _c('Ctrl+Enter on voice joins', PartySwitcherKeyAction.joinVoice),
    _c(
      'Ctrl+numpad Enter on voice joins',
      PartySwitcherKeyAction.joinVoice,
      key: LogicalKeyboardKey.numpadEnter,
    ),
    _c('plain Enter is upstream', PartySwitcherKeyAction.none, ctrl: false),
    _c('Ctrl+Shift+Enter', PartySwitcherKeyAction.none, shift: true),
    _c('Ctrl+Alt+Enter (AltGr)', PartySwitcherKeyAction.none, alt: true),
    _c('Ctrl+Meta+Enter', PartySwitcherKeyAction.none, meta: true),
    _c(
      'Ctrl+K is not Party',
      PartySwitcherKeyAction.none,
      key: LogicalKeyboardKey.keyK,
    ),
    _c('Ctrl+Enter on text', PartySwitcherKeyAction.none, selected: _text),
    _c('Ctrl+Enter on a user', PartySwitcherKeyAction.none, selected: _user),
    _c(
      'Ctrl+Enter on a header',
      PartySwitcherKeyAction.none,
      selected: _header,
    ),
    _c(
      'Ctrl+Enter with nothing selected',
      PartySwitcherKeyAction.none,
      selected: null,
    ),
    _c(
      'already in that channel opens it',
      PartySwitcherKeyAction.openOnly,
      inChannel: true,
    ),
    _c(
      'a held chord is swallowed',
      PartySwitcherKeyAction.swallow,
      repeat: true,
    ),
    _c(
      'a held chord in the channel is swallowed too',
      PartySwitcherKeyAction.swallow,
      repeat: true,
      inChannel: true,
    ),
    _c(
      'a repeat of plain Enter is upstream',
      PartySwitcherKeyAction.none,
      repeat: true,
      ctrl: false,
    ),
  ];
  for (final _Case c in cases) {
    test(c.name, () {
      expect(
        partySwitcherKeyAction(
          key: c.key,
          isRepeat: c.repeat,
          ctrl: c.ctrl,
          shift: c.shift,
          alt: c.alt,
          meta: c.meta,
          selected: c.selected,
          inThatVoiceChannel: c.inChannel,
        ),
        c.expected,
      );
    });
  }
}
