import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/voice_rejoin/last_voice_channel.dart';
import 'package:fluxer_app/party/voice_rejoin/rejoin_eligibility.dart';

const int _recordedAt = 1000000;
const LastVoiceChannel _record = LastVoiceChannel(
  guildId: 'g',
  channelId: 'c',
  channelName: 'squad',
  guildName: 'Night Raid',
  connectedAtMs: _recordedAt,
);

LastVoiceChannel? _offer({
  LastVoiceChannel? record = _record,
  int nowMs = _recordedAt + 60000,
  bool inVoice = false,
  bool pendingJoin = false,
  bool channelExists = true,
  bool canConnect = true,
  int? dismissedAtMs,
}) => rejoinOffer(
  record: record,
  nowMs: nowMs,
  inVoice: inVoice,
  pendingJoin: pendingJoin,
  channelExists: channelExists,
  canConnect: canConnect,
  dismissedAtMs: dismissedAtMs,
);

void main() {
  test('offers a fresh record when nothing stands in the way', () {
    expect(_offer(), _record);
  });

  test('no record, no offer', () {
    expect(_offer(record: null), isNull);
  });

  test('age: offered just under the limit, not at or over it', () {
    final int limit = kRejoinMaxAge.inMilliseconds;
    expect(kRejoinMaxAge, const Duration(days: 7));
    expect(_offer(nowMs: _recordedAt + limit - 1), _record);
    expect(_offer(nowMs: _recordedAt + limit), isNull);
    expect(_offer(nowMs: _recordedAt + limit * 2), isNull);
  });

  test('a record from the future (clock moved back) is still offered', () {
    expect(_offer(nowMs: _recordedAt - 5000), _record);
  });

  test('not while in voice', () {
    expect(_offer(inVoice: true), isNull);
  });

  test('not while a join waits for the connection', () {
    expect(_offer(pendingJoin: true), isNull);
  });

  test('not when the channel was deleted', () {
    expect(_offer(channelExists: false), isNull);
  });

  test('not without permission to connect', () {
    expect(_offer(canConnect: false), isNull);
  });

  test('a dismissal hides the record it was made on', () {
    expect(_offer(dismissedAtMs: _recordedAt + 10), isNull);
    expect(_offer(dismissedAtMs: _recordedAt), isNull);
  });

  test('a dismissal before the record was written does not hide it', () {
    expect(_offer(dismissedAtMs: _recordedAt - 10), _record);
  });

  test('the record round-trips through JSON and rejects bad shapes', () {
    expect(LastVoiceChannel.fromJson(_record.toJson()), _record);
    expect(LastVoiceChannel.fromJson(const <String, Object?>{}), isNull);
    expect(
      LastVoiceChannel.fromJson(const <String, Object?>{
        'guildId': 'g',
        'channelId': 'c',
        'connectedAtMs': 'yesterday',
      }),
      isNull,
    );
  });
}
