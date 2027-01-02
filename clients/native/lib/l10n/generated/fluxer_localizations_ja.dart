// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class FluxerLocalizationsJa extends FluxerLocalizations {
  FluxerLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get reconnectingTitle => '接続に失敗しました！';

  @override
  String get chatJumpToPresent => '最新のメッセージへ';

  @override
  String get chatViewingOlderMessages => '過去のメッセージを表示しています';

  @override
  String get chatNewMessagesBarJumpToFirstUnread => '未読の最初のメッセージに移動';

  @override
  String get chatNewMessagesBarMarkAsRead => '既読にする';

  @override
  String get chatNewMessagesBarMarkRead => '既読にする';

  @override
  String chatNewMessagesBarNewMessagesSinceEstimated(
    int unreadCount,
    String compactTime,
  ) {
    final intl.NumberFormat unreadCountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String unreadCountString = unreadCountNumberFormat.format(
      unreadCount,
    );

    return '新着メッセージ$unreadCountString件以上（$compactTime以降）';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '新着メッセージ$unreadCount件',
      one: '新着メッセージ$unreadCount件',
    );
    return '$_temp0（$compactTime以降）';
  }

  @override
  String chatNewMessagesBarNewSinceEstimated(
    int unreadCount,
    String shortTime,
  ) {
    final intl.NumberFormat unreadCountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String unreadCountString = unreadCountNumberFormat.format(
      unreadCount,
    );

    return '新着$unreadCountString件以上（$shortTime以降）';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '新着$unreadCount件',
    );
    return '$_temp0（$shortTime以降）';
  }

  @override
  String get reconnectingBody => 'インスタンスに問題が発生しています。\nすぐに修正されます！';

  @override
  String get gatewayReconnectingToast => '再接続中…';

  @override
  String get gatewayReconnectTryAgain => '再試行';

  @override
  String get gatewayConnectedToast => '接続済み';

  @override
  String gatewayOfflineToast(String productName) {
    return 'You\'re offline. $productName reconnects when you\'re back online.';
  }

  @override
  String get sessionExpiredToast => 'セッションの有効期限が切れました。もう一度サインインしてください。';

  @override
  String get localDataDamagedToast =>
      'The data Party saved on this device was damaged, so Party started fresh. Please sign in again. The damaged file was kept.';

  @override
  String get localDataNotBroughtOverToast =>
      'Party could not bring your accounts and settings over from the earlier version. Restart Party to try again. If you sign in now, they stay behind.';

  @override
  String get localDataUnreadableToast =>
      'Party could not read the data saved on this device. Try again, or restart your device if this keeps happening.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'アカウントは$dateに削除されます。それまでにサインインすると、削除はキャンセルされます。';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'アカウントの削除が予定されています。削除日までにサインインすると、削除はキャンセルされます。';

  @override
  String get accountDeletionImmediateNotice =>
      'アカウントを削除しています。アカウントにメールアドレスが登録されている場合は、完了時にメールでお知らせします。';

  @override
  String get accountDeletionImmediateNoticeNoEmail => 'アカウントを削除しています。';

  @override
  String get accountDisabledNotice =>
      'アカウントは無効になっています。使いたいときはいつでも、もう一度サインインしてください。';

  @override
  String splashStartupFailed(String error) {
    return '起動に失敗しました: $error';
  }

  @override
  String get retry => '再試行';

  @override
  String get splashConnectionLost => '接続が切れました';

  @override
  String get splashViewOnStatusPage => 'ステータスページで表示';

  @override
  String get splashConnectionIssuesPrompt => '接続に問題がありますか？';

  @override
  String get splashStatusPageLink => 'ステータスページ';

  @override
  String get splashReadIncident => 'インシデントを読む';

  @override
  String get splashIncidentHistory => 'インシデント履歴';

  @override
  String get nagbarLearnMore => '詳細はこちら';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'メンテナンスは$localizedTimeに予定されています。所要時間: $duration。';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'メンテナンス実施中です。所要時間: $duration。';
  }

  @override
  String get nagbarMaintenanceComplete => 'メンテナンスが完了しました。';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return '$displayNameさん、アカウントを登録してアクセス権を失わないようにしましょう。';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return '$displayNameさん、メールアドレスの確認をお願いします。';
  }

  @override
  String get verificationResendEmail => 'メールを再送';

  @override
  String get verificationEmailSent => '確認メールを送信しました。受信トレイをご確認ください。';

  @override
  String get verificationEmailRateLimited =>
      '確認メールの送信回数が多すぎます。しばらく待ってからもう一度お試しください。';

  @override
  String get nagbarOpenSettings => '設定を開く';

  @override
  String get systemPermissionSettingsTitle => '権限を有効にする';

  @override
  String get systemPermissionSettingsOpenSettings => '設定を開く';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productNameはマイクにアクセスできません。デバイスのプライバシー設定で有効にできます。';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productNameはカメラにアクセスできません。デバイスのプライバシー設定で有効にできます。';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productNameはフォトライブラリにアクセスできません。デバイスのプライバシー設定で有効にできます。';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName は通知の送信権限がありません。デバイスの設定で有効にできます。';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'サブスクリプションの更新に失敗しましたが、$productName の特典は $graceDate まで引き続きご利用いただけます。今すぐ対応しないと、すべての特典を失います。';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return '$productNameのサブスクリプションを更新できませんでした。$productNameの特典は$graceDateまで引き続きご利用いただけます。';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return '$productNameのサブスクリプションが期限切れになりました。特典を維持するには、今すぐ更新してください。';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return '$productNameのサブスクリプションの有効期限が切れました。';
  }

  @override
  String get nagbarManageSubscription => 'サブスクリプションを管理';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return '$productFullNameへようこそ。$productNameの特典を確認し、サブスクリプションを管理しましょう。';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return '$productName の機能を見る';
  }

  @override
  String get nagbarGiftInventoryOne => 'ギフトインベントリに新しいギフトコードが届いています。';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'ギフトインベントリに $count 件の新しいギフトコードがあります。';
  }

  @override
  String get nagbarViewGiftInventory => 'ギフトインベントリを見る';

  @override
  String get nagbarVisionaryMfa => 'Visionary アカウントを保護するために 2 要素認証を有効にしてください。';

  @override
  String get nagbarEnableMfa => '2段階認証を有効にする';

  @override
  String nagbarGuildMembershipCta(String communityName) {
    return '$communityNameに参加して、チームとチャットしながら最新情報をチェックしましょう。';
  }

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String nagbarJoinCommunity(String communityName) {
    return '$communityNameに参加';
  }

  @override
  String get nagbarPushNotification => 'メッセージやメンションを見逃さないように、通知をオンにしましょう。';

  @override
  String get nagbarEnableNotifications => '通知をオンにする';

  @override
  String get email => 'メールアドレス';

  @override
  String get emailInvalid => '有効なメールアドレスを入力してください。';

  @override
  String get password => 'パスワード';

  @override
  String get forgotPassword => 'パスワードをお忘れですか？';

  @override
  String get logIn => 'ログイン';

  @override
  String get logInWithPasskey => 'パスキーでログイン';

  @override
  String get signInWithBrowser => 'Sign in with your browser';

  @override
  String get signInWithBrowserPasskeyHint =>
      'To use a passkey on this instance, sign in with your browser.';

  @override
  String get browserSignInFailed =>
      'Couldn\'t sign in with your browser. Try again.';

  @override
  String loginLegalAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'サインインすると、<terms>利用規約</terms>と<privacy>プライバシーポリシー</privacy>に同意したものとみなされます。',
      'terms': 'サインインすると、<terms>利用規約</terms>に同意したものとみなされます。',
      'other': 'サインインすると、<privacy>プライバシーポリシー</privacy>に同意したものとみなされます。',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return '$providerで続行';
  }

  @override
  String get organizationSsoProvider => '組織のシングルサインオンプロバイダーでサインインします。';

  @override
  String get failedToStartSso => 'SSOを開始できませんでした';

  @override
  String get ssoCancelled => 'SSOログインがキャンセルされました';

  @override
  String preferSso(String provider) {
    return 'SSOの使用を優先しますか？ $providerで続行してください。';
  }

  @override
  String get needAccountPrompt => 'アカウントが必要ですか？ ';

  @override
  String get register => '登録';

  @override
  String loginHeading(String productName) {
    return 'Sign in to $productName';
  }

  @override
  String loginNewAccountPrompt(String productName) {
    return 'New to $productName? ';
  }

  @override
  String get loginCreateAccountLink => 'Create an account';

  @override
  String get orDivider => 'または';

  @override
  String get cancel => 'キャンセル';

  @override
  String get ipAuthCheckEmail => 'メールを確認してください';

  @override
  String ipAuthDescription(String email) {
    return 'このログインを承認するためのリンクをメールで送信しました。$emailの受信トレイを開いてください。';
  }

  @override
  String get ipAuthConnectionLost => '接続が切れました';

  @override
  String get ipAuthConnectionLostDescription =>
      '承認を待っている間に接続が失われました。もう一度お試しください。';

  @override
  String get ipAuthLinkExpired => 'サインインリンクが期限切れました';

  @override
  String get ipAuthLinkExpiredDescription => 'この承認リンクは期限切れました。もう一度サインインしてください。';

  @override
  String get ipAuthResendEmail => 'メールを再送';

  @override
  String get ipAuthResent => '再送しました';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$seconds秒';
  }

  @override
  String get back => '戻る';

  @override
  String get next => '次へ';

  @override
  String get create => '作成';

  @override
  String get mfaTitle => '2段階認証';

  @override
  String get mfaChooseMethod => '認証方法を選択してください';

  @override
  String get mfaMethodTotp => '認証アプリ';

  @override
  String get mfaMethodWebauthn => 'セキュリティキー / パスキー';

  @override
  String get mfaTotpDescription => '認証アプリの6桁のコードまたはバックアップコードのいずれかを入力してください。';

  @override
  String get mfaCodeLabel => 'コード';

  @override
  String get mfaTryAnotherMethod => '別の方法を試す';

  @override
  String get mfaPasskeyUnavailable =>
      'このインスタンスのパスキーはこのアプリでは使えません。また、アカウントにほかの認証方法がありません。代わりにウェブでサインインしてください。';

  @override
  String get mfaUseSecurityKey => 'セキュリティキー/パスキーを試す';

  @override
  String get mfaUseBackupCode => 'バックアップコードを使用';

  @override
  String get mfaUseAuthenticatorCode => '認証アプリのコードを使用';

  @override
  String get accountSelectorTitle => 'アカウントを選択';

  @override
  String get accountSelectorDescription => '続行するアカウントを選択するか、別のアカウントを追加してください。';

  @override
  String get accountAdd => 'アカウントを追加';

  @override
  String get accountRemoveDescription => 'このアカウントの保存済みセッションが削除されます。';

  @override
  String accountSignOutTitle(String identifier) {
    return '$identifierからサインアウトしますか？';
  }

  @override
  String get accountExpired => '期限切れ';

  @override
  String accountSessionExpiredNotice(String name) {
    return '$name のセッションの有効期限が切れました。もう一度ログインしてください。';
  }

  @override
  String get accountManageTitle => 'アカウントを管理';

  @override
  String get accountSwitchUploadTitle => 'Switch and cancel the upload?';

  @override
  String get accountSwitchUploadDescription =>
      'This account is still sending files. If you switch now, the message with those files is not sent.';

  @override
  String get accountSwitchUploadConfirm => 'Switch and cancel';

  @override
  String get accountSwitchUploadStay => 'Stay';

  @override
  String get accountSwitchUploadCancelled =>
      'Upload cancelled because you switched accounts. The message was not sent.';

  @override
  String get accountSwitchFailed => 'アカウントを切り替えられませんでした。もう一度お試しください。';

  @override
  String get profileTabMenuSwitchAccounts => 'アカウントを切り替える';

  @override
  String get statusChangeSheetTitle => 'ステータスを設定';

  @override
  String get statusOnlineStatusSection => 'オンライン状況';

  @override
  String get statusOnline => 'オンライン';

  @override
  String get statusIdle => 'アイドル状態';

  @override
  String get statusDnd => '応答不可';

  @override
  String get statusInvisible => 'オンライン状態を隠す';

  @override
  String get statusOffline => 'オフライン';

  @override
  String get statusUntilIChangeIt => '自分で変更するまで';

  @override
  String get statusDontClear => 'クリアしない';

  @override
  String get statusFor10Seconds => '10秒間';

  @override
  String get statusClearAfter10Seconds => '10秒';

  @override
  String get statusClearAfter15Minutes => '15分';

  @override
  String get statusClearAfter30Minutes => '30分';

  @override
  String get statusClearAfter1Hour => '1時間';

  @override
  String get statusClearAfter3Hours => '3時間';

  @override
  String get statusClearAfter4Hours => '4時間';

  @override
  String get statusClearAfter8Hours => '8時間';

  @override
  String get statusClearAfter24Hours => '24時間';

  @override
  String get statusClearAfter3Days => '3日間';

  @override
  String get statusDndDescription => 'デスクトップでは通知を受け取りません';

  @override
  String get statusInvisibleDescription => 'オフラインと表示されます';

  @override
  String get customStatusSetTitle => 'カスタムステータスを設定';

  @override
  String get customStatusCurrentHint => 'カスタムステータス';

  @override
  String get customStatusClear => 'カスタムステータスを削除';

  @override
  String get customStatusPlaceholder => 'いまどうしてる？';

  @override
  String get customStatusChooseEmoji => '絵文字を選択';

  @override
  String get customStatusClearAfter => '期限';

  @override
  String get customStatusSave => '保存';

  @override
  String get accountActive => '使用中のアカウント';

  @override
  String get signOut => 'サインアウト';

  @override
  String get suspendedTemporaryTitle => 'アカウントが停止されました';

  @override
  String get suspendedBannedTitle => 'アカウントは永久停止されています';

  @override
  String get suspendedClosedTitle => 'アカウントは閉鎖されています';

  @override
  String get suspendedWhatHappened => '措置の内容';

  @override
  String get suspendedWhy => '理由';

  @override
  String get suspendedHowWeDecided => '判断の経緯';

  @override
  String get suspendedHowToAppeal => '異議申し立ての方法';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'チームからのコメント: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return '決定ID: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'ルール: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return '判断が誤っていると思われる場合は、ユーザー名を記載して$emailまでメールでご連絡ください。';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return '判断が誤っていると思われる場合は、$deadlineまでに$emailへメールでご連絡ください。決定IDとユーザー名を記載してください。異議申し立ては無料で、1件ずつ担当者が確認します。';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return '判断が誤っていると思われる場合は、$deadlineまでに$emailへメールでご連絡ください。できればアカウントに登録されたメールアドレスから送信し、決定IDを記載してください。異議申し立ては無料で、1件ずつ担当者が確認します。';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'アカウントとデータの削除を依頼するには、アカウントに登録されたメールアドレスから$emailへメールを送ってください。';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'アカウントとデータの削除を依頼するには、ユーザー名を記載して$emailへメールを送ってください。';
  }

  @override
  String get suspendedBackToLogin => 'ログインに戻る';

  @override
  String get forgotPasswordTitle => 'パスワードをお忘れですか？';

  @override
  String get forgotPasswordDescription =>
      'メールアドレスを入力してください。パスワードをリセットするためのリンクをお送りします。';

  @override
  String get forgotPasswordSubmit => '再設定リンクを送信';

  @override
  String get forgotPasswordSentTitle => 'メールを確認してください';

  @override
  String get forgotPasswordSentDescription =>
      'パスワードリセットの手順をメールアドレス宛に送信しました。受信トレイを確認し、パスワードをリセットするためのリンクに従ってください。';

  @override
  String get forgotPasswordBackToLogin => 'ログインに戻る';

  @override
  String get resetPasswordTitle => '新しいパスワードを設定';

  @override
  String get resetPasswordDescription =>
      'リセットプロセスを完了するには、以下の新しいパスワードを入力してください。';

  @override
  String get resetPasswordNewPassword => '新しいパスワード';

  @override
  String get resetPasswordConfirm => '新しいパスワード（確認）';

  @override
  String get resetPasswordSubmit => 'パスワードをリセット';

  @override
  String get resetPasswordMismatch => 'パスワードが一致しません。';

  @override
  String get recoverAccountTitle => 'アカウントを復元する';

  @override
  String get recoverAccountDescription =>
      'ユーザー名とリカバリーキットのリカバリーキーを入力し、新しいパスワードを選択してください。';

  @override
  String get recoverAccountNoKit =>
      '復旧キットをお持ちでない場合、このインスタンスの管理者にパスワードリセットリンクを依頼してください。';

  @override
  String get recoveryKitTitle => 'リカバリーキット';

  @override
  String get recoveryKitCreatedDescription =>
      'パスワードを忘れた場合、このキットがアカウントに戻る唯一の方法です。パスワードマネージャーや印刷物など、安全な場所に保管してください。';

  @override
  String get recoveryKitReplacedDescription =>
      '古いリカバリーキットはもう使えません。新しいキットは安全な場所に保管してください。';

  @override
  String get recoveryKitRecoveredDescription =>
      'パスワードがリセットされました。以前のリカバリーキットはもう使えません。新しいキットは安全な場所に保管してください。';

  @override
  String get recoveryKitWarning => 'このキーを持つ人は誰でもパスワードをリセットできます。絶対に共有しないでください。';

  @override
  String get recoveryKitKeyLabel => 'リカバリーキー';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName のリカバリーキット';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'このページは安全な場所に保管してください。パスワードを忘れた場合、アカウントに再度アクセスするために使用できます。このリカバリーキーを持つ人は誰でもパスワードをリセットできるため、絶対に共有しないでください。';

  @override
  String get recoveryKitInstanceLabel => 'インスタンス';

  @override
  String get recoveryKitCreatedAtLabel => '作成日';

  @override
  String get recoveryKitQrCaption => '詳細が入力された復旧ページを開くにはスキャンしてください。';

  @override
  String get recoveryKitStepsTitle => 'アカウントを復元する方法';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return '$recoverUrl にアクセスするか、QR コードをスキャンしてください。';
  }

  @override
  String get recoveryKitStepEnter => 'ユーザー名とこのリカバリーキーを入力してください。';

  @override
  String get recoveryKitStepPassword =>
      '新しいパスワードを選択してください。新しいリカバリーキットが発行され、このキットは無効になります。';

  @override
  String get recoveryKitBackupCodesTitle => '2段階認証のバックアップコード';

  @override
  String get recoveryKitBackupCodesNote => '各コードは、認証アプリの代わりとして一度だけ使用できます。';

  @override
  String get recoveryKitBackupCodesFailed => 'バックアップコードを読み込めませんでした。';

  @override
  String get recoveryKitIncludeBackupCodes => '保存する画像に二要素認証のバックアップコードを含める';

  @override
  String get recoveryKitCopy => 'コピー';

  @override
  String get recoveryKitCopied => 'リカバリーキーをコピーしました';

  @override
  String get recoveryKitSaveImage => '画像を保存';

  @override
  String get recoveryKitSaved => 'リカバリーキットを保存しました';

  @override
  String get recoveryKitSavedToPhotos => 'リカバリーキットを写真に保存しました';

  @override
  String get recoveryKitSaveFailed =>
      'リカバリーキットを保存できませんでした。もう一度試すか、代わりにキーをコピーしてください。';

  @override
  String get recoveryKitAcknowledge => 'リカバリーキットは安全な場所に保管しました';

  @override
  String get recoveryKitCreateFailed =>
      'リカバリーキットを作成できませんでした。後でアカウント設定から作成できます。';

  @override
  String get recoveryKitSectionTitle => 'リカバリーキット';

  @override
  String get recoveryKitSectionDescription => 'パスワードを忘れた場合にリセットできます。';

  @override
  String get recoveryKitNone => 'リカバリーキットがまだありません';

  @override
  String recoveryKitCreatedRelative(String time) {
    return '$timeに作成';
  }

  @override
  String get recoveryKitCreate => 'リカバリーキットを作成';

  @override
  String get recoveryKitCreateNew => '新しいキットを作成';

  @override
  String get recoveryKitReplaceTitle => '新しいリカバリーキットを作成しますか？';

  @override
  String get recoveryKitReplaceDescription => '新しいキットが作成されると、現在のキットは機能しなくなります。';

  @override
  String get recoveryKitReminderTitle => 'リカバリーキットを保存';

  @override
  String get recoveryKitReminderBody =>
      'メールアドレスが登録されていません。パスワードを忘れた場合、リカバリーキットが唯一の復旧手段となります。わずか1分で作成できます。';

  @override
  String get registerUsernameSignInHint => 'このユーザー名でサインインします。覚えやすいものを選択してください。';

  @override
  String get registerUsernameTaken => 'このユーザー名は既に使用されています';

  @override
  String get registerUsernameAvailable => 'このユーザー名は利用可能です';

  @override
  String get claimAccountUsernameDescription =>
      'ユーザー名とパスワードを選んでアカウントを申請してください。これらでサインインするので、覚えておけるものを選びましょう。';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'アカウントはまだ請求されていません。ユーザー名とパスワードがないと、他のデバイスからサインインできなくなり、アカウントへのアクセスを失う可能性があります。今すぐアカウントを請求して保護してください。';

  @override
  String get registerTitle => 'アカウントを作成';

  @override
  String get registerDisplayName => '表示名（任意）';

  @override
  String get registerDisplayNameHint => 'なんて呼ばれたいですか？';

  @override
  String get registerUsername => 'ユーザー名（任意）';

  @override
  String get registerUsernameHint => '空欄にするとランダムなユーザー名が設定されます';

  @override
  String get registerUsernameTagHint => '一意性を確保するため、4桁のタグが自動的に追加されます';

  @override
  String get registerDateOfBirth => '生年月日';

  @override
  String get registerDateOfBirthDone => '完了';

  @override
  String get registerDateOfBirthNotSet => '未設定';

  @override
  String get registerMonth => '月';

  @override
  String get registerDay => '日';

  @override
  String get registerYear => '年';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both': '<terms>利用規約</terms>と<privacy>プライバシーポリシー</privacy>に同意します',
      'terms': '<terms>利用規約</terms>に同意します',
      'other': '<privacy>プライバシーポリシー</privacy>に同意します',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'このインスタンスは不快なコンテンツや迷惑なユーザーを一切許容しないこと、そして管理者がこれらのルールに違反するコンテンツやアカウントを削除できることに同意します。';

  @override
  String get registerConfirmPassword => 'パスワード（確認）';

  @override
  String get registerSubmit => 'アカウント作成';

  @override
  String get registerHaveAccount => 'すでにアカウントをお持ちですか？ ';

  @override
  String get registerPendingApproval => 'アカウント申請は承認待ちです。管理者が承認するとサインインできます。';

  @override
  String get registerClosed =>
      '現在、登録は停止されています。アカウントを作成するには、管理者から受け取った登録リンクを使用してください。';

  @override
  String get passkeyNoCredentials =>
      'このアプリのパスキーが見つかりませんでした。代わりにメールとパスワードでログインしてください。';

  @override
  String get passkeyNoCredentialsForAccount =>
      'このデバイスにはこのアカウントのパスキーがありません。パスキーを保存したデバイスまたはパスワードマネージャーを使用してください。';

  @override
  String get passkeyDeviceNotSupported => 'このデバイスではパスキーはサポートされていません。';

  @override
  String get passkeyDomainNotAssociated =>
      'このアプリのパスキーが設定されていません。代わりにメールとパスワードでログインしてください。';

  @override
  String get passkeyTimeout => 'パスキー認証がタイムアウトしました。もう一度お試しください。';

  @override
  String get passkeyFailed => 'パスキー認証に失敗しました。もう一度お試しください。';

  @override
  String get errorUnableToCreateAccount => 'アカウントを作成できませんでした。もう一度お試しください。';

  @override
  String get errorUnableToSignIn => '現在サインインできません。もう一度お試しください。';

  @override
  String get errorServiceUnavailable =>
      'このインスタンスは一時的に利用できません。しばらくしてからもう一度お試しください。';

  @override
  String get errorInvalidEmailOrPassword => 'メールアドレスまたはパスワードが無効です。';

  @override
  String get errorInvalidUsernameOrPassword => 'ユーザー名またはパスワードが正しくありません。';

  @override
  String get errorUnableToSendResetLink => 'リセットリンクを送信できませんでした。もう一度お試しください。';

  @override
  String get errorUnableToResetPassword => 'パスワードをリセットできませんでした。もう一度お試しください。';

  @override
  String get embedInviteJoin => 'コミュニティに参加';

  @override
  String get embedInviteGoTo => 'コミュニティへ';

  @override
  String embedInviteOnline(String count) {
    return '$count オンライン';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    return '$formattedCount メンバー';
  }

  @override
  String get embedInviteUnknownTitle => '不明な招待';

  @override
  String get embedInviteUnknownSubtitle => '新しい招待をリクエストしてみてください。';

  @override
  String get embedInviteHiddenTitle => 'Invite hidden';

  @override
  String get embedInviteHiddenSubtitle => 'Streamer mode hides invites.';

  @override
  String get inviteLinkHidden => 'Invite link hidden';

  @override
  String get embedInviteUnavailable => '招待は利用できません';

  @override
  String get embedInviteJoinGroup => 'グループに参加';

  @override
  String get embedInviteAlreadyJoined => '参加済み';

  @override
  String get embedInviteDisabled => '招待が無効です';

  @override
  String get embedInvitePaused => 'このコミュニティへの招待は一時停止されています。';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productNameがレイドの可能性を検出したため、現在新しいユーザーは参加できません。';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'このコミュニティは現在、招待を一時停止しています。後でもう一度お試しください。';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productNameがこのコミュニティで潜在的なレイドを検出しました。招待は一時停止されているため、現在新しいユーザーは参加できません。';
  }

  @override
  String get inviteAcceptTitle => '招待されています';

  @override
  String get inviteAcceptJoinButton => 'コミュニティに参加';

  @override
  String get inviteAcceptGoToButton => 'コミュニティへ';

  @override
  String get inviteAcceptInvitesPaused => '招待は一時停止中';

  @override
  String get inviteAcceptNotFoundTitle => '招待が無効です';

  @override
  String get inviteAcceptNotFoundDescription => 'この招待は期限切れか無効になっている可能性があります。';

  @override
  String get invalidDeepLinkTitle => 'リンクを開けませんでした';

  @override
  String get invalidDeepLinkDescription =>
      'このリンクは壊れているか、ウェブでのみ利用可能か、アクセス権がない可能性があります。リンクを確認して、もう一度お試しください。';

  @override
  String get invalidDeepLinkGoHomeButton => 'ホームへ';

  @override
  String get inviteAcceptJoinGroupButton => 'グループに参加';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return '$inviterName さんからグループDMへの招待がありました';
  }

  @override
  String get inviteAcceptSomeone => '不明なユーザー';

  @override
  String get mentionUnknownChannel => '不明なチャンネル';

  @override
  String get channelAccessDeniedTitle => 'チャンネルへのアクセスが拒否されました';

  @override
  String get channelAccessDeniedDescription => 'このメッセージが送信されたチャンネルにアクセスできません。';

  @override
  String get messageJumpLinkNoAccess => 'アクセス権がありません';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => '共有テーマ';

  @override
  String get embedThemeWebOnly => 'テーマはウェブ版またはデスクトップ版でのみインポートできます。';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'ビジョナリー（$productName無期限）';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日間 $productName',
      one: '$count日間 $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count週間 $productName',
      one: '$count週間 $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか月間 $productName',
      one: '$countか月間 $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count年間の$productName',
      one: '$count年間の$productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return '$creatorTagさんから';
  }

  @override
  String get embedGiftClaimHelp => 'クリックしてギフトを受け取りましょう！';

  @override
  String get embedGiftAlreadyRedeemed => '使用済み';

  @override
  String get embedGiftClaimAccountHelp => 'ギフトを受け取るにはアカウントを登録してください。';

  @override
  String get embedGiftClaim => 'ギフトを受け取る';

  @override
  String get embedGiftClaimAccount => 'アカウントを登録して受け取る';

  @override
  String get embedGiftUnknownTitle => '不明なギフト';

  @override
  String get embedGiftUnknownSubtitle => 'このギフトコードは無効であるか、すでに受け取り済みです。';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return '$productNameサブスクリプションを有効にするために、ギフトを受け取ってください！';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'このギフトはすでに受け取り済みです。';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'このギフトはiOSアプリでは受け取れません。デスクトップアプリで受け取れます。';

  @override
  String get giftAcceptMaybeLater => 'また今度';

  @override
  String get giftRedeemedToast => 'ギフトを引き換えました！';

  @override
  String get giftRedeemInvalidTitle => '無効なギフトコード';

  @override
  String get giftRedeemInvalidMessage => 'このコードは無効であるか、既に使用されています。';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'ギフトはすでに引き換え済みです';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'このコードは既に使用されています。';

  @override
  String get giftRedeemNotFoundTitle => 'ギフトが見つかりません';

  @override
  String get giftRedeemNotFoundMessage => 'このコードは存在しません。';

  @override
  String get giftRedeemFailedTitle => 'ギフトの引き換えに失敗しました';

  @override
  String get giftRedeemFailedMessage => 'ギフトを引き換えられませんでした。もう一度お試しください。';

  @override
  String get giftVisionaryCannotRedeemTitle => 'このギフトは引き換えられません';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'ビジョナリーアカウントでは、Plutoniumギフトを交換できません。代わりに、リンクをコピーして友達と共有してください。';

  @override
  String get giftCopyLink => 'ギフトリンクをコピー';

  @override
  String get privacySettings => 'プライバシー設定';

  @override
  String get privacyDirectMessages => 'ダイレクトメッセージ';

  @override
  String get privacyDirectMessagesDescription =>
      'このコミュニティの他のメンバーからのダイレクトメッセージを許可する';

  @override
  String get privacyBotDirectMessages => 'ボットからのダイレクトメッセージ';

  @override
  String get privacyBotDirectMessagesDescription =>
      'このコミュニティのボットからのダイレクトメッセージを許可する';

  @override
  String get privacyMutualDmsDisabled =>
      'コミュニティ管理者は、このコミュニティ内での相互メンバーのみからのダイレクトメッセージの受信を無効にしました。';

  @override
  String get communityDebug => 'コミュニティデバッグ';

  @override
  String get copiedToClipboard => 'クリップボードにコピーしました';

  @override
  String get notificationSettings => '通知設定';

  @override
  String notificationMuteGuild(String guildName) {
    return '$guildNameをミュート';
  }

  @override
  String get notificationMuteDescription =>
      'コミュニティをミュートすると、メンションされない限り、未読インジケーターや通知が表示されなくなります';

  @override
  String get notificationCommunitySettings => 'コミュニティの通知設定';

  @override
  String get notificationAllMessages => 'すべてのメッセージ';

  @override
  String get notificationOnlyMentions => 'メンションのみ';

  @override
  String get notificationNothing => 'なし';

  @override
  String get notificationSuppressEveryone => '@everyone および @here のメンションを抑制する';

  @override
  String get notificationSuppressRoles => 'すべてのロールメンションを抑制';

  @override
  String get notificationMobilePush => 'モバイルプッシュ通知';

  @override
  String get notificationOverrides => '通知の個別設定';

  @override
  String get notificationSelectChannel => 'チャンネルまたはカテゴリを選択';

  @override
  String get notificationOnlyAtMentions => 'メンションのみ';

  @override
  String get notificationMuteChannel => 'チャンネルをミュート';

  @override
  String get notificationUnmuteChannel => 'チャンネルのミュートを解除';

  @override
  String get notificationUseCategoryDefault => 'カテゴリのデフォルト設定を使用';

  @override
  String get notificationUseCommunityDefault => 'コミュニティのデフォルトを使用';

  @override
  String get notificationNoCategory => 'カテゴリなし';

  @override
  String get dmMarkAsRead => '既読にする';

  @override
  String get dmMuteConversation => 'DMをミュート';

  @override
  String get dmUnmuteConversation => 'DMのミュートを解除';

  @override
  String get dmPinDm => 'DMをピン留め';

  @override
  String get dmUnpinDm => 'DMのピン留めを解除';

  @override
  String get dmAlwaysShowInSidebar => '常にサイドバーに表示';

  @override
  String get dmRemoveFromAlwaysShown => '常に表示から削除';

  @override
  String get dmCloseDm => 'DMを閉じる';

  @override
  String get dmCloseDmConfirmTitle => 'DMを閉じる';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return '$usernameさんとのDMを閉じますか？後でいつでも再開できます。';
  }

  @override
  String get dmDeleteMyMessagesTitle => 'この会話の自分のメッセージを削除しますか？';

  @override
  String get dmDeleteMyMessagesDescription =>
      'この会話であなたが送信したすべてのメッセージが完全に削除されます。この操作は元に戻せません。';

  @override
  String get dmCopyChannelId => 'チャンネルIDをコピー';

  @override
  String get dmChannelIdCopied => 'チャンネルIDをコピーしました';

  @override
  String get dmCopyUserId => 'ユーザーIDをコピー';

  @override
  String get dmUserIdCopied => 'ユーザーIDをコピーしました';

  @override
  String get dmViewProfile => 'プロフィールを見る';

  @override
  String get dmVoiceCall => '音声通話を開始';

  @override
  String get incomingVoiceCallTitle => '着信ボイスコール';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => '応答';

  @override
  String get incomingVoiceCallDecline => '拒否';

  @override
  String get incomingVoiceCallLabel => '着信';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => '無視';

  @override
  String get directVoiceCallNotEligible =>
      'この通話は現在開始できません。しばらくしてからもう一度お試しください。';

  @override
  String get voiceJoinCallFailed => 'この通話に接続できませんでした。接続を確認して、もう一度お試しください。';

  @override
  String get voiceJoinIncomingCallFailed =>
      'この通話に参加できませんでした。接続を確認して、もう一度お試しください。';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'サーバーへのこの通話の更新に失敗しました。接続を確認して、もう一度お試しください。';

  @override
  String get dmAddNote => 'メモを追加';

  @override
  String get dmEditGroup => 'グループを編集';

  @override
  String get dmInviteToCommunity => 'コミュニティに招待';

  @override
  String get dmBlock => 'ブロック';

  @override
  String get dmLeaveGroup => 'グループを退出';

  @override
  String dmInviteSentFor(String communityName) {
    return '$communityNameへの招待を送信しました';
  }

  @override
  String get dmInviteSendFailed => '招待を送信できませんでした。もう一度お試しください。';

  @override
  String dmGroupMemberCount(int count) {
    return '$count人';
  }

  @override
  String get dmMuteFor15Min => '15分間';

  @override
  String get dmMuteFor30Min => '30分間';

  @override
  String get dmMuteFor1Hour => '1時間';

  @override
  String get dmMuteFor3Hours => '3時間';

  @override
  String get dmMuteFor4Hours => '4時間';

  @override
  String get dmMuteFor8Hours => '8時間';

  @override
  String get dmMuteFor24Hours => '24時間';

  @override
  String get dmMuteFor3Days => '3日間';

  @override
  String get dmMuteForever => '自分でオンにするまで';

  @override
  String get dmPinGroupDm => 'グループDMをピン留め';

  @override
  String get dmUnpinGroupDm => 'グループDMのピン留めを解除';

  @override
  String get dmUnnamedGroup => '名前のないグループ';

  @override
  String dmOwnersGroup(String resolvedName) {
    return '$resolvedNameのグループ';
  }

  @override
  String get dmFavoriteDm => 'DMをお気に入りに追加';

  @override
  String get dmUnfavoriteDm => 'DMをお気に入りから削除';

  @override
  String get dmFavoriteGroupDm => 'グループDMをお気に入りに追加';

  @override
  String get dmUnfavoriteGroupDm => 'グループDMをお気に入りから削除';

  @override
  String get dmChangeFriendNickname => '友達のニックネームを変更';

  @override
  String get dmRemoveFriend => '友達から削除';

  @override
  String get dmAddFriend => '友達に追加';

  @override
  String get dmAcceptFriendRequest => '友達リクエストを承認';

  @override
  String get dmIgnoreFriendRequest => '友達リクエストを無視';

  @override
  String get dmFriendRequestSent => '友達リクエストを送信しました';

  @override
  String get dmUnblock => 'ブロックを解除';

  @override
  String get dmDebugUser => 'ユーザーをデバッグ';

  @override
  String get dmDebugChannel => 'チャンネルをデバッグ';

  @override
  String get dmDebugCategory => 'カテゴリーをデバッグ';

  @override
  String get dmPinned => 'DMをピン留めしました';

  @override
  String get dmUnpinned => 'DMのピン留めを解除しました';

  @override
  String get dmMuted => 'DMをミュートしました';

  @override
  String get dmUnmuted => 'DMのミュートを解除しました';

  @override
  String get dmRemoveFriendConfirmTitle => '友達から削除';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return '$usernameさんをフレンドから削除しますか？';
  }

  @override
  String get dmBlockConfirmTitle => 'ユーザーをブロック';

  @override
  String dmBlockConfirmDescription(String username) {
    return '$usernameさんをブロックしますか？メッセージやフレンドリクエストを送れなくなります。';
  }

  @override
  String get dmFriendRequestSentToast => '友達リクエストを送信しました';

  @override
  String get dmAddFriends => '友達を追加';

  @override
  String get addFriendSheetTitle => '友達に追加';

  @override
  String get addFriendUsernameLabel => '相手のユーザー名';

  @override
  String get addFriendSendRequest => 'リクエストを送信';

  @override
  String get addFriendNoUserFound => 'そのユーザー名を持つユーザーは見つかりませんでした。';

  @override
  String get addFriendInvalidUsername => '有効なユーザー名（ユーザー名#0000）を入力してください。';

  @override
  String get addFriendOutgoingSuccess => '友達リクエストを送信しました';

  @override
  String get addFriendClaimTitle => 'アカウントを登録';

  @override
  String get addFriendClaimDescription => '友達リクエストを送信するにはアカウントを登録してください。';

  @override
  String get addFriendVerifyTitle => 'メールアドレスを確認';

  @override
  String get addFriendVerifyDescription => '友達リクエストを送信する前に、メールアドレスの確認が必要です。';

  @override
  String get addFriendVerifyEmail => 'メールアドレスを確認';

  @override
  String addFriendIncomingRequests(int count) {
    return '受信したフレンドリクエスト ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return '送信済みフレンドリクエスト ($count)';
  }

  @override
  String get addFriendIncomingStatus => '受信した友達リクエスト';

  @override
  String get addFriendOutgoingStatus => '友達リクエストを送信しました';

  @override
  String get addFriendViewProfile => 'プロフィールを見る';

  @override
  String get addFriendAccept => '承認';

  @override
  String get addFriendIgnore => '無視';

  @override
  String get addFriendAcceptTitle => '友達リクエストを承認';

  @override
  String get addFriendIgnoreTitle => '友達リクエストを無視';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return '$userNameからの友達リクエストを承認しますか？';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return '$displayNameからの友達リクエストを無視しますか？';
  }

  @override
  String get addFriendCancelRequest => 'リクエストをキャンセル';

  @override
  String get addFriendCancelRequestFailed =>
      '友達リクエストをキャンセルできませんでした。もう一度お試しください。';

  @override
  String get addFriendNotAcceptingRequests => '現在、相手は友達リクエストを受け付けていません。';

  @override
  String get addFriendUnblockFirst => '友達リクエストを送信するには、まずブロックを解除してください。';

  @override
  String get addFriendCannotSendToSelf => '自分に友達リクエストを送信することはできません。';

  @override
  String get addFriendAlreadyFriends => 'このユーザーとはすでに友達です。';

  @override
  String get addFriendClaimToSend => '友達リクエストを送信するには、アカウント登録を完了してください。';

  @override
  String get addFriendVerifyToSend => '友達リクエストを送信する前にメールアドレスを確認してください。';

  @override
  String get addFriendFriendsListFull =>
      '友達リストが上限に達しているか、相手の友達リストが上限に達しています。誰かを削除してから、もう一度お試しください。';

  @override
  String get addFriendSendFailedTitle => '友達リクエストを送信できませんでした';

  @override
  String get addFriendSendFailedMessage => '友達リクエストを送信できませんでした。もう一度お試しください。';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'システム';

  @override
  String get userTagOp => '投稿者';

  @override
  String get emojiSearchPlaceholder => 'ぴったりの絵文字を見つけよう';

  @override
  String get emojiSearchEmpty => '検索に一致する絵文字はありません';

  @override
  String get emojiAutocompleteDefaultLabel => 'デフォルトの絵文字';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'これは$productNameのデフォルトの絵文字です。';
  }

  @override
  String get emojiInfoCustomGuildDescription => 'この絵文字はコミュニティのものです。どこでも使えます。';

  @override
  String get emojiInfoCustomUnknownDescription => 'これはコミュニティのカスタム絵文字です。';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'これはコミュニティのカスタム絵文字です。この絵文字を使うには、作者に招待をリクエストしてください。';

  @override
  String get emojiInfoFromHeader => 'この絵文字は〜から来ています';

  @override
  String get emojiInfoDiscoverableCommunity => '「探索」に掲載中';

  @override
  String get emojiInfoPrivateCommunity => '非公開コミュニティ';

  @override
  String get emojiInfoVerifiedCommunity => '認証済みコミュニティ';

  @override
  String get emojiInfoAddToFavorites => 'お気に入りに追加';

  @override
  String get emojiInfoRemoveFromFavorites => 'お気に入りから削除';

  @override
  String get emojiFrequentlyUsed => 'よく使うもの';

  @override
  String get emojiTabGifs => 'GIF';

  @override
  String get emojiTabMedia => 'メディア';

  @override
  String get emojiTabStickers => 'スタンプ';

  @override
  String get emojiTabEmojis => '絵文字';

  @override
  String get gifPickerSearch => 'GIFを検索';

  @override
  String get gifPickerSearchKlipy => 'Klipyを検索';

  @override
  String get gifPickerSearchTenor => 'Tenorを検索';

  @override
  String get gifPickerFavorites => 'お気に入り';

  @override
  String get gifPickerFavoritesEmptyTitle => 'お気に入りのGIFはまだありません';

  @override
  String get gifPickerFavoritesEmptyDescription => 'GIFにスターを付けて、ここに表示しましょう。';

  @override
  String get gifPickerTrending => 'トレンドGIF';

  @override
  String get gifPickerNoResultsTitle => '検索結果なし';

  @override
  String get gifPickerNoResultsDescription => '別の検索ワードを試す';

  @override
  String get gifPickerLoadFailedTitle => 'GIFを読み込めませんでした';

  @override
  String get gifPickerLoadFailedBody => '接続を確認して、もう一度お試しください。';

  @override
  String get emojiCategoryPeople => 'ユーザー';

  @override
  String get emojiCategoryNature => '自然';

  @override
  String get emojiCategoryFood => '食べ物・飲み物';

  @override
  String get emojiCategoryActivity => 'アクティビティ';

  @override
  String get emojiCategoryTravel => '旅行・場所';

  @override
  String get emojiCategoryObjects => '物';

  @override
  String get emojiCategorySymbols => '記号';

  @override
  String get emojiCategoryFlags => '旗';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Plutoniumで$emojiCount個の絵文字を$communityCount個のコミュニティからアンロック。';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => '今後表示しない';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'カスタム絵文字$count個',
      one: 'カスタム絵文字$count個',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'コミュニティ$count個',
      one: 'コミュニティ$count個',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'ぴったりのスタンプを見つけよう';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => '使えるスタンプがありません';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'スタンプのあるコミュニティに参加すると、ここで使えるようになります。';

  @override
  String get stickerPickerEmptyHereTitle => '使えるスタンプがありません';

  @override
  String get stickerPickerEmptyHereBody => 'この会話で使えるスタンプはありません。';

  @override
  String get stickerPickerNoResultsTitle => 'スタンプが見つかりませんでした';

  @override
  String get stickerPickerNoResultsBody => '別のキーワードで検索してみてください。';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Plutoniumで$communityCountの$stickerCountをアンロック。';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'スタンプ$count個',
      one: 'スタンプ$count個',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => '外部リンクの警告';

  @override
  String externalLinkWarningLeaving(String productName) {
    return '$productNameから移動します';
  }

  @override
  String get externalLinkWarningDescription => '外部リンクは危険な場合があります。ご注意ください。';

  @override
  String get externalLinkWarningDestinationUrl => 'リンク先URL:';

  @override
  String get externalLinksSectionTitle => '外部リンク';

  @override
  String get externalLinksSectionDescription => '外部リンク警告の処理方法を設定します。';

  @override
  String get externalLinkWarningTrustPrefix => '常に信頼する ';

  @override
  String get externalLinkWarningTrustSuffix => ' — 次回からこの警告をスキップ';

  @override
  String get externalLinkVisitSite => 'サイトへ移動';

  @override
  String get externalLinkTrustAllLabel => 'すべての外部リンクを信頼する';

  @override
  String get externalLinkStripTrackingLabel => 'URLからトラッキングパラメーターを削除';

  @override
  String get externalLinkStripTrackingDescription =>
      '送信するメッセージ内のURLからトラッキングパラメーター（utm_source、fbclid、gclidなど）を自動的に削除します。リンクは相手に届く前にクリーンアップされます。';

  @override
  String get externalLinkTrustAllConfirmTitle => 'すべての外部リンクを信頼しますか？';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'すべての外部リンクを信頼し、ドメインごとの警告をスキップします。既存の信頼済みドメインは上書きされます。セキュリティが低下します。';

  @override
  String get externalLinkTrustAllConfirmAction => 'すべて信頼';

  @override
  String get externalLinkStopTrustingAllTitle => 'すべてのリンクの信頼を解除しますか？';

  @override
  String get externalLinkStopTrustingAllDescription =>
      '外部リンクの警告が再度表示されます。信頼できるドメインは個別に追加する必要があります。';

  @override
  String get externalLinkStopTrustingAllAction => '「すべて信頼」を無効にする';

  @override
  String get externalLinkTrustedAllDescription =>
      'すべての外部リンクは信頼済みです。警告は表示されません。';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return '$count件の信頼済みドメインがあります。外部リンクにアクセスしたときにチェックボックスをオンにして、さらに追加してください。';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      '有効にすると、外部リンクの警告は表示されません。これは安全性が低くなります。';

  @override
  String get imageFileTooLarge => '画像ファイルが大きすぎます。10MB未満のファイルを選択してください。';

  @override
  String get animatedAvatarsRequirePlutonium => 'アニメーションアバターにはPlutoniumが必要です';

  @override
  String get animatedBannersRequirePlutonium => 'アニメーションバナーにはPlutoniumが必要です';

  @override
  String get animatedAvifNotSupported => 'アニメーションAVIFはサポートされていません';

  @override
  String get animatedAvifNotSupportedBody =>
      'アニメーションAVIFファイルの切り抜きと回転はまだサポートされていません。続行すると、元の形式でアップロードされます。';

  @override
  String get uploadAsIs => 'そのままアップロード';

  @override
  String get croppingAnimatedNotSupported =>
      'アニメーション画像の切り抜きはまだサポートされていません。元のアップロードが使用されます。';

  @override
  String get cropAvatar => 'アバターを切り抜き';

  @override
  String get cropBanner => 'バナーを切り抜き';

  @override
  String get skip => 'スキップ';

  @override
  String get crop => '切り抜く';

  @override
  String get cropTouchHint => 'ピンチでズーム、ドラッグで位置を調整';

  @override
  String get cropMouseHint => '角をドラッグしてサイズ変更、内側をドラッグして移動';

  @override
  String get changeYourFluxerTag => 'ユーザー名を変更';

  @override
  String get fluxerTagDescriptionBase =>
      'ユーザー名に使用できるのは、文字（a-z、A-Z）、数字（0-9）、アンダースコアのみです。大文字・小文字は区別されません。';

  @override
  String get fluxerTagDescriptionVisionary =>
      'ユーザー名は、文字（a-z、A-Z）、数字（0-9）、およびアンダースコアのみを含むことができます。ユーザー名は大文字と小文字を区別しません。#0000から#9999までの任意の4桁のタグを選択できます。';

  @override
  String get fluxerTagDescriptionPremium =>
      'ユーザー名は、文字（a-z、A-Z）、数字（0-9）、およびアンダースコアのみを含むことができます。ユーザー名は大文字と小文字を区別しません。#0001から#9999までの任意の4桁のタグを選択できます。';

  @override
  String validationLengthRange(int min, int max) {
    return '$minから$max文字の間';
  }

  @override
  String get validationAllowedChars => '半角英数字とアンダースコア (_) のみ使用できます';

  @override
  String get fluxerTagAlreadyTaken => 'ユーザー名は既に使用されています';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'ユーザー名 $username#$discriminatorは既に使用されています。続行すると、ディスクリミネータは自動的に再ロールされます。';
  }

  @override
  String get customTagIsTemporary => 'カスタムタグは一時的です';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'カスタムの4桁タグは、Plutoniumサブスクリプションがアクティブな間のみ利用可能です。サブスクリプションが$dateに期限切れになると、3日間の猶予期間の後、タグはランダムに割り当てられた番号に戻ります。';
  }

  @override
  String get customTagTemporaryBody =>
      'カスタムの4桁タグは、Plutoniumサブスクリプションがアクティブな間のみ利用可能です。サブスクリプションが期限切れになると、3日間の猶予期間の後、タグはランダムに割り当てられた番号に戻ります。';

  @override
  String get iUnderstandContinue => '理解しました、続行';

  @override
  String get premiumWarningPendingDiscriminator =>
      'このユーザー名、Plutoniumサブスクリプションが終了したときにカスタムの4桁タグはランダムな番号に戻ります。サブスクリプションの更新に失敗した場合、タグが変更される前に3日間の猶予期間があります。';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'カスタムの4桁タグ（#$discriminator）は、Plutoniumサブスクリプションがアクティブな間有効です。サブスクリプションが終了するか、3日間の猶予期間後に更新に失敗した場合、タグはランダムな番号に戻ります。';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      '4桁のタグをカスタマイズするか、ユーザー名を変更するときに保持してください';

  @override
  String get fluxerTagUpdated => 'ユーザー名を更新しました';

  @override
  String get fluxerTagUpdateFailed => 'ユーザー名。もう一度お試しください。';

  @override
  String get continueAction => '続行';

  @override
  String get profileCustomizationTitle => 'プロフィールをカスタマイズ';

  @override
  String get profileCustomizationDescription => 'プロフィールを編集して、ライブプレビューを確認';

  @override
  String get usernameLabel => 'ユーザー名';

  @override
  String get claimAccountToChangeFluxerTag => 'アカウントを登録してユーザー名を変更';

  @override
  String get changeFluxerTag => 'ユーザー名を変更';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Plutoniumを使って、お好みの4桁のタグ（#$discriminator）にカスタマイズ';
  }

  @override
  String get changeUsernameAndTagHint => 'ユーザー名と4桁のタグを変更';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'カスタムタグ（#$discriminator）はPlutoniumサブスクリプションに紐づいています。期限が切れるとランダムなタグに戻ります。';
  }

  @override
  String get displayNameLabel => '表示名';

  @override
  String get pronounsLabel => '代名詞';

  @override
  String get avatarLabel => 'アバター';

  @override
  String get changeAvatar => 'アバターを変更';

  @override
  String get removeAvatar => 'アバターを削除';

  @override
  String get avatarDescription => 'PNG、JPEG、WebP、GIF。最大10MB。推奨：512×512px';

  @override
  String get bannerLabel => 'バナー';

  @override
  String get changeBanner => 'バナーを変更';

  @override
  String get removeBanner => 'バナーを削除';

  @override
  String get bannerDescription => 'PNG、JPEG、WebP、GIF。最大10MB。最小：960×540px（16:9）';

  @override
  String get accentColorLabel => 'アクセントカラー';

  @override
  String get accentColorDescription => 'プロフィール上の枠線とバナーの色をカスタマイズします';

  @override
  String get aboutMeLabel => '自己紹介';

  @override
  String get aboutMeHelperText => 'リンク、絵文字、マークダウンが使えます。';

  @override
  String get emojiPickerTitle => '絵文字';

  @override
  String get profileBadgesSettingsTitle => 'バッジ';

  @override
  String get profileBadgesSettingsDescription => 'プロフィールで他の人に表示するバッジを選べます。';

  @override
  String get profileBadgesSettingsEmpty => 'まだバッジがありません。';

  @override
  String get profileBadgesSettingsLoadFailed => 'バッジを読み込めませんでした。';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'プロフィールに$badgeLabelを表示';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'すべてのバッジを表示';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ほかに+$count個のバッジ、すべて表示',
      one: 'ほかに+$count個のバッジ、すべて表示',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Visionaryバッジが表示されていて、サブスクリプションとして表示していない場合にのみ表示されます。';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutoniumバッジのプライバシー';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Plutoniumバッジが他者にどのように表示されるかを制御';

  @override
  String get hidePlutoniumBadgeLabel => 'Plutoniumバッジを完全に非表示';

  @override
  String get hidePlutoniumBadgeDescription => 'Plutoniumバッジを他のユーザーから完全に非表示にする';

  @override
  String get hidePlutoniumPurchaseDate => 'Plutonium購入日を非表示';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Plutonium購入日（$date）を非表示';
  }

  @override
  String get hidePurchaseDateDescription => 'Plutoniumを最初に購入した日付をバッジから削除';

  @override
  String get maskVisionaryAsSubscription => 'Visionaryをサブスクリプションとして表示';

  @override
  String get maskVisionaryDescription => 'Visionaryを通常のサブスクリプションとして表示する';

  @override
  String get hideVisionaryIdBadge => 'Visionary IDバッジを非表示';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Visionary IDバッジ（#$sequence）を非表示';
  }

  @override
  String get hideVisionaryIdDescription => 'Visionary IDバッジを削除';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass取得日: $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'プロフィールにバッジを表示';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return '$operatorPassNameを手に入れた時期を非表示にする';
  }

  @override
  String get operatorPassHideCount => 'Operator Passの枚数を非表示にする';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG、PNG、WebP。最大10MB。推奨：512×512px。アニメーションアバター（GIF）にはPlutoniumが必要です。';

  @override
  String get bannerPlutoniumUpsell =>
      '静止画またはアニメーションバナー画像でプロフィールをカスタマイズして目立たせましょう。';

  @override
  String get getPlutonium => 'Plutoniumを入手';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere => 'このバージョンのアプリではPlutoniumを購入できません。';

  @override
  String get profilePreviewLabel => 'プレビュー';

  @override
  String get profilePreviewMessage => 'メッセージ';

  @override
  String profilePreviewMemberSince(String productName) {
    return '$productNameのメンバー登録日';
  }

  @override
  String get unclaimedAccountTitle => '未登録アカウント';

  @override
  String get unclaimedAccountDescription =>
      'アカウントはまだ請求されていません。メールアドレスとパスワードがないと、アクセスを失う可能性があります。今すぐアカウントを請求して保護してください。';

  @override
  String get claimAccount => 'アカウントを登録';

  @override
  String get profileTypeLabel => 'プロフィールタイプ';

  @override
  String get profileTypeGlobal => 'グローバルプロフィール';

  @override
  String get profileTypeGuildDescription =>
      'コミュニティごとのプロフィールを編集中です。このプロフィールはこのコミュニティ内でのみ表示され、グローバルプロフィールよりも優先されます。';

  @override
  String get communityNicknameLabel => 'コミュニティニックネーム';

  @override
  String get perGuildPremiumUpsellText =>
      'コミュニティごとのアバター、バナー、アクセントカラー、自己紹介のカスタマイズにはPlutoniumが必要です。コミュニティのニックネームと代名詞は誰でも無料で利用できます。';

  @override
  String get avatarModeInherit => 'グローバルプロフィールを使用';

  @override
  String get avatarModeCustom => 'カスタム画像を使用';

  @override
  String get avatarModeUnset => '表示しない';

  @override
  String get profileSavedToast => 'プロフィールを更新しました';

  @override
  String get sudoTitle => '本人確認';

  @override
  String get sudoDescription => 'この操作を続行するには確認が必要です。';

  @override
  String get sudoAuthenticatorCode => '認証コード';

  @override
  String get sudoMethodPassword => 'パスワード';

  @override
  String get sudoMethodTotp => '認証アプリ';

  @override
  String get sudoVerificationFailed => '確認に失敗しました。もう一度お試しください。';

  @override
  String get sudoWrongPassword => 'パスワードが正しくありません。もう一度お試しください。';

  @override
  String get sudoEmailCodeSend => 'コードをメールで送信';

  @override
  String get sudoEmailCodeSent => 'メールアドレスに6桁のコードを送信しました。';

  @override
  String get sudoEmailCodeLabel => 'メールに記載されたコード';

  @override
  String get sudoEmailCodeResend => '新しいコードを送信';

  @override
  String get sudoSsoReauthHint => '本人確認のため、もう一度サインインしてください。';

  @override
  String get sudoSsoReauthButtonGeneric => 'もう一度サインイン';

  @override
  String sudoSsoReauthButton(String provider) {
    return '$providerでサインイン';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      '別のアカウントでサインインしました。ここで使っているアカウントでサインインしてください。';

  @override
  String get sudoPasskeyUnavailable =>
      'このインスタンスのパスキーはこのアプリでは使えません。認証アプリかバックアップコードを使うか、ウェブで確認してください。';

  @override
  String get securityAccountTitle => 'アカウント';

  @override
  String get securityAccountDescription => 'メールアドレス、パスワード、アカウント設定を管理する';

  @override
  String get securitySectionTitle => 'セキュリティ';

  @override
  String get securitySectionDescription => '2段階認証とパスキーでアカウントを保護する';

  @override
  String get securitySectionDescriptionNoPasskeys => '2段階認証でアカウントを保護する';

  @override
  String get securityLoginEmailSectionTitle => 'メール設定';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return '$productNameへのサインインに使用するメールアドレスを管理する';
  }

  @override
  String get securityLoginEmailAddressLabel => 'メールアドレス';

  @override
  String get securityLoginNoEmailSet => 'メールアドレスが未設定です';

  @override
  String get securityLoginChangeEmail => 'メールアドレスを変更';

  @override
  String get securityLoginAddEmail => 'メールアドレスを追加';

  @override
  String get securityLoginReveal => '表示';

  @override
  String get securityLoginHide => '非表示';

  @override
  String get securityLoginPasswordSectionTitle => 'パスワード';

  @override
  String get securityLoginPasswordSectionDescription =>
      'アカウントを安全に保つためにパスワードを変更する';

  @override
  String get securityLoginCurrentPasswordLabel => '現在のパスワード';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return '$dateに変更しました';
  }

  @override
  String get securityLoginPasswordNeverChanged => '変更履歴：なし';

  @override
  String get securityLoginNoPasswordSet => 'パスワード未設定';

  @override
  String get securityLoginChangePassword => 'パスワードを変更';

  @override
  String get securityLoginSetPassword => 'パスワードを設定';

  @override
  String get passwordChangeTitle => 'パスワードを変更';

  @override
  String get passwordChangeIntroDescription =>
      'パスワードを変更する前に、本人確認のため、ご登録のメールアドレスに確認コードを送信します。';

  @override
  String get passwordChangeStart => '開始';

  @override
  String get passwordChangeVerifyTitle => 'メールアドレスを確認';

  @override
  String get passwordChangeVerifyDescription => 'メールアドレスに送信された確認コードを入力してください。';

  @override
  String get passwordChangeVerificationCode => '認証コード';

  @override
  String get passwordChangeVerify => '認証';

  @override
  String get passwordChangeNewPasswordTitle => '新しいパスワードを設定';

  @override
  String get passwordChangeNewPasswordDescription => '以下の新しいパスワードを入力してください。';

  @override
  String get passwordChangeNewPassword => '新しいパスワード';

  @override
  String get passwordChangeConfirmPassword => '新しいパスワード（確認）';

  @override
  String get passwordChangeSubmit => 'パスワードを変更';

  @override
  String get passwordChangeSuccess => 'パスワードを変更しました';

  @override
  String get passwordChangePasswordsDoNotMatch => 'パスワードが一致しません';

  @override
  String get passwordChangeInvalidCode => 'コードが無効または期限切れです';

  @override
  String get emailChangeTitle => 'メールアドレスを変更';

  @override
  String get emailChangeIntroDescription =>
      'メールアドレスを変更する前に、本人確認のための認証コードをお送りします。';

  @override
  String get emailChangeStart => '開始';

  @override
  String get emailChangeVerifyOriginalTitle => '現在のメールアドレスを確認';

  @override
  String get emailChangeVerifyOriginalDescription =>
      '現在登録されているメールアドレスに送信された認証コードを入力してください。';

  @override
  String get emailChangeNewEmailTitle => '新しいメールアドレスを入力';

  @override
  String get emailChangeNewEmailDescription => '使用したい新しいメールアドレスを入力してください。';

  @override
  String get emailChangeNewEmailLabel => '新しいメールアドレス';

  @override
  String get emailChangeNewEmailSubmit => '認証コードを送信';

  @override
  String get emailChangeVerifyNewTitle => '新しいメールアドレスを確認';

  @override
  String get emailChangeVerifyNewDescription =>
      '新しいメールアドレスに送信された認証コードを入力してください。';

  @override
  String get emailChangeSuccess => 'メールアドレスを変更しました';

  @override
  String get emailChangeInvalidCode => 'コードが無効または期限切れです';

  @override
  String get resend => '再送';

  @override
  String resendCountdown(int seconds) {
    return '再送信 ($seconds秒)';
  }

  @override
  String get verificationCode => '認証コード';

  @override
  String get verify => '認証';

  @override
  String get enable => '有効にする';

  @override
  String get disable => '無効にする';

  @override
  String get delete => '削除';

  @override
  String get save => '保存';

  @override
  String get securityTfaSectionTitle => '2段階認証';

  @override
  String get securityTfaSectionDescription => 'アカウントのセキュリティをさらに強化します';

  @override
  String get securityTfaAuthenticatorApp => '認証アプリ';

  @override
  String get securityTfaAuthenticatorEnabled => '2段階認証は有効です';

  @override
  String get securityTfaAuthenticatorDisabled => '認証アプリを使用して2段階認証コードを生成する';

  @override
  String get securityTfaBackupCodes => 'バックアップコード';

  @override
  String get securityTfaBackupCodesDescription => 'アカウント復旧用のバックアップコードを表示・管理';

  @override
  String get securityTfaViewCodes => 'コードを表示';

  @override
  String get securityPasskeysSectionTitle => 'パスキー';

  @override
  String get securityPasskeysSectionDescription =>
      'パスワードなしのサインインと2段階認証にパスキーを使用する';

  @override
  String get securityPasskeysRegistered => '登録済みパスキー';

  @override
  String get securityPasskeysNone => 'パスキーは登録されていません';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'パスキー$count件',
      one: 'パスキー$count件',
    );
    return '$_temp0登録済み (最大10件)';
  }

  @override
  String get securityPasskeysAdd => 'パスキーを追加';

  @override
  String securityPasskeysAdded(String date) {
    return '追加日: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return '最終使用日: $date';
  }

  @override
  String get securityPasskeysRename => '名前を変更';

  @override
  String get securityPasskeysDeleteTitle => 'パスキーを削除';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'パスキー「$name」を削除してもよろしいですか？';
  }

  @override
  String get securityPasskeyNameTitle => 'パスキーに名前を付ける';

  @override
  String get securityPasskeyNameLabel => 'パスキー名';

  @override
  String get securityPasskeyNameHint => '例: YubiKey、iPhone、会社のPC';

  @override
  String get securityClaimTitle => 'セキュリティ機能';

  @override
  String get securityClaimDescription =>
      'アカウントを登録して、2段階認証やパスキーなどのセキュリティ機能にアクセスしましょう。';

  @override
  String get securityVerifyEmailRequired =>
      '2段階認証またはパスキーを設定する前に、メールアドレスを確認する必要があります。';

  @override
  String get totpEnableTitle => '認証アプリを設定';

  @override
  String get totpEnableDescription => '認証アプリでQRコードをスキャンして、2段階認証用のコードを生成してください。';

  @override
  String get totpEnableCodeLabel => 'コード';

  @override
  String get totpEnableCodeHint => '認証アプリから6桁のコードを入力してください';

  @override
  String get totpEnableSuccess => '2段階認証が有効になりました';

  @override
  String get totpDisableTitle => '認証アプリを削除';

  @override
  String get totpDisableDescription => '2段階認証を無効にするには、認証アプリから6桁のコードを入力してください。';

  @override
  String get totpDisableSuccess => '2段階認証を無効にしました';

  @override
  String get backupCodesTitle => 'バックアップコード';

  @override
  String get backupCodesWarning =>
      '認証アプリにアクセスできなくなり、これらのコードがない場合、アカウントに永久にアクセスできなくなります。今すぐダウンロードまたはコピーして、安全な場所に保管してください。';

  @override
  String get backupCodesCopy => 'コピー';

  @override
  String get backupCodesCopied => 'バックアップコードをクリップボードにコピーしました';

  @override
  String get backupCodesAcknowledge => 'バックアップコードをダウンロードまたはコピーし、安全な場所に保管しました。';

  @override
  String get backupCodesDone => '完了';

  @override
  String get dangerZoneSectionTitle => '危険な操作';

  @override
  String get dangerZoneSectionDescription => '元に戻せない破壊的な操作';

  @override
  String get dangerZoneDisableTitle => 'アカウントを無効にする';

  @override
  String get dangerZoneDisableDescription =>
      'アカウントを一時的に停止します。再度ログインすると、いつでも再開できます。';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'アカウントと個人データを削除します。メッセージも削除できます。';

  @override
  String get dangerZoneDeleteIntro =>
      'アカウント、プロフィール、個人データが削除されます。削除しなかったメッセージは、名前やプロフィールが外された状態で送信した場所に残ります。';

  @override
  String get dangerZoneDeleteMessagesLabel => 'メッセージも削除する';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'アカウントと一緒に、DM、グループDM、コミュニティで送信したすべてのメッセージを削除します。';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'データのコピーを残すには、先に$privacyDashboardでエクスポートをリクエストしてください。';
  }

  @override
  String get dangerZoneDeleteLater => '14日後に削除';

  @override
  String get dangerZoneDeleteLaterHint => '14日以内にサインインすると、キャンセルできます。';

  @override
  String get dangerZoneDeleteSchedule => '削除を予約';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'アカウントは、このインスタンスの待機期間が過ぎると削除されます。それまでにサインインすると、削除はキャンセルされます。';

  @override
  String get dangerZoneDeleteNow => '今すぐ削除';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'アカウントを今すぐ削除しますか？';

  @override
  String get dangerZoneDeleteNowConfirmBody => 'アカウントはすぐに削除され、復元できません。';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'PlutoniumのサブスクリプションはAppleから請求されています。アカウントを削除してもサブスクリプションはキャンセルされないため、先にApp Storeでキャンセルしてください。';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'PlutoniumのサブスクリプションはGoogle Playから請求されています。アカウントを削除してもサブスクリプションはキャンセルされないため、先にGoogle Playでキャンセルしてください。';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'アカウントを無効にすると、すべてのセッションからログアウトされます。再度ログインすることで、いつでもアカウントを再有効化できます。';

  @override
  String get dangerZoneDeleteTitle => 'アカウントを削除';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'アカウントを削除できません';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'あなたは以下のコミュニティのオーナーです。アカウントを削除する前に、各コミュニティを削除するか、別のメンバーに譲ってください。';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'コミュニティをタップすると設定が開きます。「コミュニティを削除」は一番下にあります。譲るには、「メンバー」を開いてメンバーをタップし、プロフィールの3つの点をタップして「所有権を移行」を選んでください。';

  @override
  String get claimAccountTitle => 'アカウントを登録';

  @override
  String get claimAccountDescription =>
      'メールアドレスとパスワードを追加してアカウントを登録してください。登録完了前に、認証コードをメールでお送りします。';

  @override
  String get claimAccountEmailLabel => 'メールアドレス';

  @override
  String get claimAccountPasswordLabel => 'パスワード';

  @override
  String get claimAccountSendCode => 'コードを送信';

  @override
  String get claimAccountVerifyDescription =>
      'メールアドレスに送信されたコードを入力して認証してください。コードが確認されると、パスワードが設定されます。';

  @override
  String get claimAccountSuccess => 'アカウントを登録しました';

  @override
  String get genericError => 'エラーが発生しました';

  @override
  String get networkErrorMessage => 'エラーが発生しました。もう一度お試しください。';

  @override
  String get invalidCode => 'コードが無効です';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count年前',
      one: '$count年前',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか月前',
      one: '$countか月前',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日前',
      one: '$count日前',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間前',
      one: '$count時間前',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分前',
      one: '$count分前',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count週間前',
      one: '$count週間前',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分後',
      one: '$count分後',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間後',
      one: '$count時間後',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' $count日後',
      one: '$count日後',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' $count 週間後',
      one: '$count週間後',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countか月後',
      one: '$countか月後',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' $count年後',
      one: '$count年後',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'たった今';

  @override
  String get authorizedAppsTitle => '連携アプリ';

  @override
  String authorizedAppsDescription(String productName) {
    return 'これらのアプリはあなたの$productNameアカウントへのアクセスを許可されています。';
  }

  @override
  String get authorizedAppsEmptyTitle => '承認済みアプリはありません';

  @override
  String get authorizedAppsEmptyDescription => 'アカウントへのアクセスを許可したアプリはありません。';

  @override
  String get authorizedAppsLoadError => '承認済みアプリの読み込みに失敗しました';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return '$dateに承認済み';
  }

  @override
  String get authorizedAppsPermissionsGranted => '付与された権限';

  @override
  String get authorizedAppsRevoke => '取り消し';

  @override
  String get authorizedAppsRevokeTitle => 'アプリのアクセスを取り消す';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return '$appNameのアクセスを取り消してもよろしいですか？このアプリはあなたのアカウントにアクセスできなくなります。';
  }

  @override
  String get authorizedAppsScopeIdentify => '基本的なプロフィール情報（ユーザー名、アバターなど）にアクセス';

  @override
  String get authorizedAppsScopeEmail => 'メールアドレスを表示';

  @override
  String get authorizedAppsScopeGuilds => '参加中のコミュニティを見る';

  @override
  String get authorizedAppsScopeConnections => '連携済みアカウントを見る';

  @override
  String get authorizedAppsScopeBot => 'リクエストされた権限でボットをコミュニティに追加';

  @override
  String get authorizedAppsScopeAdmin => '管理者エンドポイントにアクセスする';

  @override
  String get applicationsTitle => 'アプリ';

  @override
  String get applicationsCreate => 'アプリを作成';

  @override
  String get applicationsCreateSubmit => '作成';

  @override
  String get applicationsCreateClaimTooltip => 'アカウントを登録して、アプリを作成しましょう。';

  @override
  String applicationsDocsLink(String domain) {
    return 'ドキュメントを読む（$domain）';
  }

  @override
  String get applicationsLoadError => 'アプリを読み込めません';

  @override
  String get applicationsLoadErrorDescription => '接続を確認して、もう一度お試しください。';

  @override
  String get applicationsEmptyTitle => 'まだアプリはありません';

  @override
  String applicationsEmptyDescription(String apiName) {
    return '$apiNameを始めるには、最初のアプリケーションを作成してください。';
  }

  @override
  String applicationsCreated(String date) {
    return '作成日: $date';
  }

  @override
  String get applicationsName => 'アプリ名';

  @override
  String get applicationsNameHint => '自分のアプリ';

  @override
  String get applicationsNameRequired => 'アプリ名を入力してください';

  @override
  String get applicationsBackToList => 'リストに戻る';

  @override
  String get applicationsDetailLoadError => 'このアプリを読み込めませんでした';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'もう一度お試しいただくか、アプリのリストに戻ってください。';

  @override
  String get applicationsId => 'アプリID';

  @override
  String get applicationsCopyId => 'IDをコピー';

  @override
  String get applicationsSecretsTitle => 'シークレットとトークン';

  @override
  String get applicationsSecretsDescription =>
      'これらは安全に保管してください。再生成すると、既存の連携が動作しなくなります。';

  @override
  String get applicationsClientSecret => 'クライアントシークレット';

  @override
  String get applicationsBotToken => 'ボットトークン';

  @override
  String get applicationsRegenerate => '再生成';

  @override
  String get applicationsRegenerateClientSecretTitle => 'クライアントシークレットを再生成しますか？';

  @override
  String get applicationsRegenerateBotTokenTitle => 'ボットトークンを再生成しますか？';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      '再生成すると現在のシークレットは無効になります。古い値を使用しているコードをすべて更新してください。';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      '再生成すると現在のトークンは無効になります。古い値を使用しているコードをすべて更新してください。';

  @override
  String get applicationsClientSecretRegenerated =>
      'クライアントシークレットを再生成しました。古いシークレットを使用しているコードを更新してください。';

  @override
  String get applicationsBotTokenRegenerated =>
      'ボットトークンを再生成しました。古いトークンを使用しているコードを更新してください。';

  @override
  String get applicationsRegenerateFailed => 'シークレットを再生成できませんでした';

  @override
  String get applicationsInfoTitle => 'アプリ情報';

  @override
  String get applicationsInfoDescription => '基本設定と許可されたリダイレクトURI。';

  @override
  String get applicationsPublicBot => '公開ボット';

  @override
  String get applicationsPublicBotDescription =>
      '誰でもこのボットを自分のコミュニティに招待できるようにします。';

  @override
  String get applicationsRequireCodeGrant => 'OAuth2コードグラントを必須にする';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'このボットを招待するには、リダイレクトURIと認証コードが必要です。';

  @override
  String get applicationsRedirectUris => 'リダイレクトURI';

  @override
  String get applicationsAddRedirect => 'リダイレクトを追加';

  @override
  String get applicationsDeleteRedirect => 'リダイレクトURIを削除';

  @override
  String get applicationsBotProfileTitle => 'ボットプロフィール';

  @override
  String get applicationsBotProfileDescription => 'ボットのアバター、タグ、詳細なプロフィール情報。';

  @override
  String get applicationsBotAvatar => 'ボットのアバター';

  @override
  String get applicationsUsernameRequired => 'ユーザー名は必須です';

  @override
  String get applicationsUsernameTooLong => 'ユーザー名は32文字以内で入力してください';

  @override
  String get applicationsUsernameInvalid => 'ユーザー名には文字、数字、アンダースコアのみ使用できます';

  @override
  String get applicationsBotUsername => 'ボットのユーザー名';

  @override
  String get applicationsDiscriminator => '識別子';

  @override
  String get applicationsBotBio => 'ボットの自己紹介';

  @override
  String get applicationsBotBioHint => '便利な機能が使えるボットです！';

  @override
  String get applicationsNoBotBanner => 'ボットバナーなし';

  @override
  String get applicationsFriendlyBot => '友達になれるボット';

  @override
  String get applicationsFriendlyBotDescription =>
      'ユーザーがこのボットに友達リクエストを送信し、手動で承認できるようにします。';

  @override
  String get applicationsManualFriendApproval => '友達リクエストの手動承認を必須にする';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'このボットへの友達リクエストは手動での承認が必要です。';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2 URLビルダー';

  @override
  String get applicationsOauthBuilderDescription => 'スコープと権限を指定して、承認URLを作成します。';

  @override
  String get applicationsScopes => 'スコープ';

  @override
  String get applicationsRedirectUri => 'リダイレクトURI';

  @override
  String get applicationsSelectRedirectUri => 'リダイレクトURIを選択';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'このボットはOAuth2コードグラントを必要とするため、リダイレクトURIは必須です。';

  @override
  String get applicationsRedirectRequiredScopes =>
      'ボットスコープのみを使用しない場合、リダイレクトURIは必須です。';

  @override
  String get applicationsBotPermissions => 'ボットの権限';

  @override
  String get applicationsAuthorizeUrl => '認証URL';

  @override
  String get applicationsAuthorizeUrlPlaceholder => 'スコープを選択（必要に応じてリダイレクトURIも）';

  @override
  String get applicationsCopyAuthorizeUrl => '承認URLをコピー';

  @override
  String get applicationsCopiedUrl => 'URLをクリップボードにコピーしました';

  @override
  String get applicationsDangerTitle => '危険な操作';

  @override
  String get applicationsDangerSubtitle =>
      'この操作は元に戻せません。アプリを削除すると、そのボットも削除されます。';

  @override
  String get applicationsDangerHelper => '一度削除すると、アプリと認証情報は完全に削除されます。';

  @override
  String get applicationsDelete => 'アプリケーションを削除';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return '$nameを削除してもよろしいですか？この操作は元に戻せません。ボットユーザーを含むすべての関連データは完全に削除されます。';
  }

  @override
  String get applicationsDeleteFailed => 'アプリを削除できませんでした';

  @override
  String get applicationsUpdated => 'アプリを更新しました';

  @override
  String get applicationsNoChanges => '保存する変更はありません';

  @override
  String get applicationsSearchBots => 'アプリとボット';

  @override
  String get applicationsSearchBotsDescription => 'アカウントのアプリとボットを作成・管理';

  @override
  String get applicationsSearchInfoDescription => 'アプリの基本情報とリダイレクトURIを編集';

  @override
  String get applicationsSearchBotProfileDescription =>
      'ボットのアバター、タグ、自己紹介、バナー、友達リクエストの動作を編集';

  @override
  String get applicationsSearchOauthDescription => 'スコープ、リダイレクト、ボット権限で認証URLを作成';

  @override
  String get applicationsSearchSecretsDescription =>
      'クライアントシークレットとボットトークンを表示・再生成';

  @override
  String get applicationsSearchBotsKeyword => 'ボット';

  @override
  String get applicationsSearchDocumentation => 'ドキュメント';

  @override
  String get blockedUsersTitle => 'ブロックしたユーザー';

  @override
  String get blockedUsersDescription =>
      'ブロックしたユーザーは、あなたに友達リクエストやダイレクトメッセージを送れません。';

  @override
  String get blockedUsersEmptyTitle => 'ブロックしたユーザーはいません';

  @override
  String get blockedUsersEmptyDescription => 'まだ誰もブロックしていません。';

  @override
  String get blockedUsersLoadError => 'ブロックしたユーザーの読み込みに失敗しました';

  @override
  String get blockedUsersUnblock => 'ブロックを解除';

  @override
  String get blockedUsersUnblockTitle => 'ブロック解除';

  @override
  String blockedUsersUnblockDescription(String username) {
    return '$usernameのブロックを解除してもよろしいですか？';
  }

  @override
  String get blockedUsersCopyTag => 'ユーザー名をコピー';

  @override
  String get blockedUsersCopyId => 'ユーザーIDをコピー';

  @override
  String get userProfileLoadError => 'プロフィールを読み込めませんでした';

  @override
  String get userProfileLoading => 'プロフィールを読み込み中';

  @override
  String get userProfileRetry => '再試行';

  @override
  String get userProfileMessage => 'メッセージ';

  @override
  String get userProfileVoiceCall => '音声通話';

  @override
  String get userProfileVideoCall => 'ビデオ通話';

  @override
  String get userProfileEditProfile => 'プロフィールを編集';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productNameスタッフ';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return '$productNameコミュニティチーム';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productNameパートナー';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productNameバグハンター';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullNameの登録日：$date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return '$productNameビジョナリー';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return '$dateより$productName Visionary';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionary ID #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return '共通の友達（$count）';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return '共通のコミュニティ ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => '共通の友達';

  @override
  String get userProfileMutualCommunitiesTitle => '共通のコミュニティ';

  @override
  String get userProfileNoMutualFriends => '共通の友達はいません。';

  @override
  String get userProfileNoMutualCommunities => '共通のコミュニティは見つかりませんでした。';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'ニックネーム: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'DMを開く';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return '$usernameをブロックしました。ブロックを解除しない限り、メッセージを送信できません。';
  }

  @override
  String get blockedUserComposerBarrierAction => 'ブロックを解除';

  @override
  String get userProfileOpenDm => 'DMを開く';

  @override
  String get userProfileNoteTitle => 'メモ';

  @override
  String get userProfileNoteVisibility => '（あなただけに表示）';

  @override
  String get userProfileNoteSave => '保存';

  @override
  String get userProfileNoteDelete => '削除';

  @override
  String get userProfileMemberSince => '参加日';

  @override
  String get userProfileAboutMe => '自己紹介';

  @override
  String get userProfileRoles => 'ロール';

  @override
  String get memberRoleAdd => 'ロールを追加';

  @override
  String memberRoleRemove(String roleName) {
    return 'ロール「$roleName」を削除';
  }

  @override
  String get userProfileNoRolesInCommunity => 'このユーザーはこのコミュニティでロールを持っていません。';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'まだロールがありません。$rolesSettingsPathでロールを追加してください';
  }

  @override
  String get memberRolesNoRolesAvailable => '利用できるロールはありません';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return '現在、このコミュニティには割り当てられるロールがありませんが、$rolesSettingsPath で新しいロールを作成できます。';
  }

  @override
  String get guildSettingsTitle => 'コミュニティ設定';

  @override
  String get guildSettingsRolesTab => 'ロール';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => '現地時間';

  @override
  String get profileLocalTimeSettingsTitle => 'プロフィールの現地時間';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'タイムゾーンを設定すると、$productNameは夏時間の変更時にUTCオフセットを最新の状態に保つことができます。他のユーザーが確認できるのはUTCオフセットのみで、正確なタイムゾーン識別子は表示されません。';
  }

  @override
  String get profileLocalTimeEditButton => 'プロフィールの現地時間を編集';

  @override
  String get profileLocalTimeTimezoneLabel => 'タイムゾーン';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return '$productNameがプロフィールの現地時間のUTCオフセットを計算するために使用するタイムゾーンを選択してください。';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'タイムゾーンを検索';

  @override
  String get profileLocalTimeNotSet => '未設定';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'プロフィールでローカル時間を共有することを選択した場合、他のユーザーは現在のUTCオフセットのみを確認できます。正確なタイムゾーン識別子（例：$timezoneIdentifierExample）は表示されません。$productNameがこの識別子を保存するのは、夏時間の切り替え時にオフセットを自動で更新するためだけです。';
  }

  @override
  String get profileLocalTimePrivacyEveryone => '全員';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'プロフィールを閲覧できるすべてのユーザーに、あなたの現地の時刻の表示を許可します';

  @override
  String get profileLocalTimePrivacyFriends => '友達';

  @override
  String get profileLocalTimePrivacyFriendsDesc => '友達に現地時間の表示を許可する';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'コミュニティメンバー';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      '参加しているコミュニティのメンバーに現地時間の表示を許可する';

  @override
  String get userProfileSameTimeAsYou => 'あなたと同じ時刻です';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'あなたより$duration進んでいます';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'あなたより$duration遅れています';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours 時間',
      one: '$hours 時間',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分',
      one: '$minutes 分',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours時間',
      one: '$hours時間',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
      one: '$minutes分',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'ユーザー名をコピー';

  @override
  String get userProfileCopyUserId => 'ユーザーIDをコピー';

  @override
  String get userProfileViewMainProfile => 'メインプロフィールを表示';

  @override
  String get userProfileViewCommunityProfile => 'コミュニティプロフィールを見る';

  @override
  String get userProfileBlockUser => 'ユーザーをブロック';

  @override
  String get userProfileUnblockUser => 'ブロック解除';

  @override
  String get userProfileRemoveFriend => '友達から削除';

  @override
  String get userProfileBlockConfirmTitle => 'ユーザーをブロック';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return '$usernameをブロックしますか？';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'ブロック解除';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return '$usernameのブロックを解除しますか？';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => '友達から削除';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return '$usernameを友達から削除しますか？';
  }

  @override
  String get userProfileFailedSaveNote => 'メモを保存できませんでした';

  @override
  String get userProfileChangeNickname => 'ニックネームを変更';

  @override
  String get userProfileKick => 'キック';

  @override
  String get userProfileBan => 'BAN';

  @override
  String get userProfileTimeout => 'タイムアウト';

  @override
  String get userProfileRemoveTimeout => 'タイムアウトを解除';

  @override
  String get userProfileTransferOwnership => '所有権を移行';

  @override
  String get userProfileReportMessage => 'メッセージを報告';

  @override
  String get userProfileReportUserProfile => 'プロフィールを報告';

  @override
  String userProfileKickConfirmTitle(String username) {
    return '$usernameをキックしますか？';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return '$usernameをキックしますか？招待があれば再参加できます。';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'タイムアウトを解除しますか？';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'タイムアウトを解除すると、$usernameは再びメッセージの送信、リアクション、ボイスチャンネルへの参加ができるようになります。';
  }

  @override
  String get userProfileTransferConfirmTitle => 'オーナー権限を譲渡しますか？';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'このコミュニティのオーナー権限を$usernameに譲渡しますか？この操作は取り消しできません。オーナー権限はすべて失われます。';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return '$usernameをBAN';
  }

  @override
  String get userProfileBanDurationLabel => 'BANの期間';

  @override
  String get userProfileBanCustomSecondsLabel => 'カスタム期間（秒）';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return '$min秒から$max秒までの任意の値を入力';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'メッセージ履歴を削除';

  @override
  String get userProfileBanDeleteNone => '削除しない';

  @override
  String get userProfileBanDelete24h => '過去24時間';

  @override
  String get userProfileBanDelete7d => '過去7日間';

  @override
  String get userProfileBanReasonLabel => '理由（任意）';

  @override
  String get userProfileBanReasonHint => 'BANの理由を入力';

  @override
  String get userProfileBanSubmit => 'メンバーをBANする';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return '$usernameをタイムアウト';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'タイムアウト期間';

  @override
  String get userProfileTimeoutSubmit => 'メンバーをタイムアウト';

  @override
  String get userProfileNicknameLabel => 'ニックネーム';

  @override
  String get userProfileNicknameHint => 'ニックネームを入力';

  @override
  String get userProfileNicknameSave => '保存';

  @override
  String userProfileKickSuccess(String username) {
    return '$usernameをキックしました';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$usernameをBANしました';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return '$usernameをタイムアウトしました';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return '$usernameのタイムアウトを解除しました';
  }

  @override
  String get userProfileNicknameSuccess => 'ニックネームを更新しました';

  @override
  String get userProfileTransferSuccess => '所有権を移行しました';

  @override
  String get durationPermanent => '永久';

  @override
  String get duration60Seconds => '60秒';

  @override
  String get duration5Minutes => '5分';

  @override
  String get duration10Minutes => '10分';

  @override
  String get duration1Hour => '1時間';

  @override
  String get duration12Hours => '12時間';

  @override
  String get duration1Day => '1日';

  @override
  String get duration3Days => '3日間';

  @override
  String get duration5Days => '5日間';

  @override
  String get duration1Week => '1週間';

  @override
  String get duration2Weeks => '2週間';

  @override
  String get duration1Month => '1か月';

  @override
  String get durationCustom => 'カスタム…';

  @override
  String typingIndicatorOne(String name) {
    return '$nameが入力中です…';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1と$name2が入力中です…';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1、$name2、$name3が入力中です…';
  }

  @override
  String get typingIndicatorMultiple => '複数人が入力中…';

  @override
  String get typingIndicatorHandful => 'キーボード戦士たちが集結中です…';

  @override
  String get typingIndicatorSymphony => 'キーボードのシンフォニーが奏でられています…';

  @override
  String get typingIndicatorFiesta => 'ここでは本格的なタイピングフェスタが開催されています';

  @override
  String get typingIndicatorApocalypse => 'うわー、タイピングの嵐だ';

  @override
  String systemJoinGladYoureHere(String username) {
    return '$usernameさんが来てくれてうれしいです！';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return '$usernameさん、ようこそ！ごゆっくりどうぞ。';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'こんにちは、$usernameさん！来てくれてうれしいです。';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'こんにちは、$usernameさん！準備ができたら参加してくださいね。';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return '$usernameさん、ここで会えてうれしいです！';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'こんにちは、$usernameさん！どうぞごゆっくりお過ごしください。';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return '$usernameさん、ようこそ！';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return '$usernameさん、よく来てくれました！';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return '$usernameさん、ようこそ！';
  }

  @override
  String systemJoinWelcome(String username) {
    return '$usernameさん、ようこそ！';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return '$usernameさん、ようこそ！来てくれてうれしいです。';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return '$usernameさん、ようこそ！楽しい時間をお過ごしください。';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return '$usernameさん、ようこそ！ここから新しい会話を始めましょう。';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return '$usernameさん、ようこそ。ここに来ていただけてうれしいです。';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return '$usernameさん、会えてうれしいです！ようこそ！';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return '$usernameさん、来てくれましたね！一緒に過ごせてうれしいです。';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return '$usernameさん、ようこそ！はじめましょう。';
  }

  @override
  String get relativeTimeShortNow => '今';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分',
      one: '$count分',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間',
      one: '$count時間',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
      one: '$count日',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countヶ月',
      one: '$countヶ月',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count年',
      one: '$count年',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'マイデバイス';

  @override
  String get linkedDevicesDescription =>
      '現在アカウントにログインしているすべてのデバイスを確認できます。認識できないセッションはすべて取り消してください。';

  @override
  String get linkedDevicesCurrentDevice => '現在のデバイス';

  @override
  String get linkedDevicesOtherDevices => 'その他のデバイス';

  @override
  String get linkedDevicesEnterSelection => '選択モードに入る';

  @override
  String get linkedDevicesExitSelection => '選択モードを終了';

  @override
  String get linkedDevicesSelectAll => 'すべて選択';

  @override
  String get linkedDevicesClearSelection => '選択を解除';

  @override
  String get linkedDevicesRevokeTooltip => 'デバイスを解除';

  @override
  String get linkedDevicesSignOutAll => '他のすべてのデバイスからサインアウト';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'デバイス$count件からサインアウト',
      one: 'デバイス$count件からサインアウト',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'デバイス$count件からサインアウト',
      one: 'デバイス$count件からサインアウト',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle => '他のすべてのデバイスからサインアウト';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '選択したデバイスはアカウントからログアウトされます。それらのデバイスで再度ログインする必要があります。',
      one: '選択したデバイスはアカウントからログアウトされます。そのデバイスで再度ログインする必要があります。',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      '選択したデバイスはアカウントからログアウトされます。それらのデバイスで再度ログインする必要があります。';

  @override
  String get linkedDevicesSignOutConfirm => '続行';

  @override
  String get linkedDevicesLogoutDisclaimer => 'ログアウトしたすべてのデバイスで再度ログインする必要があります';

  @override
  String get linkedDevicesLoadErrorTitle => 'ネットワークエラー';

  @override
  String get linkedDevicesLoadErrorDescription =>
      '時空の連続体への接続に問題が発生しています。接続を確認して、もう一度お試しください。';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'デバイスを取り消しました',
      one: 'デバイスを取り消しました',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'サインアウトできませんでした。もう一度お試しください。';

  @override
  String get linkedDevicesUnknownOs => '不明なOS';

  @override
  String get linkedDevicesUnknownPlatform => '不明なプラットフォーム';

  @override
  String get linkedDevicesViewDetails => '詳細を見る';

  @override
  String get linkedDevicesDetailsTitle => 'デバイスの詳細';

  @override
  String get linkedDevicesDetailsDevice => 'デバイス';

  @override
  String get linkedDevicesDetailsClient => 'クライアント';

  @override
  String get linkedDevicesDetailsLocation => '場所';

  @override
  String get linkedDevicesDetailsIp => 'IPアドレス';

  @override
  String get linkedDevicesDetailsLastUsed => '最終使用';

  @override
  String get linkedDevicesCurrentSession => '現在のセッション';

  @override
  String get linkedDevicesUnknown => '不明';

  @override
  String slowmodeLabel(String duration) {
    return '$duration スローモード';
  }

  @override
  String get slowmodeTooltipActive => 'スローモード中です。メッセージを送信する前にしばらくお待ちください。';

  @override
  String get slowmodeTooltipImmune => 'スローモードが有効ですが、あなたは対象外です。';

  @override
  String get slowmodeStatusEnabled => 'スローモードがオンです';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'スローモードがオンです（$remaining）';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'スローモードは$durationLabelに設定されていますが、あなたは免除されています。';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'スローモードが$durationLabelに設定されています。次のメッセージを送信するまで少しお待ちください。';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'このチャンネルではスローモードが$durationLabelに設定されています。';
  }

  @override
  String get channelNoSendPermissionHint => 'このチャンネルではメッセージを送信できません。';

  @override
  String systemDmComposerBarrier(String productName) {
    return '$productNameスタッフからのシステムアナウンスです。ここに返信することはできません。';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'このコミュニティでのメッセージ送信は一時停止されています。';

  @override
  String get channelComposerBarrierTimedOut =>
      'タイムアウト中です。タイムアウト期間が終了するまで、メッセージ送信、リアクション、音声が一時停止されます。';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'このコミュニティでメッセージを送信するには、アカウントの登録が必要です。';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'このコミュニティでメッセージを送信するには、メールアドレスの確認が必要です。';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'アカウント作成から間もないため、このコミュニティではメッセージを送信できません。';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'このコミュニティのメンバーになってから間もないため、メッセージを送信できません。';

  @override
  String get channelComposerBarrierVerifyEmail => 'メールアドレスを確認';

  @override
  String get accountLimitedNotice =>
      'アカウントのメッセージ機能は一時停止中です。メールでご案内しているかんたんな手続きを済ませると、再開できます。';

  @override
  String get messagingPausedTextDidNotGoThrough => 'SMSが届きませんでした';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return '$supportEmail までメールでご連絡ください。担当者がアカウントを確認します。お送りしたメールに返信していただくこともできます。';
  }

  @override
  String get messagingPausedHelpCountryLabel => '現在いる国';

  @override
  String get messagingPausedHelpCopyDetails => '詳細をコピー';

  @override
  String get messagingPausedHelpEmailSupport => 'サポートにメール';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'アカウントID: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'ユーザー名: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'アカウント作成日時: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return '国: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge => 'これらのファイルは一緒に送信するには大きすぎます';

  @override
  String get chatAttachmentDropToUpload => 'ファイルをドロップしてアップロード';

  @override
  String get chatAttachmentDropToSend => 'ファイルをドロップして今すぐ送信';

  @override
  String get voiceMessageTitle => '音声メッセージ';

  @override
  String get voiceMessageHoldHint =>
      '長押しで録音。ドラッグしてゴミ箱へ移動、上にスライドしてロック、または離して送信します。';

  @override
  String get voiceMessageDiscard => 'ボイスメッセージを破棄';

  @override
  String get voiceMessageSend => 'ボイスメッセージを送信';

  @override
  String get voiceMessageMicPermissionDenied =>
      '録音を開始できません。マイクへのアクセスを許可してください。';

  @override
  String get voiceMessageMicInUse => 'ボイスメッセージを録音するには、ボイス通話を終了してください。';

  @override
  String get voiceMessageRecordingFailed => '録音に失敗しました。もう一度お試しください。';

  @override
  String get voiceMessageSendFailed => '音声メッセージを送信できませんでした。もう一度お試しください。';

  @override
  String get voiceMessagePlay => '再生';

  @override
  String get voiceMessagePause => '一時停止';

  @override
  String get voiceMessageSeekForward => '早送り';

  @override
  String get voiceMessageSeekBackward => '巻き戻す';

  @override
  String get chatAttachmentEditTitle => '添付ファイルを編集';

  @override
  String get chatAttachmentFilenameLabel => 'ファイル名';

  @override
  String get chatAttachmentDescriptionLabel => '説明';

  @override
  String get chatAttachmentDescriptionHint => 'オプションの代替テキスト';

  @override
  String get chatAttachmentSpoilerLabel => 'ネタバレにする';

  @override
  String get chatAttachmentRemove => '添付ファイルを削除';

  @override
  String get chatAttachmentDownload => 'ダウンロード';

  @override
  String get chatAttachmentDownloadedToast => '写真に保存しました';

  @override
  String get chatAttachmentDownloadFailedToast => '添付ファイルをダウンロードできませんでした';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return 'この添付ファイルを保存するには、$productNameにフォトライブラリへのアクセスを許可する必要があります。';
  }

  @override
  String get chatAttachmentExpiredTooltip => '添付ファイルの有効期限が切れました';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count行を表示)',
      one: '($count行を表示)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count行を隠す)',
      one: '($count行を隠す)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count行を表示)',
      one: '($count行を表示)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count行を折りたたむ)',
      one: '($count行を折りたたむ)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '…（残り$count行）',
      one: '…（残り$count行）',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '… ($count行残っています)',
      one: '… ($count行残っています)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'ファイル全体を表示';

  @override
  String get chatTextualPreviewChangeLanguage => '言語を変更';

  @override
  String get chatTextualPreviewSearchLanguage => '言語を検索…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => '構文ハイライト';

  @override
  String get chatTextualPreviewNoLanguagesFound => '結果が見つかりませんでした';

  @override
  String get chatTextualPreviewMoreOptions => 'その他のオプション';

  @override
  String get chatTextualPreviewWrapText => 'テキストを折り返す';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'ファイルが大きすぎてインラインプレビューできません（上限: $previewLimitKb KB）。';
  }

  @override
  String get chatTextualPreviewLoadError => 'プレビューを読み込めません。';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'プレーンテキスト';

  @override
  String get chatTextualPreviewCopy => 'コピー';

  @override
  String get chatAttachmentSourceGallery => 'ギャラリー';

  @override
  String get chatAttachmentSourceCamera => 'カメラ';

  @override
  String get chatAttachmentSourceBrowse => 'ファイルをブラウズ';

  @override
  String get chatAttachmentSpoiler => 'ネタバレ';

  @override
  String get chatMediaSpoilerOverlayLabel => 'ネタバレ';

  @override
  String get chatMediaSpoilerRevealLabel => 'ネタバレを表示';

  @override
  String get matureMediaRevealButton => '表示';

  @override
  String get matureMediaRevealLabel => 'センシティブなメディアを表示';

  @override
  String get matureMediaAppLockedLabel =>
      'iPhoneとiPadではセンシティブなメディアは非表示になっています。';

  @override
  String get matureMediaMinorLockedLabel =>
      'あなたのアカウントでは、センシティブなメディアは非表示になっています。';

  @override
  String get matureContentTitle => '成人向けコンテンツ';

  @override
  String get matureCommunityTitle => '成人向けコミュニティ';

  @override
  String get matureCategoryTitle => '成人向けカテゴリ';

  @override
  String get matureChannelTitle => '成人向けチャンネル';

  @override
  String get communityContentWarningTitle => 'コミュニティコンテンツの警告';

  @override
  String get categoryContentWarningTitle => 'カテゴリのコンテンツ警告';

  @override
  String get channelContentWarningTitle => 'チャンネルのコンテンツ警告';

  @override
  String get defaultContentWarningBody => 'センシティブなコンテンツが含まれています。';

  @override
  String get matureCommunityBody =>
      'このコミュニティは成人向けコンテンツとして指定されており、一部のユーザーには不適切と思われる内容が含まれている可能性があります。';

  @override
  String get matureCategoryBody =>
      'このカテゴリは成人向けコンテンツとして指定されており、一部のユーザーには不適切と思われる内容が含まれている可能性があります。';

  @override
  String get matureChannelBody =>
      'このチャンネルは成人向けコンテンツとして指定されており、一部のユーザーには不適切と思われる内容が含まれている可能性があります。';

  @override
  String get matureVoiceChannelBody =>
      'このボイスチャンネルは成人向けコンテンツとして設定されており、一部のユーザーには不適切と思われる内容が含まれている可能性があります。';

  @override
  String get matureLinkChannelBody =>
      'このリンクチャンネルは成人向けコンテンツとして指定されており、一部のユーザーには不適切と思われる内容が表示される可能性があります。';

  @override
  String get matureCommunityUnavailableBody =>
      'この成人向けコミュニティはあなたのアカウントでは利用できません。';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody => 'この成人向けカテゴリは、あなたのアカウントでは利用できません。';

  @override
  String get matureChannelUnavailableBody => 'この成人向けチャンネルは、あなたのアカウントでは利用できません。';

  @override
  String get matureContentAppLockedBody =>
      'iPhoneとiPadでは18歳以上向けコンテンツがオフになっています。18歳以上向けに指定されたコミュニティやチャンネルをここで見るには、ウェブまたはデスクトップでFluxerを開き、設定の「プライバシー」で「iPhoneとiPadで18歳以上向けコンテンツを許可」をオンにしてください。';

  @override
  String get matureContentRegionLockedBody =>
      'お住まいの地域の成人向けコンテンツに関する法律により、この場所からは成人向けコンテンツを利用できません。';

  @override
  String get matureMessageHiddenPreview => '18歳以上向けチャンネルのメッセージ';

  @override
  String get ageRangeUnderMinimumTitle => 'このアカウントではFluxerを利用できません';

  @override
  String get ageRangeUnderMinimumBody =>
      'Apple Accountで共有された年齢層は13歳未満です。Fluxerは13歳以上の方のみご利用いただけます。';

  @override
  String get ageRangeUnderMinimumBodyGoogle =>
      'The age range shared by your Google Account is under 13. Fluxer is only for people aged 13 and over.';

  @override
  String get ageRangeUnlockBody =>
      'Where you are, the law says a date of birth you type in isn\'t enough for mature content, and you can use the age range on your Apple Account to unlock it. Fluxer only gets the age range if it\'s 18 or over. An age range under 18 stays on this device.';

  @override
  String get ageRangeUnlockBodyGoogle =>
      'Where you are, the law says a date of birth you type in isn\'t enough for mature content, and you can use the age range on your Google Account to unlock it. Fluxer only gets the age range if it\'s 18 or over. An age range under 18 stays on this device.';

  @override
  String get ageRangeUnlockHelpLink => 'How unlocking mature content works';

  @override
  String get ageRangeUnlockButton => 'Unlock mature content';

  @override
  String get ageRangeUnlockUnderAdult =>
      'Mature content stays off because the age range on your Apple Account is under 18. The age range stays on this device and isn\'t sent to Fluxer.';

  @override
  String get ageRangeUnlockUnderAdultGoogle =>
      'Mature content stays off because the age range on your Google Account is under 18. The age range stays on this device and isn\'t sent to Fluxer.';

  @override
  String get ageRangeUnlockFailed =>
      'Fluxer couldn\'t unlock mature content. Please try again later.';

  @override
  String get ageRangeUnlockDateOfBirthRequired =>
      'Your account needs a date of birth before Fluxer can use your age range.';

  @override
  String get matureContentProceedButton => '進む';

  @override
  String get matureContentUnderstandButton => '内容を理解しました';

  @override
  String get matureContentOpenLinkButton => 'リンクを開く';

  @override
  String get sensitiveContentFriendDmLabel => '友達からのダイレクトメッセージ';

  @override
  String get sensitiveContentNonFriendDmLabel => '他のユーザーからのダイレクトメッセージ';

  @override
  String get sensitiveContentGuildLabel => 'コミュニティチャンネルのメッセージ';

  @override
  String get sensitiveContentFilterShow => '表示';

  @override
  String get sensitiveContentFilterBlur => 'ぼかし';

  @override
  String get sensitiveContentFilterBlock => 'ブロック';

  @override
  String get sensitiveContentResetButton => 'リセット';

  @override
  String get sensitiveContentSaveButton => '保存';

  @override
  String get sensitiveContentAppLockedHint =>
      'ここで「表示」を選ぶには、ウェブまたはデスクトップでFluxerを開き、設定の「プライバシー」で「iPhoneとiPadで18歳以上向けコンテンツを許可」をオンにしてください。';

  @override
  String get sensitiveContentInstallFromPlayHint =>
      'Unlocking mature content with your Google Account needs the copy of Fluxer from Google Play.';

  @override
  String get sensitiveContentFinishInPlayHint =>
      'Google Play needs one more step before it can share an age range. Open the Play Store to finish it, then come back and press \"Unlock mature content\" again.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイルをアップロード中',
      one: 'ファイルを$count件アップロード中',
    );
    return '$_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return '有効期限: $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return '$startから$endの間に期限切れ';
  }

  @override
  String get connectionsTitle => '接続';

  @override
  String connectionsDescription(String productName) {
    return '外部アカウントとドメインを$productNameプロフィールにリンクします。確認済みの接続はプロフィールに表示され、他のユーザーも確認できるようになります。';
  }

  @override
  String get connectionsEmptyTitle => 'まだ連携していません';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Blueskyアカウントをリンクするか、ドメインの所有権を確認してプロフィールに表示してください。';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'ドメインの所有権を確認してプロフィールに表示してください。';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'ドメイン';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Bluesky接続を追加';

  @override
  String get connectionsAddDomainAriaLabel => 'ドメイン連携を追加';

  @override
  String get connectionEdit => '編集';

  @override
  String get connectionRemove => '削除';

  @override
  String get connectionVerifiedLabel => 'この連携は確認済みです。';

  @override
  String get connectionUnverifiedLabel => 'この連携は未確認です。';

  @override
  String get connectionAddTitle => '連携を追加';

  @override
  String get connectionTypeLabel => '接続タイプ';

  @override
  String get connectionHandleLabel => 'ハンドル';

  @override
  String get connectionDomainLabel => 'ドメイン';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'この接続はすでに追加されています。';

  @override
  String get connectionConnectBluesky => 'Blueskyで接続';

  @override
  String get connectionContinue => '続行';

  @override
  String get connectionVerifyTitle => '連携を確認';

  @override
  String get connectionVerifyInstructions => '以下のレコードを使用してドメインの所有権を証明してください。';

  @override
  String get connectionDnsRecordTitle => 'DNS TXTレコード';

  @override
  String get connectionDnsHostLabel => 'ホスト';

  @override
  String get connectionDnsValueLabel => '値';

  @override
  String get connectionCopyHost => 'ホストをコピー';

  @override
  String get connectionCopyValue => '値をコピー';

  @override
  String get connectionCopied => 'コピーしました！';

  @override
  String get connectionTokenFileTitle => 'トークンファイルを配信';

  @override
  String get connectionTokenFileDescription =>
      '**fluxer-verification**をダウンロードし、**well-known**フォルダに配置してドメインを検証できるようにしてください。';

  @override
  String get connectionTokenFileDownload => 'fluxer-verificationをダウンロード';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'ファイルには、**$dnsUrl**から取得する検証トークンが含まれています。';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'fluxer-verificationを保存';

  @override
  String get connectionVerifyButton => '認証';

  @override
  String get connectionBack => '戻る';

  @override
  String get connectionEditTitle => 'つながりを編集';

  @override
  String get connectionEditDescription => 'このつながりをプロフィールで誰に公開するかを選択します。';

  @override
  String get connectionVisibilityEveryone => '全員';

  @override
  String get connectionVisibilityEveryoneDesc => 'プロフィールでこの連携を誰でも見られるようにする';

  @override
  String get connectionVisibilityFriends => '友達';

  @override
  String get connectionVisibilityFriendsDesc => '友達にこの連携を表示することを許可する';

  @override
  String get connectionVisibilityCommunityMembers => 'コミュニティメンバー';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      '参加しているコミュニティのメンバーにこの連携を表示することを許可する';

  @override
  String get connectionRemoveTitle => '連携を解除';

  @override
  String get connectionRemoveDescription => 'この接続を削除してもよろしいですか？この操作は元に戻せません。';

  @override
  String get connectionRemoveConfirm => '削除';

  @override
  String get connectionsLoadError => '接続の読み込みに失敗しました';

  @override
  String get connectionsReorderError => '順序の更新に失敗しました';

  @override
  String get connectionInitiateFailed => '確認を開始できませんでした。もう一度お試しください。';

  @override
  String get connectionVerifyFailed => '確認できませんでした。DNSレコードを確認して、もう一度お試しください。';

  @override
  String get connectionBlueskyAuthorizeFailed => 'Blueskyの認証を開始できませんでした。';

  @override
  String get connectionUpdateFailed => '接続を更新できませんでした';

  @override
  String get connectionRemoveFailed => '接続を削除できませんでした';

  @override
  String get connectionTokenSavedToast => 'fluxer-verificationを保存しました';

  @override
  String get connectionTokenSaveFailedToast => 'ファイルの保存に失敗しました';

  @override
  String get connectionEnterHandle => 'Blueskyのハンドルを入力してください。';

  @override
  String get connectionEnterDomain => 'ドメインを入力してください。';

  @override
  String get connectionsEmptyDescriptionAccounts =>
      'Link your accounts or verify domain ownership to display them on your profile.';

  @override
  String connectionsAddProviderAriaLabel(String providerName) {
    return 'Add $providerName connection';
  }

  @override
  String connectionConnectWithProvider(String providerName) {
    return 'Connect with $providerName';
  }

  @override
  String connectionProviderInstructions(String providerName) {
    return '$providerName opens in your browser. Sign in there to connect your account.';
  }

  @override
  String connectionProviderAuthorizeFailed(String providerName) {
    return 'Couldn\'t start $providerName authorization.';
  }

  @override
  String get connectionUnavailable => 'No longer available';

  @override
  String get lookAndFeelThemeSectionTitle => 'テーマ';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'システム、ダーク、コール、ライトのいずれかの外観を選択してください。';

  @override
  String get lookAndFeelHdrSectionTitle => 'ハイダイナミックレンジ';

  @override
  String get lookAndFeelHdrSectionDescription => 'HDR対応モニターでのHDR画像の表示方法を設定します。';

  @override
  String get lookAndFeelHdrFullName => 'フルダイナミックレンジ';

  @override
  String get lookAndFeelHdrFullDescription => 'HDR画像を最大の明るさと色域で表示します。';

  @override
  String get lookAndFeelHdrStandardName => '標準レンジ';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'HDR画像を標準範囲にトーンマップし、ピーク輝度を下げます。';

  @override
  String get lookAndFeelHdrDisplayModeLabel => 'HDR表示モード';

  @override
  String get lookAndFeelThemeDark => 'ダークテーマ';

  @override
  String get lookAndFeelThemeDarkLegacy => 'ダーク（レガシー）テーマ';

  @override
  String get lookAndFeelThemeCoal => '石炭テーマ';

  @override
  String get lookAndFeelThemeLight => 'ライトテーマ';

  @override
  String get lookAndFeelThemeSystem => 'システムテーマ';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel => 'テーマをデバイス間で同期';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      '有効にすると、テーマの変更がすべてのデバイスに同期されます。無効にすると、このデバイスは独自のテーマ設定を使用します。';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'システムテーマは、このデバイスでのシステムの設定を追跡するために、自動的に同期を無効にします。';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed => 'テーマをアカウントに同期できませんでした。もう一度お試しください。';

  @override
  String get lookAndFeelThemeColorsTitle => 'テーマカラー';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'このデバイスのテーマカラーを個別にカスタマイズします。';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return '$modeを編集中';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle => 'Theme Studioとの同期';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel => 'Theme Studioのカラーを使用';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'オンにすると、デスクトップのTheme Studioで変更したカラーがこのデバイスにも反映されます。オフにすると、このデバイスは独自のカラーを維持します。';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'カラーの変更をTheme Studioに送信';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'オンにすると、ここで変更したカラーが他のデバイスのTheme Studioと同期されます。オフにすると、デスクトップのTheme Studioは独自のカラーを維持します。';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'デスクトップのTheme Studioでのカラー変更は、このデバイスには反映されません。';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => '基本カラー';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'チャットの壁紙を設定している場合、このカラーは表示されません。';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return '$modeのカラーをすべてリセット';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle => 'テーマカラーをリセットしますか？';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'このデバイスで$modeに設定したカスタムカラーをすべて削除します。';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'ブランドとボタン';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'チャットとメッセージ';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'サイドバーとナビゲーション';

  @override
  String get lookAndFeelThemeColorsGroupText => 'テキスト';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'ヘッダー';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'ステータス';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup => '埋め込みとメンション';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'アクセントとアラート';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'サーフェスとコントロール';

  @override
  String get lookAndFeelChatFontScalingTitle => 'チャットのフォントサイズ';

  @override
  String get lookAndFeelChatFontScalingDescription => 'チャット画面のフォントサイズを調整します。';

  @override
  String get lookAndFeelChatFontSizeLabel => 'チャットのフォントサイズ';

  @override
  String get lookAndFeelAppZoomTitle => 'アプリの表示サイズ';

  @override
  String get lookAndFeelAppZoomDescription => 'アプリのズームレベルを調整します。';

  @override
  String get lookAndFeelChatWallpaperTitle => 'チャットの壁紙';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'チャットの背景を選択します。この設定はデバイスに残ります。';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip => 'この設定は、このデバイスに残ります';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'チャットの壁紙は、このデバイスにのみ保存され、他のデバイスとは同期されません。';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'デフォルト';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'カスタム画像';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'スターフィールド';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'カラー $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'グラデーション $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => '壁紙を暗くする';

  @override
  String get lookAndFeelChatWallpaperPickFailed => 'その画像を壁紙に設定できませんでした。';

  @override
  String get lookAndFeelMessagesSectionTitle => 'メッセージ';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'チャットチャンネルでのメッセージ表示方法を選択します。';

  @override
  String get lookAndFeelMessageGroupSpacingLabel => 'メッセージグループ間のスペース';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'メッセージ表示モード';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'ゆったり';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'メッセージがはっきりと区別できる、ゆったりとしたレイアウト。';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'コンパクト';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'メッセージの表示数を最大化し、間隔を最小限に抑えます。';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'ユーザーアバターを非表示';

  @override
  String get lookAndFeelInterfaceTitle => 'インターフェース';

  @override
  String get lookAndFeelInterfaceDescription => 'インターフェースの要素や動作をカスタマイズします。';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle => 'チャンネルリストの入力インジケーター';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      '誰かがチャンネルで入力しているときに、チャンネルリストに表示される入力中インジケーターの表示方法を選択します。';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName => '入力中インジケーターとアバター';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'チャンネルリストで入力インジケーターをユーザーアバター付きで表示';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName => '入力インジケーターのみ';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'アバターなしで入力インジケーターのみを表示';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => '非表示';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'チャンネルリストで入力中表示をしない';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      '選択中のチャンネルの入力中インジケーターを表示';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      '無効（デフォルト）の場合、現在表示中のチャンネルには入力中インジケーターが表示されません。';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => '一般';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'キーボードのヒント';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'ツールチップにキーボードショートカットヒントが表示されるかどうかを制御します。';

  @override
  String get lookAndFeelHideKeyboardHintsLabel => 'ツールチップのキーボードヒントを非表示';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      '有効にすると、ツールチップのポップアップでショートカットバッジが非表示になります。';

  @override
  String get lookAndFeelGuildSidebarTitle => 'サーバーサイドバー';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'サーバーサイドバーでダイレクトメッセージを表示する方法を設定します。';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countのコミュニティは、フラックスキャパシタの誤作動により一時的に利用できません。',
      one: '$countつのコミュニティは、フラックスキャパシタの誤作動により一時的に利用できません。',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable => 'コミュニティは一時的に利用できません';

  @override
  String get guildUnavailableDescription => '問題が発生しました。現在対応中です。';

  @override
  String get guildNotFoundTitle => 'お探しのコミュニティではありません。';

  @override
  String get guildNotFoundDescription => 'お探しのコミュニティは削除されたか、アクセス権がない可能性があります。';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityNameは現在、$productNameのスタッフメンバーのみがアクセスできます';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => '一時的に利用できません';

  @override
  String get lookAndFeelCollapseDMsLabel => 'DMをフォルダにまとめる';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return '有効にすると、サーバーサイドバーの未読DMが$productNameボタンのフォルダにまとめられます。フォルダを展開または折りたたむには、DMページで$productNameボタンをクリックしてください。';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'コミュニティを最後に見たチャンネルで開く';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'コミュニティをタップすると、そこで最後に見たチャンネルが直接開きます。右にスワイプするとチャンネルリストを表示できます。';

  @override
  String get lookAndFeelChannelListSectionTitle => 'チャンネルリスト';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'チャンネルリストでミュート中のチャンネルの未読バッジの表示を管理します。';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'ミュート中のチャンネルに未読バッジを表示';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      '有効にすると、ミュートされたチャンネルの左側に薄い未読インジケーターが表示されます。メンションは、この設定に関係なく表示されます。';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'オンライン中';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'アプリ全体でのアクティブユーザーの表示方法を制御します。';

  @override
  String get lookAndFeelShowActiveNowLabel => 'ホーム画面に「オンライン中」を表示';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'ホーム画面に「オンライン中」を表示して、通話中の友達を見つけやすくします。プレビュー、チャンネルの状況、参加中のメンバー、そしてすぐに参加する方法が表示されます。';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'お気に入り';

  @override
  String get lookAndFeelFavoritesSectionDescription => 'アプリ全体でお気に入りの表示を制御します。';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'お気に入りを有効にする';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      '有効にすると、チャンネルをお気に入りに登録でき、お気に入りセクションに表示されます。無効にすると、お気に入り関連のUI要素（ボタン、メニュー項目）はすべて非表示になります。既存のお気に入りは保持されます。';

  @override
  String get favoritesTitle => 'お気に入り';

  @override
  String get favoritesEmptyTitle => 'まだお気に入りはありません';

  @override
  String get favoritesEmptyDescription => 'チャンネルをチャットヘッダーからスター付けすると、ここに表示されます。';

  @override
  String get favoritesWelcomeTitle => 'お気に入りへようこそ';

  @override
  String get favoritesWelcomeDescription =>
      'お気に入りのチャンネル、DM、グループに素早くアクセスできる個人スペースです。チャンネルの星マークを押すとここに追加されます。';

  @override
  String get favoritesWelcomeTip => '不要な場合はいつでもオフにできます。';

  @override
  String get favoritesDisableButton => 'お気に入りを無効にする';

  @override
  String get favoritesAddedToast => 'お気に入りに追加しました';

  @override
  String get favoritesRemovedToast => 'お気に入りから削除しました';

  @override
  String get favoritesHiddenToast => 'お気に入りが非表示になりました';

  @override
  String get favoritesMute => 'お気に入りをミュート';

  @override
  String get favoritesUnmute => 'お気に入りのミュートを解除';

  @override
  String get favoritesHeaderMenu => 'お気に入りメニュー';

  @override
  String get favoritesCreateCategory => 'カテゴリを作成';

  @override
  String get favoritesCategoryNameLabel => 'カテゴリ名';

  @override
  String get favoritesHideMutedChannels => 'ミュート中のチャンネルを非表示';

  @override
  String get favoritesShowMutedChannels => 'ミュート中のチャンネルを表示';

  @override
  String get favoritesSetNickname => 'ニックネームを設定';

  @override
  String get favoritesNicknameLabel => 'ニックネーム';

  @override
  String get favoritesSaveNickname => 'ニックネームを保存';

  @override
  String get favoritesMoveToCategory => 'カテゴリに移動';

  @override
  String get favoritesUncategorized => '未分類';

  @override
  String get favoritesOtherCategory => 'その他';

  @override
  String get favoritesRemoveFromFavorites => 'お気に入りから削除';

  @override
  String get favoritesAddToFavorites => 'お気に入りに追加';

  @override
  String get favoritesAddToSavedMedia => '保存済みメディアに追加';

  @override
  String get favoritesRemoveFromSavedMedia => '保存済みメディアから削除';

  @override
  String get favoritesAddToUrlOnlyGifFavorites => 'URLのみのお気に入りGIFに追加';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'URLのみで保存されたGIFをお気に入りから削除';

  @override
  String get savedMediaAddTitle => '保存済みメディアに追加';

  @override
  String get savedMediaFormNameLabel => '名前';

  @override
  String get savedMediaFormNameHint => '私の素敵なメディア';

  @override
  String get savedMediaFormAltTextLabel => '代替テキスト';

  @override
  String get savedMediaFormAltTextHint => 'メディアの説明';

  @override
  String get savedMediaFormTagsLabel => 'タグ';

  @override
  String get savedMediaFormTagsHint => '面白い、リアクション、仕事';

  @override
  String get savedMediaSaveError => '保存済みメディアを更新できませんでした。';

  @override
  String get savedMediaNameRequired => '名前は必須です。';

  @override
  String get savedMediaEdit => '編集';

  @override
  String get savedMediaEditTitle => '保存済みメディアを編集';

  @override
  String get savedMediaDeleteTitle => '保存済みメディアを削除';

  @override
  String savedMediaDeleteConfirm(String name) {
    return '「$name」を保存済みメディアから削除しますか？';
  }

  @override
  String get savedMediaDeleteFailed => '保存済みメディアを削除できませんでした。';

  @override
  String get savedMediaSearchHint => '保存済みメディアを検索';

  @override
  String get savedMediaUnavailableTitle => '保存済みメディアを利用できません';

  @override
  String get savedMediaUnavailableBody => 'しばらくしてからもう一度お試しください。';

  @override
  String get savedMediaEmptyTitle => '保存済みメディアはありません';

  @override
  String get savedMediaEmptyBody => 'メッセージのメディアを保存すると、ここに表示されます。';

  @override
  String get savedMediaNoResultsTitle => '結果なし';

  @override
  String get savedMediaNoResultsBody => '別のキーワードやフィルターを試してください。';

  @override
  String get savedMediaFilterAll => 'すべて';

  @override
  String get savedMediaFilterImages => '画像';

  @override
  String get savedMediaFilterVideos => '動画';

  @override
  String get savedMediaFilterAudio => 'オーディオ';

  @override
  String get savedMediaFilterGifs => 'GIF';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle => 'GIFの「お気に入り」をどのように保存しますか？';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'お気に入りのGIFは、URLのみのお気に入りとして保存するか、保存済みメディアにアップロードできます。使い方に合わせて選択してください。設定 > 詳細設定 > メディアでいつでも変更できます。';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'URLのみのお気に入り（デフォルト）：デバイス間で同期され、アップロード不要で、保存済みメディアの容量を消費しません。ホストが削除した場合、元のメディアは消える可能性があります。';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      '保存されたメディア：アップロード、タグ付け、検索、永続化が可能ですが、保存メディアの上限にカウントされます。';

  @override
  String get gifFavoriteFirstTimeHint => '一度だけお伺いします。';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly => 'URLのみを使用する（推奨）';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia => '保存されたメディアを使用';

  @override
  String get favoritesHideConfirmTitle => 'お気に入りを非表示';

  @override
  String get favoritesHideConfirmDescription =>
      'これにより、ボタンやメニュー項目を含む、お気に入りに関連するすべてのUI要素が非表示になります。既存のお気に入りは保持され、いつでも設定 > 詳細 > 外観から再度有効にできます。';

  @override
  String get favoritesDirectMessageSubtitle => 'ダイレクトメッセージ';

  @override
  String get messagesMediaDisplayGroupTitle => '表示';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'メッセージ、メディア、その他のコンテンツの表示方法を制御します。';

  @override
  String get messagesMediaMediaGroupTitle => 'メディア';

  @override
  String get messagesMediaMediaGroupDescription => 'メディアのサイズ設定とボタンをカスタマイズします。';

  @override
  String get messagesMediaInputGroupTitle => '入力';

  @override
  String get messagesMediaInputGroupDescription => 'メッセージ入力設定をカスタマイズします。';

  @override
  String get messagesMediaSidebarGroupTitle => 'サイドバー';

  @override
  String get messagesMediaSidebarGroupDescription => 'コミュニティサイドバーの表示方法を設定します。';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'ミュート中のチャンネルをデフォルトで非表示にする';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      '新しいコミュニティに参加したときに、サイドバーでミュート中のチャンネルを自動的に非表示にします';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'ミュート中のチャンネルをデフォルトで非表示にしますか？';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      '新しく参加するコミュニティでは、ミュート中のチャンネルが自動的に非表示になります。この設定を既存のすべてのコミュニティにも適用しますか？';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'ミュートしたチャンネルをデフォルトで非表示にするのをやめますか？';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      '今後参加するコミュニティでは、ミュート中のチャンネルが自動的に非表示になることはありません。既存のすべてのコミュニティでもミュート中のチャンネルを表示しますか？';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'すべてのコミュニティに適用';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'すべてのコミュニティに表示';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      '新しいコミュニティのみ';

  @override
  String get messagesMediaDisplaySectionTitle => 'メディア表示';

  @override
  String get messagesMediaDisplaySectionDescription =>
      '画像、動画、その他のメディアの表示方法を制御します。すべてのメディアはサイズ変更され、変換されます。プレビューに圧縮できない非常に大きなファイルは、これらの設定に関係なく埋め込まれません。';

  @override
  String get messagesMediaDisplayInlineEmbedLabel => 'チャットへのリンクとして投稿された場合';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return '$productNameに直接アップロードする場合';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'リンクプレビュー';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'チャットでのウェブサイトリンクのプレビュー方法を制御します';

  @override
  String get messagesMediaLinkPreviewsToggleLabel => 'ウェブサイトのリンクの埋め込みとプレビューを表示';

  @override
  String get messagesMediaReactionsSectionTitle => 'リアクション';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'メッセージのリアクション（絵文字）を設定します';

  @override
  String get messagesMediaReactionsToggleLabel => 'メッセージに絵文字リアクションを表示';

  @override
  String get messagesMediaSpoilersSectionTitle => 'ネタバレコンテンツ';

  @override
  String get messagesMediaSpoilersSectionDescription => 'ネタバレコンテンツの表示方法を制御します';

  @override
  String get messagesMediaSpoilersRadioLabel => 'ネタバレコンテンツを表示';

  @override
  String get messagesMediaSpoilersOnClickName => 'クリック時';

  @override
  String get messagesMediaSpoilersOnClickDescription => 'クリックしてネタバレコンテンツを表示';

  @override
  String get messagesMediaSpoilersIfModeratorName => '管理しているチャンネル';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      '「メッセージ管理」権限を持つチャンネルでは、常にネタバレコンテンツを表示します';

  @override
  String get messagesMediaSpoilersAlwaysName => '常に表示';

  @override
  String get messagesMediaSpoilersAlwaysDescription => '常にネタバレコンテンツを表示';

  @override
  String get messagesMediaSizeSectionTitle => 'メディアサイズの表示設定';

  @override
  String get messagesMediaSizeSectionDescription =>
      '埋め込みメディアと添付メディアの最大表示サイズをカスタマイズします。小さいサイズは画面スペースを節約し、大きいサイズは詳細を表示します。';

  @override
  String get messagesMediaSizeEmbedLabel => 'リンクからのメディア（埋め込み）';

  @override
  String get messagesMediaSizeAttachmentLabel => 'アップロードされた添付ファイル';

  @override
  String get messagesMediaSizeCompactName => 'コンパクト (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'メディアサイズを小さく表示';

  @override
  String get messagesMediaSizeComfortableName => '快適 (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription => 'メディアサイズを大きく表示し、詳細を表示';

  @override
  String get messagesMediaGifsSectionTitle => 'GIFの動作';

  @override
  String get messagesMediaGifsSectionDescription => 'チャットへのGIFの挿入方法を制御します';

  @override
  String get messagesMediaGifsAutoSendLabel => '選択時にGIFを自動送信';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'カメラアップロード';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'アプリ内カメラで撮影した写真や動画をデバイスに保存するかどうかを選択します';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => 'デバイスに保存';

  @override
  String get messagesMediaAutocompleteSectionTitle => 'エクスプレッションの自動補完（コロン補完）';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'コロンを入力した際のエクスプレッション自動補完に表示される内容を制御します。好みに合わせて表示される候補をカスタマイズできます。';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'エクスプレッションの入力候補にデフォルトの絵文字を表示';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'エクスプレッションの入力候補にカスタム絵文字を表示';

  @override
  String get messagesMediaAutocompleteStickersLabel => 'エクスプレッションの入力候補にスタンプを表示';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'エクスプレッションの入力候補に保存済みメディアを表示';

  @override
  String get accessibilitySaturationTitle => '彩度';

  @override
  String get accessibilityVisualGroupTitle => '視覚';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel => 'リンクに常に下線を表示';

  @override
  String get accessibilityShowAltTextOnImagesLabel => '画像に代替テキストを表示';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      '利用可能な場合、画像の代替テキストを画像の下に表示します。';

  @override
  String get accessibilityDimStrikethroughTextLabel => '取り消し線のテキストを薄く表示する';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'DMメッセージのプレビュー';

  @override
  String get accessibilityDmMessagePreviewModeLabel => 'DMメッセージのプレビューモード';

  @override
  String get accessibilityDmMessagePreviewAllName => 'すべてのメッセージ';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'すべてのDMでメッセージプレビューを表示';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName => '未読のDMのみ';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      '未読メッセージがあるDMのメッセージプレビューのみ表示';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'なし';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'DMリストでメッセージのプレビューを表示しない';

  @override
  String get accessibilityScreenReaderGroupTitle => 'スクリーンリーダー';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return '$productNameのスクリーンリーダーとの連携方法を制御します。';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      '新着メッセージを読み上げる';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      '開いているチャンネルに新しいメッセージが届いたときに、スクリーンリーダーで読み上げます。通知音には影響しません。';

  @override
  String get accessibilityTtsGroupTitle => 'テキスト読み上げ';

  @override
  String get accessibilityTtsGroupDescription => '音声テキストの速度を選択します。';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel => '音声再生速度';

  @override
  String get accessibilityTtsPlaySampleLabel => 'サンプルを再生';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'サンプルを停止';

  @override
  String get accessibilityPreviewButtonLabel => 'プレビューボタン';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'リンクの表示例: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'プレビューユーザー';

  @override
  String get accessibilityKeyboardGroupTitle => 'キーボード';

  @override
  String get accessibilityShowTextareaFocusRingLabel => 'チャット入力欄にフォーカスリングを表示';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel => 'Escキーでキーボードモードを終了';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'コンテキストメニューのショートカットを表示';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel => '通話開始前に確認する';

  @override
  String get accessibilityAnimationGroupTitle => 'アニメーション';

  @override
  String get accessibilityReducedMotionActiveNote =>
      '視差効果を減らす設定がオンのため、コンテンツのアニメーションはデフォルトで一時停止しています。必要に応じて、個別にアニメーションをオンにできます。';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => 'アニメーション絵文字を再生';

  @override
  String get accessibilityAutoPlayGifsMobileLabel => 'GIFを自動再生';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return '$productNameにフォーカスがあるときにGIFを自動再生する';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'アニメーションを減らす設定でも再生されます。';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'アニメーションを減らす設定により一時停止中です。オンにすると、アニメーション絵文字の再生が続きます。';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'アニメーションを減らす設定により一時停止中です。オンにすると、GIFの再生が続きます。';

  @override
  String get accessibilityStickerAnimationsTitle => 'スタンプアニメーション';

  @override
  String get accessibilityStickerAnimationPreferenceLabel => 'スタンプアニメーションの設定';

  @override
  String get accessibilityStickerAlwaysAnimateName => '常にアニメーション';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'スタンプは常にアニメーション表示されます';

  @override
  String get accessibilityStickerAnimateOnInteractionName => '操作時にアニメーション';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'スタンプを押すとアニメーションが再生されます';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'スタンプにカーソルを合わせたり、操作したりするとアニメーションが再生されます';

  @override
  String get accessibilityStickerNeverAnimateName => 'アニメーションしない';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'スタンプは常にアニメーションなしで表示されます';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      '動作を減らす設定でも常にアニメーション表示されます。';

  @override
  String get accessibilityStickersReducedMotionHint =>
      '動作軽減モードでは、スタンプは操作時にアニメーション表示されます。常にアニメーション表示するには、「常にアニメーション表示」を選択してください。';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'バッテリーを節約するため、モバイルでは操作時にアニメーションを再生します。';

  @override
  String get accessibilityMotionGroupTitle => 'モーション';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'システムの視差効果設定に合わせる';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'このデバイスのシステムの視差効果設定に従うか、以下でカスタマイズしてください。';

  @override
  String get accessibilityReducedMotionOverrideLabel => '動きを減らす';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'アニメーションと画面遷移を無効にします。現在はシステム設定によって制御されています。';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'アプリ全体のアニメーションと画面遷移を無効にします。';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'アニメーションタブで、アニメーション絵文字、GIF、スタンプの表示を管理できます。';

  @override
  String get accessibilityConfirmStartCallTitle => '通話を開始しますか？';

  @override
  String get accessibilityConfirmStartCallDescription => 'この通話を開始してもよろしいですか？';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => '通話を開始';

  @override
  String get accessibilityTtsSampleDescription => '選択した速度でサンプル行が読み上げられます。';

  @override
  String get accessibilityTtsSampleText =>
      '博士、私は未来から来ました。あなたが発明したタイムマシンに乗って。1985年に戻るには、あなたの助けが必要です。';

  @override
  String get accessibilityTtsUnsupportedDescription => 'このデバイスでは音声合成が利用できません。';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      '音声の再生に失敗しました。もう一度お試しいただくか、音声出力が機能しているかご確認ください。';

  @override
  String get ttsSubstitutionUnknownUser => '不明なユーザー';

  @override
  String get ttsSubstitutionUnknownRole => '不明なロール';

  @override
  String get ttsSubstitutionUnknownChannel => '不明なチャンネル';

  @override
  String get ttsSubstitutionCodeBlock => 'コードブロック';

  @override
  String get ttsSubstitutionSpoiler => 'ネタバレ';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return '絵文字 $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'スラッシュ$commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName、$formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return '$replyAuthorNameへの返信で、$authorNameさんが次のように言いました：$formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorNameが$description';
  }

  @override
  String get ttsSentSticker => 'スタンプを送信';

  @override
  String get ttsSentAttachment => '添付ファイルを送信しました';

  @override
  String ttsSentAttachments(int count) {
    return '$count 件の添付ファイルを送信しました';
  }

  @override
  String get ttsSentEmbed => '埋め込みを送信しました';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author が $summary を送信しました';
  }

  @override
  String get dmListSentAnAttachment => '添付ファイルを送信しました';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$usernameがこのチャンネルにメッセージをピン留めしました。';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$usernameが$userNameをグループに追加しました。';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$usernameがグループにメンバーを追加しました。';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$usernameがグループを退出しました。';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$usernameが$userNameをグループから削除しました。';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$usernameがグループからメンバーを削除しました。';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$usernameがチャンネル名を「$newName」に変更しました。';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$usernameがチャンネル名を変更しました。';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$usernameがチャンネルアイコンを変更しました。';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$usernameが通話を開始しました。';
  }

  @override
  String get systemCallJoinTheCall => '通話に参加';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$usernameさんが通話を開始しました。通話時間は$durationでした。';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return '$usernameさんからの通話に出られませんでした。通話時間は$durationでした。';
  }

  @override
  String systemCallMissed(String username) {
    return '$usernameさんからの通話を見逃しました。';
  }

  @override
  String get systemCallDurationFewSeconds => '数秒';

  @override
  String get systemCallDurationMinute => '1分';

  @override
  String get systemCallDurationOneYear => '1年';

  @override
  String get systemCallDurationOneMonth => '1か月';

  @override
  String get systemCallDurationOneWeek => '1週間';

  @override
  String get systemCallDurationOneDay => '1日';

  @override
  String get systemCallDurationOneHour => '1時間';

  @override
  String systemCallDurationYears(int count) {
    return '$count年';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$countか月';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count週間';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count 日';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count 時間';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count分';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'このメッセージを表示するには、$productNameをアップデートしてください。';
  }

  @override
  String get voiceConnectionConfirmTitle => '音声接続の確認';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このボイスチャンネルにはすでに$count台の他のデバイスから接続されています。どうしますか？',
      one: 'このボイスチャンネルにはすでに$count台の他のデバイスから接続されています。どうしますか？',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'このデバイスに切り替える';

  @override
  String get voiceConnectionConfirmJustJoin => '参加する（他の接続は維持）';

  @override
  String get voiceConnectionConfirmDoNothing => '参加しない';

  @override
  String get voiceJoinFailedTitle => 'ボイスに参加できませんでした';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      '他のデバイスから切断できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get voiceChannelJoin => 'ボイスチャンネルに参加';

  @override
  String get voiceCallJoin => '通話に参加';

  @override
  String get voiceChannelJoinConnect => 'ボイスに接続';

  @override
  String get voiceChannelNoConnectPermission => 'このボイスチャンネルに参加する権限がありません';

  @override
  String get voiceChannelE2eeEncrypted =>
      'マイク、カメラ、画面共有のコンテンツはエンドツーエンドで暗号化されています。';

  @override
  String get voiceCallE2eeEncrypted => 'マイク、カメラ、画面共有のコンテンツはエンドツーエンドで暗号化されています。';

  @override
  String get voiceChannelE2eeBroken =>
      'サポートされていない参加者がこのボイスチャンネルにいるため、エンドツーエンド暗号化は利用できません。';

  @override
  String get voiceCallE2eeBroken =>
      'サポートされていない参加者がいるため、この通話ではエンドツーエンド暗号化を利用できません。';

  @override
  String get voiceE2eeUpdateRequired =>
      'この暗号化された通話に参加する前に、このクライアントを更新する必要があります。';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'マイクを開始できませんでした。通話には接続されたままです。';

  @override
  String get voiceChannelStatusConnecting => '接続中…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'モバイル端末';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'デスクトップ';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'コミュニティによってミュートされています';

  @override
  String get voiceParticipantTooltipMuted => 'ミュート中';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'コミュニティによってミュート解除不可にされています';

  @override
  String get voiceParticipantTooltipDeafened => 'スピーカーミュート中';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return '接続: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '参加者$count名',
      one: '参加者$count名',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => '脱退';

  @override
  String get voiceControlMute => 'ミュート';

  @override
  String get voiceControlUnmute => 'ミュート解除';

  @override
  String get voiceControlDeafen => 'スピーカーミュート';

  @override
  String get voiceControlUndeafen => 'スピーカーミュートを解除';

  @override
  String get voiceControlVideo => 'ビデオ';

  @override
  String get voiceControlMoreOptions => 'More options';

  @override
  String get voiceControlInputSettings => 'Input settings';

  @override
  String get voiceControlOutputSettings => 'Output settings';

  @override
  String get voiceControlCameraSettings => 'Camera settings';

  @override
  String get voiceControlScreenShareSettings => 'Screen share settings';

  @override
  String get voiceControlStartScreenShare => 'Share your screen';

  @override
  String get voiceControlStopScreenShare => 'Stop sharing';

  @override
  String get voiceControlFlipCamera => 'カメラを切り替える';

  @override
  String get voiceControlScreenShare => '画面共有';

  @override
  String get voiceScreenShareNotificationText => '画面を共有しています。';

  @override
  String get voiceControlDisconnect => '切断';

  @override
  String get voiceInChat => 'ボイスチャットに参加中';

  @override
  String get voiceConnectionFailed => '接続に失敗しました';

  @override
  String get voiceConnectionRetry => '再試行';

  @override
  String get voiceConnectionDismiss => '閉じる';

  @override
  String get voiceCallControlsSheetLabel => '通話コントロール';

  @override
  String get voiceCallBarOpenCallHint => 'Opens the call';

  @override
  String get voiceParticipantSpeaking => 'Speaking';

  @override
  String get voiceParticipantOptionsAction => 'Participant options';

  @override
  String voiceParticipantOtherDevicesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count more devices',
      one: 'Show $count more device',
    );
    return '$_temp0';
  }

  @override
  String voiceParticipantOptionsFor(String name) {
    return 'Participant options for $name';
  }

  @override
  String get voiceParticipantCollapseDevices => 'Collapse devices';

  @override
  String get voiceFocusShowMembers => 'Show members';

  @override
  String get voiceFocusHideMembers => 'Hide members';

  @override
  String get voiceFocusResizeMembersRow => 'Resize members row';

  @override
  String get voicePipReturnToCallLabel => 'Return to call';

  @override
  String voiceAnnounceUserJoined(String name) {
    return '$name joined';
  }

  @override
  String voiceAnnounceUserLeft(String name) {
    return '$name left';
  }

  @override
  String voiceAnnounceUsersJoined(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people joined',
      one: '$count person joined',
    );
    return '$_temp0';
  }

  @override
  String voiceAnnounceUsersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people left',
      one: '$count person left',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnnounceSomeone => 'Someone';

  @override
  String get voiceAnnounceConnected => 'Connected to voice';

  @override
  String get voiceAnnounceReconnecting => 'Reconnecting to voice';

  @override
  String get voiceAnnounceReconnected => 'Reconnected to voice';

  @override
  String get voiceAnnounceDisconnected => 'Disconnected from voice';

  @override
  String get voiceAnnounceMoved => 'Now in a different voice channel';

  @override
  String get voiceAnnounceServerMuted => 'A moderator muted you';

  @override
  String get voiceAnnounceServerUnmuted => 'A moderator unmuted you';

  @override
  String get voiceAnnounceServerDeafened => 'A moderator deafened you';

  @override
  String get voiceAnnounceServerUndeafened => 'A moderator undeafened you';

  @override
  String get voiceAnnounceMicMuted => 'Microphone muted';

  @override
  String get voiceAnnounceMicUnmuted => 'Microphone unmuted';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesLabel =>
      'Announce call joins and leaves';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesDescription =>
      'Let screen readers say who joins or leaves the voice call you\'re in. Connection changes and moderator actions are always announced.';

  @override
  String get voiceConnectionDisconnected => '切断されました';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping：${currentLatency}ms';
  }

  @override
  String get voiceMeasuringLatency => '遅延を測定中…';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return '$channelSourceLabelへ移動';
  }

  @override
  String get shellResizeSidebar => 'サイドバーのサイズを変更';

  @override
  String get voiceConnectionTitle => '音声接続';

  @override
  String get voiceConnectionAdvancedStats => '詳細設定';

  @override
  String get voiceShowCallAvatars => '通話アバターを表示';

  @override
  String get voiceShowConnectionId => '接続IDを表示';

  @override
  String get voiceAudioProcessing => '音声処理';

  @override
  String get voiceConnectionSessionSection => 'セッション';

  @override
  String get voiceConnectionDurationLabel => '時間';

  @override
  String get voiceConnectionParticipantsLabel => '参加者';

  @override
  String get voiceConnectionNetworkSection => 'ネットワーク';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'ジッター';

  @override
  String get voiceConnectionSendLabel => '送信';

  @override
  String get voiceConnectionReceiveLabel => '受信';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes分 $seconds秒';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency ミリ秒';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter ミリ秒';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth kbps';
  }

  @override
  String get userAreaMuteMicrophone => 'マイクをミュート';

  @override
  String get userAreaUnmuteMicrophone => 'マイクのミュートを解除';

  @override
  String get userAreaUserSettings => 'ユーザー設定';

  @override
  String get voiceParticipantMenuViewProfile => 'プロフィールを見る';

  @override
  String get voiceParticipantMenuReport => '報告';

  @override
  String get voiceParticipantMenuFocus => 'この人にフォーカス';

  @override
  String get voiceParticipantMenuUnfocus => 'フォーカスを外す';

  @override
  String get voiceParticipantMenuCommunityMute => 'コミュニティミュート';

  @override
  String get voiceParticipantMenuCommunityDeafen => 'コミュニティスピーカーミュート';

  @override
  String get voiceParticipantMenuUserVolume => 'ユーザーの音量';

  @override
  String get voiceParticipantMenuStreamVolume => 'ストリーム音量';

  @override
  String get voiceParticipantMenuStopStreaming => 'ストリーミングを停止';

  @override
  String get voiceControlChat => 'チャット';

  @override
  String get voiceCallViewModeLabel => '表示';

  @override
  String get voiceCallViewModeGrid => 'グリッド';

  @override
  String get voiceCallViewModeFocus => 'フォーカス';

  @override
  String get voicePanelSettingsSectionTitle => '音声設定';

  @override
  String get voicePanelUseEarpieceLabel => 'イヤースピーカーを使用';

  @override
  String get voiceOutputRouteSpeaker => 'スピーカー';

  @override
  String get voiceOutputRouteEarpiece => '受話口';

  @override
  String get voiceOutputRouteHeadset => 'ヘッドホン';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'オーディオ出力を変更';

  @override
  String get voicePanelOnlyShowVideosLabel => '動画のみ表示';

  @override
  String get voicePanelOnlyShowVideosDescription => 'カメラをオンにしている参加者のみを表示';

  @override
  String get voicePanelShowOwnCameraLabel => '自分のカメラを表示';

  @override
  String get voicePrioritizeSpeakersLabel => '発言者を優先表示';

  @override
  String get voiceTextChatShow => 'チャットを表示';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の未読メッセージがあります',
      one: '$count件の未読メッセージがあります',
    );
    return '$_temp0 チャットを表示';
  }

  @override
  String get voiceCameraPermissionRequired => 'ビデオにはカメラの権限が必要です。';

  @override
  String get voiceMicPermissionRequired =>
      'この通話でミュートを解除するには、マイクへのアクセスを許可してください。';

  @override
  String get voiceErrorScreenShareToggle => '画面共有を開始できませんでした。もう一度お試しください。';

  @override
  String get voiceErrorScreenSharePermissionDenied => '画面共有の権限が拒否されました。';

  @override
  String get voiceErrorScreenShareUnsupported => 'このデバイスでは画面共有は利用できません。';

  @override
  String get voiceWatchStream => '配信を見る';

  @override
  String get voiceStopWatching => '視聴を停止';

  @override
  String get voiceStopWatchingCurrentStreamTooltip => '現在のストリームの視聴を停止';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => '全画面表示';

  @override
  String get voiceScreenShareExitFullscreenTooltip => '全画面表示を終了';

  @override
  String get voiceScreenSharePickerTitle => 'Choose something to share';

  @override
  String get voiceScreenSharePickerChangeTitle => 'Change stream source';

  @override
  String get voiceScreenSharePickerApplicationsTab => 'Applications';

  @override
  String get voiceScreenSharePickerEntireScreenTab => 'Entire screen';

  @override
  String get voiceScreenSharePickerShareAction => 'Share screen';

  @override
  String get voiceScreenSharePickerWindowFallback => 'App window';

  @override
  String get voiceScreenSharePickerDisplayFallback => 'Display';

  @override
  String get voiceScreenSharePickerNoWindowsTitle =>
      'No application windows found';

  @override
  String get voiceScreenSharePickerNoWindowsBody =>
      'Open an application window, then try again.';

  @override
  String get voiceScreenSharePickerNoDisplaysTitle => 'No displays found';

  @override
  String get voiceScreenSharePickerNoDisplaysBody =>
      'Connect a display, then try again.';

  @override
  String get voiceScreenSharePickerLoadFailed =>
      'Failed to load shareable sources.';

  @override
  String get voiceScreenSharePickerStreamSettings => 'Stream settings';

  @override
  String get voiceScreenSharePickerSmootherVideo => 'Smoother video';

  @override
  String get voiceScreenSharePickerClearerText => 'Clearer text';

  @override
  String get voiceScreenShareAudioEntireSystem => 'Entire system';

  @override
  String get voiceScreenShareAudioNone => 'No audio';

  @override
  String get voiceScreenSharePickerCheckingPermission =>
      'Checking screen recording permission...';

  @override
  String get voiceScreenSharePickerPermissionRequired =>
      'Screen recording permission required';

  @override
  String voiceScreenSharePickerPermissionBody(String productName) {
    return 'Open System Settings → Privacy & Security → Screen Recording, then allow $productName.';
  }

  @override
  String get voiceScreenSharePickerPermissionWaiting =>
      'Still waiting for screen recording access';

  @override
  String voiceScreenSharePickerPermissionRelaunchBody(String productName) {
    return 'Allow $productName under Screen Recording in System Settings. If it is already allowed, relaunch $productName so macOS applies it.';
  }

  @override
  String get voiceScreenShareHidePreviewThumbnail => 'Hide preview thumbnail';

  @override
  String get voiceScreenShareChangeStream => 'Change stream';

  @override
  String get voiceScreenShareStreamQuality => 'Stream quality';

  @override
  String get voiceScreenShareResolution => 'Resolution';

  @override
  String get voiceScreenShareEndTooltip => 'End screen share';

  @override
  String get voiceScreenShareConfigureTooltip =>
      'Configure or end screen share';

  @override
  String voiceVideoZoomLevel(String scale) {
    return 'ズーム $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'ブロードキャスト中です';

  @override
  String get voiceOwnScreenShareSubtitle => 'あなたのストリームは参加者に公開されています。';

  @override
  String get voiceBlockedParticipantVideoHidden => 'ブロックしたユーザーの映像';

  @override
  String get voiceLiveBadge => 'ライブ';

  @override
  String get dmVoiceViewCall => '通話を表示';

  @override
  String get dmVoiceCallFullScreen => 'フルスクリーン';

  @override
  String get dmVoiceCallFullScreenTooltip => '通話をフルスクリーンで開く';

  @override
  String get dmVoiceStripStatusConnecting => '接続中…';

  @override
  String get dmVoiceStripStatusInCall => '通話中';

  @override
  String get dmVoiceEmbeddedFallbackTitle => '音声通話';

  @override
  String get dmVoiceCallBarConnecting => '接続中…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'ダイレクト通話';

  @override
  String get dmVoiceCallBarGroupPrimary => 'グループ通話';

  @override
  String get dmVoiceCallBarIssueFallback => 'ボイスの問題';

  @override
  String get dmVoiceFullscreenTitle => '音声';

  @override
  String get voiceCallBarGuildConnectedFallback => 'ボイス接続済み';

  @override
  String get notificationsPageTitle => '通知';

  @override
  String get notificationsFilterUnreads => '未読';

  @override
  String get notificationsFilterMentions => 'メンション';

  @override
  String get notificationsBookmarksTooltip => 'ブックマーク';

  @override
  String get notificationsMentionFilterTooltip => 'メンションを絞り込む';

  @override
  String get notificationsMentionFiltersTitle => 'メンションフィルタ';

  @override
  String get notificationsMentionIncludeEveryone => '@everyoneと@hereメンションを含める';

  @override
  String get notificationsMentionIncludeRoles => 'ロールメンションを含める';

  @override
  String get notificationsMentionIncludeGuilds => 'コミュニティのメンションをすべて含める';

  @override
  String get notificationsNoUnreadTitle => '未読メッセージはありません';

  @override
  String get notificationsNoUnreadBody => 'すべて確認済みです。';

  @override
  String get notificationsNoMentionsTitle => '最近のメンションはありません';

  @override
  String get notificationsNoMentionsBody => 'あなたへの@メンションはすべて7日間ここに表示されます。';

  @override
  String get notificationsMentionsEndTitle => '最後まで表示しました';

  @override
  String get notificationsMentionsEndBody => '最近のメンションはすべて確認しました。すぐにまた表示されます。';

  @override
  String get notificationsJump => 'ジャンプ';

  @override
  String get notificationsRemoveMentionTooltip => 'メンションを削除';

  @override
  String get notificationsViewAllUnread => '未読をすべて表示';

  @override
  String get notificationsMarkAsRead => '既読にする';

  @override
  String get notificationsExpand => '展開';

  @override
  String get notificationsCollapse => '折りたたむ';

  @override
  String get notificationsMessageUnavailable => 'このメッセージを読み込めませんでした。';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$authorさんが$placeであなたをメンションしました：';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$authorさんが$placeであなたに返信しました：';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$authorさんがあなたをメンションしました：';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$authorさんがあなたに返信しました：';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => '返信を送信';

  @override
  String get notificationsRecentActivity => '最近のアクティビティ';

  @override
  String get notificationsRemoveNotification => '通知を削除';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining文字残っています';
  }

  @override
  String get characterCounterTooLong => 'メッセージが長すぎます';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'メッセージは最大$maxLengthString文字までです。送信するには、このメッセージを短くしてください。';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining文字残っています。$productNameを入手すると、最大$premiumMaxLength文字まで書けます。';
  }

  @override
  String get chatMessageFailedToSend => 'メッセージの送信に失敗しました';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'メッセージの送信に失敗しました。オプションを表示するにはタップしてください。';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'メッセージを配信できませんでした。これは通常、受信者とコミュニティを共有していないか、受信者が友人からのダイレクトメッセージのみを受け付けているためです。また、$settingsPathでご自身のダイレクトメッセージのプライバシー設定を調整する必要がある場合もあります。';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'メッセージを送信できませんでした。ダイレクトメッセージを送信するには、アカウントの登録が必要です。';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'メッセージを送信できませんでした。メッセージを送信するには、アカウントを登録する必要があります。';

  @override
  String get chatSendFailureContentBlocked =>
      'メッセージは安全システムによって不適切と判断されたため、送信できませんでした。誤りだと思われる場合は、サポートにお問い合わせください。';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'メッセージは安全システムによって不適切と判断されたため、送信できませんでした。誤りだと思われる場合は、このインスタンスの管理者にお問い合わせください。';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'このコンテキストで許可されていない成人向け絵文字またはステッカーが含まれているため、メッセージを配信できませんでした。';

  @override
  String get chatClientSystemOnlyYouCanSee => 'あなただけがこのメッセージを見ることができます。';

  @override
  String get chatClientSystemDismiss => '閉じる';

  @override
  String get privacyDashboardCommunicationSection => 'コミュニケーション';

  @override
  String get privacyDashboardProfilePrivacySection => 'プロフィールプライバシー';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection => '友達とダイレクトメッセージ';

  @override
  String get privacyDashboardActivitySharingSection => 'アクティビティの共有';

  @override
  String get privacyDashboardSensitiveContentSection => 'センシティブなコンテンツ';

  @override
  String get privacyDashboardDataExportSection => 'データのエクスポート';

  @override
  String get privacyDashboardDataDeletionSection => 'データ削除';

  @override
  String get privacyDashboardProfilePrivacyTitle => '自分のプロフィール全体を閲覧できるユーザー';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities => '友達とすべてのコミュニティ';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'プロフィール全体が友達とコミュニティのメンバーに公開されます';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities => '友達と小規模コミュニティのみ';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'あなたの完全なプロフィールは、友達とメンバー数が200人以下のコミュニティのメンバーに表示されます';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => '友達のみ';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'プロフィール全体は友達にのみ表示されます';

  @override
  String get privacyDashboardFriendRequestsTitle => '友達リクエスト';

  @override
  String get privacyDashboardFriendRequestsEveryone => '全員';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => '友達の友達';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers => 'コミュニティメンバー';

  @override
  String get privacyDashboardDirectMessagesTitle => 'ダイレクトメッセージ';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'コミュニティメンバーからのダイレクトメッセージを許可';

  @override
  String get privacyDashboardDirectMessagesBots => 'コミュニティボットからのダイレクトメッセージを許可';

  @override
  String get privacyDashboardIncomingCallsTitle => '着信';

  @override
  String get privacyDashboardAllowedCallers => '着信を許可する相手';

  @override
  String get privacyDashboardIncomingCallNobodyDesc => 'すべての着信をブロックする';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      '友達からの通話のみを許可する（推奨）';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      '友達と、追加で選択したグループからの通話を許可する';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc => '知らない人からの着信も許可する';

  @override
  String get privacyDashboardAdditionalGroups => '追加のグループ';

  @override
  String get privacyDashboardRingBehavior => '着信時の動作';

  @override
  String get privacyDashboardSilentCalls => '全員からの着信をサイレントにする';

  @override
  String get privacyDashboardGroupDmTitle => '自分をグループチャットに追加できる人';

  @override
  String get privacyDashboardAllowedInvites => '招待を許可する相手';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'グループチャットへの追加を許可するかどうか、全員に確認する';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      '友達のみがあなたを招待できるようにする（推奨）';

  @override
  String get privacyDashboardGroupDmCustomDesc => '友達やその他のグループからの追加を許可する';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      '誰でも確認なしでグループチャットに追加できるようにする';

  @override
  String get privacyDashboardVoiceActivityTitle => '「オンライン中」での音声アクティビティ';

  @override
  String get privacyDashboardShareVoiceActivity => '音声アクティビティを友達と共有する';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'すべての友達と音声アクティビティを共有しますか？';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'すべての友達との音声アクティビティの共有を停止しますか？';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'これから、すべての友達（今後追加される友達も含む）に音声アクティビティが共有されます。全員に更新が送信され、次に変更できるのは24時間後です。';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'これから、すべての友達（今後追加される友達も含む）への音声アクティビティの共有を停止します。全員に更新が送信され、次に変更できるのは24時間後です。';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm => 'はい、すべての友達と共有します';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm => 'はい、共有を停止します';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return '$time後に再度利用可能になります';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated => '音声アクティビティの共有設定を更新しました';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      '現在、音声アクティビティの共有を更新できませんでした';

  @override
  String get privacyDashboardDataExportDesc =>
      'メッセージや添付ファイルのURLなど、アカウントデータのダウンロード可能なアーカイブを作成します。ほとんどのユーザーはすべてのデータを希望しますが、以下で範囲を絞り込むこともできます。';

  @override
  String get privacyDashboardExportMyData => 'データをエクスポート';

  @override
  String get privacyDashboardDataDeletionDesc =>
      '送信したメッセージをDM、グループDM、コミュニティから完全に削除します。この処理はバックグラウンドで実行され、完了するとDMでお知らせします。';

  @override
  String get privacyDashboardDeleteMyMessages => '自分のメッセージを削除';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'コミュニティメンバーからのダイレクトメッセージを許可しますか？';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'コミュニティメンバーからのダイレクトメッセージをブロックしますか？';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'ボットからのダイレクトメッセージを許可しますか？';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'ボットからのダイレクトメッセージをブロックしますか？';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      '既存のコミュニティのメンバーからのダイレクトメッセージも許可しますか？';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      '既存のコミュニティのメンバーからのダイレクトメッセージもブロックしますか？';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      '既存のコミュニティのボットからのダイレクトメッセージも許可しますか？';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      '既存のコミュニティにいるbotもブロックしますか？';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'コミュニティごとにこの設定を変更することもできます。コミュニティ名を長押しして「プライバシー設定」を選択してください。';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'すべてのコミュニティで許可';

  @override
  String get privacyDashboardDmConfirmBlockAll => 'すべてのコミュニティでブロック';

  @override
  String get privacyDashboardDmConfirmSkip => 'この手順をスキップ';

  @override
  String get privacyDashboardDataRequestGoBack => '戻る';

  @override
  String get privacyDashboardDataRequestExportTitle => 'データをエクスポート';

  @override
  String get privacyDashboardDataRequestDeleteTitle => '自分のメッセージを削除';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'できるだけ早く処理します。アーカイブの準備ができましたら、メールでお知らせします。';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'できるだけ早く処理します。完了したらDMでお知らせします。';

  @override
  String get privacyDashboardDataRequestScopeTitle => '含めるもの';

  @override
  String get privacyDashboardDataRequestExportEverything => 'すべて';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      '送信したすべてのメッセージ、アカウント設定、メンバーシップ、メタデータをエクスポートします。';

  @override
  String get privacyDashboardDataRequestExportCustom => 'カスタム選択';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'アーカイブに含める会話の種類、コミュニティ、期間を選択してください。';

  @override
  String get privacyDashboardDataRequestDeleteSelected => '含めるものを選択';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      '削除する会話の種類を選択してください。';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible => 'アクセスできなくなった場所のみ';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      '退出した、または退出させられたコミュニティとグループDMのメッセージのみを削除します。';

  @override
  String get privacyDashboardDataRequestKindsTitle => '会話の種類';

  @override
  String get privacyDashboardDataRequestKindsBody => '含める会話の種類を切り替えます。';

  @override
  String get privacyDashboardDataRequestKindDms => '開いているDM';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => '閉じたDM';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'グループDM';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'コミュニティ';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'コミュニティを選択';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'コミュニティフィルター';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      '選択したものを除くすべてを含める';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => '選択した項目のみ';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      '現在、コミュニティに参加していません。';

  @override
  String get privacyDashboardDataRequestWhenTitle => '期間';

  @override
  String get privacyDashboardDataRequestDateMode => '期間';

  @override
  String get privacyDashboardDataRequestAllTime => '全期間';

  @override
  String get privacyDashboardDataRequestCustomRange => '期間を指定';

  @override
  String get privacyDashboardDataRequestStartDate => '開始日';

  @override
  String get privacyDashboardDataRequestEndDate => '終了日';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      '開始日または終了日を空欄にすると、その側は制限なしになります。';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      '少なくとも1種類の会話を選択してください。';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      '開始日は終了日より前に設定してください。';

  @override
  String get privacyDashboardDataRequestConfirmTitle => '内容を確認して確定';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'これまでに送信したすべてのメッセージをダウンロード可能なアーカイブとして作成し、準備ができたらメールでお知らせします。メール内のダウンロードリンクは7日後に期限切れになります。';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      '以下のフィルターに一致するダウンロード可能なアーカイブを作成し、準備ができたらメールでお知らせします。メール内のダウンロードリンクは7日後に期限切れになります。';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      '以下のフィルターに一致するメッセージを完全に削除します。この操作は元に戻せません。';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      '一度開始すると元に戻せません。完了したらDMでお知らせします。';

  @override
  String get privacyDashboardDataRequestRequestExport => 'データエクスポートをリクエスト';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'メッセージを削除';

  @override
  String get privacyDashboardDataRequestSummaryScope => '範囲';

  @override
  String get privacyDashboardDataRequestSummaryConversations => '会話';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'コミュニティ';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => '期間';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'なし';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return '$startから';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return '$endまで';
  }

  @override
  String privacyDashboardDataRequestSummaryBetween(String start, String end) {
    return '$start～$end';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildExclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countコミュニティを除くすべて',
      one: '$countコミュニティを除くすべて',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countコミュニティのみ',
      one: '$countコミュニティのみ',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen => '開いているダイレクトメッセージ';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed => '閉じたダイレクトメッセージ';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'ダイレクトメッセージ（開いているもの・閉じたもの）';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'グループDM';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded => 'コミュニティ';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours時間',
      one: '$hours時間',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
      one: '$minutes分',
    );
    return '$_temp0と$_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours時間',
      one: '$hours時間',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
      one: '$minutes分',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds秒',
      one: '$seconds秒',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed => 'プライバシー設定の読み込みに失敗しました';

  @override
  String get privacyDashboardRetry => '再試行';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      '機密コンテンツの設定の保存に失敗しました。';

  @override
  String get privacyDashboardDataRequestFailed => 'リクエストを完了できませんでした。';

  @override
  String get chatMessageDeleteFailed => 'メッセージの削除に失敗しました';

  @override
  String get chatMessageAddReaction => 'リアクションを追加';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'メッセージをダブルタップしてリアクション:';

  @override
  String get doubleTapEditHint => '自分のメッセージをダブルタップして編集';

  @override
  String get doubleTapReactionEdit => '編集';

  @override
  String get doubleTapReactionEditTitle => 'デフォルトを編集';

  @override
  String get doubleTapReactionEditSubtitle => 'ダブルタップの絵文字を選択';

  @override
  String get messagesMediaGesturesSectionTitle => 'ジェスチャー';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'メッセージのダブルタップとスワイプの動作を設定します。';

  @override
  String get messagesMediaGesturesReactionLabel => 'リアクション絵文字';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'ダブルタップでリアクションを追加する設定のときに使われます。';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel => 'ダブルタップの動作';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'リアクションを追加';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'ダブルタップ用のデフォルト絵文字をリアクションとして追加します。';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'メッセージを編集';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      '自分が送信したメッセージの編集画面を開きます。他のメッセージには何も起こりません。';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'なし';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'ダブルタップは無効です。';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel => '右から左へのスワイプ';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName => 'スワイプで返信';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'メッセージをスワイプして返信します。自分のメッセージは長押しで編集できます。';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'チャンネルの詳細を表示';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'メッセージをスワイプするか、チャンネルのヘッダーをタップすると、サイドパネルにチャンネルの詳細が表示されます。';

  @override
  String get chatMessageEdit => 'メッセージを編集';

  @override
  String get chatMessageReply => '返信';

  @override
  String get notificationReplyPlaceholder => 'メッセージ';

  @override
  String get notificationReplyFailed => '返信を送信できませんでした';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'メッセージ';

  @override
  String get notificationChannelDirectMessages => 'ダイレクトメッセージ';

  @override
  String get notificationChannelForumPosts => '新しいフォーラム投稿';

  @override
  String get notificationChannelMessagesSilent => 'サウンドなしのメッセージ';

  @override
  String get notificationChannelDirectMessagesSilent => 'サウンドなしのダイレクトメッセージ';

  @override
  String get notificationChannelDescription => 'メッセージとアラート';

  @override
  String get notificationNewMessageFallback => '新しいメッセージ';

  @override
  String get notificationLocalUserName => '自分';

  @override
  String get notificationGroupDmTitle => 'グループDM';

  @override
  String get notificationUnknownSender => '不明';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Attachment: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker: $name';
  }

  @override
  String get chatMessageForward => '転送';

  @override
  String get forwardMessageTitle => 'メッセージを転送';

  @override
  String get forwardSearchHint => 'チャンネルまたはDMを検索';

  @override
  String get forwardDirectMessagesSection => 'ダイレクトメッセージ';

  @override
  String get forwardCommentHint => 'コメントを追加（任意）';

  @override
  String forwardSendButton(int count, int limit) {
    return '送信 ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'チャンネルが見つかりませんでした';

  @override
  String get forwardSuccessToast => 'メッセージを転送しました';

  @override
  String get forwardCommentSlowmodeDisabled =>
      '選択したチャンネルでスローモードが有効になっているため、コメントは利用できません。';

  @override
  String get forwardSendSlowmodeBlocked =>
      '選択したチャンネルのいずれかでスローモードが解除されるまで待っています。';

  @override
  String get slowmodeRateLimitedTitle => 'スローモードがオンです';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'スローモードがオンです。次のメッセージを送信するまで$durationお待ちください。';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'スローモード中はダイレクトアップロードが無効になります。';

  @override
  String get shareMediaTitle => '共有';

  @override
  String get shareMediaMessageHint => 'メッセージを追加（任意）…';

  @override
  String get shareMediaSendButton => '送信';

  @override
  String get shareMediaSuccessToast => 'メディアを共有しました';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return '$count 件先に共有しました';
  }

  @override
  String get shareMediaFailedToast => 'メディアの共有に失敗しました';

  @override
  String get forwardDestinationNoSendPermission => 'ここにメッセージを送信できません';

  @override
  String get forwardDestinationNoEmbedPermission => 'ここにリンクを埋め込めません';

  @override
  String get forwardDestinationNoAttachPermission => 'ここにファイルを添付できません';

  @override
  String get forwardDestinationGuildSendDisabled => 'このコミュニティではメッセージを送信できません';

  @override
  String get forwardDestinationTimedOut => 'このコミュニティではタイムアウト中です';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'スローモード - $remaining待機';
  }

  @override
  String get chatMessageCopyText => 'メッセージをコピー';

  @override
  String get chatMessageCopyEmbedText => '埋め込みテキストをコピー';

  @override
  String get chatMessageTranslate => '翻訳';

  @override
  String chatMessageTranslatedFrom(String language) {
    return '$languageから翻訳';
  }

  @override
  String get chatMessageSeeOriginal => '元のメッセージを表示';

  @override
  String get chatMessageSeeTranslation => '翻訳を表示';

  @override
  String get chatMessageTranslating => '翻訳中…';

  @override
  String get chatMessageTranslateFailed => 'このメッセージを翻訳できませんでした。';

  @override
  String get chatMessageTranslateUnavailable => 'このデバイスでは翻訳を利用できません。';

  @override
  String get chatMessageSpeak => 'メッセージを読み上げる';

  @override
  String get chatMessageStopSpeaking => '読み上げを停止';

  @override
  String get chatMessagePin => 'メッセージをピン留め';

  @override
  String get chatMessageUnpin => 'メッセージのピン留めを解除';

  @override
  String get chatMessageUnpinIt => 'ピン留めを解除';

  @override
  String get chatMessageBookmark => 'メッセージをブックマーク';

  @override
  String get chatMessageRemoveBookmark => 'ブックマークを削除';

  @override
  String get chatMessageMarkAsUnread => '未読にする';

  @override
  String get chatMessageCopyMessageLink => 'メッセージリンクをコピー';

  @override
  String get chatMessageOpenLink => 'リンクを開く';

  @override
  String get chatMessageCopyLink => 'リンクをコピー';

  @override
  String get chatMessageCopyMessageId => 'メッセージIDをコピー';

  @override
  String get chatMessageViewReactions => 'リアクションを見る';

  @override
  String get chatMessageRemoveAllReactions => 'リアクションをすべて削除';

  @override
  String get chatMessageDebug => 'メッセージをデバッグ';

  @override
  String get messageAlertNote => 'メモ';

  @override
  String get messageAlertTip => 'ヒント';

  @override
  String get messageAlertImportant => '重要';

  @override
  String get messageAlertWarning => '警告';

  @override
  String get messageAlertCaution => '注意';

  @override
  String get chatMessageDebugSheetTitle => 'メッセージをデバッグ';

  @override
  String get chatMessageDebugCopyJson => 'JSONをコピー';

  @override
  String get chatMessageDebugJsonCopiedToast => 'メッセージJSONをクリップボードにコピーしました';

  @override
  String get chatReactionsSheetTitle => 'リアクション';

  @override
  String get chatReactionsSheetEmpty => 'まだ誰もリアクションしていません。';

  @override
  String get chatReactionAddFailed => 'リアクションの追加に失敗しました';

  @override
  String get chatReactionRemoveFailed => 'リアクションの削除に失敗しました';

  @override
  String get chatMessageReport => 'メッセージを報告';

  @override
  String get reportFlowTitleMessage => 'メッセージを報告';

  @override
  String get reportFlowTitleUserProfile => 'プロフィールを報告';

  @override
  String get reportFlowTitleCommunity => 'コミュニティを報告';

  @override
  String get reportFlowSummaryTitle => '報告内容の確認';

  @override
  String get reportFlowSummarySubtitle => '送信する前に、内容が正しいか確認してください。';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'ルール違反だと正直に思うものだけを報告してください。報告の悪用は、当社の$guidelinesに違反します。';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'コミュニティガイドライン';

  @override
  String get reportFlowDisclaimerNoLink =>
      'ルール違反だと正直に思うものだけを報告してください。同じ報告を複数回送信しないでください。';

  @override
  String get reportFlowSelectedMessage => '報告するメッセージ';

  @override
  String get reportFlowSelectedPerson => '報告する相手';

  @override
  String get reportFlowSelectedCommunity => '報告するコミュニティ';

  @override
  String get reportFlowReportCategory => 'あなたの回答';

  @override
  String get reportFlowSubmit => '報告を送信';

  @override
  String get reportFlowBack => '戻る';

  @override
  String get reportFlowNext => '次へ';

  @override
  String get reportFlowDone => '完了';

  @override
  String get reportFlowThankYouTitle => '報告を送信しました';

  @override
  String get reportFlowThankYouNoReportTitle => 'お知らせいただきありがとうございます';

  @override
  String reportFlowThankYouBody(String productName) {
    return '$productNameの安全チームがあなたの報告を確認します。あなたからの報告であることは明かしません。';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'このインスタンスの管理者があなたの報告を確認します。あなたからの報告であることは明かしません。';

  @override
  String get reportFlowThankYouNoReportBody =>
      'お知らせいただきありがとうございます。この内容だけでは規約違反にはあたらないため、報告は送信されませんでした。もし誰かを標的にしたり、差別的な言葉を使用したりしている場合は、再度報告して「攻撃的または有害なコンテンツ」を選択してください。';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'お知らせいただきありがとうございます。この内容だけでは規約違反にはあたらないため、報告は送信されませんでした。';

  @override
  String get reportFlowMoreYouCanDo => '選択肢';

  @override
  String reportFlowBlockName(String name) {
    return '$nameをブロック';
  }

  @override
  String get reportFlowBlockDescription =>
      '相手のメッセージを非表示にし、相手があなたにダイレクトメッセージを送れないようにします';

  @override
  String get reportFlowBlockButton => 'ブロック';

  @override
  String get reportFlowBlockedButton => 'ブロック中';

  @override
  String get reportFlowUrgentBanner =>
      '誰かに差し迫った危険がある場合は、まず現地の警察や救急などの緊急通報先に連絡してください。';

  @override
  String get reportFlowLoadFailed => '報告フォームを読み込めませんでした。';

  @override
  String get reportFlowTryAgain => '再試行';

  @override
  String get reportFlowOutdated => '報告フォームが変更されました。最初からやり直してください。';

  @override
  String get reportFlowAlreadyReported => 'このメッセージはすでに報告済みです。';

  @override
  String get reportFlowAlreadyReportedProfile => 'このプロフィールは本日すでに報告済みです。';

  @override
  String get reportFlowAlreadyReportedCommunity => 'このコミュニティはすでに報告済みです。';

  @override
  String get reportFlowRateLimited => '報告の送信間隔が短すぎます。しばらくしてからもう一度お試しください。';

  @override
  String get reportFlowSubmitFailed => '報告を送信できませんでした。もう一度お試しください。';

  @override
  String get reportFlowAccountSetupRequired =>
      '報告を送信するには、アカウントを登録してメールアドレスを確認してください。';

  @override
  String get chatMessageSuppressEmbeds => '埋め込みを非表示';

  @override
  String get chatMessageUnsuppressEmbeds => '埋め込みを再表示';

  @override
  String get chatMessageDelete => 'メッセージを削除';

  @override
  String get chatMessageDeleteConfirmTitle => 'メッセージを削除';

  @override
  String get chatMessageDeleteConfirmDescription => 'このメッセージを削除してもよろしいですか？';

  @override
  String get chatMessageDeleteAttachment => '添付ファイルを削除';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'この添付ファイルを削除してもよろしいですか？';

  @override
  String get chatMessageEditAttachmentAltText => '代替テキストを編集';

  @override
  String get chatMessageMore => 'その他';

  @override
  String get chatEditingMessage => 'メッセージを編集中';

  @override
  String get chatReplyOriginalDeleted => '元のメッセージは削除されました';

  @override
  String get chatReplyOriginalFailedToLoad => '元のメッセージを読み込めませんでした';

  @override
  String get chatReplyAttachedMedia => 'メディアが添付されています';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ブロックされたメッセージ$count件',
      one: 'ブロックされたメッセージ$count件',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のスパムメッセージの可能性',
      one: 'スパムメッセージの可能性が$count件',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor => '元の投稿者がブロックされているため、返信は非表示です。';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      '元の投稿者がスパムユーザーとしてマークされているため、返信は非表示になっています。';

  @override
  String get devMarkAsSpamLocally => 'ローカルでスパムとしてマーク';

  @override
  String get devIgnoreSpamFlag => 'スパム判定を無視';

  @override
  String get chatMessagesLoadError => 'メッセージを読み込めませんでした。';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'メッセージの読み込みに失敗しました';

  @override
  String get chatReplyMentionOverrideTitle => 'メンション設定を上書きしますか？';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNicknameさんは返信時にメンションされることを希望しています。メンションなしで送信しますか？';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNicknameさんはメンションなしの返信を希望しています。このままメンションを付けて送信しますか？';
  }

  @override
  String get chatReplyMentionIgnorePreference => '設定を無視';

  @override
  String get chatReplyMentionDisableTooltip =>
      'クリックすると、返信先のユーザーへのメンションをオフにします。';

  @override
  String get chatReplyMentionEnableTooltip => 'クリックすると、返信先のユーザーへのメンションをオンにします。';

  @override
  String get chatReplyMentionAccessibilityLabel => '返信相手をメンション';

  @override
  String get chatReplyMentionOn => 'オン';

  @override
  String get chatReplyMentionOff => 'オフ';

  @override
  String chatReplyingTo(String authorName) {
    return '$authorNameに返信中';
  }

  @override
  String chatForwardedFrom(String source) {
    return '$sourceから転送';
  }

  @override
  String get chatForwardedLabel => '転送';

  @override
  String get chatForwardedFromLabel => '転送元';

  @override
  String get chatReplyCancel => '返信をキャンセル';

  @override
  String get chatEditMessageHint => 'メッセージを編集';

  @override
  String get chatEditNoChanges => '保存する変更はありません';

  @override
  String get chatEditFailed => 'メッセージを更新できませんでした';

  @override
  String get chatEditFailedEditAgain => 'もう一度編集';

  @override
  String get chatChannelNotReady => 'このチャンネルはまだ準備ができていません。しばらくしてからもう一度お試しください。';

  @override
  String get chatMessageEdited => '（編集済み）';

  @override
  String get chatMessageSilent => 'これは@silentメッセージです。';

  @override
  String chatMessageTimestampToday(String time) {
    return '今日 $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return '昨日 $time';
  }

  @override
  String get mediaViewerImagePreview => '画像プレビュー';

  @override
  String get mediaViewerClose => 'メディアビューアを閉じる';

  @override
  String get mediaViewerOpenInBrowser => 'ブラウザで開く';

  @override
  String get mediaViewerOptions => 'メディアオプション';

  @override
  String get mediaViewerCopyLink => 'リンクをコピー';

  @override
  String get mediaViewerForward => '転送';

  @override
  String get mediaViewerZoomIn => '拡大';

  @override
  String get mediaViewerZoomOut => '縮小';

  @override
  String get mediaViewerPreviousAttachment => '前の添付ファイル';

  @override
  String get mediaViewerNextAttachment => '次の添付ファイル';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return '添付ファイル $index';
  }

  @override
  String get mediaViewerDismissBackdrop => '閉じる';

  @override
  String get videoPlayerPlay => '再生';

  @override
  String get videoPlayerPause => '一時停止';

  @override
  String get videoPlayerVolume => '音量';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return '再生速度 $speed倍';
  }

  @override
  String get videoPlayerFullScreen => '全画面表示';

  @override
  String get chatAttachmentVideoToggleControls => '動画コントロールの切り替え';

  @override
  String get chatAttachmentVideoMute => '動画をミュート';

  @override
  String get chatAttachmentVideoUnmute => '動画のミュートを解除';

  @override
  String get chatAttachmentVideoPlay => '動画を再生';

  @override
  String get chatAttachmentVideoPause => '動画を一時停止';

  @override
  String get chatAttachmentVideoProgress => '動画の再生位置';

  @override
  String get chatVideoPlaybackFailed => 'この動画を再生できませんでした。';

  @override
  String get chatImageCouldNotLoad => '画像を読み込めませんでした。';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'このチャンネルの閲覧権限を持つ、このロールのユーザーに通知します。';

  @override
  String get composerAutocompleteSuggestions => '候補';

  @override
  String get composerAutocompleteCommandsHeading => 'コマンド';

  @override
  String get composerAutocompleteChoicesHeading => '選択肢';

  @override
  String get composerAutocompleteOptionalArgumentsHeading => 'オプション引数';

  @override
  String get composerAutocompleteMediaHeading => 'メディア';

  @override
  String get composerAutocompleteStickersHeading => 'スタンプ';

  @override
  String get composerAutocompleteEmojisHeading => '絵文字';

  @override
  String get composerAutocompleteGifsHeading => 'GIF';

  @override
  String get composerAutocompleteNoGifs => 'GIFが見つかりませんでした';

  @override
  String get composerCommandShrugDescription => 'メッセージに ¯\\_(ツ)_/¯ を追加します。';

  @override
  String get composerCommandTableflipDescription =>
      'メッセージに (╯°□°)╯︵ ┻━┻ を追加します。';

  @override
  String get composerCommandUnflipDescription => 'メッセージに ┬─┬ ノ( ゜-゜ノ) を追加します。';

  @override
  String get composerCommandMeDescription => 'アクションメッセージを送信します（斜体で表示されます）。';

  @override
  String get composerCommandSpoilerDescription =>
      'ネタバレメッセージを送信します（ネタバレタグで囲みます）。';

  @override
  String get composerCommandTtsDescription => 'テキスト読み上げメッセージを送信します。';

  @override
  String get composerCommandNickDescription => 'このコミュニティでのニックネームを変更します。';

  @override
  String get composerCommandKickDescription => 'このコミュニティからメンバーをキックします。';

  @override
  String get composerCommandBanDescription => 'このコミュニティからメンバーをBANします。';

  @override
  String get composerCommandMsgDescription => 'ユーザーにダイレクトメッセージを送信します。';

  @override
  String get composerCommandSavedDescription => '保存済みメディアを送信します。';

  @override
  String get composerCommandStickerDescription => 'スタンプを送信します。';

  @override
  String get composerCommandGifDescription => 'GIFを検索して送信します。';

  @override
  String get composerCommandMemberOption => '対象のメンバー';

  @override
  String get composerCommandReasonOption => '理由（任意）';

  @override
  String get composerCommandMessageOption => '送信するメッセージ';

  @override
  String get composerCommandQueryOption => '検索対象。';

  @override
  String get composerCommandNicknameOption => '新しいニックネーム。空白のままにするとリセットされます。';

  @override
  String get composerCommandDeleteMessagesOption =>
      'メンバーの最近のメッセージ履歴をどれだけ削除するか。';

  @override
  String get composerCommandDeleteMessagesNone => '削除しない';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return '過去$count日間';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => '過去24時間';

  @override
  String get composerCommandOptionRequired => 'このオプションは必須です。値を入力してください。';

  @override
  String get composerCommandClear => 'コマンドをクリア';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'このコミュニティでのニックネームを**$previousNickname**から**$newNickname**に変更しました。';
  }

  @override
  String get composerCommandUnknownUser => '不明なユーザー';

  @override
  String composerCommandMsgFailed(String username) {
    return '**$username** へのメッセージの送信に失敗しました。DMが無効になっているか、ブロックされている可能性があります。';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count件追加';
  }

  @override
  String get addGuildModalTitle => 'コミュニティを追加';

  @override
  String get addGuildModalLandingDescription =>
      '新しいコミュニティを作成するか、既存のコミュニティに参加しましょう。';

  @override
  String get addGuildCreateCommunity => 'コミュニティを作成';

  @override
  String get addGuildJoinCommunity => 'コミュニティに参加';

  @override
  String get addGuildImportDiscordTemplate => 'Discordテンプレートをインポート';

  @override
  String get addGuildJoinTitle => 'コミュニティに参加';

  @override
  String get addGuildJoinDescription => 'コミュニティに参加するための招待リンクを入力してください。';

  @override
  String get addGuildInviteLinkLabel => '招待リンク';

  @override
  String get addGuildJoinSubmit => 'コミュニティに参加';

  @override
  String get addGuildInviteInvalid => 'この招待は無効か、期限切れです。';

  @override
  String get addGuildCreateTitle => 'コミュニティを作成';

  @override
  String get addGuildCreateDescription => '友達とチャットするためのコミュニティを作成しましょう。';

  @override
  String get addGuildCreateNameLabel => 'コミュニティ名';

  @override
  String get addGuildCreateSubmit => 'コミュニティを作成';

  @override
  String get addGuildCreateFailed => 'コミュニティを作成できませんでした。もう一度お試しください。';

  @override
  String get addGuildCreateClaimTitle => 'アカウントを登録';

  @override
  String get addGuildCreateClaimDescription => 'コミュニティを作成する前に、アカウントの登録が必要です。';

  @override
  String get addGuildCreateVerifyTitle => 'メールアドレスを確認';

  @override
  String get addGuildCreateVerifyDescription =>
      'コミュニティを作成する前に、メールアドレスの確認が必要です。';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      '新しいコミュニティの作成時は、アニメーションアイコンを使用できません。静止画像を使用してください。';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'コミュニティを作成することにより、お客様は以下の内容に従い、遵守することに同意するものとします。 ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return '$productNameのコミュニティガイドライン';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'このインスタンスはコミュニティが1つしか許可されていないため、追加のコミュニティを作成することはできません。';

  @override
  String get addGuildCreateChangeIcon => 'アイコンを変更';

  @override
  String get addGuildCreateIconLabel => 'コミュニティアイコン';

  @override
  String get addGuildCreateIconHint =>
      'PNG、JPEG、WebP、AVIF、HEIC、HEIF、JXL、SVG。最大10MB。推奨：512×512px';

  @override
  String get addGuildImportDescription =>
      'DiscordテンプレートのURLを貼り付けて、その構造を新しいコミュニティにインポートします。';

  @override
  String get addGuildImportUrlLabel => 'テンプレートURL';

  @override
  String get addGuildImportUrlInvalid => '有効なDiscordテンプレートのURLまたはコードを入力してください。';

  @override
  String get addGuildImportFetchFailed =>
      'コミュニティテンプレートの取得に失敗しました。テンプレートが存在しないか、外部サービスが利用できない可能性があります。';

  @override
  String get addGuildImportInvalidResponse => 'これは有効なテンプレートの応答ではないようです。';

  @override
  String get addGuildImportTemplateLabel => 'テンプレート';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return 'テキストチャンネル$textChannelCount件、ボイスチャンネル$voiceChannelCount件、カテゴリー$categoryCount件、ロール$roleCount件';
  }

  @override
  String get addGuildImportRemoveIcon => 'アイコンを削除';

  @override
  String get addGuildImportTemplateInvalid => 'コミュニティテンプレートのデータが無効または破損しています。';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => 'リアクションをすべて削除';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'このメッセージからすべてのリアクションを削除してもよろしいですか？';

  @override
  String get chatMessagePinConfirm => 'ピン留め';

  @override
  String get chatMessagePinConfirmDescription =>
      'このメッセージをチャンネルにピン留めし、全員に表示します。';

  @override
  String get chatMessageUnpinConfirmTitle => 'メッセージのピン留めを解除';

  @override
  String get chatMessageUnpinConfirmDescription => 'このピンを過去に戻しますか？';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$usernameさんがこのチャンネルに$messageLinkをピン留めしました。$allPinsLinkを表示。';
  }

  @override
  String get systemPinMessageMessageLink => 'メッセージ';

  @override
  String get systemPinMessageAllPinsLink => 'すべてのピン留めされたメッセージ';

  @override
  String get channelPinsEmptyTitle => 'ピン留めされたメッセージはありません';

  @override
  String get channelPinsEmptyDescription => 'ピン留めされたメッセージがここに表示されます。';

  @override
  String get channelDetailsFallbackTitle => '詳細';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'グループDM · $count人のメンバー';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return '$nameさんとの会話を終了しますか？';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return '$name を退会しますか？';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'チャンネル設定';

  @override
  String get channelDetailsGroupSettingsTitle => 'グループ設定';

  @override
  String get channelDetailsDmSettingsTitle => 'DM設定';

  @override
  String get channelDetailsInvitePeople => 'メンバーを招待';

  @override
  String get channelDetailsCopyLink => 'リンクをコピー';

  @override
  String get channelMenuCopyChannelLink => 'チャンネルリンクをコピー';

  @override
  String get channelMenuCopyRedirectLink => 'リダイレクトリンクをコピー';

  @override
  String get channelDetailsAddFriendsToGroup => 'グループに友達を追加';

  @override
  String get channelDetailsGroupInvites => 'グループへの招待';

  @override
  String get channelDetailsEditChannel => 'チャンネルを編集';

  @override
  String get channelDetailsDeleteChannel => 'チャンネルを削除';

  @override
  String get channelSettingsEditCategory => 'カテゴリを編集';

  @override
  String get channelSettingsTabOverview => '概要';

  @override
  String get channelSettingsTabPermissions => '権限';

  @override
  String get channelSettingsTabInvites => '招待';

  @override
  String get channelSettingsTabWebhooks => 'ウェブフック';

  @override
  String get channelSettingsDeleteChannel => 'チャンネルを削除';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return '「$channelName」を削除してもよろしいですか？この操作は元に戻せません。';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return '$categoryNameを削除してもよろしいですか？この操作は元に戻せません。';
  }

  @override
  String get channelSettingsDeleteCategory => 'カテゴリを削除';

  @override
  String get channelSettingsChannelUpdated => 'チャンネルを更新しました';

  @override
  String get channelSettingsChannelName => 'チャンネル名';

  @override
  String get channelSettingsCategoryName => 'カテゴリ名';

  @override
  String get channelSettingsMyCategory => '自分のカテゴリ';

  @override
  String get categoryExpandCategory => 'カテゴリを展開';

  @override
  String get categoryCollapseCategory => 'カテゴリを折りたたむ';

  @override
  String get categoryExpandAllCategories => 'すべてのカテゴリを展開';

  @override
  String get categoryCollapseAllCategories => 'すべてのカテゴリを折りたたむ';

  @override
  String get categoryMuteCategory => 'カテゴリをミュート';

  @override
  String get categoryUnmuteCategory => 'カテゴリのミュートを解除';

  @override
  String get categoryCopyCategoryId => 'カテゴリIDをコピー';

  @override
  String get categoryIdCopied => 'カテゴリIDをコピーしました';

  @override
  String get channelSettingsChannelNamePlaceholder => '一般';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'トピック';

  @override
  String get channelSettingsTopicPlaceholder => 'このチャンネルにトピックを追加';

  @override
  String get channelSettingsInsertEmoji => '絵文字を挿入';

  @override
  String get channelSettingsTopicTooLongTitle => 'チャンネルのトピックが長すぎます。';

  @override
  String get channelSettingsTopicTooLongMessage => 'トピックを短くして、もう一度お試しください。';

  @override
  String get channelSettingsSlowmode => 'スローモード';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'メッセージ間の待機時間。\"$bypassSlowmodePermissionLabel\" はそれをバイパスできます。';
  }

  @override
  String get channelSettingsSlowmodeOff => 'オフ';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours時間';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute分';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour時間';
  }

  @override
  String get channelSettingsVoiceQuality => '音声品質';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'ビットレートが高いほど、品質は向上しますが、帯域幅の使用量も増えます。';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => '参加者上限';

  @override
  String get channelSettingsParticipantLimitDescription =>
      '一度に参加できる最大メンバー数です。0は無制限を意味します。';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 人の参加者',
      one: '$count 人の参加者',
      zero: '∞ 無制限',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => '接続制限';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'このチャンネルで1人のメンバーが維持できるアクティブな接続の最大数です。';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count接続',
      one: '$count接続',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'ボイスリージョン';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'このチャンネルのボイスリージョンを選択してください。自動にすると、最も近いリージョンが使用されます。';

  @override
  String get channelSettingsVoiceRegionAutomatic => '自動';

  @override
  String get channelSettingsVoiceRegionsLoadFailed => 'ボイスリージョンを読み込めませんでした';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'しばらくしてからもう一度お試しください。';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'このチャンネルの$scopeLevelレベルの設定を上書きします。不適切なコンテンツは、参加前にゲートの後ろに表示されます。';
  }

  @override
  String get channelSettingsMatureContentInherit => '継承';

  @override
  String get channelSettingsMatureContentOn => 'オン';

  @override
  String get channelSettingsMatureContentOff => 'オフ';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'このチャンネルを成人向けコンテンツとしてマークします。';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'このチャンネルの成人向けコンテンツへのアクセスを制限しない';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return '$inheritedSourceLabel からの継承：オン';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return '$inheritedSourceLabel からの継承: オフ';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'カテゴリ';

  @override
  String get channelSettingsMatureContentCommunityScope => 'コミュニティ';

  @override
  String get channelSettingsContentWarningToggle => 'このチャンネルにコンテンツ警告を表示';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'このチャンネルに入る前に同意を求めるプロンプトをオンにします。';

  @override
  String get channelSettingsContentWarningText => 'カスタム警告文';

  @override
  String get channelSettingsContentWarningDefault => 'センシティブなコンテンツが含まれています。';

  @override
  String get channelSettingsUnknownRole => '不明なロール';

  @override
  String get channelSettingsUnknownUser => '不明なユーザー';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides => 'アクセス権限の上書き';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return '$name のアクセスを編集';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides => '上書き設定に戻る';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'このチャンネルの基本アクセスを設定';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'このロールの権限の上書きを設定';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'このメンバーの権限の上書きを設定';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => '権限を検索…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'チャンネルアクセスを更新しました';

  @override
  String get channelSettingsPermissionsTitle => 'アクセス制御';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'このチャンネルは親カテゴリと同期されています ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'このチャンネルは親カテゴリと同期していません ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory => 'カテゴリと同期';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'チャンネルを親カテゴリと同期しました';

  @override
  String get channelSettingsPermissionsAddOverride => '上書きを追加';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers => 'ロールまたはメンバーを検索…';

  @override
  String get channelSettingsDeleteInvite => '招待を削除';

  @override
  String get channelSettingsDeleteInviteConfirm => 'この招待を削除しますか？この操作は元に戻せません。';

  @override
  String get channelSettingsCopyInviteCode => '招待コードをコピー';

  @override
  String get channelSettingsCopyInviteUrl => '招待URLをコピー';

  @override
  String get channelSettingsWebhookCreated => 'ウェブフックを作成しました';

  @override
  String get channelSettingsWebhookCreateFailed => 'ウェブフックの作成に失敗しました';

  @override
  String get channelSettingsCreateWebhook => 'ウェブフックを作成';

  @override
  String get channelSettingsInvitesDescription => 'このチャンネルの招待リンクを管理します。';

  @override
  String get channelSettingsInvitesCreate => '招待を作成';

  @override
  String get channelSettingsInvitesEmpty => '招待リンクがありません';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'このチャンネルにはまだ招待リンクがありません。招待リンクを作成して、メンバーを招待しましょう。';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'このチャンネルの招待リンクの読み込み中にエラーが発生しました。もう一度お試しください。';

  @override
  String get channelSettingsWebhooksDescription =>
      'このチャンネルにメッセージを投稿できる受信ウェブフックを管理します。';

  @override
  String get channelSettingsWebhooksEmpty => 'ウェブフックなし';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'このチャンネルにはウェブフックが設定されていません。外部アプリがメッセージを投稿できるように、ウェブフックを作成してください。';

  @override
  String get channelSettingsWebhooksUnsupported => 'このチャンネルはウェブフックに対応していません。';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'このチャンネルのWebhookを表示・編集するには、「$permission」権限が必要です。';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => 'ウェブフックの読み込みに失敗しました';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'このチャンネルのウェブフックの読み込み中にエラーが発生しました。もう一度お試しください。';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return '$creatorさんが$dateに作成しました';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'アバター';

  @override
  String get channelSettingsWebhooksUploadImage => '画像をアップロード';

  @override
  String get channelSettingsWebhooksRemove => '削除';

  @override
  String get channelSettingsWebhooksName => '名前';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'ウェブフック名';

  @override
  String get channelSettingsWebhooksChannel => 'チャンネル';

  @override
  String get channelSettingsWebhooksUrl => 'ウェブフックURL';

  @override
  String get channelSettingsWebhooksCopyUrl => 'ウェブフックURLをコピー';

  @override
  String get channelSettingsWebhooksDelete => 'ウェブフックを削除';

  @override
  String get channelSettingsWebhooksDeleteFailed => 'このウェブフックを削除できませんでした';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'このWebhookを削除しますか？元に戻すことはできません。';

  @override
  String get channelSettingsWebhookTryAgainInAMoment => 'しばらくしてからもう一度お試しください。';

  @override
  String get channelMenuOpenChat => 'チャットを開く';

  @override
  String get channelMenuDuplicateChannel => 'チャンネルを複製';

  @override
  String channelDuplicateHelper(String channelName) {
    return '新しいチャンネルには$channelNameの権限が引き継がれます。';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return '新しいボイスチャンネルには$channelNameの権限、ユーザー数の上限、ビットレートが引き継がれます。';
  }

  @override
  String get channelMenuMoveToCategory => 'カテゴリに移動';

  @override
  String get channelMenuNoCategory => 'カテゴリなし';

  @override
  String get channelMoveCategoryFullTitle => 'カテゴリの上限に達しました';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'このカテゴリにはすでにチャンネルが$maxChannelsPerCategory個あり、上限に達しています。';
  }

  @override
  String get channelMenuResetMatureContentAgreeState => '成人向けコンテンツの同意状況をリセット';

  @override
  String get channelMenuDeleteMyMessagesTitle => 'このチャンネルの自分のメッセージを削除しますか？';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'このチャンネルであなたが送信したすべてのメッセージが完全に削除されます。この操作は元に戻せません。';

  @override
  String get channelMenuDeleteMyMessagesConfirm => '自分のメッセージを削除';

  @override
  String get channelMenuDeletedYourMessages => 'メッセージを削除しました';

  @override
  String get channelMenuCouldNotDeleteYourMessages => 'メッセージを削除できませんでした';

  @override
  String get channelDetailsSystemMessage => 'システムメッセージ';

  @override
  String get channelDetailsTextChannel => 'テキストチャンネル';

  @override
  String get channelDetailsVoiceChannel => 'ボイスチャンネル';

  @override
  String get channelDetailsCategory => 'カテゴリ';

  @override
  String get channelDetailsLinkChannel => 'チャンネルをリンク';

  @override
  String get channelDetailsGenericChannel => 'チャンネル';

  @override
  String get channelDetailsMutedConversation => 'ミュートされた会話';

  @override
  String get channelDetailsUnmutedConversation => '会話のミュートを解除しました';

  @override
  String get channelDetailsMutedChannel => 'チャンネルをミュートしました';

  @override
  String get channelDetailsUnmutedChannel => 'チャンネルのミュートを解除しました';

  @override
  String get channelDetailsNotificationSettingsUpdated => '通知設定を更新しました';

  @override
  String get channelDetailsTabMembers => 'メンバー';

  @override
  String get channelDetailsTabPins => 'ピン留め';

  @override
  String get channelDetailsActionMute => 'ミュート';

  @override
  String get channelDetailsActionUnmute => 'ミュート解除';

  @override
  String get channelDetailsActionSearch => '検索';

  @override
  String get channelDetailsActionMore => 'その他';

  @override
  String get channelDetailsMembersEmptyTitle => 'メンバーがいません';

  @override
  String get channelDetailsMembersEmptyBody =>
      'メンバーはコミュニティのデータが読み込まれるとここに表示されます。';

  @override
  String get memberListPermissionDeniedTitle => 'メンバーを表示できません';

  @override
  String get memberListPermissionDeniedBody =>
      'このコミュニティでは、このチャンネルのメンバーを表示できません';

  @override
  String get memberListUnavailableTitle => 'メンバーリストを利用できません';

  @override
  String get memberListUnavailableBody => 'このコミュニティでは、メンバーリストを一時的に利用できません';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'ピンを読み込めませんでした';

  @override
  String get channelDetailsPinsGuildEndHint =>
      '「メッセージを固定する」権限を持つメンバーは、全員が見られるようにメッセージを固定できます。';

  @override
  String get channelDetailsPinsDmEndHint => 'この会話のメッセージを全員が見られるようにピン留めできます。';

  @override
  String get channelDetailsPinsEndReached => '最後まで表示しました';

  @override
  String get channelHeaderPinnedMessages => 'ピン留め済みメッセージ';

  @override
  String get channelHeaderPinnedMessagesUnread => '未読のピン留めメッセージ';

  @override
  String get channelHeaderMemberList => 'メンバーリスト';

  @override
  String get channelHeaderInbox => '受信箱';

  @override
  String get channelHeaderNotificationSettingsMuted => '通知設定、ミュート中';

  @override
  String get channelHeaderOpenDetails => 'チャンネルの詳細を開く';

  @override
  String get channelDetailsSearchTitle => '検索';

  @override
  String get channelDetailsSearchHint => 'メッセージを検索';

  @override
  String get channelDetailsSearchFilterFrom => '送信者';

  @override
  String get channelDetailsSearchFilterHas => '含む';

  @override
  String get channelDetailsSearchFilterIn => 'チャンネル内';

  @override
  String get channelDetailsSearchFilterMentions => 'メンション';

  @override
  String get channelDetailsSearchFilterMore => 'その他';

  @override
  String get channelDetailsSearchMoreFiltersActive => '有効';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count チャンネル';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count人のユーザー';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'ユーザー';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'BOT';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'ウェブフック';

  @override
  String get channelDetailsSearchFilterByChannel => 'チャンネルで絞り込む';

  @override
  String get channelDetailsSearchChannelsHint => 'チャンネルを検索';

  @override
  String get channelDetailsSearchChannelsEmpty => 'チャンネルが見つかりませんでした';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'ピン留め';

  @override
  String get channelDetailsSearchPinnedTrue => 'ピン留めのみ';

  @override
  String get channelDetailsSearchPinnedFalse => 'ピン留めを除く';

  @override
  String get channelDetailsSearchClearFilter => 'クリア';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => '作成者タイプ';

  @override
  String get channelDetailsSearchMoreFiltersDate => '日付';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => '日付モード';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => '日付を選択';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'ホスト名を表示';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'ファイル名に「」が含まれる';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'ファイル拡張子';

  @override
  String get channelDetailsSearchContentPoll => 'アンケート';

  @override
  String get channelDetailsSearchContentPollDescription => '投票付きのメッセージ';

  @override
  String get channelDetailsSearchContentForward => '転送';

  @override
  String get channelDetailsSearchContentForwardDescription => '転送されたメッセージ';

  @override
  String get channelDetailsSearchFilterSort => '並べ替え';

  @override
  String get channelHeaderSearchFiltersTitle => '検索フィルター';

  @override
  String get channelHeaderSearchRecentTitle => '最近の検索';

  @override
  String get channelHeaderSearchUsersTitle => 'ユーザー';

  @override
  String get channelHeaderSearchChannelsTitle => 'チャンネル';

  @override
  String get channelHeaderSearchValuesTitle => '値';

  @override
  String get channelHeaderSearchDatesTitle => '日付';

  @override
  String get channelHeaderSearchDefaultBadge => 'デフォルト';

  @override
  String get channelHeaderSearchClearHistory => 'クリア';

  @override
  String get channelSearchRemoveRecent => '最近の検索から削除';

  @override
  String get channelSearchFiltersButton => 'フィルター';

  @override
  String get channelSearchFilterMenuTitle => '結果を絞り込む';

  @override
  String get channelSearchFilterFromLabel => '特定の人が送信';

  @override
  String get channelSearchFilterMentionsLabel => '特定の人へのメンションを含む';

  @override
  String get channelSearchFilterHasLabel => 'リンク、ファイル、埋め込みを含む';

  @override
  String get channelSearchFilterInLabel => '特定のチャンネル内';

  @override
  String get channelSearchFilterDuringLabel => '特定の日に送信';

  @override
  String get channelSearchFilterBeforeLabel => '特定の日より前に送信';

  @override
  String get channelSearchFilterAfterLabel => '特定の日より後に送信';

  @override
  String get channelSearchFilterPinnedLabel => 'ピン留めの有無';

  @override
  String get channelSearchFilterAuthorTypeLabel => '送信者の種類';

  @override
  String get channelSearchDateToday => '今日';

  @override
  String get channelSearchDateYesterday => '昨日';

  @override
  String get channelSearchTabMessages => 'メッセージ';

  @override
  String get channelSearchTabImages => '画像';

  @override
  String get channelSearchTabPins => 'ピン留め';

  @override
  String get channelSearchTabLinks => 'リンク';

  @override
  String get channelSearchTabFiles => 'ファイル';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label（$countString）';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'ユーザー';

  @override
  String get channelHeaderSearchFilterDescMentions => 'ユーザー';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'リンク、埋め込み、画像、動画、音声、ファイル、スタンプなど';

  @override
  String get channelHeaderSearchFilterDescBefore => '日付または日付の範囲';

  @override
  String get channelHeaderSearchFilterDescOn => '日付または日付の範囲';

  @override
  String get channelHeaderSearchFilterDescDuring => '日付または日付の範囲';

  @override
  String get channelHeaderSearchFilterDescAfter => '日付または日付の範囲';

  @override
  String get channelHeaderSearchFilterDescIn => 'チャンネル';

  @override
  String get channelHeaderSearchFilterDescPinned => '真偽';

  @override
  String get channelHeaderSearchFilterDescAuthorType => 'ユーザー、ボット、またはWebhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom => 'ホスト名（例: example.com）';

  @override
  String get channelHeaderSearchFilterDescFileName => '添付ファイル名の一部';

  @override
  String get channelHeaderSearchFilterDescFileType => 'ファイル拡張子（例: png）';

  @override
  String get channelHeaderSearchFilterDescSort => 'タイムスタンプまたは関連性';

  @override
  String get channelHeaderSearchFilterDescOrder => '昇順または降順';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString件の結果',
      one: '$countString件の結果',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'ユーザーで絞り込む';

  @override
  String get channelDetailsSearchFilterByContent => 'コンテンツで絞り込む';

  @override
  String get channelDetailsSearchSortBy => '結果の並べ替え';

  @override
  String get channelDetailsSearchIn => '検索範囲';

  @override
  String get channelDetailsSearchEmptyTitle => 'この会話を検索';

  @override
  String get channelDetailsSearchEmptyBody =>
      'メッセージを検索するには、テキスト、作成者、またはコンテンツフィルターを入力してください。';

  @override
  String get channelDetailsSearchIndexingTitle => 'メッセージをインデックス化しています';

  @override
  String get channelDetailsSearchIndexingBody =>
      'しばらくしてから、この範囲の検索インデックス作成が完了したら、もう一度お試しください。';

  @override
  String get channelDetailsSearchNoResultsTitle => '結果なし';

  @override
  String get channelDetailsSearchNoResultsBody => '別の検索語やフィルターを試してください。';

  @override
  String get channelDetailsMembersOnline => 'オンライン';

  @override
  String get channelDetailsMembersOffline => 'オフライン';

  @override
  String get channelDetailsMemberYou => '自分';

  @override
  String get channelDetailsSearchUsersHint => 'ユーザーを検索';

  @override
  String get channelDetailsSearchUsersTypeToSearch => 'メンバーを検索するには入力してください';

  @override
  String get channelDetailsSearchUsersEmpty => 'ユーザーが見つかりませんでした';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'ユーザーがいません';

  @override
  String get channelDetailsDone => '完了';

  @override
  String get channelDetailsHasFilterPrompt => '次の条件を含むメッセージを表示:';

  @override
  String get channelDetailsRetry => '再試行';

  @override
  String get channelDetailsPinnedMessageTitle => 'ピン留めされたメッセージ';

  @override
  String get channelDetailsSearchResultTitle => '検索結果';

  @override
  String get channelDetailsJumpToMessage => 'メッセージに移動';

  @override
  String get channelDetailsUnpinMessage => 'メッセージのピン留めを解除';

  @override
  String get channelDetailsCopyMessageLink => 'メッセージリンクをコピー';

  @override
  String get channelDetailsCopyMessageId => 'メッセージIDをコピー';

  @override
  String get channelDetailsMessageUnpinned => 'メッセージのピン留めを解除しました';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => '現在のコミュニティ';

  @override
  String get channelDetailsSearchScopeCurrentDm => '現在のDM';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'すべてのコミュニティ';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'すべてのDMのみ';

  @override
  String get channelDetailsSearchScopeAllDms => 'すべてのDM';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => '開いているDMのみ';

  @override
  String get channelDetailsSearchScopeOpenDms => '開いているDM';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities => 'すべてのDM + コミュニティ';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      '開いているDM + コミュニティ';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      '現在のコミュニティ内のみを検索';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription => '現在のDMのみを検索';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      '参加中の全コミュニティを対象';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      '参加したことのあるすべてのDMのみ';

  @override
  String get channelDetailsSearchScopeAllDmsDescription => '参加したことのあるすべてのDM';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      '開いているすべてのダイレクトメッセージで';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      '開いているすべてのダイレクトメッセージ';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'これまでのすべてのダイレクトメッセージと、現在参加中のすべてのコミュニティ';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      '開いているすべてのダイレクトメッセージと参加中のすべてのコミュニティ';

  @override
  String get channelDetailsSearchSortNewest => '新しい順';

  @override
  String get channelDetailsSearchSortOldest => '古い順';

  @override
  String get channelDetailsSearchSortRelevance => '関連度が高い順';

  @override
  String get channelDetailsSearchSortNewestDescription => '最新のメッセージを上位に表示';

  @override
  String get channelDetailsSearchSortOldestDescription => '古いメッセージを上位に表示';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      '関連度の高いメッセージを上位に表示';

  @override
  String get channelDetailsSearchContentImage => '画像アップロード';

  @override
  String get channelDetailsSearchContentVideo => '動画アップロード';

  @override
  String get channelDetailsSearchContentAudio => '音声アップロード';

  @override
  String get channelDetailsSearchContentFile => 'ファイルアップロード';

  @override
  String get channelDetailsSearchContentLink => 'リンク';

  @override
  String get channelDetailsSearchContentEmbed => 'リンクプレビューまたは埋め込み';

  @override
  String get channelDetailsSearchContentSticker => 'スタンプ';

  @override
  String get channelDetailsSearchContentImageDescription => 'アップロードされた画像ファイルのみ';

  @override
  String get channelDetailsSearchContentVideoDescription => 'アップロードされた動画ファイルのみ';

  @override
  String get channelDetailsSearchContentAudioDescription => 'アップロードされた音声ファイルのみ';

  @override
  String get channelDetailsSearchContentFileDescription => 'すべての添付ファイル';

  @override
  String get channelDetailsSearchContentLinkDescription => 'メッセージ本文に入力されたURL';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      '取得済みのプレビューとリッチな埋め込み。アップロードは含みません';

  @override
  String get channelDetailsSearchContentStickerDescription => 'メッセージに添付されたスタンプ';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count 件のタイプ';
  }

  @override
  String get personalNotesTitle => '個人メモ';

  @override
  String get personalNotesSubtitle => '思考やリマインダーを記録するプライベートな場所です';

  @override
  String groupDmWelcome(String displayName) {
    return '$displayNameへようこそ。友達を追加してグループを盛り上げましょう。';
  }

  @override
  String get groupDmWelcomeEditGroup => 'グループを編集';

  @override
  String get groupDmWelcomeAddFriends => 'グループに友達を追加';

  @override
  String get dmGroupInvites => '招待';

  @override
  String get groupDmEditTitle => 'グループを編集';

  @override
  String get groupDmGroupName => 'グループ名';

  @override
  String get groupDmMyGroup => '自分のグループ';

  @override
  String get groupDmGroupNameMaxLength => 'グループ名は100文字以内で入力してください';

  @override
  String get groupDmGroupIcon => 'グループアイコン';

  @override
  String get groupDmUploadIcon => 'アイコンをアップロード';

  @override
  String get groupDmChangeIcon => 'アイコンを変更';

  @override
  String get groupDmRemoveIcon => 'アイコンを削除';

  @override
  String get groupDmUpdated => 'グループを更新しました';

  @override
  String get groupDmUpdateFailed => 'グループを更新できませんでした。もう一度お試しください。';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'アニメーションアイコンはサポートされていません。静止画像を使用してください。';

  @override
  String get groupDmAnimatedIconNotSupportedTitle => 'アニメーションアイコンはサポートされていません';

  @override
  String get groupDmIconFileTooLargeTitle => 'アイコンファイルが大きすぎます';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'アイコンファイルが大きすぎます。$maxSize より小さいファイルを選択してください。';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'サポートされていないアイコン形式';

  @override
  String get groupDmUnsupportedIconFormatBody => 'サポートされていないファイルタイプです。';

  @override
  String get groupDmInvalidImage => '無効な画像';

  @override
  String get groupDmInvalidImageBody => 'この画像は無効です。別の画像を試してください。';

  @override
  String get groupDmAddFriends => '追加';

  @override
  String get groupDmOrSendInvite => 'または招待を友達に送信:';

  @override
  String get groupDmGenerateInviteLink => '招待リンクを生成';

  @override
  String get groupDmCreateInvite => '作成';

  @override
  String get groupDmInviteExpires24Hours => '招待の有効期限は24時間です';

  @override
  String get groupDmAddFriendFailed => 'グループにこの友達を追加できませんでした。もう一度お試しください。';

  @override
  String get groupDmGroupFull => 'このグループは満員です。メンバーを追加する前に、誰かを削除してください。';

  @override
  String get groupDmRateLimited => 'ペースが速すぎます。少し待ってからもう一度お試しください。';

  @override
  String get groupDmCreateInviteFailedBody => '招待リンクを生成できませんでした。もう一度お試しください。';

  @override
  String get guildNavbarCreateInviteFailed => '招待リンクを作成できませんでした。もう一度お試しください。';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'このチャンネルで招待を作成する権限がありません。';

  @override
  String get guildNavbarCreateInviteMaxInvites => 'このコミュニティは招待上限に達しました。';

  @override
  String get groupDmCopyInviteFailed => '招待リンクのコピーに失敗しました';

  @override
  String get groupDmInvitesOwnerOnly => '招待を管理できるのはグループのオーナーのみです。';

  @override
  String get groupDmNoInvitesCreated => '招待はまだありません';

  @override
  String get groupDmLoadingInvites => '招待を読み込み中…';

  @override
  String get groupDmInvitesLoadFailed => '招待の読み込みに失敗しました。もう一度お試しください。';

  @override
  String get groupDmInvitesRevokeConfirm => 'この招待を取り消しますか？元に戻すことはできません。';

  @override
  String get groupDmInviteRevoked => '招待を取り消しました';

  @override
  String get groupDmRemoveFromGroup => 'グループから削除';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return '$userNameをグループから削除しますか？';
  }

  @override
  String get groupDmRemoveFromGroupAction => '削除';

  @override
  String get groupDmRemovedFromGroup => 'グループから削除しました';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userNameさんはまだグループに残っています。しばらくしてからもう一度お試しください。';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return '$nameさんが作成しました。$time後に期限切れです。';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return '$channelName の始まりです。';
  }

  @override
  String get personalNotesComposerHint => '自分にメッセージを送る';

  @override
  String channelComposerHint(String channelName) {
    return '#$channelNameにメッセージを送信';
  }

  @override
  String dmComposerHint(String recipientName) {
    return '@$recipientNameにメッセージを送信';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return '$groupNameにメッセージを送信';
  }

  @override
  String get groupDmComposerHint => 'メッセージグループ';

  @override
  String get composerHint => 'メッセージ';

  @override
  String get composerOpenExpressionPicker => '絵文字ピッカーを開く';

  @override
  String get composerShowKeyboard => 'キーボードを表示';

  @override
  String get composerCloseAttachmentPanel => '添付ファイルピッカーを閉じる';

  @override
  String get composerSendMessage => 'メッセージを送信';

  @override
  String get chatAttachmentPanelPhotos => '写真';

  @override
  String get chatAttachmentPanelFiles => 'ファイル';

  @override
  String get chatAttachmentLibraryPermissionTitle => '写真ライブラリへのアクセスが必要です';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      '写真ライブラリへのアクセスを許可すると、最近の写真や動画を参照して添付できるようになります。';

  @override
  String get chatAttachmentLibraryPermissionSettings => '設定を開く';

  @override
  String get chatAttachmentLibraryLimitedBody => '共有を許可した写真と動画のみがここに表示されます。';

  @override
  String get chatAttachmentLibraryLimitedManage => '管理';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => '送信中';

  @override
  String get messageAccessibilityFailedSuffix => '、送信に失敗しました';

  @override
  String get messageAccessibilityAttachmentSummary => '添付ファイル';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count 件の添付ファイル';
  }

  @override
  String get messageAccessibilityImageSummary => '画像';

  @override
  String get messageAccessibilityVideoSummary => '動画';

  @override
  String get messageAccessibilityAudioSummary => '音声ファイル';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return '$nameさんのスタンプ';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'ファイル $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary => 'ネタバレの添付ファイル';

  @override
  String get messageAccessibilityEmbedSummary => '埋め込み';

  @override
  String get messageAccessibilityEmptySummary => 'メッセージ';

  @override
  String get personalNotesPrivateSpace => 'あなたのプライベートスペース';

  @override
  String get purgePersonalNotes => '個人メモをすべて削除';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'これにより、個人メモ内のすべてのメッセージと添付ファイルが完全に削除されます。元に戻すことはできません。';

  @override
  String get purgePersonalNotesConfirmButton => '削除';

  @override
  String purgePersonalNotesSuccess(int count) {
    return '$count件のメッセージを個人メモから削除しました';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => '個人メモはすでに空です';

  @override
  String get purgePersonalNotesFailed => '個人メモをクリアできませんでした';

  @override
  String get userSettingsGroupYourAccount => 'アカウント';

  @override
  String get userSettingsGroupBilling => '支払い';

  @override
  String get userSettingsGroupApplication => 'アプリ';

  @override
  String get userSettingsGroupDeveloper => '開発者向け';

  @override
  String get userSettingsGroupStaffOnly => 'スタッフ専用';

  @override
  String get userSettingsSearchPlaceholder => '設定を検索...';

  @override
  String get userSettingsSearchClear => '検索をクリア';

  @override
  String get userSettingsSearchNoResults => '設定が見つかりませんでした';

  @override
  String get userSettingsCopyLinkToSection => 'セクションへのリンクをコピー';

  @override
  String get userSettingsCopyLinkToPage => 'ページへのリンクをコピー';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return '$productName のページ';
  }

  @override
  String get userSettingsNavProfile => 'プロフィール';

  @override
  String get userSettingsNavSecurityLogin => 'セキュリティとログイン';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'ギフト';

  @override
  String get giftSettingsClaimAccountTitle => 'アカウントを登録';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Plutoniumギフトコードの引き換えや管理のためにアカウントを請求してください。';

  @override
  String get giftSettingsRedeemTitle => 'ギフトを引き換える';

  @override
  String get giftSettingsRedeemDescription =>
      'アカウントにPlutoniumを適用するには、ギフトコードを入力してください。';

  @override
  String get giftSettingsRedeemPlaceholder => 'ギフトコードを入力…';

  @override
  String get giftSettingsRedeemButton => '引き換える';

  @override
  String get giftSettingsRedeemSuccess => 'Plutoniumの引き換えに成功しました。お楽しみください。';

  @override
  String get giftSettingsPurchasedTitle => '購入済みギフト';

  @override
  String get giftSettingsPurchasedDescription =>
      '購入したPlutoniumギフトコードを管理します。ギフトURLを特別な人に共有するか、自分で引き換えてください！';

  @override
  String get giftSettingsEmptyTitle => 'まだギフトがありません';

  @override
  String get giftSettingsEmptyDescription =>
      'PlutoniumタブからPlutoniumギフトを購入して、友達と共有しましょう。';

  @override
  String get giftSettingsGoToPlutonium => 'Plutoniumに移動';

  @override
  String get giftSettingsLoadFailedTitle => 'ギフトインベントリの読み込みに失敗しました';

  @override
  String get giftSettingsLoadFailedDescription => '後でもう一度お試しください。';

  @override
  String get giftSettingsTryAgain => '再試行';

  @override
  String get giftSettingsGiftUrl => 'ギフトURL';

  @override
  String get giftSettingsCopy => 'コピー';

  @override
  String get giftSettingsCopied => 'コピーしました';

  @override
  String giftSettingsPurchasedDate(String date) {
    return '$dateに購入';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return '$dateに引き換えられました';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return '$nameさんが受け取りました';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'このギフトは使用済みです';

  @override
  String get giftSettingsRedeemForYourself => '自分で引き換える';

  @override
  String get giftSettingsShareWithFriend => '友達に共有';

  @override
  String get premiumPlutoniumTagline =>
      '独立したコミュニケーションプラットフォームを支援しながら、上限アップや限定機能をご利用いただけます。';

  @override
  String get premiumPurchaseMode => '購入方法';

  @override
  String get premiumForMe => '自分用';

  @override
  String get premiumAsAGift => 'ギフト用';

  @override
  String get premiumMonthly => '月額';

  @override
  String get premiumYearly => '年額';

  @override
  String get premiumPerMonth => '/月';

  @override
  String get premiumPerYear => '/年';

  @override
  String get premiumOneTimePurchase => '1回限りの購入';

  @override
  String get premiumSave17 => '17%お得';

  @override
  String get premiumUpgradeNow => '今すぐアップグレード';

  @override
  String get premiumBuyGift => 'ギフトを購入';

  @override
  String get premiumOneYearGift => '1年ギフト';

  @override
  String get premiumOneMonthGift => '1ヶ月ギフト';

  @override
  String get premiumScrollPrompt => 'Plutoniumに含まれる特典をすべて表示するには、下にスクロールしてください';

  @override
  String get premiumFreeVsPlutonium => '無料版とPlutonium版';

  @override
  String get premiumFreeColumn => '無料';

  @override
  String get premiumGiftSectionTitle => 'Plutoniumを贈る';

  @override
  String get premiumGiftSectionDescription =>
      '友達にPlutoniumをプレゼントしませんか？ギフトサブスクリプションを購入できます。';

  @override
  String get premiumGiftBannerOne => 'ギフトコードが届いています！';

  @override
  String premiumGiftBannerMany(int count) {
    return '$count件の新しいギフトコードが届いています！';
  }

  @override
  String get premiumViewGifts => 'ギフトを見る';

  @override
  String get premiumReadyToUpgrade => 'アップグレードしますか？';

  @override
  String get premiumReadyToBuyGift => 'ギフトを購入しますか？';

  @override
  String get premiumManageSubscription => 'サブスクリプションを管理';

  @override
  String get premiumRedeemGiftCode => 'ギフトコードを引き換える';

  @override
  String get premiumGiftBadge => 'ギフト';

  @override
  String get premiumCancelSubscriptionTitle => 'サブスクリプションをキャンセルしますか？';

  @override
  String get premiumCancelSubscriptionBody =>
      '特典は次回の更新日まで保持され、その後3日間の猶予期間中に再登録すると、サブスクリプション履歴を引き継ぐことができます。';

  @override
  String get premiumCancelSubscriptionConfirm => 'サブスクリプションをキャンセル';

  @override
  String get premiumPurchaseHistoryTitle => '購入履歴';

  @override
  String get premiumPurchaseHistoryDescription =>
      'サブスクリプションの支払い方法を変更するには、請求ポータルで支払い方法を追加または選択し、デフォルトに設定してください。';

  @override
  String get premiumManagePaymentMethods => '支払い方法を管理';

  @override
  String get premiumSelfServeRefundButton => '最新の購入を返金';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '購入すると、<terms>利用規約</terms>と<privacy>プライバシーポリシー</privacy>に同意したものとみなされます。',
      'terms': '購入すると、<terms>利用規約</terms>に同意したものとみなされます。',
      'other': '購入すると、<privacy>プライバシーポリシー</privacy>に同意したものとみなされます。',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both': '購入時に、<terms>利用規約</terms>と<privacy>プライバシーポリシー</privacy>に同意しています。',
      'terms': '購入時に、<terms>利用規約</terms>に同意しています。',
      'other': '購入時に、<privacy>プライバシーポリシー</privacy>に同意しています。',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both': '<terms>利用規約</terms>と<privacy>プライバシーポリシー</privacy>',
      'terms': '<terms>利用規約</terms>',
      'other': '<privacy>プライバシーポリシー</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return '$dateまで有効';
  }

  @override
  String get premiumSubscriptionCanceling => 'キャンセル中';

  @override
  String premiumCancelsOn(String date) {
    return '$dateにキャンセルされます。それまで特典は有効です。';
  }

  @override
  String get premiumReactivateSubscription => '再開する';

  @override
  String premiumGiftedUntil(String date) {
    return '$dateまでギフトとして付与されます。自動更新されません。';
  }

  @override
  String get premiumGiftGraceEnded =>
      'ギフト期間が終了しました。Plutoniumを継続するには、サブスクライブしてください。';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      '今すぐ課金されます。ギフトの残り時間は有料期間の後に加算されるため、無駄になることはありません。';

  @override
  String get premiumComparisonFeatureColumn => '機能';

  @override
  String get premiumDisclaimerRefund =>
      'お支払いから3日以内、かつ30日に1回まで、ご自身で返金手続きが可能です。サブスクリプションを返金すると、サブスクリプションはキャンセルされます。EU/EEA圏の購入者は、コンテンツにすぐにアクセスするため、チェックアウト時に14日間の撤回権を放棄します。チャージバックではなく、アプリ内の返金ボタンをご利用ください。チャージバックはアカウントの永久的な制限につながる可能性があります。Stripeが支払いを安全に処理します。お客様のカード番号全体が当社に表示されることはありません。';

  @override
  String get premiumTermsOfService => '利用規約';

  @override
  String get premiumPrivacyPolicy => 'プライバシーポリシー';

  @override
  String get premiumCheckoutStartFailedTitle => 'チェックアウトを開始できませんでした';

  @override
  String get premiumCheckoutStartFailedBody =>
      'チェックアウトの開始中に問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get premiumPlanUnavailable => 'このプランはご利用いただけません。サポートにお問い合わせください。';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'このプランはご利用いただけません。このインスタンスの管理者にお問い合わせください。';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'このバージョンのアプリでは、各支払いの$percentが配信費用に充てられるため、価格が少し高くなっています。';
  }

  @override
  String get premiumCompletePaymentTitle => '支払いを完了';

  @override
  String get premiumCompletePaymentBody =>
      '支払いを完了するためにStripeに移動します。完了したらFluxerに戻ってください。';

  @override
  String get premiumChoosePaymentMethodTitle => '支払い方法を選択';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Pix自動払いで、ブラジル国内銀行から直接定期請求を承認します。または、カードを使用を選択して、次の画面でStripeにクレジットカード情報を入力してください。';

  @override
  String get premiumUsePix => 'Pix を使う';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'インドの銀行からRBI（インド準備銀行）に準拠したeマンデートを設定するには、UPIで支払いを行うか、カードを使用を選択して次の画面でクレジットカード情報を入力してください。';

  @override
  String get premiumUseUpi => 'UPIを使用';

  @override
  String get premiumUseCard => 'カードを使う';

  @override
  String get premiumCustomerPortalOpenFailedTitle => '請求ポータルを開けませんでした';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      '請求ポータルを開く際に問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get premiumAlreadyVisionaryTitle => 'すでにVisionaryです';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionaryには永続的なアクセス権がすでに含まれているため、定期的なサブスクリプションは不要です。他のユーザーへのギフトは引き続き購入できます。';

  @override
  String get premiumExistingSubscriptionTitle => 'すでにサブスクリプションをご利用中です';

  @override
  String get premiumExistingSubscriptionBody =>
      'このアカウントには、既存のFluxer Plutoniumサブスクリプションが見つかりました。支払い方法の更新や更新状況の確認は、安全な請求ポータルで管理してください。最近お支払いいただいた場合は、1分ほど待ってからこのページを再度開いてください。';

  @override
  String get premiumPurchasesDisabledTitle => '購入できません';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'このアカウントでは購入が無効になっています。問題があると思われる場合は、$supportEmail までお問い合わせください。';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'このアカウントでは購入が無効になっています。問題があると思われる場合は、このインスタンスの管理者までお問い合わせください。';

  @override
  String get premiumClaimAccountToPurchase =>
      'Fluxer Plutonium を購入するためにアカウントを請求してください。';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Fluxer Plutonium を購入するには、メールアドレスの認証が必要です。';

  @override
  String get premiumPerkCommunities => 'コミュニティ';

  @override
  String get premiumPerkMessageCharacterLimit => 'メッセージの文字数制限';

  @override
  String get premiumPerkBookmarkedMessages => 'ブックマークしたメッセージ';

  @override
  String get premiumPerkFileUploadSize => 'ファイルアップロードサイズ';

  @override
  String get premiumPerkUseAnimatedEmojis => 'アニメーション絵文字を使う';

  @override
  String get premiumPerkVideoQuality => 'ビデオ品質';

  @override
  String get premiumPerkAnimatedAvatarsBanners => 'アニメーションアバターとプロフィールバナー';

  @override
  String get premiumPerkEarlyAccess => '新機能への早期アクセス';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => '最大4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthlyまたは$yearly';
  }

  @override
  String get storePlutoniumMonthSuffix => '/月';

  @override
  String get storePlutoniumYearSuffix => '/年';

  @override
  String get storePlutoniumPriceOr => 'または';

  @override
  String get storePlutoniumEmojiTitle => 'あなたの絵文字を、どこでも';

  @override
  String get storePlutoniumEmojiBody =>
      'コミュニティのカスタム絵文字やスタンプを、参加しているすべてのチャットやコミュニティに持ち込もう。';

  @override
  String get storePlutoniumProfileTitle => '個性を際立たせるプロフィール';

  @override
  String get storePlutoniumProfileBody =>
      'アニメーションアバターとバナー、サブスクライバーバッジ、ユーザー名の後に好きな4桁のタグ*、コミュニティごとに個別のプロフィールを入手できます。';

  @override
  String get storePlutoniumFilesTitle => '最大500MBのファイルを送信';

  @override
  String get storePlutoniumFilesBody =>
      '動画や大きなファイルを圧縮せずにそのまま共有できます。無料アカウントでは最大25MBまで送信できます。';

  @override
  String get storePlutoniumStreamTitle => '60 FPSで4K配信';

  @override
  String get storePlutoniumStreamBody =>
      '最大4K 60fpsで画面やカメラを共有できます。無料アカウントは最大720p 30fpsでストリーミングされます。';

  @override
  String get storePlutoniumStreamTitleIos => 'より高画質で配信';

  @override
  String get storePlutoniumStreamBodyIos =>
      '画面やカメラを、アプリでは最大1080p 60fps、デスクトップアプリでは最大4K 60fpsで共有できます。無料アカウントは最大720p 30fpsで配信されます。';

  @override
  String get storePlutoniumManageHeading => 'あなたのサブスクリプション';

  @override
  String get storePlutoniumCompareTitle => '無料版とPlutoniumを比較';

  @override
  String get storePlutoniumCompareMobileNote =>
      'これらの機能のすべてがモバイルアプリで利用できるわけではありません。一部はデスクトップ版でのみ利用可能です。';

  @override
  String get storePlutoniumNotAvailable => 'なし';

  @override
  String get storePlutoniumAvailable => '利用可能';

  @override
  String get storePlutoniumCompareTag => 'ユーザー名の後に4桁の数字を選択*';

  @override
  String get storePlutoniumCompareProfile => 'コミュニティごとのプロフィール';

  @override
  String get storePlutoniumCompareBadge => 'プロフィールに表示される購読者バッジ';

  @override
  String get storePlutoniumCompareBackgrounds => '保存できるビデオ通話の背景';

  @override
  String get storePlutoniumCompareCommunities => '参加できるコミュニティ';

  @override
  String get storePlutoniumCompareCharacters => '1回のメッセージの文字数';

  @override
  String get storePlutoniumCompareBookmarks => 'ブックマークできるメッセージ';

  @override
  String get storePlutoniumCompareUpload => 'アップロードできる最大のファイル';

  @override
  String get storePlutoniumCompareSavedMedia => '後で保存できるメディアアイテム';

  @override
  String get storePlutoniumCompareAnimatedEmoji => 'メッセージでアニメーション絵文字を使用する';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'どのコミュニティでもカスタム絵文字やスタンプを使用できます';

  @override
  String get storePlutoniumCompareVideo => 'ビデオ通話と画面共有の品質';

  @override
  String get storePlutoniumCompareAvatar => 'アニメーションアバターとプロフィールバナー';

  @override
  String get storePlutoniumCompareEarlyAccess => '新機能への早期アクセス';

  @override
  String get storePlutoniumCompareThemes => 'アプリのカスタムテーマ';

  @override
  String get storePlutoniumVideoFree => '最大720p、30FPS';

  @override
  String get storePlutoniumVideoPlutonium => '最大4K、60FPS';

  @override
  String get storePlutoniumVideoPlutoniumIos =>
      'アプリでは最大1080p 60 FPS、デスクトップでは最大4K 60 FPS';

  @override
  String get storePlutoniumTagFootnote =>
      '他のユーザーが同じユーザー名でまだ使用していないタグのみを選択できます。ユーザー名は大文字と小文字を区別しないため、Mina#4821とmina#4821は同じものとして扱われます。#0000タグはFluxer Visionaryメンバー専用です。';

  @override
  String get storePlutoniumTagFootnoteIos =>
      '選べるのは、同じユーザー名のほかの人がまだ使っていないタグだけです。ユーザー名は大文字と小文字を区別しないため、Mina#4821とmina#4821は同じものとして扱われます。';

  @override
  String get storePlutoniumLearnVisionary => 'Visionaryについて詳しくはこちら。';

  @override
  String get storePlutoniumDonatePrompt => 'Fluxerのオープンソース開発を支援したいだけですか？ ';

  @override
  String get storePlutoniumDonateLink => '寄付する';

  @override
  String get storePlutoniumHighlightsLead =>
      '購読するとFluxerの活動を支援でき、以下の特典が利用可能になります';

  @override
  String get storePlutoniumHighlightEmoji => 'どのチャットでもカスタム絵文字とスタンプ';

  @override
  String get storePlutoniumHighlightProfile => 'アニメーションプロフィール、バッジ、カスタム4桁の番号';

  @override
  String get storePlutoniumHighlightFiles => '最大500MBのアップロード';

  @override
  String get storePlutoniumHighlightMessages => '最大4,000文字のメッセージを送信';

  @override
  String get storePlutoniumHighlightCommunityProfile => 'コミュニティごとのプロフィール';

  @override
  String get storePlutoniumHighlightsMore => 'その他多数';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'キャンセルするまでGoogle Playを通じて自動更新されます。';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'キャンセルしない限り、App Storeを通じて自動的に更新されます。';

  @override
  String get storePlutoniumAppleEula => 'Appleの標準利用規約（EULA）';

  @override
  String get storePlutoniumRestorePurchases => '購入を復元';

  @override
  String get storePlutoniumRestoreDone => 'Plutoniumのサブスクリプションを復元しました。';

  @override
  String get storePlutoniumRestoreNothing =>
      'このApple Accountで復元できるPlutoniumのサブスクリプションはありません。';

  @override
  String get storePlutoniumRestoreFailed =>
      '購入を復元できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'すでにFluxer Plutoniumサブスクリプションをご利用中です。';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'このデバイスのApple Accountは、すでに別のFluxerアカウントでPlutoniumの料金を支払っています。';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutoniumを追加できませんでした';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Storeで購入は確認されましたが、このアカウントにPlutoniumを追加できませんでした。「購入を復元」をタップしてもう一度お試しください。それでも解決しない場合はサポートにお問い合わせください。';

  @override
  String storePlutoniumSavePercent(int percent) {
    return '$percent% オフ';
  }

  @override
  String get storePlutoniumWaiting => '購入を受け付けました。Plutoniumは有効化されるとここに表示されます。';

  @override
  String get storePlutoniumApprovalPending =>
      '購入は承認待ちです。承認されると、Plutoniumがアカウントに追加されます。';

  @override
  String get storePlutoniumLoadFailed =>
      'Plutoniumのプランを読み込めませんでした。接続を確認して、もう一度お試しください。';

  @override
  String get storePlutoniumRetry => '再試行';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionaryには永続的なアクセス権が含まれているため、定期購入は不要です。';

  @override
  String get userSettingsNavPrivacyDashboard => 'プライバシーダッシュボード';

  @override
  String get userSettingsNavAuthorizedApps => '承認済みアプリ';

  @override
  String get userSettingsNavBlockedUsers => 'ブロックしたユーザー';

  @override
  String get userSettingsNavLinkedDevices => 'リンク済みデバイス';

  @override
  String get userSettingsNavConnections => '接続';

  @override
  String get userSettingsNavLookAndFeel => '見た目';

  @override
  String get userSettingsNavAccessibility => 'アクセシビリティ';

  @override
  String get userSettingsNavChat => 'チャット';

  @override
  String get userSettingsNavAudioAndVideo => 'オーディオとビデオ';

  @override
  String get userSettingsNavShortcuts => 'ショートカット';

  @override
  String get audioAndVideoAudioSectionTitle => 'オーディオ';

  @override
  String get audioAndVideoAudioSectionDescription => 'マイク、スピーカー、音声処理を設定します。';

  @override
  String get audioAndVideoVideoSectionTitle => 'ビデオ';

  @override
  String get audioAndVideoVideoSectionDescription => 'カメラと画面共有の品質を設定します。';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => '通話中の確認';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      '音声通話やビデオ通話中に表示する確認メッセージを設定します。';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => '入力デバイス';

  @override
  String get audioAndVideoOutputDeviceLabel => '出力デバイス';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'デフォルト';

  @override
  String get audioAndVideoUseSpeakerLabel => 'スピーカーを使用';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'オフにすると、オーディオはイヤースピーカーまたは接続されたヘッドフォンから再生されます。';

  @override
  String get audioAndVideoInputVolumeLabel => '入力音量';

  @override
  String get audioAndVideoOutputVolumeLabel => '出力音量';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => '音声処理';

  @override
  String get audioAndVideoFocusedVoiceLabel => '音声にフォーカス';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'おすすめ。マイクの音声をクリアにして、聞き取りやすくします。';

  @override
  String get audioAndVideoDirectInputLabel => 'ダイレクト入力';

  @override
  String get audioAndVideoDirectInputDescription =>
      '音声を加工せずに送信します。外部のオーディオソフトウェアを使用している場合に最適です。';

  @override
  String get audioAndVideoCustomProfileLabel => 'カスタム';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'ノイズ抑制、エコーキャンセル、ゲインを自分で調整します。';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'ノイズ抑制';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'なし';

  @override
  String get audioAndVideoEchoCancellationLabel => 'エコーキャンセレーション';

  @override
  String get audioAndVideoAutomaticGainControlLabel => '自動音量調整';

  @override
  String get audioAndVideoAutoGainControlDescription =>
      'Evens out your mic volume so you are not too quiet.';

  @override
  String get audioAndVideoNoiseSuppressionGateLabel => 'Noise gate';

  @override
  String get audioAndVideoNoiseSuppressionNoneDescription =>
      'Keeps all background noise.';

  @override
  String get audioAndVideoNoiseSuppressionStandardDescription =>
      'Reduces steady sounds like fans.';

  @override
  String get audioAndVideoNoiseSuppressionGateDescription =>
      'Mutes your mic while you\'re quiet. Doesn\'t remove noise while you talk.';

  @override
  String get audioAndVideoNoiseSuppressionRnnoiseDescription =>
      'Recommended. Removes noise like typing and fans while you talk.';

  @override
  String audioAndVideoNoiseSuppressionFallback(
    String requested,
    String effective,
  ) {
    return '$requested could not start. Using $effective instead.';
  }

  @override
  String get audioAndVideoEchoCancellationDescription =>
      'Stops your speakers from looping back into your mic.';

  @override
  String get voiceAudioProcessingDirectInput =>
      'Audio processing (direct input, raw)';

  @override
  String get voiceAudioProcessingFocusedVoice =>
      'Audio processing (focused voice)';

  @override
  String get voiceAudioProcessingCustomEnhanced =>
      'Audio processing (custom, enhanced)';

  @override
  String get voiceAudioProcessingCustom => 'Audio processing (custom)';

  @override
  String get voiceAudioProcessingCustomNoSuppression =>
      'Audio processing (custom, no suppression)';

  @override
  String audioAndVideoExternalProcessorWarning(String processor) {
    return 'Looks like you\'re using $processor. Stacking this app\'s processing on top can cause pumping or distortion. Direct input passes your audio through untouched.';
  }

  @override
  String get audioAndVideoSwitchToDirectInput => 'Switch to direct input';

  @override
  String get audioAndVideoMicTestSectionTitle => 'マイクテスト';

  @override
  String get audioAndVideoMicTestStartLabel => 'マイクテストを開始';

  @override
  String get audioAndVideoMicTestStopLabel => 'マイクテストを停止';

  @override
  String get audioAndVideoCameraLabel => 'カメラ';

  @override
  String get audioAndVideoMirrorCameraLabel => 'カメラを反転';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'カメラの品質';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle => '画面共有の品質';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'フレームレート';

  @override
  String get audioAndVideoFrameRate15Label => '15 FPS';

  @override
  String get audioAndVideoFrameRate30Label => '30 FPS';

  @override
  String get audioAndVideoFrameRate60Label => '60 FPS';

  @override
  String get audioAndVideoFrameRate120Label => '120 FPS';

  @override
  String get audioAndVideoQuality1440pLabel => '1440p';

  @override
  String get audioAndVideoQualitySourceLabel => 'Source';

  @override
  String get audioAndVideoStreamingModeSectionTitle => 'Streaming mode';

  @override
  String get audioAndVideoStreamingModeGaming => 'Smooth game';

  @override
  String get audioAndVideoStreamingModeScreenShare => 'Sharp text';

  @override
  String get audioAndVideoStreamingModeCustom => 'Custom';

  @override
  String audioAndVideoStreamingModeGamingDescription(
    int frameRate,
    String resolution,
  ) {
    return 'Smooth $frameRate FPS at up to $resolution';
  }

  @override
  String audioAndVideoStreamingModeScreenShareDescription(
    String resolution,
    int frameRate,
  ) {
    return 'Sharp text at up to $resolution, $frameRate FPS';
  }

  @override
  String get audioAndVideoStreamingModeCustomDescription =>
      'Dial in your own numbers';

  @override
  String audioAndVideoScreenSharePresetOwned(String preset) {
    return 'Set by the $preset preset. Picking a value here switches to Custom.';
  }

  @override
  String audioAndVideoScreenShareSavedNeedsPremium(
    String savedResolution,
    int savedFrameRate,
    String premiumProductName,
    String resolution,
    int frameRate,
  ) {
    return 'Your saved $savedResolution at $savedFrameRate FPS needs $premiumProductName, so shares use $resolution at $frameRate FPS.';
  }

  @override
  String get audioAndVideoScreenShareGroupTitle => 'Screen share';

  @override
  String audioAndVideoScreenShareUpsellTitle(String premiumProductName) {
    return 'Unlock HD screen share with $premiumProductName';
  }

  @override
  String get audioAndVideoScreenShareUpsellDescription =>
      'Share your screen in high definition (1080p), quad HD (1440p), or native source resolution, at up to 60 FPS.';

  @override
  String get audioAndVideoScreenShareUpsellDescriptionMobile =>
      'Share your screen in 1080p in the app, and in quad HD (1440p) or native source resolution at up to 60 FPS in the desktop app.';

  @override
  String audioAndVideoGetPremium(String premiumProductName) {
    return 'Get $premiumProductName';
  }

  @override
  String get audioAndVideoAdvancedVideoSettingsLabel =>
      'Advanced video settings';

  @override
  String get audioAndVideoOpenAdvancedMediaSettings =>
      'Open advanced media settings';

  @override
  String audioAndVideoHighFrameRateRequiresPremium(String premiumProductName) {
    return 'Frame rates above 30 FPS require $premiumProductName';
  }

  @override
  String audioAndVideoInstanceScreenShareLimit(
    String resolution,
    int frameRate,
  ) {
    return 'This instance currently allows screen sharing up to $resolution at $frameRate FPS.';
  }

  @override
  String get audioAndVideoIosScreenShareLimit =>
      'Screen sharing on iOS is limited to 1080p.';

  @override
  String get audioAndVideoScreenShareBitrateLabel => 'Bitrate';

  @override
  String get audioAndVideoScreenShareBitrateDescription =>
      'With Automatic, the bitrate follows your resolution and frame rate. Higher values keep fast motion sharper and use more upload bandwidth.';

  @override
  String get audioAndVideoScreenShareBitrateAutomatic => 'Automatic';

  @override
  String audioAndVideoScreenShareBitrateMbps(String bitrate) {
    return '$bitrate Mbps';
  }

  @override
  String get audioAndVideoSkipHideOwnCameraConfirmLabel => 'カメラを非表示にする際に確認しない';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      '自分の画面共有を非表示にする際に確認しない';

  @override
  String get userSettingsNavNotifications => '通知';

  @override
  String get notificationsGeneralSectionTitle => '一般';

  @override
  String get notificationsEnableNotificationsLabel => '通知をオンにする';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'メッセージを受信したときに通知を受け取ります。デバイスの設定で$productNameの通知を許可する必要がある場合があります。チャンネルごと、コミュニティごとの設定については、コミュニティのメニューから通知設定を開いてください。';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel => 'デスクトップ通知をオンにする';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'OSの通知センターを使用します。チャンネルごと、コミュニティごとの設定は、コミュニティアイコンを右クリックして通知設定を開いてください。';

  @override
  String get notificationsPushInactiveTimeoutLabel => 'プッシュ通知までの非アクティブ時間';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productNameは、パソコンを使用中はモバイルデバイスにプッシュ通知を送信しません。デスクトップでどのくらい非アクティブな状態が続いたらプッシュ通知を受け取るかを選択してください。';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute分';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => 'メンション設定';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel => '返信メンション設定';

  @override
  String get notificationsMentionNoPreferenceName => '特に指定しない';

  @override
  String get notificationsMentionNoPreferenceDescription =>
      '@メンションのオンオフに関わらず、送信者の意図を尊重する';

  @override
  String get notificationsMentionPreferMentionName => '@メンションあり';

  @override
  String get notificationsMentionPreferMentionDescription =>
      '返信ではデフォルトであなたに@メンションが付き、送信者がオフにすると警告が表示されます';

  @override
  String get notificationsMentionPreferNoMentionName => '@メンションなし';

  @override
  String get notificationsMentionPreferNoMentionDescription =>
      '返信ではデフォルトで@メンションが付かず、送信者がオンにすると警告が表示されます';

  @override
  String get notificationsTtsSectionTitle => 'テキスト読み上げ通知';

  @override
  String get notificationsTtsEnableCommandLabel => '/tts 音声読み上げを有効にする';

  @override
  String get notificationsTtsEnableCommandDescription =>
      '/ttsでメッセージを読み上げます。この設定をオフにすると、コマンドは通常のテキストとして表示されます。';

  @override
  String get notificationsTtsAccessibilityLinkPrefix => '再生速度を調整する ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'アクセシビリティ';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle => 'メッセージ自動読み上げ';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      '/ttsコマンドで送信されたかどうかにかかわらず、受信したコンテンツを音声に変換します。';

  @override
  String get notificationsTtsModeAllChannelsName => 'すべてのチャンネル';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'どのチャンネルが開いていても、すべての受信メッセージを読み上げます。';

  @override
  String get notificationsTtsModeCurrentChannelName => 'アクティブなチャンネルのみ';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      '現在表示しているチャンネルのみを読み上げます。チャンネルを移動しても読み上げは継続されます。';

  @override
  String get notificationsTtsModeNeverName => '自動では読み上げない';

  @override
  String get notificationsTtsModeNeverDescription =>
      '誰かが手動で /tts を実行しない限り、読み上げません。';

  @override
  String get notificationsTtsModeAriaLabel => 'すべてのメッセージを読み上げる';

  @override
  String get notificationsSoundsSectionTitle => 'サウンド';

  @override
  String get notificationsMasterVolumeLabel => 'マスター音量';

  @override
  String get notificationsMasterVolumeDescription =>
      'すべてのサウンドエフェクトの音量を設定します。個別に設定したサウンドはこの設定を無視します。';

  @override
  String get notificationsResetToDefaultVolume => 'デフォルトの音量にリセット';

  @override
  String get notificationsDisableAllSoundsLabel => 'すべての通知音をオフにする';

  @override
  String get notificationsDisableAllSoundsDescription => '既存の通知サウンド設定は維持されます。';

  @override
  String get notificationsShowMoreSoundEffects => 'より多くのサウンドエフェクトを表示する';

  @override
  String get notificationsShowFewerSoundEffects => '表示するサウンドエフェクトを減らす';

  @override
  String get notificationsPreviewSound => 'サウンドをプレビュー';

  @override
  String get notificationsPerSoundVolumeTitle => 'サウンドごとの音量';

  @override
  String get notificationsPerSoundVolumeDescription =>
      '個別のサウンドにカスタム音量を設定できます。設定されていないサウンドはマスター音量に従います。';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return '有効なカスタム音量の上書き：$overrideCount件。';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'マスターに従う • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return '$labelをマスター音量にリセット';
  }

  @override
  String get notificationsResetAllOverrides => 'すべての上書きをリセット';

  @override
  String notificationsMuteSound(String label) {
    return '$labelをミュート';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return '$labelをミュート解除';
  }

  @override
  String get notificationsSoundMessage => 'コミュニティメッセージ通知';

  @override
  String get notificationsSoundDirectMessage => 'ダイレクトメッセージ通知';

  @override
  String get notificationsSoundSameChannelMessage => '現在のチャンネルのメッセージ通知';

  @override
  String get notificationsSoundMute => '音声ミュート';

  @override
  String get notificationsSoundUnmute => '音声ミュート解除';

  @override
  String get notificationsSoundDeaf => 'スピーカーミュート';

  @override
  String get notificationsSoundUndeaf => 'スピーカーミュート解除';

  @override
  String get notificationsSoundUserJoin => 'ユーザーがチャンネルに参加';

  @override
  String get notificationsSoundUserLeave => 'ユーザーがチャンネルを退出';

  @override
  String get notificationsSoundUserMove => 'ユーザーがチャンネルを移動しました';

  @override
  String get notificationsSoundViewerJoin => '視聴者が配信に参加';

  @override
  String get notificationsSoundViewerLeave => '視聴者が配信を退出';

  @override
  String get notificationsSoundVoiceDisconnect => '音声接続の切断';

  @override
  String get notificationsSoundIncomingRing => '着信';

  @override
  String get notificationsSoundCameraOn => 'カメラオン';

  @override
  String get notificationsSoundCameraOff => 'カメラオフ';

  @override
  String get notificationsSoundScreenShareStart => '画面共有を開始';

  @override
  String get notificationsSoundScreenShareStop => '画面共有を停止';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'プッシュ通知のタイムアウトを更新できませんでした。もう一度お試しください。';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'メンション設定の更新に失敗しました。もう一度お試しください。';

  @override
  String get notificationsPermissionDeniedTitle => '通知がブロックされています';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      '通知を有効にできませんでした。続行するには、通知の許可が必要です。';

  @override
  String get notificationsPushDeliveryProviderLabel => 'プッシュプロバイダー';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'ディストリビューター';

  @override
  String get notificationsPushDeliveryDistributorNone => '未選択';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle => 'ディストリビューターを選択';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'プッシュディストリビューターを変更';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'ゲートウェイ';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow this app to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Fluxer Pushリレー';

  @override
  String get notificationsPushDeliveryRelayInUse => '使用中';

  @override
  String get notificationsPushDeliveryRelayOff => 'オフ';

  @override
  String get notificationsPushDeliveryRelayNotUsed => '未使用';

  @override
  String get notificationsPushRelaySectionTitle => 'プッシュ通知リレー';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider は自社のサービス経由でしかプッシュ通知を配信しないため、このデバイスへの通知は Fluxer のリレーを経由します。';
  }

  @override
  String get notificationsPushRelayConsentLabel => 'Fluxer のプッシュリレーを使う';

  @override
  String get notificationsPushRelayConsentDescription =>
      'これをオフにすると、このデバイスのプッシュ登録が削除され、プッシュ通知を受け取らなくなります。';

  @override
  String get pushRelayConsentTitle => 'プッシュ通知リレー';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider は自社のサービス経由でしかプッシュ通知を配信しないため、このデバイスへの通知は Fluxer のリレーを経由します。';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'このデバイスでプッシュ通知を有効にするには、';

  @override
  String get pushRelayConsentNoticeLink => 'プッシュリレーのプライバシー通知';

  @override
  String get pushRelayConsentNoticeSuffix => 'に同意してください。同意はデバイスごとに一度だけで済みます。';

  @override
  String get pushRelayConsentAgree => '同意して続ける';

  @override
  String get pushRelayConsentDecline => '今はしない';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => '言語と時刻';

  @override
  String get languageAndTimeLanguageSectionTitle => 'インターフェース言語';

  @override
  String get languageAndTimeLanguageSectionDescription => 'アプリの表示に使用する言語を選択します';

  @override
  String get languageAndTimeTimeFormatSectionTitle => '時刻表示';

  @override
  String get languageAndTimeTimeFormatSectionDescription => 'アプリ全体での時刻表示形式を選択';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => '時刻表示形式の選択';

  @override
  String get languageAndTimeTimeFormatAuto => '自動';

  @override
  String get languageAndTimeTimeFormat12Hour => '12時間制';

  @override
  String get languageAndTimeTimeFormat24Hour => '24時間制';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'アプリ言語の時刻形式: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'システムの時刻形式: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat => '時刻形式にシステムのロケールを使用';

  @override
  String get languageAndTimeTimeFormatSyncFailed => '時刻フォーマットの更新に失敗しました';

  @override
  String get userSettingsNavDefaultApps => 'デフォルトのアプリ';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'ウェブブラウザ';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'リンクをタップしたときに開くブラウザを選択します。';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'アプリがインストールされているサイトの場合、リンクはそのアプリで最初に開かれます。';

  @override
  String get defaultAppsWebBrowserInApp => 'アプリ内ブラウザ';

  @override
  String get defaultAppsWebBrowserExternal => '外部ブラウザ';

  @override
  String get userSettingsNavAppIcon => 'アプリアイコン';

  @override
  String get appIconSectionTitle => 'アプリアイコン';

  @override
  String get appIconSectionDescription => 'ホーム画面に表示されるアイコンを選択します。';

  @override
  String get appIconSectionDescriptionAndroid =>
      'ホーム画面に表示されるアイコンを選択します。アイコンを変更するとアプリが再起動します。';

  @override
  String get appIconAndroidChangeTitle => 'アプリアイコンを変更しますか？';

  @override
  String appIconAndroidChangeDescription(String productName) {
    return '$productName will restart to apply the new home screen icon.';
  }

  @override
  String get appIconAndroidChangeConfirm => 'アイコンを変更';

  @override
  String get appIconOptionDefault => 'デフォルト';

  @override
  String get appIconOptionStarfield => 'スターフィールド';

  @override
  String get appIconOptionSweden => 'スウェーデン';

  @override
  String get appIconOptionGreyscale => 'グレースケール';

  @override
  String get appIconOptionRainbow => 'レインボー';

  @override
  String get appIconOptionWaves => 'ウェーブ';

  @override
  String get appIconOptionChromaticAberration => '色収差';

  @override
  String get appIconOptionDefaultBrutalist => 'ブルータリスト';

  @override
  String get appIconOptionGreyscaleBrutalist => 'グレースケール ブルータリスト';

  @override
  String get appIconUnsupported => 'このデバイスではアプリアイコンの変更はできません。';

  @override
  String get userSettingsNavAdvanced => '詳細設定';

  @override
  String get advancedPerformanceReportingTitle => 'パフォーマンスレポート';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Share crash and performance data to help fix bugs in this app. This is off by default.';

  @override
  String get advancedPerformanceReportingLabel => 'クラッシュおよびパフォーマンスレポートを送信する';

  @override
  String get advancedCrashReportingDescription =>
      'Reports go to the error tracker this build was set up with, even when you\'re signed in to another instance. They\'re linked to a random ID for this install and don\'t include your account ID, instance names or message content.';

  @override
  String get observabilityReportingConsentTitle => 'クラッシュの修正にご協力ください';

  @override
  String get observabilityReportingConsentSubtitle =>
      'The app closed unexpectedly. Sending a crash report helps us find and fix the problem faster.';

  @override
  String get observabilityReportingConsentBody =>
      'Reports include crash logs, errors, performance data, network request timings and the screens and taps that led up to a problem, linked to a random ID for this install. They never include message content, and they go only to the error tracker this build was set up with. You can turn this off at any time.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return '後で有効にするには、設定 → 詳細設定 → $reportingToggleを開いてください。';
  }

  @override
  String get observabilityReportingConsentAgree => 'クラッシュレポートを送信';

  @override
  String get observabilityReportingConsentDecline => '今後表示しない';

  @override
  String get observabilityReportingConsentNotNow => '今はしない';

  @override
  String get advancedSettingsConfigure => '設定';

  @override
  String get advancedSettingsCategoryPrivacy => 'プライバシー';

  @override
  String get advancedSettingsCategoryAppearance => '表示設定';

  @override
  String get advancedSettingsCategoryAccessibility => 'アクセシビリティ';

  @override
  String get advancedSettingsCategoryChat => 'チャット';

  @override
  String get advancedSettingsCategoryMedia => 'メディア';

  @override
  String get advancedSettingsCategoryVoice => '音声';

  @override
  String get advancedSettingsCategoryDeveloper => '開発者向け';

  @override
  String get advancedSettingEnableTextSelectionLabel => 'テキスト選択を有効にする';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'アプリ内のテキスト選択を許可する';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel => 'ビデオシークサムネイルを有効にする';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'ビデオをスクラブする際のサムネイルまたはライブフレーム';

  @override
  String get advancedSettingHapticFeedbackLabel => '触覚フィードバック';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'タップや操作時の振動フィードバックです。デバイス間で同期されません。';

  @override
  String get advancedSettingShowNekoLabel => 'ネコを表示';

  @override
  String get advancedSettingShowNekoDescription => 'カーソルを追いかける猫';

  @override
  String get advancedSettingShowNekoDescriptionTouch => 'チャット入力欄にネコを表示';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'スプラッシュズームアニメーション';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'スプラッシュ画面を終了するときにロゴを縮小表示します';

  @override
  String get advancedSettingSplashQuotesLabel => 'スプラッシュ画面の名言';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'スプラッシュ画面にランダムな名言を表示します。デバイス間では同期されません。';

  @override
  String get advancedSettingKeyboardHintsLabel => 'キーボードのヒント';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'ツールチップに表示されるキーボードショートカットのヒント';

  @override
  String get advancedSettingEnableFavoritesLabel => 'お気に入りを有効にする';

  @override
  String get advancedSettingEnableFavoritesDescription => 'アプリ全体で「お気に入り」を表示する';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel => 'ボイスチャンネル参加時の動作';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'コミュニティボイスへの参加時の確認またはダブルクリック';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'ボイスチャンネルへの参加にダブルクリックを必須にする';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'ボイスチャンネル参加時に確認する';

  @override
  String get advancedSettingAutoSendGifsLabel => '選択時にGIFを自動送信';

  @override
  String get advancedSettingAutoSendGifsDescription => 'GIFピッカーから確認なしで自動送信';

  @override
  String get advancedSettingSaveGifFavoritesLabel => 'GIFのお気に入りを保存済みメディアとして保存';

  @override
  String get advancedSettingSaveGifFavoritesDescription => 'お気に入りのGIFの保存方法を選択';

  @override
  String get advancedSettingMediaButtonsLabel => 'メディアボタン';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'メディア添付ファイルと埋め込みに表示されるボタンやインジケーターをカスタマイズします';

  @override
  String get advancedSettingPreuploadAttachmentsLabel => '送信前に添付ファイルをアップロード';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'メッセージ入力欄に添付ファイルが追加され次第、アップロードを開始します';

  @override
  String get advancedSettingStripTrackingLabel => 'URLからトラッキングパラメーターを削除';

  @override
  String get advancedSettingStripTrackingDescription =>
      '送信するメッセージ内のURLからトラッキングパラメーターを自動的に削除';

  @override
  String get advancedSettingTrustAllLinksLabel => 'すべての外部リンクを信頼する';

  @override
  String get advancedSettingSearchEnginesLabel => '検索エンジン';

  @override
  String get advancedSettingSearchEnginesDescription =>
      '選択したテキストから使用する検索エンジンを設定します';

  @override
  String get advancedSettingTranslatorsLabel => '翻訳ツール';

  @override
  String get advancedSettingTranslatorsDescription =>
      '選択したテキストから使用する翻訳プロバイダーを設定します';

  @override
  String get advancedSettingReverseImageSearchLabel => '画像検索';

  @override
  String get advancedSettingReverseImageSearchDescription => '画像検索プロバイダー';

  @override
  String get advancedSettingMessageActionBarLabel => 'メッセージアクションバー';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'メッセージにカーソルを合わせたときに表示されるアクションバーをカスタマイズ';

  @override
  String get advancedSettingExpressionAutocompleteLabel => 'エクスプレッションの入力候補';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'メッセージ入力欄でコロンを入力すると、何が表示されるかを選択します';

  @override
  String get advancedSettingInputButtonsLabel => 'メッセージ入力ボタン';

  @override
  String get advancedSettingInputButtonsDescription => 'メッセージ入力欄に表示するボタンを選択します';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'メッセージ送信時に一番下までスクロールする';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'メッセージ送信後にチャットがどのように進むかを選択します';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel => '「すべて既読にする」の確認をスキップ';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      '受信箱の未読チャンネルをすべて、確認なしですぐに既読にする';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'ミュート中のチャンネルをデフォルトで非表示にする';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'ミュートしたチャンネルをコミュニティのサイドバーに表示しない';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'GIFインジケーターを表示';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      '添付ファイルの有効期限インジケーターを表示';

  @override
  String get advancedSettingShowMediaDeleteLabel => '削除ボタンを表示';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'ダウンロードボタンを表示';

  @override
  String get advancedSettingShowMediaFavoriteLabel => 'お気に入りボタンを表示';

  @override
  String get advancedSettingShowSuppressEmbedsLabel => '埋め込みを非表示にするボタンを表示';

  @override
  String get advancedSettingShowMessageActionBarLabel => 'メッセージアクションバーを表示';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel => 'その他ボタンのみ表示';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'クイックリアクションを表示';

  @override
  String get advancedSettingEnableShiftToExpandLabel => 'Shiftキーで展開';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'エクスプレッションの入力候補にデフォルトの絵文字を表示';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'エクスプレッションの入力候補にカスタム絵文字を表示';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'エクスプレッションの入力候補にスタンプを表示';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'エクスプレッションの入力候補に保存済みメディアを表示';

  @override
  String get advancedSettingShowGifsButtonLabel => 'GIFボタンを表示';

  @override
  String get advancedSettingShowMediaButtonLabel => 'メディアボタンを表示';

  @override
  String get advancedSettingShowStickersButtonLabel => 'スタンプボタンを表示';

  @override
  String get advancedSettingShowEmojiButtonLabel => '絵文字ボタンを表示';

  @override
  String get advancedSettingShowSendButtonLabel => '送信ボタンを表示';

  @override
  String get advancedSettingNewDeviceAlertsLabel => '新しいデバイスの通知を表示';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      '新しいオーディオデバイスの接続時に通知する';

  @override
  String get advancedSettingConnectionVolumeControlsLabel => '接続音量コントロール';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'デバイスごとの参加者の音量スライダーを音声メニューに表示';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel => '画面共有プレビューの動作';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'プレビュー、ポップアウト、ストリームサムネイルの動作';

  @override
  String get advancedSettingScreenShareCodecLabel => '画面共有コーデック';

  @override
  String get advancedSettingScreenShareCodecDescription => '画面共有のビデオコーデック';

  @override
  String get advancedSettingScreenShareCodecAuto => '自動（推奨）';

  @override
  String get advancedSettingScreenShareCodecAv1 => 'AV1';

  @override
  String get advancedSettingScreenShareCodecH265 => 'H.265';

  @override
  String get advancedSettingScreenShareCodecVp9 => 'VP9';

  @override
  String get advancedSettingScreenShareCodecH264 => 'H.264';

  @override
  String get advancedSettingScreenShareCodecVp8 => 'VP8';

  @override
  String get advancedSettingPauseScreenSharePreviewLabel =>
      'バックグラウンドで画面共有プレビューを一時停止する';

  @override
  String get advancedSettingHideStreamPreviewLabel => 'ストリームプレビューのサムネイルを非表示にする';

  @override
  String get advancedSettingDeveloperModeLabel => '開発者モードを有効にする';

  @override
  String get advancedSettingDeveloperModeDescription => '開発者モードを有効にする';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'デフォルトの検索エンジン';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      '選択したテキストを検索する際に、デフォルトで使用する検索エンジンを選択します。';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel => '内蔵検索エンジン';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      '内蔵の検索エンジンを有効または無効にします。有効にしたエンジンは、テキストを選択したときにメッセージのコンテキストメニューに表示されます。';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'カスタム検索エンジン';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'カスタムURLパターンで独自の検索エンジンを追加します。検索テキストのプレースホルダーとして「$query」を使用してください。';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => '検索エンジンを追加';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      '以下の検索エンジンを1つ以上有効にしてください。';

  @override
  String get advancedSettingRemoveSearchEngineLabel => '検索エンジンを削除';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'デフォルトの翻訳ツール';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      '選択したテキストを翻訳する際に、デフォルトで使用する翻訳ツールを選択します。';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => '内蔵翻訳ツール';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      '内蔵の翻訳ツールを有効または無効にします。有効にした翻訳ツールは、テキストを選択したときにメッセージのコンテキストメニューに表示されます。';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'カスタム翻訳ツール';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'カスタムURLパターンで独自の翻訳者を追加します。「$query」を翻訳対象のプレースホルダーとして使用します。';
  }

  @override
  String get advancedSettingAddTranslatorLabel => '翻訳ツールを追加';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      '以下の翻訳ツールを1つ以上有効にしてください。';

  @override
  String get advancedSettingRemoveTranslatorLabel => '翻訳ツールを削除';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel => 'デフォルトの画像検索';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      '画像を検索する際に、どの画像検索サービスをデフォルトで使用するかを選択します。';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel => '内蔵の画像検索';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      '内蔵の画像逆検索プロバイダーを有効または無効にします。有効にしたプロバイダーは画像のオプションに表示されます。';

  @override
  String get advancedSettingCustomReverseImageSearchLabel => 'カスタム画像検索';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'カスタムURLパターンで独自の画像検索プロバイダーを追加します。画像URLのプレースホルダーとして「$url」を使用してください。';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel => '画像検索を追加';

  @override
  String searchProviderSearchWith(String engine) {
    return '$engineで検索';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return '$engineで翻訳';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      '以下の画像検索プロバイダーを1つ以上有効にしてください。';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel => '画像検索を削除';

  @override
  String get advancedSettingAddSearchEngineTitle => '検索エンジンを追加';

  @override
  String get advancedSettingEditSearchEngineTitle => '検索エンジンを編集';

  @override
  String get advancedSettingAddTranslatorTitle => '翻訳プロバイダーを追加';

  @override
  String get advancedSettingEditTranslatorTitle => '翻訳プロバイダーを編集';

  @override
  String get advancedSettingAddReverseImageSearchTitle => '画像検索エンジンを追加';

  @override
  String get advancedSettingEditReverseImageSearchTitle => '画像検索エンジンを編集';

  @override
  String get advancedSettingSearchProviderNameLabel => '名前';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URLパターン';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder => 'マイ検索エンジン';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder => 'マイ翻訳ツール';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder => 'マイ画像検索';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return '\'$query を検索テキストとして使用します。\'';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return '「$query」と入力して検索';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return '画像のURLは「$url」を入力してください。';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => '名前は必須です。';

  @override
  String get advancedSettingSearchProviderUrlRequired => 'URLパターンは必須です。';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URLパターンには「$query」を含める必要があります。';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URLパターンには「$url」を含める必要があります。';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'URLパターンは有効なURLである必要があります。';

  @override
  String get advancedSettingAddSearchProviderAction => '追加';

  @override
  String get advancedSettingEditSearchProviderAction => '編集';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => '削除';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return '$engineName を削除してもよろしいですか？';
  }

  @override
  String get userSettingsNavApplications => 'アプリ';

  @override
  String get userSettingsNavAppLogs => 'アプリログ';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy => 'Fluxerアプリのプライバシーポリシー';

  @override
  String get userSettingsTitle => '設定';

  @override
  String get userSettingsCopyAppInfo => 'アプリ情報をコピー';

  @override
  String get userSettingsNavDeveloperTools => '開発者ツール';

  @override
  String get userSettingsNavLimitsConfig => '制限設定';

  @override
  String get userSettingsNavFeatureFlags => '機能フラグ';

  @override
  String get userSettingsNavHelp => 'ヘルプとサポート';

  @override
  String get userSettingsNavWhatsNew => '新機能';

  @override
  String get userSettingsJoinFluxerLabs => 'Fluxer Labsに参加する';

  @override
  String get userSettingsGiveFeedback => 'フィードバックを送る';

  @override
  String get userSettingsNavAppLicenses => 'アプリのライセンス';

  @override
  String get userSettingsAppLicensesDescription =>
      'このアプリではオープンソースソフトウェアを使用しています。このアプリはFlutterで構築されています。';

  @override
  String get userSettingsAppLicensesLoadError => 'アプリのライセンスを読み込めませんでした。';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countライセンス',
      one: '$countライセンス',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'ログアウト';

  @override
  String get userSettingsLogOutConfirmTitle => 'サインアウトしますか？';

  @override
  String get userSettingsLogOutConfirmDescription => 'いつでもサインインし直せます。';

  @override
  String get quickSwitcherTabSearch => '検索';

  @override
  String get quickSwitcherTabFriends => '友達';

  @override
  String get quickSwitcherSearchPlaceholder => 'チャンネル、ユーザー、コミュニティを検索';

  @override
  String get quickSwitcherSearchFriends => '友達を検索';

  @override
  String get quickSwitcherNoMatchesFound => '一致する項目はありません';

  @override
  String get quickSwitcherEmptyHint =>
      '別の名前を試すか、@ / # / ! / * のプレフィックスを使って結果を絞り込んでください。';

  @override
  String get quickSwitcherTitle => 'Quick switcher';

  @override
  String quickSwitcherFooterPrefixHint(
    String peoplePrefix,
    String textChannelPrefix,
    String voiceChannelPrefix,
    String communityPrefix,
  ) {
    return 'Start searches with $peoplePrefix $textChannelPrefix $voiceChannelPrefix $communityPrefix to narrow down results.';
  }

  @override
  String get discoverySidebarApps => 'Apps';

  @override
  String get discoverySidebarThemes => 'Themes';

  @override
  String get discoverySidebarComingSoon => 'Coming soon';

  @override
  String discoverySidebarComingSoonItem(String itemLabel) {
    return '$itemLabel, coming soon';
  }

  @override
  String get quickSwitcherSectionPeople => 'ユーザー';

  @override
  String get quickSwitcherSectionGroupMessages => 'グループメッセージ';

  @override
  String get quickSwitcherSectionTextChannels => 'テキストチャンネル';

  @override
  String get quickSwitcherSectionThreads => 'スレッド';

  @override
  String get quickSwitcherSectionVoiceChannels => 'ボイスチャンネル';

  @override
  String get quickSwitcherSectionCommunities => 'コミュニティ';

  @override
  String get quickSwitcherSectionSettings => '設定';

  @override
  String get quickSwitcherHomeLabel => 'ホーム';

  @override
  String get quickSwitcherDirectMessagesLabel => 'ダイレクトメッセージ';

  @override
  String get quickSwitcherFavoritesLabel => 'お気に入り';

  @override
  String get quickSwitcherUserSettingsLabel => 'ユーザー設定';

  @override
  String get quickSwitcherNotificationsLabel => '通知';

  @override
  String get quickSwitcherBookmarksLabel => 'ブックマーク';

  @override
  String get savedMessagesEmptyTitle => 'ブックマークなし';

  @override
  String get savedMessagesEmptyBody => 'メッセージをブックマークして後で見返しましょう。';

  @override
  String get savedMessagesEndBody => 'これ以上表示するものはありません。';

  @override
  String get savedMessagesRemoveTooltip => 'ブックマークを削除';

  @override
  String get savedMessagesAddedToast => 'ブックマークに追加しました';

  @override
  String get savedMessagesRemovedToast => 'ブックマークから削除しました';

  @override
  String get quickSwitcherMentionsLabel => 'メンション';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'まだ友達がいません';

  @override
  String get quickSwitcherFriendsEmptyHint => '友達を追加して始めましょう。';

  @override
  String get quickSwitcherFriendsNoMatchTitle => '検索条件に一致する友達はいません';

  @override
  String get quickSwitcherFriendsNoMatchHint => '別の名前を試してください。';

  @override
  String get quickSwitcherSearchAliasUser => 'ユーザー';

  @override
  String get quickSwitcherSearchAliasYou => '自分';

  @override
  String get quickSwitcherSearchAliasDm => 'DM';

  @override
  String get quickSwitcherSearchAliasDms => 'DM';

  @override
  String get quickSwitcherSearchAliasMessages => 'メッセージ';

  @override
  String get quickSwitcherSearchAliasFav => 'お気に入り';

  @override
  String get quickSwitcherSearchAliasStarred => 'スター付き';

  @override
  String get quickSwitcherSearchAliasInbox => '受信箱';

  @override
  String get quickSwitcherSearchAliasSaved => '保存済み';

  @override
  String get uiClose => '閉じる';

  @override
  String get chatJumpToBottom => '一番下へ移動';

  @override
  String get chatUnreadDividerNew => '新着';

  @override
  String get uiConfirm => '確認';

  @override
  String get uiUnderstood => '了解';

  @override
  String get uiLoading => '読み込み中';

  @override
  String get uiSearch => '検索';

  @override
  String get uiStartCall => '通話を開始';

  @override
  String get uiStartVideoCall => 'ビデオ通話を開始';

  @override
  String get uiPlay => '再生';

  @override
  String get uiPause => '一時停止';

  @override
  String get uiDownload => 'ダウンロード';

  @override
  String get uiMoreActions => 'その他の操作';

  @override
  String get uiUnsavedChanges => '未保存の変更';

  @override
  String get uiReset => 'リセット';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'カラーピッカーを開く';

  @override
  String get uiSelectPlaceholder => '選択';

  @override
  String get uiSearchPlaceholder => '検索';

  @override
  String get uiNoOptionsFound => 'オプションが見つかりません';

  @override
  String get uiDismissNotification => '通知を閉じる';

  @override
  String get uiColorPickerTitle => 'カラーピッカー';

  @override
  String get mentionConfirmTitle => '全員にメンションしますか？';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return '$count人のメンバーに通知されます。続行しますか？';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return '$count人のオンラインメンバーに通知されます。続行しますか？';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return '$count人のメンバーに$roleNameロールを通知します。続行しますか？';
  }

  @override
  String get mentionConfirmButton => 'メンション';

  @override
  String get composerEmojiUnavailable => 'この絵文字はここでは使用できません。';

  @override
  String get instanceUrlLabel => 'インスタンスURL';

  @override
  String get instanceUrlPlaceholder => 'chat.example.org';

  @override
  String get instanceUrlHelper =>
      'Enter the exact address of the instance you want to use, such as chat.example.org or 203.0.113.5:8443.';

  @override
  String get resetToDefaultInstance => 'Reset to default instance';

  @override
  String get instanceConnect => '接続';

  @override
  String get instanceConnecting => '接続中…';

  @override
  String get instanceConnectFailed => 'インスタンスに接続できませんでした';

  @override
  String instanceConnectFailedDomain(String domain) {
    return '$domain に接続できませんでした。もう一度お試しください。';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'このインスタンスの設定を読み取れませんでした。アドレスを確認して、もう一度お試しください。';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'This instance is out of date for this app. Ask whoever runs $domain to update its server.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain runs a newer server version than this app supports. Update the app, then try again.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain doesn\'t use a secure connection (https). The app connects over http only to instances on your local network.';
  }

  @override
  String instanceOfficialFluxerUnsupported(String domain) {
    return '$domain is the official Fluxer service. This Party app connects only to Party servers. Use the Fluxer app for $domain, or enter a Party server address.';
  }

  @override
  String get instanceCompatibilityTitle => 'このインスタンスは使用できません';

  @override
  String get instanceCompatibilityRetry => '再試行';

  @override
  String get instanceCompatibilityUpdateApp => 'アプリを更新';

  @override
  String get instanceCompatibilityStatusPagePrompt => '最新情報はステータスページをご確認ください。';

  @override
  String get instanceCompatibilityStatusPageLink => 'ステータスページ';

  @override
  String get recentInstances => '最近使ったインスタンス';

  @override
  String removeRecentInstance(String domain) {
    return '$domain を最近使ったインスタンスから削除';
  }

  @override
  String get instanceSheetTitle => 'インスタンスに接続';

  @override
  String get changeInstance => '変更';

  @override
  String get instanceConnectionRequired => 'サインインするにはインスタンスに接続してください';

  @override
  String get guildNavbarDirectMessages => 'ダイレクトメッセージ';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'コミュニティを探す';

  @override
  String get discoveryExplore => '探索';

  @override
  String get discoveryExplorePublicCommunities => '公開コミュニティを探す';

  @override
  String get discoveryListingSubheading =>
      'ここにコミュニティを掲載したいですか？ コミュニティの設定 > 探索で要件を確認し、申請してください。';

  @override
  String get discoverySearchCommunities => 'コミュニティを検索';

  @override
  String get discoveryFilterByLanguage => '言語で絞り込む';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'すべての言語';

  @override
  String get discoveryAllCategories => 'すべて';

  @override
  String get discoveryCategoryGaming => 'ゲーム';

  @override
  String get discoveryCategoryMusic => '音楽';

  @override
  String get discoveryCategoryEntertainment => 'エンターテインメント';

  @override
  String get discoveryCategoryEducation => '教育';

  @override
  String get discoveryCategoryScienceAndTechnology => '科学・テクノロジー';

  @override
  String get discoveryCategoryContentCreator => 'コンテンツクリエイター';

  @override
  String get discoveryCategoryAnimeAndManga => 'アニメ・漫画';

  @override
  String get discoveryCategoryMoviesAndTv => '映画・テレビ';

  @override
  String get discoveryCategoryOther => 'その他';

  @override
  String get discoveryNoCommunitiesMatch => '一致するコミュニティはありません。';

  @override
  String get discoveryJoinCommunity => 'コミュニティに参加';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => '参加済み';

  @override
  String discoveryOnlineCount(String count) {
    return '$count 人オンライン';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'メンバー $countString 人',
      one: 'メンバー $countString 人',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => '説明はありません。';

  @override
  String get discoveryCommunities => 'コミュニティ';

  @override
  String get discoveryJoinErrorGenericTitle => 'このコミュニティに参加できませんでした';

  @override
  String get discoveryJoinErrorGenericMessage =>
      '問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get discoveryJoinErrorFullTitle => 'このコミュニティは満員です';

  @override
  String get discoveryJoinErrorFullMessage =>
      'このコミュニティはメンバー数の上限に達しているため、現在参加できません。';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => 'コミュニティ数の上限に達しました';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      '参加できるコミュニティ数の上限に達しました。いずれかのコミュニティを抜けてから、もう一度お試しください。';

  @override
  String get discoveryJoinErrorBannedTitle => 'このコミュニティには参加できません';

  @override
  String get discoveryJoinErrorBannedMessage => 'このコミュニティからBANされました。';

  @override
  String get discoveryJoinErrorNotAvailableTitle => 'このコミュニティは利用できません';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'このコミュニティは「探索」の掲載から外れたか、新規参加を停止した可能性があります。ページを更新すると、表示されなくなります。';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'ペースが速すぎます';

  @override
  String get discoveryJoinErrorRateLimitMessage => 'しばらく待ってからもう一度お試しください。';

  @override
  String get guildNavbarAddCommunity => 'コミュニティを追加';

  @override
  String get guildNavbarHelp => 'ヘルプ';

  @override
  String get scrollIndicatorNew => '新規';

  @override
  String get scrollIndicatorNewMessages => '新着メッセージ';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return '$folderNameを折りたたむ';
  }

  @override
  String get guildNavbarGuildSelected => '選択中';

  @override
  String get guildNavbarGuildUnread => '未読';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のメンション',
      one: 'メンション$count件',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'ミュート中';

  @override
  String get authShowPassword => 'パスワードを表示';

  @override
  String get authHidePassword => 'パスワードを非表示';

  @override
  String get authCheckStillWorking => '確認中です…';

  @override
  String get authVerificationFailed => '認証を完了できませんでした。もう一度お試しください。';

  @override
  String get chatLoadingMessages => 'メッセージを読み込み中';

  @override
  String get friendsMessageFriend => 'メッセージ';

  @override
  String get friendsFriendActions => '友達のアクション';

  @override
  String get friendsAcceptRequest => '友達リクエストを承認';

  @override
  String get friendsDeclineRequest => '友達リクエストを拒否';

  @override
  String get friendsCancelRequest => '友達リクエストをキャンセル';

  @override
  String get friendsOpenInbox => '受信箱';

  @override
  String get friendsPageTitle => '友達';

  @override
  String get friendsActiveNowTitle => 'オンライン中';

  @override
  String get friendsActiveNowEmptyTitle => '今は静かです…';

  @override
  String get friendsActiveNowEmptyBody => '友達がボイスチャンネルでアクティブになると、ここに表示されます。';

  @override
  String get friendsTabOnline => 'オンライン';

  @override
  String get friendsTabAll => 'すべて';

  @override
  String get friendsTabPending => '保留中';

  @override
  String get friendsTabBlocked => 'ブロック中';

  @override
  String get friendsSearchOnline => 'オンラインの友達を検索';

  @override
  String get friendsSearchAll => '友達を検索';

  @override
  String get friendsSearchPending => '保留中のリクエストを検索';

  @override
  String get friendsSearchBlocked => 'ブロックしたユーザーを検索';

  @override
  String get friendsEmptySearchTitle => '検索条件に一致する友達はいません';

  @override
  String get friendsEmptySearchBody => '別の名前を試すか、スペルを確認してください。';

  @override
  String get friendsEmptyOnlineTitle => 'オンラインの友達はいません';

  @override
  String get friendsEmptyOnlineBody => 'オンラインになるとここに表示されます。';

  @override
  String get friendsEmptyAllTitle => 'まだ友達がいません';

  @override
  String get friendsEmptyAllBody => 'もっと友達を増やしましょう。';

  @override
  String get friendsEmptyPendingTitle => '保留中のリクエストはありません';

  @override
  String get friendsEmptyPendingBody => '保留中の友達リクエストがここに表示されます。';

  @override
  String get friendsEmptyBlockedBody => 'まだ誰もブロックしていません。';

  @override
  String get friendsOutgoingStatus => '送信済みの友達リクエスト';

  @override
  String get friendsBlockedStatus => 'ブロック中';

  @override
  String get profileRemoveFriend => '友達から削除';

  @override
  String get profileUnblockUser => 'ブロック解除';

  @override
  String get profileAcceptFriendRequest => '友達リクエストを承認';

  @override
  String get profileCancelFriendRequest => '友達リクエストをキャンセル';

  @override
  String get profileSendFriendRequest => '友達に追加';

  @override
  String get accountOverflowMenu => 'アカウントオプション';

  @override
  String get navHome => 'ホーム';

  @override
  String get navNotifications => '通知';

  @override
  String get navYou => '自分';

  @override
  String get guildFolderSettingsTitle => 'フォルダー設定';

  @override
  String get guildFolderNameLabel => 'フォルダー名';

  @override
  String get guildFolderColorLabel => 'フォルダーの色';

  @override
  String get guildFolderShowIconWhenCollapsed => '折りたたみ時にアイコンを表示';

  @override
  String get guildFolderIconLabel => 'フォルダーアイコン';

  @override
  String get guildFolderDelete => 'フォルダーを削除';

  @override
  String get guildFolderIconFolder => 'フォルダー';

  @override
  String get guildFolderIconStar => 'スター';

  @override
  String get guildFolderIconHeart => 'ハート';

  @override
  String get guildFolderIconBookmark => 'ブックマーク';

  @override
  String get guildFolderIconGameController => 'ゲームコントローラー';

  @override
  String get guildFolderIconShield => 'シールド';

  @override
  String get guildFolderIconMusicNote => '音符';

  @override
  String get guildFolderMarkAsRead => 'フォルダーを既読にする';

  @override
  String get guildBulkMuteCommunities => 'コミュニティをミュート';

  @override
  String get guildBulkUnmuteCommunities => 'コミュニティのミュートを解除';

  @override
  String get guildBulkCommunityNotificationSettings => 'コミュニティの通知設定';

  @override
  String get guildBulkCommunityPrivacySettings => 'コミュニティのプライバシー設定';

  @override
  String get guildBulkAllowEveryoneAndHere => '@everyone と @here を許可する';

  @override
  String get guildBulkAllowRoleMentions => 'ロールメンションを許可';

  @override
  String get guildBulkEnableMobilePush => 'モバイルプッシュ通知をオンにする';

  @override
  String get guildBulkDisableMobilePush => 'モバイルプッシュ通知をオフにする';

  @override
  String get guildBulkAllowDirectMessages => 'ダイレクトメッセージを許可';

  @override
  String get guildBulkBlockDirectMessages => 'ダイレクトメッセージをブロック';

  @override
  String get guildBulkAllowBotDirectMessages => 'ボットからのダイレクトメッセージを許可';

  @override
  String get guildBulkBlockBotDirectMessages => 'ボットからのダイレクトメッセージをブロック';

  @override
  String get guildNavbarGroupDm => 'グループDM';

  @override
  String get guildNavbarCreateChannel => 'チャンネルを作成';

  @override
  String get guildNavbarChannelType => 'チャンネルの種類';

  @override
  String get guildNavbarTextChannel => 'テキストチャンネル';

  @override
  String get guildNavbarTextChannelDescription => 'メッセージ、画像、GIF、絵文字を送信';

  @override
  String get guildNavbarVoiceChannel => 'ボイスチャンネル';

  @override
  String get guildNavbarVoiceChannelDescription => 'ボイス、ビデオ、画面共有で一緒に過ごす';

  @override
  String get guildNavbarLinkChannel => 'リンクチャンネル';

  @override
  String get guildNavbarLinkChannelDescription => '外部ウェブサイトやリソースへのクイックアクセス';

  @override
  String get guildNavbarNameLabel => '名前';

  @override
  String get guildNavbarNewChannelHint => '新しいチャンネル';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'チャンネルの種類を選択';

  @override
  String get guildNavbarPrivateChannel => 'プライベートチャンネル';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'このチャンネルは、選択されたメンバーとロールのみが閲覧できます。';

  @override
  String get guildNavbarAddMembersOrRoles => 'メンバーまたはロールを追加';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'メンバーまたはロールを検索';

  @override
  String get guildNavbarCreateCategory => 'カテゴリを作成';

  @override
  String get guildNavbarNewCategoryHint => '新しいカテゴリ';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return '$communityNameに友達を招待';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return '招待された受信者は#$channelNameに移動します';
  }

  @override
  String get guildNavbarSearchFriends => '友達を検索';

  @override
  String get guildNavbarNoFriendsYet => 'まだ友達がいません';

  @override
  String get guildNavbarNoResults => '結果なし';

  @override
  String get guildNavbarInviteLinkPrompt => 'または、友達に招待リンクを送信してください:';

  @override
  String get guildNavbarInviteLink => '招待リンク';

  @override
  String get guildNavbarCopy => 'コピー';

  @override
  String get guildNavbarCopied => 'コピーしました！';

  @override
  String get guildNavbarInviteExpiresSevenDays => '招待リンクは7日で期限切れになります。';

  @override
  String get guildNavbarInviteNeverExpires => 'この招待リンクには有効期限がありません。';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return '招待リンクは$durationで期限切れになります。';
  }

  @override
  String get guildNavbarEditInviteLink => '招待リンクを編集';

  @override
  String get guildNavbarInviteLinkSettings => '招待リンク設定';

  @override
  String get guildNavbarExpireAfter => '有効期限';

  @override
  String get guildNavbarMaxUses => '利用上限回数';

  @override
  String get guildNavbarGrantTemporaryMembership => '一時的なメンバーシップを付与';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'ロールが割り当てられていない限り、メンバーはオフラインになると削除されます';

  @override
  String get guildNavbarCreateNewLink => '新しいリンクを作成';

  @override
  String get guildNavbarSent => '送信済み';

  @override
  String get guildNavbarInvite => '招待';

  @override
  String get guildNavbarLeaveCommunityTitle => 'コミュニティを脱退';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'このコミュニティを退会してもよろしいですか？メッセージは一切表示されなくなります。';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'コミュニティを脱退';

  @override
  String get guildNavbarDeleteMyMessagesTitle => 'このコミュニティの自分のメッセージを削除しますか？';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'すべてのチャンネルで、あなたがここに送信したすべてのメッセージを完全に削除します。元に戻すことはできません。';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => '自分のメッセージを削除';

  @override
  String get guildNavbarDeletedYourMessages => 'あなたのメッセージを削除しました';

  @override
  String get guildNavbarCouldNotDeleteYourMessages => 'メッセージを削除できませんでした';

  @override
  String get guildNavbarRemoveOverride => '上書きを削除';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return '$formattedDateまでミュート中';
  }

  @override
  String get channelMutedHint => 'ミュート中';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return '$productNameスタッフのみアクセス可能';
  }

  @override
  String get guildNavbarInvitesPaused => 'このコミュニティでは現在、招待が一時停止されています';

  @override
  String get guildNavbarInvitesPausedRaid => 'レイドの疑いがあるため、招待が一時停止されています';

  @override
  String get guildNavbarDurationNever => '無期限';

  @override
  String get guildNavbarDuration30Minutes => '30分';

  @override
  String get guildNavbarDuration1Hour => '1時間';

  @override
  String get guildNavbarDuration6Hours => '6時間';

  @override
  String get guildNavbarDuration12Hours => '12時間';

  @override
  String get guildNavbarDuration1Day => '1日';

  @override
  String get guildNavbarDuration7Days => '7日間';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count秒';
  }

  @override
  String get guildNavbarNever => 'しない';

  @override
  String get guildNavbarNoLimit => '制限なし';

  @override
  String get guildNavbarOneUse => '1回使用';

  @override
  String guildNavbarUses(int count) {
    return '$count回';
  }

  @override
  String get guildMenuMarkAsRead => '既読にする';

  @override
  String get guildMenuInviteMembers => 'メンバーを招待';

  @override
  String get guildMenuCommunitySettings => 'コミュニティ設定';

  @override
  String get guildMenuEditCommunityProfile => 'コミュニティプロフィールを編集';

  @override
  String get guildMenuUnmuteCommunity => 'コミュニティのミュートを解除';

  @override
  String get guildMenuMuteCommunity => 'コミュニティをミュート';

  @override
  String get guildMenuHideMutedChannels => 'ミュート中のチャンネルを非表示';

  @override
  String get guildMenuDebugCommunity => 'コミュニティをデバッグ';

  @override
  String get guildMenuCopyCommunityId => 'コミュニティIDをコピー';

  @override
  String get guildMenuReportCommunity => 'コミュニティを報告';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return '$formattedTimeまで';
  }

  @override
  String get guildMenuSettingsGeneral => '一般';

  @override
  String get guildMenuSettingsRoles => 'ロールと権限';

  @override
  String get guildMenuSettingsEmoji => '絵文字';

  @override
  String get guildMenuSettingsStickers => 'スタンプ';

  @override
  String get guildMenuSettingsSafetyModeration => '安全性とモデレーション';

  @override
  String get guildMenuSettingsActivityLog => 'アクティビティログ';

  @override
  String get guildMenuSettingsWebhooks => 'ウェブフック';

  @override
  String get guildMenuSettingsDiscovery => '探索';

  @override
  String get guildMenuSettingsMembers => 'メンバー';

  @override
  String get guildMenuSettingsInviteLinks => '招待';

  @override
  String get guildMenuSettingsBans => 'BAN';

  @override
  String get guildMenuSettingsChannels => 'チャンネル';

  @override
  String get guildSettingsNoPermission => 'この設定タブを表示する権限がありません。';

  @override
  String get guildSettingsOverviewIconTitle => 'アイコン';

  @override
  String get guildSettingsOverviewBannerTitle => 'バナー';

  @override
  String get guildSettingsOverviewNameTitle => '名前';

  @override
  String get guildSettingsOverviewNameHint => '私の素敵なコミュニティ';

  @override
  String get guildSettingsCreateRole => 'ロールを作成';

  @override
  String get guildSettingsRolesListTitle => 'ロール';

  @override
  String get guildSettingsRolesNewRole => '新しいロール';

  @override
  String get guildSettingsRolesDeleteRole => 'ロールを削除';

  @override
  String get guildSettingsRolesBackToRoles => 'ロールに戻る';

  @override
  String get guildSettingsBackToSettings => '設定に戻る';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return '「$name」を編集';
  }

  @override
  String get guildSettingsRolesEditSubtitle => 'ロールの設定と権限を編集';

  @override
  String get guildSettingsRolesDisplaySection => '表示';

  @override
  String get guildSettingsRolesRoleName => 'ロール名';

  @override
  String get guildSettingsRolesRoleColor => 'ロールの色';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      '色（16進数、rgb()、hsl()、または名前）を入力するか、ピッカーを使用してください。';

  @override
  String get guildSettingsRolesShowSeparately => 'このロールを個別に表示';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'このロールを持つメンバーは、メンバーリスト内で専用のセクションに表示されます。';

  @override
  String get guildSettingsRolesAllowMentions => 'このロールへのメンションを許可';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return '「$permission」権限を持つメンバーは、この設定に関わらず、常にロールをメンションできます。';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'ロールアイコン';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      '画像をアップロードするか絵文字を選んでください。メンバーには、アイコンのあるロールのうち最上位のもののアイコンが表示されます。';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats。$minimumSize 以上、$maxSize まで。';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility => 'ロールアイコンをアップロード';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return '現在のロールアイコン、$emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      '現在のロールアイコン、アップロードした画像';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => '絵文字を選択';

  @override
  String get guildSettingsRolesRoleIconUploadImage => '画像をアップロード';

  @override
  String get guildSettingsRolesRoleIconRemove => 'アイコンを削除';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'アニメーションアイコンはサポートされていません。静止画像を使用してください。';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'このファイル形式はサポートされていません。対応している形式は$formatsです。';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'この画像を読み込めませんでした。別の画像を試してください。';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage => 'メッセージの表示例';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'ロールアイコン、$roleName';
  }

  @override
  String get roleIconCropTitle => 'ロールアイコンを切り抜き';

  @override
  String get roleIconCropSave => 'アイコンを保存';

  @override
  String get roleIconCropSkip => 'トリミングをスキップ';

  @override
  String get roleIconCropFailed => 'アイコンの切り抜きに失敗しました。もう一度お試しください。';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'ロールアイコンをドラッグして位置を調整し、スクロールホイールまたはピンチでズームします。推奨される最小サイズは$minimumWidth×$minimumHeightピクセルです。';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'このボタンで、すべての権限を素早くクリアできます。';

  @override
  String get guildSettingsRolesClearPermissions => '権限をクリア';

  @override
  String get guildSettingsRolesPermissionsSection => '権限';

  @override
  String get guildSettingsRolesSearchPermissions => '権限を検索';

  @override
  String get guildSettingsRolesDenseLayout => 'コンパクト表示';

  @override
  String get guildSettingsRolesComfyLayout => 'ゆったりレイアウト';

  @override
  String get guildSettingsRolesSingleColumn => '1列';

  @override
  String get guildSettingsRolesTwoColumns => '2列';

  @override
  String get guildSettingsRolesNoPermissionsFound => '権限が見つかりませんでした';

  @override
  String get guildSettingsRolesHoistOrder => '表示順';

  @override
  String get guildSettingsRolesResetHoistOrder => 'デフォルトにリセット';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'ロールをドラッグして、メンバーリストでの表示順をカスタマイズできます。';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      '個別に表示されるロールはありません。ロールで「このロールを個別に表示」を有効にすると、ここに表示されます。';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'これらの権限を編集するには、「$permission」権限が必要です';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole => '自分の最高ロール以上のロールは編集できません';

  @override
  String get guildSettingsRolesCannotGrantPermission => '自分が持っていない権限は付与できません';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'この権限を削除すると、あなた自身から権限が削除されるため、削除できません';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'ロールを更新しました';

  @override
  String get guildSettingsRolesCreatedSuccess => 'ロールを作成しました';

  @override
  String get guildSettingsRolesDeletedSuccess => 'ロールを削除しました';

  @override
  String get guildSettingsRolesHoistResetSuccess => '表示順をデフォルトにリセットしました';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'ロール名は必須です';

  @override
  String get guildSettingsRolesNameRequiredBody => '保存する前に、ロールに名前を付けてください。';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'ロールを作成できませんでした';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'ロールを更新できませんでした';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'ロールを削除できませんでした';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '「$name」を削除できませんでした。もう一度お試しください。';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle => '表示順をリセットできませんでした';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'しばらくしてからもう一度お試しください。';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return '「$name」ロールを削除してもよろしいですか？このロールを持つメンバーは、ロールを失います。';
  }

  @override
  String get permissionCategoryCommunityWide => 'コミュニティ全体';

  @override
  String get permissionCategoryMessagesMedia => 'メッセージとメディア';

  @override
  String get permissionCategoryModeration => 'モデレーション';

  @override
  String get permissionCategoryChannelAccess => 'チャンネルアクセス';

  @override
  String get permissionCategoryChannelManagement => 'チャンネル管理';

  @override
  String get permissionCategoryAudioVideo => 'オーディオとビデオ';

  @override
  String get permissionAdministrator => '管理者';

  @override
  String get permissionAdministratorDescription =>
      'すべての権限を付与し、チャンネルごとの制限を無視します。非常に強力な権限です。';

  @override
  String get permissionViewActivityLog => 'アクティビティログを表示';

  @override
  String get permissionViewActivityLogDescription =>
      'コミュニティの変更履歴やモデレーション操作のログを閲覧できます。';

  @override
  String get permissionManageCommunity => 'コミュニティを管理';

  @override
  String get permissionManageCommunityDescription =>
      '名前、説明、アイコンなどのコミュニティ全体の設定を編集できます。';

  @override
  String get permissionManageRoles => 'ロールを管理';

  @override
  String get permissionManageRolesDescription =>
      '自分の最高ロールより下位のロールを作成、編集、または削除できます。チャンネルの権限オーバーライドの編集も許可します。';

  @override
  String get permissionManageChannels => 'チャンネルを管理';

  @override
  String get permissionManageChannel => 'チャンネルを管理';

  @override
  String get permissionManageChannelDescription => 'このチャンネルの名前を変更し、設定を編集できます。';

  @override
  String get permissionManagePermissions => '権限を管理';

  @override
  String get permissionManagePermissionsDescription =>
      'このチャンネルでのロールとメンバーの上書き設定を編集できます。';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'このチャンネルのウェブフックを作成、編集、または削除します。';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'このチャンネルのメンバーリストを表示できます。';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'このチャンネルの招待リンクを管理します。';

  @override
  String get permissionOverwriteDeny => '拒否';

  @override
  String get permissionOverwriteInherit => '未設定（継承）';

  @override
  String get permissionOverwriteAllow => '許可';

  @override
  String get permissionOverwriteSetAllHelp => 'これらのボタンですべての権限を素早く設定できます。';

  @override
  String get permissionManageChannelsDescription => 'チャンネルやカテゴリを作成、編集、削除できます。';

  @override
  String get permissionKickMembers => 'メンバーをキック';

  @override
  String get permissionBanMembers => 'メンバーをBANする';

  @override
  String get permissionCreateInviteLinks => '招待リンクを作成';

  @override
  String get permissionChangeOwnNickname => '自分のニックネームを変更';

  @override
  String get permissionChangeOwnNicknameDescription => '自分のニックネームを更新します。';

  @override
  String get permissionManageNicknames => 'ニックネームを管理';

  @override
  String get permissionManageNicknamesDescription => '他のメンバーのニックネームを変更します。';

  @override
  String get permissionCreateEmojiStickers => '絵文字とスタンプを作成';

  @override
  String get permissionCreateEmojiStickersDescription =>
      '新しい絵文字やスタンプをアップロードしたり、自分で作成したものを管理できます。';

  @override
  String get permissionManageEmojiStickers => '絵文字とスタンプを管理';

  @override
  String get permissionManageEmojiStickersDescription =>
      '他のメンバーが作成した絵文字やスタンプを編集または削除できます。';

  @override
  String get permissionManageWebhooks => 'ウェブフックを管理';

  @override
  String get permissionManageWebhooksDescription => 'ウェブフックを作成、編集、または削除できます。';

  @override
  String get permissionSendMessages => 'メッセージを送信';

  @override
  String get permissionSendTtsMessages => 'TTSメッセージを送信';

  @override
  String get permissionSendTtsMessagesDescription => '読み上げメッセージを送信';

  @override
  String get permissionManageMessages => 'メッセージを管理';

  @override
  String get permissionManageMessagesDescription =>
      '他のメンバーのメッセージを削除します。ピン留めは別途管理されます。';

  @override
  String get permissionPinMessages => 'メッセージをピン留めする';

  @override
  String get permissionEmbedLinks => 'リンクを埋め込む';

  @override
  String get permissionAttachFiles => 'ファイルを添付';

  @override
  String get permissionMentionEveryone => '@everyone/@here および @ロールを使用';

  @override
  String get permissionMentionEveryoneDescription =>
      '全員または任意のロールにメンションできます（メンション不可に設定されているロールも含む）。';

  @override
  String get permissionUseExternalEmoji => '外部の絵文字を使用';

  @override
  String get permissionUseExternalEmojiDescription => '他のコミュニティの絵文字を使用できます。';

  @override
  String get permissionUseExternalStickers => '外部スタンプを使用';

  @override
  String get permissionAddReactions => 'リアクションを追加';

  @override
  String get permissionAddReactionsDescription => 'メッセージに新しいリアクションを追加します。';

  @override
  String get permissionBypassSlowmode => 'スローモードをバイパス';

  @override
  String get permissionBypassSlowmodeDescription => 'チャンネルごとのメッセージ送信制限を無視します。';

  @override
  String get permissionTimeOutMembers => 'メンバーをタイムアウトにする';

  @override
  String get permissionTimeOutMembersDescription =>
      'メンバーのメッセージ送信、リアクション、ボイスチャンネルへの参加を一定期間禁止します。';

  @override
  String get permissionViewChannel => 'チャンネルを表示';

  @override
  String get permissionViewChannelMembers => 'チャンネルメンバーを表示';

  @override
  String get permissionViewChannelMembersDescription =>
      'このコミュニティのチャンネルのメンバーリストを表示できます。';

  @override
  String get permissionConnect => '接続';

  @override
  String get permissionSpeak => '発言';

  @override
  String get permissionStreamVideo => '動画を配信';

  @override
  String get permissionUseVoiceActivity => '音声検出を使用';

  @override
  String get permissionUseVoiceActivityDescription =>
      'この権限がない場合、プッシュトゥトークが必要です。';

  @override
  String get permissionPrioritySpeaker => '優先スピーカー';

  @override
  String get permissionMuteMembers => 'メンバーをミュート';

  @override
  String get permissionDeafenMembers => 'メンバーをスピーカーミュートにする';

  @override
  String get permissionMoveMembers => 'メンバーを移動';

  @override
  String get permissionMoveMembersDescription =>
      'アクセス可能なチャンネル間でメンバーをドラッグ＆ドロップします。';

  @override
  String get permissionSetVoiceRegion => 'ボイスリージョンを設定';

  @override
  String get permissionManageThreads => 'スレッドの管理';

  @override
  String get permissionManageThreadsDescription =>
      'スレッドの名前変更、アーカイブ、ロック、削除、スローモードの設定、プライベートスレッドの閲覧ができます。';

  @override
  String get permissionCreatePublicThreads => '公開スレッドを作成';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'チャンネルを閲覧できる全員が見られるスレッドを作成できます。';

  @override
  String get permissionCreatePrivateThreads => 'プライベートスレッドを作成';

  @override
  String get permissionCreatePrivateThreadsDescription => '招待制のスレッドを作成できます。';

  @override
  String get permissionSendMessagesInThreads => 'スレッドでメッセージを送信';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'スレッドとフォーラムの投稿でメッセージを送信できます。';

  @override
  String get permissionCreatePosts => 'Create posts';

  @override
  String get permissionCreatePostsDescription =>
      'Allows members to create posts in this channel.';

  @override
  String get permissionSendMessagesInPosts => 'Send messages in posts';

  @override
  String get permissionSendMessagesInPostsDescription =>
      'Allows members to send messages in posts.';

  @override
  String get permissionManagePosts => 'Manage posts';

  @override
  String get permissionManagePostsDescription =>
      'Allows members to rename, close, lock, pin and delete posts, and to edit their tags.';

  @override
  String get threadErrorArchived => 'このスレッドはアーカイブされています。';

  @override
  String get threadErrorLocked => 'このスレッドはロックされています。投稿や再開ができるのはモデレーターのみです。';

  @override
  String get threadErrorAlreadyCreated => 'このメッセージにはすでにスレッドがあります。';

  @override
  String get threadErrorMaxActiveThreads => 'このコミュニティはアクティブなスレッドの上限に達しています。';

  @override
  String get threadErrorMaxMembers => 'このスレッドはメンバー数の上限に達しています。';

  @override
  String get threadErrorMaxPinnedPosts => 'このフォーラムでピン留めできる投稿は1件のみです。';

  @override
  String get threadErrorMaxForumTags => 'フォーラムに設定できるタグは最大20個です。';

  @override
  String get threadErrorTagNamesUnique => 'タグ名は重複できません。';

  @override
  String get threadErrorNoTagsForEveryone => 'タグを必須にする前に、全員が使えるタグを追加してください。';

  @override
  String get threadErrorTagRequired => 'この投稿には少なくとも1つのタグを選択してください。';

  @override
  String get threadErrorUnknownTag => '選択したタグの一部はすでに存在しません。';

  @override
  String get threadErrorInvalidNotificationSettings => 'その通知設定はスレッドには使用できません。';

  @override
  String get threadErrorSearchIndexNotReady =>
      '投稿のインデックスを作成中です。しばらくしてからもう一度お試しください。';

  @override
  String get threadErrorInvalidChannelType => 'この操作はこのチャンネルでは利用できません。';

  @override
  String get threadCreate => 'スレッドを作成';

  @override
  String get threadName => 'スレッド名';

  @override
  String get threadNameRequired => 'スレッドに名前を付けてください。';

  @override
  String get threadNewThreadPlaceholder => '新しいスレッド';

  @override
  String get threadPrivate => 'プライベートスレッド';

  @override
  String get threadPrivateDescription => '招待したユーザーとモデレーターのみがこのスレッドを表示できます。';

  @override
  String get threadStarterMessage => 'メッセージ';

  @override
  String get threadStarterMessagePlaceholder => 'メッセージを入力して会話を始めましょう！';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'あと$seconds秒で次のスレッドを作成できます。',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'スレッドを開始できませんでした: $detail';
  }

  @override
  String get threadBrowserTitle => 'スレッド';

  @override
  String get threadBrowserActive => 'アクティブ';

  @override
  String get threadBrowserArchived => 'クローズ済み';

  @override
  String get threadBrowserJoined => '参加中';

  @override
  String get threadBrowserOtherActive => 'その他のアクティブなスレッド';

  @override
  String get threadBrowserPublic => '公開スレッド';

  @override
  String get threadBrowserPrivate => 'プライベートスレッド';

  @override
  String get threadBrowserEmpty =>
      'スレッドはありません。スレッドは一時的なテキストチャンネルで、会話に集中するのに役立ちます。';

  @override
  String get threadBrowserArchivedEmpty => 'クローズ済みのスレッドはありません。';

  @override
  String get threadBrowserLoadMore => 'さらに読み込む';

  @override
  String get threadBrowserSearch => 'スレッドを検索';

  @override
  String get threadBrowserSearchEmpty => 'スレッドが見つかりません';

  @override
  String get threadBrowserSearchEmptyHint => '別の名前を試すか、他のタブを確認してください。';

  @override
  String get threadBrowserSearchFailed => 'スレッドを検索できませんでした。後でもう一度お試しください。';

  @override
  String get threadBrowserSearchIndexing => 'このコミュニティの検索を準備しています。まもなく再試行します…';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のメッセージ',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'メンションされたロールの一部は、このスレッドに追加されませんでした。';

  @override
  String get threadMembers => 'スレッドのメンバー';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count人のメンバー',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'このスレッドにはまだ誰も参加していません。';

  @override
  String threadRemoveMember(String name) {
    return '$nameさんをスレッドから削除';
  }

  @override
  String get threadJoin => 'スレッドに参加';

  @override
  String get threadLeave => 'スレッドを退出';

  @override
  String get threadJoinNotice =>
      'このスレッドに参加すると、チャンネルリストでフォローしたり、通知を受け取ったりできるようになります。';

  @override
  String get threadArchivedNotice => 'このスレッドは閉じられています。メッセージを送信すると、再度開かれます。';

  @override
  String get threadLockedNotice => 'このスレッドはロックされています。モデレーターのみメッセージを送信できます。';

  @override
  String get threadArchive => 'スレッドを閉じる';

  @override
  String get threadUnarchive => 'スレッドを再度開く';

  @override
  String get threadLock => 'スレッドをロック';

  @override
  String get threadUnlock => 'スレッドのロックを解除';

  @override
  String get threadDelete => 'スレッドを削除';

  @override
  String threadDeleteConfirm(String threadName) {
    return '$threadNameを削除してもよろしいですか？この操作は取り消せません。';
  }

  @override
  String get threadDeleted => 'スレッドを削除しました';

  @override
  String get threadMarkAsRead => '既読にする';

  @override
  String get threadMute => 'スレッドをミュート';

  @override
  String get threadUnmute => 'スレッドのミュートを解除';

  @override
  String get threadMuted => 'スレッドをミュートしました';

  @override
  String get threadUnmuted => 'スレッドのミュートを解除しました';

  @override
  String get threadNotificationSettings => '通知設定';

  @override
  String get threadNotificationParentDefault => 'チャンネルのデフォルトを使用';

  @override
  String get threadCopyLink => 'リンクをコピー';

  @override
  String get threadCopyId => 'スレッドIDをコピー';

  @override
  String get threadMoreOptions => 'その他のオプション';

  @override
  String get threadSettings => 'スレッド設定';

  @override
  String get threadSettingsSaved => 'スレッドの設定を保存しました';

  @override
  String get threadAutoArchive => '非アクティブ時に非表示';

  @override
  String get threadAutoArchiveDescription =>
      'この期間アクティビティがないと、スレッドはチャンネルリストに表示されなくなります。';

  @override
  String get threadDefaultAutoArchive => '非アクティブ時のデフォルト非表示期間';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'この期間アクティビティがないと、新しいスレッドはチャンネルリストに表示されなくなります。';

  @override
  String get threadDefaultSlowmode => 'スレッドのデフォルトのスローモード';

  @override
  String get threadAutoArchiveOneHour => '1時間';

  @override
  String get threadAutoArchiveOneDay => '24時間';

  @override
  String get threadAutoArchiveThreeDays => '3日';

  @override
  String get threadAutoArchiveOneWeek => '1週間';

  @override
  String get threadInvitable => '全員が招待できるようにする';

  @override
  String get threadInvitableDescription => 'このプライベートスレッドのメンバーが他の人を追加できます。';

  @override
  String threadStartedBy(String name) {
    return '$nameさんが開始しました';
  }

  @override
  String get threadStarterDeleted => '元のメッセージは削除されました。';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$usernameさんがスレッドを開始しました：$threadLink。$allThreadsLinkを見る。';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'すべてのスレッド';

  @override
  String get systemThreadCreatedThreadFallback => 'スレッド';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$usernameさんがスレッドを開始しました。';
  }

  @override
  String get guildSettingsEmojiEmpty => 'カスタム絵文字はまだありません。';

  @override
  String get guildSettingsStickersEmpty => 'カスタムステッカーはまだありません。';

  @override
  String get guildSettingsModerationVerificationTitle => 'メンバー認証';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'メンバーが投稿やコミュニティメンバーへのDMを行うために必要な条件を選択してください。';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'ロールを持つメンバーはこれらのチェックをバイパスできます。公開スペースでは、認証を有効にすることをおすすめします。';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      '「探索」に掲載されているコミュニティには、少なくともメールアドレスの認証が必要です。コミュニティが「探索」に掲載されている間は「なし」を選択できません。';

  @override
  String get guildSettingsModerationMatureTitle => '成人向けコンテンツとコンテンツ警告';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'メンバー向けの不適切コンテンツのラベリングとオプションのコンテンツ警告を設定します。';

  @override
  String get guildSettingsModerationMatureToggle => '成人向けコンテンツ';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'このコミュニティを不適切コンテンツを含むものとしてマークします。';

  @override
  String get guildSettingsVerificationNone => 'なし';

  @override
  String get guildSettingsVerificationNoneDescription => '認証は不要です。';

  @override
  String get guildSettingsVerificationLow => '低';

  @override
  String get guildSettingsVerificationLowDescription => 'メールアドレスの認証が必要です。';

  @override
  String get guildSettingsVerificationMedium => '中';

  @override
  String get guildSettingsVerificationMediumDescription =>
      '認証済みメールアドレスと、5分以上経過したアカウントが必要です。';

  @override
  String get guildSettingsVerificationHigh => '高';

  @override
  String get guildSettingsVerificationHighDescription =>
      '「中」のすべての条件に加えて、コミュニティのメンバーになってから10分以上経過していること。';

  @override
  String get guildSettingsAuditLogDescription => 'コミュニティ全体のモデレーターアクションを追跡します。';

  @override
  String get guildSettingsAuditLogEmpty => 'まだログがありません';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'モデレーション操作やコミュニティの変更がここに表示されます。';

  @override
  String get guildSettingsAuditLogFilterFailed =>
      'Couldn\'t load that filter. Choose it again to retry.';

  @override
  String get guildSettingsAuditLogLoadMoreFailed =>
      'Couldn\'t load older entries.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'すべてのユーザー';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'すべてのアクション';

  @override
  String get guildSettingsAuditLogNoReason => '理由が提供されませんでした。';

  @override
  String get guildSettingsAuditLogUnknownUser => '不明なユーザー';

  @override
  String get guildSettingsAuditLogReason => '理由';

  @override
  String get guildSettingsAuditLogSomeone => '誰か';

  @override
  String get guildSettingsAuditLogSomething => '何か';

  @override
  String get guildSettingsAuditLogUnknownEntity => '不明なエンティティ';

  @override
  String get guildSettingsAuditLogNothing => 'なし';

  @override
  String get guildSettingsAuditLogUnknownTarget => '不明なターゲット';

  @override
  String get auditLogActionGuildUpdate => 'コミュニティを更新しました';

  @override
  String get auditLogActionChannelCreate => 'チャンネルを作成しました';

  @override
  String get auditLogActionChannelUpdate => 'チャンネルを更新しました';

  @override
  String get auditLogActionChannelDelete => 'チャンネルを削除しました';

  @override
  String get auditLogActionThreadCreate => 'スレッドを作成しました';

  @override
  String get auditLogActionThreadUpdate => 'スレッドを更新しました';

  @override
  String get auditLogActionThreadDelete => 'スレッドを削除しました';

  @override
  String get auditLogActionChannelOverwriteCreate => 'チャンネルのオーバーライトが追加されました';

  @override
  String get auditLogActionChannelOverwriteUpdate => 'チャンネルのオーバーライトが更新されました';

  @override
  String get auditLogActionChannelOverwriteDelete => 'チャンネルのオーバーライトが削除されました';

  @override
  String get auditLogActionMemberKick => 'メンバーをキックしました';

  @override
  String get auditLogActionMemberPrune => 'メンバーが削除されました';

  @override
  String get auditLogActionMemberBanAdd => 'メンバーをBANしました';

  @override
  String get auditLogActionMemberBanRemove => 'メンバーのBANを解除しました';

  @override
  String get auditLogActionMemberUpdate => 'メンバーを更新しました';

  @override
  String get auditLogActionMemberRoleUpdate => 'メンバーのロールを更新しました';

  @override
  String get auditLogActionMemberMove => 'メンバーを移動しました';

  @override
  String get auditLogActionMemberDisconnect => 'メンバーを切断しました';

  @override
  String get auditLogActionBotAdd => 'ボットを追加';

  @override
  String get auditLogActionRoleCreate => 'ロールを作成しました';

  @override
  String get auditLogActionRoleUpdate => 'ロールを更新しました';

  @override
  String get auditLogActionRoleDelete => 'ロールを削除しました';

  @override
  String get auditLogActionInviteCreate => '招待を作成しました';

  @override
  String get auditLogActionInviteUpdate => '招待を更新しました';

  @override
  String get auditLogActionInviteDelete => '招待を削除しました';

  @override
  String get auditLogActionWebhookCreate => 'ウェブフックを作成しました';

  @override
  String get auditLogActionWebhookUpdate => 'ウェブフックを更新しました';

  @override
  String get auditLogActionWebhookDelete => 'ウェブフックを削除しました';

  @override
  String get auditLogActionEmojiCreate => '絵文字を作成しました';

  @override
  String get auditLogActionEmojiUpdate => '絵文字を更新しました';

  @override
  String get auditLogActionEmojiDelete => '絵文字を削除しました';

  @override
  String get auditLogActionStickerCreate => 'スタンプを作成しました';

  @override
  String get auditLogActionStickerUpdate => 'スタンプを更新しました';

  @override
  String get auditLogActionStickerDelete => 'スタンプを削除しました';

  @override
  String get auditLogActionMessageDelete => 'メッセージを削除しました';

  @override
  String get auditLogActionMessageBulkDelete => 'メッセージを削除しました';

  @override
  String get auditLogActionMessagePin => 'メッセージをピン留めしました';

  @override
  String get auditLogActionMessageUnpin => 'メッセージのピン留めを解除しました';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actorがコミュニティ設定を更新しました。';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actorがチャンネル$targetを作成しました。';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actorがチャンネル$targetを更新しました。';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actorがチャンネル$targetを削除しました。';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor がスレッド $target を開始しました。';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor がスレッド $target を更新しました。';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor がスレッド $target を削除しました。';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actorが$targetのチャンネル権限を追加しました。';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actorが$channelで$targetのチャンネル権限を追加しました。';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actorが$targetのチャンネル権限を更新しました。';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actorが$channelで$targetのチャンネル権限を更新しました。';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actorが$targetのチャンネル権限を削除しました。';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actorが$channelで$targetのチャンネル権限を削除しました。';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actorが$targetをキックしました。';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actorが$targetをBANしました。';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actorが$targetのBANを解除しました。';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actorが$targetを更新しました。';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actorが$targetのロールを更新しました。';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actorが非アクティブなメンバーを削除しました。';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actorが$days日間非アクティブなメンバーを削除しました。';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actorが$targetを別のボイスチャンネルに移動しました。';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actorが$targetを$channelに移動しました。';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actorが$targetをボイスから切断しました。';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actorがボット$targetを追加しました。';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actorがロール$targetを作成しました。';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actorがロール$targetを更新しました。';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actorがロール$targetを削除しました。';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actorが招待$targetを作成しました。';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actorが$channelの招待$targetを作成しました。';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actorが招待$targetを更新しました。';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actorが$channelの招待$targetを更新しました。';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actorが招待$targetを削除しました。';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actorが$channelの招待$targetを削除しました。';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actorがWebhook$targetを作成しました。';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actorがWebhook$targetを更新しました。';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actorがWebhook$targetを削除しました。';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor が絵文字 $target を追加しました。';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor が絵文字 $target を更新しました。';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor が絵文字 $target を削除しました。';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor がステッカー $target を追加しました。';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor がステッカー $target を更新しました。';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor がステッカー $target を削除しました。';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor がメッセージを削除しました。';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor が $channel でメッセージを削除しました。';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor が複数のメッセージを削除しました。';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor が $count 件のメッセージを削除しました。';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor が $channel で複数のメッセージを削除しました。';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor が $channel で $count 件のメッセージを削除しました。';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor がメッセージをピン留めしました。';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor が $channel でメッセージをピン留めしました。';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor がメッセージのピン留めを解除しました。';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor が $channel でメッセージのピン留めを解除しました。';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor が $target に対して監査アクションを実行しました。';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return '$field を $oldValue から $newValue に更新しました。';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return '$field を $newValue に設定しました。';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return '$field をクリアしました（以前は $oldValue でした）。';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return '$field を更新しました。';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'コミュニティ名を $name に変更しました。';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon => 'コミュニティアイコンを更新しました。';

  @override
  String get auditLogChangePausedInvites => '招待を一時停止しました。';

  @override
  String get auditLogChangeResumedInvites => '招待を再開しました。';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => 'バナーの分離表示をオンにしました。';

  @override
  String get auditLogChangeTurnedOffDetachedBanner => 'バナーの分離表示をオフにしました。';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'テキストチャンネル名の自由な設定を許可しました。';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'テキストチャンネル名の自由な設定の許可を取り消しました。';

  @override
  String get auditLogChangeHidOwnerCrown => 'コミュニティオーナーの王冠を非表示にしました。';

  @override
  String get auditLogChangeShowedOwnerCrown => 'コミュニティオーナーの王冠の非表示をやめました。';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      '他のコミュニティがこのコミュニティの絵文字を複製できるようにしました。';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      '他のコミュニティによるこのコミュニティの絵文字の複製を許可しないようにしました。';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      '他のコミュニティがこのコミュニティのスタンプを複製できるようにしました。';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      '他のコミュニティによるこのコミュニティのスタンプの複製を許可しないようにしました。';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'チャンネル名を $name に変更しました。';
  }

  @override
  String get auditLogChangeClearedTopic => 'トピックをクリアしました。';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return '$topic にトピックを変更しました。';
  }

  @override
  String get auditLogChangeEnabledMatureContent => '成人向けコンテンツを有効にしました。';

  @override
  String get auditLogChangeDisabledMatureContent => '成人向けコンテンツを無効にしました。';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return '$nickname にニックネームを設定しました。';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return '$nickname のニックネームを削除しました。';
  }

  @override
  String get auditLogChangeMutedMember => 'メンバーをミュートしました。';

  @override
  String get auditLogChangeUnmutedMember => 'メンバーのミュートを解除しました。';

  @override
  String get auditLogChangeDeafenedMember => 'メンバーのボイスをミュートしました。';

  @override
  String get auditLogChangeUndeafenedMember => 'メンバーのボイスミュートを解除しました。';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return '$roles を追加しました。';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return '$roles を削除しました。';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'ロールアイコンを$emojiに設定しました';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'ロールアイコンを $oldEmoji から $newEmoji に変更しました';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'ロールアイコンを削除しました';

  @override
  String get auditLogChangeRoleIconSet => 'カスタムロールアイコンを設定しました';

  @override
  String get auditLogChangeRoleIconChanged => 'カスタムロールアイコンを変更しました';

  @override
  String get auditLogChangeRoleIconRemoved => 'カスタムロールアイコンを削除しました';

  @override
  String auditLogOptionChannel(String value) {
    return 'チャンネル: $value。';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'メッセージ: $value。';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return '$valueさんが招待しました。';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のメッセージを削除しました。',
      one: '$count 件のメッセージを削除しました。',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 人のメンバーを削除しました。',
      one: '$count 人のメンバーを削除しました。',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires => 'この招待は期限がありません。';

  @override
  String get auditLogOptionTemporaryMembership => '一時的なメンバーシップを付与します。';

  @override
  String get auditLogOptionPermanentMembership => '永続的なメンバーシップを付与します。';

  @override
  String get guildSettingsWebhooksDescription =>
      'コミュニティに設定されているすべてのウェブフックを表示・管理できます。';

  @override
  String get guildSettingsWebhooksEmpty => 'ウェブフックなし';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'このコミュニティには、まだウェブフックがありません。作成するには $channelSettingsPath にアクセスしてください。';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'このコミュニティのウェブフックを表示および編集するには、「$permission」権限が必要です。';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'ウェブフックの読み込みに失敗しました';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'ウェブフックの読み込み中にエラーが発生しました。もう一度お試しください。';

  @override
  String get guildSettingsWebhooksUpdated => 'ウェブフックを更新しました';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'ウェブフックの更新に失敗しました';

  @override
  String get guildSettingsUnknownChannel => '不明なチャンネル';

  @override
  String get guildSettingsCopiedUrl => 'URLをクリップボードにコピーしました';

  @override
  String get guildSettingsDiscoveryDescription =>
      'コミュニティを「探索」に掲載して、他のユーザーに見つけてもらい、参加してもらいましょう。';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'メンバーが足りません';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count人',
      one: '$count人',
    );
    return 'コミュニティを「探索」に掲載するには、メンバーが$_temp0以上必要です。';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'ステータス:';

  @override
  String get guildSettingsDiscoveryStatusPending => '保留中';

  @override
  String get guildSettingsDiscoveryStatusApproved => '承認済み';

  @override
  String get guildSettingsDiscoveryStatusRejected => '拒否されました';

  @override
  String get guildSettingsDiscoveryStatusRemoved => '削除済み';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return '理由: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'コミュニティは「探索」に掲載されています。下で掲載内容を編集するか、掲載を取り下げて削除できます。';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      '現在、申請内容を審査中です。引き続き掲載内容を更新したり、申請を取り下げたりすることができます。';

  @override
  String get guildSettingsDiscoveryCategory => 'カテゴリ';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'あなたのコミュニティに最も合うカテゴリを選択してください。カテゴリはいつでも変更できます。';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => '主な使用言語';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'コミュニティで最も話されている言語です。「探索」の検索結果の絞り込みに使用されます。';

  @override
  String get guildSettingsDiscoveryDescriptionField => '説明';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'コミュニティの内容を説明してください';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => '説明は必須です。';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return '説明は$minLength文字以上である必要があります。';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return '説明は$maxLength文字以内で入力してください。';
  }

  @override
  String get guildSettingsDiscoveryTags => 'カスタムタグ';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return '最大$maxTags個のタグで、コミュニティを見つけてもらいやすくなります。タグは「探索」で検索したときに表示されます。';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'タグを追加してEnterを押してください';

  @override
  String get guildSettingsDiscoveryAddTag => '追加';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'タグ「$tag」を削除';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'タグを追加できませんでした';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'タグは2～$maxLength文字の半角英数字で入力してください。';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return '追加できるタグは$maxTags個までです。';
  }

  @override
  String get guildSettingsDiscoveryApply => '適用';

  @override
  String get guildSettingsDiscoverySave => '保存';

  @override
  String get guildSettingsDiscoveryWithdraw => '取り下げ';

  @override
  String get guildSettingsDiscoveryApplicationSent => '「探索」への掲載申請を送信しました';

  @override
  String get guildSettingsDiscoveryListingUpdated => '「探索」の掲載情報を更新しました';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn => '「探索」への掲載申請を取り下げました';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle => '申請を取り下げられませんでした';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'しばらくしてからもう一度お試しください。';

  @override
  String get guildSettingsMembersSearchHint => 'ユーザー名またはIDで検索';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count 人のメンバー';
  }

  @override
  String get guildMembersRecentTitle => '最近のメンバー';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return '$totalCount人のメンバー中$displayedCount人を表示';
  }

  @override
  String get guildMembersSort => '並べ替え';

  @override
  String get guildSettingsMembersSortNewest => '新しい順';

  @override
  String get guildMembersSortOldest => '古い順';

  @override
  String get guildMembersColumnName => '名前';

  @override
  String get guildMembersColumnMemberSince => '参加日';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return '$productNameへの参加日';
  }

  @override
  String get guildMembersColumnJoinMethod => '参加方法';

  @override
  String get guildMembersColumnRoles => 'ロール';

  @override
  String get guildMembersFilterMemberSince => 'メンバー参加日で絞り込む';

  @override
  String get guildMembersFilterJoinedProduct => 'アカウント作成日で絞り込む';

  @override
  String get guildMembersFilterJoinMethod => '参加方法で絞り込む';

  @override
  String get guildMembersFilterRoles => 'ロールで絞り込む';

  @override
  String get guildMembersFilterAll => 'すべて';

  @override
  String get guildMembersFilterPast1Hour => '過去1時間';

  @override
  String get guildMembersFilterPast24Hours => '過去24時間';

  @override
  String get guildMembersFilterPast7Days => '過去7日間';

  @override
  String get guildMembersFilterPast2Weeks => '過去2週間';

  @override
  String get guildMembersFilterPast3Weeks => '過去3週間';

  @override
  String get guildMembersFilterPast4Weeks => '過去4週間';

  @override
  String get guildMembersFilterPast3Months => '過去3ヶ月';

  @override
  String get guildMembersFilterCustomRange => '期間を指定...';

  @override
  String get guildMembersDateRangeTitle => '期間を指定';

  @override
  String get guildMembersDateAfter => '以降';

  @override
  String get guildMembersDateBefore => '以前';

  @override
  String get guildMembersClearAll => 'すべてクリア';

  @override
  String get guildMembersRowsPerPage => 'ページあたりの行数';

  @override
  String get guildMembersEmptySearch => '検索条件に一致するメンバーはいません。';

  @override
  String get guildMembersLoadError => 'メンバーの読み込み中に問題が発生しました。後でもう一度お試しください。';

  @override
  String get guildMembersIndexing => 'メンバーをインデックス化しています…';

  @override
  String get guildMembersJoinSourceCreator => 'コミュニティ作成者';

  @override
  String get guildMembersJoinSourceInvite => '招待';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return '招待 ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return '$nameさんが招待しました';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'カスタムURL';

  @override
  String get guildMembersJoinSourceBotInvite => 'ボットの招待';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'プラットフォーム管理者';

  @override
  String get guildMembersJoinSourceDiscovery => '探索';

  @override
  String get guildMembersJoinMethodUnknown => '不明';

  @override
  String get guildMembersCommunityOwner => 'コミュニティのオーナー';

  @override
  String get guildMembersViewAllRoles => 'すべてのロールを表示';

  @override
  String get guildMembersJoinedJustNow => 'たった今';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分前',
      one: '$count分前',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間前',
      one: '$count時間前',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'メンバー';

  @override
  String get guildSettingsInvitesTitle => '招待';

  @override
  String get guildSettingsInvitesDescription =>
      'このコミュニティの招待をすべて表示します。新しい招待を作成するには、チャンネルに移動して招待ボタンを使用してください。';

  @override
  String get guildSettingsInvitesEmpty => '招待リンクがありません';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'このコミュニティにはまだ招待リンクがありません。チャンネルに移動して、招待を作成し、メンバーを招待しましょう。';

  @override
  String get guildSettingsInvitesLoadFailedTitle => '招待の読み込みに失敗しました';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      '招待の読み込み中にエラーが発生しました。もう一度お試しください。';

  @override
  String get guildSettingsInvitesTryAgain => '再試行';

  @override
  String get guildSettingsInvitesShowCreatedDate => '有効期限ではなく作成日を表示';

  @override
  String get guildSettingsInvitesPauseInvites => '招待を一時停止';

  @override
  String get guildSettingsInvitesEnableInvites => '招待を有効にする';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle => 'このコミュニティへの招待を一時停止';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'このコミュニティへの招待を有効にする';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      '招待を一時停止しますか？再開するまで、新しいユーザーは招待リンクから参加できなくなります。既存のメンバーには影響しません。';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      '招待を有効にしますか？招待リンクからこのコミュニティに参加できるようになります。';

  @override
  String get guildSettingsInvitesPause => '一時停止';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'このコミュニティへの招待は一時停止されています。';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return '$productNameが潜在的なレイドを検出したため、招待は一時停止されています。現在、新しいユーザーは参加できません。';
  }

  @override
  String get guildSettingsInvitesLabelInviter => '招待者:';

  @override
  String get guildSettingsInvitesLabelChannel => 'チャンネル:';

  @override
  String get guildSettingsInvitesLabelCode => 'コード:';

  @override
  String get guildSettingsInvitesLabelUses => '使用回数:';

  @override
  String get guildSettingsInvitesLabelCreated => '作成日:';

  @override
  String get guildSettingsInvitesLabelExpires => '有効期限:';

  @override
  String get guildSettingsInvitesUnknown => '不明';

  @override
  String get guildSettingsInvitesNoCategory => 'カテゴリなし';

  @override
  String get guildSettingsInvitesExpired => '期限切れ';

  @override
  String get guildSettingsInvitesNever => 'しない';

  @override
  String get guildSettingsInvitesCopyLink => '招待リンクをコピー';

  @override
  String get guildSettingsInvitesRevoke => '招待を取り消し';

  @override
  String get guildSettingsInvitesRevokeFailedTitle => '招待を取り消せませんでした';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'リンクがまだ有効な可能性があります。しばらくしてからもう一度お試しください。';

  @override
  String get guildSettingsBansDescription => 'BANしたユーザーを表示・管理できます。';

  @override
  String get guildSettingsBansSearchHint => 'BANを検索';

  @override
  String get guildSettingsBansEmpty => '禁止されているユーザーはいません。';

  @override
  String get guildSettingsBanExpiresLabel => '有効期限';

  @override
  String get guildSettingsBansNoSearchResults => '検索条件に一致するBANユーザーはいません。';

  @override
  String get guildSettingsBanDetailsTitle => 'BANの詳細';

  @override
  String get guildSettingsBanViewDetails => '詳細を見る';

  @override
  String get guildSettingsBannedOn => 'BAN日';

  @override
  String get guildSettingsBannedBy => 'BAN実行者';

  @override
  String get guildSettingsRevokeBanTitle => 'BAN解除';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return '$displayName の禁止を解除しますか？ コミュニティに再参加できるようになります。';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return '$displayName の禁止を解除しました';
  }

  @override
  String get guildSettingsCommunitySettings => 'コミュニティ設定';

  @override
  String get guildSettingsDeleteCommunity => 'コミュニティを削除';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'このコミュニティを削除しますか？この操作は元に戻せません。すべてのチャンネル、メッセージ、設定は完全に削除されます。';

  @override
  String get guildSettingsCommunityDeleted => 'コミュニティを削除しました';

  @override
  String get guildSettingsDeleteCommunityFailed => 'このコミュニティを削除できませんでした';

  @override
  String get guildSettingsCategoryExpressions => 'エクスプレッション';

  @override
  String get guildSettingsCategoryCommunity => 'コミュニティ';

  @override
  String get guildSettingsCategoryIntegrations => '連携サービス';

  @override
  String get guildSettingsCategoryPeople => 'ユーザー';

  @override
  String get guildSettingsOverviewBrandingTitle => 'ブランディング';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'アイコン、名前、バナー、招待背景を更新します';

  @override
  String get guildSettingsOverviewBannerUpload => 'バナーをアップロード';

  @override
  String get guildSettingsOverviewIdleTitle => 'アイドル設定';

  @override
  String get guildSettingsOverviewIdleDescription => 'AFKチャンネルとタイムアウトを設定します';

  @override
  String get guildSettingsOverviewSystemTitle => 'システムとウェルカムメッセージ';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'システムメッセージとウェルカムメッセージの送信先を選択します';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'デフォルトの通知';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      '250人を超えるコミュニティでは、通知設定が「メンションのみ」に強制されます。コミュニティのメンバーが250人を下回ると、元の設定に戻ります。';

  @override
  String get guildSettingsOverviewFlexibleNames => 'テキストチャンネル名を自由に設定';

  @override
  String get guildSettingsOverviewHideOwnerCrown => 'コミュニティオーナーの王冠を非表示';

  @override
  String get guildSettingsOverviewDetachedBanner => 'バナーを分離表示';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'コミュニティヘッダーの下にある専用セクションにバナーを表示します。';

  @override
  String get guildSettingsOverviewUploadIcon => 'アイコンをアップロード';

  @override
  String get guildSettingsOverviewRemoveImage => '削除';

  @override
  String get guildSettingsOverviewSplashTitle => '招待背景';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => 'チャット埋め込みの背景';

  @override
  String get guildSettingsOverviewUploadBackground => '背景をアップロード';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'コミュニティバナーなし';

  @override
  String get guildSettingsOverviewNoInviteBackground => '招待背景なし';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'プレビュー';

  @override
  String get guildSettingsOverviewInvitePreviewHint => '招待が訪問者にどう見えるかを確認できます。';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle => 'テキストチャンネル名';

  @override
  String get guildSettingsOverviewOwnerCrownTitle => 'コミュニティオーナーの王冠';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'コミュニティオーナーの横に王冠アイコンが表示されるかどうかを設定します';

  @override
  String get guildSettingsSplashCardAlignment => 'カードの配置';

  @override
  String get guildSettingsSplashAlignmentCenter => '中央揃え';

  @override
  String get guildSettingsSplashAlignmentLeft => '左';

  @override
  String get guildSettingsSplashAlignmentRight => '右';

  @override
  String get guildSettingsSplashAlignmentHint => 'ワイド画面にのみ適用されます。';

  @override
  String get permissionReadMessageHistory => 'メッセージ履歴を読む';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return '「$permission」権限を持たないユーザーが見れるものを変更';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return '「$permission」権限を持たないメンバーのために、メッセージ履歴のしきい値の日付を設定するには、専用のモーダルを使用します。';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen => 'メッセージ履歴のしきい値を開く';

  @override
  String get guildSettingsMessageHistoryThresholdTitle => 'メッセージ履歴のしきい値';

  @override
  String get guildSettingsMessageHistoryThresholdEnable => 'メッセージ履歴のしきい値を有効にする';

  @override
  String get guildSettingsMessageHistoryThresholdDate => '基準日';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'メッセージ履歴を読む権限を持たないメンバーは、この日付以降に送信されたメッセージを表示できます。';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'メッセージ履歴のしきい値を更新しました';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'テキストチャンネル名に大文字とスペースの使用を許可します。オフにすると、名前に小文字、ハイフン、アンダースコアのみが使用されます。';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'すべての画面でコミュニティオーナーの横にある王冠アイコンを非表示にします。';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'アニメーションアイコンには、アニメーションアイコンのコミュニティ機能が必要です。';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'アニメーションバナーには、アニメーションバナーのコミュニティ機能が必要です。';

  @override
  String get guildSettingsAfkChannel => 'AFK / アイドル状態のチャンネル';

  @override
  String get guildSettingsAfkChannelHint => 'AFK中のメンバーをこのチャンネルに移動します。';

  @override
  String get guildSettingsNoAfkChannel => 'AFKチャンネルなし';

  @override
  String get guildSettingsAfkTimeout => 'AFKタイムアウト';

  @override
  String get guildSettingsAfkTimeout1Min => '1分';

  @override
  String get guildSettingsAfkTimeout5Min => '5分';

  @override
  String get guildSettingsAfkTimeout15Min => '15分';

  @override
  String get guildSettingsAfkTimeout30Min => '30分';

  @override
  String get guildSettingsAfkTimeout1Hour => '1時間';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String get guildSettingsSystemChannel => '送信先チャンネル';

  @override
  String get guildSettingsSystemChannelHint => 'ようこそメッセージとシステムメッセージがここに表示されます。';

  @override
  String get guildSettingsNoSystemChannel => 'システムチャンネルがありません';

  @override
  String get guildSettingsHideJoinMessages => '参加メッセージを非表示';

  @override
  String get guildSettingsHideJoinMessagesHint => '参加メッセージを対象チャンネルで非表示にします。';

  @override
  String get guildSettingsDefaultNotifications => 'デフォルトの通知設定';

  @override
  String get guildSettingsNotificationsAll => 'すべてのメッセージ';

  @override
  String get guildSettingsNotificationsAllDescription => 'すべてのメッセージで通知する';

  @override
  String get guildSettingsNotificationsMentions => 'メンションのみ';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'メンションがあった場合のみ通知する';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG、PNG、WebP、AVIF。最大10MB。最小: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG、PNG、WebP、AVIF。最大10MB。最小: 960×540px (16:9)。チャットの招待リンクに表示されます。';

  @override
  String get guildSettingsModerationContentFilterTitle => 'コンテンツフィルター';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      '成人向けコンテンツとして指定されていないチャンネルで、不適切なコンテンツのメッセージを自動的に検出します。';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      '「探索」に掲載されているコミュニティは、すべてのメンバーのメッセージをスキャンする必要があります。コミュニティが「探索」に掲載されている間は、この設定を変更できません。';

  @override
  String get guildSettingsContentFilterOff => 'オフ';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'コミュニティに自主的なモデレーションを許可する';

  @override
  String get guildSettingsContentFilterNoRole => 'ロールがないメンバーをフィルター';

  @override
  String get guildSettingsContentFilterNoRoleDescription => 'ほとんどのコミュニティにおすすめ';

  @override
  String get guildSettingsContentFilterAll => '全員をフィルター';

  @override
  String get guildSettingsContentFilterAllDescription => 'ファミリー向けスペースを最大限保護';

  @override
  String get guildSettingsContentWarningToggle => 'コンテンツ警告を表示';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'どのチャンネルに入る前にも同意プロンプトを表示します。';

  @override
  String get guildSettingsContentWarningText => 'カスタム警告文';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'センシティブなコンテンツが含まれています。';

  @override
  String get guildSettingsModeration2faTitle => '2段階認証の必須化';

  @override
  String get guildSettingsModeration2faDescription =>
      'モデレーターが禁止、キック、タイムアウト、またはメッセージを削除する前に、2段階認証を要求します。';

  @override
  String get guildSettingsModeration2faSwitchLabel => 'モデレーション操作に2段階認証を必須にする';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'この設定を変更するには、アカウントで2段階認証を有効にしてください';

  @override
  String get guildSettingsEmojiSearchHint => '絵文字を検索';

  @override
  String get guildSettingsEmojiUploadTitle => '絵文字をアップロード';

  @override
  String get guildSettingsEmojiSlotsTitle => '絵文字スロット';

  @override
  String get guildSettingsEmojiDropZone => '絵文字ファイルをここにドラッグ＆ドロップ';

  @override
  String get guildSettingsEmojiLoadFailed => '絵文字の読み込みに失敗しました。後でもう一度お試しください。';

  @override
  String get guildSettingsEmojiSearchEmpty => '検索条件に一致する絵文字は見つかりませんでした。';

  @override
  String get guildSettingsEmojiSlotsFull =>
      '絵文字の上限に達しました。既存の絵文字をいくつか削除して空きを作ってください。';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return '絵文字の名前は2文字以上で、文字、数字、アンダースコアを使用できます。絵文字のサイズは$maxSize未満である必要があります。静止画像は自動的に128x128ピクセルにリサイズされ、圧縮されます。アニメーション絵文字とSVGは、あらかじめ制限内のサイズである必要があります。';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle => '一部の絵文字を追加できませんでした';

  @override
  String get guildSettingsEmojiRenameTitle => '絵文字の名前を変更';

  @override
  String get guildSettingsEmojiRenameHint => '2～32文字（半角英数字、アンダースコア）.';

  @override
  String get guildSettingsEmojiColumnName => '名前';

  @override
  String get guildSettingsEmojiColumnUploader => 'アップロード者';

  @override
  String get guildSettingsEmojiDeleteTitle => '絵文字を削除';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return '「$name」を削除しますか？元に戻すことはできません。';
  }

  @override
  String get guildSettingsEmojiPurgeLabel => 'この絵文字をストレージとCDNから完全に削除';

  @override
  String get guildSettingsEmojiNameTooShort => '絵文字の名前は2文字以上である必要があります';

  @override
  String get guildSettingsEmojiNameTooLong => '絵文字の名前は32文字以内である必要があります';

  @override
  String get guildSettingsEmojiInvalidNameTitle => '無効な絵文字名';

  @override
  String get guildSettingsEmojiRenameFailedTitle => 'この絵文字の名前を変更できませんでした';

  @override
  String get guildSettingsEmojiDeleteFailedTitle => 'この絵文字を削除できませんでした';

  @override
  String get guildSettingsCloneEmojiTitle => '他のユーザーによる絵文字のクローン作成を許可する';

  @override
  String get guildSettingsCloneEmojiDescription =>
      '有効にすると、他のコミュニティのメンバーがアプリ内のワンクリック「クローン」ショートカットを使って、あなたのカスタム絵文字を利用できるようになります。これは、メンバーが画像を保存して自分でアップロードするのを防ぐものではありません。';

  @override
  String get guildSettingsCloneStickerTitle => '他のユーザーによるスタンプのクローン作成を許可する';

  @override
  String get guildSettingsCloneStickerDescription =>
      '有効にすると、他のコミュニティのメンバーがアプリ内のワンクリック「クローン」ショートカットを使って、あなたのカスタムスタンプを利用できるようになります。ただし、これによりメンバーが画像を保存して自分でアップロードすることを防ぐことはできません。';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return '「$permission」権限を持つメンバーのみがこれを変更できます。';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed => '絵文字の複製設定を更新できませんでした';

  @override
  String get guildSettingsCloneStickerUpdateFailed => 'スタンプの複製設定を更新できませんでした';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return '静止絵文字 ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'アニメーション絵文字 ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'スタンプを検索';

  @override
  String get guildSettingsStickerSlotsTitle => 'スタンプスロット';

  @override
  String get guildSettingsStickerUploadTitle => 'スタンプをアップロード';

  @override
  String get guildSettingsStickerDropZone =>
      'ここにスタンプファイルをドラッグ＆ドロップしてください（一度に1つ）';

  @override
  String get guildSettingsStickerDensity => 'スタンプの表示密度';

  @override
  String get guildSettingsStickerDensityCozy => 'ゆったり';

  @override
  String get guildSettingsStickerDensityCompact => 'コンパクト';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'スタンプの読み込みに失敗しました';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'スタンプの読み込み中にエラーが発生しました。もう一度お試しください。';

  @override
  String get guildSettingsStickersSearchEmpty => '検索条件に一致するスタンプは見つかりませんでした。';

  @override
  String get guildSettingsStickerSlotsFull =>
      'スタンプの上限に達しました。既存のスタンプをいくつか削除して空きを作ってください。';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'スタンプは320x320ピクセルで保存され、$maxSize未満である必要があります。静止画像は自動的にリサイズおよび圧縮されます。アニメーションスタンプとSVGは、あらかじめ制限内に収まっている必要があります。';
  }

  @override
  String get guildSettingsStickerAddTitle => 'スタンプを追加';

  @override
  String get guildSettingsStickerEditTitle => 'スタンプを編集';

  @override
  String get guildSettingsStickerNameLabel => '名前';

  @override
  String get guildSettingsStickerNameHint => '私の素敵なスタンプ';

  @override
  String get guildSettingsStickerDescriptionLabel => '説明';

  @override
  String get guildSettingsStickerDescriptionHint => 'スタンプの説明';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'タグ ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'タグを追加';

  @override
  String get guildSettingsStickerTagAdd => '追加';

  @override
  String get guildSettingsStickerNameRequired => '名前は必須です';

  @override
  String get guildSettingsStickerNameTooShort => '名前は2文字以上で入力してください';

  @override
  String get guildSettingsStickerNameTooLong => '名前は30文字以内で入力してください';

  @override
  String get guildSettingsStickerDescriptionTooLong => '説明は500文字以内で入力してください';

  @override
  String get guildSettingsStickerCreateFailedTitle => 'スタンプを作成できませんでした';

  @override
  String get guildSettingsStickerDeleteTitle => 'スタンプを削除';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return '「$name」を削除しますか？元に戻すことはできません。';
  }

  @override
  String get guildSettingsStickerPurgeLabel => 'このスタンプをストレージとCDNから完全に削除';

  @override
  String get guildSettingsStickerDeleteFailedTitle => 'このスタンプを削除できませんでした';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Webhookを作成するには、$channelSettingsPathを開いてください。既存のすべてのWebhookは、ここで編集および整理できます。';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'BANしたユーザー';

  @override
  String get guildSettingsInvitesTableInviter => '招待者';

  @override
  String get guildSettingsInvitesTableChannel => 'チャンネル';

  @override
  String get guildSettingsInvitesTableCode => 'コード';

  @override
  String get guildSettingsInvitesTableUses => '使用回数';

  @override
  String get guildSettingsInvitesTableCreated => '作成日';

  @override
  String get guildSettingsInvitesTableExpires => '有効期限';

  @override
  String get guildSettingsAuditLogFilterUser => 'ユーザーで絞り込む';

  @override
  String get guildSettingsAuditLogFilterAction => 'アクションで絞り込む';

  @override
  String get createDm => 'DMを作成';

  @override
  String get createGroupDm => 'グループDMを作成';

  @override
  String get createDmNewMessage => '新着メッセージ';

  @override
  String get createDmSelectFriends => '友達を選択';

  @override
  String get createDmChooseFriendsSubtitle => 'メッセージを送る友達を選択してください。';

  @override
  String get createDmSearchFriends => '友達を検索';

  @override
  String get createDmNoFriendsFound => '友達が見つかりませんでした';

  @override
  String get createDmNoFriendsYet => 'まだ友達がいません';

  @override
  String get createDmClaimToStartDms => 'DMを開始するにはアカウントを登録してください。';

  @override
  String get createDmVerifyToStartDms => 'DMを開始するにはメールアドレスを確認してください。';

  @override
  String get createDmVerifyYourEmail => 'メールアドレスを確認';

  @override
  String get createDmNewGroup => '新しいグループ';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return '$userNameとの新しいグループを作成';
  }

  @override
  String get createDmConfirmNewGroup => '新しいグループの確認';

  @override
  String get createDmCreateNewGroup => '新しいグループを作成';

  @override
  String createDmRemoveFriend(String displayName) {
    return '$displayNameを削除';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'これらのユーザーを含むグループがすでに存在します。新しいグループを作成してもよろしいですか？もちろん、それでも問題ありません！';

  @override
  String get createDmNoActivityYet => 'まだアクティビティがありません';

  @override
  String get createDmSomeUsersCantBeAdded => '追加できないユーザーがいます';

  @override
  String get createDmCreateWithoutThem => 'このまま作成';

  @override
  String get createDmUnaddableIntro => '以下のメンバーはこのグループDMに追加できません:';

  @override
  String createDmUnaddableProceed(int count) {
    return '残りの$count人の受信者でグループDMを作成し、他はスキップしますか？';
  }

  @override
  String get createDmUnaddableNoneRemaining => 'グループDMを作成できる相手が残っていません。';

  @override
  String get createDmUnaddableUserNotFound => 'ユーザーが見つかりません';

  @override
  String get createDmUnaddableBlocked => 'このユーザーにはメッセージを送信できません';

  @override
  String get createDmUnaddableNotFriends => '友達リストにいません';

  @override
  String get createDmUnaddableGroupDisabled => 'グループDMへの追加を許可していません';

  @override
  String get dmListMessagesTitle => 'メッセージ';

  @override
  String get dmListDirectMessagesTitle => 'ダイレクトメッセージ';

  @override
  String get dmListFriendsButton => '友達';

  @override
  String get keybindsSearchShortcuts => 'ショートカットを検索';

  @override
  String get keybindSectionDefaults => 'デフォルト';

  @override
  String get keybindSectionMessages => 'メッセージ';

  @override
  String get keybindSectionNavigation => 'ナビゲーション';

  @override
  String get keybindSectionDragAndDrop => 'ドラッグ＆ドロップ';

  @override
  String get keybindSectionChat => 'チャット';

  @override
  String get keybindSectionVoiceAndVideo => '音声とビデオ';

  @override
  String get keybindSectionMisc => 'その他';

  @override
  String get keybindActionShowShortcutsList => 'キーボードショートカット一覧を表示';

  @override
  String get keybindActionCopyText => 'テキストをコピー';

  @override
  String get keybindActionMarkUnread => '未読にする';

  @override
  String get keybindActionFocusTextarea => 'テキスト入力欄にフォーカス';

  @override
  String get keybindActionSwitchCommunities => 'コミュニティを切り替える';

  @override
  String get keybindActionSwitchChannels => 'チャンネルを切り替える';

  @override
  String get keybindActionHistoryBack => '閲覧したチャンネル履歴を戻る';

  @override
  String get keybindActionHistoryForward => '閲覧したチャンネル履歴を進む';

  @override
  String get keybindActionJumpUnreadChannels => '未読チャンネル間を移動';

  @override
  String get keybindActionJumpMentionChannels => 'メンションがある未読チャンネル間を移動';

  @override
  String get keybindActionJumpCurrentCall => '通話に移動';

  @override
  String get keybindActionToggleLastGuildDms => '前回のコミュニティとDMを切り替え';

  @override
  String get keybindActionPreviousCommunityOrDms => '前のコミュニティまたはDMに切り替える';

  @override
  String get keybindActionNextCommunityOrDms => '次のコミュニティまたはDMに切り替える';

  @override
  String get keybindActionGoToDms => 'ダイレクトメッセージに移動';

  @override
  String get keybindActionGoToFirstCommunity => '1番目のコミュニティへ移動';

  @override
  String get keybindActionGoToSecondCommunity => '2番目のコミュニティへ移動';

  @override
  String get keybindActionGoToThirdCommunity => '3番目のコミュニティへ移動';

  @override
  String get keybindActionGoToFourthCommunity => '4番目のコミュニティへ移動';

  @override
  String get keybindActionGoToFifthCommunity => '5番目のコミュニティへ移動';

  @override
  String get keybindActionGoToSixthCommunity => '6番目のコミュニティへ移動';

  @override
  String get keybindActionGoToSeventhCommunity => '7番目のコミュニティへ移動';

  @override
  String get keybindActionGoToEighthCommunity => '8番目のコミュニティへ移動';

  @override
  String get keybindActionToggleQuickSwitcher => 'クイックスイッチャーを切り替え';

  @override
  String get keybindActionCreateOrJoinCommunity => 'コミュニティの作成または参加';

  @override
  String get keybindActionStartDragAndDrop => 'ドラッグ＆ドロップを開始';

  @override
  String get keybindActionMove => '移動';

  @override
  String get keybindActionDropItem => 'アイテムをドロップ';

  @override
  String get keybindActionCancel => 'キャンセル';

  @override
  String get keybindActionMarkCommunityRead => 'コミュニティを既読にする';

  @override
  String get keybindActionMarkChannelRead => 'チャンネルを既読にする';

  @override
  String get keybindActionStartGroupDm => 'グループDMを開始';

  @override
  String get keybindActionTogglePinnedMessages => 'ピン留めメッセージを切り替え';

  @override
  String get keybindActionToggleInbox => '受信箱の表示を切り替え';

  @override
  String get keybindActionMarkTopInboxRead => '受信箱の一番上のチャンネルを既読にする';

  @override
  String get keybindActionMarkAllInboxRead => '受信箱のすべてのチャンネルを既読にする';

  @override
  String get keybindActionToggleMemberList => 'メンバーリストまたはボイスチャットを切り替え';

  @override
  String get keybindActionToggleEmojiPicker => '絵文字ピッカーを切り替え';

  @override
  String get keybindActionToggleGifPicker => 'GIFピッカーを切り替え';

  @override
  String get keybindActionToggleStickerPicker => 'スタンプピッカーを切り替え';

  @override
  String get keybindActionScrollChatUp => 'チャットを上にスクロール';

  @override
  String get keybindActionScrollChatDown => 'チャットを下にスクロール';

  @override
  String get keybindActionJumpOldestUnread => '最も古い未読メッセージに移動';

  @override
  String get keybindActionFocusComposer => 'テキスト入力欄にフォーカスする';

  @override
  String get keybindActionUploadFile => 'ファイルをアップロード';

  @override
  String get keybindActionCopyChannelLink => 'チャンネルリンクをコピー';

  @override
  String get keybindActionToggleSavedMedia => '保存済みメディアを切り替え';

  @override
  String get keybindActionSendVoiceMessage => 'ボイスメッセージを送信';

  @override
  String get keybindActionAnswerCall => '着信に応答';

  @override
  String get keybindActionDeclineCall => '着信を拒否';

  @override
  String get keybindActionStartDmCall => 'DMやグループで通話を開始';

  @override
  String get keybindActionToggleSoundboard => 'サウンドボードを切り替え';

  @override
  String get keybindActionToggleCompactCallView => 'コンパクトな通話表示を展開または折りたたむ';

  @override
  String get keybindActionPushToTalkPriority => 'プッシュトゥトーク（優先）';

  @override
  String get keybindActionVoiceActivityPriority => '音声検出の優先';

  @override
  String get keybindActionOpenHelp => 'ヘルプを開く';

  @override
  String get keybindActionSearchMessages => 'メッセージを検索';

  @override
  String get keybindActionOpenContextMenu => 'コンテキストメニューを開く';

  @override
  String get keybindActionOpenSettings => '設定を開く';

  @override
  String get keybindActionOpenThemeStudio => 'テーマスタジオのポップアウトを開く';

  @override
  String get keybindActionZoomIn => '拡大';

  @override
  String get keybindActionZoomOut => '縮小';

  @override
  String get keybindActionZoomReset => 'ズームをリセット';

  @override
  String get clipboardPasteFailed =>
      '貼り付けられませんでした。クリップボードが空か、このアプリでの貼り付けがブロックされています。';

  @override
  String get homeQuickActionDms => 'ダイレクトメッセージ';

  @override
  String get assistantNeedsLogin => 'Open the app and sign in first.';

  @override
  String get assistantNotInVoice => '通話に参加していません。';

  @override
  String get assistantNotFound => 'Couldn\'t find that.';

  @override
  String get assistantDmsDisabled => 'このインスタンスではダイレクトメッセージが無効になっています。';

  @override
  String get assistantFailed => 'Couldn\'t complete that.';

  @override
  String get assistantOkMuted => 'マイクをミュートしました。';

  @override
  String get assistantOkUnmuted => 'マイクのミュートを解除しました。';

  @override
  String get assistantOkLeftVoice => 'ボイスチャンネルを退出しました。';

  @override
  String get assistantOkJoinedVoice => 'ボイスチャンネルに参加しています。';

  @override
  String get assistantOkStartedCall => '通話を開始します。';

  @override
  String assistantOkStatusSet(String status) {
    return 'ステータスを$statusに設定しました。';
  }

  @override
  String get assistantOkOpened => 'Opening the app.';

  @override
  String get assistantOkMessageSent => 'メッセージを送信しました。';

  @override
  String get assistantOkCustomStatusSet => 'カスタムステータスを更新しました。';

  @override
  String get assistantOkCustomStatusCleared => 'カスタムステータスをクリアしました。';

  @override
  String get guildNavbarAnnouncementChannel => 'お知らせチャンネル';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      '他のコミュニティが自分のチャンネルでフォローできる更新を投稿します';

  @override
  String get channelDetailsAnnouncementChannel => 'お知らせチャンネル';

  @override
  String get channelSettingsAnnouncementChannel => 'お知らせチャンネル';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      '他のコミュニティがこのチャンネルをフォローし、あなたが公開したメッセージのコピーを受け取れるようにします。';

  @override
  String get channelSettingsStopAnnouncementTitle => 'お知らせチャンネルを停止しますか？';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のチャンネルがこのチャンネルをフォローしています。テキストチャンネルに変換すると、それらのフォローは解除されます。',
      one: '$countつのチャンネルがこのチャンネルをフォローしています。テキストチャンネルに変換すると、そのフォローは解除されます。',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'このチャンネルをテキストチャンネルに変換すると、フォローしているすべてのチャンネルのフォローが解除されます。';

  @override
  String get channelSettingsConvertChannel => '変換';

  @override
  String get channelSettingsConvertFailed => 'このチャンネルを変換できませんでした';

  @override
  String get channelSettingsChannelHasFollowers =>
      'このチャンネルはまだ他のチャンネルにフォローされています。変換する前にそれらのフォローを解除してください。';

  @override
  String get channelMenuFollow => 'チャンネルをフォロー';

  @override
  String get channelFollowTitle => 'このチャンネルをフォローする';

  @override
  String get channelFollowBody =>
      '公開されたメッセージの送信先を選択してください。コミュニティ設定 → ウェブフックでいつでもフォローをやめることができます。';

  @override
  String get channelFollowCommunity => 'コミュニティ';

  @override
  String get channelFollowChannel => 'チャンネル';

  @override
  String get channelFollowAgeWarning =>
      'このチャンネルは年齢制限付きです。年齢制限付きチャンネルにのみアップデートを送信できます。';

  @override
  String get channelFollowContentWarning =>
      'このチャンネルにはコンテンツ警告があります。コンテンツ警告または年齢制限のあるチャンネルにのみ、アップデートを送信できます。';

  @override
  String get channelFollowHiddenHint => 'ウェブフックを管理できないコミュニティとチャンネルは非表示になります。';

  @override
  String get channelFollowEmpty =>
      'いずれのコミュニティでもウェブフックを管理できません。管理者にこのチャンネルをフォローするよう依頼してください。';

  @override
  String get channelFollowSubmit => 'フォロー';

  @override
  String get channelFollowFailed => 'このチャンネルをフォローできませんでした。';

  @override
  String get channelFollowSuccessTitle => '更新情報が届いています！';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return '$sourceNameで公開されたメッセージは#$targetNameに表示されます。';
  }

  @override
  String get channelFollowSuccessDismiss => '了解しました！';

  @override
  String get channelFollowBarrier =>
      'このチャンネルをフォローすると、選択したチャンネルでこれらのお知らせを受け取れます。';

  @override
  String get channelHeaderFollow => 'チャンネルをフォロー';

  @override
  String get chatMessagePublish => '公開';

  @override
  String get chatMessagePublished => '公開済み';

  @override
  String get chatMessagePublishConfirmTitle => 'メッセージを公開しますか？';

  @override
  String get chatMessagePublishConfirmBody =>
      'これは、このチャンネルをフォローしているすべてのチャンネルにコピーを送信します。';

  @override
  String get chatMessagePublishedToast => 'メッセージを公開しました';

  @override
  String get chatMessageAlreadyPublished => 'このメッセージはすでに公開されています。';

  @override
  String get chatMessagePublishFailedTitle => 'このメッセージを公開できませんでした';

  @override
  String get chatMessagePublishFailedBody => '問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get chatMessagePublishLimitTitle => 'ペースが速すぎます';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return '$duration後に再度公開できます。';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      '投稿頻度が速すぎます。しばらくしてからもう一度お試しください。';

  @override
  String get chatMessageDeletePublished =>
      'このチャンネルをフォローしているチャンネルに送信されたコピーも削除されます。';

  @override
  String get chatMessageEditPublishedTitle => '投稿メッセージを編集しますか？';

  @override
  String get chatMessageEditPublishedBody =>
      'このチャンネルをフォローしているチャンネルに送信されたコピーも更新されます。';

  @override
  String get chatMessageEditPublishedSave => '保存';

  @override
  String get chatMessageEditLimitTitle => 'ペースが速すぎます';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'この公開済みメッセージは、$duration後に再度編集できます。';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      '公開済みのメッセージを編集する頻度が高すぎます。しばらくしてからもう一度お試しください。';

  @override
  String get chatMessageOriginalDeleted => '[元のメッセージは削除されました]';

  @override
  String get userTagCommunity => 'コミュニティ';

  @override
  String systemFollowAdd(String username, String source) {
    return '$usernameがこのチャンネルで$sourceをフォローするよう設定しました。そちらで公開されたメッセージがここに表示されます。';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$usernameがこのチャンネルで$sourceをフォローするよう設定しました。';
  }

  @override
  String get publishNudgeNotSent => 'まだフォロワーに送信されていません。';

  @override
  String get publishNudgeHideForever => '今後表示しない';

  @override
  String get publishNudgeDismiss => '閉じる';

  @override
  String get channelSettingsFollowedChannels => 'フォロー中のチャンネル';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'このチャンネルがフォローしているお知らせチャンネルです。コピーの受信を停止するには、フォローをやめてください。';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'このコミュニティのチャンネルがフォローしているお知らせチャンネル。';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return '$guildNameの#$channelNameから';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'ソースチャンネルが利用できなくなったため、更新は一時停止されています。';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return '$nameのフォローをやめますか？';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'このチャンネルは、そのお知らせチャンネルからのコピーを受信しなくなります。';

  @override
  String get channelSettingsUnfollow => 'フォローをやめる';

  @override
  String get crosspostCommunityTitle => 'コミュニティ';

  @override
  String get crosspostGoToCommunity => 'コミュニティへ';

  @override
  String get crosspostJoinCommunity => 'コミュニティに参加';

  @override
  String get crosspostSourceFailed => 'コミュニティを読み込めませんでした。しばらくしてからもう一度お試しください。';

  @override
  String crosspostMembers(int count) {
    return '$count人のメンバー';
  }

  @override
  String crosspostOnline(int count) {
    return '$count人がオンライン';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分',
      one: '$count分',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count秒',
      one: '$count秒',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'サポートされていないチャンネルタイプ';

  @override
  String get channelUnsupportedBody => 'このバージョンのアプリは、このチャンネルタイプに対応していません。';

  @override
  String get channelDetailsUnsupportedChannel => 'サポートされていないチャンネル';

  @override
  String get forumChannelTypeForum => 'フォーラム';

  @override
  String get forumChannelTypeForumDescription => 'トピックとタグで整理された投稿';

  @override
  String get forumChannelTypeMedia => 'メディア';

  @override
  String get forumChannelTypeMediaDescription => '画像や動画を中心とした投稿';

  @override
  String get forumNewPost => '新しい投稿';

  @override
  String get forumNewMediaPost => '新しいメディア投稿';

  @override
  String get forumSearchPosts => '投稿を検索';

  @override
  String get forumViewOptions => '並べ替えと表示';

  @override
  String get forumSearchIndexing =>
      'このコミュニティの検索はまだ準備中です。準備が完了すると、ここに投稿が表示されます。';

  @override
  String get forumNoPosts => 'まだ投稿がありません';

  @override
  String get forumNoPostsHint => 'ここに最初に投稿しましょう。';

  @override
  String get forumNoSearchResults => '投稿が見つかりませんでした';

  @override
  String get forumNoSearchResultsHint => '別の言葉を試すか、タグフィルターをクリアしてください。';

  @override
  String get forumCreateFirstPost => '最初の投稿を作成';

  @override
  String get forumOlderPosts => '過去の投稿';

  @override
  String get forumPostsLoadFailed => '投稿を読み込めませんでした。';

  @override
  String get forumRetry => '再試行';

  @override
  String get forumPostPinned => 'ピン留め';

  @override
  String get forumPostLocked => 'ロック中';

  @override
  String get forumPostArchived => 'アーカイブ済み';

  @override
  String get forumPostNewBadge => '新着';

  @override
  String get forumPostStarterDeleted => '元のメッセージは削除されました。';

  @override
  String get forumPostBlockedAuthor => 'ブロックしたユーザーの投稿';

  @override
  String get threadBlockedAuthor => 'ブロックしたユーザーのスレッド';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author：$content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の新着メッセージ',
      one: '$count 件の新着メッセージ',
    );
    return '$_temp0';
  }

  @override
  String forumPostNewMessagesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new',
      one: '$count new',
    );
    return '$_temp0';
  }

  @override
  String get forumPostHasNewMessagesShort => 'New';

  @override
  String get forumPostHasNewMessages => 'New messages';

  @override
  String get forumPostReact => 'デフォルトのリアクションを追加';

  @override
  String get forumOpenPost => '投稿を開く';

  @override
  String get forumEditTags => 'タグを編集';

  @override
  String get forumSaveTags => 'タグを保存';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'タグは$count個まで選択できます。',
      one: 'タグは$count個まで選択できます。',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => '投稿をピン留め';

  @override
  String get forumUnpinPost => '投稿のピン留めを解除';

  @override
  String get forumMarkPostRead => '既読にする';

  @override
  String get forumReportPost => '投稿を報告';

  @override
  String get forumCopyPostLink => 'リンクをコピー';

  @override
  String get forumPostGuidelines => '投稿ガイドライン';

  @override
  String get forumGuidelinesPlaceholder => 'ここに何をどのように投稿すればよいかを説明しましょう。';

  @override
  String get forumPostTitle => 'タイトル';

  @override
  String get forumPostMessage => 'メッセージ';

  @override
  String get forumPostMessagePlaceholder => '投稿の最初のメッセージを入力';

  @override
  String get forumPostMediaPlaceholder => 'キャプションを追加';

  @override
  String get forumPostTags => 'タグ';

  @override
  String get forumPostTagsRequired => 'タグ（必須）';

  @override
  String get forumPostAddMedia => 'メディアを追加';

  @override
  String get forumPostAddFile => 'ファイルを追加';

  @override
  String get forumPostRemoveAttachment => '添付ファイルを削除';

  @override
  String get forumPostSubmit => '投稿';

  @override
  String get forumPostTitleRequired => '投稿にタイトルを付けてください。';

  @override
  String get forumPostMediaRequired => 'ここに投稿するには、画像または動画を1つ以上追加してください。';

  @override
  String get forumPostContentRequired => 'メッセージを入力するか、ファイルを追加してください。';

  @override
  String get forumSortLatestActivity => '最近のアクティビティ';

  @override
  String get forumSortCreationTime => '投稿日時';

  @override
  String get forumLayoutList => 'リスト表示';

  @override
  String get forumLayoutGallery => 'ギャラリー表示';

  @override
  String get forumNewPostsUnread => '新しい投稿を未読として表示';

  @override
  String get forumNewPostsUnreadDescription => '誰かが投稿を作成したときに、このチャンネルを未読にします。';

  @override
  String get forumPostSlowmode => '投稿のスローモード';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return '投稿を作成する間隔を空ける必要があります。「$bypassSlowmodePermissionLabel」権限があれば対象外になります。';
  }

  @override
  String get forumMessageSlowmode => '投稿内メッセージのスローモード';

  @override
  String get forumMessageSlowmodeDescription => '新しい投稿内のメッセージに適用されるスローモードです。';

  @override
  String get forumDefaultAutoArchive => '非アクティブ時に非表示';

  @override
  String get forumDefaultAutoArchiveDescription =>
      '新しい投稿は、この期間アクティビティがないとアーカイブされます。';

  @override
  String get forumDefaultReaction => 'デフォルトのリアクション';

  @override
  String get forumSetDefaultReaction => '絵文字を選択';

  @override
  String get forumChangeDefaultReaction => '変更';

  @override
  String get forumRemoveDefaultReaction => '削除';

  @override
  String get forumDefaultSortOrder => 'デフォルトの並べ替え順';

  @override
  String get forumDefaultLayout => 'デフォルトのレイアウト';

  @override
  String get forumTagMatchSetting => 'タグフィルター';

  @override
  String get forumTagMatchSome => '選択したタグのいずれかに一致';

  @override
  String get forumTagMatchAll => '選択したタグのすべてに一致';

  @override
  String get forumRequireTag => 'タグを必須にする';

  @override
  String get forumRequireTagDescription => '投稿を作成するときに、タグを1つ以上選択する必要があります。';

  @override
  String get forumHideMediaDownloads => 'メディアのダウンロードオプションを非表示にする';

  @override
  String get forumHideMediaDownloadsDescription =>
      '投稿内の画像と動画で、ダウンロード、ブラウザで開く、リンクをコピーを非表示にします。';

  @override
  String forumTagsTitle(int count, int max) {
    return 'タグ（$count/$max）';
  }

  @override
  String get forumTagsDescription =>
      'タグを使うと投稿を見つけたり絞り込んだりしやすくなります。管理タグを付けられるのはモデレーターのみです。';

  @override
  String get forumCreateTag => 'タグを作成';

  @override
  String get forumEditTag => 'タグを編集';

  @override
  String get forumSaveTag => 'タグを保存';

  @override
  String get forumDeleteTag => 'タグを削除';

  @override
  String get forumTagName => 'タグ名';

  @override
  String get forumTagEmoji => '絵文字';

  @override
  String get forumTagRemoveEmoji => '絵文字を削除';

  @override
  String get forumTagModerated => 'モデレーターのみ付与可能';

  @override
  String get forumTagModeratedDescription =>
      'スレッドを管理できるメンバーのみがこのタグを付けたり外したりできます。';

  @override
  String get forumTagModeratedBadge => '管理タグ';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds秒後に再び投稿できます。',
      one: '$seconds秒後に再び投稿できます。',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'P2Pモードで開始しますか？';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return '音声と映像が参加者間で直接やり取りされるため、遅延が少なくなります。他の参加者からあなたのIPアドレスが見えます。参加できるのは最大$maxParticipants人です。直接接続できない人は、誰かが通常の通話に切り替えるまで参加できません。';
  }

  @override
  String get voiceP2pStartConfirm => 'P2Pモードで開始';

  @override
  String get voiceP2pStartStandard => '通常の通話を開始';

  @override
  String get voiceP2pJoinTitle => 'P2P通話に参加しますか？';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'この通話では参加者同士が直接接続します。他の参加者からあなたのIPアドレスが見えます。参加できるのは最大$maxParticipants人です。直接接続できない場合は、誰かが通常の通話に切り替えるまで参加できません。';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'このチャンネルではP2P通話のみ利用できます。参加者同士が直接接続し、あなたのIPアドレスが見えます。参加できるのは最大$maxParticipants人です。直接接続できない場合は参加できません。';
  }

  @override
  String get voiceP2pJoinConfirm => '参加';

  @override
  String get voiceP2pAlwaysAgreeLabel => '今後は確認せず、常に同意する';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel => 'P2P通話への参加に常に同意する';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      '確認なしでP2P通話に参加します。他の参加者からあなたのIPアドレスが見えます。';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription => '直接接続。メディアは参加者間で暗号化されます。';

  @override
  String get voiceP2pSwitchToStandard => '通常の通話に切り替える';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      '通話の参加者全員が、サーバー経由の通常の通話に移動します。';

  @override
  String get voiceP2pPeerFailedDescription =>
      '直接接続できませんでした。通話から退出するか、全員を通常の通話に切り替えてください。';

  @override
  String get voiceP2pUnavailableError => '現在、P2P通話は利用できません。';

  @override
  String get voiceP2pConsentRequiredError => 'この通話はP2Pのため、参加するにはあなたの同意が必要です。';

  @override
  String get voiceChannelFullError => 'この通話は満員です。';

  @override
  String get voiceP2pScreenShareUnavailable => 'P2P通話では、このデバイスから画面共有できません。';

  @override
  String get channelMenuJoinP2p => 'P2P通話を開始';

  @override
  String get channelSettingsRtcP2pLabel => 'P2P通話のみ';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return '参加者同士が直接接続し、お互いのIPアドレスが見えます。参加する前に全員の同意が必要です。参加できるのは最大$maxParticipants人です。';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return '$name に直接接続できません';
  }

  @override
  String get favoritesRenameCategory => 'カテゴリ名を変更';

  @override
  String get friendAcceptFailedTitle => '友達リクエストを承認できませんでした';

  @override
  String get friendAcceptUnavailable =>
      'この友達リクエストは利用できなくなりました。画面を更新してもう一度お試しください。';

  @override
  String get friendAcceptClaimToAccept => '友達リクエストを承認するには、アカウント登録を完了してください。';

  @override
  String get friendAcceptFailedMessage => '友達リクエストを承認できませんでした。もう一度お試しください。';

  @override
  String get friendCancelFailedTitle => '友達リクエストをキャンセルできませんでした';

  @override
  String get friendIgnoreFailedTitle => '友達リクエストを無視できませんでした';

  @override
  String get friendIgnoreFailedMessage => '友達リクエストを無視できませんでした。もう一度お試しください。';

  @override
  String get friendRemoveFailedTitle => '友達を削除できませんでした';

  @override
  String get friendRemoveFailedMessage => '友達を削除できませんでした。もう一度お試しください。';

  @override
  String get userBlockFailedTitle => 'ユーザーをブロックできませんでした';

  @override
  String get userBlockSystemAccount => 'このアカウントをブロックすることはできません。';

  @override
  String get userBlockFailedMessage => 'このユーザーをブロックできませんでした。もう一度お試しください。';

  @override
  String get userUnblockFailedTitle => 'ユーザーのブロックを解除できませんでした';

  @override
  String get userUnblockFailedMessage => 'このユーザーのブロックを解除できませんでした。もう一度お試しください。';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return '$userNameへの友達リクエストをキャンセルしますか？';
  }

  @override
  String get errorSomethingWentWrongTitle => '問題が発生しました';

  @override
  String get errorUnexpectedTryAgain => '予期せぬエラーが発生しました。もう一度お試しください。';

  @override
  String get errorTwoFactorRequiredTitle =>
      'Two-factor authentication required';

  @override
  String get errorTwoFactorRequiredMessage =>
      'This community requires two-factor authentication for moderation actions. Set up 2FA on your account to continue.';

  @override
  String get errorTwoFactorRequiredSetUp => 'Set up 2FA';

  @override
  String get memberRolesUpdateFailed =>
      'Couldn\'t update this member\'s roles. Try again.';

  @override
  String get errorMessagingPausedTitle => 'メッセージ機能は一時停止中です';

  @override
  String get errorMessagingPausedMessage =>
      'アカウントのメッセージ機能は一時停止中です。メールでご案内しているかんたんな手続きを済ませると、再開できます。';

  @override
  String get errorFeatureDisabledTitle => 'この機能は一時的に利用できません';

  @override
  String get errorFeatureDisabledMessage => 'この機能は一時停止されています。後でもう一度お試しください。';

  @override
  String get dmErrorStartConversationTitle => '会話を開始できませんでした';

  @override
  String get dmErrorCannotMessageMessage =>
      '相手があなたからのメッセージを受け付けていないか、共通のコミュニティがない可能性があります。';

  @override
  String get dmErrorUnknownUserMessage => 'このユーザーは存在しません。画面を更新してもう一度お試しください。';

  @override
  String get dmErrorClaimMessage => 'ダイレクトメッセージを開始する前に、アカウントを登録する必要があります。';

  @override
  String get dmErrorVerifyEmailMessage => 'ダイレクトメッセージを開始する前に、メールアドレスの確認が必要です。';

  @override
  String get dmErrorTooManyRecipientsTitle => 'このグループは人数が多すぎます';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'グループDMの参加人数上限を超えています。数人を削除してから、もう一度お試しください。';

  @override
  String get dmErrorMaxGroupDmsTitle => 'グループDMの上限に達しました';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'あなた、または追加しようとしているメンバーの誰かが、グループDMを最大数まで開いています。いずれかのグループDMから退出してから、もう一度お試しください。';

  @override
  String get groupDmAddFailedTitle => 'グループに追加できませんでした';

  @override
  String get groupDmInviteFailedTitle => '招待リンクを作成できませんでした';

  @override
  String get dmCloseFailedTitle => 'DMを閉じられませんでした';

  @override
  String get groupDmLeaveFailedTitle => 'グループを退出できませんでした';

  @override
  String get inviteJoinFailedTitle => 'コミュニティに参加できませんでした';

  @override
  String get inviteErrorPausedMessage => '管理者が招待を一時停止しました。現在参加することはできません。';

  @override
  String get inviteErrorAtCapacityTitle => 'コミュニティの定員に達しました';

  @override
  String get inviteErrorAtCapacityMessage =>
      'このコミュニティはメンバーの上限に達したため、現在、新しいメンバーを受け付けていません。';

  @override
  String get inviteErrorPresenceTitle => 'ゲートウェイ接続が必要です';

  @override
  String get inviteErrorPresenceMessage =>
      '一時的な招待を使うにはリアルタイム接続が必要です。接続を確認して、もう一度お試しください。';

  @override
  String get inviteErrorBannedTitle => 'BANされています';

  @override
  String get inviteErrorBannedMessage => 'このコミュニティからBANされているため、参加できません。';

  @override
  String get inviteErrorIpBannedTitle => 'IPアドレスがBANされています';

  @override
  String get inviteErrorIpBannedMessage =>
      'このコミュニティからIPアドレスがBANされているため、参加できません。';

  @override
  String get inviteErrorClaimTitle => 'アカウント認証が必要です';

  @override
  String get inviteErrorClaimMessage => 'まずアカウントにメールアドレスとパスワードを追加してください。';

  @override
  String get leaveCommunityFailedTitle => 'コミュニティを退出できませんでした';

  @override
  String get leaveCommunityFailedMessage =>
      '今はコミュニティを退出できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get chatSendFailedTitle => 'メッセージを送信できませんでした';

  @override
  String get chatSendFailedMessage => 'もう一度メッセージを送信してください。';

  @override
  String get chatSendTooQuickTitle => 'メッセージの送信ペースが速すぎます';

  @override
  String get chatRateLimitedMessage => 'ペースが速すぎます。少し時間をおいてからもう一度お試しください。';

  @override
  String get chatMatureContentTitle => '成人向けコンテンツは許可されていません';

  @override
  String get chatMatureContentGuildMessage =>
      'このチャンネルは成人向けコンテンツとして指定されていません。成人向けコンテンツは、成人向けコンテンツとして指定されたチャンネルでのみ送信できます。必要に応じて、モデレーターにこのチャンネルの更新を依頼してください。';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'あなたまたはメッセージの相手が、ダイレクトメッセージでセンシティブなメディアをブロックする設定にしています。どちらも $settingsPath で変更できます。';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'このグループは成人向けコンテンツの対象ではありません。グループの全員が18歳以上であれば、グループオーナーがグループ設定で成人向けコンテンツをオンにできます。';

  @override
  String get chatFileTooLargeTitle => 'ファイルサイズが大きすぎます';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'アップロードしようとしているファイルの中に、1ファイルあたりの最大サイズ$maxSizeを超過しているものがあります。';
  }

  @override
  String get chatHeavyTitle => 'ちょっと多すぎます';

  @override
  String get chatReactionsHeavyMessage =>
      'リアクションが多すぎます。これ以上追加するには、いくつかのリアクションを削除してください。';

  @override
  String get chatReactionTimedOut => 'タイムアウト中は新しいリアクションを追加できません。';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count個のファイル',
      one: '$count個のファイル',
    );
    return '一度にアップロードできるのは$_temp0までです。ファイルを減らしてもう一度お試しください。';
  }

  @override
  String get chatEditTooQuickTitle => 'メッセージの編集ペースが速すぎます';

  @override
  String get chatEditFailedMessage => 'もう一度メッセージを編集してください。';

  @override
  String get chatDeleteTooQuickTitle => 'メッセージの削除ペースが速すぎます';

  @override
  String get chatDeleteTooQuickMessage => '続けてメッセージを削除する前に、少し時間をおいてください。';

  @override
  String get chatDeleteFailedTitle => 'メッセージを削除できませんでした';

  @override
  String get chatDeleteFailedMessage => 'もう一度メッセージの削除をお試しください。';

  @override
  String get chatAttachmentDeleteFailedTitle => '添付ファイルを削除できませんでした';

  @override
  String get chatAttachmentDeleteFailedMessage => 'その添付ファイルをもう一度削除してみてください。';

  @override
  String get chatAltTextFailedTitle => '代替テキストを更新できませんでした';

  @override
  String get chatAltTextUnknownMessage => 'このメッセージはもう存在しません。';

  @override
  String get chatAltTextNoPermission => 'このメッセージは編集できません。';

  @override
  String get chatAltTextUnavailable => '編集は一時的に利用できません。しばらくしてからもう一度お試しください。';

  @override
  String get chatAltTextFailedMessage => '代替テキストを更新できませんでした。もう一度お試しください。';

  @override
  String get chatPinFailedTitle => 'メッセージのピン留めに失敗しました';

  @override
  String get chatUnpinFailedTitle => 'メッセージのピン留めを解除できませんでした';

  @override
  String get chatPinFailedMessage => '問題が発生しました。後でもう一度お試しください。';

  @override
  String get chatPinBlockedMessage => '現在、このユーザーとやり取りすることはできません。';

  @override
  String get bookmarkLimitTitle => 'ブックマークの上限に達しました';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
      one: '$count件',
    );
    return 'ブックマークが$_temp0に達しています。追加するには1件削除してください。';
  }

  @override
  String get savedMediaLimitTitle => '保存済みメディアの上限に達しました';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件',
      one: '$count件',
    );
    return '保存済みメディアが上限の$_temp0に達しています。追加するには1件削除してください。';
  }

  @override
  String get errorContentBlockedTitle => 'コンテンツがブロックされました';

  @override
  String get errorContentBlockedMessage =>
      '安全システムによって不適切な操作と判断されたため、処理を完了できませんでした。誤りだと思われる場合は、サポートにお問い合わせください。';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      '安全システムによって不適切な操作と判断されたため、処理を完了できませんでした。誤りだと思われる場合は、このインスタンスの管理者にお問い合わせください。';

  @override
  String get channelDeletedToast => 'チャンネルを削除しました';

  @override
  String get categoryDeletedToast => 'カテゴリを削除しました';

  @override
  String get channelDeleteNoPermissionTitle => 'これを削除できません';

  @override
  String get channelDeleteNoPermissionChannel => 'このチャンネルを削除する権限がありません。';

  @override
  String get channelDeleteNoPermissionCategory => 'このカテゴリを削除する権限がありません。';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'すでに削除されています';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'このチャンネルは存在しません。すでに削除された可能性があります。';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'このカテゴリは存在しません。すでに削除された可能性があります。';

  @override
  String get channelDeleteFailedChannelTitle => 'このチャンネルを削除できませんでした';

  @override
  String get channelDeleteFailedCategoryTitle => 'このカテゴリを削除できませんでした';

  @override
  String get channelPermissionsUpdateFailedTitle => 'チャンネル権限を更新できませんでした';

  @override
  String get channelSettingsSaveFailedTitle => 'チャンネル設定を保存できませんでした';

  @override
  String get emojiSlotsFullTitle => '利用可能な絵文字スロットがありません';

  @override
  String get stickerSlotsFullTitle => '利用可能なスタンプスロットがありません';

  @override
  String get emojiSomeFailedMessage =>
      'これらのファイルを確認し、より小さい画像またはシンプルな画像でもう一度お試しください。';

  @override
  String get emojiNameInvalidCharacters => '絵文字名に使用できるのは、英字、数字、アンダースコアのみです。';

  @override
  String get emojiErrorGoneTitle => 'この絵文字はすでに削除されています';

  @override
  String get emojiRenameGoneMessage => '削除された可能性があります。名前は以前のものに戻されました。';

  @override
  String get emojiRenameNoPermissionTitle => 'この絵文字の名前は変更できません';

  @override
  String get emojiRenameNoPermissionMessage =>
      'この絵文字の名前を変更する権限がありません。名前は以前のものに戻されました。';

  @override
  String get emojiRenameRateLimitedMessage => 'しばらく待ってから、もう一度名前の変更をお試しください。';

  @override
  String get emojiRenameFailedMessage => '名前は以前のものに戻されました。しばらくしてからもう一度お試しください。';

  @override
  String get emojiDeleteGoneMessage => 'すでに削除されているようです。';

  @override
  String get emojiDeleteNoPermissionTitle => 'この絵文字は削除できません';

  @override
  String get emojiDeleteNoPermissionMessage => 'この絵文字を削除する権限がありません。';

  @override
  String get emojiDeleteRateLimitedMessage => 'しばらく待ってから、もう一度削除をお試しください。';

  @override
  String get stickerTooLargeTitle => 'スタンプが大きすぎます';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'アップロードサービスにより、このスタンプは$maxSizeより大きいと判断されました。より小さいファイル、よりシンプルな画像、またはより短いアニメーションをお試しください。';
  }

  @override
  String get stickerCreateFailedMessage =>
      'このスタンプの準備中に問題が発生しました。別のファイルをお試しいただくか、しばらくしてからもう一度お試しください。';

  @override
  String get stickerUpdateFailedTitle => 'このスタンプを更新できませんでした';

  @override
  String get moderationTimeoutFailed => 'メンバーのタイムアウトに失敗しました。もう一度お試しください。';

  @override
  String get moderationRemoveTimeoutFailed => 'タイムアウトの解除に失敗しました。もう一度お試しください。';

  @override
  String get moderationKickFailed => 'メンバーをキックできませんでした。もう一度お試しください。';

  @override
  String get moderationBanFailed => 'メンバーをBANできませんでした。もう一度お試しください。';

  @override
  String get transferOwnershipFailedTitle => '所有権を移行できませんでした';

  @override
  String transferOwnershipFailedMessage(String username) {
    return '現在、$username に所有権を移行できません。';
  }

  @override
  String get revokeBanFailedTitle => 'BANを解除できませんでした';

  @override
  String get voiceModerationNoPermissionTitle => '実行できません';

  @override
  String get voiceModerationNoPermissionMessage => 'このメンバーに対してこの操作を行う権限がありません。';

  @override
  String get voiceModerationLeftTitle => 'このメンバーは通話から退出しました';

  @override
  String get voiceModerationLeftMessage => 'このメンバーはすでにボイスチャンネルに接続していません。';

  @override
  String get voiceModerationUnknownMemberTitle => 'メンバーが見つかりません';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'このメンバーはコミュニティにいません。画面を更新して、もう一度お試しください。';

  @override
  String get voiceJoinTimedOut => 'タイムアウト中は参加できません。';

  @override
  String get voiceJoinClaimAccount => 'このボイスチャンネルに参加するには、アカウントを登録してください。';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      '1対1の通話を開始、または参加するにはアカウントを登録してください。';

  @override
  String get voiceJoinUserLimit =>
      'このボイスチャンネルはユーザー数の上限に達しました。しばらくしてからもう一度お試しいただくか、別のチャンネルに参加してください。';

  @override
  String get voiceJoinConnectionLimit => 'このボイスチャンネルの接続上限に達しました。';

  @override
  String get voiceJoinChannelUnavailable => 'このボイスチャンネルは利用できなくなりました。';

  @override
  String get avatarUploadFailedTitle => 'アバターをアップロードできませんでした';

  @override
  String get bannerUploadFailedTitle => 'バナーをアップロードできませんでした';

  @override
  String get animatedImageUseStatic => '代わりに静止画像をアップロードしてください。';

  @override
  String get passkeyDeleteFailedTitle => 'パスキーを削除できませんでした';

  @override
  String get premiumPaymentsUnavailableTitle => 'お支払いを利用できません';

  @override
  String get premiumPaymentsUnavailableMessage =>
      '現在、お支払いはご利用いただけません。しばらくしてからもう一度お試しください。';

  @override
  String get premiumNoSubscriptionTitle => '有効なサブスクリプションがありません';

  @override
  String get premiumNoSubscriptionMessage =>
      'このアカウントで有効なサブスクリプションが見つかりませんでした。画面を更新してもう一度お試しください。';

  @override
  String get premiumAlreadyCancelingTitle => 'キャンセル設定済み';

  @override
  String get premiumAlreadyCancelingMessage =>
      'サブスクリプションはすでに、請求期間の終了時にキャンセルされる設定になっています。';

  @override
  String get premiumNotCancelingTitle => 'サブスクリプションはキャンセル予定になっていません';

  @override
  String get premiumNotCancelingMessage =>
      'サブスクリプションはキャンセル予定になっていないため、再開できるものはありません。';

  @override
  String get premiumCancelFailedTitle => 'サブスクリプションをキャンセルできませんでした';

  @override
  String get premiumCancelFailedMessage =>
      'サブスクリプションのキャンセル中に問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get premiumReactivateFailedTitle => 'サブスクリプションを再開できませんでした';

  @override
  String get premiumReactivateFailedMessage =>
      'サブスクリプションの再開中に問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get premiumRefundConfirmTitle => '最新の購入を返金しますか？';

  @override
  String get premiumRefundConfirmBody =>
      '最新の請求書が返金され、関連するサブスクリプションはすべてキャンセルされます。今後30日間は、ご自身で再度返金することはできません。';

  @override
  String get premiumRefundConfirm => '購入を返金';

  @override
  String get premiumRefundIssuedToast => '返金しました。反映されるまで数営業日かかる場合があります。';

  @override
  String get premiumRefundOutsideWindowTitle => '返金期間外です';

  @override
  String get premiumRefundOutsideWindowMessage =>
      '最新のご購入は返金期間を過ぎています。請求に関する問題については、サポートにお問い合わせください。';

  @override
  String get premiumRefundCooldownTitle => '最近返金を受けたばかりです';

  @override
  String get premiumRefundCooldownMessage =>
      '最近、セルフサービスによる返金をご利用になりました。クールダウン期間が終了すると、再度返金できます。';

  @override
  String get premiumRefundNothingTitle => '返金できるものはありません';

  @override
  String get premiumRefundNothingMessage => 'このアカウントには、返金できる最近の購入が見つかりませんでした。';

  @override
  String get premiumRefundFailedTitle => 'この購入を返金できませんでした';

  @override
  String get premiumRefundFailedMessage =>
      '返金処理中に問題が発生しました。繰り返し発生する場合は、サポートにお問い合わせください。';

  @override
  String get premiumVerifyEmailTitle => 'まずメールアドレスを確認してください';

  @override
  String premiumVerifyEmailBody(String productName) {
    return '$productNameを購入する前に、メールアドレスの確認が必要です。';
  }

  @override
  String get premiumCheckoutBlockedTitle => '購入手続きを利用できません';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'このアカウントでは購入手続きがブロックされています。サポートが必要な場合は、$supportEmailまでお問い合わせください。';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'このアカウントでは購入手続きがブロックされています。';

  @override
  String splashGatewayUnreachable(String domain) {
    return '$domain に接続できません。インターネット接続を確認して、もう一度お試しください。';
  }

  @override
  String get appLockSettingTitle => 'App lock';

  @override
  String get appLockConfigure => 'Configure';

  @override
  String appLockSettingDescription(String productName) {
    return '$productName asks for your PIN after it has been in the background for the time you choose. App lock applies to every account on this device.';
  }

  @override
  String get appLockTimeoutLabel => 'Lock after';

  @override
  String get appLockTimeoutImmediately => 'Immediately';

  @override
  String get appLockTimeoutThirtySeconds => '30 seconds';

  @override
  String get appLockTimeoutOneMinute => '1 minute';

  @override
  String get appLockTimeoutFiveMinutes => '5 minutes';

  @override
  String get appLockTimeoutFifteenMinutes => '15 minutes';

  @override
  String get appLockTimeoutOneHour => '1 hour';

  @override
  String get appLockTurnOff => 'Turn off app lock';

  @override
  String get appLockTurnOffConfirmTitle => 'Turn off app lock?';

  @override
  String appLockTurnOffConfirmBody(String productName) {
    return '$productName will open without asking for your PIN.';
  }

  @override
  String get appLockEnterCurrentPinTitle => 'Enter your PIN';

  @override
  String appLockEnterCurrentPinSubtitle(int digits) {
    return 'Enter your current $digits-digit PIN to continue.';
  }

  @override
  String get appLockSetPinTitle => 'Set a PIN';

  @override
  String appLockCreatePinSubtitle(int digits) {
    return 'Choose a $digits-digit PIN.';
  }

  @override
  String get appLockConfirmPinSubtitle => 'Enter the PIN again to confirm';

  @override
  String get appLockPinMismatch => 'The PINs don\'t match. Try again.';

  @override
  String get appLockTooManyAttemptsShort =>
      'Too many attempts. Wait before trying again.';

  @override
  String appLockUnlockTitle(String productName) {
    return 'Unlock $productName';
  }

  @override
  String appLockUnlockSubtitlePin(int digits) {
    return 'Enter your $digits-digit PIN';
  }

  @override
  String appLockCooldownMessage(String time) {
    return 'Too many attempts. Try again in $time.';
  }

  @override
  String get appLockWrongPin => 'Incorrect PIN';

  @override
  String get appLockForgotPin => 'Forgot PIN? Sign out';

  @override
  String get appLockSignOutConfirmTitle => 'Sign out and turn off app lock?';

  @override
  String get appLockSignOutConfirmBody =>
      'Every account on this device will be signed out and app lock will be turned off.';

  @override
  String appLockBiometricReason(String productName) {
    return 'Unlock $productName';
  }

  @override
  String get appLockPinFieldLabel => 'PIN';

  @override
  String get appLockBiometricFailed => 'That didn\'t match. Try again.';

  @override
  String get appLockBiometricFaceId => 'Face ID';

  @override
  String get appLockBiometricFaceUnlock => 'face unlock';

  @override
  String get appLockBiometricFingerprint => 'fingerprint';

  @override
  String get appLockBiometricTouchId => 'Touch ID';

  @override
  String get appLockBiometricGeneric => 'biometrics';

  @override
  String appLockUseBiometric(String method) {
    return 'Use $method';
  }

  @override
  String appLockUnlockSubtitleWithBiometric(String method) {
    return 'Use $method or enter your PIN';
  }

  @override
  String appLockBiometricSwitchLabel(String method) {
    return 'Unlock with $method';
  }

  @override
  String get appLockSetPinButton => 'Set PIN';

  @override
  String get appLockChangePinButton => 'Change PIN';

  @override
  String appLockRowDescription(String productName) {
    return 'Require a PIN to open $productName';
  }

  @override
  String appLockRowDescriptionEnabled(String duration) {
    return 'On. Locks after $duration in the background.';
  }

  @override
  String appLockRowDescriptionEnabledImmediately(String productName) {
    return 'On. Locks as soon as you leave $productName.';
  }

  @override
  String appLockRowDescriptionWithBiometric(String method, String productName) {
    return 'Require a PIN or $method to open $productName';
  }

  @override
  String get appLockBiometricSwitchHint => 'Your PIN still works too';

  @override
  String appLockBiometricEither(String first, String second) {
    return '$first or $second';
  }

  @override
  String get voiceDiagnosticsCopy => 'Copy voice diagnostics';

  @override
  String get voiceDiagnosticsCopyDescription =>
      'Share with the developers to help fix call issues';

  @override
  String get voiceDiagnosticsCopied => 'Copied voice diagnostics to clipboard';

  @override
  String get voiceDiagnosticsInCallHint => 'In a call';

  @override
  String get oxygenUpdateAvailable => 'Update available';

  @override
  String get oxygenUpdating => 'Updating…';

  @override
  String oxygenUpdatingProgress(int percent) {
    return 'Updating… $percent%';
  }

  @override
  String get desktopDownloadsView => 'View downloads';

  @override
  String desktopDownloadsViewActive(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString downloads in progress',
      one: '$countString download in progress',
    );
    return 'View downloads. $_temp0';
  }

  @override
  String get desktopDownloadsTitle => 'Downloads';

  @override
  String get desktopDownloadsClear => 'Clear list';

  @override
  String get desktopDownloadsShowInFolder => 'Show in folder';

  @override
  String get desktopDownloadsCancel => 'Cancel download';

  @override
  String get desktopDownloadsRemove => 'Remove from list';

  @override
  String get desktopDownloadsCompleted => 'Completed';

  @override
  String get desktopDownloadsCancelled =>
      'Cancelled. The partial file was deleted.';

  @override
  String get desktopDownloadsFileMissing => 'The file was moved or deleted.';

  @override
  String get desktopDownloadsFailed => 'Failed';

  @override
  String get desktopDownloadsStarting => 'Starting';

  @override
  String desktopDownloadsProgress(String progress, String total) {
    return '$progress of $total';
  }

  @override
  String get desktopDownloadCompleteToast => 'Download complete';

  @override
  String desktopTrayShow(String productName) {
    return 'Show $productName';
  }

  @override
  String desktopTrayHide(String productName) {
    return 'Hide $productName';
  }

  @override
  String desktopBadgeUnreadMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Unread messages: $countString';
  }

  @override
  String get desktopTrayOpenSettings => 'Open settings';

  @override
  String get desktopTrayStatus => 'Status';

  @override
  String get desktopTrayAccounts => 'Accounts';

  @override
  String get desktopTrayMuteMic => 'Mute microphone';

  @override
  String get desktopTrayUnmuteMic => 'Unmute microphone';

  @override
  String get desktopTrayDeafen => 'Deafen';

  @override
  String get desktopTrayUndeafen => 'Undeafen';

  @override
  String desktopTrayDisconnectFrom(String channel) {
    return 'Disconnect from $channel';
  }

  @override
  String get desktopTrayDisconnectVoice => 'Disconnect from voice';

  @override
  String get desktopTrayCheckForUpdates => 'Check for updates';

  @override
  String desktopTrayUpdateNow(String productName) {
    return 'Update $productName now';
  }

  @override
  String get desktopTrayCopyBuildInfo => 'Copy build info';

  @override
  String desktopTrayRestart(String productName) {
    return 'Restart $productName';
  }

  @override
  String desktopTrayQuit(String productName) {
    return 'Quit $productName';
  }

  @override
  String get userSettingsNavDesktop => 'Desktop';

  @override
  String get desktopSettingsWindowSectionTitle => 'Desktop window';

  @override
  String get desktopSettingsShowTrayIcon => 'Show system tray icon';

  @override
  String get desktopSettingsShowMenuBarIcon => 'Show menu bar icon';

  @override
  String get desktopSettingsMinimizeToTray => 'Minimize to tray';

  @override
  String get desktopSettingsMinimizeToMenuBar => 'Minimize to menu bar';

  @override
  String get desktopSettingsCloseToTray => 'Close to tray';

  @override
  String get desktopSettingsCloseToMenuBar => 'Close to menu bar';

  @override
  String get desktopSettingsLaunchAtLogin => 'Launch at login';

  @override
  String get desktopSettingsStartMinimized => 'Start minimized';

  @override
  String get desktopSettingsStartMinimizedTrayDescription =>
      'When launched at login, start in the system tray instead of opening the window';

  @override
  String get desktopSettingsStartMinimizedMenuBarDescription =>
      'When launched at login, start in the menu bar instead of opening the window';

  @override
  String get desktopSettingsRememberWindowState =>
      'Remember window size and position';

  @override
  String get desktopSettingsColoredTrayIcon => 'Use colored tray icon';

  @override
  String get desktopSettingsColoredTrayIconDescription =>
      'Show the full-color icon instead of a monochrome one that matches your taskbar.';

  @override
  String get desktopSettingsUnreadLauncherBadge =>
      'Badge the app icon for unread messages';

  @override
  String get desktopSettingsUnreadLauncherBadgeDescription =>
      'Linux taskbars can only show a number, so unread messages without mentions show as 1. Mentions always show their count.';

  @override
  String get desktopSettingsDarkTaskbarBadge => 'Use dark taskbar badge';

  @override
  String get desktopSettingsDarkTaskbarBadgeDescription =>
      'Draw the unread badge on the taskbar button in dark gray instead of red.';

  @override
  String get desktopSettingsUseNativeTitleBar => 'Use native title bar';

  @override
  String get desktopSettingsRestartRequiredDescription =>
      'Takes effect after you restart the app.';

  @override
  String get desktopSettingsTrayIconColorTitle => 'Tray icon color';

  @override
  String get desktopSettingsTrayIconColorColoredNotice =>
      'Turn off the colored tray icon to choose a color here.';

  @override
  String get desktopSettingsTrayIconColorAuto => 'Match the taskbar';

  @override
  String get desktopSettingsTrayIconColorAutoDescription =>
      'Pick white or black from the color of your taskbar or panel.';

  @override
  String get desktopSettingsTrayIconColorWhite => 'White';

  @override
  String get desktopSettingsTrayIconColorBlack => 'Black';

  @override
  String get desktopBadgeUnreadMessagesNoCount => 'Unread messages';

  @override
  String get notificationsUnreadMessageBadgeLabel =>
      'Enable unread message badge';

  @override
  String get keybindActionPushToTalk => 'Push to talk';

  @override
  String get keybindActionPushToMute => 'Push to mute';

  @override
  String get keybindActionToggleVoiceActivity =>
      'Toggle voice activity / push-to-talk';

  @override
  String get keybindRecorderSemanticLabel => 'Record keybind';

  @override
  String get keybindRecorderRecording =>
      'Press a key combination or mouse button…';

  @override
  String get keybindRecorderUnassigned => 'Not assigned';

  @override
  String get keybindMouseButtonLeft => 'Left mouse button';

  @override
  String get keybindMouseButtonMiddle => 'Middle mouse button';

  @override
  String get keybindMouseButtonRight => 'Right mouse button';

  @override
  String get keybindMouseButtonBack => 'Mouse back button';

  @override
  String get keybindMouseButtonForward => 'Mouse forward button';

  @override
  String keybindMouseButtonNumber(int button) {
    return 'Mouse button $button';
  }

  @override
  String get keybindsCustomSectionTitle => 'Custom keybinds';

  @override
  String get keybindsCustomSectionDescription =>
      'Add your own keybinds. A custom keybind replaces the built-in shortcut for the same action.';

  @override
  String get keybindsAddKeybind => 'Add keybind';

  @override
  String get keybindsRemoveKeybind => 'Remove keybind';

  @override
  String get keybindsChooseAction => 'Choose an action';

  @override
  String get keybindsDisableBuiltinLabel => 'Disable built-in shortcuts';

  @override
  String get keybindsDisableBuiltinDescription =>
      'Only your custom keybinds will work.';

  @override
  String get keybindsSyncAcrossDevicesLabel => 'Sync keybinds across devices';

  @override
  String get keybindsSyncAcrossDevicesDescription =>
      'Use the same custom keybinds and push-to-talk settings on every device signed in to this account.';

  @override
  String get audioAndVideoInputModeTitle => 'Input mode';

  @override
  String get audioAndVideoPushToTalkLabel => 'Push-to-talk';

  @override
  String get audioAndVideoPushToTalkDescription =>
      'Your microphone only transmits while you hold the push-to-talk key and the app is focused.';

  @override
  String get audioAndVideoPushToTalkKeybindLabel => 'Push-to-talk keybind';

  @override
  String get audioAndVideoReleaseDelayLabel => 'Release delay';

  @override
  String get audioAndVideoReleaseDelayDescription =>
      'How long your microphone stays on after you let go of the key.';

  @override
  String audioAndVideoReleaseDelayMilliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String audioAndVideoReleaseDelaySeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get audioAndVideoAutoActivityThresholdLabel =>
      'Auto-set activity threshold';

  @override
  String get audioAndVideoAutoActivityThresholdDescription =>
      'Turn off to choose how loud you need to be before your microphone transmits.';

  @override
  String get audioAndVideoActivityThresholdLabel => 'Activity threshold';

  @override
  String get audioAndVideoActivityThresholdDescription =>
      'Your microphone transmits when your input is above this level. Use the mic test to check your levels.';

  @override
  String get audioAndVideoShowConnectionIdsLabel => 'Show connection IDs';

  @override
  String get audioAndVideoShowConnectionIdsDescription =>
      'Show the connection ID in the voice connection panel, useful when reporting call problems.';

  @override
  String get advancedSettingDisableScreenSharePipLabel =>
      'Disable picture-in-picture popout for screen shares';

  @override
  String get advancedSettingScreenShareAv1OptInLabel =>
      'Allow AV1 screen sharing';

  @override
  String get advancedSettingScreenShareHevcOptInLabel =>
      'Allow H.265 (HEVC) screen sharing';

  @override
  String get advancedSettingScreenShareOptInDescription =>
      'Off by default because it may cause compatibility issues for viewers.';

  @override
  String get entranceSoundSectionTitle => 'Entrance sound';

  @override
  String get entranceSoundSectionDescription =>
      'Play a short sound for everyone when you join a voice channel.';

  @override
  String get entranceSoundUnavailable =>
      'Custom entrance sounds aren\'t available on your account.';

  @override
  String get entranceSoundLoadFailed => 'Couldn\'t load your entrance sounds.';

  @override
  String get entranceSoundUploadFailed =>
      'Couldn\'t upload that sound. Use an MP3, OGG, M4A or WAV clip up to 5.2 seconds.';

  @override
  String get entranceSoundUpdateFailed =>
      'Couldn\'t update your entrance sound.';

  @override
  String get entranceSoundTooLarge => 'That file is larger than 1 MB.';

  @override
  String get entranceSoundAppliesTo => 'Applies to';

  @override
  String get entranceSoundScopeGlobal => 'All communities and DMs';

  @override
  String get entranceSoundScopeGlobalDescription =>
      'Used by default unless a community or DM sound overrides it.';

  @override
  String get entranceSoundScopeGuilds => 'All communities';

  @override
  String get entranceSoundScopeGuildsDescription =>
      'Used in communities that do not have their own sound.';

  @override
  String get entranceSoundScopeDms => 'Direct messages';

  @override
  String get entranceSoundScopeDmsDescription =>
      'Used for all direct-message calls.';

  @override
  String get entranceSoundScopeGuildDescription =>
      'Used only in this community.';

  @override
  String get entranceSoundNone => 'No sound';

  @override
  String entranceSoundDuration(String seconds) {
    return '$seconds s';
  }

  @override
  String get entranceSoundPreview => 'Play sound';

  @override
  String get entranceSoundDelete => 'Delete from library';

  @override
  String get entranceSoundUpload => 'Upload new';

  @override
  String entranceSoundLibraryCount(int count, int max) {
    return 'Library: $count of $max';
  }

  @override
  String get streamerModeSectionTitle => 'Streamer mode';

  @override
  String get streamerModeSectionDescription =>
      'Hide personal details and quiet the app while you stream or share your screen.';

  @override
  String get streamerModeEnableLabel => 'Enable streamer mode';

  @override
  String get streamerModeAutoEnableLabel =>
      'Automatically enable streamer mode';

  @override
  String get streamerModeAutoEnableDescription =>
      'Turns on when OBS or XSplit is running.';

  @override
  String get streamerModeHidePersonalLabel => 'Hide personal information';

  @override
  String get streamerModeHidePersonalDescription =>
      'Hides your email, profile connections and notes.';

  @override
  String get streamerModeHideInviteLinksLabel => 'Hide invite links';

  @override
  String get streamerModeHideInviteLinksDescription =>
      'Invite links are hidden but can still be copied.';

  @override
  String get streamerModeDisableSoundsLabel => 'Disable all sound effects';

  @override
  String get streamerModeDisableNotificationsLabel => 'Disable notifications';

  @override
  String get streamerModeNagbarMessage =>
      'Streamer mode is on. Personal details are hidden.';

  @override
  String get streamerModeNagbarDisable => 'Turn off';

  @override
  String get languageAndTimeRegionalFormatTitle => 'Regional format';

  @override
  String get languageAndTimeRegionalFormatDescription =>
      'Dates, times and numbers follow this format. Prices stay in the currency of your billing country.';

  @override
  String get languageAndTimeRegionalFormatSearch => 'Search formats…';

  @override
  String get languageAndTimeRegionalFormatSameAsLanguage => 'Same as language';

  @override
  String get languageAndTimeRegionalFormatSystem => 'System format';

  @override
  String get languageAndTimeDateFormatTitle => 'Date format';

  @override
  String get languageAndTimeDateFormatAuto => 'Auto';

  @override
  String get languageAndTimeDateFormatIso => 'ISO 8601';

  @override
  String get languageAndTimeDateFormatDayFirst => 'Day first';

  @override
  String get languageAndTimeDateFormatMonthFirst => 'Month first';

  @override
  String get languageAndTimeFormatSyncFailed =>
      'Couldn\'t save your format. Try again.';

  @override
  String get advancedSettingSequentialFileSendLabel =>
      'Send file messages in order';

  @override
  String get advancedSettingSequentialFileSendDescription =>
      'Wait for earlier uploads to finish so messages with files arrive in the order you sent them.';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditLabel =>
      'Keep attachments when clearing an edit';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditDescription =>
      'Saving an edit with no text keeps the attachments instead of doing nothing.';

  @override
  String get advancedSettingDoubleClickActionsLabel =>
      'Double-click a message to edit or reply';

  @override
  String get advancedSettingDoubleClickActionsDescription =>
      'Double-click your own message to edit it, or someone else\'s to reply.';

  @override
  String get messagesMediaConvertEmoticonsLabel => 'Convert emoticons to emoji';

  @override
  String get messagesMediaConvertEmoticonsDescription =>
      'Turns text like :) into 🙂 when you send a message.';

  @override
  String get languageAndTimeSpellcheckTitle => 'Spellcheck';

  @override
  String get languageAndTimeSpellcheckLabel => 'Enable spellcheck';

  @override
  String get languageAndTimeSpellcheckDescription =>
      'Underline misspelled words while you type messages.';

  @override
  String get securityPasskeyTwoFactorLabel =>
      'Require a passkey as your second factor';

  @override
  String get securityPasskeyTwoFactorDescription =>
      'Ask for a passkey after your password when you sign in.';

  @override
  String get securityPasskeyTwoFactorFailed =>
      'Couldn\'t update passkey two-factor authentication.';

  @override
  String get advancedSettingShowHelpButtonLabel => 'Show help center button';

  @override
  String get advancedSettingShowHelpButtonDescription =>
      'Show the question mark button at the bottom of the community list.';

  @override
  String get advancedSettingsCategoryExperimental => 'Experimental';

  @override
  String get advancedSettingHideBlockedMessagesLabel =>
      'Hide messages from blocked users';

  @override
  String get advancedSettingHideBlockedMessagesDescription =>
      'Blocked messages are removed from the chat instead of showing a collapsed row.';

  @override
  String get accessibilityAnimateGifPickerLabel =>
      'Play GIFs in the GIF picker';

  @override
  String get guildVanityUrlTitle => 'Vanity URL';

  @override
  String get guildVanityUrlDescription =>
      'Give your community a custom invite link. Leave it empty to remove it.';

  @override
  String get guildVanityUrlHint => 'your-community';

  @override
  String get guildVanityUrlSave => 'Save';

  @override
  String guildVanityUrlUses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uses',
      one: '$count use',
    );
    return '$_temp0';
  }

  @override
  String get guildVanityUrlSaved => 'Vanity URL saved.';

  @override
  String get guildVanityUrlRemoved => 'Your vanity URL has been removed.';

  @override
  String get guildVanityUrlSaveFailed =>
      'Couldn\'t save the vanity URL. It may already be taken.';

  @override
  String get guildVanityUrlLoadFailed =>
      'Failed to load vanity URL. Try again.';

  @override
  String get guildVanityUrlTooShort =>
      'Vanity URL must be at least 2 characters long.';

  @override
  String get guildVanityUrlTooLong =>
      'Vanity URL must be no more than 32 characters long.';

  @override
  String get guildVanityUrlInvalidCharacters =>
      'Vanity URL can only contain letters, numbers and hyphens between them.';

  @override
  String get operatorPassWallTitle => 'Operators\' wall';

  @override
  String get operatorPassWallShowMeLabel => 'Show me on the wall';

  @override
  String get operatorPassWallSendChangesLabel =>
      'Send profile changes to the wall';

  @override
  String get operatorPassWallReleaseListLabel =>
      'Add my name to the yearly Operators list';

  @override
  String get operatorPassWallReleaseListDescription =>
      'Each yearly list goes into the notes of a Fluxer release and a file in its source code. Earlier versions and copies others made can\'t be recalled.';

  @override
  String get operatorPassLabsTitle => 'Fluxer Labs';

  @override
  String get operatorPassLabsDescription =>
      'Your pass opens #operators in Fluxer Labs, where you can talk about self-hosting, bots and the API.';

  @override
  String get operatorPassShowOperatorsLabel => 'Show #operators';

  @override
  String get operatorPassShowOperatorsDescription =>
      'Turning this off takes away your access to #operators until you turn it on again.';

  @override
  String get operatorPassGreetingLabel => 'Welcome me in #operators';

  @override
  String get operatorPassGreetingDescription =>
      'We welcome you by name in #operators once, soon after your pass is delivered or you turn this on.';

  @override
  String get operatorPassUpdateFailed =>
      'Couldn\'t update your Operator Pass settings.';

  @override
  String get macPermissionMicrophone => 'Microphone';

  @override
  String get macPermissionCamera => 'Camera';

  @override
  String get macPermissionScreenRecording => 'Screen Recording';

  @override
  String get macPermissionInputMonitoring => 'Input Monitoring';

  @override
  String get macPermissionMicrophonePurpose => 'Lets people hear you in calls.';

  @override
  String get macPermissionCameraPurpose => 'Lets people see you on video.';

  @override
  String get macPermissionScreenRecordingPurpose =>
      'Lets you share your screen or a window.';

  @override
  String get macPermissionInputMonitoringPurpose =>
      'Lets push-to-talk and keybinds work in other apps.';

  @override
  String get macPermissionAllow => 'Allow';

  @override
  String get macPermissionOpenSystemSettings => 'Open System Settings';

  @override
  String macPermissionQuitPromptAdvice(String productName) {
    return 'If macOS asks to quit and reopen $productName, choose Later.';
  }

  @override
  String get macPermissionAllowed => 'Allowed';

  @override
  String get macPermissionNotAllowed => 'Not allowed';

  @override
  String get macPermissionNotNow => 'Not now';

  @override
  String get macPermissionRelaunchToApply => 'Relaunch to apply';

  @override
  String macPermissionProgress(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get macPermissionsSettingsTitle => 'macOS permissions';

  @override
  String macPermissionsSettingsDescription(String productName) {
    return 'Review the permissions $productName uses for voice, video, screen sharing, and keybinds.';
  }

  @override
  String audioAndVideoEnablePlatformPermission(String permissionName) {
    return 'Enable $permissionName permission';
  }

  @override
  String audioAndVideoPushToTalkPermissionLimited(
    String productName,
    String permissionName,
  ) {
    return 'Push-to-talk only works while $productName is focused until $permissionName is enabled.';
  }

  @override
  String get audioAndVideoPushToTalkGlobalDescription =>
      'Your microphone only transmits while you hold the push-to-talk key.';

  @override
  String get mediaPermissionBlockedMicrophoneTitle =>
      'Microphone permission required';

  @override
  String get mediaPermissionBlockedCameraTitle => 'Camera permission required';

  @override
  String get mediaPermissionBlockedScreenTitle =>
      'Screen recording permission required';

  @override
  String mediaPermissionBlockedMicrophoneBody(String productName) {
    return '$productName needs access to your microphone. Allow microphone access in your operating system privacy settings and restart the app.';
  }

  @override
  String mediaPermissionBlockedCameraBody(String productName) {
    return '$productName needs access to your camera. Allow camera access in your operating system privacy settings and restart the app.';
  }

  @override
  String mediaPermissionBlockedScreenBody(String productName) {
    return '$productName needs screen recording access. Allow screen recording in your operating system privacy settings and restart the app.';
  }

  @override
  String get messageAuthorMenuMention => 'Mention';

  @override
  String get messageAuthorMenuCopyWebhookId => 'Copy webhook ID';

  @override
  String reactionTooltipReactedBy(String emojiName, String reactors) {
    return '$emojiName reacted by $reactors';
  }

  @override
  String reactionTooltipOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count others',
      one: '$count other',
    );
    return '$_temp0';
  }

  @override
  String reactionTooltipListPair(String first, String second) {
    return '$first and $second';
  }

  @override
  String reactionTooltipListMany(String items, String last) {
    return '$items, and $last';
  }

  @override
  String get reactionTooltipViewAll => 'Click to view all reactions';

  @override
  String get emojiMenuFavorite => 'Favorite emoji';

  @override
  String get emojiMenuUnfavorite => 'Unfavorite emoji';

  @override
  String get emojiMenuCopyUrl => 'Copy emoji URL';

  @override
  String get emojiMenuOpenInBrowser => 'Open emoji in browser';

  @override
  String get emojiMenuCopyId => 'Copy emoji ID';

  @override
  String get stickerMenuFavorite => 'Favorite sticker';

  @override
  String get stickerMenuUnfavorite => 'Unfavorite sticker';

  @override
  String get stickerMenuCopyId => 'Copy sticker ID';

  @override
  String get stickerMenuCopyUrl => 'Copy sticker URL';

  @override
  String get stickerMenuOpenInBrowser => 'Open sticker in browser';

  @override
  String get emojiMenuCloneTo => 'Clone emoji to…';

  @override
  String get stickerMenuCloneTo => 'Clone sticker to…';

  @override
  String get expressionMenuEmojiSlotsFull => 'Emoji slots full';

  @override
  String get expressionMenuStickerSlotsFull => 'Sticker slots full';

  @override
  String emojiClonedToast(String sourceName, String targetName) {
    return 'Cloned :$sourceName: to $targetName';
  }

  @override
  String stickerClonedToast(String stickerName, String targetName) {
    return 'Cloned sticker $stickerName to $targetName';
  }

  @override
  String get gifPickerImportFavorites => 'Import GIFs';

  @override
  String get gifPickerExportFavorites => 'Export GIF URLs';

  @override
  String get gifExportFailed => 'Couldn\'t export GIF URLs';

  @override
  String get gifImportTitle => 'Import favorite GIFs';

  @override
  String get gifImportUrlsLabel => 'GIF URLs';

  @override
  String get gifImportInstructions => 'Paste GIF URLs below, one per line.';

  @override
  String get gifImportLimitReached => 'You\'re at the favorite GIF limit.';

  @override
  String get gifImportStart => 'Import';

  @override
  String get gifImportCancel => 'Cancel import';

  @override
  String get gifImportClose => 'Close';

  @override
  String get gifImportDone => 'Done';

  @override
  String get gifImportMore => 'Import more';

  @override
  String get gifImportBackground =>
      'You can close this modal. The import will continue in the background.';

  @override
  String gifImportProgress(
    int processedCount,
    int totalCount,
    int importedCount,
  ) {
    return 'Importing… $processedCount / $totalCount processed, $importedCount added.';
  }

  @override
  String gifImportComplete(int importedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      importedCount,
      locale: localeName,
      other: 'Import complete. Added $importedCount GIFs.',
      one: 'Import complete. Added $importedCount GIF.',
    );
    return '$_temp0';
  }

  @override
  String gifImportCompleteWithSkipped(int importedCount, int skippedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      importedCount,
      locale: localeName,
      other:
          'Import complete. Added $importedCount GIFs, skipped $skippedCount (duplicates or over the limit).',
      one:
          'Import complete. Added $importedCount GIF, skipped $skippedCount (duplicates or over the limit).',
    );
    return '$_temp0';
  }

  @override
  String get mediaViewerDownload => 'Download media';

  @override
  String get mediaViewerRotateClockwise => 'Rotate clockwise';

  @override
  String get mediaViewerRotateCounterclockwise => 'Rotate counterclockwise';

  @override
  String get mediaViewerResetPosition => 'Reset media position';

  @override
  String get keybindActionReplyAdjacent => 'Reply to messages above or below';

  @override
  String get keybindActionEditAdjacent => 'Edit your messages above or below';

  @override
  String get keybindActionToggleEmbeds => 'Toggle embed suppression';

  @override
  String get chatMediaUrlCopied => 'URL copied to clipboard';

  @override
  String get chatMediaMoreActions => 'More media actions';

  @override
  String get chatMediaReverseImageSearch => 'Reverse image search';

  @override
  String get chatMediaCopyAttachmentId => 'Copy attachment ID';

  @override
  String get chatMessageRemoveReactions => 'Remove reactions';

  @override
  String get searchProviderDefaultHint => 'Default';

  @override
  String get chatMessageCopySelection => 'Copy';

  @override
  String get chatMessageSearchWeb => 'Search the web';

  @override
  String chatMediaCopy(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Copy image',
      'gif': 'Copy GIF',
      'gifv': 'Copy GIF',
      'video': 'Copy video',
      'audio': 'Copy audio',
      'file': 'Copy link',
      'other': 'Copy media',
    });
    return '$_temp0';
  }

  @override
  String chatMediaCopyLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Copy image link',
      'gif': 'Copy GIF link',
      'gifv': 'Copy GIF link',
      'video': 'Copy video link',
      'audio': 'Copy audio link',
      'file': 'Copy file link',
      'other': 'Copy link',
    });
    return '$_temp0';
  }

  @override
  String chatMediaOpenLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Open image link',
      'gif': 'Open GIF link',
      'gifv': 'Open GIF link',
      'video': 'Open video link',
      'audio': 'Open audio link',
      'file': 'Open file link',
      'other': 'Open link',
    });
    return '$_temp0';
  }

  @override
  String chatMediaDownload(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Download image',
      'gif': 'Download GIF',
      'gifv': 'Download GIF',
      'video': 'Download video',
      'audio': 'Download audio',
      'file': 'Download file',
      'other': 'Download media',
    });
    return '$_temp0';
  }

  @override
  String chatMessagePressShortcutToReact(String shortcut) {
    return 'Press $shortcut to react';
  }

  @override
  String get railMenuMarkAllDmsRead => 'Mark all DMs as read';

  @override
  String get railMenuShowInlineDmList => 'Show inline DM list';

  @override
  String get railMenuCollapseInlineDmList => 'Collapse inline DM list';

  @override
  String get railMenuShowUnreadDmCountWhenCollapsed =>
      'Show unread DM count when collapsed';

  @override
  String get railMenuShowIncomingFriendRequestCount =>
      'Show incoming friend request count';

  @override
  String get railMenuMarkAllCommunitiesRead => 'Mark all communities as read';

  @override
  String get railMenuMuteDms => 'Mute DMs';

  @override
  String get railMenuUnmuteDms => 'Unmute DMs';

  @override
  String get railMenuDmNotificationSettings => 'DM notification settings';

  @override
  String get railMenuDmPrivacySettings => 'DM privacy settings';

  @override
  String get railMenuIncomingCallsNobody => 'Incoming calls: nobody';

  @override
  String get railMenuIncomingCallsFriendsOnly => 'Incoming calls: friends only';

  @override
  String get railMenuIncomingCallsEveryone => 'Incoming calls: everyone';

  @override
  String get railMenuGroupChatAddsNobody => 'Group chat adds: nobody';

  @override
  String get railMenuGroupChatAddsFriendsOnly =>
      'Group chat adds: friends only';

  @override
  String get railMenuGroupChatAddsEveryone => 'Group chat adds: everyone';

  @override
  String get railMenuHideHelpButton => 'Hide help center button';

  @override
  String get channelHeaderShowMembers => 'Show members';

  @override
  String get channelHeaderHideMembers => 'Hide members';

  @override
  String get channelHeaderMembersUnavailable =>
      'Member list unavailable at this screen width';

  @override
  String chatInlineEditEscapeHint(String action) {
    return 'Escape to $action';
  }

  @override
  String chatInlineEditEnterHint(String action) {
    return 'Enter to $action';
  }

  @override
  String get chatInlineEditCancelAction => 'cancel';

  @override
  String get chatInlineEditSaveAction => 'save';

  @override
  String chatReplyJumpToMessage(String authorName) {
    return 'Jump to the message from $authorName';
  }

  @override
  String get composerPlusMenuOpen => 'Open menu';

  @override
  String get composerPlusUploadFile => 'Upload file';

  @override
  String get composerPlusUploadAsFile => 'Upload your message as a file';

  @override
  String get composerPlusSendGift => 'Send gift';

  @override
  String get composerPlusSendVoiceMessage => 'Send voice message';

  @override
  String get composerPlusCustomize => 'Customize';

  @override
  String get composerPlusCannotUploadFiles =>
      'You can\'t upload files in this channel.';

  @override
  String get composerPendingStickerRemove => 'Remove sticker';

  @override
  String uploadDropTitle(String destination) {
    return 'Upload to $destination';
  }

  @override
  String uploadDropDirectTitle(String destination) {
    return 'Upload directly to $destination';
  }

  @override
  String get uploadDropDescription =>
      'You can add comments before uploading. Hold Shift to upload directly.';

  @override
  String get uploadDropDirectDescription =>
      'Files will be sent immediately without preview.';

  @override
  String get uploadDropSlowmodeDescription =>
      'You can add comments before uploading. Direct upload is disabled during slowmode.';

  @override
  String get uploadDropDirectActive => 'Direct upload active';

  @override
  String get uploadDropHoldHint => 'Hold for instant upload';

  @override
  String get userMenuViewProfile => 'View profile';

  @override
  String get userMenuMention => 'Mention';

  @override
  String get userMenuMessage => 'Message';

  @override
  String get userMenuStartVoiceCall => 'Start voice call';

  @override
  String get userMenuAddNote => 'Add note';

  @override
  String get userMenuChangeFriendNickname => 'Change friend nickname';

  @override
  String get userMenuInviteToCommunity => 'Invite to community';

  @override
  String get userMenuAddFriend => 'Add friend';

  @override
  String get userMenuFriendRequestSent => 'Friend request sent';

  @override
  String get userMenuAcceptFriendRequest => 'Accept friend request';

  @override
  String get userMenuIgnoreFriendRequest => 'Ignore friend request';

  @override
  String get userMenuCancelFriendRequest => 'Cancel friend request';

  @override
  String get userMenuRemoveFriend => 'Remove friend';

  @override
  String get userMenuReportMessage => 'Report message';

  @override
  String get userMenuReportProfile => 'Report profile';

  @override
  String get userMenuBlock => 'Block';

  @override
  String get userMenuUnblock => 'Unblock';

  @override
  String get userMenuRemoveFromThread => 'Remove from thread';

  @override
  String get userMenuDebugUser => 'Debug user';

  @override
  String get userMenuDebugMember => 'Debug member';

  @override
  String get userMenuCopyUserId => 'Copy user ID';

  @override
  String get confirmShiftSkipTipLabel => 'Pro tip:';

  @override
  String confirmShiftSkipTipBody(String key) {
    return 'Hold $key while choosing this action to skip this confirmation.';
  }

  @override
  String get confirmShiftKeyLabel => 'Shift';

  @override
  String get roleMenuCopyId => 'Copy role ID';

  @override
  String get roleMenuDuplicate => 'Duplicate role';

  @override
  String roleDuplicateName(String name) {
    return '$name copy';
  }

  @override
  String get userProfileEditNoteLabel => 'Edit note';

  @override
  String get userProfileLimitedNotice =>
      'This user has limited their profile. Some details are hidden from people who aren\'t their friends.';

  @override
  String get userProfileVoiceInVoice => 'In voice';

  @override
  String get userProfileVoiceStreaming => 'Streaming';

  @override
  String get userProfileVoiceJoin => 'Join voice';

  @override
  String get userProfileVoiceOpen => 'Open voice';

  @override
  String get userProfileVoiceActivityCall => 'Call';

  @override
  String userProfileVoiceOtherCalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'And $count other calls',
      one: 'And $count other call',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyAvatarUrl => 'Copy avatar URL';

  @override
  String get userProfileOpenAvatar => 'Open avatar in browser';

  @override
  String get userProfileReverseSearchAvatar => 'Reverse search avatar';

  @override
  String get userProfileCopyBannerUrl => 'Copy banner URL';

  @override
  String get userProfileOpenBanner => 'Open banner in browser';

  @override
  String get userProfileReverseSearchBanner => 'Reverse search banner';

  @override
  String get userProfileTabOverview => 'Overview';

  @override
  String userProfileTabMutualGroups(int count) {
    return 'Mutual groups ($count)';
  }

  @override
  String userProfileTabMutualPlaces(int count) {
    return 'Mutual places ($count)';
  }

  @override
  String userProfileGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '$count member',
    );
    return '$_temp0';
  }

  @override
  String get userProfileVoiceNoPreview => 'No preview yet';

  @override
  String get userProfileVoiceWatching => 'Watching';

  @override
  String get userProfileVoiceCannotJoin => 'You can\'t join this voice channel';

  @override
  String get userProfileNotePlaceholder => 'Click to add a note';

  @override
  String get userProfileMutualPlacesTitle => 'Mutual places';

  @override
  String get userProfileMutualGroupsTitle => 'Mutual groups';

  @override
  String get keybindCheatsheetTitle => 'Keybinds';

  @override
  String get keybindSectionAccounts => 'Accounts';

  @override
  String get keybindActionSwitchVoiceChannel => 'Switch voice channel';

  @override
  String get keybindActionToggleDownloads => 'Toggle the downloads panel';

  @override
  String get keybindActionOpenAccountSwitcher => 'Open account switcher';

  @override
  String get keybindActionSwitchAccountNext => 'Switch to next account';

  @override
  String get keybindActionSwitchAccountPrevious => 'Switch to previous account';

  @override
  String get keybindActionSwitchAccountRecent => 'Switch back to last account';

  @override
  String get keybindActionJumpOtherAccountMention =>
      'Jump to newest mention on another account';

  @override
  String get keybindActionSearchOtherAccounts => 'Search other accounts';

  @override
  String keybindActionSwitchAccountSlot(int slot) {
    return 'Switch to account $slot';
  }

  @override
  String get keybindsNoOtherAccountMentions =>
      'No new mentions on your other accounts.';

  @override
  String get quickSwitcherSectionOtherAccounts => 'Other accounts';

  @override
  String get quickSwitcherSearchingAllUsers => 'Searching all users';

  @override
  String quickSwitcherSearchingCommunityUsers(String communityName) {
    return 'Searching users in $communityName';
  }

  @override
  String quickSwitcherAccountOnHost(String accountName, String host) {
    return '$accountName on $host';
  }

  @override
  String get quickSwitcherAccountSessionExpired => 'Session expired';

  @override
  String get keybindsMoreOptions => 'More keybind options';

  @override
  String get keybindsCustomOptions => 'Custom keybind options';

  @override
  String get keybindsSetCustom => 'Set custom keybind';

  @override
  String keybindsSetCustomFor(String label) {
    return 'Set custom keybind for \"$label\"';
  }

  @override
  String get keybindsDisableBuiltin => 'Disable built-in keybind';

  @override
  String get keybindsReEnableBuiltin => 'Re-enable built-in keybind';

  @override
  String get keybindsResetToBuiltin => 'Reset to built-in';

  @override
  String keybindsResetActionToBuiltin(String label) {
    return 'Reset \"$label\" to built-in';
  }

  @override
  String get keybindsAddAnotherCustom => 'Add another custom keybind';

  @override
  String get keybindsGlobalKeybind => 'Global keybind';

  @override
  String get keybindsDeleteKeybind => 'Delete keybind';

  @override
  String get keybindsResetToDefaults => 'Reset to defaults';

  @override
  String get keybindsResetAllTitle => 'Reset all keybinds?';

  @override
  String get keybindsResetAllDescription =>
      'This removes every custom keybind and re-enables all built-in keybinds. This cannot be undone.';

  @override
  String keybindsConflictsWith(String label) {
    return 'Conflicts with $label';
  }

  @override
  String get keybindsUnassignedAction => '(unassigned)';

  @override
  String get keybindsNoCustomYet => 'No custom keybinds yet.';

  @override
  String get keybindsNoCustomMatch => 'No custom keybinds match that search.';

  @override
  String get keybindsNoDefaultsMatch => 'No keybinds match that search.';

  @override
  String get keybindsChipOverridden => 'Overridden';

  @override
  String get keybindsChipDisabled => 'Disabled';

  @override
  String get keybindsChipUnassigned => 'Unassigned';

  @override
  String get keybindsPausedWhileRecording =>
      'Keybinds are paused while recording.';

  @override
  String get keybindRecorderClear => 'Clear keybind';

  @override
  String get keybindsChooseActionHint => 'Choose an action.';

  @override
  String get accountSwitcherSlotHint => 'Press 1 to 9 to switch directly.';

  @override
  String get accountSwitcherOpenHint => 'Open this anytime with';

  @override
  String get accountSwitcherManageHint =>
      'Choose an account to manage it, or drag accounts to reorder them.';

  @override
  String get accountSwitcherDone => 'Done';

  @override
  String get accountSwitcherCurrentAccount => 'Current account';

  @override
  String accountSwitcherSlotPosition(int slot) {
    return 'Press $slot';
  }

  @override
  String get accountSwitcherMoveLeft => 'Move left';

  @override
  String get accountSwitcherMoveRight => 'Move right';

  @override
  String accountSwitcherMoved(String displayName, int position, int count) {
    return 'Moved $displayName to position $position of $count';
  }

  @override
  String get accountSwitcherSearch => 'Search accounts';

  @override
  String accountSwitcherNoMatches(String query) {
    return 'No accounts match \"$query\".';
  }

  @override
  String get partySettingsNavGaming => 'Gaming';

  @override
  String get partySettingsGamingSearchKeywords =>
      'game, games, gamer, gaming, play, playing, match, in-game';

  @override
  String get partySettingsResetSectionTitle => 'Reset';

  @override
  String partySettingsResetSectionDescription(String productName) {
    return 'Put every Gaming setting back to its default on this device, including any not shown here. Other $productName settings stay as they are.';
  }

  @override
  String get partySettingsResetButton => 'Reset to defaults';

  @override
  String get partySettingsResetConfirmTitle => 'Reset gaming settings?';

  @override
  String get partySettingsResetConfirmDescription =>
      'Every Gaming setting goes back to its default on this device. This can\'t be undone.';

  @override
  String get partySettingsResetConfirmAction => 'Reset';

  @override
  String get partySettingsGamingEmpty =>
      'There are no gaming settings for this device right now.';

  @override
  String partyPauseAnimationsWhenUnfocusedLabel(String productName) {
    return 'Pause GIFs and animated images when $productName is not focused';
  }

  @override
  String partyPauseAnimationsWhenUnfocusedDescription(String productName) {
    return 'Applies on this device. While another window, such as a game, has focus, GIFs, stickers, animated emoji, avatars and server icons hold a still frame, leaving more CPU and GPU for the game, and play again as soon as you switch back. Loading spinners and other small indicators always rest while $productName is not focused.';
  }

  @override
  String partyGlobalKeysPromptBoth(String muteKey, String deafenKey) {
    return 'Use $muteKey and $deafenKey to mute and deafen while a game is focused?';
  }

  @override
  String partyGlobalKeysPromptMute(String key) {
    return 'Use $key to mute while a game is focused?';
  }

  @override
  String partyGlobalKeysPromptDeafen(String key) {
    return 'Use $key to deafen while a game is focused?';
  }

  @override
  String get partyGlobalKeysUseInGames => 'Use in games';

  @override
  String partyGlobalKeysConsentDescription(String productName) {
    return '$productName will also react to these keys while other apps are focused. Those apps still receive the keys too, so a browser or meeting app that uses the same shortcut will also respond.';
  }

  @override
  String get partyGlobalKeysBadgeWorks => 'Works in games';

  @override
  String partyGlobalKeysBadgeFocusedOnly(String productName) {
    return 'Only while $productName is focused';
  }

  @override
  String get partyGlobalKeysBadgeAsk => 'Ask to use in games';

  @override
  String get partyGlobalVoiceKeysSectionTitle => 'Voice keys in games';

  @override
  String get partyGlobalVoiceKeysLabel => 'System-wide voice keys';

  @override
  String partyGlobalVoiceKeysDescription(String productName) {
    return 'Lets your mute, deafen and push-to-talk keys work while a game is focused. $productName only listens for the keys you bind.';
  }

  @override
  String get partyGlobalDefaultKeysLabel =>
      'Use the default mute and deafen keys in games';

  @override
  String get partyGlobalDefaultKeysDescription =>
      'Other apps still receive these keys, so a browser shortcut on the same keys runs too.';

  @override
  String partyGlobalKeysStartFailed(String productName) {
    return '$productName couldn\'t register system-wide keys. Your keys work only while $productName is focused.';
  }

  @override
  String get partySoundMention => 'Mention';

  @override
  String get partySoundPttActive => 'Push-to-talk on';

  @override
  String get partySoundPttInactive => 'Push-to-talk off';

  @override
  String get partySoundVoiceConnection => 'Voice connection lost and back';

  @override
  String get partyVoiceSelfStateNotSynced =>
      'Not synced yet: others may still see your old state';

  @override
  String partyVoiceReconnectAttempt(int attempt) {
    return 'Reconnecting to voice, attempt $attempt';
  }

  @override
  String get partyPttNoKeyToast => 'Push-to-talk has no key';

  @override
  String get partyPttBindKeyAction => 'Bind a key';

  @override
  String get partyPttNoKeyWarning =>
      'Push-to-talk has no key. Your mic stays closed until you bind one.';

  @override
  String get partyGameModeTitle => 'Game mode';

  @override
  String get partyGameModeSwitchDescription =>
      'Only calls, DMs, mentions and your voice channel\'s chat alert you. Other messages wait in your unread badges. Friends don\'t see this.';

  @override
  String get partyGameModeSwitchDescriptionCallsOnly =>
      'Only calls and your voice channel\'s chat alert you. DMs, mentions and other messages wait in your unread badges. Friends don\'t see this.';

  @override
  String get partyGameModeLetThroughLabel => 'What still reaches you';

  @override
  String get partyGameModeLetThroughCallsDmsMentions =>
      'Calls, DMs and mentions';

  @override
  String get partyGameModeLetThroughCallsOnly => 'Calls only';

  @override
  String get partyGameModeAutoInVoiceLabel => 'Turn on while I\'m in voice';

  @override
  String get partyGameModeStreamerBreakthroughLabel =>
      'Streamer mode: still alert me for DMs and mentions';

  @override
  String get partyGameModeStreamerBreakthroughDescription =>
      'Shows a notification without the sender or message. No sound if streamer mode mutes sounds.';

  @override
  String get partyGameModeIndicatorTooltip =>
      'Game mode is on: only calls, DMs and mentions alert you. Click to turn off.';

  @override
  String get partyGameModeIndicatorTooltipCallsOnly =>
      'Game mode is on: only calls alert you. Click to turn off.';

  @override
  String get partyGameModeKeybindLabel => 'Toggle Game mode';

  @override
  String get partyStreamerDmAlert => 'New direct message';

  @override
  String get partyStreamerMentionAlert => 'You were mentioned';

  @override
  String get partyTtsDirectAndMentionsName => 'DMs and mentions only';

  @override
  String get partyTtsDirectAndMentionsDescription =>
      'Narrates direct messages and messages that mention you by name, in any channel.';

  @override
  String get partyReadabilityTitle => 'Readability';

  @override
  String get partyReadabilityDescription =>
      'Colors and text for long sessions in a dark room.';

  @override
  String get partyReadabilityContrastLabel => 'Color contrast';

  @override
  String get partyReadabilityContrastStandard => 'Standard (recommended)';

  @override
  String get partyReadabilityContrastStandardDescription =>
      'Lifts text and status colors that are too faint to read.';

  @override
  String get partyReadabilityContrastHigh => 'High';

  @override
  String get partyReadabilityContrastHighDescription =>
      'Stronger text for small, distant or dim screens.';

  @override
  String get partyReadabilityContrastAsDesigned => 'Theme colors as designed';

  @override
  String get partyReadabilityContrastAsDesignedDescription =>
      'Shows the theme exactly as it was made, even where text is faint.';

  @override
  String get partyReadabilitySofterTextLabel => 'Softer white text';

  @override
  String get partyReadabilitySofterTextDescription =>
      'Dims the brightest text in dark themes to reduce glare. Text stays well above the readable minimum.';

  @override
  String get partyReadabilityLegibleNamesLabel =>
      'Make dark name colors readable';

  @override
  String get partyReadabilityLegibleNamesDescription =>
      'Lightens or darkens role colors that are hard to read on your theme. The color keeps its hue.';

  @override
  String get partyReadabilityShapeCuesLabel =>
      'Show unread, open and mentioned with shapes, not only color';

  @override
  String get partyReadabilityShapeCuesDescription =>
      'Mentions of you get a thicker bar, unread channels are bold and, on desktop, the open channel gets an outline.';

  @override
  String partyReadabilityNote(String productName) {
    return '$productName adjusts faint colors on top of your theme.';
  }

  @override
  String get partyReadabilitySystemHighContrastNote =>
      'Your system\'s high contrast setting is on, so Standard works like High.';

  @override
  String partyWindowPinTooltipPin(String productName) {
    return 'Keep $productName on top';
  }

  @override
  String partyWindowPinTooltipUnpin(String productName) {
    return 'Stop keeping $productName on top';
  }

  @override
  String get partyWindowPinSectionTitle => 'Window';

  @override
  String partyWindowPinSwitchLabel(String productName) {
    return 'Keep $productName on top of other windows';
  }

  @override
  String get partyWindowPinSwitchDescription =>
      'Useful beside a windowed or borderless game. Exclusive full-screen games still cover it.';

  @override
  String get partyReadHoldSectionTitle => 'Unread messages';

  @override
  String get partyReadHoldSwitchLabel =>
      'Keep messages unread while another window has focus';

  @override
  String partyReadHoldSwitchDescription(String productName) {
    return 'Messages that arrive while a game or another window has focus stay unread until you click back into $productName, even if you can see them on another monitor. Messages that arrive while $productName is minimised or in the tray always stay unread.';
  }

  @override
  String partyMentionChipLabel(int count) {
    return '@ $count';
  }

  @override
  String partyMentionChipSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentions, jump to the first',
      one: '$count mention, jump to it',
    );
    return '$_temp0';
  }

  @override
  String partyMentionChipCountOnlySemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread mentions',
      one: '$count unread mention',
    );
    return '$_temp0';
  }

  @override
  String partyMentionBadgeSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jump to bottom, $count unread mentions',
      one: 'Jump to bottom, $count unread mention',
    );
    return '$_temp0';
  }

  @override
  String get partyKeybindActionJumpToPresent => 'Jump to present';

  @override
  String get partyKeybindActionPreviousMention => 'Previous mention in channel';

  @override
  String get partyKeybindActionNextMention => 'Next mention in channel';

  @override
  String get partyMentionNoOlderLoaded => 'No older mentions loaded';

  @override
  String get partyMentionNoNewerLoaded => 'No newer mentions loaded';

  @override
  String partyMentionJumpAnnouncement(String author, String channel) {
    return 'Mention from $author in $channel';
  }

  @override
  String partyMentionJumpAnnouncementFrom(String author) {
    return 'Mention from $author';
  }

  @override
  String get partyMentionJumpAnnouncementPlain => 'Jumped to mention';

  @override
  String get partySelfCueVolumeTitle => 'Your own sounds';

  @override
  String get partySelfCueVolumeLabel => 'Mute and push-to-talk sound volume';

  @override
  String get partySelfCueVolumeDescription =>
      'Volume of your own mute, deafen and push-to-talk sounds, separate from other sounds.';

  @override
  String partySelfCueVolumeValue(int percent) {
    return '$percent%';
  }

  @override
  String partyAudioDeviceInputLost(String deviceName) {
    return 'Microphone disconnected. Using $deviceName.';
  }

  @override
  String partyAudioDeviceOutputLost(String deviceName) {
    return 'Headset disconnected. Sound is now on $deviceName.';
  }

  @override
  String partyAudioDeviceHeadsetLost(
    String microphoneName,
    String speakerName,
  ) {
    return 'Headset disconnected. Using $microphoneName and $speakerName.';
  }

  @override
  String partyAudioDeviceReturned(String deviceName) {
    return 'Back on $deviceName.';
  }

  @override
  String get partyAudioDeviceOutputLostToSpeaker =>
      'Headset disconnected. Sound is on the speaker.';

  @override
  String get partyCameraOffAfterMove =>
      'You were moved to another voice channel, so your camera was turned off.';

  @override
  String get partyCameraOffAfterRegionChange =>
      'Your camera could not be restarted, so it was turned off.';

  @override
  String get partyShareEndedAfterRegionChange =>
      'Your screen share ended when the call moved to another voice region. You can start it again.';

  @override
  String get partyMicrophoneNotChanged =>
      'Your microphone could not be changed. The one you had stays on while it is plugged in.';

  @override
  String get partyAudioDeviceUseEarpieceAction => 'Use earpiece';

  @override
  String get partyAudioDeviceMicSilenced =>
      'Android has paused your microphone for another app';

  @override
  String get partyAudioDeviceMicBack => 'Microphone is back';

  @override
  String get partyAudioDeviceDefaultMicrophone => 'the default microphone';

  @override
  String get partyAudioDeviceDefaultSpeakers => 'the default speakers';

  @override
  String get partyAudioDeviceYourHeadset => 'your headset';

  @override
  String partyAudioDeviceNotConnected(String deviceName) {
    return '$deviceName (not connected)';
  }

  @override
  String get partyAudioDeviceSavedDevice => 'Your chosen device';

  @override
  String get partyAudioDevicesTitle => 'Audio devices';

  @override
  String partyAudioDevicesDescription(String productName) {
    return 'If your headset or microphone is unplugged during a call, $productName keeps you in the call on the default device and tells you where your sound went.';
  }

  @override
  String get partyAudioDevicesReturnLabel =>
      'Switch back to my headset when it is reconnected';

  @override
  String get partyAudioDeviceYourBluetoothHeadset => 'your Bluetooth headset';

  @override
  String partyVoiceRejoinLabel(String channel) {
    return 'Rejoin #$channel';
  }

  @override
  String get partyVoiceRejoinWhenConnected => 'Rejoin when connected';

  @override
  String partyVoiceRejoinSemantics(String channel, String guild) {
    return 'Rejoin voice channel $channel in $guild';
  }

  @override
  String get partyVoiceRejoinDismiss => 'Dismiss';

  @override
  String partyVoiceJoinPendingLabel(String channel) {
    return 'Joining #$channel when connected…';
  }

  @override
  String get partyVoiceJoinPendingLabelNoChannel =>
      'Joining voice when connected…';

  @override
  String partyVoiceJoinGatewayNotReady(String channel) {
    return 'Couldn\'t connect to the server in time, so you weren\'t put in #$channel. Check your connection and try again.';
  }

  @override
  String get partyVoiceJoinGatewayNotReadyNoChannel =>
      'Couldn\'t connect to the server in time, so you weren\'t put in the voice channel. Check your connection and try again.';

  @override
  String partyVoiceRejoinNeedsAnswer(String channel) {
    return 'Rejoining #$channel needs your answer, so nothing opened while another window was in front.';
  }

  @override
  String get partyVoiceRejoinNeedsAnswerAction => 'Rejoin';

  @override
  String get partyVoiceRejoinKeybindLabel => 'Rejoin last voice channel';

  @override
  String get partyVoiceRejoinSectionTitle => 'Rejoin voice';

  @override
  String partyRejoinVoiceOnLaunchLabel(String productName) {
    return 'Rejoin my last voice channel when I open $productName';
  }

  @override
  String partyRejoinVoiceOnLaunchDescription(String productName) {
    return 'Desktop app only. Not when $productName starts with your computer, and not if you were last in voice more than 7 days ago.';
  }

  @override
  String partyVoiceJoinConnectingLabel(String channel) {
    return 'Joining #$channel…';
  }

  @override
  String get partyVoiceJoinConnectingLabelNoChannel => 'Joining voice…';

  @override
  String get partyChannelPanelKeybindLabel => 'Show or hide the channel list';

  @override
  String get partyChannelPanelShowTooltip => 'Show channels';

  @override
  String get partyChannelPanelHideTooltip => 'Hide channels';

  @override
  String partyChannelPanelMentionsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentions or unread messages',
      one: '$count mention or unread message',
    );
    return '$_temp0';
  }

  @override
  String get partyChannelPanelDrawerLabel => 'Communities and channels';

  @override
  String get partyChannelPanelShowPermanently => 'Show channels permanently';

  @override
  String get partySideWindowSectionTitle => 'Narrow window';

  @override
  String get partySideWindowSectionDescription =>
      'Below 720 pixels wide, communities and channels fold into a drawer and the voice controls stay at the bottom.';

  @override
  String get partySideWindowHideLabel => 'Hide the channel list';

  @override
  String partySideWindowHideHint(String binding) {
    return 'Folds communities and channels into a drawer. $binding shows them.';
  }

  @override
  String get partySideWindowHideHintNoKey =>
      'Folds communities and channels into a drawer. The channels button at the bottom left shows them.';

  @override
  String get partyHiddenSaverSectionTitle => 'In the background';

  @override
  String partyHiddenSaverSwitchLabel(String productName) {
    return 'Save resources while $productName is minimized';
  }

  @override
  String partyHiddenSaverSwitchDescription(String productName) {
    return 'When $productName is in the tray or minimized, stop animations, pause video you are not seeing and let the display sleep. Voice and stream audio keep working. A window left open on another monitor is not affected.';
  }

  @override
  String get partyVoiceGlanceInVoice => 'In voice';

  @override
  String partyVoiceGlanceInVoiceChannel(String channelName) {
    return 'In voice: $channelName';
  }

  @override
  String get partyVoiceGlanceMuted => 'Muted';

  @override
  String get partyVoiceGlanceDeafened => 'Deafened';

  @override
  String get partyVoiceGlanceReconnecting => 'Reconnecting to voice';

  @override
  String get partyVoiceGlanceGameMode => 'Game mode';

  @override
  String partyVoiceGlanceWindowTitle(String productName, String state) {
    return '$productName ($state)';
  }

  @override
  String get partyVoiceGlanceSectionTitle => 'Taskbar and tray';

  @override
  String get partyVoiceGlanceSwitchLabel =>
      'Show voice state on the taskbar and tray';

  @override
  String get partyVoiceGlanceSwitchDescription =>
      'Marks the taskbar button and tray icon when you are muted, deafened, reconnecting or disconnected, and adds your voice state and Game mode to the window title. Turn off if you show your taskbar or this window\'s title on stream.';

  @override
  String get partyVoiceGlanceDisconnected => 'Disconnected from voice';

  @override
  String get partySpeakingRingsSectionTitle => 'Who is talking';

  @override
  String get partySpeakingRingsSwitchLabel =>
      'Show who is talking in the channel list';

  @override
  String get partySpeakingRingsSwitchDescription =>
      'A ring around each person talking in your voice channel, visible even in a narrow window. In the wide desktop layout, your own avatar also shows a ring while you are heard, whether this is on or off.';

  @override
  String get partyGameModeAutoFullScreenLabel =>
      'Turn on when a full-screen game is running';

  @override
  String get partyGameModeAutoFullScreenDescription =>
      'Also follows Windows quiet hours and presentation mode.';

  @override
  String get partyQuietLabelGameModeAutomatic => 'Game mode · automatic';

  @override
  String get partyQuietLabelGameModePaused =>
      'Game mode · paused until the game closes';

  @override
  String partyQuietLabelDndUntil(String status, String time) {
    return '$status · until $time';
  }

  @override
  String get partyQuietLabelStreamer => 'Streamer mode · alerts hidden';

  @override
  String get partyQuietReasonFullScreen =>
      'Turned on because a full-screen game is running';

  @override
  String get partyQuietReasonInVoice => 'Turned on because you\'re in voice';

  @override
  String get partyQuietReasonByYou => 'Turned on by you';

  @override
  String get partyQuietReasonStreamerAuto =>
      'Streamer mode turned on because OBS or XSplit is running';

  @override
  String get partyQuietReasonPaused =>
      'You turned it off. It turns on again with the next full-screen game.';

  @override
  String get partyQuietActionResume => 'Click to turn Game mode back on.';

  @override
  String get partyQuietActionDnd => 'Click to change your status.';

  @override
  String get partyQuietActionStreamer =>
      'Click to open streamer mode settings.';

  @override
  String partyQuietAnnounceGameModeOn(String reason) {
    return 'Game mode on. $reason';
  }

  @override
  String partyGameModeSummaryMessage(String items) {
    return 'While in Game mode: $items';
  }

  @override
  String partyGameModeSummaryDms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count DMs',
      one: '$count DM',
    );
    return '$_temp0';
  }

  @override
  String partyGameModeSummaryMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentions',
      one: '$count mention',
    );
    return '$_temp0';
  }

  @override
  String partyGameModeSummaryOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other messages',
      one: '$count other message',
    );
    return '$_temp0';
  }

  @override
  String get partyGameModeSummarySeparator => ' · ';

  @override
  String get partyGameModeSummaryShowMentions => 'Show mentions';

  @override
  String get partyGameModeSummaryTitle => 'After Game mode';

  @override
  String get partyGameModeSummarySwitchLabel => 'Show what waited for me';

  @override
  String get partyGameModeSummarySwitchDescription =>
      'When Game mode turns off, one line counts the DMs, mentions and other messages that waited. No sound.';

  @override
  String get partyQuietLabelStreamerSoundsMuted =>
      'Streamer mode · sounds muted';

  @override
  String get partyVoiceSelfStatusLive => 'Live';

  @override
  String get partyVoiceSelfStatusTalking => 'Talking';

  @override
  String get partyVoiceSelfStatusPushToTalk => 'Push to talk';

  @override
  String get partyVoiceSelfStatusMuted => 'Muted';

  @override
  String get partyVoiceSelfStatusDeafened => 'Deafened';

  @override
  String get partyVoiceSelfStatusServerMuted => 'Muted by server';

  @override
  String get partyVoiceTrayServerDeafened => 'Deafened by server';

  @override
  String get partyVoiceSelfStatusReconnecting => 'Reconnecting';

  @override
  String get partyVoiceSelfStatusConnecting => 'Not live yet';

  @override
  String get partyVoiceSelfStatusNoPttKey => 'No push-to-talk key';

  @override
  String get partyVoiceSelfStatusMicBlocked => 'Mic not working';

  @override
  String get partyVoiceSelfStatusLiveDetail =>
      'Your mic is on. Others hear you when you speak.';

  @override
  String get partyVoiceSelfStatusTalkingDetail => 'Others hear you now.';

  @override
  String partyVoiceSelfStatusPushToTalkDetail(String key) {
    return 'Hold $key to talk.';
  }

  @override
  String get partyVoiceSelfStatusPushToTalkDetailNoKeyName =>
      'Hold your push-to-talk key to talk.';

  @override
  String get partyVoiceSelfStatusNoPttKeyDetail =>
      'Nobody hears you until you bind a push-to-talk key in Keybinds settings.';

  @override
  String get partyVoiceSelfStatusMicBlockedDetail =>
      'Your mic could not be opened, so nobody hears you. Check the input device and the microphone permission.';

  @override
  String get partyVoiceSelfStatusServerMutedDetail =>
      'A moderator muted you. You cannot unmute yourself.';

  @override
  String get partyVoiceSelfStatusDeafenedDetail =>
      'You hear nobody, and nobody hears you.';

  @override
  String get partyVoiceSelfStatusServerDeafenedDetail =>
      'A moderator deafened you.';

  @override
  String get partyVoiceSelfStatusMutedDetail => 'Nobody hears you.';

  @override
  String get partyVoiceSelfStatusPushToMuteDetail => 'Push to mute is held.';

  @override
  String get partyVoiceSelfStatusReconnectingDetail =>
      'The call dropped. Nobody hears you until it is back.';

  @override
  String get partyVoiceSelfStatusConnectingDetail =>
      'Joining the call. Nobody hears you yet.';

  @override
  String get partyVoiceSelfStatusAlsoMuted => 'You are also muted.';

  @override
  String get partyVoiceSelfStatusAlsoDeafened => 'You are also deafened.';

  @override
  String get partyVoiceSelfStatusAlsoServerMuted =>
      'A moderator has also muted you.';

  @override
  String get partyVoiceSelfStatusPending => 'Waiting for the server to confirm';

  @override
  String partyVoiceSelfStatusSemantics(String status) {
    return 'Your microphone: $status';
  }

  @override
  String partyCallToastBody(String productName) {
    return 'Voice call on $productName';
  }

  @override
  String get partyDesktopAlertsTitle => 'Calls and notifications';

  @override
  String get partyDesktopAlertsCallToastLabel =>
      'Show incoming calls as a Windows notification';

  @override
  String get partyDesktopAlertsFlashLabel =>
      'Flash the taskbar for incoming calls';

  @override
  String get partyDesktopAlertsCollapseLabel => 'One notification per channel';

  @override
  String get partyDesktopAlertsCollapseDescription =>
      'New messages in the same channel update one notification instead of adding more.';

  @override
  String get partyDesktopAlertsRingLabel => 'Ring for calls in streamer mode';

  @override
  String get partyDesktopAlertsRingDescription =>
      'When off, and streamer mode mutes sounds, a call flashes the taskbar instead of ringing. It still rings when the flash cannot be seen, for example while the app is hidden in the tray.';

  @override
  String partyDesktopAlertsMoreMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count more messages',
      one: '+$count more message',
    );
    return '$_temp0';
  }

  @override
  String get partyElevatedKeysTitle => 'Voice keys blocked';

  @override
  String partyElevatedKeysBlocked(String productName, String program) {
    return 'Voice keys cannot reach $productName while $program runs as administrator.';
  }

  @override
  String partyElevatedKeysBlockedUnknown(String productName) {
    return 'Voice keys cannot reach $productName while a program running as administrator has focus.';
  }

  @override
  String partyElevatedKeysFix(String productName) {
    return 'Start the game without administrator rights, or run $productName as administrator too. While $productName runs as administrator, files cannot be dragged into it from File Explorer, and links open in a browser that also runs as administrator.';
  }

  @override
  String get partyElevatedKeysOpenSettings => 'Open Gaming settings';

  @override
  String get partyCrashReportingUnavailable =>
      'Not available in this build. It was made without an error tracker, so no reports are sent.';

  @override
  String get partyGlobalMouseButtonsLabel => 'Mouse buttons in games';

  @override
  String partyGlobalMouseButtonsDescription(String productName) {
    return 'Lets the middle and side mouse buttons work in games for push to talk, priority push to talk, push to mute, voice activity priority, mute, deafen and rejoining voice. Other actions on these buttons work only while $productName is focused. The game still receives the click. Left and right buttons can\'t be used.';
  }

  @override
  String partyGlobalMouseButtonsFailed(String productName) {
    return '$productName couldn\'t read mouse buttons in games. Mouse voice keys work only while $productName is focused.';
  }

  @override
  String get partyQuickSwitcherSectionMentions => 'Mentions';

  @override
  String get partyQuickSwitcherSectionVoiceActive => 'Voice with people in it';

  @override
  String get partyQuickSwitcherSectionRecentVoice => 'Your recent voice';

  @override
  String get partyQuickSwitcherSectionRecent => 'Recent and unread';

  @override
  String partyQuickSwitcherVoicePeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people in voice',
      one: '$count person in voice',
    );
    return '$_temp0';
  }

  @override
  String partyQuickSwitcherMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentions',
      one: '$count mention',
    );
    return '$_temp0';
  }

  @override
  String get partyQuickSwitcherUnread => 'unread';

  @override
  String get partyQuickSwitcherVoiceKind => 'voice channel';

  @override
  String get partyQuickSwitcherTextKind => 'text channel';

  @override
  String get partyQuickSwitcherJoinHint => 'Ctrl+Enter to join';

  @override
  String partyQuickSwitcherResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '$count result',
      zero: 'No results',
    );
    return '$_temp0';
  }

  @override
  String partyQuickSwitcherVoiceJoinUnavailable(String channel) {
    return 'Can\'t join $channel right now';
  }

  @override
  String get partyQuickSwitcherRankingSectionTitle => 'Quick switcher';

  @override
  String get partyQuickSwitcherRankingLabel =>
      'Put mentions and busy voice channels first';

  @override
  String get partyQuickSwitcherRankingDescription =>
      'The quick switcher opens with your mentions, voice channels with people in them and your recent voice channels, and searches list them first. Turn off for the standard order.';

  @override
  String get partyQuickSwitcherInVoice => 'you are in this channel';

  @override
  String get partyQuickSwitcherConnectedBadge => 'Connected';

  @override
  String get partyQuickSwitcherJoinFooterHint =>
      'Ctrl+Enter joins the selected voice channel';

  @override
  String partyNotificationChannelDirectMessages(String productName) {
    return '$productName direct messages';
  }

  @override
  String partyNotificationChannelMentions(String productName) {
    return '$productName mentions';
  }

  @override
  String partyNotificationChannelDescription(String productName) {
    return 'Plays the $productName sound for these notifications. Change the sound or vibration here.';
  }

  @override
  String get partyPhonePushSoundsTitle => 'Phone notification sounds';

  @override
  String partyPhonePushSoundsLabel(String productName) {
    return '$productName sounds for DMs and mentions';
  }

  @override
  String partyPhonePushSoundsDescription(String productName) {
    return 'DMs and mentions of you play their own $productName sounds, as on desktop. Change each sound\'s volume and vibration in Android\'s notification settings.';
  }

  @override
  String partyKeybindIssueSystemTakes(String owner) {
    return '$owner uses this key, so the bind may never fire.';
  }

  @override
  String partyKeybindIssueOtherAppAlso(String owner) {
    return '$owner uses this key by default. In a game, pressing it also does that.';
  }

  @override
  String partyKeybindIssuePartOf(String keys, String label) {
    return 'Pressing $keys for $label also triggers this bind.';
  }

  @override
  String get partyKeybindIssueGameKey =>
      'Games use this key. Pressing it in a game also runs this bind.';

  @override
  String get partyKeyOwnerWindows => 'Windows';

  @override
  String get partyKeyOwnerTaskManager => 'Task Manager';

  @override
  String get partyKeyOwnerXboxGameBar => 'Xbox Game Bar';

  @override
  String get partyKeyOwnerSteamOverlay => 'Steam overlay';

  @override
  String get partyKeyOwnerDiscordOverlay => 'Discord overlay';

  @override
  String get partyKeyOwnerNvidiaOverlay => 'NVIDIA overlay';

  @override
  String get partyKeyOwnerAmdOverlay => 'AMD overlay';

  @override
  String get partyKeyOwnerMacos => 'macOS';

  @override
  String partyShortcutTooltip(String label, String keys) {
    return '$label ($keys)';
  }

  @override
  String partyShortcutsCheatsheetHint(String keys) {
    return 'Outside Settings, press $keys to see all your shortcuts.';
  }

  @override
  String get partyShortcutsCheatsheetOpen => 'Show all shortcuts';

  @override
  String get partyChatSendWaitingForConnection =>
      'Waiting for connection. Sends when you\'re back online.';

  @override
  String get partyChatSendRetryingSoon => 'Connection dropped. Trying again…';

  @override
  String get partyChatSendBlipSectionTitle => 'Sending messages';

  @override
  String get partyChatSendBlipSwitchLabel =>
      'Resend messages after a network blip';

  @override
  String partyChatSendBlipSwitchDescription(String productName) {
    return 'If a message fails because the connection dropped, $productName tries again up to 3 times before showing it as failed. Each try reuses the same message ID, so the server can drop a copy it already has.';
  }

  @override
  String partyOwnDeviceNoticeGuarded(
    int count,
    String channel,
    String productName,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You\'re also in $channel on $count other devices. $productName isn\'t playing them here.',
    );
    return '$_temp0';
  }

  @override
  String partyOwnDeviceNoticeGuardedOne(String channel, String productName) {
    return 'You\'re also in $channel on another device. $productName isn\'t playing it here.';
  }

  @override
  String partyOwnDeviceNoticeUnguarded(int count, String channel) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You\'re also in $channel on $count other devices. You may hear yourself.',
    );
    return '$_temp0';
  }

  @override
  String partyOwnDeviceNoticeUnguardedOne(String channel) {
    return 'You\'re also in $channel on another device. You may hear yourself.';
  }

  @override
  String get partyOwnDeviceThisCall => 'this call';

  @override
  String get partyOwnDeviceLeaveThereAction => 'Leave there';

  @override
  String get partyOwnDevicesSectionTitle => 'Your other devices';

  @override
  String get partyOwnDevicesMuteSwitchLabel =>
      'Don\'t play my other devices here';

  @override
  String get partyOwnDevicesMuteSwitchDescription =>
      'When you\'re in the same voice call on this device and another one, this device doesn\'t play the other one\'s microphone, so you don\'t hear yourself. Others in the call still hear both until you leave on one.';

  @override
  String get partyOwnDevicesSearchKeywords =>
      'echo, phone, second device, two devices, hear myself, other device';

  @override
  String get partyVoiceErrorNoNetwork =>
      'You\'re offline. Join voice again once your internet is back.';

  @override
  String get partyVoiceErrorServerUnreachable =>
      'Can\'t reach the voice server. Check your connection, or try again in a minute.';

  @override
  String get partyVoiceErrorTls =>
      'The server\'s security certificate couldn\'t be verified. Check your device\'s date and time; if it keeps happening, tell the server admin.';

  @override
  String get partyVoiceErrorMediaBlocked =>
      'Reached the server, but voice audio couldn\'t get through. A firewall, VPN or router may be blocking it.';

  @override
  String get partyVoiceErrorNotAllowed =>
      'The voice server refused this join. Try again; if it keeps happening, ask an admin to check your voice permissions.';

  @override
  String get partyVoiceErrorChatReconnecting =>
      'Chat is reconnecting. Join voice again once you\'re back online.';

  @override
  String get partyVoiceErrorLostBeforeJoin =>
      'Lost connection before joining voice. Try again in a moment.';

  @override
  String get partyVoiceErrorJoinTimedOut =>
      'Voice took too long to connect. Try again.';

  @override
  String get partyVoiceErrorNoServerDetails =>
      'The server didn\'t send voice connection details. Try again in a moment.';

  @override
  String get partyVoiceCopyErrorDetails => 'Copy details';

  @override
  String get partyVoiceErrorDetailsCopied => 'Copied error details';

  @override
  String get partyVoiceErrorNoNetworkShort =>
      'You\'re offline. Rejoin once you\'re online.';

  @override
  String get partyVoiceErrorServerUnreachableShort =>
      'Can\'t reach the voice server. Try again.';

  @override
  String get partyVoiceErrorTlsShort => 'Certificate failed. Check your clock.';

  @override
  String get partyVoiceErrorMediaBlockedShort =>
      'Voice audio blocked. Firewall or VPN?';

  @override
  String get partyVoiceErrorNotAllowedShort =>
      'Voice server refused the join. Try again.';

  @override
  String get partyVoiceErrorChatReconnectingShort =>
      'Chat is reconnecting. Rejoin when online.';

  @override
  String get partyVoiceErrorLostBeforeJoinShort =>
      'Lost connection before joining voice.';

  @override
  String get partyVoiceErrorNoServerDetailsShort =>
      'Server sent no voice details. Try again.';

  @override
  String get partyNarrowVoiceLabel => 'Compact voice page';

  @override
  String get partyNarrowVoiceHint =>
      'Below 600 pixels wide, people in the call are listed in a column and the call controls stay in view.';

  @override
  String get partyNarrowVoiceParticipantsLabel => 'People in the call';

  @override
  String get partyCalmMotionSectionTitle => 'Calm motion';

  @override
  String get partyCalmMotionDuringGameLabel =>
      'Calm motion while a full-screen game is running';

  @override
  String get partyCalmMotionDuringGameDescription =>
      'Until the game closes, transitions are instant instead of sliding or fading. While reduced motion syncs with your system, animated emoji and GIFs also pause and Accessibility shows Reduce motion as on, unless you keep them playing there.';

  @override
  String get partyCalmMotionNeedsDetectionHint =>
      'Needs \"Turn on when a full-screen game is running\" in Game mode.';

  @override
  String get partyCalmMotionSearchKeywords =>
      'motion, animation, calm, reduce, transitions';

  @override
  String get partyFirstRunTitle => 'Join your friends\' community';

  @override
  String partyFirstRunBody(String example) {
    return 'Paste the invite link a friend sent you. It looks like $example.';
  }

  @override
  String get partyFirstRunJoin => 'Join';

  @override
  String get partyFirstRunNotNow => 'Not now';

  @override
  String get partyFirstRunCreate => 'Create a community';

  @override
  String get partyFirstRunAddFriend => 'Add a friend';

  @override
  String partyInviteOtherServer(String otherHost, String hereHost) {
    return 'This invite is for another server, $otherHost. You\'re signed in to $hereHost. Ask your friend for an invite to this server, or sign in to $otherHost.';
  }

  @override
  String get partyInviteIsSignUpLink =>
      'This is a sign-up link, not an invite. Open it before you sign in to create an account.';

  @override
  String get partyLinkQualitySectionTitle => 'Voice connection quality';

  @override
  String get partyLinkQualitySectionDescription =>
      'Shows how well your own microphone reaches the voice server, measured during the call, so you can tell whether choppy voice comes from your connection.';

  @override
  String get partyLinkQualitySwitchLabel => 'Measure my voice connection';

  @override
  String get partyLinkQualitySearchConnection => 'Connection';

  @override
  String get partyLinkQualitySearchPing => 'Ping';

  @override
  String get partyLinkQualitySearchLatency => 'Latency';

  @override
  String get partyLinkQualityGood => 'Good';

  @override
  String get partyLinkQualityFair => 'Fair';

  @override
  String get partyLinkQualityPoor => 'Poor';

  @override
  String partyLinkQualityTooltip(String level, String latency) {
    return 'Your connection: $level · $latency';
  }

  @override
  String partyLinkQualityTooltipNoRtt(String level) {
    return 'Your connection: $level';
  }

  @override
  String get partyLinkQualityDetailsTitle => 'Your connection';

  @override
  String get partyLinkQualityQualityLabel => 'Quality';

  @override
  String get partyLinkQualityRoundTripLabel => 'Round trip';

  @override
  String get partyLinkQualityLossLabel => 'Packet loss';

  @override
  String get partyLinkQualityJitterLabel => 'Jitter';

  @override
  String partyLinkQualityLossValue(String percent) {
    return '$percent %';
  }

  @override
  String get partyLinkQualityNotMeasured => 'Not measured';

  @override
  String get partyLinkQualityEstimatedNote =>
      'Estimated by the voice server; nothing could be measured from your microphone right now.';

  @override
  String get partyLinkQualityServerLabel => 'Voice server rating';

  @override
  String get partyLinkQualityServerExcellent => 'Excellent';

  @override
  String get partyLinkQualityServerLost => 'Lost';

  @override
  String get partyVoiceBadgeServerMuted => 'Muted by server';

  @override
  String get partyVoiceBadgeServerDeafened => 'Deafened by server';

  @override
  String get partyVoiceBadgeCameraOn => 'Camera on';

  @override
  String get partyVoiceBadgeStreaming => 'Streaming';

  @override
  String get partyPipNamesSectionTitle => 'Picture-in-picture';

  @override
  String get partyPipNamesSwitchLabel => 'Show names in picture-in-picture';

  @override
  String get partyPipNamesSwitchDescription =>
      'Show who is on the small floating video, with a lock when a moderator muted or deafened them.';

  @override
  String get partyNowPlayingSectionTitle => 'What I\'m playing';

  @override
  String get partyNowPlayingSwitch =>
      'Show the game I\'m playing as my custom status';

  @override
  String get partyNowPlayingSwitchSubtitle =>
      'When a game runs full screen for 30 seconds, your status says what you\'re playing. It clears about a minute after the game closes.';

  @override
  String partyNowPlayingStatusText(String game) {
    return 'Playing $game';
  }

  @override
  String get partyNowPlayingExistingLabel =>
      'If you already have a custom status';

  @override
  String get partyNowPlayingExistingKeepMine => 'Keep mine';

  @override
  String get partyNowPlayingExistingRestore =>
      'Show the game, then put mine back';

  @override
  String get partyNowPlayingPrivacy =>
      'Anyone who can see your status sees the game\'s name. It also shows on your other devices.';

  @override
  String partyNowPlayingSeenTitle(String productName) {
    return 'Apps $productName has seen';
  }

  @override
  String partyNowPlayingSeenEmpty(String productName) {
    return 'Games show up here after $productName sees them full screen.';
  }

  @override
  String get partyNowPlayingHide => 'Don\'t show this one';

  @override
  String get partyNowPlayingRename => 'Rename';

  @override
  String get partyNowPlayingRenameTitle => 'Name shown to friends';

  @override
  String get partyNowPlayingRenameReset => 'Use the app\'s name';

  @override
  String get partyNowPlayingRenameSave => 'Save';

  @override
  String get partyNowPlayingResetIgnored => 'Reset ignored apps';

  @override
  String get partyHighlightWordsTitle => 'Highlight words';

  @override
  String get partyHighlightWordsDescription =>
      'Messages from others with one of these words count as mentions on this device: Game mode, sounds, notifications and speech treat them like an @mention, and the message is highlighted.';

  @override
  String partyHighlightWordsCount(int count, int max) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count of $max words',
      one: '$count of $max words',
    );
    return '$_temp0';
  }

  @override
  String get partyHighlightWordsNone =>
      'No highlight words. Only @mentions count.';

  @override
  String get partyHighlightWordsAddHint =>
      'A word or short phrase, like tank or [KRT]';

  @override
  String get partyHighlightWordsAdd => 'Add';

  @override
  String partyHighlightWordsRemove(String word) {
    return 'Remove $word';
  }

  @override
  String partyHighlightWordsPrivacy(String productName) {
    return 'The list stays on this device. The server, phone push notifications and $productName on your other devices don\'t use it.';
  }

  @override
  String get partyHighlightWordsMatchingNote =>
      'A word counts when it appears whole, in any letter case, in someone else\'s message. Words inside code, links, spoilers and mentions don\'t count. Alerts are checked when a message arrives; editing it later doesn\'t alert again.';

  @override
  String partyHighlightWordsErrorTooShort(int min) {
    return 'Use at least $min characters.';
  }

  @override
  String partyHighlightWordsErrorTooLong(int max) {
    return 'Use at most $max characters.';
  }

  @override
  String get partyHighlightWordsErrorDuplicate =>
      'That word is already in the list.';

  @override
  String partyHighlightWordsErrorFull(int max) {
    return 'The list is full. Remove a word to add another (up to $max).';
  }

  @override
  String get partyHighlightWordsErrorUnmatchable =>
      'Leave out backticks, ||, < and ://. Text inside code, spoilers, mentions and links is never matched.';

  @override
  String get partyHighlightWordsSearchKeyword => 'Keyword';

  @override
  String get partyHighlightWordsSearchNickname => 'Nickname';

  @override
  String get partyHighlightWordsSearchClanTag => 'Clan tag';

  @override
  String get partyQuickMessageTitle => 'Quick messages';

  @override
  String get partyQuickMessageDescription =>
      'Short messages you keep ready. Pick one from the button next to the message box, or put one on a key.';

  @override
  String get partyQuickMessageDescriptionPhone =>
      'Short messages you keep ready. Pick one from the button next to the message box.';

  @override
  String partyQuickMessageCount(int count, int max) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count of $max messages',
      one: '$count of $max messages',
    );
    return '$_temp0';
  }

  @override
  String get partyQuickMessageNone =>
      'No quick messages yet. Add one and a button appears next to the message box.';

  @override
  String get partyQuickMessageAddHint => 'A short message, like \"back in 5\"';

  @override
  String get partyQuickMessageAdd => 'Add';

  @override
  String partyQuickMessageEdit(String message) {
    return 'Edit \"$message\"';
  }

  @override
  String get partyQuickMessageEditField => 'Edit quick message';

  @override
  String get partyQuickMessageEditSave => 'Save message';

  @override
  String get partyQuickMessageEditCancel => 'Cancel editing';

  @override
  String partyQuickMessageMoveUp(String message) {
    return 'Move \"$message\" up';
  }

  @override
  String partyQuickMessageMoveDown(String message) {
    return 'Move \"$message\" down';
  }

  @override
  String partyQuickMessageDelete(String message) {
    return 'Delete \"$message\"';
  }

  @override
  String partyQuickMessageErrorTooLong(int max) {
    return 'Use at most $max characters.';
  }

  @override
  String get partyQuickMessageErrorDuplicate =>
      'That message is already in the list.';

  @override
  String partyQuickMessageErrorFull(int max) {
    return 'The list is full. Delete a message to add another (up to $max).';
  }

  @override
  String get partyQuickMessageErrorCommand =>
      'This would run as a command, not send as a message. Start with something else.';

  @override
  String get partyQuickMessagePingWarning =>
      'When it is sent from the list or a key, @everyone, @here and role pings are taken out.';

  @override
  String get partyQuickMessagePickerActionLabel => 'Picking a message';

  @override
  String get partyQuickMessagePickerActionInsert => 'Put it in the message box';

  @override
  String get partyQuickMessagePickerActionInsertDescription =>
      'You can change it before sending.';

  @override
  String get partyQuickMessagePickerActionSend => 'Send it at once';

  @override
  String get partyQuickMessagePickerActionSendDescription =>
      'Goes to the chat you have open.';

  @override
  String get partyQuickMessageDestinationLabel => 'Keys send to';

  @override
  String get partyQuickMessageDestinationNone => 'Nowhere';

  @override
  String get partyQuickMessageDestinationNoneDescription =>
      'Your keys do nothing until you choose a chat.';

  @override
  String get partyQuickMessageDestinationCall => 'Chat of the call I\'m in';

  @override
  String get partyQuickMessageDestinationCallDescription =>
      'Does nothing while you are not in a call.';

  @override
  String get partyQuickMessageDestinationPinned => 'A channel I pick';

  @override
  String get partyQuickMessageDestinationPinnedDescription =>
      'Always the same one, whatever is open.';

  @override
  String partyQuickMessagePinnedCurrent(String channel) {
    return 'Sending to $channel';
  }

  @override
  String get partyQuickMessagePinnedNone =>
      'No channel picked yet. Open the channel, then come back here.';

  @override
  String partyQuickMessagePinnedGone(String channel) {
    return '$channel no longer exists or you can\'t see it. Pick another channel.';
  }

  @override
  String partyQuickMessagePinnedUse(String channel) {
    return 'Use $channel';
  }

  @override
  String partyQuickMessageChannelInGuild(String channel, String guild) {
    return '$channel in $guild';
  }

  @override
  String get partyQuickMessagePinnedClear => 'Clear picked channel';

  @override
  String get partyQuickMessageKeysLabel => 'Keys';

  @override
  String get partyQuickMessageKeysDescription =>
      'Use a key with Ctrl, Alt, ⌘ or the Windows key, or F1 to F24. One key press sends one message.';

  @override
  String partyQuickMessageKeyRow(int number) {
    return 'Key $number';
  }

  @override
  String get partyQuickMessageKeyMessageNone => 'None';

  @override
  String partyQuickMessageKeyClear(int number) {
    return 'Clear key $number';
  }

  @override
  String partyQuickMessageKeysFocusedOnly(String productName) {
    return 'These keys work only while $productName is focused.';
  }

  @override
  String get partyQuickMessageKeysNoDestination =>
      'These keys send nothing until you choose a chat under \"Keys send to\".';

  @override
  String get partyQuickMessageKeysNoMessage => 'Pick a message for this key.';

  @override
  String get partyQuickMessagePrivacy =>
      'Your messages stay on this device. Keys follow the sync option in Shortcuts, so on another device a key can be set with no message on it.';

  @override
  String get partyQuickMessagePrivacyPhone =>
      'Your messages stay on this device.';

  @override
  String get partyQuickMessageKeyRefused =>
      'This key can\'t send a message, because it types a character or is easy to press by accident. Use a key with Ctrl, Alt, ⌘ or the Windows key, or F1 to F24. AltGr does not count, and on a Mac neither does Option on a letter, number or symbol.';

  @override
  String get partyQuickMessageKeybindOpen => 'Open quick messages';

  @override
  String partyQuickMessageKeybindSend(int number) {
    return 'Send quick message $number';
  }

  @override
  String get partyQuickMessageButtonLabel => 'Quick messages';

  @override
  String get partyQuickMessageEditList => 'Edit quick messages';

  @override
  String get partyQuickMessageToastSent => 'Quick message sent';

  @override
  String partyQuickMessageToastWaiting(String productName) {
    return 'Quick message not sent yet. $productName is still trying.';
  }

  @override
  String get partyQuickMessageToastNoMessage =>
      'No message on this key. Set one in Settings > Gaming > Quick messages.';

  @override
  String get partyQuickMessageToastNotChosen =>
      'Choose where keys send quick messages in Settings > Gaming > Quick messages.';

  @override
  String get partyQuickMessageToastNotInCall =>
      'Quick message not sent: you\'re not in a call.';

  @override
  String get partyQuickMessageToastOffline =>
      'Quick message not sent: no connection.';

  @override
  String get partyQuickMessageToastBusy =>
      'Quick message not sent: the last one is still sending.';

  @override
  String get partyQuickMessageToastCoolingDown =>
      'Quick message not sent: too soon after the last one.';

  @override
  String get partyQuickMessageToastNoPermission =>
      'Quick message not sent: you can\'t write in that channel.';

  @override
  String get partyQuickMessageToastSlowmode =>
      'Quick message not sent: slow mode is on in that channel.';

  @override
  String get partyQuickMessageToastNotReady =>
      'Quick message not sent: that channel hasn\'t loaded yet. Try again.';

  @override
  String get partyQuickMessageToastChannelGone =>
      'Quick message not sent: that channel no longer exists.';

  @override
  String get partyQuickMessageToastEmpty =>
      'Quick message not sent: only pings of everyone or a role were in it.';

  @override
  String get partyQuickMessageSoundLabel => 'Quick message sent or not sent';

  @override
  String get partyQuickMessageSearchMacro => 'Macro';

  @override
  String get partyQuickMessageSearchCanned => 'Canned message';

  @override
  String get partyQuickMessageSearchCallout => 'Callout';

  @override
  String get partyGameModeSummaryShowHighlight => 'Show message';

  @override
  String get partyHeaderMoreLabel => 'More channel actions';

  @override
  String get partyHeaderMoreLabelUnread =>
      'More channel actions, something unread';

  @override
  String get partyHeaderCloseSearch => 'Close search';

  @override
  String get partyCompactHeaderSectionTitle => 'Channel header';

  @override
  String get partyCompactHeaderSectionDescription =>
      'How the channel header fits a narrow window.';

  @override
  String get partyCompactHeaderLabel => 'Fold header buttons into a menu';

  @override
  String get partyCompactHeaderHint =>
      'When the channel header is too narrow for all its buttons, search becomes a button and the least used buttons move into a More menu.';

  @override
  String get partyCompactUserAreaLabel =>
      'Compact voice panel in short windows';

  @override
  String get partyCompactUserAreaHint =>
      'In a call in a short window, the voice panel at the bottom shrinks to one row with mute, deafen and disconnect, so the call gets more room.';

  @override
  String get partyCompactUserAreaExpandTooltip => 'Show the full voice panel';

  @override
  String get partyCompactUserAreaCollapseTooltip => 'Show less';

  @override
  String get partyReadyCheckMessage =>
      'Ready check: react with ✅ if you are ready, ❌ if not.';

  @override
  String get partyReadyCheckStartLabel => 'Ready check';

  @override
  String get partyReadyCheckStartDescription =>
      'Ask everyone in the call if they are ready';

  @override
  String partyReadyCheckStartBlocked(String reason) {
    return 'Ready check: $reason';
  }

  @override
  String get partyReadyCheckKeybindLabel =>
      'Ready check: start, or answer Ready';

  @override
  String get partyReadyCheckTitle => 'Ready check';

  @override
  String get partyReadyCheckTitleOwn => 'Your ready check';

  @override
  String partyReadyCheckTitleFrom(String name) {
    return 'Ready check from $name';
  }

  @override
  String partyReadyCheckTally(int ready, int total) {
    return '$ready of $total ready';
  }

  @override
  String partyReadyCheckNotReadyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count not ready',
      one: '$count not ready',
    );
    return '$_temp0';
  }

  @override
  String partyReadyCheckWaitingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count waiting',
      one: '$count waiting',
    );
    return '$_temp0';
  }

  @override
  String partyReadyCheckNoAnswerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count did not answer',
      one: '$count did not answer',
    );
    return '$_temp0';
  }

  @override
  String get partyReadyCheckEveryoneReady => 'Everyone is ready';

  @override
  String get partyReadyCheckTimeUp => 'Time is up';

  @override
  String get partyReadyCheckReadyButton => 'Ready';

  @override
  String get partyReadyCheckNotReadyButton => 'Not ready';

  @override
  String partyReadyCheckAnswerSending(String answer) {
    return '$answer, sending';
  }

  @override
  String get partyReadyCheckCancelButton => 'Cancel ready check';

  @override
  String get partyReadyCheckHideButton => 'Hide ready check';

  @override
  String partyReadyCheckHideFromButton(String name, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Hide ready checks from $name for $minutes minutes',
      one: 'Hide ready checks from $name for $minutes minute',
    );
    return '$_temp0';
  }

  @override
  String partyReadyCheckHidePersonButton(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Hide this person\'s ready checks for $minutes minutes',
      one: 'Hide this person\'s ready checks for $minutes minute',
    );
    return '$_temp0';
  }

  @override
  String get partyReadyCheckHeadingReady => 'Ready';

  @override
  String get partyReadyCheckHeadingNotReady => 'Not ready';

  @override
  String get partyReadyCheckHeadingWaiting => 'Waiting for';

  @override
  String get partyReadyCheckHeadingNoAnswer => 'Did not answer';

  @override
  String get partyReadyCheckUnknownName => 'Someone in the call';

  @override
  String partyReadyCheckAnnounceFrom(String name) {
    return 'Ready check from $name. Answer Ready or Not ready.';
  }

  @override
  String get partyReadyCheckAnnounce =>
      'Ready check. Answer Ready or Not ready.';

  @override
  String partyReadyCheckAnnounceOutcome(String result) {
    return 'Ready check finished. $result';
  }

  @override
  String get partyReadyCheckBlockedNotInCall =>
      'You are not connected to a call yet.';

  @override
  String get partyReadyCheckBlockedOffline =>
      'You are offline. Try again once you are connected.';

  @override
  String get partyReadyCheckBlockedAlreadyRunning =>
      'A ready check is already running.';

  @override
  String get partyReadyCheckBlockedStarting => 'The ready check is starting.';

  @override
  String get partyReadyCheckBlockedAlone => 'Nobody else is in the call.';

  @override
  String get partyReadyCheckBlockedPermissionsUnknown =>
      'Couldn\'t check what you may do in this chat. Try again in a moment.';

  @override
  String get partyReadyCheckBlockedCannotSend =>
      'You can\'t send messages in this call\'s chat.';

  @override
  String get partyReadyCheckBlockedCannotReact =>
      'You can\'t add reactions in this call\'s chat.';

  @override
  String partyReadyCheckBlockedSlowMode(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other:
          'Slow mode is on in this call\'s chat. Try again in $seconds seconds.',
      one:
          'Slow mode is on in this call\'s chat. Try again in $seconds second.',
    );
    return '$_temp0';
  }

  @override
  String partyReadyCheckBlockedCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'You just started a ready check. Try again in $seconds seconds.',
      one: 'You just started a ready check. Try again in $seconds second.',
    );
    return '$_temp0';
  }

  @override
  String get partyReadyCheckKeyHidden =>
      'You hid a ready check that may still be running. To start another one, use the Ready check button in the call.';

  @override
  String get partyReadyCheckErrorSend =>
      'Couldn\'t start the ready check. Try again.';

  @override
  String get partyReadyCheckErrorReactions =>
      'Couldn\'t add the ✅ and ❌ reactions, so the ready check was cancelled.';

  @override
  String get partyReadyCheckErrorAnswer =>
      'Couldn\'t send your answer. Try again.';

  @override
  String get partyReadyCheckErrorCancel =>
      'Couldn\'t delete the ready check message. You can delete it in the call\'s chat.';

  @override
  String get partyReadyCheckSettingsTitle => 'Ready check';

  @override
  String get partyReadyCheckSettingsLabel =>
      'Show ready checks from people in my call';

  @override
  String get partyReadyCheckSettingsDescription =>
      'A bar in the call shows who is ready and lets you answer. A ready check is a normal message in the call\'s chat, so with this off you can still answer there with a reaction, and you can still start one yourself. The shortcut then always starts a new one and never answers.';

  @override
  String get partyReadyCheckSearchKeywords =>
      'ready, not ready, squad, lobby, poll, vote, match start, everyone ready';

  @override
  String get partySettingsBackupTitle => 'Back up and move';

  @override
  String get partySettingsBackupDescription =>
      'Save your Gaming settings to a file, then load them after a reinstall or on another device.';

  @override
  String partySettingsBackupContents(String productName) {
    return 'The file holds the settings of the sections shown on this device, as plain text anyone can read. It includes your highlight words, quick messages and game names. It leaves out shortcuts, the keys of your quick messages, audio devices and account settings, so set those up again in $productName.';
  }

  @override
  String get partySettingsBackupSearchKeywords =>
      'backup, export, import, transfer, new PC, reinstall';

  @override
  String get partySettingsBackupSave => 'Save to a file';

  @override
  String get partySettingsBackupLoad => 'Load from a file';

  @override
  String get partySettingsBackupUndo => 'Undo last load';

  @override
  String get partySettingsBackupStopWaiting => 'Stop waiting';

  @override
  String get partySettingsBackupWaitingHint =>
      'Waiting for the file window. If it did not open, stop waiting and try again.';

  @override
  String partySettingsBackupSaveDialogTitle(String productName) {
    return 'Save $productName settings';
  }

  @override
  String partySettingsBackupOpenDialogTitle(String productName) {
    return 'Choose a $productName settings file';
  }

  @override
  String get partySettingsBackupSaved => 'Settings saved to a file';

  @override
  String get partySettingsBackupSaveFailed =>
      'Could not save the file. Check that you can write to that folder, then try again.';

  @override
  String partySettingsBackupLoaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count settings loaded',
      one: '$count setting loaded',
    );
    return '$_temp0';
  }

  @override
  String get partySettingsBackupUndoAction => 'Undo';

  @override
  String partySettingsBackupUndone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count settings put back',
      one: '$count setting put back',
    );
    return '$_temp0';
  }

  @override
  String get partySettingsBackupNothingToUndo =>
      'Nothing left to undo. Those settings have changed since the load.';

  @override
  String partySettingsBackupNotAFile(String productName) {
    return 'That is not a $productName settings file. Nothing was changed.';
  }

  @override
  String partySettingsBackupTooLarge(String productName) {
    return 'That file is too large to be a $productName settings file. Nothing was changed.';
  }

  @override
  String partySettingsBackupNewerVersion(String productName) {
    return 'That file comes from a newer $productName. Update $productName, then load it again. Nothing was changed.';
  }

  @override
  String get partySettingsBackupCouldNotRead =>
      'Could not read that file. Nothing was changed.';

  @override
  String get partySettingsBackupCouldNotApply =>
      'Could not apply these settings. Everything was put back as it was.';

  @override
  String get partySettingsBackupUndoFailed =>
      'Could not undo the load. Your settings were left as they are.';

  @override
  String partySettingsBackupNotKept(String productName) {
    return 'These settings are active now, but $productName could not store them. They may be gone after a restart.';
  }

  @override
  String get partySettingsBackupPreviewTitle => 'Load these settings?';

  @override
  String get partySettingsBackupPreviewIntro =>
      'Ticked sections change at once. Settings that are not listed stay as they are.';

  @override
  String partySettingsBackupPreviewSavedOn(String date) {
    return 'Saved on $date';
  }

  @override
  String get partySettingsBackupPreviewListNote =>
      'A ticked list replaces the one you have now.';

  @override
  String get partySettingsBackupPreviewMatches =>
      'Your settings already match this file.';

  @override
  String get partySettingsBackupSelectAll => 'Select all';

  @override
  String get partySettingsBackupSelectNone => 'Select none';

  @override
  String get partySettingsBackupApply => 'Apply';

  @override
  String partySettingsBackupGroupLabel(String section, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes',
      one: '$count change',
    );
    return '$section, $_temp0';
  }

  @override
  String get partySettingsBackupGroupOther => 'Other';

  @override
  String partySettingsBackupChangeValues(String current, String next) {
    return 'Now: $current. After loading: $next.';
  }

  @override
  String get partySettingsBackupValueOn => 'On';

  @override
  String get partySettingsBackupValueOff => 'Off';

  @override
  String get partySettingsBackupValueUnknown => 'Another choice';

  @override
  String get partySettingsBackupSettingUnknown => 'Another setting';

  @override
  String get partySettingsBackupSettingIgnoredApps =>
      'Apps never shown to friends';

  @override
  String get partySettingsBackupSettingRenamedApps => 'Names you gave apps';

  @override
  String partySettingsBackupRenamedApp(String app, String name) {
    return '$app shown as $name';
  }

  @override
  String partySettingsBackupListAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adds $count entries:',
      one: 'Adds $count entry:',
    );
    return '$_temp0';
  }

  @override
  String partySettingsBackupListRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Removes $count entries:',
      one: 'Removes $count entry:',
    );
    return '$_temp0';
  }

  @override
  String partySettingsBackupListMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'and $count more',
      one: 'and $count more',
    );
    return '$_temp0';
  }

  @override
  String get partySettingsBackupListReordered =>
      'Same entries, in a different order';

  @override
  String get partySettingsBackupReviewFriends =>
      'Changes what friends can see about the game you play, so this starts unticked.';

  @override
  String get partySettingsBackupReviewKeys =>
      'Lets keys or mouse buttons work while another app is in front, so this starts unticked.';

  @override
  String get partySettingsBackupReviewSends =>
      'Changes where your quick message keys send, so this starts unticked.';

  @override
  String partySettingsBackupReviewRejoin(String productName) {
    return 'Makes $productName join voice by itself when it opens, so this starts unticked.';
  }

  @override
  String partySettingsBackupLeftOutNotUsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count settings in the file are not used on this device.',
      one: '$count setting in the file is not used on this device.',
    );
    return '$_temp0';
  }

  @override
  String partySettingsBackupLeftOutUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count settings in the file could not be read and are left out.',
      one: '$count setting in the file could not be read and is left out.',
    );
    return '$_temp0';
  }

  @override
  String partySettingsBackupLeftOutEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count list entries in the file are left out because they are not valid.',
      one: '$count list entry in the file is left out because it is not valid.',
    );
    return '$_temp0';
  }

  @override
  String get partyMatchCheckTitle => 'Pre-match check';

  @override
  String get partyMatchCheckDescription =>
      'See in one place whether your friends will hear you and you will hear them: microphone, sound, push-to-talk, mute, connection, Game mode and notifications. The microphone opens only when you start its test, and nothing is saved.';

  @override
  String get partyMatchCheckRun => 'Run the check';

  @override
  String get partyMatchCheckMenuItem => 'Pre-match check';

  @override
  String get partyMatchCheckAgain => 'Check again';

  @override
  String get partyMatchCheckStatusOk => 'OK';

  @override
  String get partyMatchCheckStatusAttention => 'Needs attention';

  @override
  String get partyMatchCheckStatusUnknown => 'Can\'t tell';

  @override
  String get partyMatchCheckSummaryReady =>
      'Ready. Your friends can hear you and you can hear them.';

  @override
  String partyMatchCheckSummaryAttention(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things to fix',
      one: '$count thing to fix',
    );
    return '$_temp0';
  }

  @override
  String partyMatchCheckSummaryUnknown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nothing wrong found, $count not checked',
      one: 'Nothing wrong found, $count not checked',
    );
    return '$_temp0';
  }

  @override
  String partyMatchCheckSummaryAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alert settings to look at',
      one: '$count alert setting to look at',
    );
    return '$_temp0';
  }

  @override
  String get partyMatchCheckRowMicrophone => 'Microphone';

  @override
  String get partyMatchCheckRowMicLevel => 'Microphone level';

  @override
  String get partyMatchCheckRowOutput => 'Sound';

  @override
  String get partyMatchCheckRowInputMode => 'Voice activity or push-to-talk';

  @override
  String get partyMatchCheckRowSelfAudio => 'Mute and deafen';

  @override
  String get partyMatchCheckRowConnection => 'Connection';

  @override
  String get partyMatchCheckRowGameMode => 'Game mode';

  @override
  String get partyMatchCheckRowNotifications => 'Notifications';

  @override
  String partyMatchCheckMicCallFailed(String productName) {
    return '$productName couldn\'t open your microphone for this call.';
  }

  @override
  String partyMatchCheckMicPermissionNeeded(String productName) {
    return '$productName isn\'t allowed to use the microphone yet.';
  }

  @override
  String partyMatchCheckMicPermissionBlocked(String productName) {
    return 'The system doesn\'t let $productName use the microphone.';
  }

  @override
  String partyMatchCheckMicListUnknown(String productName) {
    return '$productName couldn\'t read the list of microphones.';
  }

  @override
  String partyMatchCheckMicPermissionUnknown(String productName) {
    return '$productName couldn\'t read whether it may use the microphone.';
  }

  @override
  String partyMatchCheckMicNotConnected(String device) {
    return '$device isn\'t connected.';
  }

  @override
  String get partyMatchCheckMicNoneFound => 'No microphone found.';

  @override
  String partyMatchCheckMicReady(String device) {
    return '$device is ready to use.';
  }

  @override
  String partyMatchCheckMicConnected(String device) {
    return '$device is connected. Start the microphone test to be sure it works.';
  }

  @override
  String get partyMatchCheckLevelHeardInCall => 'The call shows you speaking.';

  @override
  String get partyMatchCheckLevelSaySomething =>
      'Say something. This turns OK when the call shows you speaking.';

  @override
  String get partyMatchCheckLevelHeard => 'We hear you.';

  @override
  String get partyMatchCheckLevelBelowActivation =>
      'We hear you, but too quietly for your activation level. Lower the level or move the microphone closer.';

  @override
  String get partyMatchCheckLevelSilent =>
      'Nothing was heard. Speak, then check your headset\'s own mute switch.';

  @override
  String get partyMatchCheckLevelFailed =>
      'The microphone couldn\'t be opened. Another app may be using it.';

  @override
  String get partyMatchCheckLevelPermissionDenied =>
      'The test needs permission to use the microphone.';

  @override
  String get partyMatchCheckLevelNotRun =>
      'Not tested yet. Press play and speak. Use headphones, because the test may play your voice.';

  @override
  String get partyMatchCheckLevelStarting => 'Opening the microphone.';

  @override
  String get partyMatchCheckLevelListening =>
      'Listening. Speak as you would in a match.';

  @override
  String get partyMatchCheckLevelUnclear =>
      'Something came in, but it didn\'t stand out as a voice. Speak a little louder.';

  @override
  String get partyMatchCheckLevelNoSamples =>
      'The microphone opened, but no level arrived, so this can\'t be told here.';

  @override
  String get partyMatchCheckOutputVolumeZero => 'Your output volume is at 0%.';

  @override
  String partyMatchCheckOutputNotConnected(String device) {
    return '$device isn\'t connected.';
  }

  @override
  String partyMatchCheckOutputNamedDevice(String device) {
    return 'The test sound plays on the system default, so $device can\'t be checked here.';
  }

  @override
  String get partyMatchCheckOutputNotHeard =>
      'You didn\'t hear the test sound. Check the output device and the system volume, then press Check again.';

  @override
  String get partyMatchCheckOutputHeard => 'You heard the test sound.';

  @override
  String get partyMatchCheckOutputNotTried => 'Play a test sound to check.';

  @override
  String get partyMatchCheckOutputQuestion => 'Did you hear it?';

  @override
  String get partyMatchCheckModeVoiceActivity =>
      'Your microphone opens when you speak.';

  @override
  String get partyMatchCheckModeNoKey =>
      'Push-to-talk is on, but it has no key, so nobody can hear you.';

  @override
  String partyMatchCheckModeKeyWorks(String key) {
    return '$key works while a game has the keyboard.';
  }

  @override
  String partyMatchCheckModeKeyWorksOutsideCall(String key) {
    return '$key works while a game has the keyboard. A game running as administrator can block it; that is only noticed once you are in voice.';
  }

  @override
  String partyMatchCheckModeKeyIssue(String key, String problem) {
    return '$key: $problem';
  }

  @override
  String partyMatchCheckModeKeyNotGlobal(String key, String productName) {
    return '$key is set to work only inside $productName, not in a game.';
  }

  @override
  String partyMatchCheckModeKeyNotReportable(String key) {
    return '$key can\'t work while a game has the keyboard. Choose another key.';
  }

  @override
  String partyMatchCheckModeListenerOff(String key, String productName) {
    return '$key works only while $productName has the keyboard. Keys in games are off or couldn\'t start.';
  }

  @override
  String partyMatchCheckModeFocusedOnlyPlatform(
    String key,
    String productName,
  ) {
    return '$key works only while $productName has the keyboard. This system has no way to use it in a game.';
  }

  @override
  String partyMatchCheckModeKeyUnknown(String productName) {
    return '$productName can\'t tell yet whether push-to-talk works in a game.';
  }

  @override
  String get partyMatchCheckSelfServerMuted =>
      'You are muted by the server. Ask a moderator.';

  @override
  String get partyMatchCheckSelfServerDeafened =>
      'You are deafened by the server. Ask a moderator.';

  @override
  String get partyMatchCheckSelfMuted => 'You are muted.';

  @override
  String get partyMatchCheckSelfDeafened =>
      'You are deafened, so you hear nobody and nobody hears you.';

  @override
  String get partyMatchCheckSelfPending =>
      'Waiting for the server to confirm your last change.';

  @override
  String get partyMatchCheckSelfClear => 'You aren\'t muted or deafened.';

  @override
  String get partyMatchCheckLinkRestoring => 'Reconnecting to voice.';

  @override
  String get partyMatchCheckLinkConnecting => 'Joining voice.';

  @override
  String get partyMatchCheckLinkFailed =>
      'The voice connection failed. Leave and join again.';

  @override
  String partyMatchCheckLinkQuality(String level) {
    return 'Voice connection: $level.';
  }

  @override
  String partyMatchCheckLinkQualityRtt(String level, int ms) {
    return 'Voice connection: $level, $ms ms round trip.';
  }

  @override
  String get partyMatchCheckLinkUnknown => 'Voice quality isn\'t measured yet.';

  @override
  String get partyMatchCheckLinkGatewayConnected =>
      'Connected. Voice quality is measured once you are in a call.';

  @override
  String get partyMatchCheckLinkOffline =>
      'This device has no internet connection.';

  @override
  String partyMatchCheckLinkGatewayConnecting(String productName) {
    return '$productName is still connecting.';
  }

  @override
  String partyMatchCheckLinkGatewayReconnecting(String productName) {
    return '$productName lost its connection and is trying again.';
  }

  @override
  String partyMatchCheckLinkGatewayFailed(String productName) {
    return '$productName isn\'t connected.';
  }

  @override
  String partyMatchCheckLinkGatewayUnknown(String productName) {
    return '$productName can\'t read its connection right now.';
  }

  @override
  String get partyMatchCheckGameModeOn => 'Game mode is on.';

  @override
  String get partyMatchCheckGameModePaused =>
      'Game mode is paused until the game closes.';

  @override
  String get partyMatchCheckGameModeAutoFullScreen =>
      'Turns on by itself when a full-screen game is running.';

  @override
  String get partyMatchCheckGameModeAutoInVoice =>
      'Turns on by itself while you are in voice.';

  @override
  String get partyMatchCheckGameModeOff =>
      'Off, and it won\'t turn on by itself.';

  @override
  String get partyMatchCheckGameModeOffNoDetection =>
      'Off, and it won\'t turn on by itself. Full-screen games can\'t be detected on this system.';

  @override
  String partyMatchCheckNotificationsAppOff(String productName) {
    return 'Notifications are off in $productName.';
  }

  @override
  String get partyMatchCheckNotificationsStreamer =>
      'Streamer mode is hiding notifications.';

  @override
  String partyMatchCheckNotificationsBlocked(String productName) {
    return 'The system doesn\'t let $productName show notifications.';
  }

  @override
  String partyMatchCheckNotificationsOn(String productName) {
    return '$productName may show notifications.';
  }

  @override
  String partyMatchCheckNotificationsUnknown(String productName) {
    return '$productName couldn\'t read whether it may show notifications.';
  }

  @override
  String partyMatchCheckNotificationsUnreadable(String productName) {
    return 'On in $productName. $productName can\'t read the system\'s own setting.';
  }

  @override
  String get partyMatchCheckActionAllowMic => 'Allow microphone';

  @override
  String get partyMatchCheckActionSystemSettings => 'Open system settings';

  @override
  String get partyMatchCheckActionAudioSettings => 'Open audio settings';

  @override
  String get partyMatchCheckActionActivationLevel => 'Change activation level';

  @override
  String get partyMatchCheckActionPlaySound => 'Play test sound';

  @override
  String get partyMatchCheckActionChooseKey => 'Choose a key';

  @override
  String get partyMatchCheckActionShortcuts => 'Open keybinds';

  @override
  String get partyMatchCheckActionVoiceKeys => 'Open voice keys';

  @override
  String get partyMatchCheckActionUnmute => 'Unmute';

  @override
  String get partyMatchCheckActionUndeafen => 'Undeafen';

  @override
  String get partyMatchCheckActionRetry => 'Try now';

  @override
  String get partyMatchCheckActionResumeGameMode => 'Turn back on';

  @override
  String get partyMatchCheckActionGameMode => 'Open Game mode';

  @override
  String get partyMatchCheckActionNotifications => 'Turn on notifications';

  @override
  String get partyMatchCheckActionStreamerMode => 'Open streamer mode';

  @override
  String get partyMatchCheckYes => 'Yes';

  @override
  String get partyMatchCheckNo => 'No';

  @override
  String get partyMatchCheckPlayAgain => 'Play again';

  @override
  String get partyMatchCheckActionFailed => 'That didn\'t work. Try again.';

  @override
  String partyMatchCheckRowSemantics(
    String title,
    String status,
    String reason,
  ) {
    return '$title: $status. $reason';
  }

  @override
  String get partyMatchCheckChecking => 'Checking.';

  @override
  String get partyPlayTimeInsert => 'Insert a time';

  @override
  String get partyPlayTimePickerTitle => 'When?';

  @override
  String partyPlayTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count min',
      one: 'In $count min',
    );
    return '$_temp0';
  }

  @override
  String partyPlayTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count hours',
      one: 'In $count hour',
    );
    return '$_temp0';
  }

  @override
  String get partyPlayTimeToday => 'Today';

  @override
  String get partyPlayTimeTonight => 'Tonight';

  @override
  String get partyPlayTimeTomorrow => 'Tomorrow';

  @override
  String partyPlayTimeDayAndClock(String day, String time) {
    return '$day, $time';
  }

  @override
  String get partyPlayTimeDayLabel => 'Day';

  @override
  String get partyPlayTimeClockLabel => 'Time';

  @override
  String partyPlayTimeClockHint(String example) {
    return 'For example $example';
  }

  @override
  String partyPlayTimePreview(String time, String relative) {
    return '$time, $relative';
  }

  @override
  String get partyPlayTimeEveryoneSees =>
      'Everyone sees this in their own time zone';

  @override
  String partyPlayTimeShifted(String time) {
    return 'That time is skipped by the clock change. Using $time.';
  }

  @override
  String partyPlayTimeErrorInvalid(String example) {
    return 'Type a time such as $example.';
  }

  @override
  String get partyPlayTimeErrorAmbiguous =>
      'Morning or evening? Add am or pm, or type it like 21:30.';

  @override
  String get partyPlayTimeErrorPast => 'That time has already passed.';

  @override
  String get partyPlayTimeInsertButton => 'Insert';

  @override
  String get partyPlayTimeUse => 'Use this time';

  @override
  String get partyPlayTimeDismiss => 'Dismiss this suggestion';

  @override
  String partyPlayTimeSuggestionSemantics(String time) {
    return 'Time found: $time. Everyone would see it in their own time zone.';
  }

  @override
  String get partyPlayTimesTitle => 'Planning a session';

  @override
  String get partyPlayTimesDescription =>
      'Put a time in a message and everyone sees it in their own time zone. In the message box, press + and choose Insert a time.';

  @override
  String get partyPlayTimeSuggestionsLabel => 'Suggest a time when I type one';

  @override
  String get partyPlayTimeSuggestionsDescription =>
      'Typing \"tonight at 9\" or \"fri 20:30\" shows a line above the message box that can turn it into a time for everyone. Nothing changes unless you press it.';

  @override
  String partyReminderBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Remind me $minutes min before',
      one: 'Remind me $minutes min before',
    );
    return '$_temp0';
  }

  @override
  String get partyReminderAtStart => 'Remind me when it starts';

  @override
  String get partyReminderChoose => 'Remind me before a time…';

  @override
  String get partyReminderModalTitle => 'Remind me before';

  @override
  String get partyReminderCancel => 'Cancel reminder';

  @override
  String partyReminderCancelNamed(String time) {
    return 'Cancel reminder for $time';
  }

  @override
  String get partyReminderCancelAll => 'Cancel all reminders';

  @override
  String get partyReminderShowMessage => 'Show message';

  @override
  String partyReminderShowNamed(String time) {
    return 'Show message for $time';
  }

  @override
  String partyReminderSet(String time) {
    return 'Reminder set for $time';
  }

  @override
  String get partyReminderCancelled => 'Reminder cancelled';

  @override
  String get partyReminderUndo => 'Undo';

  @override
  String partyReminderFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You already have $count reminders. Cancel one in Settings > Gaming first.',
    );
    return '$_temp0';
  }

  @override
  String get partyReminderPassed =>
      'Too late for a reminder: that time is over or about to start.';

  @override
  String partyReminderStartsIn(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Starts in $minutes min',
      one: 'Starts in $minutes min',
    );
    return '$_temp0';
  }

  @override
  String get partyReminderStartingNow => 'Starting now';

  @override
  String partyReminderStartedAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Started $minutes min ago',
      one: 'Started $minutes min ago',
    );
    return '$_temp0';
  }

  @override
  String partyReminderSeveral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions start soon',
      one: '$count session starts soon',
    );
    return '$_temp0';
  }

  @override
  String partyReminderMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You missed $count reminders',
      one: 'You missed $count reminder',
    );
    return '$_temp0';
  }

  @override
  String partyReminderDueInChannel(String due, String channel) {
    return '$due · $channel';
  }

  @override
  String partyReminderNotificationBody(String time, String channel) {
    return '$time · $channel';
  }

  @override
  String get partyReminderListTitle => 'Reminders on this device';

  @override
  String partyReminderListNote(String productName) {
    return '$productName must be running and signed in to this account to remind you; in the tray is fine. Set one from the menu of a message with a time in it. Resetting this page does not cancel reminders.';
  }

  @override
  String get partyReminderListEmpty => 'No reminders set.';

  @override
  String get partyReminderListDesktopOnly =>
      'Reminders for times in messages are in the desktop app.';

  @override
  String get partyTeamPickerTitle => 'Teams and random picks';

  @override
  String get partyTeamPickerEntryHint =>
      'Random teams, turn order, or a map from a list';

  @override
  String get partyTeamPickerModeLabel => 'What to draw';

  @override
  String get partyTeamPickerModeTeams => 'Random teams';

  @override
  String get partyTeamPickerModeOrder => 'Random order';

  @override
  String get partyTeamPickerModeOnePerson => 'One person';

  @override
  String get partyTeamPickerModeFromList => 'One entry from a list';

  @override
  String partyTeamPickerPeopleHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Who is playing: $count people',
      one: 'Who is playing: $count person',
    );
    return '$_temp0';
  }

  @override
  String get partyTeamPickerSelectAll => 'Select all';

  @override
  String get partyTeamPickerSelectNone => 'Select none';

  @override
  String get partyTeamPickerBotLabel => 'Bot';

  @override
  String get partyTeamPickerGuestLabel => 'Guest';

  @override
  String get partyTeamPickerUnknownPerson => 'Unknown player';

  @override
  String get partyTeamPickerNamesLoading => 'Loading names...';

  @override
  String get partyTeamPickerNamesFailed => 'Some names could not be loaded.';

  @override
  String get partyTeamPickerRetry => 'Retry';

  @override
  String get partyTeamPickerOnlyYou =>
      'Only you are in this call. Add the others by name.';

  @override
  String get partyTeamPickerGuestField => 'Add someone who is not in the call';

  @override
  String get partyTeamPickerGuestHint => 'Name';

  @override
  String get partyTeamPickerGuestAdd => 'Add';

  @override
  String partyTeamPickerGuestLimit(int max) {
    return 'You can add up to $max people by name.';
  }

  @override
  String partyTeamPickerGuestRemove(String name) {
    return 'Remove $name';
  }

  @override
  String partyTeamPickerTeamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teams',
      one: '$count team',
    );
    return '$_temp0';
  }

  @override
  String get partyTeamPickerTeamCountFewer => 'Fewer teams';

  @override
  String get partyTeamPickerTeamCountMore => 'More teams';

  @override
  String get partyTeamPickerRulesTitle => 'Keep together or apart';

  @override
  String partyTeamPickerRulesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rules',
      one: '$count rule',
    );
    return '$_temp0';
  }

  @override
  String get partyTeamPickerRuleFirst => 'First person';

  @override
  String get partyTeamPickerRuleSecond => 'Second person';

  @override
  String get partyTeamPickerRulePersonHint => 'Choose a person';

  @override
  String get partyTeamPickerRuleKind => 'Rule';

  @override
  String get partyTeamPickerRuleTogether => 'Same team';

  @override
  String get partyTeamPickerRuleApart => 'Different teams';

  @override
  String get partyTeamPickerRuleAdd => 'Add rule';

  @override
  String partyTeamPickerRuleTogetherLine(String first, String second) {
    return '$first and $second: same team';
  }

  @override
  String partyTeamPickerRuleApartLine(String first, String second) {
    return '$first and $second: different teams';
  }

  @override
  String partyTeamPickerRuleUnused(String name) {
    return 'Not used: $name is not playing';
  }

  @override
  String partyTeamPickerRuleRemove(String rule) {
    return 'Remove rule: $rule';
  }

  @override
  String partyTeamPickerRuleLimit(int max) {
    return 'You can set up to $max rules.';
  }

  @override
  String get partyTeamPickerRolesField => 'Roles to hand out (optional)';

  @override
  String get partyTeamPickerRolesHint => 'Tank, Healer, Damage, Damage';

  @override
  String get partyTeamPickerListField => 'Your list';

  @override
  String get partyTeamPickerListHint =>
      'One entry per line, or separated by commas';

  @override
  String get partyTeamPickerRecentLists => 'Recent lists';

  @override
  String partyTeamPickerRecentUse(String name) {
    return 'Use list: $name';
  }

  @override
  String partyTeamPickerRecentRemove(String name) {
    return 'Forget list: $name';
  }

  @override
  String get partyTeamPickerRecentClear => 'Clear recent lists';

  @override
  String partyTeamPickerInputTooFew(int min) {
    String _temp0 = intl.Intl.pluralLogic(
      min,
      locale: localeName,
      other: 'Enter at least $min entries.',
      one: 'Enter at least $min entry.',
    );
    return '$_temp0';
  }

  @override
  String partyTeamPickerInputTooMany(int max) {
    return 'Use at most $max entries.';
  }

  @override
  String partyTeamPickerInputTooLong(int max) {
    return 'This text is too long. Use at most $max characters.';
  }

  @override
  String get partyTeamPickerBlockedNoPeople => 'Tick someone who is playing.';

  @override
  String get partyTeamPickerBlockedTooFewPeople =>
      'Tick at least 2 people, or add someone by name.';

  @override
  String partyTeamPickerBlockedTooManyPeople(int max) {
    return 'Tick at most $max people.';
  }

  @override
  String get partyTeamPickerRoll => 'Roll';

  @override
  String get partyTeamPickerRollAgain => 'Roll again';

  @override
  String get partyTeamPickerImpossibleContradiction =>
      'The rules contradict each other: two people are kept both together and apart.';

  @override
  String get partyTeamPickerImpossibleTogetherTooLarge =>
      'Too many people are kept together to fit in one team.';

  @override
  String partyTeamPickerImpossibleNoArrangement(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No split into $count teams meets every rule.',
      one: 'No split into $count team meets every rule.',
    );
    return '$_temp0';
  }

  @override
  String get partyTeamPickerRandomFailed =>
      'Could not get a random number. Nothing was drawn.';

  @override
  String partyTeamPickerRollNumber(int number) {
    return 'Roll $number';
  }

  @override
  String get partyTeamPickerPrivate =>
      'Only you can see this until you post it.';

  @override
  String partyTeamPickerTeamHeading(int number) {
    return 'Team $number';
  }

  @override
  String partyTeamPickerTeamSemantics(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Team $number, $count people',
      one: 'Team $number, $count person',
    );
    return '$_temp0';
  }

  @override
  String partyTeamPickerUnusedRoles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count roles were not handed out.',
      one: '$count role was not handed out.',
    );
    return '$_temp0';
  }

  @override
  String partyTeamPickerOutOfPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Out of $count people',
      one: 'Out of $count person',
    );
    return '$_temp0';
  }

  @override
  String partyTeamPickerOutOfItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Out of $count entries',
      one: 'Out of $count entry',
    );
    return '$_temp0';
  }

  @override
  String get partyTeamPickerPost => 'Post to chat';

  @override
  String get partyTeamPickerPostAgain => 'Try again';

  @override
  String get partyTeamPickerCopy => 'Copy';

  @override
  String get partyTeamPickerPosting => 'Posting...';

  @override
  String get partyTeamPickerPosted => 'Posted to the call\'s chat.';

  @override
  String get partyTeamPickerPostLeftCall =>
      'You left this call. You can still copy the text.';

  @override
  String get partyTeamPickerPostNotAllowed =>
      'You can\'t send messages in this call\'s chat. You can still copy the text.';

  @override
  String get partyTeamPickerPostTooLong =>
      'Too long to post here. You can still copy the text.';

  @override
  String get partyTeamPickerPostNoConnection =>
      'You are offline. Post when the connection is back.';

  @override
  String get partyTeamPickerPostChecking =>
      'Checking whether you can post here...';

  @override
  String get partyTeamPickerPostSlowmode =>
      'Slowmode is on in this chat. Try again in a moment.';

  @override
  String partyTeamPickerPostSlowmodeWait(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Slowmode is on in this chat. Try again in $seconds seconds.',
      one: 'Slowmode is on in this chat. Try again in $seconds second.',
    );
    return '$_temp0';
  }

  @override
  String get partyTeamPickerPostSlowmodeOver =>
      'Not posted yet: slowmode was on.';

  @override
  String get partyTeamPickerPostUnreachable =>
      'Could not reach the server. Nothing was posted.';

  @override
  String get partyTeamPickerPostFailed =>
      'The server turned the message down. Nothing was posted.';

  @override
  String get partyTeamPickerPostUnsure =>
      'Could not confirm that it was posted. Check the chat, or try again: it will not be posted twice.';

  @override
  String get partyTeamPickerPostUnsureExpired =>
      'Check the chat. If it is not there, copy the text.';

  @override
  String get partyTeamPickerClosedNotPosted =>
      'Your random result was not posted to the call\'s chat.';

  @override
  String get partyTeamPickerClosedUnsure =>
      'Could not confirm that your random result was posted. Check the call\'s chat.';

  @override
  String partyTeamPickerPostTeamsTitle(int number) {
    return 'Random teams (roll $number of $number)';
  }

  @override
  String partyTeamPickerPostTeamLine(int number, String names) {
    return 'Team $number: $names';
  }

  @override
  String partyTeamPickerPostOrderTitle(int number) {
    return 'Random order (roll $number of $number)';
  }

  @override
  String partyTeamPickerPostOrderLine(int position, String name) {
    return '$position: $name';
  }

  @override
  String partyTeamPickerPostOrderRoleLine(
    int position,
    String name,
    String role,
  ) {
    return '$position: $name, $role';
  }

  @override
  String partyTeamPickerPostPersonTitle(int people, int number) {
    String _temp0 = intl.Intl.pluralLogic(
      people,
      locale: localeName,
      other: 'Random pick from $people people (roll $number of $number)',
      one: 'Random pick from $people person (roll $number of $number)',
    );
    return '$_temp0';
  }

  @override
  String partyTeamPickerPostPersonLine(String name) {
    return 'Picked: $name';
  }

  @override
  String partyTeamPickerPostListTitle(int number) {
    return 'Random pick from a list (roll $number of $number)';
  }

  @override
  String partyTeamPickerPostListLine(int count, String item) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Picked from $count: $item',
      one: 'Picked from $count: $item',
    );
    return '$_temp0';
  }

  @override
  String get partyUploadFitSectionTitle => 'Sharing screenshots';

  @override
  String get partyUploadFitSectionDescription =>
      'What happens when a picture is over the upload limit.';

  @override
  String get partyUploadFitOfferLabel => 'Offer a smaller copy';

  @override
  String partyUploadFitOfferHint(String productName) {
    return 'When a PNG, JPEG or BMP picture is over the upload limit, $productName offers a smaller copy that fits. Nothing is attached until you choose, and the original is not changed. Off shows the standard error.';
  }

  @override
  String get partyUploadFitSearchTerms =>
      'screenshot, image size, upload limit, compress';

  @override
  String get partyUploadFitDialogTitle => 'Attach a smaller copy?';

  @override
  String partyUploadFitDialogBody(int count, String limit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'These files are each over the $limit upload limit.',
      one: 'This is over the $limit upload limit.',
    );
    return '$_temp0 Nothing is attached until you choose.';
  }

  @override
  String partyUploadFitDialogBodyTogether(String limit) {
    return 'Together, these files are over the $limit upload limit. Nothing is attached until you choose.';
  }

  @override
  String get partyUploadFitWaiting => 'Waiting…';

  @override
  String get partyUploadFitWorking => 'Making a smaller copy…';

  @override
  String partyUploadFitBefore(int width, int height, String size) {
    return '$width × $height, $size';
  }

  @override
  String partyUploadFitBeforeSpoken(int width, int height, String size) {
    return '$width by $height pixels, $size';
  }

  @override
  String partyUploadFitBeforeAfter(
    int width,
    int height,
    String size,
    int newWidth,
    int newHeight,
    String newSize,
  ) {
    return '$width × $height, $size → $newWidth × $newHeight, $newSize';
  }

  @override
  String partyUploadFitBeforeAfterSpoken(
    int width,
    int height,
    String size,
    int newWidth,
    int newHeight,
    String newSize,
  ) {
    return 'Original $width by $height pixels, $size. Smaller copy $newWidth by $newHeight pixels, $newSize.';
  }

  @override
  String partyUploadFitKeptCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other files are attached as they are.',
      one: '$count other file is attached as it is.',
    );
    return '$_temp0';
  }

  @override
  String get partyUploadFitOriginalNote =>
      'The original is not changed. Location and camera details are not in the smaller copy.';

  @override
  String get partyUploadFitAttachOne => 'Attach smaller copy';

  @override
  String partyUploadFitAttachMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Attach $count files',
      one: 'Attach $count file',
    );
    return '$_temp0';
  }

  @override
  String partyUploadFitAnnounceReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count smaller copies are ready to attach.',
    );
    return '$_temp0';
  }

  @override
  String get partyUploadFitAnnounceReadyOne =>
      'The smaller copy is ready to attach.';

  @override
  String get partyUploadFitAnnounceNone =>
      'No smaller copy could be made, so nothing will be attached.';

  @override
  String get partyUploadFitReasonAnimated =>
      'Animated pictures can\'t be made smaller here. This one won\'t be attached.';

  @override
  String get partyUploadFitReasonUnsupported =>
      'This type of file can\'t be made smaller here. It won\'t be attached.';

  @override
  String get partyUploadFitReasonTooLarge =>
      'This is too large to make smaller here. It won\'t be attached.';

  @override
  String get partyUploadFitReasonUnreadable =>
      'This picture couldn\'t be read. It won\'t be attached.';

  @override
  String get partyUploadFitReasonCannotFit =>
      'This can\'t be made small enough and still be readable. It won\'t be attached.';

  @override
  String get partyUploadFitReasonTimedOut =>
      'Making a smaller copy took too long. This won\'t be attached.';

  @override
  String get partyRecentSquadTitle => 'Recent squad';

  @override
  String get partyRecentSquadTooltip => 'Recent squad: people from your calls';

  @override
  String get partyRecentSquadLinkDetail => 'People you were in a call with';

  @override
  String get partyRecentSquadSectionDescription =>
      'Remember who you played with, so you can find them after the match.';

  @override
  String get partyRecentSquadSwitchLabel => 'Remember people from my calls';

  @override
  String get partyRecentSquadSwitchDescription =>
      'Lists people you spent at least a minute with in a voice call. Turning this off stops adding people and hides the list. It does not delete people already saved.';

  @override
  String get partyRecentSquadPrivacy =>
      'The list stays on this device. It keeps up to 100 people for 30 days, leaves out people you blocked, and is deleted when you sign out.';

  @override
  String get partyRecentSquadSearchPlayedWith => 'Played with';

  @override
  String get partyRecentSquadSearchTeammates => 'Teammates';

  @override
  String get partyRecentSquadSearchRecentPlayers => 'Recent players';

  @override
  String get partyRecentSquadClear => 'Clear list';

  @override
  String get partyRecentSquadClearLabel => 'Clear the Recent squad list';

  @override
  String get partyRecentSquadClearConfirmTitle => 'Clear Recent squad?';

  @override
  String get partyRecentSquadClearConfirmBody =>
      'Everyone on the list is removed from this device. This can\'t be undone. Your friends and messages stay as they are.';

  @override
  String partyRecentSquadDetail(
    String duration,
    String channel,
    String community,
    String when,
  ) {
    return '$when, $duration in #$channel ($community)';
  }

  @override
  String partyRecentSquadDetailNoCommunity(
    String duration,
    String channel,
    String when,
  ) {
    return '$when, $duration in #$channel';
  }

  @override
  String partyRecentSquadDetailUnknownChannel(
    String duration,
    String community,
    String when,
  ) {
    return '$when, $duration in a voice channel ($community)';
  }

  @override
  String partyRecentSquadDetailUnknownPlace(String duration, String when) {
    return '$when, $duration in a voice channel';
  }

  @override
  String partyRecentSquadDetailDirect(String duration, String when) {
    return '$when, $duration in a direct call';
  }

  @override
  String get partyRecentSquadUnderMinute => 'less than a minute';

  @override
  String partyRecentSquadMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '$count min',
    );
    return '$_temp0';
  }

  @override
  String partyRecentSquadHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hr',
      one: '$count hr',
    );
    return '$_temp0';
  }

  @override
  String partyRecentSquadHoursMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }

  @override
  String get partyRecentSquadUnknownPlayer => 'Unknown player';

  @override
  String get partyRecentSquadEmptyTitle => 'Nobody yet';

  @override
  String get partyRecentSquadEmptyBody =>
      'People you spend at least a minute with in a voice call show up here for 30 days.';

  @override
  String get partyRecentSquadError => 'Couldn\'t load your recent squad';

  @override
  String partyRecentSquadFooter(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Only on this device. Kept for $days days.',
      one: 'Only on this device. Kept for $days day.',
    );
    return '$_temp0';
  }

  @override
  String partyRecentSquadAddFriendLabel(String name) {
    return 'Add $name as a friend';
  }

  @override
  String partyRecentSquadAcceptLabel(String name) {
    return 'Accept $name\'s friend request';
  }

  @override
  String partyRecentSquadRequestSentLabel(String name) {
    return 'Friend request sent to $name';
  }

  @override
  String partyRecentSquadMessageLabel(String name) {
    return 'Message $name';
  }

  @override
  String partyRecentSquadMoreLabel(String name) {
    return 'More actions for $name';
  }

  @override
  String get partyRecentSquadInvite => 'Invite to my call';

  @override
  String get partyRecentSquadInvited => 'Invited to my call';

  @override
  String get partyRecentSquadRemove => 'Remove from list';

  @override
  String partyRecentSquadInviteSent(String name) {
    return 'Invited $name to your call';
  }

  @override
  String get partyRecentSquadInviteNotSent =>
      'Your call changed, so no invite was sent';

  @override
  String get partyRecentSquadDetailHereNow => 'In your call now';

  @override
  String get partyStreamSaverSectionTitle => 'Video under a game';

  @override
  String partyStreamSaverSwitchLabel(String productName) {
    return 'Pause video while a full-screen game covers $productName';
  }

  @override
  String partyStreamSaverSwitchDescription(String productName) {
    return 'Cameras and streams stop downloading while you cannot see them and come back when you switch to $productName. Voice and stream audio keep playing. Nothing changes when $productName is on another monitor. Turn it off if you capture the $productName window for a recording or a stream.';
  }

  @override
  String get partyStreamSaverNeedsDetectionHint =>
      'Needs \"Turn on when a full-screen game is running\" in Game mode.';

  @override
  String get partyStreamSaverKeywords =>
      'stream, video, bandwidth, ping, lag, camera';

  @override
  String get partyStreamSaverPausedNote => 'Paused for your game';

  @override
  String get partyStreamSaverKeepLabel => 'Keep playing under a game';

  @override
  String get partyCallTimeShortUnderMinute => '< 1 min';

  @override
  String partyCallTimeShortMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String partyCallTimeShortHours(int hours) {
    return '$hours h';
  }

  @override
  String partyCallTimeShortHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get partyCallTimeWordsUnderMinute => 'less than a minute';

  @override
  String partyCallTimeWordsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return '$_temp0';
  }

  @override
  String partyCallTimeWordsHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours',
      one: '$hours hour',
    );
    return '$_temp0';
  }

  @override
  String partyCallTimeWordsHoursAndMinutes(String hours, String minutes) {
    return '$hours $minutes';
  }

  @override
  String partyCallTimeSemantics(String time) {
    return 'In this call for $time';
  }

  @override
  String partyCallTimeHoursMinutesSeconds(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String get partyCallTimeSectionTitle => 'Call time and breaks';

  @override
  String get partyCallTimeShownLabel => 'Show how long I\'ve been in the call';

  @override
  String get partyCallTimeKeywords => 'timer, duration, break, reminder';

  @override
  String get partyBreakSettingLabel => 'Suggest a break after';

  @override
  String partyBreakSettingDescription(String productName) {
    return 'Counts time in calls and, on Windows, in detected full-screen games. Five minutes away from both starts it again. Shown only inside $productName, with no sound.';
  }

  @override
  String get partyBreakOptionOff => 'Off';

  @override
  String get partyBreakOptionOneHour => '1 hour';

  @override
  String get partyBreakOptionNinetyMinutes => '1.5 hours';

  @override
  String get partyBreakOptionTwoHours => '2 hours';

  @override
  String get partyBreakOptionThreeHours => '3 hours';

  @override
  String partyBreakCardText(String time) {
    return 'You\'ve been going for about $time. Good moment for a short break, if you want one.';
  }

  @override
  String get partyBreakGotIt => 'Got it';

  @override
  String get partyBreakSnooze => 'In 15 minutes';

  @override
  String get partyBreakTurnOff => 'Turn off';

  @override
  String get partyBreakTurnedOffToast =>
      'Break reminders are off. You can turn them back on in Settings > Gaming.';

  @override
  String get partyMessageReminderMenu => 'Remind me';

  @override
  String get partyMessageReminderAfterGame => 'When I stop playing';

  @override
  String partyMessageReminderInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count minutes',
      one: 'In $count minute',
    );
    return '$_temp0';
  }

  @override
  String partyMessageReminderInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count hours',
      one: 'In $count hour',
    );
    return '$_temp0';
  }

  @override
  String partyMessageReminderToday(String time) {
    return 'Today at $time';
  }

  @override
  String partyMessageReminderTomorrow(String time) {
    return 'Tomorrow at $time';
  }

  @override
  String partyMessageReminderSetAt(String time) {
    return 'I\'ll remind you at $time';
  }

  @override
  String partyMessageReminderSetToday(String time) {
    return 'I\'ll remind you today at $time';
  }

  @override
  String partyMessageReminderSetTomorrow(String time) {
    return 'I\'ll remind you tomorrow at $time';
  }

  @override
  String get partyMessageReminderSetAfterGame =>
      'I\'ll remind you when you stop playing';

  @override
  String get partyMessageReminderUndo => 'Undo';

  @override
  String get partyMessageReminderRemoved => 'Reminder cancelled';

  @override
  String partyMessageReminderFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You already have $count reminders',
      one: 'You already have $count reminder',
    );
    return '$_temp0';
  }

  @override
  String partyMessageReminderCurrent(String when) {
    return 'Reminder: $when';
  }

  @override
  String get partyMessageReminderRemove => 'Cancel reminder';

  @override
  String get partyMessageReminderDue => 'Due';

  @override
  String partyMessageReminderAfterGameOrAt(String time) {
    return 'When you stop playing, or after $time';
  }

  @override
  String get partyMessageReminderNotificationTitle => 'Reminder';

  @override
  String get partyMessageReminderDueOne =>
      'You asked to be reminded of a message';

  @override
  String partyMessageReminderDueInChannel(String place) {
    return 'You asked to be reminded of a message in $place';
  }

  @override
  String partyMessageReminderDueInChat(String name) {
    return 'You asked to be reminded of a message in your chat with $name';
  }

  @override
  String partyMessageReminderDueSeveral(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count message reminders are due',
      one: '$count message reminder is due',
    );
    return '$_temp0';
  }

  @override
  String partyMessageReminderPlace(String channel, String server) {
    return '$channel ($server)';
  }

  @override
  String get partyMessageReminderUnknownPlace => 'Unknown chat';

  @override
  String get partyMessageReminderShowMessage => 'Show message';

  @override
  String get partyMessageReminderShowList => 'Show reminders';

  @override
  String partyMessageReminderShowListCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show reminders ($count)',
      zero: 'Show reminders',
    );
    return '$_temp0';
  }

  @override
  String get partyMessageReminderDeletedNotice => 'That message was deleted';

  @override
  String get partyMessageReminderSectionTitle => 'Message reminders';

  @override
  String partyMessageReminderCount(int count, int max) {
    return '$count of $max';
  }

  @override
  String get partyMessageReminderEmptyTitle => 'No reminders';

  @override
  String get partyMessageReminderEmptyBody =>
      'Right-click a message and choose \"Remind me\" to come back to it later. Reminders for a time written in a message are in Settings > Gaming > Planning a session.';

  @override
  String get partyMessageReminderRowLoading => 'Loading the message';

  @override
  String get partyMessageReminderRowDeleted => 'This message was deleted';

  @override
  String get partyMessageReminderRowFailed => 'Could not load this message';

  @override
  String get partyMessageReminderOpen => 'Open';

  @override
  String partyMessageReminderOpenLabel(String place, String when) {
    return 'Open the message in $place. $when';
  }

  @override
  String partyMessageReminderRemoveLabel(String place, String when) {
    return 'Cancel the reminder for $place. $when';
  }

  @override
  String partyMessageReminderLink(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Message reminders ($count)',
    );
    return '$_temp0';
  }

  @override
  String partyMessageReminderLinkDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Message reminders ($count due)',
    );
    return '$_temp0';
  }

  @override
  String partyMessageReminderSectionText(String productName) {
    return 'Right-click a message and choose \"Remind me\". A reminder waits while Game mode or Do Not Disturb is on, and comes as one quiet line. It needs $productName to be running, and is kept on this device only.';
  }

  @override
  String get partyMessageReminderNeedsDetection =>
      '\"When I stop playing\" needs \"Turn on when a full-screen game is running\" in Game mode.';

  @override
  String get partyMessageReminderKeywords =>
      'reminder, remind, later, snooze, message, bookmark, after game';

  @override
  String get partyMatchQuietTitle => 'Quiet on this device';

  @override
  String get partyMatchQuietUntilGameEnds => 'Until I stop playing';

  @override
  String get partyMatchQuietAlertAgain => 'Alert me again';

  @override
  String partyMatchQuietAlertAgainFor(String name) {
    return 'Alert me again for $name';
  }

  @override
  String get partyMatchQuietAlertAllAgain => 'Alert me for all again';

  @override
  String get partyMatchQuietCommunityAlreadyQuiet =>
      'Its community is already quiet on this device';

  @override
  String get partyMatchQuietUnnamed => 'an unnamed chat';

  @override
  String get partyMatchQuietKindChannel => 'Channel';

  @override
  String get partyMatchQuietKindCommunity => 'Community';

  @override
  String get partyMatchQuietKindDm => 'DM';

  @override
  String get partyMatchQuietKindGroupDm => 'Group DM';

  @override
  String partyMatchQuietReasonGame(String time) {
    return 'Until you stop playing (at most until $time)';
  }

  @override
  String partyMatchQuietReasonWaiting(String time) {
    return 'Waiting for a full-screen game (until $time)';
  }

  @override
  String partyMatchQuietReasonTime(String time) {
    return 'Until $time';
  }

  @override
  String partyMatchQuietBarGame(String name) {
    return '$name is quiet until you stop playing';
  }

  @override
  String partyMatchQuietBarTime(String name, String time) {
    return '$name is quiet until $time';
  }

  @override
  String partyMatchQuietBarCount(int count) {
    return '$count quiet on this device';
  }

  @override
  String partyMatchQuietStartedGame(String name) {
    return '$name is quiet until you stop playing.';
  }

  @override
  String get partyMatchQuietStartedGameNoName =>
      'Quiet until you stop playing.';

  @override
  String partyMatchQuietStartedTime(String name, String time) {
    return '$name is quiet until $time.';
  }

  @override
  String partyMatchQuietStartedTimeNoName(String time) {
    return 'Quiet until $time.';
  }

  @override
  String get partyMatchQuietMentionsThrough =>
      'Mentions of you still come through.';

  @override
  String partyMatchQuietTwoSentences(String first, String second) {
    return '$first $second';
  }

  @override
  String partyMatchQuietFull(int max) {
    return 'You can quiet up to $max at once.';
  }

  @override
  String partyMatchQuietMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages',
      one: '$count message',
    );
    return '$_temp0';
  }

  @override
  String partyMatchQuietMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentions',
      one: '$count mention',
    );
    return '$_temp0';
  }

  @override
  String partyMatchQuietArrivedBoth(String messages, String mentions) {
    return '$messages, $mentions';
  }

  @override
  String partyMatchQuietNamesTwo(String first, String second) {
    return '$first and $second';
  }

  @override
  String partyMatchQuietNamesMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count others',
      one: '$count other',
    );
    return '$first, $second and $_temp0';
  }

  @override
  String partyMatchQuietSomeChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chats',
    );
    return '$_temp0';
  }

  @override
  String get partyMatchQuietOneChat => 'one chat';

  @override
  String partyMatchQuietSomeChatsStart(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chats',
    );
    return '$_temp0';
  }

  @override
  String get partyMatchQuietOneChatStart => 'One chat';

  @override
  String partyMatchQuietWhileQuiet(int count, String names, String arrived) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'While $names were quiet: $arrived',
      one: 'While $names was quiet: $arrived',
    );
    return '$_temp0';
  }

  @override
  String partyMatchQuietArrivedMeanwhile(String arrived) {
    return 'Arrived meanwhile: $arrived';
  }

  @override
  String partyMatchQuietNoGameSeen(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No full-screen game was seen, so $names alert again.',
      one: 'No full-screen game was seen, so $names alerts again.',
    );
    return '$_temp0';
  }

  @override
  String partyMatchQuietSafetyMax(int count, String names, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names were quiet for $hours hours, so they alert again.',
      one: '$names was quiet for $hours hours, so it alerts again.',
    );
    return '$_temp0';
  }

  @override
  String get partyMatchQuietShowMessage => 'Show message';

  @override
  String partyMatchQuietHeldSoFar(String arrived) {
    return 'Held so far: $arrived';
  }

  @override
  String get partyMatchQuietEmpty => 'Nothing is quiet right now.';

  @override
  String partyMatchQuietHowTo(String menuLabel) {
    return 'Right-click a channel, a community or a DM and choose \"$menuLabel\".';
  }

  @override
  String get partyMatchQuietLetMentionsLabel => 'Let mentions of me through';

  @override
  String get partyMatchQuietLetMentionsDescription =>
      'Messages that mention you by name, or have one of your highlight words, still alert you in a channel, community or group DM you made quiet. A quiet DM stays quiet.';

  @override
  String get partyMatchQuietKeywords =>
      'quiet, mute, silence, game, match, notifications';

  @override
  String get partyMatchQuietNeedsFullScreen =>
      'Needs a full-screen or borderless game';

  @override
  String get partyMatchQuietReasonGameClosed =>
      'Your game closed. Alerts again in about a minute.';

  @override
  String get partyMatchQuietCommunityAlsoQuiet =>
      'Stays quiet while its community is quiet';

  @override
  String partyMatchQuietStillQuiet(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$names are still quiet on this device.',
      one: '$names is still quiet on this device.',
    );
    return '$_temp0';
  }

  @override
  String partyMatchQuietHowToGame(String choiceLabel) {
    return '\"$choiceLabel\" needs a full-screen or borderless game. For a game in a window, choose a length of time.';
  }

  @override
  String partyMatchQuietBarWaiting(String name) {
    return '$name is quiet, waiting for your game';
  }

  @override
  String partyMatchQuietBarGameClosed(String name) {
    return '$name alerts again in about a minute';
  }

  @override
  String get partyLobbyCodesSectionTitle => 'Lobby codes and server addresses';

  @override
  String get partyLobbyCodesSwitchLabel =>
      'Show a copy button for codes and addresses';

  @override
  String partyLobbyCodesSwitchDescription(String productName) {
    return 'Adds a small Copy button under messages with a lobby code, a server address or a console connect line. $productName only copies; it never opens or joins anything. Hidden in streamer mode.';
  }

  @override
  String get partyLobbyCodesKeywords => 'code, server address, connect';

  @override
  String partyLobbyCodesCopy(String code) {
    return 'Copy $code';
  }

  @override
  String partyLobbyCodesCopyCodeSemantics(String code) {
    return 'Copy $code, lobby code';
  }

  @override
  String partyLobbyCodesCopyAddressSemantics(String address) {
    return 'Copy $address, server address';
  }

  @override
  String partyLobbyCodesCopyConnect(String address) {
    return 'Copy connect $address';
  }

  @override
  String partyLobbyCodesCopyConnectWithPassword(String address) {
    return 'Copy connect $address + password';
  }

  @override
  String partyLobbyCodesCopied(String code) {
    return 'Copied $code';
  }

  @override
  String partyLobbyCodesCopiedWithAge(String code, String age) {
    return 'Copied $code, posted $age';
  }

  @override
  String partyLobbyCodesCopiedConnect(String address) {
    return 'Copied the connect command for $address';
  }

  @override
  String partyLobbyCodesCopiedConnectWithAge(String address, String age) {
    return 'Copied the connect command for $address, posted $age';
  }

  @override
  String get partyLobbyCodesCopiedHidden => 'Code copied';

  @override
  String partyLobbyCodesCopiedHiddenWithAge(String age) {
    return 'Code copied, posted $age';
  }

  @override
  String get partyLobbyCodesCopyFailed => 'Couldn\'t copy. Try again.';

  @override
  String get partyLobbyCodesNoChannel => 'Open a channel first.';

  @override
  String get partyLobbyCodesStillLoading => 'Messages are still loading.';

  @override
  String get partyLobbyCodesNewerNotLoaded =>
      'Newer messages aren\'t loaded. Jump to the present first.';

  @override
  String get partyLobbyCodesNoneLoaded =>
      'No lobby code in the loaded messages.';

  @override
  String get partyLobbyCodesKeybindAction => 'Copy the latest lobby code';

  @override
  String get partyLobbyCodesPasswordMark => '+ password';

  @override
  String partyLobbyCodesTooltipWithPassword(String address) {
    return '$address, with password';
  }

  @override
  String get partyLobbyCodesNotLoaded =>
      'This channel\'s messages aren\'t loaded. Open its chat and try again.';

  @override
  String get partySquadAlertTitle => 'Tell me when my squad is on';

  @override
  String get partySquadAlertDescription =>
      'Get one quiet notification when friends you picked join a voice channel in a server you share.';

  @override
  String get partySquadAlertSwitchLabel => 'Alert me when my squad is on';

  @override
  String get partySquadAlertGameModeLabel => 'Also during Game mode';

  @override
  String get partySquadAlertGameModeDescription =>
      'When off, the alert waits and shows after the match if they are still on.';

  @override
  String partySquadAlertCounts(
    int people,
    int peopleMax,
    int channels,
    int channelsMax,
  ) {
    return '$people of $peopleMax people, $channels of $channelsMax channels';
  }

  @override
  String get partySquadAlertAddFriend => 'Add a friend';

  @override
  String get partySquadAlertAddFriendHint => 'Type a name';

  @override
  String partySquadAlertAddFriendLabel(String name) {
    return 'Add $name';
  }

  @override
  String get partySquadAlertFriendsLoading => 'Loading your friends…';

  @override
  String get partySquadAlertFriendsError => 'Couldn\'t load your friends.';

  @override
  String get partySquadAlertFriendsNone => 'You have no friends to add yet.';

  @override
  String get partySquadAlertFriendsNoMatch => 'No friend matches that name.';

  @override
  String get partySquadAlertFriendsAllAdded =>
      'All your friends are on the list.';

  @override
  String get partySquadAlertChannelHint =>
      'To add a voice channel, right-click it in the channel list and pick \"Alert me when someone joins\".';

  @override
  String get partySquadAlertPeopleHeading => 'People';

  @override
  String get partySquadAlertChannelsHeading => 'Voice channels';

  @override
  String get partySquadAlertNoLongerFriend => 'No longer a friend';

  @override
  String get partySquadAlertChannelMissing => 'Channel not available';

  @override
  String partySquadAlertRemoveLabel(String name) {
    return 'Remove $name';
  }

  @override
  String partySquadAlertListAdded(String name) {
    return '$name added';
  }

  @override
  String partySquadAlertListRemoved(String name) {
    return '$name removed';
  }

  @override
  String partySquadAlertPrivacy(String productName) {
    return '$productName keeps this list on this device. Nobody is told they are on it.';
  }

  @override
  String partySquadAlertPeopleFull(int max) {
    return 'Your list is full ($max people). Remove someone first.';
  }

  @override
  String partySquadAlertChannelsFull(int max) {
    return 'Your list is full ($max channels). Remove one first.';
  }

  @override
  String get partySquadAlertDuplicate => 'Already on your list.';

  @override
  String get partySquadAlertSelf => 'You can\'t add yourself.';

  @override
  String get partySquadAlertInvalid => 'That can\'t be added right now.';

  @override
  String get partySquadAlertMenuPerson => 'Alert me when they join voice';

  @override
  String get partySquadAlertMenuChannel => 'Alert me when someone joins';

  @override
  String partySquadAlertAddedPerson(String name) {
    return 'You\'ll get an alert when $name joins voice';
  }

  @override
  String partySquadAlertAddedPersonSwitchedOn(String name) {
    return 'You\'ll get an alert when $name joins voice. Squad alerts were off and are now on';
  }

  @override
  String partySquadAlertRemovedPerson(String name) {
    return 'No more alerts for $name';
  }

  @override
  String partySquadAlertAddedChannel(String channel) {
    return 'You\'ll get an alert when someone joins #$channel';
  }

  @override
  String partySquadAlertAddedChannelSwitchedOn(String channel) {
    return 'You\'ll get an alert when someone joins #$channel. Squad alerts were off and are now on';
  }

  @override
  String partySquadAlertRemovedChannel(String channel) {
    return 'No more alerts for #$channel';
  }

  @override
  String partySquadAlertOne(String name, String channel) {
    return '$name is in #$channel';
  }

  @override
  String partySquadAlertTwo(String first, String second, String channel) {
    return '$first and $second are in #$channel';
  }

  @override
  String partySquadAlertMany(
    String first,
    String second,
    int count,
    String channel,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count others',
      one: '$count other',
    );
    return '$first, $second and $_temp0 are in #$channel';
  }

  @override
  String partySquadAlertOneAndOthers(String name, int count, String channel) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count others',
      one: '$count other',
    );
    return '$name and $_temp0 are in #$channel';
  }

  @override
  String get partySquadAlertRedacted => 'Someone you follow is in voice';

  @override
  String get partySquadAlertUnknownPerson => 'Someone';

  @override
  String get partySquadAlertUnknownChannel => 'voice';

  @override
  String get partySquadAlertUnknownServer => 'Voice channel';

  @override
  String get partySquadAlertJoin => 'Join';

  @override
  String partySquadAlertCannotJoin(String channel) {
    return 'Can\'t join #$channel right now';
  }

  @override
  String get partySquadAlertCannotJoinUnnamed =>
      'Can\'t join that channel right now';

  @override
  String get partySquadAlertSearchSquad => 'Squad';

  @override
  String get partySquadAlertSearchFriendsOnline => 'Friends online';

  @override
  String get partySquadAlertSearchVoiceAlert => 'Voice alert';

  @override
  String get partySpokenRosterTitle => 'Hear who joins and leaves';

  @override
  String get partySpokenRosterSwitchLabel => 'Say who joins or leaves my call';

  @override
  String get partySpokenRosterSwitchDescription =>
      'A computer voice, only for the call you are in. It stays quiet while you are deafened or on Do Not Disturb, and when streamer mode mutes sounds.';

  @override
  String get partySpokenRosterVolumeLabel => 'Computer voice volume';

  @override
  String partySpokenRosterVolumeDescription(
    String masterVolume,
    String notifications,
    String speed,
    String accessibility,
  ) {
    return 'On top of $masterVolume in $notifications. The speed is $speed in $accessibility.';
  }

  @override
  String partySpokenRosterVolumeValue(int percent) {
    return '$percent%';
  }

  @override
  String get partySpokenRosterSearchKeywords =>
      'voice, speech, announce, join, leave, tts, who, call, speed';

  @override
  String get partySpokenRosterSampleName => 'Ada';

  @override
  String get partySpokenRosterVoiceLanguage => 'en';

  @override
  String partySpokenRosterJoinedOne(String name) {
    return '$name joined';
  }

  @override
  String partySpokenRosterJoinedTwo(String first, String second) {
    return '$first and $second joined';
  }

  @override
  String partySpokenRosterJoinedMany(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name and $count others joined',
    );
    return '$_temp0';
  }

  @override
  String partySpokenRosterJoinedOneMore(String name) {
    return '$name and one other joined';
  }

  @override
  String get partySpokenRosterJoinedSomeone => 'Someone joined';

  @override
  String partySpokenRosterJoinedPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people joined',
    );
    return '$_temp0';
  }

  @override
  String partySpokenRosterLeftOne(String name) {
    return '$name left';
  }

  @override
  String partySpokenRosterLeftTwo(String first, String second) {
    return '$first and $second left';
  }

  @override
  String partySpokenRosterLeftMany(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name and $count others left',
    );
    return '$_temp0';
  }

  @override
  String partySpokenRosterLeftOneMore(String name) {
    return '$name and one other left';
  }

  @override
  String get partySpokenRosterLeftSomeone => 'Someone left';

  @override
  String partySpokenRosterLeftPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people left',
    );
    return '$_temp0';
  }

  @override
  String partySpokenRosterQuietSoundsDisabled(
    String setting,
    String notifications,
  ) {
    return 'Quiet now: \"$setting\" is on in $notifications.';
  }

  @override
  String partySpokenRosterMasterVolumeZero(
    String masterVolume,
    String notifications,
  ) {
    return 'Nothing to hear: $masterVolume is 0 in $notifications.';
  }

  @override
  String partySpokenRosterOwnVolumeZero(String volume) {
    return 'Nothing to hear: $volume is 0.';
  }

  @override
  String get partyShotCallerMenuItem => 'Shot caller';

  @override
  String partyShotCallerMenuLimit(int count) {
    return 'Shot caller ($count at most)';
  }

  @override
  String get partyShotCallerMenuClearAll => 'Clear all shot callers';

  @override
  String get partyShotCallerMarkerLabel => 'Shot caller';

  @override
  String get partyShotCallerSectionTitle => 'Shot caller';

  @override
  String get partyShotCallerSectionDescription =>
      'Hear your team\'s leader over everyone. Right-click or long-press them in the voice channel and tick Shot caller: while they talk, everyone else gets quieter. Only on this device; nobody else sees or hears it.';

  @override
  String get partyShotCallerSwitchLabel =>
      'Offer Shot caller in the voice menu';

  @override
  String get partyShotCallerSwitchDescription =>
      'Nothing changes until you mark someone. Up to 5 people, for this call.';

  @override
  String get partyShotCallerOthersLabel => 'How loud everyone else stays';

  @override
  String get partyShotCallerOthersDescription =>
      'Compared to the volume you set for each person.';

  @override
  String partyShotCallerPercent(int percent) {
    return '$percent%';
  }

  @override
  String get partyShotCallerReturnLabel => 'How fast others come back';

  @override
  String get partyShotCallerReturnQuick => 'Quick';

  @override
  String get partyShotCallerReturnNormal => 'Normal';

  @override
  String get partyShotCallerReturnSlow => 'Slow, for callers who pause';

  @override
  String partyShotCallerMarkedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people marked in this call',
      one: '$count person marked in this call',
    );
    return '$_temp0';
  }

  @override
  String get partyShotCallerClear => 'Clear';

  @override
  String get partyShotCallerClearLabel => 'Clear all shot callers';

  @override
  String get partyShotCallerKeywords =>
      'shot caller, leader, quieter, volume, ducking';

  @override
  String get partyConnectionHistoryTitle => 'Connection history';

  @override
  String get partyConnectionHistorySectionDescription =>
      'Look back at the lag: how your voice connection did in this call and the last few, for when a teammate says you were breaking up.';

  @override
  String get partyConnectionHistorySwitchLabel => 'Keep a connection history';

  @override
  String get partyConnectionHistorySwitchDescription =>
      'Remembers this call and up to four earlier ones, only until the app closes. While on, your connection is measured during the whole call, one small reading every 2 seconds, but not while the app is hidden. Turning this off erases the history.';

  @override
  String get partyConnectionHistoryOpenRowTitle => 'See your recent calls';

  @override
  String get partyConnectionHistoryOpenRowDescription =>
      'A timeline, what probably went wrong, and a report you can paste in chat.';

  @override
  String get partyConnectionHistoryOpen => 'Open';

  @override
  String get partyConnectionHistorySearchHistory => 'History';

  @override
  String get partyConnectionHistorySearchLag => 'Lag';

  @override
  String get partyConnectionHistorySearchBreakingUp => 'Breaking up';

  @override
  String get partyConnectionHistoryOff =>
      'Connection history is off, so nothing is remembered. You can turn it on in Settings, under Gaming.';

  @override
  String partyConnectionHistoryEmpty(String productName) {
    return 'No calls yet. The history starts by itself when you join a voice channel, and it is gone when $productName closes.';
  }

  @override
  String partyConnectionHistoryMeasuringOff(String setting) {
    return '“$setting” is off, so only the voice server\'s ratings, reconnects and device changes are recorded.';
  }

  @override
  String partyConnectionHistoryHeaderCurrent(String duration) {
    return 'This call, $duration so far';
  }

  @override
  String partyConnectionHistoryHeaderEnded(String ago, String duration) {
    return 'Ended $ago, lasted $duration';
  }

  @override
  String partyConnectionHistoryDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds s',
      one: '$seconds s',
    );
    return '$_temp0';
  }

  @override
  String partyConnectionHistoryDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      one: '$minutes min',
    );
    return '$_temp0';
  }

  @override
  String partyConnectionHistoryDurationMinutesSeconds(
    int minutes,
    int seconds,
  ) {
    return '$minutes min $seconds s';
  }

  @override
  String partyConnectionHistoryDurationHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String partyConnectionHistoryAgo(String duration) {
    return '$duration ago';
  }

  @override
  String get partyConnectionHistoryJustNow => 'just now';

  @override
  String get partyConnectionHistoryWindowLabel => 'Show';

  @override
  String get partyConnectionHistoryWindowRecent => 'Last 5 minutes';

  @override
  String get partyConnectionHistoryWindowWhole => 'Whole call';

  @override
  String partyConnectionHistoryVerdictDropped(String duration) {
    return 'Your link to the voice server was lost for $duration. That could be your network or the server.';
  }

  @override
  String get partyConnectionHistoryVerdictDirect =>
      'This was a direct call between players. Its connection is not measured.';

  @override
  String get partyConnectionHistoryVerdictNotEnough =>
      'Nothing has been measured yet.';

  @override
  String partyConnectionHistoryVerdictShared(String duration) {
    return 'Several people had trouble at the same time, so it was probably not just you: poor for $duration.';
  }

  @override
  String partyConnectionHistoryVerdictYoursLoss(String duration, String loss) {
    return 'It was probably your connection: poor for $duration, up to $loss of your voice lost.';
  }

  @override
  String partyConnectionHistoryVerdictYoursRoundTrip(
    String duration,
    String roundTrip,
  ) {
    return 'It was probably your connection: poor for $duration, with a round trip of up to $roundTrip.';
  }

  @override
  String partyConnectionHistoryVerdictYoursJitter(
    String duration,
    String jitter,
  ) {
    return 'It was probably your connection: poor for $duration, with jitter of up to $jitter.';
  }

  @override
  String partyConnectionHistoryVerdictYoursRated(String duration) {
    return 'It was probably your connection: the voice server rated it poor for $duration.';
  }

  @override
  String partyConnectionHistoryVerdictUnsteady(String duration) {
    return 'Your connection was a little unsteady: fair for $duration. Others may have heard small gaps.';
  }

  @override
  String partyConnectionHistoryVerdictSomeoneElse(String duration) {
    return 'Your side looked fine. Someone else in the call probably had trouble, for $duration.';
  }

  @override
  String get partyConnectionHistoryVerdictRatedFine =>
      'Your side looked fine, going by the voice server\'s rating.';

  @override
  String get partyConnectionHistoryVerdictUnknown =>
      'Too little was measured to tell.';

  @override
  String get partyConnectionHistoryVerdictClean => 'Your side looked fine.';

  @override
  String get partyConnectionHistoryNote =>
      'This is about what you send, not what you hear.';

  @override
  String partyConnectionHistoryStripLabel(String summary) {
    return 'Timeline from oldest to newest. $summary';
  }

  @override
  String partyConnectionHistoryAxisStart(String duration) {
    return '$duration earlier';
  }

  @override
  String get partyConnectionHistoryAxisUpdated => 'Last update';

  @override
  String get partyConnectionHistoryAxisEnd => 'End of the call';

  @override
  String get partyConnectionHistoryStateRatedFine => 'Rated fine by the server';

  @override
  String get partyConnectionHistoryStateDropped => 'Connection lost';

  @override
  String partyConnectionHistoryGapNote(String productName) {
    return 'Not measured, for example while $productName was minimized or your microphone was off.';
  }

  @override
  String get partyConnectionHistoryPeaksTitle => 'Highest values';

  @override
  String get partyConnectionHistoryReconnectsLabel => 'Reconnects';

  @override
  String partyConnectionHistoryReconnectsValue(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times, $duration in total',
      one: '$count time, $duration in total',
      zero: 'None',
    );
    return '$_temp0';
  }

  @override
  String get partyConnectionHistoryMomentsTitle => 'What happened';

  @override
  String get partyConnectionHistoryMomentsNone =>
      'Nothing long enough to list.';

  @override
  String partyConnectionHistoryMoment(String ago, String what) {
    return '$ago: $what';
  }

  @override
  String partyConnectionHistoryMomentsOmitted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count older entries are not shown.',
      one: '$count older entry is not shown.',
    );
    return '$_temp0';
  }

  @override
  String partyConnectionHistoryTroubleLoss(String duration, String loss) {
    return 'Poor for $duration, up to $loss lost';
  }

  @override
  String partyConnectionHistoryTroubleRoundTrip(
    String duration,
    String roundTrip,
  ) {
    return 'Poor for $duration, round trip up to $roundTrip';
  }

  @override
  String partyConnectionHistoryTroubleJitter(String duration, String jitter) {
    return 'Poor for $duration, jitter up to $jitter';
  }

  @override
  String partyConnectionHistoryTroubleRated(String duration) {
    return 'Rated poor by the voice server for $duration';
  }

  @override
  String partyConnectionHistoryEventReconnected(String duration) {
    return 'Reconnected after $duration';
  }

  @override
  String get partyConnectionHistoryEventServerMoved =>
      'The call moved to another voice server';

  @override
  String get partyConnectionHistoryEventMicrophoneLost =>
      'Microphone disconnected';

  @override
  String get partyConnectionHistoryEventOutputLost =>
      'Headphones or speakers disconnected';

  @override
  String get partyConnectionHistoryEventHeadsetLost => 'Headset disconnected';

  @override
  String get partyConnectionHistoryEventDeviceReturned =>
      'Audio device is back';

  @override
  String get partyConnectionHistoryEventMicrophoneChanged =>
      'Microphone changed';

  @override
  String get partyConnectionHistoryEventOutputChanged =>
      'Output device changed';

  @override
  String get partyConnectionHistoryEventEndedReconnecting =>
      'The call ended while reconnecting';

  @override
  String partyConnectionHistoryShare(String state, String percent) {
    return '$state: $percent %';
  }

  @override
  String get partyConnectionHistoryCopy => 'Copy report';

  @override
  String get partyConnectionHistoryCopied =>
      'Report copied. You can paste it in chat.';

  @override
  String get partyConnectionHistoryCopyFailed =>
      'The report could not be copied. Try again.';

  @override
  String get partyConnectionHistoryClear => 'Clear history';

  @override
  String get partyConnectionHistoryClearTitle =>
      'Clear the connection history?';

  @override
  String get partyConnectionHistoryClearBody =>
      'This removes the earlier calls and starts the record of the current call over. It cannot be undone.';

  @override
  String get partyConnectionHistoryReportHeading => 'My voice connection';

  @override
  String partyConnectionHistoryReportPeaks(
    String roundTrip,
    String loss,
    String jitter,
  ) {
    return 'Highest: round trip $roundTrip, packet loss $loss, jitter $jitter';
  }

  @override
  String partyConnectionHistoryReportLine(String label, String value) {
    return '$label: $value';
  }

  @override
  String partyConnectionHistoryVerdictCleanTrouble(String duration) {
    return 'Your side looked fine apart from $duration of trouble.';
  }

  @override
  String partyConnectionHistoryVerdictRatedFineTrouble(String duration) {
    return 'Going by the voice server\'s rating, your side looked fine apart from $duration of trouble.';
  }

  @override
  String partyConnectionHistoryVerdictSomeoneElseTrouble(
    String own,
    String duration,
  ) {
    return 'Your side looked fine apart from $own of trouble. Someone else in the call probably had trouble, for $duration.';
  }

  @override
  String partyConnectionHistoryReportDropped(String duration) {
    return 'My link to the voice server was lost for $duration. That could be my network or the server.';
  }

  @override
  String partyConnectionHistoryReportShared(String duration) {
    return 'Several people had trouble at the same time, so it was probably not just me: poor for $duration.';
  }

  @override
  String partyConnectionHistoryReportMineLoss(String duration, String loss) {
    return 'Probably my connection: poor for $duration, up to $loss of my voice lost.';
  }

  @override
  String partyConnectionHistoryReportMineRoundTrip(
    String duration,
    String roundTrip,
  ) {
    return 'Probably my connection: poor for $duration, with a round trip of up to $roundTrip.';
  }

  @override
  String partyConnectionHistoryReportMineJitter(
    String duration,
    String jitter,
  ) {
    return 'Probably my connection: poor for $duration, with jitter of up to $jitter.';
  }

  @override
  String partyConnectionHistoryReportMineRated(String duration) {
    return 'Probably my connection: the voice server rated it poor for $duration.';
  }

  @override
  String partyConnectionHistoryReportUnsteady(String duration) {
    return 'My connection was a little unsteady: fair for $duration. Others may have heard small gaps.';
  }

  @override
  String partyConnectionHistoryReportSomeoneElse(String duration) {
    return 'My side looked fine. Someone else in the call probably had trouble, for $duration.';
  }

  @override
  String partyConnectionHistoryReportSomeoneElseTrouble(
    String own,
    String duration,
  ) {
    return 'My side looked fine apart from $own of trouble. Someone else in the call probably had trouble, for $duration.';
  }

  @override
  String get partyConnectionHistoryReportRatedFine =>
      'My side looked fine, going by the voice server\'s rating.';

  @override
  String partyConnectionHistoryReportRatedFineTrouble(String duration) {
    return 'Going by the voice server\'s rating, my side looked fine apart from $duration of trouble.';
  }

  @override
  String get partyConnectionHistoryReportClean => 'My side looked fine.';

  @override
  String partyConnectionHistoryReportCleanTrouble(String duration) {
    return 'My side looked fine apart from $duration of trouble.';
  }

  @override
  String get partyConnectionHistoryReportNote =>
      'This is about what I send, not what I hear.';

  @override
  String get partyConnectionHistoryRefresh => 'Refresh';

  @override
  String get partyShareLightLabel => 'Light on my PC';

  @override
  String get partyShareLightHint => 'Easier on your PC';

  @override
  String partyShareLightDescription(String resolution, int frameRate) {
    return 'Up to $resolution at $frameRate FPS. Less work for your PC and less upload.';
  }

  @override
  String get partyShareNoteBlankOnChange =>
      'Changing the frame rate restarts the stream. Viewers may see a short blank.';

  @override
  String get partyShareNotePerViewer =>
      'In a direct call your PC sends a separate copy to each person watching. Light on my PC helps most here.';
}
