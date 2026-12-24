import 'dart:async';
import 'dart:ui' show FlutterView;

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/material_ui.dart';

/// Sends one screen reader announcement.
typedef TeamPickerAnnounce =
    Future<void> Function(
      FlutterView view,
      String message,
      TextDirection textDirection,
    );

Future<void> _send(
  FlutterView view,
  String message,
  TextDirection textDirection,
) => SemanticsService.sendAnnouncement(view, message, textDirection);

/// The announcement sender; overridden in tests.
final Provider<TeamPickerAnnounce> teamPickerAnnounceProvider =
    Provider<TeamPickerAnnounce>(
      (Ref ref) => _send,
      name: 'teamPickerAnnounce',
    );

/// Says [message] once. Nothing in the dialog is a live region, so it is not
/// read twice.
void announceTeamPicker(BuildContext context, WidgetRef ref, String message) {
  final FlutterView? view = View.maybeOf(context);
  if (view == null) {
    return;
  }
  unawaited(
    ref.read(teamPickerAnnounceProvider)(
      view,
      message,
      Directionality.of(context),
    ),
  );
}
