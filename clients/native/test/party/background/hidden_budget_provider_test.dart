import 'package:drift/native.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/party/attention/window_attention.dart';
import 'package:fluxer_app/party/background/hidden_budget.dart';
import 'package:fluxer_app/party/background/hidden_budget_provider.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/hidden_budget_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  ({ProviderContainer container, List<HiddenBudget> published}) start(
    HiddenBudgetInputs inputs,
  ) {
    final ProviderContainer container = ProviderContainer(
      overrides: inputs.overrides,
    );
    final List<HiddenBudget> published = <HiddenBudget>[];
    container.listen<HiddenBudget>(
      partyHiddenBudgetProvider,
      (HiddenBudget? previous, HiddenBudget next) => published.add(next),
    );
    return (container: container, published: published);
  }

  bool trimDue(ProviderContainer c) =>
      c.read(partyHiddenBudgetProvider).aggressiveTrimDue;

  test('the setting is device-local, Party-prefixed and on by default', () {
    expect(
      kPartySaveResourcesWhenHidden.name,
      'party_save_resources_when_hidden',
    );
    expect(kPartySaveResourcesWhenHidden.defaultValue, isTrue);
  });

  test(
    'the saver reads the stored setting, on when nothing is stored',
    () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final FluxerDatabase db = FluxerDatabase.forTesting(
        NativeDatabase.memory(),
      );
      addTearDown(db.close);
      final ProviderContainer container = ProviderContainer(
        overrides: [fluxerDatabaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);
      await container.read(localSettingsStoreProvider).load();

      expect(container.read(partyHiddenSaverEnabledProvider), isTrue);
      container
          .read(partySettingProvider(kPartySaveResourcesWhenHidden).notifier)
          .set(false);
      expect(container.read(partyHiddenSaverEnabledProvider), isFalse);
    },
  );

  test('the saver is offered on the desktop builds the tests run as', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);
    expect(container.read(partyHiddenSaverAvailableProvider), isTrue);
  });

  test('a window shown on another monitor is not affected', () {
    final HiddenBudgetInputs inputs = HiddenBudgetInputs();
    final (:ProviderContainer container, :List<HiddenBudget> published) = start(
      inputs,
    );
    addTearDown(container.dispose);

    inputs.showUnfocused();
    expect(
      container.read(partyHiddenBudgetProvider),
      HiddenBudget.unrestricted,
    );
    expect(published, isEmpty);
  });

  test('hiding reduces at once and showing restores at once', () {
    final HiddenBudgetInputs inputs = HiddenBudgetInputs();
    final (:ProviderContainer container, :List<HiddenBudget> published) = start(
      inputs,
    );
    addTearDown(container.dispose);

    inputs.hide();
    expect(container.read(partyHiddenBudgetProvider).tickersEnabled, isFalse);
    expect(
      container.read(partyHiddenBudgetProvider).suspendRemoteVideo,
      isTrue,
    );

    inputs.focus();
    expect(
      container.read(partyHiddenBudgetProvider),
      HiddenBudget.unrestricted,
    );
    expect(published, hasLength(2));
  });

  test('turning the saver off while hidden restores everything', () {
    final HiddenBudgetInputs inputs = HiddenBudgetInputs(
      attention: WindowAttention.hidden,
    );
    final (:ProviderContainer container, published: _) = start(inputs);
    addTearDown(container.dispose);
    expect(container.read(partyHiddenBudgetProvider).isReduced, isTrue);

    inputs.saver(on: false);
    expect(container.read(partyHiddenBudgetProvider).isReduced, isFalse);
  });

  test('without the saver on this device nothing is ever reduced', () {
    final HiddenBudgetInputs inputs = HiddenBudgetInputs(
      attention: WindowAttention.hidden,
      available: false,
    );
    final (:ProviderContainer container, published: _) = start(inputs);
    addTearDown(container.dispose);
    expect(
      container.read(partyHiddenBudgetProvider),
      HiddenBudget.unrestricted,
    );
  });

  test('the aggressive trim falls due at five minutes hidden, with one '
      'timer and no polling', () {
    fakeAsync((FakeAsync async) {
      final HiddenBudgetInputs inputs = HiddenBudgetInputs();
      final (:ProviderContainer container, :List<HiddenBudget> published) =
          start(inputs);

      expect(async.pendingTimers, isEmpty);
      inputs.hide();
      expect(async.pendingTimers, hasLength(1));
      expect(async.periodicTimerCount, 0);

      async.elapse(kHiddenAggressiveTrimAfter - const Duration(seconds: 1));
      expect(trimDue(container), isFalse);

      async.elapse(const Duration(seconds: 1));
      expect(trimDue(container), isTrue);
      expect(
        published.where((HiddenBudget b) => b.aggressiveTrimDue),
        hasLength(1),
      );
      expect(async.pendingTimers, isEmpty);

      container.dispose();
    });
  });

  test('no aggressive trim while in voice, however long hidden', () {
    fakeAsync((FakeAsync async) {
      final HiddenBudgetInputs inputs = HiddenBudgetInputs(inVoice: true);
      final (:ProviderContainer container, published: _) = start(inputs);

      inputs.hide();
      expect(async.pendingTimers, isEmpty);
      async.elapse(const Duration(hours: 1));
      expect(trimDue(container), isFalse);

      // Leaving voice after a long hide makes it due straight away.
      inputs.voice(inVoice: false);
      async.elapse(Duration.zero);
      expect(trimDue(container), isTrue);

      container.dispose();
    });
  });

  test('joining voice before five minutes cancels the pending trim', () {
    fakeAsync((FakeAsync async) {
      final HiddenBudgetInputs inputs = HiddenBudgetInputs();
      final (:ProviderContainer container, published: _) = start(inputs);

      inputs.hide();
      async.elapse(const Duration(minutes: 2));
      inputs.voice(inVoice: true);
      async.elapse(Duration.zero);
      expect(async.pendingTimers, isEmpty);
      async.elapse(const Duration(minutes: 10));
      expect(trimDue(container), isFalse);

      container.dispose();
    });
  });

  test('showing cancels the trim, and a new hide starts the count again', () {
    fakeAsync((FakeAsync async) {
      final HiddenBudgetInputs inputs = HiddenBudgetInputs();
      final (:ProviderContainer container, published: _) = start(inputs);

      inputs.hide();
      async.elapse(const Duration(minutes: 4));
      inputs.focus();
      expect(async.pendingTimers, isEmpty);
      async.elapse(const Duration(minutes: 10));
      expect(trimDue(container), isFalse);

      inputs.hide();
      async.elapse(const Duration(minutes: 4));
      expect(trimDue(container), isFalse);
      async.elapse(const Duration(minutes: 1));
      expect(trimDue(container), isTrue);

      inputs.focus();
      expect(trimDue(container), isFalse);
      container.dispose();
    });
  });

  test('disposing cancels the pending trim timer', () {
    fakeAsync((FakeAsync async) {
      final HiddenBudgetInputs inputs = HiddenBudgetInputs();
      final (:ProviderContainer container, published: _) = start(inputs);
      inputs.hide();
      expect(async.pendingTimers, hasLength(1));
      container.dispose();
      expect(async.pendingTimers, isEmpty);
    });
  });
}
