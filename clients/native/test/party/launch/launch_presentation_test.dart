import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/party/launch/launch_presentation.dart';

const Set<LaunchPresentation> _focusing = <LaunchPresentation>{
  LaunchPresentation.showAndFocus,
  LaunchPresentation.showMaximizedAndFocus,
};

void main() {
  test('a launch at login never maps to a focusing presentation', () {
    for (final bool startMinimized in <bool>[false, true]) {
      for (final bool maximized in <bool>[false, true]) {
        final LaunchPresentation presentation = desktopLaunchPresentation(
          launchedAtLogin: true,
          startMinimized: startMinimized,
          maximized: maximized,
        );
        expect(
          _focusing,
          isNot(contains(presentation)),
          reason: 'startMinimized: $startMinimized, maximized: $maximized',
        );
      }
    }
  });

  test('a launch at login waits on the taskbar, even when the saved window '
      'was maximised', () {
    for (final bool maximized in <bool>[false, true]) {
      expect(
        desktopLaunchPresentation(
          launchedAtLogin: true,
          startMinimized: false,
          maximized: maximized,
        ),
        LaunchPresentation.showMinimizedNoActivate,
      );
    }
  });

  test('a launch at login set to start minimised stays hidden', () {
    expect(
      desktopLaunchPresentation(
        launchedAtLogin: true,
        startMinimized: true,
        maximized: true,
      ),
      LaunchPresentation.hidden,
    );
  });

  test('a launch the player started is unchanged: show and focus, '
      'maximised when remembered, whatever start-minimised says', () {
    for (final bool startMinimized in <bool>[false, true]) {
      expect(
        desktopLaunchPresentation(
          launchedAtLogin: false,
          startMinimized: startMinimized,
          maximized: false,
        ),
        LaunchPresentation.showAndFocus,
      );
      expect(
        desktopLaunchPresentation(
          launchedAtLogin: false,
          startMinimized: startMinimized,
          maximized: true,
        ),
        LaunchPresentation.showMaximizedAndFocus,
      );
    }
  });
}
