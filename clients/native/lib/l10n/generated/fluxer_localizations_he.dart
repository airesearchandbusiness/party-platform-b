// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class FluxerLocalizationsHe extends FluxerLocalizations {
  FluxerLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get reconnectingTitle => 'הסתבכנו!';

  @override
  String get chatJumpToPresent => 'קפוץ להודעה האחרונה';

  @override
  String get chatViewingOlderMessages => 'אתה מציג הודעות ישנות יותר';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'קפיצה להודעה הראשונה שלא נקראה';

  @override
  String get chatNewMessagesBarMarkAsRead => 'סמן כנקרא';

  @override
  String get chatNewMessagesBarMarkRead => 'סמן כנקרא';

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

    return '$unreadCountString+ הודעות חדשות מאז $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount הודעות חדשות',
      one: '$unreadCount הודעה חדשה',
    );
    return '$_temp0 מאז $compactTime';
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

    return '$unreadCountString+ חדשות מאז $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount הודעות חדשות',
      two: '$unreadCount הודעות חדשות',
      one: 'הודעה חדשה אחת',
    );
    return '$_temp0 מאז $shortTime';
  }

  @override
  String get reconnectingBody =>
      'משהו השתבש עם המופע.\nזה אמור להסתדר תוך שנייה!';

  @override
  String get gatewayReconnectingToast => 'מתחבר מחדש…';

  @override
  String get gatewayReconnectTryAgain => 'נסה שוב';

  @override
  String get gatewayConnectedToast => 'מחובר';

  @override
  String gatewayOfflineToast(String productName) {
    return 'You\'re offline. $productName reconnects when you\'re back online.';
  }

  @override
  String get sessionExpiredToast => 'פג תוקף ההפעלה שלך. אנא היכנס שוב.';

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
    return 'החשבון שלך יימחק ב-$date. התחברות לפני מועד זה מבטלת את המחיקה.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'החשבון שלך מתוזמן למחיקה. התחברות לפני מועד המחיקה מבטלת אותה.';

  @override
  String get accountDeletionImmediateNotice =>
      'אנחנו מוחקים את החשבון שלך עכשיו. אם יש בחשבון כתובת אימייל, נשלח לך אימייל כשהמחיקה תסתיים.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'אנחנו מוחקים את החשבון שלך עכשיו.';

  @override
  String get accountDisabledNotice =>
      'החשבון שלך מושבת. אפשר להתחבר שוב בכל פעם שתרצה להשתמש בו.';

  @override
  String splashStartupFailed(String error) {
    return 'נכשל בהפעלה: $error';
  }

  @override
  String get retry => 'נסה שוב';

  @override
  String get splashConnectionLost => 'החיבור אבד';

  @override
  String get splashViewOnStatusPage => 'הצג בדף הסטטוס';

  @override
  String get splashConnectionIssuesPrompt => 'בעיות חיבור?';

  @override
  String get splashStatusPageLink => 'דף סטטוס';

  @override
  String get splashReadIncident => 'קרא את התקרית';

  @override
  String get splashIncidentHistory => 'היסטוריית תקלות';

  @override
  String get nagbarLearnMore => 'מידע נוסף';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'תחזוקה מתוכננת ל-$localizedTime. משך זמן צפוי: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'מתבצעת תחזוקה. משך זמן צפוי: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'התחזוקה הושלמה.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'היי $displayName, תבע בעלות על החשבון שלך כדי למנוע אובדן גישה.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'היי $displayName, אנא אמת את כתובת האימייל שלך.';
  }

  @override
  String get verificationResendEmail => 'שלח אימייל שוב';

  @override
  String get verificationEmailSent =>
      'נשלחה הודעת אימות. יש לבדוק את תיבת הדואר הנכנס.';

  @override
  String get verificationEmailRateLimited =>
      'ביקשת יותר מדי אימיילי אימות. המתן רגע ונסה שוב.';

  @override
  String get nagbarOpenSettings => 'פתח הגדרות';

  @override
  String get systemPermissionSettingsTitle => 'אפשר הרשאה';

  @override
  String get systemPermissionSettingsOpenSettings => 'פתח הגדרות';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return 'ל-`$productName` אין גישה למיקרופון שלך. ניתן להפעיל אותה בהגדרות הפרטיות של המכשיר שלך.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return 'ל-`$productName` אין גישה למצלמה שלך. ניתן להפעיל אותה בהגדרות הפרטיות של המכשיר.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return 'ל-`$productName` אין גישה לספריית התמונות שלך. ניתן להפעיל אותה בהגדרות הפרטיות של המכשיר שלך.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return 'ל-$productName אין הרשאה לשלוח התראות. ניתן להפעיל אותה בהגדרות המכשיר שלך.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'המנוי שלך לא חודש, אך עדיין יש לך גישה להטבות של $productName עד $graceDate. פעל כעת או שתאבד את כל ההטבות.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'חידוש המנוי שלך ל-$productName נכשל. ההטבות של $productName יישארו אצלך עד $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'מנוי ה-$productName שלך פג. חדש עכשיו כדי לשמור על ההטבות שלך.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'המנוי שלך ל-$productName פג.';
  }

  @override
  String get nagbarManageSubscription => 'ניהול המנוי';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'ברוכים הבאים ל-$productFullName. גלו את ההטבות שלכם ב-$productName ונהלו את המנוי שלכם.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'הצג את התכונות של $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'יש לך קוד מתנה חדש שמחכה במלאי המתנות שלך.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'יש לך $count קודי מתנה חדשים שמחכים במלאי המתנות שלך.';
  }

  @override
  String get nagbarViewGiftInventory => 'הצגת מלאי המתנות';

  @override
  String get nagbarVisionaryMfa =>
      'הפעל אימות דו-שלבי כדי להגן על חשבון ה-Visionary שלך.';

  @override
  String get nagbarEnableMfa => 'הפעל אימות דו-שלבי';

  @override
  String nagbarGuildMembershipCta(String communityName) {
    return 'הצטרף ל-$communityName כדי לשוחח עם הצוות ולהישאר מעודכן.';
  }

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String nagbarJoinCommunity(String communityName) {
    return 'הצטרף ל-$communityName';
  }

  @override
  String get nagbarPushNotification =>
      'אפשר התראות כדי שלא תפספס הודעות ואזכורים.';

  @override
  String get nagbarEnableNotifications => 'הפעלת התראות';

  @override
  String get email => 'אימייל';

  @override
  String get emailInvalid => 'הזן כתובת אימייל תקינה.';

  @override
  String get password => 'סיסמה';

  @override
  String get forgotPassword => 'שכחת את הסיסמה?';

  @override
  String get logIn => 'כניסה';

  @override
  String get logInWithPasskey => 'התחבר באמצעות מפתח גישה';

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
          'בהתחברות, אתה מסכים ל<terms>תנאי השירות</terms> ול<privacy>מדיניות הפרטיות</privacy>.',
      'terms': 'בהתחברות, אתה מסכים ל<terms>תנאי השירות</terms>.',
      'other': 'בהתחברות, אתה מסכים ל<privacy>מדיניות הפרטיות</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return 'המשך עם $provider';
  }

  @override
  String get organizationSsoProvider =>
      'התחבר באמצעות ספק ה-SSO של הארגון שלך.';

  @override
  String get failedToStartSso => 'הפעלת ההתחברות באמצעות SSO נכשלה';

  @override
  String get ssoCancelled => 'כניסת SSO בוטלה';

  @override
  String preferSso(String provider) {
    return 'להעדיף שימוש ב-SSO? המשך עם $provider.';
  }

  @override
  String get needAccountPrompt => 'צריך חשבון? ';

  @override
  String get register => 'הרשמה';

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
  String get orDivider => 'או';

  @override
  String get cancel => 'ביטול';

  @override
  String get ipAuthCheckEmail => 'בדוק את האימייל שלך';

  @override
  String ipAuthDescription(String email) {
    return 'שלחנו קישור לאישור הכניסה הזו. אנא פתח את תיבת הדואר הנכנס שלך בכתובת $email.';
  }

  @override
  String get ipAuthConnectionLost => 'החיבור אבד';

  @override
  String get ipAuthConnectionLostDescription =>
      'איבדנו את החיבור בזמן ההמתנה לאישור. נסה שוב.';

  @override
  String get ipAuthLinkExpired => 'קישור הכניסה פג';

  @override
  String get ipAuthLinkExpiredDescription =>
      'קישור האישור הזה פג. אנא היכנס שוב.';

  @override
  String get ipAuthResendEmail => 'שלח אימייל שוב';

  @override
  String get ipAuthResent => 'נשלח שוב';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$seconds שניות';
  }

  @override
  String get back => 'חזרה';

  @override
  String get next => 'הבא';

  @override
  String get create => 'יצירה';

  @override
  String get mfaTitle => 'אימות דו-שלבי';

  @override
  String get mfaChooseMethod => 'בחר שיטת אימות';

  @override
  String get mfaMethodTotp => 'אפליקציית אימות';

  @override
  String get mfaMethodWebauthn => 'מפתח אבטחה / מפתח גישה';

  @override
  String get mfaTotpDescription =>
      'הזן את הקוד בן 6 הספרות מאפליקציית האימות שלך או אחד מקודי הגיבוי שלך.';

  @override
  String get mfaCodeLabel => 'קוד';

  @override
  String get mfaTryAnotherMethod => 'נסה שיטה אחרת';

  @override
  String get mfaPasskeyUnavailable =>
      'מפתחות גישה מהמופע הזה לא עובדים באפליקציה הזו, ואין לחשבון שלך שיטת אימות אחרת. התחבר דרך האתר במקום זאת.';

  @override
  String get mfaUseSecurityKey => 'נסה במקום זאת מפתח אבטחה / מפתח גישה';

  @override
  String get mfaUseBackupCode => 'שימוש בקוד גיבוי';

  @override
  String get mfaUseAuthenticatorCode => 'שימוש בקוד מאפליקציית האימות';

  @override
  String get accountSelectorTitle => 'בחר חשבון';

  @override
  String get accountSelectorDescription =>
      'בחר חשבון כדי להמשיך, או הוסף חשבון אחר.';

  @override
  String get accountAdd => 'הוספת חשבון';

  @override
  String get accountRemoveDescription =>
      'פעולה זו תסיר את הסשן השמור עבור חשבון זה.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'להתנתק מ-$identifier?';
  }

  @override
  String get accountExpired => 'פג תוקף';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'פג התוקף של ההפעלה שלך עבור $name. התחבר מחדש.';
  }

  @override
  String get accountManageTitle => 'ניהול חשבונות';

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
  String get accountSwitchFailed => 'לא ניתן היה להחליף חשבונות. יש לנסות שוב.';

  @override
  String get profileTabMenuSwitchAccounts => 'החלף חשבונות';

  @override
  String get statusChangeSheetTitle => 'הגדר סטטוס';

  @override
  String get statusOnlineStatusSection => 'סטטוס נוכחות';

  @override
  String get statusOnline => 'מחובר';

  @override
  String get statusIdle => 'לא פעיל';

  @override
  String get statusDnd => 'נא לא להפריע';

  @override
  String get statusInvisible => 'בלתי נראה';

  @override
  String get statusOffline => 'לא מחובר';

  @override
  String get statusUntilIChangeIt => 'עד שאשנה זאת';

  @override
  String get statusDontClear => 'אל תנקה';

  @override
  String get statusFor10Seconds => 'ל-10 שניות';

  @override
  String get statusClearAfter10Seconds => '10 שניות';

  @override
  String get statusClearAfter15Minutes => '15 דקות';

  @override
  String get statusClearAfter30Minutes => '30 דקות';

  @override
  String get statusClearAfter1Hour => 'שעה אחת';

  @override
  String get statusClearAfter3Hours => '3 שעות';

  @override
  String get statusClearAfter4Hours => '4 שעות';

  @override
  String get statusClearAfter8Hours => '8 שעות';

  @override
  String get statusClearAfter24Hours => '24 שעות';

  @override
  String get statusClearAfter3Days => '3 ימים';

  @override
  String get statusDndDescription => 'לא תקבל התראות שולחן עבודה';

  @override
  String get statusInvisibleDescription => 'תופיע במצב לא מקוון';

  @override
  String get customStatusSetTitle => 'הגדר סטטוס מותאם אישית';

  @override
  String get customStatusCurrentHint => 'סטטוס מותאם אישית';

  @override
  String get customStatusClear => 'נקה סטטוס מותאם אישית';

  @override
  String get customStatusPlaceholder => 'מה קורה?';

  @override
  String get customStatusChooseEmoji => 'בחר אימוג\'י';

  @override
  String get customStatusClearAfter => 'ניקוי לאחר';

  @override
  String get customStatusSave => 'שמירה';

  @override
  String get accountActive => 'חשבון פעיל';

  @override
  String get signOut => 'התנתקות';

  @override
  String get suspendedTemporaryTitle => 'החשבון הושעה';

  @override
  String get suspendedBannedTitle => 'החשבון נחסם';

  @override
  String get suspendedClosedTitle => 'החשבון נסגר';

  @override
  String get suspendedWhatHappened => 'מה קרה';

  @override
  String get suspendedWhy => 'למה';

  @override
  String get suspendedHowWeDecided => 'איך החלטנו';

  @override
  String get suspendedHowToAppeal => 'איך לערער';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'הערה מהצוות שלנו: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'מזהה החלטה: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'כלל: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'אם אתה חושב שטעינו, שלח אימייל אל $email וציין את שם המשתמש שלך.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'אם אתה חושב שטעינו, שלח אימייל אל $email עד $deadline. ציין את מזהה ההחלטה ואת שם המשתמש שלך. ערעורים הם בחינם, ואדם בודק כל אחד מהם.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'אם אתה חושב שטעינו, שלח אימייל אל $email עד $deadline. אם אפשר, כתוב מכתובת האימייל של החשבון שלך, וציין את מזהה ההחלטה. ערעורים הם בחינם, ואדם בודק כל אחד מהם.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'כדי לבקש מאיתנו למחוק את החשבון והנתונים שלך, שלח אימייל אל $email מהכתובת של החשבון שלך.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'כדי לבקש מאיתנו למחוק את החשבון והנתונים שלך, שלח אימייל אל $email וציין את שם המשתמש שלך.';
  }

  @override
  String get suspendedBackToLogin => 'חזרה לכניסה';

  @override
  String get forgotPasswordTitle => 'שכחת את הסיסמה?';

  @override
  String get forgotPasswordDescription =>
      'הזן את כתובת האימייל שלך ונשלח לך קישור לאיפוס הסיסמה.';

  @override
  String get forgotPasswordSubmit => 'שלח קישור איפוס';

  @override
  String get forgotPasswordSentTitle => 'בדוק את האימייל שלך';

  @override
  String get forgotPasswordSentDescription =>
      'שלחנו הוראות לאיפוס סיסמה לכתובת האימייל שלך. אנא בדוק את תיבת הדואר הנכנס שלך ופעל לפי הקישור כדי לאפס את הסיסמה.';

  @override
  String get forgotPasswordBackToLogin => 'חזור לכניסה';

  @override
  String get resetPasswordTitle => 'הגדרת סיסמה חדשה';

  @override
  String get resetPasswordDescription =>
      'הזן את הסיסמה החדשה שלך למטה כדי להשלים את תהליך האיפוס.';

  @override
  String get resetPasswordNewPassword => 'סיסמה חדשה';

  @override
  String get resetPasswordConfirm => 'אישור סיסמה חדשה';

  @override
  String get resetPasswordSubmit => 'איפוס סיסמה';

  @override
  String get resetPasswordMismatch => 'הסיסמאות אינן תואמות.';

  @override
  String get recoverAccountTitle => 'שחזר את החשבון שלך';

  @override
  String get recoverAccountDescription =>
      'הזן את שם המשתמש שלך ואת מפתח השחזור מתוך ערכת השחזור שלך, ואז בחר סיסמה חדשה.';

  @override
  String get recoverAccountNoKit =>
      'אין לך ערכת שחזור? בקש ממנהל המערכת של המופע הזה קישור לאיפוס סיסמה.';

  @override
  String get recoveryKitTitle => 'ערכת השחזור שלך';

  @override
  String get recoveryKitCreatedDescription =>
      'אם תשכח את הסיסמה שלך, הקיט הזה הוא הדרך היחידה לחזור לחשבון שלך. שמור אותו במקום בטוח, כמו מנהל סיסמאות או עותק מודפס.';

  @override
  String get recoveryKitReplacedDescription =>
      'ערכת השחזור הישנה שלך כבר לא עובדת. שמור את החדשה במקום בטוח.';

  @override
  String get recoveryKitRecoveredDescription =>
      'סיסמתך אופסה. ערכת השחזור הישנה שלך כבר לא עובדת. שמור את הערכה החדשה הזו במקום בטוח.';

  @override
  String get recoveryKitWarning =>
      'כל מי שיש לו את המפתח הזה יכול לאפס את הסיסמה שלך. לעולם אל תשתף אותו.';

  @override
  String get recoveryKitKeyLabel => 'מפתח שחזור';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'ערכת שחזור של $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'שמור דף זה במקום בטוח. אם תשכח את הסיסמה שלך, תוכל להשתמש בו כדי לחזור לחשבונך. כל מי שיש לו את מפתח השחזור הזה יכול לאפס את הסיסמה שלך, אז לעולם אל תשתף אותו.';

  @override
  String get recoveryKitInstanceLabel => 'מופע';

  @override
  String get recoveryKitCreatedAtLabel => 'נוצר';

  @override
  String get recoveryKitQrCaption =>
      'סרוק כדי לפתוח את דף השחזור עם הפרטים שלך ממולאים.';

  @override
  String get recoveryKitStepsTitle => 'איך לשחזר את החשבון שלך';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'עבור אל $recoverUrl או סרוק את קוד ה-QR.';
  }

  @override
  String get recoveryKitStepEnter =>
      'הזן את שם המשתמש שלך ואת מפתח השחזור הזה.';

  @override
  String get recoveryKitStepPassword =>
      'בחר סיסמה חדשה. תקבל ערכת שחזור חדשה והערכה הנוכחית תפסיק לעבוד.';

  @override
  String get recoveryKitBackupCodesTitle => 'קודי גיבוי דו-שלביים';

  @override
  String get recoveryKitBackupCodesNote =>
      'כל קוד עובד פעם אחת במקום אפליקציית האימות שלך.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'לא ניתן היה לטעון את קודי הגיבוי שלך.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'לכלול את קודי הגיבוי שלי לאימות דו-שלבי בתמונה השמורה';

  @override
  String get recoveryKitCopy => 'העתקה';

  @override
  String get recoveryKitCopied => 'מפתח השחזור הועתק';

  @override
  String get recoveryKitSaveImage => 'שמירת תמונה';

  @override
  String get recoveryKitSaved => 'ערכת השחזור נשמרה';

  @override
  String get recoveryKitSavedToPhotos => 'ערכת השחזור נשמרה בתמונות';

  @override
  String get recoveryKitSaveFailed =>
      'לא ניתן היה לשמור את ערכת השחזור. נסה שוב או העתק את המפתח במקום זאת.';

  @override
  String get recoveryKitAcknowledge => 'שמרתי את ערכת השחזור שלי במקום בטוח';

  @override
  String get recoveryKitCreateFailed =>
      'לא הצלחנו ליצור את ערכת השחזור שלך. תוכל ליצור אחת מאוחר יותר בהגדרות החשבון שלך.';

  @override
  String get recoveryKitSectionTitle => 'ערכת שחזור';

  @override
  String get recoveryKitSectionDescription =>
      'מאפשר לך לאפס את הסיסמה שלך אם תשכח אותה.';

  @override
  String get recoveryKitNone => 'עדיין אין לך ערכת שחזור';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'נוצר $time';
  }

  @override
  String get recoveryKitCreate => 'צור ערכת שחזור';

  @override
  String get recoveryKitCreateNew => 'צור ערכה חדשה';

  @override
  String get recoveryKitReplaceTitle => 'צור ערכת שחזור חדשה?';

  @override
  String get recoveryKitReplaceDescription =>
      'הערכה הנוכחית שלך תפסיק לעבוד ברגע שהחדשה תיצור.';

  @override
  String get recoveryKitReminderTitle => 'שמור ערכת שחזור';

  @override
  String get recoveryKitReminderBody =>
      'לחשבונך אין כתובת אימייל. אם תשכח את הסיסמה שלך, ערכת שחזור היא הדרך היחידה לחזור. זה לוקח רק דקה.';

  @override
  String get registerUsernameSignInHint =>
      'אתה נכנס עם שם המשתמש הזה. בחר אחד שתזכור.';

  @override
  String get registerUsernameTaken => 'שם המשתמש הזה כבר תפוס';

  @override
  String get registerUsernameAvailable => 'השם הזה זמין';

  @override
  String get claimAccountUsernameDescription =>
      'אמת את החשבון שלך על ידי בחירת שם משתמש וסיסמה. תתחבר איתם, אז בחר כאלה שתזכור.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'החשבון שלך עדיין לא נתבע. ללא שם משתמש וסיסמה, לא תוכל להתחבר ממכשירים אחרים ועלול לאבד גישה לחשבון שלך. תבע את החשבון שלך עכשיו כדי לאבטח אותו.';

  @override
  String get registerTitle => 'צור חשבון';

  @override
  String get registerDisplayName => 'שם לתצוגה (אופציונלי)';

  @override
  String get registerDisplayNameHint => 'איך אנשים יקראו לך?';

  @override
  String get registerUsername => 'שם משתמש (אופציונלי)';

  @override
  String get registerUsernameHint => 'השאר ריק כדי לקבל שם משתמש אקראי';

  @override
  String get registerUsernameTagHint =>
      'תווית בת 4 ספרות תתווסף אוטומטית כדי להבטיח ייחודיות';

  @override
  String get registerDateOfBirth => 'תאריך לידה';

  @override
  String get registerDateOfBirthDone => 'בוצע';

  @override
  String get registerDateOfBirthNotSet => 'לא מוגדר';

  @override
  String get registerMonth => 'חודש';

  @override
  String get registerDay => 'יום';

  @override
  String get registerYear => 'שנה';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'אני מסכים/ה ל<terms>תנאי השירות</terms> ול<privacy>מדיניות הפרטיות</privacy>',
      'terms': 'אני מסכים/ה ל<terms>תנאי השירות</terms>',
      'other': 'אני מסכים/ה ל<privacy>מדיניות הפרטיות</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'אני מסכים שבמופע הזה אין סובלנות לתוכן פוגעני או למשתמשים פוגעניים, ושהמנהלים שלו יכולים להסיר תוכן וחשבונות שמפרים את הכללים האלה.';

  @override
  String get registerConfirmPassword => 'אישור סיסמה';

  @override
  String get registerSubmit => 'יצירת חשבון';

  @override
  String get registerHaveAccount => 'כבר יש לך חשבון? ';

  @override
  String get registerPendingApproval =>
      'בקשת החשבון שלך ממתינה לאישור. אפשר להתחבר לאחר שמנהל יאשר אותה.';

  @override
  String get registerClosed =>
      'ההרשמה סגורה כרגע. יש להשתמש בקישור הרשמה ממנהל כדי ליצור חשבון.';

  @override
  String get passkeyNoCredentials =>
      'לא נמצאו מפתחות גישה עבור אפליקציה זו. התחבר/י באמצעות דוא\"ל וסיסמה במקום זאת.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'למכשיר הזה אין מפתח גישה לחשבון הזה. השתמש במכשיר או במנהל הסיסמאות שבו שמרת אותו.';

  @override
  String get passkeyDeviceNotSupported => 'ה-Passkeys אינם נתמכים במכשיר זה.';

  @override
  String get passkeyDomainNotAssociated =>
      'לא הוגדרו מפתחות מעבר עבור אפליקציה זו. התחבר באמצעות דוא\"ל וסיסמה במקום זאת.';

  @override
  String get passkeyTimeout => 'אימות מפתח הכניסה פג. נסה שוב.';

  @override
  String get passkeyFailed => 'אימות מפתח כניסה נכשל. אנא נסה שוב.';

  @override
  String get errorUnableToCreateAccount => 'לא ניתן ליצור חשבון. אנא נסה שוב.';

  @override
  String get errorUnableToSignIn => 'לא ניתן להיכנס כרגע. נסה שוב.';

  @override
  String get errorServiceUnavailable =>
      'המופע הזה אינו זמין באופן זמני. נסה שוב בעוד רגע.';

  @override
  String get errorInvalidEmailOrPassword => 'כתובת אימייל או סיסמה שגויים.';

  @override
  String get errorInvalidUsernameOrPassword => 'שם משתמש או סיסמה לא חוקיים.';

  @override
  String get errorUnableToSendResetLink =>
      'לא ניתן לשלוח קישור לאיפוס. אנא נסה שוב.';

  @override
  String get errorUnableToResetPassword =>
      'לא ניתן לאפס את הסיסמה. אנא נסה שוב.';

  @override
  String get embedInviteJoin => 'הצטרפות לקהילה';

  @override
  String get embedInviteGoTo => 'מעבר לקהילה';

  @override
  String embedInviteOnline(String count) {
    return '$count מחוברים';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount חברים',
      one: '$formattedCount חבר',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'הזמנה לא ידועה';

  @override
  String get embedInviteUnknownSubtitle => 'נסה לבקש הזמנה חדשה.';

  @override
  String get embedInviteHiddenTitle => 'Invite hidden';

  @override
  String get embedInviteHiddenSubtitle => 'Streamer mode hides invites.';

  @override
  String get inviteLinkHidden => 'Invite link hidden';

  @override
  String get embedInviteUnavailable => 'ההזמנה לא זמינה';

  @override
  String get embedInviteJoinGroup => 'הצטרף לקבוצה';

  @override
  String get embedInviteAlreadyJoined => 'כבר הצטרפת';

  @override
  String get embedInviteDisabled => 'ההזמנות מושבתות';

  @override
  String get embedInvitePaused => 'ההזמנות מושהות בקהילה זו.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName זיהה פשיטה אפשרית, ולכן משתמשים חדשים לא יכולים להצטרף כרגע.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'הקהילה הזו השהתה הזמנות. אפשר לנסות שוב מאוחר יותר.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName זיהה פשיטה אפשרית בקהילה זו. ההזמנות מושהות, כך שמשתמשים חדשים אינם יכולים להצטרף כרגע.';
  }

  @override
  String get inviteAcceptTitle => 'הוזמנת להצטרף אל';

  @override
  String get inviteAcceptJoinButton => 'הצטרפות לקהילה';

  @override
  String get inviteAcceptGoToButton => 'מעבר לקהילה';

  @override
  String get inviteAcceptInvitesPaused => 'ההזמנות מושהות';

  @override
  String get inviteAcceptNotFoundTitle => 'ההזמנה לא חוקית';

  @override
  String get inviteAcceptNotFoundDescription =>
      'ההזמנה הזו אולי פגה או לא תקינה.';

  @override
  String get invalidDeepLinkTitle => 'הקישור לא נפתח';

  @override
  String get invalidDeepLinkDescription =>
      'הקישור הזה עלול להיות שבור, זמין רק באינטרנט, או שאין לך גישה אליו. בדוק את הקישור ונסה שוב.';

  @override
  String get invalidDeepLinkGoHomeButton => 'עבור לדף הבית';

  @override
  String get inviteAcceptJoinGroupButton => 'הצטרף לקבוצה';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'הוזמנת להצטרף לשיחת קבוצה על ידי $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'מישהו';

  @override
  String get mentionUnknownChannel => 'ערוץ-לא-ידוע';

  @override
  String get channelAccessDeniedTitle => 'הגישה לערוץ נדחתה';

  @override
  String get channelAccessDeniedDescription =>
      'אין לך גישה לערוץ שבו נשלחה ההודעה הזו.';

  @override
  String get messageJumpLinkNoAccess => 'אין גישה';

  @override
  String get okay => 'אישור';

  @override
  String get embedThemeTitle => 'ערכת נושא משותפת';

  @override
  String get embedThemeWebOnly => 'אפשר לייבא ערכות נושא רק באינטרנט או במחשב.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionary (לכל החיים עם $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ימים של $productName',
      one: 'יום אחד של $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שבועות של $productName',
      one: 'שבוע אחד של $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חודשים של $productName',
      one: 'חודש אחד של $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שנים של $productName',
      one: 'שנה אחת של $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'מאת $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'יש ללחוץ כדי לקבל את המתנה שלך!';

  @override
  String get embedGiftAlreadyRedeemed => 'כבר מומש';

  @override
  String get embedGiftClaimAccountHelp =>
      'תבע את החשבון שלך כדי לממש את המתנה הזו.';

  @override
  String get embedGiftClaim => 'קבל את המתנה';

  @override
  String get embedGiftClaimAccount => 'תבע את החשבון כדי לממש';

  @override
  String get embedGiftUnknownTitle => 'מתנה לא ידועה';

  @override
  String get embedGiftUnknownSubtitle => 'קוד המתנה הזה שגוי או שכבר מומש.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'קבל את המתנה שלך כדי להפעיל את המנוי שלך ל-$productName!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'המתנה הזו כבר מומשה.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'אי אפשר לממש את המתנה הזו באפליקציית iOS. אפשר לממש אותה באפליקציה למחשב.';

  @override
  String get giftAcceptMaybeLater => 'אולי אחר כך';

  @override
  String get giftRedeemedToast => 'המתנה מומשה!';

  @override
  String get giftRedeemInvalidTitle => 'קוד מתנה שגוי';

  @override
  String get giftRedeemInvalidMessage => 'קוד זה שגוי או שכבר נעשה בו שימוש.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'המתנה כבר מומשה';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'קוד זה כבר מומש.';

  @override
  String get giftRedeemNotFoundTitle => 'המתנה לא נמצאה';

  @override
  String get giftRedeemNotFoundMessage => 'הקוד הזה לא קיים.';

  @override
  String get giftRedeemFailedTitle => 'נכשל בעת מימוש המתנה';

  @override
  String get giftRedeemFailedMessage =>
      'לא ניתן לממש את המתנה הזו. יש לנסות שוב.';

  @override
  String get giftVisionaryCannotRedeemTitle => 'לא ניתן לממש את המתנה הזו';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'חשבונות Visionary אינם יכולים לממש מתנות Plutonium. העתק את הקישור כדי לשתף אותו עם חבר במקום זאת.';

  @override
  String get giftCopyLink => 'העתקת קישור למתנה';

  @override
  String get privacySettings => 'הגדרות פרטיות';

  @override
  String get privacyDirectMessages => 'הודעות פרטיות';

  @override
  String get privacyDirectMessagesDescription =>
      'אפשר הודעות ישירות מחברי קהילה אחרים בקהילה זו';

  @override
  String get privacyBotDirectMessages => 'הודעות פרטיות מבוטים';

  @override
  String get privacyBotDirectMessagesDescription =>
      'אפשר לבקש מבוטים מהקהילה הזו לשלוח לך הודעות ישירות';

  @override
  String get privacyMutualDmsDisabled =>
      'מנהלי הקהילה השביתו את האפשרות לקבל הודעות פרטיות מחברים משותפים בלבד בקהילה זו.';

  @override
  String get communityDebug => 'ניפוי באגים של קהילה';

  @override
  String get copiedToClipboard => 'הועתק ללוח הגזירים';

  @override
  String get notificationSettings => 'הגדרות התראות';

  @override
  String notificationMuteGuild(String guildName) {
    return 'השתקת $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'השתקת קהילה תמנע הופעת אינדיקטורים של הודעות שלא נקראו והתראות, אלא אם כן הוזכרת';

  @override
  String get notificationCommunitySettings => 'הגדרות התראות קהילה';

  @override
  String get notificationAllMessages => 'כל ההודעות';

  @override
  String get notificationOnlyMentions => 'רק אזכורים';

  @override
  String get notificationNothing => 'כלום';

  @override
  String get notificationSuppressEveryone => 'השתק @everyone ו-@here';

  @override
  String get notificationSuppressRoles => 'השתק כל אזכורי התפקידים';

  @override
  String get notificationMobilePush => 'התראות פוש לנייד';

  @override
  String get notificationOverrides => 'הגדרות התראות מותאמות אישית';

  @override
  String get notificationSelectChannel => 'בחר ערוץ או קטגוריה';

  @override
  String get notificationOnlyAtMentions => 'רק @אזכורים';

  @override
  String get notificationMuteChannel => 'השתקת ערוץ';

  @override
  String get notificationUnmuteChannel => 'בטל השתקת ערוץ';

  @override
  String get notificationUseCategoryDefault => 'השתמש בברירת המחדל של הקטגוריה';

  @override
  String get notificationUseCommunityDefault =>
      'השתמש בהגדרות ברירת המחדל של הקהילה';

  @override
  String get notificationNoCategory => 'ללא קטגוריה';

  @override
  String get dmMarkAsRead => 'סמן כנקרא';

  @override
  String get dmMuteConversation => 'השתקת צ\'אט';

  @override
  String get dmUnmuteConversation => 'בטל השתקת צ\'אט';

  @override
  String get dmPinDm => 'הצמד צ\'אט';

  @override
  String get dmUnpinDm => 'הסר הצמדה של צ\'אט';

  @override
  String get dmAlwaysShowInSidebar => 'הצג תמיד בסרגל הצד';

  @override
  String get dmRemoveFromAlwaysShown => 'הסר מהמוצגים תמיד';

  @override
  String get dmCloseDm => 'סגירת צ\'אט';

  @override
  String get dmCloseDmConfirmTitle => 'סגירת צ\'אט';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'האם אתה בטוח שברצונך לסגור את ההודעה הישירה עם $username? תמיד תוכל לפתוח אותה מחדש מאוחר יותר.';
  }

  @override
  String get dmDeleteMyMessagesTitle => 'למחוק את ההודעות שלך בשיחה זו?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'פעולה זו תמחק לצמיתות כל הודעה ששלחת אי פעם בשיחה זו. לא ניתן לבטל פעולה זו.';

  @override
  String get dmCopyChannelId => 'העתקת מזהה ערוץ';

  @override
  String get dmChannelIdCopied => 'מזהה הערוץ הועתק';

  @override
  String get dmCopyUserId => 'העתקת מזהה משתמש';

  @override
  String get dmUserIdCopied => 'מזהה המשתמש הועתק';

  @override
  String get dmViewProfile => 'הצגת פרופיל';

  @override
  String get dmVoiceCall => 'התחלת שיחה קולית';

  @override
  String get incomingVoiceCallTitle => 'שיחת קול נכנסת';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'קבל';

  @override
  String get incomingVoiceCallDecline => 'דחה';

  @override
  String get incomingVoiceCallLabel => 'שיחה נכנסת';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'התעלם';

  @override
  String get directVoiceCallNotEligible =>
      'לא ניתן להתחיל שיחה זו כעת. נסה שוב בעוד רגע.';

  @override
  String get voiceJoinCallFailed =>
      'לא הצלחנו להתחבר לשיחה זו. בדוק את החיבור שלך ונסה שוב.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'לא ניתן היה להצטרף לשיחה זו. בדוק את החיבור שלך ונסה שוב.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'לא ניתן לעדכן שיחה זו בשרת. בדוק את החיבור שלך ונסה שוב.';

  @override
  String get dmAddNote => 'הוספת הערה';

  @override
  String get dmEditGroup => 'עריכת קבוצה';

  @override
  String get dmInviteToCommunity => 'הזמן לקהילה';

  @override
  String get dmBlock => 'חסימה';

  @override
  String get dmLeaveGroup => 'יציאה מהקבוצה';

  @override
  String dmInviteSentFor(String communityName) {
    return 'נשלחה הזמנה להצטרף אל $communityName';
  }

  @override
  String get dmInviteSendFailed => 'לא ניתן לשלוח הזמנה. יש לנסות שוב.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חברים',
      one: '$count חבר',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'ל-15 דקות';

  @override
  String get dmMuteFor30Min => 'ל-30 דקות';

  @override
  String get dmMuteFor1Hour => 'לשעה';

  @override
  String get dmMuteFor3Hours => 'ל-3 שעות';

  @override
  String get dmMuteFor4Hours => 'ל-4 שעות';

  @override
  String get dmMuteFor8Hours => 'ל-8 שעות';

  @override
  String get dmMuteFor24Hours => 'ל-24 שעות';

  @override
  String get dmMuteFor3Days => 'ל-3 ימים';

  @override
  String get dmMuteForever => 'עד שאפעיל מחדש';

  @override
  String get dmPinGroupDm => 'הצמד צ\'אט קבוצתי';

  @override
  String get dmUnpinGroupDm => 'הסר הצמדה של צ\'אט קבוצתי';

  @override
  String get dmUnnamedGroup => 'קבוצה ללא שם';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'הקבוצה של $resolvedName';
  }

  @override
  String get dmFavoriteDm => 'הוספת צ\'אט למועדפים';

  @override
  String get dmUnfavoriteDm => 'הסרת צ\'אט מהמועדפים';

  @override
  String get dmFavoriteGroupDm => 'הוספת צ\'אט קבוצתי למועדפים';

  @override
  String get dmUnfavoriteGroupDm => 'הסרת צ\'אט קבוצתי מהמועדפים';

  @override
  String get dmChangeFriendNickname => 'שינוי כינוי של חבר';

  @override
  String get dmRemoveFriend => 'הסר חבר';

  @override
  String get dmAddFriend => 'הוסף חבר';

  @override
  String get dmAcceptFriendRequest => 'אישור בקשת חברות';

  @override
  String get dmIgnoreFriendRequest => 'התעלם מבקשת חברות';

  @override
  String get dmFriendRequestSent => 'בקשת חברות נשלחה';

  @override
  String get dmUnblock => 'בטל חסימה';

  @override
  String get dmDebugUser => 'ניפוי באגים של משתמש';

  @override
  String get dmDebugChannel => 'ניפוי באגים בערוץ';

  @override
  String get dmDebugCategory => 'דיבאג קטגוריה';

  @override
  String get dmPinned => 'צ\'אט מוצמד';

  @override
  String get dmUnpinned => 'צ\'אט לא מוצמד';

  @override
  String get dmMuted => 'הודעה מושתקת';

  @override
  String get dmUnmuted => 'העברת ההתראות מחדש';

  @override
  String get dmRemoveFriendConfirmTitle => 'הסר חבר';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'האם אתה בטוח שברצונך להסיר את $username מחבריך?';
  }

  @override
  String get dmBlockConfirmTitle => 'חסימת משתמש';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'האם אתה בטוח שברצונך לחסום את $username? הם לא יוכלו לשלוח לך הודעות או בקשות חבר.';
  }

  @override
  String get dmFriendRequestSentToast => 'בקשת חברות נשלחה';

  @override
  String get dmAddFriends => 'הוספת חברים';

  @override
  String get addFriendSheetTitle => 'הוסף חבר';

  @override
  String get addFriendUsernameLabel => 'שם המשתמש של החבר';

  @override
  String get addFriendSendRequest => 'שלח בקשה';

  @override
  String get addFriendNoUserFound => 'לא נמצא משתמש עם שם המשתמש הזה.';

  @override
  String get addFriendInvalidUsername => 'הזן שם משתמש תקין (שם משתמש#0000).';

  @override
  String get addFriendOutgoingSuccess => 'בקשת חברות נשלחה';

  @override
  String get addFriendClaimTitle => 'תבע את החשבון שלך';

  @override
  String get addFriendClaimDescription =>
      'תבע את החשבון שלך כדי לשלוח בקשות חברות.';

  @override
  String get addFriendVerifyTitle => 'אמת את כתובת האימייל שלך';

  @override
  String get addFriendVerifyDescription =>
      'עליך לאמת את כתובת האימייל שלך לפני שתוכל לשלוח בקשות חברות.';

  @override
  String get addFriendVerifyEmail => 'אימות אימייל';

  @override
  String addFriendIncomingRequests(int count) {
    return 'בקשות חברות נכנסות ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'בקשות חברות יוצאות ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'בקשת חברות נכנסת';

  @override
  String get addFriendOutgoingStatus => 'בקשת חברות נשלחה';

  @override
  String get addFriendViewProfile => 'הצגת פרופיל';

  @override
  String get addFriendAccept => 'קבל';

  @override
  String get addFriendIgnore => 'התעלם';

  @override
  String get addFriendAcceptTitle => 'אישור בקשת חברות';

  @override
  String get addFriendIgnoreTitle => 'התעלם מבקשת חברות';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'לאשר את בקשת החברות מ-$userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'להתעלם מבקשת החברות מ-$displayName?';
  }

  @override
  String get addFriendCancelRequest => 'ביטול הבקשה';

  @override
  String get addFriendCancelRequestFailed =>
      'לא ניתן לבטל את בקשת החברות. יש לנסות שוב.';

  @override
  String get addFriendNotAcceptingRequests => 'הם לא מקבלים בקשות חברות כרגע.';

  @override
  String get addFriendUnblockFirst =>
      'בטל תחילה את החסימה כדי לשלוח בקשת חברות.';

  @override
  String get addFriendCannotSendToSelf => 'אינך יכול לשלוח לעצמך בקשת חברות.';

  @override
  String get addFriendAlreadyFriends => 'אתה כבר חבר של המשתמש הזה.';

  @override
  String get addFriendClaimToSend =>
      'יש לסיים את ההרשמה כדי לשלוח בקשות חברות.';

  @override
  String get addFriendVerifyToSend =>
      'יש לאמת את כתובת האימייל שלך לפני שליחת בקשות חברות.';

  @override
  String get addFriendFriendsListFull =>
      'רשימת החברים שלך מלאה, או של המשתמש השני. הסר מישהו ונסה שוב.';

  @override
  String get addFriendSendFailedTitle => 'לא ניתן היה לשלוח בקשת חברות';

  @override
  String get addFriendSendFailedMessage =>
      'לא ניתן לשלוח את בקשת החברות. יש לנסות שוב.';

  @override
  String get userTagBot => 'בוט';

  @override
  String get userTagSystem => 'מערכת';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'מצא את האימוג\'י המושלם';

  @override
  String get emojiSearchEmpty => 'לא נמצאו אימוג\'ים התואמים לחיפוש שלך';

  @override
  String get emojiAutocompleteDefaultLabel => 'אימוג\'י ברירת מחדל';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'זהו אימוג\'י ברירת מחדל ב- $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'האימוג\'י הזה מגיע מהקהילה הזו. אפשר להשתמש בו בכל מקום.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'זהו אימוג\'י מותאם אישית מקהילה.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'זהו אימוג\'י מותאם אישית מקהילה. בקש/י מהיוצר/ת הזמנה כדי להשתמש באימוג\'י זה.';

  @override
  String get emojiInfoFromHeader => 'האימוג\'י הזה מגיע מ-';

  @override
  String get emojiInfoDiscoverableCommunity => 'מופיעה בגילוי';

  @override
  String get emojiInfoPrivateCommunity => 'קהילה פרטית';

  @override
  String get emojiInfoVerifiedCommunity => 'קהילה מאומתת';

  @override
  String get emojiInfoAddToFavorites => 'הוספה למועדפים';

  @override
  String get emojiInfoRemoveFromFavorites => 'הסר מהמועדפים';

  @override
  String get emojiFrequentlyUsed => 'בשימוש תדיר';

  @override
  String get emojiTabGifs => 'קובצי GIF';

  @override
  String get emojiTabMedia => 'מדיה';

  @override
  String get emojiTabStickers => 'מדבקות';

  @override
  String get emojiTabEmojis => 'אימוג\'ים';

  @override
  String get gifPickerSearch => 'חפש GIFים';

  @override
  String get gifPickerSearchKlipy => 'חפש ב-Klipy';

  @override
  String get gifPickerSearchTenor => 'חפש ב-Tenor';

  @override
  String get gifPickerFavorites => 'מועדפים';

  @override
  String get gifPickerFavoritesEmptyTitle => 'אין עדיין קובצי GIF מועדפים';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'סמנו GIF בכוכב כדי לראות אותו כאן.';

  @override
  String get gifPickerTrending => 'קובצי GIF פופולריים';

  @override
  String get gifPickerNoResultsTitle => 'אין תוצאות חיפוש';

  @override
  String get gifPickerNoResultsDescription => 'נסה מונח חיפוש אחר';

  @override
  String get gifPickerLoadFailedTitle => 'לא ניתן היה לטעון GIFים';

  @override
  String get gifPickerLoadFailedBody => 'בדוק את החיבור ונסה שוב.';

  @override
  String get emojiCategoryPeople => 'אנשים';

  @override
  String get emojiCategoryNature => 'טבע';

  @override
  String get emojiCategoryFood => 'אוכל ושתייה';

  @override
  String get emojiCategoryActivity => 'פעילויות';

  @override
  String get emojiCategoryTravel => 'נסיעות ומקומות';

  @override
  String get emojiCategoryObjects => 'חפצים';

  @override
  String get emojiCategorySymbols => 'סמלים';

  @override
  String get emojiCategoryFlags => 'דגלים';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'פתח $emojiCount מתוך $communityCount עם Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'אל תציג זאת שוב';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count אימוג\'ים מותאמים אישית',
      one: 'אימוג\'י מותאם אישית אחד',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קהילות',
      one: 'קהילה אחת',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'מצא את המדבקה המושלמת';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'אין מדבקות זמינות';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'הצטרף לקהילה שיש בה מדבקות כדי להשתמש בהן כאן.';

  @override
  String get stickerPickerEmptyHereTitle => 'אין מדבקות זמינות';

  @override
  String get stickerPickerEmptyHereBody => 'אין מדבקות זמינות בשיחה הזו.';

  @override
  String get stickerPickerNoResultsTitle => 'לא נמצאו מדבקות';

  @override
  String get stickerPickerNoResultsBody => 'נסה מונח חיפוש אחר.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'שחרר $stickerCount מ-$communityCount עם Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מדבקות',
      two: '$count מדבקות',
      one: 'מדבקה אחת',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'אזהרת קישור חיצוני';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'אתה עומד לעזוב את $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'קישורים חיצוניים עלולים להיות מסוכנים. אנא היזהר.';

  @override
  String get externalLinkWarningDestinationUrl => 'כתובת היעד:';

  @override
  String get externalLinksSectionTitle => 'קישורים חיצוניים';

  @override
  String get externalLinksSectionDescription =>
      'הגדר כיצד יטופלו אזהרות לגבי קישורים חיצוניים.';

  @override
  String get externalLinkWarningTrustPrefix => 'תמיד לסמוך על ';

  @override
  String get externalLinkWarningTrustSuffix => ' — דלג על אזהרה זו בפעם הבאה';

  @override
  String get externalLinkVisitSite => 'ביקור באתר';

  @override
  String get externalLinkTrustAllLabel => 'בטח בכל הקישורים החיצוניים';

  @override
  String get externalLinkStripTrackingLabel => 'הסרת פרמטרי מעקב מכתובות URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'הסרה אוטומטית של פרמטרי מעקב (כמו utm_source, fbclid, gclid) מכתובות URL בהודעות שאתה שולח. הקישור מנוקה לפני שהוא מגיע למישהו אחר.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'לבטוח בכל הקישורים החיצוניים?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'פעולה זו תאפשר אמון בכל הקישורים החיצוניים ותדלג על האזהרה עבור כל דומיין. הדומיינים המהימנים הקיימים שלך יוחלפו. אפשרות זו פחות מאובטחת.';

  @override
  String get externalLinkTrustAllConfirmAction => 'בטח הכל';

  @override
  String get externalLinkStopTrustingAllTitle => 'להפסיק לבטוח בכל הקישורים?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'אזהרות על קישורים חיצוניים יוצגו שוב. יהיה עליך להוסיף דומיינים מהימנים באופן פרטני.';

  @override
  String get externalLinkStopTrustingAllAction => 'בטל אמון מלא';

  @override
  String get externalLinkTrustedAllDescription =>
      'כל הקישורים החיצוניים מהימנים. אזהרות לא יוצגו.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'יש לך $count דומיין(ים) מהימנים. הוסף עוד על ידי סימון התיבה בעת ביקור בקישורים חיצוניים.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'כאשר מופעל, לא יוצגו אזהרות לגבי קישורים חיצוניים. זה פחות מאובטח.';

  @override
  String get imageFileTooLarge =>
      'קובץ התמונה גדול מדי. בחר קובץ שגודלו קטן מ-10MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'אווטארים מונפשים דורשים Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'באנרים מונפשים דורשים Plutonium';

  @override
  String get animatedAvifNotSupported => 'AVIF מונפש אינו נתמך';

  @override
  String get animatedAvifNotSupportedBody =>
      'עדיין לא ניתן לחתוך או לסובב קבצי AVIF מונפשים. אם תמשיך, הקובץ יועלה בצורתו המקורית.';

  @override
  String get uploadAsIs => 'העלאה כפי שהיא';

  @override
  String get croppingAnimatedNotSupported =>
      'לא ניתן לחתוך תמונות מונפשות כרגע. נעשה שימוש בהעלאה המקורית.';

  @override
  String get cropAvatar => 'חיתוך תמונת פרופיל';

  @override
  String get cropBanner => 'חיתוך באנר';

  @override
  String get skip => 'דלג';

  @override
  String get crop => 'חתוך';

  @override
  String get cropTouchHint => 'צבוט כדי להגדיל, גרור כדי למקם מחדש';

  @override
  String get cropMouseHint => 'גרור פינות לשינוי גודל, גרור בפנים להזזה';

  @override
  String get changeYourFluxerTag => 'שינוי שם המשתמש שלך';

  @override
  String get fluxerTagDescriptionBase =>
      'שמות משתמש יכולים להכיל רק אותיות (a-z, A-Z), מספרים (0-9) וקווים תחתונים. שמות משתמש אינם תלויי רישיות.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'שמות משתמש יכולים להכיל רק אותיות (a-z, A-Z), מספרים (0-9) וקווים תחתונים. שמות משתמש אינם תלויי רישיות. ניתן לבחור כל תג זמין בן 4 ספרות מ-#0000 עד #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'שמות משתמש יכולים להכיל רק אותיות (a-z, A-Z), מספרים (0-9) וקווים תחתונים. שמות משתמש אינם תלויים באותיות רישיות. ניתן לבחור כל תג זמין בן 4 ספרות מ-#0001 עד #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'בין $min ל-$max תווים';
  }

  @override
  String get validationAllowedChars =>
      'אותיות (a-z, A-Z), מספרים (0-9) וקווים תחתונים (_) בלבד';

  @override
  String get fluxerTagAlreadyTaken => 'שם המשתמש כבר תפוס';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'שם המשתמש $username#$discriminator כבר תפוס. המשך יגלגל מחדש את הדיסקרימינטור שלך באופן אוטומטי.';
  }

  @override
  String get customTagIsTemporary => 'התגיה מותאמת אישית זמנית';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'התג המותאם אישית בן 4 ספרות שלך זמין רק כל עוד המנוי שלך ל-Plutonium פעיל. כאשר המנוי שלך יפוג בתאריך $date, התג שלך יוחזר למספר אקראי לאחר תקופת חסד של 3 ימים.';
  }

  @override
  String get customTagTemporaryBody =>
      'התג המותאם אישית שלך בן 4 ספרות זמין רק כל עוד המנוי שלך ל-Plutonium פעיל. כאשר המנוי שלך יפוג, התג שלך יוחזר למספר שמוקצה באופן אקראי לאחר תקופת חסד של 3 ימים.';

  @override
  String get iUnderstandContinue => 'אני מבין/ה, המשך';

  @override
  String get premiumWarningPendingDiscriminator =>
      'אם תשמור שם משתמש זה, התגית המותאמת אישית שלך בת 4 ספרות תחזור למספר אקראי כשיסתיים המנוי שלך ל־Plutonium. אם המנוי שלך לא יתחדש, יהיו לך 3 ימי חסד לפני שהתגית תשתנה.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'התג המותאם אישית שלך בן 4 ספרות (#$discriminator) פעיל כל עוד המנוי שלך ל-Plutonium פעיל. אם המנוי שלך יסתיים או לא יחודש לאחר תקופת חסד של 3 ימים, התג שלך יוחזר למספר אקראי.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'התאם אישית את התג שלך בן 4 ספרות או שמור אותו בעת שינוי שם המשתמש שלך';

  @override
  String get fluxerTagUpdated => 'שם המשתמש עודכן';

  @override
  String get fluxerTagUpdateFailed => 'נכשל עדכון שם המשתמש. אנא נסה שוב.';

  @override
  String get continueAction => 'המשך';

  @override
  String get profileCustomizationTitle => 'התאמה אישית של הפרופיל';

  @override
  String get profileCustomizationDescription =>
      'ערוך את מראה הפרופיל שלך וצפה בתצוגה מקדימה חיה';

  @override
  String get usernameLabel => 'שם משתמש';

  @override
  String get claimAccountToChangeFluxerTag =>
      'תבע את החשבון שלך כדי לשנות את שם המשתמש';

  @override
  String get changeFluxerTag => 'שינוי שם משתמש';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'התאם אישית את תג ה-4 ספרות שלך (#$discriminator) כרצונך עם Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'שנה את שם המשתמש והתג בן 4 הספרות שלך';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'התג המותאם אישית שלך (#$discriminator) קשור למנוי ה-Plutonium שלך ויוחזר לתג אקראי אם יפוג.';
  }

  @override
  String get displayNameLabel => 'שם לתצוגה';

  @override
  String get pronounsLabel => 'כינויי גוף';

  @override
  String get avatarLabel => 'תמונת פרופיל';

  @override
  String get changeAvatar => 'שינוי תמונת פרופיל';

  @override
  String get removeAvatar => 'הסר תמונת פרופיל';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. מקסימום 10MB. מומלץ: 512×512px';

  @override
  String get bannerLabel => 'באנר';

  @override
  String get changeBanner => 'שינוי באנר';

  @override
  String get removeBanner => 'הסר באנר';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. מקסימום 10MB. מינימום: 960×540px (יחס 16:9)';

  @override
  String get accentColorLabel => 'צבע הדגשה';

  @override
  String get accentColorDescription =>
      'התאמה אישית של צבע המסגרת והבאנר בפרופיל שלך';

  @override
  String get aboutMeLabel => 'אודותיי';

  @override
  String get aboutMeHelperText =>
      'אפשר להשתמש בקישורים, אימוג\'י ועיצוב טקסט (Markdown).';

  @override
  String get emojiPickerTitle => 'אימוג\'י';

  @override
  String get profileBadgesSettingsTitle => 'תגים';

  @override
  String get profileBadgesSettingsDescription =>
      'אפשר לבחור אילו תגים אחרים יראו בפרופיל שלך.';

  @override
  String get profileBadgesSettingsEmpty => 'עדיין אין לך תגים.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'לא ניתן היה לטעון את התגים שלך.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'הצגת $badgeLabel בפרופיל שלך';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'הצגת כל התגים';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count תגים נוספים, הצגת הכל',
      two: '+$count תגים נוספים, הצגת הכל',
      one: '+$count תג נוסף, הצגת הכל',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'מוצג רק כשתג ה-Visionary שלך גלוי ולא מוצג כמנוי.';

  @override
  String get plutoniumBadgePrivacyTitle => 'פרטיות תג ה-Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'קבע כיצד תג ה-Plutonium שלך יוצג לאחרים';

  @override
  String get hidePlutoniumBadgeLabel => 'הסתר את תגית Plutonium לחלוטין';

  @override
  String get hidePlutoniumBadgeDescription =>
      'הסתר את תג ה-Plutonium שלך לחלוטין ממשתמשים אחרים';

  @override
  String get hidePlutoniumPurchaseDate => 'הסתר תאריך רכישת Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'הסתר תאריך רכישת Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'הסר מתי קנית לראשונה Plutonium מהתג שלך';

  @override
  String get maskVisionaryAsSubscription => 'הצגת Visionary כמנוי';

  @override
  String get maskVisionaryDescription =>
      'הצג את Visionary כמנוי רגיל במקום זאת';

  @override
  String get hideVisionaryIdBadge => 'הסתרת תג Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'הסתר תג מזהה Visionary (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'מסיר את תג ה-Visionary ID שלך';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass מאז $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'הצגת התג בפרופיל שלי';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'הסתרת המועד שבו קיבלת את ה-$operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'הסתרת מספר ה-Operator Pass שיש לך';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. מקסימום 10MB. מומלץ: 512×512px. אווטארים מונפשים (GIF) דורשים Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'התאם אישית את הפרופיל שלך עם תמונת באנר סטטית או מונפשת כדי לגרום לו לבלוט.';

  @override
  String get getPlutonium => 'קבל Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'אי אפשר לקנות Plutonium בגרסה הזו של האפליקציה.';

  @override
  String get profilePreviewLabel => 'תצוגה מקדימה';

  @override
  String get profilePreviewMessage => 'הודעה';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'חבר/ה ב-$productName מאז';
  }

  @override
  String get unclaimedAccountTitle => 'חשבון שלא נתבע';

  @override
  String get unclaimedAccountDescription =>
      'החשבון שלך עדיין לא נתבע. ללא כתובת אימייל וסיסמה, אתה עלול לאבד גישה. תבע את החשבון שלך כעת כדי לאבטח אותו.';

  @override
  String get claimAccount => 'תבע את החשבון';

  @override
  String get profileTypeLabel => 'סוג פרופיל';

  @override
  String get profileTypeGlobal => 'פרופיל גלובלי';

  @override
  String get profileTypeGuildDescription =>
      'אתה עורך את הפרופיל שלך עבור הקהילה הזו. פרופיל זה יהיה גלוי רק בקהילה זו וידרוס את הפרופיל הגלובלי שלך.';

  @override
  String get communityNicknameLabel => 'כינוי בקהילה';

  @override
  String get perGuildPremiumUpsellText =>
      'התאמה אישית של האווטאר, הבאנר, צבע ההדגשה והביוגרפיה שלך עבור קהילות בודדות דורשת Plutonium. כינוי קהילה וכינויי גוף זמינים בחינם לכולם.';

  @override
  String get avatarModeInherit => 'שימוש בפרופיל גלובלי';

  @override
  String get avatarModeCustom => 'שימוש בתמונה מותאמת אישית';

  @override
  String get avatarModeUnset => 'אל תציג';

  @override
  String get profileSavedToast => 'הפרופיל עודכן';

  @override
  String get sudoTitle => 'אמת את זהותך';

  @override
  String get sudoDescription => 'פעולה זו דורשת אימות כדי להמשיך.';

  @override
  String get sudoAuthenticatorCode => 'קוד אימות';

  @override
  String get sudoMethodPassword => 'סיסמה';

  @override
  String get sudoMethodTotp => 'אימות דו-שלבי';

  @override
  String get sudoVerificationFailed => 'האימות נכשל. אנא נסה שוב.';

  @override
  String get sudoWrongPassword => 'הסיסמה שגויה. נסה שוב.';

  @override
  String get sudoEmailCodeSend => 'שלח לי קוד באימייל';

  @override
  String get sudoEmailCodeSent => 'שלחנו קוד בן 6 ספרות לכתובת האימייל שלך.';

  @override
  String get sudoEmailCodeLabel => 'הקוד מהאימייל';

  @override
  String get sudoEmailCodeResend => 'שלח קוד חדש';

  @override
  String get sudoSsoReauthHint => 'התחבר שוב כדי לאשר שזה אתה.';

  @override
  String get sudoSsoReauthButtonGeneric => 'התחבר שוב';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'התחברות עם $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'התחברת לחשבון אחר. יש להתחבר עם החשבון שבו נעשה שימוש כאן.';

  @override
  String get sudoPasskeyUnavailable =>
      'מפתחות גישה מהמופע הזה לא עובדים באפליקציה הזו. השתמש באפליקציית האימות שלך או בקוד גיבוי, או אשר דרך האתר.';

  @override
  String get securityAccountTitle => 'חשבון';

  @override
  String get securityAccountDescription =>
      'נהל את האימייל, הסיסמה והגדרות החשבון שלך';

  @override
  String get securitySectionTitle => 'אבטחה';

  @override
  String get securitySectionDescription =>
      'אבטח את החשבון שלך באמצעות אימות דו-שלבי ומפתחות גישה';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'אבטח את החשבון שלך באמצעות אימות דו-שלבי';

  @override
  String get securityLoginEmailSectionTitle => 'הגדרות אימייל';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'נהל את כתובת האימייל שבה אתה משתמש כדי להיכנס ל-$productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'כתובת אימייל';

  @override
  String get securityLoginNoEmailSet => 'לא הוגדרה כתובת אימייל';

  @override
  String get securityLoginChangeEmail => 'שינוי אימייל';

  @override
  String get securityLoginAddEmail => 'הוספת אימייל';

  @override
  String get securityLoginReveal => 'הצג';

  @override
  String get securityLoginHide => 'הסתר';

  @override
  String get securityLoginPasswordSectionTitle => 'סיסמה';

  @override
  String get securityLoginPasswordSectionDescription =>
      'שנה את הסיסמה שלך כדי לשמור על אבטחת החשבון שלך';

  @override
  String get securityLoginCurrentPasswordLabel => 'הסיסמה הנוכחית';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'שונה לאחרונה: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'שונה לאחרונה: מעולם לא';

  @override
  String get securityLoginNoPasswordSet => 'לא הוגדרה סיסמה';

  @override
  String get securityLoginChangePassword => 'שינוי סיסמה';

  @override
  String get securityLoginSetPassword => 'הגדר סיסמה';

  @override
  String get passwordChangeTitle => 'שינוי סיסמה';

  @override
  String get passwordChangeIntroDescription =>
      'נשלח קוד אימות לכתובת הדוא\"ל שלך כדי לאשר את זהותך לפני שינוי הסיסמה.';

  @override
  String get passwordChangeStart => 'התחלה';

  @override
  String get passwordChangeVerifyTitle => 'אמת את כתובת האימייל שלך';

  @override
  String get passwordChangeVerifyDescription =>
      'הזן את קוד האימות שנשלח לכתובת הדוא\"ל שלך.';

  @override
  String get passwordChangeVerificationCode => 'קוד אימות';

  @override
  String get passwordChangeVerify => 'אימות';

  @override
  String get passwordChangeNewPasswordTitle => 'הגדרת סיסמה חדשה';

  @override
  String get passwordChangeNewPasswordDescription =>
      'הזן את הסיסמה החדשה שלך למטה.';

  @override
  String get passwordChangeNewPassword => 'סיסמה חדשה';

  @override
  String get passwordChangeConfirmPassword => 'אישור סיסמה חדשה';

  @override
  String get passwordChangeSubmit => 'שינוי סיסמה';

  @override
  String get passwordChangeSuccess => 'הסיסמה שונתה';

  @override
  String get passwordChangePasswordsDoNotMatch => 'הסיסמאות אינן תואמות';

  @override
  String get passwordChangeInvalidCode => 'קוד שגוי או שפג תוקפו';

  @override
  String get emailChangeTitle => 'שינוי אימייל';

  @override
  String get emailChangeIntroDescription =>
      'נשלח קודי אימות כדי לוודא את זהותך לפני שינוי כתובת הדוא\"ל שלך.';

  @override
  String get emailChangeStart => 'התחלה';

  @override
  String get emailChangeVerifyOriginalTitle => 'אמת את כתובת הדוא\"ל הנוכחית';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'הזן את קוד האימות שנשלח לכתובת הדוא\"ל הנוכחית שלך.';

  @override
  String get emailChangeNewEmailTitle => 'הזן אימייל חדש';

  @override
  String get emailChangeNewEmailDescription =>
      'הזן את כתובת הדוא\"ל החדשה שבה תרצה להשתמש.';

  @override
  String get emailChangeNewEmailLabel => 'אימייל חדש';

  @override
  String get emailChangeNewEmailSubmit => 'שלח קוד אימות';

  @override
  String get emailChangeVerifyNewTitle => 'אמת אימייל חדש';

  @override
  String get emailChangeVerifyNewDescription =>
      'הזן את קוד האימות שנשלח לכתובת הדוא\"ל החדשה שלך.';

  @override
  String get emailChangeSuccess => 'האימייל שונה';

  @override
  String get emailChangeInvalidCode => 'קוד שגוי או שפג תוקפו';

  @override
  String get resend => 'שלח שוב';

  @override
  String resendCountdown(int seconds) {
    return 'שלח שוב ($seconds שניות)';
  }

  @override
  String get verificationCode => 'קוד אימות';

  @override
  String get verify => 'אימות';

  @override
  String get enable => 'הפעלה';

  @override
  String get disable => 'השבתה';

  @override
  String get delete => 'מחק';

  @override
  String get save => 'שמירה';

  @override
  String get securityTfaSectionTitle => 'אימות דו-שלבי';

  @override
  String get securityTfaSectionDescription => 'הוסף שכבת אבטחה נוספת לחשבונך';

  @override
  String get securityTfaAuthenticatorApp => 'אפליקציית אימות';

  @override
  String get securityTfaAuthenticatorEnabled => 'אימות דו-שלבי מופעל';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'השתמש באפליקציית אימות כדי ליצור קודים לאימות דו-שלבי';

  @override
  String get securityTfaBackupCodes => 'קודי גיבוי';

  @override
  String get securityTfaBackupCodesDescription =>
      'הצגה וניהול של קודי הגיבוי שלך לשחזור החשבון';

  @override
  String get securityTfaViewCodes => 'הצגת קודים';

  @override
  String get securityPasskeysSectionTitle => 'מפתחות גישה';

  @override
  String get securityPasskeysSectionDescription =>
      'השתמשו במפתחות גישה לכניסה ללא סיסמה ולאימות דו-שלבי';

  @override
  String get securityPasskeysRegistered => 'מפתחות גישה רשומים';

  @override
  String get securityPasskeysNone => 'לא נרשמו מפתחות גישה';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'מפתחות כניסה',
      one: 'מפתח כניסה',
    );
    return '$count $_temp0 רשומים (מקסימום 10)';
  }

  @override
  String get securityPasskeysAdd => 'הוספת מפתח גישה';

  @override
  String securityPasskeysAdded(String date) {
    return 'נוסף: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'בשימוש אחרון: $date';
  }

  @override
  String get securityPasskeysRename => 'שנה שם';

  @override
  String get securityPasskeysDeleteTitle => 'מחיקת מפתח גישה';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'האם אתה בטוח שברצונך למחוק את מפתח הגישה \"$name\"?';
  }

  @override
  String get securityPasskeyNameTitle => 'מתן שם למפתח גישה';

  @override
  String get securityPasskeyNameLabel => 'שם מפתח גישה';

  @override
  String get securityPasskeyNameHint => 'לדוגמה: YubiKey, iPhone, מחשב עבודה';

  @override
  String get securityClaimTitle => 'תכונות אבטחה';

  @override
  String get securityClaimDescription =>
      'תבע את החשבון שלך כדי לגשת לתכונות אבטחה כמו אימות דו-שלבי ומפתחות גישה.';

  @override
  String get securityVerifyEmailRequired =>
      'עליך לאמת את כתובת הדוא\"ל שלך לפני שתוכל להגדיר אימות דו-שלבי או מפתחות גישה.';

  @override
  String get totpEnableTitle => 'הגדרת אפליקציית אימות';

  @override
  String get totpEnableDescription =>
      'סרוק את קוד ה-QR באמצעות אפליקציית האימות שלך כדי ליצור קודים לאימות דו-שלבי.';

  @override
  String get totpEnableCodeLabel => 'קוד';

  @override
  String get totpEnableCodeHint =>
      'הזן את הקוד בן 6 הספרות מאפליקציית האימות שלך';

  @override
  String get totpEnableSuccess => 'אימות דו-שלבי הופעל';

  @override
  String get totpDisableTitle => 'הסרת אפליקציית אימות';

  @override
  String get totpDisableDescription =>
      'הזן את הקוד בן 6 הספרות מאפליקציית האימות שלך כדי לבטל את האימות הדו-שלבי.';

  @override
  String get totpDisableSuccess => 'אימות דו-שלבי הושבת';

  @override
  String get backupCodesTitle => 'קודי גיבוי';

  @override
  String get backupCodesWarning =>
      'אם תאבד גישה לאפליקציית האימות שלך ולא יהיו לך הקודים האלה, תינעל לצמיתות מחוץ לחשבונך. הורד או העתק אותם כעת ואחסן אותם במקום בטוח.';

  @override
  String get backupCodesCopy => 'העתקה';

  @override
  String get backupCodesCopied => 'קודי הגיבוי הועתקו ללוח';

  @override
  String get backupCodesAcknowledge =>
      'הורדתי או העתקתי את קודי הגיבוי שלי ושמרתי אותם במקום בטוח.';

  @override
  String get backupCodesDone => 'בוצע';

  @override
  String get dangerZoneSectionTitle => 'אזור מסוכן';

  @override
  String get dangerZoneSectionDescription => 'פעולות בלתי הפיכות והרסניות';

  @override
  String get dangerZoneDisableTitle => 'השבתת חשבון';

  @override
  String get dangerZoneDisableDescription =>
      'השבתה זמנית של החשבון. תוכל/י להפעיל אותו מחדש מאוחר יותר על ידי התחברות.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'מחיקת החשבון והנתונים האישיים שלך. אפשר למחוק גם את ההודעות שלך.';

  @override
  String get dangerZoneDeleteIntro =>
      'החשבון, הפרופיל והנתונים האישיים שלך נמחקים. הודעות שלא תמחק נשארות במקום שבו שלחת אותן, בלי השם או הפרופיל שלך.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'למחוק גם את ההודעות שלי';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'מוחק כל הודעה ששלחת בהודעות פרטיות, בצ\'אטים קבוצתיים ובקהילות, יחד עם החשבון שלך.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'כדי לשמור עותק של הנתונים שלך, בקש קודם ייצוא ב$privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'מחיקה בעוד 14 ימים';

  @override
  String get dangerZoneDeleteLaterHint =>
      'אפשר לבטל על ידי התחברות במהלך 14 הימים.';

  @override
  String get dangerZoneDeleteSchedule => 'תזמון מחיקה';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'החשבון שלך יימחק בתום תקופת ההמתנה של המופע הזה. התחברות לפני כן מבטלת את המחיקה.';

  @override
  String get dangerZoneDeleteNow => 'מחיקה עכשיו';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'למחוק את החשבון שלך עכשיו?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'החשבון שלך יימחק מיד ולא ניתן יהיה לשחזר אותו.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'המנוי שלך ל-Plutonium מחויב על ידי Apple. מחיקת החשבון לא מבטלת אותו, לכן בטל אותו קודם ב-App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'המנוי שלך ל-Plutonium מחויב על ידי Google Play. מחיקת החשבון לא מבטלת אותו, לכן בטל אותו קודם ב-Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'השבתת החשבון שלך תנתק אותך מכל הפעלות. תוכל להפעיל מחדש את החשבון שלך בכל עת על ידי כניסה מחדש.';

  @override
  String get dangerZoneDeleteTitle => 'מחיקת חשבון';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'לא ניתן למחוק את החשבון';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'אתה הבעלים של הקהילות האלה. מחק כל אחת מהן, או העבר אותה לחבר אחר, לפני שתמחק את החשבון שלך.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'הקש על קהילה כדי לפתוח את ההגדרות שלה. \"מחיקת קהילה\" נמצא בתחתית. כדי להעביר אותה, פתח את \"חברים\", הקש על חבר, הקש על שלוש הנקודות בפרופיל שלו ובחר \"העברת בעלות\".';

  @override
  String get claimAccountTitle => 'תבע את החשבון שלך';

  @override
  String get claimAccountDescription =>
      'תבע את החשבון שלך על ידי הוספת אימייל וסיסמה. נשלח קוד אימות כדי לאשר את האימייל שלך לפני השלמת התהליך.';

  @override
  String get claimAccountEmailLabel => 'אימייל';

  @override
  String get claimAccountPasswordLabel => 'סיסמה';

  @override
  String get claimAccountSendCode => 'שלח קוד';

  @override
  String get claimAccountVerifyDescription =>
      'הזן את הקוד ששלחנו לאימייל שלך כדי לאמת אותו. הסיסמה שלך תוגדר לאחר אישור הקוד.';

  @override
  String get claimAccountSuccess => 'החשבון נתבע בהצלחה';

  @override
  String get genericError => 'אירעה שגיאה';

  @override
  String get networkErrorMessage => 'אירעה שגיאה. אנא נסה שוב.';

  @override
  String get invalidCode => 'קוד שגוי';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count שנים',
      one: 'לפני שנה',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count חודשים',
      one: 'לפני חודש',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count ימים',
      one: 'לפני יום אחד',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count שעות',
      one: 'לפני שעה',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count דקות',
      one: 'לפני דקה',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count שבועות',
      one: 'לפני שבוע',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בעוד $count דקות',
      one: 'בעוד דקה',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בעוד $count שעות',
      one: 'בעוד שעה',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ימים',
      one: 'יום אחד',
    );
    return 'בעוד $_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בעוד $count שבועות',
      one: 'בעוד שבוע',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בעוד $count חודשים',
      one: 'בעוד חודש',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בעוד $count שנים',
      one: 'בעוד שנה',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'ממש עכשיו';

  @override
  String get authorizedAppsTitle => 'אפליקציות מורשות';

  @override
  String authorizedAppsDescription(String productName) {
    return 'האפליקציות הבאות קיבלו גישה לחשבון ה-$productName שלך.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'אין אפליקציות מורשות';

  @override
  String get authorizedAppsEmptyDescription =>
      'לא אישרת לאף אפליקציה לגשת לחשבון שלך.';

  @override
  String get authorizedAppsLoadError => 'טעינת האפליקציות המורשות נכשלה';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'אושר בתאריך $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'ההרשאות שהוענקו';

  @override
  String get authorizedAppsRevoke => 'ביטול';

  @override
  String get authorizedAppsRevokeTitle => 'בטל גישת אפליקציה';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'האם אתה בטוח שברצונך לבטל את הגישה עבור $appName? יישום זה לא יוכל יותר לגשת לחשבונך.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'גישה לפרטי הפרופיל הבסיסיים שלך (שם משתמש, תמונת פרופיל וכו׳)';

  @override
  String get authorizedAppsScopeEmail => 'הצגת כתובת האימייל שלך';

  @override
  String get authorizedAppsScopeGuilds => 'הצגת הקהילות שבהן אתה חבר';

  @override
  String get authorizedAppsScopeConnections => 'הצגת החשבונות המחוברים שלך';

  @override
  String get authorizedAppsScopeBot => 'הוספת בוט לקהילה עם ההרשאות המבוקשות';

  @override
  String get authorizedAppsScopeAdmin => 'גישה לנקודות קצה ניהוליות';

  @override
  String get applicationsTitle => 'אפליקציות';

  @override
  String get applicationsCreate => 'יצירת אפליקציה';

  @override
  String get applicationsCreateSubmit => 'יצירה';

  @override
  String get applicationsCreateClaimTooltip =>
      'תבע את החשבון שלך כדי ליצור אפליקציות.';

  @override
  String applicationsDocsLink(String domain) {
    return 'קרא את התיעוד ($domain)';
  }

  @override
  String get applicationsLoadError => 'לא ניתן לטעון אפליקציות';

  @override
  String get applicationsLoadErrorDescription => 'בדוק את החיבור ונסה שוב.';

  @override
  String get applicationsEmptyTitle => 'אין עדיין אפליקציות';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'כדי להתחיל, צור את האפליקציה הראשונה שלך ב-$apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'נוצר ב-$date';
  }

  @override
  String get applicationsName => 'שם האפליקציה';

  @override
  String get applicationsNameHint => 'האפליקציה שלי';

  @override
  String get applicationsNameRequired => 'שם האפליקציה נדרש';

  @override
  String get applicationsBackToList => 'חזרה לרשימה';

  @override
  String get applicationsDetailLoadError => 'לא ניתן לטעון את האפליקציה הזו';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'נסה שוב או חזור לרשימת האפליקציות.';

  @override
  String get applicationsId => 'מזהה אפליקציה';

  @override
  String get applicationsCopyId => 'העתקת מזהה';

  @override
  String get applicationsSecretsTitle => 'סודות ואסימונים';

  @override
  String get applicationsSecretsDescription =>
      'שמור עליהם במקום בטוח. יצירה מחדש תשבור אינטגרציות קיימות.';

  @override
  String get applicationsClientSecret => 'סוד לקוח';

  @override
  String get applicationsBotToken => 'אסימון בוט';

  @override
  String get applicationsRegenerate => 'יצירה מחדש';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'ליצור מחדש את סוד הלקוח?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'ליצור מחדש את אסימון הבוט?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'יצירה מחדש תבטל את התוקף של הסוד הנוכחי. יש לעדכן כל קוד שמשתמש בערך הישן.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'יצירה מחדש תבטל את התוקף של האסימון הנוכחי. יש לעדכן כל קוד שמשתמש בערך הישן.';

  @override
  String get applicationsClientSecretRegenerated =>
      'סוד הלקוח נוצר מחדש. עדכן כל קוד שמשתמש בסוד הישן.';

  @override
  String get applicationsBotTokenRegenerated =>
      'אסימון הבוט נוצר מחדש. יש לעדכן כל קוד שמשתמש באסימון הישן.';

  @override
  String get applicationsRegenerateFailed => 'לא ניתן היה ליצור מחדש את הסוד';

  @override
  String get applicationsInfoTitle => 'פרטי אפליקציה';

  @override
  String get applicationsInfoDescription =>
      'הגדרות בסיסיות וכתובות URL מותרות להפניה מחדש.';

  @override
  String get applicationsPublicBot => 'בוט ציבורי';

  @override
  String get applicationsPublicBotDescription =>
      'אפשר לכל אחד להזמין את הבוט הזה לקהילות שלו.';

  @override
  String get applicationsRequireCodeGrant => 'דרושה הענקת קוד OAuth2';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'דורש URI להפניה מחדש וקוד הרשאה בעת הזמנת בוט זה.';

  @override
  String get applicationsRedirectUris => 'כתובות URI להפניה מחדש';

  @override
  String get applicationsAddRedirect => 'הוספת הפניה מחדש';

  @override
  String get applicationsDeleteRedirect => 'מחיקת כתובת URI להפניה מחדש';

  @override
  String get applicationsBotProfileTitle => 'פרופיל בוט';

  @override
  String get applicationsBotProfileDescription =>
      'תמונת פרופיל, תגית ופרטי פרופיל מורחבים עבור הבוט שלך.';

  @override
  String get applicationsBotAvatar => 'תמונת פרופיל של בוט';

  @override
  String get applicationsUsernameRequired => 'שם משתמש נדרש';

  @override
  String get applicationsUsernameTooLong =>
      'שם המשתמש יכול להכיל 32 תווים לכל היותר';

  @override
  String get applicationsUsernameInvalid =>
      'שם המשתמש יכול להכיל אותיות, מספרים וקו תחתון בלבד';

  @override
  String get applicationsBotUsername => 'שם משתמש של בוט';

  @override
  String get applicationsDiscriminator => 'מזהה';

  @override
  String get applicationsBotBio => 'אודות הבוט';

  @override
  String get applicationsBotBioHint => 'בוט מועיל שעושה דברים מדהימים!';

  @override
  String get applicationsNoBotBanner => 'אין באנר לבוט';

  @override
  String get applicationsFriendlyBot => 'בוט ידידותי';

  @override
  String get applicationsFriendlyBotDescription =>
      'אפשר למשתמשים לשלוח לבוט הזה בקשות חברות לאישור ידני.';

  @override
  String get applicationsManualFriendApproval => 'דרוש אישור ידני לבקשות חברות';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'בקשות חברות לבוט זה דורשות אישור ידני.';

  @override
  String get applicationsOauthBuilderTitle => 'כלי ליצירת כתובות OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'בנה כתובת URL לאישור עם הרשאות והיקפים.';

  @override
  String get applicationsScopes => 'הרשאות';

  @override
  String get applicationsRedirectUri => 'כתובת URI להפניה מחדש';

  @override
  String get applicationsSelectRedirectUri => 'בחר כתובת URI להפניה מחדש';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'כתובת ה-URI להפניה מחדש נחוצה כי בוט זה דורש הרשאת קוד OAuth2.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'כתובת ה-URI להפניה מחדש נדרשת כשלא משתמשים רק בהיקף הבוט.';

  @override
  String get applicationsBotPermissions => 'הרשאות בוט';

  @override
  String get applicationsAuthorizeUrl => 'כתובת URL לאישור';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'בחירת הרשאות (וכתובת URI להפניה מחדש אם נדרש)';

  @override
  String get applicationsCopyAuthorizeUrl => 'העתק כתובת אתר לאישור';

  @override
  String get applicationsCopiedUrl => 'כתובת ה-URL הועתקה ללוח הגזירים';

  @override
  String get applicationsDangerTitle => 'אזור מסוכן';

  @override
  String get applicationsDangerSubtitle =>
      'לא ניתן לבטל פעולה זו. הסרת האפליקציה תמחק גם את הבוט שלה.';

  @override
  String get applicationsDangerHelper =>
      'לאחר המחיקה, האפליקציה ופרטי הגישה שלה יוסרו לצמיתות.';

  @override
  String get applicationsDelete => 'מחיקת אפליקציה';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'האם אתה בטוח שברצונך למחוק את $name? לא ניתן לבטל פעולה זו. כל הנתונים המשויכים, כולל משתמש הבוט, יימחקו לצמיתות.';
  }

  @override
  String get applicationsDeleteFailed => 'לא ניתן היה למחוק את האפליקציה';

  @override
  String get applicationsUpdated => 'האפליקציה עודכנה בהצלחה';

  @override
  String get applicationsNoChanges => 'אין שינויים לשמירה';

  @override
  String get applicationsSearchBots => 'אפליקציות ובוטים';

  @override
  String get applicationsSearchBotsDescription =>
      'יצירה וניהול של אפליקציות ובוטים עבור החשבון שלך';

  @override
  String get applicationsSearchInfoDescription =>
      'עריכת פרטי האפליקציה הבסיסיים וכתובות ה-URI להפניה מחדש';

  @override
  String get applicationsSearchBotProfileDescription =>
      'עריכת אווטאר הבוט, התגית, הביוגרפיה, הבאנר והתנהגות בקשות החברות';

  @override
  String get applicationsSearchOauthDescription =>
      'בניית כתובת URL לאישור עם היקפים, הפניות מחדש והרשאות בוט';

  @override
  String get applicationsSearchSecretsDescription =>
      'הצגה ויצירה מחדש של סודות לקוח ואסימוני בוט';

  @override
  String get applicationsSearchBotsKeyword => 'בוטים';

  @override
  String get applicationsSearchDocumentation => 'תיעוד';

  @override
  String get blockedUsersTitle => 'משתמשים חסומים';

  @override
  String get blockedUsersDescription =>
      'משתמשים חסומים לא יכולים לשלוח לך בקשות חברות או הודעות ישירות.';

  @override
  String get blockedUsersEmptyTitle => 'אין משתמשים חסומים';

  @override
  String get blockedUsersEmptyDescription => 'עוד לא חסמת אף אחד.';

  @override
  String get blockedUsersLoadError => 'נכשל טעינת משתמשים חסומים';

  @override
  String get blockedUsersUnblock => 'בטל חסימה';

  @override
  String get blockedUsersUnblockTitle => 'בטל חסימת משתמש';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'האם אתה בטוח שברצונך לבטל חסימה של $username?';
  }

  @override
  String get blockedUsersCopyTag => 'העתקת שם משתמש';

  @override
  String get blockedUsersCopyId => 'העתקת מזהה משתמש';

  @override
  String get userProfileLoadError => 'לא ניתן לטעון את הפרופיל';

  @override
  String get userProfileLoading => 'טוען פרופיל';

  @override
  String get userProfileRetry => 'נסה שוב';

  @override
  String get userProfileMessage => 'הודעה';

  @override
  String get userProfileVoiceCall => 'שיחה קולית';

  @override
  String get userProfileVideoCall => 'שיחת וידאו';

  @override
  String get userProfileEditProfile => 'עריכת פרופיל';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'צוות $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'צוות הקהילה של $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'שותף של $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'צייד באגים של $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'מנוי ל-$premiumProductFullName מאז $date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return 'Visionary של $productName';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return '$productName Visionary מאז $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'מזהה Visionary #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'חברים משותפים ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'קהילות משותפות ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'חברים משותפים';

  @override
  String get userProfileMutualCommunitiesTitle => 'קהילות משותפות';

  @override
  String get userProfileNoMutualFriends => 'לא נמצאו חברים משותפים.';

  @override
  String get userProfileNoMutualCommunities => 'לא נמצאו קהילות משותפות.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'כינוי: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'פתח צ\'אט';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'חסמת את $username. לא תוכל לשלוח הודעות אלא אם תבטל את החסימה.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'בטל חסימה';

  @override
  String get userProfileOpenDm => 'פתח צ\'אט';

  @override
  String get userProfileNoteTitle => 'הערה';

  @override
  String get userProfileNoteVisibility => '(גלוי לך בלבד)';

  @override
  String get userProfileNoteSave => 'שמירה';

  @override
  String get userProfileNoteDelete => 'מחק';

  @override
  String get userProfileMemberSince => 'חבר מאז';

  @override
  String get userProfileAboutMe => 'אודותיי';

  @override
  String get userProfileRoles => 'תפקידים';

  @override
  String get memberRoleAdd => 'הוספת תפקיד';

  @override
  String memberRoleRemove(String roleName) {
    return 'הסר את התפקיד $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'למשתמש זה אין תפקידים בקהילה זו.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'אין עדיין תפקידים. הוסף תפקידים ב$rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'אין תפקידים זמינים';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'בקהילה זו אין כרגע תפקידים להקצאה, אך ניתן ליצור תפקיד חדש ב- $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'הגדרות קהילה';

  @override
  String get guildSettingsRolesTab => 'תפקידים';

  @override
  String get memberRolesConfirmOk => 'אישור';

  @override
  String get userProfileLocalTime => 'שעה מקומית';

  @override
  String get profileLocalTimeSettingsTitle => 'שעה מקומית בפרופיל';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'הגדר את אזור הזמן שלך פעם אחת כדי ש-$productName יוכל לעדכן את ההפרש שלך מ-UTC כששעון הקיץ משתנה. אנשים אחרים יכולים לראות רק את ההפרש שלך מ-UTC, ולא את מזהה אזור הזמן המדויק שלך.';
  }

  @override
  String get profileLocalTimeEditButton => 'עריכת השעה המקומית בפרופיל';

  @override
  String get profileLocalTimeTimezoneLabel => 'אזור זמן';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'בחר את אזור הזמן שבו משתמש $productName כדי לחשב את ההפרש שלך מ-UTC עבור השעה המקומית בפרופיל שלך.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'חיפוש אזורי זמן';

  @override
  String get profileLocalTimeNotSet => 'לא מוגדר';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'אנשים אחרים יכולים לראות רק את ההפרש הנוכחי שלך מ-UTC כאשר תבחר לשתף את השעה המקומית בפרופיל שלך. הם לא יראו את מזהה אזור הזמן המדויק שלך, כגון $timezoneIdentifierExample. $productName שומר את המזהה הזה רק כדי שההפרש יוכל להתעדכן באופן אוטומטי כאשר שעון הקיץ משתנה.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'כולם';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'אפשר לכל מי שיכול לצפות בפרופיל המלא שלך לראות את השעה המקומית שלך';

  @override
  String get profileLocalTimePrivacyFriends => 'חברים';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'אפשר לחברים שלך לראות את השעה המקומית בפרופיל שלך';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'חברי קהילה';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'אפשר לחברים מקהילות שבהן אתה חבר לראות את השעה המקומית בפרופיל שלך';

  @override
  String get userProfileSameTimeAsYou => 'אותה שעה כמוך';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration לפניך';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration אחריך';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours שעות',
      one: 'שעה אחת',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes דקות',
      one: 'דקה אחת',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours שעות',
      one: 'שעה אחת',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes דקות',
      one: 'דקה אחת',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'העתקת שם משתמש';

  @override
  String get userProfileCopyUserId => 'העתקת מזהה משתמש';

  @override
  String get userProfileViewMainProfile => 'הצג פרופיל ראשי';

  @override
  String get userProfileViewCommunityProfile => 'הצגת פרופיל קהילה';

  @override
  String get userProfileBlockUser => 'חסימת משתמש';

  @override
  String get userProfileUnblockUser => 'בטל חסימת משתמש';

  @override
  String get userProfileRemoveFriend => 'הסר חבר';

  @override
  String get userProfileBlockConfirmTitle => 'חסימת משתמש';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'האם אתה בטוח שברצונך לחסום את $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'בטל חסימת משתמש';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'האם אתה בטוח שברצונך לבטל את החסימה של $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'הסר חבר';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'האם אתה בטוח שברצונך להסיר את $username מחבריך?';
  }

  @override
  String get userProfileFailedSaveNote => 'נכשל בשמירת ההערה';

  @override
  String get userProfileChangeNickname => 'שינוי כינוי';

  @override
  String get userProfileKick => 'הוצאה';

  @override
  String get userProfileBan => 'חסימה';

  @override
  String get userProfileTimeout => 'הטלת פסק זמן';

  @override
  String get userProfileRemoveTimeout => 'הסר פסק זמן';

  @override
  String get userProfileTransferOwnership => 'העברת בעלות';

  @override
  String get userProfileReportMessage => 'דיווח על הודעה';

  @override
  String get userProfileReportUserProfile => 'דיווח על פרופיל';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'להעיף את $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'האם אתה בטוח שברצונך להסיר את $username? הוא יוכל להצטרף מחדש עם הזמנה חדשה.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'הסרת השהייה?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'הסרת ההשעיה תאפשר ל-$username לשלוח הודעות, להגיב ולהצטרף לערוצי קול שוב.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'העברת בעלות?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'העברת הבעלות על קהילה זו אל $username? פעולה זו אינה הפיכה ותאבד את כל הרשאות הבעלים.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'חסום את $username';
  }

  @override
  String get userProfileBanDurationLabel => 'משך חסימה';

  @override
  String get userProfileBanCustomSecondsLabel => 'משך מותאם אישית (שניות)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'כל ערך בין $min ל-$max שניות';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'מחיקת היסטוריית הודעות';

  @override
  String get userProfileBanDeleteNone => 'אל תמחק כלום';

  @override
  String get userProfileBanDelete24h => '24 השעות האחרונות';

  @override
  String get userProfileBanDelete7d => '7 הימים האחרונים';

  @override
  String get userProfileBanReasonLabel => 'סיבה (אופציונלי)';

  @override
  String get userProfileBanReasonHint => 'הזן סיבה לחסימה';

  @override
  String get userProfileBanSubmit => 'חסימת חבר';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'השבתה זמנית של $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'משך פסק הזמן';

  @override
  String get userProfileTimeoutSubmit => 'הוצאת חבר מהשיחה';

  @override
  String get userProfileNicknameLabel => 'כינוי';

  @override
  String get userProfileNicknameHint => 'הזן כינוי';

  @override
  String get userProfileNicknameSave => 'שמירה';

  @override
  String userProfileKickSuccess(String username) {
    return 'הוצאת את $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'חסמת את $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'הוצאת את $username מחוץ לשיחה';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'הוסר ההשעיה מ-$username';
  }

  @override
  String get userProfileNicknameSuccess => 'הכינוי עודכן';

  @override
  String get userProfileTransferSuccess => 'הבעלות הועברה';

  @override
  String get durationPermanent => 'לצמיתות';

  @override
  String get duration60Seconds => '60 שניות';

  @override
  String get duration5Minutes => '5 דקות';

  @override
  String get duration10Minutes => '10 דקות';

  @override
  String get duration1Hour => 'שעה אחת';

  @override
  String get duration12Hours => '12 שעות';

  @override
  String get duration1Day => 'יום אחד';

  @override
  String get duration3Days => '3 ימים';

  @override
  String get duration5Days => '5 ימים';

  @override
  String get duration1Week => 'שבוע אחד';

  @override
  String get duration2Weeks => 'שבועיים';

  @override
  String get duration1Month => 'חודש אחד';

  @override
  String get durationCustom => 'מותאם אישית…';

  @override
  String typingIndicatorOne(String name) {
    return '$name מקליד/ה...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 וגם $name2 מקלידים...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 ו-$name3 מקלידים...';
  }

  @override
  String get typingIndicatorMultiple => 'כמה אנשים מקלידים...';

  @override
  String get typingIndicatorHandful => 'קומץ לוחמי מקלדת מתאספים...';

  @override
  String get typingIndicatorSymphony => 'מקלדת רועשת בפעולה...';

  @override
  String get typingIndicatorFiesta => 'מסיבת הקלדה מטורפת פה';

  @override
  String get typingIndicatorApocalypse => 'וואו, כולם מקלידים בבת אחת';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'כיף שאתה כאן, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'ברוך הבא, $username! תרגיש בבית.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'שלום, $username! כיף שבאת.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'היי, $username! קפוץ פנימה מתי שתרצה.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'היי $username, כיף לראות אותך כאן!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'היי, $username! מקווים שתיהנה מהשהות שלך.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'היי, $username, ברוך הבא!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'כיף שהצטרפת, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'ברוך הבא פנימה, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'ברוך הבא, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'ברוך הבא, $username! שמחים שאתה כאן.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'ברוך הבא, $username! מקווים שתיהנה כאן.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'ברוך הבא, $username! השיחה הבאה שלך מתחילה כאן.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'ברוך הבא, $username. אנחנו שמחים שהצטרפת אלינו.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'כיף לראות אותך, $username! ברוך הבא.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'היי, $username! כיף שבאת.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'הגעת, $username! בוא נתחיל.';
  }

  @override
  String get relativeTimeShortNow => 'עכשיו';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דקות',
      one: 'דקה',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שעות',
      one: 'שעה',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ימים',
      one: 'יום $count',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חודשים',
      one: 'חודש',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שנים',
      one: 'שנה',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'המכשירים שלי';

  @override
  String get linkedDevicesDescription =>
      'הצג את כל המכשירים המחוברים כעת לחשבונך. בטל כל הפעלה שאינך מזהה.';

  @override
  String get linkedDevicesCurrentDevice => 'המכשיר הנוכחי';

  @override
  String get linkedDevicesOtherDevices => 'מכשירים אחרים';

  @override
  String get linkedDevicesEnterSelection => 'כניסה למצב בחירה';

  @override
  String get linkedDevicesExitSelection => 'יציאה ממצב בחירה';

  @override
  String get linkedDevicesSelectAll => 'בחר הכל';

  @override
  String get linkedDevicesClearSelection => 'נקה בחירה';

  @override
  String get linkedDevicesRevokeTooltip => 'ביטול הרשאת מכשיר';

  @override
  String get linkedDevicesSignOutAll => 'התנתקות מכל המכשירים האחרים';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'התנתק מ- $count מכשירים',
      one: 'התנתק ממכשיר $count',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'התנתק מ- $count מכשירים',
      one: 'התנתק ממכשיר $count',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle => 'התנתקות מכל המכשירים האחרים';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'פעולה זו תנתק את המכשירים הנבחרים מהחשבון שלך. תצטרך להתחבר שוב במכשירים אלו.',
      one:
          'פעולה זו תנתק את המכשיר הנבחר מהחשבון שלך. תצטרך להתחבר שוב במכשיר זה.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'פעולה זו תנתק את המכשירים שנבחרו מהחשבון שלך. תצטרך להתחבר מחדש במכשירים אלה.';

  @override
  String get linkedDevicesSignOutConfirm => 'המשך';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'תצטרך להתחבר מחדש בכל המכשירים שבהם יצאת מהחשבון';

  @override
  String get linkedDevicesLoadErrorTitle => 'שגיאת רשת';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'אנחנו מתקשים להתחבר למרחב-זמן. אנא בדוק את החיבור שלך ונסה שוב.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'התקנים בוטלו',
      one: 'התקן בוטל',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'לא הצלחנו להתנתק. נסה שוב.';

  @override
  String get linkedDevicesUnknownOs => 'מערכת הפעלה לא ידועה';

  @override
  String get linkedDevicesUnknownPlatform => 'פלטפורמה לא ידועה';

  @override
  String get linkedDevicesViewDetails => 'הצגת פרטים';

  @override
  String get linkedDevicesDetailsTitle => 'פרטי מכשיר';

  @override
  String get linkedDevicesDetailsDevice => 'מכשיר';

  @override
  String get linkedDevicesDetailsClient => 'לקוח';

  @override
  String get linkedDevicesDetailsLocation => 'מיקום';

  @override
  String get linkedDevicesDetailsIp => 'כתובת IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'שימוש אחרון';

  @override
  String get linkedDevicesCurrentSession => 'הסשן הנוכחי';

  @override
  String get linkedDevicesUnknown => 'לא ידוע';

  @override
  String slowmodeLabel(String duration) {
    return 'מצב איטי למשך $duration';
  }

  @override
  String get slowmodeTooltipActive =>
      'אתה במצב השהיה. אנא המתן לפני שליחת הודעה נוספת.';

  @override
  String get slowmodeTooltipImmune => 'מצב איטי מופעל, אך אתה חסין.';

  @override
  String get slowmodeStatusEnabled => 'מצב איטי מופעל';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'מצב איטי פעיל ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'מצב איטי מוגדר ל-$durationLabel, אך אתה פטור ממנו.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'מצב איטי מוגדר ל-$durationLabel. המתן לפני שליחת הודעה נוספת.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'מצב איטי מוגדר ל-$durationLabel עבור ערוץ זה.';
  }

  @override
  String get channelNoSendPermissionHint => 'אינך יכול לשלוח הודעות בערוץ זה.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'הודעות מערכת מצוות $productName. לא ניתן להשיב כאן.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'שליחת הודעות מושהית זמנית בקהילה זו.';

  @override
  String get channelComposerBarrierTimedOut =>
      'קיבלת פסק זמן. שליחת הודעות, ריאקציות וקול מושהים עד שפסק הזמן יסתיים.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'עליך לתבוע את החשבון שלך כדי לשלוח הודעות בקהילה זו.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'עליך לאמת את כתובת האימייל שלך כדי לשלוח הודעות בקהילה זו.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'החשבון שלך חדש מדי כדי לשלוח הודעות בקהילה זו.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'אינך חבר בקהילה זו מספיק זמן כדי לשלוח הודעות.';

  @override
  String get channelComposerBarrierVerifyEmail => 'אימות אימייל';

  @override
  String get accountLimitedNotice =>
      'שליחת ההודעות בחשבון שלך מושהית כרגע. באימייל שלך מחכה לך שלב קצר אחד כדי להמשיך.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'ה-SMS שלי לא הגיע';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'כתוב ל-$supportEmail ואדם מהצוות יבדוק את החשבון שלך. אפשר גם להשיב לאימייל ששלחנו לך.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'המדינה שבה אתה נמצא';

  @override
  String get messagingPausedHelpCopyDetails => 'העתקת פרטים';

  @override
  String get messagingPausedHelpEmailSupport => 'פנייה לתמיכה באימייל';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'מזהה חשבון: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'שם משתמש: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'החשבון נוצר: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'מדינה: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'הקבצים האלה גדולים מדי לשליחה יחד';

  @override
  String get chatAttachmentDropToUpload => 'גרור קבצים להעלאה';

  @override
  String get chatAttachmentDropToSend => 'גרור קבצים לשליחה עכשיו';

  @override
  String get voiceMessageTitle => 'הודעה קולית';

  @override
  String get voiceMessageHoldHint =>
      'החזק להקלטה. גרור לפח למחיקה, החלק למעלה לנעילה, או שחרר לשליחה.';

  @override
  String get voiceMessageDiscard => 'מחיקת ההודעה הקולית';

  @override
  String get voiceMessageSend => 'שלח הודעה קולית';

  @override
  String get voiceMessageMicPermissionDenied =>
      'לא ניתן להתחיל הקלטה. אשר גישה למיקרופון.';

  @override
  String get voiceMessageMicInUse =>
      'עזוב את שיחת הווידאו כדי להקליט הודעת קול.';

  @override
  String get voiceMessageRecordingFailed => 'ההקלטה נכשלה. יש לנסות שוב.';

  @override
  String get voiceMessageSendFailed =>
      'לא ניתן לשלוח הודעה קולית. יש לנסות שוב.';

  @override
  String get voiceMessagePlay => 'הפעל';

  @override
  String get voiceMessagePause => 'השהה';

  @override
  String get voiceMessageSeekForward => 'קדם';

  @override
  String get voiceMessageSeekBackward => 'חזור אחורה';

  @override
  String get chatAttachmentEditTitle => 'עריכת קובץ מצורף';

  @override
  String get chatAttachmentFilenameLabel => 'שם קובץ';

  @override
  String get chatAttachmentDescriptionLabel => 'תיאור';

  @override
  String get chatAttachmentDescriptionHint => 'טקסט חלופי (אופציונלי)';

  @override
  String get chatAttachmentSpoilerLabel => 'סמן כספוילר';

  @override
  String get chatAttachmentRemove => 'הסר קובץ מצורף';

  @override
  String get chatAttachmentDownload => 'הורדה';

  @override
  String get chatAttachmentDownloadedToast => 'נשמר בתמונות';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'לא ניתן היה להוריד את הקובץ המצורף';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return 'ל-$productName נדרשת גישה לספריית התמונות שלך כדי לשמור את הקובץ המצורף הזה.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'הקובץ המצורף פג תוקף';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הרחב ($count שורות)',
      one: 'הרחב ($count שורה)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'כווץ ($count שורות)',
      one: 'כווץ ($count שורה)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הצג ($count שורות)',
      one: 'הצג ($count שורה)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'כווץ ($count שורות)',
      one: 'כווץ ($count שורה)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count שורות נותרו)',
      one: '... ($count שורה נותרה)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count שורות נותרו)',
      one: '... ($count שורה נותרה)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'הצג קובץ מלא';

  @override
  String get chatTextualPreviewChangeLanguage => 'שינוי שפה';

  @override
  String get chatTextualPreviewSearchLanguage => 'חפש שפה…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'הדגשת תחביר';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'לא נמצאו תוצאות';

  @override
  String get chatTextualPreviewMoreOptions => 'אפשרויות נוספות';

  @override
  String get chatTextualPreviewWrapText => 'גלישת טקסט';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'הקובץ גדול מדי לצפייה מקדימה מוטבעת (מגבלה של $previewLimitKb ק\"ב).';
  }

  @override
  String get chatTextualPreviewLoadError => 'לא ניתן לטעון תצוגה מקדימה.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'טקסט רגיל';

  @override
  String get chatTextualPreviewCopy => 'העתקה';

  @override
  String get chatAttachmentSourceGallery => 'גלריה';

  @override
  String get chatAttachmentSourceCamera => 'מצלמה';

  @override
  String get chatAttachmentSourceBrowse => 'דפדוף בקבצים';

  @override
  String get chatAttachmentSpoiler => 'ספוילר';

  @override
  String get chatMediaSpoilerOverlayLabel => 'ספוילר';

  @override
  String get chatMediaSpoilerRevealLabel => 'הצג ספוילר';

  @override
  String get matureMediaRevealButton => 'הצג';

  @override
  String get matureMediaRevealLabel => 'חשיפת מדיה רגישה';

  @override
  String get matureMediaAppLockedLabel => 'מדיה רגישה מוסתרת ב-iPhone וב-iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'מדיה רגישה מוסתרת עבור החשבון שלך.';

  @override
  String get matureContentTitle => 'תוכן למבוגרים';

  @override
  String get matureCommunityTitle => 'קהילה למבוגרים בלבד';

  @override
  String get matureCategoryTitle => 'קטגוריית תוכן למבוגרים';

  @override
  String get matureChannelTitle => 'ערוץ למבוגרים בלבד';

  @override
  String get communityContentWarningTitle => 'אזהרת תוכן בקהילה';

  @override
  String get categoryContentWarningTitle => 'אזהרת תוכן בקטגוריה';

  @override
  String get channelContentWarningTitle => 'אזהרת תוכן בערוץ';

  @override
  String get defaultContentWarningBody => 'יש כאן תוכן רגיש.';

  @override
  String get matureCommunityBody =>
      'הקהילה הזו מסומנת כבעלת תוכן למבוגרים ועשויה להכיל חומר שאינו הולם עבור משתמשים מסוימים.';

  @override
  String get matureCategoryBody =>
      'קטגוריה זו מסומנת כבעלת תוכן למבוגרים ועשויה להכיל חומר שאינו הולם עבור חלק מהמשתמשים.';

  @override
  String get matureChannelBody =>
      'הערוץ הזה מסומן כבעל תוכן למבוגרים ועשוי להכיל חומר שאינו הולם עבור חלק מהמשתמשים.';

  @override
  String get matureVoiceChannelBody =>
      'ערוץ קולי זה מסומן כבעל תוכן למבוגרים ועשוי להכיל חומר שעלול להיות בלתי הולם עבור משתמשים מסוימים.';

  @override
  String get matureLinkChannelBody =>
      'ערוץ קישור זה מסומן ככולל תוכן למבוגרים ועשוי להכיל חומר שאינו הולם עבור חלק מהמשתמשים.';

  @override
  String get matureCommunityUnavailableBody =>
      'קהילה זו למבוגרים אינה זמינה לחשבונך.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'קטגוריה זו למבוגרים אינה זמינה לחשבונך.';

  @override
  String get matureChannelUnavailableBody =>
      'ערוץ זה למבוגרים אינו זמין לחשבונך.';

  @override
  String get matureContentAppLockedBody =>
      'תוכן 18+ כבוי ב-iPhone וב-iPad. כדי לצפות כאן בקהילות ובערוצים שמסומנים 18+, פתח את Fluxer בדפדפן או במחשב, עבור אל \"פרטיות\" בהגדרות והפעל את \"אפשר תוכן 18+ ב-iPhone וב-iPad\".';

  @override
  String get matureContentRegionLockedBody =>
      'בגלל חוקים בנושא תוכן למבוגרים במקום שבו אתה נמצא, תוכן למבוגרים אינו זמין מכאן.';

  @override
  String get matureMessageHiddenPreview => 'הודעה בערוץ 18+';

  @override
  String get ageRangeUnderMinimumTitle => 'Fluxer אינו זמין בחשבון הזה';

  @override
  String get ageRangeUnderMinimumBody =>
      'טווח הגילאים שמשותף על ידי ה-Apple Account שלך הוא מתחת ל-13. Fluxer מיועד רק לבני 13 ומעלה.';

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
  String get matureContentProceedButton => 'המשך';

  @override
  String get matureContentUnderstandButton => 'אני מבין/ה';

  @override
  String get matureContentOpenLinkButton => 'פתח קישור';

  @override
  String get sensitiveContentFriendDmLabel => 'הודעות פרטיות מחברים';

  @override
  String get sensitiveContentNonFriendDmLabel => 'הודעות פרטיות מאחרים';

  @override
  String get sensitiveContentGuildLabel => 'הודעות בערוצי קהילה';

  @override
  String get sensitiveContentFilterShow => 'הצגה';

  @override
  String get sensitiveContentFilterBlur => 'טשטוש';

  @override
  String get sensitiveContentFilterBlock => 'חסימה';

  @override
  String get sensitiveContentResetButton => 'איפוס';

  @override
  String get sensitiveContentSaveButton => 'שמירה';

  @override
  String get sensitiveContentAppLockedHint =>
      'כדי לבחור כאן \"הצגה\", פתח את Fluxer בדפדפן או במחשב, עבור אל \"פרטיות\" בהגדרות והפעל את \"אפשר תוכן 18+ ב-iPhone וב-iPad\".';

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
      other: '$count קבצים',
      one: 'קובץ אחד',
    );
    return 'מעלה $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'יפוג ב-$date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'פג תוקף בין $start ל- $end';
  }

  @override
  String get connectionsTitle => 'חיבורים';

  @override
  String connectionsDescription(String productName) {
    return 'קשרו חשבונות ודומיינים חיצוניים לפרופיל ה-$productName שלכם. חיבורים מאומתים יוצגו בפרופיל שלכם כדי שאחרים יוכלו לראות.';
  }

  @override
  String get connectionsEmptyTitle => 'אין חיבורים עדיין';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'קשרו את חשבון ה-Bluesky שלכם או אמת את בעלות הדומיין כדי להציג אותם בפרופיל שלכם.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'אמת בעלות על הדומיין כדי להציג אותו בפרופיל שלך.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'דומיין';

  @override
  String get connectionsAddBlueskyAriaLabel => 'הוסף חיבור ל-Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'הוספת חיבור דומיין';

  @override
  String get connectionEdit => 'עריכה';

  @override
  String get connectionRemove => 'הסר';

  @override
  String get connectionVerifiedLabel => 'החיבור אומת.';

  @override
  String get connectionUnverifiedLabel => 'החיבור הזה לא אומת.';

  @override
  String get connectionAddTitle => 'הוספת חיבור';

  @override
  String get connectionTypeLabel => 'סוג חיבור';

  @override
  String get connectionHandleLabel => 'כינוי';

  @override
  String get connectionDomainLabel => 'דומיין';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'חיבור זה כבר קיים אצלך.';

  @override
  String get connectionConnectBluesky => 'התחבר עם Bluesky';

  @override
  String get connectionContinue => 'המשך';

  @override
  String get connectionVerifyTitle => 'אימות חיבור';

  @override
  String get connectionVerifyInstructions =>
      'השתמשו ברשומה שלמטה כדי להוכיח בעלות על הדומיין.';

  @override
  String get connectionDnsRecordTitle => 'רשומת DNS TXT';

  @override
  String get connectionDnsHostLabel => 'מארח';

  @override
  String get connectionDnsValueLabel => 'ערך';

  @override
  String get connectionCopyHost => 'העתקת המארח';

  @override
  String get connectionCopyValue => 'העתקת הערך';

  @override
  String get connectionCopied => 'הועתק!';

  @override
  String get connectionTokenFileTitle => 'הגשת קובץ האסימון';

  @override
  String get connectionTokenFileDescription =>
      'הורד את **fluxer-verification** והצב אותו בתיקיית **.well-known** שלך כדי שנוכל לאמת את הדומיין.';

  @override
  String get connectionTokenFileDownload => 'הורד את fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'הקובץ מכיל את אסימון האימות שניגש אליו מ-**$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'שמור אימות Fluxer';

  @override
  String get connectionVerifyButton => 'אימות';

  @override
  String get connectionBack => 'חזרה';

  @override
  String get connectionEditTitle => 'עריכת חיבור';

  @override
  String get connectionEditDescription =>
      'בחר מי יכול לראות את החיבור הזה בפרופיל שלך.';

  @override
  String get connectionVisibilityEveryone => 'כולם';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'אפשר לכל אחד לראות את החיבור הזה בפרופיל שלך';

  @override
  String get connectionVisibilityFriends => 'חברים';

  @override
  String get connectionVisibilityFriendsDesc =>
      'אפשר לחברים שלך לראות את החיבור הזה';

  @override
  String get connectionVisibilityCommunityMembers => 'חברי קהילה';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'אפשר לחברים מקהילות שבהן אתה חבר לראות את החיבור הזה';

  @override
  String get connectionRemoveTitle => 'הסר חיבור';

  @override
  String get connectionRemoveDescription =>
      'האם אתה בטוח שברצונך להסיר חיבור זה? לא ניתן לבטל פעולה זו.';

  @override
  String get connectionRemoveConfirm => 'הסר';

  @override
  String get connectionsLoadError => 'נכשל טעינת החיבורים';

  @override
  String get connectionsReorderError => 'שגיאה בעדכון הסדר';

  @override
  String get connectionInitiateFailed =>
      'לא ניתן היה להתחיל את האימות. נסה שוב.';

  @override
  String get connectionVerifyFailed =>
      'לא ניתן היה לאמת. בדוק את רשומת ה-DNS שלך ונסה שוב.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'לא ניתן היה להתחיל את אימות ה-Bluesky.';

  @override
  String get connectionUpdateFailed => 'לא ניתן לעדכן את החיבור';

  @override
  String get connectionRemoveFailed => 'לא ניתן היה להסיר את החיבור';

  @override
  String get connectionTokenSavedToast => 'אימות Fluxer נשמר';

  @override
  String get connectionTokenSaveFailedToast => 'לא ניתן היה לשמור את הקובץ';

  @override
  String get connectionEnterHandle => 'הזן/י שם משתמש ב-Bluesky.';

  @override
  String get connectionEnterDomain => 'הזן דומיין.';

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
  String get lookAndFeelThemeSectionTitle => 'ערכת נושא';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'בחר בין מראה המערכת, כהה, פחם או בהיר.';

  @override
  String get lookAndFeelHdrSectionTitle => 'טווח דינמי רחב';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'שליטה על אופן הצגת תמונות HDR במסכים תומכי HDR.';

  @override
  String get lookAndFeelHdrFullName => 'טווח דינמי מלא';

  @override
  String get lookAndFeelHdrFullDescription =>
      'הצגת תמונות HDR בבהירות ובטווח צבעים מלאים.';

  @override
  String get lookAndFeelHdrStandardName => 'טווח רגיל';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'ממפה תמונות HDR לטווח רגיל ומפחית את בהירות השיא.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'מצב תצוגה בטווח דינמי רחב (HDR)';

  @override
  String get lookAndFeelThemeDark => 'ערכת נושא כהה';

  @override
  String get lookAndFeelThemeDarkLegacy => 'ערכת נושא כהה (מדור קודם)';

  @override
  String get lookAndFeelThemeCoal => 'ערכת נושא פחם';

  @override
  String get lookAndFeelThemeLight => 'ערכת נושא בהירה';

  @override
  String get lookAndFeelThemeSystem => 'ערכת נושא של המערכת';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'סנכרן ערכת נושא בין מכשירים';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'כאשר מופעל, שינויי ערכות נושא יסונכרנו לכל המכשירים שלך. כאשר מושבת, מכשיר זה ישתמש בהגדרת ערכת הנושא שלו.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'ערכת נושא של המערכת משביתה באופן אוטומטי את הסנכרון כדי לעקוב אחר העדפות המערכת שלך במכשיר זה.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'לא הצלחנו לסנכרן את הערכה לחשבונך. נסה שוב.';

  @override
  String get lookAndFeelThemeColorsTitle => 'צבעי ערכת הנושא';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'התאמה אישית של צבעי ערכת הנושא במכשיר זה.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'עריכת $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'סנכרון עם סטודיו העיצוב';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'שימוש בצבעים מסטודיו העיצוב';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'כשהאפשרות מופעלת, שינויי צבעים מסטודיו העיצוב במחשב חלים גם במכשיר זה. כשהיא כבויה, המכשיר הזה שומר על הצבעים שלו.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'שליחת שינויי צבעים לסטודיו העיצוב';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'כשהאפשרות מופעלת, צבעים שתשנה כאן יסונכרנו לסטודיו העיצוב במכשירים האחרים שלך. כשהיא כבויה, סטודיו העיצוב במחשב שומר על הצבעים שלו.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'שינויי צבעים מסטודיו העיצוב במחשב לא יחולו במכשיר זה.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'צבעים עיקריים';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'אם הגדרת טפט לצ\'אט, הצבע הזה לא יוצג.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'איפוס כל הצבעים עבור $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'לאפס את צבעי ערכת הנושא?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'פעולה זו מסירה את הצבעים המותאמים אישית שלך עבור $mode במכשיר זה.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'מותג וכפתורים';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'צ\'אט והודעות';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'סרגלי צד וניווט';

  @override
  String get lookAndFeelThemeColorsGroupText => 'טקסט';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'כותרות';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'סטטוס';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup => 'הטמעות ואזכורים';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'הדגשות והתראות';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'משטחים ופקדים';

  @override
  String get lookAndFeelChatFontScalingTitle => 'קנה מידה של גופן הצ\'אט';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'התאם את גודל הגופן באזור הצ\'אט.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'גודל גופן בצ\'אט';

  @override
  String get lookAndFeelAppZoomTitle => 'רמת זום של האפליקציה';

  @override
  String get lookAndFeelAppZoomDescription => 'התאם את רמת הזום של האפליקציה.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'טפט צ\'אט';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'בחר רקע לצ\'אט. הוא יישאר במכשיר זה.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'הגדרה זו נשארת במכשיר זה';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'טפט הצ\'אט נשמר במכשיר זה בלבד ואינו מסונכרן למכשירים אחרים.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'ברירת מחדל';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'תמונה מותאמת אישית';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'שדה כוכבים';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'צבע $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'מעבר צבעים $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'עמעם טפט';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'לא ניתן להגדיר את התמונה הזו כטפט שלך.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'הודעות';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'בחר כיצד יוצגו ההודעות בערוצי הצ\'אט.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel => 'רווח בין קבוצות הודעות';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'מצב תצוגת הודעות';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'נוח';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'פריסה מרווחת עם הפרדה ויזואלית ברורה בין ההודעות.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'צפוף';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'מציג את מרב ההודעות עם מרווח מינימלי.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'הסתר אווטרים של משתמשים';

  @override
  String get lookAndFeelInterfaceTitle => 'ממשק';

  @override
  String get lookAndFeelInterfaceDescription =>
      'התאמה אישית של רכיבי הממשק וההתנהגויות.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'מחווני הקלדה ברשימת הערוצים';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'בחר כיצד יופיעו מחווני הקלדה ברשימת הערוצים כאשר מישהו מקליד בערוץ.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'חיווי הקלדה + אווטרים';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'הצג חיווי הקלדה עם תמונות פרופיל של משתמשים ברשימת הערוצים';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName => 'רק חיווי הקלדה';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'הצג רק את חיווי ההקלדה ללא אווטארים';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'מוסתר';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'אל תציג חיווי הקלדה ברשימת הערוצים';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'הצג הקלדה בערוץ שנבחר';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'כשהוא מושבת (ברירת מחדל), מחווני הקלדה לא יופיעו בערוץ שאתה צופה בו כרגע.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'כללי';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'רמזי מקלדת';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'קבע אם רמזי קיצורי מקלדת יופיעו בתוך הצעות.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel => 'הסתר רמזי מקלדת בטיפים';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'כאשר מופעל, תגי קיצורי דרך מוסתרים בחלונות קופצים של טיפים.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'סרגל צד של קהילה';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'הגדר כיצד סרגל הצד של הקהילה מציג הודעות ישירות.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קהילות אינן זמינות באופן זמני עקב תקלה בקבל הפלוקס.',
      one: 'קהילה אחת אינה זמינה באופן זמני עקב תקלה בקבל הפלוקס.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable => 'הקהילה אינה זמינה באופן זמני';

  @override
  String get guildUnavailableDescription => 'משהו השתבש. אנחנו עובדים על זה.';

  @override
  String get guildNotFoundTitle => 'זו לא הקהילה שחיפשת.';

  @override
  String get guildNotFoundDescription =>
      'ייתכן שהקהילה שחיפשת נמחקה או שאין לך גישה אליה.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName נגישה כרגע רק לחברי צוות של $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'לא זמין באופן זמני';

  @override
  String get lookAndFeelCollapseDMsLabel => 'כווץ הודעות ישירות לתיקיה';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'כאשר מופעל, הודעות ישירות שלא נקראו בסרגל הצד של השרת מתקפלות לתיקייה בכפתור ה-$productName. לחץ על כפתור ה-$productName כשאתה בדף ההודעות הישירות כדי לפתוח או לקפל את התיקייה.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'פתיחת קהילות בערוץ האחרון שלך';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'הקשה על קהילה מעבירה אותך ישירות לערוץ האחרון שצפית בו שם. החלק ימינה כדי לראות את רשימת הערוצים שלה.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'רשימת ערוצים';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'שליטה על התנהגות מחוון ההודעות שלא נקראו בערוצים מושתקים ברשימות ערוצים.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'הצגת חיווי הודעות שלא נקראו בערוצים מושתקים';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'כאשר מופעל, ערוצים מושתקים יציגו מחוון קריאה שלא נקראה בצד שמאל. אזכורים עדיין יופיעו ללא קשר להגדרה זו.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'פעילים כעת';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'נהל כיצד \"פעיל כעת\" מוצג באפליקציה.';

  @override
  String get lookAndFeelShowActiveNowLabel => 'הצג \"פעיל עכשיו\" במסך הבית';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'הצג \"פעיל עכשיו\" במסך הבית כדי לראות חברים פעילים בשיחות קוליות. תראה תצוגה מקדימה, את ההקשר של הערוץ, מי כבר שם, ודרך מהירה להצטרף.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'מועדפים';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'נהלו את הנראות של המועדפים בכל האפליקציה.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'הפעלת מועדפים';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'כאשר מופעל, תוכל לסמן ערוצים כמועדפים והם יופיעו בקטע המועדפים. כאשר מושבת, כל רכיבי הממשק הקשורים למועדפים (לחצנים, פריטי תפריט) יוסתרו. המועדפים הקיימים שלך יישמרו.';

  @override
  String get favoritesTitle => 'מועדפים';

  @override
  String get favoritesEmptyTitle => 'עדיין אין מועדפים';

  @override
  String get favoritesEmptyDescription =>
      'כוכב ערוצים מכותרת הצ\'אט כדי לשמור אותם כאן.';

  @override
  String get favoritesWelcomeTitle => 'ברוכים הבאים למועדפים';

  @override
  String get favoritesWelcomeDescription =>
      'המרחב האישי שלך לגישה מהירה לערוצים, לצ\'אטים פרטיים ולקבוצות שאתה אוהב. לחץ על הכוכב בכל ערוץ כדי להוסיף אותו לכאן.';

  @override
  String get favoritesWelcomeTip => 'לא בשבילך? כבה את זה מתי שתרצה.';

  @override
  String get favoritesDisableButton => 'השבתת מועדפים';

  @override
  String get favoritesAddedToast => 'נוסף למועדפים';

  @override
  String get favoritesRemovedToast => 'הוסר מהמועדפים';

  @override
  String get favoritesHiddenToast => 'המועדפים הוסתרו';

  @override
  String get favoritesMute => 'השתקת מועדפים';

  @override
  String get favoritesUnmute => 'בטל השתקת מועדפים';

  @override
  String get favoritesHeaderMenu => 'תפריט מועדפים';

  @override
  String get favoritesCreateCategory => 'יצירת קטגוריה';

  @override
  String get favoritesCategoryNameLabel => 'שם הקטגוריה';

  @override
  String get favoritesHideMutedChannels => 'הסתר ערוצים מושתקים';

  @override
  String get favoritesShowMutedChannels => 'הצגת ערוצים מושתקים';

  @override
  String get favoritesSetNickname => 'הגדר כינוי';

  @override
  String get favoritesNicknameLabel => 'כינוי';

  @override
  String get favoritesSaveNickname => 'שמור כינוי';

  @override
  String get favoritesMoveToCategory => 'העברה לקטגוריה';

  @override
  String get favoritesUncategorized => 'ללא קטגוריה';

  @override
  String get favoritesOtherCategory => 'אחר';

  @override
  String get favoritesRemoveFromFavorites => 'הסר מהמועדפים';

  @override
  String get favoritesAddToFavorites => 'הוספה למועדפים';

  @override
  String get favoritesAddToSavedMedia => 'הוספה למדיה השמורה';

  @override
  String get favoritesRemoveFromSavedMedia => 'הסרה מהמדיה השמורה';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'הוספה לקובצי GIF מועדפים לפי כתובת URL בלבד';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'הסרה מקובצי GIF מועדפים לפי כתובת URL בלבד';

  @override
  String get savedMediaAddTitle => 'הוספה למדיה השמורה';

  @override
  String get savedMediaFormNameLabel => 'שם';

  @override
  String get savedMediaFormNameHint => 'המדיה המדהימה שלי';

  @override
  String get savedMediaFormAltTextLabel => 'טקסט חלופי';

  @override
  String get savedMediaFormAltTextHint => 'תאר את המדיה';

  @override
  String get savedMediaFormTagsLabel => 'תגיות';

  @override
  String get savedMediaFormTagsHint => 'מצחיק, תגובה, עבודה';

  @override
  String get savedMediaSaveError => 'לא ניתן לעדכן מדיה שמורה.';

  @override
  String get savedMediaNameRequired => 'נדרש שם.';

  @override
  String get savedMediaEdit => 'עריכה';

  @override
  String get savedMediaEditTitle => 'עריכת מדיה שמורה';

  @override
  String get savedMediaDeleteTitle => 'מחיקת מדיה שמורה';

  @override
  String savedMediaDeleteConfirm(String name) {
    return 'להסיר את \"$name\" מהמדיה השמורה שלך?';
  }

  @override
  String get savedMediaDeleteFailed => 'לא ניתן היה למחוק את המדיה השמורה.';

  @override
  String get savedMediaSearchHint => 'חיפוש מדיה שמורה';

  @override
  String get savedMediaUnavailableTitle => 'המדיה השמורה אינה זמינה';

  @override
  String get savedMediaUnavailableBody => 'נסה שוב בעוד רגע.';

  @override
  String get savedMediaEmptyTitle => 'אין מדיה שמורה';

  @override
  String get savedMediaEmptyBody => 'שמור מדיה מהודעות כדי לראות אותה כאן.';

  @override
  String get savedMediaNoResultsTitle => 'אין תוצאות';

  @override
  String get savedMediaNoResultsBody => 'נסה מונח חיפוש או מסנן אחר.';

  @override
  String get savedMediaFilterAll => 'הכל';

  @override
  String get savedMediaFilterImages => 'תמונות';

  @override
  String get savedMediaFilterVideos => 'סרטונים';

  @override
  String get savedMediaFilterAudio => 'שמע';

  @override
  String get savedMediaFilterGifs => 'קובצי GIF';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'איך נרצה לשמור את ה-GIFים המועדפים שלך?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'אפשר לשמור GIFים שסימנת כאהובים כמועדפים עם כתובת URL בלבד, או להעלות אותם למדיה השמורה שלך. בחר את האפשרות שמתאימה לך. תוכל לשנות זאת בכל עת בהגדרות > מתקדם > מדיה.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'מועדפים בלבד (ברירת מחדל): מסונכרנים בין המכשירים שלך, ללא העלאה, לא נספרים במדיה שמורה. המדיה המקורית עלולה להיעלם אם המארח שלה יסיר אותה.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'מדיה שמורה: הועלתה, ניתנת לתיוג, לחיפוש וקבועה, אך נספרת במגבלת המדיה השמורה שלך.';

  @override
  String get gifFavoriteFirstTimeHint => 'נשאל רק פעם אחת.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly => 'השתמש רק בכתובת URL (מומלץ)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia => 'השתמש במדיה שמורה';

  @override
  String get favoritesHideConfirmTitle => 'הסתרת מועדפים';

  @override
  String get favoritesHideConfirmDescription =>
      'זה יסתיר את כל רכיבי הממשק הקשורים למועדפים, כולל כפתורים ופריטי תפריט. המועדפים הקיימים שלך יישמרו וניתן יהיה להפעיל אותם מחדש בכל עת מתוך הגדרות > מתקדם > מראה.';

  @override
  String get favoritesDirectMessageSubtitle => 'הודעה פרטית';

  @override
  String get messagesMediaDisplayGroupTitle => 'תצוגה';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'שליטה על אופן הצגת הודעות, מדיה ותוכן אחר.';

  @override
  String get messagesMediaMediaGroupTitle => 'מדיה';

  @override
  String get messagesMediaMediaGroupDescription =>
      'התאם אישית העדפות גודל מדיה וכפתורים.';

  @override
  String get messagesMediaInputGroupTitle => 'קלט';

  @override
  String get messagesMediaInputGroupDescription =>
      'התאם אישית את הגדרות קלט ההודעות.';

  @override
  String get messagesMediaSidebarGroupTitle => 'סרגל צד';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'הגדר כיצד יוצג סרגל הצד של הקהילה.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'להסתיר ערוצים מושתקים כברירת מחדל';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'הסתר ערוצים מושתקים בסרגל הצד באופן אוטומטי כשאתה מצטרף לקהילות חדשות';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'להסתיר ערוצים מושתקים כברירת מחדל?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'קהילות חדשות שתצטרף אליהן יסתירו אוטומטית ערוצים מושתקים. האם תרצה להחיל הגדרה זו גם על כל הקהילות הקיימות שלך?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'להפסיק להסתיר ערוצים מושתקים כברירת מחדל?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'ערוצים מושתקים בקהילות חדשות שאליהן תצטרף לא יוסתרו יותר באופן אוטומטי. האם ברצונך להציג ערוצים מושתקים גם בכל הקהילות הקיימות שלך?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'החל על כל הקהילות';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'הצג בכל הקהילות';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'קהילות חדשות בלבד';

  @override
  String get messagesMediaDisplaySectionTitle => 'הצגת מדיה';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'נהל כיצד תמונות, סרטונים ומדיה אחרת מוצגים. כל המדיה עוברת שינוי גודל והמרה. קבצים גדולים במיוחד שלא ניתן לדחוס לתצוגה מקדימה לא יוטמעו ללא קשר להגדרות אלו.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel => 'כשמפורסם כקישורים בצ\'אט';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'כאשר מועלה ישירות ל-$productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'תצוגה מקדימה של קישורים';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'קבע כיצד תצוגמות מקדימות של קישורי אתרים יוצגו בצ\'אט';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'הצג הטמעות ותצוגה מקדימה של קישורי אתרים';

  @override
  String get messagesMediaReactionsSectionTitle => 'ריאקציות';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'הגדר תגובות אימוג\'י להודעות';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'הצגת ריאקציות אימוג\'י בהודעות';

  @override
  String get messagesMediaSpoilersSectionTitle => 'תוכן ספוילר';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'שליטה כיצד תוכן מוסתר מוצג';

  @override
  String get messagesMediaSpoilersRadioLabel => 'הצג תוכן מוסתר';

  @override
  String get messagesMediaSpoilersOnClickName => 'בלחיצה';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'הצג תוכן ספוילר בלחיצה';

  @override
  String get messagesMediaSpoilersIfModeratorName => 'בערוצים שאני מנהל';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'הצג תמיד תוכן מוסתר בערוצים שבהם יש לך הרשאת \"נהל הודעות\"';

  @override
  String get messagesMediaSpoilersAlwaysName => 'תמיד';

  @override
  String get messagesMediaSpoilersAlwaysDescription => 'הצג תמיד תוכן ספוילר';

  @override
  String get messagesMediaSizeSectionTitle => 'העדפות גודל מדיה';

  @override
  String get messagesMediaSizeSectionDescription =>
      'התאם אישית את גודל התצוגה המרבי עבור מדיה מוטמעת ומצורפת. גדלים קטנים יותר משתמשים בפחות שטח מסך, בעוד שגדלים גדולים יותר מציגים יותר פרטים.';

  @override
  String get messagesMediaSizeEmbedLabel => 'מדיה מקישורים (הטמעות)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'קבצים מצורפים שהועלו';

  @override
  String get messagesMediaSizeCompactName => 'קטן (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'גודל מדיה קטן יותר';

  @override
  String get messagesMediaSizeComfortableName => 'נוח (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'גודל מדיה גדול יותר עם יותר פרטים';

  @override
  String get messagesMediaGifsSectionTitle => 'התנהגות GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'קבע כיצד קובצי GIF יוכנסו לצ\'אט';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'שליחה אוטומטית של קובצי GIF עם הבחירה';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'העלאות מצלמה';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'בחר אם לשמור תמונות וסרטונים שצולמו במצלמת האפליקציה במכשיר שלך';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => 'שמור במכשיר';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'השלמה אוטומטית של ביטויים (השלמה אוטומטית באמצעות נקודתיים)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'קבע אילו פריטים יופיעו בהשלמה האוטומטית של ביטויים כשאתה מקליד נקודתיים. התאם אישית אילו הצעות יופיעו כדי להתאים להעדפותיך.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'הצגת אימוג\'י ברירת מחדל בהשלמה אוטומטית של ביטויים';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'הצגת אימוג\'י מותאמים אישית בהשלמה אוטומטית של ביטויים';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'הצגת מדבקות בהשלמה אוטומטית של ביטויים';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'הצגת מדיה שמורה בהשלמה אוטומטית של ביטויים';

  @override
  String get accessibilitySaturationTitle => 'רוויה';

  @override
  String get accessibilityVisualGroupTitle => 'תצוגה';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'הצג תמיד קו תחתון בקישורים';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'הצג טקסט אלטרנטיבי בתמונות';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'הצג טקסט חלופי מתחת לתמונות כאשר הוא זמין.';

  @override
  String get accessibilityDimStrikethroughTextLabel => 'עמעום טקסט עם קו חוצה';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'תצוגה מקדימה של הודעות פרטיות';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'מצב תצוגה מקדימה של הודעות פרטיות';

  @override
  String get accessibilityDmMessagePreviewAllName => 'כל ההודעות';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'הצג תצוגה מקדימה של הודעות בכל הצ\'אטים הפרטיים';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'הודעות פרטיות שלא נקראו בלבד';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'הצג תצוגה מקדימה של הודעות רק בצ\'אטים פרטיים עם הודעות שלא נקראו';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'ללא';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'אל תציג תצוגות מקדימות של הודעות ברשימת ההודעות הפרטיות';

  @override
  String get accessibilityScreenReaderGroupTitle => 'קורא מסך';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'שליטה באופן שבו $productName פועל עם קוראי מסך.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'הכרזה על הודעות חדשות';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'אפשר לקוראי מסך להכריז על הודעות חדשות כשהן מגיעות לערוץ הפתוח. צלילי ההתראות לא יושפעו.';

  @override
  String get accessibilityTtsGroupTitle => 'טקסט לדיבור';

  @override
  String get accessibilityTtsGroupDescription => 'בחר את מהירות הקראת הטקסט.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel => 'מהירות השמעת דיבור';

  @override
  String get accessibilityTtsPlaySampleLabel => 'הפעל דוגמה';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'השתק דוגמה';

  @override
  String get accessibilityPreviewButtonLabel => 'לחצן תצוגה מקדימה';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'כך נראים קישורים: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'משתמש בתצוגה מקדימה';

  @override
  String get accessibilityKeyboardGroupTitle => 'מקלדת';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'הצגת טבעת מיקוד בשדה הטקסט של הצ׳אט';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'מקש Escape יוצא ממצב מקלדת';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'הצגת קיצורי דרך של תפריט ההקשר';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'אישור לפני התחלת שיחות';

  @override
  String get accessibilityAnimationGroupTitle => 'אנימציה';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'תנועה מופחתת מופעלת, ולכן אנימציות תוכן מושהות כברירת מחדל. עדיין ניתן להפעיל כל אחת מהן בחזרה כדי להמשיך את ההפעלה.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => 'הפעלת אימוג\'י מונפשים';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'הפעלה אוטומטית של קובצי GIF';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'הפעלה אוטומטית של קובצי GIF כש-$productName ממוקד';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'מופעל למרות תנועה מופחתת.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'מושהה עקב תנועה מופחתת. הפעל כדי להמשיך להציג אימוג\'י מונפשים.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'מושהה עקב תנועה מופחתת. הפעל כדי להמשיך להציג קובצי GIF.';

  @override
  String get accessibilityStickerAnimationsTitle => 'אנימציות של מדבקות';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'העדפת אנימציית מדבקה';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'הנפש תמיד';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'מדבקות יונפשו תמיד';

  @override
  String get accessibilityStickerAnimateOnInteractionName => 'הנפש באינטראקציה';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'מדבקות יונפשו כשלוחצים עליהן';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'מדבקות יונפשו כשתרחף מעליהן או תקיים איתן אינטראקציה';

  @override
  String get accessibilityStickerNeverAnimateName => 'לעולם אל תנפש';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'מדבקות לעולם לא יונפשו';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'מונפש תמיד למרות תנועה מופחתת.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'הפחתת תנועה מגבילה מדבקות להנפשה בעת אינטראקציה. בחר באפשרות \"הנפש תמיד\" כדי לעקוף.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'ברירת המחדל היא אנימציה בעת אינטראקציה בנייד כדי לשמר את חיי הסוללה.';

  @override
  String get accessibilityMotionGroupTitle => 'תנועה';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'סנכרן את הגדרת הפחתת התנועה עם המערכת';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'השתמש בהעדפת התנועה המופחתת של המערכת במכשיר זה, או התאם אותה אישית למטה.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'הפחתת תנועה';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'השבתת אנימציות ומעברים. נשלט כרגע על ידי הגדרות המערכת שלך.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'השבתת אנימציות ומעברים בכל האפליקציה.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'אימוג\'י, קובצי GIF ומדבקות מונפשים נשארים בשליטתך בלשונית \'אנימציה\'.';

  @override
  String get accessibilityConfirmStartCallTitle => 'להתחיל שיחה?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'האם אתה בטוח שברצונך להתחיל את השיחה הזו?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'התחלת שיחה';

  @override
  String get accessibilityTtsSampleDescription =>
      'האזן לשורת הדוגמה המוקראת במהירות שבחרת.';

  @override
  String get accessibilityTtsSampleText =>
      'דוק, אני מהעתיד. הגעתי לכאן במכונת זמן שאתה המצאת. עכשיו, אני צריך את עזרתך כדי לחזור לשנת 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'סינתזת דיבור אינה זמינה במכשיר זה.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'הפעלת הדיבור נכשלה. יש לנסות שוב, או לבדוק שפלט השמע פועל.';

  @override
  String get ttsSubstitutionUnknownUser => 'משתמש לא ידוע';

  @override
  String get ttsSubstitutionUnknownRole => 'תפקיד לא ידוע';

  @override
  String get ttsSubstitutionUnknownChannel => 'ערוץ לא ידוע';

  @override
  String get ttsSubstitutionCodeBlock => 'בלוק קוד';

  @override
  String get ttsSubstitutionSpoiler => 'ספוילר';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'אימוג\'י $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'קו נטוי $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName אמר/ה: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'בתגובה ל-$replyAuthorName, $authorName אמר/ה: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'שלח/ה מדבקה';

  @override
  String get ttsSentAttachment => 'שלח/ה קובץ מצורף';

  @override
  String ttsSentAttachments(int count) {
    return 'נשלחו $count קבצים מצורפים';
  }

  @override
  String get ttsSentEmbed => 'שלח/ה הטמעה';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author שלח/ה את $summary';
  }

  @override
  String get dmListSentAnAttachment => 'שלח/ה קובץ מצורף';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username הצמיד/ה הודעה לערוץ זה.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username הוסיף/ה את $userName לקבוצה.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username הוסיף/ה מישהו/מישהי לקבוצה.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username עזב/ה את הקבוצה.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username הסיר/ה את $userName מהקבוצה.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username הסיר/ה מישהו/מישהי מהקבוצה.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username שינה/שינתה את שם הערוץ ל-$newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username שינה/שינתה את שם הערוץ.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username שינה/שינתה את אייקון הערוץ.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username התחיל/ה שיחה.';
  }

  @override
  String get systemCallJoinTheCall => 'הצטרף לשיחה';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username התחיל שיחה שנמשכה $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'פספסת שיחה מ-$username שנמשכה $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'פספסת שיחה מ-$username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'כמה שניות';

  @override
  String get systemCallDurationMinute => 'דקה';

  @override
  String get systemCallDurationOneYear => 'שנה אחת';

  @override
  String get systemCallDurationOneMonth => 'חודש אחד';

  @override
  String get systemCallDurationOneWeek => 'שבוע אחד';

  @override
  String get systemCallDurationOneDay => 'יום אחד';

  @override
  String get systemCallDurationOneHour => 'שעה אחת';

  @override
  String systemCallDurationYears(int count) {
    return '$count שנים';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count חודשים';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count שבועות';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count ימים';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count שעות';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count דקות';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'עדכן את $productName כדי להציג את ההודעה הזו.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'אישור חיבור קולי';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'אתה כבר מחובר לערוץ הקולי הזה מ-$count מכשירים אחרים. מה תרצה לעשות?',
      one: 'אתה כבר מחובר לערוץ הקולי הזה ממכשיר אחר. מה תרצה לעשות?',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'עבור למכשיר הזה';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'הצטרף בלבד (השאר חיבורים אחרים)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'אל תעשה כלום, אני לא רוצה להצטרף';

  @override
  String get voiceJoinFailedTitle => 'לא ניתן היה להצטרף לשיחה';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'לא הצלחנו לנתק את המכשירים האחרים שלך. נסה שוב בעוד רגע.';

  @override
  String get voiceChannelJoin => 'הצטרף לערוץ הקולי';

  @override
  String get voiceCallJoin => 'הצטרף לשיחה';

  @override
  String get voiceChannelJoinConnect => 'התחברות לערוץ קולי';

  @override
  String get voiceChannelNoConnectPermission =>
      'אין לך הרשאה להצטרף לערוץ הקולי הזה';

  @override
  String get voiceChannelE2eeEncrypted =>
      'המיקרופון, המצלמה ותוכן שיתוף המסך מוצפנים מקצה לקצה.';

  @override
  String get voiceCallE2eeEncrypted =>
      'המיקרופון, המצלמה ותוכן שיתוף המסך מוצפנים מקצה לקצה.';

  @override
  String get voiceChannelE2eeBroken =>
      'הצפנה מקצה לקצה אינה זמינה מכיוון שמשתתף לא נתמך נמצא בערוץ הקולי הזה.';

  @override
  String get voiceCallE2eeBroken =>
      'הצפנה מקצה לקצה אינה זמינה מכיוון שמשתתף לא נתמך נמצא בשיחה זו.';

  @override
  String get voiceE2eeUpdateRequired =>
      'יש לעדכן את הלקוח הזה לפני הצטרפות לשיחה מוצפנת זו.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'לא הצלחנו להפעיל את המיקרופון שלך. אתה עדיין בשיחה.';

  @override
  String get voiceChannelStatusConnecting => 'מתחבר…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'מכשיר נייד';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'מחשב שולחני';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'הקהילה השתיקה';

  @override
  String get voiceParticipantTooltipMuted => 'מושתק';

  @override
  String get voiceParticipantTooltipCommunityDeafened => 'הקהילה השתיקה';

  @override
  String get voiceParticipantTooltipDeafened => 'השמע מושתק';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'חיבור: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משתתפים',
      one: 'משתתף אחד',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'יציאה';

  @override
  String get voiceControlMute => 'השתק';

  @override
  String get voiceControlUnmute => 'בטל השתקה';

  @override
  String get voiceControlDeafen => 'השתק שמע';

  @override
  String get voiceControlUndeafen => 'בטל השתקת שמע';

  @override
  String get voiceControlVideo => 'וידאו';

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
  String get voiceControlFlipCamera => 'החלף מצלמה';

  @override
  String get voiceControlScreenShare => 'שיתוף מסך';

  @override
  String get voiceScreenShareNotificationText => 'משתף את המסך שלך.';

  @override
  String get voiceControlDisconnect => 'התנתק';

  @override
  String get voiceInChat => 'בצ\'אט קולי';

  @override
  String get voiceConnectionFailed => 'החיבור נכשל';

  @override
  String get voiceConnectionRetry => 'נסה שוב';

  @override
  String get voiceConnectionDismiss => 'סגירה';

  @override
  String get voiceCallControlsSheetLabel => 'פקדי שיחה קולית';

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
  String get voiceConnectionDisconnected => 'מנותק';

  @override
  String voicePingMs(int currentLatency) {
    return 'פינג: ${currentLatency}ms';
  }

  @override
  String get voiceMeasuringLatency => 'מודד השהיה...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'קפוץ אל $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'שנה את גודל סרגל הצד';

  @override
  String get voiceConnectionTitle => 'חיבור קולי';

  @override
  String get voiceConnectionAdvancedStats => 'מתקדם';

  @override
  String get voiceShowCallAvatars => 'הצג אווטרים של שיחה';

  @override
  String get voiceShowConnectionId => 'הצגת מזהה חיבור';

  @override
  String get voiceAudioProcessing => 'עיבוד שמע';

  @override
  String get voiceConnectionSessionSection => 'סשן';

  @override
  String get voiceConnectionDurationLabel => 'משך';

  @override
  String get voiceConnectionParticipantsLabel => 'משתתפים';

  @override
  String get voiceConnectionNetworkSection => 'רשת';

  @override
  String get voiceConnectionPingLabel => 'פינג';

  @override
  String get voiceConnectionJitterLabel => 'ריצוד';

  @override
  String get voiceConnectionSendLabel => 'שליחה';

  @override
  String get voiceConnectionReceiveLabel => 'קבל';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes דקות $seconds שניות';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency אלפיות השנייה';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter אלפיות השנייה';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth קילו-ביט לשנייה';
  }

  @override
  String get userAreaMuteMicrophone => 'השתקת מיקרופון';

  @override
  String get userAreaUnmuteMicrophone => 'בטל השתקת מיקרופון';

  @override
  String get userAreaUserSettings => 'הגדרות משתמש';

  @override
  String get voiceParticipantMenuViewProfile => 'הצגת פרופיל';

  @override
  String get voiceParticipantMenuReport => 'דיווח';

  @override
  String get voiceParticipantMenuFocus => 'התמקד באדם זה';

  @override
  String get voiceParticipantMenuUnfocus => 'הסר מיקוד';

  @override
  String get voiceParticipantMenuCommunityMute => 'השתקת מיקרופון בקהילה';

  @override
  String get voiceParticipantMenuCommunityDeafen => 'השתקת שמע בקהילה';

  @override
  String get voiceParticipantMenuUserVolume => 'עוצמת שמע של משתמש';

  @override
  String get voiceParticipantMenuStreamVolume => 'עוצמת שידור';

  @override
  String get voiceParticipantMenuStopStreaming => 'הפסק שידור';

  @override
  String get voiceControlChat => 'צ\'אט';

  @override
  String get voiceCallViewModeLabel => 'תצוגה';

  @override
  String get voiceCallViewModeGrid => 'תצוגת רשת';

  @override
  String get voiceCallViewModeFocus => 'פוקוס';

  @override
  String get voicePanelSettingsSectionTitle => 'הגדרות קול';

  @override
  String get voicePanelUseEarpieceLabel => 'השתמש בשפופרת';

  @override
  String get voiceOutputRouteSpeaker => 'רמקול';

  @override
  String get voiceOutputRouteEarpiece => 'שפופרת';

  @override
  String get voiceOutputRouteHeadset => 'אוזניות';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'שינוי פלט שמע';

  @override
  String get voicePanelOnlyShowVideosLabel => 'הצג רק סרטונים';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'הצג רק משתתפים שמצלמתם פועלת.';

  @override
  String get voicePanelShowOwnCameraLabel => 'הצגת המצלמה שלי';

  @override
  String get voicePrioritizeSpeakersLabel => 'תעדוף דוברים';

  @override
  String get voiceTextChatShow => 'הצגת צ\'אט';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות שלא נקראו',
      one: '$count הודעה שלא נקראה',
    );
    return 'הצג צ\'אט עם $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired => 'נדרשת הרשאת מצלמה עבור וידאו.';

  @override
  String get voiceMicPermissionRequired =>
      'אפשר גישה למיקרופון כדי לבטל את ההשתקה בשיחה הזו.';

  @override
  String get voiceErrorScreenShareToggle =>
      'לא ניתן היה להתחיל שיתוף מסך. נסה שוב.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'ההרשאה לשיתוף מסך נדחתה.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'שיתוף מסך אינו זמין במכשיר זה.';

  @override
  String get voiceWatchStream => 'צפה בשידור';

  @override
  String get voiceStopWatching => 'הפסק צפייה';

  @override
  String get voiceStopWatchingCurrentStreamTooltip => 'הפסק לצפות בזרם הנוכחי';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'מסך מלא';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'יציאה ממסך מלא';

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
    return 'זום $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'אתה משדר';

  @override
  String get voiceOwnScreenShareSubtitle => 'השידור שלך בשידור חי למשתתפים.';

  @override
  String get voiceBlockedParticipantVideoHidden => 'וידאו ממישהו שחסמת';

  @override
  String get voiceLiveBadge => 'בשידור חי';

  @override
  String get dmVoiceViewCall => 'הצגת שיחה';

  @override
  String get dmVoiceCallFullScreen => 'מסך מלא';

  @override
  String get dmVoiceCallFullScreenTooltip => 'פתח שיחה במסך מלא';

  @override
  String get dmVoiceStripStatusConnecting => 'מתחבר…';

  @override
  String get dmVoiceStripStatusInCall => 'בשיחה';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'שיחה קולית';

  @override
  String get dmVoiceCallBarConnecting => 'מתחבר…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'שיחת ישירה';

  @override
  String get dmVoiceCallBarGroupPrimary => 'שיחת קבוצה';

  @override
  String get dmVoiceCallBarIssueFallback => 'בעיית קול';

  @override
  String get dmVoiceFullscreenTitle => 'קולי';

  @override
  String get voiceCallBarGuildConnectedFallback => 'מחובר לשיחה קולית';

  @override
  String get notificationsPageTitle => 'התראות';

  @override
  String get notificationsFilterUnreads => 'הודעות שלא נקראו';

  @override
  String get notificationsFilterMentions => 'אזכורים';

  @override
  String get notificationsBookmarksTooltip => 'סימניות';

  @override
  String get notificationsMentionFilterTooltip => 'סינון אזכורים';

  @override
  String get notificationsMentionFiltersTitle => 'סינוני התראות';

  @override
  String get notificationsMentionIncludeEveryone =>
      'כלול אזכורי @everyone ו-@here';

  @override
  String get notificationsMentionIncludeRoles => 'כלול אזכורי תפקידים';

  @override
  String get notificationsMentionIncludeGuilds => 'כלול אזכורים מכל הקהילות';

  @override
  String get notificationsNoUnreadTitle => 'אין הודעות שלא נקראו';

  @override
  String get notificationsNoUnreadBody => 'הכול מעודכן.';

  @override
  String get notificationsNoMentionsTitle => 'אין אזכורים אחרונים';

  @override
  String get notificationsNoMentionsBody =>
      'כל ה-@אזכורים שלך יופיעו כאן למשך 7 ימים.';

  @override
  String get notificationsMentionsEndTitle => 'הגעת לסוף';

  @override
  String get notificationsMentionsEndBody =>
      'ראית את כל ההזכרות האחרונות שלך. אל דאגה, עוד יופיעו כאן בקרוב.';

  @override
  String get notificationsJump => 'קפיצה';

  @override
  String get notificationsRemoveMentionTooltip => 'הסר אזכור';

  @override
  String get notificationsViewAllUnread => 'הצג את כל ההודעות שלא נקראו';

  @override
  String get notificationsMarkAsRead => 'סמן כנקרא';

  @override
  String get notificationsExpand => 'הרחבה';

  @override
  String get notificationsCollapse => 'כיווץ';

  @override
  String get notificationsMessageUnavailable => 'הודעה זו לא נטענה.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author הזכיר/ה אותך ב-$place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author השיב/ה לך ב-$place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author הזכיר/ה אותך:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author השיב/ה לך:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'שליחת תשובה';

  @override
  String get notificationsRecentActivity => 'פעילות אחרונה';

  @override
  String get notificationsRemoveNotification => 'הסרת ההתראה';

  @override
  String characterCounterRemaining(int remaining) {
    return 'נותרו $remaining תווים';
  }

  @override
  String get characterCounterTooLong => 'ההודעה ארוכה מדי';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'הודעות יכולות להכיל עד $maxLengthString תווים. קצר את ההודעה הזו כדי לשלוח אותה.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining תווים נותרו. קבלו את $productName כדי לכתוב עד $premiumMaxLength תווים.';
  }

  @override
  String get chatMessageFailedToSend => 'הודעה נכשלה בשליחה';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'הודעה נכשלה בשליחה. הקש לאפשרויות.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'ההודעה שלך לא נמסרה. בדרך כלל זה קורה מכיוון שאתה לא חולק קהילה עם הנמען או שהנמען מקבל הודעות ישירות רק מחברים. ייתכן שתצטרך גם להתאים את הגדרות הפרטיות שלך להודעות ישירות ב- $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'ההודעה שלך לא נשלחה. עליך לתבוע את החשבון שלך כדי לשלוח הודעות פרטיות.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'ההודעה שלך לא נשלחה. עליך לתבוע את החשבון שלך כדי לשלוח הודעות.';

  @override
  String get chatSendFailureContentBlocked =>
      'ההודעה שלך לא נמסרה כי היא סומנה על ידי מערכות הבטיחות שלנו. אם לדעתך זו טעות, אנא פנה לתמיכה.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'ההודעה שלך לא נמסרה כי היא סומנה על ידי מערכות הבטיחות שלנו. אם לדעתך זו טעות, אנא פנה למנהלי המערכת של המופע הזה.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'ההודעה שלך לא נמסרה מכיוון שהיא מכילה אימוג\'י או מדבקות בוגרים שאסורים בהקשר זה.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'רק אתה יכול לראות את ההודעה הזו.';

  @override
  String get chatClientSystemDismiss => 'סגירה';

  @override
  String get privacyDashboardCommunicationSection => 'תקשורת';

  @override
  String get privacyDashboardProfilePrivacySection => 'פרטיות הפרופיל';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'חברים והודעות פרטיות';

  @override
  String get privacyDashboardActivitySharingSection => 'שיתוף פעילות';

  @override
  String get privacyDashboardSensitiveContentSection => 'תוכן רגיש';

  @override
  String get privacyDashboardDataExportSection => 'ייצוא נתונים';

  @override
  String get privacyDashboardDataDeletionSection => 'מחיקת נתונים';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'מי יכול לראות את הפרופיל המלא שלך';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'חברים וכל הקהילות';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'הפרופיל המלא שלך גלוי לחברים ולכל מי שבקהילות שלך';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'חברים וקהילות קטנות בלבד';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'הפרופיל המלא שלך גלוי לחברים ולחברי קהילות עם 200 חברים או פחות';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'חברים בלבד';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'הפרופיל המלא שלך גלוי רק לחברים שלך';

  @override
  String get privacyDashboardFriendRequestsTitle => 'בקשות חברות';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'כולם';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => 'חברים של חברים';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers => 'חברי קהילה';

  @override
  String get privacyDashboardDirectMessagesTitle => 'הודעות פרטיות';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'אפשר הודעות פרטיות מחברי קהילה';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'אפשר הודעות פרטיות מבוטים קהילתיים';

  @override
  String get privacyDashboardIncomingCallsTitle => 'שיחות נכנסות';

  @override
  String get privacyDashboardAllowedCallers => 'מתקשרים מורשים';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'חסימת כל השיחות הנכנסות';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'אפשר לחברים בלבד להתקשר אליך (מומלץ)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'אפשר לחברים ולקבוצות נוספות שתבחרו';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'אפשר לכל אחד להתקשר אליך, גם זרים';

  @override
  String get privacyDashboardAdditionalGroups => 'קבוצות נוספות';

  @override
  String get privacyDashboardRingBehavior => 'התנהגות צלצול';

  @override
  String get privacyDashboardSilentCalls => 'שיחות שקטות מכולם';

  @override
  String get privacyDashboardGroupDmTitle =>
      'מי יכול להוסיף אותך לצ\'אטים קבוצתיים';

  @override
  String get privacyDashboardAllowedInvites => 'הזמנות מותרות';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'אל תאפשר לאף אחד להוסיף אותך לקבוצות צ\'אט בלי לשאול';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'אפשר לחברים בלבד להוסיף אותך ללא אישור (מומלץ)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'אפשר לחברים ולקבוצות נוספות להוסיף אותך';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'אפשר לכל אחד להוסיף אותך לקבוצות צ\'אט בלי לבקש';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'פעילות קולית ב\'פעיל עכשיו\'';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'שתף את פעילותך הקולית עם חברים';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'לשתף פעילות קולית עם כל החברים?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'להפסיק לשתף פעילות קולית עם כל החברים?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'אתה עומד להתחיל לשתף את פעילותך הקולית עם כל החברים שלך, כולל חברים עתידיים. פעולה זו שולחת עדכון לכולם וניתן לשנות אותה שוב רק בעוד 24 שעות.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'אתה עומד להפסיק לשתף את פעילותך הקולית עם כל החברים שלך, כולל חברים עתידיים. פעולה זו שולחת עדכון לכולם וניתן לשנות אותה שוב רק בעוד 24 שעות.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'כן, שתף עם כל החברים';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm => 'כן, הפסק לשתף';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'זמין שוב בעוד $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'שיתוף הפעילות הקולית עודכן';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'לא ניתן היה לעדכן את שיתוף הפעילות הקולית כעת';

  @override
  String get privacyDashboardDataExportDesc =>
      'אפשר ליצור ארכיון להורדה של נתוני החשבון שלך, כולל הודעות וכתובות URL של קבצים מצורפים. רוב האנשים רוצים הכל, אבל אפשר לצמצם את ההיקף למטה.';

  @override
  String get privacyDashboardExportMyData => 'ייצוא הנתונים שלי';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'הסר לצמיתות הודעות ששלחת בצ\'אטים פרטיים, צ\'אטים קבוצתיים וקהילות. הפעולה תתבצע ברקע, ותקבל הודעה פרטית כשתסתיים.';

  @override
  String get privacyDashboardDeleteMyMessages => 'מחיקת ההודעות שלי';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'לאפשר הודעות פרטיות מחברי קהילה?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'לחסום הודעות פרטיות מחברי קהילה?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'לאפשר לבוטים לשלוח לך הודעות פרטיות?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'לחסום בוטים מלשלוח לך הודעות פרטיות?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'האם ברצונך לאפשר גם הודעות פרטיות מחברים בקהילות הקיימות שלך?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'האם ברצונך לחסום גם הודעות פרטיות מחברים בקהילות הקיימות שלך?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'האם ברצונך לאפשר גם לבוטים מהקהילות הקיימות שלך לשלוח לך הודעות פרטיות?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'האם ברצונך לחסום בוטים גם מהקהילות הקיימות שלך?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'אפשר גם לשנות את ההגדרה הזו לפי קהילה על ידי לחיצה ארוכה על שם הקהילה ובחירה ב\"הגדרות פרטיות\".';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'אפשר לכל הקהילות';

  @override
  String get privacyDashboardDmConfirmBlockAll => 'חסימה בכל הקהילות';

  @override
  String get privacyDashboardDmConfirmSkip => 'דלג על שלב זה';

  @override
  String get privacyDashboardDataRequestGoBack => 'חזרה';

  @override
  String get privacyDashboardDataRequestExportTitle => 'ייצוא הנתונים שלי';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'מחיקת ההודעות שלי';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'נעבד זאת בהקדם האפשרי. תקבל אימייל כשהארכיון שלך יהיה מוכן.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'נעבד זאת בהקדם האפשרי. תקבל מאיתנו הודעה פרטית כשזה יסתיים.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'מה לכלול';

  @override
  String get privacyDashboardDataRequestExportEverything => 'הכל';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'ייצא את כל ההודעות ששלחת אי פעם, בתוספת כל הגדרות החשבון, החברויות והמטא-נתונים שלך.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'בחירה מותאמת אישית';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'בחר אילו סוגי שיחות, קהילות וחלון זמן לכלול בארכיון.';

  @override
  String get privacyDashboardDataRequestDeleteSelected => 'בחר מה לכלול';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'בחר אילו סוגי שיחות לנקות.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'רק מקומות שכבר אין לי גישה אליהם';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'מחיקת הודעות רק מקהילות וצ\'אטים קבוצתיים שעזבת או שהוסרת מהם.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'אילו שיחות';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'הפעל או כבה את סוגי השיחות שברצונך לכלול.';

  @override
  String get privacyDashboardDataRequestKindDms => 'הודעות פרטיות פתוחות';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'הודעות פרטיות סגורות';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'צ\'אטים קבוצתיים';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'קהילות';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'אילו קהילות';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'סינון קהילות';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'כלול הכל מלבד הנבחרים';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'רק הנבחרות';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'אינך חבר באף קהילה כרגע.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'טווח זמן';

  @override
  String get privacyDashboardDataRequestDateMode => 'טווח זמן';

  @override
  String get privacyDashboardDataRequestAllTime => 'כל הזמנים';

  @override
  String get privacyDashboardDataRequestCustomRange => 'טווח מותאם אישית';

  @override
  String get privacyDashboardDataRequestStartDate => 'תאריך התחלה';

  @override
  String get privacyDashboardDataRequestEndDate => 'תאריך סיום';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'אפשר להשאיר כל אחד מהשדות ריק כדי שאותו קצה של הטווח יישאר ללא הגבלה.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'יש לבחור לפחות סוג אחד של שיחות שייכלל.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'תאריך ההתחלה חייב להיות מוקדם יותר מתאריך הסיום.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'בדיקה ואישור';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'ניצור ארכיון להורדה של כל ההודעות ששלחת אי פעם ונשלח לך אימייל כשהוא יהיה מוכן. קישור ההורדה באימייל יפוג לאחר 7 ימים.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'ניצור ארכיון להורדה שתואם את המסננים שבהמשך ונשלח לך אימייל כשהוא יהיה מוכן. קישור ההורדה באימייל יפוג לאחר 7 ימים.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'מחיקה לצמיתות של ההודעות התואמות למסננים הבאים. לא ניתן לבטל פעולה זו.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'לא ניתן לשחזר את הנתונים לאחר שהתהליך יתחיל. נשלח לך הודעה פרטית כשהוא יסתיים.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'בקשת ייצוא';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'מחיקת הודעות';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'היקף';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'שיחות';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'קהילות';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'טווח זמן';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'ללא';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'מ-$start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'עד $end';
  }

  @override
  String privacyDashboardDataRequestSummaryBetween(String start, String end) {
    return '$start – $end';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildExclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קהילות',
      one: '$count קהילה',
    );
    return 'הכול למעט $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קהילות',
      one: '$count קהילה',
    );
    return 'רק $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'הודעות פרטיות פתוחות';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'הודעות פרטיות סגורות';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'הודעות פרטיות (פתוחות וסגורות)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'צ\'אטים קבוצתיים';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded => 'קהילות';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours שעות',
      one: '$hours שעה',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes דקות',
      one: '$minutes דקה',
    );
    return '$_temp0 ו-$_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours שעות',
      one: '$hours שעה',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes דקות',
      one: '$minutes דקה',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds שניות',
      one: '$seconds שנייה',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed => 'שגיאה בטעינת הגדרות הפרטיות';

  @override
  String get privacyDashboardRetry => 'נסה שוב';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'נכשל שמירת הגדרות תוכן רגיש.';

  @override
  String get privacyDashboardDataRequestFailed => 'הבקשה נכשלה.';

  @override
  String get chatMessageDeleteFailed => 'מחיקת הודעה נכשלה';

  @override
  String get chatMessageAddReaction => 'הוספת ריאקציה';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'הקש פעמיים על הודעה כדי';

  @override
  String get doubleTapEditHint => 'הקש פעמיים על הודעה שלך כדי לערוך אותה';

  @override
  String get doubleTapReactionEdit => 'עריכה';

  @override
  String get doubleTapReactionEditTitle => 'עריכת ברירת מחדל';

  @override
  String get doubleTapReactionEditSubtitle => 'בחר אימוג\'י להקשה כפולה';

  @override
  String get messagesMediaGesturesSectionTitle => 'מחוות';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'הגדרת הקשה כפולה והחלקה על הודעות.';

  @override
  String get messagesMediaGesturesReactionLabel => 'אימוג\'י לריאקציה';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'משמש כשהקשה כפולה מוגדרת להוספת ריאקציה.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel => 'פעולת הקשה כפולה';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'הוספת ריאקציה';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'מוסיף את אימוג\'י ברירת המחדל של ההקשה הכפולה כריאקציה.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'עריכת הודעה';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'פותח את העורך בהודעות ששלחת. הודעות אחרות לא מושפעות.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'כלום';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'הקשה כפולה מושבתת.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel => 'החלקה מימין לשמאל';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName => 'החלקה לתשובה';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'החלק הודעה כדי להשיב לה, והחזק כדי לערוך הודעות שלך.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'הצגת פרטי הערוץ';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'החלק הודעה או הקש על כותרת הערוץ כדי לפתוח את פרטי הערוץ בחלונית צד.';

  @override
  String get chatMessageEdit => 'עריכת הודעה';

  @override
  String get chatMessageReply => 'השב';

  @override
  String get notificationReplyPlaceholder => 'הודעה';

  @override
  String get notificationReplyFailed => 'לא ניתן היה לשלוח את התשובה';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'הודעות';

  @override
  String get notificationChannelDirectMessages => 'הודעות ישירות';

  @override
  String get notificationChannelForumPosts => 'פוסטים חדשים בפורום';

  @override
  String get notificationChannelMessagesSilent => 'הודעות ללא צליל';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'הודעות ישירות ללא צליל';

  @override
  String get notificationChannelDescription => 'הודעות והתראות';

  @override
  String get notificationNewMessageFallback => 'הודעה חדשה';

  @override
  String get notificationLocalUserName => 'אני';

  @override
  String get notificationGroupDmTitle => 'הודעה קבוצתית';

  @override
  String get notificationUnknownSender => 'לא ידוע';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Attachment: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker: $name';
  }

  @override
  String get chatMessageForward => 'העברה';

  @override
  String get forwardMessageTitle => 'העברת הודעה';

  @override
  String get forwardSearchHint => 'חיפוש ערוצים או צ\'אטים פרטיים';

  @override
  String get forwardDirectMessagesSection => 'הודעות פרטיות';

  @override
  String get forwardCommentHint => 'הוסף הערה (אופציונלי)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'שלח ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'לא נמצאו ערוצים';

  @override
  String get forwardSuccessToast => 'ההודעה הועברה';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'הערות אינן זמינות מכיוון שערוץ נבחר מפעיל מצב איטי.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'ממתין שתוקף מצב איטי באחד או יותר מהערוצים שנבחרו יפוג.';

  @override
  String get slowmodeRateLimitedTitle => 'מצב איטי פעיל';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'מצב איטי מופעל – המתן $duration לפני שליחת הודעה נוספת.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'העלאה ישירה מושבתת במצב איטי.';

  @override
  String get shareMediaTitle => 'שתף אל';

  @override
  String get shareMediaMessageHint => 'הוסף הודעה אופציונלית…';

  @override
  String get shareMediaSendButton => 'שליחה';

  @override
  String get shareMediaSuccessToast => 'מדיה שותפה';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'שותף ל-$count יעדים';
  }

  @override
  String get shareMediaFailedToast => 'נכשל שיתוף המדיה';

  @override
  String get forwardDestinationNoSendPermission =>
      'אינך יכול לשלוח הודעות לכאן';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'אי אפשר להטמיע קישורים כאן';

  @override
  String get forwardDestinationNoAttachPermission => 'לא ניתן לצרף קבצים לכאן';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'שליחת הודעות מושבתת בקהילה זו';

  @override
  String get forwardDestinationTimedOut => 'אתה בהשעיה בקהילה זו';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'השהיה - המתן $remaining';
  }

  @override
  String get chatMessageCopyText => 'העתקת הודעה';

  @override
  String get chatMessageCopyEmbedText => 'העתק טקסט הטמעה';

  @override
  String get chatMessageTranslate => 'תרגום';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'מתורגם מ- $language';
  }

  @override
  String get chatMessageSeeOriginal => 'הצג מקורי';

  @override
  String get chatMessageSeeTranslation => 'הצג תרגום';

  @override
  String get chatMessageTranslating => 'מתרגם…';

  @override
  String get chatMessageTranslateFailed => 'לא ניתן היה לתרגם הודעה זו.';

  @override
  String get chatMessageTranslateUnavailable => 'התרגום אינו זמין במכשיר זה.';

  @override
  String get chatMessageSpeak => 'הקראת ההודעה';

  @override
  String get chatMessageStopSpeaking => 'הפסקת ההשמעה';

  @override
  String get chatMessagePin => 'הצמד הודעה';

  @override
  String get chatMessageUnpin => 'בטל הצמדת הודעה';

  @override
  String get chatMessageUnpinIt => 'הסר את ההצמדה';

  @override
  String get chatMessageBookmark => 'סימון הודעה';

  @override
  String get chatMessageRemoveBookmark => 'הסר סימנייה';

  @override
  String get chatMessageMarkAsUnread => 'סמן כלא נקרא';

  @override
  String get chatMessageCopyMessageLink => 'העתקת קישור להודעה';

  @override
  String get chatMessageOpenLink => 'פתח קישור';

  @override
  String get chatMessageCopyLink => 'העתקת קישור';

  @override
  String get chatMessageCopyMessageId => 'העתקת מזהה הודעה';

  @override
  String get chatMessageViewReactions => 'הצגת ריאקציות';

  @override
  String get chatMessageRemoveAllReactions => 'הסר את כל הריאקציות';

  @override
  String get chatMessageDebug => 'ניפוי באגים בהודעה';

  @override
  String get messageAlertNote => 'הערה';

  @override
  String get messageAlertTip => 'טיפ';

  @override
  String get messageAlertImportant => 'חשוב';

  @override
  String get messageAlertWarning => 'אזהרה';

  @override
  String get messageAlertCaution => 'זהירות';

  @override
  String get chatMessageDebugSheetTitle => 'ניפוי באגים בהודעה';

  @override
  String get chatMessageDebugCopyJson => 'העתק JSON';

  @override
  String get chatMessageDebugJsonCopiedToast => 'ה-JSON של ההודעה הועתק ללוח';

  @override
  String get chatReactionsSheetTitle => 'ריאקציות';

  @override
  String get chatReactionsSheetEmpty => 'אף אחד עדיין לא הגיב עם זה.';

  @override
  String get chatReactionAddFailed => 'נכשל הוספת תגובה';

  @override
  String get chatReactionRemoveFailed => 'הסרת התגובה נכשלה';

  @override
  String get chatMessageReport => 'דיווח על הודעה';

  @override
  String get reportFlowTitleMessage => 'דיווח על הודעה';

  @override
  String get reportFlowTitleUserProfile => 'דיווח על פרופיל';

  @override
  String get reportFlowTitleCommunity => 'דיווח על קהילה';

  @override
  String get reportFlowSummaryTitle => 'בדוק את הדיווח שלך';

  @override
  String get reportFlowSummarySubtitle => 'ודא שהכול נראה תקין לפני השליחה.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'דווח רק על מה שאתה מאמין בכנות שמפר את הכללים. שימוש לרעה בדיווחים נוגד את $guidelines שלנו.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'הנחיות הקהילה';

  @override
  String get reportFlowDisclaimerNoLink =>
      'דווח רק על מה שאתה מאמין בכנות שמפר את הכללים, ובבקשה אל תשלח את אותו הדיווח פעמיים.';

  @override
  String get reportFlowSelectedMessage => 'ההודעה שאתה מדווח עליה';

  @override
  String get reportFlowSelectedPerson => 'האדם שאתה מדווח עליו';

  @override
  String get reportFlowSelectedCommunity => 'הקהילה שאתה מדווח עליה';

  @override
  String get reportFlowReportCategory => 'התשובות שלך';

  @override
  String get reportFlowSubmit => 'שליחת דיווח';

  @override
  String get reportFlowBack => 'חזרה';

  @override
  String get reportFlowNext => 'הבא';

  @override
  String get reportFlowDone => 'בוצע';

  @override
  String get reportFlowThankYouTitle => 'הדיווח נשלח';

  @override
  String get reportFlowThankYouNoReportTitle => 'תודה שהעלית את זה';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'צוות הבטיחות של $productName יבדוק את הדיווח שלך. לא נחשוף שהדיווח הגיע ממך.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'המנהלים של המופע הזה יבדקו את הדיווח שלך. לא נחשוף שהדיווח הגיע ממך.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'תודה שסיפרת לנו. זה לא מפר את הכללים שלנו כשלעצמו, ולכן לא שלחנו דיווח. אם זה מכוון כלפי מישהו או כולל כינויי גנאי, דווח על כך שוב ובחר \"תוכן פוגעני או מזיק\".';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'תודה שסיפרת לנו. זה לא מפר את הכללים שלנו כשלעצמו, ולכן לא שלחנו דיווח.';

  @override
  String get reportFlowMoreYouCanDo => 'האפשרויות שלך';

  @override
  String reportFlowBlockName(String name) {
    return 'חסימת $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'מסתיר את ההודעות שלהם ומונע מהם לשלוח לך הודעות';

  @override
  String get reportFlowBlockButton => 'חסימה';

  @override
  String get reportFlowBlockedButton => 'חסום';

  @override
  String get reportFlowUrgentBanner =>
      'אם מישהו נמצא בסכנה מיידית, פנה תחילה לשירותי החירום המקומיים.';

  @override
  String get reportFlowLoadFailed => 'לא ניתן היה לטעון את טופס הדיווח.';

  @override
  String get reportFlowTryAgain => 'נסה שוב';

  @override
  String get reportFlowOutdated => 'טופס הדיווח השתנה. אנא התחל מחדש.';

  @override
  String get reportFlowAlreadyReported => 'כבר דיווחת על ההודעה הזו.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'כבר דיווחת על הפרופיל הזה היום.';

  @override
  String get reportFlowAlreadyReportedCommunity => 'כבר דיווחת על הקהילה הזו.';

  @override
  String get reportFlowRateLimited =>
      'אתה שולח דיווחים מהר מדי. נסה שוב מאוחר יותר.';

  @override
  String get reportFlowSubmitFailed => 'הדיווח שלך לא נשלח. נסה שוב.';

  @override
  String get reportFlowAccountSetupRequired =>
      'כדי לשלוח דיווחים, תבע את החשבון שלך ואמת את כתובת האימייל שלך.';

  @override
  String get chatMessageSuppressEmbeds => 'הסתר תצוגות מקדימות';

  @override
  String get chatMessageUnsuppressEmbeds => 'הצג תצוגות מקדימות';

  @override
  String get chatMessageDelete => 'מחיקת הודעה';

  @override
  String get chatMessageDeleteConfirmTitle => 'מחיקת הודעה';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'האם אתה בטוח שברצונך למחוק הודעה זו?';

  @override
  String get chatMessageDeleteAttachment => 'מחיקת קובץ מצורף';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'האם אתה בטוח שברצונך למחוק את הקובץ המצורף הזה?';

  @override
  String get chatMessageEditAttachmentAltText => 'עריכת טקסט אלטרנטיבי';

  @override
  String get chatMessageMore => 'עוד';

  @override
  String get chatEditingMessage => 'עריכת הודעה';

  @override
  String get chatReplyOriginalDeleted => 'ההודעה המקורית נמחקה';

  @override
  String get chatReplyOriginalFailedToLoad => 'ההודעה המקורית לא נטענה';

  @override
  String get chatReplyAttachedMedia => 'ההודעה כוללת מדיה מצורפת';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות חסומות',
      one: 'הודעה חסומה אחת',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות ספאם פוטנציאליות',
      one: 'הודעה אחת של ספאם פוטנציאלי',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'התגובה מוסתרת כי הכותב המקורי חסום.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'התגובה מוסתרת כי הכותב המקורי סומן כשולח ספאם.';

  @override
  String get devMarkAsSpamLocally => 'סמן כספאם באופן מקומי';

  @override
  String get devIgnoreSpamFlag => 'התעלם מסימון ספאם';

  @override
  String get chatMessagesLoadError => 'לא ניתן היה לטעון הודעות.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'טעינת ההודעות נכשלה';

  @override
  String get chatReplyMentionOverrideTitle => 'לעקוף את העדפת האזכור?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname מעדיף/ה לקבל אזכור בתגובות. לשלוח בלי האזכור בכל זאת?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname מעדיף/ה תגובות בלי אזכור. לשלוח עם האזכור בכל זאת?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'התעלם מההעדפה';

  @override
  String get chatReplyMentionDisableTooltip =>
      'יש ללחוץ כדי לבטל תיוג של המשתמש שאליו משיבים.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'יש ללחוץ כדי לאפשר תיוג של המשתמש שאליו משיבים.';

  @override
  String get chatReplyMentionAccessibilityLabel => 'הזכר את המשתמש שהגיב';

  @override
  String get chatReplyMentionOn => 'מופעל';

  @override
  String get chatReplyMentionOff => 'כבוי';

  @override
  String chatReplyingTo(String authorName) {
    return 'בתגובה ל-$authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'הועבר מ-$source';
  }

  @override
  String get chatForwardedLabel => 'הועבר';

  @override
  String get chatForwardedFromLabel => 'הועבר מ־';

  @override
  String get chatReplyCancel => 'ביטול תגובה';

  @override
  String get chatEditMessageHint => 'עריכת הודעה';

  @override
  String get chatEditNoChanges => 'אין שינויים לשמירה';

  @override
  String get chatEditFailed => 'ההודעה שלך לא עודכנה';

  @override
  String get chatEditFailedEditAgain => 'עריכה מחדש';

  @override
  String get chatChannelNotReady =>
      'הערוץ הזה עדיין לא מוכן. נסה שוב בעוד רגע.';

  @override
  String get chatMessageEdited => '(נערך)';

  @override
  String get chatMessageSilent => 'זו הייתה הודעת @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'היום ב־$time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'אתמול ב־$time';
  }

  @override
  String get mediaViewerImagePreview => 'תצוגה מקדימה של תמונה';

  @override
  String get mediaViewerClose => 'סגור את מציג המדיה';

  @override
  String get mediaViewerOpenInBrowser => 'פתיחה בדפדפן';

  @override
  String get mediaViewerOptions => 'אפשרויות מדיה';

  @override
  String get mediaViewerCopyLink => 'העתקת קישור';

  @override
  String get mediaViewerForward => 'העברה';

  @override
  String get mediaViewerZoomIn => 'התקרבות';

  @override
  String get mediaViewerZoomOut => 'התרחקות';

  @override
  String get mediaViewerPreviousAttachment => 'קובץ מצורף קודם';

  @override
  String get mediaViewerNextAttachment => 'הקובץ המצורף הבא';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'קובץ מצורף $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'סגירה';

  @override
  String get videoPlayerPlay => 'הפעל';

  @override
  String get videoPlayerPause => 'השהה';

  @override
  String get videoPlayerVolume => 'עוצמת קול';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'מהירות הפעלה ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'מסך מלא';

  @override
  String get chatAttachmentVideoToggleControls => 'הצג/הסתר פקדי וידאו';

  @override
  String get chatAttachmentVideoMute => 'השתק וידאו';

  @override
  String get chatAttachmentVideoUnmute => 'השתק וידאו';

  @override
  String get chatAttachmentVideoPlay => 'הפעל סרטון';

  @override
  String get chatAttachmentVideoPause => 'השהה סרטון';

  @override
  String get chatAttachmentVideoProgress => 'התקדמות הסרטון';

  @override
  String get chatVideoPlaybackFailed => 'לא ניתן להפעיל את הסרטון הזה.';

  @override
  String get chatImageCouldNotLoad => 'לא ניתן לטעון תמונה זו.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'שליחת התראה למשתמשים עם תפקיד זה שיש להם הרשאה לצפות בערוץ זה.';

  @override
  String get composerAutocompleteSuggestions => 'הצעות';

  @override
  String get composerAutocompleteCommandsHeading => 'פקודות';

  @override
  String get composerAutocompleteChoicesHeading => 'אפשרויות';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'ארגומנטים אופציונליים';

  @override
  String get composerAutocompleteMediaHeading => 'מדיה';

  @override
  String get composerAutocompleteStickersHeading => 'מדבקות';

  @override
  String get composerAutocompleteEmojisHeading => 'אימוג\'ים';

  @override
  String get composerAutocompleteGifsHeading => 'קובצי GIF';

  @override
  String get composerAutocompleteNoGifs => 'לא נמצאו גיפים';

  @override
  String get composerCommandShrugDescription => 'מצרף ¯\\_(ツ)_/¯ להודעה שלך.';

  @override
  String get composerCommandTableflipDescription =>
      'מצרף (╯°□°)╯︵ ┻━┻ להודעה שלך.';

  @override
  String get composerCommandUnflipDescription =>
      'מצרף ┬─┬ ノ( ゜-゜ノ) להודעה שלך.';

  @override
  String get composerCommandMeDescription =>
      'שליחת הודעת פעולה (מוצגת בכתב נטוי).';

  @override
  String get composerCommandSpoilerDescription =>
      'שליחת הודעת ספוילר (עוטפת בתגי ספוילר).';

  @override
  String get composerCommandTtsDescription => 'שליחת הודעת טקסט לדיבור.';

  @override
  String get composerCommandNickDescription => 'שנה את הכינוי שלך בקהילה זו.';

  @override
  String get composerCommandKickDescription => 'להוציא משתמש מהקהילה הזו.';

  @override
  String get composerCommandBanDescription => 'לחסום משתמש מהקהילה הזו.';

  @override
  String get composerCommandMsgDescription => 'שליחת הודעה פרטית למשתמש.';

  @override
  String get composerCommandSavedDescription => 'שליחת פריט מדיה שמור.';

  @override
  String get composerCommandStickerDescription => 'שליחת מדבקה.';

  @override
  String get composerCommandGifDescription => 'חיפוש ושליחת GIF.';

  @override
  String get composerCommandMemberOption => 'החבר שעליו תחול הפעולה.';

  @override
  String get composerCommandReasonOption => 'סיבה (אופציונלי).';

  @override
  String get composerCommandMessageOption => 'ההודעה לשליחה.';

  @override
  String get composerCommandQueryOption => 'מה לחפש.';

  @override
  String get composerCommandNicknameOption =>
      'הכינוי החדש שלך, או השאר ריק כדי לאפס אותו.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'כמה מההודעות האחרונות של החבר יימחקו.';

  @override
  String get composerCommandDeleteMessagesNone => 'אל תמחק כלום';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'הימים הקודמים $count';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => '24 השעות האחרונות';

  @override
  String get composerCommandOptionRequired => 'אפשרות זו נדרשת. יש לספק ערך.';

  @override
  String get composerCommandClear => 'נקה פקודה';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'שינית את הכינוי שלך בקהילה זו מ-**$previousNickname** ל-**$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'משתמש לא ידוע';

  @override
  String composerCommandMsgFailed(String username) {
    return 'נכשל שליחת הודעה אל **$username**. ייתכן שהם השביתו הודעות פרטיות או שחסמו אותך.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count נוספים';
  }

  @override
  String get addGuildModalTitle => 'הוספת קהילה';

  @override
  String get addGuildModalLandingDescription =>
      'צור קהילה חדשה או הצטרף לקהילה קיימת.';

  @override
  String get addGuildCreateCommunity => 'יצירת קהילה';

  @override
  String get addGuildJoinCommunity => 'הצטרפות לקהילה';

  @override
  String get addGuildImportDiscordTemplate => 'ייבוא תבנית Discord';

  @override
  String get addGuildJoinTitle => 'הצטרפות לקהילה';

  @override
  String get addGuildJoinDescription =>
      'הזן את קישור ההזמנה כדי להצטרף לקהילה.';

  @override
  String get addGuildInviteLinkLabel => 'קישור הזמנה';

  @override
  String get addGuildJoinSubmit => 'הצטרפות לקהילה';

  @override
  String get addGuildInviteInvalid => 'ההזמנה הזו אינה חוקית או פגה תוקף.';

  @override
  String get addGuildCreateTitle => 'יצירת קהילה';

  @override
  String get addGuildCreateDescription =>
      'צור קהילה בשבילך ובשביל החברים שלך כדי לשוחח.';

  @override
  String get addGuildCreateNameLabel => 'שם קהילה';

  @override
  String get addGuildCreateSubmit => 'יצירת קהילה';

  @override
  String get addGuildCreateFailed => 'לא ניתן ליצור קהילה. נסה שוב.';

  @override
  String get addGuildCreateClaimTitle => 'תבע את החשבון שלך';

  @override
  String get addGuildCreateClaimDescription =>
      'עליך לתבוע את החשבון שלך לפני שתוכל ליצור קהילה.';

  @override
  String get addGuildCreateVerifyTitle => 'אמת את כתובת האימייל שלך';

  @override
  String get addGuildCreateVerifyDescription =>
      'יש לאמת את כתובת האימייל שלך לפני שתוכל ליצור קהילה.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'לא ניתן להשתמש באייקונים מונפשים בעת יצירת קהילה חדשה. השתמש בתמונה סטטית.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'ביצירת קהילה, אתה מסכים לעקוב אחר ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'הנחיות קהילה של $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'השרת הזה הוא קהילה אחת בלבד, ולכן לא ניתן ליצור קהילות נוספות.';

  @override
  String get addGuildCreateChangeIcon => 'שינוי אייקון';

  @override
  String get addGuildCreateIconLabel => 'אייקון קהילה';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. מקסימום 10MB. מומלץ: 512×512px';

  @override
  String get addGuildImportDescription =>
      'הדביקו כתובת URL של תבנית Discord כדי לייבא את המבנה שלה לקהילה חדשה.';

  @override
  String get addGuildImportUrlLabel => 'כתובת URL של תבנית';

  @override
  String get addGuildImportUrlInvalid =>
      'הזן כתובת URL או קוד תבנית Discord חוקיים.';

  @override
  String get addGuildImportFetchFailed =>
      'שגיאה באחזור תבנית הקהילה. ייתכן שהתבנית אינה קיימת או שהשירות החיצוני אינו זמין.';

  @override
  String get addGuildImportInvalidResponse =>
      'זה לא נראה כמו תגובת תבנית תקינה.';

  @override
  String get addGuildImportTemplateLabel => 'תבנית';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount טקסט, $voiceChannelCount קולי, $categoryCount קטגוריות, $roleCount תפקידים';
  }

  @override
  String get addGuildImportRemoveIcon => 'הסר אייקון';

  @override
  String get addGuildImportTemplateInvalid =>
      'נתוני תבנית הקהילה אינם חוקיים או פגומים.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => 'הסר את כל הריאקציות';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'האם אתה בטוח שברצונך להסיר את כל התגובות מההודעה הזו?';

  @override
  String get chatMessagePinConfirm => 'הצמדה';

  @override
  String get chatMessagePinConfirmDescription =>
      'הצמד את ההודעה הזו לערוץ כדי שכולם יוכלו לראות אותה.';

  @override
  String get chatMessageUnpinConfirmTitle => 'בטל הצמדת הודעה';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'לשלוח את ההצמדה הזו אחורה בזמן?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username סיפח/ה את $messageLink לערוץ זה. ראה את $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'הודעה';

  @override
  String get systemPinMessageAllPinsLink => 'כל ההודעות המוצמדות';

  @override
  String get channelPinsEmptyTitle => 'אין הודעות מוצמדות';

  @override
  String get channelPinsEmptyDescription => 'הודעות מוצמדות יופיעו כאן.';

  @override
  String get channelDetailsFallbackTitle => 'פרטים';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'הודעה קבוצתית · $count חברים';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'לסגור את השיחה עם $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'לעזוב את $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'הגדרות ערוץ';

  @override
  String get channelDetailsGroupSettingsTitle => 'הגדרות קבוצה';

  @override
  String get channelDetailsDmSettingsTitle => 'הגדרות הודעות פרטיות';

  @override
  String get channelDetailsInvitePeople => 'הזמנת אנשים';

  @override
  String get channelDetailsCopyLink => 'העתקת קישור';

  @override
  String get channelMenuCopyChannelLink => 'העתקת קישור לערוץ';

  @override
  String get channelMenuCopyRedirectLink => 'העתק קישור הפניה';

  @override
  String get channelDetailsAddFriendsToGroup => 'הוספת חברים לקבוצה';

  @override
  String get channelDetailsGroupInvites => 'הזמנות לקבוצה';

  @override
  String get channelDetailsEditChannel => 'עריכת ערוץ';

  @override
  String get channelDetailsDeleteChannel => 'מחיקת ערוץ';

  @override
  String get channelSettingsEditCategory => 'עריכת קטגוריה';

  @override
  String get channelSettingsTabOverview => 'סקירה כללית';

  @override
  String get channelSettingsTabPermissions => 'הרשאות';

  @override
  String get channelSettingsTabInvites => 'הזמנות';

  @override
  String get channelSettingsTabWebhooks => 'וובהוקים';

  @override
  String get channelSettingsDeleteChannel => 'מחיקת ערוץ';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'האם אתה בטוח שברצונך למחוק את $channelName? לא ניתן לבטל פעולה זו.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'האם אתה בטוח שברצונך למחוק את $categoryName? לא ניתן לבטל פעולה זו.';
  }

  @override
  String get channelSettingsDeleteCategory => 'מחיקת קטגוריה';

  @override
  String get channelSettingsChannelUpdated => 'הערוץ עודכן';

  @override
  String get channelSettingsChannelName => 'שם הערוץ';

  @override
  String get channelSettingsCategoryName => 'שם הקטגוריה';

  @override
  String get channelSettingsMyCategory => 'הקטגוריה שלי';

  @override
  String get categoryExpandCategory => 'הרחבת קטגוריה';

  @override
  String get categoryCollapseCategory => 'כיווץ קטגוריה';

  @override
  String get categoryExpandAllCategories => 'הרחבת כל הקטגוריות';

  @override
  String get categoryCollapseAllCategories => 'כיווץ כל הקטגוריות';

  @override
  String get categoryMuteCategory => 'השתקת קטגוריה';

  @override
  String get categoryUnmuteCategory => 'בטל השתקת קטגוריה';

  @override
  String get categoryCopyCategoryId => 'העתקת מזהה קטגוריה';

  @override
  String get categoryIdCopied => 'מזהה הקטגוריה הועתק';

  @override
  String get channelSettingsChannelNamePlaceholder => 'כללי';

  @override
  String get channelSettingsUrl => 'כתובת URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'נושא';

  @override
  String get channelSettingsTopicPlaceholder => 'הוסף נושא לערוץ זה';

  @override
  String get channelSettingsInsertEmoji => 'הוספת אימוג\'י';

  @override
  String get channelSettingsTopicTooLongTitle => 'נושא הערוץ ארוך מדי.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'יש לקצר את הנושא ולנסות שוב.';

  @override
  String get channelSettingsSlowmode => 'מצב איטי';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'המתנה בין הודעות. \"$bypassSlowmodePermissionLabel\" יכול לעקוף זאת.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'כבוי';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds שניות';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes דקות';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours שעות';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute דקה';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour שעה';
  }

  @override
  String get channelSettingsVoiceQuality => 'איכות קול';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'סיביות גבוהה יותר = איכות טובה יותר ושימוש גבוה יותר ברוחב פס.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits קילו-ביט/שנייה';
  }

  @override
  String get channelSettingsParticipantLimit => 'מגבלת משתתפים';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'מקסימום חברים שיכולים להצטרף בבת אחת. 0 פירושו ללא הגבלה.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משתתפים',
      one: 'משתתף אחד',
      zero: '∞ ללא הגבלה',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'מגבלת חיבורים';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'מספר החיבורים הפעילים המקסימלי שחבר אחד יכול להשאיר בערוץ זה.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חיבורים',
      one: 'חיבור אחד',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'אזור קולי';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'בחר אזור קול עבור ערוץ זה. אוטומטי משתמש באזור הקרוב ביותר.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'אוטומטי';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'לא ניתן לטעון אזורים קוליים';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'נסה שוב בעוד רגע.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'שנה את ההגדרה ברמת $scopeLevel עבור ערוץ זה. תוכן למבוגרים מוצג מאחורי שער לפני הכניסה.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'ירושה';

  @override
  String get channelSettingsMatureContentOn => 'פעיל';

  @override
  String get channelSettingsMatureContentOff => 'כבוי';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'מסמן ערוץ זה לתוכן למבוגרים.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'השאר ערוץ זה פתוח לתוכן למבוגרים.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'ירושה מ-$inheritedSourceLabel: מופעל';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'בירושה מ-$inheritedSourceLabel: כבוי';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'קטגוריה';

  @override
  String get channelSettingsMatureContentCommunityScope => 'קהילה';

  @override
  String get channelSettingsContentWarningToggle => 'הצג אזהרת תוכן בערוץ זה';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'מפעיל הנחיה להסכמה לפני הכניסה לערוץ זה.';

  @override
  String get channelSettingsContentWarningText => 'טקסט אזהרה מותאם אישית';

  @override
  String get channelSettingsContentWarningDefault => 'יש כאן תוכן רגיש.';

  @override
  String get channelSettingsUnknownRole => 'תפקיד לא ידוע';

  @override
  String get channelSettingsUnknownUser => 'משתמש לא ידוע';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides => 'עקיפות גישה';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'עריכת גישה עבור $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides => 'חזרה לעקיפות';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'הגדרת גישת הבסיס לערוץ זה';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'הגדרת עקיפות הרשאות עבור תפקיד זה';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'הגדרת עקיפות הרשאות עבור חבר זה';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'חיפוש הרשאות…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'גישת הערוץ עודכנה';

  @override
  String get channelSettingsPermissionsTitle => 'בקרת גישה';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'הערוץ הזה מסונכרן עם הקטגוריה הראשית ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'הערוץ הזה לא מסונכרן עם הקטגוריה הראשית ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory => 'סנכרן עם קטגוריה';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'הערוץ סונכרן עם קטגוריית האב';

  @override
  String get channelSettingsPermissionsAddOverride => 'הוספת עקיפה';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'חיפוש תפקידים או חברים…';

  @override
  String get channelSettingsDeleteInvite => 'מחיקת הזמנה';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'למחוק את ההזמנה הזו? לא ניתן לבטל פעולה זו.';

  @override
  String get channelSettingsCopyInviteCode => 'העתקת קוד הזמנה';

  @override
  String get channelSettingsCopyInviteUrl => 'העתקת כתובת ה-URL של ההזמנה';

  @override
  String get channelSettingsWebhookCreated => 'Webhook נוצר';

  @override
  String get channelSettingsWebhookCreateFailed => 'יצירת ה-webhook נכשלה';

  @override
  String get channelSettingsCreateWebhook => 'יצירת webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'נהל קישורי הזמנה עבור ערוץ זה.';

  @override
  String get channelSettingsInvitesCreate => 'יצירת הזמנה';

  @override
  String get channelSettingsInvitesEmpty => 'אין קישורי הזמנה';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'לערוץ הזה אין עדיין קישורי הזמנה. צור קישור כדי להזמין אנשים לערוץ.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'אירעה שגיאה בטעינת קישורי ההזמנה לערוץ זה. יש לנסות שוב.';

  @override
  String get channelSettingsWebhooksDescription =>
      'ניהול webhooks נכנסים שיכולים לפרסם הודעות בערוץ זה.';

  @override
  String get channelSettingsWebhooksEmpty => 'אין webhooks';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'אין webhooks מוגדרים לערוץ זה. צור webhook כדי לאפשר לאפליקציות חיצוניות לפרסם הודעות.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'ערוץ זה אינו תומך ב-webhooks.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'את/ה זקוק/ה להרשאת \"$permission\" כדי להציג ולערוך Webhooks עבור ערוץ זה.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => 'טעינת ה-webhooks נכשלה';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'אירעה שגיאה בטעינת ה-webhooks עבור ערוץ זה. יש לנסות שוב.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'נוצר על ידי $creator בתאריך $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'תמונת פרופיל';

  @override
  String get channelSettingsWebhooksUploadImage => 'העלאת תמונה';

  @override
  String get channelSettingsWebhooksRemove => 'הסר';

  @override
  String get channelSettingsWebhooksName => 'שם';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'שם ה-Webhook';

  @override
  String get channelSettingsWebhooksChannel => 'ערוץ';

  @override
  String get channelSettingsWebhooksUrl => 'כתובת URL של Webhook';

  @override
  String get channelSettingsWebhooksCopyUrl => 'העתקת כתובת ה-URL של ה-webhook';

  @override
  String get channelSettingsWebhooksDelete => 'מחיקת webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'לא ניתן היה למחוק את ה-webhook הזה';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'למחוק את הווב-הוק הזה? לא ניתן לבטל.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment => 'נסה שוב בעוד רגע.';

  @override
  String get channelMenuOpenChat => 'פתח צ\'אט';

  @override
  String get channelMenuDuplicateChannel => 'שכפול ערוץ';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'הערוץ החדש ישתמש בהרשאות של $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'ערוץ הקול החדש ישתמש בהרשאות, במגבלת המשתמשים ובקצב הסיביות של $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'העברה לקטגוריה';

  @override
  String get channelMenuNoCategory => 'ללא קטגוריה';

  @override
  String get channelMoveCategoryFullTitle => 'הקטגוריה מלאה';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'קטגוריה זו כבר מכילה את המספר המרבי של $maxChannelsPerCategory ערוצים.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'איפוס מצב הסכמה לתוכן למבוגרים';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'למחוק את ההודעות שלך בערוץ זה?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'פעולה זו תמחק לצמיתות כל הודעה ששלחת אי פעם בערוץ זה. לא ניתן לבטל פעולה זו.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'מחיקת ההודעות שלי';

  @override
  String get channelMenuDeletedYourMessages => 'ההודעות שלך נמחקו';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'לא ניתן היה למחוק את ההודעות שלך';

  @override
  String get channelDetailsSystemMessage => 'הודעת מערכת';

  @override
  String get channelDetailsTextChannel => 'ערוץ טקסט';

  @override
  String get channelDetailsVoiceChannel => 'ערוץ קולי';

  @override
  String get channelDetailsCategory => 'קטגוריה';

  @override
  String get channelDetailsLinkChannel => 'קישור לערוץ';

  @override
  String get channelDetailsGenericChannel => 'ערוץ';

  @override
  String get channelDetailsMutedConversation => 'שיחה מושתקת';

  @override
  String get channelDetailsUnmutedConversation => 'השיחה לא מושתקת';

  @override
  String get channelDetailsMutedChannel => 'ערוץ מושתק';

  @override
  String get channelDetailsUnmutedChannel => 'הערוץ הושקט';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'הגדרות ההתראות עודכנו';

  @override
  String get channelDetailsTabMembers => 'חברים';

  @override
  String get channelDetailsTabPins => 'הודעות מוצמדות';

  @override
  String get channelDetailsActionMute => 'השתק';

  @override
  String get channelDetailsActionUnmute => 'בטל השתקה';

  @override
  String get channelDetailsActionSearch => 'חיפוש';

  @override
  String get channelDetailsActionMore => 'עוד';

  @override
  String get channelDetailsMembersEmptyTitle => 'אין חברים להצגה';

  @override
  String get channelDetailsMembersEmptyBody =>
      'חברים יופיעו כאן ברגע שנתוני הקהילה ייטענו.';

  @override
  String get memberListPermissionDeniedTitle => 'אינך יכול לצפות בחברים';

  @override
  String get memberListPermissionDeniedBody =>
      'אינך יכול להציג את חברי הערוץ הזה בקהילה זו';

  @override
  String get memberListUnavailableTitle => 'רשימת החברים אינה זמינה';

  @override
  String get memberListUnavailableBody =>
      'רשימות החברים אינן זמינות זמנית בקהילה זו';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'לא ניתן היה לטעון את הפינים';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'חברים עם ההרשאה \"נעץ הודעות\" יכולים לנעוץ הודעות שכולם יוכלו לראות.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'אפשר להצמיד הודעות בשיחה זו כדי שכולם יוכלו לראות.';

  @override
  String get channelDetailsPinsEndReached => 'הגעת לסוף';

  @override
  String get channelHeaderPinnedMessages => 'הודעות מוצמדות';

  @override
  String get channelHeaderPinnedMessagesUnread => 'הודעות מוצמדות, שלא נקראו';

  @override
  String get channelHeaderMemberList => 'רשימת חברים';

  @override
  String get channelHeaderInbox => 'תיבת דואר נכנס';

  @override
  String get channelHeaderNotificationSettingsMuted => 'הגדרות התראות, מושתק';

  @override
  String get channelHeaderOpenDetails => 'פתיחת פרטי הערוץ';

  @override
  String get channelDetailsSearchTitle => 'חיפוש';

  @override
  String get channelDetailsSearchHint => 'חיפוש הודעות';

  @override
  String get channelDetailsSearchFilterFrom => 'מאת';

  @override
  String get channelDetailsSearchFilterHas => 'מכיל';

  @override
  String get channelDetailsSearchFilterIn => 'בערוץ';

  @override
  String get channelDetailsSearchFilterMentions => 'אזכורים';

  @override
  String get channelDetailsSearchFilterMore => 'עוד';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'פעיל';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count ערוצים';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count משתמשים';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'משתמש';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'בוט';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'וובהוק';

  @override
  String get channelDetailsSearchFilterByChannel => 'סינון לפי ערוץ';

  @override
  String get channelDetailsSearchChannelsHint => 'חיפוש ערוצים';

  @override
  String get channelDetailsSearchChannelsEmpty => 'לא נמצאו ערוצים';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'נעוץ';

  @override
  String get channelDetailsSearchPinnedTrue => 'רק מוצמדים';

  @override
  String get channelDetailsSearchPinnedFalse => 'החרג סיכות';

  @override
  String get channelDetailsSearchClearFilter => 'נקה';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'סוג מחבר';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'תאריך';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'מצב תאריך';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'בחר תאריך';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'קישור לשם המתחם';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'שם הקובץ מכיל';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'סוג קובץ';

  @override
  String get channelDetailsSearchContentPoll => 'סקר';

  @override
  String get channelDetailsSearchContentPollDescription => 'הודעות עם סקר';

  @override
  String get channelDetailsSearchContentForward => 'העברה';

  @override
  String get channelDetailsSearchContentForwardDescription => 'הודעות שהועברו';

  @override
  String get channelDetailsSearchFilterSort => 'מיון';

  @override
  String get channelHeaderSearchFiltersTitle => 'מסנני חיפוש';

  @override
  String get channelHeaderSearchRecentTitle => 'חיפושים אחרונים';

  @override
  String get channelHeaderSearchUsersTitle => 'משתמשים';

  @override
  String get channelHeaderSearchChannelsTitle => 'ערוצים';

  @override
  String get channelHeaderSearchValuesTitle => 'ערכים';

  @override
  String get channelHeaderSearchDatesTitle => 'תאריכים';

  @override
  String get channelHeaderSearchDefaultBadge => 'ברירת מחדל';

  @override
  String get channelHeaderSearchClearHistory => 'נקה';

  @override
  String get channelSearchRemoveRecent => 'הסרה מהחיפושים האחרונים';

  @override
  String get channelSearchFiltersButton => 'מסננים';

  @override
  String get channelSearchFilterMenuTitle => 'סינון תוצאות';

  @override
  String get channelSearchFilterFromLabel => 'מאדם מסוים';

  @override
  String get channelSearchFilterMentionsLabel => 'מזכיר אדם מסוים';

  @override
  String get channelSearchFilterHasLabel => 'מכיל קישור, קובץ או הטמעה';

  @override
  String get channelSearchFilterInLabel => 'בערוץ מסוים';

  @override
  String get channelSearchFilterDuringLabel => 'נשלח בתאריך מסוים';

  @override
  String get channelSearchFilterBeforeLabel => 'נשלח לפני תאריך';

  @override
  String get channelSearchFilterAfterLabel => 'נשלח אחרי תאריך';

  @override
  String get channelSearchFilterPinnedLabel => 'מוצמד או לא מוצמד';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'לפי סוג השולח';

  @override
  String get channelSearchDateToday => 'היום';

  @override
  String get channelSearchDateYesterday => 'אתמול';

  @override
  String get channelSearchTabMessages => 'הודעות';

  @override
  String get channelSearchTabImages => 'תמונות';

  @override
  String get channelSearchTabPins => 'הודעות מוצמדות';

  @override
  String get channelSearchTabLinks => 'קישורים';

  @override
  String get channelSearchTabFiles => 'קבצים';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'משתמש';

  @override
  String get channelHeaderSearchFilterDescMentions => 'משתמש';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'קישור, הטמעה, תמונה, וידאו, צליל, קובץ, מדבקה, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'תאריך או טווח תאריכים';

  @override
  String get channelHeaderSearchFilterDescOn => 'תאריך או טווח תאריכים';

  @override
  String get channelHeaderSearchFilterDescDuring => 'תאריך או טווח תאריכים';

  @override
  String get channelHeaderSearchFilterDescAfter => 'תאריך או טווח תאריכים';

  @override
  String get channelHeaderSearchFilterDescIn => 'ערוץ';

  @override
  String get channelHeaderSearchFilterDescPinned => 'אמת או שקר';

  @override
  String get channelHeaderSearchFilterDescAuthorType => 'משתמש, בוט או ווב-הוק';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'שם מארח, לדוגמה example.com';

  @override
  String get channelHeaderSearchFilterDescFileName => 'חלק משם קובץ מצורף';

  @override
  String get channelHeaderSearchFilterDescFileType => 'סיומת קובץ, לדוגמה png';

  @override
  String get channelHeaderSearchFilterDescSort => 'חותמת זמן או רלוונטיות';

  @override
  String get channelHeaderSearchFilterDescOrder => 'עולה או יורד';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString תוצאות',
      one: 'תוצאה אחת',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'סינון לפי משתמש';

  @override
  String get channelDetailsSearchFilterByContent => 'סינון לפי תוכן';

  @override
  String get channelDetailsSearchSortBy => 'מיון תוצאות לפי';

  @override
  String get channelDetailsSearchIn => 'חיפוש בתוך';

  @override
  String get channelDetailsSearchEmptyTitle => 'חפש בשיחה זו';

  @override
  String get channelDetailsSearchEmptyBody =>
      'הקלד טקסט, שם מחבר או מסנן תוכן כדי למצוא הודעות.';

  @override
  String get channelDetailsSearchIndexingTitle => 'ההודעות באינדקס';

  @override
  String get channelDetailsSearchIndexingBody =>
      'נסה שוב בעוד זמן קצר לאחר שהחיפוש יסיים לאנדקס את ההיקף הזה.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'אין תוצאות';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'נסה מונחי חיפוש או מסננים אחרים.';

  @override
  String get channelDetailsMembersOnline => 'מחובר';

  @override
  String get channelDetailsMembersOffline => 'לא מחובר';

  @override
  String get channelDetailsMemberYou => 'אתה';

  @override
  String get channelDetailsSearchUsersHint => 'חיפוש משתמשים';

  @override
  String get channelDetailsSearchUsersTypeToSearch => 'הקלד כדי לחפש חברים';

  @override
  String get channelDetailsSearchUsersEmpty => 'לא נמצאו משתמשים';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'אין משתמשים זמינים';

  @override
  String get channelDetailsDone => 'בוצע';

  @override
  String get channelDetailsHasFilterPrompt => 'הצג הודעות שמכילות:';

  @override
  String get channelDetailsRetry => 'נסה שוב';

  @override
  String get channelDetailsPinnedMessageTitle => 'הודעה נעוצה';

  @override
  String get channelDetailsSearchResultTitle => 'תוצאת חיפוש';

  @override
  String get channelDetailsJumpToMessage => 'קפיצה להודעה';

  @override
  String get channelDetailsUnpinMessage => 'בטל הצמדת הודעה';

  @override
  String get channelDetailsCopyMessageLink => 'העתקת קישור להודעה';

  @override
  String get channelDetailsCopyMessageId => 'העתקת מזהה הודעה';

  @override
  String get channelDetailsMessageUnpinned => 'הצמדת ההודעה בוטלה';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'הקהילה הנוכחית';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'הצ\'אט הנוכחי';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'כל הקהילות';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'כל ההודעות הפרטיות בלבד';

  @override
  String get channelDetailsSearchScopeAllDms => 'כל ההודעות הפרטיות';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'הודעות פרטיות פתוחות בלבד';

  @override
  String get channelDetailsSearchScopeOpenDms => 'הודעות פרטיות פתוחות';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'כל ההודעות הפרטיות + הקהילות';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'הודעות פרטיות פתוחות + קהילות';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'חפש רק בקהילה הנוכחית';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'חפש רק בצ\'אט הנוכחי';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'בכל הקהילות שבהן אתה חבר';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'רק בכל ההודעות הפרטיות שהיו לך אי פעם';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'בכל ההודעות הפרטיות שהיו לך אי פעם';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'בכל ההודעות הישירות הפתוחות שלך בלבד';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'בכל ההודעות הישירות הפתוחות שלך';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'בכל ההודעות הישירות שהיית בהן + בכל הקהילות שאתה חבר בהן כעת';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'בכל ההודעות הישירות הפתוחות שלך + בכל הקהילות שבהן אתה חבר';

  @override
  String get channelDetailsSearchSortNewest => 'החדשים ביותר תחילה';

  @override
  String get channelDetailsSearchSortOldest => 'הישנים ביותר תחילה';

  @override
  String get channelDetailsSearchSortRelevance => 'הכי רלוונטי';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'הצג את ההודעות החדשות ביותר קודם';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'הצג את ההודעות הישנות ביותר קודם';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'הצג את ההודעות הרלוונטיות ביותר תחילה';

  @override
  String get channelDetailsSearchContentImage => 'העלאת תמונה';

  @override
  String get channelDetailsSearchContentVideo => 'העלאת סרטון';

  @override
  String get channelDetailsSearchContentAudio => 'העלאת שמע';

  @override
  String get channelDetailsSearchContentFile => 'העלאת קובץ';

  @override
  String get channelDetailsSearchContentLink => 'קישור';

  @override
  String get channelDetailsSearchContentEmbed =>
      'תצוגה מקדימה של קישור או הטמעה';

  @override
  String get channelDetailsSearchContentSticker => 'מדבקה';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'קבצי תמונה שהועלו בלבד';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'קבצי וידאו שהועלו בלבד';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'קבצי שמע שהועלו בלבד';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'כל קובץ מצורף שהועלה';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'כתובת URL שהוקלדה בטקסט ההודעה';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'תצוגות מקדימות של קישורים והטמעות עשירות, לא קבצים שהועלו';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'מדבקה מצורפת להודעה';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count סוגים';
  }

  @override
  String get personalNotesTitle => 'הערות אישיות';

  @override
  String get personalNotesSubtitle => 'המרחב הפרטי שלך למחשבות ותזכורות';

  @override
  String groupDmWelcome(String displayName) {
    return 'ברוכים הבאים ל-$displayName. הוסיפו חברים כדי להפעיל את הקבוצה.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'עריכת קבוצה';

  @override
  String get groupDmWelcomeAddFriends => 'הוספת חברים לקבוצה';

  @override
  String get dmGroupInvites => 'הזמנות';

  @override
  String get groupDmEditTitle => 'עריכת קבוצה';

  @override
  String get groupDmGroupName => 'שם הקבוצה';

  @override
  String get groupDmMyGroup => 'הקבוצה שלי';

  @override
  String get groupDmGroupNameMaxLength =>
      'שם הקבוצה לא יכול לעלות על 100 תווים';

  @override
  String get groupDmGroupIcon => 'אייקון הקבוצה';

  @override
  String get groupDmUploadIcon => 'העלאת אייקון';

  @override
  String get groupDmChangeIcon => 'שינוי אייקון';

  @override
  String get groupDmRemoveIcon => 'הסר אייקון';

  @override
  String get groupDmUpdated => 'הקבוצה עודכנה';

  @override
  String get groupDmUpdateFailed => 'לא ניתן לעדכן את הקבוצה. נסה שוב.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'אייקונים מונפשים אינם נתמכים. השתמש בתמונה סטטית.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'אייקונים מונפשים אינם נתמכים';

  @override
  String get groupDmIconFileTooLargeTitle => 'קובץ הסמל גדול מדי';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'קובץ הסמל גדול מדי. בחר קובץ שגודלו קטן מ- $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'פורמט אייקון לא נתמך';

  @override
  String get groupDmUnsupportedIconFormatBody => 'סוג קובץ לא נתמך.';

  @override
  String get groupDmInvalidImage => 'תמונה לא תקינה';

  @override
  String get groupDmInvalidImageBody =>
      'התמונה הזו אינה תקינה. יש לנסות תמונה אחרת.';

  @override
  String get groupDmAddFriends => 'הוספה';

  @override
  String get groupDmOrSendInvite => 'או שלח הזמנה לחבר:';

  @override
  String get groupDmGenerateInviteLink => 'יצירת קישור הזמנה';

  @override
  String get groupDmCreateInvite => 'יצירה';

  @override
  String get groupDmInviteExpires24Hours => 'ההזמנה שלך תפוג בעוד 24 שעות';

  @override
  String get groupDmAddFriendFailed =>
      'לא ניתן היה להוסיף את החבר הזה לקבוצה. יש לנסות שוב.';

  @override
  String get groupDmGroupFull =>
      'הקבוצה הזו מלאה. הסר מישהו לפני הוספת אנשים נוספים.';

  @override
  String get groupDmRateLimited => 'אתה פועל מהר מדי. המתן רגע ונסה שוב.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'לא ניתן ליצור קישור הזמנה. יש לנסות שוב.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'לא ניתן היה ליצור קישור הזמנה. נסה שוב.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'אין לך הרשאה ליצור הזמנה בערוץ זה.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'הקהילה הגיעה למגבלת ההזמנות שלה.';

  @override
  String get groupDmCopyInviteFailed => 'העתקת קישור ההזמנה נכשלה';

  @override
  String get groupDmInvitesOwnerOnly => 'רק בעל הקבוצה יכול לנהל הזמנות.';

  @override
  String get groupDmNoInvitesCreated => 'לא נוצרו הזמנות';

  @override
  String get groupDmLoadingInvites => 'טוען הזמנות...';

  @override
  String get groupDmInvitesLoadFailed => 'טעינת ההזמנות נכשלה. יש לנסות שוב.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'לבטל את ההזמנה הזו? הפעולה אינה הפיכה.';

  @override
  String get groupDmInviteRevoked => 'ההזמנה בוטלה';

  @override
  String get groupDmRemoveFromGroup => 'הסר מהקבוצה';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'להסיר את $userName מהקבוצה?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'הסר';

  @override
  String get groupDmRemovedFromGroup => 'הוסר/ה מהקבוצה';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName עדיין בקבוצה. נסה שוב בעוד רגע.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'נוצר על ידי $name. פג תוקף בעוד $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'זה ההתחלה של $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'שלח לעצמך הודעה';

  @override
  String channelComposerHint(String channelName) {
    return 'הודעה אל #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'הודעה ל-@$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'הודעה אל $groupName';
  }

  @override
  String get groupDmComposerHint => 'קבוצת הודעות';

  @override
  String get composerHint => 'הודעה';

  @override
  String get composerOpenExpressionPicker => 'פתח את בורר ההבעות';

  @override
  String get composerShowKeyboard => 'הצג מקלדת';

  @override
  String get composerCloseAttachmentPanel => 'סגור את בורר הקבצים המצורפים';

  @override
  String get composerSendMessage => 'שליחת הודעה';

  @override
  String get chatAttachmentPanelPhotos => 'תמונות';

  @override
  String get chatAttachmentPanelFiles => 'קבצים';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'נדרשת גישה לספריית התמונות';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'אפשר גישה לספריית התמונות כדי לעיין ולצרף תמונות וסרטונים אחרונים.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'פתח הגדרות';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'מוצגות כאן רק תמונות וסרטונים שבחרת לשתף.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'נהל';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', בשליחה';

  @override
  String get messageAccessibilityFailedSuffix => ', נשלח נכשל';

  @override
  String get messageAccessibilityAttachmentSummary => 'קובץ מצורף';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count קבצים מצורפים';
  }

  @override
  String get messageAccessibilityImageSummary => 'תמונה';

  @override
  String get messageAccessibilityVideoSummary => 'סרטון';

  @override
  String get messageAccessibilityAudioSummary => 'קובץ שמע';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'מדבקה $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'קובץ $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary => 'קובץ מצורף מוסתר';

  @override
  String get messageAccessibilityEmbedSummary => 'הטמעה';

  @override
  String get messageAccessibilityEmptySummary => 'הודעה';

  @override
  String get personalNotesPrivateSpace => 'המרחב הפרטי שלך';

  @override
  String get purgePersonalNotes => 'מחיקת ההערות האישיות';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'פעולה זו תמחק לצמיתות כל הודעה וקובץ מצורף בהערות האישיות שלך. לא ניתן יהיה לבטל פעולה זו.';

  @override
  String get purgePersonalNotesConfirmButton => 'מחיקה';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'הודעות נמחקו מהערות אישיות: $count';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'ההערות האישיות כבר היו ריקות';

  @override
  String get purgePersonalNotesFailed => 'לא ניתן היה לנקות את ההערות האישיות';

  @override
  String get userSettingsGroupYourAccount => 'החשבון שלך';

  @override
  String get userSettingsGroupBilling => 'חיוב';

  @override
  String get userSettingsGroupApplication => 'אפליקציה';

  @override
  String get userSettingsGroupDeveloper => 'מפתח';

  @override
  String get userSettingsGroupStaffOnly => 'לצוות בלבד';

  @override
  String get userSettingsSearchPlaceholder => 'חפש הגדרות...';

  @override
  String get userSettingsSearchClear => 'נקה חיפוש';

  @override
  String get userSettingsSearchNoResults => 'לא נמצאו הגדרות';

  @override
  String get userSettingsCopyLinkToSection => 'העתקת קישור למקטע';

  @override
  String get userSettingsCopyLinkToPage => 'העתקת קישור לדף';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'דף $productName';
  }

  @override
  String get userSettingsNavProfile => 'פרופיל';

  @override
  String get userSettingsNavSecurityLogin => 'אבטחה וכניסה';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'מתנות';

  @override
  String get giftSettingsClaimAccountTitle => 'תבע את החשבון שלך';

  @override
  String get giftSettingsClaimAccountDescription =>
      'אמת את חשבונך כדי לממש או לנהל קודי מתנה של Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'מימוש מתנה';

  @override
  String get giftSettingsRedeemDescription =>
      'הזן קוד מתנה כדי לממש Plutonium לחשבונך.';

  @override
  String get giftSettingsRedeemPlaceholder => 'הזן קוד מתנה…';

  @override
  String get giftSettingsRedeemButton => 'מימוש';

  @override
  String get giftSettingsRedeemSuccess =>
      'המתנה מומשה בהצלחה. תהנה מה-Plutonium שלך.';

  @override
  String get giftSettingsPurchasedTitle => 'מתנות שנרכשו';

  @override
  String get giftSettingsPurchasedDescription =>
      'נהל את קודי המתנה של Plutonium שרכשת. שתף את כתובת ה-URL של המתנה עם מישהו מיוחד או פדה אותה לעצמך!';

  @override
  String get giftSettingsEmptyTitle => 'אין עדיין מתנות';

  @override
  String get giftSettingsEmptyDescription =>
      'קנו מתנת Plutonium מטאב Plutonium כדי לשתף עם חברים.';

  @override
  String get giftSettingsGoToPlutonium => 'עבור אל Plutonium';

  @override
  String get giftSettingsLoadFailedTitle => 'טעינת מלאי המתנות נכשלה';

  @override
  String get giftSettingsLoadFailedDescription => 'נסה שוב מאוחר יותר.';

  @override
  String get giftSettingsTryAgain => 'נסה שוב';

  @override
  String get giftSettingsGiftUrl => 'כתובת URL של המתנה';

  @override
  String get giftSettingsCopy => 'העתקה';

  @override
  String get giftSettingsCopied => 'הועתק';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'נרכש ב-$date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'התקבל בתאריך $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'התקבל על ידי $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'המתנה הזו כבר מומשה';

  @override
  String get giftSettingsRedeemForYourself => 'ממש לעצמך';

  @override
  String get giftSettingsShareWithFriend => 'שתף עם חבר';

  @override
  String get premiumPlutoniumTagline =>
      'קבל גישה למגבלות גבוהות יותר ולתכונות בלעדיות, ותמוך בפלטפורמת תקשורת עצמאית.';

  @override
  String get premiumPurchaseMode => 'מצב רכישה';

  @override
  String get premiumForMe => 'בשבילי';

  @override
  String get premiumAsAGift => 'כמתנה';

  @override
  String get premiumMonthly => 'חודשי';

  @override
  String get premiumYearly => 'שנתי';

  @override
  String get premiumPerMonth => 'לחודש';

  @override
  String get premiumPerYear => 'לשנה';

  @override
  String get premiumOneTimePurchase => 'רכישה חד-פעמית';

  @override
  String get premiumSave17 => 'חיסכון של 17%';

  @override
  String get premiumUpgradeNow => 'שדרג עכשיו';

  @override
  String get premiumBuyGift => 'קניית מתנה';

  @override
  String get premiumOneYearGift => 'מתנה לשנה';

  @override
  String get premiumOneMonthGift => 'מתנה לחודש אחד';

  @override
  String get premiumScrollPrompt =>
      'גלול למטה כדי לראות את כל ההטבות הכלולות ב-Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'חינם לעומת Plutonium';

  @override
  String get premiumFreeColumn => 'חינם';

  @override
  String get premiumGiftSectionTitle => 'הענק Plutonium';

  @override
  String get premiumGiftSectionDescription =>
      'שתף את חווית ה-Plutonium עם חבריך על ידי רכישת מנוי מתנה.';

  @override
  String get premiumGiftBannerOne => 'יש לך קוד מתנה חדש שמחכה לך!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'יש לך $count קודי מתנה חדשים שמחכים לך!';
  }

  @override
  String get premiumViewGifts => 'הצגת מתנות';

  @override
  String get premiumReadyToUpgrade => 'מוכן לשדרג?';

  @override
  String get premiumReadyToBuyGift => 'מוכן לקנות מתנה?';

  @override
  String get premiumManageSubscription => 'ניהול המנוי';

  @override
  String get premiumRedeemGiftCode => 'מימוש קוד מתנה';

  @override
  String get premiumGiftBadge => 'מתנה';

  @override
  String get premiumCancelSubscriptionTitle => 'לבטל את המינוי?';

  @override
  String get premiumCancelSubscriptionBody =>
      'ההטבות שלך יישמרו עד לתאריך החידוש הבא שלך, ולאחר מכן תהיה לך תקופת חסד של 3 ימים כדי להירשם מחדש ולשמור את היסטוריית המנוי שלך.';

  @override
  String get premiumCancelSubscriptionConfirm => 'ביטול מינוי';

  @override
  String get premiumPurchaseHistoryTitle => 'היסטוריית רכישות';

  @override
  String get premiumPurchaseHistoryDescription =>
      'החשבוניות האחרונות שלך. כדי לשנות את אמצעי התשלום עבור המנוי שלך, הוסף או בחר אחד בפורטל החיוב והפוך אותו לברירת מחדל.';

  @override
  String get premiumManagePaymentMethods => 'ניהול אמצעי תשלום';

  @override
  String get premiumSelfServeRefundButton => 'החזר רכישה אחרונה';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'ברכישה, אתה מסכים ל<terms>תנאי השירות</terms> ול<privacy>מדיניות הפרטיות</privacy>.',
      'terms': 'ברכישה, אתה מסכים ל<terms>תנאי השירות</terms>.',
      'other': 'ברכישה, אתה מסכים ל<privacy>מדיניות הפרטיות</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'ברכישה, הסכמת ל<terms>תנאי השירות</terms> ול<privacy>מדיניות הפרטיות</privacy>.',
      'terms': 'ברכישה, הסכמת ל<terms>תנאי השירות</terms>.',
      'other': 'ברכישה, הסכמת ל<privacy>מדיניות הפרטיות</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both': '<terms>תנאי שירות</terms> ו<privacy>מדיניות פרטיות</privacy>',
      'terms': '<terms>תנאי שירות</terms>',
      'other': '<privacy>מדיניות פרטיות</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'פעיל עד $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'בתהליך ביטול';

  @override
  String premiumCancelsOn(String date) {
    return 'הביטול יתבצע בתאריך $date. ההטבות יישארו פעילות עד אז.';
  }

  @override
  String get premiumReactivateSubscription => 'הפעל מחדש';

  @override
  String premiumGiftedUntil(String date) {
    return 'מתנה עד $date. לא מתחדש אוטומטית.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'זמן המתנה שלך הסתיים. הירשם כדי להמשיך לקבל את Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'החיוב יתבצע כעת. יתרת זמן המתנה שלך תתווסף לאחר תקופת התשלום, כך שלא תאבד דבר.';

  @override
  String get premiumComparisonFeatureColumn => 'תכונה';

  @override
  String get premiumDisclaimerRefund =>
      'החזרים בשירות עצמי זמינים תוך 3 ימים מהתשלום, פעם ב-30 יום. החזר כספי על מנוי מבטל אותו. רוכשים באיחוד האירופי/באזור הכלכלי האירופי מוותרים בקופה על זכות הביטול בתוך 14 יום כדי לקבל גישה מיידית לתוכן. השתמש בלחצן ההחזר הכספי בתוך האפליקציה במקום בביטול עסקה. ביטולי עסקה עלולים להגביל לצמיתות את החשבון שלך. Stripe מטפלת בתשלום באופן מאובטח. אנחנו לעולם לא רואים את מספר הכרטיס המלא שלך.';

  @override
  String get premiumTermsOfService => 'תנאי שירות';

  @override
  String get premiumPrivacyPolicy => 'מדיניות פרטיות';

  @override
  String get premiumCheckoutStartFailedTitle => 'לא ניתן להתחיל את התשלום';

  @override
  String get premiumCheckoutStartFailedBody =>
      'משהו השתבש במהלך התחלת התשלום. יש לנסות שוב בעוד רגע.';

  @override
  String get premiumPlanUnavailable =>
      'התוכנית הזו אינה זמינה. יש ליצור קשר עם התמיכה.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'התוכנית הזו אינה זמינה. יש ליצור קשר עם מנהלי המערכת של המופע הזה.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'המחירים בגרסה זו של האפליקציה מעט גבוהים יותר, כי $percent מכל תשלום מיועדים לעלות ההפצה שלה.';
  }

  @override
  String get premiumCompletePaymentTitle => 'השלם תשלום';

  @override
  String get premiumCompletePaymentBody =>
      'אתה מועבר כעת ל-Stripe להשלמת התשלום. חזור ל-Fluxer לאחר שתסיים.';

  @override
  String get premiumChoosePaymentMethodTitle => 'בחירת אמצעי תשלום';

  @override
  String get premiumPixPaymentPromptDescription =>
      'שלם באמצעות Pix אוטומטי כדי לאשר חיובים חוזרים ישירות מהבנק הברזילאי שלך. לחלופין, בחר להשתמש בכרטיס כדי להזין פרטי כרטיס אשראי במסך הבא של Stripe.';

  @override
  String get premiumUsePix => 'השתמש בפיקס';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'שלם באמצעות UPI כדי להגדיר הוראת קבע תואמת RBI מבנק הודי. לחלופין, בחר השתמש בכרטיס כדי להזין פרטי כרטיס אשראי במסך הבא של Stripe.';

  @override
  String get premiumUseUpi => 'השתמש ב-UPI';

  @override
  String get premiumUseCard => 'שימוש בכרטיס';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'לא ניתן לפתוח את פורטל החיוב';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'משהו השתבש בעת פתיחת פורטל החיוב. יש לנסות שוב בעוד רגע.';

  @override
  String get premiumAlreadyVisionaryTitle => 'אתה כבר Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary כבר כולל גישה קבועה, ולכן אין צורך במנוי מתחדש. עדיין אפשר לקנות מתנות לאחרים.';

  @override
  String get premiumExistingSubscriptionTitle => 'המנוי כבר קיים';

  @override
  String get premiumExistingSubscriptionBody =>
      'מצאנו מנוי קיים של Fluxer Plutonium עבור חשבון זה. נהלו אותו בפורטל החיוב המאובטח כדי לעדכן פרטי תשלום או לבדוק את סטטוס החידוש. אם שילמתם זה עתה, המתינו דקה ופתחו מחדש את הדף הזה.';

  @override
  String get premiumPurchasesDisabledTitle => 'רכישות אינן זמינות';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'הרכישות מושבתות עבור חשבון זה. צור קשר עם $supportEmail אם זה נראה שגוי.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'הרכישות מושבתות עבור חשבון זה. צור קשר עם מנהלי המערכת של המופע הזה אם זה נראה שגוי.';

  @override
  String get premiumClaimAccountToPurchase =>
      'אמת את חשבונך כדי לרכוש Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'עליך לאמת את כתובת הדוא\"ל שלך לפני שתוכל לרכוש Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'קהילות';

  @override
  String get premiumPerkMessageCharacterLimit => 'מגבלת תווים בהודעה';

  @override
  String get premiumPerkBookmarkedMessages => 'הודעות בסימניות';

  @override
  String get premiumPerkFileUploadSize => 'גודל קובץ להעלאה';

  @override
  String get premiumPerkUseAnimatedEmojis => 'שימוש באימוג\'י מונפשים';

  @override
  String get premiumPerkVideoQuality => 'איכות וידאו';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'תמונות פרופיל ובאנרים מונפשים';

  @override
  String get premiumPerkEarlyAccess => 'גישה מוקדמת לתכונות חדשות';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'עד 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly או $yearly';
  }

  @override
  String get storePlutoniumMonthSuffix => '/חודש';

  @override
  String get storePlutoniumYearSuffix => '/שנה';

  @override
  String get storePlutoniumPriceOr => 'או';

  @override
  String get storePlutoniumEmojiTitle => 'האימוג\'ים שלך, בכל מקום';

  @override
  String get storePlutoniumEmojiBody =>
      'הבא אמוג\'יז ומדבקות מותאמים אישית מכל אחת מהקהילות שלך לכל צ\'אט וקהילה שבהם אתה נמצא.';

  @override
  String get storePlutoniumProfileTitle => 'פרופיל שיבלוט';

  @override
  String get storePlutoniumProfileBody =>
      'קבל תמונת פרופיל ובאנר מונפשים, תג מנוי, תגית בת ארבע ספרות לבחירתך אחרי שם המשתמש שלך*, ופרופיל נפרד לכל קהילה.';

  @override
  String get storePlutoniumFilesTitle => 'שלח קבצים עד 500 מ״ב';

  @override
  String get storePlutoniumFilesBody =>
      'שתף סרטונים באורך מלא וקבצים גדולים מבלי לכווץ אותם קודם. חשבונות חינמיים יכולים לשלוח עד 25 מגה-בייט.';

  @override
  String get storePlutoniumStreamTitle => 'שדר ב-4K ב-60 FPS';

  @override
  String get storePlutoniumStreamBody =>
      'שתף את המסך או המצלמה שלך באיכות של עד 4K ב-60 פריימים לשנייה. חשבונות חינמיים משדרים באיכות של עד 720p ב-30.';

  @override
  String get storePlutoniumStreamTitleIos => 'שידור באיכות גבוהה יותר';

  @override
  String get storePlutoniumStreamBodyIos =>
      'שתף את המסך או המצלמה שלך באיכות של עד 1080p ב-60 פריימים לשנייה באפליקציה, ועד 4K ב-60 באפליקציה למחשב. חשבונות חינמיים משדרים באיכות של עד 720p ב-30.';

  @override
  String get storePlutoniumManageHeading => 'המנוי שלך';

  @override
  String get storePlutoniumCompareTitle => 'השווה בין חינם ל-Plutonium';

  @override
  String get storePlutoniumCompareMobileNote =>
      'לא כל התכונות האלה זמינות באפליקציה לנייד. חלקן זמינות רק במחשב שולחני.';

  @override
  String get storePlutoniumNotAvailable => 'לא זמין';

  @override
  String get storePlutoniumAvailable => 'זמינה';

  @override
  String get storePlutoniumCompareTag =>
      'בחר את המספר בן 4 הספרות אחרי שם המשתמש שלך*';

  @override
  String get storePlutoniumCompareProfile => 'פרופיל נפרד לכל קהילה';

  @override
  String get storePlutoniumCompareBadge => 'תג מנוי בפרופיל שלך';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'רקעים לשיחות וידאו שתוכל לשמור';

  @override
  String get storePlutoniumCompareCommunities => 'קהילות שתוכל להצטרף אליהן';

  @override
  String get storePlutoniumCompareCharacters => 'תווים בהודעה בודדת';

  @override
  String get storePlutoniumCompareBookmarks => 'הודעות שניתן לשמור בסימניות';

  @override
  String get storePlutoniumCompareUpload => 'הקובץ הגדול ביותר שניתן להעלות';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'פריטי מדיה שתוכל לשמור למועד מאוחר יותר';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'השתמש באימוג\'י מונפשים בהודעות';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'השתמש באימוג\'י ומדבקות מותאמים אישית בכל קהילה';

  @override
  String get storePlutoniumCompareVideo => 'איכות שיחות וידאו ושיתוף מסך';

  @override
  String get storePlutoniumCompareAvatar => 'תמונת פרופיל וכרזת פרופיל מונפשות';

  @override
  String get storePlutoniumCompareEarlyAccess => 'גישה מוקדמת לתכונות חדשות';

  @override
  String get storePlutoniumCompareThemes =>
      'ערכות נושא מותאמות אישית לאפליקציה';

  @override
  String get storePlutoniumVideoFree => 'עד 720p ב-30 FPS';

  @override
  String get storePlutoniumVideoPlutonium => 'עד 4K ב-60 FPS';

  @override
  String get storePlutoniumVideoPlutoniumIos =>
      'עד 1080p ב-60 FPS באפליקציה, עד 4K ב-60 FPS במחשב';

  @override
  String get storePlutoniumTagFootnote =>
      'ניתן לבחור תגית שאין לאף אחד אחר עם אותו שם משתמש. שמות משתמש אינם תלויי רישיות, כך ש-Mina#4821 ו-mina#4821 נחשבים זהים. התגית #0000 שמורה לחברי Fluxer Visionary.';

  @override
  String get storePlutoniumTagFootnoteIos =>
      'אפשר לבחור רק תגית שאין לאף אחד אחר עם אותו שם משתמש. שמות משתמש אינם תלויי רישיות, ולכן Mina#4821 ו-mina#4821 נחשבים לאותו שם.';

  @override
  String get storePlutoniumLearnVisionary => 'למידע נוסף על Visionary.';

  @override
  String get storePlutoniumDonatePrompt =>
      'רק רוצה לתמוך בפיתוח הקוד הפתוח של Fluxer? ';

  @override
  String get storePlutoniumDonateLink => 'לתרום במקום זאת.';

  @override
  String get storePlutoniumHighlightsLead => 'המינוי מממן את Fluxer ופותח';

  @override
  String get storePlutoniumHighlightEmoji =>
      'אימוג\'י ומדבקות מותאמים אישית בכל צ\'אט';

  @override
  String get storePlutoniumHighlightProfile =>
      'פרופיל מונפש, תג ומספר 4-ספרתי מותאם אישית';

  @override
  String get storePlutoniumHighlightFiles => 'העלאות עד 500 מגה-בייט';

  @override
  String get storePlutoniumHighlightMessages =>
      'שליחת הודעות באורך של עד 4,000 תווים';

  @override
  String get storePlutoniumHighlightCommunityProfile => 'פרופיל נפרד לכל קהילה';

  @override
  String get storePlutoniumHighlightsMore => 'ועוד';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'מתחדש אוטומטית דרך Google Play עד שתבטל.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'מתחדש אוטומטית דרך App Store עד לביטול.';

  @override
  String get storePlutoniumAppleEula =>
      'תנאי השימוש הסטנדרטיים של Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'שחזור רכישות';

  @override
  String get storePlutoniumRestoreDone => 'המנוי שלך ל-Plutonium שוחזר.';

  @override
  String get storePlutoniumRestoreNothing =>
      'אין מנוי Plutonium לשחזור עבור ה-Apple Account הזה.';

  @override
  String get storePlutoniumRestoreFailed =>
      'לא ניתן היה לשחזר רכישות. נסה שוב בעוד רגע.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'כבר יש לך מנוי ל-Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'ה-Apple Account במכשיר הזה כבר משלם על Plutonium בחשבון Fluxer אחר.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium לא נוסף';

  @override
  String get storePlutoniumClaimFailedBody =>
      'ה-App Store אישר את הרכישה שלך, אבל לא ניתן היה להוסיף את Plutonium לחשבון הזה. הקש על \"שחזור רכישות\" כדי לנסות שוב, או פנה לתמיכה אם זה עדיין לא עובד.';

  @override
  String storePlutoniumSavePercent(int percent) {
    return 'חסוך $percent%';
  }

  @override
  String get storePlutoniumWaiting =>
      'הרכישה התקבלה. Plutonium יופיע כאן לאחר הפעלתו.';

  @override
  String get storePlutoniumApprovalPending =>
      'הרכישה שלך ממתינה לאישור. Plutonium יתווסף לחשבון שלך ברגע שהיא תאושר.';

  @override
  String get storePlutoniumLoadFailed =>
      'לא ניתן היה לטעון את התוכניות של Plutonium. בדוק את החיבור שלך ונסה שוב.';

  @override
  String get storePlutoniumRetry => 'נסה שוב';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary כבר כולל גישה קבועה, כך שאין צורך במנוי חוזר.';

  @override
  String get userSettingsNavPrivacyDashboard => 'לוח הבקרה של פרטיות';

  @override
  String get userSettingsNavAuthorizedApps => 'אפליקציות מורשות';

  @override
  String get userSettingsNavBlockedUsers => 'משתמשים חסומים';

  @override
  String get userSettingsNavLinkedDevices => 'מכשירים מקושרים';

  @override
  String get userSettingsNavConnections => 'חיבורים';

  @override
  String get userSettingsNavLookAndFeel => 'מראה ותחושה';

  @override
  String get userSettingsNavAccessibility => 'נגישות';

  @override
  String get userSettingsNavChat => 'צ\'אט';

  @override
  String get userSettingsNavAudioAndVideo => 'שמע ווידאו';

  @override
  String get userSettingsNavShortcuts => 'קיצורי דרך';

  @override
  String get audioAndVideoAudioSectionTitle => 'שמע';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'הגדר את המיקרופון, הרמקולים ועיבוד הקול שלך.';

  @override
  String get audioAndVideoVideoSectionTitle => 'וידאו';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'הגדר את איכות המצלמה ושיתוף המסך שלך.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => 'התנהגות בשיחה';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'שליטה בהנחיות אישור במהלך שיחות קול ווידאו.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'התקן קלט';

  @override
  String get audioAndVideoOutputDeviceLabel => 'התקן פלט';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'ברירת מחדל';

  @override
  String get audioAndVideoUseSpeakerLabel => 'השתמש ברמקול';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'כשהאפשרות כבויה, השמע יופעל דרך השפופרת או אוזניות מחוברות.';

  @override
  String get audioAndVideoInputVolumeLabel => 'עוצמת קלט';

  @override
  String get audioAndVideoOutputVolumeLabel => 'עוצמת פלט';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'עיבוד קולי';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'קול ממוקד';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'מומלץ. מנקה את המיקרופון שלך לדיבור ברור.';

  @override
  String get audioAndVideoDirectInputLabel => 'קלט ישיר';

  @override
  String get audioAndVideoDirectInputDescription =>
      'שולח את האודיו שלך ללא שינוי. מומלץ אם אתה משתמש בתוכנת אודיו חיצונית.';

  @override
  String get audioAndVideoCustomProfileLabel => 'מותאם אישית';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'התאם כל הגדרה בעצמך: דיכוי רעשים, ביטול הד והגברה.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'דיכוי רעשים';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'ללא';

  @override
  String get audioAndVideoEchoCancellationLabel => 'ביטול הד';

  @override
  String get audioAndVideoAutomaticGainControlLabel => 'בקרת הגברה אוטומטית';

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
  String get audioAndVideoMicTestSectionTitle => 'בדיקת מיקרופון';

  @override
  String get audioAndVideoMicTestStartLabel => 'התחל בדיקת מיקרופון';

  @override
  String get audioAndVideoMicTestStopLabel => 'עצור בדיקת מיקרופון';

  @override
  String get audioAndVideoCameraLabel => 'מצלמה';

  @override
  String get audioAndVideoMirrorCameraLabel => 'שיקוף מצלמה';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'איכות מצלמה';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle => 'איכות שיתוף מסך';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'קצב פריימים';

  @override
  String get audioAndVideoFrameRate15Label => '15 פריימים לשנייה';

  @override
  String get audioAndVideoFrameRate30Label => '30 פריימים לשנייה';

  @override
  String get audioAndVideoFrameRate60Label => '60 פריימים לשנייה';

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
  String get audioAndVideoSkipHideOwnCameraConfirmLabel =>
      'אל תשאל כשמסתיר/ה את המצלמה שלי';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'אל תשאל כשאני מסתיר את שיתוף המסך שלי';

  @override
  String get userSettingsNavNotifications => 'התראות';

  @override
  String get notificationsGeneralSectionTitle => 'כללי';

  @override
  String get notificationsEnableNotificationsLabel => 'הפעלת התראות';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'קבל התראות כשאתה מקבל הודעות. ייתכן שתצטרך לאפשר התראות עבור $productName בהגדרות המכשיר שלך. לבקרת התראות לפי ערוץ/קהילה, פתח את הגדרות ההתראות מתפריט הקהילה.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'הפעלת התראות בשולחן העבודה';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'משתמש במרכז ההתראות של מערכת ההפעלה. לבקרת התראות לפי ערוץ/קהילה, לחץ לחיצה ימנית על סמל קהילה ופתח את הגדרות ההתראות.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'זמן קצוב לאי-פעילות של התראות דחיפה';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName נמנע משליחת התראות דחיפה למכשירים הניידים שלך כשאתה ליד המחשב. בחר כמה זמן עליך להיות לא פעיל במחשב לפני שתתחיל לקבל התראות דחיפה.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute דקה';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes דקות';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => 'העדפת אזכור';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'העדפת אזכור בתגובה';

  @override
  String get notificationsMentionNoPreferenceName => 'ללא העדפה';

  @override
  String get notificationsMentionNoPreferenceDescription =>
      'יש לכבד את כוונת השולח, ללא אזהרה כשהוא מחליף את אזכור ה-@';

  @override
  String get notificationsMentionPreferMentionName => 'העדפת אזכור ב-@';

  @override
  String get notificationsMentionPreferMentionDescription =>
      'כברירת מחדל, תגובות יאזכרו אותך ב-@, והשולח יקבל אזהרה אם יבטל זאת';

  @override
  String get notificationsMentionPreferNoMentionName => 'העדפה ללא אזכור ב-@';

  @override
  String get notificationsMentionPreferNoMentionDescription =>
      'כברירת מחדל, תגובות ישמיטו את האזכור ב-@, והשולח יקבל אזהרה אם יפעיל אותו';

  @override
  String get notificationsTtsSectionTitle => 'התראות טקסט לדיבור';

  @override
  String get notificationsTtsEnableCommandLabel => 'הפעלת השמעת דיבור /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'אפשר ל-/tts להקריא את ההודעה שלך בקול. השבתת ההגדרה משאירה את הפקודות האלה כטקסט רגיל.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'התאם את מהירות ההשמעה ב ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'נגישות';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle => 'הקראת הודעות אוטומטית';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'ממיר תוכן נכנס לדיבור, בין אם הגיע מ-/tts ובין אם לא.';

  @override
  String get notificationsTtsModeAllChannelsName => 'כל הערוצים';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'הקראת כל הודעה נכנסת, ללא קשר לערוץ הפתוח.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'ערוץ פעיל בלבד';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'מקריא רק את הערוץ שאתה צופה בו. הקריינות עוקבת אחריך בין הערוצים.';

  @override
  String get notificationsTtsModeNeverName => 'ללא הקראה אוטומטית';

  @override
  String get notificationsTtsModeNeverDescription =>
      'לא מקריא דבר אלא אם מישהו מפעיל /tts באופן ידני.';

  @override
  String get notificationsTtsModeAriaLabel => 'הקראת כל ההודעות בקול רם';

  @override
  String get notificationsSoundsSectionTitle => 'צלילים';

  @override
  String get notificationsMasterVolumeLabel => 'עוצמת קול ראשית';

  @override
  String get notificationsMasterVolumeDescription =>
      'קובע את העוצמה לכל אפקט קולי. הגדרות ספציפיות לצלילים בודדים יתעלמו מהגדרה זו.';

  @override
  String get notificationsResetToDefaultVolume => 'איפוס לעוצמת ברירת המחדל';

  @override
  String get notificationsDisableAllSoundsLabel => 'השבתת כל צלילי ההתראות';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'הגדרות צלילי ההתראות הקיימות שלך יישמרו.';

  @override
  String get notificationsShowMoreSoundEffects => 'הצג יותר אפקטים קוליים';

  @override
  String get notificationsShowFewerSoundEffects => 'הצג פחות אפקטים קוליים';

  @override
  String get notificationsPreviewSound => 'השמעת צליל';

  @override
  String get notificationsPerSoundVolumeTitle => 'עוצמת קול לכל צליל';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'הגדר עוצמת קול מותאמת אישית לצלילים ספציפיים. צלילים ללא הגדרה מותאמת פועלים לפי עוצמת הקול הראשית.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'הגדרות עוצמת קול מותאמות אישית פעילות: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'בהתאם להגדרות הראשיות • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'איפוס $label לעוצמת קול ראשית';
  }

  @override
  String get notificationsResetAllOverrides =>
      'איפוס כל ההגדרות המותאמות אישית';

  @override
  String notificationsMuteSound(String label) {
    return 'השתק $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'בטל השתקה של $label';
  }

  @override
  String get notificationsSoundMessage => 'התראות על הודעות קהילה';

  @override
  String get notificationsSoundDirectMessage => 'התראות על הודעות פרטיות';

  @override
  String get notificationsSoundSameChannelMessage =>
      'התראות על הודעות מהערוץ הנוכחי';

  @override
  String get notificationsSoundMute => 'השתקת מיקרופון';

  @override
  String get notificationsSoundUnmute => 'ביטול השתקת מיקרופון';

  @override
  String get notificationsSoundDeaf => 'השתקת שמע';

  @override
  String get notificationsSoundUndeaf => 'ביטול השתקת שמע';

  @override
  String get notificationsSoundUserJoin => 'משתמש מצטרף לערוץ';

  @override
  String get notificationsSoundUserLeave => 'משתמש עוזב ערוץ';

  @override
  String get notificationsSoundUserMove => 'המשתמש העביר את הערוץ';

  @override
  String get notificationsSoundViewerJoin => 'צופה מצטרף לשידור';

  @override
  String get notificationsSoundViewerLeave => 'הצופה עזב את השידור';

  @override
  String get notificationsSoundVoiceDisconnect => 'השיחה הקולית נותקה';

  @override
  String get notificationsSoundIncomingRing => 'שיחה נכנסת';

  @override
  String get notificationsSoundCameraOn => 'מצלמה פועלת';

  @override
  String get notificationsSoundCameraOff => 'מצלמה כבויה';

  @override
  String get notificationsSoundScreenShareStart => 'שיתוף מסך התחיל';

  @override
  String get notificationsSoundScreenShareStop => 'שיתוף מסך הופסק';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'לא ניתן לעדכן את פסק הזמן של התראות דחיפה. נסה שוב.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'לא ניתן לעדכן את העדפת האזכור. נסה שוב.';

  @override
  String get notificationsPermissionDeniedTitle => 'ההתראות חסומות';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'לא ניתן היה להפעיל התראות. אפשר הרשאת התראות כדי להמשיך.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'ספק Push';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'מפיץ';

  @override
  String get notificationsPushDeliveryDistributorNone => 'לא נבחר';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle => 'בחירת מפיץ';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'שינוי מפיץ ה-Push';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'שער';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow this app to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'ממסר Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'בשימוש';

  @override
  String get notificationsPushDeliveryRelayOff => 'כבוי';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'לא בשימוש';

  @override
  String get notificationsPushRelaySectionTitle => 'ממסר התראות דחיפה';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider מספקת התראות דחיפה רק דרך השירות שלה, ולכן ההתראות למכשיר הזה עוברות דרך הממסר של Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'שימוש בממסר הדחיפה של Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'כיבוי האפשרות הזו מסיר את רישום הדחיפה של המכשיר, והוא יפסיק לקבל התראות דחיפה.';

  @override
  String get pushRelayConsentTitle => 'ממסר התראות דחיפה';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider מספקת התראות דחיפה רק דרך השירות שלה, ולכן ההתראות למכשיר הזה עוברות דרך הממסר של Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'יש לאשר את ';

  @override
  String get pushRelayConsentNoticeLink => 'הודעת הפרטיות של ממסר הדחיפה';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' כדי להפעיל התראות דחיפה במכשיר הזה. צריך לאשר פעם אחת בלבד לכל מכשיר.';

  @override
  String get pushRelayConsentAgree => 'אישור והמשך';

  @override
  String get pushRelayConsentDecline => 'לא עכשיו';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'שפה ושעה';

  @override
  String get languageAndTimeLanguageSectionTitle => 'שפת ממשק';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'בחר את השפה שתשמש בכל האפליקציה';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'פורמט שעה';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'בחר כיצד יוצג הזמן ברחבי האפליקציה';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'בחירת פורמט שעה';

  @override
  String get languageAndTimeTimeFormatAuto => 'אוטומטי';

  @override
  String get languageAndTimeTimeFormat12Hour => 'שעון 12 שעות';

  @override
  String get languageAndTimeTimeFormat24Hour => 'שעון 24 שעות';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'תבנית השעה לפי שפת האפליקציה: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'תבנית השעה של המערכת: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'השתמש בהגדרות המערכת עבור פורמט השעה';

  @override
  String get languageAndTimeTimeFormatSyncFailed => 'שגיאה בעדכון פורמט השעה';

  @override
  String get userSettingsNavDefaultApps => 'אפליקציות ברירת מחדל';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'דפדפן אינטרנט';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'בחר באיזה דפדפן להשתמש כשאתה מקיש על קישור.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'אם אפליקציה מותקנת עבור אתר, קישורים ייפתחו באפליקציה זו תחילה.';

  @override
  String get defaultAppsWebBrowserInApp => 'דפדפן מובנה';

  @override
  String get defaultAppsWebBrowserExternal => 'דפדפן חיצוני';

  @override
  String get userSettingsNavAppIcon => 'סמל האפליקציה';

  @override
  String get appIconSectionTitle => 'סמל האפליקציה';

  @override
  String get appIconSectionDescription =>
      'בחר איזה אייקון יופיע במסך הבית שלך.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'בחר איזה אייקון יופיע במסך הבית שלך. שינוי האייקון מפעיל מחדש את האפליקציה.';

  @override
  String get appIconAndroidChangeTitle => 'לשנות את אייקון האפליקציה?';

  @override
  String appIconAndroidChangeDescription(String productName) {
    return '$productName will restart to apply the new home screen icon.';
  }

  @override
  String get appIconAndroidChangeConfirm => 'שינוי אייקון';

  @override
  String get appIconOptionDefault => 'ברירת מחדל';

  @override
  String get appIconOptionStarfield => 'שדה כוכבים';

  @override
  String get appIconOptionSweden => 'שוודיה';

  @override
  String get appIconOptionGreyscale => 'גווני אפור';

  @override
  String get appIconOptionRainbow => 'קשת';

  @override
  String get appIconOptionWaves => 'גלים';

  @override
  String get appIconOptionChromaticAberration => 'סטייה כרומטית';

  @override
  String get appIconOptionDefaultBrutalist => 'ברוטליסטי';

  @override
  String get appIconOptionGreyscaleBrutalist => 'ברוטליסטי בגווני אפור';

  @override
  String get appIconUnsupported => 'שינוי סמל האפליקציה אינו זמין במכשיר זה.';

  @override
  String get userSettingsNavAdvanced => 'מתקדם';

  @override
  String get advancedPerformanceReportingTitle => 'דיווח ביצועים';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Share crash and performance data to help fix bugs in this app. This is off by default.';

  @override
  String get advancedPerformanceReportingLabel => 'שלח דוחות קריסה וביצועים';

  @override
  String get advancedCrashReportingDescription =>
      'Reports go to the error tracker this build was set up with, even when you\'re signed in to another instance. They\'re linked to a random ID for this install and don\'t include your account ID, instance names or message content.';

  @override
  String get observabilityReportingConsentTitle => 'עזור לתקן קריסות';

  @override
  String get observabilityReportingConsentSubtitle =>
      'The app closed unexpectedly. Sending a crash report helps us find and fix the problem faster.';

  @override
  String get observabilityReportingConsentBody =>
      'Reports include crash logs, errors, performance data, network request timings and the screens and taps that led up to a problem, linked to a random ID for this install. They never include message content, and they go only to the error tracker this build was set up with. You can turn this off at any time.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'כדי להפעיל מאוחר יותר, פתח הגדרות ← מתקדם ← $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'שליחת דוחות קריסה';

  @override
  String get observabilityReportingConsentDecline => 'אל תשאל שוב';

  @override
  String get observabilityReportingConsentNotNow => 'לא עכשיו';

  @override
  String get advancedSettingsConfigure => 'הגדרות מתקדמות';

  @override
  String get advancedSettingsCategoryPrivacy => 'פרטיות';

  @override
  String get advancedSettingsCategoryAppearance => 'מראה';

  @override
  String get advancedSettingsCategoryAccessibility => 'נגישות';

  @override
  String get advancedSettingsCategoryChat => 'צ\'אט';

  @override
  String get advancedSettingsCategoryMedia => 'מדיה';

  @override
  String get advancedSettingsCategoryVoice => 'קולי';

  @override
  String get advancedSettingsCategoryDeveloper => 'מפתח';

  @override
  String get advancedSettingEnableTextSelectionLabel => 'הפעלת בחירת טקסט';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'אפשר לבחור טקסט באפליקציה';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'הפעל תמונות ממוזערות לניווט בסרטון';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'תמונה ממוזערת או פריים חי בזמן גלילה בסרטון';

  @override
  String get advancedSettingHapticFeedbackLabel => 'משוב הפטי';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'משוב רטט להקשות ופעולות. לא יסונכרן בין מכשירים.';

  @override
  String get advancedSettingShowNekoLabel => 'הצג נקו';

  @override
  String get advancedSettingShowNekoDescription =>
      'חתול נקו שרודף אחרי הסמן שלך';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'הצג את ניקו בשדה הקלט של הצ\'אט שלך';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'אנימציית זום בהפעלה';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'כווץ את הלוגו החוצה בעת יציאה ממסך הפתיחה';

  @override
  String get advancedSettingSplashQuotesLabel => 'ציטוטים במסך הפתיחה';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'הצגת ציטוט אקראי במסך הפתיחה. לא מסתנכרן בין מכשירים.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'רמזי מקלדת';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'רמזים לקיצורי מקלדת בתיאורי כלים';

  @override
  String get advancedSettingEnableFavoritesLabel => 'הפעלת מועדפים';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'הצג מועדפים בכל האפליקציה';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'התנהגות הצטרפות לערוץ קולי';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'אישור או לחיצה כפולה להצטרפות לערוץ קולי בקהילה';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'דרושה לחיצה כפולה כדי להצטרף לערוצי קול';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'אישור לפני הצטרפות לערוצי קול';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'שליחה אוטומטית של קובצי GIF עם הבחירה';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'שליחה אוטומטית של קובצי GIF מהבורר ללא אישור';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'שמירת קובצי GIF מועדפים כמדיה שמורה';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'בחר כיצד יישמרו קובצי ה-GIF המועדפים המסומנים בכוכב';

  @override
  String get advancedSettingMediaButtonsLabel => 'כפתורי מדיה';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'התאמה אישית של הכפתורים והמחוונים שמופיעים על קבצי מדיה מצורפים והטמעות';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'העלה קבצים מצורפים לפני השליחה';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'התחלת העלאת קבצים מצורפים ברגע שהם נוספים לשדה ההודעה';

  @override
  String get advancedSettingStripTrackingLabel =>
      'הסרת פרמטרי מעקב מכתובות URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'הסרה אוטומטית של פרמטרי מעקב מכתובות URL בהודעות שאתה שולח';

  @override
  String get advancedSettingTrustAllLinksLabel => 'בטח בכל הקישורים החיצוניים';

  @override
  String get advancedSettingSearchEnginesLabel => 'מנועי חיפוש';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'הגדר מנועי חיפוש שישמשו בעת בחירת טקסט';

  @override
  String get advancedSettingTranslatorsLabel => 'מתרגמים';

  @override
  String get advancedSettingTranslatorsDescription =>
      'הגדר ספקי תרגום המשמשים לתרגום טקסט שנבחר';

  @override
  String get advancedSettingReverseImageSearchLabel => 'חיפוש תמונה הפוך';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'ספקי חיפוש תמונה הפוך';

  @override
  String get advancedSettingMessageActionBarLabel => 'שורת פעולות להודעה';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'התאמה אישית של סרגל הפעולות שמופיע כשמרחפים מעל הודעות';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'השלמה אוטומטית של ביטויים';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'בחר מה יופיע כשאתה מקליד נקודתיים בתיבת ההודעה';

  @override
  String get advancedSettingInputButtonsLabel => 'כפתורי שדה ההודעה';

  @override
  String get advancedSettingInputButtonsDescription =>
      'בחר אילו כפתורים יוצגו בתיבת ההודעה';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'גלול לתחתית בעת שליחת הודעה';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'בחר כיצד הצ\'אט יתקדם לאחר שליחת הודעה';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'דלג על אישור \"סמן הכל כנקרא\"';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'סמן את כל ערוצי תיבת הדואר הנכנס שלא נקראו כנקראים באופן מיידי, ללא בקשת אישור';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'להסתיר ערוצים מושתקים כברירת מחדל';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'הסתר ערוצים שהשתקת מסרגלי הצד של הקהילה';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'הצג חיווי GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'הצגת חיווי תפוגת קובץ מצורף';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'הצגת כפתור המחיקה';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'הצג כפתור הורדה';

  @override
  String get advancedSettingShowMediaFavoriteLabel => 'הצגת כפתור מועדפים';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'הצגת כפתור הסתרת תצוגות מקדימות';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'הצגת סרגל פעולות ההודעה';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'הצג רק את כפתור \'עוד\'';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'הצגת ריאקציות מהירות';

  @override
  String get advancedSettingEnableShiftToExpandLabel => 'הפעל Shift כדי להרחיב';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'הצגת אימוג\'י ברירת מחדל בהשלמה אוטומטית של ביטויים';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'הצגת אימוג\'י מותאמים אישית בהשלמה אוטומטית של ביטויים';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'הצגת מדבקות בהשלמה אוטומטית של ביטויים';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'הצגת מדיה שמורה בהשלמה אוטומטית של ביטויים';

  @override
  String get advancedSettingShowGifsButtonLabel => 'הצגת כפתור ה-GIF';

  @override
  String get advancedSettingShowMediaButtonLabel => 'הצגת כפתור המדיה';

  @override
  String get advancedSettingShowStickersButtonLabel => 'הצגת כפתור המדבקות';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'הצגת לחצן אימוג\'י';

  @override
  String get advancedSettingShowSendButtonLabel => 'הצגת כפתור השליחה';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'הצגת התראות על מכשירים חדשים';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'הצגת בקשה כשמתחבר התקן שמע חדש';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'בקרות עוצמת הקול של החיבור';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'הצג פקדי עוצמת קול למשתתפים לפי מכשיר בתפריטי קול';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'התנהגות תצוגה מקדימה של שיתוף מסך';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'תצוגה מקדימה, פתיחה בחלון נפרד והתנהגות התמונה הממוזערת של השידור';

  @override
  String get advancedSettingScreenShareCodecLabel => 'קודק שיתוף מסך';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'קודק וידאו לשיתוף מסך';

  @override
  String get advancedSettingScreenShareCodecAuto => 'אוטומטי (מומלץ)';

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
      'השהה את התצוגה המקדימה של שיתוף המסך שלי ברקע';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'הסתר את התמונה הממוזערת של התצוגה המקדימה של השידור שלי';

  @override
  String get advancedSettingDeveloperModeLabel => 'הפעל מצב מפתחים';

  @override
  String get advancedSettingDeveloperModeDescription => 'הפעל מצב מפתחים';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'מנוע חיפוש ברירת מחדל';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'בחר באיזה מנוע חיפוש להשתמש כברירת מחדל בעת חיפוש טקסט נבחר.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel => 'מנועי חיפוש מובנים';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'הפעלה או השבתה של מנועי חיפוש מובנים. מנועי חיפוש מופעלים יופיעו בתפריט ההקשר של ההודעה בעת בחירת טקסט.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'מנועי חיפוש מותאמים אישית';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'הוסף מנועי חיפוש משלך עם תבנית כתובת URL מותאמת אישית. השתמש ב-$query כמציין מיקום לטקסט החיפוש.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'הוספת מנוע חיפוש';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'יש להפעיל מנוע חיפוש אחד לפחות מהרשימה מטה.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'הסר מנוע חיפוש';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'מתרגם ברירת מחדל';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'בחר באיזה מתרגם להשתמש כברירת מחדל בעת תרגום טקסט נבחר.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'מתרגמים מובנים';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'הפעלה או השבתה של מתרגמים מובנים. מתרגמים מופעלים יופיעו בתפריט ההקשר של ההודעה בעת בחירת טקסט.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'מתרגמים מותאמים אישית';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'הוסף מתרגמים משלך עם תבנית כתובת URL מותאמת אישית. השתמש ב-\'$query\' כמציין מיקום לטקסט לתרגום.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'הוספת מתרגם';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'יש להפעיל לפחות מתרגם אחד למטה.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'הסר מתרגם';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'חיפוש תמונה הפוך כברירת מחדל';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'בחר באיזה שירות חיפוש תמונות הפוך להשתמש כברירת מחדל בעת חיפוש תמונה.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'חיפוש תמונות הפוך מובנה';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'הפעלה או השבתה של ספקי חיפוש תמונה הפוך מובנים. ספקים מופעלים מופיעים באפשרויות של תמונות.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'חיפוש תמונה הפוך מותאם אישית';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'הוסף ספקי חיפוש תמונה הפוך משלך עם תבנית URL מותאמת אישית. השתמש ב-\'$url\' כמחליף לכתובת ה-URL של התמונה.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'הוספת חיפוש תמונה הפוך';

  @override
  String searchProviderSearchWith(String engine) {
    return 'חיפוש באמצעות $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'תרגום באמצעות $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'יש להפעיל לפחות ספק אחד לחיפוש תמונות הפוך למטה.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'הסר חיפוש תמונה הפוך';

  @override
  String get advancedSettingAddSearchEngineTitle => 'הוספת מנוע חיפוש';

  @override
  String get advancedSettingEditSearchEngineTitle => 'עריכת מנוע חיפוש';

  @override
  String get advancedSettingAddTranslatorTitle => 'הוספת ספק תרגום';

  @override
  String get advancedSettingEditTranslatorTitle => 'עריכת ספק תרגום';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'הוספת מנוע חיפוש תמונה הפוך';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'עריכת מנוע חיפוש תמונה הפוך';

  @override
  String get advancedSettingSearchProviderNameLabel => 'שם';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'תבנית URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'מנוע החיפוש שלי';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'המתרגם שלי';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'חיפוש התמונות ההפוך שלי';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'השתמש ב-\'$query\' היכן שהטקסט לחיפוש אמור להיות מוכנס.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'השתמש ב-\'$query\' היכן שהטקסט לתרגום אמור להיות מוכנס.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'השתמש ב-\'$url\' היכן שכתובת ה-URL של התמונה אמורה להיות מוכנסת.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'נדרש שם.';

  @override
  String get advancedSettingSearchProviderUrlRequired => 'נדרשת תבנית URL.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'תבנית ה-URL חייבת להכיל את המקום להחזקת הפריט \'$query\'.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'תבנית הכתובת חייבת להכיל את המקום להחזקת הפריט \'$url\'.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'תבנית ה-URL חייבת להיות כתובת URL תקינה.';

  @override
  String get advancedSettingAddSearchProviderAction => 'הוספה';

  @override
  String get advancedSettingEditSearchProviderAction => 'עריכה';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'הסר';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'האם אתה בטוח שברצונך להסיר את $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'אפליקציות';

  @override
  String get userSettingsNavAppLogs => 'יומני אפליקציה';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'מדיניות הפרטיות של אפליקציית Fluxer';

  @override
  String get userSettingsTitle => 'הגדרות';

  @override
  String get userSettingsCopyAppInfo => 'העתקת פרטי האפליקציה';

  @override
  String get userSettingsNavDeveloperTools => 'כלי מפתחים';

  @override
  String get userSettingsNavLimitsConfig => 'הגדרות מגבלות';

  @override
  String get userSettingsNavFeatureFlags => 'דגלי תכונות';

  @override
  String get userSettingsNavHelp => 'עזרה ותמיכה';

  @override
  String get userSettingsNavWhatsNew => 'מה חדש';

  @override
  String get userSettingsJoinFluxerLabs => 'הצטרפו ל-Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'שליחת משוב';

  @override
  String get userSettingsNavAppLicenses => 'רישיונות אפליקציה';

  @override
  String get userSettingsAppLicensesDescription =>
      'תוכנות קוד פתוח בהן נעשה שימוש באפליקציה זו. האפליקציה בנויה באמצעות Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'לא ניתן היה לטעון את רישיונות האפליקציה.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count רישיונות',
      one: 'רישיון אחד',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'התנתקות';

  @override
  String get userSettingsLogOutConfirmTitle => 'להתנתק?';

  @override
  String get userSettingsLogOutConfirmDescription => 'תוכל להיכנס שוב בכל עת.';

  @override
  String get quickSwitcherTabSearch => 'חיפוש';

  @override
  String get quickSwitcherTabFriends => 'חברים';

  @override
  String get quickSwitcherSearchPlaceholder => 'חיפוש ערוצים, אנשים או קהילות';

  @override
  String get quickSwitcherSearchFriends => 'חיפוש חברים';

  @override
  String get quickSwitcherNoMatchesFound => 'לא נמצאו התאמות';

  @override
  String get quickSwitcherEmptyHint =>
      'נסה שם אחר או השתמש בקידומות @ / # / ! / * כדי לסנן תוצאות.';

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
  String get quickSwitcherSectionPeople => 'אנשים';

  @override
  String get quickSwitcherSectionGroupMessages => 'הודעות קבוצתיות';

  @override
  String get quickSwitcherSectionTextChannels => 'ערוצי טקסט';

  @override
  String get quickSwitcherSectionThreads => 'שרשורים';

  @override
  String get quickSwitcherSectionVoiceChannels => 'ערוצי קול';

  @override
  String get quickSwitcherSectionCommunities => 'קהילות';

  @override
  String get quickSwitcherSectionSettings => 'הגדרות';

  @override
  String get quickSwitcherHomeLabel => 'בית';

  @override
  String get quickSwitcherDirectMessagesLabel => 'הודעות פרטיות';

  @override
  String get quickSwitcherFavoritesLabel => 'מועדפים';

  @override
  String get quickSwitcherUserSettingsLabel => 'הגדרות משתמש';

  @override
  String get quickSwitcherNotificationsLabel => 'התראות';

  @override
  String get quickSwitcherBookmarksLabel => 'סימניות';

  @override
  String get savedMessagesEmptyTitle => 'אין סימניות';

  @override
  String get savedMessagesEmptyBody =>
      'סמן הודעות בסימניות כדי לשמור אותן למועד מאוחר יותר.';

  @override
  String get savedMessagesEndBody => 'אין עוד מה לראות כאן.';

  @override
  String get savedMessagesRemoveTooltip => 'הסר סימנייה';

  @override
  String get savedMessagesAddedToast => 'נוסף לסימניות';

  @override
  String get savedMessagesRemovedToast => 'הוסר מהסימניות';

  @override
  String get quickSwitcherMentionsLabel => 'אזכורים';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'אין חברים עדיין';

  @override
  String get quickSwitcherFriendsEmptyHint => 'הוסף חבר כדי להתחיל.';

  @override
  String get quickSwitcherFriendsNoMatchTitle => 'אין חברים שתואמים לחיפוש זה';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'נסה שם אחר.';

  @override
  String get quickSwitcherSearchAliasUser => 'משתמש';

  @override
  String get quickSwitcherSearchAliasYou => 'אתה';

  @override
  String get quickSwitcherSearchAliasDm => 'צ\'אט';

  @override
  String get quickSwitcherSearchAliasDms => 'הודעות ישירות';

  @override
  String get quickSwitcherSearchAliasMessages => 'הודעות';

  @override
  String get quickSwitcherSearchAliasFav => 'מועדפים';

  @override
  String get quickSwitcherSearchAliasStarred => 'מועדפים';

  @override
  String get quickSwitcherSearchAliasInbox => 'תיבת דואר נכנס';

  @override
  String get quickSwitcherSearchAliasSaved => 'נשמר';

  @override
  String get uiClose => 'סגירה';

  @override
  String get chatJumpToBottom => 'קפוץ לתחתית';

  @override
  String get chatUnreadDividerNew => 'חדש';

  @override
  String get uiConfirm => 'אישור';

  @override
  String get uiUnderstood => 'הבנתי';

  @override
  String get uiLoading => 'טוען';

  @override
  String get uiSearch => 'חיפוש';

  @override
  String get uiStartCall => 'התחלת שיחה';

  @override
  String get uiStartVideoCall => 'התחלת שיחת וידאו';

  @override
  String get uiPlay => 'הפעל';

  @override
  String get uiPause => 'השהה';

  @override
  String get uiDownload => 'הורדה';

  @override
  String get uiMoreActions => 'פעולות נוספות';

  @override
  String get uiUnsavedChanges => 'שינויים שלא נשמרו';

  @override
  String get uiReset => 'איפוס';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'פתח בורר צבעים';

  @override
  String get uiSelectPlaceholder => 'בחר';

  @override
  String get uiSearchPlaceholder => 'חיפוש';

  @override
  String get uiNoOptionsFound => 'לא נמצאו אפשרויות';

  @override
  String get uiDismissNotification => 'סגור התראה';

  @override
  String get uiColorPickerTitle => 'בורר צבעים';

  @override
  String get mentionConfirmTitle => 'להזכיר את כולם?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'זה יתריע ל-$count חברים. להמשיך?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'הודעה זו תשלח ל-$count מחברי הקבוצה שנמצאים כעת ברשת. להמשיך?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'זה יתריע ל-$count חברים עם התפקיד $roleName. להמשיך?';
  }

  @override
  String get mentionConfirmButton => 'אזכור';

  @override
  String get composerEmojiUnavailable => 'אי אפשר להשתמש באימוג\'י הזה כאן.';

  @override
  String get instanceUrlLabel => 'כתובת ה-URL של המופע';

  @override
  String get instanceUrlPlaceholder => 'chat.example.org';

  @override
  String get instanceUrlHelper =>
      'Enter the exact address of the instance you want to use, such as chat.example.org or 203.0.113.5:8443.';

  @override
  String get resetToDefaultInstance => 'Reset to default instance';

  @override
  String get instanceConnect => 'התחבר';

  @override
  String get instanceConnecting => 'מתחבר…';

  @override
  String get instanceConnectFailed => 'נכשל החיבור למופע';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'לא הצלחנו להתחבר אל $domain. נסה שוב.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'לא ניתן לקרוא את התצורה של המופע הזה. בדוק את הכתובת ונסה שוב.';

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
  String get instanceCompatibilityTitle => 'לא ניתן להשתמש במופע הזה';

  @override
  String get instanceCompatibilityRetry => 'נסה שוב';

  @override
  String get instanceCompatibilityUpdateApp => 'עדכן את האפליקציה';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'בדוק את דף הסטטוס לקבלת עדכונים.';

  @override
  String get instanceCompatibilityStatusPageLink => 'דף הסטטוס';

  @override
  String get recentInstances => 'מופעים אחרונים';

  @override
  String removeRecentInstance(String domain) {
    return 'הסר את $domain מהמופעים האחרונים';
  }

  @override
  String get instanceSheetTitle => 'התחבר למופע';

  @override
  String get changeInstance => 'שנה';

  @override
  String get instanceConnectionRequired => 'התחבר/י לשרת כדי להיכנס';

  @override
  String get guildNavbarDirectMessages => 'הודעות פרטיות';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'גילוי קהילות';

  @override
  String get discoveryExplore => 'גילוי';

  @override
  String get discoveryExplorePublicCommunities => 'חקור קהילות ציבוריות';

  @override
  String get discoveryListingSubheading =>
      'רוצים לרשום את הקהילה שלכם כאן? הגישו בקשה אם אתם עומדים בדרישות בהגדרות הקהילה שלכם > גילוי.';

  @override
  String get discoverySearchCommunities => 'חיפוש קהילות';

  @override
  String get discoveryFilterByLanguage => 'סינון לפי שפה';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'כל השפות';

  @override
  String get discoveryAllCategories => 'הכל';

  @override
  String get discoveryCategoryGaming => 'גיימינג';

  @override
  String get discoveryCategoryMusic => 'מוזיקה';

  @override
  String get discoveryCategoryEntertainment => 'בידור';

  @override
  String get discoveryCategoryEducation => 'חינוך';

  @override
  String get discoveryCategoryScienceAndTechnology => 'מדע וטכנולוגיה';

  @override
  String get discoveryCategoryContentCreator => 'יוצר תוכן';

  @override
  String get discoveryCategoryAnimeAndManga => 'אנימה ומנגה';

  @override
  String get discoveryCategoryMoviesAndTv => 'סרטים וטלוויזיה';

  @override
  String get discoveryCategoryOther => 'אחר';

  @override
  String get discoveryNoCommunitiesMatch => 'אין קהילות תואמות.';

  @override
  String get discoveryJoinCommunity => 'הצטרפות לקהילה';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'הצטרפת';

  @override
  String discoveryOnlineCount(String count) {
    return '$count מחוברים';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString חברים',
      one: 'חבר אחד',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'אין תיאור.';

  @override
  String get discoveryCommunities => 'קהילות';

  @override
  String get discoveryJoinErrorGenericTitle => 'לא ניתן להצטרף לקהילה זו';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'משהו השתבש. יש לנסות שוב בעוד רגע.';

  @override
  String get discoveryJoinErrorFullTitle => 'הקהילה הזו מלאה';

  @override
  String get discoveryJoinErrorFullMessage =>
      'הקהילה הזו הגיעה למגבלת החברים שלה, כך שאינך יכול להצטרף כרגע.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => 'הגעת למגבלת הקהילות';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'הגעת למספר הקהילות המקסימלי. עזוב קהילה אחת ונסה שוב.';

  @override
  String get discoveryJoinErrorBannedTitle => 'אינך יכול להצטרף לקהילה זו';

  @override
  String get discoveryJoinErrorBannedMessage => 'נחסמת מהקהילה הזו.';

  @override
  String get discoveryJoinErrorNotAvailableTitle => 'הקהילה הזו אינה זמינה עוד';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'ייתכן שהקהילה יצאה מגילוי או ביטלה הצטרפות של משתמשים חדשים. רענן את הדף ולא תראה אותה שוב.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'אתה פועל מהר מדי';

  @override
  String get discoveryJoinErrorRateLimitMessage => 'יש להמתין רגע ולנסות שוב.';

  @override
  String get guildNavbarAddCommunity => 'הוספת קהילה';

  @override
  String get guildNavbarHelp => 'עזרה';

  @override
  String get scrollIndicatorNew => 'חדש';

  @override
  String get scrollIndicatorNewMessages => 'הודעות חדשות';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'כיווץ $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'נבחר';

  @override
  String get guildNavbarGuildUnread => 'שלא נקראו';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count התראות',
      one: 'התראה אחת',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'מושתק';

  @override
  String get authShowPassword => 'הצג סיסמה';

  @override
  String get authHidePassword => 'הסתר סיסמה';

  @override
  String get authCheckStillWorking => 'עדיין עובדים על זה…';

  @override
  String get authVerificationFailed => 'לא ניתן להשלים את האימות. נסה שוב.';

  @override
  String get chatLoadingMessages => 'טוען הודעות';

  @override
  String get friendsMessageFriend => 'הודעה';

  @override
  String get friendsFriendActions => 'פעולות חבר';

  @override
  String get friendsAcceptRequest => 'אישור בקשת חברות';

  @override
  String get friendsDeclineRequest => 'דחה בקשת חברות';

  @override
  String get friendsCancelRequest => 'ביטול בקשת חברות';

  @override
  String get friendsOpenInbox => 'תיבת דואר נכנס';

  @override
  String get friendsPageTitle => 'החברים שלי';

  @override
  String get friendsActiveNowTitle => 'פעילים כעת';

  @override
  String get friendsActiveNowEmptyTitle => 'בינתיים שקט כאן...';

  @override
  String get friendsActiveNowEmptyBody =>
      'כשחברים פעילים בערוצים קוליים, הפעילות שלהם תופיע כאן.';

  @override
  String get friendsTabOnline => 'מחובר';

  @override
  String get friendsTabAll => 'הכל';

  @override
  String get friendsTabPending => 'בהמתנה';

  @override
  String get friendsTabBlocked => 'חסומים';

  @override
  String get friendsSearchOnline => 'חיפוש חברים מחוברים';

  @override
  String get friendsSearchAll => 'חיפוש חברים';

  @override
  String get friendsSearchPending => 'חיפוש בקשות ממתינות';

  @override
  String get friendsSearchBlocked => 'חיפוש משתמשים חסומים';

  @override
  String get friendsEmptySearchTitle => 'אין חברים שתואמים לחיפוש זה';

  @override
  String get friendsEmptySearchBody => 'נסה שם אחר או בדוק את האיות.';

  @override
  String get friendsEmptyOnlineTitle => 'אין חברים מחוברים';

  @override
  String get friendsEmptyOnlineBody => 'כשהם יתחברו, הם יופיעו ממש כאן.';

  @override
  String get friendsEmptyAllTitle => 'אין חברים עדיין';

  @override
  String get friendsEmptyAllBody => 'במקום שאליו אנחנו הולכים, צריך עוד חברים.';

  @override
  String get friendsEmptyPendingTitle => 'אין בקשות ממתינות';

  @override
  String get friendsEmptyPendingBody => 'בקשות חברות ממתינות יופיעו כאן.';

  @override
  String get friendsEmptyBlockedBody => 'לא חסמת אף אחד.';

  @override
  String get friendsOutgoingStatus => 'בקשת חברות יוצאת';

  @override
  String get friendsBlockedStatus => 'חסום';

  @override
  String get profileRemoveFriend => 'הסר חבר';

  @override
  String get profileUnblockUser => 'בטל חסימת משתמש';

  @override
  String get profileAcceptFriendRequest => 'אישור בקשת חברות';

  @override
  String get profileCancelFriendRequest => 'ביטול בקשת חברות';

  @override
  String get profileSendFriendRequest => 'הוסף חבר';

  @override
  String get accountOverflowMenu => 'אפשרויות חשבון';

  @override
  String get navHome => 'בית';

  @override
  String get navNotifications => 'התראות';

  @override
  String get navYou => 'אתה';

  @override
  String get guildFolderSettingsTitle => 'הגדרות תיקייה';

  @override
  String get guildFolderNameLabel => 'שם תיקייה';

  @override
  String get guildFolderColorLabel => 'צבע תיקייה';

  @override
  String get guildFolderShowIconWhenCollapsed => 'הצג סמל כשהתיקייה מכווצת';

  @override
  String get guildFolderIconLabel => 'סמל תיקייה';

  @override
  String get guildFolderDelete => 'מחיקת תיקייה';

  @override
  String get guildFolderIconFolder => 'תיקייה';

  @override
  String get guildFolderIconStar => 'כוכב';

  @override
  String get guildFolderIconHeart => 'לב';

  @override
  String get guildFolderIconBookmark => 'סימנייה';

  @override
  String get guildFolderIconGameController => 'בקר משחק';

  @override
  String get guildFolderIconShield => 'מגן';

  @override
  String get guildFolderIconMusicNote => 'תו מוזיקה';

  @override
  String get guildFolderMarkAsRead => 'סמן תיקייה כנקראת';

  @override
  String get guildBulkMuteCommunities => 'השתקת קהילות';

  @override
  String get guildBulkUnmuteCommunities => 'בטל השתקת קהילות';

  @override
  String get guildBulkCommunityNotificationSettings => 'הגדרות התראות קהילה';

  @override
  String get guildBulkCommunityPrivacySettings => 'הגדרות פרטיות של קהילה';

  @override
  String get guildBulkAllowEveryoneAndHere => 'אפשר @everyone ו-@here';

  @override
  String get guildBulkAllowRoleMentions => 'אפשר אזכורי תפקידים';

  @override
  String get guildBulkEnableMobilePush => 'הפעלת התראות דחיפה בנייד';

  @override
  String get guildBulkDisableMobilePush => 'השבתת התראות דחיפה בנייד';

  @override
  String get guildBulkAllowDirectMessages => 'אפשר הודעות פרטיות';

  @override
  String get guildBulkBlockDirectMessages => 'חסימת הודעות פרטיות';

  @override
  String get guildBulkAllowBotDirectMessages => 'אפשר הודעות פרטיות מבוטים';

  @override
  String get guildBulkBlockBotDirectMessages => 'חסימת הודעות פרטיות מבוטים';

  @override
  String get guildNavbarGroupDm => 'צ\'אט קבוצתי';

  @override
  String get guildNavbarCreateChannel => 'יצירת ערוץ';

  @override
  String get guildNavbarChannelType => 'סוג ערוץ';

  @override
  String get guildNavbarTextChannel => 'ערוץ טקסט';

  @override
  String get guildNavbarTextChannelDescription =>
      'שלח הודעות, תמונות, GIFים ואימוג\'י';

  @override
  String get guildNavbarVoiceChannel => 'ערוץ קולי';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'שוחחו יחד באמצעות שיחות קול, וידאו ושיתוף מסך';

  @override
  String get guildNavbarLinkChannel => 'קישור לערוץ';

  @override
  String get guildNavbarLinkChannelDescription =>
      'גישה מהירה לאתר או למשאב חיצוני';

  @override
  String get guildNavbarNameLabel => 'שם';

  @override
  String get guildNavbarNewChannelHint => 'ערוץ-חדש';

  @override
  String get guildNavbarUrlLabel => 'כתובת URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'בחירת סוג ערוץ';

  @override
  String get guildNavbarPrivateChannel => 'ערוץ פרטי';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'רק חברים ותפקידים נבחרים יוכלו לראות את הערוץ הזה.';

  @override
  String get guildNavbarAddMembersOrRoles => 'הוסף חברים או תפקידים';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'חפש חברים או תפקידים';

  @override
  String get guildNavbarCreateCategory => 'יצירת קטגוריה';

  @override
  String get guildNavbarNewCategoryHint => 'קטגוריה חדשה';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'הזמן חברים אל $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'הנמענים יועברו אל #$channelName';
  }

  @override
  String get guildNavbarSearchFriends => 'חיפוש חברים';

  @override
  String get guildNavbarNoFriendsYet => 'אין חברים עדיין';

  @override
  String get guildNavbarNoResults => 'אין תוצאות';

  @override
  String get guildNavbarInviteLinkPrompt => 'לחלופין, שלח קישור הזמנה לחבר:';

  @override
  String get guildNavbarInviteLink => 'קישור הזמנה';

  @override
  String get guildNavbarCopy => 'העתקה';

  @override
  String get guildNavbarCopied => 'הועתק!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'קישור ההזמנה שלך יפוג בעוד 7 ימים.';

  @override
  String get guildNavbarInviteNeverExpires => 'קישור ההזמנה הזה לעולם לא יפוג.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'קישור ההזמנה שלך יפוג בעוד $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'עריכת קישור הזמנה';

  @override
  String get guildNavbarInviteLinkSettings => 'הגדרות קישור הזמנה';

  @override
  String get guildNavbarExpireAfter => 'יפוג לאחר';

  @override
  String get guildNavbarMaxUses => 'מספר השימושים המקסימלי';

  @override
  String get guildNavbarGrantTemporaryMembership => 'הענק חברות זמנית';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'החברים יוסרו כשיעברו לאופליין, אלא אם יוקצה להם תפקיד';

  @override
  String get guildNavbarCreateNewLink => 'יצירת קישור חדש';

  @override
  String get guildNavbarSent => 'נשלח';

  @override
  String get guildNavbarInvite => 'הזמן';

  @override
  String get guildNavbarLeaveCommunityTitle => 'יציאה מהקהילה';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'האם אתה בטוח שברצונך לעזוב קהילה זו? לא תוכל לראות עוד הודעות.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'יציאה מהקהילה';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'למחוק את ההודעות שלך בקהילה זו?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'מחק לצמיתות את כל ההודעות ששלחת כאן, בכל הערוצים. לא ניתן לבטל פעולה זו.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'מחיקת ההודעות שלי';

  @override
  String get guildNavbarDeletedYourMessages => 'ההודעות שלך נמחקו';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'לא ניתן היה למחוק את ההודעות שלך';

  @override
  String get guildNavbarRemoveOverride => 'הסר עקיפה';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'הושבת עד $formattedDate';
  }

  @override
  String get channelMutedHint => 'מושתק';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'נגיש רק לצוות של $productName';
  }

  @override
  String get guildNavbarInvitesPaused => 'ההזמנות מושהות כרגע בקהילה זו';

  @override
  String get guildNavbarInvitesPausedRaid => 'ההזמנות מושהות לאחר חשד לפשיטה';

  @override
  String get guildNavbarDurationNever => 'לעולם לא';

  @override
  String get guildNavbarDuration30Minutes => '30 דקות';

  @override
  String get guildNavbarDuration1Hour => 'שעה אחת';

  @override
  String get guildNavbarDuration6Hours => '6 שעות';

  @override
  String get guildNavbarDuration12Hours => '12 שעות';

  @override
  String get guildNavbarDuration1Day => 'יום אחד';

  @override
  String get guildNavbarDuration7Days => '7 ימים';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count שניות';
  }

  @override
  String get guildNavbarNever => 'אף פעם';

  @override
  String get guildNavbarNoLimit => 'ללא הגבלה';

  @override
  String get guildNavbarOneUse => 'שימוש אחד';

  @override
  String guildNavbarUses(int count) {
    return '$count שימושים';
  }

  @override
  String get guildMenuMarkAsRead => 'סמן כנקרא';

  @override
  String get guildMenuInviteMembers => 'הזמנת חברים';

  @override
  String get guildMenuCommunitySettings => 'הגדרות קהילה';

  @override
  String get guildMenuEditCommunityProfile => 'עריכת פרופיל קהילה';

  @override
  String get guildMenuUnmuteCommunity => 'בטל השתקת קהילה';

  @override
  String get guildMenuMuteCommunity => 'השתקת קהילה';

  @override
  String get guildMenuHideMutedChannels => 'הסתר ערוצים מושתקים';

  @override
  String get guildMenuDebugCommunity => 'ניפוי באגים בקהילה';

  @override
  String get guildMenuCopyCommunityId => 'העתקת מזהה קהילה';

  @override
  String get guildMenuReportCommunity => 'דיווח על קהילה';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'עד $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'כללי';

  @override
  String get guildMenuSettingsRoles => 'תפקידים והרשאות';

  @override
  String get guildMenuSettingsEmoji => 'אימוג\'י';

  @override
  String get guildMenuSettingsStickers => 'מדבקות';

  @override
  String get guildMenuSettingsSafetyModeration => 'בטיחות וניהול';

  @override
  String get guildMenuSettingsActivityLog => 'יומן פעילות';

  @override
  String get guildMenuSettingsWebhooks => 'וובהוקים';

  @override
  String get guildMenuSettingsDiscovery => 'גילוי';

  @override
  String get guildMenuSettingsMembers => 'חברים';

  @override
  String get guildMenuSettingsInviteLinks => 'הזמנות';

  @override
  String get guildMenuSettingsBans => 'חסימות';

  @override
  String get guildMenuSettingsChannels => 'ערוצים';

  @override
  String get guildSettingsNoPermission =>
      'אין לך הרשאה להציג את לשונית ההגדרות הזו.';

  @override
  String get guildSettingsOverviewIconTitle => 'אייקון';

  @override
  String get guildSettingsOverviewBannerTitle => 'באנר';

  @override
  String get guildSettingsOverviewNameTitle => 'שם';

  @override
  String get guildSettingsOverviewNameHint => 'הקהילה המדהימה שלי';

  @override
  String get guildSettingsCreateRole => 'יצירת תפקיד';

  @override
  String get guildSettingsRolesListTitle => 'תפקידים';

  @override
  String get guildSettingsRolesNewRole => 'תפקיד חדש';

  @override
  String get guildSettingsRolesDeleteRole => 'מחיקת תפקיד';

  @override
  String get guildSettingsRolesBackToRoles => 'חזרה לתפקידים';

  @override
  String get guildSettingsBackToSettings => 'חזרה להגדרות';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'ערוך את \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle => 'הגדרת מאפייני התפקיד וההרשאות';

  @override
  String get guildSettingsRolesDisplaySection => 'תצוגה';

  @override
  String get guildSettingsRolesRoleName => 'שם התפקיד';

  @override
  String get guildSettingsRolesRoleColor => 'צבע התפקיד';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'הקלד צבע (hex, rgb(), hsl() או שם) או השתמש בבורר.';

  @override
  String get guildSettingsRolesShowSeparately => 'הצג תפקיד זה בנפרד';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'מציג חברים עם תפקיד זה במקטע משלהם ברשימת החברים.';

  @override
  String get guildSettingsRolesAllowMentions => 'אפשר אזכורים לתפקיד זה';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'חברים עם ההרשאה \"$permission\" תמיד יוכלו להזכיר תפקידים, ללא קשר להגדרה זו.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'סמל התפקיד';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'העלה תמונה או בחר אימוג\'י. ליד השם של כל חבר יופיע הסמל של התפקיד הגבוה ביותר שלו שיש לו סמל.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. לפחות $minimumSize, עד $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'העלאת סמל התפקיד';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'סמל התפקיד הנוכחי, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'סמל התפקיד הנוכחי, תמונה שהועלתה';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'בחירת אימוג\'י';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'העלאת תמונה';

  @override
  String get guildSettingsRolesRoleIconRemove => 'הסר אייקון';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'אייקונים מונפשים אינם נתמכים. השתמש בתמונה סטטית.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'סוג הקובץ הזה אינו נתמך. הסוגים הנתמכים הם $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'לא ניתן לטעון את התמונה הזו. נסה תמונה אחרת.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'כך נראות ההודעות';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'סמל התפקיד, $roleName';
  }

  @override
  String get roleIconCropTitle => 'חיתוך סמל התפקיד';

  @override
  String get roleIconCropSave => 'שמירת אייקון';

  @override
  String get roleIconCropSkip => 'דלג על חיתוך';

  @override
  String get roleIconCropFailed => 'חיתוך הסמל נכשל. יש לנסות שוב.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'גרור כדי למקם מחדש את סמל התפקיד והשתמש בגלגלת הגלילה או בצביטה כדי להתקרב או להתרחק. הגודל המינימלי המומלץ הוא $minimumWidth×$minimumHeight פיקסלים.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'השתמש בלחצן זה כדי לנקות במהירות את כל ההרשאות.';

  @override
  String get guildSettingsRolesClearPermissions => 'נקה הרשאות';

  @override
  String get guildSettingsRolesPermissionsSection => 'הרשאות';

  @override
  String get guildSettingsRolesSearchPermissions => 'חיפוש הרשאות';

  @override
  String get guildSettingsRolesDenseLayout => 'פריסה דחוסה';

  @override
  String get guildSettingsRolesComfyLayout => 'פריסה נוחה';

  @override
  String get guildSettingsRolesSingleColumn => 'עמודה בודדת';

  @override
  String get guildSettingsRolesTwoColumns => 'שתי עמודות';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'לא נמצאו הרשאות';

  @override
  String get guildSettingsRolesHoistOrder => 'סדר הצגה';

  @override
  String get guildSettingsRolesResetHoistOrder => 'איפוס לברירת מחדל';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'גרור תפקידים כדי להתאים אישית את סדר הופעתם ברשימת החברים.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'אין תפקידים המוצגים בנפרד. הפעל את האפשרות \"הצג תפקיד זה בנפרד\" בתפקיד כדי לראות אותו כאן.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'אתה צריך את ההרשאה \"$permission\" כדי לערוך את ההרשאות האלה';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'אינך יכול לערוך תפקיד שנמצא באותה רמה או מעל התפקיד הגבוה ביותר שלך';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'אינך יכול להעניק הרשאה שאין לך';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'לא ניתן להסיר הרשאה זו מכיוון שהיא תסיר אותה גם ממך';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'התפקידים עודכנו בהצלחה';

  @override
  String get guildSettingsRolesCreatedSuccess => 'התפקיד נוצר בהצלחה';

  @override
  String get guildSettingsRolesDeletedSuccess => 'התפקיד נמחק בהצלחה';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'סדר ההצגה אופס לברירת מחדל';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'שם התפקיד נדרש';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'יש לתת שם לתפקיד לפני השמירה.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'לא ניתן ליצור תפקיד';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'לא ניתן היה לעדכן תפקידים';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'לא ניתן היה למחוק את התפקיד';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" לא נמחק. נסה שוב.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'לא ניתן לאפס את סדר ההצגה';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'נסה שוב בעוד רגע.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'האם אתה בטוח שברצונך למחוק את התפקיד $name? כל החברים עם תפקיד זה יאבדו אותו.';
  }

  @override
  String get permissionCategoryCommunityWide => 'כלל הקהילה';

  @override
  String get permissionCategoryMessagesMedia => 'הודעות ומדיה';

  @override
  String get permissionCategoryModeration => 'ניהול';

  @override
  String get permissionCategoryChannelAccess => 'גישה לערוץ';

  @override
  String get permissionCategoryChannelManagement => 'ניהול ערוצים';

  @override
  String get permissionCategoryAudioVideo => 'שמע ווידאו';

  @override
  String get permissionAdministrator => 'מנהל מערכת';

  @override
  String get permissionAdministratorDescription =>
      'מעניק את כל ההרשאות ועוקף הגבלות ערוץ. רגיש במיוחד.';

  @override
  String get permissionViewActivityLog => 'הצגת יומן פעילות';

  @override
  String get permissionViewActivityLogDescription =>
      'קריאת יומן הפעילות של הקהילה, כולל שינויים ופעולות ניהול.';

  @override
  String get permissionManageCommunity => 'ניהול קהילה';

  @override
  String get permissionManageCommunityDescription =>
      'עריכת הגדרות כלליות כמו שם, תיאור וסמל.';

  @override
  String get permissionManageRoles => 'ניהול תפקידים';

  @override
  String get permissionManageRolesDescription =>
      'יצירה, עריכה או מחיקה של תפקידים מתחת לתפקיד הגבוה ביותר שלך. מאפשר גם עריכת עקיפות הרשאות ערוץ.';

  @override
  String get permissionManageChannels => 'ניהול ערוצים';

  @override
  String get permissionManageChannel => 'ניהול ערוץ';

  @override
  String get permissionManageChannelDescription =>
      'שנה את שם הערוץ הזה וערוך את ההגדרות שלו.';

  @override
  String get permissionManagePermissions => 'ניהול הרשאות';

  @override
  String get permissionManagePermissionsDescription =>
      'ערוך עקיפות הרשאות עבור תפקידים וחברים בערוץ זה.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'יצירה, עריכה או מחיקה של webhooks עבור הערוץ הזה.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'הצגת רשימת החברים בערוץ זה.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'נהל קישורי הזמנה עבור ערוץ זה.';

  @override
  String get permissionOverwriteDeny => 'דחייה';

  @override
  String get permissionOverwriteInherit => 'ניטרלי (בירושה)';

  @override
  String get permissionOverwriteAllow => 'אפשר';

  @override
  String get permissionOverwriteSetAllHelp =>
      'השתמש בלחצנים אלה כדי להגדיר במהירות את כל ההרשאות.';

  @override
  String get permissionManageChannelsDescription =>
      'יצירה, עריכה או מחיקה של ערוצים וקטגוריות.';

  @override
  String get permissionKickMembers => 'הוצאת חברים';

  @override
  String get permissionBanMembers => 'חסימת חברים';

  @override
  String get permissionCreateInviteLinks => 'יצירת קישורי הזמנה';

  @override
  String get permissionChangeOwnNickname => 'שינוי הכינוי שלך';

  @override
  String get permissionChangeOwnNicknameDescription => 'עדכן את הכינוי שלך.';

  @override
  String get permissionManageNicknames => 'ניהול כינויים';

  @override
  String get permissionManageNicknamesDescription =>
      'שינוי כינויים של חברים אחרים.';

  @override
  String get permissionCreateEmojiStickers => 'יצירת אימוג\'י ומדבקות';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'העלה אימוג\'י ומדבקות חדשים, ונהל את היצירות שלך.';

  @override
  String get permissionManageEmojiStickers => 'ניהול אימוג\'י ומדבקות';

  @override
  String get permissionManageEmojiStickersDescription =>
      'עריכה או מחיקה של אימוג\'י ומדבקות שנוצרו על ידי חברים אחרים.';

  @override
  String get permissionManageWebhooks => 'ניהול webhooks';

  @override
  String get permissionManageWebhooksDescription =>
      'יצירה, עריכה או מחיקה של webhooks.';

  @override
  String get permissionSendMessages => 'שליחת הודעות';

  @override
  String get permissionSendTtsMessages => 'שליחת הודעות טקסט לדיבור';

  @override
  String get permissionSendTtsMessagesDescription => 'שלח הודעות טקסט לדיבור.';

  @override
  String get permissionManageMessages => 'ניהול הודעות';

  @override
  String get permissionManageMessagesDescription =>
      'מחיקת הודעות של חברים אחרים. הצמדה נשלטת בנפרד.';

  @override
  String get permissionPinMessages => 'הצמדת הודעות';

  @override
  String get permissionEmbedLinks => 'הטמעת קישורים';

  @override
  String get permissionAttachFiles => 'צירוף קבצים';

  @override
  String get permissionMentionEveryone => 'השתמש ב-@everyone/@here ו-@role';

  @override
  String get permissionMentionEveryoneDescription =>
      'אזכור כולם או כל תפקיד (גם אם התפקיד לא מוגדר כניתן לאזכור).';

  @override
  String get permissionUseExternalEmoji => 'שימוש באימוג\'י חיצוניים';

  @override
  String get permissionUseExternalEmojiDescription =>
      'השתמש באימוג\'י מקהילות אחרות.';

  @override
  String get permissionUseExternalStickers => 'שימוש במדבקות חיצוניות';

  @override
  String get permissionAddReactions => 'הוספת ריאקציות';

  @override
  String get permissionAddReactionsDescription =>
      'הוספת ריאקציות חדשות להודעות.';

  @override
  String get permissionBypassSlowmode => 'עקיפת מצב איטי';

  @override
  String get permissionBypassSlowmodeDescription =>
      'התעלם ממגבלות קצב הודעות לכל ערוץ.';

  @override
  String get permissionTimeOutMembers => 'הטלת פסק זמן על חברים';

  @override
  String get permissionTimeOutMembersDescription =>
      'מניעת חברים מלשלוח הודעות, להגיב ולהצטרף לשיחות קוליות למשך זמן מוגדר.';

  @override
  String get permissionViewChannel => 'הצגת ערוץ';

  @override
  String get permissionViewChannelMembers => 'הצגת חברי ערוץ';

  @override
  String get permissionViewChannelMembersDescription =>
      'הצגת רשימת החברים בערוצים בקהילה זו.';

  @override
  String get permissionConnect => 'חבר';

  @override
  String get permissionSpeak => 'דיבור';

  @override
  String get permissionStreamVideo => 'הזרמת וידאו';

  @override
  String get permissionUseVoiceActivity => 'שימוש בפעילות קולית';

  @override
  String get permissionUseVoiceActivityDescription =>
      'ללא הרשאה זו, נדרש דיבור בלחיצה.';

  @override
  String get permissionPrioritySpeaker => 'דובר בעדיפות';

  @override
  String get permissionMuteMembers => 'השתקת חברים';

  @override
  String get permissionDeafenMembers => 'השתקת שמע של חברים';

  @override
  String get permissionMoveMembers => 'העברת חברים';

  @override
  String get permissionMoveMembersDescription =>
      'גרור חברים בין ערוצים שהם יכולים לגשת אליהם.';

  @override
  String get permissionSetVoiceRegion => 'הגדרת אזור קולי';

  @override
  String get permissionManageThreads => 'נהל שרשורים';

  @override
  String get permissionManageThreadsDescription =>
      'שינוי שם, העברה לארכיון, נעילה ומחיקה של שרשורים, הגדרת מצב איטי שלהם וצפייה בשרשורים פרטיים.';

  @override
  String get permissionCreatePublicThreads => 'צור שרשורים ציבוריים';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'פתיחת שרשורים שכל מי שיכול לצפות בערוץ יכול לראות.';

  @override
  String get permissionCreatePrivateThreads => 'צור שרשורים פרטיים';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'פתיחת שרשורים בהזמנה בלבד.';

  @override
  String get permissionSendMessagesInThreads => 'שלח הודעות בשרשורים';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'שליחת הודעות בשרשורים ובפוסטים בפורום.';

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
  String get threadErrorArchived => 'השרשור הזה נמצא בארכיון.';

  @override
  String get threadErrorLocked =>
      'השרשור הזה נעול. רק מנהלים יכולים לפרסם בו או לפתוח אותו מחדש.';

  @override
  String get threadErrorAlreadyCreated => 'כבר קיים שרשור עבור ההודעה הזו.';

  @override
  String get threadErrorMaxActiveThreads =>
      'הקהילה הזו הגיעה למגבלת השרשורים הפעילים שלה.';

  @override
  String get threadErrorMaxMembers => 'השרשור הזה הגיע למגבלת החברים שלו.';

  @override
  String get threadErrorMaxPinnedPosts => 'ניתן להצמיד רק פוסט אחד בפורום הזה.';

  @override
  String get threadErrorMaxForumTags => 'לפורום יכולות להיות עד 20 תגיות.';

  @override
  String get threadErrorTagNamesUnique => 'שמות התגיות חייבים להיות ייחודיים.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'הוסף תגית שכולם יכולים להשתמש בה לפני שתחייב תגיות.';

  @override
  String get threadErrorTagRequired => 'בחר לפחות תגית אחת לפוסט הזה.';

  @override
  String get threadErrorUnknownTag => 'אחת מהתגיות שנבחרו כבר לא קיימת.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'הגדרות ההתראות האלה אינן תקפות עבור שרשור.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'הפוסטים עדיין עוברים אינדוקס. נסה שוב בעוד רגע.';

  @override
  String get threadErrorInvalidChannelType => 'הפעולה הזו לא זמינה בערוץ הזה.';

  @override
  String get threadCreate => 'צור שרשור';

  @override
  String get threadName => 'שם השרשור';

  @override
  String get threadNameRequired => 'תן שם לשרשור.';

  @override
  String get threadNewThreadPlaceholder => 'שרשור חדש';

  @override
  String get threadPrivate => 'שרשור פרטי';

  @override
  String get threadPrivateDescription =>
      'רק אנשים שהזמנת ומנהלים יכולים לראות את השרשור הזה.';

  @override
  String get threadStarterMessage => 'הודעה';

  @override
  String get threadStarterMessagePlaceholder =>
      'הזן הודעה כדי להתחיל את השיחה!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'תוכל לפתוח שרשור נוסף בעוד $seconds שניות.',
      one: 'תוכל לפתוח שרשור נוסף בעוד שנייה אחת.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'לא ניתן היה ליצור את השרשור: $detail';
  }

  @override
  String get threadBrowserTitle => 'שרשורים';

  @override
  String get threadBrowserActive => 'פעילים';

  @override
  String get threadBrowserArchived => 'סגורים';

  @override
  String get threadBrowserJoined => 'הצטרפת';

  @override
  String get threadBrowserOtherActive => 'שרשורים פעילים אחרים';

  @override
  String get threadBrowserPublic => 'שרשורים ציבוריים';

  @override
  String get threadBrowserPrivate => 'שרשורים פרטיים';

  @override
  String get threadBrowserEmpty =>
      'אין שרשורים. שרשור הוא ערוץ טקסט זמני שעוזר לשמור על שיחה ממוקדת.';

  @override
  String get threadBrowserArchivedEmpty => 'אין שרשורים סגורים.';

  @override
  String get threadBrowserLoadMore => 'טען עוד';

  @override
  String get threadBrowserSearch => 'חיפוש שרשורים';

  @override
  String get threadBrowserSearchEmpty => 'אין שרשורים תואמים';

  @override
  String get threadBrowserSearchEmptyHint =>
      'נסה שם אחר או בדוק בלשונית האחרת.';

  @override
  String get threadBrowserSearchFailed =>
      'לא ניתן היה לחפש בשרשורים. נסה שוב מאוחר יותר.';

  @override
  String get threadBrowserSearchIndexing =>
      'החיפוש מתכונן עבור הקהילה הזו. ננסה שוב בעוד רגע...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות',
      one: 'הודעה אחת',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'חלק מהתפקידים שהוזכרו לא נוספו לשרשור הזה.';

  @override
  String get threadMembers => 'חברי השרשור';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חברים',
      one: 'חבר אחד',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'אף אחד עדיין לא הצטרף לשרשור הזה.';

  @override
  String threadRemoveMember(String name) {
    return 'הסרת $name מהשרשור';
  }

  @override
  String get threadJoin => 'הצטרפות לשרשור';

  @override
  String get threadLeave => 'עזיבת השרשור';

  @override
  String get threadJoinNotice =>
      'הצטרף לשרשור הזה כדי לעקוב אחריו ברשימת הערוצים שלך ולקבל התראות.';

  @override
  String get threadArchivedNotice =>
      'השרשור הזה סגור. שליחת הודעה תפתח אותו מחדש.';

  @override
  String get threadLockedNotice =>
      'השרשור הזה נעול. רק מנהלים יכולים לשלוח הודעות.';

  @override
  String get threadArchive => 'סגירת השרשור';

  @override
  String get threadUnarchive => 'פתיחת השרשור מחדש';

  @override
  String get threadLock => 'נעילת השרשור';

  @override
  String get threadUnlock => 'ביטול נעילת השרשור';

  @override
  String get threadDelete => 'מחק שרשור';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'האם אתה בטוח שברצונך למחוק את $threadName? לא ניתן לבטל פעולה זו.';
  }

  @override
  String get threadDeleted => 'השרשור נמחק';

  @override
  String get threadMarkAsRead => 'סמן כנקרא';

  @override
  String get threadMute => 'השתקת השרשור';

  @override
  String get threadUnmute => 'בטל השתקה של שרשור';

  @override
  String get threadMuted => 'השרשור הושתק';

  @override
  String get threadUnmuted => 'השתקת השרשור בוטלה';

  @override
  String get threadNotificationSettings => 'הגדרות התראות';

  @override
  String get threadNotificationParentDefault => 'השתמש בברירת המחדל של הערוץ';

  @override
  String get threadCopyLink => 'העתקת קישור';

  @override
  String get threadCopyId => 'העתק את מזהה השרשור';

  @override
  String get threadMoreOptions => 'אפשרויות נוספות';

  @override
  String get threadSettings => 'הגדרות שרשור';

  @override
  String get threadSettingsSaved => 'הגדרות השרשור נשמרו';

  @override
  String get threadAutoArchive => 'הסתר לאחר חוסר פעילות';

  @override
  String get threadAutoArchiveDescription =>
      'השרשור יפסיק להופיע ברשימת הערוצים לאחר פרק הזמן הזה ללא פעילות.';

  @override
  String get threadDefaultAutoArchive => 'הסתר לאחר אי-פעילות כברירת מחדל';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'שרשורים חדשים יפסיקו להופיע ברשימת הערוצים לאחר פרק הזמן הזה ללא פעילות.';

  @override
  String get threadDefaultSlowmode => 'מצב איטי כברירת מחדל לשרשורים';

  @override
  String get threadAutoArchiveOneHour => 'שעה אחת';

  @override
  String get threadAutoArchiveOneDay => '24 שעות';

  @override
  String get threadAutoArchiveThreeDays => '3 ימים';

  @override
  String get threadAutoArchiveOneWeek => 'שבוע אחד';

  @override
  String get threadInvitable => 'אפשר לכל אחד להזמין';

  @override
  String get threadInvitableDescription =>
      'חברים בשרשור הפרטי הזה יכולים להוסיף אנשים אחרים.';

  @override
  String threadStartedBy(String name) {
    return 'נפתח על ידי $name';
  }

  @override
  String get threadStarterDeleted => 'ההודעה המקורית נמחקה.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username פתח/ה שרשור: $threadLink. ראה $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'את כל השרשורים';

  @override
  String get systemThreadCreatedThreadFallback => 'שרשור';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username פתח/ה שרשור.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'עדיין אין אימוג\'י מותאם אישית.';

  @override
  String get guildSettingsStickersEmpty => 'עדיין אין מדבקות מותאמות אישית.';

  @override
  String get guildSettingsModerationVerificationTitle => 'אימות חברים';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'בחר מה נדרש מחברים לפני שיוכלו לשלוח הודעות בערוצים או הודעות פרטיות לחברי הקהילה.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'חברים עם תפקידים יכולים לעקוף את הבדיקות האלה. עבור מרחבים ציבוריים, אנו ממליצים להפעיל אימות.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'קהילות המופיעות בגילוי צריכות לפחות אימות אימייל. לא ניתן לבחור \"ללא\" כל עוד הקהילה שלך מופיעה בגילוי.';

  @override
  String get guildSettingsModerationMatureTitle => 'תוכן למבוגרים ואזהרות תוכן';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'הגדר תיוג תו בוגר ואזהרות תו אופציונליות לחברים.';

  @override
  String get guildSettingsModerationMatureToggle => 'תוכן למבוגרים';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'סמן קהילה זו כככילת תוכן למבוגרים.';

  @override
  String get guildSettingsVerificationNone => 'ללא';

  @override
  String get guildSettingsVerificationNoneDescription => 'אין צורך באימות.';

  @override
  String get guildSettingsVerificationLow => 'נמוכה';

  @override
  String get guildSettingsVerificationLowDescription =>
      'דורש כתובת אימייל מאומתת.';

  @override
  String get guildSettingsVerificationMedium => 'בינוני';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'דורש כתובת אימייל מאומתת וחשבון שגילו 5 דקות לפחות.';

  @override
  String get guildSettingsVerificationHigh => 'גבוהה';

  @override
  String get guildSettingsVerificationHighDescription =>
      'דורש את כל מה שקיים בבינוני, בתוספת חברות בקהילה למשך 10 דקות לפחות.';

  @override
  String get guildSettingsAuditLogDescription =>
      'מעקב אחר פעולות מנהלים ברחבי הקהילה.';

  @override
  String get guildSettingsAuditLogEmpty => 'אין יומנים עדיין';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'פעולות ניהול ושינויים בקהילה יופיעו כאן.';

  @override
  String get guildSettingsAuditLogFilterFailed =>
      'Couldn\'t load that filter. Choose it again to retry.';

  @override
  String get guildSettingsAuditLogLoadMoreFailed =>
      'Couldn\'t load older entries.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'כל המשתמשים';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'כל הפעולות';

  @override
  String get guildSettingsAuditLogNoReason => 'לא ניתנה סיבה.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'משתמש לא ידוע';

  @override
  String get guildSettingsAuditLogReason => 'סיבה';

  @override
  String get guildSettingsAuditLogSomeone => 'מישהו';

  @override
  String get guildSettingsAuditLogSomething => 'משהו';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'ישות לא ידועה';

  @override
  String get guildSettingsAuditLogNothing => 'אין';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'יעד לא ידוע';

  @override
  String get auditLogActionGuildUpdate => 'הקהילה עודכנה';

  @override
  String get auditLogActionChannelCreate => 'ערוץ נוצר';

  @override
  String get auditLogActionChannelUpdate => 'הערוץ עודכן';

  @override
  String get auditLogActionChannelDelete => 'הערוץ נמחק';

  @override
  String get auditLogActionThreadCreate => 'נוצר שרשור';

  @override
  String get auditLogActionThreadUpdate => 'השרשור עודכן';

  @override
  String get auditLogActionThreadDelete => 'השרשור נמחק';

  @override
  String get auditLogActionChannelOverwriteCreate => 'הרשאת ערוץ נוספה';

  @override
  String get auditLogActionChannelOverwriteUpdate => 'הרשאת ערוץ עודכנה';

  @override
  String get auditLogActionChannelOverwriteDelete => 'הרשאת ערוץ בוטלה';

  @override
  String get auditLogActionMemberKick => 'חבר הוצא';

  @override
  String get auditLogActionMemberPrune => 'חברים הוסרו';

  @override
  String get auditLogActionMemberBanAdd => 'חבר נחסם';

  @override
  String get auditLogActionMemberBanRemove => 'חסימת חבר הוסרה';

  @override
  String get auditLogActionMemberUpdate => 'חבר עודכן';

  @override
  String get auditLogActionMemberRoleUpdate => 'תפקידי חברים עודכנו';

  @override
  String get auditLogActionMemberMove => 'חבר הועבר';

  @override
  String get auditLogActionMemberDisconnect => 'חבר התנתק';

  @override
  String get auditLogActionBotAdd => 'הבוט נוסף';

  @override
  String get auditLogActionRoleCreate => 'תפקיד נוצר';

  @override
  String get auditLogActionRoleUpdate => 'תפקיד עודכן';

  @override
  String get auditLogActionRoleDelete => 'תפקיד נמחק';

  @override
  String get auditLogActionInviteCreate => 'הזמנה נוצרה';

  @override
  String get auditLogActionInviteUpdate => 'ההזמנה עודכנה';

  @override
  String get auditLogActionInviteDelete => 'ההזמנה נמחקה';

  @override
  String get auditLogActionWebhookCreate => 'Webhook נוצר';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook עודכן';

  @override
  String get auditLogActionWebhookDelete => 'Webhook נמחק';

  @override
  String get auditLogActionEmojiCreate => 'אימוג\'י נוצר';

  @override
  String get auditLogActionEmojiUpdate => 'האימוג\'י עודכן';

  @override
  String get auditLogActionEmojiDelete => 'אימוג\'י נמחק';

  @override
  String get auditLogActionStickerCreate => 'מדבקה נוצרה';

  @override
  String get auditLogActionStickerUpdate => 'מדבקה עודכנה';

  @override
  String get auditLogActionStickerDelete => 'מדבקה נמחקה';

  @override
  String get auditLogActionMessageDelete => 'ההודעה נמחקה';

  @override
  String get auditLogActionMessageBulkDelete => 'הודעות נמחקו';

  @override
  String get auditLogActionMessagePin => 'הודעה הוצמדה';

  @override
  String get auditLogActionMessageUnpin => 'הצמדת ההודעה בוטלה';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor עדכן את הגדרות הקהילה.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor יצר את הערוץ $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor עדכן את הערוץ $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor מחק את הערוץ $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor פתח/ה את השרשור $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor עדכן/ה את השרשור $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor מחק/ה את השרשור $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor הוסיף הרשאות ערוץ עבור $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor הוסיף הרשאות ערוץ עבור $target ב-$channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor עדכן הרשאות ערוץ עבור $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor עדכן הרשאות ערוץ עבור $target ב-$channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor הסיר הרשאות ערוץ עבור $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor הסיר הרשאות ערוץ עבור $target ב-$channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor הקיש את $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor חסם את $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor ביטל את חסימתו של $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor עדכן את $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor עדכן תפקידים עבור $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor הסיר/ה חברים לא פעילים.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor הסיר חברים לא פעילים למשך $days ימים.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor העביר את $target לערוץ קולי אחר.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor העביר את $target אל $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor ניתק את $target מהשיחה.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor הוסיף את הבוט $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor יצר את התפקיד $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor עדכן את התפקיד $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor מחק את התפקיד $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor יצר את ההזמנה $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor יצר את ההזמנה $target עבור $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor עדכן את ההזמנה $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor עדכן את ההזמנה $target עבור $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor מחק את ההזמנה $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor מחק את ההזמנה $target עבור $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor יצר את ה-webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor עדכן את הווּקְהוּק $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor מחק את ה-webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor הוסיף את האימוג\'י $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor עדכן את האימוג\'י $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor מחק את האימוג\'י $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor הוסיף את המדבקה $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor עדכן את המדבקה $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor מחק את המדבקה $target.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor מחק הודעה.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor מחק הודעה ב-$channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor מחק מספר הודעות.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor מחק $count הודעות.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor מחק מספר הודעות ב-$channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor מחק/ה $count הודעות ב-$channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor סימן הודעה.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor סימן הודעה ב-$channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor הסיר סיכה מהודעה.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor הסיר סיכה להודעה ב-$channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor ביצע פעולת ביקורת על $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'עודכן השדה $field מ-$oldValue ל-$newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'שינוי $field ל- $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'ניקיתי את השדה $field (היה $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'עודכן $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'שינוי שם הקהילה ל-$name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'עדכן/עדכנה את אייקון הקהילה.';

  @override
  String get auditLogChangePausedInvites => 'השהה/תה את ההזמנות.';

  @override
  String get auditLogChangeResumedInvites => 'חידש/ה את ההזמנות.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => 'הפעיל/ה את הבאנר המנותק.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'כיבה/תה את הבאנר המנותק.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'אפשר/ה שמות גמישים לערוצי טקסט.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'הפסיק/ה לאפשר שמות גמישים לערוצי טקסט.';

  @override
  String get auditLogChangeHidOwnerCrown => 'הסתיר/ה את כתר בעל הקהילה.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'הפסיק/ה להסתיר את כתר בעל הקהילה.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'אפשר/ה לאחרים לשכפל את האימוג\'ים של הקהילה הזו.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'הפסיק/ה לאפשר לאחרים לשכפל את האימוג\'ים של הקהילה הזו.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'אפשר/ה לאחרים לשכפל את המדבקות של הקהילה הזו.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'הפסיק/ה לאפשר לאחרים לשכפל את המדבקות של הקהילה הזו.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'שינה את שם הערוץ ל-$name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'הנושא נוקה.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'עדכנתי את הנושא ל-$topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent => 'הפעלת תוכן למבוגרים.';

  @override
  String get auditLogChangeDisabledMatureContent => 'תוכן למבוגרים הושבת.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'שינוי הכינוי ל-$nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'הוסר הכינוי $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'השתיקנו את החבר.';

  @override
  String get auditLogChangeUnmutedMember => 'הסרנו את ההשתקה מהחבר.';

  @override
  String get auditLogChangeDeafenedMember => 'הוא השתק את המשתמש.';

  @override
  String get auditLogChangeUndeafenedMember => 'הסרת השתקת המשתמש.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'הוספתי את $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'הוסרו $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'הגדרת סמל התפקיד ל-$emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'שינוי סמל התפקיד מ-$oldEmoji ל-$newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'הסרת סמל התפקיד';

  @override
  String get auditLogChangeRoleIconSet => 'הגדרת סמל מותאם אישית לתפקיד';

  @override
  String get auditLogChangeRoleIconChanged => 'החלפת סמל התפקיד המותאם אישית';

  @override
  String get auditLogChangeRoleIconRemoved => 'הסרת סמל התפקיד המותאם אישית';

  @override
  String auditLogOptionChannel(String value) {
    return 'ערוץ: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'ההודעה: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'הוזמן/ה על ידי $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות נמחקו.',
      one: 'הודעה אחת נמחקה.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הוסרו $count חברים.',
      one: 'הוסר חבר אחד.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires => 'ההזמנה הזו לעולם לא תפוג.';

  @override
  String get auditLogOptionTemporaryMembership => 'מעניק חברות זמנית.';

  @override
  String get auditLogOptionPermanentMembership => 'מעניק חברות קבועה.';

  @override
  String get guildSettingsWebhooksDescription =>
      'הצגה וניהול של כל ה-webhooks שהוגדרו בקהילה שלך.';

  @override
  String get guildSettingsWebhooksEmpty => 'אין webhooks';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'בקהילה הזו עדיין אין Webhooks. עבור אל $channelSettingsPath כדי ליצור אחד.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'כדי להציג ולערוך ווּבְּהוּקים (webhooks) עבור קהילה זו, נדרשת לך ההרשאה \"$permission\".';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'טעינת ה-webhooks נכשלה';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'אירעה שגיאה בטעינת ה-webhooks. יש לנסות שוב.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhooks עודכנו';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'עדכון ה-webhooks נכשל';

  @override
  String get guildSettingsUnknownChannel => 'ערוץ לא ידוע';

  @override
  String get guildSettingsCopiedUrl => 'כתובת ה-URL הועתקה ללוח הגזירים';

  @override
  String get guildSettingsDiscoveryDescription =>
      'הצג את הקהילה שלך בגילוי כדי שאחרים יוכלו למצוא אותה ולהצטרף אליה.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'אין מספיק חברים';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חברים',
      two: '$count חברים',
      one: 'חבר אחד',
    );
    return 'הקהילה שלך צריכה לפחות $_temp0 כדי שתוכל להופיע בגילוי.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'סטטוס:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'בהמתנה';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'אושר';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'נדחה';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'הוסר';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'סיבה: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'הקהילה שלך מופיעה בגילוי. ניתן לעדכן את פרטי הרישום למטה או לבטל את הרישום כדי להסיר אותה.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'הבקשה שלך ממתינה לבדיקה. עדיין באפשרותך לעדכן את פרטי הרישום או לבטל את הבקשה.';

  @override
  String get guildSettingsDiscoveryCategory => 'קטגוריה';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'בחר את הקטגוריה המתאימה ביותר לקהילה שלך. תוכל לשנות זאת בכל עת.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'שפה ראשית';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'השפה שרוב הקהילה שלך דוברת. משמשת לסינון התוצאות בגילוי.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'תיאור';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'תאר במה עוסקת הקהילה שלך';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'נדרש תיאור.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'התיאור חייב להיות באורך של לפחות $minLength תווים.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'התיאור חייב להיות באורך של עד $maxLength תווים.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'תגיות מותאמות אישית';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'עד $maxTags תגיות עוזרות לאנשים למצוא את הקהילה שלך. הן מופיעות כשאנשים מחפשים בגילוי.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'הוסף תגית ולחץ על Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'הוספה';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'הסר תגית $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'לא ניתן היה להוסיף תגית';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'תגיות חייבות להיות באורך 2 עד $maxLength תווים, ולהכיל אותיות ומספרים בלבד.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'ניתן להוסיף עד $maxTags תגיות בלבד.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'החל';

  @override
  String get guildSettingsDiscoverySave => 'שמירה';

  @override
  String get guildSettingsDiscoveryWithdraw => 'ביטול הבקשה';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'בקשת ההצטרפות לגילוי נשלחה';

  @override
  String get guildSettingsDiscoveryListingUpdated => 'הרישום בגילוי עודכן';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'בקשת ההצטרפות לגילוי בוטלה';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'לא ניתן לבטל את הבקשה';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'נסה שוב בעוד רגע.';

  @override
  String get guildSettingsMembersSearchHint => 'חיפוש לפי שם משתמש או מזהה';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count חברים';
  }

  @override
  String get guildMembersRecentTitle => 'חברים שנוספו לאחרונה';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'מציג $displayedCount מתוך $totalCount חברים בסך הכל';
  }

  @override
  String get guildMembersSort => 'מיון';

  @override
  String get guildSettingsMembersSortNewest => 'החדשים ביותר תחילה';

  @override
  String get guildMembersSortOldest => 'הישנים ביותר תחילה';

  @override
  String get guildMembersColumnName => 'שם';

  @override
  String get guildMembersColumnMemberSince => 'חבר מאז';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'הצטרפות ל-$productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'שיטת הצטרפות';

  @override
  String get guildMembersColumnRoles => 'תפקידים';

  @override
  String get guildMembersFilterMemberSince => 'סינון לפי תאריך הצטרפות';

  @override
  String get guildMembersFilterJoinedProduct => 'סינון לפי תאריך יצירת החשבון';

  @override
  String get guildMembersFilterJoinMethod => 'סינון לפי שיטת הצטרפות';

  @override
  String get guildMembersFilterRoles => 'סינון לפי תפקידים';

  @override
  String get guildMembersFilterAll => 'הכל';

  @override
  String get guildMembersFilterPast1Hour => 'השעה האחרונה';

  @override
  String get guildMembersFilterPast24Hours => '24 השעות האחרונות';

  @override
  String get guildMembersFilterPast7Days => '7 הימים האחרונים';

  @override
  String get guildMembersFilterPast2Weeks => 'השבועיים האחרונים';

  @override
  String get guildMembersFilterPast3Weeks => '3 השבועות האחרונים';

  @override
  String get guildMembersFilterPast4Weeks => '4 השבועות האחרונים';

  @override
  String get guildMembersFilterPast3Months => '3 החודשים האחרונים';

  @override
  String get guildMembersFilterCustomRange => 'טווח מותאם אישית...';

  @override
  String get guildMembersDateRangeTitle => 'טווח תאריכים מותאם אישית';

  @override
  String get guildMembersDateAfter => 'אחרי תאריך';

  @override
  String get guildMembersDateBefore => 'לפני תאריך';

  @override
  String get guildMembersClearAll => 'נקה הכל';

  @override
  String get guildMembersRowsPerPage => 'שורות לעמוד';

  @override
  String get guildMembersEmptySearch => 'אף אחד לא תואם לחיפוש זה.';

  @override
  String get guildMembersLoadError =>
      'משהו השתבש בטעינת החברים. יש לנסות שוב מאוחר יותר.';

  @override
  String get guildMembersIndexing => 'מאנדקס חברים…';

  @override
  String get guildMembersJoinSourceCreator => 'יוצר הקהילה';

  @override
  String get guildMembersJoinSourceInvite => 'הזמן';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'הזמנה ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'הוזמן/ה על ידי $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'כתובת URL מותאמת אישית';

  @override
  String get guildMembersJoinSourceBotInvite => 'הזמנת בוט';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'מנהל פלטפורמה';

  @override
  String get guildMembersJoinSourceDiscovery => 'גילוי';

  @override
  String get guildMembersJoinMethodUnknown => 'לא ידוע';

  @override
  String get guildMembersCommunityOwner => 'בעל קהילה';

  @override
  String get guildMembersViewAllRoles => 'הצגת כל התפקידים';

  @override
  String get guildMembersJoinedJustNow => 'זה עתה';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count דקות',
      one: 'לפני דקה אחת',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפני $count שעות',
      one: 'לפני שעה אחת',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'חברים';

  @override
  String get guildSettingsInvitesTitle => 'הזמנות';

  @override
  String get guildSettingsInvitesDescription =>
      'הצגת כל ההזמנות לקהילה זו. כדי ליצור הזמנה חדשה, עבור לערוץ והשתמש בלחצן ההזמנה.';

  @override
  String get guildSettingsInvitesEmpty => 'אין קישורי הזמנה';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'לקהילה הזו אין עדיין קישורי הזמנה. עבור לערוץ וצור הזמנה כדי להזמין אנשים.';

  @override
  String get guildSettingsInvitesLoadFailedTitle => 'טעינת ההזמנות נכשלה';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'אירעה שגיאה בטעינת ההזמנות. יש לנסות שוב.';

  @override
  String get guildSettingsInvitesTryAgain => 'נסה שוב';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'הצג תאריך יצירה במקום תאריך תפוגה';

  @override
  String get guildSettingsInvitesPauseInvites => 'השהה הזמנות';

  @override
  String get guildSettingsInvitesEnableInvites => 'הפעל הזמנות';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'השהיית הזמנות לקהילה זו';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'הפעלת הזמנות לקהילה זו';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'להשהות הזמנות? משתמשים חדשים לא יוכלו להצטרף דרך קישורי הזמנה עד שתפעיל אותם מחדש. חברים קיימים לא יושפעו.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'לאפשר הזמנות? משתמשים יוכלו להצטרף שוב לקהילה הזו דרך קישורי הזמנה.';

  @override
  String get guildSettingsInvitesPause => 'השהה';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'ההזמנות מושהות בקהילה זו.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'ההזמנות מושהות כי $productName זיהה פשיטה אפשרית. משתמשים חדשים לא יכולים להצטרף כרגע.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'מזמין:';

  @override
  String get guildSettingsInvitesLabelChannel => 'ערוץ:';

  @override
  String get guildSettingsInvitesLabelCode => 'קוד:';

  @override
  String get guildSettingsInvitesLabelUses => 'שימושים:';

  @override
  String get guildSettingsInvitesLabelCreated => 'נוצר:';

  @override
  String get guildSettingsInvitesLabelExpires => 'תפוגה:';

  @override
  String get guildSettingsInvitesUnknown => 'לא ידוע';

  @override
  String get guildSettingsInvitesNoCategory => 'ללא קטגוריה';

  @override
  String get guildSettingsInvitesExpired => 'פג תוקף';

  @override
  String get guildSettingsInvitesNever => 'אף פעם';

  @override
  String get guildSettingsInvitesCopyLink => 'העתקת קישור להזמנה';

  @override
  String get guildSettingsInvitesRevoke => 'ביטול הזמנה';

  @override
  String get guildSettingsInvitesRevokeFailedTitle => 'לא ניתן לבטל את ההזמנה';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'הקישור עדיין עשוי לפעול. נסה שוב בעוד רגע.';

  @override
  String get guildSettingsBansDescription => 'הצגה וניהול של משתמשים חסומים.';

  @override
  String get guildSettingsBansSearchHint => 'חיפוש חסימות';

  @override
  String get guildSettingsBansEmpty => 'אין משתמשים חסומים.';

  @override
  String get guildSettingsBanExpiresLabel => 'תפוגה';

  @override
  String get guildSettingsBansNoSearchResults =>
      'לא נמצאו חסימות התואמות את החיפוש שלך.';

  @override
  String get guildSettingsBanDetailsTitle => 'פרטי חסימה';

  @override
  String get guildSettingsBanViewDetails => 'הצגת פרטים';

  @override
  String get guildSettingsBannedOn => 'תאריך החסימה';

  @override
  String get guildSettingsBannedBy => 'נחסם על ידי';

  @override
  String get guildSettingsRevokeBanTitle => 'ביטול חסימה';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'האם אתה בטוח שברצונך לבטל את החסימה של $displayName? הם יוכלו להצטרף מחדש לקהילה.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'ביטלה את החסימה עבור $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'הגדרות קהילה';

  @override
  String get guildSettingsDeleteCommunity => 'מחיקת קהילה';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'האם למחוק את הקהילה הזו? לא ניתן לבטל פעולה זו. כל הערוצים, ההודעות וההגדרות יימחקו לצמיתות.';

  @override
  String get guildSettingsCommunityDeleted => 'הקהילה נמחקה';

  @override
  String get guildSettingsDeleteCommunityFailed => 'לא ניתן היה למחוק קהילה זו';

  @override
  String get guildSettingsCategoryExpressions => 'ביטויים';

  @override
  String get guildSettingsCategoryCommunity => 'קהילה';

  @override
  String get guildSettingsCategoryIntegrations => 'אינטגרציות';

  @override
  String get guildSettingsCategoryPeople => 'אנשים';

  @override
  String get guildSettingsOverviewBrandingTitle => 'מיתוג';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'עדכן את הסמל, השם, הבאנר ורקע ההזמנה שלך';

  @override
  String get guildSettingsOverviewBannerUpload => 'העלאת באנר';

  @override
  String get guildSettingsOverviewIdleTitle => 'הגדרות מצב לא פעיל';

  @override
  String get guildSettingsOverviewIdleDescription => 'הגדר ערוץ AFK וזמן קצוב';

  @override
  String get guildSettingsOverviewSystemTitle => 'מערכת וקבלת פנים';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'בחר יעד להודעות מערכת וברכה';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'התראות ברירת מחדל';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'קהילות עם יותר מ-250 אנשים מוגדרות אוטומטית למצב \"אזכורים בלבד\". ההגדרה המקורית שלך נשמרת ותשוחזר אם הקהילה תרד מתחת ל-250 חברים.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'אפשר שמות גמישים לערוצי טקסט';

  @override
  String get guildSettingsOverviewHideOwnerCrown => 'הסתר את כתר בעל הקהילה';

  @override
  String get guildSettingsOverviewDetachedBanner => 'באנר מנותק';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'מציג את הבאנר במקטע משלו מתחת לכותרת הקהילה.';

  @override
  String get guildSettingsOverviewUploadIcon => 'העלאת אייקון';

  @override
  String get guildSettingsOverviewRemoveImage => 'הסר';

  @override
  String get guildSettingsOverviewSplashTitle => 'רקע להזמנה';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => 'רקע הטמעת צ\'אט';

  @override
  String get guildSettingsOverviewUploadBackground => 'העלאת תמונת רקע';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'אין באנר לקהילה';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'אין תמונת רקע להזמנה';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'תצוגה מקדימה';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'כך נראית ההזמנה שלך למבקרים.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle => 'שמות ערוצי טקסט';

  @override
  String get guildSettingsOverviewOwnerCrownTitle => 'כתר בעל הקהילה';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'הגדר אם סמל הכתר יוצג לצד בעלי הקהילה';

  @override
  String get guildSettingsSplashCardAlignment => 'יישור כרטיס';

  @override
  String get guildSettingsSplashAlignmentCenter => 'מרכז';

  @override
  String get guildSettingsSplashAlignmentLeft => 'שמאל';

  @override
  String get guildSettingsSplashAlignmentRight => 'ימין';

  @override
  String get guildSettingsSplashAlignmentHint => 'חל רק על מסכים רחבים.';

  @override
  String get permissionReadMessageHistory => 'קריאת היסטוריית הודעות';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'שנה את מה שמשתמשים ללא \"$permission\" יכולים לראות';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'השתמש בחלון ייעודי כדי להגדיר תאריך סף להיסטוריית הודעות עבור חברים שאין להם את ההרשאה $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'פתח את סף היסטוריית ההודעות';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'סף היסטוריית ההודעות';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'הפעל סף היסטוריית הודעות';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'תאריך סף';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'חברים ללא היסטוריית קריאת הודעות יכולים להציג הודעות שנשלחו לאחר תאריך זה.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'סף היסטוריית ההודעות עודכן';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'אפשר אותיות גדולות ורווחים בשמות ערוצי טקסט. כשהאפשרות כבויה, השמות מוגבלים לאותיות קטנות עם מקפים וקווים תחתונים.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'מסיר את סמל הכתר ליד הבעלים של הקהילה בכל המשטחים.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'אייקונים מונפשים דורשים את תכונת הקהילה \"אייקונים מונפשים\".';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'באנרים מונפשים דורשים את תכונת הקהילה \"באנר מונפש\".';

  @override
  String get guildSettingsAfkChannel => 'ערוץ AFK / לא פעיל';

  @override
  String get guildSettingsAfkChannelHint =>
      'העבר חברים לערוץ זה כשהם לא פעילים.';

  @override
  String get guildSettingsNoAfkChannel => 'אין ערוץ AFK';

  @override
  String get guildSettingsAfkTimeout => 'זמן חוסר פעילות';

  @override
  String get guildSettingsAfkTimeout1Min => 'דקה אחת';

  @override
  String get guildSettingsAfkTimeout5Min => '5 דקות';

  @override
  String get guildSettingsAfkTimeout15Min => '15 דקות';

  @override
  String get guildSettingsAfkTimeout30Min => '30 דקות';

  @override
  String get guildSettingsAfkTimeout1Hour => 'שעה אחת';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds שניות';
  }

  @override
  String get guildSettingsSystemChannel => 'ערוץ יעד';

  @override
  String get guildSettingsSystemChannelHint =>
      'הודעות קבלת פנים ומערכת יופיעו כאן.';

  @override
  String get guildSettingsNoSystemChannel => 'אין ערוץ מערכת';

  @override
  String get guildSettingsHideJoinMessages => 'הסתרת הודעות הצטרפות';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'מסיר הודעות הצטרפות מהערוץ הנבחר.';

  @override
  String get guildSettingsDefaultNotifications => 'הגדרות ברירת מחדל להתראות';

  @override
  String get guildSettingsNotificationsAll => 'כל ההודעות';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'שלח התראות על כל ההודעות';

  @override
  String get guildSettingsNotificationsMentions => 'אזכורים בלבד';

  @override
  String get guildSettingsNotificationsMentionsDescription => 'הודע רק בהזכרות';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. מקסימום 10MB. מינימום: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. מקסימום 10MB. מינימום: 960×540px (יחס 16:9). מוצג בהזמנות בצ\'אט.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'סינון תוכן';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'סינון אוטומטי של הודעות עם תוכן בוטה בערוצים שלא סומנו כבעלי תוכן למבוגרים.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'קהילות המופיעות בגילוי חייבות לסרוק הודעות מכל החברים. לא ניתן לשנות הגדרה זו כל עוד הקהילה שלך מופיעה בגילוי.';

  @override
  String get guildSettingsContentFilterOff => 'כבוי';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'אפשר לקהילה לנהל את עצמה';

  @override
  String get guildSettingsContentFilterNoRole => 'סינון חברים ללא תפקידים';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'מומלץ לרוב הקהילות';

  @override
  String get guildSettingsContentFilterAll => 'סינון כולם';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'הגנה מרבית למרחבים ידידותיים למשפחה';

  @override
  String get guildSettingsContentWarningToggle => 'הצגת אזהרת תוכן';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'מפעיל הנחיה להסכמה לפני הכניסה לכל ערוץ.';

  @override
  String get guildSettingsContentWarningText => 'טקסט אזהרה מותאם אישית';

  @override
  String get guildSettingsContentWarningTextPlaceholder => 'יש כאן תוכן רגיש.';

  @override
  String get guildSettingsModeration2faTitle => 'דרישת אימות דו-שלבי';

  @override
  String get guildSettingsModeration2faDescription =>
      'דרוש אימות דו-שלבי למנהלים לפני שהם יכולים להשעות, לגרש, להגביל זמנית או למחוק הודעות.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'דרוש אימות דו-שלבי לפעולות ניהול';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'יש להפעיל אימות דו-שלבי בחשבונך כדי לשנות הגדרה זו';

  @override
  String get guildSettingsEmojiSearchHint => 'חיפוש אימוג\'י';

  @override
  String get guildSettingsEmojiUploadTitle => 'העלאת אימוג\'י';

  @override
  String get guildSettingsEmojiSlotsTitle => 'מקומות לאימוג\'י';

  @override
  String get guildSettingsEmojiDropZone => 'גרור ושחרר קובצי אימוג\'י לכאן';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'טעינת האימוג\'י נכשלה. יש לנסות שוב מאוחר יותר.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'לא נמצאו אימוג\'ים התואמים לחיפוש שלך.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'הגעת למספר המרבי של אימוג\'י. מחק אימוג\'י קיימים כדי לפנות מקום.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'שמות אימוג\'י צריכים לכלול לפחות 2 תווים ויכולים להשתמש באותיות, מספרים וקו תחתון. גודל האימוג\'י לא יעלה על $maxSize. תמונות סטטיות יוקטנו לגודל של 128x128 פיקסלים ויידחסו באופן אוטומטי. אימוג\'ים מונפשים וקבצי SVG צריכים כבר לעמוד במגבלה.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'לא ניתן היה להוסיף חלק מהאימוג\'י';

  @override
  String get guildSettingsEmojiRenameTitle => 'שנה שם אימוג\'י';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2–32 תווים, אותיות, מספרים, קווים תחתונים.';

  @override
  String get guildSettingsEmojiColumnName => 'שם';

  @override
  String get guildSettingsEmojiColumnUploader => 'הועלה על ידי';

  @override
  String get guildSettingsEmojiDeleteTitle => 'מחיקת אימוג\'י';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'למחוק את :$name:? לא ניתן לבטל.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel => 'מחק אימוג\'י זה מהאחסון ומה-CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'שם האימוג\'י חייב להיות באורך 2 תווים לפחות';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'שם האימוג\'י יכול להכיל עד 32 תווים';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'שם אימוג\'י שגוי';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'לא ניתן היה לשנות את שם האימוג\'י הזה';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'לא ניתן למחוק את האימוג\'י הזה';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'אפשר לאחרים לשכפל את האימוג\'י שלך';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'כאשר מופעל, חברים מקהילות אחרות יכולים להשתמש בקיצור הדרך \"שכפול\" בלחיצה אחת בתוך האפליקציה על האימוג\'י המותאמים אישית שלך. זה לא מונע מהם לשמור את התמונה ולהעלות אותה בעצמם.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'אפשר לאחרים לשכפל את המדבקות שלך';

  @override
  String get guildSettingsCloneStickerDescription =>
      'כאשר מופעל, חברים מקהילות אחרות יכולים להשתמש בקיצור הדרך \"שכפול\" בלחיצה אחת בתוך האפליקציה על המדבקות המותאמות אישית שלך. זה לא מונע מהם לשמור את התמונה ולהעלות אותה בעצמם.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'רק חברים עם ההרשאה \"$permission\" יכולים לשנות זאת.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'לא ניתן לעדכן את שכפול האימוג\'י';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'לא ניתן לעדכן את שכפול המדבקות';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'אימוג\'י שאינם מונפשים ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'אימוג\'י מונפש ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'חיפוש מדבקות';

  @override
  String get guildSettingsStickerSlotsTitle => 'מקומות למדבקות';

  @override
  String get guildSettingsStickerUploadTitle => 'העלאת מדבקה';

  @override
  String get guildSettingsStickerDropZone =>
      'גרור ושחרר קובץ מדבקה לכאן (אחד בכל פעם)';

  @override
  String get guildSettingsStickerDensity => 'צפיפות מדבקות';

  @override
  String get guildSettingsStickerDensityCozy => 'מרווח';

  @override
  String get guildSettingsStickerDensityCompact => 'קומפקטי';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'טעינת המדבקות נכשלה';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'אירעה שגיאה בטעינת המדבקות. יש לנסות שוב.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'לא נמצאו מדבקות התואמות לחיפוש שלך.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'הגעת למספר המרבי של מדבקות. מחק מדבקות קיימות כדי לפנות מקום.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'מדבקות נשמרות ברזולוציה של 320x320 פיקסלים וצריכות להיות קטנות מ-$maxSize. תמונות סטטיות יוקטנו ויידחסו באופן אוטומטי. מדבקות מונפשות וקבצי SVG צריכים לעמוד במגבלה כבר מראש.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'הוספת מדבקה';

  @override
  String get guildSettingsStickerEditTitle => 'עריכת מדבקה';

  @override
  String get guildSettingsStickerNameLabel => 'שם';

  @override
  String get guildSettingsStickerNameHint => 'המדבקה המדהימה שלי';

  @override
  String get guildSettingsStickerDescriptionLabel => 'תיאור';

  @override
  String get guildSettingsStickerDescriptionHint => 'תאר את המדבקה';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'תגיות ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'הוספת תגית';

  @override
  String get guildSettingsStickerTagAdd => 'הוספה';

  @override
  String get guildSettingsStickerNameRequired => 'שם הוא שדה חובה';

  @override
  String get guildSettingsStickerNameTooShort => 'השם חייב להכיל לפחות 2 תווים';

  @override
  String get guildSettingsStickerNameTooLong =>
      'השם חייב להיות בן 30 תווים או פחות';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'התיאור חייב להיות בן 500 תווים או פחות';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'לא ניתן ליצור את המדבקה הזו';

  @override
  String get guildSettingsStickerDeleteTitle => 'מחיקת מדבקה';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'למחוק את \"$name\"? לא ניתן לבטל.';
  }

  @override
  String get guildSettingsStickerPurgeLabel => 'מחק מדבקה זו מהאחסון ומה-CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'לא ניתן היה למחוק את המדבקה הזו';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'כדי ליצור webhook, פתח את $channelSettingsPath. עדיין ניתן לערוך ולארגן את כל ה-webhooks הקיימים כאן.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'משתמשים חסומים';

  @override
  String get guildSettingsInvitesTableInviter => 'מזמין';

  @override
  String get guildSettingsInvitesTableChannel => 'ערוץ';

  @override
  String get guildSettingsInvitesTableCode => 'קוד';

  @override
  String get guildSettingsInvitesTableUses => 'מספר שימושים';

  @override
  String get guildSettingsInvitesTableCreated => 'נוצר';

  @override
  String get guildSettingsInvitesTableExpires => 'תפוגה';

  @override
  String get guildSettingsAuditLogFilterUser => 'סינון לפי משתמש';

  @override
  String get guildSettingsAuditLogFilterAction => 'סינון לפי פעולה';

  @override
  String get createDm => 'יצירת צ\'אט';

  @override
  String get createGroupDm => 'יצירת צ\'אט קבוצתי';

  @override
  String get createDmNewMessage => 'הודעה חדשה';

  @override
  String get createDmSelectFriends => 'בחירת חברים';

  @override
  String get createDmChooseFriendsSubtitle => 'בחר חברים לשלוח להם הודעה.';

  @override
  String get createDmSearchFriends => 'חיפוש חברים';

  @override
  String get createDmNoFriendsFound => 'לא נמצאו חברים';

  @override
  String get createDmNoFriendsYet => 'אין לך חברים עדיין';

  @override
  String get createDmClaimToStartDms =>
      'תבע את החשבון שלך כדי להתחיל צ\'אטים פרטיים.';

  @override
  String get createDmVerifyToStartDms =>
      'יש לאמת את כתובת האימייל שלך כדי להתחיל בצ\'אטים פרטיים.';

  @override
  String get createDmVerifyYourEmail => 'אמת את כתובת האימייל שלך';

  @override
  String get createDmNewGroup => 'קבוצה חדשה';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'צור קבוצה חדשה עם $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'אישור קבוצה חדשה';

  @override
  String get createDmCreateNewGroup => 'יצירת קבוצה חדשה';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'הסר את $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'כבר יש לך קבוצה עם המשתמשים האלה. האם ברצונך ליצור קבוצה חדשה? גם זה בסדר!';

  @override
  String get createDmNoActivityYet => 'אין עדיין פעילות';

  @override
  String get createDmSomeUsersCantBeAdded => 'לא ניתן להוסיף חלק מהמשתמשים';

  @override
  String get createDmCreateWithoutThem => 'ליצור בלעדיהם';

  @override
  String get createDmUnaddableIntro =>
      'לא ניתן להוסיף את האנשים הבאים לצ\'אט הקבוצתי הזה:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'צור את ההודעה הקבוצתית עם יתרת $count הנמענים ודלג על האחרים?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'אין נמענים נוספים שאפשר ליצור איתם צ\'אט קבוצתי.';

  @override
  String get createDmUnaddableUserNotFound => 'משתמש לא נמצא';

  @override
  String get createDmUnaddableBlocked => 'אינך יכול לשלוח הודעה למשתמש זה';

  @override
  String get createDmUnaddableNotFriends => 'לא ברשימת החברים שלך';

  @override
  String get createDmUnaddableGroupDisabled =>
      'לא מאפשר/ת הוספה לצ\'אטים קבוצתיים';

  @override
  String get dmListMessagesTitle => 'הודעות';

  @override
  String get dmListDirectMessagesTitle => 'הודעות פרטיות';

  @override
  String get dmListFriendsButton => 'חברים';

  @override
  String get keybindsSearchShortcuts => 'חיפוש קיצורי דרך';

  @override
  String get keybindSectionDefaults => 'ברירות מחדל';

  @override
  String get keybindSectionMessages => 'הודעות';

  @override
  String get keybindSectionNavigation => 'ניווט';

  @override
  String get keybindSectionDragAndDrop => 'גרור ושחרר';

  @override
  String get keybindSectionChat => 'צ\'אט';

  @override
  String get keybindSectionVoiceAndVideo => 'קול ווידאו';

  @override
  String get keybindSectionMisc => 'שונות';

  @override
  String get keybindActionShowShortcutsList => 'הצגת רשימת קיצורי המקלדת';

  @override
  String get keybindActionCopyText => 'העתקת טקסט';

  @override
  String get keybindActionMarkUnread => 'סמן כלא נקרא';

  @override
  String get keybindActionFocusTextarea => 'מיקוד שדה טקסט';

  @override
  String get keybindActionSwitchCommunities => 'החלפה בין קהילות';

  @override
  String get keybindActionSwitchChannels => 'החלפה בין ערוצים';

  @override
  String get keybindActionHistoryBack => 'מעבר אחורה בהיסטוריית הערוצים שנצפו';

  @override
  String get keybindActionHistoryForward =>
      'מעבר קדימה בהיסטוריית הערוצים שנצפו';

  @override
  String get keybindActionJumpUnreadChannels => 'קפיצה בין ערוצים שלא נקראו';

  @override
  String get keybindActionJumpMentionChannels =>
      'קפיצה בין ערוצים שלא נקראו עם אזכורים';

  @override
  String get keybindActionJumpCurrentCall => 'קפיצה לשיחה הנוכחית';

  @override
  String get keybindActionToggleLastGuildDms =>
      'החלפה בין הקהילה האחרונה לצ\'אטים פרטיים';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'עבור לקהילה הקודמת או לצ\'אטים פרטיים';

  @override
  String get keybindActionNextCommunityOrDms =>
      'עבור לקהילה הבאה או לצ\'אטים פרטיים';

  @override
  String get keybindActionGoToDms => 'עבור להודעות הפרטיות';

  @override
  String get keybindActionGoToFirstCommunity => 'עבור לקהילה הראשונה';

  @override
  String get keybindActionGoToSecondCommunity => 'עבור לקהילה השנייה';

  @override
  String get keybindActionGoToThirdCommunity => 'עבור לקהילה השלישית';

  @override
  String get keybindActionGoToFourthCommunity => 'עבור לקהילה הרביעית';

  @override
  String get keybindActionGoToFifthCommunity => 'עבור לקהילה החמישית';

  @override
  String get keybindActionGoToSixthCommunity => 'עבור לקהילה השישית';

  @override
  String get keybindActionGoToSeventhCommunity => 'עבור לקהילה השביעית';

  @override
  String get keybindActionGoToEighthCommunity => 'עבור לקהילה השמינית';

  @override
  String get keybindActionToggleQuickSwitcher => 'הצגת/הסתרת המחליף המהיר';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'יצירת קהילה או הצטרפות אליה';

  @override
  String get keybindActionStartDragAndDrop => 'התחלת גרירה ושחרור';

  @override
  String get keybindActionMove => 'העברה';

  @override
  String get keybindActionDropItem => 'שחרור פריט';

  @override
  String get keybindActionCancel => 'ביטול';

  @override
  String get keybindActionMarkCommunityRead => 'סמן קהילה כנקראת';

  @override
  String get keybindActionMarkChannelRead => 'סמן ערוץ כנקרא';

  @override
  String get keybindActionStartGroupDm => 'התחלת צ\'אט קבוצתי';

  @override
  String get keybindActionTogglePinnedMessages => 'הצגת/הסתרת ההודעות המוצמדות';

  @override
  String get keybindActionToggleInbox => 'הצגת/הסתרת תיבת הדואר הנכנס';

  @override
  String get keybindActionMarkTopInboxRead =>
      'סמן את הערוץ העליון בתיבת הדואר הנכנס כנקרא';

  @override
  String get keybindActionMarkAllInboxRead =>
      'סמן את כל ערוצי תיבת הדואר הנכנס כנקראים';

  @override
  String get keybindActionToggleMemberList =>
      'הצגת/הסתרת רשימת החברים או הצ\'אט הקולי';

  @override
  String get keybindActionToggleEmojiPicker => 'הצגת/הסתרת בורר האימוג\'י';

  @override
  String get keybindActionToggleGifPicker => 'הצגת/הסתרת בורר ה-GIF';

  @override
  String get keybindActionToggleStickerPicker => 'הצגת/הסתרת בורר המדבקות';

  @override
  String get keybindActionScrollChatUp => 'גלול את הצ\'אט למעלה';

  @override
  String get keybindActionScrollChatDown => 'גלול את הצ\'אט למטה';

  @override
  String get keybindActionJumpOldestUnread =>
      'קפיצה להודעה הישנה ביותר שלא נקראה';

  @override
  String get keybindActionFocusComposer => 'מיקוד שדה הטקסט';

  @override
  String get keybindActionUploadFile => 'העלאת קובץ';

  @override
  String get keybindActionCopyChannelLink => 'העתקת קישור לערוץ';

  @override
  String get keybindActionToggleSavedMedia => 'הצגת/הסתרת המדיה השמורה';

  @override
  String get keybindActionSendVoiceMessage => 'שלח הודעה קולית';

  @override
  String get keybindActionAnswerCall => 'מענה לשיחה הנכנסת';

  @override
  String get keybindActionDeclineCall => 'דחה את השיחה הנכנסת';

  @override
  String get keybindActionStartDmCall => 'התחלת שיחה בצ\'אט פרטי או קבוצתי';

  @override
  String get keybindActionToggleSoundboard => 'הצגת/הסתרת הסאונדבורד';

  @override
  String get keybindActionToggleCompactCallView =>
      'הרחבה או כיווץ של תצוגת שיחה מקוצרת';

  @override
  String get keybindActionPushToTalkPriority => 'דיבור בלחיצה (עדיפות)';

  @override
  String get keybindActionVoiceActivityPriority => 'עדיפות לפעילות קולית';

  @override
  String get keybindActionOpenHelp => 'פתח עזרה';

  @override
  String get keybindActionSearchMessages => 'חיפוש הודעות';

  @override
  String get keybindActionOpenContextMenu => 'פתח את תפריט ההקשר';

  @override
  String get keybindActionOpenSettings => 'פתח את ההגדרות שלך';

  @override
  String get keybindActionOpenThemeStudio => 'פתיחת סטודיו העיצוב בחלון קופץ';

  @override
  String get keybindActionZoomIn => 'התקרבות';

  @override
  String get keybindActionZoomOut => 'התרחקות';

  @override
  String get keybindActionZoomReset => 'איפוס זום';

  @override
  String get clipboardPasteFailed =>
      'לא ניתן היה להדביק. הלוח היה ריק או חסום עבור אפליקציה זו.';

  @override
  String get homeQuickActionDms => 'הודעות ישירות';

  @override
  String get assistantNeedsLogin => 'Open the app and sign in first.';

  @override
  String get assistantNotInVoice => 'אינך בשיחה.';

  @override
  String get assistantNotFound => 'Couldn\'t find that.';

  @override
  String get assistantDmsDisabled => 'הודעות פרטיות מושבתות במופע זה.';

  @override
  String get assistantFailed => 'Couldn\'t complete that.';

  @override
  String get assistantOkMuted => 'המיקרופון מושתק.';

  @override
  String get assistantOkUnmuted => 'השתקת המיקרופון בוטלה.';

  @override
  String get assistantOkLeftVoice => 'יצאת מהערוץ הקולי.';

  @override
  String get assistantOkJoinedVoice => 'מצטרף לערוץ הקולי.';

  @override
  String get assistantOkStartedCall => 'מתחיל את השיחה.';

  @override
  String assistantOkStatusSet(String status) {
    return 'הסטטוס הוגדר ל-$status.';
  }

  @override
  String get assistantOkOpened => 'Opening the app.';

  @override
  String get assistantOkMessageSent => 'ההודעה נשלחה.';

  @override
  String get assistantOkCustomStatusSet => 'הסטטוס המותאם אישית עודכן.';

  @override
  String get assistantOkCustomStatusCleared => 'הסטטוס המותאם אישית נוקה.';

  @override
  String get guildNavbarAnnouncementChannel => 'ערוץ הכרזות';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'פרסם עדכונים שקהילות אחרות יכולות לעקוב אחריהם לערוצים שלהן';

  @override
  String get channelDetailsAnnouncementChannel => 'ערוץ הכרזות';

  @override
  String get channelSettingsAnnouncementChannel => 'ערוץ הכרזות';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'מאפשר לקהילות אחרות לעקוב אחר הערוץ הזה ולקבל עותקים של מה שאתה מפרסם.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'להפסיק להיות ערוץ הכרזות?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ערוצים עוקבים אחר ערוץ זה. המרתו לערוץ טקסט תסיר את המעקבים האלה.',
      two:
          'שני ערוצים עוקבים אחר ערוץ זה. המרתו לערוץ טקסט תסיר את המעקבים האלה.',
      one: 'ערוץ אחד עוקב אחר ערוץ זה. המרתו לערוץ טקסט תסיר את המעקב הזה.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'המרת ערוץ זה לערוץ טקסט תבטל את המעקב של כל הערוצים שעוקבים אחריו.';

  @override
  String get channelSettingsConvertChannel => 'המר';

  @override
  String get channelSettingsConvertFailed => 'לא ניתן היה להמיר את הערוץ הזה';

  @override
  String get channelSettingsChannelHasFollowers =>
      'ערוצים אחרים עדיין עוקבים אחר ערוץ זה. הסר את המעקבים האלה לפני ההמרה.';

  @override
  String get channelMenuFollow => 'עקוב אחר ערוץ';

  @override
  String get channelFollowTitle => 'עקוב אחר הערוץ הזה';

  @override
  String get channelFollowBody =>
      'בחר לאן יישלחו ההודעות שפורסמו בו. ניתן לבטל את המעקב בכל עת בהגדרות קהילה ← Webhooks.';

  @override
  String get channelFollowCommunity => 'קהילה';

  @override
  String get channelFollowChannel => 'ערוץ';

  @override
  String get channelFollowAgeWarning =>
      'זה ערוץ עם הגבלת גיל. עדכונים יכולים להישלח רק לערוצים עם הגבלת גיל.';

  @override
  String get channelFollowContentWarning =>
      'הערוץ הזה מכיל אזהרת תוכן. עדכונים יכולים להישלח רק לערוצים עם אזהרת תוכן או הגבלת גיל.';

  @override
  String get channelFollowHiddenHint =>
      'קהילות וערוצים שבהם אינך יכול לנהל Webhooks מוסתרים.';

  @override
  String get channelFollowEmpty =>
      'אינך יכול לנהל Webhooks באף קהילה. בקש ממנהל לעקוב אחר הערוץ הזה.';

  @override
  String get channelFollowSubmit => 'עקוב';

  @override
  String get channelFollowFailed => 'לא ניתן היה לעקוב אחר הערוץ הזה.';

  @override
  String get channelFollowSuccessTitle => 'עדכונים בדרך!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'הודעות שפורסמו ב-$sourceName יופיעו ב-#$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'הבנתי!';

  @override
  String get channelFollowBarrier =>
      'עקוב אחר הערוץ הזה כדי לקבל את ההכרזות האלה בערוץ שתבחר.';

  @override
  String get channelHeaderFollow => 'עקוב אחר ערוץ';

  @override
  String get chatMessagePublish => 'פרסם';

  @override
  String get chatMessagePublished => 'פורסם';

  @override
  String get chatMessagePublishConfirmTitle => 'לפרסם הודעה?';

  @override
  String get chatMessagePublishConfirmBody =>
      'פעולה זו שולחת עותק לכל ערוץ שעוקב אחרי ערוץ זה.';

  @override
  String get chatMessagePublishedToast => 'ההודעה פורסמה';

  @override
  String get chatMessageAlreadyPublished => 'ההודעה הזו כבר פורסמה.';

  @override
  String get chatMessagePublishFailedTitle => 'לא ניתן לפרסם הודעה זו';

  @override
  String get chatMessagePublishFailedBody => 'משהו השתבש. נסה שוב בעוד רגע.';

  @override
  String get chatMessagePublishLimitTitle => 'לאט לאט';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'תוכל לפרסם שוב בעוד $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'אתה מפרסם מהר מדי. נסה שוב בעוד רגע.';

  @override
  String get chatMessageDeletePublished =>
      'פעולה זו תסיר גם את העותקים שנשלחו לערוצים העוקבים אחרי ערוץ זה.';

  @override
  String get chatMessageEditPublishedTitle => 'עריכת הודעה שפורסמה?';

  @override
  String get chatMessageEditPublishedBody =>
      'זה מעדכן את העותקים שנשלחו לערוצים שעוקבים אחרי ערוץ זה.';

  @override
  String get chatMessageEditPublishedSave => 'שמירה';

  @override
  String get chatMessageEditLimitTitle => 'לאט לאט';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'תוכל לערוך את ההודעה שפורסמה שוב בעוד $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'אתה עורך את ההודעה שפורסמה מהר מדי. נסה שוב בעוד רגע.';

  @override
  String get chatMessageOriginalDeleted => '[ההודעה המקורית נמחקה]';

  @override
  String get userTagCommunity => 'קהילה';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username הגדיר/ה את הערוץ הזה לעקוב אחר $source. הודעות שפורסמו שם יופיעו כאן.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username הגדיר/ה את הערוץ הזה לעקוב אחר $source.';
  }

  @override
  String get publishNudgeNotSent => 'עדיין לא נשלח לעוקבים.';

  @override
  String get publishNudgeHideForever => 'אל תציג שוב';

  @override
  String get publishNudgeDismiss => 'סגירה';

  @override
  String get channelSettingsFollowedChannels => 'ערוצים במעקב';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'ערוצי הכרזות שערוץ זה עוקב אחריהם. בטל מעקב כדי להפסיק לקבל עותקים.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'ערוצי הכרזות שאחריהם עוקבים ערוצים בקהילה זו.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'מאת $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'העדכונים מושהים מכיוון שערוץ המקור אינו זמין עוד.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'להפסיק לעקוב אחר $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'ערוץ זה יפסיק לקבל עותקים מערוץ ההכרזות ההוא.';

  @override
  String get channelSettingsUnfollow => 'בטל מעקב';

  @override
  String get crosspostCommunityTitle => 'קהילה';

  @override
  String get crosspostGoToCommunity => 'מעבר לקהילה';

  @override
  String get crosspostJoinCommunity => 'הצטרף לקהילה';

  @override
  String get crosspostSourceFailed =>
      'לא ניתן היה לטעון את הקהילה הזו. נסה שוב בעוד רגע.';

  @override
  String crosspostMembers(int count) {
    return '$count חברים';
  }

  @override
  String crosspostOnline(int count) {
    return '$count מחוברים';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דקות',
      two: 'שתי דקות',
      one: 'דקה אחת',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שניות',
      two: 'שתי שניות',
      one: 'שנייה אחת',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'סוג ערוץ לא נתמך';

  @override
  String get channelUnsupportedBody =>
      'גרסה זו של האפליקציה אינה תומכת בסוג ערוץ זה.';

  @override
  String get channelDetailsUnsupportedChannel => 'ערוץ לא נתמך';

  @override
  String get forumChannelTypeForum => 'פורום';

  @override
  String get forumChannelTypeForumDescription =>
      'פוסטים מאורגנים לפי נושא ותגיות';

  @override
  String get forumChannelTypeMedia => 'מדיה';

  @override
  String get forumChannelTypeMediaDescription =>
      'פוסטים המבוססים על תמונות וסרטונים';

  @override
  String get forumNewPost => 'פוסט חדש';

  @override
  String get forumNewMediaPost => 'פוסט מדיה חדש';

  @override
  String get forumSearchPosts => 'חפש פוסטים';

  @override
  String get forumViewOptions => 'מיון ותצוגה';

  @override
  String get forumSearchIndexing =>
      'החיפוש עדיין בהכנה עבור הקהילה הזו. הפוסטים יופיעו כאן ברגע שהוא יהיה מוכן.';

  @override
  String get forumNoPosts => 'עדיין אין פוסטים';

  @override
  String get forumNoPostsHint => 'היה הראשון לפתוח שיחה כאן.';

  @override
  String get forumNoSearchResults => 'לא נמצאו פוסטים התואמים לחיפוש שלך';

  @override
  String get forumNoSearchResultsHint =>
      'נסה מילים אחרות או נקה את מסנן התגיות.';

  @override
  String get forumCreateFirstPost => 'יצירת הפוסט הראשון';

  @override
  String get forumOlderPosts => 'פוסטים ישנים יותר';

  @override
  String get forumPostsLoadFailed => 'לא ניתן היה לטעון את הפוסטים.';

  @override
  String get forumRetry => 'נסה שוב';

  @override
  String get forumPostPinned => 'מוצמד';

  @override
  String get forumPostLocked => 'נעול';

  @override
  String get forumPostArchived => 'בארכיון';

  @override
  String get forumPostNewBadge => 'חדש';

  @override
  String get forumPostStarterDeleted => 'ההודעה המקורית נמחקה.';

  @override
  String get forumPostBlockedAuthor => 'פוסט ממישהו שחסמת';

  @override
  String get threadBlockedAuthor => 'שרשור ממישהו שחסמת';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count הודעות חדשות',
      one: '$count הודעה חדשה',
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
  String get forumPostReact => 'הוספת ריאקציית ברירת המחדל';

  @override
  String get forumOpenPost => 'פתח פוסט';

  @override
  String get forumEditTags => 'ערוך תגיות';

  @override
  String get forumSaveTags => 'שמור תגיות';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בחר עד $count תגיות.',
      one: 'בחר תגית אחת לכל היותר.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'הצמדת פוסט';

  @override
  String get forumUnpinPost => 'בטל הצמדת פוסט';

  @override
  String get forumMarkPostRead => 'סמן כנקרא';

  @override
  String get forumReportPost => 'דיווח על פוסט';

  @override
  String get forumCopyPostLink => 'העתקת קישור';

  @override
  String get forumPostGuidelines => 'הנחיות לפרסום';

  @override
  String get forumGuidelinesPlaceholder =>
      'ספר לאנשים מה לפרסם כאן ואיך לפרסם את זה.';

  @override
  String get forumPostTitle => 'כותרת';

  @override
  String get forumPostMessage => 'הודעה';

  @override
  String get forumPostMessagePlaceholder =>
      'כתוב את ההודעה הראשונה של הפוסט שלך';

  @override
  String get forumPostMediaPlaceholder => 'הוסף כיתוב';

  @override
  String get forumPostTags => 'תגיות';

  @override
  String get forumPostTagsRequired => 'תגיות (חובה)';

  @override
  String get forumPostAddMedia => 'הוסף מדיה';

  @override
  String get forumPostAddFile => 'הוסף קובץ';

  @override
  String get forumPostRemoveAttachment => 'הסר קובץ מצורף';

  @override
  String get forumPostSubmit => 'פרסם';

  @override
  String get forumPostTitleRequired => 'תן כותרת לפוסט שלך.';

  @override
  String get forumPostMediaRequired =>
      'הוסף לפחות תמונה או סרטון אחד כדי לפרסם כאן.';

  @override
  String get forumPostContentRequired => 'כתוב הודעה או הוסף קובץ.';

  @override
  String get forumSortLatestActivity => 'פעילות אחרונה';

  @override
  String get forumSortCreationTime => 'תאריך פרסום';

  @override
  String get forumLayoutList => 'תצוגת רשימה';

  @override
  String get forumLayoutGallery => 'תצוגת גלריה';

  @override
  String get forumNewPostsUnread => 'הצג כלא נקרא עבור פוסטים חדשים';

  @override
  String get forumNewPostsUnreadDescription =>
      'סמן את הערוץ הזה כלא נקרא כשמישהו יוצר פוסט.';

  @override
  String get forumPostSlowmode => 'מצב איטי לפוסטים';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'המתנה בין יצירת פוסטים. \"$bypassSlowmodePermissionLabel\" יכול לעקוף זאת.';
  }

  @override
  String get forumMessageSlowmode => 'מצב איטי להודעות בפוסטים';

  @override
  String get forumMessageSlowmodeDescription =>
      'מצב איטי שחל על הודעות בפוסטים חדשים.';

  @override
  String get forumDefaultAutoArchive => 'הסתר לאחר חוסר פעילות';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'פוסטים חדשים מועברים לארכיון אחרי פרק זמן כזה ללא פעילות.';

  @override
  String get forumDefaultReaction => 'ריאקציה כברירת מחדל';

  @override
  String get forumSetDefaultReaction => 'בחר אימוג\'י';

  @override
  String get forumChangeDefaultReaction => 'שינוי';

  @override
  String get forumRemoveDefaultReaction => 'הסר';

  @override
  String get forumDefaultSortOrder => 'סדר מיון ברירת מחדל';

  @override
  String get forumDefaultLayout => 'פריסה כברירת מחדל';

  @override
  String get forumTagMatchSetting => 'סינון תגיות';

  @override
  String get forumTagMatchSome => 'התאמה לכל אחת מהתגיות שנבחרו';

  @override
  String get forumTagMatchAll => 'התאמה לכל התגיות שנבחרו';

  @override
  String get forumRequireTag => 'חיוב תגיות';

  @override
  String get forumRequireTagDescription =>
      'אנשים חייבים לבחור לפחות תגית אחת כשהם יוצרים פוסט.';

  @override
  String get forumHideMediaDownloads => 'הסתר אפשרויות הורדת מדיה';

  @override
  String get forumHideMediaDownloadsDescription =>
      'הסתר את האפשרויות להורדה, לפתיחה בדפדפן ולהעתקת קישור עבור תמונות וסרטונים בפוסטים.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'תגיות ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'תגיות עוזרות לאנשים למצוא ולסנן פוסטים. רק מנהלים יכולים להחיל תגיות מנוהלות.';

  @override
  String get forumCreateTag => 'יצירת תגית';

  @override
  String get forumEditTag => 'עריכת תגית';

  @override
  String get forumSaveTag => 'שמור תגית';

  @override
  String get forumDeleteTag => 'מחיקת תגית';

  @override
  String get forumTagName => 'שם התגית';

  @override
  String get forumTagEmoji => 'אימוג\'י';

  @override
  String get forumTagRemoveEmoji => 'הסר אימוג\'י';

  @override
  String get forumTagModerated => 'רק מנהלים יכולים להחיל';

  @override
  String get forumTagModeratedDescription =>
      'רק חברים שיכולים לנהל שרשורים יכולים להחיל או להסיר את התגית הזו.';

  @override
  String get forumTagModeratedBadge => 'מנוהלת';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'תוכל לפרסם שוב בעוד $seconds שניות.',
      one: 'תוכל לפרסם שוב בעוד שנייה אחת.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'להתחיל במצב P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'השמע והווידאו עוברים ישירות בין המשתתפים, עם השהיה נמוכה יותר. משתתפים אחרים יכולים לראות את כתובת ה-IP שלך. עד $maxParticipants אנשים יכולים להשתתף. מי שלא יכול להתחבר ישירות לא יוכל להשתתף עד שמישהו יעבור לשיחה רגילה.';
  }

  @override
  String get voiceP2pStartConfirm => 'התחל במצב P2P';

  @override
  String get voiceP2pStartStandard => 'התחל שיחה רגילה';

  @override
  String get voiceP2pJoinTitle => 'להצטרף לשיחת P2P?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'השיחה הזו מחברת את המשתתפים ישירות. משתתפים אחרים יכולים לראות את כתובת ה-IP שלך. עד $maxParticipants אנשים יכולים להשתתף. אם לא תוכל להתחבר ישירות, לא תוכל להשתתף עד שמישהו יעבור לשיחה רגילה.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'הערוץ הזה מאפשר רק שיחות P2P. המשתתפים מתחברים ישירות ויכולים לראות את כתובת ה-IP שלך. עד $maxParticipants אנשים יכולים להשתתף. אם לא תוכל להתחבר ישירות, לא תוכל להשתתף.';
  }

  @override
  String get voiceP2pJoinConfirm => 'הצטרף';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'אל תשאל שוב, הסכם תמיד';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel => 'הסכם תמיד להצטרף לשיחות P2P';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'הצטרף לשיחות P2P בלי לשאול. משתתפים אחרים יכולים לראות את כתובת ה-IP שלך.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'חיבור ישיר. המדיה מוצפנת בין המשתתפים.';

  @override
  String get voiceP2pSwitchToStandard => 'החלף לשיחה רגילה';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'כל המשתתפים בשיחה יעברו לשיחה רגילה דרך השרת.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'לא ניתן היה ליצור חיבור ישיר. צא מהשיחה או העבר את כולם לשיחה רגילה.';

  @override
  String get voiceP2pUnavailableError => 'שיחות P2P אינן זמינות כרגע.';

  @override
  String get voiceP2pConsentRequiredError =>
      'השיחה הזו היא P2P ונדרשת הסכמתך כדי להצטרף.';

  @override
  String get voiceChannelFullError => 'השיחה הזו מלאה.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'שיתוף מסך מהמכשיר הזה אינו זמין בשיחות P2P.';

  @override
  String get channelMenuJoinP2p => 'התחל שיחת P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'שיחות P2P בלבד';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'המשתתפים מתחברים ישירות ויכולים לראות את כתובות ה-IP זה של זה. כולם חייבים להסכים לפני ההצטרפות. עד $maxParticipants אנשים יכולים להשתתף.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'לא ניתן להתחבר ישירות אל $name';
  }

  @override
  String get favoritesRenameCategory => 'שנה שם קטגוריה';

  @override
  String get friendAcceptFailedTitle => 'לא ניתן לאשר את בקשת החברות';

  @override
  String get friendAcceptUnavailable =>
      'בקשת החברות הזו כבר לא זמינה. רענן ונסה שוב.';

  @override
  String get friendAcceptClaimToAccept =>
      'יש לסיים את ההרשמה כדי לקבל בקשות חברות.';

  @override
  String get friendAcceptFailedMessage =>
      'לא ניתן היה לאשר את בקשת החברות. יש לנסות שוב.';

  @override
  String get friendCancelFailedTitle => 'לא ניתן לבטל את בקשת החברות';

  @override
  String get friendIgnoreFailedTitle => 'לא ניתן להתעלם מבקשת החברות';

  @override
  String get friendIgnoreFailedMessage =>
      'לא ניתן היה להתעלם מבקשת החברות. יש לנסות שוב.';

  @override
  String get friendRemoveFailedTitle => 'לא ניתן להסיר חבר';

  @override
  String get friendRemoveFailedMessage =>
      'לא ניתן להסיר את החבר הזה. יש לנסות שוב.';

  @override
  String get userBlockFailedTitle => 'לא ניתן לחסום את המשתמש';

  @override
  String get userBlockSystemAccount => 'לא ניתן לחסום חשבון זה.';

  @override
  String get userBlockFailedMessage => 'לא ניתן לחסום משתמש זה. יש לנסות שוב.';

  @override
  String get userUnblockFailedTitle => 'לא ניתן לבטל את חסימת המשתמש';

  @override
  String get userUnblockFailedMessage =>
      'לא ניתן לבטל את חסימת המשתמש. יש לנסות שוב.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'לבטל את בקשת החברות שלך אל $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'משהו השתבש';

  @override
  String get errorUnexpectedTryAgain => 'אירעה שגיאה בלתי צפויה. יש לנסות שוב.';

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
  String get errorMessagingPausedTitle => 'שליחת ההודעות מושהית';

  @override
  String get errorMessagingPausedMessage =>
      'שליחת ההודעות בחשבון שלך מושהית כרגע. באימייל שלך מחכה לך שלב קצר אחד כדי להמשיך.';

  @override
  String get errorFeatureDisabledTitle => 'התכונה מושבתת זמנית';

  @override
  String get errorFeatureDisabledMessage =>
      'התכונה הזו מושהית. יש לנסות שוב מאוחר יותר.';

  @override
  String get dmErrorStartConversationTitle => 'לא ניתן להתחיל את השיחה הזו';

  @override
  String get dmErrorCannotMessageMessage =>
      'ייתכן שהמשתמש לא מקבל ממך הודעות, או שכבר אין לכם קהילה משותפת.';

  @override
  String get dmErrorUnknownUserMessage =>
      'המשתמש הזה כבר לא קיים. רענן ונסה שוב.';

  @override
  String get dmErrorClaimMessage =>
      'עליך לתבוע את החשבון שלך לפני שתוכל להתחיל צ\'אט.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'עליך לאמת את כתובת האימייל שלך לפני שתוכל להתחיל צ\'אט.';

  @override
  String get dmErrorTooManyRecipientsTitle => 'בקבוצה הזו יש יותר מדי אנשים';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'הוספת יותר אנשים ממה שמותר בצ\'אט קבוצתי. הסר כמה ונסה שוב.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'הגעת למגבלת הצ\'אטים הקבוצתיים';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'לך או למישהו שאתה מוסיף כבר יש את המספר המרבי של צ\'אטים קבוצתיים פתוחים. צא מאחד מהם ונסה שוב.';

  @override
  String get groupDmAddFailedTitle => 'לא ניתן להוסיף לקבוצה';

  @override
  String get groupDmInviteFailedTitle => 'לא ניתן ליצור קישור הזמנה';

  @override
  String get dmCloseFailedTitle => 'לא ניתן היה לסגור את הצ\'אט';

  @override
  String get groupDmLeaveFailedTitle => 'לא ניתן לעזוב את הקבוצה';

  @override
  String get inviteJoinFailedTitle => 'לא ניתן להצטרף לקהילה';

  @override
  String get inviteErrorPausedMessage =>
      'המנהלים השהו את ההזמנות, ולא ניתן להצטרף כרגע.';

  @override
  String get inviteErrorAtCapacityTitle => 'הקהילה הגיעה למגבלת החברים';

  @override
  String get inviteErrorAtCapacityMessage =>
      'הקהילה הזו הגיעה למגבלת החברים המקסימלית שלה ואינה מקבלת חברים חדשים כרגע.';

  @override
  String get inviteErrorPresenceTitle => 'נדרש חיבור ל-Gateway';

  @override
  String get inviteErrorPresenceMessage =>
      'הזמנות זמניות דורשות חיבור פעיל. בדוק את החיבור שלך ונסה שוב.';

  @override
  String get inviteErrorBannedTitle => 'נחסמת';

  @override
  String get inviteErrorBannedMessage =>
      'נחסמת מהקהילה הזו ואינך יכול להצטרף אליה.';

  @override
  String get inviteErrorIpBannedTitle => 'כתובת ה-IP שלך נחסמה';

  @override
  String get inviteErrorIpBannedMessage =>
      'כתובת ה-IP שלך נחסמה מהקהילה הזו ואינך יכול להצטרף.';

  @override
  String get inviteErrorClaimTitle => 'נדרש אימות חשבון';

  @override
  String get inviteErrorClaimMessage => 'הוסף קודם אימייל וסיסמה לחשבון שלך.';

  @override
  String get leaveCommunityFailedTitle => 'היציאה מהקהילה נכשלה';

  @override
  String get leaveCommunityFailedMessage =>
      'לא ניתן לעזוב כרגע. יש לנסות שוב בעוד רגע.';

  @override
  String get chatSendFailedTitle => 'ההודעה שלך לא נשלחה';

  @override
  String get chatSendFailedMessage => 'נסה לשלוח את ההודעה שוב.';

  @override
  String get chatSendTooQuickTitle => 'אתה שולח הודעות מהר מדי';

  @override
  String get chatRateLimitedMessage => 'האט קצת — המתן רגע לפני שתנסה שוב.';

  @override
  String get chatMatureContentTitle => 'תוכן למבוגרים אינו מותר';

  @override
  String get chatMatureContentGuildMessage =>
      'הערוץ הזה אינו מסומן ככולל תוכן למבוגרים. תוכן למבוגרים ניתן לשלוח רק בערוצים המסומנים ככאלה. בקש ממנהל לעדכן את הערוץ הזה אם זה מתאים.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'אתה או האדם שאתה שולח לו הודעה בחרתם לחסום מדיה רגישה בהודעות ישירות. כל אחד מכם יכול לשנות זאת ב-$settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'הקבוצה הזו אינה מסומנת כבעלת תוכן למבוגרים. בעל הקבוצה יכול להפעיל תוכן למבוגרים בהגדרות הקבוצה אם כל חבריה מעל גיל 18.';

  @override
  String get chatFileTooLargeTitle => 'גודל הקובץ גדול מדי';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'קובץ אחד או יותר שאתה מנסה להעלות חורג ממגבלת הגודל המקסימלית של $maxSize לקובץ.';
  }

  @override
  String get chatHeavyTitle => 'וואו, זה כבד';

  @override
  String get chatReactionsHeavyMessage =>
      'זו הודעה עמוסה במיוחד. יש להסיר חלק מהריאקציות לפני הוספת ריאקציות נוספות.';

  @override
  String get chatReactionTimedOut =>
      'אינך יכול להוסיף ריאקציות חדשות כשאתה בפסק זמן.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קבצים',
      one: 'קובץ אחד',
    );
    return 'אפשר להעלות רק $_temp0 בכל פעם. נסה שוב עם פחות קבצים.';
  }

  @override
  String get chatEditTooQuickTitle => 'אתה עורך הודעות מהר מדי';

  @override
  String get chatEditFailedMessage => 'נסה לערוך את ההודעה שוב.';

  @override
  String get chatDeleteTooQuickTitle => 'אתה מוחק הודעות מהר מדי';

  @override
  String get chatDeleteTooQuickMessage => 'המתן רגע לפני מחיקת הודעות נוספות.';

  @override
  String get chatDeleteFailedTitle => 'לא ניתן היה למחוק את ההודעה הזו';

  @override
  String get chatDeleteFailedMessage => 'נסה למחוק את ההודעה שוב.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'לא ניתן היה למחוק את הקובץ המצורף';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'נסה למחוק את הקובץ המצורף שוב.';

  @override
  String get chatAltTextFailedTitle => 'לא ניתן היה לעדכן את הטקסט החלופי';

  @override
  String get chatAltTextUnknownMessage => 'ההודעה הזו כבר לא קיימת.';

  @override
  String get chatAltTextNoPermission => 'אינך יכול לערוך הודעה זו.';

  @override
  String get chatAltTextUnavailable =>
      'העריכה אינה זמינה באופן זמני. יש לנסות שוב מאוחר יותר.';

  @override
  String get chatAltTextFailedMessage =>
      'לא ניתן היה לעדכן את הטקסט החלופי. יש לנסות שוב.';

  @override
  String get chatPinFailedTitle => 'הצמדת ההודעה נכשלה';

  @override
  String get chatUnpinFailedTitle => 'ביטול הצמדת ההודעה נכשל';

  @override
  String get chatPinFailedMessage => 'משהו השתבש. יש לנסות שוב מאוחר יותר.';

  @override
  String get chatPinBlockedMessage =>
      'אינך יכול ליצור אינטראקציה עם משתמש זה כרגע.';

  @override
  String get bookmarkLimitTitle => 'הגעת למגבלת הסימניות';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count סימניות',
      one: 'סימנייה אחת',
    );
    return 'יש לך $_temp0. הסר אחת כדי להוסיף אחרת.';
  }

  @override
  String get savedMediaLimitTitle => 'הגעת למגבלת המדיה השמורה';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פריטי מדיה שמורים',
      one: 'פריט מדיה שמור אחד',
    );
    return 'הגעת למגבלה של $_temp0. הסר אחד כדי להוסיף אחר.';
  }

  @override
  String get errorContentBlockedTitle => 'התוכן נחסם';

  @override
  String get errorContentBlockedMessage =>
      'הפעולה שלך לא הושלמה כי היא סומנה על ידי מערכות הבטיחות שלנו. אם לדעתך מדובר בטעות, אנא פנה לתמיכה.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'הפעולה שלך לא הושלמה כי היא סומנה על ידי מערכות הבטיחות שלנו. אם לדעתך מדובר בטעות, אנא פנה למנהלי המערכת של המופע הזה.';

  @override
  String get channelDeletedToast => 'הערוץ נמחק';

  @override
  String get categoryDeletedToast => 'הקטגוריה נמחקה';

  @override
  String get channelDeleteNoPermissionTitle => 'אינך יכול למחוק זאת';

  @override
  String get channelDeleteNoPermissionChannel =>
      'אין לך הרשאה למחוק את הערוץ הזה.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'אין לך הרשאה למחוק קטגוריה זו.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'כבר נמחק';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'הערוץ הזה כבר לא קיים. ייתכן שהוא נמחק.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'קטגוריה זו כבר לא קיימת. ייתכן שהיא נמחקה.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'לא ניתן היה למחוק את הערוץ הזה';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'לא ניתן היה למחוק את הקטגוריה הזו';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'לא ניתן היה לעדכן את הרשאות הערוץ';

  @override
  String get channelSettingsSaveFailedTitle =>
      'לא ניתן היה לשמור את הגדרות הערוץ';

  @override
  String get emojiSlotsFullTitle => 'אין מקומות פנויים לאימוג\'י';

  @override
  String get stickerSlotsFullTitle => 'אין מקומות פנויים למדבקות';

  @override
  String get emojiSomeFailedMessage =>
      'יש לבדוק את הקבצים האלה ולנסות שוב עם תמונות קטנות או פשוטות יותר.';

  @override
  String get emojiNameInvalidCharacters =>
      'שמות אימוג\'י יכולים להכיל רק אותיות, מספרים וקווים תחתונים.';

  @override
  String get emojiErrorGoneTitle => 'האימוג\'י הזה כבר לא קיים';

  @override
  String get emojiRenameGoneMessage =>
      'ייתכן שהוא נמחק. השם שוחזר למצבו הקודם.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'אינך יכול לשנות את שם האימוג\'י הזה';

  @override
  String get emojiRenameNoPermissionMessage =>
      'אין לך הרשאה לשנות את שם האימוג\'י הזה. השם שוחזר לשם הקודם.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'יש להמתין רגע ולנסות לשנות את השם שוב.';

  @override
  String get emojiRenameFailedMessage =>
      'השם שוחזר למה שהיה קודם. יש לנסות שוב בעוד רגע.';

  @override
  String get emojiDeleteGoneMessage => 'נראה שהוא כבר נמחק.';

  @override
  String get emojiDeleteNoPermissionTitle => 'אינך יכול למחוק את האימוג\'י הזה';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'אין לך הרשאה למחוק את האימוג\'י הזה.';

  @override
  String get emojiDeleteRateLimitedMessage => 'יש להמתין רגע ולנסות למחוק שוב.';

  @override
  String get stickerTooLargeTitle => 'המדבקה גדולה מדי';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'שירות ההעלאה דחה את המדבקה הזו מכיוון שהיא גדולה מ-$maxSize. נסה קובץ קטן יותר, תמונה פשוטה יותר או אנימציה קצרה יותר.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'משהו השתבש במהלך הכנת המדבקה. נסה קובץ אחר או נסה שוב בעוד רגע.';

  @override
  String get stickerUpdateFailedTitle => 'לא ניתן היה לעדכן את המדבקה הזו';

  @override
  String get moderationTimeoutFailed =>
      'הטלת פסק זמן על החבר נכשלה. יש לנסות שוב.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'הסרת פסק הזמן נכשלה. יש לנסות שוב.';

  @override
  String get moderationKickFailed => 'הוצאת החבר נכשלה. יש לנסות שוב.';

  @override
  String get moderationBanFailed => 'חסימת החבר נכשלה. יש לנסות שוב.';

  @override
  String get transferOwnershipFailedTitle => 'העברת הבעלות נכשלה';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'לא ניתן להעביר את הבעלות אל $username כרגע.';
  }

  @override
  String get revokeBanFailedTitle => 'לא ניתן לבטל את החסימה';

  @override
  String get voiceModerationNoPermissionTitle => 'אינך יכול לעשות זאת';

  @override
  String get voiceModerationNoPermissionMessage =>
      'אין לך הרשאה לבצע פעולה זו על חבר זה.';

  @override
  String get voiceModerationLeftTitle => 'החבר עזב את השיחה';

  @override
  String get voiceModerationLeftMessage => 'החבר הזה כבר לא מחובר לערוץ הקולי.';

  @override
  String get voiceModerationUnknownMemberTitle => 'חבר לא נמצא';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'החבר הזה כבר לא נמצא בקהילה. רענן ונסה שוב.';

  @override
  String get voiceJoinTimedOut => 'אינך יכול להצטרף כשאתה בפסק זמן.';

  @override
  String get voiceJoinClaimAccount =>
      'תבע את החשבון שלך כדי להצטרף לערוץ הקולי הזה.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'תבע את החשבון שלך כדי להתחיל שיחות אחד על אחד או להצטרף אליהן.';

  @override
  String get voiceJoinUserLimit =>
      'הערוץ הקולי הזה הגיע למגבלת המשתמשים. נסה שוב מאוחר יותר או הצטרף לערוץ אחר.';

  @override
  String get voiceJoinConnectionLimit =>
      'הגעת למגבלת החיבורים של הערוץ הקולי הזה.';

  @override
  String get voiceJoinChannelUnavailable => 'הערוץ הקולי הזה אינו זמין עוד.';

  @override
  String get avatarUploadFailedTitle => 'לא ניתן היה להעלות את האווטאר';

  @override
  String get bannerUploadFailedTitle => 'לא ניתן היה להעלות את הבאנר';

  @override
  String get animatedImageUseStatic => 'העלה במקום זאת תמונה סטטית.';

  @override
  String get passkeyDeleteFailedTitle => 'לא ניתן היה למחוק את מפתח הגישה';

  @override
  String get premiumPaymentsUnavailableTitle => 'התשלומים אינם זמינים';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'התשלומים אינם זמינים באופן זמני. יש לנסות שוב בעוד רגע.';

  @override
  String get premiumNoSubscriptionTitle => 'אין מנוי פעיל';

  @override
  String get premiumNoSubscriptionMessage =>
      'לא מצאנו מנוי פעיל בחשבון זה. רענן ונסה שוב.';

  @override
  String get premiumAlreadyCancelingTitle => 'כבר מוגדר לביטול';

  @override
  String get premiumAlreadyCancelingMessage =>
      'המנוי שלך כבר מוגדר לביטול בסוף תקופת החיוב.';

  @override
  String get premiumNotCancelingTitle => 'המנוי אינו מתוזמן לביטול';

  @override
  String get premiumNotCancelingMessage =>
      'המנוי שלך לא מוגדר לביטול, כך שאין מה להפעיל מחדש.';

  @override
  String get premiumCancelFailedTitle => 'לא ניתן לבטל את המנוי שלך';

  @override
  String get premiumCancelFailedMessage =>
      'משהו השתבש בעת ביטול המנוי שלך. יש לנסות שוב בעוד רגע.';

  @override
  String get premiumReactivateFailedTitle => 'לא ניתן להפעיל מחדש את המנוי שלך';

  @override
  String get premiumReactivateFailedMessage =>
      'משהו השתבש במהלך הפעלת המנוי מחדש. יש לנסות שוב בעוד רגע.';

  @override
  String get premiumRefundConfirmTitle =>
      'לקבל החזר כספי על הרכישה האחרונה שלך?';

  @override
  String get premiumRefundConfirmBody =>
      'פעולה זו תזכה אותך על החשבונית האחרונה שלך ותבטל כל מנוי משויך. לא תוכל לבצע החזר עצמי נוסף במשך 30 יום.';

  @override
  String get premiumRefundConfirm => 'קבלת החזר כספי';

  @override
  String get premiumRefundIssuedToast =>
      'ההחזר בוצע. ייתכן שיחלפו כמה ימי עסקים עד שיופיע.';

  @override
  String get premiumRefundOutsideWindowTitle => 'מחוץ לחלון ההחזר הכספי';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'הרכישה האחרונה שלך אינה עומדת עוד בחלון הזמן להחזר כספי. צור קשר עם התמיכה בנושאי חיוב.';

  @override
  String get premiumRefundCooldownTitle => 'ביצעת החזר כספי לאחרונה';

  @override
  String get premiumRefundCooldownMessage =>
      'כבר השתמשת לאחרונה באפשרות להחזר בשירות עצמי. תוכל לבצע החזר שוב לאחר שתקופת ההמתנה תסתיים.';

  @override
  String get premiumRefundNothingTitle => 'אין מה להחזיר';

  @override
  String get premiumRefundNothingMessage =>
      'לא מצאנו רכישה אחרונה להחזר כספי בחשבון זה.';

  @override
  String get premiumRefundFailedTitle => 'לא ניתן להחזיר את הרכישה הזו';

  @override
  String get premiumRefundFailedMessage =>
      'משהו השתבש בעת ביצוע ההחזר הכספי. אם זה ממשיך לקרות, יש לפנות לתמיכה.';

  @override
  String get premiumVerifyEmailTitle => 'יש לאמת את כתובת האימייל שלך קודם';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'יש לאמת את כתובת האימייל שלך לפני שתוכל לרכוש את $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'התשלום אינו זמין';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'התשלום חסום עבור חשבון זה. צור קשר עם $supportEmail אם אתה זקוק לעזרה.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'התשלום חסום עבור חשבון זה.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'אין אפשרות להתחבר אל $domain. כדאי לבדוק את החיבור לאינטרנט ולנסות שוב.';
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
