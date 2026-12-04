import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/auth/data/browser_sign_in_service.dart';
import 'package:fluxer_app/features/auth/data/sso_auth_service.dart';

// The sign-in return URIs are fixed by the server, so the Android callback
// activity must filter exactly them or the Custom Tab fallback (no Auth Tab
// support in the browser) can never hand the result back to Party.
void main() {
  final String manifest = File(
    'android/app/src/main/AndroidManifest.xml',
  ).readAsStringSync();
  final RegExpMatch? callbackActivity = RegExp(
    r'<activity\s+android:name="\.SsoCallbackActivity"[\s\S]*?</activity>',
  ).firstMatch(manifest);
  final List<Map<String, String>> callbackFilters = RegExp(r'<data\b[^>]*/>')
      .allMatches(callbackActivity?.group(0) ?? '')
      .map(
        (RegExpMatch data) => <String, String>{
          for (final RegExpMatch attribute in RegExp(
            r'android:(\w+)="([^"]*)"',
          ).allMatches(data.group(0)!))
            attribute.group(1)!: attribute.group(2)!,
        },
      )
      .toList();

  // A filter without a pathPrefix matches any path on its host, as Android
  // does. That is wider than SsoAuthSessionTasks.isSsoCallbackUri, which
  // SsoCallbackActivity uses to re-check the exact path before forwarding.
  bool filtered(Uri uri) => callbackFilters.any(
    (Map<String, String> data) =>
        data['scheme'] == uri.scheme &&
        data['host'] == uri.host &&
        uri.path.startsWith(data['pathPrefix'] ?? ''),
  );

  test('the SSO redirect is the one the server accepts', () {
    final String constants = File(
      '../../platform/packages/constants/src/SsoConstants.ts',
    ).readAsStringSync();
    expect(
      constants,
      contains(
        "SSO_MOBILE_CALLBACK_URI = '${SsoAuthService.mobileCallbackUri}'",
      ),
    );
    expect(
      Uri.parse(SsoAuthService.mobileCallbackUri).scheme,
      SsoAuthService.callbackUrlScheme,
    );
  });

  test('the browser sign-in return URI is one the server accepts', () {
    final String schemas = File(
      '../../platform/packages/schema/src/domains/auth/AuthSchemas.ts',
    ).readAsStringSync();
    final String pattern = RegExp(
      'DESKTOP_HANDOFF_RETURN_URI_PATTERN = /(.+)/u;',
    ).firstMatch(schemas)!.group(1)!.replaceAll(r'\/', '/');
    expect(RegExp(pattern).hasMatch(BrowserSignInService.returnUri), isTrue);
    expect(
      Uri.parse(BrowserSignInService.returnUri).scheme,
      SsoAuthService.callbackUrlScheme,
    );
  });

  test('Android hands both sign-in returns to the callback activity', () {
    expect(callbackActivity, isNotNull);
    expect(
      filtered(Uri.parse('${SsoAuthService.mobileCallbackUri}?code=1&state=2')),
      isTrue,
    );
    expect(
      filtered(Uri.parse('${BrowserSignInService.returnUri}?code=1&grant=2')),
      isTrue,
    );
    expect(filtered(Uri.parse('fluxer://channels/@me')), isFalse);
  });
}
