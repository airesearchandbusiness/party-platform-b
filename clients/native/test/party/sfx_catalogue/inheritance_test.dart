import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preference_field.dart';
import 'package:fluxer_app/core/synced_preferences/engine/synced_preferences_store.dart';
import 'package:fluxer_app/features/settings/providers/preferences/sound_preferences_provider.dart';
import 'package:fluxer_app/features/settings/utils/sound/sound_type_utils.dart';

import '../../helpers/test_account_user_id.dart';

/// Keeps the toggles off the sync path: no persistence, no push.
class _NoopSyncedStore extends SyncedPreferencesStore {
  // ignore: matching_super_parameters -- the base names it _ref, which is private.
  _NoopSyncedStore(super.ref);

  @override
  void markDirty(SyncedPreferenceField field) {}
}

SoundPreferencesState _prefs(Map<String, bool> disabled) =>
    SoundPreferencesState(disabledSounds: disabled);

void main() {
  group('sound type inheritance', () {
    test('mention follows message when message is turned off', () {
      final SoundPreferencesState prefs = _prefs(<String, bool>{
        kSoundTypeMessage: true,
      });
      expect(prefs.isSoundTypeEnabled(kSoundTypeMention), isFalse);
    });

    test('mention is on by default while message is on', () {
      expect(
        const SoundPreferencesState().isSoundTypeEnabled(kSoundTypeMention),
        isTrue,
      );
    });

    test('an explicit mention value wins over message', () {
      final SoundPreferencesState prefs = _prefs(<String, bool>{
        kSoundTypeMessage: true,
        kSoundTypeMention: false,
      });
      expect(prefs.isSoundTypeEnabled(kSoundTypeMention), isTrue);
      expect(prefs.isSoundTypeEnabled(kSoundTypeMessage), isFalse);

      final SoundPreferencesState off = _prefs(<String, bool>{
        kSoundTypeMention: true,
      });
      expect(off.isSoundTypeEnabled(kSoundTypeMention), isFalse);
      expect(off.isSoundTypeEnabled(kSoundTypeMessage), isTrue);
    });

    test('turning mute sounds off silences both push-to-talk cues', () {
      final SoundPreferencesState prefs = _prefs(<String, bool>{
        kSoundTypeMute: true,
      });
      expect(prefs.isSoundTypeEnabled(kSoundTypePttActive), isFalse);
      expect(prefs.isSoundTypeEnabled(kSoundTypePttInactive), isFalse);
      expect(prefs.isSoundTypeEnabled(kSoundTypeUnmute), isTrue);
    });

    test('voice connection cues are on by default, independent of the '
        'disconnect sound', () {
      expect(
        const SoundPreferencesState().isSoundTypeEnabled(
          kSoundTypeVoiceConnection,
        ),
        isTrue,
      );
      final SoundPreferencesState prefs = _prefs(<String, bool>{
        kSoundTypeVoiceDisconnect: true,
      });
      expect(prefs.isSoundTypeEnabled(kSoundTypeVoiceConnection), isTrue);
    });

    test('all sounds off wins over an explicit child value', () {
      const SoundPreferencesState prefs = SoundPreferencesState(
        allSoundsDisabled: true,
        disabledSounds: <String, bool>{kSoundTypeMention: false},
      );
      expect(prefs.isSoundTypeEnabled(kSoundTypeMention), isFalse);
      expect(prefs.isSoundTypeEnabled(kSoundTypePttActive), isFalse);
      expect(prefs.isSoundTypeEnabled(kSoundTypeVoiceConnection), isFalse);
    });

    test('every parent is a known sound type that does not inherit', () {
      for (final MapEntry<String, String> entry
          in kSoundTypeInheritsFrom.entries) {
        expect(
          kAllNotificationSoundTypes,
          contains(entry.value),
          reason: entry.key,
        );
        expect(
          kSoundTypeInheritsFrom.containsKey(entry.value),
          isFalse,
          reason: '${entry.key} -> ${entry.value}',
        );
      }
    });
  });

  group('toggling an inheriting sound', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer(
        overrides: [
          currentUserIdProvider.overrideWithValue(kTestAccountUserId),
          syncedPreferencesStoreProvider.overrideWith(_NoopSyncedStore.new),
        ],
      );
      addTearDown(container.dispose);
    });

    test('turning mention on sticks while message is off', () async {
      final SoundPreferences notifier = container.read(
        soundPreferencesProvider.notifier,
      );
      await notifier.setSoundTypeEnabled(
        soundType: kSoundTypeMessage,
        enabled: false,
      );
      expect(
        container
            .read(soundPreferencesProvider)
            .isSoundTypeEnabled(kSoundTypeMention),
        isFalse,
      );

      await notifier.setSoundTypeEnabled(
        soundType: kSoundTypeMention,
        enabled: true,
      );
      final SoundPreferencesState state = container.read(
        soundPreferencesProvider,
      );
      expect(state.isSoundTypeEnabled(kSoundTypeMention), isTrue);
      expect(state.isSoundTypeEnabled(kSoundTypeMessage), isFalse);
    });

    test(
      'turning a non-inheriting sound back on still clears its entry',
      () async {
        final SoundPreferences notifier = container.read(
          soundPreferencesProvider.notifier,
        );
        await notifier.setSoundTypeEnabled(
          soundType: kSoundTypeMessage,
          enabled: false,
        );
        await notifier.setSoundTypeEnabled(
          soundType: kSoundTypeMessage,
          enabled: true,
        );
        expect(
          container.read(soundPreferencesProvider).disabledSounds,
          isNot(contains(kSoundTypeMessage)),
        );
      },
    );
  });
}
