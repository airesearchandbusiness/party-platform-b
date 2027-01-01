import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/party/bindings/party_shell_bindings.dart';
import 'package:fluxer_app/party/own_devices/own_device_disconnect.dart';
import 'package:fluxer_app/party/own_devices/own_device_notice_binding.dart';
import 'package:fluxer_app/party/own_devices/own_device_playback_guard.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../helpers/instance_runtime_config_override.dart';
import '../../helpers/test_l10n.dart';

const String _me = 'me';
const String _guild = 'g1';
const String _channel = 'vc-squad';
const String _local = 'conn-local';
const String _gatewaySession = 'gw-session';

const VoiceSessionState _inGuildCall = VoiceSessionState(
  isConnected: true,
  guildId: _guild,
  channelId: _channel,
  activeConnectionId: _local,
);

const VoiceSessionState _inDmCall = VoiceSessionState(
  isConnected: true,
  channelId: 'dm-1',
  activeConnectionId: _local,
);

class _Session extends VoiceSession {
  _Session(this._initial);

  final VoiceSessionState _initial;

  @override
  VoiceSessionState build() => _initial;

  // ignore: use_setters_to_change_properties -- reads as a step in the tests
  void set(VoiceSessionState next) => state = next;
}

class _Settings extends VoiceSettings {
  _Settings({required this.suppressed});

  final bool suppressed;

  @override
  VoiceSettingsState build() =>
      VoiceSettingsState(suppressNewDeviceAlerts: suppressed);
}

class _RecordingToast extends Toast {
  final List<FluxerToast> shownToasts = <FluxerToast>[];
  final List<FluxerToast> hiddenToasts = <FluxerToast>[];

  @override
  List<ToastEntry> build() => <ToastEntry>[];

  @override
  void show(FluxerToast toast) => shownToasts.add(toast);

  @override
  void hide(FluxerToast toast) => hiddenToasts.add(toast);

  /// Shown and not hidden since.
  List<FluxerToast> get visible => <FluxerToast>[
    for (final FluxerToast t in shownToasts)
      if (!hiddenToasts.any((FluxerToast h) => identical(h, t))) t,
  ];
}

class _Gateway extends GatewayConnection {
  _Gateway()
    : super(
        token: 'test-token',
        dio: Dio(BaseOptions(baseUrl: 'https://x.invalid')),
      );

  String? session = _gatewaySession;
  final List<GatewayVoiceStateUpdate> updates = <GatewayVoiceStateUpdate>[];

  @override
  String? get sessionId => session;

  @override
  bool updateVoiceState(GatewayVoiceStateUpdate update) {
    updates.add(update);
    return true;
  }
}

typedef _Call = ({String? guildId, String connectionId});

class _Harness {
  _Harness({
    VoiceSessionState session = _inGuildCall,
    bool suppressed = false,
    bool guardOn = true,
    bool throwingDisconnect = false,
    List<VoiceState> initialStates = const <VoiceState>[],
  }) : session = _Session(session) {
    container = ProviderContainer(
      overrides: <Override>[
        appLocalizationsProvider.overrideWithValue(testL10n),
        instanceRuntimeConfigOverride(),
        voiceSessionProvider.overrideWith(() => this.session),
        voiceSettingsProvider.overrideWith(
          () => _Settings(suppressed: suppressed),
        ),
        gatewayConnectionProvider.overrideWithValue(gateway),
        toastProvider.overrideWith(() => toasts),
        partyOwnDevicePlaybackGuardProvider.overrideWithValue(guardOn),
        channelByIdProvider(_channel).overrideWith(
          (Ref ref) => Stream<Channel?>.value(
            const Channel(id: _channel, guildId: _guild, name: 'squad'),
          ),
        ),
        partyOwnDeviceDisconnectProvider.overrideWithValue(({
          required String? guildId,
          required String connectionId,
        }) {
          disconnects.add((guildId: guildId, connectionId: connectionId));
          if (throwingDisconnect) {
            throw StateError('socket closed');
          }
          return true;
        }),
      ],
    );
    container
        .read(voiceStatesMapProvider(_me).notifier)
        .updateBulk(<VoiceState>[
          _vs(
            _local,
            guildId: session.guildId,
            channelId: session.channelId,
            sessionId: _gatewaySession,
          ),
          ...initialStates,
        ]);
    container
      ..read(currentUserIdProvider.notifier).set(_me)
      ..listen<void>(partyOwnDeviceNoticeBindingProvider, (_, _) {});
  }

  late final ProviderContainer container;
  final _Session session;
  final _Gateway gateway = _Gateway();
  final _RecordingToast toasts = _RecordingToast();
  final List<_Call> disconnects = <_Call>[];

  void join(
    String connectionId, {
    String? guildId = _guild,
    String channelId = _channel,
    String userId = _me,
  }) => container
      .read(voiceStatesMapProvider(userId).notifier)
      .update(
        _vs(
          connectionId,
          guildId: guildId,
          channelId: channelId,
          userId: userId,
        ),
      );

  void leave(String connectionId) => container
      .read(voiceStatesMapProvider(_me).notifier)
      .update(VoiceState(userId: _me, connectionId: connectionId));

  List<FluxerToast> get failures => <FluxerToast>[
    for (final FluxerToast t in toasts.shownToasts)
      if (t.message == testL10n.voiceMultiDeviceDisconnectFailed) t,
  ];

  void dispose() {
    container.dispose();
    unawaited(gateway.dispose());
  }
}

VoiceState _vs(
  String connectionId, {
  String? guildId = _guild,
  String? channelId = _channel,
  String sessionId = 'phone-session',
  String userId = _me,
}) => VoiceState(
  userId: userId,
  guildId: guildId,
  channelId: channelId,
  connectionId: connectionId,
  sessionId: sessionId,
);

String _guarded(int count, [String channel = '#squad']) => count == 1
    ? testL10n.partyOwnDeviceNoticeGuardedOne(
        channel,
        InstanceRuntimeConfig.defaults.productName,
      )
    : testL10n.partyOwnDeviceNoticeGuarded(
        count,
        channel,
        InstanceRuntimeConfig.defaults.productName,
      );

void main() {
  test('is a shell binding', () {
    expect(partyShellBindings, contains(partyOwnDeviceNoticeBindingProvider));
  });

  test('a device already in the call when this one joined gets no notice', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(initialStates: <VoiceState>[_vs('phone')]);
      async.flushMicrotasks();
      expect(h.toasts.shownToasts, isEmpty);
      h.dispose();
    });
  });

  test('a later own connection shows one warning with Leave there', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      async.flushMicrotasks();
      h.join('phone');
      final FluxerToast toast = h.toasts.visible.single;
      expect(toast.message, _guarded(1));
      expect(toast.variant, FluxerToastVariant.warning);
      expect(toast.duration, const Duration(seconds: 10));
      expect(toast.action?.label, testL10n.partyOwnDeviceLeaveThereAction);
      h.dispose();
    });
  });

  test('suppressed alerts and reconnecting show nothing', () {
    fakeAsync((FakeAsync async) {
      final _Harness suppressed = _Harness(suppressed: true)..join('phone');
      expect(suppressed.toasts.shownToasts, isEmpty);
      suppressed.dispose();

      final _Harness reconnecting = _Harness();
      reconnecting.session.set(_inGuildCall.copyWith(isReconnecting: true));
      reconnecting.join('phone');
      expect(reconnecting.toasts.shownToasts, isEmpty);
      reconnecting.dispose();
    });
  });

  test('with the guard off the wording warns about hearing yourself', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(guardOn: false);
      async.flushMicrotasks();
      h.join('phone');
      expect(
        h.toasts.visible.single.message,
        testL10n.partyOwnDeviceNoticeUnguardedOne('#squad'),
      );
      h.dispose();
    });
  });

  test('a DM call says "this call" and disconnects with no guild', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(session: _inDmCall)
        ..join('phone', guildId: null, channelId: 'dm-1');
      final FluxerToast toast = h.toasts.visible.single;
      expect(toast.message, contains(testL10n.partyOwnDeviceThisCall));
      toast.action!.onPressed();
      expect(h.disconnects, <_Call>[(guildId: null, connectionId: 'phone')]);
      h.dispose();
    });
  });

  test('Leave there disconnects each newcomer; clearing in time is quiet', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      async.flushMicrotasks();
      h.container.read(voiceStatesMapProvider(_me).notifier).updateBulk(
        <VoiceState>[_vs('phone'), _vs('tablet')],
      );
      final FluxerToast toast = h.toasts.visible.single;
      expect(toast.message, contains('2 other devices'));
      toast.action!.onPressed();
      expect(h.disconnects, <_Call>[
        (guildId: _guild, connectionId: 'phone'),
        (guildId: _guild, connectionId: 'tablet'),
      ]);
      async.elapse(const Duration(seconds: 1));
      h
        ..leave('phone')
        ..leave('tablet');
      async.elapse(const Duration(seconds: 5));
      expect(h.failures, isEmpty);
      h.dispose();
    });
  });

  test('still listed after 3 seconds shows the failure once', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()..join('phone');
      h.toasts.visible.single.action!.onPressed();
      async.elapse(const Duration(milliseconds: 2900));
      expect(h.failures, isEmpty);
      async.elapse(const Duration(milliseconds: 200));
      expect(h.failures, hasLength(1));
      expect(h.failures.single.variant, FluxerToastVariant.danger);
      async.elapse(const Duration(seconds: 10));
      expect(h.failures, hasLength(1));
      h.dispose();
    });
  });

  test('a throwing disconnect fails at once', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(throwingDisconnect: true)..join('phone');
      h.toasts.visible.single.action!.onPressed();
      expect(h.failures, hasLength(1));
      async.elapse(const Duration(seconds: 5));
      expect(h.failures, hasLength(1));
      h.dispose();
    });
  });

  test('no gateway session fails at once without sending', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()..join('phone');
      h.gateway.session = null;
      h.toasts.visible.single.action!.onPressed();
      expect(h.disconnects, isEmpty);
      expect(h.failures, hasLength(1));
      h.dispose();
    });
  });

  test("the default disconnect sends upstream's disconnect update", () {
    final _Gateway gateway = _Gateway();
    final ProviderContainer c = ProviderContainer(
      overrides: <Override>[
        gatewayConnectionProvider.overrideWithValue(gateway),
      ],
    );
    addTearDown(() {
      c.dispose();
      unawaited(gateway.dispose());
    });
    expect(
      c.read(partyOwnDeviceDisconnectProvider)(
        guildId: _guild,
        connectionId: 'phone',
      ),
      isTrue,
    );
    final GatewayVoiceStateUpdate u = gateway.updates.single;
    expect(u.guildId, _guild);
    expect(u.channelId, isNull);
    expect(u.connectionId, 'phone');
    expect(u.selfMute, isTrue);
    expect(u.selfDeaf, isTrue);
    expect(u.selfVideo, isFalse);
    expect(u.selfStream, isFalse);
  });

  test('the device leaving hides the notice', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()..join('phone');
      expect(h.toasts.visible, hasLength(1));
      h.leave('phone');
      expect(h.toasts.visible, isEmpty);
      h.dispose();
    });
  });

  test(
    'leaving voice hides the notice, resets, and Leave there does nothing',
    () {
      fakeAsync((FakeAsync async) {
        final _Harness h = _Harness()..join('phone');
        final FluxerToast toast = h.toasts.visible.single;
        h.session.set(const VoiceSessionState());
        expect(h.toasts.visible, isEmpty);
        toast.action!.onPressed();
        expect(h.disconnects, isEmpty);
        // Back in the same call: the phone is seeded, not announced.
        h.session.set(_inGuildCall);
        expect(h.toasts.visible, isEmpty);
        h.dispose();
      });
    },
  );

  test('a full gateway recovery does not announce a known device again', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(initialStates: <VoiceState>[_vs('phone')]);
      async.flushMicrotasks();
      // A fresh READY empties the voice states and then fills them again,
      // while the call itself stays up.
      final VoiceState own = h.container.read(
        voiceStatesMapProvider(_me),
      )[_local]!;
      h.container.read(voiceStatesMapProvider(_me).notifier)
        ..clear()
        ..updateBulk(<VoiceState>[own, _vs('phone')]);
      expect(h.toasts.shownToasts, isEmpty);

      // A device that joined while the gateway was away is still announced.
      h.container.read(voiceStatesMapProvider(_me).notifier)
        ..clear()
        ..updateBulk(<VoiceState>[own, _vs('phone'), _vs('tablet')]);
      expect(h.toasts.visible.single.message, _guarded(1));
      h.dispose();
    });
  });

  test('a second newcomer replaces the notice instead of stacking', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      async.flushMicrotasks();
      h.join('phone');
      final FluxerToast first = h.toasts.visible.single;
      h.join('tablet');
      expect(h.toasts.hiddenToasts, contains(first));
      final FluxerToast second = h.toasts.visible.single;
      // The phone is still unanswered, so the replacement covers both.
      expect(second.message, _guarded(2));
      second.action!.onPressed();
      expect(h.disconnects, <_Call>[
        (guildId: _guild, connectionId: 'phone'),
        (guildId: _guild, connectionId: 'tablet'),
      ]);
      h.dispose();
    });
  });

  test('a second newcomer after the first left names only the second', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness();
      async.flushMicrotasks();
      h
        ..join('phone')
        ..leave('phone')
        ..join('tablet');
      expect(h.toasts.visible.single.message, _guarded(1));
      h.toasts.visible.single.action!.onPressed();
      expect(h.disconnects, <_Call>[(guildId: _guild, connectionId: 'tablet')]);
      h.dispose();
    });
  });

  test('the failure message offers Retry, which sends again', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()..join('phone');
      h.toasts.visible.single.action!.onPressed();
      async.elapse(const Duration(seconds: 3));
      final FluxerToast failure = h.failures.single;
      expect(h.toasts.visible.single, same(failure));
      expect(failure.action?.label, testL10n.retry);
      failure.action!.onPressed();
      expect(h.disconnects, <_Call>[
        (guildId: _guild, connectionId: 'phone'),
        (guildId: _guild, connectionId: 'phone'),
      ]);
      expect(h.toasts.visible, isEmpty);
      // This time the phone leaves in time: no second failure.
      h.leave('phone');
      async.elapse(const Duration(seconds: 5));
      expect(h.failures, hasLength(1));
      h.dispose();
    });
  });

  test('a failure during a newer notice keeps that device in Retry', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()..join('phone');
      h.toasts.visible.single.action!.onPressed();
      async.elapse(const Duration(seconds: 1));
      h.join('tablet');
      expect(h.toasts.visible.single.message, _guarded(1));
      async.elapse(const Duration(seconds: 2));
      final FluxerToast failure = h.failures.single;
      expect(h.toasts.visible.single, same(failure));
      failure.action!.onPressed();
      expect(h.disconnects, <_Call>[
        (guildId: _guild, connectionId: 'phone'),
        (guildId: _guild, connectionId: 'phone'),
        (guildId: _guild, connectionId: 'tablet'),
      ]);
      h.dispose();
    });
  });

  test('the failure message goes away when the device leaves', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness(throwingDisconnect: true)..join('phone');
      h.toasts.visible.single.action!.onPressed();
      expect(h.toasts.visible.single, same(h.failures.single));
      h.leave('phone');
      expect(h.toasts.visible, isEmpty);
      h.dispose();
    });
  });

  test('after an account switch the new account is watched', () {
    fakeAsync((FakeAsync async) {
      final _Harness h = _Harness()..join('phone');
      final FluxerToast oldNotice = h.toasts.visible.single;
      h.container.read(currentUserIdProvider.notifier).set('me2');
      // Riverpod rebuilds listened providers on a zero-length timer.
      async.elapse(Duration.zero);
      // The old account's notice goes with the rebuild.
      expect(h.toasts.hiddenToasts, contains(oldNotice));
      h.container.read(voiceStatesMapProvider('me2').notifier).updateBulk(
        <VoiceState>[_vs(_local, userId: 'me2', sessionId: _gatewaySession)],
      );
      expect(h.toasts.visible, isEmpty);
      h.join('me2-phone', userId: 'me2');
      expect(h.toasts.visible.single.message, _guarded(1));
      h.dispose();
    });
  });
}
