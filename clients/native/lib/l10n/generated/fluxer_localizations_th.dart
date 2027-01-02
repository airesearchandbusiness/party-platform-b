// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class FluxerLocalizationsTh extends FluxerLocalizations {
  FluxerLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get reconnectingTitle => 'เรามีปัญหา!';

  @override
  String get chatJumpToPresent => 'ไปยังข้อความล่าสุด';

  @override
  String get chatViewingOlderMessages => 'คุณกำลังดูข้อความเก่า';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'ข้ามไปยังข้อความแรกที่ยังไม่ได้อ่าน';

  @override
  String get chatNewMessagesBarMarkAsRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get chatNewMessagesBarMarkRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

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

    return 'ข้อความใหม่ $unreadCountString+ รายการ ตั้งแต่ $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: 'ข้อความใหม่ $unreadCount รายการ',
      one: 'ข้อความใหม่ $unreadCount รายการ',
    );
    return '$_temp0 ตั้งแต่ $compactTime';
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

    return 'ใหม่ $unreadCountString+ ข้อความ ตั้งแต่ $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: 'ใหม่ $unreadCount ข้อความ',
    );
    return '$_temp0 ตั้งแต่ $shortTime';
  }

  @override
  String get reconnectingBody =>
      'มีบางอย่างผิดปกติกับอินสแตนซ์\nน่าจะแก้ไขได้ในเร็วๆ นี้!';

  @override
  String get gatewayReconnectingToast => 'กำลังเชื่อมต่อใหม่…';

  @override
  String get gatewayReconnectTryAgain => 'ลองอีกครั้ง';

  @override
  String get gatewayConnectedToast => 'เชื่อมต่อแล้ว';

  @override
  String gatewayOfflineToast(String productName) {
    return 'You\'re offline. $productName reconnects when you\'re back online.';
  }

  @override
  String get sessionExpiredToast =>
      'เซสชันของคุณหมดอายุแล้ว โปรดลงชื่อเข้าใช้อีกครั้ง';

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
    return 'บัญชีของคุณจะถูกลบในวันที่ $date การลงชื่อเข้าใช้ก่อนวันนั้นจะยกเลิกการลบ';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'บัญชีของคุณถูกกำหนดเวลาให้ลบแล้ว การลงชื่อเข้าใช้ก่อนวันที่ลบจะยกเลิกการลบ';

  @override
  String get accountDeletionImmediateNotice =>
      'เรากำลังลบบัญชีของคุณตอนนี้ หากบัญชีของคุณมีที่อยู่อีเมล เราจะส่งอีเมลแจ้งเมื่อลบเสร็จแล้ว';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'เรากำลังลบบัญชีของคุณตอนนี้';

  @override
  String get accountDisabledNotice =>
      'บัญชีของคุณถูกปิดใช้งานอยู่ ลงชื่อเข้าใช้อีกครั้งได้ทุกเมื่อที่คุณต้องการใช้งาน';

  @override
  String splashStartupFailed(String error) {
    return 'เริ่มทำงานไม่สำเร็จ: $error';
  }

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get splashConnectionLost => 'การเชื่อมต่อขาดหาย';

  @override
  String get splashViewOnStatusPage => 'ดูที่หน้าสถานะ';

  @override
  String get splashConnectionIssuesPrompt => 'มีปัญหาการเชื่อมต่อใช่ไหม';

  @override
  String get splashStatusPageLink => 'หน้าสถานะ';

  @override
  String get splashReadIncident => 'อ่านรายละเอียดเหตุการณ์';

  @override
  String get splashIncidentHistory => 'ประวัติเหตุการณ์';

  @override
  String get nagbarLearnMore => 'ดูเพิ่มเติม';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'มีกำหนดการบำรุงรักษาในเวลา $localizedTime คาดว่าจะใช้เวลา: $duration';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'กำลังอยู่ระหว่างการบำรุงรักษา คาดว่าจะใช้เวลา: $duration';
  }

  @override
  String get nagbarMaintenanceComplete => 'การบำรุงรักษาเสร็จสมบูรณ์แล้ว';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'สวัสดี $displayName โปรดยืนยันบัญชีของคุณเพื่อป้องกันการสูญเสียสิทธิ์เข้าถึง';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'สวัสดี $displayName โปรดยืนยันที่อยู่อีเมลของคุณ';
  }

  @override
  String get verificationResendEmail => 'ส่งอีเมลอีกครั้ง';

  @override
  String get verificationEmailSent =>
      'ส่งอีเมลยืนยันแล้ว โปรดตรวจสอบกล่องจดหมายเข้าของคุณ';

  @override
  String get verificationEmailRateLimited =>
      'คุณส่งคำขออีเมลยืนยันมากเกินไปแล้ว โปรดรอสักครู่แล้วลองอีกครั้ง';

  @override
  String get nagbarOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get systemPermissionSettingsTitle => 'เปิดใช้งานสิทธิ์';

  @override
  String get systemPermissionSettingsOpenSettings => 'เปิดการตั้งค่า';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName ไม่สามารถเข้าถึงไมโครโฟนของคุณได้ คุณสามารถเปิดใช้งานได้ในการตั้งค่าความเป็นส่วนตัวของอุปกรณ์';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName ไม่สามารถเข้าถึงกล้องของคุณได้ คุณสามารถเปิดใช้งานได้ในการตั้งค่าความเป็นส่วนตัวของอุปกรณ์';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName ไม่สามารถเข้าถึงคลังรูปภาพของคุณได้ คุณสามารถเปิดใช้งานได้ในการตั้งค่าความเป็นส่วนตัวของอุปกรณ์';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName ไม่มีสิทธิ์ส่งการแจ้งเตือน คุณสามารถเปิดใช้งานได้ในการตั้งค่าอุปกรณ์ของคุณ';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'การสมัครสมาชิกของคุณต่ออายุไม่สำเร็จ แต่คุณยังคงเข้าถึงสิทธิประโยชน์ของ $productName ได้จนถึงวันที่ $graceDate ดำเนินการทันที มิฉะนั้นคุณจะสูญเสียสิทธิประโยชน์ทั้งหมด';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'การสมัครสมาชิก $productName ของคุณต่ออายุไม่สำเร็จ คุณยังคงได้รับสิทธิประโยชน์ของ $productName จนถึงวันที่ $graceDate';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'การสมัครสมาชิก $productName ของคุณหมดอายุแล้ว ต่ออายุตอนนี้เพื่อรับสิทธิประโยชน์ของคุณ';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'การสมัครสมาชิก $productName ของคุณหมดอายุแล้ว';
  }

  @override
  String get nagbarManageSubscription => 'จัดการการสมัครสมาชิก';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'ยินดีต้อนรับสู่ $productFullName สำรวจสิทธิประโยชน์ของ $productName ของคุณ และจัดการการสมัครสมาชิกของคุณ';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'ดูฟีเจอร์ $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'คุณมีรหัสของขวัญใหม่รออยู่ในคลังของขวัญของคุณ';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'คุณมีโค้ดของขวัญใหม่ที่ยังไม่ได้เปิดอีก $count รายการในคลังของขวัญของคุณ';
  }

  @override
  String get nagbarViewGiftInventory => 'ดูคลังของขวัญ';

  @override
  String get nagbarVisionaryMfa =>
      'เปิดใช้งานการยืนยันตัวตนสองปัจจัยเพื่อปกป้องบัญชี Visionary ของคุณ';

  @override
  String get nagbarEnableMfa => 'เปิดใช้งาน 2FA';

  @override
  String nagbarGuildMembershipCta(String communityName) {
    return 'เข้าร่วม $communityName เพื่อแชทกับทีมและติดตามข่าวสารล่าสุด';
  }

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String nagbarJoinCommunity(String communityName) {
    return 'เข้าร่วม $communityName';
  }

  @override
  String get nagbarPushNotification =>
      'เปิดการแจ้งเตือนเพื่อไม่ให้พลาดข้อความและการกล่าวถึง';

  @override
  String get nagbarEnableNotifications => 'เปิดการแจ้งเตือน';

  @override
  String get email => 'อีเมล';

  @override
  String get emailInvalid => 'โปรดป้อนที่อยู่อีเมลที่ถูกต้อง';

  @override
  String get password => 'รหัสผ่าน';

  @override
  String get forgotPassword => 'ลืมรหัสผ่านใช่ไหม';

  @override
  String get logIn => 'เข้าสู่ระบบ';

  @override
  String get logInWithPasskey => 'เข้าสู่ระบบด้วย Passkey';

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
          'การลงชื่อเข้าใช้ถือว่าคุณยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>และ<privacy>นโยบายความเป็นส่วนตัว</privacy>',
      'terms':
          'การลงชื่อเข้าใช้ถือว่าคุณยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>',
      'other':
          'การลงชื่อเข้าใช้ถือว่าคุณยอมรับ<privacy>นโยบายความเป็นส่วนตัว</privacy>',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return 'ดำเนินการต่อด้วย $provider';
  }

  @override
  String get organizationSsoProvider =>
      'ลงชื่อเข้าใช้ด้วยผู้ให้บริการ Single Sign-On ขององค์กรคุณ';

  @override
  String get failedToStartSso => 'เริ่ม SSO ไม่สำเร็จ';

  @override
  String get ssoCancelled => 'ยกเลิกการเข้าสู่ระบบ SSO แล้ว';

  @override
  String preferSso(String provider) {
    return 'ต้องการใช้ SSO ไหม? ดำเนินการต่อด้วย $provider';
  }

  @override
  String get needAccountPrompt => 'ยังไม่มีบัญชีใช่ไหม ';

  @override
  String get register => 'ลงทะเบียน';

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
  String get orDivider => 'หรือ';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get ipAuthCheckEmail => 'ตรวจสอบอีเมลของคุณ';

  @override
  String ipAuthDescription(String email) {
    return 'เราได้ส่งลิงก์เพื่ออนุญาตการเข้าสู่ระบบนี้ทางอีเมล โปรดเปิดกล่องจดหมายของคุณสำหรับ $email';
  }

  @override
  String get ipAuthConnectionLost => 'การเชื่อมต่อขาดหาย';

  @override
  String get ipAuthConnectionLostDescription =>
      'เราสูญเสียการเชื่อมต่อขณะรอการอนุมัติ โปรดลองอีกครั้ง';

  @override
  String get ipAuthLinkExpired => 'ลิงก์ลงชื่อเข้าใช้หมดอายุแล้ว';

  @override
  String get ipAuthLinkExpiredDescription =>
      'ลิงก์การอนุญาตนี้หมดอายุแล้ว โปรดลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get ipAuthResendEmail => 'ส่งอีเมลอีกครั้ง';

  @override
  String get ipAuthResent => 'ส่งอีกครั้งแล้ว';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$secondsวินาที';
  }

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get next => 'ถัดไป';

  @override
  String get create => 'สร้าง';

  @override
  String get mfaTitle => 'การยืนยันตัวตนแบบสองชั้น';

  @override
  String get mfaChooseMethod => 'เลือกวิธีการยืนยัน';

  @override
  String get mfaMethodTotp => 'แอป Authenticator';

  @override
  String get mfaMethodWebauthn => 'คีย์ความปลอดภัย / พาสคีย์';

  @override
  String get mfaTotpDescription =>
      'ป้อนรหัส 6 หลักจากแอป Authenticator ของคุณ หรือรหัสสำรองของคุณ';

  @override
  String get mfaCodeLabel => 'รหัส';

  @override
  String get mfaTryAnotherMethod => 'ลองวิธีอื่น';

  @override
  String get mfaPasskeyUnavailable =>
      'พาสคีย์จากอินสแตนซ์นี้ใช้ไม่ได้ในแอปนี้ และบัญชีของคุณไม่มีวิธียืนยันอื่น โปรดลงชื่อเข้าใช้บนเว็บแทน';

  @override
  String get mfaUseSecurityKey => 'ลองใช้คีย์ความปลอดภัย/พาสคีย์แทน';

  @override
  String get mfaUseBackupCode => 'ใช้รหัสสำรอง';

  @override
  String get mfaUseAuthenticatorCode => 'ใช้รหัสจากแอป Authenticator';

  @override
  String get accountSelectorTitle => 'เลือกบัญชี';

  @override
  String get accountSelectorDescription =>
      'เลือกบัญชีเพื่อดำเนินการต่อ หรือเพิ่มบัญชีอื่น';

  @override
  String get accountAdd => 'เพิ่มบัญชี';

  @override
  String get accountRemoveDescription =>
      'การดำเนินการนี้จะลบเซสชันที่บันทึกไว้สำหรับบัญชีนี้';

  @override
  String accountSignOutTitle(String identifier) {
    return 'ออกจากระบบ $identifier ใช่หรือไม่';
  }

  @override
  String get accountExpired => 'หมดอายุแล้ว';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'เซสชันของคุณสำหรับ $name หมดอายุแล้ว โปรดเข้าสู่ระบบอีกครั้ง';
  }

  @override
  String get accountManageTitle => 'จัดการบัญชี';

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
  String get accountSwitchFailed => 'สลับบัญชีไม่ได้ โปรดลองอีกครั้ง';

  @override
  String get profileTabMenuSwitchAccounts => 'สลับบัญชี';

  @override
  String get statusChangeSheetTitle => 'ตั้งสถานะ';

  @override
  String get statusOnlineStatusSection => 'สถานะออนไลน์';

  @override
  String get statusOnline => 'ออนไลน์';

  @override
  String get statusIdle => 'ไม่ได้ใช้งาน';

  @override
  String get statusDnd => 'ห้ามรบกวน';

  @override
  String get statusInvisible => 'ซ่อนตัว';

  @override
  String get statusOffline => 'ออฟไลน์';

  @override
  String get statusUntilIChangeIt => 'จนกว่าฉันจะเปลี่ยนเอง';

  @override
  String get statusDontClear => 'ไม่ล้าง';

  @override
  String get statusFor10Seconds => 'เป็นเวลา 10 วินาที';

  @override
  String get statusClearAfter10Seconds => '10 วินาที';

  @override
  String get statusClearAfter15Minutes => '15 นาที';

  @override
  String get statusClearAfter30Minutes => '30 นาที';

  @override
  String get statusClearAfter1Hour => '1 ชั่วโมง';

  @override
  String get statusClearAfter3Hours => '3 ชั่วโมง';

  @override
  String get statusClearAfter4Hours => '4 ชั่วโมง';

  @override
  String get statusClearAfter8Hours => '8 ชั่วโมง';

  @override
  String get statusClearAfter24Hours => '24 ชั่วโมง';

  @override
  String get statusClearAfter3Days => '3 วัน';

  @override
  String get statusDndDescription => 'คุณจะไม่ได้รับการแจ้งเตือนบนเดสก์ท็อป';

  @override
  String get statusInvisibleDescription => 'คุณจะแสดงสถานะเป็นออฟไลน์';

  @override
  String get customStatusSetTitle => 'ตั้งสถานะกำหนดเอง';

  @override
  String get customStatusCurrentHint => 'สถานะกำหนดเอง';

  @override
  String get customStatusClear => 'ล้างสถานะที่กำหนดเอง';

  @override
  String get customStatusPlaceholder => 'เป็นไงบ้าง?';

  @override
  String get customStatusChooseEmoji => 'เลือกอิโมจิ';

  @override
  String get customStatusClearAfter => 'ล้างสถานะหลังจาก';

  @override
  String get customStatusSave => 'บันทึก';

  @override
  String get accountActive => 'บัญชีที่ใช้งานอยู่';

  @override
  String get signOut => 'ออกจากระบบ';

  @override
  String get suspendedTemporaryTitle => 'บัญชีถูกระงับ';

  @override
  String get suspendedBannedTitle => 'บัญชีถูกแบน';

  @override
  String get suspendedClosedTitle => 'บัญชีถูกปิด';

  @override
  String get suspendedWhatHappened => 'เกิดอะไรขึ้น';

  @override
  String get suspendedWhy => 'เหตุผล';

  @override
  String get suspendedHowWeDecided => 'วิธีที่เราตัดสิน';

  @override
  String get suspendedHowToAppeal => 'วิธีอุทธรณ์';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'หมายเหตุจากทีมของเรา: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'รหัสคำตัดสิน: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'กฎ: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'หากคุณคิดว่าเราตัดสินผิด โปรดส่งอีเมลไปที่ $email และระบุชื่อผู้ใช้ของคุณ';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'หากคุณคิดว่าเราตัดสินผิด โปรดส่งอีเมลไปที่ $email ภายในวันที่ $deadline และระบุรหัสคำตัดสินกับชื่อผู้ใช้ของคุณ การอุทธรณ์ไม่มีค่าใช้จ่าย และจะมีเจ้าหน้าที่ตรวจสอบทุกเรื่อง';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'หากคุณคิดว่าเราตัดสินผิด โปรดส่งอีเมลไปที่ $email ภายในวันที่ $deadline หากทำได้ โปรดส่งจากที่อยู่อีเมลที่ใช้กับบัญชีของคุณ และระบุรหัสคำตัดสิน การอุทธรณ์ไม่มีค่าใช้จ่าย และจะมีเจ้าหน้าที่ตรวจสอบทุกเรื่อง';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'หากต้องการขอให้เราลบบัญชีและข้อมูลของคุณ โปรดส่งอีเมลไปที่ $email จากที่อยู่อีเมลที่ใช้กับบัญชีของคุณ';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'หากต้องการขอให้เราลบบัญชีและข้อมูลของคุณ โปรดส่งอีเมลไปที่ $email และระบุชื่อผู้ใช้ของคุณ';
  }

  @override
  String get suspendedBackToLogin => 'กลับสู่หน้าเข้าสู่ระบบ';

  @override
  String get forgotPasswordTitle => 'ลืมรหัสผ่านใช่ไหม';

  @override
  String get forgotPasswordDescription =>
      'ป้อนอีเมลของคุณ แล้วเราจะส่งลิงก์สำหรับรีเซ็ตรหัสผ่านให้';

  @override
  String get forgotPasswordSubmit => 'ส่งลิงก์รีเซ็ต';

  @override
  String get forgotPasswordSentTitle => 'ตรวจสอบอีเมลของคุณ';

  @override
  String get forgotPasswordSentDescription =>
      'เราได้ส่งคำแนะนำในการรีเซ็ตรหัสผ่านไปยังที่อยู่อีเมลของคุณแล้ว โปรดตรวจสอบกล่องจดหมายของคุณและคลิกลิงก์เพื่อรีเซ็ตรหัสผ่าน';

  @override
  String get forgotPasswordBackToLogin => 'กลับสู่หน้าเข้าสู่ระบบ';

  @override
  String get resetPasswordTitle => 'ตั้งรหัสผ่านใหม่';

  @override
  String get resetPasswordDescription =>
      'กรอกรหัสผ่านใหม่ของคุณด้านล่างเพื่อดำเนินการรีเซ็ตรหัสผ่านให้เสร็จสมบูรณ์';

  @override
  String get resetPasswordNewPassword => 'รหัสผ่านใหม่';

  @override
  String get resetPasswordConfirm => 'ยืนยันรหัสผ่านใหม่';

  @override
  String get resetPasswordSubmit => 'รีเซ็ตรหัสผ่าน';

  @override
  String get resetPasswordMismatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get recoverAccountTitle => 'กู้คืนบัญชีของคุณ';

  @override
  String get recoverAccountDescription =>
      'กรอกชื่อผู้ใช้และคีย์กู้คืนจากชุดกู้คืนของคุณ จากนั้นเลือกรหัสผ่านใหม่';

  @override
  String get recoverAccountNoKit =>
      'ไม่มีชุดกู้คืน? ขอลิงก์รีเซ็ตรหัสผ่านจากผู้ดูแลของอินสแตนซ์นี้';

  @override
  String get recoveryKitTitle => 'ชุดกู้คืนของคุณ';

  @override
  String get recoveryKitCreatedDescription =>
      'หากคุณลืมรหัสผ่าน ชุดกู้คืนนี้จะเป็นวิธีเดียวที่จะกลับเข้าสู่บัญชีของคุณได้ โปรดเก็บไว้ในที่ปลอดภัย เช่น ตัวจัดการรหัสผ่าน หรือพิมพ์ออกมา';

  @override
  String get recoveryKitReplacedDescription =>
      'ชุดกู้คืนเก่าของคุณใช้ไม่ได้แล้ว โปรดเก็บชุดใหม่นี้ไว้ในที่ปลอดภัย';

  @override
  String get recoveryKitRecoveredDescription =>
      'รีเซ็ต‌รหัสผ่านของคุณแล้ว ชุดกู้คืนเก่าของคุณใช้ไม่ได้อีกต่อไป เก็บชุดใหม่นี้ไว้ในที่ปลอดภัย';

  @override
  String get recoveryKitWarning =>
      'ใครก็ตามที่มีคีย์นี้สามารถรีเซ็ตรหัสผ่านของคุณได้ ห้ามแชร์เด็ดขาด';

  @override
  String get recoveryKitKeyLabel => 'คีย์การกู้คืน';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'ชุดกู้คืน $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'เก็บหน้านี้ไว้ในที่ปลอดภัย หากคุณลืมรหัสผ่าน คุณสามารถใช้หน้านี้เพื่อกลับเข้าสู่บัญชีของคุณได้ ใครก็ตามที่มีคีย์การกู้คืนนี้สามารถรีเซ็ตรหัสผ่านของคุณได้ ดังนั้นอย่าแชร์ให้ใคร';

  @override
  String get recoveryKitInstanceLabel => 'อินสแตนซ์';

  @override
  String get recoveryKitCreatedAtLabel => 'สร้างเมื่อ';

  @override
  String get recoveryKitQrCaption =>
      'สแกนเพื่อเปิดหน้ากู้คืนพร้อมรายละเอียดของคุณที่กรอกไว้แล้ว';

  @override
  String get recoveryKitStepsTitle => 'วิธีเรียกคืนบัญชีของคุณ';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'ไปที่ $recoverUrl หรือสแกนคิวอาร์โค้ด';
  }

  @override
  String get recoveryKitStepEnter => 'กรอกชื่อผู้ใช้และคีย์การกู้คืนนี้';

  @override
  String get recoveryKitStepPassword =>
      'เลือก รหัสผ่าน ใหม่ คุณจะได้รับชุดกู้คืนใหม่ และชุดนี้จะหยุดทำงาน';

  @override
  String get recoveryKitBackupCodesTitle =>
      'รหัสสำรองสำหรับการยืนยันสองขั้นตอน';

  @override
  String get recoveryKitBackupCodesNote =>
      'แต่ละรหัสใช้ได้ครั้งเดียวแทนแอปยืนยันตัวตนของคุณ';

  @override
  String get recoveryKitBackupCodesFailed => 'ไม่สามารถโหลดรหัสสำรองของคุณได้';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'รวมรหัสสำรองการยืนยันตัวตนแบบสองขั้นตอนของฉันไว้ในรูปภาพที่บันทึก';

  @override
  String get recoveryKitCopy => 'คัดลอก';

  @override
  String get recoveryKitCopied => 'คัดลอกคีย์กู้คืนแล้ว';

  @override
  String get recoveryKitSaveImage => 'บันทึกรูปภาพ';

  @override
  String get recoveryKitSaved => 'บันทึกชุดกู้คืนแล้ว';

  @override
  String get recoveryKitSavedToPhotos => 'บันทึกชุดกู้คืนลงในรูปภาพแล้ว';

  @override
  String get recoveryKitSaveFailed =>
      'ไม่สามารถบันทึกชุดกู้คืนได้ ลองอีกครั้งหรือคัดลอกคีย์แทน';

  @override
  String get recoveryKitAcknowledge => 'ฉันได้เก็บชุดกู้คืนไว้ในที่ปลอดภัยแล้ว';

  @override
  String get recoveryKitCreateFailed =>
      'ไม่สามารถสร้างชุดกู้คืนของคุณได้ คุณสามารถสร้างได้ในภายหลังในการตั้งค่าบัญชีของคุณ';

  @override
  String get recoveryKitSectionTitle => 'ชุดกู้คืน';

  @override
  String get recoveryKitSectionDescription =>
      'ช่วยให้คุณรีเซ็ตรหัสผ่านได้หากคุณลืม';

  @override
  String get recoveryKitNone => 'คุณยังไม่มีชุดกู้คืน';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'สร้างเมื่อ $time';
  }

  @override
  String get recoveryKitCreate => 'สร้างชุดกู้คืน';

  @override
  String get recoveryKitCreateNew => 'สร้างชุดใหม่';

  @override
  String get recoveryKitReplaceTitle => 'สร้างชุดกู้คืนใหม่หรือไม่';

  @override
  String get recoveryKitReplaceDescription =>
      'ชุดข้อมูลปัจจุบันของคุณจะหยุดทำงานทันทีที่มีการสร้างชุดข้อมูลใหม่';

  @override
  String get recoveryKitReminderTitle => 'บันทึกชุดกู้คืน';

  @override
  String get recoveryKitReminderBody =>
      'บัญชีของคุณไม่มีที่อยู่อีเมล หากคุณลืมรหัสผ่าน ชุดกู้คืนจะเป็นวิธีเดียวที่จะกลับเข้าสู่ระบบได้ ใช้เวลาเพียงนาทีเดียว';

  @override
  String get registerUsernameSignInHint =>
      'คุณจะใช้ชื่อผู้ใช้นี้ในการลงชื่อเข้าใช้ เลือกชื่อที่คุณจะจำได้';

  @override
  String get registerUsernameTaken => 'ชื่อผู้ใช้นี้มีคนใช้แล้ว';

  @override
  String get registerUsernameAvailable => 'ชื่อผู้ใช้นี้ว่างอยู่';

  @override
  String get claimAccountUsernameDescription =>
      'ยืนยันบัญชีของคุณด้วยการเลือกชื่อผู้ใช้และรหัสผ่าน คุณจะใช้สิ่งเหล่านี้ในการลงชื่อเข้าใช้ ดังนั้นโปรดเลือกสิ่งที่จำได้ง่าย';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'บัญชีของคุณยังไม่ได้รับการยืนยัน หากไม่มีชื่อผู้ใช้และรหัสผ่าน คุณจะไม่สามารถลงชื่อเข้าใช้จากอุปกรณ์อื่นได้ และอาจสูญเสียการเข้าถึงบัญชีของคุณ ยืนยันบัญชีของคุณตอนนี้เพื่อรักษาความปลอดภัย';

  @override
  String get registerTitle => 'สร้างบัญชี';

  @override
  String get registerDisplayName => 'ชื่อที่แสดง (ไม่บังคับ)';

  @override
  String get registerDisplayNameHint => 'ให้คนอื่นเรียกคุณว่าอะไรดี?';

  @override
  String get registerUsername => 'ชื่อผู้ใช้ (ไม่บังคับ)';

  @override
  String get registerUsernameHint => 'เว้นว่างไว้เพื่อสุ่มชื่อผู้ใช้';

  @override
  String get registerUsernameTagHint =>
      'จะมีการเพิ่มแท็ก 4 หลักโดยอัตโนมัติเพื่อให้แน่ใจว่าไม่ซ้ำกัน';

  @override
  String get registerDateOfBirth => 'วันเกิด';

  @override
  String get registerDateOfBirthDone => 'เสร็จสิ้น';

  @override
  String get registerDateOfBirthNotSet => 'ไม่ได้ตั้งค่า';

  @override
  String get registerMonth => 'เดือน';

  @override
  String get registerDay => 'วัน';

  @override
  String get registerYear => 'ปี';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'ฉันยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>และ<privacy>นโยบายความเป็นส่วนตัว</privacy>',
      'terms': 'ฉันยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>',
      'other': 'ฉันยอมรับ<privacy>นโยบายความเป็นส่วนตัว</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'ฉันยอมรับว่าอินสแตนซ์นี้ไม่ยอมรับเนื้อหาที่ไม่เหมาะสมหรือผู้ใช้ที่มีพฤติกรรมไม่เหมาะสม และผู้ดูแลระบบของอินสแตนซ์สามารถลบเนื้อหาและบัญชีที่ละเมิดกฎเหล่านี้ได้';

  @override
  String get registerConfirmPassword => 'ยืนยันรหัสผ่าน';

  @override
  String get registerSubmit => 'สร้างบัญชี';

  @override
  String get registerHaveAccount => 'มีบัญชีอยู่แล้วใช่ไหม ';

  @override
  String get registerPendingApproval =>
      'คำขอบัญชีของคุณกำลังรอการอนุมัติ คุณจะลงชื่อเข้าใช้ได้หลังจากผู้ดูแลระบบอนุมัติแล้ว';

  @override
  String get registerClosed =>
      'ขณะนี้ปิดการลงทะเบียนอยู่ ใช้ลิงก์ลงทะเบียนจากผู้ดูแลระบบเพื่อสร้างบัญชี';

  @override
  String get passkeyNoCredentials =>
      'ไม่พบ passkey สำหรับแอปนี้ โปรดเข้าสู่ระบบด้วยอีเมลและรหัสผ่านแทน';

  @override
  String get passkeyNoCredentialsForAccount =>
      'อุปกรณ์นี้ไม่มีพาสคีย์สำหรับบัญชีนี้ ใช้อุปกรณ์หรือตัวจัดการรหัสผ่านที่คุณบันทึกพาสคีย์ไว้';

  @override
  String get passkeyDeviceNotSupported => 'อุปกรณ์นี้ไม่รองรับ passkey';

  @override
  String get passkeyDomainNotAssociated =>
      'ไม่ได้กำหนดค่า passkey สำหรับแอปนี้ โปรดเข้าสู่ระบบด้วยอีเมลและรหัสผ่านแทน';

  @override
  String get passkeyTimeout =>
      'การยืนยันตัวตนด้วย passkey หมดเวลา โปรดลองอีกครั้ง';

  @override
  String get passkeyFailed => 'การยืนยันด้วยรหัสผ่านล้มเหลว โปรดลองอีกครั้ง';

  @override
  String get errorUnableToCreateAccount =>
      'ไม่สามารถสร้างบัญชีได้ โปรดลองอีกครั้ง';

  @override
  String get errorUnableToSignIn =>
      'ไม่สามารถลงชื่อเข้าใช้ได้ในขณะนี้ โปรดลองอีกครั้ง';

  @override
  String get errorServiceUnavailable =>
      'อินสแตนซ์นี้ไม่พร้อมใช้งานชั่วคราว โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get errorInvalidEmailOrPassword => 'อีเมลหรือรหัสผ่านไม่ถูกต้อง';

  @override
  String get errorInvalidUsernameOrPassword =>
      'ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง';

  @override
  String get errorUnableToSendResetLink =>
      'ไม่สามารถส่งลิงก์รีเซ็ตได้ โปรดลองอีกครั้ง';

  @override
  String get errorUnableToResetPassword =>
      'ไม่สามารถรีเซ็ตรหัสผ่านได้ โปรดลองอีกครั้ง';

  @override
  String get embedInviteJoin => 'เข้าร่วมคอมมูนิตี้';

  @override
  String get embedInviteGoTo => 'ไปที่คอมมูนิตี้';

  @override
  String embedInviteOnline(String count) {
    return '$count ออนไลน์';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    return '$formattedCount สมาชิก';
  }

  @override
  String get embedInviteUnknownTitle => 'คำเชิญที่ไม่รู้จัก';

  @override
  String get embedInviteUnknownSubtitle => 'ลองขอคำเชิญใหม่';

  @override
  String get embedInviteHiddenTitle => 'Invite hidden';

  @override
  String get embedInviteHiddenSubtitle => 'Streamer mode hides invites.';

  @override
  String get inviteLinkHidden => 'Invite link hidden';

  @override
  String get embedInviteUnavailable => 'คำเชิญไม่พร้อมใช้งาน';

  @override
  String get embedInviteJoinGroup => 'เข้าร่วมกลุ่ม';

  @override
  String get embedInviteAlreadyJoined => 'เข้าร่วมแล้ว';

  @override
  String get embedInviteDisabled => 'ปิดใช้งานคำเชิญแล้ว';

  @override
  String get embedInvitePaused => 'ปิดรับคำเชิญสำหรับคอมมูนิตี้นี้ชั่วคราว';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName ตรวจพบการโจมตีที่อาจเกิดขึ้น ผู้ใช้ใหม่จึงไม่สามารถเข้าร่วมได้ในขณะนี้';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'คอมมูนิตี้นี้หยุดรับคำเชิญชั่วคราว ลองใหม่อีกครั้งในภายหลังได้เลย';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName ตรวจพบการโจมตีที่อาจเกิดขึ้นในคอมมูนิตี้นี้ คำเชิญถูกหยุดชั่วคราว ผู้ใช้ใหม่จึงไม่สามารถเข้าร่วมได้ในขณะนี้';
  }

  @override
  String get inviteAcceptTitle => 'คุณได้รับเชิญให้เข้าร่วม';

  @override
  String get inviteAcceptJoinButton => 'เข้าร่วมคอมมูนิตี้';

  @override
  String get inviteAcceptGoToButton => 'ไปที่คอมมูนิตี้';

  @override
  String get inviteAcceptInvitesPaused => 'ปิดรับคำเชิญชั่วคราว';

  @override
  String get inviteAcceptNotFoundTitle => 'คำเชิญไม่ถูกต้อง';

  @override
  String get inviteAcceptNotFoundDescription =>
      'คำเชิญนี้อาจหมดอายุหรือไม่ถูกต้อง';

  @override
  String get invalidDeepLinkTitle => 'ลิงก์เปิดไม่ได้';

  @override
  String get invalidDeepLinkDescription =>
      'ลิงก์นี้อาจเสีย, ใช้งานได้เฉพาะบนเว็บ, หรือคุณอาจไม่มีสิทธิ์เข้าถึง โปรดตรวจสอบลิงก์แล้วลองอีกครั้ง';

  @override
  String get invalidDeepLinkGoHomeButton => 'กลับหน้าหลัก';

  @override
  String get inviteAcceptJoinGroupButton => 'เข้าร่วมกลุ่ม';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'คุณได้รับเชิญให้เข้าร่วมกลุ่ม DM โดย $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'ใครบางคน';

  @override
  String get mentionUnknownChannel => 'ช่องที่ไม่รู้จัก';

  @override
  String get channelAccessDeniedTitle => 'ไม่สามารถเข้าถึงช่องได้';

  @override
  String get channelAccessDeniedDescription =>
      'คุณไม่มีสิทธิ์เข้าถึงช่องที่มีการส่งข้อความนี้';

  @override
  String get messageJumpLinkNoAccess => 'ไม่สามารถเข้าถึงได้';

  @override
  String get okay => 'ตกลง';

  @override
  String get embedThemeTitle => 'ธีมที่แชร์';

  @override
  String get embedThemeWebOnly =>
      'นำเข้าธีมได้เฉพาะบนเว็บหรือเดสก์ท็อปเท่านั้น';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionary (ตลอดชีพ $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วันของ $productName',
      one: '$count วันของ $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สัปดาห์ของ $productName',
      one: '$count สัปดาห์ของ $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เดือนสำหรับ $productName',
      one: '$count เดือนสำหรับ $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ปีของ $productName',
      one: '$count ปีของ $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'จาก $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'คลิกเพื่อรับของขวัญของคุณ!';

  @override
  String get embedGiftAlreadyRedeemed => 'แลกไปแล้ว';

  @override
  String get embedGiftClaimAccountHelp => 'ยืนยันบัญชีเพื่อรับของขวัญนี้';

  @override
  String get embedGiftClaim => 'รับของขวัญ';

  @override
  String get embedGiftClaimAccount => 'ยืนยันบัญชีเพื่อรับของขวัญ';

  @override
  String get embedGiftUnknownTitle => 'ของขวัญที่ไม่รู้จัก';

  @override
  String get embedGiftUnknownSubtitle =>
      'รหัสของขวัญนี้ไม่ถูกต้องหรือถูกรับไปแล้ว';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'รับของขวัญของคุณเพื่อเปิดใช้งานการสมัครสมาชิก $productName ของคุณ!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'ของขวัญชิ้นนี้ถูกรับไปแล้ว';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'ไม่สามารถรับของขวัญนี้ในแอป iOS ได้ คุณสามารถรับได้ในแอปเดสก์ท็อป';

  @override
  String get giftAcceptMaybeLater => 'ไว้ทีหลัง';

  @override
  String get giftRedeemedToast => 'แลกของขวัญแล้ว!';

  @override
  String get giftRedeemInvalidTitle => 'รหัสของขวัญไม่ถูกต้อง';

  @override
  String get giftRedeemInvalidMessage => 'รหัสนี้ไม่ถูกต้องหรือถูกใช้ไปแล้ว';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'ของขวัญถูกแลกไปแล้ว';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'รหัสนี้ถูกแลกไปแล้ว';

  @override
  String get giftRedeemNotFoundTitle => 'ไม่พบของขวัญ';

  @override
  String get giftRedeemNotFoundMessage => 'รหัสนี้ไม่มีอยู่จริง';

  @override
  String get giftRedeemFailedTitle => 'ไม่สามารถแลกของขวัญได้';

  @override
  String get giftRedeemFailedMessage => 'แลกของขวัญนี้ไม่ได้ ลองอีกครั้ง';

  @override
  String get giftVisionaryCannotRedeemTitle => 'ไม่สามารถแลกของขวัญชิ้นนี้ได้';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'บัญชี Visionary ไม่สามารถแลกรับ Plutonium ได้ คัดลอกลิงก์เพื่อแชร์กับเพื่อนแทน';

  @override
  String get giftCopyLink => 'คัดลอกลิงก์ของขวัญ';

  @override
  String get privacySettings => 'การตั้งค่าความเป็นส่วนตัว';

  @override
  String get privacyDirectMessages => 'ข้อความส่วนตัว';

  @override
  String get privacyDirectMessagesDescription =>
      'อนุญาตข้อความส่วนตัวจากสมาชิกคนอื่นในชุมชนนี้';

  @override
  String get privacyBotDirectMessages => 'ข้อความส่วนตัวจากบอท';

  @override
  String get privacyBotDirectMessagesDescription =>
      'อนุญาตให้บอทจากชุมชนนี้ส่งข้อความส่วนตัวถึงคุณ';

  @override
  String get privacyMutualDmsDisabled =>
      'ผู้ดูแลชุมชนได้ปิดใช้งานการรับข้อความส่วนตัวจากสมาชิกที่ติดต่อกันในชุมชนนี้เท่านั้น';

  @override
  String get communityDebug => 'แก้ไขข้อผิดพลาดของคอมมูนิตี้';

  @override
  String get copiedToClipboard => 'คัดลอกไปยังคลิปบอร์ดแล้ว';

  @override
  String get notificationSettings => 'การตั้งค่าการแจ้งเตือน';

  @override
  String notificationMuteGuild(String guildName) {
    return 'ปิดเสียง $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'การปิดเสียงชุมชนจะป้องกันไม่ให้ตัวบ่งชี้ที่ยังไม่ได้อ่านและการแจ้งเตือนปรากฏขึ้น เว้นแต่คุณจะถูกกล่าวถึง';

  @override
  String get notificationCommunitySettings =>
      'การตั้งค่าการแจ้งเตือนของคอมมูนิตี้';

  @override
  String get notificationAllMessages => 'ข้อความทั้งหมด';

  @override
  String get notificationOnlyMentions => 'เฉพาะการกล่าวถึง';

  @override
  String get notificationNothing => 'ไม่แจ้งเตือน';

  @override
  String get notificationSuppressEveryone => 'ระงับ @everyone และ @here';

  @override
  String get notificationSuppressRoles => 'ปิดเสียงการกล่าวถึงบทบาททั้งหมด';

  @override
  String get notificationMobilePush => 'การแจ้งเตือนบนมือถือ';

  @override
  String get notificationOverrides => 'การตั้งค่าการแจ้งเตือนเฉพาะกลุ่ม';

  @override
  String get notificationSelectChannel => 'เลือกช่องหรือหมวดหมู่';

  @override
  String get notificationOnlyAtMentions => 'เฉพาะการกล่าวถึงเท่านั้น';

  @override
  String get notificationMuteChannel => 'ปิดเสียงช่อง';

  @override
  String get notificationUnmuteChannel => 'เลิกปิดเสียงช่อง';

  @override
  String get notificationUseCategoryDefault => 'ใช้ค่าเริ่มต้นของหมวดหมู่';

  @override
  String get notificationUseCommunityDefault => 'ใช้ค่าเริ่มต้นของชุมชน';

  @override
  String get notificationNoCategory => 'ไม่มีหมวดหมู่';

  @override
  String get dmMarkAsRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get dmMuteConversation => 'ปิดเสียงข้อความส่วนตัวนี้';

  @override
  String get dmUnmuteConversation => 'เลิกปิดเสียงข้อความส่วนตัวนี้';

  @override
  String get dmPinDm => 'ปักหมุดข้อความส่วนตัว';

  @override
  String get dmUnpinDm => 'เลิกปักหมุดข้อความส่วนตัว';

  @override
  String get dmAlwaysShowInSidebar => 'แสดงในแถบด้านข้างเสมอ';

  @override
  String get dmRemoveFromAlwaysShown => 'นำออกจากรายการที่แสดงเสมอ';

  @override
  String get dmCloseDm => 'ปิดข้อความส่วนตัว';

  @override
  String get dmCloseDmConfirmTitle => 'ปิดข้อความส่วนตัว';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการปิด DM กับ $username? คุณสามารถเปิดใหม่ได้ตลอดเวลา';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'ลบข้อความของคุณในการสนทนานี้ใช่หรือไม่';

  @override
  String get dmDeleteMyMessagesDescription =>
      'ข้อความทั้งหมดที่คุณเคยส่งในการสนทนานี้จะถูกลบอย่างถาวร การดำเนินการนี้ไม่สามารถเลิกทำได้';

  @override
  String get dmCopyChannelId => 'คัดลอก ID ช่อง';

  @override
  String get dmChannelIdCopied => 'คัดลอก ID ช่องแล้ว';

  @override
  String get dmCopyUserId => 'คัดลอก ID ผู้ใช้';

  @override
  String get dmUserIdCopied => 'คัดลอก ID ผู้ใช้แล้ว';

  @override
  String get dmViewProfile => 'ดูโปรไฟล์';

  @override
  String get dmVoiceCall => 'เริ่มโทรด้วยเสียง';

  @override
  String get incomingVoiceCallTitle => 'สายเรียกเข้า';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'รับสาย';

  @override
  String get incomingVoiceCallDecline => 'ปฏิเสธ';

  @override
  String get incomingVoiceCallLabel => 'สายเรียกเข้า';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'ไม่สนใจ';

  @override
  String get directVoiceCallNotEligible =>
      'ไม่สามารถเริ่มการโทรนี้ได้ในขณะนี้ โปรดลองอีกครั้งในภายหลัง';

  @override
  String get voiceJoinCallFailed =>
      'ไม่สามารถเชื่อมต่อกับสายนี้ได้ โปรดตรวจสอบการเชื่อมต่อของคุณและลองอีกครั้ง';

  @override
  String get voiceJoinIncomingCallFailed =>
      'ไม่สามารถเข้าร่วมสายนี้ได้ โปรดตรวจสอบการเชื่อมต่อของคุณและลองอีกครั้ง';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'ไม่สามารถอัปเดตสายนี้บนเซิร์ฟเวอร์ได้ โปรดตรวจสอบการเชื่อมต่อของคุณและลองอีกครั้ง';

  @override
  String get dmAddNote => 'เพิ่มโน้ต';

  @override
  String get dmEditGroup => 'แก้ไขกลุ่ม';

  @override
  String get dmInviteToCommunity => 'เชิญเข้าคอมมูนิตี้';

  @override
  String get dmBlock => 'บล็อก';

  @override
  String get dmLeaveGroup => 'ออกจากกลุ่ม';

  @override
  String dmInviteSentFor(String communityName) {
    return 'ส่งคำเชิญเข้าร่วม $communityName แล้ว';
  }

  @override
  String get dmInviteSendFailed => 'ส่งคำเชิญไม่ได้ ลองอีกครั้ง';

  @override
  String dmGroupMemberCount(int count) {
    return '$count คน';
  }

  @override
  String get dmMuteFor15Min => 'เป็นเวลา 15 นาที';

  @override
  String get dmMuteFor30Min => 'เป็นเวลา 30 นาที';

  @override
  String get dmMuteFor1Hour => 'เป็นเวลา 1 ชั่วโมง';

  @override
  String get dmMuteFor3Hours => 'เป็นเวลา 3 ชั่วโมง';

  @override
  String get dmMuteFor4Hours => 'เป็นเวลา 4 ชั่วโมง';

  @override
  String get dmMuteFor8Hours => 'เป็นเวลา 8 ชั่วโมง';

  @override
  String get dmMuteFor24Hours => 'เป็นเวลา 24 ชั่วโมง';

  @override
  String get dmMuteFor3Days => 'เป็นเวลา 3 วัน';

  @override
  String get dmMuteForever => 'จนกว่าฉันจะเปิดอีกครั้ง';

  @override
  String get dmPinGroupDm => 'ปักหมุดแชทกลุ่ม';

  @override
  String get dmUnpinGroupDm => 'เลิกปักหมุดแชทกลุ่ม';

  @override
  String get dmUnnamedGroup => 'กลุ่มที่ไม่มีชื่อ';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'กลุ่มของ$resolvedName';
  }

  @override
  String get dmFavoriteDm => 'เพิ่มข้อความส่วนตัวในรายการโปรด';

  @override
  String get dmUnfavoriteDm => 'นำข้อความส่วนตัวออกจากรายการโปรด';

  @override
  String get dmFavoriteGroupDm => 'เพิ่มแชทกลุ่มในรายการโปรด';

  @override
  String get dmUnfavoriteGroupDm => 'นำแชทกลุ่มออกจากรายการโปรด';

  @override
  String get dmChangeFriendNickname => 'เปลี่ยนชื่อเล่นเพื่อน';

  @override
  String get dmRemoveFriend => 'ลบเพื่อน';

  @override
  String get dmAddFriend => 'เพิ่มเพื่อน';

  @override
  String get dmAcceptFriendRequest => 'ตอบรับคำขอเป็นเพื่อน';

  @override
  String get dmIgnoreFriendRequest => 'ไม่สนใจคำขอเป็นเพื่อน';

  @override
  String get dmFriendRequestSent => 'ส่งคำขอเป็นเพื่อนแล้ว';

  @override
  String get dmUnblock => 'เลิกบล็อก';

  @override
  String get dmDebugUser => 'ดีบักผู้ใช้';

  @override
  String get dmDebugChannel => 'ดีบักช่อง';

  @override
  String get dmDebugCategory => 'ดีบักหมวดหมู่';

  @override
  String get dmPinned => 'ปักหมุดข้อความส่วนตัวแล้ว';

  @override
  String get dmUnpinned => 'เลิกปักหมุดข้อความส่วนตัวแล้ว';

  @override
  String get dmMuted => 'ปิดเสียง DM';

  @override
  String get dmUnmuted => 'เปิดเสียง DM';

  @override
  String get dmRemoveFriendConfirmTitle => 'ลบเพื่อน';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $username ออกจากการเป็นเพื่อน?';
  }

  @override
  String get dmBlockConfirmTitle => 'บล็อกผู้ใช้';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการบล็อก $username? เขา/เธอจะไม่สามารถส่งข้อความหรือส่งคำขอเป็นเพื่อนถึงคุณได้';
  }

  @override
  String get dmFriendRequestSentToast => 'ส่งคำขอเป็นเพื่อนแล้ว';

  @override
  String get dmAddFriends => 'เพิ่มเพื่อน';

  @override
  String get addFriendSheetTitle => 'เพิ่มเพื่อน';

  @override
  String get addFriendUsernameLabel => 'ชื่อผู้ใช้ของเพื่อน';

  @override
  String get addFriendSendRequest => 'ส่งคำขอ';

  @override
  String get addFriendNoUserFound => 'ไม่พบผู้ใช้ที่มีชื่อผู้ใช้นี้';

  @override
  String get addFriendInvalidUsername =>
      'ป้อนชื่อผู้ใช้ที่ถูกต้อง (ชื่อผู้ใช้#0000)';

  @override
  String get addFriendOutgoingSuccess => 'ส่งคำขอเป็นเพื่อนแล้ว';

  @override
  String get addFriendClaimTitle => 'ยืนยันบัญชีของคุณ';

  @override
  String get addFriendClaimDescription => 'ยืนยันบัญชีเพื่อส่งคำขอเป็นเพื่อน';

  @override
  String get addFriendVerifyTitle => 'ยืนยันอีเมลของคุณ';

  @override
  String get addFriendVerifyDescription =>
      'คุณต้องยืนยันอีเมลก่อนจึงจะส่งคำขอเป็นเพื่อนได้';

  @override
  String get addFriendVerifyEmail => 'ยืนยันอีเมล';

  @override
  String addFriendIncomingRequests(int count) {
    return 'คำขอเป็นเพื่อนที่เข้ามา ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'คำขอเป็นเพื่อนที่ส่งออก ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'คำขอเป็นเพื่อนที่ได้รับ';

  @override
  String get addFriendOutgoingStatus => 'ส่งคำขอเป็นเพื่อนแล้ว';

  @override
  String get addFriendViewProfile => 'ดูโปรไฟล์';

  @override
  String get addFriendAccept => 'ยอมรับ';

  @override
  String get addFriendIgnore => 'ไม่สนใจ';

  @override
  String get addFriendAcceptTitle => 'ตอบรับคำขอเป็นเพื่อน';

  @override
  String get addFriendIgnoreTitle => 'ไม่สนใจคำขอเป็นเพื่อน';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'ยอมรับคำขอเป็นเพื่อนจาก $userName หรือไม่';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'ไม่สนใจคำขอเป็นเพื่อนจาก $displayName ใช่ไหม';
  }

  @override
  String get addFriendCancelRequest => 'ยกเลิกคำขอ';

  @override
  String get addFriendCancelRequestFailed =>
      'ยกเลิกคำขอเป็นเพื่อนไม่ได้ ลองอีกครั้ง';

  @override
  String get addFriendNotAcceptingRequests =>
      'ขณะนี้พวกเขาไม่รับคำขอเป็นเพื่อน';

  @override
  String get addFriendUnblockFirst =>
      'หากต้องการส่งคำขอเป็นเพื่อน ให้เลิกบล็อกผู้ใช้รายนี้ก่อน';

  @override
  String get addFriendCannotSendToSelf =>
      'คุณไม่สามารถส่งคำขอเป็นเพื่อนให้ตัวเองได้';

  @override
  String get addFriendAlreadyFriends => 'คุณเป็นเพื่อนกับผู้ใช้นี้อยู่แล้ว';

  @override
  String get addFriendClaimToSend =>
      'ลงทะเบียนให้เสร็จสิ้นเพื่อส่งคำขอเป็นเพื่อน';

  @override
  String get addFriendVerifyToSend => 'ยืนยันอีเมลของคุณก่อนส่งคำขอเป็นเพื่อน';

  @override
  String get addFriendFriendsListFull =>
      'รายชื่อเพื่อนของคุณหรือของอีกฝ่ายเต็มแล้ว ลบเพื่อนบางคนออกแล้วลองอีกครั้ง';

  @override
  String get addFriendSendFailedTitle => 'ส่งคำขอเป็นเพื่อนไม่ได้';

  @override
  String get addFriendSendFailedMessage =>
      'ส่งคำขอเป็นเพื่อนไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get userTagBot => 'บอท';

  @override
  String get userTagSystem => 'ระบบ';

  @override
  String get userTagOp => 'จขกท';

  @override
  String get emojiSearchPlaceholder => 'ค้นหาอิโมจิที่คุณชอบ';

  @override
  String get emojiSearchEmpty => 'ไม่มีอิโมจิที่ตรงกับการค้นหาของคุณ';

  @override
  String get emojiAutocompleteDefaultLabel => 'อิโมจิเริ่มต้น';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'นี่คืออิโมจิเริ่มต้นบน $productName';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'อิโมจินี้มาจากชุมชนนี้ คุณสามารถใช้ได้ทุกที่';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'นี่คืออิโมจิที่กำหนดเองจากคอมมูนิตี้';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'นี่คืออิโมจิที่กำหนดเองจากชุมชน ลองขอให้ผู้สร้างเชิญคุณเพื่อใช้อิโมจินี้';

  @override
  String get emojiInfoFromHeader => 'อิโมจินี้มาจาก';

  @override
  String get emojiInfoDiscoverableCommunity => 'แสดงในหน้าสำรวจ';

  @override
  String get emojiInfoPrivateCommunity => 'ชุมชนส่วนตัว';

  @override
  String get emojiInfoVerifiedCommunity => 'คอมมูนิตี้ที่ยืนยันแล้ว';

  @override
  String get emojiInfoAddToFavorites => 'เพิ่มในรายการโปรด';

  @override
  String get emojiInfoRemoveFromFavorites => 'นำออกจากรายการโปรด';

  @override
  String get emojiFrequentlyUsed => 'ใช้บ่อย';

  @override
  String get emojiTabGifs => 'GIF';

  @override
  String get emojiTabMedia => 'สื่อ';

  @override
  String get emojiTabStickers => 'สติกเกอร์';

  @override
  String get emojiTabEmojis => 'อิโมจิ';

  @override
  String get gifPickerSearch => 'ค้นหา GIF';

  @override
  String get gifPickerSearchKlipy => 'ค้นหา Klipy';

  @override
  String get gifPickerSearchTenor => 'ค้นหา Tenor';

  @override
  String get gifPickerFavorites => 'รายการโปรด';

  @override
  String get gifPickerFavoritesEmptyTitle => 'ยังไม่มี GIF ในรายการโปรด';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'ปักหมุด GIF ที่ชอบเพื่อดูที่นี่';

  @override
  String get gifPickerTrending => 'GIF ยอดนิยม';

  @override
  String get gifPickerNoResultsTitle => 'ไม่พบผลการค้นหา';

  @override
  String get gifPickerNoResultsDescription => 'ลองใช้คำค้นหาอื่น';

  @override
  String get gifPickerLoadFailedTitle => 'ไม่สามารถโหลด GIF ได้';

  @override
  String get gifPickerLoadFailedBody =>
      'ตรวจสอบการเชื่อมต่อของคุณแล้วลองอีกครั้ง';

  @override
  String get emojiCategoryPeople => 'ผู้คน';

  @override
  String get emojiCategoryNature => 'ธรรมชาติ';

  @override
  String get emojiCategoryFood => 'อาหารและเครื่องดื่ม';

  @override
  String get emojiCategoryActivity => 'กิจกรรม';

  @override
  String get emojiCategoryTravel => 'การเดินทางและสถานที่';

  @override
  String get emojiCategoryObjects => 'สิ่งของ';

  @override
  String get emojiCategorySymbols => 'สัญลักษณ์';

  @override
  String get emojiCategoryFlags => 'ธง';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'ปลดล็อก $emojiCount จาก $communityCount ด้วย Plutonium';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'ไม่ต้องแสดงอีก';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อิโมจีแบบกำหนดเอง $count รายการ',
      one: 'อิโมจีแบบกำหนดเอง $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชุมชน',
      one: '$count ชุมชน',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'ค้นหาสติกเกอร์ที่ถูกใจ';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'ไม่มีสติกเกอร์';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'เข้าร่วมคอมมูนิตี้ที่มีสติกเกอร์เพื่อใช้สติกเกอร์ที่นี่';

  @override
  String get stickerPickerEmptyHereTitle => 'ไม่มีสติกเกอร์';

  @override
  String get stickerPickerEmptyHereBody =>
      'ไม่มีสติกเกอร์ที่ใช้ได้ในการสนทนานี้';

  @override
  String get stickerPickerNoResultsTitle => 'ไม่พบสติกเกอร์';

  @override
  String get stickerPickerNoResultsBody => 'ลองใช้คำค้นหาอื่น';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'ปลดล็อก$stickerCountจาก$communityCountด้วย Plutonium';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สติกเกอร์ $count รายการ',
      one: 'สติกเกอร์ $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'คำเตือนลิงก์ภายนอก';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'คุณกำลังจะออกจาก $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'ลิงก์ภายนอกอาจเป็นอันตราย โปรดระมัดระวัง';

  @override
  String get externalLinkWarningDestinationUrl => 'URL ปลายทาง:';

  @override
  String get externalLinksSectionTitle => 'ลิงก์ภายนอก';

  @override
  String get externalLinksSectionDescription =>
      'กำหนดค่าวิธีการจัดการคำเตือนลิงก์ภายนอก';

  @override
  String get externalLinkWarningTrustPrefix => 'เชื่อถือ ';

  @override
  String get externalLinkWarningTrustSuffix => ' — ข้ามคำเตือนนี้ในครั้งต่อไป';

  @override
  String get externalLinkVisitSite => 'เยี่ยมชมเว็บไซต์';

  @override
  String get externalLinkTrustAllLabel => 'เชื่อถือลิงก์ภายนอกทั้งหมด';

  @override
  String get externalLinkStripTrackingLabel => 'ลบพารามิเตอร์ติดตามออกจาก URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'ลบพารามิเตอร์ติดตาม (เช่น utm_source, fbclid, gclid) ออกจาก URL ในข้อความที่คุณส่งโดยอัตโนมัติ ลิงก์จะถูกล้างข้อมูลก่อนถึงผู้รับ';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'เชื่อถือลิงก์ภายนอกทั้งหมดหรือไม่';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'การดำเนินการนี้จะเชื่อถือลิงก์ภายนอกทั้งหมดและข้ามคำเตือนสำหรับทุกโดเมน โดเมนที่เชื่อถืออยู่เดิมของคุณจะถูกแทนที่ ซึ่งมีความปลอดภัยน้อยกว่า';

  @override
  String get externalLinkTrustAllConfirmAction => 'เชื่อถือทั้งหมด';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'เลิกเชื่อถือลิงก์ทั้งหมดหรือไม่';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'ระบบจะแสดงคำเตือนลิงก์ภายนอกอีกครั้ง คุณจะต้องเพิ่มโดเมนที่เชื่อถือได้ทีละรายการ';

  @override
  String get externalLinkStopTrustingAllAction => 'ปิดการเชื่อถือทั้งหมด';

  @override
  String get externalLinkTrustedAllDescription =>
      'ลิงก์ภายนอกทั้งหมดเชื่อถือได้ จะไม่มีการแสดงคำเตือน';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'คุณมีโดเมนที่เชื่อถือ $count รายการ เพิ่มเติมได้โดยการทำเครื่องหมายที่ช่องเมื่อเยี่ยมชมลิงก์ภายนอก';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'เมื่อเปิดใช้งาน จะไม่มีการแสดงคำเตือนลิงก์ภายนอก ซึ่งมีความปลอดภัยน้อยกว่า';

  @override
  String get imageFileTooLarge =>
      'ไฟล์รูปภาพมีขนาดใหญ่เกินไป โปรดเลือกไฟล์ที่มีขนาดเล็กกว่า 10 MB';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'อวาตาร์เคลื่อนไหวต้องใช้ Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'แบนเนอร์เคลื่อนไหวต้องใช้ Plutonium';

  @override
  String get animatedAvifNotSupported => 'ไม่รองรับ AVIF แบบเคลื่อนไหว';

  @override
  String get animatedAvifNotSupportedBody =>
      'การครอบตัดและหมุนไฟล์ AVIF แบบเคลื่อนไหวยังไม่รองรับ หากคุณดำเนินการต่อ ไฟล์จะถูกอัปโหลดในรูปแบบเดิม';

  @override
  String get uploadAsIs => 'อัปโหลดตามเดิม';

  @override
  String get croppingAnimatedNotSupported =>
      'การครอบตัดรูปภาพเคลื่อนไหวยังไม่รองรับ จะใช้ไฟล์ที่อัปโหลดต้นฉบับ';

  @override
  String get cropAvatar => 'ครอบตัดรูปโปรไฟล์';

  @override
  String get cropBanner => 'ครอบตัดแบนเนอร์';

  @override
  String get skip => 'ข้าม';

  @override
  String get crop => 'ครอบตัด';

  @override
  String get cropTouchHint => 'บีบนิ้วเพื่อซูม ลากเพื่อจัดตำแหน่ง';

  @override
  String get cropMouseHint => 'ลากมุมเพื่อปรับขนาด ลากด้านในเพื่อย้าย';

  @override
  String get changeYourFluxerTag => 'เปลี่ยนชื่อผู้ใช้';

  @override
  String get fluxerTagDescriptionBase =>
      'ชื่อผู้ใช้ใช้ได้เฉพาะตัวอักษร (a-z, A-Z) ตัวเลข (0-9) และขีดล่างเท่านั้น ชื่อผู้ใช้ไม่คำนึงถึงตัวพิมพ์เล็กหรือใหญ่';

  @override
  String get fluxerTagDescriptionVisionary =>
      'ชื่อผู้ใช้สามารถมีได้เฉพาะตัวอักษร (a-z, A-Z) ตัวเลข (0-9) และขีดล่างเท่านั้น ชื่อผู้ใช้ไม่คำนึงถึงตัวพิมพ์เล็ก/ใหญ่ คุณสามารถเลือกแท็ก 4 หลักที่มีอยู่ได้ตั้งแต่ #0000 ถึง #9999';

  @override
  String get fluxerTagDescriptionPremium =>
      'ชื่อผู้ใช้สามารถมีได้เฉพาะตัวอักษร (a-z, A-Z) ตัวเลข (0-9) และขีดล่างเท่านั้น ชื่อผู้ใช้ไม่คำนึงถึงตัวพิมพ์เล็ก/ใหญ่ คุณสามารถเลือกแท็ก 4 หลักที่มีอยู่ได้ตั้งแต่ #0001 ถึง #9999';

  @override
  String validationLengthRange(int min, int max) {
    return 'ระหว่าง $min ถึง $max ตัวอักษร';
  }

  @override
  String get validationAllowedChars =>
      'ตัวอักษร (a-z, A-Z), ตัวเลข (0-9) และขีดล่าง (_) เท่านั้น';

  @override
  String get fluxerTagAlreadyTaken => 'ชื่อผู้ใช้ถูกใช้ไปแล้ว';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'ชื่อผู้ใช้ $username#$discriminator มีผู้ใช้แล้ว การดำเนินการต่อจะสุ่มเลือกตัวเลขประจำตัวของคุณใหม่โดยอัตโนมัติ';
  }

  @override
  String get customTagIsTemporary => 'แท็กที่กำหนดเองมีผลชั่วคราว';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'แท็ก 4 หลักที่กำหนดเองของคุณจะใช้งานได้เฉพาะเมื่อการสมัครสมาชิก Plutonium ของคุณยังคงใช้งานอยู่ เมื่อการสมัครสมาชิกของคุณหมดอายุในวันที่ $date แท็กของคุณจะกลับไปเป็นหมายเลขที่สุ่มเลือกหลังจากช่วงผ่อนผัน 3 วัน';
  }

  @override
  String get customTagTemporaryBody =>
      'แท็ก 4 หลักที่กำหนดเองของคุณจะใช้งานได้เฉพาะเมื่อการสมัครสมาชิก Plutonium ของคุณยังคงใช้งานอยู่ เมื่อการสมัครสมาชิกของคุณหมดอายุ แท็กของคุณจะกลับไปเป็นหมายเลขที่สุ่มเลือกหลังจากช่วงผ่อนผัน 3 วัน';

  @override
  String get iUnderstandContinue => 'ฉันเข้าใจแล้ว ดำเนินการต่อ';

  @override
  String get premiumWarningPendingDiscriminator =>
      'หากคุณบันทึก ชื่อผู้ใช้ นี้ แท็ก 4 หลักที่กำหนดเองของคุณจะกลับไปเป็นหมายเลขสุ่มเมื่อการสมัครสมาชิก Plutonium ของคุณสิ้นสุดลง หากการสมัครสมาชิกของคุณต่ออายุไม่สำเร็จ คุณจะมีช่วงผ่อนผัน 3 วันก่อนที่แท็กจะเปลี่ยนแปลง';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'แท็ก 4 หลักที่กำหนดเองของคุณ (#$discriminator) จะใช้งานได้ในขณะที่การสมัครสมาชิก Plutonium ของคุณยังคงใช้งานอยู่ หากการสมัครสมาชิกของคุณสิ้นสุดลงหรือต่ออายุไม่สำเร็จหลังจากช่วงผ่อนผัน 3 วัน แท็กของคุณจะกลับไปเป็นหมายเลขสุ่ม';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'ปรับแต่งแท็ก 4 หลักของคุณ หรือเก็บไว้เมื่อเปลี่ยนชื่อผู้ใช้';

  @override
  String get fluxerTagUpdated => 'อัปเดตชื่อผู้ใช้แล้ว';

  @override
  String get fluxerTagUpdateFailed =>
      'ไม่สามารถอัปเดต ชื่อผู้ใช้ ได้ โปรดลองอีกครั้ง';

  @override
  String get continueAction => 'ดำเนินการต่อ';

  @override
  String get profileCustomizationTitle => 'ปรับแต่งโปรไฟล์';

  @override
  String get profileCustomizationDescription =>
      'แก้ไขรูปลักษณ์โปรไฟล์ของคุณและดูตัวอย่างแบบเรียลไทม์';

  @override
  String get usernameLabel => 'ชื่อผู้ใช้';

  @override
  String get claimAccountToChangeFluxerTag =>
      'ยืนยันบัญชีเพื่อเปลี่ยนชื่อผู้ใช้';

  @override
  String get changeFluxerTag => 'เปลี่ยนชื่อผู้ใช้';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'ปรับแต่งแท็ก 4 หลักของคุณ (#$discriminator) ได้ตามต้องการด้วย Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'เปลี่ยนชื่อผู้ใช้และแท็ก 4 หลักของคุณ';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'แท็กแบบกำหนดเองของคุณ (#$discriminator) เชื่อมโยงกับการสมัครสมาชิก Plutonium ของคุณ และจะกลับไปเป็นแท็กแบบสุ่มหากหมดอายุ';
  }

  @override
  String get displayNameLabel => 'ชื่อที่แสดง';

  @override
  String get pronounsLabel => 'คำสรรพนาม';

  @override
  String get avatarLabel => 'รูปโปรไฟล์';

  @override
  String get changeAvatar => 'เปลี่ยนรูปโปรไฟล์';

  @override
  String get removeAvatar => 'ลบรูปโปรไฟล์';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. สูงสุด 10MB. แนะนำ: 512×512px';

  @override
  String get bannerLabel => 'แบนเนอร์';

  @override
  String get changeBanner => 'เปลี่ยนภาพปก';

  @override
  String get removeBanner => 'ลบแบนเนอร์';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. สูงสุด 10MB. ขั้นต่ำ: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'สีเน้น';

  @override
  String get accentColorDescription =>
      'ปรับแต่งสีขอบและแบนเนอร์ในโปรไฟล์ของคุณ';

  @override
  String get aboutMeLabel => 'เกี่ยวกับฉัน';

  @override
  String get aboutMeHelperText => 'คุณสามารถใช้ลิงก์ อิโมจิ และมาร์กดาวน์ได้';

  @override
  String get emojiPickerTitle => 'อิโมจิ';

  @override
  String get profileBadgesSettingsTitle => 'ป้าย';

  @override
  String get profileBadgesSettingsDescription =>
      'เลือกป้ายที่คนอื่นจะเห็นบนโปรไฟล์ของคุณ';

  @override
  String get profileBadgesSettingsEmpty => 'คุณยังไม่มีป้ายใดๆ';

  @override
  String get profileBadgesSettingsLoadFailed => 'โหลดป้ายของคุณไม่ได้';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'แสดง $badgeLabel บนโปรไฟล์ของคุณ';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'แสดงป้ายทั้งหมด';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ป้ายอีก +$count รายการ แสดงทั้งหมด',
      one: 'ป้ายอีก +$count รายการ แสดงทั้งหมด',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'จะแสดงเฉพาะเมื่อป้าย Visionary ของคุณมองเห็นได้และไม่ได้แสดงเป็นการสมัครสมาชิกทั่วไป';

  @override
  String get plutoniumBadgePrivacyTitle => 'ความเป็นส่วนตัวของป้าย Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'ควบคุมวิธีแสดงป้าย Plutonium ของคุณให้ผู้อื่นเห็น';

  @override
  String get hidePlutoniumBadgeLabel => 'ซ่อนป้าย Plutonium ทั้งหมด';

  @override
  String get hidePlutoniumBadgeDescription =>
      'ซ่อนป้าย Plutonium ของคุณจากผู้ใช้อื่นอย่างสมบูรณ์';

  @override
  String get hidePlutoniumPurchaseDate => 'ซ่อนวันที่ซื้อ Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'ซ่อนวันที่ซื้อ Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'ลบวันที่คุณซื้อ Plutonium ครั้งแรกออกจากป้ายของคุณ';

  @override
  String get maskVisionaryAsSubscription =>
      'แสดง Visionary เป็นการสมัครสมาชิกทั่วไป';

  @override
  String get maskVisionaryDescription =>
      'แสดง Visionary เป็นการสมัครสมาชิกปกติแทน';

  @override
  String get hideVisionaryIdBadge => 'ซ่อนป้าย Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'ซ่อนป้าย ID Visionary (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'นำป้าย Visionary ID ออก';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass ตั้งแต่ $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'แสดงป้ายบนโปรไฟล์ของฉัน';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'ซ่อนวันที่คุณได้รับ $operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'ซ่อนจำนวน Operator Pass ที่คุณมี';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. สูงสุด 10MB. แนะนำ: 512×512px. อวาตาร์เคลื่อนไหว (GIF) ต้องใช้ Plutonium';

  @override
  String get bannerPlutoniumUpsell =>
      'ปรับแต่งโปรไฟล์ของคุณด้วยรูปภาพแบนเนอร์แบบคงที่หรือเคลื่อนไหวเพื่อให้โดดเด่น';

  @override
  String get getPlutonium => 'รับ Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'ไม่สามารถซื้อ Plutonium ในแอปเวอร์ชันนี้ได้';

  @override
  String get profilePreviewLabel => 'ตัวอย่าง';

  @override
  String get profilePreviewMessage => 'ข้อความ';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'เป็นสมาชิก $productName ตั้งแต่';
  }

  @override
  String get unclaimedAccountTitle => 'บัญชีที่ยังไม่ได้ยืนยัน';

  @override
  String get unclaimedAccountDescription =>
      'บัญชีของคุณยังไม่ถูกอ้างสิทธิ์ หากไม่มีอีเมลและรหัสผ่าน คุณอาจสูญเสียการเข้าถึง อ้างสิทธิ์บัญชีของคุณตอนนี้เพื่อรักษาความปลอดภัย';

  @override
  String get claimAccount => 'ยืนยันบัญชี';

  @override
  String get profileTypeLabel => 'ประเภทโปรไฟล์';

  @override
  String get profileTypeGlobal => 'โปรไฟล์ส่วนกลาง';

  @override
  String get profileTypeGuildDescription =>
      'คุณกำลังแก้ไขโปรไฟล์เฉพาะสำหรับคอมมูนิตี้นี้ โปรไฟล์นี้จะแสดงเฉพาะในคอมมูนิตี้นี้เท่านั้นและจะใช้แทนโปรไฟล์ส่วนกลางของคุณ';

  @override
  String get communityNicknameLabel => 'ชื่อเล่นในคอมมูนิตี้';

  @override
  String get perGuildPremiumUpsellText =>
      'การปรับแต่งอวาตาร์, แบนเนอร์, สีเน้น และประวัติส่วนตัวสำหรับแต่ละชุมชนต้องใช้ Plutonium ชื่อเล่นและคำสรรพนามในชุมชนนั้นฟรีสำหรับทุกคน';

  @override
  String get avatarModeInherit => 'ใช้โปรไฟล์ส่วนกลาง';

  @override
  String get avatarModeCustom => 'ใช้รูปภาพที่กำหนดเอง';

  @override
  String get avatarModeUnset => 'ไม่แสดง';

  @override
  String get profileSavedToast => 'อัปเดตโปรไฟล์แล้ว';

  @override
  String get sudoTitle => 'ยืนยันตัวตนของคุณ';

  @override
  String get sudoDescription =>
      'การดำเนินการนี้ต้องมีการยืนยันเพื่อดำเนินการต่อ';

  @override
  String get sudoAuthenticatorCode => 'รหัสยืนยันตัวตน';

  @override
  String get sudoMethodPassword => 'รหัสผ่าน';

  @override
  String get sudoMethodTotp => 'แอปยืนยันตัวตน';

  @override
  String get sudoVerificationFailed => 'การยืนยันล้มเหลว โปรดลองอีกครั้ง';

  @override
  String get sudoWrongPassword => 'รหัสผ่านไม่ถูกต้อง โปรดลองอีกครั้ง';

  @override
  String get sudoEmailCodeSend => 'ส่งรหัสมาให้ฉันทางอีเมล';

  @override
  String get sudoEmailCodeSent =>
      'เราส่งรหัส 6 หลักไปยังที่อยู่อีเมลของคุณแล้ว';

  @override
  String get sudoEmailCodeLabel => 'รหัสจากอีเมล';

  @override
  String get sudoEmailCodeResend => 'ส่งรหัสใหม่';

  @override
  String get sudoSsoReauthHint => 'ลงชื่อเข้าใช้อีกครั้งเพื่อยืนยันว่าเป็นคุณ';

  @override
  String get sudoSsoReauthButtonGeneric => 'ลงชื่อเข้าใช้อีกครั้ง';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'ลงชื่อเข้าใช้ด้วย $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'คุณลงชื่อเข้าใช้บัญชีอื่น โปรดลงชื่อเข้าใช้ด้วยบัญชีที่คุณใช้อยู่ที่นี่';

  @override
  String get sudoPasskeyUnavailable =>
      'พาสคีย์จากอินสแตนซ์นี้ใช้ไม่ได้ในแอปนี้ ใช้แอปยืนยันตัวตนหรือรหัสสำรอง หรือยืนยันบนเว็บ';

  @override
  String get securityAccountTitle => 'บัญชี';

  @override
  String get securityAccountDescription =>
      'จัดการอีเมล, รหัสผ่าน และการตั้งค่าบัญชีของคุณ';

  @override
  String get securitySectionTitle => 'ความปลอดภัย';

  @override
  String get securitySectionDescription =>
      'ปกป้องบัญชีของคุณด้วยการยืนยันตัวตนสองชั้นและรหัสผ่าน';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'ปกป้องบัญชีของคุณด้วยการยืนยันตัวตนสองชั้น';

  @override
  String get securityLoginEmailSectionTitle => 'การตั้งค่าอีเมล';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'จัดการที่อยู่อีเมลที่คุณใช้ลงชื่อเข้าใช้ $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'ที่อยู่อีเมล';

  @override
  String get securityLoginNoEmailSet => 'ยังไม่ได้ตั้งค่าอีเมล';

  @override
  String get securityLoginChangeEmail => 'เปลี่ยนอีเมล';

  @override
  String get securityLoginAddEmail => 'เพิ่มอีเมล';

  @override
  String get securityLoginReveal => 'แสดง';

  @override
  String get securityLoginHide => 'ซ่อน';

  @override
  String get securityLoginPasswordSectionTitle => 'รหัสผ่าน';

  @override
  String get securityLoginPasswordSectionDescription =>
      'เปลี่ยนรหัสผ่านของคุณเพื่อรักษาความปลอดภัยบัญชีของคุณ';

  @override
  String get securityLoginCurrentPasswordLabel => 'รหัสผ่านปัจจุบัน';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'เปลี่ยนล่าสุด: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'เปลี่ยนล่าสุด: ไม่เคย';

  @override
  String get securityLoginNoPasswordSet => 'ไม่ได้ตั้งรหัสผ่าน';

  @override
  String get securityLoginChangePassword => 'เปลี่ยนรหัสผ่าน';

  @override
  String get securityLoginSetPassword => 'ตั้งรหัสผ่าน';

  @override
  String get passwordChangeTitle => 'เปลี่ยนรหัสผ่าน';

  @override
  String get passwordChangeIntroDescription =>
      'เราจะส่งรหัสยืนยันไปยังที่อยู่อีเมลของคุณเพื่อยืนยันตัวตนของคุณก่อนที่จะเปลี่ยนรหัสผ่าน';

  @override
  String get passwordChangeStart => 'เริ่ม';

  @override
  String get passwordChangeVerifyTitle => 'ยืนยันอีเมลของคุณ';

  @override
  String get passwordChangeVerifyDescription =>
      'ป้อนรหัสยืนยันที่ส่งไปยังที่อยู่อีเมลของคุณ';

  @override
  String get passwordChangeVerificationCode => 'รหัสยืนยัน';

  @override
  String get passwordChangeVerify => 'ยืนยัน';

  @override
  String get passwordChangeNewPasswordTitle => 'ตั้งรหัสผ่านใหม่';

  @override
  String get passwordChangeNewPasswordDescription =>
      'ป้อนรหัสผ่านใหม่ของคุณด้านล่าง';

  @override
  String get passwordChangeNewPassword => 'รหัสผ่านใหม่';

  @override
  String get passwordChangeConfirmPassword => 'ยืนยันรหัสผ่านใหม่';

  @override
  String get passwordChangeSubmit => 'เปลี่ยนรหัสผ่าน';

  @override
  String get passwordChangeSuccess => 'เปลี่ยนรหัสผ่านแล้ว';

  @override
  String get passwordChangePasswordsDoNotMatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get passwordChangeInvalidCode => 'รหัสไม่ถูกต้องหรือหมดอายุ';

  @override
  String get emailChangeTitle => 'เปลี่ยนอีเมล';

  @override
  String get emailChangeIntroDescription =>
      'เราจะส่งรหัสยืนยันเพื่อยืนยันตัวตนของคุณก่อนที่จะเปลี่ยนที่อยู่อีเมล';

  @override
  String get emailChangeStart => 'เริ่ม';

  @override
  String get emailChangeVerifyOriginalTitle => 'ยืนยันอีเมลปัจจุบัน';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'ป้อนรหัสยืนยันที่ส่งไปยังอีเมลปัจจุบันของคุณ';

  @override
  String get emailChangeNewEmailTitle => 'ป้อนอีเมลใหม่';

  @override
  String get emailChangeNewEmailDescription =>
      'ป้อนที่อยู่อีเมลใหม่ที่คุณต้องการใช้';

  @override
  String get emailChangeNewEmailLabel => 'อีเมลใหม่';

  @override
  String get emailChangeNewEmailSubmit => 'ส่งรหัสยืนยัน';

  @override
  String get emailChangeVerifyNewTitle => 'ยืนยันอีเมลใหม่';

  @override
  String get emailChangeVerifyNewDescription =>
      'ป้อนรหัสยืนยันที่ส่งไปยังที่อยู่อีเมลใหม่ของคุณ';

  @override
  String get emailChangeSuccess => 'เปลี่ยนอีเมลแล้ว';

  @override
  String get emailChangeInvalidCode => 'รหัสไม่ถูกต้องหรือหมดอายุ';

  @override
  String get resend => 'ส่งอีกครั้ง';

  @override
  String resendCountdown(int seconds) {
    return 'ส่งอีกครั้ง ($seconds วินาที)';
  }

  @override
  String get verificationCode => 'รหัสยืนยัน';

  @override
  String get verify => 'ยืนยัน';

  @override
  String get enable => 'เปิดใช้งาน';

  @override
  String get disable => 'ปิด';

  @override
  String get delete => 'ลบ';

  @override
  String get save => 'บันทึก';

  @override
  String get securityTfaSectionTitle => 'การยืนยันตัวตนแบบสองชั้น';

  @override
  String get securityTfaSectionDescription =>
      'เพิ่มความปลอดภัยอีกขั้นให้กับบัญชีของคุณ';

  @override
  String get securityTfaAuthenticatorApp => 'แอปยืนยันตัวตน';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'เปิดใช้งานการยืนยันตัวตนแบบสองชั้นแล้ว';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'ใช้แอปยืนยันตัวตนเพื่อสร้างรหัสสำหรับการยืนยันตัวตนแบบสองชั้น';

  @override
  String get securityTfaBackupCodes => 'รหัสสำรอง';

  @override
  String get securityTfaBackupCodesDescription =>
      'ดูและจัดการรหัสสำรองสำหรับกู้คืนบัญชีของคุณ';

  @override
  String get securityTfaViewCodes => 'ดูรหัส';

  @override
  String get securityPasskeysSectionTitle => 'พาสคีย์';

  @override
  String get securityPasskeysSectionDescription =>
      'ใช้ Passkeys เพื่อเข้าสู่ระบบโดยไม่ต้องใช้รหัสผ่านและการยืนยันตัวตนสองชั้น';

  @override
  String get securityPasskeysRegistered => 'พาสคีย์ที่ลงทะเบียนแล้ว';

  @override
  String get securityPasskeysNone => 'ยังไม่ได้ลงทะเบียน Passkeys';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'passkeys',
      one: 'passkey',
    );
    return 'ลงทะเบียน $count $_temp0 แล้ว (สูงสุด 10 รายการ)';
  }

  @override
  String get securityPasskeysAdd => 'เพิ่มพาสคีย์';

  @override
  String securityPasskeysAdded(String date) {
    return 'เพิ่มเมื่อ: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'ใช้ครั้งล่าสุด: $date';
  }

  @override
  String get securityPasskeysRename => 'เปลี่ยนชื่อ';

  @override
  String get securityPasskeysDeleteTitle => 'ลบพาสคีย์';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ Passkey \"$name\"';
  }

  @override
  String get securityPasskeyNameTitle => 'ตั้งชื่อพาสคีย์';

  @override
  String get securityPasskeyNameLabel => 'ชื่อพาสคีย์';

  @override
  String get securityPasskeyNameHint =>
      'เช่น YubiKey, iPhone, คอมพิวเตอร์ที่ทำงาน';

  @override
  String get securityClaimTitle => 'ฟีเจอร์ความปลอดภัย';

  @override
  String get securityClaimDescription =>
      'ยืนยันบัญชีของคุณเพื่อเข้าถึงฟีเจอร์ความปลอดภัย เช่น การยืนยันตัวตนแบบสองชั้นและพาสคีย์';

  @override
  String get securityVerifyEmailRequired =>
      'คุณต้องยืนยันที่อยู่อีเมลของคุณก่อนจึงจะสามารถตั้งค่าการยืนยันตัวตนสองชั้นหรือรหัสผ่านได้';

  @override
  String get totpEnableTitle => 'ตั้งค่าแอปยืนยันตัวตน';

  @override
  String get totpEnableDescription =>
      'สแกนรหัส QR ด้วยแอปยืนยันตัวตนของคุณเพื่อสร้างรหัสสำหรับการยืนยันตัวตนสองชั้น';

  @override
  String get totpEnableCodeLabel => 'รหัส';

  @override
  String get totpEnableCodeHint => 'ป้อนรหัส 6 หลักจากแอปยืนยันตัวตนของคุณ';

  @override
  String get totpEnableSuccess => 'เปิดใช้งานการยืนยันตัวตนสองชั้นแล้ว';

  @override
  String get totpDisableTitle => 'นำแอปยืนยันตัวตนออก';

  @override
  String get totpDisableDescription =>
      'ป้อนรหัส 6 หลักจากแอปยืนยันตัวตนของคุณเพื่อปิดใช้งานการยืนยันตัวตนสองชั้น';

  @override
  String get totpDisableSuccess => 'ปิดการยืนยันตัวตนแบบสองชั้นแล้ว';

  @override
  String get backupCodesTitle => 'รหัสสำรอง';

  @override
  String get backupCodesWarning =>
      'หากคุณสูญเสียการเข้าถึงแอปยืนยันตัวตนและไม่มีรหัสเหล่านี้ คุณจะถูกล็อกออกจากบัญชีของคุณอย่างถาวร ดาวน์โหลดหรือคัดลอกตอนนี้และเก็บไว้ในที่ปลอดภัย';

  @override
  String get backupCodesCopy => 'คัดลอก';

  @override
  String get backupCodesCopied => 'คัดลอกรหัสสำรองไปยังคลิปบอร์ดแล้ว';

  @override
  String get backupCodesAcknowledge =>
      'ฉันได้ดาวน์โหลดหรือคัดลอกรหัสสำรองของฉันและเก็บไว้ในที่ปลอดภัยแล้ว';

  @override
  String get backupCodesDone => 'เสร็จสิ้น';

  @override
  String get dangerZoneSectionTitle => 'พื้นที่อันตราย';

  @override
  String get dangerZoneSectionDescription =>
      'การดำเนินการที่แก้ไขไม่ได้และทำลายล้าง';

  @override
  String get dangerZoneDisableTitle => 'ปิดใช้งานบัญชี';

  @override
  String get dangerZoneDisableDescription =>
      'ปิดใช้งานบัญชีชั่วคราว คุณเปิดใช้งานอีกครั้งได้ภายหลังโดยลงชื่อเข้าใช้';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'ลบบัญชีและข้อมูลส่วนตัวของคุณ คุณลบข้อความของคุณได้ด้วย';

  @override
  String get dangerZoneDeleteIntro =>
      'บัญชี โปรไฟล์ และข้อมูลส่วนตัวของคุณจะถูกลบ ข้อความที่คุณไม่ได้ลบจะยังคงอยู่ในที่ที่คุณส่งไว้ โดยไม่มีชื่อหรือโปรไฟล์ของคุณ';

  @override
  String get dangerZoneDeleteMessagesLabel => 'ลบข้อความของฉันด้วย';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'ลบทุกข้อความที่คุณส่งในข้อความส่วนตัว แชทกลุ่ม และคอมมูนิตี้ พร้อมกับบัญชีของคุณ';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'หากต้องการเก็บสำเนาข้อมูลของคุณ ให้ขอส่งออกข้อมูลใน$privacyDashboardก่อน';
  }

  @override
  String get dangerZoneDeleteLater => 'ลบใน 14 วัน';

  @override
  String get dangerZoneDeleteLaterHint =>
      'คุณยกเลิกได้โดยลงชื่อเข้าใช้ภายใน 14 วันนี้';

  @override
  String get dangerZoneDeleteSchedule => 'กำหนดเวลาลบ';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'บัญชีของคุณจะถูกลบหลังจากระยะเวลารอของอินสแตนซ์นี้ การลงชื่อเข้าใช้ก่อนถึงเวลานั้นจะยกเลิกการลบ';

  @override
  String get dangerZoneDeleteNow => 'ลบตอนนี้';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'ลบบัญชีของคุณตอนนี้ใช่หรือไม่';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'บัญชีของคุณจะถูกลบทันทีและกู้คืนไม่ได้';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'การสมัครสมาชิก Plutonium ของคุณเรียกเก็บเงินโดย Apple การลบบัญชีไม่ได้ยกเลิกการสมัครสมาชิก ดังนั้นโปรดยกเลิกใน App Store ก่อน';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'การสมัครสมาชิก Plutonium ของคุณเรียกเก็บเงินโดย Google Play การลบบัญชีไม่ได้ยกเลิกการสมัครสมาชิก ดังนั้นโปรดยกเลิกใน Google Play ก่อน';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'การปิดใช้งานบัญชีของคุณจะทำให้คุณออกจากระบบทุกเซสชัน คุณสามารถเปิดใช้งานบัญชีของคุณใหม่ได้ตลอดเวลาโดยการลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get dangerZoneDeleteTitle => 'ลบบัญชี';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'ไม่สามารถลบบัญชีได้';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'คุณเป็นเจ้าของคอมมูนิตี้เหล่านี้ ลบแต่ละคอมมูนิตี้ หรือโอนให้สมาชิกคนอื่น ก่อนที่คุณจะลบบัญชี';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'แตะคอมมูนิตี้เพื่อเปิดการตั้งค่า \"ลบคอมมูนิตี้\" อยู่ด้านล่างสุด หากต้องการโอนให้ผู้อื่น ให้เปิด \"สมาชิก\" แตะสมาชิก แตะจุดสามจุดบนโปรไฟล์ของสมาชิกนั้น แล้วเลือก \"โอนความเป็นเจ้าของ\"';

  @override
  String get claimAccountTitle => 'ยืนยันบัญชีของคุณ';

  @override
  String get claimAccountDescription =>
      'ยืนยันบัญชีของคุณด้วยการเพิ่มอีเมลและรหัสผ่าน เราจะส่งรหัสยืนยันเพื่อยืนยันอีเมลของคุณก่อนดำเนินการต่อ';

  @override
  String get claimAccountEmailLabel => 'อีเมล';

  @override
  String get claimAccountPasswordLabel => 'รหัสผ่าน';

  @override
  String get claimAccountSendCode => 'ส่งรหัส';

  @override
  String get claimAccountVerifyDescription =>
      'ป้อนรหัสที่เราส่งไปยังอีเมลของคุณเพื่อยืนยัน เราจะตั้งรหัสผ่านให้เมื่อยืนยันรหัสแล้ว';

  @override
  String get claimAccountSuccess => 'ยืนยันบัญชีสำเร็จแล้ว';

  @override
  String get genericError => 'เกิดข้อผิดพลาดขึ้น';

  @override
  String get networkErrorMessage => 'เกิดข้อผิดพลาดบางอย่าง โปรดลองอีกครั้ง';

  @override
  String get invalidCode => 'รหัสไม่ถูกต้อง';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ปีที่แล้ว',
      one: '$count ปีที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เดือนที่แล้ว',
      one: '$count เดือนที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วันที่แล้ว',
      one: '$count วันที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชั่วโมงที่แล้ว',
      one: '$count ชั่วโมงที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาทีที่แล้ว',
      one: '$count นาทีที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สัปดาห์ที่แล้ว',
      one: '$count สัปดาห์ที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาที',
      one: '$count นาที',
    );
    return 'ในอีก $_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชั่วโมง',
      one: '$count ชั่วโมง',
    );
    return 'ในอีก $_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ในอีก $count วัน',
      one: 'ใน $count วัน',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ใน $count สัปดาห์',
      one: 'ใน $count สัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ในอีก $count เดือน',
      one: 'ใน $count เดือน',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ในอีก $count ปี',
      one: 'ใน $count ปี',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'เมื่อสักครู่';

  @override
  String get authorizedAppsTitle => 'แอปพลิเคชันที่ได้รับอนุญาต';

  @override
  String authorizedAppsDescription(String productName) {
    return 'แอปพลิเคชันเหล่านี้ได้รับอนุญาตให้เข้าถึงบัญชี $productName ของคุณ';
  }

  @override
  String get authorizedAppsEmptyTitle => 'ไม่มีแอปที่ได้รับอนุญาต';

  @override
  String get authorizedAppsEmptyDescription =>
      'คุณยังไม่ได้อนุญาตแอปพลิเคชันใดๆ ให้เข้าถึงบัญชีของคุณ';

  @override
  String get authorizedAppsLoadError => 'โหลดแอปที่ได้รับอนุญาตไม่สำเร็จ';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'ได้รับอนุญาตเมื่อ $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'สิทธิ์ที่ได้รับ';

  @override
  String get authorizedAppsRevoke => 'เพิกถอน';

  @override
  String get authorizedAppsRevokeTitle => 'ยกเลิกการเข้าถึงแอปพลิเคชัน';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการยกเลิกการเข้าถึงของ $appName? แอปพลิเคชันนี้จะไม่มีสิทธิ์เข้าถึงบัญชีของคุณอีกต่อไป';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'เข้าถึงข้อมูลโปรไฟล์พื้นฐานของคุณ (ชื่อผู้ใช้ รูปโปรไฟล์ ฯลฯ)';

  @override
  String get authorizedAppsScopeEmail => 'ดูที่อยู่อีเมลของคุณ';

  @override
  String get authorizedAppsScopeGuilds => 'ดูคอมมูนิตี้ที่คุณเป็นสมาชิกอยู่';

  @override
  String get authorizedAppsScopeConnections => 'ดูบัญชีที่เชื่อมต่อของคุณ';

  @override
  String get authorizedAppsScopeBot =>
      'เพิ่มบอทเข้าสู่คอมมูนิตี้พร้อมสิทธิ์ที่ร้องขอ';

  @override
  String get authorizedAppsScopeAdmin => 'เข้าถึงจุดสิ้นสุดการดูแลระบบ';

  @override
  String get applicationsTitle => 'แอปพลิเคชัน';

  @override
  String get applicationsCreate => 'สร้างแอปพลิเคชัน';

  @override
  String get applicationsCreateSubmit => 'สร้าง';

  @override
  String get applicationsCreateClaimTooltip =>
      'ยืนยันบัญชีของคุณเพื่อสร้างแอปพลิเคชัน';

  @override
  String applicationsDocsLink(String domain) {
    return 'อ่านเอกสารประกอบ ($domain)';
  }

  @override
  String get applicationsLoadError => 'ไม่สามารถโหลดแอปพลิเคชันได้';

  @override
  String get applicationsLoadErrorDescription =>
      'ตรวจสอบการเชื่อมต่อของคุณแล้วลองอีกครั้ง';

  @override
  String get applicationsEmptyTitle => 'ยังไม่มีแอปพลิเคชัน';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'สร้างแอปพลิเคชันแรกของคุณเพื่อเริ่มต้นใช้งาน $apiName';
  }

  @override
  String applicationsCreated(String date) {
    return 'สร้างเมื่อ $date';
  }

  @override
  String get applicationsName => 'ชื่อแอปพลิเคชัน';

  @override
  String get applicationsNameHint => 'แอปของฉัน';

  @override
  String get applicationsNameRequired => 'ต้องระบุชื่อแอปพลิเคชัน';

  @override
  String get applicationsBackToList => 'กลับสู่รายการ';

  @override
  String get applicationsDetailLoadError => 'ไม่สามารถโหลดแอปพลิเคชันนี้ได้';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'ลองอีกครั้งหรือกลับไปที่รายการแอปพลิเคชัน';

  @override
  String get applicationsId => 'ID แอปพลิเคชัน';

  @override
  String get applicationsCopyId => 'คัดลอก ID';

  @override
  String get applicationsSecretsTitle => 'รหัสลับและโทเค็น';

  @override
  String get applicationsSecretsDescription =>
      'เก็บข้อมูลนี้ไว้ให้ปลอดภัย การสร้างใหม่จะทำให้การเชื่อมต่อที่มีอยู่ใช้งานไม่ได้';

  @override
  String get applicationsClientSecret => 'รหัสลับไคลเอนต์';

  @override
  String get applicationsBotToken => 'โทเค็นบอท';

  @override
  String get applicationsRegenerate => 'สร้างใหม่';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'สร้าง Client Secret ใหม่หรือไม่';

  @override
  String get applicationsRegenerateBotTokenTitle => 'สร้างโทเค็นบอทใหม่หรือไม่';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'การสร้างใหม่จะทำให้ Client Secret ปัจจุบันใช้งานไม่ได้ โปรดอัปเดตโค้ดที่ใช้ค่าเดิม';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'การสร้างใหม่จะทำให้โทเค็นปัจจุบันใช้ไม่ได้ โปรดอัปเดตโค้ดที่ใช้ค่าเดิม';

  @override
  String get applicationsClientSecretRegenerated =>
      'สร้าง Client secret ใหม่แล้ว โปรดอัปเดตโค้ดที่ใช้ secret เก่า';

  @override
  String get applicationsBotTokenRegenerated =>
      'สร้างโทเค็นบอทใหม่แล้ว โปรดอัปเดตโค้ดที่ใช้โทเค็นเก่า';

  @override
  String get applicationsRegenerateFailed => 'สร้างข้อมูลลับใหม่ไม่ได้';

  @override
  String get applicationsInfoTitle => 'ข้อมูลแอปพลิเคชัน';

  @override
  String get applicationsInfoDescription =>
      'การตั้งค่าพื้นฐานและ URI เปลี่ยนเส้นทางที่อนุญาต';

  @override
  String get applicationsPublicBot => 'บอทสาธารณะ';

  @override
  String get applicationsPublicBotDescription =>
      'อนุญาตให้ทุกคนเชิญบอทนี้เข้าสู่คอมมูนิตี้ของตนเองได้';

  @override
  String get applicationsRequireCodeGrant => 'ต้องใช้ OAuth2 code grant';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'ต้องใช้ URI การเปลี่ยนเส้นทางและรหัสการอนุญาตเมื่อเชิญบอทนี้';

  @override
  String get applicationsRedirectUris => 'URI สำหรับเปลี่ยนเส้นทาง';

  @override
  String get applicationsAddRedirect => 'เพิ่มการเปลี่ยนเส้นทาง';

  @override
  String get applicationsDeleteRedirect => 'ลบ URI การเปลี่ยนเส้นทาง';

  @override
  String get applicationsBotProfileTitle => 'โปรไฟล์บอท';

  @override
  String get applicationsBotProfileDescription =>
      'รูปโปรไฟล์, แท็ก และรายละเอียดโปรไฟล์ที่สมบูรณ์สำหรับบอทของคุณ';

  @override
  String get applicationsBotAvatar => 'รูปโปรไฟล์บอท';

  @override
  String get applicationsUsernameRequired => 'ต้องระบุชื่อผู้ใช้';

  @override
  String get applicationsUsernameTooLong =>
      'ชื่อผู้ใช้ต้องมีความยาวไม่เกิน 32 ตัวอักษร';

  @override
  String get applicationsUsernameInvalid =>
      'ชื่อผู้ใช้ต้องประกอบด้วยตัวอักษร ตัวเลข และขีดล่างเท่านั้น';

  @override
  String get applicationsBotUsername => 'ชื่อผู้ใช้บอท';

  @override
  String get applicationsDiscriminator => 'ตัวจำแนก';

  @override
  String get applicationsBotBio => 'เกี่ยวกับบอท';

  @override
  String get applicationsBotBioHint => 'บอทตัวช่วยที่ทำสิ่งน่าทึ่งได้!';

  @override
  String get applicationsNoBotBanner => 'ไม่มีแบนเนอร์บอท';

  @override
  String get applicationsFriendlyBot => 'บอทเป็นกันเอง';

  @override
  String get applicationsFriendlyBotDescription =>
      'อนุญาตให้ผู้ใช้ส่งคำขอเป็นเพื่อนไปยังบอทนี้เพื่อรอการอนุมัติด้วยตนเอง';

  @override
  String get applicationsManualFriendApproval => 'ต้องอนุมัติเพื่อนด้วยตนเอง';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'คำขอเป็นเพื่อนที่ส่งถึงบอทนี้ต้องได้รับการอนุมัติด้วยตนเอง';

  @override
  String get applicationsOauthBuilderTitle =>
      'เครื่องมือสร้าง URL สำหรับ OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'สร้าง URL การอนุญาตด้วยขอบเขตและสิทธิ์';

  @override
  String get applicationsScopes => 'ขอบเขตการเข้าถึง';

  @override
  String get applicationsRedirectUri => 'URI สำหรับเปลี่ยนเส้นทาง';

  @override
  String get applicationsSelectRedirectUri => 'เลือก URI การเปลี่ยนเส้นทาง';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'ต้องระบุ URI สำหรับเปลี่ยนเส้นทาง เนื่องจากบอทนี้ต้องใช้ OAuth2 code grant';

  @override
  String get applicationsRedirectRequiredScopes =>
      'ต้องระบุ URI สำหรับเปลี่ยนเส้นทาง เมื่อขอบเขต bot ไม่ใช่ขอบเขตเดียวที่ใช้';

  @override
  String get applicationsBotPermissions => 'สิทธิ์ของบอท';

  @override
  String get applicationsAuthorizeUrl => 'URL การอนุญาต';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'เลือกขอบเขต (และ URI การเปลี่ยนเส้นทาง หากจำเป็น)';

  @override
  String get applicationsCopyAuthorizeUrl => 'คัดลอก URL การอนุญาต';

  @override
  String get applicationsCopiedUrl => 'คัดลอก URL ไปยังคลิปบอร์ดแล้ว';

  @override
  String get applicationsDangerTitle => 'พื้นที่อันตราย';

  @override
  String get applicationsDangerSubtitle =>
      'การดำเนินการนี้ไม่สามารถเลิกทำได้ การลบแอปพลิเคชันจะลบบอทของแอปพลิเคชันนั้นด้วย';

  @override
  String get applicationsDangerHelper =>
      'เมื่อลบแล้ว แอปพลิเคชันและข้อมูลรับรองจะถูกนำออกอย่างถาวร';

  @override
  String get applicationsDelete => 'ลบแอปพลิเคชัน';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $name การดำเนินการนี้ไม่สามารถเลิกทำได้ ข้อมูลที่เกี่ยวข้องทั้งหมด รวมถึงผู้ใช้บอทจะถูกลบอย่างถาวร';
  }

  @override
  String get applicationsDeleteFailed => 'ไม่สามารถลบแอปพลิเคชันได้';

  @override
  String get applicationsUpdated => 'อัปเดตแอปพลิเคชันแล้ว';

  @override
  String get applicationsNoChanges => 'ไม่มีการเปลี่ยนแปลงที่ต้องบันทึก';

  @override
  String get applicationsSearchBots => 'แอปพลิเคชันและบอท';

  @override
  String get applicationsSearchBotsDescription =>
      'สร้างและจัดการแอปพลิเคชันและบอทสำหรับบัญชีของคุณ';

  @override
  String get applicationsSearchInfoDescription =>
      'แก้ไขข้อมูลพื้นฐานแอปและ URI การเปลี่ยนเส้นทาง';

  @override
  String get applicationsSearchBotProfileDescription =>
      'แก้ไขรูปโปรไฟล์บอท แท็ก ประวัติ แบนเนอร์ และลักษณะการทำงานของคำขอเป็นเพื่อน';

  @override
  String get applicationsSearchOauthDescription =>
      'สร้าง URL การอนุญาตพร้อมขอบเขต การเปลี่ยนเส้นทาง และสิทธิ์ของบอท';

  @override
  String get applicationsSearchSecretsDescription =>
      'ดูและสร้าง client secret และโทเค็นบอทใหม่';

  @override
  String get applicationsSearchBotsKeyword => 'บอท';

  @override
  String get applicationsSearchDocumentation => 'เอกสารประกอบ';

  @override
  String get blockedUsersTitle => 'ผู้ใช้ที่ถูกบล็อก';

  @override
  String get blockedUsersDescription =>
      'ผู้ใช้ที่ถูกบล็อกจะไม่สามารถส่งคำขอเป็นเพื่อนหรือส่งข้อความถึงคุณโดยตรงได้';

  @override
  String get blockedUsersEmptyTitle => 'ไม่มีผู้ใช้ที่ถูกบล็อก';

  @override
  String get blockedUsersEmptyDescription => 'คุณยังไม่ได้บล็อกใครเลย';

  @override
  String get blockedUsersLoadError => 'ไม่สามารถโหลดผู้ใช้ที่ถูกบล็อกได้';

  @override
  String get blockedUsersUnblock => 'เลิกบล็อก';

  @override
  String get blockedUsersUnblockTitle => 'เลิกบล็อกผู้ใช้';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการเลิกบล็อก $username?';
  }

  @override
  String get blockedUsersCopyTag => 'คัดลอกชื่อผู้ใช้';

  @override
  String get blockedUsersCopyId => 'คัดลอก ID ผู้ใช้';

  @override
  String get userProfileLoadError => 'ไม่สามารถโหลดโปรไฟล์ได้';

  @override
  String get userProfileLoading => 'กำลังโหลดโปรไฟล์';

  @override
  String get userProfileRetry => 'ลองอีกครั้ง';

  @override
  String get userProfileMessage => 'ข้อความ';

  @override
  String get userProfileVoiceCall => 'โทรด้วยเสียง';

  @override
  String get userProfileVideoCall => 'โทรวิดีโอ';

  @override
  String get userProfileEditProfile => 'แก้ไขโปรไฟล์';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'ทีมงาน $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'ทีมชุมชน $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'พาร์ทเนอร์ $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'นักล่าบั๊ก $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'สมาชิก $premiumProductFullName ตั้งแต่ $date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return '$productName Visionary';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return '$productName Visionary ตั้งแต่ $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionary ID #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'เพื่อนร่วมกัน ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'คอมมูนิตี้ร่วมกัน ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'เพื่อนร่วมกัน';

  @override
  String get userProfileMutualCommunitiesTitle => 'คอมมูนิตี้ร่วมกัน';

  @override
  String get userProfileNoMutualFriends => 'ไม่พบเพื่อนร่วมกัน';

  @override
  String get userProfileNoMutualCommunities => 'ไม่พบคอมมูนิตี้ร่วมกัน';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'ชื่อเล่น: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'เปิดข้อความส่วนตัว';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'คุณบล็อก $username คุณจะไม่สามารถส่งข้อความได้จนกว่าจะเลิกบล็อก';
  }

  @override
  String get blockedUserComposerBarrierAction => 'เลิกบล็อก';

  @override
  String get userProfileOpenDm => 'เปิดข้อความส่วนตัว';

  @override
  String get userProfileNoteTitle => 'โน้ต';

  @override
  String get userProfileNoteVisibility => '(คุณเท่านั้นที่เห็น)';

  @override
  String get userProfileNoteSave => 'บันทึก';

  @override
  String get userProfileNoteDelete => 'ลบ';

  @override
  String get userProfileMemberSince => 'สมาชิกตั้งแต่';

  @override
  String get userProfileAboutMe => 'เกี่ยวกับฉัน';

  @override
  String get userProfileRoles => 'บทบาท';

  @override
  String get memberRoleAdd => 'เพิ่มบทบาท';

  @override
  String memberRoleRemove(String roleName) {
    return 'ลบบทบาท $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'ผู้ใช้รายนี้ไม่มีบทบาทในคอมมูนิตี้นี้';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'ยังไม่มีบทบาท เพิ่มบทบาทได้ที่ $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'ไม่มีบทบาทให้เลือก';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'ขณะนี้ยังไม่มีบทบาทให้กำหนดในชุมชนนี้ แต่คุณสามารถสร้างบทบาทใหม่ได้ที่ $rolesSettingsPath';
  }

  @override
  String get guildSettingsTitle => 'การตั้งค่าคอมมูนิตี้';

  @override
  String get guildSettingsRolesTab => 'บทบาท';

  @override
  String get memberRolesConfirmOk => 'ตกลง';

  @override
  String get userProfileLocalTime => 'เวลาท้องถิ่น';

  @override
  String get profileLocalTimeSettingsTitle => 'เวลาท้องถิ่นในโปรไฟล์';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'ตั้งค่าเขตเวลาของคุณเพียงครั้งเดียว เพื่อให้ $productName อัปเดตค่าชดเชยเวลา UTC ของคุณได้เมื่อมีการเปลี่ยนแปลงช่วงเวลาฤดูร้อน ผู้ใช้รายอื่นจะเห็นเฉพาะค่าชดเชยเวลา UTC ของคุณเท่านั้น ไม่เห็นตัวระบุเขตเวลาที่แน่นอนของคุณ';
  }

  @override
  String get profileLocalTimeEditButton => 'แก้ไขเวลาท้องถิ่นในโปรไฟล์';

  @override
  String get profileLocalTimeTimezoneLabel => 'เขตเวลา';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'เลือกเขตเวลาที่ $productName ใช้ในการคำนวณค่าชดเชยเวลาสากล (UTC) สำหรับเวลาในโปรไฟล์ของคุณ';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'ค้นหาเขตเวลา';

  @override
  String get profileLocalTimeNotSet => 'ไม่ได้ตั้งค่า';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'ผู้ใช้อื่น ๆ จะเห็นเฉพาะค่าออฟเซ็ต UTC ปัจจุบันของคุณเมื่อคุณเลือกแชร์เวลาท้องถิ่นในโปรไฟล์ พวกเขาจะไม่เห็นตัวระบุเขตเวลาที่แน่นอน เช่น $timezoneIdentifierExample $productName จัดเก็บตัวระบุนั้นไว้เพียงเพื่อให้ค่าออฟเซ็ตอัปเดตโดยอัตโนมัติเมื่อมีการเปลี่ยนเวลาออมแสง';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'ทุกคน';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'อนุญาตให้ทุกคนที่ดูโปรไฟล์แบบเต็มของคุณได้ เห็นเวลาท้องถิ่นของคุณ';

  @override
  String get profileLocalTimePrivacyFriends => 'เพื่อน';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'อนุญาตให้เพื่อนเห็นเวลาท้องถิ่นของคุณ';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'สมาชิกคอมมูนิตี้';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'อนุญาตให้สมาชิกจากคอมมูนิตี้ที่คุณอยู่เห็นเวลาท้องถิ่นของคุณ';

  @override
  String get userProfileSameTimeAsYou => 'เวลาเดียวกับคุณ';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'เร็วกว่าคุณ $duration';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'ช้ากว่าคุณ $duration';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ชั่วโมง',
      one: '$hours ชั่วโมง',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
      one: '$minutes นาที',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ชั่วโมง',
      one: '$hours ชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
      one: '$minutes นาที',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'คัดลอกชื่อผู้ใช้';

  @override
  String get userProfileCopyUserId => 'คัดลอก ID ผู้ใช้';

  @override
  String get userProfileViewMainProfile => 'ดูโปรไฟล์หลัก';

  @override
  String get userProfileViewCommunityProfile => 'ดูโปรไฟล์คอมมูนิตี้';

  @override
  String get userProfileBlockUser => 'บล็อกผู้ใช้';

  @override
  String get userProfileUnblockUser => 'เลิกบล็อกผู้ใช้';

  @override
  String get userProfileRemoveFriend => 'ลบเพื่อน';

  @override
  String get userProfileBlockConfirmTitle => 'บล็อกผู้ใช้';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการบล็อก $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'เลิกบล็อกผู้ใช้';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการเลิกบล็อก $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'ลบเพื่อน';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $username ออกจากรายชื่อเพื่อน?';
  }

  @override
  String get userProfileFailedSaveNote => 'ไม่สามารถบันทึกหมายเหตุได้';

  @override
  String get userProfileChangeNickname => 'เปลี่ยนชื่อเล่น';

  @override
  String get userProfileKick => 'เตะออก';

  @override
  String get userProfileBan => 'แบน';

  @override
  String get userProfileTimeout => 'พักการใช้งานชั่วคราว';

  @override
  String get userProfileRemoveTimeout => 'ยกเลิกการพักการใช้งานชั่วคราว';

  @override
  String get userProfileTransferOwnership => 'โอนความเป็นเจ้าของ';

  @override
  String get userProfileReportMessage => 'รายงานข้อความ';

  @override
  String get userProfileReportUserProfile => 'รายงานโปรไฟล์';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'เตะ $username ออก?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการเตะ $username ออก? พวกเขาสามารถเข้าร่วมใหม่ด้วยคำเชิญใหม่';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'ยกเลิกการระงับ?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'การยกเลิกการระงับจะทำให้ $username สามารถส่งข้อความ แสดงปฏิกิริยา และเข้าร่วมช่องเสียงได้อีกครั้ง';
  }

  @override
  String get userProfileTransferConfirmTitle => 'โอนความเป็นเจ้าของ?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'โอนความเป็นเจ้าของชุมชนนี้ให้กับ $username หรือไม่? การดำเนินการนี้ไม่สามารถย้อนกลับได้ และคุณจะสูญเสียสิทธิ์เจ้าของทั้งหมด';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'แบน $username';
  }

  @override
  String get userProfileBanDurationLabel => 'ระยะเวลาแบน';

  @override
  String get userProfileBanCustomSecondsLabel => 'ระยะเวลาที่กำหนดเอง (วินาที)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'ค่าใดก็ได้ตั้งแต่ $min ถึง $max วินาที';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'ลบประวัติข้อความ';

  @override
  String get userProfileBanDeleteNone => 'ไม่ลบข้อความใดๆ';

  @override
  String get userProfileBanDelete24h => '24 ชั่วโมงที่ผ่านมา';

  @override
  String get userProfileBanDelete7d => '7 วันที่ผ่านมา';

  @override
  String get userProfileBanReasonLabel => 'เหตุผล (ไม่บังคับ)';

  @override
  String get userProfileBanReasonHint => 'ระบุเหตุผลในการแบน';

  @override
  String get userProfileBanSubmit => 'แบนสมาชิก';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'ระงับ $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'ระยะเวลาพักการใช้งาน';

  @override
  String get userProfileTimeoutSubmit => 'ระงับสมาชิก';

  @override
  String get userProfileNicknameLabel => 'ชื่อเล่น';

  @override
  String get userProfileNicknameHint => 'ระบุชื่อเล่น';

  @override
  String get userProfileNicknameSave => 'บันทึก';

  @override
  String userProfileKickSuccess(String username) {
    return 'ไล่ $username ออกแล้ว';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'แบน $username แล้ว';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'ระงับ $username แล้ว';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'ยกเลิกการระงับสำหรับ $username แล้ว';
  }

  @override
  String get userProfileNicknameSuccess => 'เปลี่ยนชื่อเล่นแล้ว';

  @override
  String get userProfileTransferSuccess => 'โอนสิทธิ์การเป็นเจ้าของแล้ว';

  @override
  String get durationPermanent => 'ถาวร';

  @override
  String get duration60Seconds => '60 วินาที';

  @override
  String get duration5Minutes => '5 นาที';

  @override
  String get duration10Minutes => '10 นาที';

  @override
  String get duration1Hour => '1 ชั่วโมง';

  @override
  String get duration12Hours => '12 ชั่วโมง';

  @override
  String get duration1Day => '1 วัน';

  @override
  String get duration3Days => '3 วัน';

  @override
  String get duration5Days => '5 วัน';

  @override
  String get duration1Week => '1 สัปดาห์';

  @override
  String get duration2Weeks => '2 สัปดาห์';

  @override
  String get duration1Month => '1 เดือน';

  @override
  String get durationCustom => 'กำหนดเอง…';

  @override
  String typingIndicatorOne(String name) {
    return '$name กำลังพิมพ์...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 และ $name2 กำลังพิมพ์...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 และ $name3 กำลังพิมพ์...';
  }

  @override
  String get typingIndicatorMultiple => 'หลายคนกำลังพิมพ์...';

  @override
  String get typingIndicatorHandful => 'นักพิมพ์ดีดกำลังรวมตัวกัน...';

  @override
  String get typingIndicatorSymphony => 'เสียงแป้นพิมพ์กำลังบรรเลง...';

  @override
  String get typingIndicatorFiesta =>
      'กำลังมีงานเลี้ยงพิมพ์ดีดเต็มรูปแบบที่นี่';

  @override
  String get typingIndicatorApocalypse => 'โอ้โห นี่มันสงครามการพิมพ์!';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'ดีใจที่คุณมาอยู่ตรงนี้นะ $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'ยินดีต้อนรับ $username! ทำตัวตามสบายได้เลยนะ';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'สวัสดี $username! ยินดีต้อนรับนะ';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'สวัสดี $username! เข้ามาร่วมได้เลยเมื่อพร้อมนะ';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'สวัสดี $username ยินดีที่ได้พบคุณที่นี่!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'สวัสดี $username! ขอให้สนุกกับการอยู่ที่นี่นะ';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'สวัสดี $username ยินดีต้อนรับ!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'ดีใจที่คุณมานะ $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'เชิญเข้ามาเลย $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'ยินดีต้อนรับ $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'ยินดีต้อนรับ $username! เราดีใจที่คุณมาอยู่กับเรา';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'ยินดีต้อนรับ $username! ขอให้สนุกกับการใช้งานนะ';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'ยินดีต้อนรับ $username! การสนทนาครั้งต่อไปของคุณเริ่มต้นที่นี่';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'ยินดีต้อนรับ $username พวกเราดีใจที่มีคุณอยู่ที่นี่';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'ดีใจที่ได้เจอคุณ $username! ยินดีต้อนรับ';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'คุณมาแล้ว $username! ดีใจที่มีคุณอยู่ด้วยนะ';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'คุณมาถึงแล้ว $username! มาเริ่มกันเลย';
  }

  @override
  String get relativeTimeShortNow => 'ตอนนี้';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countนาที',
      one: '$countนาที',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countชม.',
      one: '$countชม.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countวัน',
      one: '$countวัน',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countด.',
      one: '$countด.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countปี',
      one: '$countปี',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'อุปกรณ์ของฉัน';

  @override
  String get linkedDevicesDescription =>
      'ดูอุปกรณ์ทั้งหมดที่เข้าสู่ระบบบัญชีของคุณอยู่ขณะนี้ เพิกถอนเซสชันที่คุณไม่คุ้นเคย';

  @override
  String get linkedDevicesCurrentDevice => 'อุปกรณ์ปัจจุบัน';

  @override
  String get linkedDevicesOtherDevices => 'อุปกรณ์อื่น';

  @override
  String get linkedDevicesEnterSelection => 'เข้าสู่โหมดเลือก';

  @override
  String get linkedDevicesExitSelection => 'ออกจากโหมดเลือก';

  @override
  String get linkedDevicesSelectAll => 'เลือกทั้งหมด';

  @override
  String get linkedDevicesClearSelection => 'ล้างการเลือก';

  @override
  String get linkedDevicesRevokeTooltip => 'ยกเลิกอุปกรณ์';

  @override
  String get linkedDevicesSignOutAll => 'ออกจากระบบอุปกรณ์อื่นทั้งหมด';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ออกจากระบบ $count อุปกรณ์',
      one: 'ออกจากระบบ $count อุปกรณ์',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ออกจากระบบ $count อุปกรณ์',
      one: 'ออกจากระบบ $count อุปกรณ์',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'ออกจากระบบอุปกรณ์อื่นทั้งหมด';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'การดำเนินการนี้จะออกจากระบบอุปกรณ์ที่เลือกจากบัญชีของคุณ คุณจะต้องเข้าสู่ระบบอีกครั้งบนอุปกรณ์เหล่านั้น',
      one:
          'การดำเนินการนี้จะออกจากระบบอุปกรณ์ที่เลือกจากบัญชีของคุณ คุณจะต้องเข้าสู่ระบบอีกครั้งบนอุปกรณ์นั้น',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'การดำเนินการนี้จะออกจากระบบอุปกรณ์ที่เลือกจากบัญชีของคุณ คุณจะต้องเข้าสู่ระบบอีกครั้งบนอุปกรณ์เหล่านั้น';

  @override
  String get linkedDevicesSignOutConfirm => 'ดำเนินการต่อ';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'คุณจะต้องเข้าสู่ระบบอีกครั้งบนอุปกรณ์ที่ออกจากระบบทั้งหมด';

  @override
  String get linkedDevicesLoadErrorTitle => 'ข้อผิดพลาดเครือข่าย';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'เรากำลังประสบปัญหาในการเชื่อมต่อกับกาลอวกาศ โปรดตรวจสอบการเชื่อมต่อของคุณและลองอีกครั้ง';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เพิกถอนอุปกรณ์แล้ว',
      one: 'เพิกถอนอุปกรณ์แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'ไม่สามารถออกจากระบบได้ ลองอีกครั้ง';

  @override
  String get linkedDevicesUnknownOs => 'ระบบปฏิบัติการไม่รู้จัก';

  @override
  String get linkedDevicesUnknownPlatform => 'แพลตฟอร์มไม่รู้จัก';

  @override
  String get linkedDevicesViewDetails => 'ดูรายละเอียด';

  @override
  String get linkedDevicesDetailsTitle => 'รายละเอียดอุปกรณ์';

  @override
  String get linkedDevicesDetailsDevice => 'อุปกรณ์';

  @override
  String get linkedDevicesDetailsClient => 'ไคลเอ็นต์';

  @override
  String get linkedDevicesDetailsLocation => 'ตำแหน่งที่ตั้ง';

  @override
  String get linkedDevicesDetailsIp => 'ที่อยู่ IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'ใช้งานล่าสุด';

  @override
  String get linkedDevicesCurrentSession => 'เซสชันปัจจุบัน';

  @override
  String get linkedDevicesUnknown => 'ไม่ทราบ';

  @override
  String slowmodeLabel(String duration) {
    return '$duration โหมดหน่วงเวลา';
  }

  @override
  String get slowmodeTooltipActive =>
      'คุณอยู่ในโหมดหน่วงเวลา โปรดรอสักครู่ก่อนส่งข้อความอื่น';

  @override
  String get slowmodeTooltipImmune =>
      'เปิดใช้งานโหมดหน่วงเวลาแล้ว แต่คุณได้รับการยกเว้น';

  @override
  String get slowmodeStatusEnabled => 'โหมดจำกัดเวลาเปิดอยู่';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'โหมดจำกัดเวลาทำงานอยู่ ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'โหมดจำกัดเวลาถูกตั้งเป็น $durationLabel แต่คุณไม่ถูกจำกัด';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'โหมดจำกัดเวลาถูกตั้งเป็น $durationLabel รอก่อนส่งข้อความถัดไป';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'โหมดจำกัดเวลาถูกตั้งเป็น $durationLabel สำหรับช่องนี้';
  }

  @override
  String get channelNoSendPermissionHint =>
      'คุณไม่สามารถส่งข้อความในช่องนี้ได้';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'ประกาศจากทีมงาน $productName คุณไม่สามารถตอบกลับที่นี่ได้';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'การส่งข้อความในคอมมูนิตี้นี้ถูกหยุดชั่วคราว';

  @override
  String get channelComposerBarrierTimedOut =>
      'คุณถูกพักการใช้งานชั่วคราว การส่งข้อความ รีแอ็กชัน และเสียงจะถูกระงับจนกว่าการพักการใช้งานจะสิ้นสุดลง';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'คุณต้องยืนยันบัญชีก่อนจึงจะส่งข้อความในคอมมูนิตี้นี้ได้';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'คุณต้องยืนยันอีเมลเพื่อส่งข้อความในคอมมูนิตี้นี้';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'บัญชีของคุณใหม่เกินไปที่จะส่งข้อความในคอมมูนิตี้นี้';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'คุณยังเป็นสมาชิกคอมมูนิตี้นี้ไม่นานพอที่จะส่งข้อความได้';

  @override
  String get channelComposerBarrierVerifyEmail => 'ยืนยันอีเมล';

  @override
  String get accountLimitedNotice =>
      'ขณะนี้การส่งข้อความในบัญชีของคุณหยุดชั่วคราว โปรดดูอีเมลของคุณ แล้วทำขั้นตอนง่าย ๆ เพียงขั้นตอนเดียวเพื่อใช้งานต่อ';

  @override
  String get messagingPausedTextDidNotGoThrough => 'SMS ของฉันส่งไม่ถึง';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'ส่งอีเมลไปที่ $supportEmail แล้วเจ้าหน้าที่จะตรวจสอบบัญชีของคุณ คุณยังตอบกลับอีเมลที่เราส่งให้คุณได้ด้วย';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'ประเทศที่คุณอยู่';

  @override
  String get messagingPausedHelpCopyDetails => 'คัดลอกรายละเอียด';

  @override
  String get messagingPausedHelpEmailSupport => 'ส่งอีเมลถึงฝ่ายสนับสนุน';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID บัญชี: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'ชื่อผู้ใช้: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'สร้างบัญชีเมื่อ: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'ประเทศ: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'ไฟล์เหล่านั้นมีขนาดใหญ่เกินกว่าจะส่งพร้อมกันได้';

  @override
  String get chatAttachmentDropToUpload => 'วางไฟล์เพื่ออัปโหลด';

  @override
  String get chatAttachmentDropToSend => 'วางไฟล์เพื่อส่งทันที';

  @override
  String get voiceMessageTitle => 'ข้อความเสียง';

  @override
  String get voiceMessageHoldHint =>
      'กดค้างเพื่อบันทึก ลากไปที่ถังขยะเพื่อลบ เลื่อนขึ้นเพื่อล็อค หรือปล่อยเพื่อส่ง';

  @override
  String get voiceMessageDiscard => 'ทิ้งข้อความเสียง';

  @override
  String get voiceMessageSend => 'ส่งข้อความเสียง';

  @override
  String get voiceMessageMicPermissionDenied =>
      'ไม่สามารถเริ่มบันทึกได้ โปรดอนุญาตการเข้าถึงไมโครโฟน';

  @override
  String get voiceMessageMicInUse => 'ออกจากสายสนทนาเพื่อบันทึกข้อความเสียง';

  @override
  String get voiceMessageRecordingFailed => 'บันทึกเสียงไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get voiceMessageSendFailed => 'ส่งข้อความเสียงไม่ได้ ลองอีกครั้ง';

  @override
  String get voiceMessagePlay => 'เล่น';

  @override
  String get voiceMessagePause => 'หยุดชั่วคราว';

  @override
  String get voiceMessageSeekForward => 'กรอไปข้างหน้า';

  @override
  String get voiceMessageSeekBackward => 'กรอเสียงไปข้างหลัง';

  @override
  String get chatAttachmentEditTitle => 'แก้ไขไฟล์แนบ';

  @override
  String get chatAttachmentFilenameLabel => 'ชื่อไฟล์';

  @override
  String get chatAttachmentDescriptionLabel => 'คำอธิบาย';

  @override
  String get chatAttachmentDescriptionHint => 'ข้อความทางเลือก (ไม่บังคับ)';

  @override
  String get chatAttachmentSpoilerLabel => 'ทำเป็นสปอยล์';

  @override
  String get chatAttachmentRemove => 'ลบไฟล์แนบ';

  @override
  String get chatAttachmentDownload => 'ดาวน์โหลด';

  @override
  String get chatAttachmentDownloadedToast => 'บันทึกไปยังรูปภาพแล้ว';

  @override
  String get chatAttachmentDownloadFailedToast => 'ดาวน์โหลดไฟล์แนบไม่สำเร็จ';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName ต้องเข้าถึงคลังรูปภาพของคุณเพื่อบันทึกไฟล์แนบนี้';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'ไฟล์แนบหมดอายุแล้ว';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ขยาย ($count บรรทัด)',
      one: 'ขยาย ($count บรรทัด)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ยุบ ($count บรรทัด)',
      one: 'ยุบ ($count บรรทัด)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ขยาย ($count แถว)',
      one: 'ขยาย ($count แถว)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ยุบ ($count แถว)',
      one: 'ยุบ ($count แถว)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (เหลืออีก $count บรรทัด)',
      one: '... (เหลืออีก $count บรรทัด)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (เหลืออีก $count แถว)',
      one: '... (เหลืออีก $count แถว)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'ดูทั้งไฟล์';

  @override
  String get chatTextualPreviewChangeLanguage => 'เปลี่ยนภาษา';

  @override
  String get chatTextualPreviewSearchLanguage => 'ค้นหาภาษา…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'การเน้นไวยากรณ์';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'ไม่พบผลลัพธ์';

  @override
  String get chatTextualPreviewMoreOptions => 'ตัวเลือกเพิ่มเติม';

  @override
  String get chatTextualPreviewWrapText => 'ตัดข้อความขึ้นบรรทัดใหม่';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'ไฟล์ใหญ่เกินไปสำหรับการแสดงตัวอย่างแบบอินไลน์ (จำกัด $previewLimitKb KB)';
  }

  @override
  String get chatTextualPreviewLoadError => 'ไม่สามารถโหลดตัวอย่างได้';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'ข้อความธรรมดา';

  @override
  String get chatTextualPreviewCopy => 'คัดลอก';

  @override
  String get chatAttachmentSourceGallery => 'คลังภาพ';

  @override
  String get chatAttachmentSourceCamera => 'กล้อง';

  @override
  String get chatAttachmentSourceBrowse => 'เรียกดูไฟล์';

  @override
  String get chatAttachmentSpoiler => 'สปอยล์';

  @override
  String get chatMediaSpoilerOverlayLabel => 'สปอยล์';

  @override
  String get chatMediaSpoilerRevealLabel => 'เปิดสปอยล์';

  @override
  String get matureMediaRevealButton => 'แสดง';

  @override
  String get matureMediaRevealLabel => 'แสดงสื่อที่ละเอียดอ่อน';

  @override
  String get matureMediaAppLockedLabel =>
      'สื่อที่ละเอียดอ่อนถูกซ่อนบน iPhone และ iPad';

  @override
  String get matureMediaMinorLockedLabel =>
      'สื่อที่ละเอียดอ่อนถูกซ่อนสำหรับบัญชีของคุณ';

  @override
  String get matureContentTitle => 'เนื้อหาสำหรับผู้ใหญ่';

  @override
  String get matureCommunityTitle => 'คอมมูนิตี้สำหรับผู้ใหญ่';

  @override
  String get matureCategoryTitle => 'หมวดหมู่สำหรับผู้ใหญ่';

  @override
  String get matureChannelTitle => 'ช่องสำหรับผู้ใหญ่';

  @override
  String get communityContentWarningTitle => 'คำเตือนเนื้อหาของคอมมูนิตี้';

  @override
  String get categoryContentWarningTitle => 'คำเตือนเนื้อหาหมวดหมู่';

  @override
  String get channelContentWarningTitle => 'คำเตือนเนื้อหาช่อง';

  @override
  String get defaultContentWarningBody => 'มีเนื้อหาที่ละเอียดอ่อน';

  @override
  String get matureCommunityBody =>
      'คอมมูนิตี้นี้มีเนื้อหาสำหรับผู้ใหญ่ และอาจมีเนื้อหาที่ไม่เหมาะสมสำหรับผู้ใช้บางราย';

  @override
  String get matureCategoryBody =>
      'หมวดหมู่นี้มีเนื้อหาสำหรับผู้ใหญ่ และอาจมีเนื้อหาที่ไม่เหมาะสมสำหรับผู้ใช้บางราย';

  @override
  String get matureChannelBody =>
      'ช่องนี้มีเนื้อหาสำหรับผู้ใหญ่ และอาจมีเนื้อหาที่ไม่เหมาะสมสำหรับผู้ใช้บางราย';

  @override
  String get matureVoiceChannelBody =>
      'ช่องเสียงนี้ถูกระบุว่ามีเนื้อหาสำหรับผู้ใหญ่ และอาจมีเนื้อหาที่ไม่เหมาะสมสำหรับผู้ใช้บางราย';

  @override
  String get matureLinkChannelBody =>
      'ช่องลิงก์นี้มีเนื้อหาสำหรับผู้ใหญ่ และอาจเปิดเนื้อหาที่ไม่เหมาะสมสำหรับผู้ใช้บางราย';

  @override
  String get matureCommunityUnavailableBody =>
      'คอมมูนิตี้สำหรับผู้ใหญ่นี้ไม่พร้อมใช้งานสำหรับบัญชีของคุณ';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'หมวดหมู่สำหรับผู้ใหญ่นี้ไม่พร้อมใช้งานสำหรับบัญชีของคุณ';

  @override
  String get matureChannelUnavailableBody =>
      'ช่องสำหรับผู้ใหญ่ช่องนี้ไม่พร้อมใช้งานสำหรับบัญชีของคุณ';

  @override
  String get matureContentAppLockedBody =>
      'เนื้อหา 18+ ปิดอยู่บน iPhone และ iPad หากต้องการดูคอมมูนิตี้และช่องที่ระบุว่าเป็น 18+ ที่นี่ ให้เปิด Fluxer บนเว็บหรือบนเดสก์ท็อป ไปที่ \"ความเป็นส่วนตัว\" ในการตั้งค่า แล้วเปิด \"อนุญาตเนื้อหา 18+ บน iPhone และ iPad\"';

  @override
  String get matureContentRegionLockedBody =>
      'เนื่องจากกฎหมายเกี่ยวกับเนื้อหาสำหรับผู้ใหญ่ในพื้นที่ของคุณ เนื้อหาสำหรับผู้ใหญ่จึงไม่พร้อมใช้งานจากที่นี่';

  @override
  String get matureMessageHiddenPreview => 'ข้อความในช่อง 18+';

  @override
  String get ageRangeUnderMinimumTitle => 'Fluxer ไม่พร้อมใช้งานสำหรับบัญชีนี้';

  @override
  String get ageRangeUnderMinimumBody =>
      'ช่วงอายุที่ Apple Account ของคุณแชร์ไว้ต่ำกว่า 13 ปี Fluxer มีไว้สำหรับผู้ที่มีอายุ 13 ปีขึ้นไปเท่านั้น';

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
  String get matureContentProceedButton => 'ดำเนินการต่อ';

  @override
  String get matureContentUnderstandButton => 'ฉันเข้าใจ';

  @override
  String get matureContentOpenLinkButton => 'เปิดลิงก์';

  @override
  String get sensitiveContentFriendDmLabel => 'ข้อความส่วนตัวจากเพื่อน';

  @override
  String get sensitiveContentNonFriendDmLabel => 'ข้อความส่วนตัวจากผู้อื่น';

  @override
  String get sensitiveContentGuildLabel => 'ข้อความในช่องคอมมูนิตี้';

  @override
  String get sensitiveContentFilterShow => 'แสดง';

  @override
  String get sensitiveContentFilterBlur => 'เบลอ';

  @override
  String get sensitiveContentFilterBlock => 'บล็อก';

  @override
  String get sensitiveContentResetButton => 'รีเซ็ต';

  @override
  String get sensitiveContentSaveButton => 'บันทึก';

  @override
  String get sensitiveContentAppLockedHint =>
      'หากต้องการเลือก \"แสดง\" ที่นี่ ให้เปิด Fluxer บนเว็บหรือบนเดสก์ท็อป ไปที่ \"ความเป็นส่วนตัว\" ในการตั้งค่า แล้วเปิด \"อนุญาตเนื้อหา 18+ บน iPhone และ iPad\"';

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
      other: '$count ไฟล์',
      one: 'ไฟล์ $count ไฟล์',
    );
    return 'กำลังอัปโหลด $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'หมดอายุวันที่ $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'หมดอายุระหว่างวันที่ $start ถึง $end';
  }

  @override
  String get connectionsTitle => 'การเชื่อมต่อ';

  @override
  String connectionsDescription(String productName) {
    return 'เชื่อมโยงบัญชีและโดเมนภายนอกเข้ากับโปรไฟล์ $productName ของคุณ การเชื่อมต่อที่ยืนยันแล้วจะแสดงบนโปรไฟล์ของคุณเพื่อให้ผู้อื่นเห็น';
  }

  @override
  String get connectionsEmptyTitle => 'ยังไม่มีการเชื่อมต่อ';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'เชื่อมโยงบัญชี Bluesky ของคุณ หรือยืนยันความเป็นเจ้าของโดเมนเพื่อแสดงบนโปรไฟล์ของคุณ';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'ยืนยันความเป็นเจ้าของโดเมนเพื่อแสดงบนโปรไฟล์ของคุณ';

  @override
  String get connectionsAddBluesky => 'บลูสกาย';

  @override
  String get connectionsAddDomain => 'โดเมน';

  @override
  String get connectionsAddBlueskyAriaLabel => 'เพิ่มการเชื่อมต่อ Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'เพิ่มการเชื่อมต่อโดเมน';

  @override
  String get connectionEdit => 'แก้ไข';

  @override
  String get connectionRemove => 'ลบ';

  @override
  String get connectionVerifiedLabel => 'การเชื่อมต่อนี้ได้รับการยืนยันแล้ว';

  @override
  String get connectionUnverifiedLabel =>
      'การเชื่อมต่อนี้ยังไม่ได้รับการยืนยัน';

  @override
  String get connectionAddTitle => 'เพิ่มการเชื่อมต่อ';

  @override
  String get connectionTypeLabel => 'ประเภทการเชื่อมต่อ';

  @override
  String get connectionHandleLabel => 'ชื่อผู้ใช้';

  @override
  String get connectionDomainLabel => 'โดเมน';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'คุณมีการเชื่อมต่อนี้อยู่แล้ว';

  @override
  String get connectionConnectBluesky => 'เชื่อมต่อด้วย Bluesky';

  @override
  String get connectionContinue => 'ดำเนินการต่อ';

  @override
  String get connectionVerifyTitle => 'ยืนยันการเชื่อมต่อ';

  @override
  String get connectionVerifyInstructions =>
      'ใช้ระเบียนด้านล่างเพื่อพิสูจน์ความเป็นเจ้าของโดเมน';

  @override
  String get connectionDnsRecordTitle => 'ระเบียน DNS TXT';

  @override
  String get connectionDnsHostLabel => 'โฮสต์';

  @override
  String get connectionDnsValueLabel => 'ค่า';

  @override
  String get connectionCopyHost => 'คัดลอกโฮสต์';

  @override
  String get connectionCopyValue => 'คัดลอกค่า';

  @override
  String get connectionCopied => 'คัดลอกแล้ว!';

  @override
  String get connectionTokenFileTitle => 'วางไฟล์โทเค็นบนเว็บไซต์';

  @override
  String get connectionTokenFileDescription =>
      'ดาวน์โหลด **fluxer-verification** และวางไว้ในโฟลเดอร์ **.well-known** ของคุณ เพื่อให้เราสามารถตรวจสอบโดเมนได้';

  @override
  String get connectionTokenFileDownload => 'ดาวน์โหลด fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'ไฟล์มีโทเค็นการยืนยันที่เราจะดึงมาจาก **$dnsUrl**';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'บันทึก fluxer-verification';

  @override
  String get connectionVerifyButton => 'ยืนยัน';

  @override
  String get connectionBack => 'ย้อนกลับ';

  @override
  String get connectionEditTitle => 'แก้ไขการเชื่อมต่อ';

  @override
  String get connectionEditDescription =>
      'เลือกคนที่สามารถเห็นการเชื่อมต่อนี้ในโปรไฟล์ของคุณ';

  @override
  String get connectionVisibilityEveryone => 'ทุกคน';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'อนุญาตให้ทุกคนเห็นการเชื่อมต่อนี้ในโปรไฟล์ของคุณ';

  @override
  String get connectionVisibilityFriends => 'เพื่อน';

  @override
  String get connectionVisibilityFriendsDesc =>
      'อนุญาตให้เพื่อนเห็นการเชื่อมต่อนี้';

  @override
  String get connectionVisibilityCommunityMembers => 'สมาชิกคอมมูนิตี้';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'อนุญาตให้สมาชิกจากคอมมูนิตี้ที่คุณอยู่เห็นการเชื่อมต่อนี้';

  @override
  String get connectionRemoveTitle => 'ลบการเชื่อมต่อ';

  @override
  String get connectionRemoveDescription =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบการเชื่อมต่อนี? การดำเนินการนี้ไม่สามารถยกเลิกได้';

  @override
  String get connectionRemoveConfirm => 'ลบ';

  @override
  String get connectionsLoadError => 'ไม่สามารถโหลดข้อมูลการเชื่อมต่อได้';

  @override
  String get connectionsReorderError => 'ไม่สามารถอัปเดตลำดับได้';

  @override
  String get connectionInitiateFailed =>
      'ไม่สามารถเริ่มการยืนยันได้ โปรดลองอีกครั้ง';

  @override
  String get connectionVerifyFailed =>
      'ไม่สามารถยืนยันได้ โปรดตรวจสอบระเบียน DNS ของคุณและลองอีกครั้ง';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'ไม่สามารถเริ่มการอนุญาต Bluesky ได้';

  @override
  String get connectionUpdateFailed => 'ไม่สามารถอัปเดตการเชื่อมต่อได้';

  @override
  String get connectionRemoveFailed => 'ไม่สามารถลบการเชื่อมต่อได้';

  @override
  String get connectionTokenSavedToast => 'บันทึก fluxer-verification แล้ว';

  @override
  String get connectionTokenSaveFailedToast => 'ไม่สามารถบันทึกไฟล์ได้';

  @override
  String get connectionEnterHandle => 'ป้อนชื่อผู้ใช้ Bluesky';

  @override
  String get connectionEnterDomain => 'ป้อนโดเมน';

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
  String get lookAndFeelThemeSectionTitle => 'ธีม';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'เลือกระหว่างรูปลักษณ์ตามระบบ มืด ถ่าน หรือสว่าง';

  @override
  String get lookAndFeelHdrSectionTitle => 'ช่วงไดนามิกสูง';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'ควบคุมการแสดงภาพ HDR บนจอภาพที่รองรับ HDR';

  @override
  String get lookAndFeelHdrFullName => 'ช่วงไดนามิกเต็มรูปแบบ';

  @override
  String get lookAndFeelHdrFullDescription =>
      'แสดงภาพ HDR ด้วยความสว่างและช่วงสีเต็มรูปแบบ';

  @override
  String get lookAndFeelHdrStandardName => 'ช่วงสีมาตรฐาน';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'ปรับโทนภาพ HDR เป็นช่วงมาตรฐาน ลดความสว่างสูงสุด';

  @override
  String get lookAndFeelHdrDisplayModeLabel => 'โหมดการแสดงผลช่วงไดนามิกสูง';

  @override
  String get lookAndFeelThemeDark => 'ธีมมืด';

  @override
  String get lookAndFeelThemeDarkLegacy => 'ธีมมืด (เดิม)';

  @override
  String get lookAndFeelThemeCoal => 'ธีมถ่านหิน';

  @override
  String get lookAndFeelThemeLight => 'ธีมสว่าง';

  @override
  String get lookAndFeelThemeSystem => 'ธีมของระบบ';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'ซิงค์ธีมในอุปกรณ์ทั้งหมด';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'เมื่อเปิดใช้งาน การเปลี่ยนแปลงธีมจะซิงค์ไปยังอุปกรณ์ทั้งหมดของคุณ เมื่อปิดใช้งาน อุปกรณ์นี้จะใช้การตั้งค่าธีมของตัวเอง';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'ธีมระบบจะปิดใช้งานการซิงค์โดยอัตโนมัติเพื่อติดตามการตั้งค่าระบบของคุณบนอุปกรณ์นี้';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'ไม่สามารถซิงค์ธีมไปยังบัญชีของคุณได้ โปรดลองอีกครั้ง';

  @override
  String get lookAndFeelThemeColorsTitle => 'สีธีม';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'ปรับแต่งสีธีมแต่ละสีสำหรับอุปกรณ์นี้';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'กำลังแก้ไข $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle => 'ซิงค์กับ Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'ใช้สีจาก Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'เมื่อเปิดใช้งาน การเปลี่ยนสีจาก Theme Studio บนเดสก์ท็อปจะมีผลกับอุปกรณ์นี้ เมื่อปิดใช้งาน อุปกรณ์นี้จะใช้สีของตัวเอง';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'ส่งการเปลี่ยนสีไปยัง Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'เมื่อเปิดใช้งาน สีที่คุณเปลี่ยนที่นี่จะซิงค์ไปยัง Theme Studio บนอุปกรณ์อื่นของคุณ เมื่อปิดใช้งาน Theme Studio บนเดสก์ท็อปจะใช้สีของตัวเอง';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'การเปลี่ยนสีจาก Theme Studio บนเดสก์ท็อปจะไม่มีผลกับอุปกรณ์นี้';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'สีหลัก';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'หากคุณตั้งวอลเปเปอร์แชทไว้ คุณจะไม่เห็นสีนี้';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'รีเซ็ตสีทั้งหมดสำหรับ $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle => 'รีเซ็ตสีธีมใช่หรือไม่';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'การดำเนินการนี้จะลบสีที่คุณกำหนดเองสำหรับ $mode บนอุปกรณ์นี้';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'แบรนด์และปุ่ม';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'แชทและข้อความ';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'แถบด้านข้างและการนำทาง';

  @override
  String get lookAndFeelThemeColorsGroupText => 'ข้อความ';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'ส่วนหัว';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'สถานะ';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'เนื้อหาฝังและการกล่าวถึง';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'สีเน้นและการแจ้งเตือน';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'พื้นผิวและตัวควบคุม';

  @override
  String get lookAndFeelChatFontScalingTitle => 'การปรับขนาดตัวอักษรแชท';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'ปรับขนาดตัวอักษรในหน้าแชท';

  @override
  String get lookAndFeelChatFontSizeLabel => 'ขนาดตัวอักษรแชท';

  @override
  String get lookAndFeelAppZoomTitle => 'ระดับการซูมของแอป';

  @override
  String get lookAndFeelAppZoomDescription => 'ปรับระดับการซูมของแอป';

  @override
  String get lookAndFeelChatWallpaperTitle => 'วอลเปเปอร์แชท';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'เลือกพื้นหลังสำหรับแชทของคุณ สิ่งนี้จะอยู่ในอุปกรณ์นี้';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'การตั้งค่านี้จะอยู่ในอุปกรณ์นี้';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'วอลเปเปอร์แชทจะถูกบันทึกไว้ในอุปกรณ์นี้เท่านั้น และจะไม่ซิงค์ไปยังอุปกรณ์อื่น';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'ค่าเริ่มต้น';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'รูปภาพที่กำหนดเอง';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'ทุ่งดาว';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'สี $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'ไล่เฉดสี $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'ปรับความเข้มวอลเปเปอร์';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'ไม่สามารถตั้งค่ารูปภาพนั้นเป็นวอลเปเปอร์ของคุณได้';

  @override
  String get lookAndFeelMessagesSectionTitle => 'ข้อความ';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'เลือกวิธีแสดงข้อความในช่องแชท';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'ระยะห่างระหว่างกลุ่มข้อความ';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'โหมดการแสดงข้อความ';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'สบายตา';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'เลย์เอาต์กว้างขวาง แยกข้อความชัดเจน';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'กระชับ';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'เพิ่มข้อความที่มองเห็นได้สูงสุดด้วยระยะห่างที่น้อยที่สุด';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'ซ่อนรูปโปรไฟล์ผู้ใช้';

  @override
  String get lookAndFeelInterfaceTitle => 'อินเทอร์เฟซ';

  @override
  String get lookAndFeelInterfaceDescription =>
      'ปรับแต่งหน้าตาและการทำงานของแอป';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'ตัวแสดงสถานะกำลังพิมพ์ในรายการช่อง';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'เลือกว่าตัวบ่งชี้การพิมพ์จะปรากฏในรายการช่องอย่างไรเมื่อมีคนกำลังพิมพ์ในช่อง';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'ตัวบ่งชี้สถานะกำลังพิมพ์ + รูปโปรไฟล์';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'แสดงสถานะกำลังพิมพ์พร้อมรูปโปรไฟล์ในรายการช่อง';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'เฉพาะตัวแสดงสถานะกำลังพิมพ์';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'แสดงเฉพาะสถานะกำลังพิมพ์ ไม่แสดงรูปโปรไฟล์';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'ซ่อนอยู่';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'ไม่แสดงสถานะกำลังพิมพ์ในรายการช่อง';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'แสดงการพิมพ์ในช่องที่เลือก';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'เมื่อปิดใช้งาน (ค่าเริ่มต้น) ตัวบ่งชี้การพิมพ์จะไม่ปรากฏในช่องที่คุณกำลังดูอยู่';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'ทั่วไป';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'คำแนะนำแป้นพิมพ์';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'ควบคุมว่าคำแนะนำทางลัดแป้นพิมพ์จะปรากฏในคำแนะนำเครื่องมือหรือไม่';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'ซ่อนคำแนะนำแป้นพิมพ์ในคำแนะนำเครื่องมือ';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'เมื่อเปิดใช้งาน จะซ่อนป้ายทางลัดในป๊อปอัปคำแนะนำเครื่องมือ';

  @override
  String get lookAndFeelGuildSidebarTitle => 'แถบด้านข้างเซิร์ฟเวอร์';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'กำหนดค่าการแสดงข้อความส่วนตัวในแถบด้านข้างเซิร์ฟเวอร์';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ชุมชนไม่พร้อมใช้งานชั่วคราวเนื่องจากความผิดปกติของฟลักซ์คาปาซิเตอร์',
      one:
          '$count ชุมชนไม่พร้อมใช้งานชั่วคราวเนื่องจากความผิดปกติของฟลักซ์คาปาซิเตอร์',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'คอมมูนิตี้ใช้งานไม่ได้ชั่วคราว';

  @override
  String get guildUnavailableDescription =>
      'เกิดข้อผิดพลาด เรากำลังดำเนินการแก้ไขอยู่';

  @override
  String get guildNotFoundTitle => 'นี่ไม่ใช่คอมมูนิตี้ที่คุณกำลังมองหา';

  @override
  String get guildNotFoundDescription =>
      'คอมมูนิตี้ที่คุณกำลังมองหาอาจถูกลบไปแล้ว หรือคุณอาจไม่ได้รับสิทธิ์เข้าถึง';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'ขณะนี้ $communityName เข้าถึงได้เฉพาะเจ้าหน้าที่ของ $productName เท่านั้น';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'ไม่พร้อมใช้งานชั่วคราว';

  @override
  String get lookAndFeelCollapseDMsLabel => 'ยุบ DM เป็นโฟลเดอร์';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'เมื่อเปิดใช้งาน DM ที่ยังไม่ได้อ่านในแถบด้านข้างเซิร์ฟเวอร์จะถูกยุบเป็นโฟลเดอร์ในปุ่ม $productName คลิกปุ่ม $productName ขณะที่อยู่ในหน้า DM เพื่อขยายหรือยุบโฟลเดอร์';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'เปิดคอมมูนิตี้ไปที่ช่องล่าสุดของคุณ';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'เมื่อแตะคอมมูนิตี้ ระบบจะพาคุณไปยังช่องล่าสุดที่คุณดูในคอมมูนิตี้นั้นโดยตรง ปัดไปทางขวาเพื่อดูรายการช่อง';

  @override
  String get lookAndFeelChannelListSectionTitle => 'รายการช่อง';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'ควบคุมการแสดงตัวบ่งชี้ข้อความที่ยังไม่ได้อ่านสำหรับช่องที่ปิดเสียงในรายการช่อง';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'แสดงตัวบ่งชี้ข้อความที่ยังไม่ได้อ่านในช่องที่ปิดเสียง';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'เมื่อเปิดใช้งาน ช่องที่ปิดเสียงจะแสดงตัวบ่งชี้ที่ยังไม่ได้อ่านแบบจางๆ ทางด้านซ้าย การกล่าวถึงยังคงปรากฏโดยไม่คำนึงถึงการตั้งค่านี้';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'กำลังใช้งานอยู่';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'ควบคุมวิธีที่ \'กำลังใช้งานอยู่\' ปรากฏทั่วทั้งแอป';

  @override
  String get lookAndFeelShowActiveNowLabel => 'แสดงสถานะกำลังใช้งานบนหน้าหลัก';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'แสดงสถานะกำลังใช้งานบนหน้าหลักเพื่อให้เห็นเพื่อนที่กำลังใช้เสียงอยู่ คุณจะเห็นตัวอย่าง บริบทของช่อง ใครอยู่ในนั้นบ้าง และวิธีเข้าร่วมอย่างรวดเร็ว';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'รายการโปรด';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'ควบคุมการมองเห็นรายการโปรดทั่วทั้งแอป';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'เปิดใช้งานรายการโปรด';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'เมื่อเปิดใช้งาน คุณสามารถตั้งค่าช่องเป็นรายการโปรด และช่องเหล่านั้นจะปรากฏในส่วนรายการโปรด เมื่อปิดใช้งาน องค์ประกอบ UI ที่เกี่ยวข้องกับรายการโปรดทั้งหมด (ปุ่ม รายการเมนู) จะถูกซ่อน รายการโปรดที่มีอยู่ของคุณจะยังคงอยู่';

  @override
  String get favoritesTitle => 'รายการโปรด';

  @override
  String get favoritesEmptyTitle => 'ยังไม่มีรายการโปรด';

  @override
  String get favoritesEmptyDescription =>
      'ปักดาวช่องต่างๆ จากส่วนหัวแชทเพื่อเก็บไว้ที่นี่';

  @override
  String get favoritesWelcomeTitle => 'ยินดีต้อนรับสู่รายการโปรด';

  @override
  String get favoritesWelcomeDescription =>
      'พื้นที่ส่วนตัวของคุณสำหรับเข้าถึงช่อง ข้อความส่วนตัว และกลุ่มที่คุณชื่นชอบได้อย่างรวดเร็ว กดรูปดาวบนช่องใดก็ได้เพื่อเพิ่มช่องมาที่นี่';

  @override
  String get favoritesWelcomeTip => 'ไม่ถูกใจใช่ไหม ปิดได้ทุกเมื่อ';

  @override
  String get favoritesDisableButton => 'ปิดรายการโปรด';

  @override
  String get favoritesAddedToast => 'เพิ่มในรายการโปรดแล้ว';

  @override
  String get favoritesRemovedToast => 'นำออกจากรายการโปรดแล้ว';

  @override
  String get favoritesHiddenToast => 'ซ่อนรายการโปรดแล้ว';

  @override
  String get favoritesMute => 'ปิดเสียงรายการโปรด';

  @override
  String get favoritesUnmute => 'เลิกปิดเสียงรายการโปรด';

  @override
  String get favoritesHeaderMenu => 'เมนูรายการโปรด';

  @override
  String get favoritesCreateCategory => 'สร้างหมวดหมู่';

  @override
  String get favoritesCategoryNameLabel => 'ชื่อหมวดหมู่';

  @override
  String get favoritesHideMutedChannels => 'ซ่อนช่องที่ปิดเสียง';

  @override
  String get favoritesShowMutedChannels => 'แสดงช่องที่ปิดเสียง';

  @override
  String get favoritesSetNickname => 'ตั้งชื่อเล่น';

  @override
  String get favoritesNicknameLabel => 'ชื่อเล่น';

  @override
  String get favoritesSaveNickname => 'บันทึกชื่อเล่น';

  @override
  String get favoritesMoveToCategory => 'ย้ายไปยังหมวดหมู่';

  @override
  String get favoritesUncategorized => 'ไม่ได้จัดหมวดหมู่';

  @override
  String get favoritesOtherCategory => 'อื่น ๆ';

  @override
  String get favoritesRemoveFromFavorites => 'นำออกจากรายการโปรด';

  @override
  String get favoritesAddToFavorites => 'เพิ่มในรายการโปรด';

  @override
  String get favoritesAddToSavedMedia => 'เพิ่มไปยังสื่อที่บันทึกไว้';

  @override
  String get favoritesRemoveFromSavedMedia => 'ลบออกจากสื่อที่บันทึกไว้';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'เพิ่มไปยัง GIF รายการโปรด (เฉพาะ URL)';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'นำออกจาก GIF รายการโปรด (เฉพาะ URL)';

  @override
  String get savedMediaAddTitle => 'เพิ่มไปยังสื่อที่บันทึกไว้';

  @override
  String get savedMediaFormNameLabel => 'ชื่อ';

  @override
  String get savedMediaFormNameHint => 'สื่อสุดเจ๋งของฉัน';

  @override
  String get savedMediaFormAltTextLabel => 'ข้อความ Alt';

  @override
  String get savedMediaFormAltTextHint => 'อธิบายสื่อนี้';

  @override
  String get savedMediaFormTagsLabel => 'แท็ก';

  @override
  String get savedMediaFormTagsHint => 'ตลก, รีแอคชัน, งาน';

  @override
  String get savedMediaSaveError => 'ไม่สามารถอัปเดตสื่อที่บันทึกไว้ได้';

  @override
  String get savedMediaNameRequired => 'ต้องระบุชื่อ';

  @override
  String get savedMediaEdit => 'แก้ไข';

  @override
  String get savedMediaEditTitle => 'แก้ไขสื่อที่บันทึกไว้';

  @override
  String get savedMediaDeleteTitle => 'ลบสื่อที่บันทึกไว้';

  @override
  String savedMediaDeleteConfirm(String name) {
    return 'นำ \"$name\" ออกจากสื่อที่บันทึกไว้ใช่หรือไม่';
  }

  @override
  String get savedMediaDeleteFailed => 'ลบสื่อที่บันทึกไว้ไม่ได้';

  @override
  String get savedMediaSearchHint => 'ค้นหาสื่อที่บันทึกไว้';

  @override
  String get savedMediaUnavailableTitle => 'สื่อที่บันทึกไว้ไม่พร้อมใช้งาน';

  @override
  String get savedMediaUnavailableBody => 'ลองอีกครั้งในอีกสักครู่';

  @override
  String get savedMediaEmptyTitle => 'ไม่มีสื่อที่บันทึกไว้';

  @override
  String get savedMediaEmptyBody => 'บันทึกสื่อจากข้อความเพื่อให้แสดงที่นี่';

  @override
  String get savedMediaNoResultsTitle => 'ไม่พบผลลัพธ์';

  @override
  String get savedMediaNoResultsBody => 'ลองใช้คำค้นหาหรือตัวกรองอื่น';

  @override
  String get savedMediaFilterAll => 'ทั้งหมด';

  @override
  String get savedMediaFilterImages => 'รูปภาพ';

  @override
  String get savedMediaFilterVideos => 'วิดีโอ';

  @override
  String get savedMediaFilterAudio => 'เสียง';

  @override
  String get savedMediaFilterGifs => 'GIF';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'เราควรบันทึกรายการ GIF ที่คุณชื่นชอบไว้อย่างไร';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'คุณสามารถเก็บ GIF ที่ติดดาวไว้เป็นรายการโปรดแบบ URL เท่านั้น หรืออัปโหลดไปยังสื่อที่บันทึกไว้ของคุณก็ได้ เลือกแบบที่เหมาะกับการใช้งานของคุณ คุณสามารถเปลี่ยนแปลงได้ตลอดเวลาใน การตั้งค่า > ขั้นสูง > สื่อ';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'รายการโปรดเฉพาะ URL (ค่าเริ่มต้น): ซิงค์ข้ามอุปกรณ์ของคุณ ไม่มีการอัปโหลด ไม่นับรวมในสื่อที่บันทึกไว้ สื่อต้นฉบับอาจหายไปหากโฮสต์ลบออก';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'สื่อที่บันทึกไว้: อัปโหลดได้ ติดแท็กได้ ค้นหาได้ และคงอยู่ถาวร แต่จะนับรวมกับขีดจำกัดสื่อที่บันทึกไว้ของคุณ';

  @override
  String get gifFavoriteFirstTimeHint => 'เราจะถามคุณเพียงครั้งเดียว';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly => 'ใช้เฉพาะ URL (แนะนำ)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia => 'ใช้สื่อที่บันทึกไว้';

  @override
  String get favoritesHideConfirmTitle => 'ซ่อนรายการโปรด';

  @override
  String get favoritesHideConfirmDescription =>
      'การดำเนินการนี้จะซ่อนองค์ประกอบ UI ที่เกี่ยวข้องกับรายการโปรดทั้งหมด รวมถึงปุ่มและรายการเมนู รายการโปรดที่มีอยู่ของคุณจะยังคงอยู่และสามารถเปิดใช้งานใหม่ได้ทุกเมื่อจากการตั้งค่า > ขั้นสูง > รูปลักษณ์';

  @override
  String get favoritesDirectMessageSubtitle => 'ข้อความส่วนตัว';

  @override
  String get messagesMediaDisplayGroupTitle => 'การแสดงผล';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'ควบคุมวิธีการแสดงข้อความ สื่อ และเนื้อหาอื่นๆ';

  @override
  String get messagesMediaMediaGroupTitle => 'สื่อ';

  @override
  String get messagesMediaMediaGroupDescription =>
      'ปรับแต่งการตั้งค่าขนาดสื่อและปุ่ม';

  @override
  String get messagesMediaInputGroupTitle => 'การป้อนข้อความ';

  @override
  String get messagesMediaInputGroupDescription =>
      'ปรับแต่งการตั้งค่าการป้อนข้อความ';

  @override
  String get messagesMediaSidebarGroupTitle => 'แถบด้านข้าง';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'กำหนดค่าวิธีการแสดงแถบด้านข้างของชุมชน';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'ซ่อนช่องที่ปิดเสียงไว้เป็นค่าเริ่มต้น';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'ซ่อนช่องที่ปิดเสียงในแถบด้านข้างโดยอัตโนมัติเมื่อคุณเข้าร่วมชุมชนใหม่';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'ซ่อนช่องที่ปิดเสียงไว้เป็นค่าเริ่มต้นหรือไม่';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'ช่องที่ปิดเสียงในคอมมูนิตี้ใหม่ที่คุณเข้าร่วมจะถูกซ่อนโดยอัตโนมัติ คุณต้องการใช้การตั้งค่านี้กับคอมมูนิตี้ที่มีอยู่ทั้งหมดของคุณด้วยหรือไม่';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'หยุดซ่อนช่องที่ปิดเสียงไว้เป็นค่าเริ่มต้นหรือไม่';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'คอมมูนิตี้ใหม่ที่คุณเข้าร่วมจะไม่ซ่อนช่องที่ปิดเสียงโดยอัตโนมัติอีกต่อไป คุณต้องการแสดงช่องที่ปิดเสียงในคอมมูนิตี้ที่มีอยู่ทั้งหมดของคุณด้วยหรือไม่';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'ใช้กับทุกคอมมูนิตี้';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'แสดงในทุกคอมมูนิตี้';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'เฉพาะคอมมูนิตี้ใหม่';

  @override
  String get messagesMediaDisplaySectionTitle => 'การแสดงผลสื่อ';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'ควบคุมวิธีการแสดงรูปภาพ วิดีโอ และสื่ออื่นๆ สื่อทั้งหมดจะถูกปรับขนาดและแปลง ไฟล์ขนาดใหญ่มากที่ไม่สามารถบีบอัดเป็นตัวอย่างได้จะไม่ถูกฝังโดยไม่คำนึงถึงการตั้งค่าเหล่านี้';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'เมื่อโพสต์เป็นลิงก์ไปยังแชท';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'เมื่ออัปโหลดไปยัง $productName โดยตรง';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'แสดงตัวอย่างลิงก์';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'ควบคุมวิธีการแสดงตัวอย่างลิงก์เว็บไซต์ในแชท';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'แสดงตัวอย่างลิงก์เว็บไซต์และสื่อที่ฝัง';

  @override
  String get messagesMediaReactionsSectionTitle => 'รีแอ็กชัน';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'ตั้งค่าการแสดงอิโมจิบนข้อความ';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'แสดงรีแอ็กชันอิโมจิบนข้อความ';

  @override
  String get messagesMediaSpoilersSectionTitle => 'เนื้อหาสปอยล์';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'ควบคุมวิธีการแสดงเนื้อหาที่ถูกสปอยล์';

  @override
  String get messagesMediaSpoilersRadioLabel => 'แสดงเนื้อหาที่ถูกสปอยล์';

  @override
  String get messagesMediaSpoilersOnClickName => 'เมื่อคลิก';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'แสดงเนื้อหาสปอยล์เมื่อคลิก';

  @override
  String get messagesMediaSpoilersIfModeratorName => 'ในช่องที่ฉันเป็นผู้ดูแล';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'แสดงเนื้อหาที่ถูกสปอยล์เสมอในช่องที่คุณได้รับอนุญาต \"จัดการข้อความ\"';

  @override
  String get messagesMediaSpoilersAlwaysName => 'ตลอดเวลา';

  @override
  String get messagesMediaSpoilersAlwaysDescription => 'แสดงเนื้อหาสปอยล์เสมอ';

  @override
  String get messagesMediaSizeSectionTitle => 'การตั้งค่าขนาดสื่อ';

  @override
  String get messagesMediaSizeSectionDescription =>
      'ปรับแต่งขนาดการแสดงผลสูงสุดสำหรับสื่อที่ฝังและแนบ ขนาดที่เล็กกว่าจะใช้พื้นที่หน้าจอน้อยกว่า ในขณะที่ขนาดที่ใหญ่กว่าจะแสดงรายละเอียดได้มากขึ้น';

  @override
  String get messagesMediaSizeEmbedLabel => 'สื่อจากลิงก์ (ที่ฝัง)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'ไฟล์แนบที่อัปโหลด';

  @override
  String get messagesMediaSizeCompactName => 'กะทัดรัด (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'ขนาดสื่อที่เล็กกว่า';

  @override
  String get messagesMediaSizeComfortableName => 'สบายตา (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'ขนาดสื่อที่ใหญ่ขึ้นพร้อมรายละเอียดเพิ่มเติม';

  @override
  String get messagesMediaGifsSectionTitle => 'พฤติกรรม GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'ควบคุมวิธีการแทรก GIF ลงในแชท';

  @override
  String get messagesMediaGifsAutoSendLabel => 'ส่ง GIF อัตโนมัติเมื่อเลือก';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'การอัปโหลดจากกล้อง';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'เลือกว่าจะเก็บรูปภาพและวิดีโอที่ถ่ายด้วยกล้องในแอปไว้ในอุปกรณ์ของคุณหรือไม่';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'บันทึกไปยังอุปกรณ์';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'การเติมข้อความอัตโนมัติ (การเติมข้อความด้วยเครื่องหมายทวิภาค)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'ควบคุมสิ่งที่ปรากฏในการเติมข้อความอัตโนมัติเมื่อคุณพิมพ์เครื่องหมายทวิภาค ปรับแต่งคำแนะนำที่จะแสดงเพื่อให้ตรงกับความต้องการของคุณ';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'แสดงอิโมจิเริ่มต้นในการเติมข้อความอัตโนมัติ';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'แสดงอิโมจิที่กำหนดเองในการเติมข้อความอัตโนมัติ';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'แสดงสติกเกอร์ในการเติมข้อความอัตโนมัติ';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'แสดงสื่อที่บันทึกไว้ในการเติมข้อความอัตโนมัติ';

  @override
  String get accessibilitySaturationTitle => 'ความอิ่มตัวของสี';

  @override
  String get accessibilityVisualGroupTitle => 'การแสดงผล';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel => 'ขีดเส้นใต้ลิงก์เสมอ';

  @override
  String get accessibilityShowAltTextOnImagesLabel => 'แสดงข้อความอธิบายรูปภาพ';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'แสดงข้อความอธิบายรูปภาพด้านล่างรูปภาพเมื่อมีข้อความดังกล่าว';

  @override
  String get accessibilityDimStrikethroughTextLabel => 'หรี่ข้อความขีดทับ';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'การแสดงตัวอย่างข้อความส่วนตัว';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'โหมดแสดงตัวอย่างข้อความส่วนตัว';

  @override
  String get accessibilityDmMessagePreviewAllName => 'ข้อความทั้งหมด';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'แสดงตัวอย่างข้อความสำหรับข้อความส่วนตัวทั้งหมด';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'เฉพาะข้อความส่วนตัวที่ยังไม่ได้อ่าน';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'แสดงตัวอย่างข้อความเฉพาะในข้อความส่วนตัวที่มีข้อความยังไม่ได้อ่าน';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'ไม่มี';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'ไม่แสดงตัวอย่างข้อความในรายการข้อความส่วนตัว';

  @override
  String get accessibilityScreenReaderGroupTitle => 'โปรแกรมอ่านหน้าจอ';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'ควบคุมการทำงานของ $productName กับโปรแกรมอ่านหน้าจอ';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'ประกาศข้อความใหม่';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'ให้โปรแกรมอ่านหน้าจอประกาศข้อความใหม่เมื่อมาถึงในช่องที่เปิดอยู่ เสียงแจ้งเตือนจะไม่ได้รับผลกระทบ';

  @override
  String get accessibilityTtsGroupTitle => 'การอ่านออกเสียงข้อความ';

  @override
  String get accessibilityTtsGroupDescription =>
      'เลือกระดับความเร็วสำหรับข้อความที่อ่านออกเสียง';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'ความเร็วในการเล่นเสียงพูด';

  @override
  String get accessibilityTtsPlaySampleLabel => 'เล่นตัวอย่าง';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'หยุดเสียงตัวอย่าง';

  @override
  String get accessibilityPreviewButtonLabel => 'ปุ่มดูตัวอย่าง';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'นี่คือตัวอย่างการแสดงลิงก์: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'ผู้ใช้ตัวอย่าง';

  @override
  String get accessibilityKeyboardGroupTitle => 'แป้นพิมพ์';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'แสดงวงแหวนโฟกัสบนช่องข้อความแชท';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'ปุ่ม Esc ออกจากโหมดแป้นพิมพ์';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'แสดงปุ่มลัดเมนูบริบท';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'ยืนยันก่อนเริ่มการโทร';

  @override
  String get accessibilityAnimationGroupTitle => 'ภาพเคลื่อนไหว';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'เปิดการเคลื่อนไหวแบบลดลงแล้ว แอนิเมชันเนื้อหาจึงหยุดชั่วคราวโดยค่าเริ่มต้น คุณยังคงสามารถเปิดแอนิเมชันเหล่านี้กลับมาได้เพื่อให้เล่นต่อ';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => 'เล่นอิโมจิเคลื่อนไหว';

  @override
  String get accessibilityAutoPlayGifsMobileLabel => 'เล่น GIF อัตโนมัติ';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'เล่น GIF อัตโนมัติเมื่อ $productName อยู่ในโฟกัส';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'กำลังเล่นแม้จะเปิดโหมดลดการเคลื่อนไหวอยู่';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'หยุดชั่วคราวเนื่องจากโหมดลดการเคลื่อนไหว เปิดเพื่อให้อิโมจิเคลื่อนไหวเล่นต่อ';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'หยุดชั่วคราวเนื่องจากโหมดลดการเคลื่อนไหว เปิดเพื่อให้ GIF เล่นต่อ';

  @override
  String get accessibilityStickerAnimationsTitle => 'ภาพเคลื่อนไหวสติกเกอร์';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'การตั้งค่าภาพเคลื่อนไหวสติกเกอร์';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'เล่นภาพเคลื่อนไหวเสมอ';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'สติกเกอร์จะเคลื่อนไหวเสมอ';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'เล่นภาพเคลื่อนไหวเมื่อมีการโต้ตอบ';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'สติกเกอร์จะเคลื่อนไหวเมื่อคุณกดสติกเกอร์';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'สติกเกอร์จะเคลื่อนไหวเมื่อคุณวางเมาส์เหนือหรือโต้ตอบกับสติกเกอร์';

  @override
  String get accessibilityStickerNeverAnimateName => 'ไม่เล่นภาพเคลื่อนไหวเลย';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'สติกเกอร์จะไม่เคลื่อนไหว';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'แสดงภาพเคลื่อนไหวเสมอแม้จะเปิดโหมดลดการเคลื่อนไหว';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'การเคลื่อนไหวแบบลดจะจำกัดสติกเกอร์ให้เคลื่อนไหวเมื่อมีการโต้ตอบเท่านั้น หากต้องการให้เคลื่อนไหวตลอดเวลา ให้เลือก \'เคลื่อนไหวตลอดเวลา\'';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'ค่าเริ่มต้นคือเล่นภาพเคลื่อนไหวเมื่อมีการโต้ตอบบนมือถือเพื่อประหยัดแบตเตอรี่';

  @override
  String get accessibilityMotionGroupTitle => 'การเคลื่อนไหว';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'ซิงค์การตั้งค่าลดการเคลื่อนไหวกับระบบ';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'ใช้การตั้งค่าลดการเคลื่อนไหวของระบบในอุปกรณ์นี้ หรือปรับแต่งด้านล่าง';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'ลดการเคลื่อนไหว';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'ปิดภาพเคลื่อนไหวและเอฟเฟกต์การเปลี่ยนภาพ ขณะนี้ควบคุมโดยการตั้งค่าระบบของคุณ';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'ปิดภาพเคลื่อนไหวและเอฟเฟกต์การเปลี่ยนภาพทั่วทั้งแอป';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'คุณควบคุมอิโมจิ GIF และสติกเกอร์แบบเคลื่อนไหวได้ในแท็บภาพเคลื่อนไหว';

  @override
  String get accessibilityConfirmStartCallTitle => 'เริ่มการโทรหรือไม่';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'คุณแน่ใจหรือไม่ว่าต้องการเริ่มการโทรนี้?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'เริ่มโทร';

  @override
  String get accessibilityTtsSampleDescription =>
      'ฟังตัวอย่างประโยคด้วยความเร็วที่คุณเลือก';

  @override
  String get accessibilityTtsSampleText =>
      'ด็อก ผมมาจากอนาคต ผมมาที่นี่ด้วยไทม์แมชชีนที่คุณเป็นคนประดิษฐ์ขึ้นมา ตอนนี้ผมต้องการความช่วยเหลือจากคุณเพื่อกลับไปยังปี 1985';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'การสังเคราะห์คำพูดไม่พร้อมใช้งานบนอุปกรณ์นี้';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'เล่นเสียงพูดไม่สำเร็จ ลองอีกครั้งหรือตรวจสอบว่าลำโพงทำงานปกติ';

  @override
  String get ttsSubstitutionUnknownUser => 'ผู้ใช้ที่ไม่รู้จัก';

  @override
  String get ttsSubstitutionUnknownRole => 'บทบาทที่ไม่รู้จัก';

  @override
  String get ttsSubstitutionUnknownChannel => 'ช่องที่ไม่รู้จัก';

  @override
  String get ttsSubstitutionCodeBlock => 'บล็อกโค้ด';

  @override
  String get ttsSubstitutionSpoiler => 'สปอยล์';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'อิโมจิ $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'คำสั่ง $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName พูดว่า: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return '$authorName ตอบกลับ $replyAuthorName ว่า: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'ส่งสติกเกอร์';

  @override
  String get ttsSentAttachment => 'ส่งไฟล์แนบ';

  @override
  String ttsSentAttachments(int count) {
    return 'ส่งไฟล์แนบ $count รายการ';
  }

  @override
  String get ttsSentEmbed => 'ส่ง Embed';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author ส่ง $summary';
  }

  @override
  String get dmListSentAnAttachment => 'ส่งไฟล์แนบ';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username ปักหมุดข้อความไว้ในช่องนี้แล้ว';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username เพิ่ม $userName เข้ากลุ่มแล้ว';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username เพิ่มบางคนเข้ากลุ่มแล้ว';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username ออกจากกลุ่มแล้ว';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username นำ $userName ออกจากกลุ่มแล้ว';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username นำบางคนออกจากกลุ่มแล้ว';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username เปลี่ยนชื่อช่องเป็น $newName';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username เปลี่ยนชื่อช่องแล้ว';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username เปลี่ยนไอคอนช่องแล้ว';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username เริ่มการโทรแล้ว';
  }

  @override
  String get systemCallJoinTheCall => 'เข้าร่วมการโทร';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username เริ่มต้นการโทรซึ่งกินเวลา $duration';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'คุณพลาดสายจาก $username ที่นาน $duration';
  }

  @override
  String systemCallMissed(String username) {
    return 'คุณพลาดสายจาก $username';
  }

  @override
  String get systemCallDurationFewSeconds => 'ไม่กี่วินาที';

  @override
  String get systemCallDurationMinute => '1 นาที';

  @override
  String get systemCallDurationOneYear => '1 ปี';

  @override
  String get systemCallDurationOneMonth => '1 เดือน';

  @override
  String get systemCallDurationOneWeek => '1 สัปดาห์';

  @override
  String get systemCallDurationOneDay => '1 วัน';

  @override
  String get systemCallDurationOneHour => '1 ชั่วโมง';

  @override
  String systemCallDurationYears(int count) {
    return '$count ปี';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count เดือน';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count สัปดาห์';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count วัน';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count ชั่วโมง';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count นาที';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'อัปเดต $productName เพื่อดูข้อความนี้';
  }

  @override
  String get voiceConnectionConfirmTitle => 'ยืนยันการเชื่อมต่อเสียง';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'คุณเชื่อมต่อกับช่องเสียงนี้จากอุปกรณ์อื่นแล้ว $count เครื่อง ต้องการทำอะไร?',
      one:
          'คุณเชื่อมต่อกับช่องเสียงนี้จากอุปกรณ์อื่นแล้ว $count เครื่อง ต้องการทำอะไร?',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'เปลี่ยนมาใช้อุปกรณ์นี้';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'เข้าร่วมเลย (คงการเชื่อมต่ออื่นไว้)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'ไม่ต้องทำอะไร ฉันไม่ต้องการเข้าร่วม';

  @override
  String get voiceJoinFailedTitle => 'เข้าร่วมเสียงไม่ได้';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'ไม่สามารถตัดการเชื่อมต่ออุปกรณ์อื่นของคุณได้ ลองอีกครั้งในสักครู่';

  @override
  String get voiceChannelJoin => 'เข้าร่วมช่องเสียง';

  @override
  String get voiceCallJoin => 'เข้าร่วมสาย';

  @override
  String get voiceChannelJoinConnect => 'เชื่อมต่อกับช่องเสียง';

  @override
  String get voiceChannelNoConnectPermission =>
      'คุณไม่มีสิทธิ์เข้าร่วมช่องเสียงนี้';

  @override
  String get voiceChannelE2eeEncrypted =>
      'เนื้อหาจากไมโครโฟน กล้อง และการแชร์หน้าจอได้รับการเข้ารหัสแบบต้นทางถึงปลายทาง';

  @override
  String get voiceCallE2eeEncrypted =>
      'เนื้อหาจากไมโครโฟน กล้อง และการแชร์หน้าจอได้รับการเข้ารหัสแบบต้นทางถึงปลายทาง';

  @override
  String get voiceChannelE2eeBroken =>
      'การเข้ารหัสจากต้นทางถึงปลายทางไม่พร้อมใช้งาน เนื่องจากมีผู้เข้าร่วมที่ไม่รองรับอยู่ในช่องเสียงนี้';

  @override
  String get voiceCallE2eeBroken =>
      'การเข้ารหัสจากต้นทางถึงปลายทางไม่พร้อมใช้งาน เนื่องจากมีผู้เข้าร่วมที่ไม่รองรับอยู่ในสายนี้';

  @override
  String get voiceE2eeUpdateRequired =>
      'ต้องอัปเดตไคลเอ็นต์นี้ก่อนเข้าร่วมการโทรที่เข้ารหัสนี้';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'ไม่สามารถเปิดไมโครโฟนของคุณได้ คุณยังคงอยู่ในสาย';

  @override
  String get voiceChannelStatusConnecting => 'กำลังเชื่อมต่อ…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'อุปกรณ์มือถือ';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'อุปกรณ์เดสก์ท็อป';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'ปิดเสียงโดยชุมชน';

  @override
  String get voiceParticipantTooltipMuted => 'ปิดเสียง';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'ปิดเสียงการได้ยินโดยชุมชน';

  @override
  String get voiceParticipantTooltipDeafened => 'ปิดเสียงทั้งหมดแล้ว';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'การเชื่อมต่อ: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ผู้เข้าร่วม $count คน',
      one: 'ผู้เข้าร่วม $count คน',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'ออก';

  @override
  String get voiceControlMute => 'ปิดเสียง';

  @override
  String get voiceControlUnmute => 'เปิดเสียง';

  @override
  String get voiceControlDeafen => 'ปิดเสียงทั้งหมด';

  @override
  String get voiceControlUndeafen => 'เปิดเสียงทั้งหมด';

  @override
  String get voiceControlVideo => 'วิดีโอ';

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
  String get voiceControlFlipCamera => 'สลับกล้อง';

  @override
  String get voiceControlScreenShare => 'แชร์หน้าจอ';

  @override
  String get voiceScreenShareNotificationText => 'กำลังแชร์หน้าจอของคุณ';

  @override
  String get voiceControlDisconnect => 'ตัดการเชื่อมต่อ';

  @override
  String get voiceInChat => 'อยู่ในแชทเสียง';

  @override
  String get voiceConnectionFailed => 'การเชื่อมต่อล้มเหลว';

  @override
  String get voiceConnectionRetry => 'ลองอีกครั้ง';

  @override
  String get voiceConnectionDismiss => 'ปิด';

  @override
  String get voiceCallControlsSheetLabel => 'ตัวควบคุมการโทรด้วยเสียง';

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
  String get voiceConnectionDisconnected => 'ตัดการเชื่อมต่อแล้ว';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'กำลังวัดเวลาแฝง...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'ข้ามไปที่ $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'ปรับขนาดแถบด้านข้าง';

  @override
  String get voiceConnectionTitle => 'การเชื่อมต่อเสียง';

  @override
  String get voiceConnectionAdvancedStats => 'ขั้นสูง';

  @override
  String get voiceShowCallAvatars => 'แสดงรูปโปรไฟล์ในสาย';

  @override
  String get voiceShowConnectionId => 'แสดง ID การเชื่อมต่อ';

  @override
  String get voiceAudioProcessing => 'การประมวลผลเสียง';

  @override
  String get voiceConnectionSessionSection => 'เซสชัน';

  @override
  String get voiceConnectionDurationLabel => 'ระยะเวลา';

  @override
  String get voiceConnectionParticipantsLabel => 'ผู้เข้าร่วม';

  @override
  String get voiceConnectionNetworkSection => 'เครือข่าย';

  @override
  String get voiceConnectionPingLabel => 'ปิง';

  @override
  String get voiceConnectionJitterLabel => 'จิตเตอร์';

  @override
  String get voiceConnectionSendLabel => 'ส่ง';

  @override
  String get voiceConnectionReceiveLabel => 'รับ';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes นาที $seconds วินาที';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency มิลลิวินาที';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter มิลลิวินาที';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth กิโลบิตต่อวินาที';
  }

  @override
  String get userAreaMuteMicrophone => 'ปิดไมโครโฟน';

  @override
  String get userAreaUnmuteMicrophone => 'เปิดไมโครโฟน';

  @override
  String get userAreaUserSettings => 'การตั้งค่าผู้ใช้';

  @override
  String get voiceParticipantMenuViewProfile => 'ดูโปรไฟล์';

  @override
  String get voiceParticipantMenuReport => 'รายงาน';

  @override
  String get voiceParticipantMenuFocus => 'โฟกัสคนนี้';

  @override
  String get voiceParticipantMenuUnfocus => 'เลิกโฟกัส';

  @override
  String get voiceParticipantMenuCommunityMute => 'ปิดไมโครโฟนในคอมมูนิตี้';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'ปิดเสียงทั้งหมดในคอมมูนิตี้';

  @override
  String get voiceParticipantMenuUserVolume => 'ระดับเสียงของผู้ใช้';

  @override
  String get voiceParticipantMenuStreamVolume => 'ระดับเสียงสตรีม';

  @override
  String get voiceParticipantMenuStopStreaming => 'หยุดสตรีม';

  @override
  String get voiceControlChat => 'แชท';

  @override
  String get voiceCallViewModeLabel => 'มุมมอง';

  @override
  String get voiceCallViewModeGrid => 'ตาราง';

  @override
  String get voiceCallViewModeFocus => 'โฟกัส';

  @override
  String get voicePanelSettingsSectionTitle => 'การตั้งค่าเสียง';

  @override
  String get voicePanelUseEarpieceLabel => 'ใช้หูฟัง';

  @override
  String get voiceOutputRouteSpeaker => 'ลำโพง';

  @override
  String get voiceOutputRouteEarpiece => 'ลำโพงหูฟัง';

  @override
  String get voiceOutputRouteHeadset => 'หูฟัง';

  @override
  String get voiceOutputRouteBluetooth => 'บลูทูธ';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'เปลี่ยนเอาต์พุตเสียง';

  @override
  String get voicePanelOnlyShowVideosLabel => 'แสดงเฉพาะวิดีโอ';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'แสดงเฉพาะผู้เข้าร่วมที่เปิดกล้องอยู่';

  @override
  String get voicePanelShowOwnCameraLabel => 'แสดงกล้องของฉัน';

  @override
  String get voicePrioritizeSpeakersLabel => 'จัดลำดับความสำคัญของผู้พูด';

  @override
  String get voiceTextChatShow => 'แสดงแชท';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ข้อความ',
      one: '$count ข้อความ',
    );
    return 'แสดงแชทพร้อมข้อความที่ยังไม่ได้อ่าน $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'ต้องได้รับอนุญาตจากกล้องสำหรับวิดีโอ';

  @override
  String get voiceMicPermissionRequired =>
      'อนุญาตการเข้าถึงไมโครโฟนเพื่อเปิดเสียงในการโทรนี้';

  @override
  String get voiceErrorScreenShareToggle =>
      'ไม่สามารถเริ่มแชร์หน้าจอได้ โปรดลองอีกครั้ง';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'ถูกปฏิเสธสิทธิ์การแชร์หน้าจอ';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'การแชร์หน้าจอไม่พร้อมใช้งานบนอุปกรณ์นี้';

  @override
  String get voiceWatchStream => 'ดูสตรีม';

  @override
  String get voiceStopWatching => 'หยุดดู';

  @override
  String get voiceStopWatchingCurrentStreamTooltip => 'หยุดดูสตรีมปัจจุบัน';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'เต็มหน้าจอ';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'ออกจากโหมดเต็มหน้าจอ';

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
    return 'ซูม $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'คุณกำลังถ่ายทอดสด';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'สตรีมของคุณกำลังถ่ายทอดสดสำหรับผู้เข้าร่วม';

  @override
  String get voiceBlockedParticipantVideoHidden => 'วิดีโอจากคนที่คุณบล็อก';

  @override
  String get voiceLiveBadge => 'ถ่ายทอดสด';

  @override
  String get dmVoiceViewCall => 'ดูการโทร';

  @override
  String get dmVoiceCallFullScreen => 'เต็มหน้าจอ';

  @override
  String get dmVoiceCallFullScreenTooltip => 'เปิดการโทรแบบเต็มหน้าจอ';

  @override
  String get dmVoiceStripStatusConnecting => 'กำลังเชื่อมต่อ…';

  @override
  String get dmVoiceStripStatusInCall => 'กำลังคุยสาย';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'โทรด้วยเสียง';

  @override
  String get dmVoiceCallBarConnecting => 'กำลังเชื่อมต่อ…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'การโทรโดยตรง';

  @override
  String get dmVoiceCallBarGroupPrimary => 'การโทรแบบกลุ่ม';

  @override
  String get dmVoiceCallBarIssueFallback => 'ปัญหาเกี่ยวกับเสียง';

  @override
  String get dmVoiceFullscreenTitle => 'เสียง';

  @override
  String get voiceCallBarGuildConnectedFallback => 'เชื่อมต่อเสียงแล้ว';

  @override
  String get notificationsPageTitle => 'การแจ้งเตือน';

  @override
  String get notificationsFilterUnreads => 'ยังไม่ได้อ่าน';

  @override
  String get notificationsFilterMentions => 'การกล่าวถึง';

  @override
  String get notificationsBookmarksTooltip => 'บุ๊กมาร์ก';

  @override
  String get notificationsMentionFilterTooltip => 'ตัวกรองการกล่าวถึง';

  @override
  String get notificationsMentionFiltersTitle => 'ตัวกรองการกล่าวถึง';

  @override
  String get notificationsMentionIncludeEveryone =>
      'รวมการกล่าวถึง @everyone และ @here';

  @override
  String get notificationsMentionIncludeRoles => 'รวมการกล่าวถึงบทบาท';

  @override
  String get notificationsMentionIncludeGuilds =>
      'รวมการกล่าวถึงทั้งหมดในคอมมูนิตี้';

  @override
  String get notificationsNoUnreadTitle => 'ไม่มีข้อความที่ยังไม่ได้อ่าน';

  @override
  String get notificationsNoUnreadBody => 'อ่านครบหมดแล้ว';

  @override
  String get notificationsNoMentionsTitle => 'ไม่มีการกล่าวถึงล่าสุด';

  @override
  String get notificationsNoMentionsBody =>
      'การกล่าวถึงคุณทั้งหมดจะปรากฏที่นี่เป็นเวลา 7 วัน';

  @override
  String get notificationsMentionsEndTitle => 'คุณดูจนหมดแล้ว';

  @override
  String get notificationsMentionsEndBody =>
      'คุณเห็นการกล่าวถึงล่าสุดทั้งหมดแล้ว ไม่ต้องกังวล จะมีเพิ่มเข้ามาอีกเร็วๆ นี้';

  @override
  String get notificationsJump => 'ข้ามไป';

  @override
  String get notificationsRemoveMentionTooltip => 'ลบการกล่าวถึง';

  @override
  String get notificationsViewAllUnread => 'ดูทั้งหมดที่ยังไม่ได้อ่าน';

  @override
  String get notificationsMarkAsRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get notificationsExpand => 'ขยาย';

  @override
  String get notificationsCollapse => 'ยุบ';

  @override
  String get notificationsMessageUnavailable => 'ไม่สามารถโหลดข้อความนี้ได้';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author กล่าวถึงคุณใน $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author ตอบกลับคุณใน $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author กล่าวถึงคุณ:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author ตอบกลับคุณ:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'ส่งคำตอบกลับ';

  @override
  String get notificationsRecentActivity => 'กิจกรรมล่าสุด';

  @override
  String get notificationsRemoveNotification => 'ลบการแจ้งเตือน';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining ตัวอักษรที่เหลือ';
  }

  @override
  String get characterCounterTooLong => 'ข้อความยาวเกินไป';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'ข้อความยาวได้สูงสุด $maxLengthString ตัวอักษร โปรดย่อข้อความนี้เพื่อส่ง';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining ตัวอักษรที่เหลือ รับ $productName เพื่อเขียนได้สูงสุด $premiumMaxLength ตัวอักษร';
  }

  @override
  String get chatMessageFailedToSend => 'ส่งข้อความไม่สำเร็จ';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'ส่งข้อความไม่สำเร็จ แตะเพื่อดูตัวเลือก';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'ไม่สามารถส่งข้อความของคุณได้ โดยปกติจะเป็นเพราะคุณไม่ได้อยู่ในชุมชนเดียวกับผู้รับ หรือผู้รับยอมรับเฉพาะข้อความส่วนตัวจากเพื่อนเท่านั้น คุณอาจต้องปรับการตั้งค่าความเป็นส่วนตัวข้อความส่วนตัวของคุณใน $settingsPath';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'ส่งข้อความของคุณไม่ได้ คุณต้องยืนยันบัญชีก่อนจึงจะส่งข้อความส่วนตัวได้';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'ส่งข้อความไม่ได้ คุณต้องยืนยันบัญชีก่อนจึงจะส่งข้อความได้';

  @override
  String get chatSendFailureContentBlocked =>
      'ไม่สามารถส่งข้อความของคุณได้ เนื่องจากถูกระบบความปลอดภัยของเราตรวจจับไว้ หากคุณคิดว่านี่เป็นความผิดพลาด โปรดติดต่อฝ่ายสนับสนุน';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'ไม่สามารถส่งข้อความของคุณได้ เนื่องจากถูกระบบความปลอดภัยของเราตรวจจับไว้ หากคุณคิดว่านี่เป็นความผิดพลาด โปรดติดต่อผู้ดูแลระบบของอินสแตนซ์นี้';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'ไม่สามารถส่งข้อความของคุณได้เนื่องจากมีอิโมจิหรือสติกเกอร์สำหรับผู้ใหญ่ที่ไม่ได้รับอนุญาตในบริบทนี้';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'มีเพียงคุณเท่านั้นที่เห็นข้อความนี้';

  @override
  String get chatClientSystemDismiss => 'ปิด';

  @override
  String get privacyDashboardCommunicationSection => 'การสื่อสาร';

  @override
  String get privacyDashboardProfilePrivacySection =>
      'ความเป็นส่วนตัวของโปรไฟล์';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'เพื่อนและข้อความส่วนตัว';

  @override
  String get privacyDashboardActivitySharingSection => 'การแชร์กิจกรรม';

  @override
  String get privacyDashboardSensitiveContentSection => 'เนื้อหาที่ละเอียดอ่อน';

  @override
  String get privacyDashboardDataExportSection => 'การส่งออกข้อมูล';

  @override
  String get privacyDashboardDataDeletionSection => 'การลบข้อมูล';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'ใครดูโปรไฟล์ทั้งหมดของคุณได้บ้าง';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'เพื่อนและคอมมูนิตี้ทั้งหมด';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'โปรไฟล์แบบเต็มของคุณจะแสดงให้เพื่อนและทุกคนในคอมมูนิตี้ของคุณเห็น';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'เฉพาะเพื่อนและคอมมูนิตี้ขนาดเล็ก';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'โปรไฟล์แบบเต็มของคุณจะแสดงให้เพื่อนและสมาชิกในคอมมูนิตี้ที่มีสมาชิก 200 คนหรือน้อยกว่าเห็น';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'เฉพาะเพื่อน';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'โปรไฟล์แบบเต็มของคุณจะแสดงให้เพื่อนเห็นเท่านั้น';

  @override
  String get privacyDashboardFriendRequestsTitle => 'คำขอเป็นเพื่อน';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'ทุกคน';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'เพื่อนของเพื่อน';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'สมาชิกคอมมูนิตี้';

  @override
  String get privacyDashboardDirectMessagesTitle => 'ข้อความส่วนตัว';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'อนุญาตข้อความส่วนตัวจากสมาชิกคอมมูนิตี้';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'อนุญาตข้อความส่วนตัวจากบอทของคอมมูนิตี้';

  @override
  String get privacyDashboardIncomingCallsTitle => 'สายเรียกเข้า';

  @override
  String get privacyDashboardAllowedCallers => 'ผู้ที่โทรหาคุณได้';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'บล็อกสายเรียกเข้าทั้งหมด';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'อนุญาตให้เฉพาะเพื่อนโทรหาคุณเท่านั้น (แนะนำ)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'อนุญาตให้เพื่อนและกลุ่มเพิ่มเติมที่คุณเลือก';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'อนุญาตให้ทุกคนโทรหาคุณได้ แม้แต่คนแปลกหน้า';

  @override
  String get privacyDashboardAdditionalGroups => 'กลุ่มเพิ่มเติม';

  @override
  String get privacyDashboardRingBehavior => 'ลักษณะการโทร';

  @override
  String get privacyDashboardSilentCalls => 'ปิดเสียงสายเรียกเข้าจากทุกคน';

  @override
  String get privacyDashboardGroupDmTitle => 'ใครเพิ่มคุณเข้ากลุ่มได้บ้าง';

  @override
  String get privacyDashboardAllowedInvites => 'ผู้ที่เชิญคุณได้';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'ห้ามใครเพิ่มคุณเข้ากลุ่มแชทโดยไม่ได้รับอนุญาต';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'อนุญาตให้เพื่อนเพิ่มคุณได้โดยไม่ต้องขอ (แนะนำ)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'อนุญาตให้เพื่อนและกลุ่มเพิ่มเติมเพิ่มคุณได้';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'อนุญาตให้ทุกคนเพิ่มคุณเข้ากลุ่มแชทได้โดยไม่ต้องขอ';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'กิจกรรมเสียงในส่วนกำลังใช้งานอยู่';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'แชร์กิจกรรมเสียงของคุณกับเพื่อน';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'แชร์กิจกรรมเสียงกับเพื่อนทั้งหมดหรือไม่';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'หยุดแชร์กิจกรรมเสียงกับเพื่อนทั้งหมดใช่หรือไม่';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'คุณกำลังจะเริ่มแชร์กิจกรรมเสียงของคุณกับเพื่อนทุกคนที่คุณมี รวมถึงเพื่อนในอนาคตด้วย ซึ่งจะส่งการอัปเดตถึงเพื่อนทุกคนและสามารถเปลี่ยนแปลงได้อีกครั้งใน 24 ชั่วโมง';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'คุณกำลังจะหยุดแชร์กิจกรรมเสียงของคุณกับเพื่อนทุกคน รวมถึงเพื่อนในอนาคตด้วย การดำเนินการนี้จะส่งการอัปเดตถึงเพื่อนทุกคน และจะสามารถเปลี่ยนแปลงได้อีกครั้งใน 24 ชั่วโมง';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'ใช่ แชร์กับเพื่อนทั้งหมด';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm => 'ใช่ หยุดแชร์';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'จะใช้งานได้อีกครั้งใน $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'อัปเดตการแชร์กิจกรรมเสียงแล้ว';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'ไม่สามารถอัปเดตการแชร์กิจกรรมเสียงได้ในขณะนี้';

  @override
  String get privacyDashboardDataExportDesc =>
      'สร้างไฟล์เก็บถาวรที่ดาวน์โหลดได้ของข้อมูลบัญชีของคุณ รวมถึงข้อความและ URL ของไฟล์แนบ ผู้ใช้ส่วนใหญ่ต้องการทุกอย่าง แต่คุณสามารถจำกัดขอบเขตได้ด้านล่าง';

  @override
  String get privacyDashboardExportMyData => 'ส่งออกข้อมูลของฉัน';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'ลบข้อความที่คุณส่งในข้อความส่วนตัว แชทกลุ่ม และคอมมูนิตี้อย่างถาวร การดำเนินการนี้จะทำงานเบื้องหลัง และคุณจะได้รับข้อความส่วนตัวแจ้งเมื่อเสร็จสิ้น';

  @override
  String get privacyDashboardDeleteMyMessages => 'ลบข้อความของฉัน';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'อนุญาตข้อความส่วนตัวจากสมาชิกคอมมูนิตี้ไหม';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'บล็อกข้อความส่วนตัวจากสมาชิกคอมมูนิตี้ใช่หรือไม่';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'อนุญาตให้บอทส่งข้อความส่วนตัวถึงคุณหรือไม่';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'บล็อกไม่ให้บอทส่งข้อความส่วนตัวถึงคุณใช่หรือไม่';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'คุณต้องการอนุญาตให้สมาชิกในคอมมูนิตี้ที่คุณอยู่ส่งข้อความส่วนตัวถึงคุณด้วยหรือไม่';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'คุณต้องการบล็อกข้อความส่วนตัวจากสมาชิกในคอมมูนิตี้ที่คุณอยู่ด้วยหรือไม่';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'คุณต้องการอนุญาตให้บอทจากคอมมูนิตี้ที่คุณอยู่ส่งข้อความส่วนตัวถึงคุณด้วยหรือไม่';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'คุณต้องการบล็อกบอทจากชุมชนที่คุณเป็นสมาชิกอยู่ด้วยหรือไม่';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'คุณสามารถเปลี่ยนการตั้งค่านี้ต่อชุมชนได้โดยการกดที่ชื่อชุมชนค้างไว้แล้วเลือก การตั้งค่าความเป็นส่วนตัว';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'อนุญาตสำหรับทุกคอมมูนิตี้';

  @override
  String get privacyDashboardDmConfirmBlockAll => 'บล็อกสำหรับทุกคอมมูนิตี้';

  @override
  String get privacyDashboardDmConfirmSkip => 'ข้ามขั้นตอนนี้';

  @override
  String get privacyDashboardDataRequestGoBack => 'ย้อนกลับ';

  @override
  String get privacyDashboardDataRequestExportTitle => 'ส่งออกข้อมูลของฉัน';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'ลบข้อความของฉัน';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'เราจะดำเนินการโดยเร็วที่สุด คุณจะได้รับอีเมลเมื่อไฟล์เก็บถาวรของคุณพร้อมใช้งาน';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'เราจะดำเนินการให้เร็วที่สุด คุณจะได้รับข้อความส่วนตัวจากเราเมื่อดำเนินการเสร็จสิ้น';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'สิ่งที่ต้องการรวม';

  @override
  String get privacyDashboardDataRequestExportEverything => 'ทุกอย่าง';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'ส่งออกข้อความทั้งหมดที่คุณเคยส่ง รวมถึงการตั้งค่าบัญชี การเป็นสมาชิก และข้อมูลเมตาของคุณทั้งหมด';

  @override
  String get privacyDashboardDataRequestExportCustom => 'เลือกเอง';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'เลือกประเภทการสนทนา คอมมูนิตี้ และช่วงเวลาที่จะรวมไว้ในไฟล์เก็บถาวร';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'เลือกสิ่งที่ต้องการรวม';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'เลือกประเภทการสนทนาที่ต้องการล้างข้อมูล';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'เฉพาะที่ที่ฉันเข้าถึงไม่ได้แล้ว';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'ลบเฉพาะข้อความจากคอมมูนิตี้และแชทกลุ่มที่คุณออกมาแล้วหรือถูกนำออกแล้ว';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'การสนทนาใดบ้าง';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'เลือกประเภทการสนทนาที่คุณต้องการรวม';

  @override
  String get privacyDashboardDataRequestKindDms => 'ข้อความส่วนตัวที่เปิดอยู่';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'ข้อความส่วนตัวที่ปิดไปแล้ว';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'แชทกลุ่ม';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'คอมมูนิตี้';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'คอมมูนิตี้ใดบ้าง';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'ตัวกรองคอมมูนิตี้';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'รวมทั้งหมด ยกเว้นที่เลือก';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'เฉพาะที่เลือกไว้';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'ขณะนี้คุณยังไม่ได้อยู่ในคอมมูนิตี้ใดๆ';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'ช่วงเวลา';

  @override
  String get privacyDashboardDataRequestDateMode => 'ช่วงเวลา';

  @override
  String get privacyDashboardDataRequestAllTime => 'ทุกช่วงเวลา';

  @override
  String get privacyDashboardDataRequestCustomRange => 'กำหนดช่วงเอง';

  @override
  String get privacyDashboardDataRequestStartDate => 'วันที่เริ่มต้น';

  @override
  String get privacyDashboardDataRequestEndDate => 'วันที่สิ้นสุด';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'เว้นช่องใดช่องหนึ่งว่างไว้ เพื่อไม่กำหนดขอบเขตของช่วงเวลาด้านนั้น';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'เลือกประเภทการสนทนาที่จะรวมอย่างน้อยหนึ่งประเภท';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'วันที่เริ่มต้นต้องเร็วกว่าวันที่สิ้นสุด';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'ตรวจสอบและยืนยัน';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'เราจะสร้างไฟล์เก็บถาวรที่ดาวน์โหลดได้ของทุกข้อความที่คุณเคยส่ง และจะส่งอีเมลแจ้งให้คุณทราบเมื่อไฟล์พร้อมใช้งาน ลิงก์ดาวน์โหลดในอีเมลนั้นจะหมดอายุใน 7 วัน';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'เราจะสร้างไฟล์เก็บถาวรที่ดาวน์โหลดได้ซึ่งตรงกับตัวกรองด้านล่าง และจะส่งอีเมลแจ้งให้คุณทราบเมื่อไฟล์พร้อมใช้งาน ลิงก์ดาวน์โหลดในอีเมลจะหมดอายุหลังจาก 7 วัน';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'ลบข้อความที่ตรงกับตัวกรองด้านล่างอย่างถาวร การดำเนินการนี้ไม่สามารถเลิกทำได้';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'เมื่อเริ่มแล้วจะไม่สามารถกู้คืนได้ เราจะส่งข้อความส่วนตัวถึงคุณเมื่อดำเนินการเสร็จสิ้น';

  @override
  String get privacyDashboardDataRequestRequestExport => 'ขอส่งออกข้อมูล';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'ลบข้อความ';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'ขอบเขต';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'การสนทนา';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'คอมมูนิตี้';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'ช่วงเวลา';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'ไม่มี';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'ตั้งแต่ $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'จนถึง $end';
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
      other: '$count ชุมชน',
      one: '$count ชุมชน',
    );
    return 'ทั้งหมด ยกเว้น $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชุมชน',
      one: '$count ชุมชน',
    );
    return 'เพียง $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'ข้อความส่วนตัวที่เปิดอยู่';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'ข้อความส่วนตัวที่ปิดไปแล้ว';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'ข้อความส่วนตัว (ทั้งที่เปิดและปิด)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'แชทกลุ่ม';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'คอมมูนิตี้';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ชั่วโมง',
      one: '$hours ชั่วโมง',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'และ $minutes นาที',
      one: 'และ $minutes นาที',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ชั่วโมง',
      one: '$hours ชั่วโมง',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
      one: '$minutes นาที',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds วินาที',
      one: '$seconds วินาที',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'ไม่สามารถโหลดการตั้งค่าความเป็นส่วนตัวได้';

  @override
  String get privacyDashboardRetry => 'ลองอีกครั้ง';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'ไม่สามารถบันทึกการตั้งค่าเนื้อหาที่ละเอียดอ่อนได้';

  @override
  String get privacyDashboardDataRequestFailed =>
      'ไม่สามารถดำเนินการตามคำขอได้สำเร็จ';

  @override
  String get chatMessageDeleteFailed => 'ล้มเหลวในการลบข้อความ';

  @override
  String get chatMessageAddReaction => 'เพิ่มรีแอ็กชัน';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'แตะสองครั้งที่ข้อความเพื่อ';

  @override
  String get doubleTapEditHint => 'แตะสองครั้งที่ข้อความของคุณเพื่อแก้ไข';

  @override
  String get doubleTapReactionEdit => 'แก้ไข';

  @override
  String get doubleTapReactionEditTitle => 'แก้ไขค่าเริ่มต้น';

  @override
  String get doubleTapReactionEditSubtitle => 'เลือกอิโมจิแตะสองครั้ง';

  @override
  String get messagesMediaGesturesSectionTitle => 'ท่าทาง';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'กำหนดการแตะสองครั้งและการปัดบนข้อความ';

  @override
  String get messagesMediaGesturesReactionLabel => 'อิโมจิรีแอ็กชัน';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'ใช้เมื่อตั้งค่าการแตะสองครั้งให้เพิ่มรีแอ็กชัน';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'การทำงานเมื่อแตะสองครั้ง';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'เพิ่มรีแอ็กชัน';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'เพิ่มอิโมจิแตะสองครั้งเริ่มต้นของคุณเป็นรีแอ็กชัน';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'แก้ไขข้อความ';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'เปิดตัวแก้ไขบนข้อความที่คุณส่ง ข้อความอื่นจะไม่ได้รับผลกระทบ';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'ไม่ทำอะไร';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'ปิดใช้งานการแตะสองครั้ง';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel => 'ปัดจากขวาไปซ้าย';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'ปัดเพื่อตอบกลับ';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'ปัดข้อความเพื่อตอบกลับ และกดค้างเพื่อแก้ไขข้อความของคุณ';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'แสดงรายละเอียดช่อง';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'ปัดข้อความหรือแตะส่วนหัวของช่องเพื่อเปิดรายละเอียดช่องในแผงด้านข้าง';

  @override
  String get chatMessageEdit => 'แก้ไขข้อความ';

  @override
  String get chatMessageReply => 'ตอบกลับ';

  @override
  String get notificationReplyPlaceholder => 'ข้อความ';

  @override
  String get notificationReplyFailed => 'ส่งข้อความตอบกลับไม่ได้';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'ข้อความ';

  @override
  String get notificationChannelDirectMessages => 'ข้อความส่วนตัว';

  @override
  String get notificationChannelForumPosts => 'โพสต์ใหม่ในฟอรัม';

  @override
  String get notificationChannelMessagesSilent => 'ข้อความแบบไม่มีเสียง';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'ข้อความส่วนตัวแบบไม่มีเสียง';

  @override
  String get notificationChannelDescription => 'ข้อความและการแจ้งเตือน';

  @override
  String get notificationNewMessageFallback => 'ข้อความใหม่';

  @override
  String get notificationLocalUserName => 'ฉัน';

  @override
  String get notificationGroupDmTitle => 'DM กลุ่ม';

  @override
  String get notificationUnknownSender => 'ไม่ทราบ';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Attachment: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker: $name';
  }

  @override
  String get chatMessageForward => 'ส่งต่อ';

  @override
  String get forwardMessageTitle => 'ส่งต่อข้อความ';

  @override
  String get forwardSearchHint => 'ค้นหาแชทหรือ DM';

  @override
  String get forwardDirectMessagesSection => 'ข้อความส่วนตัว';

  @override
  String get forwardCommentHint => 'เพิ่มความคิดเห็น (ไม่บังคับ)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'ส่ง ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'ไม่พบช่อง';

  @override
  String get forwardSuccessToast => 'ส่งต่อข้อความแล้ว';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'ไม่สามารถแสดงความคิดเห็นได้เนื่องจากช่องที่เลือกเปิดใช้งานโหมดหน่วงเวลา';

  @override
  String get forwardSendSlowmodeBlocked =>
      'กำลังรอให้โหมดจำกัดเวลาในช่องที่เลือกอย่างน้อยหนึ่งช่องสิ้นสุด';

  @override
  String get slowmodeRateLimitedTitle => 'โหมดจำกัดเวลาทำงานอยู่';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'โหมดหน่วงเวลาเปิดอยู่ — รออีก $duration ก่อนส่งข้อความถัดไป';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'การอัปโหลดโดยตรงถูกปิดใช้งานในช่วงโหมดหน่วงเวลา';

  @override
  String get shareMediaTitle => 'แชร์ไปยัง';

  @override
  String get shareMediaMessageHint => 'เพิ่มข้อความเสริม…';

  @override
  String get shareMediaSendButton => 'ส่ง';

  @override
  String get shareMediaSuccessToast => 'แชร์สื่อแล้ว';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'แชร์ไปยังปลายทาง $count รายการ';
  }

  @override
  String get shareMediaFailedToast => 'แชร์สื่อไม่สำเร็จ';

  @override
  String get forwardDestinationNoSendPermission =>
      'คุณไม่สามารถส่งข้อความที่นี่ได้';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'คุณไม่สามารถฝังลิงก์ที่นี่ได้';

  @override
  String get forwardDestinationNoAttachPermission =>
      'คุณไม่สามารถแนบไฟล์ที่นี่ได้';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'การส่งข้อความในคอมมูนิตี้นี้ถูกปิดอยู่';

  @override
  String get forwardDestinationTimedOut => 'คุณถูกจำกัดการสื่อสารในชุมชนนี้';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'โหมดหน่วงเวลา - รอ $remaining';
  }

  @override
  String get chatMessageCopyText => 'คัดลอกข้อความ';

  @override
  String get chatMessageCopyEmbedText => 'คัดลอกข้อความที่ฝัง';

  @override
  String get chatMessageTranslate => 'แปลภาษา';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'แปลจาก $language';
  }

  @override
  String get chatMessageSeeOriginal => 'ดูต้นฉบับ';

  @override
  String get chatMessageSeeTranslation => 'ดูการแปล';

  @override
  String get chatMessageTranslating => 'กำลังแปล…';

  @override
  String get chatMessageTranslateFailed => 'แปลข้อความนี้ไม่ได้';

  @override
  String get chatMessageTranslateUnavailable =>
      'การแปลไม่พร้อมใช้งานบนอุปกรณ์นี้';

  @override
  String get chatMessageSpeak => 'อ่านข้อความออกเสียง';

  @override
  String get chatMessageStopSpeaking => 'หยุดพูด';

  @override
  String get chatMessagePin => 'ปักหมุดข้อความ';

  @override
  String get chatMessageUnpin => 'เลิกปักหมุดข้อความ';

  @override
  String get chatMessageUnpinIt => 'เลิกปักหมุด';

  @override
  String get chatMessageBookmark => 'บุ๊กมาร์กข้อความ';

  @override
  String get chatMessageRemoveBookmark => 'ลบบุ๊กมาร์ก';

  @override
  String get chatMessageMarkAsUnread => 'ทำเครื่องหมายว่ายังไม่ได้อ่าน';

  @override
  String get chatMessageCopyMessageLink => 'คัดลอกลิงก์ข้อความ';

  @override
  String get chatMessageOpenLink => 'เปิดลิงก์';

  @override
  String get chatMessageCopyLink => 'คัดลอกลิงก์';

  @override
  String get chatMessageCopyMessageId => 'คัดลอก ID ข้อความ';

  @override
  String get chatMessageViewReactions => 'ดูรีแอ็กชัน';

  @override
  String get chatMessageRemoveAllReactions => 'ลบรีแอ็กชันทั้งหมด';

  @override
  String get chatMessageDebug => 'ดีบักข้อความ';

  @override
  String get messageAlertNote => 'โน้ต';

  @override
  String get messageAlertTip => 'เคล็ดลับ';

  @override
  String get messageAlertImportant => 'สำคัญ';

  @override
  String get messageAlertWarning => 'คำเตือน';

  @override
  String get messageAlertCaution => 'ข้อควรระวัง';

  @override
  String get chatMessageDebugSheetTitle => 'ดีบักข้อความ';

  @override
  String get chatMessageDebugCopyJson => 'คัดลอก JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'คัดลอก JSON ข้อความไปยังคลิปบอร์ดแล้ว';

  @override
  String get chatReactionsSheetTitle => 'รีแอ็กชัน';

  @override
  String get chatReactionsSheetEmpty => 'ยังไม่มีใครใช้รีแอ็กชันนี้';

  @override
  String get chatReactionAddFailed => 'ไม่สามารถเพิ่มอิโมจิได้';

  @override
  String get chatReactionRemoveFailed => 'ไม่สามารถลบอิโมจิได้';

  @override
  String get chatMessageReport => 'รายงานข้อความ';

  @override
  String get reportFlowTitleMessage => 'รายงานข้อความ';

  @override
  String get reportFlowTitleUserProfile => 'รายงานโปรไฟล์';

  @override
  String get reportFlowTitleCommunity => 'รายงานคอมมูนิตี้';

  @override
  String get reportFlowSummaryTitle => 'ตรวจสอบรายงานของคุณ';

  @override
  String get reportFlowSummarySubtitle => 'ตรวจสอบให้แน่ใจว่าถูกต้องก่อนส่ง';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'รายงานเฉพาะสิ่งที่คุณเชื่อด้วยความสุจริตใจว่าละเมิดกฎ การใช้รายงานในทางที่ผิดขัดต่อ$guidelinesของเรา';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'หลักเกณฑ์คอมมูนิตี้';

  @override
  String get reportFlowDisclaimerNoLink =>
      'รายงานเฉพาะสิ่งที่คุณเชื่อด้วยความสุจริตใจว่าละเมิดกฎ และโปรดอย่าส่งรายงานเดียวกันซ้ำ';

  @override
  String get reportFlowSelectedMessage => 'ข้อความที่คุณกำลังรายงาน';

  @override
  String get reportFlowSelectedPerson => 'บุคคลที่คุณกำลังรายงาน';

  @override
  String get reportFlowSelectedCommunity => 'คอมมูนิตี้ที่คุณกำลังรายงาน';

  @override
  String get reportFlowReportCategory => 'คำตอบของคุณ';

  @override
  String get reportFlowSubmit => 'ส่งรายงาน';

  @override
  String get reportFlowBack => 'ย้อนกลับ';

  @override
  String get reportFlowNext => 'ถัดไป';

  @override
  String get reportFlowDone => 'เสร็จสิ้น';

  @override
  String get reportFlowThankYouTitle => 'ส่งรายงานแล้ว';

  @override
  String get reportFlowThankYouNoReportTitle => 'ขอบคุณที่แจ้งให้เราทราบ';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'ทีมความปลอดภัยของ $productName จะตรวจสอบรายงานของคุณ เราจะไม่เปิดเผยว่ารายงานนี้มาจากคุณ';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'ผู้ดูแลระบบของอินสแตนซ์นี้จะตรวจสอบรายงานของคุณ เราจะไม่เปิดเผยว่ารายงานนี้มาจากคุณ';

  @override
  String get reportFlowThankYouNoReportBody =>
      'ขอบคุณที่แจ้งให้เราทราบ เรื่องนี้เพียงอย่างเดียวยังไม่ถือว่าละเมิดกฎของเรา เราจึงไม่ได้ส่งรายงาน หากมุ่งเป้าไปที่ใครบางคนหรือใช้ถ้อยคำเหยียดหยาม โปรดรายงานอีกครั้งและเลือก “เนื้อหาที่ล่วงละเมิดหรือเป็นอันตราย”';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'ขอบคุณที่แจ้งให้เราทราบ เรื่องนี้เพียงอย่างเดียวยังไม่ถือว่าละเมิดกฎของเรา เราจึงไม่ได้ส่งรายงาน';

  @override
  String get reportFlowMoreYouCanDo => 'ตัวเลือกของคุณ';

  @override
  String reportFlowBlockName(String name) {
    return 'บล็อก $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'ซ่อนข้อความของพวกเขาและหยุดไม่ให้ส่งข้อความถึงคุณ';

  @override
  String get reportFlowBlockButton => 'บล็อก';

  @override
  String get reportFlowBlockedButton => 'ถูกบล็อก';

  @override
  String get reportFlowUrgentBanner =>
      'หากมีใครกำลังตกอยู่ในอันตรายเฉพาะหน้า โปรดติดต่อหน่วยบริการฉุกเฉินในพื้นที่ก่อน';

  @override
  String get reportFlowLoadFailed => 'ไม่สามารถโหลดแบบฟอร์มรายงานได้';

  @override
  String get reportFlowTryAgain => 'ลองอีกครั้ง';

  @override
  String get reportFlowOutdated =>
      'แบบฟอร์มรายงานมีการเปลี่ยนแปลง โปรดเริ่มใหม่';

  @override
  String get reportFlowAlreadyReported => 'คุณได้รายงานข้อความนี้ไปแล้ว';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'คุณได้รายงานโปรไฟล์นี้ไปแล้ววันนี้';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'คุณได้รายงานคอมมูนิตี้นี้ไปแล้ว';

  @override
  String get reportFlowRateLimited =>
      'คุณส่งรายงานเร็วเกินไป ลองอีกครั้งภายหลัง';

  @override
  String get reportFlowSubmitFailed => 'ส่งรายงานของคุณไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get reportFlowAccountSetupRequired =>
      'ยืนยันบัญชีและอีเมลของคุณเพื่อส่งรายงาน';

  @override
  String get chatMessageSuppressEmbeds => 'ไม่แสดงตัวอย่างลิงก์';

  @override
  String get chatMessageUnsuppressEmbeds => 'แสดงตัวอย่างลิงก์';

  @override
  String get chatMessageDelete => 'ลบข้อความ';

  @override
  String get chatMessageDeleteConfirmTitle => 'ลบข้อความ';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบข้อความนี้';

  @override
  String get chatMessageDeleteAttachment => 'ลบไฟล์แนบ';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบไฟล์แนบนี้';

  @override
  String get chatMessageEditAttachmentAltText => 'แก้ไขข้อความอธิบายรูปภาพ';

  @override
  String get chatMessageMore => 'เพิ่มเติม';

  @override
  String get chatEditingMessage => 'กำลังแก้ไขข้อความ';

  @override
  String get chatReplyOriginalDeleted => 'ข้อความต้นฉบับถูกลบแล้ว';

  @override
  String get chatReplyOriginalFailedToLoad => 'ไม่สามารถโหลดข้อความต้นฉบับได้';

  @override
  String get chatReplyAttachedMedia => 'ข้อความมีสื่อที่แนบมา';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ข้อความที่ถูกบล็อก $count รายการ',
      one: 'ข้อความที่ถูกบล็อก $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ข้อความสแปมที่อาจเกิดขึ้น',
      one: 'ข้อความสแปมที่อาจเกิดขึ้น $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'ซ่อนการตอบกลับเนื่องจากคุณบล็อกผู้เขียนต้นฉบับ';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'ซ่อนการตอบกลับ เนื่องจากผู้เขียนต้นฉบับถูกระบุว่าเป็นผู้ส่งสแปม';

  @override
  String get devMarkAsSpamLocally => 'ทำเครื่องหมายว่าเป็นสแปมเฉพาะเครื่องนี้';

  @override
  String get devIgnoreSpamFlag => 'ไม่สนใจการแจ้งว่าเป็นสแปม';

  @override
  String get chatMessagesLoadError => 'ไม่สามารถโหลดข้อความได้';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'โหลดข้อความไม่สำเร็จ';

  @override
  String get chatReplyMentionOverrideTitle =>
      'ข้ามการตั้งค่าการกล่าวถึงหรือไม่';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname ต้องการให้กล่าวถึงเมื่อตอบกลับ จะส่งโดยไม่กล่าวถึงหรือไม่';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname ไม่ต้องการให้กล่าวถึงเมื่อตอบกลับ จะส่งโดยกล่าวถึงอยู่ดีหรือไม่';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'ไม่สนใจการตั้งค่า';

  @override
  String get chatReplyMentionDisableTooltip =>
      'คลิกเพื่อปิดการแจ้งเตือนผู้ใช้ที่คุณกำลังตอบกลับ';

  @override
  String get chatReplyMentionEnableTooltip =>
      'คลิกเพื่อเปิดการแจ้งเตือนผู้ใช้ที่คุณกำลังตอบกลับ';

  @override
  String get chatReplyMentionAccessibilityLabel => 'Mention ผู้ที่ตอบกลับ';

  @override
  String get chatReplyMentionOn => 'เปิด';

  @override
  String get chatReplyMentionOff => 'ปิด';

  @override
  String chatReplyingTo(String authorName) {
    return 'กำลังตอบกลับ $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'ส่งต่อจาก $source';
  }

  @override
  String get chatForwardedLabel => 'ส่งต่อแล้ว';

  @override
  String get chatForwardedFromLabel => 'ส่งต่อจาก';

  @override
  String get chatReplyCancel => 'ยกเลิกตอบกลับ';

  @override
  String get chatEditMessageHint => 'แก้ไขข้อความ';

  @override
  String get chatEditNoChanges => 'ไม่มีการเปลี่ยนแปลงที่ต้องบันทึก';

  @override
  String get chatEditFailed => 'อัปเดตข้อความของคุณไม่สำเร็จ';

  @override
  String get chatEditFailedEditAgain => 'แก้ไขอีกครั้ง';

  @override
  String get chatChannelNotReady =>
      'ช่องนี้ยังไม่พร้อม โปรดลองอีกครั้งในสักครู่';

  @override
  String get chatMessageEdited => '(แก้ไขแล้ว)';

  @override
  String get chatMessageSilent => 'นี่คือข้อความ @silent';

  @override
  String chatMessageTimestampToday(String time) {
    return 'วันนี้ เวลา $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'เมื่อวานนี้ เวลา $time';
  }

  @override
  String get mediaViewerImagePreview => 'ตัวอย่างรูปภาพ';

  @override
  String get mediaViewerClose => 'ปิดหน้าต่างดูมีเดีย';

  @override
  String get mediaViewerOpenInBrowser => 'เปิดในเบราว์เซอร์';

  @override
  String get mediaViewerOptions => 'ตัวเลือกสื่อ';

  @override
  String get mediaViewerCopyLink => 'คัดลอกลิงก์';

  @override
  String get mediaViewerForward => 'ส่งต่อ';

  @override
  String get mediaViewerZoomIn => 'ซูมเข้า';

  @override
  String get mediaViewerZoomOut => 'ซูมออก';

  @override
  String get mediaViewerPreviousAttachment => 'ไฟล์แนบก่อนหน้า';

  @override
  String get mediaViewerNextAttachment => 'ไฟล์แนบถัดไป';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'ไฟล์แนบ $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'ปิด';

  @override
  String get videoPlayerPlay => 'เล่น';

  @override
  String get videoPlayerPause => 'หยุดชั่วคราว';

  @override
  String get videoPlayerVolume => 'ระดับเสียง';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'ความเร็วในการเล่น ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'เต็มหน้าจอ';

  @override
  String get chatAttachmentVideoToggleControls => 'สลับการควบคุมวิดีโอ';

  @override
  String get chatAttachmentVideoMute => 'ปิดเสียงวิดีโอ';

  @override
  String get chatAttachmentVideoUnmute => 'เปิดเสียงวิดีโอ';

  @override
  String get chatAttachmentVideoPlay => 'เล่นวิดีโอ';

  @override
  String get chatAttachmentVideoPause => 'หยุดวิดีโอชั่วคราว';

  @override
  String get chatAttachmentVideoProgress => 'ความคืบหน้าของวิดีโอ';

  @override
  String get chatVideoPlaybackFailed => 'ไม่สามารถเล่นวิดีโอนี้ได้';

  @override
  String get chatImageCouldNotLoad => 'ไม่สามารถโหลดรูปภาพนี้ได้';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'แจ้งเตือนผู้ใช้ที่มีบทบาทนี้และมีสิทธิ์เข้าถึงช่องนี้';

  @override
  String get composerAutocompleteSuggestions => 'คำแนะนำ';

  @override
  String get composerAutocompleteCommandsHeading => 'คำสั่ง';

  @override
  String get composerAutocompleteChoicesHeading => 'ตัวเลือก';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'อาร์กิวเมนต์เสริม';

  @override
  String get composerAutocompleteMediaHeading => 'สื่อ';

  @override
  String get composerAutocompleteStickersHeading => 'สติกเกอร์';

  @override
  String get composerAutocompleteEmojisHeading => 'อิโมจิ';

  @override
  String get composerAutocompleteGifsHeading => 'GIF';

  @override
  String get composerAutocompleteNoGifs => 'ไม่พบ GIF';

  @override
  String get composerCommandShrugDescription =>
      'เพิ่ม ¯\\_(ツ)_/¯ ต่อท้ายข้อความของคุณ';

  @override
  String get composerCommandTableflipDescription =>
      'เพิ่ม (╯°□°)╯︵ ┻━┻ ต่อท้ายข้อความของคุณ';

  @override
  String get composerCommandUnflipDescription =>
      'เพิ่ม ┬─┬ ノ( ゜-゜ノ) ต่อท้ายข้อความของคุณ';

  @override
  String get composerCommandMeDescription =>
      'ส่งข้อความแบบบรรยายการกระทำ (แสดงเป็นตัวเอียง)';

  @override
  String get composerCommandSpoilerDescription =>
      'ส่งข้อความสปอยล์ (จะซ่อนข้อความไว้)';

  @override
  String get composerCommandTtsDescription => 'ส่งข้อความแบบอ่านออกเสียง';

  @override
  String get composerCommandNickDescription =>
      'เปลี่ยนชื่อเล่นของคุณในคอมมูนิตี้นี้';

  @override
  String get composerCommandKickDescription => 'เตะสมาชิกออกจากคอมมูนิตี้นี้';

  @override
  String get composerCommandBanDescription => 'แบนสมาชิกออกจากคอมมูนิตี้นี้';

  @override
  String get composerCommandMsgDescription => 'ส่งข้อความส่วนตัวถึงผู้ใช้';

  @override
  String get composerCommandSavedDescription => 'ส่งรายการสื่อที่บันทึกไว้';

  @override
  String get composerCommandStickerDescription => 'ส่งสติกเกอร์';

  @override
  String get composerCommandGifDescription => 'ค้นหาและส่ง GIF';

  @override
  String get composerCommandMemberOption => 'สมาชิกที่จะดำเนินการ';

  @override
  String get composerCommandReasonOption => 'เหตุผล (ไม่บังคับ)';

  @override
  String get composerCommandMessageOption => 'ข้อความที่จะส่ง';

  @override
  String get composerCommandQueryOption => 'สิ่งที่ต้องการค้นหา';

  @override
  String get composerCommandNicknameOption =>
      'ชื่อเล่นใหม่ของคุณ หรือเว้นว่างไว้เพื่อรีเซ็ต';

  @override
  String get composerCommandDeleteMessagesOption =>
      'จะลบประวัติข้อความล่าสุดของสมาชิกจำนวนเท่าใด';

  @override
  String get composerCommandDeleteMessagesNone => 'ไม่ลบข้อความใดๆ';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return '$count วันที่ผ่านมา';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => '24 ชั่วโมงที่ผ่านมา';

  @override
  String get composerCommandOptionRequired => 'ตัวเลือกนี้จำเป็น โปรดระบุค่า';

  @override
  String get composerCommandClear => 'ล้างคำสั่ง';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'คุณเปลี่ยนชื่อเล่นในคอมมูนิตี้นี้จาก **$previousNickname** เป็น **$newNickname**';
  }

  @override
  String get composerCommandUnknownUser => 'ผู้ใช้ที่ไม่รู้จัก';

  @override
  String composerCommandMsgFailed(String username) {
    return 'ส่งข้อความถึง **$username** ไม่สำเร็จ พวกเขาอาจปิดใช้งานข้อความส่วนตัว หรือคุณอาจถูกบล็อก';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count เพิ่มเติม';
  }

  @override
  String get addGuildModalTitle => 'เพิ่มคอมมูนิตี้';

  @override
  String get addGuildModalLandingDescription =>
      'สร้างคอมมูนิตี้ใหม่หรือเข้าร่วมคอมมูนิตี้ที่มีอยู่';

  @override
  String get addGuildCreateCommunity => 'สร้างคอมมูนิตี้';

  @override
  String get addGuildJoinCommunity => 'เข้าร่วมคอมมูนิตี้';

  @override
  String get addGuildImportDiscordTemplate => 'นำเข้าเทมเพลต Discord';

  @override
  String get addGuildJoinTitle => 'เข้าร่วมคอมมูนิตี้';

  @override
  String get addGuildJoinDescription => 'ป้อนลิงก์เชิญเพื่อเข้าร่วมคอมมูนิตี้';

  @override
  String get addGuildInviteLinkLabel => 'ลิงก์เชิญ';

  @override
  String get addGuildJoinSubmit => 'เข้าร่วมคอมมูนิตี้';

  @override
  String get addGuildInviteInvalid => 'คำเชิญนี้ไม่ถูกต้องหรือไม่ถูกต้องแล้ว';

  @override
  String get addGuildCreateTitle => 'สร้างคอมมูนิตี้';

  @override
  String get addGuildCreateDescription =>
      'สร้างคอมมูนิตี้ให้คุณและเพื่อนๆ ได้แชทกัน';

  @override
  String get addGuildCreateNameLabel => 'ชื่อคอมมูนิตี้';

  @override
  String get addGuildCreateSubmit => 'สร้างคอมมูนิตี้';

  @override
  String get addGuildCreateFailed => 'ไม่สามารถสร้างชุมชนได้ โปรดลองอีกครั้ง';

  @override
  String get addGuildCreateClaimTitle => 'ยืนยันบัญชีของคุณ';

  @override
  String get addGuildCreateClaimDescription =>
      'คุณต้องยืนยันบัญชีก่อนจึงจะสร้างคอมมูนิตี้ได้';

  @override
  String get addGuildCreateVerifyTitle => 'ยืนยันอีเมลของคุณ';

  @override
  String get addGuildCreateVerifyDescription =>
      'คุณต้องยืนยันอีเมลก่อนจึงจะสร้างคอมมูนิตี้ได้';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'ไม่รองรับไอคอนแบบเคลื่อนไหวเมื่อสร้างคอมมูนิตี้ใหม่ ใช้ภาพนิ่งแทน';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'การสร้างคอมมูนิตี้แสดงว่าคุณตกลงที่จะปฏิบัติตามและยึดถือ ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'แนวทางปฏิบัติของชุมชน $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'อินสแตนซ์นี้มีชุมชนเดียว จึงไม่สามารถสร้างชุมชนเพิ่มเติมได้';

  @override
  String get addGuildCreateChangeIcon => 'เปลี่ยนไอคอน';

  @override
  String get addGuildCreateIconLabel => 'ไอคอนคอมมูนิตี้';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG ขนาดสูงสุด 10MB แนะนำ: 512×512px';

  @override
  String get addGuildImportDescription =>
      'วาง URL เทมเพลต Discord เพื่อนำเข้าโครงสร้างไปยังชุมชนใหม่';

  @override
  String get addGuildImportUrlLabel => 'URL เทมเพลต';

  @override
  String get addGuildImportUrlInvalid =>
      'กรุณากรอก URL หรือโค้ดเทมเพลต Discord ที่ถูกต้อง';

  @override
  String get addGuildImportFetchFailed =>
      'ไม่สามารถดึงเทมเพลตชุมชนได้ เทมเพลตอาจไม่มีอยู่ หรือบริการภายนอกไม่พร้อมใช้งาน';

  @override
  String get addGuildImportInvalidResponse =>
      'นี่ไม่ใช่เทมเพลตการตอบกลับที่ถูกต้อง';

  @override
  String get addGuildImportTemplateLabel => 'เทมเพลต';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return 'ข้อความ $textChannelCount ช่อง, เสียง $voiceChannelCount ช่อง, $categoryCount หมวดหมู่, $roleCount บทบาท';
  }

  @override
  String get addGuildImportRemoveIcon => 'ลบไอคอน';

  @override
  String get addGuildImportTemplateInvalid =>
      'ข้อมูลเทมเพลตชุมชนไม่ถูกต้องหรือไม่สมบูรณ์';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => 'ลบรีแอ็กชันทั้งหมด';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบอิโมจิทั้งหมดออกจากข้อความนี้';

  @override
  String get chatMessagePinConfirm => 'ปักหมุด';

  @override
  String get chatMessagePinConfirmDescription =>
      'ปักหมุดข้อความนี้ในช่องเพื่อให้ทุกคนเห็น';

  @override
  String get chatMessageUnpinConfirmTitle => 'เลิกปักหมุดข้อความ';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'ส่งรายการปักหมุดนี้ย้อนเวลากลับไปไหม';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username ปักหมุด $messageLink ไว้ในช่องนี้ ดู $allPinsLink';
  }

  @override
  String get systemPinMessageMessageLink => 'ข้อความ';

  @override
  String get systemPinMessageAllPinsLink => 'ข้อความที่ปักหมุดทั้งหมด';

  @override
  String get channelPinsEmptyTitle => 'ไม่มีข้อความปักหมุด';

  @override
  String get channelPinsEmptyDescription => 'ข้อความที่ปักหมุดจะแสดงที่นี่';

  @override
  String get channelDetailsFallbackTitle => 'รายละเอียด';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'กลุ่ม DM · สมาชิก $count คน';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'ปิดการสนทนากับ $name หรือไม่?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'ออกจาก $name ไหม';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'การตั้งค่าช่อง';

  @override
  String get channelDetailsGroupSettingsTitle => 'ตั้งค่ากลุ่ม';

  @override
  String get channelDetailsDmSettingsTitle => 'การตั้งค่าข้อความส่วนตัว';

  @override
  String get channelDetailsInvitePeople => 'เชิญผู้คน';

  @override
  String get channelDetailsCopyLink => 'คัดลอกลิงก์';

  @override
  String get channelMenuCopyChannelLink => 'คัดลอกลิงก์ช่อง';

  @override
  String get channelMenuCopyRedirectLink => 'คัดลอกลิงก์เปลี่ยนเส้นทาง';

  @override
  String get channelDetailsAddFriendsToGroup => 'เพิ่มเพื่อนเข้ากลุ่ม';

  @override
  String get channelDetailsGroupInvites => 'คำเชิญกลุ่ม';

  @override
  String get channelDetailsEditChannel => 'แก้ไขช่อง';

  @override
  String get channelDetailsDeleteChannel => 'ลบช่อง';

  @override
  String get channelSettingsEditCategory => 'แก้ไขหมวดหมู่';

  @override
  String get channelSettingsTabOverview => 'ภาพรวม';

  @override
  String get channelSettingsTabPermissions => 'สิทธิ์';

  @override
  String get channelSettingsTabInvites => 'คำเชิญ';

  @override
  String get channelSettingsTabWebhooks => 'Webhook';

  @override
  String get channelSettingsDeleteChannel => 'ลบช่อง';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $channelName นี้? การดำเนินการนี้ไม่สามารถย้อนกลับได้';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $categoryName การดำเนินการนี้จะไม่สามารถย้อนกลับได้';
  }

  @override
  String get channelSettingsDeleteCategory => 'ลบหมวดหมู่';

  @override
  String get channelSettingsChannelUpdated => 'อัปเดตช่องแล้ว';

  @override
  String get channelSettingsChannelName => 'ชื่อช่อง';

  @override
  String get channelSettingsCategoryName => 'ชื่อหมวดหมู่';

  @override
  String get channelSettingsMyCategory => 'หมวดหมู่ของฉัน';

  @override
  String get categoryExpandCategory => 'ขยายหมวดหมู่';

  @override
  String get categoryCollapseCategory => 'ยุบหมวดหมู่';

  @override
  String get categoryExpandAllCategories => 'ขยายหมวดหมู่ทั้งหมด';

  @override
  String get categoryCollapseAllCategories => 'ยุบหมวดหมู่ทั้งหมด';

  @override
  String get categoryMuteCategory => 'ปิดเสียงหมวดหมู่นี้';

  @override
  String get categoryUnmuteCategory => 'เลิกปิดเสียงหมวดหมู่';

  @override
  String get categoryCopyCategoryId => 'คัดลอก ID หมวดหมู่';

  @override
  String get categoryIdCopied => 'คัดลอก ID หมวดหมู่แล้ว';

  @override
  String get channelSettingsChannelNamePlaceholder => 'ทั่วไป';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'หัวข้อ';

  @override
  String get channelSettingsTopicPlaceholder => 'เพิ่มหัวข้อในช่องนี้';

  @override
  String get channelSettingsInsertEmoji => 'แทรกอิโมจิ';

  @override
  String get channelSettingsTopicTooLongTitle => 'หัวข้อช่องยาวเกินไป';

  @override
  String get channelSettingsTopicTooLongMessage => 'ย่อหัวข้อแล้วลองอีกครั้ง';

  @override
  String get channelSettingsSlowmode => 'โหมดจำกัดเวลา';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'รอระหว่างข้อความ \"$bypassSlowmodePermissionLabel\" สามารถข้ามได้';
  }

  @override
  String get channelSettingsSlowmodeOff => 'ปิด';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds วินาที';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes นาที';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours ชั่วโมง';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute นาที';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour ชั่วโมง';
  }

  @override
  String get channelSettingsVoiceQuality => 'คุณภาพเสียง';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'บิตเรตที่สูงขึ้น = คุณภาพดีขึ้นและใช้แบนด์วิธมากขึ้น';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'จำกัดจำนวนผู้เข้าร่วม';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'จำนวนสมาชิกสูงสุดที่เข้าร่วมได้พร้อมกัน 0 หมายถึงไม่จำกัด';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ผู้เข้าร่วม',
      one: '$count ผู้เข้าร่วม',
      zero: '∞ ไม่จำกัด',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'ขีดจำกัดการเชื่อมต่อ';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'จำนวนการเชื่อมต่อสูงสุดที่สมาชิกหนึ่งคนสามารถใช้งานได้ในช่องนี้';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การเชื่อมต่อ',
      one: '$count การเชื่อมต่อ',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'ภูมิภาคเสียง';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'เลือกภูมิภาคเสียงสำหรับช่องนี้ ภูมิภาคอัตโนมัติจะใช้ภูมิภาคที่ใกล้ที่สุด';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'อัตโนมัติ';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'ไม่สามารถโหลดภูมิภาคเสียงได้';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'ลองอีกครั้งในอีกสักครู่';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'เปลี่ยนการตั้งค่าระดับ $scopeLevel สำหรับช่องนี้ เนื้อหาสำหรับผู้ใหญ่จะแสดงหลังประตูทางเข้า';
  }

  @override
  String get channelSettingsMatureContentInherit => 'สืบทอด';

  @override
  String get channelSettingsMatureContentOn => 'เปิด';

  @override
  String get channelSettingsMatureContentOff => 'ปิด';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'ตั้งค่าช่องนี้สำหรับเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'เปิดช่องทางนี้ให้แสดงเนื้อหาสำหรับผู้ใหญ่ได้';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'สืบทอดมาจาก $inheritedSourceLabel: เปิด';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'สืบทอดมาจาก $inheritedSourceLabel: ปิด';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'หมวดหมู่';

  @override
  String get channelSettingsMatureContentCommunityScope => 'คอมมูนิตี้';

  @override
  String get channelSettingsContentWarningToggle =>
      'แสดงคำเตือนเนื้อหาในช่องนี้';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'เปิดการแจ้งเตือนเพื่อขอความยินยอมก่อนเข้าสู่แชนเนลนี้';

  @override
  String get channelSettingsContentWarningText => 'ข้อความเตือนที่กำหนดเอง';

  @override
  String get channelSettingsContentWarningDefault => 'มีเนื้อหาที่ละเอียดอ่อน';

  @override
  String get channelSettingsUnknownRole => 'บทบาทที่ไม่รู้จัก';

  @override
  String get channelSettingsUnknownUser => 'ผู้ใช้ที่ไม่รู้จัก';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'การตั้งค่าการเข้าถึง';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'แก้ไขสิทธิ์สำหรับ $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'กลับไปที่การตั้งค่าสิทธิ์';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'ตั้งค่าการเข้าถึงพื้นฐานสำหรับช่องนี้';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'กำหนดการตั้งค่าเฉพาะสำหรับบทบาทนี้';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'กำหนดการตั้งค่าเฉพาะสำหรับสมาชิกนี้';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'ค้นหาสิทธิ์…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'อัปเดตการเข้าถึงช่องแล้ว';

  @override
  String get channelSettingsPermissionsTitle => 'การควบคุมการเข้าถึง';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'ช่องนี้ซิงค์กับหมวดหมู่หลัก ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'ช่องนี้ไม่ได้ซิงค์กับหมวดหมู่หลัก ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory => 'ซิงค์กับหมวดหมู่';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'ช่องซิงค์กับหมวดหมู่หลักแล้ว';

  @override
  String get channelSettingsPermissionsAddOverride => 'เพิ่มการตั้งค่าเฉพาะ';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'ค้นหาบทบาทหรือสมาชิก…';

  @override
  String get channelSettingsDeleteInvite => 'ลบคำเชิญ';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'ลบคำเชิญนี้ใช่หรือไม่ การดำเนินการนี้จะยกเลิกไม่ได้';

  @override
  String get channelSettingsCopyInviteCode => 'คัดลอกรหัสเชิญ';

  @override
  String get channelSettingsCopyInviteUrl => 'คัดลอก URL คำเชิญ';

  @override
  String get channelSettingsWebhookCreated => 'สร้าง webhook แล้ว';

  @override
  String get channelSettingsWebhookCreateFailed => 'สร้าง webhook ไม่สำเร็จ';

  @override
  String get channelSettingsCreateWebhook => 'สร้าง webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'จัดการลิงก์เชิญสำหรับช่องนี้';

  @override
  String get channelSettingsInvitesCreate => 'สร้างคำเชิญ';

  @override
  String get channelSettingsInvitesEmpty => 'ไม่มีลิงก์เชิญ';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'ช่องนี้ยังไม่มีลิงก์เชิญ สร้างลิงก์เพื่อเชิญผู้คนมาที่ช่องนี้';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'เกิดข้อผิดพลาดในการโหลดลิงก์เชิญสำหรับช่องนี้ ลองอีกครั้ง';

  @override
  String get channelSettingsWebhooksDescription =>
      'จัดการ webhook ขาเข้าที่สามารถโพสต์ข้อความในช่องนี้ได้';

  @override
  String get channelSettingsWebhooksEmpty => 'ไม่มี webhook';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'ยังไม่มีการตั้งค่า webhook สำหรับช่องนี้ สร้าง webhook เพื่อให้แอปพลิเคชันภายนอกสามารถโพสต์ข้อความได้';

  @override
  String get channelSettingsWebhooksUnsupported => 'ช่องนี้ไม่รองรับ webhook';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'คุณต้องมีสิทธิ์ \"$permission\" เพื่อดูและแก้ไขเว็บฮุกสำหรับช่องนี้';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => 'โหลด webhook ไม่สำเร็จ';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'เกิดข้อผิดพลาดในการโหลด webhook สำหรับช่องนี้ ลองอีกครั้ง';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'สร้างโดย $creator เมื่อ $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'รูปโปรไฟล์';

  @override
  String get channelSettingsWebhooksUploadImage => 'อัปโหลดรูปภาพ';

  @override
  String get channelSettingsWebhooksRemove => 'ลบ';

  @override
  String get channelSettingsWebhooksName => 'ชื่อ';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'ชื่อ webhook';

  @override
  String get channelSettingsWebhooksChannel => 'ช่อง';

  @override
  String get channelSettingsWebhooksUrl => 'URL ของ webhook';

  @override
  String get channelSettingsWebhooksCopyUrl => 'คัดลอก URL ของ webhook';

  @override
  String get channelSettingsWebhooksDelete => 'ลบ webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'ไม่สามารถลบ webhook นี้ได้';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'ลบ webhook นี้หรือไม่? การดำเนินการนี้ไม่สามารถยกเลิกได้';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'ลองอีกครั้งในอีกสักครู่';

  @override
  String get channelMenuOpenChat => 'เปิดแชท';

  @override
  String get channelMenuDuplicateChannel => 'ทำซ้ำช่อง';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'ช่องใหม่จะใช้สิทธิ์เดียวกับ $channelName';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'ช่องเสียงใหม่จะใช้สิทธิ์ จำนวนผู้ใช้สูงสุด และบิตเรตเดียวกับ $channelName';
  }

  @override
  String get channelMenuMoveToCategory => 'ย้ายไปยังหมวดหมู่';

  @override
  String get channelMenuNoCategory => 'ไม่มีหมวดหมู่';

  @override
  String get channelMoveCategoryFullTitle => 'หมวดหมู่เต็ม';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'หมวดหมู่นี้มีช่องครบตามจำนวนสูงสุดที่ $maxChannelsPerCategory ช่องแล้ว';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'รีเซ็ตสถานะข้อตกลงเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'ลบข้อความของคุณในช่องนี้ใช่หรือไม่';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'ข้อความทั้งหมดที่คุณเคยส่งในช่องนี้จะถูกลบอย่างถาวร การดำเนินการนี้ไม่สามารถเลิกทำได้';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'ลบข้อความของฉัน';

  @override
  String get channelMenuDeletedYourMessages => 'ลบข้อความของคุณแล้ว';

  @override
  String get channelMenuCouldNotDeleteYourMessages => 'ลบข้อความของคุณไม่ได้';

  @override
  String get channelDetailsSystemMessage => 'ข้อความระบบ';

  @override
  String get channelDetailsTextChannel => 'ช่องข้อความ';

  @override
  String get channelDetailsVoiceChannel => 'ช่องเสียง';

  @override
  String get channelDetailsCategory => 'หมวดหมู่';

  @override
  String get channelDetailsLinkChannel => 'ลิงก์ช่อง';

  @override
  String get channelDetailsGenericChannel => 'ช่อง';

  @override
  String get channelDetailsMutedConversation => 'ปิดเสียงการสนทนา';

  @override
  String get channelDetailsUnmutedConversation => 'ยกเลิกการปิดเสียงการสนทนา';

  @override
  String get channelDetailsMutedChannel => 'ปิดเสียงช่อง';

  @override
  String get channelDetailsUnmutedChannel => 'ยกเลิกการปิดเสียงช่อง';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'อัปเดตการตั้งค่าการแจ้งเตือนแล้ว';

  @override
  String get channelDetailsTabMembers => 'สมาชิก';

  @override
  String get channelDetailsTabPins => 'ข้อความปักหมุด';

  @override
  String get channelDetailsActionMute => 'ปิดเสียง';

  @override
  String get channelDetailsActionUnmute => 'ยกเลิกปิดเสียง';

  @override
  String get channelDetailsActionSearch => 'ค้นหา';

  @override
  String get channelDetailsActionMore => 'เพิ่มเติม';

  @override
  String get channelDetailsMembersEmptyTitle => 'ไม่มีสมาชิกให้แสดง';

  @override
  String get channelDetailsMembersEmptyBody =>
      'สมาชิกจะปรากฏที่นี่เมื่อข้อมูลชุมชนโหลดเสร็จแล้ว';

  @override
  String get memberListPermissionDeniedTitle =>
      'คุณไม่สามารถดูรายชื่อสมาชิกได้';

  @override
  String get memberListPermissionDeniedBody =>
      'คุณไม่สามารถดูสมาชิกของช่องนี้ในคอมมูนิตี้นี้ได้';

  @override
  String get memberListUnavailableTitle => 'ไม่สามารถดูรายชื่อสมาชิกได้';

  @override
  String get memberListUnavailableBody =>
      'ขณะนี้ยังไม่สามารถดูรายชื่อสมาชิกในคอมมูนิตี้นี้ได้';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'ไม่สามารถโหลดหมุดได้';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'สมาชิกที่มีสิทธิ์ \"ปักหมุดข้อความ\" สามารถปักหมุดข้อความเพื่อให้ทุกคนเห็นได้';

  @override
  String get channelDetailsPinsDmEndHint =>
      'คุณสามารถปักหมุดข้อความในบทสนทนานี้เพื่อให้ทุกคนเห็นได้';

  @override
  String get channelDetailsPinsEndReached => 'คุณดูจนหมดแล้ว';

  @override
  String get channelHeaderPinnedMessages => 'ข้อความปักหมุด';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'ข้อความปักหมุด, ที่ยังไม่ได้อ่าน';

  @override
  String get channelHeaderMemberList => 'รายชื่อสมาชิก';

  @override
  String get channelHeaderInbox => 'กล่องข้อความ';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'การตั้งค่าการแจ้งเตือน, ปิดเสียง';

  @override
  String get channelHeaderOpenDetails => 'เปิดรายละเอียดช่อง';

  @override
  String get channelDetailsSearchTitle => 'ค้นหา';

  @override
  String get channelDetailsSearchHint => 'ค้นหาข้อความ';

  @override
  String get channelDetailsSearchFilterFrom => 'จาก';

  @override
  String get channelDetailsSearchFilterHas => 'มี';

  @override
  String get channelDetailsSearchFilterIn => 'ใน';

  @override
  String get channelDetailsSearchFilterMentions => 'การกล่าวถึง';

  @override
  String get channelDetailsSearchFilterMore => 'เพิ่มเติม';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'ใช้งานอยู่';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count ช่อง';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count ผู้ใช้';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'ผู้ใช้';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'บอท';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'เว็บฮุก';

  @override
  String get channelDetailsSearchFilterByChannel => 'กรองตามช่อง';

  @override
  String get channelDetailsSearchChannelsHint => 'ค้นหาช่อง';

  @override
  String get channelDetailsSearchChannelsEmpty => 'ไม่พบช่อง';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'ปักหมุด';

  @override
  String get channelDetailsSearchPinnedTrue => 'ปักหมุดเท่านั้น';

  @override
  String get channelDetailsSearchPinnedFalse => 'ไม่รวมรายการปักหมุด';

  @override
  String get channelDetailsSearchClearFilter => 'ล้าง';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'ประเภทผู้เขียน';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'วันที่';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'โหมดวันที่';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'เลือกวันที่';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'ลิงก์โฮสต์';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'ชื่อไฟล์มีคำว่า';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'นามสกุลไฟล์';

  @override
  String get channelDetailsSearchContentPoll => 'โพล';

  @override
  String get channelDetailsSearchContentPollDescription => 'ข้อความที่มีโพล';

  @override
  String get channelDetailsSearchContentForward => 'ส่งต่อ';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'ข้อความที่ส่งต่อ';

  @override
  String get channelDetailsSearchFilterSort => 'จัดเรียง';

  @override
  String get channelHeaderSearchFiltersTitle => 'ตัวกรองการค้นหา';

  @override
  String get channelHeaderSearchRecentTitle => 'การค้นหาล่าสุด';

  @override
  String get channelHeaderSearchUsersTitle => 'ผู้ใช้';

  @override
  String get channelHeaderSearchChannelsTitle => 'ช่อง';

  @override
  String get channelHeaderSearchValuesTitle => 'ค่า';

  @override
  String get channelHeaderSearchDatesTitle => 'วันที่';

  @override
  String get channelHeaderSearchDefaultBadge => 'ค่าเริ่มต้น';

  @override
  String get channelHeaderSearchClearHistory => 'ล้าง';

  @override
  String get channelSearchRemoveRecent => 'ลบออกจากการค้นหาล่าสุด';

  @override
  String get channelSearchFiltersButton => 'ตัวกรอง';

  @override
  String get channelSearchFilterMenuTitle => 'กรองผลลัพธ์';

  @override
  String get channelSearchFilterFromLabel => 'จากบุคคลที่ระบุ';

  @override
  String get channelSearchFilterMentionsLabel => 'กล่าวถึงบุคคลที่ระบุ';

  @override
  String get channelSearchFilterHasLabel => 'มีลิงก์ ไฟล์ หรือเนื้อหาฝัง';

  @override
  String get channelSearchFilterInLabel => 'ในช่องที่ระบุ';

  @override
  String get channelSearchFilterDuringLabel => 'ส่งในวันที่ระบุ';

  @override
  String get channelSearchFilterBeforeLabel => 'ส่งก่อนวันที่ระบุ';

  @override
  String get channelSearchFilterAfterLabel => 'ส่งหลังวันที่ระบุ';

  @override
  String get channelSearchFilterPinnedLabel => 'ปักหมุดหรือไม่ได้ปักหมุด';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'ตามประเภทผู้เขียน';

  @override
  String get channelSearchDateToday => 'วันนี้';

  @override
  String get channelSearchDateYesterday => 'เมื่อวานนี้';

  @override
  String get channelSearchTabMessages => 'ข้อความ';

  @override
  String get channelSearchTabImages => 'รูปภาพ';

  @override
  String get channelSearchTabPins => 'ข้อความปักหมุด';

  @override
  String get channelSearchTabLinks => 'ลิงก์';

  @override
  String get channelSearchTabFiles => 'ไฟล์';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'ผู้ใช้';

  @override
  String get channelHeaderSearchFilterDescMentions => 'ผู้ใช้';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'ลิงก์, ไฟล์แนบ, รูปภาพ, วิดีโอ, เสียง, ไฟล์, สติกเกอร์, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'วันที่หรือช่วงวันที่';

  @override
  String get channelHeaderSearchFilterDescOn => 'วันที่หรือช่วงวันที่';

  @override
  String get channelHeaderSearchFilterDescDuring => 'วันที่หรือช่วงวันที่';

  @override
  String get channelHeaderSearchFilterDescAfter => 'วันที่หรือช่วงวันที่';

  @override
  String get channelHeaderSearchFilterDescIn => 'ช่อง';

  @override
  String get channelHeaderSearchFilterDescPinned => 'จริงหรือไม่จริง';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'ผู้ใช้, บอท หรือเว็บฮุค';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'โฮสต์เนม เช่น example.com';

  @override
  String get channelHeaderSearchFilterDescFileName => 'ส่วนหนึ่งของชื่อไฟล์แนบ';

  @override
  String get channelHeaderSearchFilterDescFileType => 'นามสกุลไฟล์ เช่น png';

  @override
  String get channelHeaderSearchFilterDescSort =>
      'เวลาที่โพสต์ หรือ ความเกี่ยวข้อง';

  @override
  String get channelHeaderSearchFilterDescOrder =>
      'จากน้อยไปมาก หรือ จากมากไปน้อย';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ผลลัพธ์',
      one: '$countString ผลลัพธ์',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'กรองตามผู้ใช้';

  @override
  String get channelDetailsSearchFilterByContent => 'กรองตามเนื้อหา';

  @override
  String get channelDetailsSearchSortBy => 'เรียงผลลัพธ์ตาม';

  @override
  String get channelDetailsSearchIn => 'ค้นหาใน';

  @override
  String get channelDetailsSearchEmptyTitle => 'ค้นหาในบทสนทนานี้';

  @override
  String get channelDetailsSearchEmptyBody =>
      'พิมพ์ข้อความ ผู้เขียน หรือตัวกรองเนื้อหาเพื่อค้นหาข้อความ';

  @override
  String get channelDetailsSearchIndexingTitle => 'กำลังจัดทำดัชนีข้อความ';

  @override
  String get channelDetailsSearchIndexingBody =>
      'ลองใหม่อีกครั้งในไม่ช้าเมื่อการค้นหาเสร็จสิ้นการจัดทำดัชนีขอบเขตนี้';

  @override
  String get channelDetailsSearchNoResultsTitle => 'ไม่พบผลลัพธ์';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'ลองใช้คำค้นหาหรือตัวกรองอื่น';

  @override
  String get channelDetailsMembersOnline => 'ออนไลน์';

  @override
  String get channelDetailsMembersOffline => 'ออฟไลน์';

  @override
  String get channelDetailsMemberYou => 'คุณ';

  @override
  String get channelDetailsSearchUsersHint => 'ค้นหาผู้ใช้';

  @override
  String get channelDetailsSearchUsersTypeToSearch => 'พิมพ์เพื่อค้นหาสมาชิก';

  @override
  String get channelDetailsSearchUsersEmpty => 'ไม่พบผู้ใช้';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'ไม่มีผู้ใช้ให้เลือก';

  @override
  String get channelDetailsDone => 'เสร็จสิ้น';

  @override
  String get channelDetailsHasFilterPrompt => 'แสดงข้อความที่มี:';

  @override
  String get channelDetailsRetry => 'ลองอีกครั้ง';

  @override
  String get channelDetailsPinnedMessageTitle => 'ข้อความปักหมุด';

  @override
  String get channelDetailsSearchResultTitle => 'ผลการค้นหา';

  @override
  String get channelDetailsJumpToMessage => 'ไปยังข้อความ';

  @override
  String get channelDetailsUnpinMessage => 'เลิกปักหมุดข้อความ';

  @override
  String get channelDetailsCopyMessageLink => 'คัดลอกลิงก์ข้อความ';

  @override
  String get channelDetailsCopyMessageId => 'คัดลอก ID ข้อความ';

  @override
  String get channelDetailsMessageUnpinned => 'เลิกปักหมุดข้อความแล้ว';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'คอมมูนิตี้ปัจจุบัน';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'ข้อความส่วนตัวปัจจุบัน';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'ทุกคอมมูนิตี้';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'เฉพาะข้อความส่วนตัว';

  @override
  String get channelDetailsSearchScopeAllDms => 'ข้อความส่วนตัวทั้งหมด';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'เฉพาะข้อความส่วนตัวที่เปิดอยู่';

  @override
  String get channelDetailsSearchScopeOpenDms => 'ข้อความส่วนตัวที่เปิดอยู่';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'ข้อความส่วนตัวทั้งหมด + คอมมูนิตี้';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'ข้อความส่วนตัวที่เปิดอยู่ + คอมมูนิตี้';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'ค้นหาเฉพาะในคอมมูนิตี้ปัจจุบัน';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'ค้นหาเฉพาะในข้อความส่วนตัวปัจจุบัน';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'ในทุกชุมชนที่คุณอยู่';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'เฉพาะข้อความส่วนตัวทั้งหมดที่คุณเคยเข้าร่วม';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'ในข้อความส่วนตัวทั้งหมดที่คุณเคยเข้าร่วม';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'ในข้อความส่วนตัวทั้งหมดที่คุณเปิดอยู่เท่านั้น';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'ใน DM ทั้งหมดที่คุณเปิดอยู่';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'ในทุกข้อความส่วนตัวที่คุณเคยมี + ทุกชุมชนที่คุณอยู่ในปัจจุบัน';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'ใน DM ทั้งหมดที่คุณเปิดอยู่ + ในทุกชุมชนที่คุณเป็นสมาชิก';

  @override
  String get channelDetailsSearchSortNewest => 'ใหม่สุดขึ้นก่อน';

  @override
  String get channelDetailsSearchSortOldest => 'เก่าสุดขึ้นก่อน';

  @override
  String get channelDetailsSearchSortRelevance => 'เกี่ยวข้องมากที่สุด';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'แสดงข้อความล่าสุดก่อน';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'แสดงข้อความเก่าสุดก่อน';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'แสดงข้อความที่เกี่ยวข้องมากที่สุดก่อน';

  @override
  String get channelDetailsSearchContentImage => 'อัปโหลดรูปภาพ';

  @override
  String get channelDetailsSearchContentVideo => 'อัปโหลดวิดีโอ';

  @override
  String get channelDetailsSearchContentAudio => 'อัปโหลดเสียง';

  @override
  String get channelDetailsSearchContentFile => 'อัปโหลดไฟล์';

  @override
  String get channelDetailsSearchContentLink => 'ลิงก์';

  @override
  String get channelDetailsSearchContentEmbed =>
      'ตัวอย่างลิงก์หรือเนื้อหาที่ฝัง';

  @override
  String get channelDetailsSearchContentSticker => 'สติกเกอร์';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'เฉพาะไฟล์รูปภาพที่อัปโหลด';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'เฉพาะไฟล์วิดีโอที่อัปโหลด';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'เฉพาะไฟล์เสียงที่อัปโหลด';

  @override
  String get channelDetailsSearchContentFileDescription => 'ไฟล์แนบที่อัปโหลด';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL ที่พิมพ์ไว้ในเนื้อหาข้อความ';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'ตัวอย่างลิงก์ที่ดึงมาแล้วและการฝังเนื้อหาแบบสมบูรณ์ ไม่ใช่ไฟล์ที่อัปโหลด';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'สติกเกอร์ที่แนบกับข้อความ';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count ประเภท';
  }

  @override
  String get personalNotesTitle => 'บันทึกส่วนตัว';

  @override
  String get personalNotesSubtitle =>
      'พื้นที่ส่วนตัวสำหรับจดความคิดและสิ่งที่ต้องจำ';

  @override
  String groupDmWelcome(String displayName) {
    return 'ยินดีต้อนรับสู่ $displayName เพิ่มเพื่อนเพื่อเริ่มกลุ่มกันเลย';
  }

  @override
  String get groupDmWelcomeEditGroup => 'แก้ไขกลุ่ม';

  @override
  String get groupDmWelcomeAddFriends => 'เพิ่มเพื่อนเข้ากลุ่ม';

  @override
  String get dmGroupInvites => 'คำเชิญ';

  @override
  String get groupDmEditTitle => 'แก้ไขกลุ่ม';

  @override
  String get groupDmGroupName => 'ชื่อกลุ่ม';

  @override
  String get groupDmMyGroup => 'กลุ่มของฉัน';

  @override
  String get groupDmGroupNameMaxLength => 'ชื่อกลุ่มต้องไม่เกิน 100 ตัวอักษร';

  @override
  String get groupDmGroupIcon => 'ไอคอนกลุ่ม';

  @override
  String get groupDmUploadIcon => 'อัปโหลดไอคอน';

  @override
  String get groupDmChangeIcon => 'เปลี่ยนไอคอน';

  @override
  String get groupDmRemoveIcon => 'ลบไอคอน';

  @override
  String get groupDmUpdated => 'อัปเดตกลุ่มแล้ว';

  @override
  String get groupDmUpdateFailed => 'อัปเดตกลุ่มไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'ไม่รองรับไอคอนแบบเคลื่อนไหว ใช้ภาพนิ่งแทน';

  @override
  String get groupDmAnimatedIconNotSupportedTitle => 'ไม่รองรับไอคอนเคลื่อนไหว';

  @override
  String get groupDmIconFileTooLargeTitle => 'ไฟล์ไอคอนมีขนาดใหญ่เกินไป';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'ไฟล์ไอคอนใหญ่เกินไป เลือกไฟล์ที่มีขนาดเล็กกว่า $maxSize';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'รูปแบบไอคอนที่ไม่รองรับ';

  @override
  String get groupDmUnsupportedIconFormatBody => 'ไม่รองรับประเภทไฟล์นี้';

  @override
  String get groupDmInvalidImage => 'รูปภาพไม่ถูกต้อง';

  @override
  String get groupDmInvalidImageBody => 'รูปภาพนี้ไม่ถูกต้อง ลองใช้รูปอื่น';

  @override
  String get groupDmAddFriends => 'เพิ่ม';

  @override
  String get groupDmOrSendInvite => 'หรือส่งคำเชิญให้เพื่อน:';

  @override
  String get groupDmGenerateInviteLink => 'สร้างลิงก์เชิญ';

  @override
  String get groupDmCreateInvite => 'สร้าง';

  @override
  String get groupDmInviteExpires24Hours => 'คำเชิญจะหมดอายุใน 24 ชั่วโมง';

  @override
  String get groupDmAddFriendFailed =>
      'เพิ่มเพื่อนคนนี้เข้ากลุ่มไม่ได้ โปรดลองอีกครั้ง';

  @override
  String get groupDmGroupFull =>
      'กลุ่มนี้เต็มแล้ว นำสมาชิกบางคนออกก่อนจึงจะเพิ่มคนอื่นได้';

  @override
  String get groupDmRateLimited =>
      'คุณกำลังดำเนินการเร็วเกินไป โปรดรอสักครู่แล้วลองอีกครั้ง';

  @override
  String get groupDmCreateInviteFailedBody =>
      'สร้างลิงก์เชิญไม่ได้ โปรดลองอีกครั้ง';

  @override
  String get guildNavbarCreateInviteFailed =>
      'สร้างลิงก์เชิญไม่สำเร็จ โปรดลองอีกครั้ง';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'คุณไม่มีสิทธิ์สร้างคำเชิญในช่องนี้';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'ชุมชนนี้ถึงขีดจำกัดการเชิญแล้ว';

  @override
  String get groupDmCopyInviteFailed => 'คัดลอกลิงก์เชิญไม่สำเร็จ';

  @override
  String get groupDmInvitesOwnerOnly =>
      'เฉพาะเจ้าของกลุ่มเท่านั้นที่จัดการคำเชิญได้';

  @override
  String get groupDmNoInvitesCreated => 'ยังไม่มีคำเชิญ';

  @override
  String get groupDmLoadingInvites => 'กำลังโหลดคำเชิญ...';

  @override
  String get groupDmInvitesLoadFailed => 'โหลดคำเชิญไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'เพิกถอนคำเชิญนี้ใช่ไหม การดำเนินการนี้จะย้อนกลับไม่ได้';

  @override
  String get groupDmInviteRevoked => 'ยกเลิกคำเชิญแล้ว';

  @override
  String get groupDmRemoveFromGroup => 'นำออกจากกลุ่ม';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'นำ $userName ออกจากกลุ่มใช่หรือไม่';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'ลบ';

  @override
  String get groupDmRemovedFromGroup => 'นำออกจากกลุ่มแล้ว';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName ยังอยู่ในกลุ่ม โปรดลองอีกครั้งในอีกสักครู่';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'สร้างโดย $name หมดอายุใน $time';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'นี่คือจุดเริ่มต้นของ $channelName';
  }

  @override
  String get personalNotesComposerHint => 'ส่งข้อความถึงตัวเอง';

  @override
  String channelComposerHint(String channelName) {
    return 'ส่งข้อความไปยัง #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'ส่งข้อความไปยัง @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'ส่งข้อความไปยัง $groupName';
  }

  @override
  String get groupDmComposerHint => 'กลุ่มข้อความ';

  @override
  String get composerHint => 'ข้อความ';

  @override
  String get composerOpenExpressionPicker => 'เปิดตัวเลือกอิโมจิ';

  @override
  String get composerShowKeyboard => 'แสดงแป้นพิมพ์';

  @override
  String get composerCloseAttachmentPanel => 'ปิดตัวเลือกไฟล์แนบ';

  @override
  String get composerSendMessage => 'ส่งข้อความ';

  @override
  String get chatAttachmentPanelPhotos => 'รูปภาพ';

  @override
  String get chatAttachmentPanelFiles => 'ไฟล์';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'จำเป็นต้องเข้าถึงคลังรูปภาพ';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'อนุญาตให้เข้าถึงคลังรูปภาพเพื่อเรียกดูและแนบรูปภาพและวิดีโอล่าสุด';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'เปิดการตั้งค่า';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'จะแสดงเฉพาะรูปภาพและวิดีโอที่คุณเลือกแชร์ไว้ที่นี่';

  @override
  String get chatAttachmentLibraryLimitedManage => 'จัดการ';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', กำลังส่ง';

  @override
  String get messageAccessibilityFailedSuffix => ', ส่งไม่สำเร็จ';

  @override
  String get messageAccessibilityAttachmentSummary => 'ไฟล์แนบ';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return 'ไฟล์แนบ $count รายการ';
  }

  @override
  String get messageAccessibilityImageSummary => 'รูปภาพ';

  @override
  String get messageAccessibilityVideoSummary => 'วิดีโอ';

  @override
  String get messageAccessibilityAudioSummary => 'ไฟล์เสียง';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'สติกเกอร์ $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'ไฟล์ $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'ไฟล์แนบที่ถูกซ่อน';

  @override
  String get messageAccessibilityEmbedSummary => 'การฝัง';

  @override
  String get messageAccessibilityEmptySummary => 'ข้อความ';

  @override
  String get personalNotesPrivateSpace => 'พื้นที่ส่วนตัวของคุณ';

  @override
  String get purgePersonalNotes => 'ล้างบันทึกส่วนตัว';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'การดำเนินการนี้จะลบข้อความและไฟล์แนบทั้งหมดในบันทึกส่วนตัวของคุณอย่างถาวร ซึ่งไม่สามารถยกเลิกได้';

  @override
  String get purgePersonalNotesConfirmButton => 'ล้าง';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'ล้างข้อความ $count รายการออกจากบันทึกส่วนตัวแล้ว';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'บันทึกส่วนตัวว่างเปล่าอยู่แล้ว';

  @override
  String get purgePersonalNotesFailed => 'ไม่สามารถล้างบันทึกส่วนตัวได้';

  @override
  String get userSettingsGroupYourAccount => 'บัญชีของคุณ';

  @override
  String get userSettingsGroupBilling => 'การเรียกเก็บเงิน';

  @override
  String get userSettingsGroupApplication => 'แอปพลิเคชัน';

  @override
  String get userSettingsGroupDeveloper => 'นักพัฒนา';

  @override
  String get userSettingsGroupStaffOnly => 'เฉพาะทีมงาน';

  @override
  String get userSettingsSearchPlaceholder => 'ค้นหาการตั้งค่า...';

  @override
  String get userSettingsSearchClear => 'ล้างการค้นหา';

  @override
  String get userSettingsSearchNoResults => 'ไม่พบการตั้งค่า';

  @override
  String get userSettingsCopyLinkToSection => 'คัดลอกลิงก์ไปยังส่วน';

  @override
  String get userSettingsCopyLinkToPage => 'คัดลอกลิงก์ไปยังหน้า';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'หน้า $productName';
  }

  @override
  String get userSettingsNavProfile => 'โปรไฟล์';

  @override
  String get userSettingsNavSecurityLogin => 'ความปลอดภัยและการเข้าสู่ระบบ';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'ของขวัญ';

  @override
  String get giftSettingsClaimAccountTitle => 'ยืนยันบัญชีของคุณ';

  @override
  String get giftSettingsClaimAccountDescription =>
      'ยืนยันบัญชีของคุณเพื่อรับหรือจัดการรหัสของขวัญ Plutonium';

  @override
  String get giftSettingsRedeemTitle => 'แลกของขวัญ';

  @override
  String get giftSettingsRedeemDescription =>
      'กรอกรหัสของขวัญเพื่อรับ Plutonium สำหรับบัญชีของคุณ';

  @override
  String get giftSettingsRedeemPlaceholder => 'ป้อนรหัสของขวัญ…';

  @override
  String get giftSettingsRedeemButton => 'แลก';

  @override
  String get giftSettingsRedeemSuccess =>
      'แลกรับของขวัญสำเร็จแล้ว ขอให้สนุกกับ Plutonium นะ';

  @override
  String get giftSettingsPurchasedTitle => 'ของขวัญที่ซื้อแล้ว';

  @override
  String get giftSettingsPurchasedDescription =>
      'จัดการโค้ดของขวัญ Plutonium ที่คุณซื้อไปแล้ว แชร์ลิงก์ของขวัญให้คนพิเศษ หรือแลกรับด้วยตัวเอง!';

  @override
  String get giftSettingsEmptyTitle => 'ยังไม่มีของขวัญ';

  @override
  String get giftSettingsEmptyDescription =>
      'ซื้อของขวัญ Plutonium จากแท็บ Plutonium เพื่อแชร์กับเพื่อนๆ';

  @override
  String get giftSettingsGoToPlutonium => 'ไปที่ Plutonium';

  @override
  String get giftSettingsLoadFailedTitle => 'โหลดคลังของขวัญไม่สำเร็จ';

  @override
  String get giftSettingsLoadFailedDescription => 'ลองอีกครั้งในภายหลัง';

  @override
  String get giftSettingsTryAgain => 'ลองอีกครั้ง';

  @override
  String get giftSettingsGiftUrl => 'ลิงก์ของขวัญ';

  @override
  String get giftSettingsCopy => 'คัดลอก';

  @override
  String get giftSettingsCopied => 'คัดลอกแล้ว';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'ซื้อเมื่อ $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'แลกรับแล้ว $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'รับโดย $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'แลกของขวัญนี้แล้ว';

  @override
  String get giftSettingsRedeemForYourself => 'แลกให้ตัวเอง';

  @override
  String get giftSettingsShareWithFriend => 'แชร์ให้เพื่อน';

  @override
  String get premiumPlutoniumTagline =>
      'ปลดล็อกขีดจำกัดที่สูงขึ้นและฟีเจอร์พิเศษ พร้อมสนับสนุนแพลตฟอร์มการสื่อสารอิสระ';

  @override
  String get premiumPurchaseMode => 'โหมดการซื้อ';

  @override
  String get premiumForMe => 'สำหรับฉัน';

  @override
  String get premiumAsAGift => 'เป็นของขวัญ';

  @override
  String get premiumMonthly => 'รายเดือน';

  @override
  String get premiumYearly => 'รายปี';

  @override
  String get premiumPerMonth => '/ เดือน';

  @override
  String get premiumPerYear => '/ ปี';

  @override
  String get premiumOneTimePurchase => 'ซื้อครั้งเดียว';

  @override
  String get premiumSave17 => 'ประหยัด 17%';

  @override
  String get premiumUpgradeNow => 'อัปเกรดเลย';

  @override
  String get premiumBuyGift => 'ซื้อของขวัญ';

  @override
  String get premiumOneYearGift => 'ของขวัญ 1 ปี';

  @override
  String get premiumOneMonthGift => 'ของขวัญ 1 เดือน';

  @override
  String get premiumScrollPrompt =>
      'เลื่อนลงเพื่อดูสิทธิประโยชน์ทั้งหมดที่มีให้สำหรับ Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'ฟรีเทียบกับ Plutonium';

  @override
  String get premiumFreeColumn => 'ฟรี';

  @override
  String get premiumGiftSectionTitle => 'มอบ Plutonium';

  @override
  String get premiumGiftSectionDescription =>
      'มอบประสบการณ์ Plutonium ให้เพื่อนของคุณด้วยการซื้อการสมัครสมาชิกล่วงหน้า';

  @override
  String get premiumGiftBannerOne => 'คุณมีรหัสของขวัญใหม่รอคุณอยู่!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'คุณมีโค้ดของขวัญใหม่ $count รายการรอคุณอยู่!';
  }

  @override
  String get premiumViewGifts => 'ดูของขวัญ';

  @override
  String get premiumReadyToUpgrade => 'พร้อมจะอัปเกรดหรือยัง?';

  @override
  String get premiumReadyToBuyGift => 'พร้อมซื้อของขวัญหรือยัง?';

  @override
  String get premiumManageSubscription => 'จัดการการสมัครสมาชิก';

  @override
  String get premiumRedeemGiftCode => 'แลกรหัสของขวัญ';

  @override
  String get premiumGiftBadge => 'ของขวัญ';

  @override
  String get premiumCancelSubscriptionTitle => 'ยกเลิกการสมัครสมาชิกใช่หรือไม่';

  @override
  String get premiumCancelSubscriptionBody =>
      'คุณจะยังคงได้รับสิทธิประโยชน์จนถึงวันต่ออายุครั้งถัดไป จากนั้นจะมีระยะเวลาผ่อนผัน 3 วันในการสมัครสมาชิกอีกครั้งเพื่อรักษาประวัติการเป็นสมาชิกของคุณไว้';

  @override
  String get premiumCancelSubscriptionConfirm => 'ยกเลิกการสมัครสมาชิก';

  @override
  String get premiumPurchaseHistoryTitle => 'ประวัติการซื้อ';

  @override
  String get premiumPurchaseHistoryDescription =>
      'ใบแจ้งหนี้ล่าสุดของคุณ หากต้องการเปลี่ยนวิธีการชำระเงินสำหรับการสมัครใช้งานของคุณ ให้เพิ่มหรือเลือกวิธีการชำระเงินในพอร์ทัลการเรียกเก็บเงิน แล้วตั้งเป็นค่าเริ่มต้น';

  @override
  String get premiumManagePaymentMethods => 'จัดการวิธีการชำระเงิน';

  @override
  String get premiumSelfServeRefundButton => 'คืนเงินการซื้อล่าสุด';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'การซื้อถือว่าคุณยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>และ<privacy>นโยบายความเป็นส่วนตัว</privacy>',
      'terms': 'การซื้อถือว่าคุณยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>',
      'other': 'การซื้อถือว่าคุณยอมรับ<privacy>นโยบายความเป็นส่วนตัว</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'คุณได้ยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>และ<privacy>นโยบายความเป็นส่วนตัว</privacy>แล้วเมื่อทำการซื้อ',
      'terms':
          'คุณได้ยอมรับ<terms>ข้อกำหนดในการให้บริการ</terms>แล้วเมื่อทำการซื้อ',
      'other':
          'คุณได้ยอมรับ<privacy>นโยบายความเป็นส่วนตัว</privacy>แล้วเมื่อทำการซื้อ',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>ข้อกำหนดในการให้บริการ</terms>และ<privacy>นโยบายความเป็นส่วนตัว</privacy>',
      'terms': '<terms>ข้อกำหนดในการให้บริการ</terms>',
      'other': '<privacy>นโยบายความเป็นส่วนตัว</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'ใช้งานได้ถึง $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'กำลังยกเลิก';

  @override
  String premiumCancelsOn(String date) {
    return 'จะยกเลิกในวันที่ $date สิทธิประโยชน์จะยังคงใช้งานได้จนถึงตอนนั้น';
  }

  @override
  String get premiumReactivateSubscription => 'เปิดใช้งานอีกครั้ง';

  @override
  String premiumGiftedUntil(String date) {
    return 'ได้รับเป็นของขวัญจนถึงวันที่ $date จะไม่ต่ออายุอัตโนมัติ';
  }

  @override
  String get premiumGiftGraceEnded =>
      'เวลาของขวัญของคุณหมดแล้ว สมัครสมาชิกเพื่อรับ Plutonium ต่อไป';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'คุณจะถูกเรียกเก็บเงินทันที เวลาของขวัญที่เหลือของคุณจะถูกเพิ่มหลังจากช่วงเวลาที่ชำระเงินของคุณ ดังนั้นจะไม่มีการสูญเสีย';

  @override
  String get premiumComparisonFeatureColumn => 'ฟีเจอร์';

  @override
  String get premiumDisclaimerRefund =>
      'ขอคืนเงินด้วยตนเองได้ภายใน 3 วันหลังชำระเงิน และทำได้หนึ่งครั้งทุก 30 วัน การคืนเงินค่าสมัครสมาชิกจะเป็นการยกเลิกการสมัครสมาชิกด้วย ผู้ซื้อใน EU/EEA สละสิทธิ์ยกเลิกสัญญาภายใน 14 วันตอนชำระเงิน เพื่อเข้าถึงเนื้อหาได้ทันที โปรดใช้ปุ่มขอคืนเงินในแอปแทนการปฏิเสธการชำระเงินกับธนาคาร การปฏิเสธการชำระเงินอาจทำให้บัญชีของคุณถูกจำกัดอย่างถาวร Stripe เป็นผู้ดูแลการชำระเงินอย่างปลอดภัย เราไม่เห็นหมายเลขบัตรแบบเต็มของคุณ';

  @override
  String get premiumTermsOfService => 'ข้อกำหนดในการให้บริการ';

  @override
  String get premiumPrivacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get premiumCheckoutStartFailedTitle => 'ไม่สามารถเริ่มชำระเงินได้';

  @override
  String get premiumCheckoutStartFailedBody =>
      'เกิดข้อผิดพลาดขณะเริ่มต้นการชำระเงิน โปรดลองอีกครั้งในภายหลัง';

  @override
  String get premiumPlanUnavailable =>
      'แพ็กเกจนี้ไม่พร้อมใช้งาน โปรดติดต่อฝ่ายสนับสนุน';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'แพ็กเกจนี้ไม่พร้อมใช้งาน โปรดติดต่อผู้ดูแลระบบของอินสแตนซ์นี้';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'ราคาในแอปเวอร์ชันนี้สูงขึ้นเล็กน้อย เนื่องจาก $percent ของการชำระเงินแต่ละครั้งใช้เป็นต้นทุนการจัดจำหน่ายแอป';
  }

  @override
  String get premiumCompletePaymentTitle => 'ชำระเงินให้เสร็จสมบูรณ์';

  @override
  String get premiumCompletePaymentBody =>
      'คุณกำลังไปยัง Stripe เพื่อดำเนินการชำระเงินให้เสร็จสิ้น กลับไปที่ Fluxer เมื่อคุณดำเนินการเสร็จแล้ว';

  @override
  String get premiumChoosePaymentMethodTitle => 'เลือกช่องทางการชำระเงิน';

  @override
  String get premiumPixPaymentPromptDescription =>
      'ชำระเงินด้วย Pix อัตโนมัติเพื่ออนุญาตให้เรียกเก็บเงินเป็นประจำโดยตรงจากธนาคารในบราซิลของคุณ หรือเลือกใช้บัตรเพื่อป้อนข้อมูลบัตรเครดิตในหน้าถัดไปของ Stripe';

  @override
  String get premiumUsePix => 'ใช้ Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'ชำระเงินด้วย UPI เพื่อตั้งค่า e-mandate ที่เป็นไปตามข้อกำหนดของ RBI จากธนาคารอินเดียของคุณ หรือเลือกใช้บัตรเพื่อกรอกข้อมูลบัตรเครดิตในหน้าถัดไปของ Stripe';

  @override
  String get premiumUseUpi => 'ใช้ UPI';

  @override
  String get premiumUseCard => 'ใช้บัตร';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'ไม่สามารถเปิดพอร์ทัลการเรียกเก็บเงินได้';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'เกิดข้อผิดพลาดขณะเปิดพอร์ทัลการเรียกเก็บเงิน โปรดลองอีกครั้งในภายหลัง';

  @override
  String get premiumAlreadyVisionaryTitle => 'คุณเป็น Visionary อยู่แล้ว';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary มีสิทธิ์เข้าถึงถาวรอยู่แล้ว จึงไม่จำเป็นต้องสมัครสมาชิกแบบต่ออายุอัตโนมัติ คุณยังสามารถซื้อของขวัญให้ผู้อื่นได้';

  @override
  String get premiumExistingSubscriptionTitle => 'มีการสมัครสมาชิกอยู่แล้ว';

  @override
  String get premiumExistingSubscriptionBody =>
      'เราพบการสมัครใช้งาน Fluxer Plutonium ที่มีอยู่สำหรับบัญชีนี้ จัดการได้ที่พอร์ทัลการเรียกเก็บเงินที่ปลอดภัยเพื่ออัปเดตรายละเอียดการชำระเงินหรือตรวจสอบสถานะการต่ออายุ หากคุณเพิ่งชำระเงิน โปรดรอสักครู่แล้วเปิดหน้านี้อีกครั้ง';

  @override
  String get premiumPurchasesDisabledTitle => 'ไม่สามารถซื้อได้';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'การซื้อถูกปิดใช้งานสำหรับบัญชีนี้ ติดต่อ $supportEmail หากดูเหมือนว่ามีข้อผิดพลาด';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'การซื้อถูกปิดใช้งานสำหรับบัญชีนี้ ติดต่อผู้ดูแลระบบของอินสแตนซ์นี้หากดูเหมือนว่ามีข้อผิดพลาด';

  @override
  String get premiumClaimAccountToPurchase =>
      'รับสิทธิ์บัญชีของคุณเพื่อซื้อ Fluxer Plutonium';

  @override
  String get premiumVerifyEmailToPurchase =>
      'คุณต้องยืนยันอีเมลของคุณก่อนจึงจะสามารถซื้อ Fluxer Plutonium ได้';

  @override
  String get premiumPerkCommunities => 'คอมมูนิตี้';

  @override
  String get premiumPerkMessageCharacterLimit => 'ขีดจำกัดตัวอักษรของข้อความ';

  @override
  String get premiumPerkBookmarkedMessages => 'ข้อความที่บุ๊กมาร์ก';

  @override
  String get premiumPerkFileUploadSize => 'ขนาดไฟล์ที่อัปโหลด';

  @override
  String get premiumPerkUseAnimatedEmojis => 'ใช้อิโมจิเคลื่อนไหว';

  @override
  String get premiumPerkVideoQuality => 'คุณภาพวิดีโอ';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'รูปโปรไฟล์และแบนเนอร์แบบเคลื่อนไหว';

  @override
  String get premiumPerkEarlyAccess => 'เข้าถึงฟีเจอร์ใหม่ก่อนใคร';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'สูงสุด 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly หรือ $yearly';
  }

  @override
  String get storePlutoniumMonthSuffix => '/เดือน';

  @override
  String get storePlutoniumYearSuffix => '/ปี';

  @override
  String get storePlutoniumPriceOr => 'หรือ';

  @override
  String get storePlutoniumEmojiTitle => 'อิโมจิของคุณ ใช้ได้ทุกที่';

  @override
  String get storePlutoniumEmojiBody =>
      'นำอิโมจิและสติกเกอร์ที่กำหนดเองจากคอมมูนิตี้ใดก็ได้ของคุณมาใช้ในทุกแชทและทุกคอมมูนิตี้ที่คุณอยู่';

  @override
  String get storePlutoniumProfileTitle => 'โปรไฟล์ที่โดดเด่น';

  @override
  String get storePlutoniumProfileBody =>
      'รับรูปโปรไฟล์และแบนเนอร์แบบเคลื่อนไหว, ป้ายสมาชิก, แท็กสี่หลักที่คุณต้องการต่อท้ายชื่อผู้ใช้ของคุณ* และโปรไฟล์แยกต่างหากสำหรับแต่ละคอมมูนิตี้';

  @override
  String get storePlutoniumFilesTitle => 'ส่งไฟล์ขนาดสูงสุด 500 MB';

  @override
  String get storePlutoniumFilesBody =>
      'แชร์วิดีโอความยาวเต็มและไฟล์ขนาดใหญ่ได้โดยไม่ต้องย่อขนาดก่อน บัญชีฟรีสามารถส่งได้สูงสุด 25 MB';

  @override
  String get storePlutoniumStreamTitle => 'สตรีมด้วยคุณภาพ 4K ที่ 60 FPS';

  @override
  String get storePlutoniumStreamBody =>
      'แชร์หน้าจอหรือกล้องของคุณด้วยคุณภาพสูงสุด 4K ที่ 60 เฟรมต่อวินาที บัญชีฟรีสตรีมด้วยคุณภาพสูงสุด 720p ที่ 30';

  @override
  String get storePlutoniumStreamTitleIos => 'สตรีมด้วยคุณภาพที่สูงขึ้น';

  @override
  String get storePlutoniumStreamBodyIos =>
      'แชร์หน้าจอหรือกล้องของคุณด้วยคุณภาพสูงสุด 1080p ที่ 60 เฟรมต่อวินาทีในแอป และสูงสุด 4K ที่ 60 ในแอปเดสก์ท็อป บัญชีฟรีสตรีมด้วยคุณภาพสูงสุด 720p ที่ 30';

  @override
  String get storePlutoniumManageHeading => 'การสมัครสมาชิกของคุณ';

  @override
  String get storePlutoniumCompareTitle => 'เปรียบเทียบแบบฟรีและ Plutonium';

  @override
  String get storePlutoniumCompareMobileNote =>
      'ฟีเจอร์เหล่านี้บางส่วนไม่มีในแอปมือถือ บางฟีเจอร์ใช้ได้บนเดสก์ท็อปเท่านั้น';

  @override
  String get storePlutoniumNotAvailable => 'ไม่พร้อมใช้งาน';

  @override
  String get storePlutoniumAvailable => 'พร้อมใช้งาน';

  @override
  String get storePlutoniumCompareTag =>
      'เลือกตัวเลข 4 หลักหลังชื่อผู้ใช้ของคุณ*';

  @override
  String get storePlutoniumCompareProfile => 'โปรไฟล์แยกสำหรับแต่ละคอมมูนิตี้';

  @override
  String get storePlutoniumCompareBadge => 'ป้ายสมาชิกบนโปรไฟล์ของคุณ';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'พื้นหลังโทรวิดีโอที่คุณบันทึกได้';

  @override
  String get storePlutoniumCompareCommunities => 'คอมมูนิตี้ที่คุณเข้าร่วมได้';

  @override
  String get storePlutoniumCompareCharacters => 'อักขระในข้อความเดียว';

  @override
  String get storePlutoniumCompareBookmarks =>
      'ข้อความที่คุณสามารถบุ๊กมาร์กได้';

  @override
  String get storePlutoniumCompareUpload =>
      'ไฟล์ที่ใหญ่ที่สุดที่คุณสามารถอัปโหลดได้';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'รายการสื่อที่คุณสามารถบันทึกไว้ดูภายหลังได้';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'ใช้อิโมจิเคลื่อนไหวในข้อความ';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'ใช้อิโมจิและสติกเกอร์ที่กำหนดเองในคอมมูนิตี้ใดก็ได้';

  @override
  String get storePlutoniumCompareVideo => 'คุณภาพการโทรวิดีโอและการแชร์หน้าจอ';

  @override
  String get storePlutoniumCompareAvatar =>
      'รูปโปรไฟล์และแบนเนอร์แบบเคลื่อนไหว';

  @override
  String get storePlutoniumCompareEarlyAccess => 'เข้าถึงฟีเจอร์ใหม่ก่อนใคร';

  @override
  String get storePlutoniumCompareThemes => 'ธีมแบบกำหนดเองสำหรับแอป';

  @override
  String get storePlutoniumVideoFree => 'สูงสุด 720p ที่ 30 FPS';

  @override
  String get storePlutoniumVideoPlutonium => 'สูงสุด 4K ที่ 60 FPS';

  @override
  String get storePlutoniumVideoPlutoniumIos =>
      'สูงสุด 1080p ที่ 60 FPS ในแอป และสูงสุด 4K ที่ 60 FPS บนเดสก์ท็อป';

  @override
  String get storePlutoniumTagFootnote =>
      'คุณเลือกได้เฉพาะแท็กที่ยังไม่มีผู้อื่นซึ่งใช้ชื่อผู้ใช้เดียวกันใช้อยู่ ชื่อผู้ใช้ไม่คำนึงถึงตัวพิมพ์เล็กและใหญ่ ดังนั้น Mina#4821 และ mina#4821 จึงถือว่าเป็นชื่อเดียวกัน แท็ก #0000 สงวนไว้สำหรับสมาชิก Fluxer Visionary';

  @override
  String get storePlutoniumTagFootnoteIos =>
      'คุณเลือกได้เฉพาะแท็กที่ยังไม่มีผู้อื่นซึ่งใช้ชื่อผู้ใช้เดียวกันใช้อยู่ ชื่อผู้ใช้ไม่คำนึงถึงตัวพิมพ์เล็กและใหญ่ ดังนั้น Mina#4821 และ mina#4821 จึงนับเป็นชื่อเดียวกัน';

  @override
  String get storePlutoniumLearnVisionary =>
      'เรียนรู้เพิ่มเติมเกี่ยวกับ Visionary';

  @override
  String get storePlutoniumDonatePrompt =>
      'แค่อยากสนับสนุนการพัฒนาโอเพนซอร์สของ Fluxer ใช่ไหม ';

  @override
  String get storePlutoniumDonateLink => 'บริจาคแทน';

  @override
  String get storePlutoniumHighlightsLead =>
      'การสมัครสมาชิกจะช่วยสนับสนุน Fluxer และปลดล็อก';

  @override
  String get storePlutoniumHighlightEmoji =>
      'อิโมจิและสติกเกอร์ที่กำหนดเองในทุกแชท';

  @override
  String get storePlutoniumHighlightProfile =>
      'โปรไฟล์เคลื่อนไหว ป้าย และตัวเลข 4 หลักที่เลือกเอง';

  @override
  String get storePlutoniumHighlightFiles => 'อัปโหลดได้สูงสุด 500 MB';

  @override
  String get storePlutoniumHighlightMessages =>
      'ส่งข้อความได้สูงสุด 4,000 ตัวอักษร';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'โปรไฟล์แยกสำหรับแต่ละคอมมูนิตี้';

  @override
  String get storePlutoniumHighlightsMore => 'และอีกมากมาย';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'ต่ออายุอัตโนมัติผ่าน Google Play จนกว่าคุณจะยกเลิก';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'ต่ออายุอัตโนมัติผ่าน App Store จนกว่าคุณจะยกเลิก';

  @override
  String get storePlutoniumAppleEula =>
      'ข้อกำหนดการใช้งานมาตรฐานของ Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'กู้คืนการซื้อ';

  @override
  String get storePlutoniumRestoreDone =>
      'กู้คืนการสมัครสมาชิก Plutonium ของคุณแล้ว';

  @override
  String get storePlutoniumRestoreNothing =>
      'ไม่มีการสมัครสมาชิก Plutonium ให้กู้คืนสำหรับ Apple Account นี้';

  @override
  String get storePlutoniumRestoreFailed =>
      'กู้คืนการซื้อไม่ได้ โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'คุณมีการสมัครสมาชิก Fluxer Plutonium อยู่แล้ว';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account บนอุปกรณ์นี้ชำระค่า Plutonium ให้กับบัญชี Fluxer อื่นอยู่แล้ว';

  @override
  String get storePlutoniumClaimFailedTitle => 'ไม่ได้เพิ่ม Plutonium';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store ยืนยันการซื้อของคุณแล้ว แต่ไม่สามารถเพิ่ม Plutonium ให้กับบัญชีนี้ได้ แตะ \"กู้คืนการซื้อ\" เพื่อลองอีกครั้ง หรือติดต่อฝ่ายสนับสนุนหากยังใช้ไม่ได้';

  @override
  String storePlutoniumSavePercent(int percent) {
    return 'ประหยัด $percent%';
  }

  @override
  String get storePlutoniumWaiting =>
      'ได้รับคำสั่งซื้อแล้ว Plutonium จะแสดงที่นี่เมื่อเปิดใช้งาน';

  @override
  String get storePlutoniumApprovalPending =>
      'การซื้อของคุณกำลังรอการอนุมัติ Plutonium จะถูกเพิ่มในบัญชีของคุณเมื่อได้รับการอนุมัติ';

  @override
  String get storePlutoniumLoadFailed =>
      'โหลดแพ็กเกจ Plutonium ไม่ได้ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get storePlutoniumRetry => 'ลองอีกครั้ง';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary มีสิทธิ์เข้าถึงถาวรอยู่แล้ว จึงไม่จำเป็นต้องมีการสมัครสมาชิกแบบประจำ';

  @override
  String get userSettingsNavPrivacyDashboard => 'แดชบอร์ดความเป็นส่วนตัว';

  @override
  String get userSettingsNavAuthorizedApps => 'แอปที่ได้รับอนุญาต';

  @override
  String get userSettingsNavBlockedUsers => 'ผู้ใช้ที่ถูกบล็อก';

  @override
  String get userSettingsNavLinkedDevices => 'อุปกรณ์ที่เชื่อมโยง';

  @override
  String get userSettingsNavConnections => 'การเชื่อมต่อ';

  @override
  String get userSettingsNavLookAndFeel => 'รูปลักษณ์และการแสดงผล';

  @override
  String get userSettingsNavAccessibility => 'การช่วยสำหรับการเข้าถึง';

  @override
  String get userSettingsNavChat => 'แชท';

  @override
  String get userSettingsNavAudioAndVideo => 'เสียงและวิดีโอ';

  @override
  String get userSettingsNavShortcuts => 'ปุ่มลัด';

  @override
  String get audioAndVideoAudioSectionTitle => 'เสียง';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'ตั้งค่าไมโครโฟน ลำโพง และการประมวลผลเสียงของคุณ';

  @override
  String get audioAndVideoVideoSectionTitle => 'วิดีโอ';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'ตั้งค่าคุณภาพกล้องและการแชร์หน้าจอของคุณ';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => 'การทำงานขณะอยู่ในสาย';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'ควบคุมการแจ้งเตือนเพื่อยืนยันระหว่างการโทรด้วยเสียงและวิดีโอ';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'อุปกรณ์อินพุต';

  @override
  String get audioAndVideoOutputDeviceLabel => 'อุปกรณ์เอาต์พุต';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'ค่าเริ่มต้น';

  @override
  String get audioAndVideoUseSpeakerLabel => 'ใช้ลำโพง';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'เมื่อปิดอยู่ เสียงจะเล่นผ่านลำโพงหูฟังหรือหูฟังที่เชื่อมต่อ';

  @override
  String get audioAndVideoInputVolumeLabel => 'ระดับเสียงไมโครโฟน';

  @override
  String get audioAndVideoOutputVolumeLabel => 'ระดับเสียงลำโพง';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'การประมวลผลเสียง';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'เน้นเสียงพูด';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'แนะนำ: ปรับปรุงไมโครโฟนของคุณเพื่อให้เสียงพูดชัดเจน';

  @override
  String get audioAndVideoDirectInputLabel => 'อินพุตโดยตรง';

  @override
  String get audioAndVideoDirectInputDescription =>
      'ส่งเสียงของคุณโดยไม่มีการปรับแต่ง เหมาะที่สุดหากคุณใช้ซอฟต์แวร์เสียงภายนอก';

  @override
  String get audioAndVideoCustomProfileLabel => 'กำหนดเอง';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'ปรับการตั้งค่าแต่ละรายการด้วยตัวเอง: การลดเสียงรบกวน การตัดเสียงสะท้อน และเกน';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'การลดเสียงรบกวน';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'ไม่มี';

  @override
  String get audioAndVideoEchoCancellationLabel => 'การตัดเสียงสะท้อน';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'ควบคุมอัตราขยายเสียงอัตโนมัติ';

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
  String get audioAndVideoMicTestSectionTitle => 'ทดสอบไมโครโฟน';

  @override
  String get audioAndVideoMicTestStartLabel => 'เริ่มทดสอบไมโครโฟน';

  @override
  String get audioAndVideoMicTestStopLabel => 'หยุดทดสอบไมโครโฟน';

  @override
  String get audioAndVideoCameraLabel => 'กล้อง';

  @override
  String get audioAndVideoMirrorCameraLabel => 'กลับด้านกล้อง';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'คุณภาพกล้อง';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'คุณภาพการแชร์หน้าจอ';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'อัตราเฟรม';

  @override
  String get audioAndVideoFrameRate15Label => '15 เฟรมต่อวินาที';

  @override
  String get audioAndVideoFrameRate30Label => '30 เฟรมต่อวินาที';

  @override
  String get audioAndVideoFrameRate60Label => '60 เฟรมต่อวินาที';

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
      'ไม่ถามเมื่อซ่อนกล้องของฉัน';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'ไม่ถามเมื่อซ่อนการแชร์หน้าจอของฉัน';

  @override
  String get userSettingsNavNotifications => 'การแจ้งเตือน';

  @override
  String get notificationsGeneralSectionTitle => 'ทั่วไป';

  @override
  String get notificationsEnableNotificationsLabel => 'เปิดการแจ้งเตือน';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'รับการแจ้งเตือนเมื่อคุณได้รับข้อความ คุณอาจต้องอนุญาตการแจ้งเตือนสำหรับ $productName ในการตั้งค่าอุปกรณ์ของคุณ หากต้องการควบคุมการแจ้งเตือนแต่ละช่อง/แต่ละคอมมูนิตี้ ให้เปิดการตั้งค่าการแจ้งเตือนจากเมนูของคอมมูนิตี้';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'เปิดการแจ้งเตือนบนเดสก์ท็อป';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'ใช้ศูนย์การแจ้งเตือนของระบบปฏิบัติการ หากต้องการควบคุมการแจ้งเตือนแต่ละช่อง/แต่ละคอมมูนิตี้ ให้คลิกขวาที่ไอคอนคอมมูนิตี้แล้วเปิดการตั้งค่าการแจ้งเตือน';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'หมดเวลาการแจ้งเตือนแบบพุชเมื่อไม่ใช้งาน';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName จะไม่ส่งการแจ้งเตือนแบบพุชไปยังอุปกรณ์มือถือของคุณเมื่อคุณอยู่หน้าคอมพิวเตอร์ เลือกระยะเวลาที่ต้องไม่มีการใช้งานบนเดสก์ท็อป ก่อนที่คุณจะเริ่มได้รับการแจ้งเตือนแบบพุช';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute นาที';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes นาที';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'การตั้งค่าการกล่าวถึง';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'การตั้งค่าการกล่าวถึงในการตอบกลับ';

  @override
  String get notificationsMentionNoPreferenceName => 'ไม่ระบุ';

  @override
  String get notificationsMentionNoPreferenceDescription =>
      'เคารพการตั้งค่าของผู้ส่ง โดยไม่มีการแจ้งเตือนเมื่อผู้ส่งเปิด/ปิดการกล่าวถึง (@)';

  @override
  String get notificationsMentionPreferMentionName => 'ต้องการ @mention';

  @override
  String get notificationsMentionPreferMentionDescription =>
      'ให้การตอบกลับกล่าวถึง (@) คุณโดยค่าเริ่มต้น และเตือนผู้ส่งหากพวกเขาปิดไว้';

  @override
  String get notificationsMentionPreferNoMentionName => 'ไม่ต้องการ @mention';

  @override
  String get notificationsMentionPreferNoMentionDescription =>
      'ให้การตอบกลับไม่กล่าวถึง (@) โดยค่าเริ่มต้น และเตือนผู้ส่งหากพวกเขาเปิดใช้งาน';

  @override
  String get notificationsTtsSectionTitle =>
      'การแจ้งเตือนแบบอ่านออกเสียงข้อความ';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'เปิดใช้งานการอ่านออกเสียง /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'ให้ /tts อ่านข้อความของคุณออกเสียง การปิดการตั้งค่านี้จะทำให้คำสั่งเหล่านั้นเป็นข้อความปกติ';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'ปรับความเร็วในการเล่นได้ใน ';

  @override
  String get notificationsTtsAccessibilityLinkLabel =>
      'การช่วยสำหรับการเข้าถึง';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle => 'อ่านข้อความอัตโนมัติ';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'แปลงเนื้อหาที่เข้ามาเป็นเสียงพูด ไม่ว่าจะมาจาก /tts หรือไม่ก็ตาม';

  @override
  String get notificationsTtsModeAllChannelsName => 'ทุกช่อง';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'ให้ระบบอ่านทุกข้อความที่เข้ามา ไม่ว่าจะเปิดช่องไหนอยู่ก็ตาม';

  @override
  String get notificationsTtsModeCurrentChannelName => 'เฉพาะช่องที่ใช้งานอยู่';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'อ่านออกเสียงเฉพาะช่องที่คุณกำลังดูอยู่ การอ่านออกเสียงจะตามคุณไปเมื่อเปลี่ยนช่อง';

  @override
  String get notificationsTtsModeNeverName => 'ไม่อ่านอัตโนมัติ';

  @override
  String get notificationsTtsModeNeverDescription =>
      'จะไม่มีเสียงพูดจนกว่าจะมีคนใช้คำสั่ง /tts ด้วยตัวเอง';

  @override
  String get notificationsTtsModeAriaLabel => 'อ่านออกเสียงทุกข้อความ';

  @override
  String get notificationsSoundsSectionTitle => 'เสียง';

  @override
  String get notificationsMasterVolumeLabel => 'ระดับเสียงหลัก';

  @override
  String get notificationsMasterVolumeDescription =>
      'ตั้งค่าระดับเสียงสำหรับเอฟเฟกต์เสียงทั้งหมด การตั้งค่าเฉพาะเสียงจะข้ามการตั้งค่านี้';

  @override
  String get notificationsResetToDefaultVolume =>
      'รีเซ็ตระดับเสียงเป็นค่าเริ่มต้น';

  @override
  String get notificationsDisableAllSoundsLabel => 'ปิดเสียงแจ้งเตือนทั้งหมด';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'ระบบจะยังคงใช้การตั้งค่าเสียงแจ้งเตือนเดิมของคุณ';

  @override
  String get notificationsShowMoreSoundEffects => 'แสดงเอฟเฟกต์เสียงเพิ่มเติม';

  @override
  String get notificationsShowFewerSoundEffects => 'แสดงเอฟเฟกต์เสียงให้น้อยลง';

  @override
  String get notificationsPreviewSound => 'ลองฟังเสียง';

  @override
  String get notificationsPerSoundVolumeTitle => 'ระดับเสียงแต่ละเสียง';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'ตั้งค่าระดับเสียงเฉพาะสำหรับแต่ละเสียง เสียงที่ไม่ได้ตั้งค่าเองจะใช้ระดับเสียงหลัก';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'มีการตั้งค่าระดับเสียงที่กำหนดเองไว้: $overrideCount';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'ติดตามหลัก • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'รีเซ็ต $label เป็นระดับเสียงหลัก';
  }

  @override
  String get notificationsResetAllOverrides =>
      'รีเซ็ตระดับเสียงที่กำหนดเองทั้งหมด';

  @override
  String notificationsMuteSound(String label) {
    return 'ปิดเสียง $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'เปิดเสียง $label';
  }

  @override
  String get notificationsSoundMessage => 'การแจ้งเตือนข้อความของคอมมูนิตี้';

  @override
  String get notificationsSoundDirectMessage => 'การแจ้งเตือนข้อความส่วนตัว';

  @override
  String get notificationsSoundSameChannelMessage =>
      'การแจ้งเตือนข้อความของช่องปัจจุบัน';

  @override
  String get notificationsSoundMute => 'ปิดไมโครโฟน';

  @override
  String get notificationsSoundUnmute => 'เปิดไมโครโฟน';

  @override
  String get notificationsSoundDeaf => 'ปิดเสียงทั้งหมด';

  @override
  String get notificationsSoundUndeaf => 'เลิกปิดเสียงทั้งหมด';

  @override
  String get notificationsSoundUserJoin => 'ผู้ใช้เข้าร่วมช่อง';

  @override
  String get notificationsSoundUserLeave => 'ผู้ใช้ออกจากช่อง';

  @override
  String get notificationsSoundUserMove => 'ผู้ใช้ย้ายช่อง';

  @override
  String get notificationsSoundViewerJoin => 'ผู้ชมเข้าร่วมสตรีม';

  @override
  String get notificationsSoundViewerLeave => 'ผู้ชมออกจากสตรีม';

  @override
  String get notificationsSoundVoiceDisconnect => 'เสียงถูกตัดการเชื่อมต่อ';

  @override
  String get notificationsSoundIncomingRing => 'สายเรียกเข้า';

  @override
  String get notificationsSoundCameraOn => 'เปิดกล้อง';

  @override
  String get notificationsSoundCameraOff => 'ปิดกล้อง';

  @override
  String get notificationsSoundScreenShareStart => 'เริ่มแชร์หน้าจอ';

  @override
  String get notificationsSoundScreenShareStop => 'หยุดแชร์หน้าจอ';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'ไม่สามารถอัปเดตการหมดเวลาการแจ้งเตือนแบบพุชได้ ลองอีกครั้ง';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'ไม่สามารถอัปเดตการตั้งค่าการกล่าวถึงได้ ลองอีกครั้ง';

  @override
  String get notificationsPermissionDeniedTitle => 'การแจ้งเตือนถูกบล็อก';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'ไม่สามารถเปิดใช้งานการแจ้งเตือนได้ โปรดยืนยันสิทธิ์การแจ้งเตือนเพื่อดำเนินการต่อ';

  @override
  String get notificationsPushDeliveryProviderLabel => 'ผู้ให้บริการพุช';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'ตัวกระจาย';

  @override
  String get notificationsPushDeliveryDistributorNone => 'ยังไม่ได้เลือก';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle => 'เลือกตัวกระจาย';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'เปลี่ยนตัวกระจายการพุช';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'เกตเวย์';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow this app to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'ตัวส่งต่อ Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'กำลังใช้งาน';

  @override
  String get notificationsPushDeliveryRelayOff => 'ปิด';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'ไม่ได้ใช้';

  @override
  String get notificationsPushRelaySectionTitle =>
      'ตัวส่งต่อการแจ้งเตือนแบบพุช';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider ส่งการแจ้งเตือนแบบพุชผ่านบริการของตนเองเท่านั้น การแจ้งเตือนของอุปกรณ์นี้จึงผ่านตัวส่งต่อของ Fluxer';
  }

  @override
  String get notificationsPushRelayConsentLabel => 'ใช้ตัวส่งต่อพุชของ Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'หากปิดใช้งาน การลงทะเบียนพุชของอุปกรณ์นี้จะถูกลบ และอุปกรณ์จะหยุดรับการแจ้งเตือนแบบพุช';

  @override
  String get pushRelayConsentTitle => 'ตัวส่งต่อการแจ้งเตือนแบบพุช';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider ส่งการแจ้งเตือนแบบพุชผ่านบริการของตนเองเท่านั้น การแจ้งเตือนของอุปกรณ์นี้จึงผ่านตัวส่งต่อของ Fluxer';
  }

  @override
  String get pushRelayConsentNoticePrefix =>
      'หากต้องการเปิดการแจ้งเตือนแบบพุชบนอุปกรณ์นี้ โปรดยอมรับ';

  @override
  String get pushRelayConsentNoticeLink =>
      'ประกาศความเป็นส่วนตัวของตัวส่งต่อพุช';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' คุณยอมรับเพียงครั้งเดียวต่ออุปกรณ์';

  @override
  String get pushRelayConsentAgree => 'ยอมรับและดำเนินการต่อ';

  @override
  String get pushRelayConsentDecline => 'ไม่ใช่ตอนนี้';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'ภาษาและเวลา';

  @override
  String get languageAndTimeLanguageSectionTitle => 'ภาษาของแอป';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'เลือกภาษาที่จะใช้ทั่วทั้งแอป';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'รูปแบบเวลา';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'เลือกวิธีแสดงเวลาในแอป';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'การเลือกรูปแบบเวลา';

  @override
  String get languageAndTimeTimeFormatAuto => 'อัตโนมัติ';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 ชั่วโมง';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 ชั่วโมง';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'รูปแบบเวลาตามภาษาของแอป: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'รูปแบบเวลาตามระบบ: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'ใช้รูปแบบเวลาตามภาษาของระบบ';

  @override
  String get languageAndTimeTimeFormatSyncFailed => 'อัปเดตรูปแบบเวลาไม่สำเร็จ';

  @override
  String get userSettingsNavDefaultApps => 'แอปเริ่มต้น';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'เว็บเบราว์เซอร์';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'เลือกเบราว์เซอร์ที่จะเปิดเมื่อคุณแตะลิงก์';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'หากมีการติดตั้งแอปสำหรับเว็บไซต์ ลิงก์จะเปิดในแอปนั้นก่อน';

  @override
  String get defaultAppsWebBrowserInApp => 'เบราว์เซอร์ในแอป';

  @override
  String get defaultAppsWebBrowserExternal => 'เบราว์เซอร์ภายนอก';

  @override
  String get userSettingsNavAppIcon => 'ไอคอนแอป';

  @override
  String get appIconSectionTitle => 'ไอคอนแอป';

  @override
  String get appIconSectionDescription =>
      'เลือกไอคอนที่จะแสดงบนหน้าจอหลักของคุณ';

  @override
  String get appIconSectionDescriptionAndroid =>
      'เลือกไอคอนที่จะแสดงบนหน้าจอหลักของคุณ การเปลี่ยนไอคอนจะรีสตาร์ทแอป';

  @override
  String get appIconAndroidChangeTitle => 'เปลี่ยนไอคอนแอปใช่หรือไม่';

  @override
  String appIconAndroidChangeDescription(String productName) {
    return '$productName will restart to apply the new home screen icon.';
  }

  @override
  String get appIconAndroidChangeConfirm => 'เปลี่ยนไอคอน';

  @override
  String get appIconOptionDefault => 'ค่าเริ่มต้น';

  @override
  String get appIconOptionStarfield => 'ทุ่งดาว';

  @override
  String get appIconOptionSweden => 'สวีเดน';

  @override
  String get appIconOptionGreyscale => 'ขาวดำ';

  @override
  String get appIconOptionRainbow => 'สีรุ้ง';

  @override
  String get appIconOptionWaves => 'คลื่น';

  @override
  String get appIconOptionChromaticAberration => 'ความคลาดสี';

  @override
  String get appIconOptionDefaultBrutalist => 'บรูทัลลิสต์';

  @override
  String get appIconOptionGreyscaleBrutalist => 'บรูทัลลิสต์ขาวดำ';

  @override
  String get appIconUnsupported =>
      'การเปลี่ยนไอคอนแอปไม่สามารถใช้งานได้บนอุปกรณ์นี้';

  @override
  String get userSettingsNavAdvanced => 'ขั้นสูง';

  @override
  String get advancedPerformanceReportingTitle => 'การรายงานประสิทธิภาพ';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Share crash and performance data to help fix bugs in this app. This is off by default.';

  @override
  String get advancedPerformanceReportingLabel =>
      'ส่งรายงานข้อขัดข้องและประสิทธิภาพ';

  @override
  String get advancedCrashReportingDescription =>
      'Reports go to the error tracker this build was set up with, even when you\'re signed in to another instance. They\'re linked to a random ID for this install and don\'t include your account ID, instance names or message content.';

  @override
  String get observabilityReportingConsentTitle => 'ช่วยแก้ไขข้อขัดข้อง';

  @override
  String get observabilityReportingConsentSubtitle =>
      'The app closed unexpectedly. Sending a crash report helps us find and fix the problem faster.';

  @override
  String get observabilityReportingConsentBody =>
      'Reports include crash logs, errors, performance data, network request timings and the screens and taps that led up to a problem, linked to a random ID for this install. They never include message content, and they go only to the error tracker this build was set up with. You can turn this off at any time.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'หากต้องการเปิดใช้งานภายหลัง ให้ไปที่ การตั้งค่า → ขั้นสูง → $reportingToggle';
  }

  @override
  String get observabilityReportingConsentAgree => 'ส่งรายงานข้อขัดข้อง';

  @override
  String get observabilityReportingConsentDecline => 'ไม่ต้องถามอีก';

  @override
  String get observabilityReportingConsentNotNow => 'ไม่ใช่ตอนนี้';

  @override
  String get advancedSettingsConfigure => 'กำหนดค่า';

  @override
  String get advancedSettingsCategoryPrivacy => 'ความเป็นส่วนตัว';

  @override
  String get advancedSettingsCategoryAppearance => 'รูปลักษณ์';

  @override
  String get advancedSettingsCategoryAccessibility => 'การช่วยสำหรับการเข้าถึง';

  @override
  String get advancedSettingsCategoryChat => 'แชท';

  @override
  String get advancedSettingsCategoryMedia => 'สื่อ';

  @override
  String get advancedSettingsCategoryVoice => 'เสียง';

  @override
  String get advancedSettingsCategoryDeveloper => 'นักพัฒนา';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'เปิดใช้งานการเลือกข้อความ';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'อนุญาตให้เลือกข้อความในแอป';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'เปิดใช้งานภาพตัวอย่างการเลื่อนวิดีโอ';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'ภาพขนาดย่อหรือเฟรมสดขณะเลื่อนวิดีโอ';

  @override
  String get advancedSettingHapticFeedbackLabel => 'การสั่น';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'การสั่นเพื่อตอบสนองต่อการแตะและการดำเนินการต่างๆ จะไม่ซิงค์ข้ามอุปกรณ์';

  @override
  String get advancedSettingShowNekoLabel => 'แสดง Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'แมวเนโกะที่ไล่ตามเคอร์เซอร์ของคุณ';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'แสดง Neko ที่ช่องป้อนข้อความแชทของคุณ';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'ภาพเคลื่อนไหวซูมตอนเปิด';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'ย่อโลโก้ออกเมื่อออกจากหน้าจอเริ่มต้น';

  @override
  String get advancedSettingSplashQuotesLabel => 'คำคมบนหน้าจอเริ่มต้น';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'แสดงคำคมแบบสุ่มบนหน้าจอเริ่มต้น ไม่ซิงค์ข้ามอุปกรณ์';

  @override
  String get advancedSettingKeyboardHintsLabel => 'คำแนะนำแป้นพิมพ์';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'แสดงปุ่มลัดแป้นพิมพ์ในคำแนะนำเครื่องมือ';

  @override
  String get advancedSettingEnableFavoritesLabel => 'เปิดใช้งานรายการโปรด';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'แสดงรายการโปรดทั่วทั้งแอป';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'ลักษณะการเข้าร่วมช่องเสียง';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'ยืนยันหรือดับเบิลคลิกเพื่อเข้าร่วมช่องเสียงของคอมมูนิตี้';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'ต้องดับเบิลคลิกเพื่อเข้าร่วมช่องเสียง';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'ยืนยันก่อนเข้าร่วมช่องเสียง';

  @override
  String get advancedSettingAutoSendGifsLabel => 'ส่ง GIF อัตโนมัติเมื่อเลือก';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'ส่ง GIF จากตัวเลือก GIF ทันทีโดยไม่ต้องยืนยัน';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'บันทึก GIF รายการโปรดเป็นสื่อที่บันทึกไว้';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'เลือกวิธีจัดเก็บ GIF ที่ติดดาวเป็นรายการโปรด';

  @override
  String get advancedSettingMediaButtonsLabel => 'ปุ่มสื่อ';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'ปรับแต่งปุ่มและตัวบ่งชี้ที่จะแสดงบนไฟล์แนบสื่อและการฝัง';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'อัปโหลดไฟล์แนบก่อนส่ง';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'เริ่มอัปโหลดไฟล์แนบเมื่อเพิ่มลงในช่องข้อความ';

  @override
  String get advancedSettingStripTrackingLabel =>
      'ลบพารามิเตอร์ติดตามออกจาก URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'ลบพารามิเตอร์ติดตามออกจาก URL ในข้อความที่คุณส่งโดยอัตโนมัติ';

  @override
  String get advancedSettingTrustAllLinksLabel => 'เชื่อถือลิงก์ภายนอกทั้งหมด';

  @override
  String get advancedSettingSearchEnginesLabel => 'เครื่องมือค้นหา';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'กำหนดค่าเครื่องมือค้นหาที่จะใช้เมื่อเลือกข้อความ';

  @override
  String get advancedSettingTranslatorsLabel => 'ผู้แปล';

  @override
  String get advancedSettingTranslatorsDescription =>
      'กำหนดค่าผู้ให้บริการแปลที่ใช้สำหรับข้อความที่เลือก';

  @override
  String get advancedSettingReverseImageSearchLabel => 'ค้นหารูปภาพย้อนกลับ';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'ผู้ให้บริการค้นหารูปภาพแบบย้อนกลับ';

  @override
  String get advancedSettingMessageActionBarLabel => 'แถบการทำงานของข้อความ';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'ปรับแต่งแถบการทำงานที่ปรากฏขึ้นเมื่อวางเมาส์เหนือข้อความ';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'เติมอิโมจิอัตโนมัติ';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'เลือกสิ่งที่แสดงเมื่อคุณพิมพ์เครื่องหมายโคลอนในช่องป้อนข้อความ';

  @override
  String get advancedSettingInputButtonsLabel => 'ปุ่มป้อนข้อความ';

  @override
  String get advancedSettingInputButtonsDescription =>
      'เลือกปุ่มที่จะแสดงในช่องป้อนข้อความ';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'เลื่อนไปด้านล่างเมื่อส่งข้อความ';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'เลือกวิธีที่แชทจะเลื่อนหลังจากที่คุณส่งข้อความ';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'ข้ามการยืนยัน \"ทำเครื่องหมายว่าอ่านแล้วทั้งหมด\"';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'ทำเครื่องหมายช่องที่ยังไม่ได้อ่านทั้งหมดในกล่องข้อความว่าอ่านแล้วทันที โดยไม่ต้องยืนยัน';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'ซ่อนช่องที่ปิดเสียงไว้เป็นค่าเริ่มต้น';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'ซ่อนช่องที่คุณปิดเสียงจากแถบด้านข้างของคอมมูนิตี้';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'แสดงตัวบ่งชี้ GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'แสดงตัวบ่งชี้วันหมดอายุของไฟล์แนบ';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'แสดงปุ่มลบ';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'แสดงปุ่มดาวน์โหลด';

  @override
  String get advancedSettingShowMediaFavoriteLabel => 'แสดงปุ่มรายการโปรด';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'แสดงปุ่มซ่อนเนื้อหาที่ฝัง';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'แสดงแถบการทำงานของข้อความ';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel => 'แสดงเฉพาะปุ่มเพิ่มเติม';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'แสดงรีแอ็กชันด่วน';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'เปิดใช้ Shift เพื่อขยาย';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'แสดงอิโมจิเริ่มต้นในการเติมข้อความอัตโนมัติ';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'แสดงอิโมจิที่กำหนดเองในการเติมข้อความอัตโนมัติ';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'แสดงสติกเกอร์ในการเติมข้อความอัตโนมัติ';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'แสดงสื่อที่บันทึกไว้ในการเติมข้อความอัตโนมัติ';

  @override
  String get advancedSettingShowGifsButtonLabel => 'แสดงปุ่ม GIF';

  @override
  String get advancedSettingShowMediaButtonLabel => 'แสดงปุ่มสื่อ';

  @override
  String get advancedSettingShowStickersButtonLabel => 'แสดงปุ่มสติกเกอร์';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'แสดงปุ่มอิโมจิ';

  @override
  String get advancedSettingShowSendButtonLabel => 'แสดงปุ่มส่ง';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'แสดงการแจ้งเตือนอุปกรณ์ใหม่';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'แจ้งเตือนเมื่อมีอุปกรณ์เสียงใหม่';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'การควบคุมระดับเสียงการเชื่อมต่อ';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'แสดงแถบเลื่อนระดับเสียงของผู้เข้าร่วมตามอุปกรณ์ในเมนูเสียง';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'พฤติกรรมการแสดงตัวอย่างการแชร์หน้าจอ';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'พฤติกรรมของตัวอย่าง ป๊อปเอาต์ และภาพขนาดย่อของสตรีม';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'ตัวแปลงสัญญาณการแชร์หน้าจอ';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'ตัวแปลงสัญญาณวิดีโอสำหรับการแชร์หน้าจอ';

  @override
  String get advancedSettingScreenShareCodecAuto => 'อัตโนมัติ (แนะนำ)';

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
      'หยุดแสดงตัวอย่างการแชร์หน้าจอของฉันชั่วคราวเมื่อแอปอยู่เบื้องหลัง';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'ซ่อนภาพตัวอย่างสตรีมของฉัน';

  @override
  String get advancedSettingDeveloperModeLabel => 'เปิดโหมดนักพัฒนา';

  @override
  String get advancedSettingDeveloperModeDescription => 'เปิดโหมดนักพัฒนา';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'เครื่องมือค้นหาเริ่มต้น';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'เลือกเครื่องมือค้นหาที่จะใช้เป็นค่าเริ่มต้นเมื่อค้นหาข้อความที่เลือก';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel => 'เครื่องมือค้นหาในตัว';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'เปิดหรือปิดเครื่องมือค้นหาในตัว เครื่องมือค้นหาที่เปิดใช้งานจะแสดงในเมนูบริบทข้อความเมื่อเลือกข้อความ';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'เครื่องมือค้นหาที่กำหนดเอง';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'เพิ่มเครื่องมือค้นหาของคุณเองด้วยรูปแบบ URL ที่กำหนดเอง ใช้ \'$query\' เป็นตัวยึดสำหรับข้อความค้นหา';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'เพิ่มเครื่องมือค้นหา';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'เปิดใช้งานเครื่องมือค้นหาอย่างน้อยหนึ่งรายการด้านล่าง';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'ลบเครื่องมือค้นหา';

  @override
  String get advancedSettingDefaultTranslatorLabel =>
      'เครื่องมือแปลภาษาเริ่มต้น';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'เลือกเครื่องมือแปลภาษาที่จะใช้เป็นค่าเริ่มต้นเมื่อแปลข้อความที่เลือก';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'เครื่องมือแปลภาษาในตัว';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'เปิดหรือปิดเครื่องมือแปลภาษาในตัว เครื่องมือแปลภาษาที่เปิดใช้งานจะแสดงในเมนูบริบทของข้อความเมื่อเลือกข้อความ';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'เครื่องมือแปลภาษาที่กำหนดเอง';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'เพิ่มตัวแปลของคุณเองด้วยรูปแบบ URL ที่กำหนดเอง ใช้ \'$query\' เป็นตัวยึดสำหรับข้อความที่จะแปล';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'เพิ่มบริการแปลภาษา';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'เปิดใช้งานเครื่องมือแปลภาษาอย่างน้อยหนึ่งรายการด้านล่าง';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'ลบเครื่องมือแปลภาษา';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'การค้นหารูปภาพย้อนกลับเริ่มต้น';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'เลือกบริการค้นหารูปภาพย้อนกลับที่จะใช้เป็นค่าเริ่มต้นเมื่อค้นหารูปภาพ';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'ค้นหารูปภาพย้อนกลับในตัว';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'เปิดหรือปิดผู้ให้บริการค้นหารูปภาพย้อนกลับในตัว ผู้ให้บริการที่เปิดใช้งานจะแสดงในตัวเลือกของรูปภาพ';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'ค้นหารูปภาพย้อนกลับแบบกำหนดเอง';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'เพิ่มผู้ให้บริการค้นหารูปภาพย้อนกลับของคุณเองด้วยรูปแบบ URL ที่กำหนดเอง ใช้ \'$url\' เป็นตัวยึดตำแหน่งสำหรับ URL ของรูปภาพ';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'เพิ่มการค้นหารูปภาพย้อนกลับ';

  @override
  String searchProviderSearchWith(String engine) {
    return 'ค้นหาด้วย $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'แปลด้วย $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'เปิดใช้งานผู้ให้บริการค้นหารูปภาพย้อนกลับอย่างน้อยหนึ่งรายการด้านล่าง';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'ลบเครื่องมือค้นหารูปภาพย้อนกลับ';

  @override
  String get advancedSettingAddSearchEngineTitle => 'เพิ่มเครื่องมือค้นหา';

  @override
  String get advancedSettingEditSearchEngineTitle => 'แก้ไขเครื่องมือค้นหา';

  @override
  String get advancedSettingAddTranslatorTitle => 'เพิ่มผู้ให้บริการแปลภาษา';

  @override
  String get advancedSettingEditTranslatorTitle => 'แก้ไขผู้ให้บริการแปลภาษา';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'เพิ่มเครื่องมือค้นหารูปภาพย้อนกลับ';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'แก้ไขเครื่องมือค้นหารูปภาพย้อนกลับ';

  @override
  String get advancedSettingSearchProviderNameLabel => 'ชื่อ';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'รูปแบบ URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'เครื่องมือค้นหาของฉัน';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'นักแปลของฉัน';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'การค้นหารูปภาพย้อนกลับของฉัน';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'ใช้ \'$query\' ในตำแหน่งที่ควรแทรกข้อความค้นหา';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'ใช้ \'$query\' ในที่ที่ควรแทรกข้อความที่จะแปล';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'ใช้ \'$url\' ในตำแหน่งที่ต้องการแทรก URL ของรูปภาพ';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'ต้องระบุชื่อ';

  @override
  String get advancedSettingSearchProviderUrlRequired => 'ต้องระบุรูปแบบ URL';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'รูปแบบ URL ต้องมีตัวยึดตำแหน่ง \"$query\"';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'รูปแบบ URL ต้องมีตัวยึดตำแหน่ง \"$url\"';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'รูปแบบ URL ต้องเป็น URL ที่ถูกต้อง';

  @override
  String get advancedSettingAddSearchProviderAction => 'เพิ่ม';

  @override
  String get advancedSettingEditSearchProviderAction => 'แก้ไข';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'ลบ';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $engineName';
  }

  @override
  String get userSettingsNavApplications => 'แอปพลิเคชัน';

  @override
  String get userSettingsNavAppLogs => 'บันทึกแอป';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'นโยบายความเป็นส่วนตัวของแอป Fluxer';

  @override
  String get userSettingsTitle => 'การตั้งค่า';

  @override
  String get userSettingsCopyAppInfo => 'คัดลอกข้อมูลแอป';

  @override
  String get userSettingsNavDeveloperTools => 'เครื่องมือสำหรับนักพัฒนา';

  @override
  String get userSettingsNavLimitsConfig => 'การตั้งค่าขีดจำกัด';

  @override
  String get userSettingsNavFeatureFlags => 'ฟีเจอร์แฟล็ก';

  @override
  String get userSettingsNavHelp => 'ความช่วยเหลือและการสนับสนุน';

  @override
  String get userSettingsNavWhatsNew => 'มีอะไรใหม่';

  @override
  String get userSettingsJoinFluxerLabs => 'เข้าร่วม Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'ส่งความคิดเห็น';

  @override
  String get userSettingsNavAppLicenses => 'ใบอนุญาตแอป';

  @override
  String get userSettingsAppLicensesDescription =>
      'ซอฟต์แวร์โอเพนซอร์สที่ใช้ในแอปนี้ แอปนี้สร้างด้วย Flutter';

  @override
  String get userSettingsAppLicensesLoadError =>
      'ไม่สามารถโหลดรายการใบอนุญาตแอปได้';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ใบอนุญาต',
      one: '$count ใบอนุญาต',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'ออกจากระบบ';

  @override
  String get userSettingsLogOutConfirmTitle => 'ออกจากระบบหรือไม่';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'คุณสามารถลงชื่อเข้าใช้ได้ทุกเมื่อ';

  @override
  String get quickSwitcherTabSearch => 'ค้นหา';

  @override
  String get quickSwitcherTabFriends => 'เพื่อน';

  @override
  String get quickSwitcherSearchPlaceholder => 'ค้นหาช่อง ผู้คน หรือคอมมูนิตี้';

  @override
  String get quickSwitcherSearchFriends => 'ค้นหาเพื่อน';

  @override
  String get quickSwitcherNoMatchesFound => 'ไม่พบผลลัพธ์';

  @override
  String get quickSwitcherEmptyHint =>
      'ลองใช้ชื่ออื่น หรือใช้คำนำหน้า @ / # / ! / * เพื่อกรองผลลัพธ์';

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
  String get quickSwitcherSectionPeople => 'ผู้คน';

  @override
  String get quickSwitcherSectionGroupMessages => 'ข้อความกลุ่ม';

  @override
  String get quickSwitcherSectionTextChannels => 'ช่องข้อความ';

  @override
  String get quickSwitcherSectionThreads => 'เธรด';

  @override
  String get quickSwitcherSectionVoiceChannels => 'ช่องเสียง';

  @override
  String get quickSwitcherSectionCommunities => 'คอมมูนิตี้';

  @override
  String get quickSwitcherSectionSettings => 'การตั้งค่า';

  @override
  String get quickSwitcherHomeLabel => 'หน้าแรก';

  @override
  String get quickSwitcherDirectMessagesLabel => 'ข้อความส่วนตัว';

  @override
  String get quickSwitcherFavoritesLabel => 'รายการโปรด';

  @override
  String get quickSwitcherUserSettingsLabel => 'การตั้งค่าผู้ใช้';

  @override
  String get quickSwitcherNotificationsLabel => 'การแจ้งเตือน';

  @override
  String get quickSwitcherBookmarksLabel => 'บุ๊กมาร์ก';

  @override
  String get savedMessagesEmptyTitle => 'ไม่มีบุ๊กมาร์ก';

  @override
  String get savedMessagesEmptyBody =>
      'บุ๊กมาร์กข้อความเพื่อบันทึกไว้อ่านภายหลัง';

  @override
  String get savedMessagesEndBody => 'ไม่มีอะไรให้ดูอีกแล้ว';

  @override
  String get savedMessagesRemoveTooltip => 'ลบบุ๊กมาร์ก';

  @override
  String get savedMessagesAddedToast => 'เพิ่มไปยังบุ๊กมาร์กแล้ว';

  @override
  String get savedMessagesRemovedToast => 'นำออกจากบุ๊กมาร์กแล้ว';

  @override
  String get quickSwitcherMentionsLabel => 'การกล่าวถึง';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'ยังไม่มีเพื่อน';

  @override
  String get quickSwitcherFriendsEmptyHint => 'เพิ่มเพื่อนเพื่อเริ่มต้นใช้งาน';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'ไม่มีเพื่อนที่ตรงกับการค้นหานี้';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'ลองใช้ชื่ออื่น';

  @override
  String get quickSwitcherSearchAliasUser => 'ผู้ใช้';

  @override
  String get quickSwitcherSearchAliasYou => 'คุณ';

  @override
  String get quickSwitcherSearchAliasDm => 'DM';

  @override
  String get quickSwitcherSearchAliasDms => 'ข้อความส่วนตัว';

  @override
  String get quickSwitcherSearchAliasMessages => 'ข้อความ';

  @override
  String get quickSwitcherSearchAliasFav => 'รายการโปรด';

  @override
  String get quickSwitcherSearchAliasStarred => 'ติดดาว';

  @override
  String get quickSwitcherSearchAliasInbox => 'กล่องข้อความ';

  @override
  String get quickSwitcherSearchAliasSaved => 'บันทึกแล้ว';

  @override
  String get uiClose => 'ปิด';

  @override
  String get chatJumpToBottom => 'เลื่อนไปยังด้านล่าง';

  @override
  String get chatUnreadDividerNew => 'ใหม่';

  @override
  String get uiConfirm => 'ยืนยัน';

  @override
  String get uiUnderstood => 'รับทราบ';

  @override
  String get uiLoading => 'กำลังโหลด';

  @override
  String get uiSearch => 'ค้นหา';

  @override
  String get uiStartCall => 'เริ่มโทร';

  @override
  String get uiStartVideoCall => 'เริ่มวิดีโอคอล';

  @override
  String get uiPlay => 'เล่น';

  @override
  String get uiPause => 'หยุดชั่วคราว';

  @override
  String get uiDownload => 'ดาวน์โหลด';

  @override
  String get uiMoreActions => 'การดำเนินการเพิ่มเติม';

  @override
  String get uiUnsavedChanges => 'การเปลี่ยนแปลงที่ยังไม่ได้บันทึก';

  @override
  String get uiReset => 'รีเซ็ต';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'เปิดตัวเลือกสี';

  @override
  String get uiSelectPlaceholder => 'เลือก';

  @override
  String get uiSearchPlaceholder => 'ค้นหา';

  @override
  String get uiNoOptionsFound => 'ไม่พบตัวเลือก';

  @override
  String get uiDismissNotification => 'ปิดการแจ้งเตือน';

  @override
  String get uiColorPickerTitle => 'ตัวเลือกสี';

  @override
  String get mentionConfirmTitle => 'กล่าวถึงทุกคนหรือไม่?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'การดำเนินการนี้จะแจ้งเตือนสมาชิก $count คน ดำเนินการต่อหรือไม่?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'การดำเนินการนี้จะแจ้งเตือนสมาชิกที่ออนไลน์อยู่ $count คน ดำเนินการต่อหรือไม่?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'การดำเนินการนี้จะแจ้งเตือนสมาชิก $count คนที่มีบทบาท $roleName ต่อไปไหม';
  }

  @override
  String get mentionConfirmButton => 'กล่าวถึง';

  @override
  String get composerEmojiUnavailable => 'คุณไม่สามารถใช้อีโมจินี้ที่นี่ได้';

  @override
  String get instanceUrlLabel => 'URL อินสแตนซ์';

  @override
  String get instanceUrlPlaceholder => 'chat.example.org';

  @override
  String get instanceUrlHelper =>
      'Enter the exact address of the instance you want to use, such as chat.example.org or 203.0.113.5:8443.';

  @override
  String get resetToDefaultInstance => 'Reset to default instance';

  @override
  String get instanceConnect => 'เชื่อมต่อ';

  @override
  String get instanceConnecting => 'กำลังเชื่อมต่อ…';

  @override
  String get instanceConnectFailed => 'เชื่อมต่ออินสแตนซ์ไม่สำเร็จ';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'ไม่สามารถเชื่อมต่อกับ $domain ได้ ลองอีกครั้ง';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'ไม่สามารถอ่านการกำหนดค่าของอินสแตนซ์นี้ได้ โปรดตรวจสอบที่อยู่แล้วลองอีกครั้ง';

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
  String get instanceCompatibilityTitle => 'ไม่สามารถใช้อินสแตนซ์นี้ได้';

  @override
  String get instanceCompatibilityRetry => 'ลองอีกครั้ง';

  @override
  String get instanceCompatibilityUpdateApp => 'อัปเดตแอป';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'ตรวจสอบหน้าสถานะเพื่อดูข้อมูลอัปเดต';

  @override
  String get instanceCompatibilityStatusPageLink => 'หน้าสถานะ';

  @override
  String get recentInstances => 'อินสแตนซ์ล่าสุด';

  @override
  String removeRecentInstance(String domain) {
    return 'นำ $domain ออกจากอินสแตนซ์ล่าสุด';
  }

  @override
  String get instanceSheetTitle => 'เชื่อมต่อกับอินสแตนซ์';

  @override
  String get changeInstance => 'เปลี่ยน';

  @override
  String get instanceConnectionRequired =>
      'เชื่อมต่อกับอินสแตนซ์เพื่อลงชื่อเข้าใช้';

  @override
  String get guildNavbarDirectMessages => 'ข้อความส่วนตัว';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'สำรวจคอมมูนิตี้';

  @override
  String get discoveryExplore => 'สำรวจ';

  @override
  String get discoveryExplorePublicCommunities => 'สำรวจชุมชนสาธารณะ';

  @override
  String get discoveryListingSubheading =>
      'ต้องการลงรายการชุมชนของคุณที่นี่หรือไม่? สมัครหากคุณมีคุณสมบัติตรงตามข้อกำหนดใน การตั้งค่าชุมชน > สำรวจ';

  @override
  String get discoverySearchCommunities => 'ค้นหาคอมมูนิตี้';

  @override
  String get discoveryFilterByLanguage => 'กรองตามภาษา';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'ทุกภาษา';

  @override
  String get discoveryAllCategories => 'ทั้งหมด';

  @override
  String get discoveryCategoryGaming => 'เกม';

  @override
  String get discoveryCategoryMusic => 'เพลง';

  @override
  String get discoveryCategoryEntertainment => 'บันเทิง';

  @override
  String get discoveryCategoryEducation => 'การศึกษา';

  @override
  String get discoveryCategoryScienceAndTechnology => 'วิทยาศาสตร์และเทคโนโลยี';

  @override
  String get discoveryCategoryContentCreator => 'ผู้สร้างเนื้อหา';

  @override
  String get discoveryCategoryAnimeAndManga => 'อนิเมะและมังงะ';

  @override
  String get discoveryCategoryMoviesAndTv => 'ภาพยนตร์และทีวี';

  @override
  String get discoveryCategoryOther => 'อื่น ๆ';

  @override
  String get discoveryNoCommunitiesMatch => 'ไม่พบคอมมูนิตี้ที่ตรงกัน';

  @override
  String get discoveryJoinCommunity => 'เข้าร่วมคอมมูนิตี้';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'เข้าร่วมแล้ว';

  @override
  String discoveryOnlineCount(String count) {
    return '$count ออนไลน์';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString สมาชิก',
      one: 'สมาชิก $countString คน',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'ไม่มีคำอธิบาย';

  @override
  String get discoveryCommunities => 'คอมมูนิตี้';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'ไม่สามารถเข้าร่วมคอมมูนิตี้นี้ได้';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'เกิดข้อผิดพลาด โปรดลองอีกครั้งในภายหลัง';

  @override
  String get discoveryJoinErrorFullTitle => 'คอมมูนิตี้นี้เต็มแล้ว';

  @override
  String get discoveryJoinErrorFullMessage =>
      'คอมมูนิตี้นี้มีสมาชิกเต็มแล้ว คุณจึงเข้าร่วมตอนนี้ไม่ได้';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'คุณถึงขีดจำกัดจำนวนคอมมูนิตี้แล้ว';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'คุณเข้าร่วมคอมมูนิตี้ครบจำนวนสูงสุดแล้ว ออกจากคอมมูนิตี้หนึ่งแล้วลองอีกครั้ง';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'คุณไม่สามารถเข้าร่วมคอมมูนิตี้นี้ได้';

  @override
  String get discoveryJoinErrorBannedMessage => 'คุณถูกแบนจากคอมมูนิตี้นี้แล้ว';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'คอมมูนิตี้นี้ไม่พร้อมใช้งานแล้ว';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'คอมมูนิตี้นี้อาจออกจากหน้าสำรวจหรือปิดรับสมาชิกใหม่ไปแล้ว รีเฟรชหน้านี้แล้วจะไม่เห็นอีก';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'คุณทำเร็วเกินไป';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'โปรดรอสักครู่แล้วลองอีกครั้ง';

  @override
  String get guildNavbarAddCommunity => 'เพิ่มคอมมูนิตี้';

  @override
  String get guildNavbarHelp => 'ช่วยเหลือ';

  @override
  String get scrollIndicatorNew => 'ใหม่';

  @override
  String get scrollIndicatorNewMessages => 'ข้อความใหม่';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'ยุบ $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'เลือกแล้ว';

  @override
  String get guildNavbarGuildUnread => 'ยังไม่ได้อ่าน';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count การกล่าวถึง',
      one: 'การกล่าวถึง $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'ปิดเสียง';

  @override
  String get authShowPassword => 'แสดงรหัสผ่าน';

  @override
  String get authHidePassword => 'ซ่อนรหัสผ่าน';

  @override
  String get authCheckStillWorking => 'กำลังดำเนินการอยู่…';

  @override
  String get authVerificationFailed => 'ยืนยันตัวตนไม่สำเร็จ โปรดลองอีกครั้ง';

  @override
  String get chatLoadingMessages => 'กำลังโหลดข้อความ';

  @override
  String get friendsMessageFriend => 'ส่งข้อความ';

  @override
  String get friendsFriendActions => 'การดำเนินการของเพื่อน';

  @override
  String get friendsAcceptRequest => 'ตอบรับคำขอเป็นเพื่อน';

  @override
  String get friendsDeclineRequest => 'ปฏิเสธคำขอเป็นเพื่อน';

  @override
  String get friendsCancelRequest => 'ยกเลิกคำขอเป็นเพื่อน';

  @override
  String get friendsOpenInbox => 'กล่องข้อความ';

  @override
  String get friendsPageTitle => 'เพื่อนของฉัน';

  @override
  String get friendsActiveNowTitle => 'กำลังใช้งานอยู่';

  @override
  String get friendsActiveNowEmptyTitle => 'ตอนนี้เงียบจังเลย...';

  @override
  String get friendsActiveNowEmptyBody =>
      'เมื่อเพื่อนของคุณกำลังใช้งานช่องเสียง กิจกรรมของพวกเขาจะแสดงที่นี่';

  @override
  String get friendsTabOnline => 'ออนไลน์';

  @override
  String get friendsTabAll => 'ทั้งหมด';

  @override
  String get friendsTabPending => 'รอดำเนินการ';

  @override
  String get friendsTabBlocked => 'ถูกบล็อก';

  @override
  String get friendsSearchOnline => 'ค้นหาเพื่อนที่ออนไลน์';

  @override
  String get friendsSearchAll => 'ค้นหาเพื่อน';

  @override
  String get friendsSearchPending => 'ค้นหาคำขอที่รอดำเนินการ';

  @override
  String get friendsSearchBlocked => 'ค้นหาผู้ใช้ที่ถูกบล็อก';

  @override
  String get friendsEmptySearchTitle => 'ไม่มีเพื่อนที่ตรงกับการค้นหานี้';

  @override
  String get friendsEmptySearchBody => 'ลองใช้ชื่ออื่นหรือตรวจสอบการสะกด';

  @override
  String get friendsEmptyOnlineTitle => 'ไม่มีเพื่อนออนไลน์';

  @override
  String get friendsEmptyOnlineBody => 'เมื่อเพื่อนออนไลน์ จะมาปรากฏตรงนี้';

  @override
  String get friendsEmptyAllTitle => 'ยังไม่มีเพื่อน';

  @override
  String get friendsEmptyAllBody => 'ไปที่ไหนก็ต้องมีเพื่อนเยอะๆ';

  @override
  String get friendsEmptyPendingTitle => 'ไม่มีคำขอที่รอดำเนินการ';

  @override
  String get friendsEmptyPendingBody =>
      'คำขอเป็นเพื่อนที่รอดำเนินการจะแสดงที่นี่';

  @override
  String get friendsEmptyBlockedBody => 'คุณยังไม่ได้บล็อกใคร';

  @override
  String get friendsOutgoingStatus => 'คำขอเป็นเพื่อนที่ส่งไปแล้ว';

  @override
  String get friendsBlockedStatus => 'ถูกบล็อก';

  @override
  String get profileRemoveFriend => 'ลบเพื่อน';

  @override
  String get profileUnblockUser => 'เลิกบล็อกผู้ใช้';

  @override
  String get profileAcceptFriendRequest => 'ตอบรับคำขอเป็นเพื่อน';

  @override
  String get profileCancelFriendRequest => 'ยกเลิกคำขอเป็นเพื่อน';

  @override
  String get profileSendFriendRequest => 'เพิ่มเพื่อน';

  @override
  String get accountOverflowMenu => 'ตัวเลือกบัญชี';

  @override
  String get navHome => 'หน้าหลัก';

  @override
  String get navNotifications => 'การแจ้งเตือน';

  @override
  String get navYou => 'คุณ';

  @override
  String get guildFolderSettingsTitle => 'การตั้งค่าโฟลเดอร์';

  @override
  String get guildFolderNameLabel => 'ชื่อโฟลเดอร์';

  @override
  String get guildFolderColorLabel => 'สีของโฟลเดอร์';

  @override
  String get guildFolderShowIconWhenCollapsed => 'แสดงไอคอนเมื่อยุบ';

  @override
  String get guildFolderIconLabel => 'ไอคอนโฟลเดอร์';

  @override
  String get guildFolderDelete => 'ลบโฟลเดอร์';

  @override
  String get guildFolderIconFolder => 'โฟลเดอร์';

  @override
  String get guildFolderIconStar => 'ดาว';

  @override
  String get guildFolderIconHeart => 'หัวใจ';

  @override
  String get guildFolderIconBookmark => 'บุ๊กมาร์ก';

  @override
  String get guildFolderIconGameController => 'จอยเกม';

  @override
  String get guildFolderIconShield => 'โล่';

  @override
  String get guildFolderIconMusicNote => 'โน้ตเพลง';

  @override
  String get guildFolderMarkAsRead => 'ทำเครื่องหมายโฟลเดอร์ว่าอ่านแล้ว';

  @override
  String get guildBulkMuteCommunities => 'ปิดเสียงคอมมูนิตี้ทั้งหมด';

  @override
  String get guildBulkUnmuteCommunities => 'เลิกปิดเสียงคอมมูนิตี้ทั้งหมด';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'การตั้งค่าการแจ้งเตือนของคอมมูนิตี้';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'การตั้งค่าความเป็นส่วนตัวของคอมมูนิตี้';

  @override
  String get guildBulkAllowEveryoneAndHere => 'อนุญาตให้ @everyone และ @here';

  @override
  String get guildBulkAllowRoleMentions => 'อนุญาตให้กล่าวถึงบทบาท';

  @override
  String get guildBulkEnableMobilePush => 'เปิดการแจ้งเตือนแบบพุชบนมือถือ';

  @override
  String get guildBulkDisableMobilePush => 'ปิดการแจ้งเตือนบนมือถือ';

  @override
  String get guildBulkAllowDirectMessages => 'อนุญาตข้อความส่วนตัว';

  @override
  String get guildBulkBlockDirectMessages => 'บล็อกข้อความส่วนตัว';

  @override
  String get guildBulkAllowBotDirectMessages => 'อนุญาตให้บอทส่งข้อความส่วนตัว';

  @override
  String get guildBulkBlockBotDirectMessages => 'บล็อกข้อความส่วนตัวจากบอท';

  @override
  String get guildNavbarGroupDm => 'แชทกลุ่ม';

  @override
  String get guildNavbarCreateChannel => 'สร้างช่อง';

  @override
  String get guildNavbarChannelType => 'ประเภทช่อง';

  @override
  String get guildNavbarTextChannel => 'ช่องข้อความ';

  @override
  String get guildNavbarTextChannelDescription =>
      'ส่งข้อความ รูปภาพ GIF และอิโมจิ';

  @override
  String get guildNavbarVoiceChannel => 'ช่องเสียง';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'พูดคุยกันด้วยเสียง วิดีโอ และการแชร์หน้าจอ';

  @override
  String get guildNavbarLinkChannel => 'ช่องลิงก์';

  @override
  String get guildNavbarLinkChannelDescription =>
      'เข้าถึงเว็บไซต์หรือแหล่งข้อมูลภายนอกได้อย่างรวดเร็ว';

  @override
  String get guildNavbarNameLabel => 'ชื่อ';

  @override
  String get guildNavbarNewChannelHint => 'ช่องใหม่';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'เลือกประเภทช่อง';

  @override
  String get guildNavbarPrivateChannel => 'ช่องส่วนตัว';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'เฉพาะสมาชิกและบทบาทที่เลือกเท่านั้นที่จะดูช่องนี้ได้';

  @override
  String get guildNavbarAddMembersOrRoles => 'เพิ่มสมาชิกหรือบทบาท';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'ค้นหาสมาชิกหรือบทบาท';

  @override
  String get guildNavbarCreateCategory => 'สร้างหมวดหมู่';

  @override
  String get guildNavbarNewCategoryHint => 'หมวดหมู่ใหม่';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'ชวนเพื่อนมาที่ $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'ผู้รับจะถูกนำไปยัง #$channelName';
  }

  @override
  String get guildNavbarSearchFriends => 'ค้นหาเพื่อน';

  @override
  String get guildNavbarNoFriendsYet => 'ยังไม่มีเพื่อน';

  @override
  String get guildNavbarNoResults => 'ไม่พบผลลัพธ์';

  @override
  String get guildNavbarInviteLinkPrompt => 'หรือส่งลิงก์เชิญให้เพื่อน:';

  @override
  String get guildNavbarInviteLink => 'ลิงก์เชิญ';

  @override
  String get guildNavbarCopy => 'คัดลอก';

  @override
  String get guildNavbarCopied => 'คัดลอกแล้ว!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'ลิงก์เชิญของคุณจะหมดอายุใน 7 วัน';

  @override
  String get guildNavbarInviteNeverExpires => 'ลิงก์เชิญนี้จะไม่มีวันหมดอายุ';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'ลิงก์เชิญของคุณจะหมดอายุใน $duration';
  }

  @override
  String get guildNavbarEditInviteLink => 'แก้ไขลิงก์เชิญ';

  @override
  String get guildNavbarInviteLinkSettings => 'การตั้งค่าลิงก์เชิญ';

  @override
  String get guildNavbarExpireAfter => 'หมดอายุใน';

  @override
  String get guildNavbarMaxUses => 'จำนวนครั้งที่ใช้ได้สูงสุด';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'ให้สิทธิ์เข้าเป็นสมาชิกชั่วคราว';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'สมาชิกจะถูกลบออกเมื่อออฟไลน์ เว้นแต่จะได้รับมอบหมายบทบาท';

  @override
  String get guildNavbarCreateNewLink => 'สร้างลิงก์ใหม่';

  @override
  String get guildNavbarSent => 'ส่งแล้ว';

  @override
  String get guildNavbarInvite => 'เชิญ';

  @override
  String get guildNavbarLeaveCommunityTitle => 'ออกจากคอมมูนิตี้';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'คุณแน่ใจหรือไม่ว่าต้องการออกจากชุมชนนี้? คุณจะไม่สามารถดูข้อความใดๆ ได้อีกต่อไป';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'ออกจากคอมมูนิตี้';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'ลบข้อความของคุณในคอมมูนิตี้นี้ใช่หรือไม่';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'ลบข้อความทั้งหมดที่คุณส่งที่นี่อย่างถาวร ในทุกช่อง จะไม่สามารถยกเลิกได้';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'ลบข้อความของฉัน';

  @override
  String get guildNavbarDeletedYourMessages => 'ลบข้อความของคุณแล้ว';

  @override
  String get guildNavbarCouldNotDeleteYourMessages => 'ลบข้อความของคุณไม่ได้';

  @override
  String get guildNavbarRemoveOverride => 'ลบการตั้งค่าเฉพาะ';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'ปิดเสียงจนถึง $formattedDate';
  }

  @override
  String get channelMutedHint => 'ปิดเสียงอยู่';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'เข้าถึงได้โดยเจ้าหน้าที่ $productName เท่านั้น';
  }

  @override
  String get guildNavbarInvitesPaused => 'ขณะนี้ปิดรับคำเชิญในคอมมูนิตี้นี้';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'ระงับคำเชิญชั่วคราวหลังจากการโจมตีที่น่าสงสัย';

  @override
  String get guildNavbarDurationNever => 'ไม่หมดอายุ';

  @override
  String get guildNavbarDuration30Minutes => '30 นาที';

  @override
  String get guildNavbarDuration1Hour => '1 ชั่วโมง';

  @override
  String get guildNavbarDuration6Hours => '6 ชั่วโมง';

  @override
  String get guildNavbarDuration12Hours => '12 ชั่วโมง';

  @override
  String get guildNavbarDuration1Day => '1 วัน';

  @override
  String get guildNavbarDuration7Days => '7 วัน';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count วินาที';
  }

  @override
  String get guildNavbarNever => 'ไม่เลย';

  @override
  String get guildNavbarNoLimit => 'ไม่จำกัด';

  @override
  String get guildNavbarOneUse => 'ใช้ได้ 1 ครั้ง';

  @override
  String guildNavbarUses(int count) {
    return '$count ครั้ง';
  }

  @override
  String get guildMenuMarkAsRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get guildMenuInviteMembers => 'เชิญสมาชิก';

  @override
  String get guildMenuCommunitySettings => 'การตั้งค่าคอมมูนิตี้';

  @override
  String get guildMenuEditCommunityProfile => 'แก้ไขโปรไฟล์คอมมูนิตี้';

  @override
  String get guildMenuUnmuteCommunity => 'เลิกปิดเสียงคอมมูนิตี้';

  @override
  String get guildMenuMuteCommunity => 'ปิดเสียงคอมมูนิตี้';

  @override
  String get guildMenuHideMutedChannels => 'ซ่อนช่องที่ปิดเสียง';

  @override
  String get guildMenuDebugCommunity => 'ดีบักคอมมูนิตี้';

  @override
  String get guildMenuCopyCommunityId => 'คัดลอก ID คอมมูนิตี้';

  @override
  String get guildMenuReportCommunity => 'รายงานคอมมูนิตี้';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'จนถึง $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'ทั่วไป';

  @override
  String get guildMenuSettingsRoles => 'บทบาทและสิทธิ์';

  @override
  String get guildMenuSettingsEmoji => 'อิโมจิ';

  @override
  String get guildMenuSettingsStickers => 'สติกเกอร์';

  @override
  String get guildMenuSettingsSafetyModeration => 'ความปลอดภัยและการกลั่นกรอง';

  @override
  String get guildMenuSettingsActivityLog => 'บันทึกกิจกรรม';

  @override
  String get guildMenuSettingsWebhooks => 'Webhook';

  @override
  String get guildMenuSettingsDiscovery => 'สำรวจ';

  @override
  String get guildMenuSettingsMembers => 'สมาชิก';

  @override
  String get guildMenuSettingsInviteLinks => 'คำเชิญ';

  @override
  String get guildMenuSettingsBans => 'การแบน';

  @override
  String get guildMenuSettingsChannels => 'ช่อง';

  @override
  String get guildSettingsNoPermission => 'คุณไม่มีสิทธิ์ดูแท็บการตั้งค่านี้';

  @override
  String get guildSettingsOverviewIconTitle => 'ไอคอน';

  @override
  String get guildSettingsOverviewBannerTitle => 'แบนเนอร์';

  @override
  String get guildSettingsOverviewNameTitle => 'ชื่อ';

  @override
  String get guildSettingsOverviewNameHint => 'คอมมูนิตี้สุดเจ๋งของฉัน';

  @override
  String get guildSettingsCreateRole => 'สร้างบทบาท';

  @override
  String get guildSettingsRolesListTitle => 'บทบาท';

  @override
  String get guildSettingsRolesNewRole => 'บทบาทใหม่';

  @override
  String get guildSettingsRolesDeleteRole => 'ลบบทบาท';

  @override
  String get guildSettingsRolesBackToRoles => 'กลับไปที่บทบาท';

  @override
  String get guildSettingsBackToSettings => 'กลับไปที่การตั้งค่า';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'แก้ไข \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle => 'ตั้งค่าบทบาทและสิทธิ์';

  @override
  String get guildSettingsRolesDisplaySection => 'การแสดงผล';

  @override
  String get guildSettingsRolesRoleName => 'ชื่อบทบาท';

  @override
  String get guildSettingsRolesRoleColor => 'สีของบทบาท';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'พิมพ์สี (hex, rgb(), hsl() หรือชื่อ) หรือใช้เครื่องมือเลือกสี';

  @override
  String get guildSettingsRolesShowSeparately => 'แสดงบทบาทนี้แยกต่างหาก';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'แสดงสมาชิกที่มีบทบาทนี้ในส่วนของตนเองในรายการสมาชิก';

  @override
  String get guildSettingsRolesAllowMentions => 'อนุญาตให้กล่าวถึงบทบาทนี้';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'สมาชิกที่มีสิทธิ์ \"$permission\" สามารถกล่าวถึงบทบาทได้เสมอ โดยไม่คำนึงถึงการตั้งค่านี้';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'ไอคอนบทบาท';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'อัปโหลดรูปภาพหรือเลือกอิโมจิ ข้างชื่อสมาชิกจะแสดงไอคอนของบทบาทสูงสุดที่มีไอคอน';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats ขนาดอย่างน้อย $minimumSize ไม่เกิน $maxSize';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'อัปโหลดไอคอนบทบาท';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'ไอคอนบทบาทปัจจุบัน $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'ไอคอนบทบาทปัจจุบัน รูปภาพที่อัปโหลด';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'เลือกอิโมจิ';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'อัปโหลดรูปภาพ';

  @override
  String get guildSettingsRolesRoleIconRemove => 'ลบไอคอน';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'ไม่รองรับไอคอนแบบเคลื่อนไหว ใช้ภาพนิ่งแทน';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'ไม่รองรับไฟล์ประเภทนี้ ประเภทที่รองรับคือ $formats';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'โหลดรูปภาพนี้ไม่ได้ ลองใช้รูปอื่น';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'ลักษณะการแสดงผลของข้อความ';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'ไอคอนบทบาท $roleName';
  }

  @override
  String get roleIconCropTitle => 'ครอบตัดไอคอนบทบาท';

  @override
  String get roleIconCropSave => 'บันทึกไอคอน';

  @override
  String get roleIconCropSkip => 'ข้ามการครอบตัด';

  @override
  String get roleIconCropFailed => 'ครอบตัดไอคอนไม่สำเร็จ ลองอีกครั้ง';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'ลากเพื่อปรับตำแหน่งไอคอนบทบาท และใช้ล้อเลื่อนเมาส์หรือบีบนิ้วเพื่อซูม ขนาดขั้นต่ำที่แนะนำคือ $minimumWidth×$minimumHeight พิกเซล';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'ใช้ปุ่มนี้เพื่อล้างสิทธิ์ทั้งหมดอย่างรวดเร็ว';

  @override
  String get guildSettingsRolesClearPermissions => 'ล้างสิทธิ์';

  @override
  String get guildSettingsRolesPermissionsSection => 'สิทธิ์';

  @override
  String get guildSettingsRolesSearchPermissions => 'ค้นหาสิทธิ์';

  @override
  String get guildSettingsRolesDenseLayout => 'เลย์เอาต์กระชับ';

  @override
  String get guildSettingsRolesComfyLayout => 'เลย์เอาต์ที่ดูสบายตา';

  @override
  String get guildSettingsRolesSingleColumn => 'คอลัมน์เดียว';

  @override
  String get guildSettingsRolesTwoColumns => 'สองคอลัมน์';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'ไม่พบสิทธิ์';

  @override
  String get guildSettingsRolesHoistOrder => 'ลำดับการแสดงแยก';

  @override
  String get guildSettingsRolesResetHoistOrder => 'รีเซ็ตเป็นค่าเริ่มต้น';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'ลากบทบาทเพื่อจัดเรียงลำดับการแสดงในรายการสมาชิก';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'ไม่มีบทบาทที่แสดงแยกกัน เปิดใช้ \"แสดงบทบาทนี้แยกกัน\" ในบทบาทเพื่อดูที่นี่';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'คุณต้องมีสิทธิ์ \"$permission\" เพื่อแก้ไขสิทธิ์เหล่านี้';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'คุณไม่สามารถแก้ไขบทบาทที่เท่ากันหรือสูงกว่าบทบาทสูงสุดของคุณได้';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'คุณไม่สามารถให้สิทธิ์ที่คุณไม่มีได้';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'คุณไม่สามารถลบสิทธิ์นี้ได้ เนื่องจากจะเป็นการลบสิทธิ์ออกจากตัวคุณเอง';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'อัปเดตบทบาทสำเร็จแล้ว';

  @override
  String get guildSettingsRolesCreatedSuccess => 'สร้างบทบาทสำเร็จแล้ว';

  @override
  String get guildSettingsRolesDeletedSuccess => 'ลบบทบาทสำเร็จแล้ว';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'ลำดับการแสดงแยกกลับเป็นค่าเริ่มต้นแล้ว';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'ต้องระบุชื่อบทบาท';

  @override
  String get guildSettingsRolesNameRequiredBody => 'ตั้งชื่อบทบาทก่อนบันทึก';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'สร้างบทบาทไม่ได้';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'อัปเดตบทบาทไม่ได้';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'ลบบทบาทไม่ได้';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" ลบไม่ได้ ลองอีกครั้ง';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'รีเซ็ตลำดับการแสดงแยกไม่สำเร็จ';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'ลองอีกครั้งในอีกสักครู่';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบสิทธิ์ $name สมาชิกทุกคนที่มีสิทธิ์นี้จะไม่มีสิทธิ์อีกต่อไป';
  }

  @override
  String get permissionCategoryCommunityWide => 'ทั้งคอมมูนิตี้';

  @override
  String get permissionCategoryMessagesMedia => 'ข้อความและสื่อ';

  @override
  String get permissionCategoryModeration => 'การดูแล';

  @override
  String get permissionCategoryChannelAccess => 'การเข้าถึงช่อง';

  @override
  String get permissionCategoryChannelManagement => 'การจัดการช่อง';

  @override
  String get permissionCategoryAudioVideo => 'เสียงและวิดีโอ';

  @override
  String get permissionAdministrator => 'ผู้ดูแลระบบ';

  @override
  String get permissionAdministratorDescription =>
      'ให้สิทธิ์ทั้งหมดและข้ามข้อจำกัดของช่อง มีความละเอียดอ่อนสูง';

  @override
  String get permissionViewActivityLog => 'ดูบันทึกกิจกรรม';

  @override
  String get permissionViewActivityLogDescription =>
      'อ่านบันทึกกิจกรรมของคอมมูนิตี้เกี่ยวกับการเปลี่ยนแปลงและการดำเนินการดูแล';

  @override
  String get permissionManageCommunity => 'จัดการคอมมูนิตี้';

  @override
  String get permissionManageCommunityDescription =>
      'แก้ไขการตั้งค่าทั่วไป เช่น ชื่อ คำอธิบาย และไอคอน';

  @override
  String get permissionManageRoles => 'จัดการบทบาท';

  @override
  String get permissionManageRolesDescription =>
      'สร้าง แก้ไข หรือลบบทบาทที่ต่ำกว่าบทบาทสูงสุดของคุณ รวมถึงแก้ไขการแทนที่สิทธิ์ช่องได้ด้วย';

  @override
  String get permissionManageChannels => 'จัดการช่อง';

  @override
  String get permissionManageChannel => 'จัดการช่อง';

  @override
  String get permissionManageChannelDescription =>
      'เปลี่ยนชื่อและแก้ไขการตั้งค่าช่องนี้';

  @override
  String get permissionManagePermissions => 'จัดการสิทธิ์';

  @override
  String get permissionManagePermissionsDescription =>
      'แก้ไขการแทนที่สิทธิ์สำหรับบทบาทและสมาชิกในช่องนี้';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'สร้าง แก้ไข หรือลบ webhook สำหรับช่องนี้';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'ดูรายชื่อสมาชิกของช่องนี้';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'จัดการลิงก์เชิญสำหรับช่องนี้';

  @override
  String get permissionOverwriteDeny => 'ปฏิเสธ';

  @override
  String get permissionOverwriteInherit => 'เป็นกลาง (สืบทอดค่า)';

  @override
  String get permissionOverwriteAllow => 'อนุญาต';

  @override
  String get permissionOverwriteSetAllHelp =>
      'ใช้ปุ่มเหล่านี้เพื่อตั้งค่าสิทธิ์ทั้งหมดอย่างรวดเร็ว';

  @override
  String get permissionManageChannelsDescription =>
      'สร้าง แก้ไข หรือลบช่องและหมวดหมู่';

  @override
  String get permissionKickMembers => 'เตะสมาชิกออก';

  @override
  String get permissionBanMembers => 'แบนสมาชิก';

  @override
  String get permissionCreateInviteLinks => 'สร้างลิงก์เชิญ';

  @override
  String get permissionChangeOwnNickname => 'เปลี่ยนชื่อเล่นของตัวเอง';

  @override
  String get permissionChangeOwnNicknameDescription => 'อัปเดตชื่อเล่นของคุณ';

  @override
  String get permissionManageNicknames => 'จัดการชื่อเล่น';

  @override
  String get permissionManageNicknamesDescription =>
      'เปลี่ยนชื่อเล่นของสมาชิกคนอื่น';

  @override
  String get permissionCreateEmojiStickers => 'สร้างอิโมจิและสติกเกอร์';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'อัปโหลดอิโมจิและสติกเกอร์ใหม่ รวมถึงจัดการผลงานของคุณเอง';

  @override
  String get permissionManageEmojiStickers => 'จัดการอิโมจิและสติกเกอร์';

  @override
  String get permissionManageEmojiStickersDescription =>
      'แก้ไขหรือลบอิโมจิและสติกเกอร์ที่สมาชิกคนอื่นสร้างไว้';

  @override
  String get permissionManageWebhooks => 'จัดการ webhook';

  @override
  String get permissionManageWebhooksDescription =>
      'สร้าง แก้ไข หรือลบ webhook';

  @override
  String get permissionSendMessages => 'ส่งข้อความ';

  @override
  String get permissionSendTtsMessages => 'ส่งข้อความ TTS';

  @override
  String get permissionSendTtsMessagesDescription => 'ส่งข้อความเสียงพูด';

  @override
  String get permissionManageMessages => 'จัดการข้อความ';

  @override
  String get permissionManageMessagesDescription =>
      'ลบข้อความของสมาชิกคนอื่นได้ การปักหมุดข้อความจะถูกควบคุมแยกต่างหาก';

  @override
  String get permissionPinMessages => 'ปักหมุดข้อความ';

  @override
  String get permissionEmbedLinks => 'ฝังลิงก์';

  @override
  String get permissionAttachFiles => 'แนบไฟล์';

  @override
  String get permissionMentionEveryone => 'ใช้ @everyone/@here และ @role';

  @override
  String get permissionMentionEveryoneDescription =>
      'กล่าวถึงทุกคนหรือบทบาทใดก็ได้ (แม้ว่าบทบาทนั้นจะไม่ได้ตั้งค่าให้กล่าวถึงได้ก็ตาม)';

  @override
  String get permissionUseExternalEmoji => 'ใช้อิโมจิจากภายนอก';

  @override
  String get permissionUseExternalEmojiDescription =>
      'ใช้อิโมจิจากคอมมูนิตี้อื่น';

  @override
  String get permissionUseExternalStickers => 'ใช้สติกเกอร์จากภายนอก';

  @override
  String get permissionAddReactions => 'เพิ่มรีแอ็กชัน';

  @override
  String get permissionAddReactionsDescription =>
      'เพิ่มรีแอ็กชันใหม่ให้ข้อความ';

  @override
  String get permissionBypassSlowmode => 'ข้ามโหมดจำกัดเวลา';

  @override
  String get permissionBypassSlowmodeDescription =>
      'ข้ามการจำกัดอัตราการส่งข้อความของแต่ละช่อง';

  @override
  String get permissionTimeOutMembers => 'พักการใช้งานสมาชิกชั่วคราว';

  @override
  String get permissionTimeOutMembersDescription =>
      'ระงับไม่ให้สมาชิกส่งข้อความ แสดงรีแอ็กชัน และเข้าร่วมช่องเสียงตามระยะเวลาที่กำหนด';

  @override
  String get permissionViewChannel => 'ดูช่อง';

  @override
  String get permissionViewChannelMembers => 'ดูสมาชิกช่อง';

  @override
  String get permissionViewChannelMembersDescription =>
      'ดูรายชื่อสมาชิกของช่องต่างๆ ในคอมมูนิตี้นี้';

  @override
  String get permissionConnect => 'เชื่อมต่อ';

  @override
  String get permissionSpeak => 'พูด';

  @override
  String get permissionStreamVideo => 'สตรีมวิดีโอ';

  @override
  String get permissionUseVoiceActivity => 'ใช้การตรวจจับเสียงพูด';

  @override
  String get permissionUseVoiceActivityDescription =>
      'หากไม่มีสิทธิ์นี้ จะต้องใช้การกดเพื่อพูด';

  @override
  String get permissionPrioritySpeaker => 'ผู้พูดสำคัญ';

  @override
  String get permissionMuteMembers => 'ปิดไมโครโฟนของสมาชิก';

  @override
  String get permissionDeafenMembers => 'ปิดเสียงทั้งหมดของสมาชิก';

  @override
  String get permissionMoveMembers => 'ย้ายสมาชิก';

  @override
  String get permissionMoveMembersDescription =>
      'ลากสมาชิกไปยังช่องอื่นที่พวกเขาสามารถเข้าถึงได้';

  @override
  String get permissionSetVoiceRegion => 'ตั้งค่าภูมิภาคเสียง';

  @override
  String get permissionManageThreads => 'จัดการเธรด';

  @override
  String get permissionManageThreadsDescription =>
      'เปลี่ยนชื่อ เก็บถาวร ล็อก และลบเธรด ตั้งค่าโหมดจำกัดเวลา และดูเธรดส่วนตัว';

  @override
  String get permissionCreatePublicThreads => 'สร้างเธรดสาธารณะ';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'เริ่มเธรดที่ทุกคนที่ดูช่องได้สามารถมองเห็น';

  @override
  String get permissionCreatePrivateThreads => 'สร้างเธรดส่วนตัว';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'เริ่มเธรดสำหรับผู้ที่ได้รับเชิญเท่านั้น';

  @override
  String get permissionSendMessagesInThreads => 'ส่งข้อความในเธรด';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'ส่งข้อความในเธรดและโพสต์ฟอรัม';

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
  String get threadErrorArchived => 'เธรดนี้ถูกเก็บถาวรแล้ว';

  @override
  String get threadErrorLocked =>
      'เธรดนี้ถูกล็อก เฉพาะผู้ดูแลเท่านั้นที่โพสต์หรือเปิดใหม่ได้';

  @override
  String get threadErrorAlreadyCreated => 'มีเธรดสำหรับข้อความนี้อยู่แล้ว';

  @override
  String get threadErrorMaxActiveThreads =>
      'คอมมูนิตี้นี้มีเธรดที่ใช้งานอยู่ครบจำนวนสูงสุดแล้ว';

  @override
  String get threadErrorMaxMembers => 'เธรดนี้มีสมาชิกครบจำนวนสูงสุดแล้ว';

  @override
  String get threadErrorMaxPinnedPosts =>
      'ปักหมุดโพสต์ได้เพียงหนึ่งโพสต์ในฟอรัมนี้';

  @override
  String get threadErrorMaxForumTags => 'ฟอรัมมีแท็กได้สูงสุด 20 แท็ก';

  @override
  String get threadErrorTagNamesUnique => 'ชื่อแท็กต้องไม่ซ้ำกัน';

  @override
  String get threadErrorNoTagsForEveryone =>
      'เพิ่มแท็กที่ทุกคนใช้ได้ก่อนกำหนดให้ต้องใส่แท็ก';

  @override
  String get threadErrorTagRequired =>
      'เลือกแท็กอย่างน้อยหนึ่งแท็กสำหรับโพสต์นี้';

  @override
  String get threadErrorUnknownTag => 'แท็กที่เลือกไว้บางแท็กไม่มีอยู่แล้ว';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'การตั้งค่าการแจ้งเตือนเหล่านั้นใช้กับเธรดไม่ได้';

  @override
  String get threadErrorSearchIndexNotReady =>
      'โพสต์ยังอยู่ระหว่างการจัดทำดัชนี โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get threadErrorInvalidChannelType =>
      'การดำเนินการนี้ไม่พร้อมใช้งานในช่องนี้';

  @override
  String get threadCreate => 'สร้างเธรด';

  @override
  String get threadName => 'ชื่อเธรด';

  @override
  String get threadNameRequired => 'โปรดตั้งชื่อเธรด';

  @override
  String get threadNewThreadPlaceholder => 'เธรดใหม่';

  @override
  String get threadPrivate => 'เธรดส่วนตัว';

  @override
  String get threadPrivateDescription =>
      'เฉพาะผู้ที่คุณเชิญและผู้ดูแลเท่านั้นที่สามารถเห็นเธรดนี้ได้';

  @override
  String get threadStarterMessage => 'ข้อความ';

  @override
  String get threadStarterMessagePlaceholder =>
      'พิมพ์ข้อความเพื่อเริ่มการสนทนา!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'คุณสามารถเริ่มเธรดใหม่ได้ในอีก $seconds วินาที',
      one: 'คุณสามารถเริ่มเธรดใหม่ได้ในอีก $seconds วินาที',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'ไม่สามารถสร้างเธรดได้: $detail';
  }

  @override
  String get threadBrowserTitle => 'เธรด';

  @override
  String get threadBrowserActive => 'ใช้งานอยู่';

  @override
  String get threadBrowserArchived => 'ปิดแล้ว';

  @override
  String get threadBrowserJoined => 'เข้าร่วมแล้ว';

  @override
  String get threadBrowserOtherActive => 'เธรดอื่นที่ใช้งานอยู่';

  @override
  String get threadBrowserPublic => 'เธรดสาธารณะ';

  @override
  String get threadBrowserPrivate => 'เธรดส่วนตัว';

  @override
  String get threadBrowserEmpty =>
      'ไม่มีเธรด จดจ่อกับบทสนทนาได้ด้วยเธรด ซึ่งเป็นช่องข้อความชั่วคราว';

  @override
  String get threadBrowserArchivedEmpty => 'ไม่มีเธรดที่ปิดแล้ว';

  @override
  String get threadBrowserLoadMore => 'โหลดเพิ่มเติม';

  @override
  String get threadBrowserSearch => 'ค้นหาเธรด';

  @override
  String get threadBrowserSearchEmpty => 'ไม่พบเธรดที่ตรงกัน';

  @override
  String get threadBrowserSearchEmptyHint =>
      'ลองใช้ชื่ออื่น หรือตรวจสอบแท็บอื่น';

  @override
  String get threadBrowserSearchFailed =>
      'ไม่สามารถค้นหาเธรดได้ โปรดลองอีกครั้งในภายหลัง';

  @override
  String get threadBrowserSearchIndexing =>
      'กำลังเตรียมการค้นหาสำหรับคอมมูนิตี้นี้ จะลองอีกครั้งในอีกสักครู่...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ข้อความ',
      one: '$count ข้อความ',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'บทบาทที่ถูกกล่าวถึงบางบทบาทไม่ได้ถูกเพิ่มเข้าในเธรดนี้';

  @override
  String get threadMembers => 'สมาชิกเธรด';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สมาชิก $count คน',
      one: 'สมาชิก $count คน',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'ยังไม่มีใครเข้าร่วมเธรดนี้';

  @override
  String threadRemoveMember(String name) {
    return 'นำ $name ออกจากเธรด';
  }

  @override
  String get threadJoin => 'เข้าร่วมเธรด';

  @override
  String get threadLeave => 'ออกจากเธรด';

  @override
  String get threadJoinNotice =>
      'เข้าร่วมเธรดนี้เพื่อติดตามในรายการช่องของคุณและรับการแจ้งเตือน';

  @override
  String get threadArchivedNotice =>
      'เธรดนี้ถูกปิดแล้ว การส่งข้อความจะเปิดเธรดนี้อีกครั้ง';

  @override
  String get threadLockedNotice =>
      'เธรดนี้ถูกล็อกแล้ว เฉพาะผู้ดูแลเท่านั้นที่สามารถส่งข้อความได้';

  @override
  String get threadArchive => 'ปิดเธรด';

  @override
  String get threadUnarchive => 'เปิดเธรดอีกครั้ง';

  @override
  String get threadLock => 'ล็อกเธรด';

  @override
  String get threadUnlock => 'ปลดล็อกเธรด';

  @override
  String get threadDelete => 'ลบเธรด';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการลบ $threadName การดำเนินการนี้ไม่สามารถย้อนกลับได้';
  }

  @override
  String get threadDeleted => 'ลบเธรดแล้ว';

  @override
  String get threadMarkAsRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get threadMute => 'ปิดเสียงเธรด';

  @override
  String get threadUnmute => 'เลิกปิดเสียงเธรด';

  @override
  String get threadMuted => 'ปิดเสียงเธรดแล้ว';

  @override
  String get threadUnmuted => 'เลิกปิดเสียงเธรดแล้ว';

  @override
  String get threadNotificationSettings => 'การตั้งค่าการแจ้งเตือน';

  @override
  String get threadNotificationParentDefault => 'ใช้ค่าเริ่มต้นของช่อง';

  @override
  String get threadCopyLink => 'คัดลอกลิงก์';

  @override
  String get threadCopyId => 'คัดลอกรหัสเธรด';

  @override
  String get threadMoreOptions => 'ตัวเลือกเพิ่มเติม';

  @override
  String get threadSettings => 'การตั้งค่าเธรด';

  @override
  String get threadSettingsSaved => 'บันทึกการตั้งค่าเธรดแล้ว';

  @override
  String get threadAutoArchive => 'ซ่อนหลังไม่ใช้งาน';

  @override
  String get threadAutoArchiveDescription =>
      'เธรดจะไม่แสดงในรายการช่องอีกหลังจากไม่มีความเคลื่อนไหวตามระยะเวลานี้';

  @override
  String get threadDefaultAutoArchive =>
      'ค่าเริ่มต้นการซ่อนเมื่อไม่มีการใช้งาน';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'เธรดใหม่จะไม่แสดงในรายการช่องอีกหลังจากไม่มีความเคลื่อนไหวตามระยะเวลานี้';

  @override
  String get threadDefaultSlowmode => 'โหมดหน่วงเวลาเริ่มต้นของเธรด';

  @override
  String get threadAutoArchiveOneHour => '1 ชั่วโมง';

  @override
  String get threadAutoArchiveOneDay => '24 ชั่วโมง';

  @override
  String get threadAutoArchiveThreeDays => '3 วัน';

  @override
  String get threadAutoArchiveOneWeek => '1 สัปดาห์';

  @override
  String get threadInvitable => 'อนุญาตให้ทุกคนเชิญได้';

  @override
  String get threadInvitableDescription =>
      'สมาชิกของเธรดส่วนตัวนี้สามารถเพิ่มผู้อื่นได้';

  @override
  String threadStartedBy(String name) {
    return 'เริ่มโดย $name';
  }

  @override
  String get threadStarterDeleted => 'ข้อความต้นฉบับถูกลบแล้ว';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username เริ่มเธรด: $threadLink ดู$allThreadsLink';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'เธรดทั้งหมด';

  @override
  String get systemThreadCreatedThreadFallback => 'เธรด';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username เริ่มเธรด';
  }

  @override
  String get guildSettingsEmojiEmpty => 'ยังไม่มีอิโมจิที่กำหนดเอง';

  @override
  String get guildSettingsStickersEmpty => 'ยังไม่มีสติกเกอร์ที่กำหนดเอง';

  @override
  String get guildSettingsModerationVerificationTitle => 'การยืนยันตัวตนสมาชิก';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'เลือกสิ่งที่สมาชิกต้องมีก่อนที่จะโพสต์หรือส่งข้อความส่วนตัวถึงสมาชิกในคอมมูนิตี้ได้';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'สมาชิกที่มีบทบาทสามารถข้ามการตรวจสอบเหล่านี้ได้ สำหรับพื้นที่สาธารณะ เราแนะนำให้เปิดใช้งานการยืนยัน';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'คอมมูนิตี้ที่แสดงในหน้าสำรวจต้องมีการยืนยันอีเมลเป็นอย่างน้อย คุณจะเลือก \"ไม่มี\" ไม่ได้ขณะที่คอมมูนิตี้ของคุณแสดงอยู่ในหน้าสำรวจ';

  @override
  String get guildSettingsModerationMatureTitle =>
      'เนื้อหาสำหรับผู้ใหญ่และคำเตือนเนื้อหา';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'กำหนดการติดป้ายเนื้อหาสำหรับผู้ใหญ่และการเตือนเนื้อหาที่เป็นทางเลือกสำหรับสมาชิก';

  @override
  String get guildSettingsModerationMatureToggle => 'เนื้อหาสำหรับผู้ใหญ่';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'ทำเครื่องหมายว่าชุมชนนี้มีเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get guildSettingsVerificationNone => 'ไม่มี';

  @override
  String get guildSettingsVerificationNoneDescription => 'ไม่ต้องยืนยันตัวตน';

  @override
  String get guildSettingsVerificationLow => 'ต่ำ';

  @override
  String get guildSettingsVerificationLowDescription =>
      'ต้องมีที่อยู่อีเมลที่ยืนยันแล้ว';

  @override
  String get guildSettingsVerificationMedium => 'ปานกลาง';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'ต้องมีที่อยู่อีเมลที่ยืนยันแล้ว และบัญชีที่มีอายุอย่างน้อย 5 นาที';

  @override
  String get guildSettingsVerificationHigh => 'สูง';

  @override
  String get guildSettingsVerificationHighDescription =>
      'ต้องมีทุกอย่างเหมือนระดับกลาง และเป็นสมาชิกของคอมมูนิตี้มาแล้วอย่างน้อย 10 นาที';

  @override
  String get guildSettingsAuditLogDescription =>
      'ติดตามการดำเนินการของผู้ดูแลทั่วทั้งคอมมูนิตี้';

  @override
  String get guildSettingsAuditLogEmpty => 'ยังไม่มีบันทึก';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'การดำเนินการดูแลและการเปลี่ยนแปลงคอมมูนิตี้จะแสดงที่นี่';

  @override
  String get guildSettingsAuditLogFilterFailed =>
      'Couldn\'t load that filter. Choose it again to retry.';

  @override
  String get guildSettingsAuditLogLoadMoreFailed =>
      'Couldn\'t load older entries.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'ผู้ใช้ทั้งหมด';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'ทุกการกระทำ';

  @override
  String get guildSettingsAuditLogNoReason => 'ไม่มีการระบุเหตุผล';

  @override
  String get guildSettingsAuditLogUnknownUser => 'ผู้ใช้ที่ไม่รู้จัก';

  @override
  String get guildSettingsAuditLogReason => 'เหตุผล';

  @override
  String get guildSettingsAuditLogSomeone => 'ใครบางคน';

  @override
  String get guildSettingsAuditLogSomething => 'บางสิ่งบางอย่าง';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'เอนทิตีที่ไม่รู้จัก';

  @override
  String get guildSettingsAuditLogNothing => 'ไม่มีอะไร';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'เป้าหมายที่ไม่รู้จัก';

  @override
  String get auditLogActionGuildUpdate => 'อัปเดตคอมมูนิตี้แล้ว';

  @override
  String get auditLogActionChannelCreate => 'สร้างช่องแล้ว';

  @override
  String get auditLogActionChannelUpdate => 'อัปเดตช่องแล้ว';

  @override
  String get auditLogActionChannelDelete => 'ช่องถูกลบแล้ว';

  @override
  String get auditLogActionThreadCreate => 'สร้างเธรดแล้ว';

  @override
  String get auditLogActionThreadUpdate => 'อัปเดตเธรดแล้ว';

  @override
  String get auditLogActionThreadDelete => 'ลบเธรดแล้ว';

  @override
  String get auditLogActionChannelOverwriteCreate => 'เพิ่มการเขียนทับช่อง';

  @override
  String get auditLogActionChannelOverwriteUpdate => 'อัปเดตการเขียนทับช่อง';

  @override
  String get auditLogActionChannelOverwriteDelete => 'ลบการเขียนทับช่อง';

  @override
  String get auditLogActionMemberKick => 'เตะสมาชิกออกแล้ว';

  @override
  String get auditLogActionMemberPrune => 'สมาชิกถูกลบ';

  @override
  String get auditLogActionMemberBanAdd => 'แบนสมาชิกแล้ว';

  @override
  String get auditLogActionMemberBanRemove => 'ยกเลิกแบนสมาชิกแล้ว';

  @override
  String get auditLogActionMemberUpdate => 'อัปเดตสมาชิกแล้ว';

  @override
  String get auditLogActionMemberRoleUpdate => 'อัปเดตบทบาทสมาชิกแล้ว';

  @override
  String get auditLogActionMemberMove => 'ย้ายสมาชิกแล้ว';

  @override
  String get auditLogActionMemberDisconnect => 'ตัดการเชื่อมต่อสมาชิกแล้ว';

  @override
  String get auditLogActionBotAdd => 'เพิ่มบอทแล้ว';

  @override
  String get auditLogActionRoleCreate => 'สร้างบทบาทแล้ว';

  @override
  String get auditLogActionRoleUpdate => 'อัปเดตบทบาทแล้ว';

  @override
  String get auditLogActionRoleDelete => 'ลบบทบาทแล้ว';

  @override
  String get auditLogActionInviteCreate => 'สร้างคำเชิญแล้ว';

  @override
  String get auditLogActionInviteUpdate => 'อัปเดตคำเชิญแล้ว';

  @override
  String get auditLogActionInviteDelete => 'ลบคำเชิญแล้ว';

  @override
  String get auditLogActionWebhookCreate => 'สร้าง webhook แล้ว';

  @override
  String get auditLogActionWebhookUpdate => 'อัปเดต webhook แล้ว';

  @override
  String get auditLogActionWebhookDelete => 'ลบ webhook แล้ว';

  @override
  String get auditLogActionEmojiCreate => 'สร้างอิโมจิแล้ว';

  @override
  String get auditLogActionEmojiUpdate => 'อัปเดตอิโมจิแล้ว';

  @override
  String get auditLogActionEmojiDelete => 'ลบอิโมจิแล้ว';

  @override
  String get auditLogActionStickerCreate => 'สร้างสติกเกอร์แล้ว';

  @override
  String get auditLogActionStickerUpdate => 'อัปเดตสติกเกอร์แล้ว';

  @override
  String get auditLogActionStickerDelete => 'ลบสติกเกอร์แล้ว';

  @override
  String get auditLogActionMessageDelete => 'ลบข้อความแล้ว';

  @override
  String get auditLogActionMessageBulkDelete => 'ลบข้อความหลายรายการแล้ว';

  @override
  String get auditLogActionMessagePin => 'ปักหมุดข้อความแล้ว';

  @override
  String get auditLogActionMessageUnpin => 'เลิกปักหมุดข้อความแล้ว';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor อัปเดตการตั้งค่าชุมชนแล้ว';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor สร้างช่อง $target แล้ว';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor อัปเดตช่อง $target แล้ว';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor ลบช่อง $target แล้ว';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor เริ่มเธรด $target แล้ว';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor อัปเดตเธรด $target แล้ว';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor ลบเธรด $target แล้ว';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor เพิ่มสิทธิ์ช่องสำหรับ $target แล้ว';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor เพิ่มสิทธิ์ช่องสำหรับ $target ในช่อง $channel แล้ว';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor อัปเดตสิทธิ์ช่องสำหรับ $target แล้ว';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor อัปเดตสิทธิ์ช่องสำหรับ $target ในช่อง $channel แล้ว';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor ลบสิทธิ์ช่องสำหรับ $target แล้ว';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ลบสิทธิ์ช่องสำหรับ $target ในช่อง $channel แล้ว';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor เตะ $target ออกแล้ว';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor แบน $target แล้ว';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor เลิกแบน $target แล้ว';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor อัปเดต $target แล้ว';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor อัปเดตบทบาทสำหรับ $target แล้ว';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor ลบสมาชิกที่ไม่มีความเคลื่อนไหวแล้ว';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor ลบสมาชิกที่ไม่มีความเคลื่อนไหวเป็นเวลา $days วันแล้ว';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor ย้าย $target ไปยังช่องเสียงอื่นแล้ว';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ย้าย $target ไปยังช่อง $channel แล้ว';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor ตัดการเชื่อมต่อเสียงของ $target แล้ว';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor เพิ่มบอท $target แล้ว';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor สร้างบทบาท $target แล้ว';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor อัปเดตบทบาท $target แล้ว';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor ลบบทบาท $target แล้ว';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor สร้างคำเชิญ $target แล้ว';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor สร้างคำเชิญ $target สำหรับช่อง $channel แล้ว';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor อัปเดตคำเชิญ $target แล้ว';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor อัปเดตคำเชิญ $target สำหรับช่อง $channel แล้ว';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor ลบคำเชิญ $target แล้ว';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ลบคำเชิญ $target สำหรับช่อง $channel แล้ว';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor สร้างเว็บฮุค $target แล้ว';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor อัปเดตเว็บฮุค $target แล้ว';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor ลบเว็บฮุค $target แล้ว';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor เพิ่มอิโมจิ $target';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor อัปเดตอิโมจิ $target';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor ลบอิโมจิ $target';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor เพิ่มสติกเกอร์ $target';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor อัปเดตสติกเกอร์ $target';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor ลบสติกเกอร์ $target';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor ลบข้อความ';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor ลบข้อความใน $channel';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor ลบข้อความหลายรายการ';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor ลบข้อความ $count รายการ';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor ลบข้อความหลายรายการใน $channel';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor ลบข้อความ $count รายการใน $channel';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor ปักหมุดข้อความ';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor ปักหมุดข้อความใน $channel';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor เลิกปักหมุดข้อความ';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor เลิกปักหมุดข้อความใน $channel';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor ดำเนินการตรวจสอบบน $target';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'อัปเดต $field จาก $oldValue เป็น $newValue';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'ตั้งค่า $field เป็น $newValue';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'ล้าง $field (เดิมคือ $oldValue)';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'อัปเดต $field';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'เปลี่ยนชื่อชุมชนเป็น $name';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon => 'อัปเดตไอคอนชุมชน';

  @override
  String get auditLogChangePausedInvites => 'หยุดรับคำเชิญชั่วคราวแล้ว';

  @override
  String get auditLogChangeResumedInvites => 'กลับมารับคำเชิญแล้ว';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => 'เปิดแบนเนอร์แบบแยกแล้ว';

  @override
  String get auditLogChangeTurnedOffDetachedBanner => 'ปิดแบนเนอร์แบบแยกแล้ว';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'อนุญาตชื่อช่องข้อความแบบยืดหยุ่นแล้ว';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'เลิกอนุญาตชื่อช่องข้อความแบบยืดหยุ่นแล้ว';

  @override
  String get auditLogChangeHidOwnerCrown => 'ซ่อนมงกุฎของเจ้าของคอมมูนิตี้แล้ว';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'เลิกซ่อนมงกุฎของเจ้าของคอมมูนิตี้แล้ว';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'อนุญาตให้ผู้อื่นโคลนอิโมจิของคอมมูนิตี้นี้แล้ว';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'เลิกอนุญาตให้ผู้อื่นโคลนอิโมจิของคอมมูนิตี้นี้แล้ว';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'อนุญาตให้ผู้อื่นโคลนสติกเกอร์ของคอมมูนิตี้นี้แล้ว';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'เลิกอนุญาตให้ผู้อื่นโคลนสติกเกอร์ของคอมมูนิตี้นี้แล้ว';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'เปลี่ยนชื่อช่องเป็น $name';
  }

  @override
  String get auditLogChangeClearedTopic => 'ล้างหัวข้อ';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'อัปเดตหัวข้อเป็น $topic';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'เปิดใช้งานเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'ปิดใช้งานเนื้อหาสำหรับผู้ใหญ่';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'ตั้งชื่อเล่นเป็น $nickname';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'ลบชื่อเล่น $nickname';
  }

  @override
  String get auditLogChangeMutedMember => 'ปิดเสียงสมาชิก';

  @override
  String get auditLogChangeUnmutedMember => 'เปิดเสียงสมาชิก';

  @override
  String get auditLogChangeDeafenedMember => 'ปิดเสียงสมาชิก (ห้ามได้ยิน)';

  @override
  String get auditLogChangeUndeafenedMember => 'เปิดเสียงสมาชิก (ให้ได้ยิน)';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'เพิ่ม $roles';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'ลบ $roles';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'ตั้งค่าไอคอนบทบาทเป็น $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'เปลี่ยนไอคอนบทบาทจาก $oldEmoji เป็น $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'ลบไอคอนบทบาทออกแล้ว';

  @override
  String get auditLogChangeRoleIconSet => 'ตั้งไอคอนบทบาทแบบกำหนดเอง';

  @override
  String get auditLogChangeRoleIconChanged => 'เปลี่ยนไอคอนบทบาทที่กำหนดเอง';

  @override
  String get auditLogChangeRoleIconRemoved => 'ลบไอคอนบทบาทที่กำหนดเองแล้ว';

  @override
  String auditLogOptionChannel(String value) {
    return 'ช่อง: $value';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'ข้อความ: $value';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'ได้รับเชิญจาก $value';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบข้อความ $count รายการ',
      one: 'ลบข้อความ $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบสมาชิก $count รายการ',
      one: 'ลบสมาชิก $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires => 'คำเชิญนี้ไม่มีวันหมดอายุ';

  @override
  String get auditLogOptionTemporaryMembership =>
      'ให้สิทธิ์การเป็นสมาชิกชั่วคราว';

  @override
  String get auditLogOptionPermanentMembership => 'ให้สิทธิ์การเป็นสมาชิกถาวร';

  @override
  String get guildSettingsWebhooksDescription =>
      'ดูและจัดการ webhook ทั้งหมดที่ตั้งค่าไว้ในคอมมูนิตี้ของคุณ';

  @override
  String get guildSettingsWebhooksEmpty => 'ไม่มี webhook';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'ชุมชนนี้ยังไม่มีเว็บฮุคเลย ไปที่ $channelSettingsPath เพื่อสร้างเว็บฮุค';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'คุณต้องมีสิทธิ์ \"$permission\" เพื่อดูและแก้ไขเว็บฮุกสำหรับชุมชนนี้';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'โหลด webhook ไม่สำเร็จ';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'เกิดข้อผิดพลาดในการโหลด webhook ลองอีกครั้ง';

  @override
  String get guildSettingsWebhooksUpdated => 'อัปเดต webhook แล้ว';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'อัปเดต webhook ไม่สำเร็จ';

  @override
  String get guildSettingsUnknownChannel => 'ช่องที่ไม่รู้จัก';

  @override
  String get guildSettingsCopiedUrl => 'คัดลอก URL ไปยังคลิปบอร์ดแล้ว';

  @override
  String get guildSettingsDiscoveryDescription =>
      'แสดงคอมมูนิตี้ของคุณในหน้าสำรวจ เพื่อให้คนอื่นค้นหาและเข้าร่วมได้';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'สมาชิกไม่พอ';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คน',
      one: '$count คน',
    );
    return 'คอมมูนิตี้ของคุณต้องมีสมาชิกอย่างน้อย $_temp0 จึงจะแสดงในหน้าสำรวจได้';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'สถานะ:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'รอดำเนินการ';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'อนุมัติแล้ว';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'ถูกปฏิเสธ';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'นำออกแล้ว';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'เหตุผล: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'คอมมูนิตี้ของคุณแสดงอยู่ในหน้าสำรวจแล้ว คุณสามารถอัปเดตรายละเอียดประกาศด้านล่าง หรือถอนออกเพื่อนำรายการออกก็ได้';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'ใบสมัครของคุณอยู่ระหว่างการตรวจสอบ คุณยังสามารถอัปเดตรายละเอียดประกาศหรือถอนใบสมัครได้';

  @override
  String get guildSettingsDiscoveryCategory => 'หมวดหมู่';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'เลือกหมวดหมู่ที่ตรงกับคอมมูนิตี้ของคุณมากที่สุด เปลี่ยนได้ทุกเมื่อ';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'ภาษาหลัก';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'ภาษาที่คนส่วนใหญ่ในคอมมูนิตี้ของคุณใช้ ใช้เพื่อกรองผลลัพธ์ในหน้าสำรวจ';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'คำอธิบาย';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'อธิบายเกี่ยวกับคอมมูนิตี้ของคุณ';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'ต้องระบุคำอธิบาย';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'คำอธิบายต้องมีความยาวอย่างน้อย $minLength ตัวอักษร';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'คำอธิบายต้องไม่เกิน $maxLength ตัวอักษร';
  }

  @override
  String get guildSettingsDiscoveryTags => 'แท็กที่กำหนดเอง';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'เพิ่มแท็กได้สูงสุด $maxTags แท็กเพื่อให้คนอื่นค้นหาคอมมูนิตี้ของคุณเจอ แท็กจะแสดงเมื่อมีคนค้นหาในหน้าสำรวจ';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'เพิ่มแท็กแล้วกด Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'เพิ่ม';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'ลบแท็ก $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'เพิ่มแท็กไม่ได้';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'แท็กต้องมีความยาว 2 ถึง $maxLength ตัวอักษร และเป็นตัวอักษรหรือตัวเลขเท่านั้น';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'คุณสามารถเพิ่มแท็กได้สูงสุด $maxTags แท็กเท่านั้น';
  }

  @override
  String get guildSettingsDiscoveryApply => 'ใช้';

  @override
  String get guildSettingsDiscoverySave => 'บันทึก';

  @override
  String get guildSettingsDiscoveryWithdraw => 'ถอนคำขอ';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'ส่งใบสมัครเพื่อแสดงในหน้าสำรวจแล้ว';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'อัปเดตรายการในหน้าสำรวจแล้ว';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'ถอนใบสมัครเพื่อแสดงในหน้าสำรวจแล้ว';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle => 'ถอนใบสมัครไม่ได้';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'ลองอีกครั้งในอีกสักครู่';

  @override
  String get guildSettingsMembersSearchHint => 'ค้นหาด้วยชื่อผู้ใช้หรือ ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return 'สมาชิก $count คน';
  }

  @override
  String get guildMembersRecentTitle => 'สมาชิกล่าสุด';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'แสดงสมาชิก $displayedCount จากทั้งหมด $totalCount คน';
  }

  @override
  String get guildMembersSort => 'จัดเรียง';

  @override
  String get guildSettingsMembersSortNewest => 'ใหม่สุดขึ้นก่อน';

  @override
  String get guildMembersSortOldest => 'เก่าสุดขึ้นก่อน';

  @override
  String get guildMembersColumnName => 'ชื่อ';

  @override
  String get guildMembersColumnMemberSince => 'สมาชิกตั้งแต่';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'เข้าร่วม $productName เมื่อ';
  }

  @override
  String get guildMembersColumnJoinMethod => 'วิธีเข้าร่วม';

  @override
  String get guildMembersColumnRoles => 'บทบาท';

  @override
  String get guildMembersFilterMemberSince => 'กรองตามวันที่เป็นสมาชิก';

  @override
  String get guildMembersFilterJoinedProduct => 'กรองตามวันที่สร้างบัญชี';

  @override
  String get guildMembersFilterJoinMethod => 'กรองตามวิธีเข้าร่วม';

  @override
  String get guildMembersFilterRoles => 'กรองตามบทบาท';

  @override
  String get guildMembersFilterAll => 'ทั้งหมด';

  @override
  String get guildMembersFilterPast1Hour => '1 ชั่วโมงที่ผ่านมา';

  @override
  String get guildMembersFilterPast24Hours => '24 ชั่วโมงที่ผ่านมา';

  @override
  String get guildMembersFilterPast7Days => '7 วันที่ผ่านมา';

  @override
  String get guildMembersFilterPast2Weeks => '2 สัปดาห์ที่ผ่านมา';

  @override
  String get guildMembersFilterPast3Weeks => '3 สัปดาห์ที่ผ่านมา';

  @override
  String get guildMembersFilterPast4Weeks => '4 สัปดาห์ที่ผ่านมา';

  @override
  String get guildMembersFilterPast3Months => '3 เดือนที่ผ่านมา';

  @override
  String get guildMembersFilterCustomRange => 'กำหนดช่วงเอง...';

  @override
  String get guildMembersDateRangeTitle => 'กำหนดช่วงวันที่เอง';

  @override
  String get guildMembersDateAfter => 'หลังวันที่';

  @override
  String get guildMembersDateBefore => 'ก่อนวันที่';

  @override
  String get guildMembersClearAll => 'ล้างทั้งหมด';

  @override
  String get guildMembersRowsPerPage => 'จำนวนแถวต่อหน้า';

  @override
  String get guildMembersEmptySearch => 'ไม่มีใครตรงกับการค้นหานั้น';

  @override
  String get guildMembersLoadError =>
      'เกิดข้อผิดพลาดขณะโหลดสมาชิก โปรดลองอีกครั้งในภายหลัง';

  @override
  String get guildMembersIndexing => 'กำลังจัดทำดัชนีสมาชิก…';

  @override
  String get guildMembersJoinSourceCreator => 'ผู้สร้างคอมมูนิตี้';

  @override
  String get guildMembersJoinSourceInvite => 'เชิญ';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'เชิญ ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'ได้รับเชิญจาก $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'URL ที่กำหนดเอง';

  @override
  String get guildMembersJoinSourceBotInvite => 'คำเชิญบอท';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'ผู้ดูแลแพลตฟอร์ม';

  @override
  String get guildMembersJoinSourceDiscovery => 'สำรวจ';

  @override
  String get guildMembersJoinMethodUnknown => 'ไม่ทราบ';

  @override
  String get guildMembersCommunityOwner => 'เจ้าของคอมมูนิตี้';

  @override
  String get guildMembersViewAllRoles => 'ดูบทบาททั้งหมด';

  @override
  String get guildMembersJoinedJustNow => 'เมื่อสักครู่';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาทีที่แล้ว',
      one: '$count นาทีที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชั่วโมงที่แล้ว',
      one: '$count ชั่วโมงที่แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'สมาชิก';

  @override
  String get guildSettingsInvitesTitle => 'คำเชิญ';

  @override
  String get guildSettingsInvitesDescription =>
      'ดูคำเชิญทั้งหมดสำหรับคอมมูนิตี้นี้ หากต้องการสร้างคำเชิญใหม่ ให้ไปที่ช่องและใช้ปุ่มเชิญ';

  @override
  String get guildSettingsInvitesEmpty => 'ไม่มีลิงก์เชิญ';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'คอมมูนิตี้นี้ยังไม่มีลิงก์เชิญ ไปที่ช่องแล้วสร้างลิงก์เชิญเพื่อเชิญผู้คน';

  @override
  String get guildSettingsInvitesLoadFailedTitle => 'โหลดคำเชิญไม่สำเร็จ';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'เกิดข้อผิดพลาดในการโหลดคำเชิญ ลองอีกครั้ง';

  @override
  String get guildSettingsInvitesTryAgain => 'ลองอีกครั้ง';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'แสดงวันที่สร้างแทนวันหมดอายุ';

  @override
  String get guildSettingsInvitesPauseInvites => 'หยุดคำเชิญชั่วคราว';

  @override
  String get guildSettingsInvitesEnableInvites => 'เปิดใช้งานคำเชิญ';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'หยุดคำเชิญสำหรับคอมมูนิตี้นี้ชั่วคราว';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'เปิดใช้งานคำเชิญสำหรับคอมมูนิตี้นี้';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'หยุดคำเชิญชั่วคราวใช่ไหม ผู้ใช้ใหม่จะไม่สามารถเข้าร่วมผ่านลิงก์เชิญได้จนกว่าคุณจะเปิดใช้งานอีกครั้ง สมาชิกปัจจุบันจะไม่ได้รับผลกระทบ';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'เปิดใช้งานคำเชิญใช่ไหม ผู้ใช้จะสามารถเข้าร่วมคอมมูนิตี้นี้ผ่านลิงก์เชิญได้อีกครั้ง';

  @override
  String get guildSettingsInvitesPause => 'หยุดชั่วคราว';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'ปิดรับคำเชิญสำหรับคอมมูนิตี้นี้ชั่วคราว';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'คำเชิญถูกหยุดชั่วคราวเนื่องจาก $productName ตรวจพบการโจมตีที่อาจเกิดขึ้น ผู้ใช้ใหม่ไม่สามารถเข้าร่วมได้ในขณะนี้';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'ผู้เชิญ:';

  @override
  String get guildSettingsInvitesLabelChannel => 'ช่อง:';

  @override
  String get guildSettingsInvitesLabelCode => 'รหัส:';

  @override
  String get guildSettingsInvitesLabelUses => 'จำนวนครั้งที่ใช้:';

  @override
  String get guildSettingsInvitesLabelCreated => 'สร้างเมื่อ:';

  @override
  String get guildSettingsInvitesLabelExpires => 'หมดอายุ:';

  @override
  String get guildSettingsInvitesUnknown => 'ไม่ทราบ';

  @override
  String get guildSettingsInvitesNoCategory => 'ไม่มีหมวดหมู่';

  @override
  String get guildSettingsInvitesExpired => 'หมดอายุแล้ว';

  @override
  String get guildSettingsInvitesNever => 'ไม่เลย';

  @override
  String get guildSettingsInvitesCopyLink => 'คัดลอกลิงก์เชิญ';

  @override
  String get guildSettingsInvitesRevoke => 'เพิกถอนคำเชิญ';

  @override
  String get guildSettingsInvitesRevokeFailedTitle => 'ยกเลิกคำเชิญไม่ได้';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'ลิงก์อาจยังใช้งานได้ ลองอีกครั้งในอีกสักครู่';

  @override
  String get guildSettingsBansDescription => 'ดูและจัดการผู้ใช้ที่ถูกแบน';

  @override
  String get guildSettingsBansSearchHint => 'ค้นหาผู้ที่ถูกแบน';

  @override
  String get guildSettingsBansEmpty => 'ไม่มีผู้ใช้ที่ถูกแบน';

  @override
  String get guildSettingsBanExpiresLabel => 'หมดอายุ';

  @override
  String get guildSettingsBansNoSearchResults =>
      'ไม่พบการแบนที่ตรงกับการค้นหาของคุณ';

  @override
  String get guildSettingsBanDetailsTitle => 'รายละเอียดการแบน';

  @override
  String get guildSettingsBanViewDetails => 'ดูรายละเอียด';

  @override
  String get guildSettingsBannedOn => 'แบนเมื่อ';

  @override
  String get guildSettingsBannedBy => 'แบนโดย';

  @override
  String get guildSettingsRevokeBanTitle => 'ยกเลิกแบน';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'คุณแน่ใจหรือไม่ว่าต้องการเพิกถอนการแบน $displayName? พวกเขาจะสามารถกลับเข้าร่วมชุมชนได้';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'เพิกถอนการแบนสำหรับ $displayName แล้ว';
  }

  @override
  String get guildSettingsCommunitySettings => 'การตั้งค่าคอมมูนิตี้';

  @override
  String get guildSettingsDeleteCommunity => 'ลบคอมมูนิตี้';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'คุณแน่ใจหรือไม่ว่าต้องการลบคอมมูนิตี้นี้ การดำเนินการนี้ไม่สามารถยกเลิกได้ ทุกช่อง ข้อความ และการตั้งค่าจะถูกลบอย่างถาวร';

  @override
  String get guildSettingsCommunityDeleted => 'ลบคอมมูนิตี้แล้ว';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'ไม่สามารถลบคอมมูนิตี้นี้ได้';

  @override
  String get guildSettingsCategoryExpressions => 'อิโมจิและสติกเกอร์';

  @override
  String get guildSettingsCategoryCommunity => 'คอมมูนิตี้';

  @override
  String get guildSettingsCategoryIntegrations => 'การผสานรวม';

  @override
  String get guildSettingsCategoryPeople => 'ผู้คน';

  @override
  String get guildSettingsOverviewBrandingTitle => 'แบรนด์';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'อัปเดตไอคอน ชื่อ แบนเนอร์ และพื้นหลังคำเชิญของคุณ';

  @override
  String get guildSettingsOverviewBannerUpload => 'อัปโหลดแบนเนอร์';

  @override
  String get guildSettingsOverviewIdleTitle => 'การตั้งค่าเมื่อไม่ได้ใช้งาน';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'กำหนดค่าช่อง AFK และหมดเวลา';

  @override
  String get guildSettingsOverviewSystemTitle => 'ระบบและข้อความต้อนรับ';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'เลือกปลายทางสำหรับข้อความระบบและการต้อนรับ';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'การแจ้งเตือนเริ่มต้น';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'คอมมูนิตี้ที่มีสมาชิกมากกว่า 250 คนจะถูกตั้งค่าเป็น \"เฉพาะเมื่อถูกกล่าวถึง\" โดยอัตโนมัติ การตั้งค่าเดิมของคุณจะยังคงอยู่และจะกลับมาใช้เมื่อจำนวนสมาชิกในคอมมูนิตี้ลดลงต่ำกว่า 250 คน';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'อนุญาตให้ตั้งชื่อช่องข้อความได้อย่างยืดหยุ่น';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'ซ่อนมงกุฎเจ้าของคอมมูนิตี้';

  @override
  String get guildSettingsOverviewDetachedBanner => 'แบนเนอร์แยกส่วน';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'แสดงแบนเนอร์ในส่วนของตัวเองที่อยู่ใต้ส่วนหัวของคอมมูนิตี้';

  @override
  String get guildSettingsOverviewUploadIcon => 'อัปโหลดไอคอน';

  @override
  String get guildSettingsOverviewRemoveImage => 'ลบ';

  @override
  String get guildSettingsOverviewSplashTitle => 'ภาพพื้นหลังคำเชิญ';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => 'พื้นหลังการฝังแชท';

  @override
  String get guildSettingsOverviewUploadBackground => 'อัปโหลดภาพพื้นหลัง';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'ไม่มีแบนเนอร์คอมมูนิตี้';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'ไม่มีภาพพื้นหลังคำเชิญ';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'ตัวอย่าง';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'ดูว่าคำเชิญของคุณแสดงต่อผู้เยี่ยมชมอย่างไร';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle => 'ชื่อช่องข้อความ';

  @override
  String get guildSettingsOverviewOwnerCrownTitle => 'มงกุฎเจ้าของคอมมูนิตี้';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'กำหนดว่าจะแสดงไอคอนมงกุฎถัดจากเจ้าของชุมชนหรือไม่';

  @override
  String get guildSettingsSplashCardAlignment => 'การจัดวางการ์ด';

  @override
  String get guildSettingsSplashAlignmentCenter => 'กึ่งกลาง';

  @override
  String get guildSettingsSplashAlignmentLeft => 'ซ้าย';

  @override
  String get guildSettingsSplashAlignmentRight => 'ขวา';

  @override
  String get guildSettingsSplashAlignmentHint => 'ใช้ได้เฉพาะบนหน้าจอขนาดใหญ่';

  @override
  String get permissionReadMessageHistory => 'อ่านประวัติข้อความ';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'เปลี่ยนสิ่งที่ผู้ใช้ที่ไม่มี \"$permission\" สามารถมองเห็นได้';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'ใช้หน้าต่างที่กำหนดเองเพื่อตั้งค่าวันที่กำหนดเวลาประวัติข้อความสำหรับสมาชิกที่ไม่มีสิทธิ์ $permission';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'เปิดการตั้งค่าเกณฑ์ประวัติข้อความ';

  @override
  String get guildSettingsMessageHistoryThresholdTitle => 'เกณฑ์ประวัติข้อความ';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'เปิดใช้งานเกณฑ์ประวัติข้อความ';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'วันที่กำหนด';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'สมาชิกที่ไม่มีสิทธิ์อ่านประวัติข้อความสามารถดูข้อความที่ส่งหลังจากวันที่นี้ได้';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'อัปเดตเกณฑ์ประวัติข้อความแล้ว';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'อนุญาตให้ใช้ตัวพิมพ์ใหญ่และเว้นวรรคในชื่อช่องข้อความ หากปิด จะจำกัดชื่อเป็นตัวพิมพ์เล็กโดยมีเครื่องหมายขีดกลางและขีดล่าง';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'ซ่อนไอคอนมงกุฎถัดจากเจ้าของชุมชนในทุกส่วน';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'ไอคอนเคลื่อนไหวต้องมีฟีเจอร์ชุมชนไอคอนเคลื่อนไหว';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'แบนเนอร์เคลื่อนไหวต้องมีฟีเจอร์ชุมชนแบนเนอร์เคลื่อนไหว';

  @override
  String get guildSettingsAfkChannel => 'ช่อง AFK / ไม่ใช้งาน';

  @override
  String get guildSettingsAfkChannelHint =>
      'ย้ายสมาชิกไปยังช่องนี้เมื่อพวกเขาไม่อยู่';

  @override
  String get guildSettingsNoAfkChannel => 'ไม่มีช่อง AFK';

  @override
  String get guildSettingsAfkTimeout => 'หมดเวลา AFK';

  @override
  String get guildSettingsAfkTimeout1Min => '1 นาที';

  @override
  String get guildSettingsAfkTimeout5Min => '5 นาที';

  @override
  String get guildSettingsAfkTimeout15Min => '15 นาที';

  @override
  String get guildSettingsAfkTimeout30Min => '30 นาที';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 ชั่วโมง';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds วินาที';
  }

  @override
  String get guildSettingsSystemChannel => 'ช่องปลายทาง';

  @override
  String get guildSettingsSystemChannelHint =>
      'ข้อความต้อนรับและข้อความระบบจะปรากฏที่นี่';

  @override
  String get guildSettingsNoSystemChannel => 'ไม่มีช่องระบบ';

  @override
  String get guildSettingsHideJoinMessages => 'ซ่อนข้อความเข้าร่วม';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'ปิดข้อความการเข้าร่วมในช่องปลายทาง';

  @override
  String get guildSettingsDefaultNotifications =>
      'การตั้งค่าการแจ้งเตือนเริ่มต้น';

  @override
  String get guildSettingsNotificationsAll => 'ข้อความทั้งหมด';

  @override
  String get guildSettingsNotificationsAllDescription => 'แจ้งเตือนทุกข้อความ';

  @override
  String get guildSettingsNotificationsMentions => 'เฉพาะเมื่อถูกกล่าวถึง';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'แจ้งเตือนเฉพาะเมื่อมีการกล่าวถึง';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. สูงสุด 10MB. ขั้นต่ำ: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. สูงสุด 10MB. ขั้นต่ำ: 960×540px (16:9). แสดงใน embed ของคำเชิญในแชท';

  @override
  String get guildSettingsModerationContentFilterTitle => 'การกรองเนื้อหา';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'คัดกรองข้อความที่มีเนื้อหาโจ่งแจ้งโดยอัตโนมัติในช่องที่ไม่ได้ระบุว่าเป็นเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'คอมมูนิตี้ที่แสดงในหน้าสำรวจต้องสแกนข้อความจากสมาชิกทุกคน คุณจะเปลี่ยนการตั้งค่านี้ไม่ได้ขณะที่คอมมูนิตี้ของคุณแสดงอยู่ในหน้าสำรวจ';

  @override
  String get guildSettingsContentFilterOff => 'ปิด';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'ให้คอมมูนิตี้จัดการกันเอง';

  @override
  String get guildSettingsContentFilterNoRole => 'กรองสมาชิกที่ไม่มีบทบาท';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'แนะนำสำหรับคอมมูนิตี้ส่วนใหญ่';

  @override
  String get guildSettingsContentFilterAll => 'กรองทุกคน';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'ปกป้องเต็มที่เพื่อพื้นที่ที่เหมาะสำหรับทุกคนในครอบครัว';

  @override
  String get guildSettingsContentWarningToggle => 'แสดงคำเตือนเนื้อหา';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'สลับการแจ้งเตือนก่อนเข้าช่องใดๆ';

  @override
  String get guildSettingsContentWarningText => 'ข้อความเตือนที่กำหนดเอง';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'มีเนื้อหาที่ละเอียดอ่อน';

  @override
  String get guildSettingsModeration2faTitle => 'ข้อกำหนด 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'กำหนดให้มีการยืนยันตัวตนสองปัจจัยสำหรับผู้กลั่นกรองก่อนที่พวกเขาจะสามารถแบน, ไล่ออก, ระงับเวลา หรือลบข้อความได้';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'กำหนดให้ใช้ 2FA สำหรับการดำเนินการดูแล';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'เปิดใช้งาน 2FA ในบัญชีของคุณเพื่อเปลี่ยนการตั้งค่านี้';

  @override
  String get guildSettingsEmojiSearchHint => 'ค้นหาอิโมจิ';

  @override
  String get guildSettingsEmojiUploadTitle => 'อัปโหลดอิโมจิ';

  @override
  String get guildSettingsEmojiSlotsTitle => 'ช่องอิโมจิ';

  @override
  String get guildSettingsEmojiDropZone => 'ลากและวางไฟล์อิโมจิที่นี่';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'โหลดอิโมจิไม่สำเร็จ ลองอีกครั้งในภายหลัง';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'ไม่พบอิโมจิที่ตรงกับการค้นหาของคุณ';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'คุณใช้อิโมจิครบตามจำนวนสูงสุดแล้ว ลบอิโมจิที่มีอยู่บางส่วนออกเพื่อเพิ่มพื้นที่';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'ชื่ออิโมจิต้องมีอย่างน้อย 2 ตัวอักษร และสามารถใช้ตัวอักษร ตัวเลข และขีดล่างได้ อิโมจิต้องมีขนาดไม่เกิน $maxSize ภาพนิ่งจะถูกปรับขนาดเป็น 128x128 พิกเซลและบีบอัดโดยอัตโนมัติ ส่วนอิโมจิเคลื่อนไหวและ SVG ต้องมีขนาดไม่เกินที่กำหนดอยู่แล้ว';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle => 'เพิ่มอิโมจิบางรายการไม่ได้';

  @override
  String get guildSettingsEmojiRenameTitle => 'เปลี่ยนชื่ออิโมจิ';

  @override
  String get guildSettingsEmojiRenameHint => '2-32 ตัวอักษร, ตัวเลข, ขีดล่าง';

  @override
  String get guildSettingsEmojiColumnName => 'ชื่อ';

  @override
  String get guildSettingsEmojiColumnUploader => 'อัปโหลดโดย';

  @override
  String get guildSettingsEmojiDeleteTitle => 'ลบอิโมจิ';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'ลบ :$name:? การดำเนินการนี้ไม่สามารถยกเลิกได้';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'ลบอิโมจินี้ออกจากที่จัดเก็บและ CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'ชื่ออิโมจิต้องมีความยาวอย่างน้อย 2 ตัวอักษร';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'ชื่ออิโมจิต้องมีความยาวไม่เกิน 32 ตัวอักษร';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'ชื่ออิโมจิไม่ถูกต้อง';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'เปลี่ยนชื่ออิโมจินี้ไม่ได้';

  @override
  String get guildSettingsEmojiDeleteFailedTitle => 'ไม่สามารถลบอิโมจินี้ได้';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'อนุญาตให้ผู้อื่นโคลนอิโมจิของคุณได้';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'เมื่อเปิดใช้งาน สมาชิกของชุมชนอื่นจะสามารถใช้ปุ่ม \"คัดลอก\" ในแอปเพื่อคัดลอกอิโมจิที่คุณกำหนดเองได้ทันที อย่างไรก็ตาม การตั้งค่านี้ไม่ได้ป้องกันไม่ให้พวกเขาบันทึกรูปภาพและอัปโหลดด้วยตนเอง';

  @override
  String get guildSettingsCloneStickerTitle =>
      'อนุญาตให้ผู้อื่นคัดลอกสติกเกอร์ของคุณได้';

  @override
  String get guildSettingsCloneStickerDescription =>
      'เมื่อเปิดใช้งาน สมาชิกของชุมชนอื่นจะสามารถใช้ทางลัด \"โคลน\" ในแอปเพื่อคัดลอกสติกเกอร์ที่คุณกำหนดเองได้ การดำเนินการนี้ไม่ได้ป้องกันไม่ให้พวกเขาบันทึกรูปภาพและอัปโหลดด้วยตนเอง';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'เฉพาะสมาชิกที่มีสิทธิ์ \"$permission\" เท่านั้นที่สามารถเปลี่ยนแปลงสิ่งนี้ได้';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed => 'อัปเดตการโคลนอิโมจิไม่ได้';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'อัปเดตการโคลนสติกเกอร์ไม่ได้';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'อิโมจิที่ไม่เคลื่อนไหว ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'อิโมจิเคลื่อนไหว ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'ค้นหาสติกเกอร์';

  @override
  String get guildSettingsStickerSlotsTitle => 'ช่องสติกเกอร์';

  @override
  String get guildSettingsStickerUploadTitle => 'อัปโหลดสติกเกอร์';

  @override
  String get guildSettingsStickerDropZone =>
      'ลากและวางไฟล์สติกเกอร์ที่นี่ (ครั้งละหนึ่งไฟล์)';

  @override
  String get guildSettingsStickerDensity => 'ความหนาแน่นของสติกเกอร์';

  @override
  String get guildSettingsStickerDensityCozy => 'โปร่งสบาย';

  @override
  String get guildSettingsStickerDensityCompact => 'กะทัดรัด';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'โหลดสติกเกอร์ไม่สำเร็จ';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'เกิดข้อผิดพลาดในการโหลดสติกเกอร์ ลองอีกครั้ง';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'ไม่พบสติกเกอร์ที่ตรงกับการค้นหาของคุณ';

  @override
  String get guildSettingsStickerSlotsFull =>
      'คุณใช้สติกเกอร์ครบตามจำนวนสูงสุดแล้ว ลบสติกเกอร์บางส่วนออกเพื่อเพิ่มพื้นที่';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'สติกเกอร์จะถูกบันทึกที่ 320x320 พิกเซล และต้องมีขนาดไม่เกิน $maxSize ภาพนิ่งจะถูกปรับขนาดและบีบอัดโดยอัตโนมัติ สติกเกอร์เคลื่อนไหวและ SVG ต้องมีขนาดไม่เกินที่กำหนดอยู่แล้ว';
  }

  @override
  String get guildSettingsStickerAddTitle => 'เพิ่มสติกเกอร์';

  @override
  String get guildSettingsStickerEditTitle => 'แก้ไขสติกเกอร์';

  @override
  String get guildSettingsStickerNameLabel => 'ชื่อ';

  @override
  String get guildSettingsStickerNameHint => 'สติกเกอร์สุดเจ๋งของฉัน';

  @override
  String get guildSettingsStickerDescriptionLabel => 'คำอธิบาย';

  @override
  String get guildSettingsStickerDescriptionHint => 'อธิบายสติกเกอร์';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'แท็ก ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'เพิ่มแท็ก';

  @override
  String get guildSettingsStickerTagAdd => 'เพิ่ม';

  @override
  String get guildSettingsStickerNameRequired => 'ต้องระบุชื่อ';

  @override
  String get guildSettingsStickerNameTooShort =>
      'ชื่อต้องมีอย่างน้อย 2 ตัวอักษร';

  @override
  String get guildSettingsStickerNameTooLong =>
      'ชื่อต้องมีความยาวไม่เกิน 30 ตัวอักษร';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'คำอธิบายต้องมีความยาวไม่เกิน 500 ตัวอักษร';

  @override
  String get guildSettingsStickerCreateFailedTitle => 'สร้างสติกเกอร์นี้ไม่ได้';

  @override
  String get guildSettingsStickerDeleteTitle => 'ลบสติกเกอร์';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'ลบ \"$name\" หรือไม่? การดำเนินการนี้ไม่สามารถย้อนกลับได้';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'ลบสติกเกอร์นี้ออกจากที่จัดเก็บและ CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'ไม่สามารถลบสติกเกอร์นี้ได้';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'หากต้องการสร้างเว็ةฮุค ให้เปิดที่ $channelSettingsPath คุณยังสามารถแก้ไขและจัดระเบียบเว็ะฮุคที่มีอยู่ทั้งหมดได้ที่นี่';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'ผู้ใช้ที่ถูกแบน';

  @override
  String get guildSettingsInvitesTableInviter => 'ผู้เชิญ';

  @override
  String get guildSettingsInvitesTableChannel => 'ช่อง';

  @override
  String get guildSettingsInvitesTableCode => 'รหัส';

  @override
  String get guildSettingsInvitesTableUses => 'จำนวนครั้งที่ใช้';

  @override
  String get guildSettingsInvitesTableCreated => 'สร้างเมื่อ';

  @override
  String get guildSettingsInvitesTableExpires => 'หมดอายุ';

  @override
  String get guildSettingsAuditLogFilterUser => 'กรองตามผู้ใช้';

  @override
  String get guildSettingsAuditLogFilterAction => 'กรองตามการกระทำ';

  @override
  String get createDm => 'สร้างข้อความส่วนตัว';

  @override
  String get createGroupDm => 'สร้างแชทกลุ่ม';

  @override
  String get createDmNewMessage => 'ข้อความใหม่';

  @override
  String get createDmSelectFriends => 'เลือกเพื่อน';

  @override
  String get createDmChooseFriendsSubtitle => 'เลือกเพื่อนเพื่อส่งข้อความ';

  @override
  String get createDmSearchFriends => 'ค้นหาเพื่อน';

  @override
  String get createDmNoFriendsFound => 'ไม่พบเพื่อน';

  @override
  String get createDmNoFriendsYet => 'คุณยังไม่มีเพื่อน';

  @override
  String get createDmClaimToStartDms =>
      'ยืนยันบัญชีของคุณเพื่อเริ่มส่งข้อความส่วนตัว';

  @override
  String get createDmVerifyToStartDms =>
      'ยืนยันอีเมลของคุณเพื่อเริ่มส่งข้อความส่วนตัว';

  @override
  String get createDmVerifyYourEmail => 'ยืนยันอีเมลของคุณ';

  @override
  String get createDmNewGroup => 'สร้างกลุ่มใหม่';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'สร้างกลุ่มใหม่กับ $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'ยืนยันการสร้างกลุ่มใหม่';

  @override
  String get createDmCreateNewGroup => 'สร้างกลุ่มใหม่';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'นำ $displayName ออก';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'คุณมีกลุ่มที่มีผู้ใช้เหล่านี้อยู่แล้ว ต้องการสร้างกลุ่มใหม่อีกกลุ่มใช่ไหม ทำได้เลย!';

  @override
  String get createDmNoActivityYet => 'ยังไม่มีกิจกรรม';

  @override
  String get createDmSomeUsersCantBeAdded => 'เพิ่มผู้ใช้บางคนไม่ได้';

  @override
  String get createDmCreateWithoutThem => 'สร้างโดยไม่มีพวกเขา';

  @override
  String get createDmUnaddableIntro =>
      'ไม่สามารถเพิ่มคนเหล่านี้เข้าแชทกลุ่มนี้ได้:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'สร้าง DM กลุ่มกับผู้รับที่เหลืออีก $count คน และข้ามคนอื่นไปหรือไม่';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'ไม่มีผู้รับที่เหลือให้สร้างแชทกลุ่มด้วย';

  @override
  String get createDmUnaddableUserNotFound => 'ไม่พบผู้ใช้';

  @override
  String get createDmUnaddableBlocked =>
      'คุณไม่สามารถส่งข้อความถึงผู้ใช้นี้ได้';

  @override
  String get createDmUnaddableNotFriends => 'ไม่ได้อยู่ในรายชื่อเพื่อนของคุณ';

  @override
  String get createDmUnaddableGroupDisabled => 'ไม่อนุญาตให้เพิ่มเข้าแชทกลุ่ม';

  @override
  String get dmListMessagesTitle => 'ข้อความ';

  @override
  String get dmListDirectMessagesTitle => 'ข้อความส่วนตัว';

  @override
  String get dmListFriendsButton => 'เพื่อน';

  @override
  String get keybindsSearchShortcuts => 'ค้นหาปุ่มลัด';

  @override
  String get keybindSectionDefaults => 'ค่าเริ่มต้น';

  @override
  String get keybindSectionMessages => 'ข้อความ';

  @override
  String get keybindSectionNavigation => 'การนำทาง';

  @override
  String get keybindSectionDragAndDrop => 'ลากและวาง';

  @override
  String get keybindSectionChat => 'แชท';

  @override
  String get keybindSectionVoiceAndVideo => 'เสียงและวิดีโอ';

  @override
  String get keybindSectionMisc => 'เบ็ดเตล็ด';

  @override
  String get keybindActionShowShortcutsList => 'แสดงรายการปุ่มลัด';

  @override
  String get keybindActionCopyText => 'คัดลอกข้อความ';

  @override
  String get keybindActionMarkUnread => 'ทำเครื่องหมายว่ายังไม่ได้อ่าน';

  @override
  String get keybindActionFocusTextarea => 'โฟกัสช่องข้อความ';

  @override
  String get keybindActionSwitchCommunities => 'สลับคอมมูนิตี้';

  @override
  String get keybindActionSwitchChannels => 'สลับช่อง';

  @override
  String get keybindActionHistoryBack => 'ย้อนกลับในประวัติช่องที่ดูแล้ว';

  @override
  String get keybindActionHistoryForward =>
      'เลื่อนไปข้างหน้าในประวัติช่องที่ดูแล้ว';

  @override
  String get keybindActionJumpUnreadChannels =>
      'ข้ามไปมาระหว่างช่องที่ยังไม่ได้อ่าน';

  @override
  String get keybindActionJumpMentionChannels =>
      'ข้ามไปมาระหว่างช่องที่ยังไม่ได้อ่านที่มีการกล่าวถึง';

  @override
  String get keybindActionJumpCurrentCall => 'ข้ามไปที่การโทรปัจจุบัน';

  @override
  String get keybindActionToggleLastGuildDms =>
      'สลับระหว่างคอมมูนิตี้ล่าสุดและข้อความส่วนตัว';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'สลับไปคอมมูนิตี้หรือข้อความส่วนตัวก่อนหน้า';

  @override
  String get keybindActionNextCommunityOrDms =>
      'สลับไปคอมมูนิตี้หรือข้อความส่วนตัวถัดไป';

  @override
  String get keybindActionGoToDms => 'ไปที่ข้อความส่วนตัว';

  @override
  String get keybindActionGoToFirstCommunity => 'ไปที่คอมมูนิตี้แรก';

  @override
  String get keybindActionGoToSecondCommunity => 'ไปที่คอมมูนิตี้ที่สอง';

  @override
  String get keybindActionGoToThirdCommunity => 'ไปที่คอมมูนิตี้ที่สาม';

  @override
  String get keybindActionGoToFourthCommunity => 'ไปที่คอมมูนิตี้ที่สี่';

  @override
  String get keybindActionGoToFifthCommunity => 'ไปที่คอมมูนิตี้ที่ห้า';

  @override
  String get keybindActionGoToSixthCommunity => 'ไปที่คอมมูนิตี้ที่หก';

  @override
  String get keybindActionGoToSeventhCommunity => 'ไปที่คอมมูนิตี้ที่เจ็ด';

  @override
  String get keybindActionGoToEighthCommunity => 'ไปที่คอมมูนิตี้ที่แปด';

  @override
  String get keybindActionToggleQuickSwitcher => 'เปิด/ปิดตัวสลับด่วน';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'สร้างหรือเข้าร่วมคอมมูนิตี้';

  @override
  String get keybindActionStartDragAndDrop => 'เริ่มลากและวาง';

  @override
  String get keybindActionMove => 'ย้าย';

  @override
  String get keybindActionDropItem => 'วางไอเทม';

  @override
  String get keybindActionCancel => 'ยกเลิก';

  @override
  String get keybindActionMarkCommunityRead =>
      'ทำเครื่องหมายคอมมูนิตี้ว่าอ่านแล้ว';

  @override
  String get keybindActionMarkChannelRead => 'ทำเครื่องหมายช่องว่าอ่านแล้ว';

  @override
  String get keybindActionStartGroupDm => 'เริ่มแชทกลุ่ม';

  @override
  String get keybindActionTogglePinnedMessages => 'สลับข้อความปักหมุด';

  @override
  String get keybindActionToggleInbox => 'สลับกล่องข้อความ';

  @override
  String get keybindActionMarkTopInboxRead =>
      'ทำเครื่องหมายช่องบนสุดในกล่องข้อความว่าอ่านแล้ว';

  @override
  String get keybindActionMarkAllInboxRead =>
      'ทำเครื่องหมายทุกช่องในกล่องข้อความว่าอ่านแล้ว';

  @override
  String get keybindActionToggleMemberList => 'สลับรายการสมาชิกหรือแชทเสียง';

  @override
  String get keybindActionToggleEmojiPicker => 'สลับตัวเลือกอิโมจิ';

  @override
  String get keybindActionToggleGifPicker => 'สลับตัวเลือก GIF';

  @override
  String get keybindActionToggleStickerPicker => 'สลับตัวเลือกสติกเกอร์';

  @override
  String get keybindActionScrollChatUp => 'เลื่อนแชทขึ้น';

  @override
  String get keybindActionScrollChatDown => 'เลื่อนแชทลง';

  @override
  String get keybindActionJumpOldestUnread =>
      'ข้ามไปยังข้อความที่ยังไม่ได้อ่านเก่าสุด';

  @override
  String get keybindActionFocusComposer => 'โฟกัสช่องข้อความ';

  @override
  String get keybindActionUploadFile => 'อัปโหลดไฟล์';

  @override
  String get keybindActionCopyChannelLink => 'คัดลอกลิงก์ช่อง';

  @override
  String get keybindActionToggleSavedMedia => 'สลับสื่อที่บันทึกไว้';

  @override
  String get keybindActionSendVoiceMessage => 'ส่งข้อความเสียง';

  @override
  String get keybindActionAnswerCall => 'รับสายเรียกเข้า';

  @override
  String get keybindActionDeclineCall => 'ปฏิเสธสายเรียกเข้า';

  @override
  String get keybindActionStartDmCall => 'เริ่มการโทรในข้อความส่วนตัวหรือกลุ่ม';

  @override
  String get keybindActionToggleSoundboard => 'สลับซาวด์บอร์ด';

  @override
  String get keybindActionToggleCompactCallView =>
      'ขยายหรือยุบมุมมองการโทรแบบกะทัดรัด';

  @override
  String get keybindActionPushToTalkPriority => 'กดเพื่อพูด (สำคัญ)';

  @override
  String get keybindActionVoiceActivityPriority => 'การตรวจจับเสียงพูด (สำคัญ)';

  @override
  String get keybindActionOpenHelp => 'เปิดวิธีใช้';

  @override
  String get keybindActionSearchMessages => 'ค้นหาข้อความ';

  @override
  String get keybindActionOpenContextMenu => 'เปิดเมนูตัวเลือก';

  @override
  String get keybindActionOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get keybindActionOpenThemeStudio =>
      'เปิดสตูดิโอธีมในหน้าต่างป๊อปเอาต์';

  @override
  String get keybindActionZoomIn => 'ซูมเข้า';

  @override
  String get keybindActionZoomOut => 'ซูมออก';

  @override
  String get keybindActionZoomReset => 'รีเซ็ตการซูม';

  @override
  String get clipboardPasteFailed =>
      'วางไม่ได้ คลิปบอร์ดว่างเปล่า หรือแอปนี้ไม่ได้รับอนุญาตให้เข้าถึง';

  @override
  String get homeQuickActionDms => 'ข้อความส่วนตัว';

  @override
  String get assistantNeedsLogin => 'Open the app and sign in first.';

  @override
  String get assistantNotInVoice => 'คุณไม่ได้อยู่ในการโทร';

  @override
  String get assistantNotFound => 'Couldn\'t find that.';

  @override
  String get assistantDmsDisabled => 'ปิดใช้งานข้อความส่วนตัวในอินสแตนซ์นี้';

  @override
  String get assistantFailed => 'Couldn\'t complete that.';

  @override
  String get assistantOkMuted => 'ปิดไมค์แล้ว';

  @override
  String get assistantOkUnmuted => 'เปิดไมค์แล้ว';

  @override
  String get assistantOkLeftVoice => 'ออกจากช่องเสียงแล้ว';

  @override
  String get assistantOkJoinedVoice => 'กำลังเข้าร่วมช่องเสียง';

  @override
  String get assistantOkStartedCall => 'กำลังเริ่มการโทร';

  @override
  String assistantOkStatusSet(String status) {
    return 'ตั้งสถานะเป็น $status แล้ว';
  }

  @override
  String get assistantOkOpened => 'Opening the app.';

  @override
  String get assistantOkMessageSent => 'ส่งข้อความแล้ว';

  @override
  String get assistantOkCustomStatusSet => 'อัปเดตสถานะกำหนดเองแล้ว';

  @override
  String get assistantOkCustomStatusCleared => 'ล้างสถานะกำหนดเองแล้ว';

  @override
  String get guildNavbarAnnouncementChannel => 'ช่องประกาศ';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'โพสต์อัปเดตที่คอมมูนิตี้อื่นสามารถติดตามไปยังช่องของตนเองได้';

  @override
  String get channelDetailsAnnouncementChannel => 'ช่องประกาศ';

  @override
  String get channelSettingsAnnouncementChannel => 'ช่องประกาศ';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'ให้คอมมูนิตี้อื่นติดตามช่องนี้และรับสำเนาข้อความที่คุณเผยแพร่';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'หยุดเป็นช่องประกาศหรือไม่';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ช่องกำลังติดตามช่องนี้ การแปลงเป็นช่องข้อความจะลบการติดตามเหล่านั้นออก',
      one:
          '$count ช่องกำลังติดตามช่องนี้ การแปลงเป็นช่องข้อความจะลบการติดตามนั้นออก',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'การแปลงช่องนี้เป็นช่องข้อความจะทำให้ทุกช่องที่ติดตามช่องนี้เลิกติดตาม';

  @override
  String get channelSettingsConvertChannel => 'แปลง';

  @override
  String get channelSettingsConvertFailed => 'ไม่สามารถแปลงช่องนี้ได้';

  @override
  String get channelSettingsChannelHasFollowers =>
      'ยังมีช่องอื่นติดตามช่องนี้อยู่ โปรดลบการติดตามเหล่านั้นก่อนแปลงช่อง';

  @override
  String get channelMenuFollow => 'ติดตามช่อง';

  @override
  String get channelFollowTitle => 'ติดตามช่องนี้';

  @override
  String get channelFollowBody =>
      'เลือกตำแหน่งที่ควรเผยแพร่ข้อความ คุณสามารถยกเลิกการติดตามได้ทุกเมื่อในการตั้งค่าคอมมูนิตี้ → Webhook';

  @override
  String get channelFollowCommunity => 'คอมมูนิตี้';

  @override
  String get channelFollowChannel => 'ช่อง';

  @override
  String get channelFollowAgeWarning =>
      'ช่องนี้จำกัดอายุ สามารถส่งอัปเดตไปยังช่องที่จำกัดอายุเท่านั้น';

  @override
  String get channelFollowContentWarning =>
      'ช่องนี้มีคำเตือนเนื้อหา การอัปเดตจะส่งไปยังช่องที่มีคำเตือนเนื้อหาหรือการจำกัดอายุเท่านั้น';

  @override
  String get channelFollowHiddenHint =>
      'คอมมูนิตี้และช่องที่คุณไม่สามารถจัดการ Webhook ได้จะถูกซ่อนไว้';

  @override
  String get channelFollowEmpty =>
      'คุณไม่สามารถจัดการ Webhook ในคอมมูนิตี้ใดๆ ได้ โปรดขอให้ผู้ดูแลระบบติดตามช่องนี้';

  @override
  String get channelFollowSubmit => 'ติดตาม';

  @override
  String get channelFollowFailed => 'ติดตามช่องนี้ไม่ได้';

  @override
  String get channelFollowSuccessTitle => 'กำลังมีอัปเดตเข้ามา!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'ข้อความที่เผยแพร่ใน $sourceName จะแสดงใน #$targetName';
  }

  @override
  String get channelFollowSuccessDismiss => 'เข้าใจแล้ว!';

  @override
  String get channelFollowBarrier =>
      'ติดตามช่องนี้เพื่อรับประกาศเหล่านี้ในช่องที่คุณเลือก';

  @override
  String get channelHeaderFollow => 'ติดตามช่อง';

  @override
  String get chatMessagePublish => 'เผยแพร่';

  @override
  String get chatMessagePublished => 'เผยแพร่แล้ว';

  @override
  String get chatMessagePublishConfirmTitle => 'เผยแพร่ข้อความหรือไม่';

  @override
  String get chatMessagePublishConfirmBody =>
      'การดำเนินการนี้จะส่งสำเนาไปยังทุกช่องที่ติดตามช่องนี้';

  @override
  String get chatMessagePublishedToast => 'ข้อความเผยแพร่แล้ว';

  @override
  String get chatMessageAlreadyPublished => 'ข้อความนี้เผยแพร่แล้ว';

  @override
  String get chatMessagePublishFailedTitle => 'ไม่สามารถเผยแพร่ข้อความนี้ได้';

  @override
  String get chatMessagePublishFailedBody =>
      'เกิดข้อผิดพลาด ลองอีกครั้งในภายหลัง';

  @override
  String get chatMessagePublishLimitTitle => 'ช้าลงหน่อย';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'คุณจะสามารถเผยแพร่ได้อีกครั้งใน $duration';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'คุณกำลังเผยแพร่เร็วเกินไป โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get chatMessageDeletePublished =>
      'การดำเนินการนี้จะลบสำเนาที่ส่งไปยังช่องที่ติดตามช่องนี้ด้วย';

  @override
  String get chatMessageEditPublishedTitle =>
      'แก้ไขข้อความที่เผยแพร่แล้วหรือไม่?';

  @override
  String get chatMessageEditPublishedBody =>
      'การดำเนินการนี้จะอัปเดตสำเนาที่ส่งไปยังช่องที่ติดตามช่องนี้ด้วย';

  @override
  String get chatMessageEditPublishedSave => 'บันทึก';

  @override
  String get chatMessageEditLimitTitle => 'ช้าลงหน่อย';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'คุณสามารถแก้ไขข้อความที่เผยแพร่นี้ได้อีกครั้งใน $duration';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'คุณกำลังแก้ไขข้อความที่เผยแพร่นี้เร็วเกินไป โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get chatMessageOriginalDeleted => '[ข้อความต้นฉบับถูกลบแล้ว]';

  @override
  String get userTagCommunity => 'คอมมูนิตี้';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username ตั้งให้ช่องนี้ติดตาม $source ข้อความที่เผยแพร่ที่นั่นจะปรากฏที่นี่';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username ตั้งให้ช่องนี้ติดตาม $source';
  }

  @override
  String get publishNudgeNotSent => 'ยังไม่ได้ส่งให้ผู้ติดตาม';

  @override
  String get publishNudgeHideForever => 'ไม่ต้องแสดงอีก';

  @override
  String get publishNudgeDismiss => 'ปิด';

  @override
  String get channelSettingsFollowedChannels => 'ช่องที่ติดตาม';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'ช่องประกาศที่ช่องนี้ติดตาม หากต้องการหยุดรับสำเนา ให้ยกเลิกการติดตาม';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'ช่องประกาศที่ช่องต่างๆ ในคอมมูนิตี้นี้ติดตามอยู่';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'จาก $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'หยุดอัปเดตชั่วคราวเนื่องจากช่องต้นทางไม่พร้อมใช้งานแล้ว';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'เลิกติดตาม $name ไหม';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'ช่องนี้จะหยุดรับสำเนาจากช่องประกาศนั้น';

  @override
  String get channelSettingsUnfollow => 'ยกเลิกการติดตาม';

  @override
  String get crosspostCommunityTitle => 'คอมมูนิตี้';

  @override
  String get crosspostGoToCommunity => 'ไปที่คอมมูนิตี้';

  @override
  String get crosspostJoinCommunity => 'เข้าร่วมคอมมูนิตี้';

  @override
  String get crosspostSourceFailed =>
      'ไม่สามารถโหลดคอมมูนิตี้นี้ได้ ลองอีกครั้งในอีกสักครู่';

  @override
  String crosspostMembers(int count) {
    return 'สมาชิก $count คน';
  }

  @override
  String crosspostOnline(int count) {
    return '$count ออนไลน์';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาที',
      one: '$count นาที',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วินาที',
      one: '$count วินาที',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'ไม่รองรับประเภทช่องนี้';

  @override
  String get channelUnsupportedBody => 'แอปเวอร์ชันนี้ไม่รองรับช่องประเภทนี้';

  @override
  String get channelDetailsUnsupportedChannel => 'ช่องที่ไม่รองรับ';

  @override
  String get forumChannelTypeForum => 'ฟอรัม';

  @override
  String get forumChannelTypeForumDescription => 'โพสต์ที่จัดตามหัวข้อและแท็ก';

  @override
  String get forumChannelTypeMedia => 'สื่อ';

  @override
  String get forumChannelTypeMediaDescription => 'โพสต์ที่เน้นรูปภาพและวิดีโอ';

  @override
  String get forumNewPost => 'โพสต์ใหม่';

  @override
  String get forumNewMediaPost => 'โพสต์สื่อใหม่';

  @override
  String get forumSearchPosts => 'ค้นหาโพสต์';

  @override
  String get forumViewOptions => 'เรียงลำดับและมุมมอง';

  @override
  String get forumSearchIndexing =>
      'ระบบยังเตรียมการค้นหาสำหรับคอมมูนิตี้นี้อยู่ โพสต์จะแสดงที่นี่ทันทีที่พร้อม';

  @override
  String get forumNoPosts => 'ยังไม่มีโพสต์ใดๆ';

  @override
  String get forumNoPostsHint => 'เป็นคนแรกที่เริ่มบทสนทนาที่นี่';

  @override
  String get forumNoSearchResults => 'ไม่พบโพสต์ที่ตรงกับการค้นหาของคุณ';

  @override
  String get forumNoSearchResultsHint => 'ลองใช้คำอื่น หรือล้างตัวกรองแท็ก';

  @override
  String get forumCreateFirstPost => 'สร้างโพสต์แรก';

  @override
  String get forumOlderPosts => 'โพสต์เก่ากว่า';

  @override
  String get forumPostsLoadFailed => 'ไม่สามารถโหลดโพสต์ได้';

  @override
  String get forumRetry => 'ลองอีกครั้ง';

  @override
  String get forumPostPinned => 'ปักหมุดแล้ว';

  @override
  String get forumPostLocked => 'ล็อกแล้ว';

  @override
  String get forumPostArchived => 'เก็บถาวรแล้ว';

  @override
  String get forumPostNewBadge => 'ใหม่';

  @override
  String get forumPostStarterDeleted => 'ข้อความต้นฉบับถูกลบแล้ว';

  @override
  String get forumPostBlockedAuthor => 'โพสต์จากคนที่คุณบล็อก';

  @override
  String get threadBlockedAuthor => 'เธรดจากคนที่คุณบล็อก';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ข้อความใหม่',
      one: '$count ข้อความใหม่',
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
  String get forumPostReact => 'เพิ่มรีแอ็กชันเริ่มต้น';

  @override
  String get forumOpenPost => 'เปิดโพสต์';

  @override
  String get forumEditTags => 'แก้ไขแท็ก';

  @override
  String get forumSaveTags => 'บันทึกแท็ก';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เลือกได้สูงสุด $count แท็ก',
      one: 'เลือกได้สูงสุด $count แท็ก',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'ปักหมุดโพสต์';

  @override
  String get forumUnpinPost => 'เลิกปักหมุดโพสต์';

  @override
  String get forumMarkPostRead => 'ทำเครื่องหมายว่าอ่านแล้ว';

  @override
  String get forumReportPost => 'รายงานโพสต์';

  @override
  String get forumCopyPostLink => 'คัดลอกลิงก์';

  @override
  String get forumPostGuidelines => 'แนวทางการโพสต์';

  @override
  String get forumGuidelinesPlaceholder =>
      'บอกผู้คนว่าควรโพสต์อะไรที่นี่และโพสต์อย่างไร';

  @override
  String get forumPostTitle => 'หัวข้อ';

  @override
  String get forumPostMessage => 'ข้อความ';

  @override
  String get forumPostMessagePlaceholder => 'เขียนข้อความแรกของโพสต์ของคุณ';

  @override
  String get forumPostMediaPlaceholder => 'เพิ่มคำบรรยาย';

  @override
  String get forumPostTags => 'แท็ก';

  @override
  String get forumPostTagsRequired => 'แท็ก (จำเป็น)';

  @override
  String get forumPostAddMedia => 'เพิ่มสื่อ';

  @override
  String get forumPostAddFile => 'เพิ่มไฟล์';

  @override
  String get forumPostRemoveAttachment => 'ลบไฟล์แนบ';

  @override
  String get forumPostSubmit => 'โพสต์';

  @override
  String get forumPostTitleRequired => 'ตั้งหัวข้อให้โพสต์ของคุณ';

  @override
  String get forumPostMediaRequired =>
      'เพิ่มรูปภาพหรือวิดีโออย่างน้อยหนึ่งรายการเพื่อโพสต์ที่นี่';

  @override
  String get forumPostContentRequired => 'เขียนข้อความหรือเพิ่มไฟล์';

  @override
  String get forumSortLatestActivity => 'มีความเคลื่อนไหวล่าสุด';

  @override
  String get forumSortCreationTime => 'วันที่โพสต์';

  @override
  String get forumLayoutList => 'มุมมองรายการ';

  @override
  String get forumLayoutGallery => 'มุมมองแกลเลอรี';

  @override
  String get forumNewPostsUnread => 'แสดงว่ายังไม่ได้อ่านเมื่อมีโพสต์ใหม่';

  @override
  String get forumNewPostsUnreadDescription =>
      'ทำเครื่องหมายช่องนี้ว่ายังไม่ได้อ่านเมื่อมีคนสร้างโพสต์';

  @override
  String get forumPostSlowmode => 'โหมดหน่วงเวลาการโพสต์';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'ต้องรอระหว่างการสร้างโพสต์แต่ละครั้ง ผู้ที่มีสิทธิ์ \"$bypassSlowmodePermissionLabel\" สามารถข้ามได้';
  }

  @override
  String get forumMessageSlowmode => 'โหมดหน่วงเวลาข้อความในโพสต์';

  @override
  String get forumMessageSlowmodeDescription =>
      'โหมดหน่วงเวลาที่ใช้กับข้อความในโพสต์ใหม่';

  @override
  String get forumDefaultAutoArchive => 'ซ่อนหลังไม่ใช้งาน';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'โพสต์ใหม่จะถูกเก็บถาวรเมื่อไม่มีความเคลื่อนไหวตามระยะเวลานี้';

  @override
  String get forumDefaultReaction => 'รีแอ็กชันเริ่มต้น';

  @override
  String get forumSetDefaultReaction => 'เลือกอิโมจิ';

  @override
  String get forumChangeDefaultReaction => 'เปลี่ยน';

  @override
  String get forumRemoveDefaultReaction => 'ลบ';

  @override
  String get forumDefaultSortOrder => 'ลำดับการเรียงเริ่มต้น';

  @override
  String get forumDefaultLayout => 'เค้าโครงเริ่มต้น';

  @override
  String get forumTagMatchSetting => 'ตัวกรองแท็ก';

  @override
  String get forumTagMatchSome => 'ตรงกับแท็กที่เลือกแท็กใดก็ได้';

  @override
  String get forumTagMatchAll => 'ตรงกับแท็กที่เลือกทั้งหมด';

  @override
  String get forumRequireTag => 'บังคับใส่แท็ก';

  @override
  String get forumRequireTagDescription =>
      'ผู้คนต้องเลือกแท็กอย่างน้อยหนึ่งแท็กเมื่อสร้างโพสต์';

  @override
  String get forumHideMediaDownloads => 'ซ่อนตัวเลือกดาวน์โหลดสื่อ';

  @override
  String get forumHideMediaDownloadsDescription =>
      'ซ่อนตัวเลือกดาวน์โหลด เปิดในเบราว์เซอร์ และคัดลอกลิงก์ สำหรับรูปภาพและวิดีโอในโพสต์';

  @override
  String forumTagsTitle(int count, int max) {
    return 'แท็ก ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'แท็กช่วยให้ผู้คนค้นหาและกรองโพสต์ได้ เฉพาะผู้ดูแลเท่านั้นที่ใช้แท็กที่ควบคุมโดยผู้ดูแลได้';

  @override
  String get forumCreateTag => 'สร้างแท็ก';

  @override
  String get forumEditTag => 'แก้ไขแท็ก';

  @override
  String get forumSaveTag => 'บันทึกแท็ก';

  @override
  String get forumDeleteTag => 'ลบแท็ก';

  @override
  String get forumTagName => 'ชื่อแท็ก';

  @override
  String get forumTagEmoji => 'อิโมจิ';

  @override
  String get forumTagRemoveEmoji => 'ลบอิโมจิ';

  @override
  String get forumTagModerated => 'เฉพาะผู้ดูแลเท่านั้นที่ใช้ได้';

  @override
  String get forumTagModeratedDescription =>
      'เฉพาะสมาชิกที่จัดการเธรดได้เท่านั้นที่ใส่หรือนำแท็กนี้ออกได้';

  @override
  String get forumTagModeratedBadge => 'ควบคุมโดยผู้ดูแล';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'คุณจะโพสต์ได้อีกครั้งใน $seconds วินาที',
      one: 'คุณจะโพสต์ได้อีกครั้งใน $seconds วินาที',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'เริ่มในโหมด P2P ไหม';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'เสียงและวิดีโอจะส่งถึงกันโดยตรงระหว่างผู้เข้าร่วม ทำให้มีความหน่วงต่ำกว่า ผู้เข้าร่วมคนอื่นจะเห็นที่อยู่ IP ของคุณ เข้าร่วมได้สูงสุด $maxParticipants คน ผู้ที่เชื่อมต่อโดยตรงไม่ได้จะเข้าร่วมไม่ได้จนกว่าจะมีคนเปลี่ยนเป็นการโทรแบบมาตรฐาน';
  }

  @override
  String get voiceP2pStartConfirm => 'เริ่มในโหมด P2P';

  @override
  String get voiceP2pStartStandard => 'เริ่มการโทรแบบมาตรฐาน';

  @override
  String get voiceP2pJoinTitle => 'เข้าร่วมการโทรแบบ P2P ไหม';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'การโทรนี้เชื่อมต่อผู้เข้าร่วมถึงกันโดยตรง ผู้เข้าร่วมคนอื่นจะเห็นที่อยู่ IP ของคุณ เข้าร่วมได้สูงสุด $maxParticipants คน หากคุณเชื่อมต่อโดยตรงไม่ได้ คุณจะเข้าร่วมไม่ได้จนกว่าจะมีคนเปลี่ยนเป็นการโทรแบบมาตรฐาน';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'ช่องนี้อนุญาตเฉพาะการโทรแบบ P2P ผู้เข้าร่วมจะเชื่อมต่อถึงกันโดยตรงและเห็นที่อยู่ IP ของคุณ เข้าร่วมได้สูงสุด $maxParticipants คน หากคุณเชื่อมต่อโดยตรงไม่ได้ คุณจะเข้าร่วมไม่ได้';
  }

  @override
  String get voiceP2pJoinConfirm => 'เข้าร่วม';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'ไม่ต้องถามอีก ยินยอมเสมอ';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'ยินยอมเข้าร่วมการโทรแบบ P2P เสมอ';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'เข้าร่วมการโทรแบบ P2P โดยไม่ต้องถาม ผู้เข้าร่วมคนอื่นจะเห็นที่อยู่ IP ของคุณ';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'การเชื่อมต่อโดยตรง สื่อถูกเข้ารหัสระหว่างผู้เข้าร่วม';

  @override
  String get voiceP2pSwitchToStandard => 'สลับไปเป็นการโทรแบบมาตรฐาน';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'ทุกคนในสายจะย้ายไปใช้การโทรแบบมาตรฐานผ่านเซิร์ฟเวอร์';

  @override
  String get voiceP2pPeerFailedDescription =>
      'ไม่สามารถเชื่อมต่อโดยตรงได้ ออกจากสายหรือเปลี่ยนทุกคนไปใช้การโทรแบบมาตรฐาน';

  @override
  String get voiceP2pUnavailableError => 'ขณะนี้ไม่สามารถโทรแบบ P2P ได้';

  @override
  String get voiceP2pConsentRequiredError =>
      'การโทรนี้เป็นแบบ P2P และต้องได้รับความยินยอมจากคุณก่อนเข้าร่วม';

  @override
  String get voiceChannelFullError => 'สายนี้เต็มแล้ว';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'ไม่สามารถแชร์หน้าจอจากอุปกรณ์นี้ในการโทรแบบ P2P ได้';

  @override
  String get channelMenuJoinP2p => 'เริ่มการโทรแบบ P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'การโทรแบบ P2P เท่านั้น';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'ผู้เข้าร่วมจะเชื่อมต่อถึงกันโดยตรงและเห็นที่อยู่ IP ของกันและกัน ทุกคนต้องยินยอมก่อนเข้าร่วม เข้าร่วมได้สูงสุด $maxParticipants คน';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'ไม่สามารถเชื่อมต่อโดยตรงกับ $name ได้';
  }

  @override
  String get favoritesRenameCategory => 'เปลี่ยนชื่อหมวดหมู่';

  @override
  String get friendAcceptFailedTitle => 'ไม่สามารถตอบรับคำขอเป็นเพื่อนได้';

  @override
  String get friendAcceptUnavailable =>
      'คำขอเป็นเพื่อนนั้นไม่พร้อมใช้งานแล้ว โปรดรีเฟรชแล้วลองอีกครั้ง';

  @override
  String get friendAcceptClaimToAccept =>
      'ลงทะเบียนให้เสร็จสิ้นเพื่อยอมรับคำขอเป็นเพื่อน';

  @override
  String get friendAcceptFailedMessage =>
      'ไม่สามารถตอบรับคำขอเป็นเพื่อนได้ โปรดลองอีกครั้ง';

  @override
  String get friendCancelFailedTitle => 'ยกเลิกคำขอเป็นเพื่อนไม่ได้';

  @override
  String get friendIgnoreFailedTitle => 'ไม่สามารถเพิกเฉยคำขอเป็นเพื่อนได้';

  @override
  String get friendIgnoreFailedMessage =>
      'ไม่สามารถเพิกเฉยคำขอเป็นเพื่อนได้ โปรดลองอีกครั้ง';

  @override
  String get friendRemoveFailedTitle => 'ลบเพื่อนไม่ได้';

  @override
  String get friendRemoveFailedMessage => 'นำเพื่อนคนนี้ออกไม่ได้ ลองอีกครั้ง';

  @override
  String get userBlockFailedTitle => 'บล็อกผู้ใช้ไม่ได้';

  @override
  String get userBlockSystemAccount => 'ไม่สามารถบล็อกบัญชีนี้ได้';

  @override
  String get userBlockFailedMessage => 'บล็อกผู้ใช้รายนี้ไม่ได้ ลองอีกครั้ง';

  @override
  String get userUnblockFailedTitle => 'ไม่สามารถเลิกบล็อกผู้ใช้ได้';

  @override
  String get userUnblockFailedMessage =>
      'เลิกบล็อกผู้ใช้รายนี้ไม่ได้ ลองอีกครั้ง';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'ยกเลิกคำขอเป็นเพื่อนที่ส่งถึง $userName ใช่หรือไม่';
  }

  @override
  String get errorSomethingWentWrongTitle => 'เกิดข้อผิดพลาด';

  @override
  String get errorUnexpectedTryAgain =>
      'เกิดข้อผิดพลาดที่ไม่คาดคิด ลองอีกครั้ง';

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
  String get errorMessagingPausedTitle => 'การส่งข้อความหยุดชั่วคราว';

  @override
  String get errorMessagingPausedMessage =>
      'ขณะนี้การส่งข้อความในบัญชีของคุณหยุดชั่วคราว โปรดดูอีเมลของคุณ แล้วทำขั้นตอนง่าย ๆ เพียงขั้นตอนเดียวเพื่อใช้งานต่อ';

  @override
  String get errorFeatureDisabledTitle => 'ปิดใช้งานฟีเจอร์ชั่วคราว';

  @override
  String get errorFeatureDisabledMessage =>
      'ฟีเจอร์นี้ถูกหยุดชั่วคราว โปรดลองอีกครั้งในภายหลัง';

  @override
  String get dmErrorStartConversationTitle => 'ไม่สามารถเริ่มการสนทนานี้ได้';

  @override
  String get dmErrorCannotMessageMessage =>
      'พวกเขาอาจไม่รับข้อความจากคุณ หรือคุณไม่ได้อยู่ในคอมมูนิตี้เดียวกันแล้ว';

  @override
  String get dmErrorUnknownUserMessage =>
      'ผู้ใช้รายนี้ไม่มีอยู่อีกต่อไปแล้ว โปรดรีเฟรชแล้วลองอีกครั้ง';

  @override
  String get dmErrorClaimMessage =>
      'คุณต้องยืนยันบัญชีก่อนจึงจะสามารถเริ่มข้อความส่วนตัวได้';

  @override
  String get dmErrorVerifyEmailMessage =>
      'คุณต้องยืนยันอีเมลก่อนจึงจะสามารถเริ่มข้อความส่วนตัวได้';

  @override
  String get dmErrorTooManyRecipientsTitle => 'กลุ่มนี้มีสมาชิกมากเกินไป';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'คุณเพิ่มคนเกินจำนวนที่แชทกลุ่มอนุญาต โปรดนำออกบางคนแล้วลองอีกครั้ง';

  @override
  String get dmErrorMaxGroupDmsTitle => 'คุณถึงขีดจำกัดแชทกลุ่มแล้ว';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'คุณหรือคนที่คุณกำลังเพิ่มมีแชทกลุ่มเปิดอยู่ครบจำนวนสูงสุดแล้ว ออกจากแชทกลุ่มหนึ่งแล้วลองอีกครั้ง';

  @override
  String get groupDmAddFailedTitle => 'เพิ่มเข้ากลุ่มไม่ได้';

  @override
  String get groupDmInviteFailedTitle => 'สร้างลิงก์เชิญไม่ได้';

  @override
  String get dmCloseFailedTitle => 'ปิดข้อความส่วนตัวไม่ได้';

  @override
  String get groupDmLeaveFailedTitle => 'ออกจากกลุ่มไม่ได้';

  @override
  String get inviteJoinFailedTitle => 'ไม่สามารถเข้าร่วมคอมมูนิตี้ได้';

  @override
  String get inviteErrorPausedMessage =>
      'ผู้ดูแลระบบหยุดคำเชิญชั่วคราว คุณจึงเข้าร่วมตอนนี้ไม่ได้';

  @override
  String get inviteErrorAtCapacityTitle => 'คอมมูนิตี้เต็ม';

  @override
  String get inviteErrorAtCapacityMessage =>
      'คอมมูนิตี้นี้มีสมาชิกเต็มจำนวนแล้วและไม่สามารถรับสมาชิกใหม่ได้ในขณะนี้';

  @override
  String get inviteErrorPresenceTitle => 'ต้องเชื่อมต่อเกตเวย์';

  @override
  String get inviteErrorPresenceMessage =>
      'คำเชิญชั่วคราวต้องใช้การเชื่อมต่อแบบเรียลไทม์ ตรวจสอบการเชื่อมต่อของคุณแล้วลองอีกครั้ง';

  @override
  String get inviteErrorBannedTitle => 'คุณถูกแบน';

  @override
  String get inviteErrorBannedMessage =>
      'คุณถูกแบนจากคอมมูนิตี้นี้และไม่สามารถเข้าร่วมได้';

  @override
  String get inviteErrorIpBannedTitle => 'IP ของคุณถูกแบน';

  @override
  String get inviteErrorIpBannedMessage =>
      'IP ของคุณถูกแบนจากคอมมูนิตี้นี้ คุณจึงเข้าร่วมไม่ได้';

  @override
  String get inviteErrorClaimTitle => 'ต้องยืนยันบัญชี';

  @override
  String get inviteErrorClaimMessage =>
      'เพิ่มอีเมลและรหัสผ่านลงในบัญชีของคุณก่อน';

  @override
  String get leaveCommunityFailedTitle => 'ออกจากคอมมูนิตี้ไม่สำเร็จ';

  @override
  String get leaveCommunityFailedMessage =>
      'ไม่สามารถออกได้ในขณะนี้ ลองอีกครั้งในอีกสักครู่';

  @override
  String get chatSendFailedTitle => 'ส่งข้อความไม่สำเร็จ';

  @override
  String get chatSendFailedMessage => 'ลองส่งข้อความของคุณอีกครั้ง';

  @override
  String get chatSendTooQuickTitle => 'คุณส่งข้อความเร็วเกินไป';

  @override
  String get chatRateLimitedMessage =>
      'ช้าลงหน่อย โปรดรอสักครู่ก่อนลองอีกครั้ง';

  @override
  String get chatMatureContentTitle => 'ไม่อนุญาตเนื้อหาสำหรับผู้ใหญ่';

  @override
  String get chatMatureContentGuildMessage =>
      'ช่องนี้ไม่ได้ถูกตั้งค่าให้มีเนื้อหาสำหรับผู้ใหญ่ เนื้อหาสำหรับผู้ใหญ่สามารถส่งได้เฉพาะในช่องที่ถูกตั้งค่าให้มีเนื้อหาสำหรับผู้ใหญ่เท่านั้น หากเหมาะสม โปรดขอให้ผู้ดูแลอัปเดตช่องนี้';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'คุณหรือบุคคลที่คุณกำลังส่งข้อความด้วยได้เลือกที่จะบล็อกสื่อที่ละเอียดอ่อนในข้อความส่วนตัวแล้ว คุณทั้งคู่สามารถเปลี่ยนแปลงการตั้งค่านี้ได้ใน $settingsPath';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'กลุ่มนี้ไม่ได้ตั้งค่าสำหรับเนื้อหาสำหรับผู้ใหญ่ เจ้าของกลุ่มสามารถเปิดใช้งานเนื้อหาสำหรับผู้ใหญ่ในการตั้งค่ากลุ่มได้ หากทุกคนในกลุ่มมีอายุ 18 ปีขึ้นไป';

  @override
  String get chatFileTooLargeTitle => 'ไฟล์มีขนาดใหญ่เกินไป';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'ไฟล์ที่คุณกำลังอัปโหลดมีขนาดเกิน $maxSize ต่อไฟล์';
  }

  @override
  String get chatHeavyTitle => 'โอ้โห หนักเลย';

  @override
  String get chatReactionsHeavyMessage =>
      'ข้อความนี้มีรีแอ็กชันเยอะมาก ต้องนำรีแอ็กชันบางส่วนออกก่อนจึงจะเพิ่มใหม่ได้';

  @override
  String get chatReactionTimedOut =>
      'คุณไม่สามารถเพิ่มรีแอ็กชันใหม่ได้ในขณะที่ถูกพักการใช้งานชั่วคราว';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ไฟล์',
      one: '$count ไฟล์',
    );
    return 'คุณอัปโหลดได้ครั้งละ $_temp0 เท่านั้น ลองอีกครั้งโดยใช้ไฟล์น้อยลง';
  }

  @override
  String get chatEditTooQuickTitle => 'คุณแก้ไขข้อความเร็วเกินไป';

  @override
  String get chatEditFailedMessage => 'ลองแก้ไขข้อความของคุณอีกครั้ง';

  @override
  String get chatDeleteTooQuickTitle => 'คุณลบข้อความเร็วเกินไป';

  @override
  String get chatDeleteTooQuickMessage => 'รอสักครู่ก่อนลบข้อความอื่น';

  @override
  String get chatDeleteFailedTitle => 'ลบข้อความไม่ได้';

  @override
  String get chatDeleteFailedMessage => 'ลองลบข้อความอีกครั้ง';

  @override
  String get chatAttachmentDeleteFailedTitle => 'ลบไฟล์แนบไม่สำเร็จ';

  @override
  String get chatAttachmentDeleteFailedMessage => 'ลองลบไฟล์แนบนั้นอีกครั้ง';

  @override
  String get chatAltTextFailedTitle => 'อัปเดตข้อความอธิบายรูปภาพไม่ได้';

  @override
  String get chatAltTextUnknownMessage => 'ข้อความนี้ไม่มีอยู่อีกต่อไปแล้ว';

  @override
  String get chatAltTextNoPermission => 'คุณไม่สามารถแก้ไขข้อความนี้ได้';

  @override
  String get chatAltTextUnavailable =>
      'ไม่สามารถแก้ไขได้ชั่วคราว โปรดลองอีกครั้งในภายหลัง';

  @override
  String get chatAltTextFailedMessage =>
      'ไม่สามารถอัปเดตข้อความอธิบายรูปภาพได้ โปรดลองอีกครั้ง';

  @override
  String get chatPinFailedTitle => 'ปักหมุดข้อความไม่สำเร็จ';

  @override
  String get chatUnpinFailedTitle => 'เลิกปักหมุดข้อความไม่สำเร็จ';

  @override
  String get chatPinFailedMessage => 'เกิดข้อผิดพลาด โปรดลองอีกครั้งในภายหลัง';

  @override
  String get chatPinBlockedMessage =>
      'คุณไม่สามารถโต้ตอบกับผู้ใช้นี้ได้ในขณะนี้';

  @override
  String get bookmarkLimitTitle => 'ถึงขีดจำกัดบุ๊กมาร์กแล้ว';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '$count รายการ',
    );
    return 'คุณมีบุ๊กมาร์กครบ $_temp0 แล้ว ลบหนึ่งรายการเพื่อเพิ่มรายการใหม่';
  }

  @override
  String get savedMediaLimitTitle => 'ถึงขีดจำกัดสื่อที่บันทึกไว้แล้ว';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      one: '$count รายการ',
    );
    return 'คุณมีสื่อที่บันทึกไว้ครบขีดจำกัด $_temp0 แล้ว ลบหนึ่งรายการเพื่อเพิ่มรายการใหม่';
  }

  @override
  String get errorContentBlockedTitle => 'เนื้อหาถูกบล็อก';

  @override
  String get errorContentBlockedMessage =>
      'ดำเนินการไม่สำเร็จเนื่องจากถูกระบบความปลอดภัยของเราตรวจจับไว้ หากคิดว่าเกิดข้อผิดพลาด โปรดติดต่อฝ่ายสนับสนุน';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'ดำเนินการไม่สำเร็จเนื่องจากถูกระบบความปลอดภัยของเราตรวจจับไว้ หากคิดว่าเกิดข้อผิดพลาด โปรดติดต่อผู้ดูแลระบบของอินสแตนซ์นี้';

  @override
  String get channelDeletedToast => 'ช่องถูกลบแล้ว';

  @override
  String get categoryDeletedToast => 'ลบหมวดหมู่แล้ว';

  @override
  String get channelDeleteNoPermissionTitle => 'คุณไม่สามารถลบรายการนี้ได้';

  @override
  String get channelDeleteNoPermissionChannel => 'คุณไม่มีสิทธิ์ลบช่องนี้';

  @override
  String get channelDeleteNoPermissionCategory => 'คุณไม่มีสิทธิ์ลบหมวดหมู่นี้';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'ถูกลบไปแล้ว';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'ช่องนี้ไม่มีอยู่อีกต่อไปแล้ว อาจถูกลบไปแล้ว';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'หมวดหมู่นี้ไม่มีอยู่อีกต่อไปแล้ว อาจถูกลบไปแล้ว';

  @override
  String get channelDeleteFailedChannelTitle => 'ไม่สามารถลบช่องนี้ได้';

  @override
  String get channelDeleteFailedCategoryTitle => 'ไม่สามารถลบหมวดหมู่นี้ได้';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'ไม่สามารถอัปเดตสิทธิ์ช่องได้';

  @override
  String get channelSettingsSaveFailedTitle =>
      'ไม่สามารถบันทึกการตั้งค่าช่องได้';

  @override
  String get emojiSlotsFullTitle => 'ไม่มีช่องใส่อิโมจิว่าง';

  @override
  String get stickerSlotsFullTitle => 'ไม่มีช่องสติกเกอร์ว่าง';

  @override
  String get emojiSomeFailedMessage =>
      'ตรวจสอบไฟล์เหล่านี้แล้วลองอีกครั้งด้วยรูปภาพที่เล็กลงหรือเรียบง่ายขึ้น';

  @override
  String get emojiNameInvalidCharacters =>
      'ชื่ออิโมจิใช้ได้เฉพาะตัวอักษร ตัวเลข และขีดล่างเท่านั้น';

  @override
  String get emojiErrorGoneTitle => 'อิโมจินี้ไม่มีแล้ว';

  @override
  String get emojiRenameGoneMessage =>
      'อิโมจิอาจถูกลบไปแล้ว ชื่อจึงเปลี่ยนกลับไปเป็นชื่อเดิม';

  @override
  String get emojiRenameNoPermissionTitle =>
      'คุณไม่สามารถเปลี่ยนชื่ออิโมจินี้ได้';

  @override
  String get emojiRenameNoPermissionMessage =>
      'คุณไม่มีสิทธิ์เปลี่ยนชื่ออิโมจินี้ ชื่อจึงถูกเปลี่ยนกลับเป็นชื่อเดิม';

  @override
  String get emojiRenameRateLimitedMessage =>
      'โปรดรอสักครู่แล้วลองเปลี่ยนชื่ออีกครั้ง';

  @override
  String get emojiRenameFailedMessage =>
      'ชื่อถูกเปลี่ยนกลับเป็นชื่อเดิม โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get emojiDeleteGoneMessage => 'ดูเหมือนว่าถูกลบไปแล้ว';

  @override
  String get emojiDeleteNoPermissionTitle => 'คุณไม่สามารถลบอิโมจินี้ได้';

  @override
  String get emojiDeleteNoPermissionMessage => 'คุณไม่มีสิทธิ์ลบอิโมจินี้';

  @override
  String get emojiDeleteRateLimitedMessage => 'โปรดรอสักครู่แล้วลองลบอีกครั้ง';

  @override
  String get stickerTooLargeTitle => 'สติกเกอร์มีขนาดใหญ่เกินไป';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'บริการอัปโหลดปฏิเสธสติกเกอร์นี้เนื่องจากมีขนาดใหญ่กว่า $maxSize ลองใช้ไฟล์ที่เล็กลง รูปภาพที่เรียบง่ายขึ้น หรือภาพเคลื่อนไหวที่สั้นลง';
  }

  @override
  String get stickerCreateFailedMessage =>
      'เกิดข้อผิดพลาดขณะเตรียมสติกเกอร์นี้ ลองใช้ไฟล์อื่นหรือลองอีกครั้งในภายหลัง';

  @override
  String get stickerUpdateFailedTitle => 'อัปเดตสติกเกอร์นี้ไม่สำเร็จ';

  @override
  String get moderationTimeoutFailed =>
      'พักการใช้งานสมาชิกชั่วคราวไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get moderationRemoveTimeoutFailed =>
      'ยกเลิกการพักการใช้งานชั่วคราวไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get moderationKickFailed => 'เตะสมาชิกออกไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get moderationBanFailed => 'แบนสมาชิกไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get transferOwnershipFailedTitle => 'โอนความเป็นเจ้าของไม่สำเร็จ';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'ไม่สามารถโอนความเป็นเจ้าของให้กับ $username ได้ในขณะนี้';
  }

  @override
  String get revokeBanFailedTitle => 'ยกเลิกการแบนไม่ได้';

  @override
  String get voiceModerationNoPermissionTitle => 'คุณไม่สามารถดำเนินการนี้ได้';

  @override
  String get voiceModerationNoPermissionMessage =>
      'คุณไม่มีสิทธิ์ดำเนินการนี้กับสมาชิกคนนี้';

  @override
  String get voiceModerationLeftTitle => 'พวกเขาออกจากการโทรแล้ว';

  @override
  String get voiceModerationLeftMessage =>
      'สมาชิกรายนี้ไม่ได้อยู่ในช่องเสียงแล้ว';

  @override
  String get voiceModerationUnknownMemberTitle => 'ไม่พบสมาชิก';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'สมาชิกรายนี้ไม่ได้อยู่ในคอมมูนิตี้แล้ว โปรดรีเฟรชแล้วลองอีกครั้ง';

  @override
  String get voiceJoinTimedOut =>
      'คุณเข้าร่วมไม่ได้ในขณะที่ถูกพักการใช้งานชั่วคราว';

  @override
  String get voiceJoinClaimAccount =>
      'ยืนยันบัญชีของคุณเพื่อเข้าร่วมช่องเสียงนี้';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'ยืนยันบัญชีเพื่อเริ่มหรือเข้าร่วมการโทรแบบ 1:1';

  @override
  String get voiceJoinUserLimit =>
      'ช่องเสียงนี้มีผู้ใช้เต็มแล้ว ลองอีกครั้งในภายหลัง หรือเข้าร่วมช่องอื่น';

  @override
  String get voiceJoinConnectionLimit =>
      'คุณถึงขีดจำกัดการเชื่อมต่อของช่องเสียงนี้แล้ว';

  @override
  String get voiceJoinChannelUnavailable => 'ช่องเสียงนี้ไม่พร้อมใช้งานแล้ว';

  @override
  String get avatarUploadFailedTitle => 'อัปโหลดรูปโปรไฟล์ไม่ได้';

  @override
  String get bannerUploadFailedTitle => 'อัปโหลดแบนเนอร์ไม่ได้';

  @override
  String get animatedImageUseStatic => 'อัปโหลดรูปภาพนิ่งแทน';

  @override
  String get passkeyDeleteFailedTitle => 'ลบพาสคีย์ไม่ได้';

  @override
  String get premiumPaymentsUnavailableTitle => 'ไม่สามารถชำระเงินได้';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'ขณะนี้ไม่สามารถชำระเงินได้ โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get premiumNoSubscriptionTitle => 'ไม่มีการสมัครสมาชิกที่ใช้งานอยู่';

  @override
  String get premiumNoSubscriptionMessage =>
      'เราไม่พบการสมัครสมาชิกที่ใช้งานอยู่สำหรับบัญชีนี้ โปรดรีเฟรชแล้วลองอีกครั้ง';

  @override
  String get premiumAlreadyCancelingTitle => 'ตั้งค่าให้ยกเลิกไว้แล้ว';

  @override
  String get premiumAlreadyCancelingMessage =>
      'การสมัครของคุณถูกตั้งค่าให้ยกเลิกเมื่อสิ้นสุดรอบบิลแล้ว';

  @override
  String get premiumNotCancelingTitle => 'การสมัครสมาชิกไม่ได้ตั้งค่าให้ยกเลิก';

  @override
  String get premiumNotCancelingMessage =>
      'การสมัครของคุณไม่ได้ตั้งค่าให้ยกเลิก จึงไม่มีอะไรให้เปิดใช้งานอีกครั้ง';

  @override
  String get premiumCancelFailedTitle => 'ยกเลิกการสมัครสมาชิกไม่ได้';

  @override
  String get premiumCancelFailedMessage =>
      'เกิดข้อผิดพลาดขณะยกเลิกการสมัครสมาชิกของคุณ โปรดลองอีกครั้งในภายหลัง';

  @override
  String get premiumReactivateFailedTitle =>
      'เปิดใช้งานการสมัครสมาชิกของคุณอีกครั้งไม่ได้';

  @override
  String get premiumReactivateFailedMessage =>
      'เกิดข้อผิดพลาดขณะเปิดใช้งานการสมัครสมาชิกของคุณอีกครั้ง โปรดลองอีกครั้งในภายหลัง';

  @override
  String get premiumRefundConfirmTitle =>
      'คืนเงินสำหรับการซื้อล่าสุดของคุณหรือไม่';

  @override
  String get premiumRefundConfirmBody =>
      'ระบบจะคืนเงินสำหรับใบแจ้งหนี้ล่าสุดของคุณและยกเลิกการสมัครสมาชิกที่เกี่ยวข้อง คุณจะไม่สามารถคืนเงินด้วยตนเองได้อีกเป็นเวลา 30 วัน';

  @override
  String get premiumRefundConfirm => 'ขอคืนเงิน';

  @override
  String get premiumRefundIssuedToast =>
      'คืนเงินแล้ว อาจใช้เวลาสองสามวันทำการจึงจะแสดงในบัญชีของคุณ';

  @override
  String get premiumRefundOutsideWindowTitle => 'เกินระยะเวลาที่ขอคืนเงินได้';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'การซื้อล่าสุดของคุณไม่อยู่ในช่วงเวลาที่สามารถขอคืนเงินได้แล้ว โปรดติดต่อฝ่ายสนับสนุนสำหรับปัญหาการเรียกเก็บเงิน';

  @override
  String get premiumRefundCooldownTitle =>
      'คุณเพิ่งขอคืนเงินไปเมื่อไม่นานมานี้';

  @override
  String get premiumRefundCooldownMessage =>
      'คุณได้ใช้การคืนเงินด้วยตนเองไปแล้วเมื่อเร็วๆ นี้ คุณสามารถคืนเงินได้อีกครั้งเมื่อช่วงเวลาคูลดาวน์สิ้นสุดลง';

  @override
  String get premiumRefundNothingTitle => 'ไม่มีรายการที่ขอคืนเงินได้';

  @override
  String get premiumRefundNothingMessage =>
      'เราไม่พบการซื้อล่าสุดที่สามารถขอคืนเงินได้ในบัญชีนี้';

  @override
  String get premiumRefundFailedTitle => 'ไม่สามารถคืนเงินการซื้อนี้ได้';

  @override
  String get premiumRefundFailedMessage =>
      'เกิดข้อผิดพลาดขณะดำเนินการคืนเงินของคุณ หากยังคงเกิดข้อผิดพลาด โปรดติดต่อฝ่ายสนับสนุน';

  @override
  String get premiumVerifyEmailTitle => 'ยืนยันอีเมลของคุณก่อน';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'คุณต้องยืนยันอีเมลก่อนจึงจะสามารถซื้อ $productName ได้';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'ไม่สามารถชำระเงินได้';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'บัญชีนี้ถูกบล็อกไม่ให้ชำระเงิน โปรดติดต่อ $supportEmail หากคุณต้องการความช่วยเหลือ';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'การชำระเงินถูกบล็อกสำหรับบัญชีนี้';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'เชื่อมต่อกับ $domain ไม่ได้ ตรวจสอบการเชื่อมต่ออินเทอร์เน็ตแล้วลองอีกครั้ง';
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
