import 'package:fluxer_app/core/talker.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// What the player has to be told about the database that was opened.
enum LocalDataNotice { damaged, notBroughtOver }

const String _kLocalDataNoticeKey = 'local_data_notice';

/// Kept in preferences because a push may open the database in the background,
/// long before there is anyone to tell.
Future<void> recordLocalDataNotice(LocalDataNotice notice) async {
  try {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString(_kLocalDataNoticeKey, notice.name);
  } on Object catch (error) {
    talker.warning('[Database] Notice not stored: ${error.runtimeType}');
  }
}

Future<LocalDataNotice?> takeLocalDataNotice() async {
  try {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    final String? name = preferences.getString(_kLocalDataNoticeKey);
    if (name == null) {
      return null;
    }
    await preferences.remove(_kLocalDataNoticeKey);
    return LocalDataNotice.values.asNameMap()[name];
  } on Object catch (error) {
    talker.warning('[Database] Notice not read: ${error.runtimeType}');
    return null;
  }
}
