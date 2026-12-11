import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'test_http_overrides.dart';

void main() {
  test('tests run with the offline overrides', () {
    expect(HttpOverrides.current, isA<TestHttpOverrides>());
  });

  test(
    'a request to another host fails at once without a connection',
    () async {
      final HttpClient client = HttpClient();
      addTearDown(() => client.close(force: true));
      await expectLater(
        client.getUrl(Uri.parse('https://65.109.219.246:8443/api/v1/ip')),
        throwsA(
          isA<SocketException>().having(
            (SocketException e) => e.message,
            'message',
            contains('65.109.219.246:8443'),
          ),
        ),
      );
    },
  );

  test('a proxy on this machine does not open the way out', () async {
    final HttpClient client = HttpClient()
      ..findProxy = (Uri _) => 'PROXY 127.0.0.1:9';
    addTearDown(() => client.close(force: true));
    await expectLater(
      client.getUrl(Uri.parse('http://example.org/')),
      throwsA(
        isA<SocketException>().having(
          (SocketException e) => e.message,
          'message',
          contains('example.org:80'),
        ),
      ),
    );
  });

  test('a fake server on this machine is still reachable', () async {
    final HttpServer server = await HttpServer.bind(
      InternetAddress.loopbackIPv4,
      0,
    );
    addTearDown(() => server.close(force: true));
    server.listen((HttpRequest request) async {
      request.response.write('ok ${request.uri.path}');
      await request.response.close();
    });
    final HttpClient client = HttpClient();
    addTearDown(() => client.close(force: true));
    for (final String host in <String>['127.0.0.1', 'localhost']) {
      final HttpClientRequest request = await client.getUrl(
        Uri.parse('http://$host:${server.port}/ping'),
      );
      final HttpClientResponse response = await request.close();
      expect(await utf8.decodeStream(response), 'ok /ping');
    }
  });

  test('loopback hosts are recognised', () {
    for (final String host in <String>[
      'localhost',
      'LOCALHOST',
      '127.0.0.1',
      '127.1.2.3',
      '::1',
      '[::1]',
    ]) {
      expect(isTestLoopbackHost(host), isTrue, reason: host);
    }
    for (final String host in <String>[
      '65.109.219.246',
      'api.test',
      'example.org',
      '10.0.0.1',
      'localhost.example.org',
    ]) {
      expect(isTestLoopbackHost(host), isFalse, reason: host);
    }
  });

  test('the live harness host is allowed only when it is set', () {
    const Map<String, String> harness = <String, String>{
      'HARNESS_API_URL': 'http://harness.internal:8088',
    };
    expect(isTestAllowedHost('harness.internal', environment: harness), isTrue);
    expect(
      isTestAllowedHost(
        'harness.internal',
        environment: const <String, String>{},
      ),
      isFalse,
    );
    expect(isTestAllowedHost('65.109.219.246', environment: harness), isFalse);
    expect(
      isTestAllowedHost('localhost', environment: const <String, String>{}),
      isTrue,
    );
  });
}
