import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/instance/instance_runtime_config.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_fonts.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_call_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_join_empty_state.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/voice_session_errors.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_copy_button.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_record_provider.dart';

import '../../helpers/open_test_database.dart';
import '../../helpers/test_l10n.dart';
import '../support/fake_gateway_connection.dart';

const String _guildId = 'g1';
const String _channelId = 'voice-1';

final DateTime _at = DateTime.utc(2026, 12, 11, 10, 4, 5);

/// Each Party code with its English sentence.
final Map<String, String> _partyCodes = <String, String>{
  kVoiceSessionErrorPartyNoNetwork: testL10n.partyVoiceErrorNoNetwork,
  kVoiceSessionErrorPartyServerUnreachable:
      testL10n.partyVoiceErrorServerUnreachable,
  kVoiceSessionErrorPartyTls: testL10n.partyVoiceErrorTls,
  kVoiceSessionErrorPartyMediaBlocked: testL10n.partyVoiceErrorMediaBlocked,
  kVoiceSessionErrorPartyNotAllowed: testL10n.partyVoiceErrorNotAllowed,
  kVoiceSessionErrorPartyChatReconnecting:
      testL10n.partyVoiceErrorChatReconnecting,
  kVoiceSessionErrorPartyLostBeforeJoin: testL10n.partyVoiceErrorLostBeforeJoin,
  kVoiceSessionErrorPartyJoinTimedOut: testL10n.partyVoiceErrorJoinTimedOut,
  kVoiceSessionErrorPartyNoServerDetails:
      testL10n.partyVoiceErrorNoServerDetails,
};

/// Each Party code with the short sentence the call bar shows for it.
final Map<String, String> _callBarSentences = <String, String>{
  kVoiceSessionErrorPartyNoNetwork: testL10n.partyVoiceErrorNoNetworkShort,
  kVoiceSessionErrorPartyServerUnreachable:
      testL10n.partyVoiceErrorServerUnreachableShort,
  kVoiceSessionErrorPartyTls: testL10n.partyVoiceErrorTlsShort,
  kVoiceSessionErrorPartyMediaBlocked:
      testL10n.partyVoiceErrorMediaBlockedShort,
  kVoiceSessionErrorPartyNotAllowed: testL10n.partyVoiceErrorNotAllowedShort,
  kVoiceSessionErrorPartyChatReconnecting:
      testL10n.partyVoiceErrorChatReconnectingShort,
  kVoiceSessionErrorPartyLostBeforeJoin:
      testL10n.partyVoiceErrorLostBeforeJoinShort,
  kVoiceSessionErrorPartyJoinTimedOut: testL10n.partyVoiceErrorJoinTimedOut,
  kVoiceSessionErrorPartyNoServerDetails:
      testL10n.partyVoiceErrorNoServerDetailsShort,
};

/// Loads the app's real sans font, so line breaks match what players see.
/// The test font has other glyph widths, and a fit check against it would
/// prove nothing.
Future<void> _loadAppFont() async {
  final FontLoader loader = FontLoader(FluxerFonts.sans);
  for (final String weight in <String>['Regular', 'Medium', 'SemiBold']) {
    final List<int> bytes = File(
      'assets/fonts/IBMPlexSans-$weight.ttf',
    ).readAsBytesSync();
    loader.addFont(
      Future<ByteData>.value(ByteData.sublistView(Uint8List.fromList(bytes))),
    );
  }
  await loader.load();
}

/// Whether the call bar cut [sentence] short.
bool _cutShort(WidgetTester tester, String sentence) =>
    tester.renderObject<RenderParagraph>(find.text(sentence)).didExceedMaxLines;

VoiceFailureRecord _record(String code) => VoiceFailureRecord(
  code: code,
  label: VoiceFailureLabel.udpBlocked,
  stage: VoiceFailureStage.media,
  errorType: 'MediaConnectException',
  httpStatus: null,
  redactedMessage: 'Ice connection failed',
  gatewayState: 'connected',
  deviceOffline: false,
  e2ee: true,
  transport: kVoiceFailureTransportLiveKit,
  occurredAt: _at,
);

class _MutableVoiceSession extends VoiceSession {
  VoiceSessionState _sessionState = const VoiceSessionState();

  @override
  VoiceSessionState build() => _sessionState;

  void setSession(VoiceSessionState next) {
    _sessionState = next;
    state = next;
  }
}

class _FakeChannelListViewModel extends ChannelListViewModel {
  @override
  ChannelListState build() => const ChannelListState(
    guild: null,
    selectedChannelId: null,
    categories: [],
  );
}

class _FakeGuildListViewModel extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(
    guilds: <Guild>[Guild(id: _guildId, name: 'Test Guild')],
  );
}

class _FakeDmViewModel extends DmViewModel {
  @override
  DmViewState build() => const DmViewState(
    conversations: [],
    friendsList: [],
    activeTab: FriendsTab.online,
    searchQuery: '',
  );
}

/// Records what the app put on the clipboard.
class _ClipboardSpy {
  _ClipboardSpy() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (
          MethodCall call,
        ) async {
          if (call.method == 'Clipboard.setData') {
            final Map<Object?, Object?> args =
                call.arguments as Map<Object?, Object?>;
            writes.add(args['text'] as String?);
          }
          return null;
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null),
    );
  }

  final List<String?> writes = <String?>[];
}

Future<_MutableVoiceSession> _pump(
  WidgetTester tester, {
  required Widget child,
  required String? code,
  VoiceFailureRecord? record,
  double? width,
}) async {
  if (width != null) {
    tester.view
      ..physicalSize = Size(width, 400)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }
  final FluxerDatabase db = openTestDatabase();
  final FakeGatewayConnection gateway = FakeGatewayConnection();
  addTearDown(gateway.dispose);
  final _MutableVoiceSession session = _MutableVoiceSession();
  const Channel channel = Channel(
    id: _channelId,
    guildId: _guildId,
    name: 'Lobby',
    type: ChannelType.guildVoice,
    parentId: 'cat1',
  );
  final colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(db),
        voiceSessionProvider.overrideWith(() => session),
        voicePipOnSessionCallRouteProvider.overrideWithValue(false),
        channelByIdProvider(
          _channelId,
        ).overrideWith((ref) => Stream<Channel?>.value(channel)),
        channelListViewModelProvider.overrideWith(
          _FakeChannelListViewModel.new,
        ),
        guildListViewModelProvider.overrideWith(_FakeGuildListViewModel.new),
        dmViewModelProvider.overrideWith(_FakeDmViewModel.new),
        gatewayConnectionProvider.overrideWithValue(gateway),
        instanceRuntimeConfigProvider.overrideWithValue(
          InstanceRuntimeConfig.defaults,
        ),
      ],
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Scaffold(body: child),
      ),
    ),
  );
  final ProviderContainer container = ProviderScope.containerOf(
    tester.element(find.byType(Scaffold)),
  );
  if (record != null) {
    container.read(voiceFailureRecordProvider.notifier).record(record);
  }
  session.setSession(
    VoiceSessionState(
      errorMessage: code,
      connectFailed: code != null,
      guildId: _guildId,
      channelId: _channelId,
    ),
  );
  await tester.pump();
  await tester.pump();
  return session;
}

Future<void> _dispose(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
}

ProviderContainer _container(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(Scaffold)));

void main() {
  setUpAll(_loadAppFont);

  group('call bar', () {
    for (final double width in <double>[360, 320]) {
      for (final MapEntry<String, String> entry in _callBarSentences.entries) {
        testWidgets('${entry.key} at $width px: whole short sentence and '
            'button, no overflow', (WidgetTester tester) async {
          await _pump(
            tester,
            child: const VoiceCallBar(),
            code: entry.key,
            record: _record(entry.key),
            width: width,
          );
          expect(tester.takeException(), isNull);
          expect(find.text(entry.value), findsOneWidget);
          expect(
            _cutShort(tester, entry.value),
            isFalse,
            reason: 'the call bar must show the whole sentence',
          );
          expect(
            find.text(testL10n.partyVoiceCopyErrorDetails),
            findsOneWidget,
          );
          expect(find.text(testL10n.voiceConnectionDismiss), findsOneWidget);
          await _dispose(tester);
        });
      }
    }

    testWidgets('the transport failure keeps its sentence and gets the '
        'button from a made-up record', (WidgetTester tester) async {
      await _pump(
        tester,
        child: const VoiceCallBar(),
        code: kVoiceSessionErrorTransportFailed,
        width: 320,
      );
      expect(tester.takeException(), isNull);
      expect(find.text(testL10n.voiceJoinCallFailed), findsOneWidget);
      expect(find.text(testL10n.partyVoiceCopyErrorDetails), findsOneWidget);
      await _dispose(tester);
    });

    testWidgets('the button sits below the sentence and takes the tap from '
        'the bar', (WidgetTester tester) async {
      final _ClipboardSpy clipboard = _ClipboardSpy();
      await _pump(
        tester,
        child: const VoiceCallBar(),
        code: kVoiceSessionErrorPartyTls,
        record: _record(kVoiceSessionErrorPartyTls),
        width: 320,
      );
      final Finder sentence = find.text(testL10n.partyVoiceErrorTlsShort);
      final Finder button = find.text(testL10n.partyVoiceCopyErrorDetails);
      expect(
        tester.getTopLeft(button).dy,
        greaterThan(tester.getBottomLeft(sentence).dy - 1),
      );
      await tester.tap(button);
      await tester.pump();
      expect(clipboard.writes, hasLength(1));
      expect(clipboard.writes.single, startsWith('Party voice: cause='));
      await _dispose(tester);
    });

    testWidgets('the full sentences would be cut short in the bar, so the '
        'fit check can fail', (WidgetTester tester) async {
      await _pump(
        tester,
        child: const VoiceCallBar(),
        code: testL10n.partyVoiceErrorMediaBlocked,
        width: 360,
      );
      expect(_cutShort(tester, testL10n.partyVoiceErrorMediaBlocked), isTrue);
      await _dispose(tester);
    });

    testWidgets('no button for an error without a record', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        child: const VoiceCallBar(),
        code: kVoiceSessionErrorMicPublish,
      );
      expect(find.text(testL10n.voiceConnectionDismiss), findsOneWidget);
      expect(find.text(testL10n.partyVoiceCopyErrorDetails), findsNothing);
      await _dispose(tester);
    });

    testWidgets('a stale record does not show the button', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        child: const VoiceCallBar(),
        code: kVoiceSessionErrorPartyTls,
        record: _record(kVoiceSessionErrorPartyMediaBlocked),
      );
      expect(find.text(testL10n.partyVoiceErrorTlsShort), findsOneWidget);
      expect(find.text(testL10n.partyVoiceCopyErrorDetails), findsNothing);
      await _dispose(tester);
    });
  });

  group('join error banner', () {
    for (final MapEntry<String, String> entry in _partyCodes.entries) {
      testWidgets('${entry.key} at 320 px: the full sentence, uncut', (
        WidgetTester tester,
      ) async {
        await _pump(
          tester,
          child: VoiceJoinErrorBanner(message: entry.key),
          code: entry.key,
          record: _record(entry.key),
          width: 320,
        );
        expect(tester.takeException(), isNull);
        expect(find.text(entry.value), findsOneWidget);
        expect(_cutShort(tester, entry.value), isFalse);
        await _dispose(tester);
      });
    }

    testWidgets('shows the button below the sentence when a record is '
        'visible', (WidgetTester tester) async {
      await _pump(
        tester,
        child: const VoiceJoinErrorBanner(
          message: kVoiceSessionErrorPartyMediaBlocked,
        ),
        code: kVoiceSessionErrorPartyMediaBlocked,
        record: _record(kVoiceSessionErrorPartyMediaBlocked),
        width: 320,
      );
      expect(tester.takeException(), isNull);
      final Finder sentence = find.text(testL10n.partyVoiceErrorMediaBlocked);
      final Finder button = find.text(testL10n.partyVoiceCopyErrorDetails);
      expect(sentence, findsOneWidget);
      expect(button, findsOneWidget);
      expect(
        tester.getTopLeft(button).dy,
        greaterThan(tester.getBottomLeft(sentence).dy - 1),
      );
      await _dispose(tester);
    });

    testWidgets('no button when the banner shows another error than the '
        'session', (WidgetTester tester) async {
      await _pump(
        tester,
        child: const VoiceJoinErrorBanner(message: kVoiceSessionErrorPartyTls),
        code: kVoiceSessionErrorPartyMediaBlocked,
        record: _record(kVoiceSessionErrorPartyMediaBlocked),
      );
      expect(find.text(testL10n.partyVoiceCopyErrorDetails), findsNothing);
      await _dispose(tester);
    });
  });

  group('button', () {
    testWidgets('renders nothing without a visible record', (
      WidgetTester tester,
    ) async {
      await _pump(tester, child: const VoiceFailureCopyButton(), code: null);
      expect(find.byType(TextButton), findsNothing);
      expect(find.text(testL10n.partyVoiceCopyErrorDetails), findsNothing);
      await _dispose(tester);
    });

    testWidgets('tapping copies the line and shows the toast', (
      WidgetTester tester,
    ) async {
      final _ClipboardSpy clipboard = _ClipboardSpy();
      await _pump(
        tester,
        child: const VoiceFailureCopyButton(),
        code: kVoiceSessionErrorPartyMediaBlocked,
        record: _record(kVoiceSessionErrorPartyMediaBlocked),
      );
      await tester.tap(find.text(testL10n.partyVoiceCopyErrorDetails));
      await tester.pump();

      final String expected =
          'Party voice: cause=udp_blocked stage=media '
          'error=MediaConnectException http=- gateway=connected offline=no '
          'e2ee=yes transport=livekit '
          'platform=${defaultTargetPlatform.name} at=2026-12-11T10:04:05Z '
          'msg="Ice connection failed"';
      expect(clipboard.writes, <String?>[expected]);
      final List<ToastEntry> toasts = _container(tester).read(toastProvider);
      expect(
        toasts.map((ToastEntry e) => e.toast.message),
        contains(testL10n.partyVoiceErrorDetailsCopied),
      );
      await _dispose(tester);
    });

    testWidgets('is a button labelled by its text', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await _pump(
        tester,
        child: const VoiceFailureCopyButton(),
        code: kVoiceSessionErrorPartyNoNetwork,
        record: _record(kVoiceSessionErrorPartyNoNetwork),
      );
      expect(
        tester.getSemantics(find.bySemanticsLabel('Copy details')),
        isSemantics(label: 'Copy details', isButton: true),
      );
      expect(find.byTooltip('Copy details'), findsNothing);
      final Size size = tester.getSize(find.byType(TextButton));
      expect(size.height, greaterThanOrEqualTo(kMinInteractiveDimension - 8));
      semantics.dispose();
      await _dispose(tester);
    });
  });
}
