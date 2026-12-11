import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/participant_volume_utils.dart';
import 'package:fluxer_app/party/own_devices/own_device_playback_guard.dart';
import 'package:fluxer_app/party/own_devices/own_device_settings.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';

import '../../helpers/open_test_database.dart';

void main() {
  group('partyLocalMutesWithOwnDevices', () {
    const Map<String, bool> base = <String, bool>{'troll': true};

    test('off returns the base itself', () {
      expect(
        identical(
          partyLocalMutesWithOwnDevices(
            base,
            currentUserId: 'me',
            guardOn: false,
          ),
          base,
        ),
        isTrue,
      );
    });

    test('on mutes me and keeps everyone else', () {
      expect(
        partyLocalMutesWithOwnDevices(base, currentUserId: 'me', guardOn: true),
        <String, bool>{'troll': true, 'me': true},
      );
    });

    test('no user, or an empty one, returns the base itself', () {
      expect(
        identical(
          partyLocalMutesWithOwnDevices(
            base,
            currentUserId: null,
            guardOn: true,
          ),
          base,
        ),
        isTrue,
      );
      expect(
        identical(
          partyLocalMutesWithOwnDevices(base, currentUserId: '', guardOn: true),
          base,
        ),
        isTrue,
      );
    });

    test('an explicit false for me is overridden only while on', () {
      final Map<String, bool> saved = <String, bool>{'me': false};
      expect(
        partyLocalMutesWithOwnDevices(
          saved,
          currentUserId: 'me',
          guardOn: true,
        ),
        <String, bool>{'me': true},
      );
      expect(
        partyLocalMutesWithOwnDevices(
          saved,
          currentUserId: 'me',
          guardOn: false,
        ),
        <String, bool>{'me': false},
      );
    });

    test('never changes the base map', () {
      final Map<String, bool> saved = <String, bool>{'friend': false};
      partyLocalMutesWithOwnDevices(saved, currentUserId: 'me', guardOn: true);
      expect(saved, <String, bool>{'friend': false});
    });

    test('the track volume is 0 for my other device and not for a friend', () {
      final Map<String, bool> guarded = partyLocalMutesWithOwnDevices(
        const <String, bool>{},
        currentUserId: 'me',
        guardOn: true,
      );
      double volumeFor(String userId) => resolveParticipantTrackVolume(
        participantVolumePercent: 100,
        outputVolumePercent: 100,
        locallyMuted: guarded[userId] ?? false,
      );
      expect(volumeFor('me'), 0);
      expect(volumeFor('friend'), isNot(0));
    });
  });

  test('the guard provider follows the switch, on by default', () {
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
      ],
    );
    addTearDown(container.dispose);
    expect(container.read(partyOwnDevicePlaybackGuardProvider), isTrue);
    container
        .read(partySettingProvider(kPartyMuteOwnOtherDevices).notifier)
        .set(false);
    expect(container.read(partyOwnDevicePlaybackGuardProvider), isFalse);
  });
}
