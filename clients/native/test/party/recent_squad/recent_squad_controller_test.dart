import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_controller.dart';
import 'package:fluxer_app/party/recent_squad/recent_squad_entry.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/open_test_database.dart';
import 'support/recent_squad_fakes.dart';

late FakeClock _clock;
late FluxerDatabase _database;
late ProviderContainer _container;

List<String> _ids() => idsOf(_container.read(partyRecentSquadProvider).entries);

void _signIn(String userId) =>
    _container.read(currentUserIdProvider.notifier).set(userId);

/// Shares a call with [people] for [ms] and leaves it running.
void _play(
  List<String> people,
  int ms, {
  String accountId = kMe,
  String channelId = kChannel,
}) {
  controllerOf(
    _container,
  ).observe(rosterOf(people, accountId: accountId, channelId: channelId));
  _clock.advance(ms);
  controllerOf(_container).checkpoint();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final String? fallback = accountUserIdTestFallback;
    accountUserIdTestFallback = null;
    addTearDown(() => accountUserIdTestFallback = fallback);
    _clock = FakeClock();
    _database = openTestDatabase();
    _container = ProviderContainer(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(_database),
        recentSquadClockProvider.overrideWithValue(_clock.call),
      ],
    );
    addTearDown(_container.dispose);
    await _container.read(localSettingsStoreProvider).load();
    _signIn(kMe);
  });

  test('stores people when the call ends and when someone leaves', () {
    controllerOf(_container).observe(rosterOf(<String>['a', 'b']));
    _clock.advance(2 * kMinute);
    expect(_ids(), isEmpty);
    controllerOf(_container).observe(rosterOf(<String>['b']));
    expect(_ids(), <String>['a', 'b']);
    _clock.advance(kMinute);
    controllerOf(_container).observe(null);
    expect(_ids(), <String>['b', 'a']);
    expect(storedIds(_container), <String>['b', 'a']);
  });

  test('another call key ends the first call', () {
    controllerOf(_container).observe(rosterOf(<String>['a']));
    _clock.advance(2 * kMinute);
    controllerOf(
      _container,
    ).observe(rosterOf(<String>['b'], channelId: 'vc-2'));
    expect(_ids(), <String>['a']);
  });

  test('signed out: nothing is stored and nothing throws', () {
    _container.invalidate(currentUserIdProvider);
    controllerOf(_container)
      ..observe(rosterOf(<String>['a']))
      ..checkpoint()
      ..remove('a')
      ..clear()
      ..setBlocked(<String>{'a'})
      ..observe(null);
    expect(_container.read(partyRecentSquadProvider), const RecentSquadState());
  });

  test('a roster for another account is ignored', () {
    _play(<String>['a'], 2 * kMinute, accountId: 'someone-else');
    expect(_ids(), isEmpty);
  });

  test('a removed person stays away for the call and after a short drop', () {
    _play(<String>['a', 'b'], 2 * kMinute);
    controllerOf(_container).remove('a');
    expect(_ids(), <String>['b']);
    _clock.advance(2 * kMinute);
    controllerOf(_container).checkpoint();
    expect(_ids(), <String>['b']);

    controllerOf(_container).observe(null);
    _clock.advance(5 * kMinute);
    _play(<String>['a', 'b'], 2 * kMinute);
    expect(_ids(), <String>['b']);

    controllerOf(_container).observe(null);
    _clock.advance(11 * kMinute);
    _play(<String>['a', 'b'], 2 * kMinute);
    expect(_ids(), <String>['a', 'b'], reason: 'a later call is a new one');
  });

  test('someone removed between a drop and the return stays away too', () {
    _play(<String>['a', 'b'], 2 * kMinute);
    controllerOf(_container)
      ..observe(null)
      ..remove('a');
    _clock.advance(kMinute);
    _play(<String>['a', 'b'], 2 * kMinute);
    expect(_ids(), <String>['b']);
  });

  test('clear ignores everyone who has been in the call', () {
    storeEntries(_container, <RecentSquadEntry>[
      entryOf('old', lastAtMs: kStart - kDay),
    ]);
    _play(<String>['a', 'left'], 2 * kMinute);
    _play(<String>['a'], 2 * kMinute);
    controllerOf(_container).clear();
    expect(_ids(), isEmpty);
    _play(<String>['a', 'left', 'new'], 2 * kMinute);
    expect(_ids(), <String>['new']);
    controllerOf(_container)
      ..observe(null)
      ..clear();
    _clock.advance(kMinute);
    _play(<String>['a', 'new'], 2 * kMinute);
    expect(_ids(), isEmpty, reason: 'also across a short drop');
  });

  test('a removed person stays away after a hop to another channel', () {
    _play(<String>['a', 'b'], 2 * kMinute);
    controllerOf(_container).remove('a');
    _play(<String>['c'], 10 * kSecond, channelId: 'vc-2');
    _play(<String>['a', 'b'], 2 * kMinute);
    expect(_ids(), <String>['b']);

    // And again: the call they came back to is remembered the same way.
    _play(<String>['c'], 10 * kSecond, channelId: 'vc-3');
    _play(<String>['a', 'b'], 2 * kMinute);
    expect(_ids(), <String>['b']);

    _play(<String>['c'], 11 * kMinute, channelId: 'vc-2');
    _play(<String>['a', 'b'], 2 * kMinute);
    expect(_ids(), <String>['a', 'b', 'c'], reason: 'too long ago by now');
  });

  test('someone removed in another channel stays away on the return', () {
    _play(<String>['a', 'b'], 2 * kMinute);
    _play(<String>['c'], 10 * kSecond, channelId: 'vc-2');
    controllerOf(_container).remove('a');
    _play(<String>['a', 'b'], 2 * kMinute);
    expect(_ids(), <String>['b']);
  });

  test('a cleared list stays cleared after a hop to another channel', () {
    _play(<String>['a', 'left'], 2 * kMinute);
    _play(<String>['a'], kMinute);
    controllerOf(_container).clear();
    _play(<String>['c'], 10 * kSecond, channelId: 'vc-2');
    _play(<String>['a', 'left', 'new'], 2 * kMinute);
    expect(_ids(), <String>['new']);
  });

  test('clearing in another channel covers the call before it', () {
    _play(<String>['a', 'left'], 2 * kMinute);
    _play(<String>['c'], 2 * kMinute, channelId: 'vc-2');
    controllerOf(_container).clear();
    _play(<String>['a', 'left', 'new'], 2 * kMinute);
    expect(_ids(), <String>['new']);
  });

  test('clearing after a hop covers people from before the hop', () {
    _play(<String>['a', 'left'], 2 * kMinute);
    _play(<String>['c'], 10 * kSecond, channelId: 'vc-2');
    _play(<String>['a'], 2 * kMinute);
    controllerOf(_container).clear();
    _play(<String>['a', 'left', 'c'], 2 * kMinute);
    expect(_ids(), <String>['c'], reason: 'c was never in this call before');
  });

  test('switching accounts mid-call stores under the first account only', () {
    _container.listen(partyRecentSquadProvider, (_, _) {});
    controllerOf(_container).observe(rosterOf(<String>['a']));
    _clock.advance(3 * kMinute);
    _signIn('second');
    expect(_container.read(partyRecentSquadProvider).accountId, 'second');
    expect(_ids(), isEmpty);
    _play(<String>['b'], 2 * kMinute, accountId: 'second');
    expect(_ids(), <String>['b']);
    expect(storedIds(_container), <String>['a']);
    expect(storedIds(_container, userId: 'second'), <String>['b']);
    _signIn(kMe);
    expect(_ids(), <String>['a']);
  });

  test('a paused account listener is caught up by the next call', () {
    controllerOf(_container).observe(rosterOf(<String>['a']));
    _clock.advance(3 * kMinute);
    _signIn('second');
    controllerOf(
      _container,
    ).observe(rosterOf(<String>['b'], accountId: 'second'));
    expect(storedIds(_container), <String>['a']);
    expect(_container.read(partyRecentSquadProvider).accountId, 'second');
  });

  test('someone blocked before the call is never stored', () {
    controllerOf(_container).setBlocked(<String>{'a'});
    _play(<String>['a', 'b'], 2 * kMinute);
    expect(_ids(), <String>['b']);
    controllerOf(_container).observe(null);
    expect(storedIds(_container), <String>['b']);
  });

  test('blocking removes a stored person for good', () {
    _play(<String>['a', 'b'], 2 * kMinute);
    controllerOf(_container).setBlocked(<String>{'a'});
    expect(storedIds(_container), <String>['b']);
    controllerOf(_container).setBlocked(const <String>{});
    _clock.advance(2 * kMinute);
    controllerOf(_container).observe(null);
    expect(_ids(), <String>['b']);
  });

  test('a restart reads the list again and writes expired rows out', () async {
    storeEntries(_container, <RecentSquadEntry>[
      entryOf('a', lastAtMs: kStart - 4 * kDay),
      entryOf('old', lastAtMs: kStart - 31 * kDay),
    ]);
    expect(_ids(), <String>['a']);
    await _container.read(localSettingsStoreProvider).flush();
    expect(
      await storedIdsAfterRestart(_database, nowMs: kStart - 4 * kDay),
      <String>['a'],
    );
  });

  test('a list from a newer version is not overwritten by reading it', () {
    const Map<String, Object?> newer = <String, Object?>{'v': 9, 'x': 1};
    _container
        .read(localSettingsStoreProvider)
        .writeAccount(kPartyRecentSquadKey, newer, userId: kMe);
    expect(_ids(), isEmpty);
    expect(
      _container
          .read(localSettingsStoreProvider)
          .readAccount(kPartyRecentSquadKey, userId: kMe),
      newer,
    );
  });

  test('opening the list drops what expired since the start', () {
    storeEntries(_container, <RecentSquadEntry>[entryOf('a')]);
    expect(_ids(), <String>['a']);
    _clock.advance(30 * kDay);
    controllerOf(_container).checkpoint();
    expect(_ids(), isEmpty);
    expect(storedIds(_container), isEmpty);
  });

  test('discard forgets the call and ignores it until it is over', () {
    _play(<String>['a'], 2 * kMinute);
    controllerOf(_container).discard(kMe);
    expect(_ids(), isEmpty);
    _play(<String>['a'], 2 * kMinute);
    expect(_ids(), isEmpty);
    controllerOf(_container).observe(null);
    _play(<String>['a'], 2 * kMinute);
    expect(_ids(), <String>['a']);
  });

  test('disposing during a call leaves no timer behind', () {
    fakeAsync((FakeAsync async) {
      final ProviderContainer container = ProviderContainer(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(_database),
          recentSquadClockProvider.overrideWithValue(_clock.call),
        ],
      );
      container.read(currentUserIdProvider.notifier).set(kMe);
      controllerOf(container).observe(rosterOf(<String>['a']));
      _clock.advance(5 * kMinute);
      container.dispose();
      async.flushMicrotasks();
      expect(async.pendingTimers, isEmpty);
    });
  });
}
