import 'dart:io';

/// The HTTP client of every test that does not start the widget binding.
///
/// Tests never reach the network. Many tests build the real API client,
/// which points at Party's live instance, and before this they sent real
/// requests to it from CI (sign-ins, registrations, messages), so a result
/// could depend on how that server answered. A connection to any host other
/// than this machine now fails at once with a [SocketException], the same
/// way it fails in a sandbox with no network. Fake servers on 127.0.0.1,
/// ::1 or localhost still work.
///
/// Limits:
/// - Tests that start the widget binding (testWidgets, or
///   ensureInitialized) get flutter_test's own mock instead, which answers
///   every request with an empty 400. That is offline too, but a fake
///   loopback server cannot be reached from those tests either.
/// - HTTPS to a loopback server must use a certificate the [SecurityContext]
///   trusts: the client's badCertificateCallback cannot be read back from
///   an [HttpClient], so it is not applied here. Use [SecureSocket] directly
///   for a self-signed server, as bundled_root_certificates_test does.
/// - The opt-in live tests under test/integration may reach the host in
///   HARNESS_API_URL when it is set.
class TestHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..userAgent = 'FluxerTest'
      ..connectionFactory = (Uri url, String? proxyHost, int? proxyPort) {
        // Judge the destination, not a proxy on this machine in front of it.
        if (!isTestAllowedHost(url.host)) {
          return Future<ConnectionTask<Socket>>.error(
            SocketException(
              'Connection refused: tests run offline and may only reach this '
              'machine (attempted ${url.host}:${url.port})',
              port: url.port,
            ),
          );
        }
        if (proxyHost != null && proxyPort != null) {
          return Socket.startConnect(proxyHost, proxyPort);
        }
        if (url.isScheme('https')) {
          return SecureSocket.startConnect(
            url.host,
            url.port,
            context: context,
          );
        }
        return Socket.startConnect(url.host, url.port);
      };
  }
}

/// Whether a test may connect to [host]: this machine, or the host of the
/// opt-in live harness in [environment]'s HARNESS_API_URL.
bool isTestAllowedHost(String host, {Map<String, String>? environment}) {
  if (isTestLoopbackHost(host)) {
    return true;
  }
  final String? harness =
      (environment ?? Platform.environment)['HARNESS_API_URL'];
  if (harness == null || harness.isEmpty) {
    return false;
  }
  final String? harnessHost = Uri.tryParse(harness)?.host;
  return harnessHost != null &&
      harnessHost.isNotEmpty &&
      harnessHost.toLowerCase() == host.toLowerCase();
}

/// Whether [host] names this machine.
bool isTestLoopbackHost(String host) {
  final String bare = host.startsWith('[') && host.endsWith(']')
      ? host.substring(1, host.length - 1)
      : host;
  if (bare.toLowerCase() == 'localhost') {
    return true;
  }
  return InternetAddress.tryParse(bare)?.isLoopback ?? false;
}
