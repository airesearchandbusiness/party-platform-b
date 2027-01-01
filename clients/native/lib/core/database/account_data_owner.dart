import 'package:fluxer_app/core/local_settings/local_setting_id.dart';

/// The user id whose cached messages, drafts and settings the database holds.
/// Written when an account is opened and kept after signing out, so it also
/// shows that somebody has signed in to this database.
const LocalSettingId kAccountDataOwnerSettingId = (
  scope: kDeviceLocalSettingScope,
  key: 'meta.account_data_owner',
);
