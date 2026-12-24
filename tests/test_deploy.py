"""The deployment files describe one instance: they have to agree, and keep its safety properties.

The checks read what the files mean (settings, YAML, Caddyfile blocks, Dart constants)
rather than how they are spelled, so formatting changes and a move to a domain name pass.
"""
import ipaddress
import re
import shlex
import subprocess
import sys
import unittest
from pathlib import Path
from urllib.parse import urlsplit

try:
    import yaml
except ImportError as missing:
    # Fail rather than skip: a skipped module would let CI pass without any deployment check.
    raise ImportError('tests/test_deploy.py reads compose.yaml with PyYAML; install it with '
                      '"sudo apt-get install python3-yaml" or "python3 -m pip install pyyaml"') from missing

ROOT = Path(__file__).resolve().parents[1]
DEPLOY = ROOT / 'deploy'
ENV_EXAMPLE = (DEPLOY / 'fluxer.env.example').read_text()
SETTINGS_REFERENCE = ROOT / 'platform/fluxer_docs/src/content/docs/operator/settings.mdx'
OPERATIONS = ROOT / 'docs/OPERATIONS.md'
DEFAULT_PORTS = {'https': 443, 'wss': 443}
# The edge listens on this port in proxy mode inside a container (fluxer_native spec.PortEdgeProxy).
EDGE_PROXY_PORT = 8080
VOICE_PORTS = {(7881, 'tcp'), (7882, 'udp')}


def env_settings(text):
    settings = {}
    for line in text.splitlines():
        line = line.strip()
        if line and not line.startswith('#') and '=' in line:
            name, value = line.split('=', 1)
            settings[name.strip()] = value.strip()
    return settings


def dart_constant(name):
    source = (ROOT / 'clients/native/lib/core/instance/instance_constants.dart').read_text()
    # dart format may wrap the value onto the next line, and may use either quote.
    match = re.search(rf'static\s+const\s+String\s+{name}\s*=\s*([\'"])(.*?)\1\s*;', source, re.DOTALL)
    if match is None:
        raise AssertionError(f'instance_constants.dart has no string constant {name}')
    return match.group(2)


def port_of(url):
    parts = urlsplit(url)
    return parts.port or DEFAULT_PORTS[parts.scheme]


def parse_caddyfile(text):
    """Return the Caddyfile as nested (tokens, children) blocks, ignoring comments and layout."""
    root = []
    stack = [root]
    for raw in text.splitlines():
        line = re.sub(r'(^|\s)#.*$', '', raw).strip()
        if not line:
            continue
        if line == '}':
            stack.pop()
            continue
        opens = line.endswith('{')
        node = (line.rstrip('{').split(), [])
        stack[-1].append(node)
        if opens:
            stack.append(node[1])
    if len(stack) != 1:
        raise AssertionError('Caddyfile braces do not balance')
    return root


def go_duration_seconds(value):
    units = {'ms': 0.001, 's': 1, 'm': 60, 'h': 3600}
    parts = re.findall(r'(\d+(?:\.\d+)?)(ms|s|m|h)', value)
    if not parts or ''.join(n + u for n, u in parts) != value:
        raise AssertionError(f'{value!r} is not a Go duration')
    return sum(float(n) * units[u] for n, u in parts)


def port_range(value):
    """Expand a compose port or port range such as 7881 or "7881-7882"."""
    first, _, last = str(value).partition('-')
    return range(int(first), int(last or first) + 1)


def published_ports(service):
    """Normalise compose port entries, short or long syntax, to (host_ip, host_port, container_port, protocol).

    A mapping without a host address is published on every address, so it reads as 0.0.0.0,
    and a range becomes one entry per port.
    """
    result = []
    for entry in service.get('ports', []):
        if isinstance(entry, dict):
            host_ip = entry.get('host_ip', '')
            published, target, protocol = entry.get('published', entry['target']), entry['target'], entry.get('protocol')
        else:
            spec, _, protocol = str(entry).partition('/')
            fields = spec.rsplit(':', 2)
            host_ip = fields[0] if len(fields) == 3 else ''
            published, target = (fields[-2] if len(fields) >= 2 else fields[-1]), fields[-1]
        hosts, targets = port_range(published), port_range(target)
        if len(hosts) != len(targets):
            raise AssertionError(f'compose port {entry!r} maps ranges of different lengths')
        for host_port, container_port in zip(hosts, targets):
            result.append((host_ip.strip('[]') or '0.0.0.0', host_port, container_port, protocol or 'tcp'))
    return result


def service_environment(service):
    """A compose service's environment, written as a mapping or as a list of NAME=value."""
    environment = service.get('environment') or {}
    if isinstance(environment, list):
        environment = dict(item.split('=', 1) if '=' in item else (item, None) for item in environment)
    return {name: '' if value is None else str(value) for name, value in environment.items()}


def shell_commands(markdown):
    """Every command in the fenced sh blocks of a Markdown file, as argument lists."""
    commands = []
    for block in re.findall(r'^\s*```sh\n(.*?)^\s*```', markdown, re.DOTALL | re.MULTILINE):
        for line in block.splitlines():
            line = line.split(' #', 1)[0].strip()
            if line and not line.startswith('#'):
                for part in re.split(r'\s*(?:&&|\|\||\|)\s*', line):
                    commands.append(shlex.split(part))
    return commands


class DeploymentConsistencyTest(unittest.TestCase):
    def setUp(self):
        self.env = env_settings(ENV_EXAMPLE)
        self.origin = self.env['FLUXER_PUBLIC_ORIGIN']
        self.site = urlsplit(self.origin)
        self.compose = yaml.safe_load((DEPLOY / 'compose.yaml').read_text())
        self.service = self.compose['services']['party']

    def edge_mapping(self):
        bind = service_environment(self.service).get('FLUXER_EDGE_BIND', '')
        edge_port = int(bind.rsplit(':', 1)[1]) if bind else EDGE_PROXY_PORT
        mappings = [p for p in published_ports(self.service) if p[2] == edge_port and p[3] == 'tcp']
        self.assertEqual(len(mappings), 1, 'compose.yaml has to publish the edge port exactly once')
        return mappings[0]

    def test_every_setting_exists_in_the_platform_reference(self):
        # A misspelled setting is ignored by the server without any error, commented or not.
        documented = set(re.findall(r'<dt>`(FLUXER_[A-Z0-9_]+)`</dt>', SETTINGS_REFERENCE.read_text()))
        used = set(re.findall(r'^\s*#?\s*(FLUXER_[A-Z0-9_]+)\s*=', ENV_EXAMPLE, re.MULTILINE))
        self.assertTrue({'FLUXER_DOMAIN', 'FLUXER_PUBLIC_ORIGIN', 'FLUXER_EDGE_MODE'} <= used)
        self.assertEqual(sorted(used - documented), [])

    def test_enumerated_settings_have_documented_values(self):
        # Allowed values as settings.mdx describes them; anything else is ignored or fails at start.
        self.assertEqual(self.env['FLUXER_EDGE_MODE'], 'proxy', 'Caddy terminates TLS in front of the edge')
        self.assertIn(self.env.get('FLUXER_ACCOUNT_IDENTITY', 'username'), {'username', 'email'})
        for name in ('FLUXER_LIVEKIT_USE_EXTERNAL_IP', 'FLUXER_UPDATE_CHECK'):
            if name in self.env:
                self.assertIn(self.env[name], {'true', 'false'}, name)

    def test_public_addresses_share_one_origin(self):
        self.assertEqual(self.site.scheme, 'https')
        self.assertEqual(self.env['FLUXER_DOMAIN'], self.site.hostname)
        self.assertEqual(int(self.env.get('FLUXER_PUBLIC_PORT', 443)), port_of(self.origin))
        self.assertEqual(self.env['FLUXER_APP_ENDPOINT'], self.origin)
        self.assertEqual(self.env['FLUXER_API_ENDPOINT'], f'{self.origin}/api')
        self.assertEqual(self.env['FLUXER_API_CLIENT_ENDPOINT'], f'{self.origin}/api')
        websocket = self.origin.replace('https://', 'wss://', 1)
        self.assertEqual(self.env['FLUXER_GATEWAY_ENDPOINT'], f'{websocket}/gateway')
        self.assertEqual(self.env['FLUXER_LIVEKIT_URL'], f'{websocket}/livekit')

    def test_voice_uses_the_public_address(self):
        # settings.mdx: the node IP is "the public IP address", set with USE_EXTERNAL_IP=false.
        node_ip = self.env.get('FLUXER_LIVEKIT_NODE_IP')
        if node_ip is None:
            return
        self.assertTrue(ipaddress.ip_address(node_ip).is_global, 'the node IP has to be public')
        self.assertEqual(self.env.get('FLUXER_LIVEKIT_USE_EXTERNAL_IP'), 'false')
        try:
            origin_ip = ipaddress.ip_address(self.site.hostname)
        except ValueError:
            return  # A domain origin: the node IP is the address that name resolves to.
        self.assertEqual(ipaddress.ip_address(node_ip), origin_ip)

    def test_compose_keeps_internal_services_off_the_host(self):
        # With host networking every account on this shared host can call the API, admin
        # panel and media proxy directly and choose the client address the API records.
        self.assertNotIn('network_mode', self.service)
        self.assertEqual(self.service.get('env_file'), 'fluxer.env')
        self.assertNotIn('FLUXER_LOOPBACK_ADDRESS', self.env)
        bind = service_environment(self.service).get('FLUXER_EDGE_BIND', f'0.0.0.0:{EDGE_PROXY_PORT}')
        # Docker's published port reaches the container's network address, not its loopback.
        self.assertTrue(ipaddress.ip_address(bind.rsplit(':', 1)[0]).is_unspecified, bind)
        edge_mapping = self.edge_mapping()
        self.assertTrue(ipaddress.ip_address(edge_mapping[0]).is_loopback,
                        f'publish the edge on loopback only, not on {edge_mapping[0]}')
        others = {(p[1], p[3]) for p in published_ports(self.service) if p != edge_mapping}
        self.assertEqual(others, VOICE_PORTS, 'only the edge and the voice ports may be published')

    def test_edge_trusts_the_docker_gateway(self):
        # Caddy's requests reach the edge from the compose network's gateway; trusting only
        # loopback would record that gateway as every visitor's address.
        trusted = self.env.get('FLUXER_EDGE_TRUSTED_PROXIES')
        if trusted is None:
            return
        networks = [ipaddress.ip_network(n, strict=False) for n in trusted.split() if n != 'private_ranges']
        if len(networks) == len(trusted.split()):
            self.assertFalse(all(n.is_loopback for n in networks), trusted)

    def caddy_site(self):
        for tokens, children in parse_caddyfile((DEPLOY / 'party.Caddyfile').read_text()):
            address = tokens[0] if '://' in tokens[0] else f'https://{tokens[0]}'
            if (urlsplit(address).hostname, port_of(address)) == (self.site.hostname, port_of(self.origin)):
                return children
        self.fail(f'party.Caddyfile has no site for {self.origin}')

    def test_caddy_serves_the_origin_and_forwards_to_the_edge(self):
        proxies = [(tokens, children) for tokens, children in self.caddy_site() if tokens[0] == 'reverse_proxy']
        self.assertEqual(len(proxies), 1)
        tokens, options = proxies[0]
        host_ip, host_port, _, _ = self.edge_mapping()
        self.assertEqual(tokens[1:], [f'{host_ip}:{host_port}'])
        # Without a delay, reloading this shared Caddy for any site closes every gateway
        # and voice-signalling WebSocket at once.
        delays = [t[1] for t, _ in options if t[0] == 'stream_close_delay']
        self.assertEqual(len(delays), 1, 'reverse_proxy needs stream_close_delay')
        self.assertGreaterEqual(go_duration_seconds(delays[0]), 60)

    def test_firewall_opens_the_public_port(self):
        script = (DEPLOY / 'party-firewall.sh').read_text()
        ports = re.search(r'--dports ([0-9,]+)', script).group(1).split(',')
        self.assertIn(str(port_of(self.origin)), ports)

    def test_client_defaults_point_at_the_deployed_instance(self):
        self.assertEqual(dart_constant('defaultApiBaseUrl'), f'{self.origin}/api/v1')
        self.assertEqual(dart_constant('defaultGatewayUrl'), self.env['FLUXER_GATEWAY_ENDPOINT'])
        self.assertEqual(dart_constant('defaultInstanceInputUrl'), self.site.netloc)

    def test_builds_compile_in_the_client_default_api_address(self):
        # The client keeps its built-in gateway address only while the compiled-in
        # API address equals its default; any other value starts without a gateway.
        workflow = (ROOT / '.github/workflows/build-apps.yml').read_text()
        defined = re.findall(r'--dart-define=PARTY_BASE_URL=(\S+)', workflow)
        self.assertEqual(len(defined), 4)
        self.assertEqual(set(defined), {dart_constant('defaultApiBaseUrl')})

    def test_client_checks_test_the_define_release_builds_use(self):
        # With another name or address the tests would pass without testing the shipped app.
        client = (ROOT / '.github/workflows/client.yml').read_text()
        self.assertEqual(re.findall(r'--dart-define=PARTY_BASE_URL=(\S+)', client),
                         [dart_constant('defaultApiBaseUrl')])
        for name in ('client.yml', 'build-apps.yml'):
            self.assertNotIn('FLUXER_BASE_URL', (ROOT / '.github/workflows' / name).read_text(), name)
        provider = ROOT / 'clients/native/lib/core/providers/instance/active_instance_provider.dart'
        self.assertIn("String.fromEnvironment('PARTY_BASE_URL')", provider.read_text())

    def test_compose_pin_matches_the_documented_image(self):
        version = env_settings((DEPLOY / '.env.example').read_text())['FLUXER_VERSION']
        self.assertRegex(version, r'^\d{4}\.\d{4}\.\d{6}$')
        self.assertEqual(self.service['image'].split(':', 1)[0], 'ghcr.io/fluxerapp/fluxer')
        self.assertIn(f'ghcr.io/fluxerapp/fluxer:{version}', OPERATIONS.read_text())


class ComposeParsingTest(unittest.TestCase):
    """The compose helpers above read every spelling compose accepts, so a change of style cannot crash the checks."""

    def test_ports_without_a_host_address_are_published_everywhere(self):
        self.assertEqual(published_ports({'ports': ['19080:8080', {'target': 8080, 'published': 19080}]}),
                         [('0.0.0.0', 19080, 8080, 'tcp')] * 2)

    def test_port_ranges_become_one_entry_per_port(self):
        self.assertEqual(published_ports({'ports': ['7881-7882:7881-7882/udp', '[::1]:19080:8080']}),
                         [('0.0.0.0', 7881, 7881, 'udp'), ('0.0.0.0', 7882, 7882, 'udp'),
                          ('::1', 19080, 8080, 'tcp')])

    def test_environment_may_be_a_list(self):
        self.assertEqual(service_environment({'environment': ['FLUXER_EDGE_BIND=0.0.0.0:8080', 'EMPTY']}),
                         {'FLUXER_EDGE_BIND': '0.0.0.0:8080', 'EMPTY': ''})
        self.assertEqual(service_environment({'environment': {'A': 1}}), {'A': '1'})
        self.assertEqual(service_environment({}), {})

    def test_edge_published_on_every_address_fails_with_a_message(self):
        check = DeploymentConsistencyTest('test_compose_keeps_internal_services_off_the_host')
        check.setUp()
        check.service = dict(check.service, ports=['19080:8080', '7881:7881', '7882:7882/udp'])
        with self.assertRaisesRegex(AssertionError, 'publish the edge on loopback only, not on 0.0.0.0'):
            check.test_compose_keeps_internal_services_off_the_host()

    def test_missing_pyyaml_names_the_package_to_install(self):
        blocker = 'import sys; sys.modules["yaml"] = None; sys.path.insert(0, sys.argv[1]); import test_deploy'
        result = subprocess.run([sys.executable, '-c', blocker, str(Path(__file__).parent)],
                                capture_output=True, text=True)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('python3-yaml', result.stderr)


class OperationsRunbookTest(unittest.TestCase):
    """Commands in docs/OPERATIONS.md have to name this deployment, not upstream's examples."""

    def setUp(self):
        compose = yaml.safe_load((DEPLOY / 'compose.yaml').read_text())
        self.services = set(compose['services'])
        self.containers = {f"{compose['name']}-{name}-1" for name in self.services}
        self.volumes = {f"{compose['name']}_{name}" for name in compose.get('volumes', {})}
        self.text = OPERATIONS.read_text()
        self.commands = shell_commands(self.text)
        self.origin = env_settings(ENV_EXAMPLE)['FLUXER_PUBLIC_ORIGIN']

    @staticmethod
    def first_operand(args):
        rest = [a for a in args if not a.startswith('-')]
        return rest[0] if rest else None

    def test_compose_commands_name_a_defined_service(self):
        checked = 0
        for args in self.commands:
            if args[:2] == ['docker', 'compose'] and len(args) > 2 and args[2] in {'exec', 'run', 'logs', 'cp'}:
                operand = self.first_operand(args[3:])
                service = operand.split(':', 1)[0] if args[2] == 'cp' else operand
                self.assertIn(service, self.services, ' '.join(args))
                checked += 1
        self.assertGreater(checked, 0)

    def test_docker_exec_names_the_compose_container(self):
        for args in self.commands:
            if args[:2] == ['docker', 'exec']:
                self.assertIn(self.first_operand(args[2:]), self.containers, ' '.join(args))

    def test_documented_volume_and_container_names_exist(self):
        volumes = re.findall(r'`([a-z0-9-]+_[a-z0-9-]+-data)`|/var/lib/docker/volumes/([^/]+)/', self.text)
        self.assertTrue(volumes)
        for name in (a or b for a, b in volumes):
            self.assertIn(name, self.volumes)
        for name in re.findall(r'`([a-z0-9-]+-[a-z0-9]+-\d+)`', self.text):
            self.assertIn(name, self.containers)

    def test_runbook_covers_backup_restore_upgrade_and_rollback(self):
        commands = [' '.join(args) for args in self.commands]
        for step in ('fluxerd backup', 'fluxerd restore --check', 'run --rm -T party restore -',
                     'docker compose pull', 'fluxerd restore /var/lib/fluxer/backups/'):
            self.assertTrue(any(step in command for command in commands), step)

    def test_certificate_check_targets_the_public_origin(self):
        targets = {args[args.index('-connect') + 1] for args in self.commands if '-connect' in args}
        self.assertEqual(targets, {f'{urlsplit(self.origin).hostname}:{port_of(self.origin)}'})
        self.assertTrue(any('-checkend' in args for args in self.commands))


if __name__ == '__main__':
    unittest.main()
