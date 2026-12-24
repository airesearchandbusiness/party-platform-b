import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/lobby_codes/party_code.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_copy.dart';
import 'package:fluxer_app/party/lobby_codes/party_code_detector.dart';

import '../../helpers/pump_fluxer_app.dart';
import '../../helpers/test_l10n.dart';
import 'support/party_code_fakes.dart';

PartyCode _detect(String content) => detectPartyCodes(content).single;

final PartyCode _lobby = _detect('lobby code ABX-291');
final PartyCode _server = _detect('203.0.113.5:27015');
final PartyCode _connect = _detect('connect 203.0.113.5:27015; password scrim');

void main() {
  test('the toast names what was copied, never the password', () {
    String toast(PartyCode code, {bool age = false, bool streamer = false}) =>
        partyCodeToast(
          l10n: testL10n,
          code: code,
          streamerMode: streamer,
          now: kNow,
          postedAt: age ? kNow.subtract(const Duration(minutes: 3)) : null,
        );
    expect(toast(_lobby), 'Copied ABX-291');
    expect(toast(_lobby, age: true), 'Copied ABX-291, posted 3 minutes ago');
    expect(toast(_server), 'Copied 203.0.113.5:27015');
    expect(
      toast(_server, age: true),
      'Copied 203.0.113.5:27015, posted 3 minutes ago',
    );
    expect(toast(_connect), 'Copied the connect command for 203.0.113.5:27015');
    expect(
      toast(_connect, age: true),
      'Copied the connect command for 203.0.113.5:27015, '
      'posted 3 minutes ago',
    );
    for (final PartyCode code in <PartyCode>[_lobby, _server, _connect]) {
      for (final bool age in <bool>[false, true]) {
        expect(
          toast(code, age: age, streamer: true),
          age ? 'Code copied, posted 3 minutes ago' : 'Code copied',
        );
        expect(toast(code, age: age), isNot(contains('scrim')));
      }
    }
  });

  group('copyPartyCode', () {
    late FakeClipboard clipboard;
    late FakeStreamerMode streamer;
    late ProviderContainer container;
    late WidgetRef ref;
    late BuildContext context;

    setUp(() {
      clipboard = FakeClipboard();
      streamer = FakeStreamerMode();
      talker.cleanHistory();
    });

    Future<void> pump(WidgetTester tester, {bool gone = false}) async {
      await tester.pumpWidget(
        pumpFluxerApp(
          overrides: [
            ...copyOverrides(clipboard),
            streamerModeProvider.overrideWith(() => streamer),
            currentUserIdProvider.overrideWith(CurrentUserId.new),
          ],
          child: gone
              ? const SizedBox.shrink()
              : Consumer(
                  builder: (BuildContext c, WidgetRef r, Widget? _) {
                    context = c;
                    ref = r;
                    return const SizedBox.shrink();
                  },
                ),
        ),
      );
      container = ProviderScope.containerOf(
        tester.element(find.byType(MaterialApp)),
      );
    }

    Future<bool> copy(PartyCode code) =>
        copyPartyCode(ref: ref, context: context, code: code);

    List<(String, FluxerToastVariant)> toasts() =>
        <(String, FluxerToastVariant)>[
          for (final ToastEntry entry in container.read(toastProvider))
            (entry.toast.message, entry.toast.variant),
        ];

    Future<void> finish(WidgetTester tester) async {
      await tester.pump(const Duration(seconds: 6));
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpWidget(const SizedBox.shrink());
    }

    testWidgets('writes exactly the code and says so', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      expect(await copy(_connect), isTrue);
      expect(clipboard.writes, <String>[
        'connect 203.0.113.5:27015; password scrim',
      ]);
      expect(toasts(), <(String, FluxerToastVariant)>[
        (
          'Copied the connect command for 203.0.113.5:27015',
          FluxerToastVariant.success,
        ),
      ]);
      await finish(tester);
    });

    testWidgets('a clipboard that is busy: says so, logs nothing sensitive', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      clipboard.onWrite = (String text) =>
          throw PlatformException(code: 'busy', message: text);
      expect(await copy(_connect), isFalse);
      expect(toasts(), <(String, FluxerToastVariant)>[
        ("Couldn't copy. Try again.", FluxerToastVariant.danger),
      ]);
      final String log = talker.history
          .map((data) => data.generateTextMessage())
          .join('\n');
      expect(log, contains('connect failed: PlatformException'));
      expect(log, isNot(contains('scrim')));
      expect(log, isNot(contains('203.0.113.5')));
      await finish(tester);
    });

    testWidgets('of two overlapping copies only the newer one reports', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      final Completer<void> slow = Completer<void>();
      clipboard.onWrite = (String text) =>
          text == 'ABX-291' ? slow.future : Future<void>.value();
      final Future<bool> first = copy(_lobby);
      expect(await copy(_server), isTrue);
      slow.complete();
      expect(await first, isFalse);
      await tester.pump(const Duration(seconds: 1));
      expect(toasts().single.$1, 'Copied 203.0.113.5:27015');
      await finish(tester);
    });

    testWidgets('nothing is said to another account', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      clipboard.onWrite = (_) async =>
          container.read(currentUserIdProvider.notifier).set('other');
      await copy(_lobby);
      expect(toasts(), isEmpty);
      await finish(tester);
    });

    testWidgets('a row that is gone meanwhile is not touched', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      final Completer<void> slow = Completer<void>();
      clipboard.onWrite = (_) => slow.future;
      final Future<bool> copying = copy(_lobby);
      await pump(tester, gone: true);
      slow.complete();
      expect(await copying, isTrue);
      expect(toasts(), isEmpty);
      await finish(tester);
    });

    testWidgets('streamer mode that starts meanwhile hides the code', (
      WidgetTester tester,
    ) async {
      await pump(tester);
      container.read(streamerModeProvider);
      clipboard.onWrite = (_) async => streamer.setOn(value: true);
      expect(await copy(_lobby), isTrue);
      expect(toasts().single.$1, 'Code copied');
      await finish(tester);
    });
  });
}
