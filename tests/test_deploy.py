"""The instance address is written out in several places; they have to agree."""
import re
import unittest
from pathlib import Path
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parents[1]
ENV_EXAMPLE = (ROOT / 'deploy' / 'fluxer.env.example').read_text()
SETTINGS_REFERENCE = ROOT / 'platform/fluxer_docs/src/content/docs/operator/settings.mdx'


def env_settings():
    return dict(re.findall(r'^(FLUXER_[A-Z0-9_]+)=(.*)$', ENV_EXAMPLE, re.MULTILINE))


def dart_constant(name):
    source = (ROOT / 'clients/native/lib/core/instance/instance_constants.dart').read_text()
    return re.search(rf"static const String {name} = '([^']*)';", source).group(1)


class DeploymentConsistencyTest(unittest.TestCase):
    def setUp(self):
        self.env = env_settings()
        self.origin = self.env['FLUXER_PUBLIC_ORIGIN']
        self.site = urlsplit(self.origin)

    def test_every_setting_exists_in_the_platform_reference(self):
        # A misspelled setting is ignored by the server without any error.
        documented = set(re.findall(r'<dt>`(FLUXER_[A-Z0-9_]+)`</dt>', SETTINGS_REFERENCE.read_text()))
        used = set(re.findall(r'^#?(FLUXER_[A-Z0-9_]+)=', ENV_EXAMPLE, re.MULTILINE))
        self.assertGreaterEqual(len(used), 18)
        self.assertEqual(sorted(used - documented), [])

    def test_public_addresses_share_one_origin(self):
        self.assertEqual(self.site.scheme, 'https')
        self.assertEqual(self.env['FLUXER_DOMAIN'], self.site.hostname)
        self.assertEqual(self.env['FLUXER_PUBLIC_PORT'], str(self.site.port))
        self.assertEqual(self.env['FLUXER_LIVEKIT_NODE_IP'], self.site.hostname)
        self.assertEqual(self.env['FLUXER_APP_ENDPOINT'], self.origin)
        self.assertEqual(self.env['FLUXER_API_ENDPOINT'], f'{self.origin}/api')
        self.assertEqual(self.env['FLUXER_API_CLIENT_ENDPOINT'], f'{self.origin}/api')
        websocket = self.origin.replace('https://', 'wss://', 1)
        self.assertEqual(self.env['FLUXER_GATEWAY_ENDPOINT'], f'{websocket}/gateway')
        self.assertEqual(self.env['FLUXER_LIVEKIT_URL'], f'{websocket}/livekit')

    def test_caddy_serves_the_origin_and_forwards_to_the_edge(self):
        caddyfile = (ROOT / 'deploy' / 'party.Caddyfile').read_text()
        self.assertRegex(caddyfile, rf'(?m)^{re.escape(self.origin)} \{{$')
        self.assertIn(f"reverse_proxy {self.env['FLUXER_EDGE_BIND']}\n", caddyfile)

    def test_firewall_opens_the_public_port(self):
        script = (ROOT / 'deploy' / 'party-firewall.sh').read_text()
        ports = re.search(r'--dports ([0-9,]+)', script).group(1).split(',')
        self.assertIn(str(self.site.port), ports)

    def test_client_defaults_point_at_the_deployed_instance(self):
        self.assertEqual(dart_constant('defaultApiBaseUrl'), f'{self.origin}/api/v1')
        self.assertEqual(dart_constant('defaultGatewayUrl'), self.env['FLUXER_GATEWAY_ENDPOINT'])
        self.assertEqual(dart_constant('defaultInstanceInputUrl'), self.site.netloc)

    def test_builds_compile_in_the_client_default_api_address(self):
        # The client keeps its built-in gateway address only while the compiled-in
        # API address equals its default; any other value starts without a gateway.
        workflow = (ROOT / '.github/workflows/build-apps.yml').read_text()
        defined = re.findall(r'--dart-define=FLUXER_BASE_URL=(\S+)', workflow)
        self.assertEqual(len(defined), 4)
        self.assertEqual(set(defined), {dart_constant('defaultApiBaseUrl')})

    def test_compose_pin_matches_the_documented_image(self):
        version = re.search(r'^FLUXER_VERSION=(\S+)$', (ROOT / 'deploy/.env.example').read_text(), re.MULTILINE).group(1)
        self.assertRegex(version, r'^\d{4}\.\d{4}\.\d{6}$')
        self.assertIn(f'ghcr.io/fluxerapp/fluxer:{version}', (ROOT / 'docs/OPERATIONS.md').read_text())


if __name__ == '__main__':
    unittest.main()
