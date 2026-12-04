// The one file every Party package edits to start a background listener when
// a signed-in session starts. Add one import and one list line; nothing else
// lives here, so parallel additions merge cleanly (see .gitattributes in this
// folder). Guide: lib/party/README.md, "Background bindings".

import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:fluxer_app/party/os_quiet/os_quiet_binding.dart';
import 'package:fluxer_app/party/triage/triage_stats.dart';

/// Read, in this order, with the app's other session bindings when a
/// signed-in session starts. Each provider must keep itself alive.
final List<ProviderListenable<Object?>> partyStartupBindings =
    <ProviderListenable<Object?>>[
      // One provider per line, with a trailing comma.
      gameModeStatsLoggerProvider,
      partyOsQuietBindingProvider,
    ];
