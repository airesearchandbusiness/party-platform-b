import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/voice_diagnosis/voice_failure_redaction.dart';

const String _r = kVoiceRedacted;

void main() {
  group('real error shapes', () {
    test('a certificate failure keeps its useful words', () {
      const String raw =
          'HandshakeException: Handshake error in client (OS Error: \n'
          '\tCERTIFICATE_VERIFY_FAILED: unable to get local issuer '
          'certificate(handshake.cc:393))';
      expect(
        redactVoiceErrorText(raw, maxLength: 500),
        'HandshakeException: Handshake error in client (OS Error: '
        'CERTIFICATE_VERIFY_FAILED: unable to get local issuer '
        'certificate(handshake.cc:393))',
      );
    });

    test('a refused connection loses its address, port and token', () {
      const String raw =
          'ClientException with SocketException: Connection refused (OS '
          'Error: Connection refused, errno = 111), address = '
          '65.109.219.246, port = 8443, '
          'uri=https://65.109.219.246:8443/rtc/validate?access_token='
          'eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiIxMjMifQ.c2lnbmF0dXJl'
          '&auto_subscribe=1';
      final String out = redactVoiceErrorText(raw, maxLength: 500);
      expect(
        out,
        'ClientException with SocketException: Connection refused (OS '
        'Error: Connection refused, errno = 111), address = $_r, port = '
        '8443, uri=$_r',
      );
      expect(out, isNot(contains('65.109')));
      expect(out, isNot(contains('eyJ')));
      expect(out, isNot(contains('access_token')));
    });

    test('an HTTP body with a snowflake loses the ID', () {
      const String raw =
          'LiveKit Exception: [ConnectException] {"code":"not_found", '
          '"message":"channel 1234567890123456789 not found for user '
          '987654321098765432"}';
      final String out = redactVoiceErrorText(raw, maxLength: 500);
      expect(out, isNot(contains('1234567890123456789')));
      expect(out, isNot(contains('987654321098765432')));
      expect(out, contains('channel $_r not found for user $_r'));
    });
  });

  test('a cut never leaves half an emoji', () {
    expect(redactVoiceErrorText('ab🎮cd', maxLength: 4), 'ab…');
    expect(redactVoiceErrorText('ab🎮cd', maxLength: 5), 'ab🎮…');
  });

  group('each kind of secret', () {
    final List<(String, String, String)> table = <(String, String, String)>[
      ('IPv4 with port', 'to 10.0.0.5:7881 failed', 'to $_r failed'),
      ('IPv4', 'host 192.168.1.20 down', 'host $_r down'),
      ('IPv6', 'host 2001:db8:85a3::8a2e:370:7334 down', 'host $_r down'),
      ('IPv6 with brackets and port', 'to [::1]:7881 failed', 'to $_r failed'),
      ('IPv6 compressed', 'from fe80::1 x', 'from $_r x'),
      (
        'IPv4-mapped IPv6',
        'address = ::ffff:192.168.1.20, port = 443',
        'address = $_r, port = 443',
      ),
      ('IPv6 with a zone', 'from fe80::1%wlan0 x', 'from $_r x'),
      (
        'failed host lookup',
        "Failed host lookup: 'voice.myclan.example' (OS Error: x)",
        "Failed host lookup: '$_r' (OS Error: x)",
      ),
      (
        'host name address',
        'address = lk.myclan.example, port = 44312',
        'address = $_r, port = 44312',
      ),
      ('host name with port', 'to voice.example.org:7881.', 'to $_r.'),
      (
        'source file names stay',
        'at websocket.dart and handshake.cc:393',
        'at websocket.dart and handshake.cc:393',
      ),
      ('wss URL', 'wss://voice.example.org/rtc?x=1 closed', '$_r closed'),
      ('ws URL', 'ws://10.0.0.1:7880/rtc closed', '$_r closed'),
      ('http URL', 'GET http://a.example/b failed', 'GET $_r failed'),
      ('Bearer', 'Authorization: Bearer abc.def-123 x', 'Authorization: $_r x'),
      (
        'JWT alone',
        'token eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiIxIn0.sig_-x end',
        'token $_r end',
      ),
      ('snowflake', 'user 123456789012345 joined', 'user $_r joined'),
      (
        'short numbers stay',
        'errno = 111, port = 8443',
        'errno = 111, port = 8443',
      ),
      ('email', 'mail a.b+c@example.co.uk now', 'mail $_r now'),
      (
        'Windows home path',
        r'at C:\Users\Alice\AppData\Local\party\log.txt line',
        'at $_r line',
      ),
      ('Linux home path', 'at /home/alice/.config/party x', 'at $_r x'),
      ('macOS home path', 'at /Users/alice/Library/x y', 'at $_r y'),
      ('newlines and tabs', 'one\ntwo\r\n\tthree', 'one two three'),
    ];
    for (final (String name, String raw, String expected) in table) {
      test(name, () {
        expect(redactVoiceErrorText(raw, maxLength: 500), expected);
      });
    }
  });

  group('length', () {
    test('cut to maxLength with an ellipsis', () {
      final String out = redactVoiceErrorText('a' * 200);
      expect(out.length, 120);
      expect(out.endsWith('…'), isTrue);
    });

    test('a short text is kept whole', () {
      expect(
        redactVoiceErrorText('Ice connection failed'),
        'Ice connection failed',
      );
    });

    test('redaction happens before the cut, so no partial token leaks', () {
      final String out = redactVoiceErrorText(
        'x' * 100 + ' wss://voice.example.org/rtc?access_token=secret',
      );
      expect(out, isNot(contains('secret')));
      expect(out, isNot(contains('voice.example')));
    });
  });
}
