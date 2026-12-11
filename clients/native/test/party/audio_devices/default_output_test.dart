import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/audio_devices/default_output.dart';

const String _speakers = '{0.0.0.00000000}.{aaaa-speakers}';
const String _headset = '{0.0.0.00000000}.{bbbb-headset}';

typedef _Row = ({
  String name,
  String configured,
  List<String> listed,
  String? system,
  String? last,
  bool force,
  DefaultOutputAction expected,
});

final List<_Row> _rows = <_Row>[
  (
    name: 'an explicit device is left alone',
    configured: _headset,
    listed: <String>[_speakers, _headset],
    system: _speakers,
    last: null,
    force: true,
    expected: const DefaultOutputNotDefault(),
  ),
  (
    name: 'an empty setting counts as Default',
    configured: '',
    listed: <String>[_speakers, _headset],
    system: _headset,
    last: null,
    force: false,
    expected: const DefaultOutputSelect(_headset),
  ),
  (
    name: "an engine that lists 'default' gets that entry",
    configured: 'default',
    listed: <String>['default', _speakers],
    system: null,
    last: null,
    force: false,
    expected: const DefaultOutputSelect('default'),
  ),
  (
    name: "'default' already applied is not selected again",
    configured: 'default',
    listed: <String>['default', _speakers],
    system: _speakers,
    last: 'default',
    force: false,
    expected: const DefaultOutputAlreadyApplied('default'),
  ),
  (
    name: 'no Windows default',
    configured: 'default',
    listed: <String>[_speakers, _headset],
    system: null,
    last: null,
    force: true,
    expected: const DefaultOutputUnresolved(DefaultOutputGap.noSystemDefault),
  ),
  (
    name: 'an empty Windows default id',
    configured: 'default',
    listed: <String>[_speakers, _headset],
    system: '',
    last: null,
    force: true,
    expected: const DefaultOutputUnresolved(DefaultOutputGap.noSystemDefault),
  ),
  (
    name: 'the Windows default is listed exactly',
    configured: 'default',
    listed: <String>[_speakers, _headset],
    system: _headset,
    last: _speakers,
    force: false,
    expected: const DefaultOutputSelect(_headset),
  ),
  (
    name: 'the Windows default is listed in another case',
    configured: 'default',
    listed: <String>[_speakers, _headset.toUpperCase()],
    system: _headset,
    last: null,
    force: false,
    expected: DefaultOutputSelect(_headset.toUpperCase()),
  ),
  (
    name: 'the Windows default is not listed',
    configured: 'default',
    listed: <String>[_speakers],
    system: _headset,
    last: null,
    force: true,
    expected: const DefaultOutputUnresolved(DefaultOutputGap.notListed),
  ),
  (
    name: 'the same device again without force is skipped',
    configured: 'default',
    listed: <String>[_speakers, _headset],
    system: _headset,
    last: _headset,
    force: false,
    expected: const DefaultOutputAlreadyApplied(_headset),
  ),
  (
    name: 'the same device again with force is selected',
    configured: 'default',
    listed: <String>[_speakers, _headset],
    system: _headset,
    last: _headset,
    force: true,
    expected: const DefaultOutputSelect(_headset),
  ),
  (
    name: "'default' and the endpoint both listed: 'default' wins",
    configured: 'default',
    listed: <String>[_headset, 'default'],
    system: _headset,
    last: null,
    force: false,
    expected: const DefaultOutputSelect('default'),
  ),
  (
    name: 'an empty device list',
    configured: 'default',
    listed: <String>[],
    system: _headset,
    last: null,
    force: true,
    expected: const DefaultOutputUnresolved(DefaultOutputGap.notListed),
  ),
  (
    name: 'a prefix of the endpoint id is not a match',
    configured: 'default',
    listed: <String>['{0.0.0.00000000}.{bbbb'],
    system: _headset,
    last: null,
    force: true,
    expected: const DefaultOutputUnresolved(DefaultOutputGap.notListed),
  ),
];

void main() {
  group('resolveDefaultOutput', () {
    for (final _Row row in _rows) {
      test(row.name, () {
        expect(
          resolveDefaultOutput(
            configuredOutputId: row.configured,
            listedOutputIds: row.listed,
            systemDefaultEndpointId: row.system,
            lastAppliedId: row.last,
            force: row.force,
          ),
          row.expected,
        );
      });
    }
  });
}
