// Runs the ready check of the call this device is in.
//
// Trust and quiet rules (the decisions are in ready_check_decision.dart):
// - A check is bound to a message id the server gave out. The text only
//   decides whether a message looks like a check; it is never shown.
// - Another person's check shows the bar and nothing else: no toast, sound,
//   flash, tray change or focus change. A screen reader is told once that it
//   began and once how it ended, unless the player is on Do Not Disturb or
//   streaming with notifications off.
// - Toasts answer only the player's own start, answer or cancel.
// - Logs name the kind of an error, never a person, a channel or a text.

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_session_recovery_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/streamer_mode_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/party/prefs/party_setting.dart';
import 'package:fluxer_app/party/ready_check/ready_check_decision.dart';
import 'package:fluxer_app/party/ready_check/ready_check_message.dart';
import 'package:fluxer_app/party/ready_check/ready_check_model.dart';
import 'package:fluxer_app/party/ready_check/ready_check_reactions.dart';
import 'package:fluxer_app/party/ready_check/ready_check_seams.dart';
import 'package:fluxer_app/party/ready_check/ready_check_settings.dart';
import 'package:fluxer_app/party/ready_check/ready_check_text.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

/// How many own nonces are remembered, so a late MESSAGE_CREATE of an own
/// send is still known to be this device's.
const int _kOwnNonces = 16;

/// The ready check of the current call.
final NotifierProvider<ReadyCheckController, ReadyCheckState>
readyCheckControllerProvider =
    NotifierProvider<ReadyCheckController, ReadyCheckState>(
      ReadyCheckController.new,
      name: 'readyCheckControllerProvider',
    );

typedef ReadyCheckActivityState = ({bool running, bool starting});

/// Whether a check is running or starting, for the start controls. The
/// controller writes it. The controls watch this instead of the controller,
/// so that showing a button does not start the machinery behind it.
class ReadyCheckActivity extends Notifier<ReadyCheckActivityState> {
  @override
  ReadyCheckActivityState build() => (running: false, starting: false);

  void _follow(ReadyCheckState check) =>
      state = (running: check.hasLiveCheck, starting: check.starting);
}

final NotifierProvider<ReadyCheckActivity, ReadyCheckActivityState>
readyCheckActivityProvider =
    NotifierProvider<ReadyCheckActivity, ReadyCheckActivityState>(
      ReadyCheckActivity.new,
      name: 'readyCheckActivityProvider',
    );

/// Shell binding: keeps the controller listening while Party is hidden.
final Provider<void> readyCheckBindingProvider = Provider<void>((Ref ref) {
  ref.listen<ReadyCheckState>(readyCheckControllerProvider, (_, _) {});
}, name: 'readyCheckBindingProvider');

/// One start by this device, from the click until both reactions are on.
class _StartRun {
  _StartRun(this.nonce);

  final String nonce;

  /// Known from the send's answer or, if that is faster, from the gateway.
  String? messageId;

  /// Reactions that arrived before the check was on screen.
  final List<ReadyCheckDelta> early = <ReadyCheckDelta>[];

  /// The message was cancelled or deleted: post nothing more on it.
  bool over = false;
}

/// The player's answers to one check, sent one request at a time.
class _AnswerRun {
  _AnswerRun(this.messageId, this.wanted);

  final String messageId;

  /// The newest choice not sent yet.
  ReadyAnswer? wanted;
}

/// One fetch of the reactor lists, with what changed while it ran.
class _SnapshotFetch {
  _SnapshotFetch(this.messageId);

  final String messageId;
  final List<ReadyCheckDelta> since = <ReadyCheckDelta>[];
}

class ReadyCheckController extends Notifier<ReadyCheckState> {
  /// Same as [state], but also readable while [build] runs.
  ReadyCheckState _s = const ReadyCheckState();

  ReadyCheckCall? _call;

  /// Grows whenever the call changes; work begun in an older one stops.
  int _generation = 0;

  final List<ProviderSubscription<Object?>> _callSubs =
      <ProviderSubscription<Object?>>[];
  ProviderSubscription<Stream<GatewayEvent>?>? _eventsSub;
  StreamSubscription<GatewayEvent>? _events;
  StreamSubscription<ReadyCheckOwnReactions>? _ownReactionsSub;
  ReadyCheckOwnReactions? _ownReactions;
  Timer? _timeoutTimer;
  Timer? _lingerTimer;

  /// The timeout timer of the check on screen has fired. Kept, because the
  /// check can have to wait for the connection before it ends.
  bool _timeIsUp = false;

  _StartRun? _startRun;
  _AnswerRun? _answerRun;
  _SnapshotFetch? _fetch;
  final List<String> _ownNonces = <String>[];
  final Map<String, DateTime> _lastSurfacedAt = <String, DateTime>{};
  final Map<String, DateTime> _hiddenUntil = <String, DateTime>{};

  /// The last check the player hid while it ran.
  ({String messageId, DateTime startedAt})? _hiddenCheck;

  /// Kept across calls: leaving and coming back must not shorten the wait,
  /// or the next check would be ignored by everyone else.
  final Map<ReadyCheckCall, DateTime> _lastStartAt =
      <ReadyCheckCall, DateTime>{};

  @override
  ReadyCheckState build() {
    _generation++;
    _s = const ReadyCheckState();
    ref
      ..onDispose(_detach)
      ..listen<ReadyCheckCall?>(
        readyCheckCallProvider,
        (_, ReadyCheckCall? next) => _guard(() => _onCallChanged(next)),
      );
    _guard(() => _call = ref.read(readyCheckCallProvider));
    if (_call != null) {
      // Attaching asks for a community sync, and a build may not change
      // another provider.
      final int generation = _generation;
      scheduleMicrotask(() {
        if (_isCurrent(generation)) {
          _guard(_attach);
        }
      });
    }
    return _s;
  }

  // --- The player's actions -------------------------------------------------

  /// Starts a check, or says in a toast why it cannot.
  Future<void> start() async {
    final ReadyCheckStartBlockKind? visible = _visibleBlock();
    if (visible != null) {
      _toast(readyCheckBlockText(_l10n, ReadyCheckStartBlock(visible)));
      return;
    }
    final ReadyCheckCall call = _call!;
    final int generation = _generation;
    // Before anything is awaited, so a second click finds it.
    _set(ReadyCheckState(starting: true, check: _s.check));
    _syncListening();
    String? startedId;
    try {
      startedId = await _start(call, generation);
    } on Object catch (error) {
      _warn('start', error);
      if (_isCurrent(generation)) {
        _toastError(_l10n.partyReadyCheckErrorSend);
      }
    } finally {
      if (_isCurrent(generation)) {
        _startRun = null;
        _set(ReadyCheckState(check: _s.check, sendingAnswer: _s.sendingAnswer));
        _syncListening();
      }
    }
    if (startedId != null && _isCurrent(generation)) {
      await _fetchSnapshot(startedId);
    }
  }

  /// Sends the player's answer to someone else's check. The tally follows
  /// only once the server has it.
  Future<void> answer(ReadyAnswer answer) async {
    final ReadyCheck? check = _s.check;
    final ReadyCheckCall? call = _call;
    if (check == null || call == null || check.initiatorId == call.accountId) {
      return;
    }
    final _AnswerRun? running = _answerRun;
    if (running != null && running.messageId == check.messageId) {
      running.wanted = answer;
      _setSending(answer);
      return;
    }
    final ReadyCheckVote vote = check.votes.of(call.accountId);
    if (vote.latest == answer && !vote.holds(answer.opposite)) {
      return;
    }
    final _AnswerRun run = _AnswerRun(check.messageId, answer);
    final int generation = _generation;
    _answerRun = run;
    _setSending(answer);
    try {
      await _sendAnswers(run, call, generation);
    } finally {
      if (_isCurrent(generation) && identical(_answerRun, run)) {
        _answerRun = null;
        _setSending(null);
      }
    }
  }

  /// Ends the check this device started, for everyone, by deleting its
  /// message.
  Future<void> cancel() async {
    final ReadyCheck? check = _s.check;
    if (check == null || !check.startedByThisDevice || !check.isLive) {
      return;
    }
    final int generation = _generation;
    _startRun?.over = true;
    _clearCheck();
    try {
      await ref
          .read(readyCheckApiProvider)
          .delete(channelId: check.call.channelId, messageId: check.messageId);
    } on Object catch (error) {
      _warn('cancel', error);
      if (_isCurrent(generation)) {
        _toastError(_l10n.partyReadyCheckErrorCancel);
      }
    }
  }

  /// Takes the bar off this device. For someone else's running check, their
  /// next ones stay away for a while too.
  void hide() {
    final ReadyCheck? check = _s.check;
    if (check == null) {
      return;
    }
    if (check.isLive) {
      _hiddenCheck = (messageId: check.messageId, startedAt: check.startedAt);
      if (check.initiatorId != _call?.accountId) {
        _hiddenUntil[check.initiatorId] = _now().add(kReadyCheckHideAuthorFor);
      }
    }
    _clearCheck();
  }

  /// Whether a check the player hid may still be running. Its answers are
  /// not followed, so this lasts until its time is up or it is deleted.
  bool get hiddenCheckRunning =>
      readyCheckRemaining(
        since: _hiddenCheck?.startedAt,
        length: kReadyCheckTimeout,
        now: _now(),
      ) >
      Duration.zero;

  /// Why the key neither answers nor starts after hiding a check.
  void explainHiddenCheck() => _toast(_l10n.partyReadyCheckKeyHidden);

  // --- Starting -------------------------------------------------------------

  ReadyCheckStartBlockKind? _visibleBlock() => decideReadyCheckVisibleBlock(
    connected: _call != null && ref.read(readyCheckConnectedProvider),
    online: _call != null && ref.read(readyCheckOnlineProvider)(),
    checkRunning: _s.hasLiveCheck,
    starting: _s.starting,
    othersInCall: _othersInCall(),
  );

  int _othersInCall() {
    final ReadyCheckCall? call = _call;
    return call == null
        ? 0
        : ref
              .read(readyCheckRosterProvider)
              .ids
              .where((String id) => id != call.accountId)
              .length;
  }

  /// Posts and seeds one check. Returns its message id when it is up, null
  /// when it stopped on the way; whatever had to be said has been said.
  Future<String?> _start(ReadyCheckCall call, int generation) async {
    ref.read(readyCheckGuildSyncProvider)(call);
    final ReadyCheckStartContext context = await ref.read(
      readyCheckStartContextProvider,
    )(call);
    if (!_isCurrent(generation)) {
      return null;
    }
    final ReadyCheckStartBlock? block = decideReadyCheckStart(
      ReadyCheckStartInput(
        connected: ref.read(readyCheckConnectedProvider),
        online: ref.read(readyCheckOnlineProvider)(),
        checkRunning: _s.hasLiveCheck,
        starting: false,
        othersInCall: _othersInCall(),
        isGuild: call.guildId != null,
        permissionBits: context.permissionBits,
        composerAllowed: context.composerAllowed,
        recipientIsBotOrSystem: context.recipientIsBotOrSystem,
        slowModeRemaining: context.slowModeRemaining,
        cooldownRemaining: readyCheckRemaining(
          since: _lastStartAt[call],
          length: kReadyCheckStartCooldown,
          now: _now(),
        ),
      ),
    );
    if (block != null) {
      _toast(readyCheckBlockText(_l10n, block));
      return null;
    }
    final _StartRun run = _StartRun(ref.read(readyCheckNonceProvider)());
    _startRun = run;
    _ownNonces.add(run.nonce);
    if (_ownNonces.length > _kOwnNonces) {
      _ownNonces.removeAt(0);
    }
    _lastStartAt
      ..removeWhere(
        (_, DateTime at) => _now().difference(at) >= kReadyCheckStartCooldown,
      )
      ..[call] = _now();
    final String? messageId = await _send(run, call, generation);
    if (messageId == null || !_isCurrent(generation) || run.over) {
      return null;
    }
    run.messageId = messageId;
    _show(
      ReadyCheck(
        call: call,
        messageId: messageId,
        initiatorId: call.accountId,
        startedByThisDevice: true,
        startedAt: _now(),
        votes: applyReadyCheckDeltas(const ReadyCheckVotes(), run.early),
      ),
    );
    return await _seed(run, messageId, call, generation) ? messageId : null;
  }

  /// Sends the message once. A send that failed without an answer from the
  /// server may have worked, so it is looked for, never repeated.
  Future<String?> _send(
    _StartRun run,
    ReadyCheckCall call,
    int generation,
  ) async {
    final ReadyCheckApi api = ref.read(readyCheckApiProvider);
    final String content = readyCheckMessageContent(_l10n);
    try {
      return await api.send(
        channelId: call.channelId,
        content: content,
        nonce: run.nonce,
      );
    } on Object catch (error) {
      _warn('send', error);
      if (!_isCurrent(generation)) {
        return null;
      }
      final Duration? slowMode = readyCheckSlowModeFrom(error);
      if (slowMode != null) {
        _lastStartAt.remove(call);
        _toast(
          readyCheckBlockText(
            _l10n,
            ReadyCheckStartBlock(
              ReadyCheckStartBlockKind.slowMode,
              remaining: slowMode,
            ),
          ),
        );
        return null;
      }
      if (readyCheckSendWasRefused(error)) {
        _lastStartAt.remove(call);
        _toastError(_l10n.partyReadyCheckErrorSend);
        return null;
      }
    }
    if (run.over) {
      return null;
    }
    final String? echoed = run.messageId;
    if (echoed != null) {
      return echoed;
    }
    String? found;
    try {
      found = await api.findSent(
        channelId: call.channelId,
        content: content,
        nonce: run.nonce,
      );
    } on Object catch (error) {
      _warn('lookup', error);
    }
    if (!_isCurrent(generation) || run.over) {
      return null;
    }
    // The gateway may have brought it during the lookup.
    final String? id = found ?? run.messageId;
    if (id == null) {
      _toastError(_l10n.partyReadyCheckErrorSend);
    }
    return id;
  }

  /// Puts both reactions on the message. Without them friends on other
  /// clients have nothing to click, so if that fails the check is undone.
  Future<bool> _seed(
    _StartRun run,
    String messageId,
    ReadyCheckCall call,
    int generation,
  ) async {
    final ReadyCheckApi api = ref.read(readyCheckApiProvider);
    for (final ReadyAnswer answer in ReadyAnswer.values) {
      for (int attempt = 0; ; attempt++) {
        Object? failure;
        try {
          await api.react(
            channelId: call.channelId,
            messageId: messageId,
            answer: answer,
          );
        } on Object catch (error) {
          failure = error;
        }
        if (!_isCurrent(generation) || run.over) {
          return false;
        }
        if (failure == null) {
          break;
        }
        _warn('reaction', failure);
        if (readyCheckMessageIsGone(failure)) {
          _endDeleted(messageId);
          return false;
        }
        if (attempt == 0) {
          continue;
        }
        run.over = true;
        if (_s.check?.messageId == messageId) {
          _clearCheck();
        }
        _toastError(_l10n.partyReadyCheckErrorReactions);
        try {
          await api.delete(channelId: call.channelId, messageId: messageId);
        } on Object catch (error) {
          _warn('undo', error);
        }
        return false;
      }
    }
    return true;
  }

  // --- Answering ------------------------------------------------------------

  Future<void> _sendAnswers(
    _AnswerRun run,
    ReadyCheckCall call,
    int generation,
  ) async {
    final ReadyCheckApi api = ref.read(readyCheckApiProvider);
    final String selfId = call.accountId;
    // Followed here as well, so that a check hidden meanwhile still ends
    // with one reaction.
    ReadyCheckVotes own = ReadyCheckVotes(<String, ReadyCheckVote>{
      selfId: ?_s.check?.votes.byUser[selfId],
    });
    bool onScreen() => _s.check?.messageId == run.messageId;
    ReadyCheckVote vote() =>
        onScreen() ? _s.check!.votes.of(selfId) : own.of(selfId);
    void confirm(ReadyCheckDelta delta) {
      own = applyReadyCheckDeltas(own, <ReadyCheckDelta>[delta]);
      _applyDeltas(run.messageId, <ReadyCheckDelta>[delta]);
    }

    while (true) {
      final ReadyAnswer? want = run.wanted;
      if (want == null) {
        return;
      }
      run.wanted = null;
      if (!vote().holds(want)) {
        Object? failure;
        try {
          await api.react(
            channelId: call.channelId,
            messageId: run.messageId,
            answer: want,
          );
        } on Object catch (error) {
          failure = error;
        }
        if (!_isCurrent(generation)) {
          return;
        }
        if (failure != null) {
          _warn('answer', failure);
          if (readyCheckMessageIsGone(failure)) {
            _endDeleted(run.messageId);
            return;
          }
          if (run.wanted != null) {
            continue;
          }
          if (onScreen()) {
            _toastError(_l10n.partyReadyCheckErrorAnswer);
          }
          return;
        }
        confirm(ReadyCheckAdd(selfId, want));
      }
      if (run.wanted != null && run.wanted != want) {
        // Changed again meanwhile: the reaction about to go is wanted.
        continue;
      }
      for (int attempt = 0; attempt < 2; attempt++) {
        if (!vote().holds(want.opposite)) {
          break;
        }
        Object? failure;
        try {
          await api.unreact(
            channelId: call.channelId,
            messageId: run.messageId,
            answer: want.opposite,
          );
        } on Object catch (error) {
          failure = error;
        }
        if (!_isCurrent(generation)) {
          return;
        }
        if (failure == null) {
          confirm(ReadyCheckRemove(selfId, want.opposite));
          break;
        }
        _warn('answer cleanup', failure);
        if (readyCheckMessageIsGone(failure)) {
          _endDeleted(run.messageId);
          return;
        }
      }
    }
  }

  // --- Events ---------------------------------------------------------------

  void _onEvent(GatewayEvent event) => _guard(() {
    final ReadyCheckCall? call = _call;
    if (call == null) {
      return;
    }
    switch (event) {
      case MessageCreateEvent():
        _onMessage(event, call);
      case MessageDeleteEvent(:final String channelId, :final String messageId):
        if (channelId == call.channelId) {
          _endDeleted(messageId);
        }
      case MessageDeleteBulkEvent(
        :final String channelId,
        :final List<String> ids,
      ):
        if (channelId == call.channelId) {
          ids.forEach(_endDeleted);
        }
      case MessageReactionAddEvent() ||
          MessageReactionAddManyEvent() ||
          MessageReactionRemoveEvent() ||
          MessageReactionRemoveAllEvent() ||
          MessageReactionRemoveEmojiEvent():
        final String? id = _s.check?.messageId;
        final _StartRun? run = _startRun;
        if (run?.messageId case final String starting when starting != id) {
          run!.early.addAll(
            readyCheckDeltas(
              event,
              channelId: call.channelId,
              messageId: starting,
            ),
          );
        }
        if (id != null) {
          _applyDeltas(
            id,
            readyCheckDeltas(event, channelId: call.channelId, messageId: id),
          );
        }
      default:
        break;
    }
  });

  void _onMessage(MessageCreateEvent event, ReadyCheckCall call) {
    final MessageResponseSchema message = event.message;
    if (message.channelId != call.channelId) {
      return;
    }
    final UserPartialResponse author = message.author;
    final String? nonce = message.nonce;
    final _StartRun? run = _startRun;
    if (run != null && author.id == call.accountId && nonce == run.nonce) {
      run.messageId ??= message.id;
      return;
    }
    final DateTime now = _now();
    final bool accepted = acceptReadyCheckMessage(
      ReadyCheckMessageInput(
        settingOn: ref.read(partySettingProvider(kPartyReadyChecks)),
        call: call,
        guildId: event.guildId,
        channelId: message.channelId,
        messageId: message.id,
        isDefaultType: message.type == MessageType.valueDefault,
        webhookId: message.webhookId,
        authorId: author.id,
        authorIsBotOrSystem: (author.bot ?? false) || (author.system ?? false),
        content: message.content,
        nonce: nonce,
        inCall: ref.read(readyCheckRosterProvider).contains(author.id),
        blocked: ref.read(blockedUserIdsProvider).contains(author.id),
        hiddenUntil: _hiddenUntil[author.id],
        lastSurfacedAt: _lastSurfacedAt[author.id],
        current: _s.check,
        starting: _s.starting,
        ownNonces: _ownNonces.toSet(),
        now: now,
      ),
    );
    if (!accepted) {
      return;
    }
    _lastSurfacedAt[author.id] = now;
    _show(
      ReadyCheck(
        call: call,
        messageId: message.id,
        initiatorId: author.id,
        startedByThisDevice: false,
        startedAt: readyCheckSentAt(message.id, now: now) ?? now,
      ),
    );
    if (author.id != call.accountId) {
      _announceForeign(
        readyCheckStartedAnnouncement(_l10n, _visibleName(author.id)),
      );
    }
  }

  // --- The check on screen --------------------------------------------------

  void _show(ReadyCheck check) {
    _dropCheckResources();
    _set(ReadyCheckState(starting: _s.starting, check: check));
    _syncListening();
    final Duration left = check.startedAt
        .add(kReadyCheckTimeout)
        .difference(_now());
    _timeoutTimer = ref.read(readyCheckTimerProvider)(
      left.isNegative ? Duration.zero : left,
      () => _guard(() {
        _timeIsUp = true;
        _evaluate();
      }),
    );
    if (check.initiatorId != check.call.accountId) {
      _watchOwnReactions(check);
    }
    _evaluate();
  }

  void _watchOwnReactions(ReadyCheck check) {
    _ownReactionsSub = ref
        .read(readyCheckOwnReactionsProvider)(check.call, check.messageId)
        .listen(
          (ReadyCheckOwnReactions next) => _guard(() {
            final List<ReadyCheckDelta> deltas = ownReactionDeltas(
              _ownReactions,
              next,
              check.call.accountId,
            );
            _ownReactions = next;
            _applyDeltas(check.messageId, deltas);
          }),
          onError: (Object error, StackTrace _) =>
              _warn('own reactions', error),
        );
  }

  void _applyDeltas(String messageId, List<ReadyCheckDelta> deltas) {
    if (deltas.isEmpty) {
      return;
    }
    if (_fetch case final _SnapshotFetch fetch
        when fetch.messageId == messageId) {
      fetch.since.addAll(deltas);
    }
    final ReadyCheck? check = _s.check;
    if (check == null || check.messageId != messageId) {
      return;
    }
    _setVotes(check, applyReadyCheckDeltas(check.votes, deltas));
  }

  void _setVotes(ReadyCheck check, ReadyCheckVotes votes) {
    if (identical(votes, check.votes) || votes == check.votes) {
      return;
    }
    _set(
      ReadyCheckState(
        starting: _s.starting,
        check: check.withVotes(votes),
        sendingAnswer: _s.sendingAnswer,
      ),
    );
    _evaluate();
  }

  /// Ends the check when everyone answered or its time is up.
  void _evaluate() {
    final ReadyCheck? check = _s.check;
    if (check == null || !check.isLive) {
      return;
    }
    final DateTime now = _now();
    final List<String> roster = ref.read(readyCheckRosterProvider).ids;
    final ReadyCheckPhase phase = decideReadyCheckPhase(
      check,
      roster,
      now: now,
      timeIsUp: _timeIsUp,
    );
    if (phase == ReadyCheckPhase.live) {
      return;
    }
    if (phase == ReadyCheckPhase.complete &&
        !ref.read(readyCheckOnlineProvider)()) {
      // While the connection is down or coming back, the list of people in
      // the call can be missing some. Wait until it is whole again.
      return;
    }
    _timeoutTimer?.cancel();
    _timeoutTimer = null;
    final ReadyCheck finished = check.finished(
      phase: phase,
      at: now,
      roster: roster,
    );
    _set(
      ReadyCheckState(
        starting: _s.starting,
        check: finished,
        sendingAnswer: _s.sendingAnswer,
      ),
    );
    final ReadyCheckTally tally = tallyReadyCheck(finished, roster);
    _lingerTimer = ref.read(readyCheckTimerProvider)(
      readyCheckLinger(tally, phase),
      () => _guard(_clearCheck),
    );
    final String outcome = _l10n.partyReadyCheckAnnounceOutcome(
      readyCheckSummary(_l10n, finished, tally),
    );
    if (check.initiatorId == check.call.accountId) {
      ref.read(readyCheckAnnouncerProvider)(outcome);
    } else {
      _announceForeign(outcome);
    }
  }

  /// Reads who reacted from the server, for what no event told this device.
  Future<void> _fetchSnapshot(String messageId) async {
    final ReadyCheck? check = _s.check;
    if (check == null || check.messageId != messageId) {
      return;
    }
    final int generation = _generation;
    final _SnapshotFetch fetch = _SnapshotFetch(messageId);
    _fetch = fetch;
    final ReadyCheckApi api = ref.read(readyCheckApiProvider);
    Future<List<String>> reactors(ReadyAnswer answer) => api.reactors(
      channelId: check.call.channelId,
      messageId: messageId,
      answer: answer,
    );
    List<List<String>>? lists;
    Object? failure;
    try {
      lists = await Future.wait(<Future<List<String>>>[
        reactors(ReadyAnswer.ready),
        reactors(ReadyAnswer.notReady),
      ]);
    } on Object catch (error) {
      failure = error;
    }
    if (!_isCurrent(generation) || !identical(_fetch, fetch)) {
      return;
    }
    _fetch = null;
    if (failure != null) {
      // The answers known so far stay.
      _warn('refresh', failure);
      if (readyCheckMessageIsGone(failure)) {
        _endDeleted(messageId);
      }
      return;
    }
    final ReadyCheck? now = _s.check;
    if (now == null || now.messageId != messageId) {
      return;
    }
    _setVotes(
      now,
      mergeSnapshot(
        votesFromSnapshot(
          readyIds: lists!.first,
          notReadyIds: lists.last,
          previous: now.votes,
        ),
        fetch.since,
      ),
    );
  }

  /// The message is gone, so its check is over on every device.
  void _endDeleted(String messageId) {
    if (_startRun case final _StartRun run when run.messageId == messageId) {
      run.over = true;
    }
    if (_hiddenCheck?.messageId == messageId) {
      _hiddenCheck = null;
    }
    if (_s.check?.messageId == messageId) {
      _clearCheck();
    }
  }

  void _clearCheck() {
    _dropCheckResources();
    _set(ReadyCheckState(starting: _s.starting));
    _syncListening();
  }

  void _dropCheckResources() {
    _timeoutTimer?.cancel();
    _timeoutTimer = null;
    _timeIsUp = false;
    _lingerTimer?.cancel();
    _lingerTimer = null;
    unawaited(_ownReactionsSub?.cancel());
    _ownReactionsSub = null;
    _ownReactions = null;
    _fetch = null;
  }

  // --- The call -------------------------------------------------------------

  void _onCallChanged(ReadyCheckCall? next) {
    if (next == _call) {
      return;
    }
    _generation++;
    _detach();
    _call = next;
    _startRun = null;
    _answerRun = null;
    _ownNonces.clear();
    _lastSurfacedAt.clear();
    _hiddenUntil.clear();
    _hiddenCheck = null;
    _set(const ReadyCheckState());
    _attach();
  }

  void _detach() {
    _dropCheckResources();
    for (final ProviderSubscription<Object?> sub in _callSubs) {
      sub.close();
    }
    _callSubs.clear();
    _stopListening();
  }

  void _attach() {
    if (_call == null) {
      return;
    }
    _callSubs.addAll(<ProviderSubscription<Object?>>[
      ref.listen<bool>(
        partySettingProvider(kPartyReadyChecks),
        (_, bool on) => _guard(() => _onSettingChanged(on: on)),
      ),
      ref.listen<ReadyCheckRoster>(
        readyCheckRosterProvider,
        (_, _) => _guard(_evaluate),
      ),
      // Listened to, not only read: the list loads when first asked for,
      // and must be there before the first message is.
      ref.listen<Set<String>>(
        blockedUserIdsProvider,
        (_, Set<String> blocked) => _guard(() {
          if (blocked.contains(_s.check?.initiatorId)) {
            _clearCheck();
          }
        }),
      ),
      // Raised after every READY and RESUMED. Not the ready flag: that one
      // turns on just before the list of synced communities is cleared.
      ref.listen<int>(gatewaySessionRecoveryProvider, (_, _) {
        _guard(_onRecovered);
      }),
    ]);
    _syncListening();
  }

  void _onSettingChanged({required bool on}) {
    final ReadyCheck? check = _s.check;
    if (!on && check != null && !check.startedByThisDevice) {
      _clearCheck();
      return;
    }
    _syncListening();
  }

  /// A new or resumed gateway session: answers may have been missed.
  void _onRecovered() {
    _syncGuild();
    if (_s.check case final ReadyCheck check) {
      unawaited(_fetchSnapshot(check.messageId));
    }
    _evaluate();
  }

  bool get _wantsEvents =>
      _call != null &&
      (ref.read(partySettingProvider(kPartyReadyChecks)) ||
          _s.starting ||
          (_s.check?.startedByThisDevice ?? false));

  void _syncGuild() {
    final ReadyCheckCall? call = _call;
    if (call != null && _wantsEvents) {
      ref.read(readyCheckGuildSyncProvider)(call);
    }
  }

  void _syncListening() {
    if (!_wantsEvents) {
      _stopListening();
      return;
    }
    if (_eventsSub != null) {
      return;
    }
    // The stream is another one after signing in again.
    final ProviderSubscription<Stream<GatewayEvent>?> sub = ref.listen(
      readyCheckEventsProvider,
      (_, Stream<GatewayEvent>? next) => _guard(() => _listenTo(next)),
    );
    _eventsSub = sub;
    _listenTo(sub.read());
    _syncGuild();
  }

  void _listenTo(Stream<GatewayEvent>? events) {
    unawaited(_events?.cancel());
    _events = events?.listen(
      _onEvent,
      onError: (Object error, StackTrace _) => _warn('events', error),
    );
  }

  void _stopListening() {
    _eventsSub?.close();
    _eventsSub = null;
    unawaited(_events?.cancel());
    _events = null;
  }

  // --- Small helpers --------------------------------------------------------

  FluxerLocalizations get _l10n => ref.read(appLocalizationsProvider);

  DateTime _now() => ref.read(readyCheckClockProvider)();

  bool _isCurrent(int generation) => ref.mounted && generation == _generation;

  void _set(ReadyCheckState next) {
    _s = next;
    state = next;
    ref.read(readyCheckActivityProvider.notifier)._follow(next);
  }

  void _setSending(ReadyAnswer? answer) => _set(
    ReadyCheckState(
      starting: _s.starting,
      check: _s.check,
      sendingAnswer: _s.check == null ? null : answer,
    ),
  );

  /// The person's name, or null when it is unknown or must not be said.
  String? _visibleName(String userId) =>
      ref.read(streamerModeProvider).shouldHidePersonalInformation
      ? null
      : ref.read(readyCheckRosterProvider).nameOf(userId);

  void _announceForeign(String message) {
    if (ref.read(readyCheckMayAnnounceProvider)()) {
      ref.read(readyCheckAnnouncerProvider)(message);
    }
  }

  void _toast(String message) => ref
      .read(toastProvider.notifier)
      .show(FluxerToast(message: message, variant: FluxerToastVariant.warning));

  void _toastError(String message) => ref
      .read(toastProvider.notifier)
      .show(FluxerToast(message: message, variant: FluxerToastVariant.danger));

  /// Runs [body]; a bug in here must never break the shell or the call.
  void _guard(void Function() body) {
    try {
      body();
    } on Object catch (error) {
      _warn('event', error);
    }
  }

  void _warn(String step, Object error) =>
      talker.warning('[Party][ReadyCheck] $step failed: ${error.runtimeType}');
}
