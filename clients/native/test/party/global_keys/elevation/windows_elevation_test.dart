import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/global_keys/elevation/windows_elevation.dart';

const int _kSelfPid = 100;
const int _kGamePid = 200;
const int _kSelfProcess = -1;
const int _kWindow = 0x1234;

/// Win32 as the check sees it, with every handle counted. Each `open` hands
/// out a new handle; [closeHandle] must see each exactly once.
class _FakeWin32 implements ElevationWin32 {
  int foreground = _kWindow;
  int foregroundPid = _kGamePid;
  bool selfElevated = false;
  bool? gameElevated = true;
  bool selfTokenFails = false;
  bool openProcessFails = false;
  bool gameTokenFails = false;
  bool throwOnGameElevation = false;
  bool throwOnImagePath = false;
  String? imagePath = r'C:\Program Files\Some Studio\Game\game.exe';
  int? exitCode = kStillActive;

  int _next = 1000;
  final Map<int, String> open = <int, String>{};
  final List<int> closed = <int>[];
  int openCalls = 0;

  int _open(String what) {
    final int handle = _next++;
    open[handle] = what;
    return handle;
  }

  @override
  int foregroundWindow() => foreground;

  @override
  int windowProcessId(int hwnd) => hwnd == _kWindow ? foregroundPid : 0;

  @override
  int currentProcessId() => _kSelfPid;

  @override
  int currentProcess() => _kSelfProcess;

  @override
  int openProcess(int pid) {
    openCalls++;
    if (openProcessFails) {
      return 0;
    }
    return _open('process $pid');
  }

  @override
  int openProcessToken(int process) {
    if (process == _kSelfProcess) {
      return selfTokenFails ? 0 : _open('self token');
    }
    expect(open.containsKey(process), isTrue, reason: 'process not open');
    return gameTokenFails ? 0 : _open('game token');
  }

  @override
  bool? tokenIsElevated(int token) {
    final String? what = open[token];
    expect(what, isNotNull, reason: 'token not open');
    if (what == 'self token') {
      return selfElevated;
    }
    if (throwOnGameElevation) {
      throw StateError('boom');
    }
    return gameElevated;
  }

  @override
  String? processImagePath(int process) {
    if (throwOnImagePath) {
      throw StateError('boom');
    }
    return imagePath;
  }

  @override
  int? processExitCode(int process) => exitCode;

  @override
  bool closeHandle(int handle) {
    expect(handle, isNot(_kSelfProcess), reason: 'pseudo handle closed');
    expect(open.remove(handle), isNotNull, reason: 'closed twice or unknown');
    closed.add(handle);
    return true;
  }
}

void main() {
  late _FakeWin32 api;

  setUp(() => api = _FakeWin32());

  ForegroundElevation? read({bool? self = false}) =>
      readForegroundElevation(api, selfElevated: self);

  void expectAllClosed() =>
      expect(api.open, isEmpty, reason: 'every opened handle is closed');

  test('an elevated foreground blocks and is named by file name only', () {
    expect(
      read(),
      const ForegroundElevation(
        blocked: true,
        pid: _kGamePid,
        programName: 'game.exe',
      ),
    );
    expect(api.closed, hasLength(2));
    expectAllClosed();
  });

  test('a foreground that is not elevated does not block', () {
    api.gameElevated = false;
    expect(read(), const ForegroundElevation(blocked: false, pid: _kGamePid));
    expectAllClosed();
  });

  test('no foreground window and Party in front read as clear', () {
    api.foreground = 0;
    expect(read(), ForegroundElevation.clear);
    api
      ..foreground = _kWindow
      ..foregroundPid = _kSelfPid;
    expect(read(), ForegroundElevation.clear);
    expect(api.openCalls, 0);
  });

  test('an elevated Party is never blocked and opens nothing', () {
    expect(read(self: true), ForegroundElevation.clear);
    expect(api.openCalls, 0);
  });

  test('unknown own elevation reads as unknown', () {
    expect(read(self: null), isNull);
    expect(api.openCalls, 0);
  });

  test('each failing call reads as unknown and leaks nothing', () {
    api.foregroundPid = 0;
    expect(read(), isNull);

    api
      ..foregroundPid = _kGamePid
      ..openProcessFails = true;
    // Access denied is not documented as elevation: unknown, not blocked.
    expect(read(), isNull);

    api
      ..openProcessFails = false
      ..gameTokenFails = true;
    expect(read(), isNull);
    expectAllClosed();

    api
      ..gameTokenFails = false
      ..gameElevated = null;
    expect(read(), isNull);
    expectAllClosed();
  });

  test('a throwing call still closes every handle', () {
    api.throwOnGameElevation = true;
    expect(read, throwsStateError);
    expectAllClosed();

    api
      ..throwOnGameElevation = false
      ..throwOnImagePath = true;
    expect(read, throwsStateError);
    expectAllClosed();
  });

  test('an unreadable image name still blocks, without a name', () {
    api.imagePath = null;
    expect(read(), const ForegroundElevation(blocked: true, pid: _kGamePid));
    expectAllClosed();
  });

  test('own elevation is read through a token that is closed', () {
    expect(readSelfElevated(api), isFalse);
    api.selfElevated = true;
    expect(readSelfElevated(api), isTrue);
    api.selfTokenFails = true;
    expect(readSelfElevated(api), isNull);
    expectAllClosed();
  });

  test('a process runs while its exit code is STILL_ACTIVE', () {
    expect(readProcessRunning(api, _kGamePid), isTrue);
    api.exitCode = 0;
    expect(readProcessRunning(api, _kGamePid), isFalse);
    api.exitCode = null;
    expect(readProcessRunning(api, _kGamePid), isNull);
    api.openProcessFails = true;
    expect(readProcessRunning(api, _kGamePid), isNull);
    expectAllClosed();
  });

  group('WindowsElevationProbe', () {
    test('reads own elevation once and turns a throw into unknown', () {
      int selfReads = 0;
      final _CountingWin32 counting = _CountingWin32(api, () => selfReads++);
      final WindowsElevationProbe probe = WindowsElevationProbe(() => counting);
      expect(probe.readForeground()?.blocked, isTrue);
      expect(probe.readForeground()?.blocked, isTrue);
      expect(selfReads, 1);

      api.throwOnGameElevation = true;
      expect(probe.readForeground(), isNull);
      expect(probe.isRunning(_kGamePid), isTrue);
      expectAllClosed();
    });

    test('without the libraries nothing is known', () {
      final WindowsElevationProbe probe = WindowsElevationProbe(() => null);
      expect(probe.readForeground(), isNull);
      expect(probe.isRunning(_kGamePid), isNull);
    });
  });

  test('programFileName keeps only the file name', () {
    expect(programFileName(r'C:\Games\x\game.exe'), 'game.exe');
    expect(programFileName('C:/Games/game.exe'), 'game.exe');
    expect(programFileName('game.exe'), 'game.exe');
    expect(programFileName(r'C:\Games\'), isNull);
    expect(programFileName(''), isNull);
    expect(programFileName(null), isNull);
  });
}

/// Counts reads of Party's own token.
class _CountingWin32 implements ElevationWin32 {
  _CountingWin32(this._inner, this._onSelfToken);

  final _FakeWin32 _inner;
  final void Function() _onSelfToken;

  @override
  int foregroundWindow() => _inner.foregroundWindow();

  @override
  int windowProcessId(int hwnd) => _inner.windowProcessId(hwnd);

  @override
  int currentProcessId() => _inner.currentProcessId();

  @override
  int currentProcess() => _inner.currentProcess();

  @override
  int openProcess(int pid) => _inner.openProcess(pid);

  @override
  int openProcessToken(int process) {
    if (process == _kSelfProcess) {
      _onSelfToken();
    }
    return _inner.openProcessToken(process);
  }

  @override
  bool? tokenIsElevated(int token) => _inner.tokenIsElevated(token);

  @override
  String? processImagePath(int process) => _inner.processImagePath(process);

  @override
  int? processExitCode(int process) => _inner.processExitCode(process);

  @override
  bool closeHandle(int handle) => _inner.closeHandle(handle);
}
