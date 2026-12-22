import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/party/quick_messages/quick_message_destination.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_account_user_id.dart';
import 'support/quick_message_fakes.dart';

const PinnedQuickMessageChannel _raid = PinnedQuickMessageChannel(
  channelId: 'raid',
  guildId: 'guild',
  name: 'raid',
  guildName: 'Raid Squad',
);

QuickMessageDestination _resolve(
  QuickMessageDestinationMode mode, {
  PinnedQuickMessageChannel? pinned,
  bool connected = true,
  String? channelId = 'voice',
  String? guildId = 'guild',
}) => resolveQuickMessageDestination(
  mode: mode,
  pinned: pinned,
  callConnected: connected,
  callChannelId: channelId,
  callGuildId: guildId,
);

void main() {
  test('nothing is chosen by default', () {
    expect(
      kQuickMessageDestinationMode.defaultValue,
      QuickMessageDestinationMode.none,
    );
    expect(
      _resolve(QuickMessageDestinationMode.none, pinned: _raid),
      isA<QuickMessageDestinationNotChosen>(),
    );
  });

  group('the chat of the call', () {
    const QuickMessageDestinationMode mode =
        QuickMessageDestinationMode.currentCall;

    test('of a guild channel and of a DM', () {
      expect(
        _resolve(mode),
        const QuickMessageDestinationReady(
          channelId: 'voice',
          guildId: 'guild',
        ),
      );
      expect(
        _resolve(mode, channelId: 'dm', guildId: ''),
        const QuickMessageDestinationReady(channelId: 'dm'),
      );
    });

    test('counts only once connected', () {
      for (final QuickMessageDestination destination
          in <QuickMessageDestination>[
            _resolve(mode, connected: false),
            _resolve(mode, channelId: null),
            _resolve(mode, channelId: ''),
          ]) {
        expect(destination, isA<QuickMessageDestinationNotInCall>());
      }
    });

    test('never falls back to the picked channel', () {
      expect(
        _resolve(mode, connected: false, pinned: _raid),
        isA<QuickMessageDestinationNotInCall>(),
      );
    });
  });

  test('a picked channel is used in and out of a call', () {
    expect(
      _resolve(
        QuickMessageDestinationMode.pinnedChannel,
        pinned: _raid,
        connected: false,
      ),
      const QuickMessageDestinationReady(channelId: 'raid', guildId: 'guild'),
    );
    expect(
      _resolve(QuickMessageDestinationMode.pinnedChannel),
      isA<QuickMessageDestinationNotChosen>(),
    );
  });

  test('a malformed record reads as no channel', () {
    for (final Map<String, Object?> json in <Map<String, Object?>>[
      <String, Object?>{},
      <String, Object?>{'channelId': ''},
      <String, Object?>{'channelId': 5},
      <String, Object?>{'channelId': 'a', 'guildId': 5},
    ]) {
      expect(PinnedQuickMessageChannel.fromJson(json), isNull, reason: '$json');
    }
    expect(PinnedQuickMessageChannel.fromJson(_raid.toJson()), _raid);
    // A community name of the wrong type costs only that name.
    expect(
      PinnedQuickMessageChannel.fromJson(<String, Object?>{
        ..._raid.toJson(),
        'guildName': 7,
      }),
      const PinnedQuickMessageChannel(
        channelId: 'raid',
        guildId: 'guild',
        name: 'raid',
      ),
    );
  });

  test('each account has its own picked channel, kept on the device', () async {
    // Without it no account is signed in, as in a release build.
    accountUserIdTestFallback = null;
    addTearDown(() => accountUserIdTestFallback = kTestAccountUserId);
    final ProviderContainer c = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        currentUserIdProvider.overrideWith(SwitchableUser.new),
      ],
    );
    addTearDown(c.dispose);
    await c.read(localSettingsStoreProvider).load();
    final SwitchableUser user =
        c.read(currentUserIdProvider.notifier) as SwitchableUser;

    c.read(pinnedQuickMessageChannelProvider.notifier).pin(_raid);
    expect(c.read(pinnedQuickMessageChannelProvider), _raid);

    user.switchTo('two');
    expect(c.read(pinnedQuickMessageChannelProvider), isNull);

    user.switchTo(null);
    c.read(pinnedQuickMessageChannelProvider.notifier).pin(_raid);
    expect(c.read(pinnedQuickMessageChannelProvider), isNull);

    user.switchTo('one');
    expect(c.read(pinnedQuickMessageChannelProvider), _raid);
    c.read(pinnedQuickMessageChannelProvider.notifier).pin(null);
    c.invalidate(pinnedQuickMessageChannelProvider);
    expect(c.read(pinnedQuickMessageChannelProvider), isNull);
  });
}
