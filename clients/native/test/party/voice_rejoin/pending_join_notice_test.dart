import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/voice_rejoin/pending_join_notice.dart';
import 'package:fluxer_app/party/voice_rejoin/pending_voice_join.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_slot.dart';

import '../../helpers/test_l10n.dart';
import 'support/rejoin_fakes.dart';

ProviderContainer _container() {
  final ProviderContainer container = ProviderContainer(
    overrides: <Override>[appLocalizationsProvider.overrideWithValue(testL10n)],
  );
  addTearDown(container.dispose);
  container.listen<void>(partyPendingJoinNoticeProvider, (_, _) {});
  return container;
}

List<ToastEntry> _visible(ProviderContainer container) => container
    .read(toastProvider)
    .where((ToastEntry entry) => entry.isVisible)
    .toList();

void main() {
  test('is a shell binding', () {
    expect(partyShellBindings, contains(partyPendingJoinNoticeProvider));
  });

  test('a waiting join shows "Joining #channel when connected…" with Cancel '
      'where no rejoin slot is on screen', () {
    final ProviderContainer container = _container();
    container
        .read(partyPendingVoiceJoinProvider.notifier)
        .begin(channelId: kTestChannelId, channelName: kTestChannelName);

    final List<ToastEntry> toasts = _visible(container);
    expect(toasts, hasLength(1));
    expect(
      toasts.single.toast.message,
      testL10n.partyVoiceJoinPendingLabel(kTestChannelName),
    );
    expect(toasts.single.toast.displayDuration, const Duration(seconds: 30));
    expect(toasts.single.toast.action?.label, testL10n.cancel);

    toasts.single.toast.action!.onPressed();
    expect(container.read(partyPendingVoiceJoinProvider), isNull);
    expect(_visible(container), isEmpty);
  });

  test('a direct call gets the generic label', () {
    final ProviderContainer container = _container();
    container
        .read(partyPendingVoiceJoinProvider.notifier)
        .begin(channelId: 'dm-1');
    expect(
      _visible(container).single.toast.message,
      testL10n.partyVoiceJoinPendingLabelNoChannel,
    );
  });

  test('goes away once connected or finished', () {
    final ProviderContainer container = _container();
    final PendingVoiceJoinNotifier pending = container.read(
      partyPendingVoiceJoinProvider.notifier,
    );
    final int generation = pending
        .begin(channelId: kTestChannelId, channelName: kTestChannelName)
        .generation;
    expect(_visible(container), hasLength(1));

    pending.markConnecting(generation);
    expect(_visible(container), isEmpty);
    pending.finish(generation);
    expect(_visible(container), isEmpty);
  });

  test('a newer join replaces the notice', () {
    final ProviderContainer container = _container();
    final PendingVoiceJoinNotifier pending =
        container.read(partyPendingVoiceJoinProvider.notifier)
          ..begin(channelId: kTestChannelId, channelName: kTestChannelName)
          ..begin(channelId: 'vc-duo', channelName: 'duo');
    // The toast host swaps notices after one animation; the old one is
    // already on its way out.
    expect(
      _visible(container).map((ToastEntry e) => e.toast.message),
      isNot(contains(testL10n.partyVoiceJoinPendingLabel(kTestChannelName))),
    );
    pending.cancel();
  });

  test('a waiting join that can no longer be cancelled ignores Cancel', () {
    final ProviderContainer container = _container();
    final PendingVoiceJoinNotifier pending = container.read(
      partyPendingVoiceJoinProvider.notifier,
    );
    final int generation = pending
        .begin(channelId: kTestChannelId, channelName: kTestChannelName)
        .generation;
    pending
      ..markConnecting(generation)
      ..cancel();
    expect(container.read(partyPendingVoiceJoinProvider)?.connecting, true);
    pending.finish(generation);
    expect(container.read(partyPendingVoiceJoinProvider), isNull);
  });

  test('the presence counter starts with no slot on screen', () {
    final ProviderContainer container = _container();
    expect(container.read(partyRejoinSlotPresenceProvider).isShown, false);
  });
}
