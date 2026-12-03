import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/shell/presentation/instance_compatibility_gate.dart';

void main() {
  test('the blocking update action opens Party releases, not Fluxer', () {
    final Uri url = Uri.parse(instanceCompatibilityUpdateUrl);
    expect(url.scheme, 'https');
    expect(url.host, 'github.com');
    expect(url.path, '/amirX01/party-platform/releases');
    expect(url.host, isNot(contains('fluxer')));
    expect(url.host, isNot('apps.apple.com'));
  });
}
