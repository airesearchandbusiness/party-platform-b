// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class FluxerLocalizationsTr extends FluxerLocalizations {
  FluxerLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get reconnectingTitle => 'Bir şeyler ters gitti!';

  @override
  String get chatJumpToPresent => 'Şimdiye atla';

  @override
  String get chatViewingOlderMessages => 'Eski mesajları görüntülüyorsunuz';

  @override
  String get chatNewMessagesBarJumpToFirstUnread => 'İlk okunmamış mesaja atla';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Okundu olarak işaretle';

  @override
  String get chatNewMessagesBarMarkRead => 'Okundu olarak işaretle';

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

    return '$compactTime itibarıyla $unreadCountString+ yeni mesaj';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount yeni mesaj',
      one: '$unreadCount yeni mesaj',
    );
    return '$compactTime itibarıyla $_temp0';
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

    return '$shortTime itibarıyla $unreadCountString+ yeni mesaj';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount yeni mesaj',
      one: '$unreadCount yeni mesaj',
    );
    return '$shortTime itibarıyla $_temp0';
  }

  @override
  String get reconnectingBody =>
      'Kurulumda bir sorun var.\nBirazdan düzelecek!';

  @override
  String get gatewayReconnectingToast => 'Yeniden bağlanılıyor…';

  @override
  String get gatewayReconnectTryAgain => 'Tekrar dene';

  @override
  String get gatewayConnectedToast => 'Bağlandı';

  @override
  String gatewayOfflineToast(String productName) {
    return 'You\'re offline. $productName reconnects when you\'re back online.';
  }

  @override
  String get sessionExpiredToast =>
      'Oturum süreniz doldu. Lütfen tekrar giriş yapın.';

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
    return 'Hesabınız $date tarihinde silinecek. Bu tarihten önce giriş yaparsanız silme işlemi iptal edilir.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Hesabınızın silinmesi planlandı. Silme tarihinden önce giriş yaparsanız silme işlemi iptal edilir.';

  @override
  String get accountDeletionImmediateNotice =>
      'Hesabınızı şimdi siliyoruz. Hesabınızda bir e-posta adresi varsa, işlem bittiğinde size e-posta göndereceğiz.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Hesabınızı şimdi siliyoruz.';

  @override
  String get accountDisabledNotice =>
      'Hesabınız devre dışı. Kullanmak istediğinizde tekrar giriş yapın.';

  @override
  String splashStartupFailed(String error) {
    return 'Başlatma başarısız: $error';
  }

  @override
  String get retry => 'Tekrar Dene';

  @override
  String get splashConnectionLost => 'Bağlantı kesildi';

  @override
  String get splashViewOnStatusPage => 'Durum sayfasında görüntüle';

  @override
  String get splashConnectionIssuesPrompt =>
      'Bağlantı sorunları mı yaşıyorsunuz?';

  @override
  String get splashStatusPageLink => 'Durum sayfası';

  @override
  String get splashReadIncident => 'Olayı oku';

  @override
  String get splashIncidentHistory => 'Olay geçmişi';

  @override
  String get nagbarLearnMore => 'Daha fazla bilgi edinin';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Bakım $localizedTime için planlanmıştır. Tahmini süre: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Bakım devam ediyor. Tahmini süre: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Bakım tamamlandı.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Merhaba $displayName, erişiminizi kaybetmemek için hesabınızı sahiplenin.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Merhaba $displayName, lütfen e-posta adresinizi doğrulayın.';
  }

  @override
  String get verificationResendEmail => 'E-postayı tekrar gönder';

  @override
  String get verificationEmailSent =>
      'Doğrulama e-postası gönderildi. Gelen kutunuzu kontrol edin.';

  @override
  String get verificationEmailRateLimited =>
      'Çok fazla doğrulama e-postası istediniz. Lütfen bir süre bekleyip tekrar deneyin.';

  @override
  String get nagbarOpenSettings => 'Ayarları aç';

  @override
  String get systemPermissionSettingsTitle => 'İzin etkinleştir';

  @override
  String get systemPermissionSettingsOpenSettings => 'Ayarları aç';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName mikrofonunuza erişemiyor. Bunu cihazınızın gizlilik ayarlarından etkinleştirebilirsiniz.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName kameranıza erişemiyor. Bunu cihazınızın gizlilik ayarlarından etkinleştirebilirsiniz.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName fotoğraf kütüphanenize erişemiyor. Bunu cihazınızın gizlilik ayarlarından etkinleştirebilirsiniz.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName bildirim gönderme iznine sahip değil. Bunu cihaz ayarlarından etkinleştirebilirsin.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Aboneliğiniz yenilenemedi ancak $productName ayrıcalıklarından $graceDate tarihine kadar yararlanmaya devam edeceksiniz. Şimdi harekete geçin, yoksa tüm ayrıcalıkları kaybedersiniz.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return '$productName aboneliğiniz yenilenemedi. $productName ayrıcalıklarınız $graceDate tarihine kadar devam eder.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Aboneliğiniz $productName için sona erdi. Ayrıcalıklarınızı korumak için şimdi yenileyin.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return '$productName aboneliğinizin süresi doldu.';
  }

  @override
  String get nagbarManageSubscription => 'Aboneliği yönet';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return '$productFullName\'e hoş geldiniz. $productName avantajlarınızı keşfedin ve aboneliğinizi yönetin.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return '$productName özelliklerini görüntüle';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Hediye envanterinde seni bekleyen yeni bir hediye kodun var.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Envanterinde $count yeni hediye kodu seni bekliyor.';
  }

  @override
  String get nagbarViewGiftInventory => 'Hediye envanterini görüntüle';

  @override
  String get nagbarVisionaryMfa =>
      'Visionary hesabınızı korumak için iki faktörlü kimlik doğrulamayı etkinleştirin.';

  @override
  String get nagbarEnableMfa => '2FA\'yı etkinleştir';

  @override
  String nagbarGuildMembershipCta(String communityName) {
    return 'Ekiple sohbet etmek ve güncel kalmak için $communityName topluluğuna katılın.';
  }

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String nagbarJoinCommunity(String communityName) {
    return '$communityName topluluğuna katıl';
  }

  @override
  String get nagbarPushNotification =>
      'Mesajları ve bahsetmeleri kaçırmamak için bildirimleri etkinleştirin.';

  @override
  String get nagbarEnableNotifications => 'Bildirimleri etkinleştir';

  @override
  String get email => 'E-posta';

  @override
  String get emailInvalid => 'Lütfen geçerli bir e-posta adresi girin.';

  @override
  String get password => 'Parola';

  @override
  String get forgotPassword => 'Parolanızı mı unuttunuz?';

  @override
  String get logIn => 'Giriş Yap';

  @override
  String get logInWithPasskey => 'Parolana ile giriş yap';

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
          'Giriş yaparak <terms>Hizmet Şartları</terms>\'nı ve <privacy>Gizlilik Politikası</privacy>\'nı kabul etmiş olursunuz.',
      'terms':
          'Giriş yaparak <terms>Hizmet Şartları</terms>\'nı kabul etmiş olursunuz.',
      'other':
          'Giriş yaparak <privacy>Gizlilik Politikası</privacy>\'nı kabul etmiş olursunuz.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return '$provider ile devam et';
  }

  @override
  String get organizationSsoProvider =>
      'Kuruluşunuzun tek oturum açma sağlayıcısıyla oturum açın.';

  @override
  String get failedToStartSso => 'SSO başlatılamadı';

  @override
  String get ssoCancelled => 'SSO oturumu iptal edildi';

  @override
  String preferSso(String provider) {
    return '$provider ile devam ederek SSO\'yu mu tercih ediyorsunuz?';
  }

  @override
  String get needAccountPrompt => 'Hesabınız yok mu? ';

  @override
  String get register => 'Kaydol';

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
  String get orDivider => 'VEYA';

  @override
  String get cancel => 'İptal';

  @override
  String get ipAuthCheckEmail => 'E-postanızı kontrol edin';

  @override
  String ipAuthDescription(String email) {
    return 'Bu oturum açmayı yetkilendirmek için bir bağlantı e-postası gönderdik. Lütfen gelen kutunuzu $email için açın.';
  }

  @override
  String get ipAuthConnectionLost => 'Bağlantı kesildi';

  @override
  String get ipAuthConnectionLostDescription =>
      'Yetkilendirme beklenirken bağlantıyı kaybettik. Lütfen tekrar deneyin.';

  @override
  String get ipAuthLinkExpired => 'Oturum açma bağlantısı süresi doldu';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Bu yetkilendirme bağlantısının süresi doldu. Lütfen tekrar giriş yapın.';

  @override
  String get ipAuthResendEmail => 'E-postayı tekrar gönder';

  @override
  String get ipAuthResent => 'Tekrar gönderildi';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}sn';
  }

  @override
  String get back => 'Geri';

  @override
  String get next => 'İleri';

  @override
  String get create => 'Oluştur';

  @override
  String get mfaTitle => 'İki faktörlü kimlik doğrulama';

  @override
  String get mfaChooseMethod => 'Bir doğrulama yöntemi seçin';

  @override
  String get mfaMethodTotp => 'Kimlik doğrulama Uygulaması';

  @override
  String get mfaMethodWebauthn => 'Güvenlik anahtarı/geçiş anahtarı';

  @override
  String get mfaTotpDescription =>
      'Kimlik doğrulama uygulamanızdan 6 haneli kodu veya yedek kodlarınızdan birini girin.';

  @override
  String get mfaCodeLabel => 'Kod';

  @override
  String get mfaTryAnotherMethod => 'Başka bir yöntemi dene';

  @override
  String get mfaPasskeyUnavailable =>
      'Bu kurulumun geçiş anahtarları bu uygulamada çalışmaz ve hesabınızda başka bir doğrulama yöntemi yok. Bunun yerine web\'de giriş yapın.';

  @override
  String get mfaUseSecurityKey =>
      'Bunun yerine güvenlik anahtarını/geçiş anahtarını dene';

  @override
  String get mfaUseBackupCode => 'Yedek kod kullan';

  @override
  String get mfaUseAuthenticatorCode =>
      'Kimlik doğrulama uygulamasından kod kullan';

  @override
  String get accountSelectorTitle => 'Bir hesap seçin';

  @override
  String get accountSelectorDescription =>
      'Devam etmek için bir hesap seçin veya farklı bir hesap ekleyin.';

  @override
  String get accountAdd => 'Hesap ekle';

  @override
  String get accountRemoveDescription =>
      'Bu işlem, bu hesap için kayıtlı oturumu kaldıracaktır.';

  @override
  String accountSignOutTitle(String identifier) {
    return '$identifier hesabından çıkış yapılsın mı?';
  }

  @override
  String get accountExpired => 'Süresi doldu';

  @override
  String accountSessionExpiredNotice(String name) {
    return '$name için oturumunuzun süresi doldu. Tekrar giriş yapın.';
  }

  @override
  String get accountManageTitle => 'Hesapları yönet';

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
  String get accountSwitchFailed => 'Hesaplar değiştirilemedi. Tekrar deneyin.';

  @override
  String get profileTabMenuSwitchAccounts => 'Hesap değiştir';

  @override
  String get statusChangeSheetTitle => 'Durum ayarla';

  @override
  String get statusOnlineStatusSection => 'Çevrimiçi durumu';

  @override
  String get statusOnline => 'Çevrimiçi';

  @override
  String get statusIdle => 'Boşta';

  @override
  String get statusDnd => 'Rahatsız etmeyin';

  @override
  String get statusInvisible => 'Görünmez';

  @override
  String get statusOffline => 'Çevrimdışı';

  @override
  String get statusUntilIChangeIt => 'Ben değiştirene kadar';

  @override
  String get statusDontClear => 'Hiç temizleme';

  @override
  String get statusFor10Seconds => '10 saniye boyunca';

  @override
  String get statusClearAfter10Seconds => '10 saniye';

  @override
  String get statusClearAfter15Minutes => '15 dakika';

  @override
  String get statusClearAfter30Minutes => '30 dakika';

  @override
  String get statusClearAfter1Hour => '1 saat';

  @override
  String get statusClearAfter3Hours => '3 saat';

  @override
  String get statusClearAfter4Hours => '4 saat';

  @override
  String get statusClearAfter8Hours => '8 saat';

  @override
  String get statusClearAfter24Hours => '24 saat';

  @override
  String get statusClearAfter3Days => '3 gün';

  @override
  String get statusDndDescription => 'Masaüstünde bildirim almazsınız';

  @override
  String get statusInvisibleDescription => 'Çevrimdışı görünürsünüz';

  @override
  String get customStatusSetTitle => 'Özel durum ayarla';

  @override
  String get customStatusCurrentHint => 'Özel durum';

  @override
  String get customStatusClear => 'Özel durumu temizle';

  @override
  String get customStatusPlaceholder => 'Neler oluyor?';

  @override
  String get customStatusChooseEmoji => 'Bir emoji seçin';

  @override
  String get customStatusClearAfter => 'Şu süreden sonra temizle';

  @override
  String get customStatusSave => 'Kaydet';

  @override
  String get accountActive => 'Aktif hesap';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get suspendedTemporaryTitle => 'Hesap Askıya Alındı';

  @override
  String get suspendedBannedTitle => 'Hesap kalıcı olarak askıya alındı';

  @override
  String get suspendedClosedTitle => 'Hesap kapatıldı';

  @override
  String get suspendedWhatHappened => 'Ne oldu';

  @override
  String get suspendedWhy => 'Neden';

  @override
  String get suspendedHowWeDecided => 'Nasıl karar verdik';

  @override
  String get suspendedHowToAppeal => 'Nasıl itiraz edebilirsin';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Ekibimizden not: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Karar kimliği: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Kural: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Bir hata yaptığımızı düşünüyorsanız $email adresine e-posta gönderin ve kullanıcı adınızı ekleyin.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Bir hata yaptığımızı düşünüyorsanız $deadline tarihine kadar $email adresine e-posta gönderin. Karar kimliğini ve kullanıcı adınızı ekleyin. İtirazlar ücretsizdir ve her birini bir kişi inceler.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Bir hata yaptığımızı düşünüyorsanız $deadline tarihine kadar $email adresine e-posta gönderin. Mümkünse hesabınızdaki e-posta adresinden yazın ve karar kimliğini ekleyin. İtirazlar ücretsizdir ve her birini bir kişi inceler.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Hesabınızın ve verilerinizin silinmesini istemek için hesabınızdaki adresten $email adresine e-posta gönderin.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Hesabınızın ve verilerinizin silinmesini istemek için $email adresine e-posta gönderin ve kullanıcı adınızı ekleyin.';
  }

  @override
  String get suspendedBackToLogin => 'Girişe Dön';

  @override
  String get forgotPasswordTitle => 'Parolanızı mı unuttunuz?';

  @override
  String get forgotPasswordDescription =>
      'E-posta adresinizi girin, parolanızı sıfırlamanız için size bir bağlantı göndereceğiz.';

  @override
  String get forgotPasswordSubmit => 'Sıfırlama bağlantısı gönder';

  @override
  String get forgotPasswordSentTitle => 'E-postanızı kontrol edin';

  @override
  String get forgotPasswordSentDescription =>
      'E-posta adresinize şifre sıfırlama talimatları gönderdik. Lütfen gelen kutunuzu kontrol edin ve şifrenizi sıfırlamak için bağlantıyı izleyin.';

  @override
  String get forgotPasswordBackToLogin => 'Girişe dön';

  @override
  String get resetPasswordTitle => 'Yeni parola belirle';

  @override
  String get resetPasswordDescription =>
      'Sıfırlama işlemini tamamlamak için aşağıdaki yeni şifrenizi girin.';

  @override
  String get resetPasswordNewPassword => 'Yeni parola';

  @override
  String get resetPasswordConfirm => 'Yeni parolayı onayla';

  @override
  String get resetPasswordSubmit => 'Parolayı sıfırla';

  @override
  String get resetPasswordMismatch => 'Şifreler eşleşmiyor.';

  @override
  String get recoverAccountTitle => 'Hesabını kurtar';

  @override
  String get recoverAccountDescription =>
      'Kurtarma anahtarınızı ve kurtarma kitinizdeki kurtarma anahtarını girin, ardından yeni bir şifre seçin.';

  @override
  String get recoverAccountNoKit =>
      'Kurtarma kiti yok mu? Parola sıfırlama bağlantısı için bu kurulumun yöneticisinden yardım isteyin.';

  @override
  String get recoveryKitTitle => 'Kurtarma kitiniz';

  @override
  String get recoveryKitCreatedDescription =>
      'Parolanızı unutursanız, bu kit hesabınıza geri dönmenin tek yoludur. Güvenli bir yerde, örneğin bir parola yöneticisinde veya basılı bir kopya olarak saklayın.';

  @override
  String get recoveryKitReplacedDescription =>
      'Eski kurtarma kitiniz artık çalışmıyor. Bu yeni kiti güvenli bir yere saklayın.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Şifreniz sıfırlandı. Eski kurtarma kitiniz artık çalışmıyor. Bu yeni kurtarma kitini güvenli bir yere saklayın.';

  @override
  String get recoveryKitWarning =>
      'Bu anahtara sahip herkes parolanızı sıfırlayabilir. Asla paylaşmayın.';

  @override
  String get recoveryKitKeyLabel => 'Kurtarma anahtarı';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName kurtarma kiti';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Bu sayfayı güvenli bir yerde saklayın. Parolanızı unutursanız, hesabınıza geri dönmek için kullanabilirsiniz. Bu kurtarma anahtarına sahip herkes parolanızı sıfırlayabilir, bu yüzden asla paylaşmayın.';

  @override
  String get recoveryKitInstanceLabel => 'Kurulum';

  @override
  String get recoveryKitCreatedAtLabel => 'Oluşturuldu';

  @override
  String get recoveryKitQrCaption =>
      'Ayrıntılarınızın doldurulduğu kurtarma sayfasını açmak için tara.';

  @override
  String get recoveryKitStepsTitle => 'Hesabınızı nasıl kurtarabilirsiniz';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return '$recoverUrl adresine gidin veya QR kodu tarayın.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Kullanıcı adınızı ve bu kurtarma anahtarını girin.';

  @override
  String get recoveryKitStepPassword =>
      'Yeni bir şifre seçin. Yeni bir kurtarma kiti alacaksınız ve bu mevcut kitiniz çalışmayı durduracak.';

  @override
  String get recoveryKitBackupCodesTitle => 'İki faktörlü yedek kodları';

  @override
  String get recoveryKitBackupCodesNote =>
      'Her kod, kimlik doğrulama uygulamanızın yerine tek seferlik kullanılabilir.';

  @override
  String get recoveryKitBackupCodesFailed => 'Yedek kodlarınız yüklenemedi.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'İki faktörlü kimlik doğrulama yedek kodlarımı kaydedilen görsele ekle';

  @override
  String get recoveryKitCopy => 'Kopyala';

  @override
  String get recoveryKitCopied => 'Kurtarma anahtarı kopyalandı';

  @override
  String get recoveryKitSaveImage => 'Görseli kaydet';

  @override
  String get recoveryKitSaved => 'Kurtarma kiti kaydedildi';

  @override
  String get recoveryKitSavedToPhotos =>
      'Kurtarma kiti Fotoğraflar\'a kaydedildi';

  @override
  String get recoveryKitSaveFailed =>
      'Kurtarma kiti kaydedilemedi. Tekrar dene veya bunun yerine anahtarı kopyala.';

  @override
  String get recoveryKitAcknowledge =>
      'Kurtarma kitimi güvenli bir yere sakladım';

  @override
  String get recoveryKitCreateFailed =>
      'Kurtarma kitiniz oluşturulamadı. Daha sonra hesap ayarlarınızdan bir tane oluşturabilirsiniz.';

  @override
  String get recoveryKitSectionTitle => 'Kurtarma kiti';

  @override
  String get recoveryKitSectionDescription =>
      'Unutursanız parolanızı sıfırlamanızı sağlar.';

  @override
  String get recoveryKitNone => 'Henüz bir kurtarma kitiniz yok';

  @override
  String recoveryKitCreatedRelative(String time) {
    return '$time tarihinde oluşturuldu';
  }

  @override
  String get recoveryKitCreate => 'Kurtarma kiti oluştur';

  @override
  String get recoveryKitCreateNew => 'Yeni bir kit oluştur';

  @override
  String get recoveryKitReplaceTitle => 'Yeni bir kurtarma kiti oluştursun mu?';

  @override
  String get recoveryKitReplaceDescription =>
      'Yeni kit oluşturulduğunda mevcut kit\'iniz çalışmayı durduracaktır.';

  @override
  String get recoveryKitReminderTitle => 'Kurtarma kiti kaydet';

  @override
  String get recoveryKitReminderBody =>
      'Hesabınızda e-posta adresi yok. Parolanızı unutursanız, kurtarma kiti tek geri dönüş yolunuzdur. Bir dakika sürer.';

  @override
  String get registerUsernameSignInHint =>
      'Bu kullanıcı adıyla oturum açarsınız. Hatırlayacağınız bir tane seçin.';

  @override
  String get registerUsernameTaken => 'Bu kullanıcı adı zaten alınmış';

  @override
  String get registerUsernameAvailable => 'Bu kullanıcı adı kullanılabilir';

  @override
  String get claimAccountUsernameDescription =>
      'Kullanıcı adı ve şifre seçerek hesabınızı talep edin. Bunlarla oturum açacaksınız, bu yüzden hatırlayacağınız bir şeyler seçin.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Hesabınız henüz alınmamış. Kullanıcı adı ve şifre olmadan başka cihazlardan giriş yapamazsınız ve hesabınıza erişimi kaybedebilirsiniz. Hesabınızı güvence altına almak için şimdi alın.';

  @override
  String get registerTitle => 'Hesap oluştur';

  @override
  String get registerDisplayName => 'Görünen ad (isteğe bağlı)';

  @override
  String get registerDisplayNameHint => 'Size nasıl hitap edelim?';

  @override
  String get registerUsername => 'Kullanıcı adı (isteğe bağlı)';

  @override
  String get registerUsernameHint =>
      'Rastgele bir kullanıcı adı için boş bırakın';

  @override
  String get registerUsernameTagHint =>
      'Benzersizliği sağlamak için otomatik olarak 4 haneli bir etiket eklenecektir';

  @override
  String get registerDateOfBirth => 'Doğum tarihi';

  @override
  String get registerDateOfBirthDone => 'Bitti';

  @override
  String get registerDateOfBirthNotSet => 'Ayarlanmadı';

  @override
  String get registerMonth => 'Ay';

  @override
  String get registerDay => 'Gün';

  @override
  String get registerYear => 'Yıl';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Hizmet Şartları</terms>\'nı ve <privacy>Gizlilik Politikası</privacy>\'nı kabul ediyorum',
      'terms': '<terms>Hizmet Şartları</terms>\'nı kabul ediyorum',
      'other': '<privacy>Gizlilik Politikası</privacy>\'nı kabul ediyorum',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Bu kurulumun uygunsuz içeriğe ve kötü niyetli kullanıcılara hiç tolerans göstermediğini ve yöneticilerinin bu kuralları ihlal eden içerikleri ve hesapları kaldırabileceğini kabul ediyorum.';

  @override
  String get registerConfirmPassword => 'Parolayı onayla';

  @override
  String get registerSubmit => 'Hesap oluştur';

  @override
  String get registerHaveAccount => 'Zaten bir hesabınız var mı? ';

  @override
  String get registerPendingApproval =>
      'Hesap isteğiniz onay bekliyor. Bir yönetici onayladıktan sonra oturum açabilirsiniz.';

  @override
  String get registerClosed =>
      'Kayıt şu anda kapalı. Hesap oluşturmak için bir yöneticiden aldığınız kayıt bağlantısını kullanın.';

  @override
  String get passkeyNoCredentials =>
      'Bu uygulama için kayıtlı parola anahtarı bulunamadı. Bunun yerine e-posta ve şifre ile giriş yapın.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Bu cihazda bu hesap için bir geçiş anahtarı yok. Anahtarı kaydettiğiniz cihazı veya parola yöneticisini kullanın.';

  @override
  String get passkeyDeviceNotSupported =>
      'Parola anahtarları bu cihazda desteklenmiyor.';

  @override
  String get passkeyDomainNotAssociated =>
      'Bu uygulama için parola anahtarları yapılandırılmamış. Bunun yerine e-posta ve şifre ile giriş yapın.';

  @override
  String get passkeyTimeout =>
      'Parola anahtarı kimlik doğrulaması zaman aşımına uğradı. Lütfen tekrar deneyin.';

  @override
  String get passkeyFailed =>
      'Parola anahtarı kimlik doğrulaması başarısız oldu. Lütfen tekrar deneyin.';

  @override
  String get errorUnableToCreateAccount =>
      'Hesap oluşturulamadı. Lütfen tekrar deneyin.';

  @override
  String get errorUnableToSignIn =>
      'Şu anda giriş yapılamıyor. Lütfen tekrar deneyin.';

  @override
  String get errorServiceUnavailable =>
      'Bu kurulum geçici olarak kullanılamıyor. Bir süre sonra tekrar deneyin.';

  @override
  String get errorInvalidEmailOrPassword => 'Geçersiz e-posta veya parola.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Geçersiz kullanıcı adı veya şifre.';

  @override
  String get errorUnableToSendResetLink =>
      'Sıfırlama bağlantısı gönderilemedi. Lütfen tekrar deneyin.';

  @override
  String get errorUnableToResetPassword =>
      'Parola sıfırlanamadı. Lütfen tekrar deneyin.';

  @override
  String get embedInviteJoin => 'Topluluğa katıl';

  @override
  String get embedInviteGoTo => 'Topluluğa git';

  @override
  String embedInviteOnline(String count) {
    return '$count Çevrimiçi';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    return '$formattedCount Üye';
  }

  @override
  String get embedInviteUnknownTitle => 'Bilinmeyen davet';

  @override
  String get embedInviteUnknownSubtitle => 'Yeni bir davet istemeyi deneyin.';

  @override
  String get embedInviteHiddenTitle => 'Invite hidden';

  @override
  String get embedInviteHiddenSubtitle => 'Streamer mode hides invites.';

  @override
  String get inviteLinkHidden => 'Invite link hidden';

  @override
  String get embedInviteUnavailable => 'Davet kullanılamıyor';

  @override
  String get embedInviteJoinGroup => 'Gruba katıl';

  @override
  String get embedInviteAlreadyJoined => 'Zaten katıldınız';

  @override
  String get embedInviteDisabled => 'Davetler devre dışı bırakıldı';

  @override
  String get embedInvitePaused => 'Bu topluluk için davetler duraklatıldı.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName olası bir baskın tespit ettiğinden, yeni kullanıcılar şu anda katılamaz.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Bu topluluk davetleri duraklattı. Daha sonra tekrar deneyebilirsiniz.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName, bu toplulukta olası bir baskın algıladı. Davetler duraklatıldı, bu nedenle yeni kullanıcılar şu anda katılamaz.';
  }

  @override
  String get inviteAcceptTitle => 'Katılmaya davet edildiniz';

  @override
  String get inviteAcceptJoinButton => 'Topluluğa katıl';

  @override
  String get inviteAcceptGoToButton => 'Topluluğa git';

  @override
  String get inviteAcceptInvitesPaused => 'Davetler duraklatıldı';

  @override
  String get inviteAcceptNotFoundTitle => 'Davetiye Geçersiz';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Bu davetiye süresi dolmuş veya geçersiz olabilir.';

  @override
  String get invalidDeepLinkTitle => 'Bağlantı açılamadı';

  @override
  String get invalidDeepLinkDescription =>
      'Bu bağlantı bozuk olabilir, yalnızca web\'de kullanılabilir veya erişiminiz olmayabilir. Bağlantıyı kontrol edin ve tekrar deneyin.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Ana sayfaya git';

  @override
  String get inviteAcceptJoinGroupButton => 'Gruba katıl';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return '$inviterName tarafından bir grup DM\'sine katılmaya davet edildiniz';
  }

  @override
  String get inviteAcceptSomeone => 'biri';

  @override
  String get mentionUnknownChannel => 'bilinmeyen-kanal';

  @override
  String get channelAccessDeniedTitle => 'Kanala erişim reddedildi';

  @override
  String get channelAccessDeniedDescription =>
      'Bu mesajın gönderildiği kanala erişiminiz yok.';

  @override
  String get messageJumpLinkNoAccess => 'Erişim yok';

  @override
  String get okay => 'Tamam';

  @override
  String get embedThemeTitle => 'Paylaşılan tema';

  @override
  String get embedThemeWebOnly =>
      'Temaları yalnızca web veya masaüstünde içe aktarabilirsin.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Vizyoner (ömür boyu $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$productName için $count gün',
      one: '$productName için $count gün',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hafta $productName',
      one: '$count hafta $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay $productName',
      one: '$count ay $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıl $productName',
      one: '$count yıl $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Kimden: $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Hediyenizi almak için tıklayın!';

  @override
  String get embedGiftAlreadyRedeemed => 'Zaten kullanıldı';

  @override
  String get embedGiftClaimAccountHelp =>
      'Bu hediyeyi kullanmak için hesabınızı sahiplenin.';

  @override
  String get embedGiftClaim => 'Hediyeyi al';

  @override
  String get embedGiftClaimAccount => 'Kullanmak için hesabı sahiplen';

  @override
  String get embedGiftUnknownTitle => 'Bilinmeyen hediye';

  @override
  String get embedGiftUnknownSubtitle =>
      'Bu hediye kodu geçersiz veya zaten alınmış.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return '$productName aboneliğini etkinleştirmek için hediyeni talep et!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Bu hediye zaten alınmış.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Bu hediye iOS uygulamasında talep edilemez. Masaüstü uygulamasında talep edebilirsiniz.';

  @override
  String get giftAcceptMaybeLater => 'Belki daha sonra';

  @override
  String get giftRedeemedToast => 'Hediye kullanıldı!';

  @override
  String get giftRedeemInvalidTitle => 'Geçersiz hediye kodu';

  @override
  String get giftRedeemInvalidMessage =>
      'Bu kod geçersiz veya zaten kullanılmış.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Hediye zaten kullanıldı';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Bu kod zaten kullanılmış.';

  @override
  String get giftRedeemNotFoundTitle => 'Hediye bulunamadı';

  @override
  String get giftRedeemNotFoundMessage => 'Bu kod mevcut değil.';

  @override
  String get giftRedeemFailedTitle => 'Hediye kullanılamadı';

  @override
  String get giftRedeemFailedMessage =>
      'Bu hediye kullanılamadı. Tekrar deneyin.';

  @override
  String get giftVisionaryCannotRedeemTitle => 'Bu hediyeyi kullanamazsın';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Visionary hesapları Plutonium hediyelerini kullanamaz. Bunun yerine bağlantıyı kopyalayıp bir arkadaşınızla paylaşın.';

  @override
  String get giftCopyLink => 'Hediye bağlantısını kopyala';

  @override
  String get privacySettings => 'Gizlilik ayarları';

  @override
  String get privacyDirectMessages => 'Doğrudan mesajlar';

  @override
  String get privacyDirectMessagesDescription =>
      'Bu topluluktaki diğer üyelerden doğrudan mesajlara izin ver';

  @override
  String get privacyBotDirectMessages => 'Bot doğrudan mesajları';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Bu topluluktaki botların size doğrudan mesaj göndermesine izin ver';

  @override
  String get privacyMutualDmsDisabled =>
      'Topluluk yöneticileri, bu toplulukta yalnızca karşılıklı üyelerden doğrudan mesaj alma özelliğini devre dışı bıraktı.';

  @override
  String get communityDebug => 'Topluluk hata ayıklaması';

  @override
  String get copiedToClipboard => 'Panoya kopyalandı';

  @override
  String get notificationSettings => 'Bildirim ayarları';

  @override
  String notificationMuteGuild(String guildName) {
    return '$guildName topluluğunu sessize al';
  }

  @override
  String get notificationMuteDescription =>
      'Bir topluluğu susturmak, siz etiketlenmediğiniz sürece okunmamış göstergelerin ve bildirimlerin görünmesini engeller';

  @override
  String get notificationCommunitySettings => 'Topluluk bildirim ayarları';

  @override
  String get notificationAllMessages => 'Tüm mesajlar';

  @override
  String get notificationOnlyMentions => 'Yalnızca bahsetmeler';

  @override
  String get notificationNothing => 'Hiçbiri';

  @override
  String get notificationSuppressEveryone =>
      '@everyone ve @here etiketlerini bastır';

  @override
  String get notificationSuppressRoles => 'Tüm Rol @bahsetmelerini Engelle';

  @override
  String get notificationMobilePush => 'Mobil anlık bildirimler';

  @override
  String get notificationOverrides => 'Bildirim geçersiz kılmaları';

  @override
  String get notificationSelectChannel => 'Bir kanal veya kategori seçin';

  @override
  String get notificationOnlyAtMentions => 'Yalnızca @bahsetmeler';

  @override
  String get notificationMuteChannel => 'Kanalı sessize al';

  @override
  String get notificationUnmuteChannel => 'Kanalı sessizden çıkar';

  @override
  String get notificationUseCategoryDefault => 'Kategori varsayılanını kullan';

  @override
  String get notificationUseCommunityDefault => 'Topluluk Varsayılanını Kullan';

  @override
  String get notificationNoCategory => 'Kategori yok';

  @override
  String get dmMarkAsRead => 'Okundu olarak işaretle';

  @override
  String get dmMuteConversation => 'DM\'i sessize al';

  @override
  String get dmUnmuteConversation => 'DM\'i sessizden çıkar';

  @override
  String get dmPinDm => 'DM\'i sabitle';

  @override
  String get dmUnpinDm => 'DM\'in sabitlemesini kaldır';

  @override
  String get dmAlwaysShowInSidebar => 'Her Zaman Kenar Çubuğunda Göster';

  @override
  String get dmRemoveFromAlwaysShown => 'Her Zaman Gösterilenden Kaldır';

  @override
  String get dmCloseDm => 'DM\'i kapat';

  @override
  String get dmCloseDmConfirmTitle => 'DM\'i kapat';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return '$username ile DM\'nizi kapatmak istediğinizden emin misiniz? Daha sonra her zaman yeniden açabilirsiniz.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Bu sohbetteki mesajlarınızı silmek istiyor musunuz?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Bu işlem, bu sohbette gönderdiğiniz tüm mesajları kalıcı olarak siler. Bu işlem geri alınamaz.';

  @override
  String get dmCopyChannelId => 'Kanal kimliğini kopyala';

  @override
  String get dmChannelIdCopied => 'Kanal kimliği kopyalandı';

  @override
  String get dmCopyUserId => 'Kullanıcı kimliğini kopyala';

  @override
  String get dmUserIdCopied => 'Kullanıcı kimliği kopyalandı';

  @override
  String get dmViewProfile => 'Profili görüntüle';

  @override
  String get dmVoiceCall => 'Sesli arama başlat';

  @override
  String get incomingVoiceCallTitle => 'Gelen sesli arama';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Kabul Et';

  @override
  String get incomingVoiceCallDecline => 'Reddet';

  @override
  String get incomingVoiceCallLabel => 'Gelen arama';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Yok say';

  @override
  String get directVoiceCallNotEligible =>
      'Bu arama şu anda başlatılamıyor. Bir süre sonra tekrar deneyin.';

  @override
  String get voiceJoinCallFailed =>
      'Bu aramaya bağlanamadık. Bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Bu aramaya katılamadık. Bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Bu arama sunucuda güncellenemedi. Bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get dmAddNote => 'Not ekle';

  @override
  String get dmEditGroup => 'Grubu düzenle';

  @override
  String get dmInviteToCommunity => 'Topluluğa davet et';

  @override
  String get dmBlock => 'Engelle';

  @override
  String get dmLeaveGroup => 'Gruptan ayrıl';

  @override
  String dmInviteSentFor(String communityName) {
    return '$communityName için davet gönderildi';
  }

  @override
  String get dmInviteSendFailed => 'Davet gönderilemedi. Tekrar deneyin.';

  @override
  String dmGroupMemberCount(int count) {
    return '$count Üye';
  }

  @override
  String get dmMuteFor15Min => '15 dakika boyunca';

  @override
  String get dmMuteFor30Min => '30 dakika boyunca';

  @override
  String get dmMuteFor1Hour => '1 saat boyunca';

  @override
  String get dmMuteFor3Hours => '3 saat boyunca';

  @override
  String get dmMuteFor4Hours => '4 saat boyunca';

  @override
  String get dmMuteFor8Hours => '8 saat boyunca';

  @override
  String get dmMuteFor24Hours => '24 saat boyunca';

  @override
  String get dmMuteFor3Days => '3 gün boyunca';

  @override
  String get dmMuteForever => 'Ben tekrar açana kadar';

  @override
  String get dmPinGroupDm => 'Grup DM\'ini sabitle';

  @override
  String get dmUnpinGroupDm => 'Grup DM\'inin sabitlemesini kaldır';

  @override
  String get dmUnnamedGroup => 'Adsız grup';

  @override
  String dmOwnersGroup(String resolvedName) {
    return '$resolvedName grubu';
  }

  @override
  String get dmFavoriteDm => 'DM\'i favorilere ekle';

  @override
  String get dmUnfavoriteDm => 'DM\'i favorilerden kaldır';

  @override
  String get dmFavoriteGroupDm => 'Grup DM\'ini favorilere ekle';

  @override
  String get dmUnfavoriteGroupDm => 'Grup DM\'ini favorilerden kaldır';

  @override
  String get dmChangeFriendNickname => 'Arkadaş takma adını değiştir';

  @override
  String get dmRemoveFriend => 'Arkadaşlıktan çıkar';

  @override
  String get dmAddFriend => 'Arkadaş ekle';

  @override
  String get dmAcceptFriendRequest => 'Arkadaşlık isteğini kabul et';

  @override
  String get dmIgnoreFriendRequest => 'Arkadaşlık isteğini yok say';

  @override
  String get dmFriendRequestSent => 'Arkadaşlık isteği gönderildi';

  @override
  String get dmUnblock => 'Engeli kaldır';

  @override
  String get dmDebugUser => 'Kullanıcıda hata ayıkla';

  @override
  String get dmDebugChannel => 'Kanalda hata ayıkla';

  @override
  String get dmDebugCategory => 'Ayıklama Kategorisi';

  @override
  String get dmPinned => 'DM sabitlendi';

  @override
  String get dmUnpinned => 'DM\'in sabitlemesi kaldırıldı';

  @override
  String get dmMuted => 'Sessize Alınmış DM';

  @override
  String get dmUnmuted => 'Sessizliği Kaldırılmış DM';

  @override
  String get dmRemoveFriendConfirmTitle => 'Arkadaşlıktan çıkar';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return '$username adlı arkadaşını kaldırmak istediğinden emin misin?';
  }

  @override
  String get dmBlockConfirmTitle => 'Kullanıcıyı engelle';

  @override
  String dmBlockConfirmDescription(String username) {
    return '$username adlı kullanıcıyı engellemek istediğinden emin misin? Sana mesaj gönderemeyecek veya arkadaşlık isteği yollayamayacak.';
  }

  @override
  String get dmFriendRequestSentToast => 'Arkadaşlık isteği gönderildi';

  @override
  String get dmAddFriends => 'Arkadaş ekle';

  @override
  String get addFriendSheetTitle => 'Arkadaş ekle';

  @override
  String get addFriendUsernameLabel => 'Arkadaşınızın kullanıcı adı';

  @override
  String get addFriendSendRequest => 'İstek gönder';

  @override
  String get addFriendNoUserFound =>
      'Bu kullanıcı adıyla bir kullanıcı bulunamadı.';

  @override
  String get addFriendInvalidUsername =>
      'Geçerli bir kullanıcı adı girin (KullanıcıAdı#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Arkadaşlık isteği gönderildi';

  @override
  String get addFriendClaimTitle => 'Hesabınızı sahiplenin';

  @override
  String get addFriendClaimDescription =>
      'Arkadaşlık isteği göndermek için hesabınızı sahiplenin.';

  @override
  String get addFriendVerifyTitle => 'E-postanızı doğrulayın';

  @override
  String get addFriendVerifyDescription =>
      'Arkadaşlık isteği göndermeden önce e-posta adresinizi doğrulamanız gerekiyor.';

  @override
  String get addFriendVerifyEmail => 'E-postayı doğrula';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Gelen arkadaşlık istekleri ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Giden arkadaşlık istekleri ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Gelen arkadaşlık isteği';

  @override
  String get addFriendOutgoingStatus => 'Arkadaşlık isteği gönderildi';

  @override
  String get addFriendViewProfile => 'Profili görüntüle';

  @override
  String get addFriendAccept => 'Kabul Et';

  @override
  String get addFriendIgnore => 'Yok say';

  @override
  String get addFriendAcceptTitle => 'Arkadaşlık isteğini kabul et';

  @override
  String get addFriendIgnoreTitle => 'Arkadaşlık isteğini yok say';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return '$userName adlı kişiden gelen arkadaşlık isteği kabul edilsin mi?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return '$displayName adlı kişiden gelen arkadaşlık isteği yok sayılsın mı?';
  }

  @override
  String get addFriendCancelRequest => 'İsteği iptal et';

  @override
  String get addFriendCancelRequestFailed =>
      'Arkadaşlık isteği iptal edilemedi. Tekrar deneyin.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Şu anda arkadaşlık isteği kabul etmiyor.';

  @override
  String get addFriendUnblockFirst =>
      'Arkadaşlık isteği göndermek için önce engeli kaldırın.';

  @override
  String get addFriendCannotSendToSelf =>
      'Kendinize arkadaşlık isteği gönderemezsiniz.';

  @override
  String get addFriendAlreadyFriends => 'Bu kullanıcıyla zaten arkadaşsınız.';

  @override
  String get addFriendClaimToSend =>
      'Arkadaşlık isteği göndermek için kaydınızı tamamlayın.';

  @override
  String get addFriendVerifyToSend =>
      'Arkadaşlık isteği göndermeden önce e-postanızı doğrulayın.';

  @override
  String get addFriendFriendsListFull =>
      'Arkadaş listeniz veya karşı tarafın arkadaş listesi dolu. Birini çıkarıp tekrar deneyin.';

  @override
  String get addFriendSendFailedTitle => 'Arkadaşlık isteği gönderilemedi';

  @override
  String get addFriendSendFailedMessage =>
      'Arkadaşlık isteği gönderilemedi. Tekrar deneyin.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Sistem';

  @override
  String get userTagOp => 'Yazar';

  @override
  String get emojiSearchPlaceholder => 'Hayallerindeki emojiyi bul';

  @override
  String get emojiSearchEmpty => 'Aradığınız emojiler bulunamadı';

  @override
  String get emojiAutocompleteDefaultLabel => 'Varsayılan emoji';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Bu, $productName uygulamasında varsayılan bir emojidir.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Bu emoji bu topluluktan. Her yerde kullanabilirsin.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Bu, bir topluluktan özel bir emojidir.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Bu, bir topluluktan özel bir emojidir. Bu emojiyi kullanmak için yazardan davetiye isteyin.';

  @override
  String get emojiInfoFromHeader => 'Bu emoji şuradan';

  @override
  String get emojiInfoDiscoverableCommunity => 'Keşfet\'te listeleniyor';

  @override
  String get emojiInfoPrivateCommunity => 'Özel topluluk';

  @override
  String get emojiInfoVerifiedCommunity => 'Onaylı topluluk';

  @override
  String get emojiInfoAddToFavorites => 'Favorilere ekle';

  @override
  String get emojiInfoRemoveFromFavorites => 'Favorilerden kaldır';

  @override
  String get emojiFrequentlyUsed => 'Sık kullanılanlar';

  @override
  String get emojiTabGifs => 'GIF\'ler';

  @override
  String get emojiTabMedia => 'Medya';

  @override
  String get emojiTabStickers => 'Çıkartmalar';

  @override
  String get emojiTabEmojis => 'Emojiler';

  @override
  String get gifPickerSearch => 'GIF ara';

  @override
  String get gifPickerSearchKlipy => 'Klipy\'de ara';

  @override
  String get gifPickerSearchTenor => 'Tenor\'da ara';

  @override
  String get gifPickerFavorites => 'Favoriler';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Henüz favori GIF yok';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Bir GIF\'i sabitleyerek burada görmesini sağla.';

  @override
  String get gifPickerTrending => 'Popüler GIF\'ler';

  @override
  String get gifPickerNoResultsTitle => 'Arama sonucu bulunamadı';

  @override
  String get gifPickerNoResultsDescription => 'Başka bir arama terimi deneyin';

  @override
  String get gifPickerLoadFailedTitle => 'GIF\'ler Yüklenemedi';

  @override
  String get gifPickerLoadFailedBody =>
      'Bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get emojiCategoryPeople => 'Kişiler';

  @override
  String get emojiCategoryNature => 'Doğa';

  @override
  String get emojiCategoryFood => 'Yiyecek ve içecek';

  @override
  String get emojiCategoryActivity => 'Etkinlikler';

  @override
  String get emojiCategoryTravel => 'Seyahat ve yerler';

  @override
  String get emojiCategoryObjects => 'Nesneler';

  @override
  String get emojiCategorySymbols => 'Semboller';

  @override
  String get emojiCategoryFlags => 'Bayraklar';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Plutonium ile $communityCount adet topluluktan $emojiCount adet kilidini açın.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Bunu bir daha gösterme';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count özel emoji',
      one: '$count özel emoji',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count topluluk',
      one: '$count topluluk',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Mükemmel çıkartmayı bul';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle =>
      'Kullanılabilir çıkartma yok';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Çıkartmaları burada kullanmak için çıkartması olan bir topluluğa katılın.';

  @override
  String get stickerPickerEmptyHereTitle => 'Kullanılabilir çıkartma yok';

  @override
  String get stickerPickerEmptyHereBody =>
      'Bu sohbette kullanılabilir çıkartma yok.';

  @override
  String get stickerPickerNoResultsTitle => 'Çıkartma bulunamadı';

  @override
  String get stickerPickerNoResultsBody => 'Farklı bir arama terimi deneyin.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Plutonium ile $communityCount içinden $stickerCount kullanın.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çıkartma',
      one: '$count çıkartma',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Harici bağlantı uyarısı';

  @override
  String externalLinkWarningLeaving(String productName) {
    return '$productName uygulamasından ayrılmak üzeresiniz';
  }

  @override
  String get externalLinkWarningDescription =>
      'Harici bağlantılar tehlikeli olabilir. Lütfen dikkatli olun.';

  @override
  String get externalLinkWarningDestinationUrl => 'Hedef URL:';

  @override
  String get externalLinksSectionTitle => 'Harici Bağlantılar';

  @override
  String get externalLinksSectionDescription =>
      'Harici bağlantı uyarılarının nasıl ele alınacağını yapılandırın.';

  @override
  String get externalLinkWarningTrustPrefix => 'Her zaman güven ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — bu uyarıyı bir dahaki sefere atla';

  @override
  String get externalLinkVisitSite => 'Siteyi ziyaret et';

  @override
  String get externalLinkTrustAllLabel => 'Tüm harici bağlantılara güven';

  @override
  String get externalLinkStripTrackingLabel =>
      'URL\'lerden izleme parametrelerini kaldır';

  @override
  String get externalLinkStripTrackingDescription =>
      'Gönderdiğiniz mesajlardaki URL\'lerden izleme parametrelerini (utm_source, fbclid, gclid gibi) otomatik olarak kaldırın. Bağlantıyı başkalarına ulaşmadan önce temizler.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Tüm harici bağlantılara güvenilsin mi?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Bu işlem, tüm harici bağlantılara güvenecek ve her alan adı için uyarıyı atlayacaktır. Mevcut güvenilir alan adlarınız değiştirilecektir. Bu daha az güvenlidir.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Tümüne güven';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Tüm bağlantılara artık güvenilmesin mi?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Harici bağlantı uyarıları tekrar gösterilecek. Güvenilen alan adlarını tek tek eklemeniz gerekecek.';

  @override
  String get externalLinkStopTrustingAllAction => 'Tümüne güvenmeyi kapat';

  @override
  String get externalLinkTrustedAllDescription =>
      'Tüm harici bağlantılar güvenilir kabul edilir. Uyarı gösterilmez.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return '$count güvenilen alan adınız var. Harici bağlantıları ziyaret ederken kutuyu işaretleyerek daha fazlasını ekleyin.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Etkinleştirildiğinde, harici bağlantı uyarısı gösterilmeyecektir. Bu daha az güvenlidir.';

  @override
  String get imageFileTooLarge =>
      'Görüntü dosyası çok büyük. Lütfen 10 MB\'tan küçük bir dosya seçin.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Animasyonlu avatarlar Plutonium gerektirir';

  @override
  String get animatedBannersRequirePlutonium =>
      'Animasyonlu bannerlar Plutonium gerektirir';

  @override
  String get animatedAvifNotSupported => 'Animasyonlu AVIF Desteklenmiyor';

  @override
  String get animatedAvifNotSupportedBody =>
      'Animasyonlu AVIF dosyalarını kırpma ve döndürme henüz desteklenmiyor. Devam ederseniz, orijinal biçiminde yüklenecektir.';

  @override
  String get uploadAsIs => 'Olduğu Gibi Yükle';

  @override
  String get croppingAnimatedNotSupported =>
      'Animasyonlu görüntüleri kırpma henüz desteklenmiyor. Orijinal yükleme kullanılacaktır.';

  @override
  String get cropAvatar => 'Avatarı kırp';

  @override
  String get cropBanner => 'Banner\'ı kırp';

  @override
  String get skip => 'Atla';

  @override
  String get crop => 'Kırp';

  @override
  String get cropTouchHint =>
      'Yakınlaştırmak için iki parmakla sıkıştırın, konumlandırmak için sürükleyin';

  @override
  String get cropMouseHint =>
      'Boyutlandırmak için köşeleri, taşımak için içini sürükleyin';

  @override
  String get changeYourFluxerTag => 'Kullanıcı adınızı değiştirin';

  @override
  String get fluxerTagDescriptionBase =>
      'Kullanıcı adları yalnızca harf (a-z, A-Z), rakam (0-9) ve alt çizgi içerebilir. Kullanıcı adlarında büyük/küçük harf duyarlılığı yoktur.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Kullanıcı adları yalnızca harfleri (a-z, A-Z), sayıları (0-9) ve alt çizgileri içerebilir. Kullanıcı adları büyük/küçük harfe duyarlı değildir. #0000 ile #9999 arasında istediğiniz 4 haneli bir etiket seçebilirsiniz.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Kullanıcı adları yalnızca harfleri (a-z, A-Z), sayıları (0-9) ve alt çizgileri içerebilir. Kullanıcı adları büyük/küçük harfe duyarlı değildir. #0001 ile #9999 arasında istediğiniz 4 haneli bir etiket seçebilirsiniz.';

  @override
  String validationLengthRange(int min, int max) {
    return '$min ile $max karakter arasında';
  }

  @override
  String get validationAllowedChars =>
      'Yalnızca harfler (a-z, A-Z), rakamlar (0-9) ve alt çizgi (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Kullanıcı adı zaten alınmış';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Kullanıcı Adı $username#$discriminator zaten alınmış. Devam etmek, ayırt edicinizi otomatik olarak yeniden oluşturacaktır.';
  }

  @override
  String get customTagIsTemporary => 'Özel Etiket Geçicidir';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Özel 4 haneli etiketiniz yalnızca Plutonium aboneliğiniz aktifken kullanılabilir. Aboneliğiniz $date tarihinde sona erdiğinde, 3 günlük bir ek süreden sonra etiketiniz rastgele atanmış bir sayıya geri dönecektir.';
  }

  @override
  String get customTagTemporaryBody =>
      'Özel 4 haneli etiketiniz yalnızca Plutonium aboneliğiniz aktifken kullanılabilir. Aboneliğiniz sona erdiğinde, 3 günlük bir ek süreden sonra etiketiniz rastgele atanmış bir sayıya geri dönecektir.';

  @override
  String get iUnderstandContinue => 'Anladım, Devam Et';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Bu Kullanıcı Adı\'i kaydederseniz, Plutonium aboneliğiniz sona erdiğinde özel 4 haneli etiketiniz rastgele bir sayıya geri dönecektir. Aboneliğiniz yenilenmezse, etiketin değişmesinden önce 3 günlük bir ek süreniz olacaktır.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Özel 4 haneli etiketiniz (#$discriminator) Plutonium aboneliğiniz aktifken aktiftir. Aboneliğiniz sona ererse veya 3 günlük bir ek süreden sonra yenilenmezse, etiketiniz rastgele bir sayıya geri dönecektir.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      '4 haneli etiketini özelleştir veya kullanıcı adını değiştirirken onu koru';

  @override
  String get fluxerTagUpdated => 'Kullanıcı adı güncellendi';

  @override
  String get fluxerTagUpdateFailed =>
      'Kullanıcı Adı güncellenemedi. Lütfen tekrar deneyin.';

  @override
  String get continueAction => 'Devam et';

  @override
  String get profileCustomizationTitle => 'Profil özelleştirme';

  @override
  String get profileCustomizationDescription =>
      'Profil görünümünüzü düzenleyin ve canlı önizlemesini görün';

  @override
  String get usernameLabel => 'Kullanıcı adı';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Kullanıcı adınızı değiştirmek için hesabınızı sahiplenin';

  @override
  String get changeFluxerTag => 'Kullanıcı adını değiştir';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return '4 haneli etiketini (#$discriminator) Plutonium ile istediğin gibi özelleştir';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Kullanıcı adını ve 4 haneli etiketini değiştir';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Özel etiketiniz (#$discriminator), Plutonium aboneliğinize bağlıdır ve süresi dolarsa rastgele bir etikete geri dönecektir.';
  }

  @override
  String get displayNameLabel => 'Görünen ad';

  @override
  String get pronounsLabel => 'Zamirler';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Avatarı değiştir';

  @override
  String get removeAvatar => 'Profil fotoğrafını kaldır';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Maksimum 10MB. Önerilen: 512×512px';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get changeBanner => 'Banner\'ı değiştir';

  @override
  String get removeBanner => 'Banner\'ı kaldır';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Maksimum 10MB. Minimum: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Vurgu rengi';

  @override
  String get accentColorDescription =>
      'Profilinizdeki kenarlık ve banner rengini özelleştirir';

  @override
  String get aboutMeLabel => 'Hakkımda';

  @override
  String get aboutMeHelperText =>
      'Bağlantı, emoji ve Markdown kullanabilirsiniz.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Rozetler';

  @override
  String get profileBadgesSettingsDescription =>
      'Profilinizde başkalarının hangi rozetleri göreceğini seçin.';

  @override
  String get profileBadgesSettingsEmpty => 'Henüz hiç rozetiniz yok.';

  @override
  String get profileBadgesSettingsLoadFailed => 'Rozetleriniz yüklenemedi.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Profilinizde $badgeLabel göster';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Tüm rozetleri göster';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count rozet daha, tümünü göster',
      one: '+$count rozet daha, tümünü göster',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Yalnızca Visionary rozetiniz görünür olduğunda ve abonelik olarak maskelenmediğinde gösterilir.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutonium Rozeti Gizliliği';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Plutonium rozetinin başkalarına nasıl gösterileceğini kontrol et';

  @override
  String get hidePlutoniumBadgeLabel => 'Plutonium rozetini tamamen gizle';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Plutonium rozetini diğer kullanıcılardan tamamen gizle';

  @override
  String get hidePlutoniumPurchaseDate => 'Plutonium satın alma tarihini gizle';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Plutonium satın alma tarihini gizle ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Plutonium\'u ilk satın aldığın tarihi rozetinden kaldır';

  @override
  String get maskVisionaryAsSubscription =>
      'Visionary\'yi abonelik olarak maskele';

  @override
  String get maskVisionaryDescription =>
      'Visionary rozetini normal abonelik olarak göster';

  @override
  String get hideVisionaryIdBadge => 'Visionary kimlik rozetini gizle';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Visionary Kimlik Rozetini Gizle (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription =>
      'Visionary kimlik rozetinizi kaldırın';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return '$since tarihinden beri Operator Pass';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'Rozeti profilimde göster';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return '$operatorPassName alma tarihini gizle';
  }

  @override
  String get operatorPassHideCount => 'Operator Pass sayısını gizle';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Maksimum 10MB. Önerilen: 512×512px. Animasyonlu avatarlar (GIF) Plutonium gerektirir.';

  @override
  String get bannerPlutoniumUpsell =>
      'Profilini öne çıkarmak için statik veya animasyonlu bir banner görseliyle özelleştir.';

  @override
  String get getPlutonium => 'Plutonium Al';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium, uygulamanın bu sürümünde satın alınamaz.';

  @override
  String get profilePreviewLabel => 'Önizleme';

  @override
  String get profilePreviewMessage => 'Mesaj';

  @override
  String profilePreviewMemberSince(String productName) {
    return '$productName üyeliği başlangıcı';
  }

  @override
  String get unclaimedAccountTitle => 'Sahiplenilmemiş hesap';

  @override
  String get unclaimedAccountDescription =>
      'Hesabın henüz talep edilmedi. E-posta ve şifre olmadan erişimi kaybedebilirsin. Hesabını güvence altına almak için hemen talep et.';

  @override
  String get claimAccount => 'Hesabı sahiplen';

  @override
  String get profileTypeLabel => 'Profil türü';

  @override
  String get profileTypeGlobal => 'Genel profil';

  @override
  String get profileTypeGuildDescription =>
      'Topluluğa özel profilinizi düzenliyorsunuz. Bu profil yalnızca bu toplulukta görünür olacak ve genel profilinizin yerine geçecektir.';

  @override
  String get communityNicknameLabel => 'Topluluk takma adı';

  @override
  String get perGuildPremiumUpsellText =>
      'Toplulukları özelleştirmek için Plutonium gerekir. Topluluk takma adı ve zamirleri herkes için ücretsizdir.';

  @override
  String get avatarModeInherit => 'Genel profili kullan';

  @override
  String get avatarModeCustom => 'Özel görsel kullan';

  @override
  String get avatarModeUnset => 'Gösterme';

  @override
  String get profileSavedToast => 'Profil güncellendi';

  @override
  String get sudoTitle => 'Kimliğini Doğrula';

  @override
  String get sudoDescription =>
      'Bu işlem devam etmek için doğrulama gerektirir.';

  @override
  String get sudoAuthenticatorCode => 'Kimlik doğrulayıcı kodu';

  @override
  String get sudoMethodPassword => 'Parola';

  @override
  String get sudoMethodTotp => 'Kimlik doğrulayıcı';

  @override
  String get sudoVerificationFailed =>
      'Doğrulama başarısız. Lütfen tekrar deneyin.';

  @override
  String get sudoWrongPassword => 'Parola yanlış. Tekrar deneyin.';

  @override
  String get sudoEmailCodeSend => 'Bana e-postayla kod gönder';

  @override
  String get sudoEmailCodeSent =>
      'E-posta adresinize 6 haneli bir kod gönderdik.';

  @override
  String get sudoEmailCodeLabel => 'E-postadaki kod';

  @override
  String get sudoEmailCodeResend => 'Yeni bir kod gönder';

  @override
  String get sudoSsoReauthHint =>
      'Siz olduğunuzu doğrulamak için tekrar giriş yapın.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Tekrar giriş yap';

  @override
  String sudoSsoReauthButton(String provider) {
    return '$provider ile giriş yap';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Farklı bir hesapta oturum açtın. Burada kullandığın hesapla oturum aç.';

  @override
  String get sudoPasskeyUnavailable =>
      'Bu kurulumun geçiş anahtarları bu uygulamada çalışmaz. Kimlik doğrulama uygulamanızı veya bir yedek kodu kullanın ya da web\'de onaylayın.';

  @override
  String get securityAccountTitle => 'Hesap';

  @override
  String get securityAccountDescription =>
      'E-posta, parola ve hesap ayarlarını yönet';

  @override
  String get securitySectionTitle => 'Güvenlik';

  @override
  String get securitySectionDescription =>
      'Hesabını iki faktörlü kimlik doğrulama ve parolalarla koru';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Hesabını iki faktörlü kimlik doğrulamayla koru';

  @override
  String get securityLoginEmailSectionTitle => 'E-posta Ayarları';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return '$productName\'a giriş yapmak için kullandığın e-posta adresini yönet';
  }

  @override
  String get securityLoginEmailAddressLabel => 'E-posta adresi';

  @override
  String get securityLoginNoEmailSet => 'E-posta adresi ayarlanmadı';

  @override
  String get securityLoginChangeEmail => 'E-postayı değiştir';

  @override
  String get securityLoginAddEmail => 'E-posta ekle';

  @override
  String get securityLoginReveal => 'Göster';

  @override
  String get securityLoginHide => 'Gizle';

  @override
  String get securityLoginPasswordSectionTitle => 'Parola';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Hesabını güvende tutmak için parolanı değiştir';

  @override
  String get securityLoginCurrentPasswordLabel => 'Mevcut Parola';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Son değiştirilme: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'Son değiştirilme: Hiçbir zaman';

  @override
  String get securityLoginNoPasswordSet => 'Parola belirlenmedi';

  @override
  String get securityLoginChangePassword => 'Parolayı değiştir';

  @override
  String get securityLoginSetPassword => 'Parola belirle';

  @override
  String get passwordChangeTitle => 'Parolayı değiştir';

  @override
  String get passwordChangeIntroDescription =>
      'Parolanı değiştirmeden önce kimliğini doğrulamak için e-posta adresine bir doğrulama kodu göndereceğiz.';

  @override
  String get passwordChangeStart => 'Başla';

  @override
  String get passwordChangeVerifyTitle => 'E-postanızı doğrulayın';

  @override
  String get passwordChangeVerifyDescription =>
      'E-posta adresine gönderilen doğrulama kodunu gir.';

  @override
  String get passwordChangeVerificationCode => 'Doğrulama kodu';

  @override
  String get passwordChangeVerify => 'Doğrula';

  @override
  String get passwordChangeNewPasswordTitle => 'Yeni parola belirle';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Aşağıya yeni parolanı gir.';

  @override
  String get passwordChangeNewPassword => 'Yeni parola';

  @override
  String get passwordChangeConfirmPassword => 'Yeni parolayı onayla';

  @override
  String get passwordChangeSubmit => 'Parolayı değiştir';

  @override
  String get passwordChangeSuccess => 'Parola değiştirildi';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Parolalar eşleşmiyor';

  @override
  String get passwordChangeInvalidCode => 'Geçersiz veya süresi dolmuş kod';

  @override
  String get emailChangeTitle => 'E-postayı değiştir';

  @override
  String get emailChangeIntroDescription =>
      'E-posta adresinizi değiştirmeden önce kimliğinizi doğrulamak için doğrulama kodları göndereceğiz.';

  @override
  String get emailChangeStart => 'Başla';

  @override
  String get emailChangeVerifyOriginalTitle => 'Mevcut E-postayı Doğrula';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Mevcut e-posta adresinize gönderilen doğrulama kodunu girin.';

  @override
  String get emailChangeNewEmailTitle => 'Yeni e-posta adresini girin';

  @override
  String get emailChangeNewEmailDescription =>
      'Kullanmak istediğiniz yeni e-posta adresini girin.';

  @override
  String get emailChangeNewEmailLabel => 'Yeni e-posta';

  @override
  String get emailChangeNewEmailSubmit => 'Doğrulama kodu gönder';

  @override
  String get emailChangeVerifyNewTitle => 'Yeni E-postayı Doğrula';

  @override
  String get emailChangeVerifyNewDescription =>
      'Yeni e-posta adresinize gönderilen doğrulama kodunu girin.';

  @override
  String get emailChangeSuccess => 'E-posta değiştirildi';

  @override
  String get emailChangeInvalidCode => 'Geçersiz veya süresi dolmuş kod';

  @override
  String get resend => 'Tekrar gönder';

  @override
  String resendCountdown(int seconds) {
    return 'Yeniden Gönder (${seconds}s)';
  }

  @override
  String get verificationCode => 'Doğrulama kodu';

  @override
  String get verify => 'Doğrula';

  @override
  String get enable => 'Etkinleştir';

  @override
  String get disable => 'Devre dışı bırak';

  @override
  String get delete => 'Sil';

  @override
  String get save => 'Kaydet';

  @override
  String get securityTfaSectionTitle => 'İki faktörlü kimlik doğrulama';

  @override
  String get securityTfaSectionDescription =>
      'Hesabınıza ek bir güvenlik katmanı ekleyin';

  @override
  String get securityTfaAuthenticatorApp => 'Kimlik Doğrulama Uygulaması';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'İki faktörlü kimlik doğrulama açık';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'İki faktörlü kimlik doğrulama kodları oluşturmak için bir kimlik doğrulayıcı uygulama kullanın';

  @override
  String get securityTfaBackupCodes => 'Yedek kodlar';

  @override
  String get securityTfaBackupCodesDescription =>
      'Hesap kurtarma yedek kodlarınızı görüntüleyin ve yönetin';

  @override
  String get securityTfaViewCodes => 'Kodları görüntüle';

  @override
  String get securityPasskeysSectionTitle => 'Geçiş anahtarları';

  @override
  String get securityPasskeysSectionDescription =>
      'Parolasız oturum açma ve iki faktörlü kimlik doğrulama için parola anahtarlarını kullanın';

  @override
  String get securityPasskeysRegistered => 'Kayıtlı geçiş anahtarları';

  @override
  String get securityPasskeysNone => 'Hiçbir parola anahtarı kayıtlı değil';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'parola anahtarı',
      one: 'parola anahtarı',
    );
    return '$count $_temp0 kayıtlı (en fazla 10)';
  }

  @override
  String get securityPasskeysAdd => 'Geçiş anahtarı ekle';

  @override
  String securityPasskeysAdded(String date) {
    return 'Eklendi: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Son kullanma: $date';
  }

  @override
  String get securityPasskeysRename => 'Yeniden adlandır';

  @override
  String get securityPasskeysDeleteTitle => 'Geçiş anahtarını sil';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Parola anahtarı \"$name\"yi silmek istediğinizden emin misiniz?';
  }

  @override
  String get securityPasskeyNameTitle => 'Geçiş anahtarını adlandır';

  @override
  String get securityPasskeyNameLabel => 'Geçiş anahtarı adı';

  @override
  String get securityPasskeyNameHint => 'örn. YubiKey, iPhone, iş bilgisayarı';

  @override
  String get securityClaimTitle => 'Güvenlik özellikleri';

  @override
  String get securityClaimDescription =>
      'İki faktörlü kimlik doğrulama ve geçiş anahtarları gibi güvenlik özelliklerine erişmek için hesabınızı sahiplenin.';

  @override
  String get securityVerifyEmailRequired =>
      'İki faktörlü kimlik doğrulamayı veya parolaları ayarlamadan önce e-posta adresinizi doğrulamanız gerekir.';

  @override
  String get totpEnableTitle => 'Kimlik Doğrulama Uygulaması Kurulumu';

  @override
  String get totpEnableDescription =>
      'İki faktörlü kimlik doğrulama kodları oluşturmak için QR kodunu kimlik doğrulama uygulamanızla tarayın.';

  @override
  String get totpEnableCodeLabel => 'Kod';

  @override
  String get totpEnableCodeHint =>
      'Kimlik doğrulama uygulamanızdan 6 haneli kodu girin';

  @override
  String get totpEnableSuccess =>
      'İki faktörlü kimlik doğrulama etkinleştirildi';

  @override
  String get totpDisableTitle => 'Kimlik doğrulayıcı uygulamayı kaldır';

  @override
  String get totpDisableDescription =>
      'İki faktörlü kimlik doğrulamayı devre dışı bırakmak için kimlik doğrulama uygulamanızdan 6 haneli kodu girin.';

  @override
  String get totpDisableSuccess =>
      'İki faktörlü kimlik doğrulama devre dışı bırakıldı';

  @override
  String get backupCodesTitle => 'Yedek kodlar';

  @override
  String get backupCodesWarning =>
      'Kimlik doğrulama uygulamanıza erişimi kaybederseniz ve bu kodlara sahip değilseniz, hesabınızdan kalıcı olarak engellenirsiniz. Şimdi indirin veya kopyalayın ve güvenli bir yere saklayın.';

  @override
  String get backupCodesCopy => 'Kopyala';

  @override
  String get backupCodesCopied => 'Yedek kodlar panoya kopyalandı';

  @override
  String get backupCodesAcknowledge =>
      'Yedek kodlarımı indirdim veya kopyaladım ve güvenli bir yere sakladım.';

  @override
  String get backupCodesDone => 'Bitti';

  @override
  String get dangerZoneSectionTitle => 'Tehlike bölgesi';

  @override
  String get dangerZoneSectionDescription => 'Geri alınamaz ve yıkıcı eylemler';

  @override
  String get dangerZoneDisableTitle => 'Hesabı devre dışı bırak';

  @override
  String get dangerZoneDisableDescription =>
      'Hesabınızı geçici olarak devre dışı bırakın. Daha sonra tekrar giriş yaparak yeniden etkinleştirebilirsiniz.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Hesabınızı ve kişisel verilerinizi silin. Mesajlarınızı da silebilirsiniz.';

  @override
  String get dangerZoneDeleteIntro =>
      'Hesabınız, profiliniz ve kişisel verileriniz silinir. Silmediğiniz mesajlar, adınız veya profiliniz olmadan gönderdiğiniz yerde kalır.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Mesajlarımı da sil';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'DM\'lerde, grup DM\'lerinde ve topluluklarda gönderdiğiniz tüm mesajları hesabınızla birlikte siler.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Verilerinizin bir kopyasını saklamak için önce $privacyDashboard bölümünden dışa aktarma isteyin.';
  }

  @override
  String get dangerZoneDeleteLater => '14 gün içinde sil';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Bu 14 gün içinde giriş yaparak silme işlemini iptal edebilirsiniz.';

  @override
  String get dangerZoneDeleteSchedule => 'Silmeyi planla';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Hesabınız bu kurulumun bekleme süresinden sonra silinir. Bu süre bitmeden giriş yaparsanız silme işlemi iptal edilir.';

  @override
  String get dangerZoneDeleteNow => 'Şimdi sil';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Hesabınız şimdi silinsin mi?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Hesabınız hemen silinir ve geri getirilemez.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Plutonium aboneliğiniz Apple tarafından faturalandırılıyor. Hesabınızı silmek aboneliği iptal etmez, bu yüzden önce App Store\'da iptal edin.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Plutonium aboneliğiniz Google Play tarafından faturalandırılıyor. Hesabınızı silmek aboneliği iptal etmez, bu yüzden önce Google Play\'de iptal edin.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Hesabınızı devre dışı bırakmak sizi tüm oturumlardan çıkaracaktır. Tekrar giriş yaparak hesabınızı istediğiniz zaman yeniden etkinleştirebilirsiniz.';

  @override
  String get dangerZoneDeleteTitle => 'Hesabı sil';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'Hesap silinemiyor';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Bu toplulukların sahibisiniz. Hesabınızı silmeden önce her birini silin veya başka bir üyeye devredin.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Ayarlarını açmak için bir topluluğa dokunun. “Topluluğu sil” en alttadır. Topluluğu devretmek için “Üyeler” bölümünü açın, bir üyeye dokunun, profilindeki üç noktaya dokunun ve “Sahipliği devret” seçeneğini seçin.';

  @override
  String get claimAccountTitle => 'Hesabınızı sahiplenin';

  @override
  String get claimAccountDescription =>
      'E-posta ve parola ekleyerek hesabınızı sahiplenin. Bitirmeden önce e-postanızı onaylamak için bir doğrulama kodu göndereceğiz.';

  @override
  String get claimAccountEmailLabel => 'E-posta';

  @override
  String get claimAccountPasswordLabel => 'Parola';

  @override
  String get claimAccountSendCode => 'Kod gönder';

  @override
  String get claimAccountVerifyDescription =>
      'E-postanızı doğrulamak için size gönderdiğimiz kodu girin. Kod onaylandıktan sonra parolanız ayarlanacaktır.';

  @override
  String get claimAccountSuccess => 'Hesap başarıyla sahiplenildi';

  @override
  String get genericError => 'Bir hata oluştu';

  @override
  String get networkErrorMessage =>
      'Bir şeyler ters gitti. Lütfen tekrar deneyin.';

  @override
  String get invalidCode => 'Geçersiz kod';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıl önce',
      one: '$count yıl önce',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay önce',
      one: '$count ay önce',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün önce',
      one: '$count gün önce',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat önce',
      one: '$count saat önce',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika önce',
      one: '$count dakika önce',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hafta önce',
      one: '$count hafta önce',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika içinde',
      one: '$count dakika içinde',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat içinde',
      one: '$count saat içinde',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün içinde',
      one: '$count gün içinde',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hafta sonra',
      one: '$count hafta sonra',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay sonra',
      one: '$count ay sonra',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıl sonra',
      one: '$count yıl sonra',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'az önce';

  @override
  String get authorizedAppsTitle => 'Yetkili uygulamalar';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Bu uygulamalara $productName hesabınıza erişim izni verilmiştir.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Yetkili uygulama yok';

  @override
  String get authorizedAppsEmptyDescription =>
      'Hesabınıza erişmesi için henüz hiçbir uygulamaya yetki vermediniz.';

  @override
  String get authorizedAppsLoadError => 'Yetkili uygulamalar yüklenemedi';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return '$date tarihinde yetkilendirildi';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Verilen izinler';

  @override
  String get authorizedAppsRevoke => 'İptal et';

  @override
  String get authorizedAppsRevokeTitle => 'Uygulama erişimini iptal et';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Bu uygulamanın erişimini iptal etmek istediğinizden emin misiniz $appName? Bu uygulama artık hesabınıza erişemeyecek.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Temel profil bilgilerinize (kullanıcı adı, avatar vb.) erişme';

  @override
  String get authorizedAppsScopeEmail => 'E-posta adresinizi görüntüleyin';

  @override
  String get authorizedAppsScopeGuilds =>
      'Üyesi olduğunuz toplulukları görüntüleyin';

  @override
  String get authorizedAppsScopeConnections =>
      'Bağlı hesaplarınızı görüntüleyin';

  @override
  String get authorizedAppsScopeBot =>
      'İstenen izinlerle bir topluluğa bot ekleme';

  @override
  String get authorizedAppsScopeAdmin => 'Yönetici uç noktalarına erişin';

  @override
  String get applicationsTitle => 'Uygulamalar';

  @override
  String get applicationsCreate => 'Uygulama oluştur';

  @override
  String get applicationsCreateSubmit => 'Oluştur';

  @override
  String get applicationsCreateClaimTooltip =>
      'Uygulama oluşturmak için hesabınızı sahiplenin.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Belgeleri oku ($domain)';
  }

  @override
  String get applicationsLoadError => 'Uygulamalar yüklenemedi';

  @override
  String get applicationsLoadErrorDescription =>
      'Bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get applicationsEmptyTitle => 'Henüz uygulama yok';

  @override
  String applicationsEmptyDescription(String apiName) {
    return '$apiName ile başlamak için ilk uygulamanızı oluşturun.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Oluşturulma tarihi: $date';
  }

  @override
  String get applicationsName => 'Uygulama adı';

  @override
  String get applicationsNameHint => 'Uygulamam';

  @override
  String get applicationsNameRequired => 'Uygulama adı gerekli';

  @override
  String get applicationsBackToList => 'Listeye geri dön';

  @override
  String get applicationsDetailLoadError => 'Bu uygulama yüklenemedi';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Tekrar deneyin veya uygulamalar listesine geri dönün.';

  @override
  String get applicationsId => 'Uygulama kimliği';

  @override
  String get applicationsCopyId => 'Kimliği kopyala';

  @override
  String get applicationsSecretsTitle => 'Gizli anahtarlar ve belirteçler';

  @override
  String get applicationsSecretsDescription =>
      'Bunları güvende tutun. Yeniden oluşturmak mevcut entegrasyonları bozacaktır.';

  @override
  String get applicationsClientSecret => 'İstemci gizli anahtarı';

  @override
  String get applicationsBotToken => 'Bot belirteci';

  @override
  String get applicationsRegenerate => 'Yeniden oluştur';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'İstemci gizli anahtarı yeniden oluşturulsun mu?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Bot belirteci yeniden oluşturulsun mu?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Yeniden oluşturmak mevcut gizli anahtarı geçersiz kılar. Eski değeri kullanan tüm kodları güncelleyin.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Yeniden oluşturmak mevcut belirteci geçersiz kılar. Eski değeri kullanan tüm kodları güncelleyin.';

  @override
  String get applicationsClientSecretRegenerated =>
      'İstemci gizli anahtarı yeniden oluşturuldu. Eski gizli anahtarı kullanan tüm kodları güncelleyin.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Bot belirteci yeniden oluşturuldu. Eski belirteci kullanan tüm kodları güncelleyin.';

  @override
  String get applicationsRegenerateFailed => 'Gizli anahtar yenilenemedi';

  @override
  String get applicationsInfoTitle => 'Uygulama bilgileri';

  @override
  String get applicationsInfoDescription =>
      'Temel ayarlar ve izin verilen yönlendirme URI\'leri.';

  @override
  String get applicationsPublicBot => 'Herkese açık bot';

  @override
  String get applicationsPublicBotDescription =>
      'Herkesin bu botu topluluklarına davet etmesine izin ver.';

  @override
  String get applicationsRequireCodeGrant => 'OAuth2 kod izni gerektir';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Bu botu davet ederken bir yönlendirme URI\'si ve yetkilendirme kodu gerektirir.';

  @override
  String get applicationsRedirectUris => 'Yönlendirme URI\'leri';

  @override
  String get applicationsAddRedirect => 'Yönlendirme ekle';

  @override
  String get applicationsDeleteRedirect => 'Yönlendirme URI\'sini sil';

  @override
  String get applicationsBotProfileTitle => 'Bot profili';

  @override
  String get applicationsBotProfileDescription =>
      'Botunuzun avatarı, etiketi ve zengin profil detayları.';

  @override
  String get applicationsBotAvatar => 'Bot avatarı';

  @override
  String get applicationsUsernameRequired => 'Kullanıcı adı gerekli';

  @override
  String get applicationsUsernameTooLong =>
      'Kullanıcı adı en fazla 32 karakter olmalı';

  @override
  String get applicationsUsernameInvalid =>
      'Kullanıcı adı yalnızca harf, rakam ve alt çizgi içerebilir';

  @override
  String get applicationsBotUsername => 'Bot kullanıcı adı';

  @override
  String get applicationsDiscriminator => 'Etiket';

  @override
  String get applicationsBotBio => 'Bot biyografisi';

  @override
  String get applicationsBotBioHint => 'Harika şeyler yapan yardımcı bir bot!';

  @override
  String get applicationsNoBotBanner => 'Bot afişi yok';

  @override
  String get applicationsFriendlyBot => 'Arkadaş canlısı bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'Kullanıcıların manuel onay için bu bota arkadaşlık isteği göndermesine izin ver.';

  @override
  String get applicationsManualFriendApproval =>
      'Manuel arkadaş onayı gerektir';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Bu bota gelen arkadaşlık isteklerinin manuel olarak onaylanması gerekir.';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2 URL oluşturucu';

  @override
  String get applicationsOauthBuilderDescription =>
      'Kapsamlar ve izinlerle bir yetkilendirme URL\'si oluşturun.';

  @override
  String get applicationsScopes => 'Kapsamlar';

  @override
  String get applicationsRedirectUri => 'Yönlendirme URI\'si';

  @override
  String get applicationsSelectRedirectUri => 'Yönlendirme URI\'si seçin';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Bu bot OAuth2 kod izni gerektirdiğinden yönlendirme URI\'si zorunludur.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Yalnızca bot kapsamı kullanılmadığında yönlendirme URI\'si gereklidir.';

  @override
  String get applicationsBotPermissions => 'Bot izinleri';

  @override
  String get applicationsAuthorizeUrl => 'Yetkilendirme URL\'si';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Kapsamları seçin (ve gerekirse yönlendirme URI\'sini)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Yetkilendirme URL\'sini kopyala';

  @override
  String get applicationsCopiedUrl => 'URL panoya kopyalandı';

  @override
  String get applicationsDangerTitle => 'Tehlike bölgesi';

  @override
  String get applicationsDangerSubtitle =>
      'Bu işlem geri alınamaz. Uygulamayı kaldırmak, botunu da siler.';

  @override
  String get applicationsDangerHelper =>
      'Uygulama ve kimlik bilgileri silindikten sonra kalıcı olarak kaldırılır.';

  @override
  String get applicationsDelete => 'Uygulamayı sil';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return '$name uygulamasını silmek istediğinizden emin misiniz? Bu eylem geri alınamaz. Bot kullanıcısı dahil olmak üzere ilgili tüm veriler kalıcı olarak silinecektir.';
  }

  @override
  String get applicationsDeleteFailed => 'Uygulama silinemedi';

  @override
  String get applicationsUpdated => 'Uygulama başarıyla güncellendi';

  @override
  String get applicationsNoChanges => 'Kaydedilecek değişiklik yok';

  @override
  String get applicationsSearchBots => 'Uygulamalar ve botlar';

  @override
  String get applicationsSearchBotsDescription =>
      'Hesabınız için uygulama ve bot oluşturun ve yönetin';

  @override
  String get applicationsSearchInfoDescription =>
      'Uygulama temel bilgilerini ve yönlendirme URI\'lerini düzenle';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Bot avatarını, etiketini, biyografisini, banner\'ını ve arkadaşlık isteği davranışını düzenle';

  @override
  String get applicationsSearchOauthDescription =>
      'Kapsamlar, yönlendirmeler ve bot izinleriyle bir yetkilendirme URL\'si oluşturun';

  @override
  String get applicationsSearchSecretsDescription =>
      'İstemci gizli anahtarlarını ve bot belirteçlerini görüntüleyin ve yeniden oluşturun';

  @override
  String get applicationsSearchBotsKeyword => 'Botlar';

  @override
  String get applicationsSearchDocumentation => 'Belgeler';

  @override
  String get blockedUsersTitle => 'Engellenen kullanıcılar';

  @override
  String get blockedUsersDescription =>
      'Engellenen kullanıcılar size arkadaşlık isteği gönderemez veya doğrudan mesaj atamaz.';

  @override
  String get blockedUsersEmptyTitle => 'Engellenen kullanıcı yok';

  @override
  String get blockedUsersEmptyDescription => 'Henüz kimseyi engellemediniz.';

  @override
  String get blockedUsersLoadError => 'Engellenen Kullanıcılar Yüklenemedi';

  @override
  String get blockedUsersUnblock => 'Engeli kaldır';

  @override
  String get blockedUsersUnblockTitle => 'Kullanıcının engelini kaldır';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Kullanıcının engelini kaldırmak istediğinizden emin misiniz $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Kullanıcı adını kopyala';

  @override
  String get blockedUsersCopyId => 'Kullanıcı kimliğini kopyala';

  @override
  String get userProfileLoadError => 'Profil yüklenemedi';

  @override
  String get userProfileLoading => 'Profil yükleniyor';

  @override
  String get userProfileRetry => 'Tekrar Dene';

  @override
  String get userProfileMessage => 'Mesaj';

  @override
  String get userProfileVoiceCall => 'Sesli arama';

  @override
  String get userProfileVideoCall => 'Görüntülü arama';

  @override
  String get userProfileEditProfile => 'Profili düzenle';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productName Çalışanı';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return '$productName Topluluk Ekibi';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productName İş Ortağı';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productName Hata Avcısı';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullName abonesi (başlangıç: $date)';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return '$productName Vizyoner';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return '$productName Vizyoner $date tarihinden beri';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Vizyoner Kimliği #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Ortak arkadaşlar ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Ortak topluluklar ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Ortak arkadaşlar';

  @override
  String get userProfileMutualCommunitiesTitle => 'Ortak topluluklar';

  @override
  String get userProfileNoMutualFriends => 'Ortak arkadaş bulunamadı.';

  @override
  String get userProfileNoMutualCommunities => 'Ortak topluluk bulunamadı.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Takma ad: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'DM aç';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return '$username kişisini engellediniz. Onları engelini kaldırmadığınız sürece mesaj gönderemezsiniz.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Engeli kaldır';

  @override
  String get userProfileOpenDm => 'DM aç';

  @override
  String get userProfileNoteTitle => 'Not';

  @override
  String get userProfileNoteVisibility => '(yalnızca siz görebilirsiniz)';

  @override
  String get userProfileNoteSave => 'Kaydet';

  @override
  String get userProfileNoteDelete => 'Sil';

  @override
  String get userProfileMemberSince => 'Üye olma tarihi';

  @override
  String get userProfileAboutMe => 'Hakkımda';

  @override
  String get userProfileRoles => 'Roller';

  @override
  String get memberRoleAdd => 'Rol ekle';

  @override
  String memberRoleRemove(String roleName) {
    return '$roleName rolünü kaldır';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Bu kullanıcının bu toplulukta hiçbir rolü yok.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Henüz rol yok. Rolleri $rolesSettingsPath bölümünden ekleyin';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Kullanılabilir rol yok';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Şu anda bu toplulukta atayabileceğin rol bulunmuyor ancak yeni bir rolü $rolesSettingsPath adresinde oluşturabilirsin.';
  }

  @override
  String get guildSettingsTitle => 'Topluluk ayarları';

  @override
  String get guildSettingsRolesTab => 'Roller';

  @override
  String get memberRolesConfirmOk => 'Tamam';

  @override
  String get userProfileLocalTime => 'Yerel saat';

  @override
  String get profileLocalTimeSettingsTitle => 'Profil yerel saati';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Zaman diliminizi bir kez ayarlayın, böylece yaz saati uygulaması değiştiğinde $productName UTC ofsetinizi güncel tutabilsin. Diğer kişiler yalnızca UTC ofsetinizi görebilir, tam zaman dilimi tanımlayıcınızı değil.';
  }

  @override
  String get profileLocalTimeEditButton => 'Profil yerel saatini düzenle';

  @override
  String get profileLocalTimeTimezoneLabel => 'Saat dilimi';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Profil yerel saatiniz için UTC ofsetinizi hesaplarken $productName uygulamasının kullanacağı zaman dilimini seçin.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Saat dilimlerini ara';

  @override
  String get profileLocalTimeNotSet => 'Ayarlanmadı';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Profil yerel saatinizi paylaşmayı seçtiğinizde diğer kişiler yalnızca mevcut UTC ofsetinizi görebilir. $timezoneIdentifierExample gibi tam zaman dilimi tanımlayıcınızı görmezler. $productName, bu tanımlayıcıyı yalnızca yaz saati değiştiğinde ofsetin otomatik olarak güncellenebilmesi için saklar.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Herkes';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Profilinizin tamamını görüntüleyebilen herkesin yerel saatinizi görmesine izin verin';

  @override
  String get profileLocalTimePrivacyFriends => 'Arkadaşlar';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Arkadaşlarınızın yerel saatinizi görmesine izin ver';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Topluluk üyeleri';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Üyesi olduğunuz topluluklardaki üyelerin yerel saatinizi görmesine izin ver';

  @override
  String get userProfileSameTimeAsYou => 'Sizinle aynı saat diliminde';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'Sizden $duration ileride';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'Sizden $duration geride';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours saat',
      one: '$hours saat',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '$minutes dakika',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours saat',
      one: '$hours saat',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '$minutes dakika',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Kullanıcı adını kopyala';

  @override
  String get userProfileCopyUserId => 'Kullanıcı kimliğini kopyala';

  @override
  String get userProfileViewMainProfile => 'Ana Profili Görüntüle';

  @override
  String get userProfileViewCommunityProfile => 'Topluluk profilini görüntüle';

  @override
  String get userProfileBlockUser => 'Kullanıcıyı engelle';

  @override
  String get userProfileUnblockUser => 'Kullanıcının engelini kaldır';

  @override
  String get userProfileRemoveFriend => 'Arkadaşlıktan çıkar';

  @override
  String get userProfileBlockConfirmTitle => 'Kullanıcıyı engelle';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return '$username kişisini engellemek istediğinizden emin misiniz?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Kullanıcının engelini kaldır';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return '$username kişisinin engelini kaldırmak istediğinizden emin misiniz?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Arkadaşlıktan çıkar';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return '$username kişisini arkadaşlıktan çıkarmak istediğinizden emin misiniz?';
  }

  @override
  String get userProfileFailedSaveNote => 'Not kaydedilemedi';

  @override
  String get userProfileChangeNickname => 'Takma adı değiştir';

  @override
  String get userProfileKick => 'At';

  @override
  String get userProfileBan => 'Yasakla';

  @override
  String get userProfileTimeout => 'Zaman aşımı uygula';

  @override
  String get userProfileRemoveTimeout => 'Zaman aşımını kaldır';

  @override
  String get userProfileTransferOwnership => 'Sahipliği devret';

  @override
  String get userProfileReportMessage => 'Mesajı bildir';

  @override
  String get userProfileReportUserProfile => 'Profili bildir';

  @override
  String userProfileKickConfirmTitle(String username) {
    return '$username kişisini mi atıyorsun?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return '$username kişisini atmak istediğinizden emin misiniz? Yeni bir davetle tekrar katılabilir.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle =>
      'Sürenin kaldırılmasını onayla?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Süreyi kaldırmak, $username kullanıcısının tekrar mesaj göndermesine, tepki vermesine ve sesli kanallara katılmasına izin verecektir.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Sahipliği devret?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Bu topluluğun sahipliğini $username kullanıcısına mı devrediyorsunuz? Bu geri alınamaz ve tüm sahip ayrıcalıklarınızı kaybedersiniz.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return '$username engelle';
  }

  @override
  String get userProfileBanDurationLabel => 'Yasaklama süresi';

  @override
  String get userProfileBanCustomSecondsLabel => 'Özel süre (saniye)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return '$min ile $max saniye arasında herhangi bir değer';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Mesaj geçmişini sil';

  @override
  String get userProfileBanDeleteNone => 'Hiçbirini silme';

  @override
  String get userProfileBanDelete24h => 'Son 24 saat';

  @override
  String get userProfileBanDelete7d => 'Son 7 gün';

  @override
  String get userProfileBanReasonLabel => 'Neden (isteğe bağlı)';

  @override
  String get userProfileBanReasonHint => 'Yasaklama nedenini girin';

  @override
  String get userProfileBanSubmit => 'Üyeyi yasakla';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return '$username süresi doldu';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Zaman aşımı süresi';

  @override
  String get userProfileTimeoutSubmit => 'Üyenin süresini doldur';

  @override
  String get userProfileNicknameLabel => 'Takma ad';

  @override
  String get userProfileNicknameHint => 'Takma ad girin';

  @override
  String get userProfileNicknameSave => 'Kaydet';

  @override
  String userProfileKickSuccess(String username) {
    return '$username atıldı';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username engellendi';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return '$username süresi doldu';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return '$username için süre kaldırıldı';
  }

  @override
  String get userProfileNicknameSuccess => 'Takma ad güncellendi';

  @override
  String get userProfileTransferSuccess => 'Sahiplik devredildi';

  @override
  String get durationPermanent => 'Kalıcı';

  @override
  String get duration60Seconds => '60 saniye';

  @override
  String get duration5Minutes => '5 dakika';

  @override
  String get duration10Minutes => '10 dakika';

  @override
  String get duration1Hour => '1 saat';

  @override
  String get duration12Hours => '12 saat';

  @override
  String get duration1Day => '1 gün';

  @override
  String get duration3Days => '3 gün';

  @override
  String get duration5Days => '5 gün';

  @override
  String get duration1Week => '1 hafta';

  @override
  String get duration2Weeks => '2 hafta';

  @override
  String get duration1Month => '1 ay';

  @override
  String get durationCustom => 'Özel…';

  @override
  String typingIndicatorOne(String name) {
    return '$name yazıyor...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 ve $name2 yazıyor...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 ve $name3 yazıyor...';
  }

  @override
  String get typingIndicatorMultiple => 'Birkaç kişi yazıyor...';

  @override
  String get typingIndicatorHandful =>
      'Bir avuç klavye savaşçısı toplanıyor...';

  @override
  String get typingIndicatorSymphony =>
      'Bir tuş tıkırtısı senfonisi başlıyor...';

  @override
  String get typingIndicatorFiesta => 'Burada tam bir yazma şenliği var';

  @override
  String get typingIndicatorApocalypse =>
      'Vay canına, bir yazma kıyameti yaşanıyor';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Burada olmana sevindik, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Hoş geldin, $username! Kendini evinde hisset.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Merhaba, $username! Aramıza hoş geldin.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Merhaba, $username! Hazır olduğunda katılabilirsin.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Selam $username, seni burada görmek harika!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Selam, $username! Umarız keyifli vakit geçirirsin.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Selam $username, aramıza hoş geldin!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Geldiğine sevindik, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'İçeri buyur, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Hoş geldin, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Hoş geldin, $username! Aramıza katıldığın için mutluyuz.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Hoş geldin, $username! Burada iyi vakit geçirmeni dileriz.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Hoş geldin, $username! Bir sonraki sohbetin burada başlıyor.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Hoş geldin, $username. Seni aramızda görmek güzel.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Seni görmek ne güzel, $username! Hoş geldin.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Buradasın, $username! Aramıza katıldığına sevindik.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Aramıza katıldın, $username! Haydi başlayalım.';
  }

  @override
  String get relativeTimeShortNow => 'şimdi';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}d',
      one: '${count}d',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}s',
      one: '${count}s',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}g',
      one: '${count}g',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}a',
      one: '${count}a',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}y',
      one: '${count}y',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Cihazlarım';

  @override
  String get linkedDevicesDescription =>
      'Hesabına giriş yapmış tüm cihazları gör. Tanımadığın oturumları kapat.';

  @override
  String get linkedDevicesCurrentDevice => 'Mevcut cihaz';

  @override
  String get linkedDevicesOtherDevices => 'Diğer cihazlar';

  @override
  String get linkedDevicesEnterSelection => 'Seçim Moduna Gir';

  @override
  String get linkedDevicesExitSelection => 'Seçim Modundan Çık';

  @override
  String get linkedDevicesSelectAll => 'Tümünü seç';

  @override
  String get linkedDevicesClearSelection => 'Seçimi temizle';

  @override
  String get linkedDevicesRevokeTooltip => 'Cihazın erişimini iptal et';

  @override
  String get linkedDevicesSignOutAll => 'Diğer tüm cihazlardan çıkış yap';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cihazdan çıkış yap',
      one: '$count cihazdan çıkış yap',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cihazdan çıkış yap',
      one: '$count cihazdan çıkış yap',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Diğer tüm cihazlardan çıkış yap';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bu, seçilen cihazları hesabından çıkaracaktır. O cihazlarda tekrar giriş yapman gerekecek.',
      one:
          'Bu, seçilen cihazı hesabından çıkaracaktır. O cihazda tekrar giriş yapman gerekecek.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Bu, seçilen cihazları hesabından çıkaracaktır. O cihazlarda tekrar giriş yapman gerekecek.';

  @override
  String get linkedDevicesSignOutConfirm => 'Devam et';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Çıkış yapılan tüm cihazlarda tekrar oturum açman gerekecek';

  @override
  String get linkedDevicesLoadErrorTitle => 'Ağ hatası';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Zaman-mekan sürekliliğine bağlanmakta sorun yaşıyoruz. Lütfen bağlantını kontrol et ve tekrar dene.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cihazlar kapatıldı',
      one: 'Cihaz kapatıldı',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'Çıkış yapılamadı. Tekrar dene.';

  @override
  String get linkedDevicesUnknownOs => 'Bilinmeyen İşletim Sistemi';

  @override
  String get linkedDevicesUnknownPlatform => 'Bilinmeyen Platform';

  @override
  String get linkedDevicesViewDetails => 'Ayrıntıları görüntüle';

  @override
  String get linkedDevicesDetailsTitle => 'Cihaz ayrıntıları';

  @override
  String get linkedDevicesDetailsDevice => 'Cihaz';

  @override
  String get linkedDevicesDetailsClient => 'İstemci';

  @override
  String get linkedDevicesDetailsLocation => 'Konum';

  @override
  String get linkedDevicesDetailsIp => 'IP adresi';

  @override
  String get linkedDevicesDetailsLastUsed => 'Son kullanım';

  @override
  String get linkedDevicesCurrentSession => 'Mevcut oturum';

  @override
  String get linkedDevicesUnknown => 'Bilinmiyor';

  @override
  String slowmodeLabel(String duration) {
    return '$duration yavaş mod';
  }

  @override
  String get slowmodeTooltipActive =>
      'Yavaş moddasın. Lütfen başka bir mesaj göndermeden önce bekle.';

  @override
  String get slowmodeTooltipImmune => 'Yavaş mod etkin, ancak muafiyetin var.';

  @override
  String get slowmodeStatusEnabled => 'Yavaş mod etkin';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Yavaş mod etkin ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Yavaş mod $durationLabel olarak ayarlandı, ancak siz muafsınız.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Yavaş mod $durationLabel olarak ayarlandı. Başka bir mesaj göndermeden önce bekleyin.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Bu kanal için yavaş mod $durationLabel olarak ayarlandı.';
  }

  @override
  String get channelNoSendPermissionHint => 'Bu kanalda mesaj gönderemezsiniz.';

  @override
  String systemDmComposerBarrier(String productName) {
    return '$productName ekibinden sistem duyuruları. Buradan yanıt veremezsiniz.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Bu toplulukta mesajlaşma geçici olarak duraklatıldı.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Zaman aşımındasınız. Zaman aşımı süresi dolana kadar mesajlaşma, tepkiler ve sesli iletişim duraklatıldı.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Bu toplulukta mesaj göndermek için hesabınızı sahiplenmeniz gerekiyor.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Bu toplulukta mesaj göndermek için e-postanızı doğrulamanız gerekiyor.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Bu toplulukta mesaj göndermek için hesabınız çok yeni.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Mesaj gönderebilmek için bu topluluğa yeterince uzun süredir üye değilsiniz.';

  @override
  String get channelComposerBarrierVerifyEmail => 'E-postayı doğrula';

  @override
  String get accountLimitedNotice =>
      'Hesabınızda mesajlaşma şimdilik duraklatıldı. Devam etmek için e-postanıza göz atın, sizi tek bir kısa adım bekliyor.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'SMS\'im gitmedi';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return '$supportEmail adresine e-posta gönderin, ekibimizden biri hesabınızı inceleyecek. Size gönderdiğimiz e-postayı da yanıtlayabilirsiniz.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Bulunduğunuz ülke';

  @override
  String get messagingPausedHelpCopyDetails => 'Ayrıntıları kopyala';

  @override
  String get messagingPausedHelpEmailSupport => 'Desteğe e-posta gönder';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'Hesap kimliği: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Kullanıcı adı: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Hesap oluşturma: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Ülke: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Bu dosyalar birlikte gönderilemeyecek kadar büyük';

  @override
  String get chatAttachmentDropToUpload =>
      'Yüklemek için dosyaları buraya sürükle';

  @override
  String get chatAttachmentDropToSend =>
      'Şimdi göndermek için dosyaları buraya sürükle';

  @override
  String get voiceMessageTitle => 'Sesli mesaj';

  @override
  String get voiceMessageHoldHint =>
      'Kaydetmek için basılı tutun. Silmek için sürükleyin, kilitlemek için yukarı kaydırın veya göndermek için bırakın.';

  @override
  String get voiceMessageDiscard => 'Sesli mesajı sil';

  @override
  String get voiceMessageSend => 'Sesli mesaj gönder';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Kayıt başlatılamıyor. Mikrofon erişimine izin verin.';

  @override
  String get voiceMessageMicInUse =>
      'Sesli mesaj kaydetmek için sesli aramadan ayrıl.';

  @override
  String get voiceMessageRecordingFailed =>
      'Kayıt başarısız oldu. Tekrar deneyin.';

  @override
  String get voiceMessageSendFailed =>
      'Sesli mesaj gönderilemedi. Tekrar deneyin.';

  @override
  String get voiceMessagePlay => 'Oynat';

  @override
  String get voiceMessagePause => 'Duraklat';

  @override
  String get voiceMessageSeekForward => 'Sesli mesajı ileri sar';

  @override
  String get voiceMessageSeekBackward => 'Geri sar';

  @override
  String get chatAttachmentEditTitle => 'Eki düzenle';

  @override
  String get chatAttachmentFilenameLabel => 'Dosya adı';

  @override
  String get chatAttachmentDescriptionLabel => 'Açıklama';

  @override
  String get chatAttachmentDescriptionHint => 'İsteğe bağlı alt metin';

  @override
  String get chatAttachmentSpoilerLabel => 'Spoiler olarak işaretle';

  @override
  String get chatAttachmentRemove => 'Eki kaldır';

  @override
  String get chatAttachmentDownload => 'İndir';

  @override
  String get chatAttachmentDownloadedToast => 'Fotoğraflara kaydedildi';

  @override
  String get chatAttachmentDownloadFailedToast => 'Ek indirilemedi';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return 'Bu eki kaydetmek için $productName uygulamasının fotoğraf kütüphanenize erişmesi gerekiyor.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Ek sona erdi';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Genişlet ($count satır)',
      one: 'Genişlet ($count satır)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count satır) Daralt',
      one: '($count satır) Daralt',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count satır) Göster',
      one: '($count satır) Göster',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count satır gizle)',
      one: '($count satır gizle)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count satır kaldı)',
      one: '... ($count satır kaldı)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count satır kaldı)',
      one: '... ($count satır kaldı)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Dosyanın tamamını görüntüle';

  @override
  String get chatTextualPreviewChangeLanguage => 'Dili değiştir';

  @override
  String get chatTextualPreviewSearchLanguage => 'Dil ara…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Sözdizimi vurgulama';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Sonuç bulunamadı';

  @override
  String get chatTextualPreviewMoreOptions => 'Diğer seçenekler';

  @override
  String get chatTextualPreviewWrapText => 'Metni kaydır';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Dosya satır içi önizleme için çok büyük (sınır $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Önizleme yüklenemedi.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Düz metin';

  @override
  String get chatTextualPreviewCopy => 'Kopyala';

  @override
  String get chatAttachmentSourceGallery => 'Galeri';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Dosyalara göz at';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Spoiler\'ı göster';

  @override
  String get matureMediaRevealButton => 'Göster';

  @override
  String get matureMediaRevealLabel => 'Hassas medyayı göster';

  @override
  String get matureMediaAppLockedLabel =>
      'Hassas medya iPhone ve iPad\'de gizlidir.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Hassas medya hesabınız için gizlidir.';

  @override
  String get matureContentTitle => 'Yetişkinlere uygun içerik';

  @override
  String get matureCommunityTitle => 'Yetişkinlere özel topluluk';

  @override
  String get matureCategoryTitle => 'Yetişkinlere özel kategori';

  @override
  String get matureChannelTitle => 'Yetişkinlere özel kanal';

  @override
  String get communityContentWarningTitle => 'Topluluk içeriği uyarısı';

  @override
  String get categoryContentWarningTitle => 'Kategori içeriği uyarısı';

  @override
  String get channelContentWarningTitle => 'Kanal içeriği uyarısı';

  @override
  String get defaultContentWarningBody => 'Bu hassas içerik barındırıyor.';

  @override
  String get matureCommunityBody =>
      'Bu topluluk yetişkinlere yönelik içerik olarak işaretlenmiştir ve bazı kullanıcılar için uygunsuz olabilecek materyaller içerebilir.';

  @override
  String get matureCategoryBody =>
      'Bu kategori yetişkinlere yönelik içerik olarak işaretlenmiştir ve bazı kullanıcılar için uygunsuz olabilecek materyaller içerebilir.';

  @override
  String get matureChannelBody =>
      'Bu kanal yetişkinlere yönelik içerik olarak işaretlenmiştir ve bazı kullanıcılar için uygunsuz olabilecek materyaller içerebilir.';

  @override
  String get matureVoiceChannelBody =>
      'Bu sesli kanal yetişkinlere yönelik içerik olarak işaretlenmiştir ve bazı kullanıcılar için uygunsuz olabilecek materyaller içerebilir.';

  @override
  String get matureLinkChannelBody =>
      'Bu bağlantı kanalı yetişkinlere yönelik içerik olarak işaretlenmiştir ve bazı kullanıcılar için uygunsuz olabilecek materyaller içerebilir.';

  @override
  String get matureCommunityUnavailableBody =>
      'Bu yetişkinlere özel topluluk hesabınız için kullanılamıyor.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Bu yetişkinlere özel kategori hesabınız için kullanılamıyor.';

  @override
  String get matureChannelUnavailableBody =>
      'Bu yetişkinlere özel kanal hesabınız için kullanılamıyor.';

  @override
  String get matureContentAppLockedBody =>
      'iPhone ve iPad\'de 18+ içerik kapalı. 18+ olarak işaretlenmiş toplulukları ve kanalları burada görüntülemek için Fluxer\'ı web\'de veya masaüstünde açın, ayarlarınızda “Gizlilik” bölümüne gidin ve “iPhone ve iPad\'de 18+ içeriğe izin ver” seçeneğini açın.';

  @override
  String get matureContentRegionLockedBody =>
      'Bulunduğunuz yerdeki yetişkin içerik yasaları nedeniyle yetişkinlere uygun içerik buradan kullanılamıyor.';

  @override
  String get matureMessageHiddenPreview => '18+ kanalındaki mesaj';

  @override
  String get ageRangeUnderMinimumTitle => 'Fluxer bu hesapta kullanılamıyor';

  @override
  String get ageRangeUnderMinimumBody =>
      'Apple Account\'unuzun paylaştığı yaş aralığı 13\'ün altında. Fluxer yalnızca 13 yaş ve üzerindeki kişiler içindir.';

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
  String get matureContentProceedButton => 'Devam et';

  @override
  String get matureContentUnderstandButton => 'Anladım';

  @override
  String get matureContentOpenLinkButton => 'Bağlantıyı aç';

  @override
  String get sensitiveContentFriendDmLabel =>
      'Arkadaşlardan gelen doğrudan mesajlar';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Diğerlerinden gelen doğrudan mesajlar';

  @override
  String get sensitiveContentGuildLabel => 'Topluluk kanallarındaki mesajlar';

  @override
  String get sensitiveContentFilterShow => 'Göster';

  @override
  String get sensitiveContentFilterBlur => 'Bulanıklaştır';

  @override
  String get sensitiveContentFilterBlock => 'Engelle';

  @override
  String get sensitiveContentResetButton => 'Sıfırla';

  @override
  String get sensitiveContentSaveButton => 'Kaydet';

  @override
  String get sensitiveContentAppLockedHint =>
      'Burada “Göster” seçeneğini seçmek için Fluxer\'ı web\'de veya masaüstünde açın, ayarlarınızda “Gizlilik” bölümüne gidin ve “iPhone ve iPad\'de 18+ içeriğe izin ver” seçeneğini açın.';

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
      other: '$count dosya yükleniyor',
      one: '$count dosya yükleniyor',
    );
    return '$_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return '$date tarihinde sona eriyor';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return '$start ile $end arasında sona eriyor';
  }

  @override
  String get connectionsTitle => 'Bağlantılar';

  @override
  String connectionsDescription(String productName) {
    return 'Harici hesapları ve alan adlarını $productName profilinize bağlayın. Doğrulanmış bağlantılar profilinizde başkalarının görebilmesi için görüntülenecektir.';
  }

  @override
  String get connectionsEmptyTitle => 'Henüz bağlantı yok';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Bluesky hesabınızı bağlayın veya alan adı sahipliğini doğrulayın, böylece profilinizde görüntülenebilir.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Alan adı sahipliğini doğrulayın, böylece profilinizde görüntülenebilir.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Alan adı';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Bluesky bağlantısı ekle';

  @override
  String get connectionsAddDomainAriaLabel => 'Alan adı bağlantısı ekle';

  @override
  String get connectionEdit => 'Düzenle';

  @override
  String get connectionRemove => 'Kaldır';

  @override
  String get connectionVerifiedLabel => 'Bu bağlantı doğrulandı.';

  @override
  String get connectionUnverifiedLabel => 'Bu bağlantı doğrulanmadı.';

  @override
  String get connectionAddTitle => 'Bağlantı ekle';

  @override
  String get connectionTypeLabel => 'Bağlantı türü';

  @override
  String get connectionHandleLabel => 'Kullanıcı adı';

  @override
  String get connectionDomainLabel => 'Alan adı';

  @override
  String get connectionHandlePlaceholder => 'kullaniciadi.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'ornek.com';

  @override
  String get connectionAlreadyExists => 'Bu bağlantı zaten mevcut.';

  @override
  String get connectionConnectBluesky => 'Bluesky ile Bağlan';

  @override
  String get connectionContinue => 'Devam et';

  @override
  String get connectionVerifyTitle => 'Bağlantıyı doğrula';

  @override
  String get connectionVerifyInstructions =>
      'Alan adı sahipliğini kanıtlamak için aşağıdaki kaydı kullanın.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT kaydı';

  @override
  String get connectionDnsHostLabel => 'Ana bilgisayar';

  @override
  String get connectionDnsValueLabel => 'Değer';

  @override
  String get connectionCopyHost => 'Sunucuyu kopyala';

  @override
  String get connectionCopyValue => 'Değeri kopyala';

  @override
  String get connectionCopied => 'Kopyalandı!';

  @override
  String get connectionTokenFileTitle => 'Belirteç dosyasını sun';

  @override
  String get connectionTokenFileDescription =>
      '**fluxer-verification** dosyasını indirip **.well-known** klasörünüze yerleştirin, böylece alan adını doğrulayabiliriz.';

  @override
  String get connectionTokenFileDownload =>
      'fluxer-verification dosyasını indir';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Dosya, **$dnsUrl** adresinden alacağımız doğrulama token\'ını içerir.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'fluxer-verification\'ı kaydet';

  @override
  String get connectionVerifyButton => 'Doğrula';

  @override
  String get connectionBack => 'Geri';

  @override
  String get connectionEditTitle => 'Bağlantıyı düzenle';

  @override
  String get connectionEditDescription =>
      'Bu bağlantıyı profilinizde kimlerin görebileceğini seçin.';

  @override
  String get connectionVisibilityEveryone => 'Herkes';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Bu bağlantıyı profilinizde herkesin görmesine izin ver';

  @override
  String get connectionVisibilityFriends => 'Arkadaşlar';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Arkadaşlarınızın bu bağlantıyı görmesine izin ver';

  @override
  String get connectionVisibilityCommunityMembers => 'Topluluk üyeleri';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Üyesi olduğunuz topluluklardaki üyelerin bu bağlantıyı görmesine izin ver';

  @override
  String get connectionRemoveTitle => 'Bağlantıyı kaldır';

  @override
  String get connectionRemoveDescription =>
      'Bu bağlantıyı kaldırmak istediğinizden emin misiniz? Bu işlem geri alınamaz.';

  @override
  String get connectionRemoveConfirm => 'Kaldır';

  @override
  String get connectionsLoadError => 'Bağlantılar yüklenemedi';

  @override
  String get connectionsReorderError => 'Sıralama güncellenemedi';

  @override
  String get connectionInitiateFailed =>
      'Doğrulama başlatılamadı. Tekrar deneyin.';

  @override
  String get connectionVerifyFailed =>
      'Doğrulanamadı. DNS kaydınızı kontrol edin ve tekrar deneyin.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Bluesky yetkilendirmesi başlatılamadı.';

  @override
  String get connectionUpdateFailed => 'Bağlantı güncellenemedi';

  @override
  String get connectionRemoveFailed => 'Bağlantı kaldırılamadı';

  @override
  String get connectionTokenSavedToast => 'fluxer-verification kaydedildi';

  @override
  String get connectionTokenSaveFailedToast => 'Dosya kaydedilemedi';

  @override
  String get connectionEnterHandle => 'Bir Bluesky kullanıcı adı girin.';

  @override
  String get connectionEnterDomain => 'Bir alan adı girin.';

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
  String get lookAndFeelThemeSectionTitle => 'Tema';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Sistem, koyu, kömür veya açık görünüm arasında seçim yapın.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Yüksek dinamik aralık';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'HDR görüntülerinin HDR özellikli monitörlerde nasıl görüntüleneceğini kontrol edin.';

  @override
  String get lookAndFeelHdrFullName => 'Tam dinamik aralık';

  @override
  String get lookAndFeelHdrFullDescription =>
      'HDR görüntüleri tam parlaklık ve renk aralığında gösterin.';

  @override
  String get lookAndFeelHdrStandardName => 'Standart aralık';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'HDR görüntüleri standart aralığa ton eşleyerek en yüksek parlaklığı azaltın.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Yüksek dinamik aralıklı ekran modu';

  @override
  String get lookAndFeelThemeDark => 'Koyu tema';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Koyu (eski) tema';

  @override
  String get lookAndFeelThemeCoal => 'Kömür teması';

  @override
  String get lookAndFeelThemeLight => 'Açık tema';

  @override
  String get lookAndFeelThemeSystem => 'Sistem teması';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Temayı tüm cihazlarda senkronize et';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Etkinleştirildiğinde, tema değişiklikleri tüm cihazlarınıza eşitlenir. Devre dışı bırakıldığında, bu cihaz kendi tema ayarını kullanır.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Sistem teması, bu cihazdaki sistem tercihlerinizi izlemek için eşitlemeyi otomatik olarak devre dışı bırakır.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Tema hesabınıza eşitlenemedi. Lütfen tekrar deneyin.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Tema renkleri';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Bu cihaz için tema renklerini tek tek özelleştirin.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return '$mode düzenleniyor';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Theme Studio senkronizasyonu';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Theme Studio renklerini kullan';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Açıkken, masaüstündeki Theme Studio\'da yapılan renk değişiklikleri bu cihazda da uygulanır. Kapalıyken bu cihaz kendi renklerini korur.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Renk değişikliklerini Theme Studio\'ya gönder';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Açıkken, burada değiştirdiğiniz renkler diğer cihazlarınızdaki Theme Studio ile senkronize edilir. Kapalıyken masaüstündeki Theme Studio kendi renklerini korur.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Masaüstündeki Theme Studio renk değişiklikleri bu cihazda uygulanmayacak.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Temel renkler';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Ayarlı bir sohbet duvar kağıdınız varsa bu rengi görmezsiniz.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return '$mode için tüm renkleri sıfırla';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Tema renkleri sıfırlansın mı?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Bu işlem, bu cihazda $mode için özel renk ayarlarınızı kaldırır.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Marka ve düğmeler';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Sohbet ve mesajlar';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Kenar çubukları ve gezinme';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Metin';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Üst bilgiler';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Durum';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Gömülü içerikler ve bahsetmeler';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Vurgular ve uyarılar';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Yüzeyler ve kontroller';

  @override
  String get lookAndFeelChatFontScalingTitle =>
      'Sohbet yazı tipi ölçeklendirmesi';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Sohbet alanındaki yazı tipi boyutunu ayarlayın.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Sohbet yazı tipi boyutu';

  @override
  String get lookAndFeelAppZoomTitle => 'Uygulama yakınlaştırma düzeyi';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Uygulamanın yakınlaştırma düzeyini ayarlayın.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Sohbet Duvar Kağıdı';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Sohbet için bir arka plan seçin. Bu, bu cihazda kalır.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Bu ayar bu cihazda kalır';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Sohbet duvar kağıdı yalnızca bu cihazda kaydedilir ve diğer cihazlarla eşitlenmez.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Varsayılan';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Özel resim';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Yıldız alanı';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Renk $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Gradyan $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Duvar kağıdını karart';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Bu görsel duvar kağıdı olarak ayarlanamadı.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Mesajlar';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Sohbet kanallarında mesajların nasıl görüntüleneceğini seçin.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Mesaj grupları arası boşluk';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'Mesaj görüntüleme modu';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Rahat';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Mesajlar arasında net görsel ayrım sağlayan geniş düzen.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Yoğun';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Minimum boşlukla görünen mesaj sayısını en üst düzeye çıkarır.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Kullanıcı avatarlarını gizle';

  @override
  String get lookAndFeelInterfaceTitle => 'Arayüz';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Arayüz öğelerini ve davranışlarını özelleştirin.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Kanal listesi yazma göstergeleri';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Bir kanalda biri yazarken kanal listesinde yazma göstergelerinin nasıl görüneceğini seçin.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Yazıyor göstergesi + avatarlar';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Kanal listesinde kullanıcı avatarlarıyla yazıyor göstergesini göster';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Yalnızca yazıyor göstergesi';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Yalnızca yazıyor göstergesini göster (avatarsız)';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Gizli';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Kanal listesinde yazıyor göstergesini gösterme';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Seçili kanalda yazmayı göster';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Devre dışı bırakıldığında (varsayılan), yazma göstergeleri görüntülemekte olduğunuz kanalda görünmez.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'genel';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Klavye ipuçları';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Klavye kısayolu ipuçlarının araç ipuçlarında görünüp görünmeyeceğini kontrol edin.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Araç ipuçlarında klavye ipuçlarını gizle';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Etkinleştirildiğinde, kısayol rozetleri araç ipucu açılır pencerelerinde gizlenir.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Sunucu kenar çubuğu';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Doğrudan mesajların sunucu kenar çubuğunda nasıl görüntüleneceğini yapılandırın.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count topluluk, akı kapasitörü arızası nedeniyle geçici olarak kullanılamıyor.',
      one:
          '$count topluluk, akı kapasitörü arızası nedeniyle geçici olarak kullanılamıyor.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Topluluk geçici olarak kullanılamıyor';

  @override
  String get guildUnavailableDescription =>
      'Bir şeyler ters gitti. Üzerinde çalışıyoruz.';

  @override
  String get guildNotFoundTitle => 'Aradığınız topluluk bu değil.';

  @override
  String get guildNotFoundDescription =>
      'Aradığınız topluluk silinmiş olabilir veya erişim izniniz olmayabilir.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName şu anda yalnızca $productName çalışanlarına açık';
  }

  @override
  String get guildNavbarTemporarilyUnavailable =>
      'geçici olarak kullanılamıyor';

  @override
  String get lookAndFeelCollapseDMsLabel => 'DM\'leri Klasöre Daralt';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Etkinleştirildiğinde, sunucu kenar çubuğundaki okunmamış DM\'ler $productName düğmesindeki bir klasöre daraltılır. Klasörü genişletmek veya daraltmak için DM\'ler sayfasındayken $productName düğmesine tıklayın.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Toplulukları son kanalınızda aç';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Bir topluluğa dokunduğunuzda doğrudan orada son görüntülediğiniz kanala gidersiniz. Kanal listesini görmek için sağa kaydırın.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Kanal listesi';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Kanal listelerindeki sessize alınmış kanallar için okunmamış gösterge davranışını kontrol edin.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Sessize alınmış kanallarda okunmamış göstergesini göster';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Etkinleştirildiğinde, sessize alınmış kanallar sol tarafta soluk bir okunmamış göstergesi gösterir. Bahsedilenler bu ayardan bağımsız olarak görünmeye devam eder.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Şu an aktif';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Şimdi Aktif\'in uygulama genelinde nasıl görüneceğini kontrol edin.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Ana ekranda şu an aktif bölümünü göster';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Sesli sohbette aktif olan arkadaşları öne çıkarmak için ana ekranda şu an aktif bölümünü gösterin. Bir önizleme, kanal bağlamı, kimlerin zaten orada olduğunu ve hızlıca katılmanın bir yolunu göreceksiniz.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favoriler';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Uygulama genelinde favorilerin görünürlüğünü kontrol edin.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Favorileri etkinleştir';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Etkinleştirildiğinde, kanalları favorilerinize ekleyebilir ve bunlar Favoriler bölümünde görünür. Devre dışı bırakıldığında, favorilerle ilgili tüm kullanıcı arayüzü öğeleri (düğmeler, menü öğeleri) gizlenir. Mevcut favorileriniz korunacaktır.';

  @override
  String get favoritesTitle => 'Favoriler';

  @override
  String get favoritesEmptyTitle => 'Henüz favori yok';

  @override
  String get favoritesEmptyDescription =>
      'Kanalları sohbet başlığından yıldızlayarak burada tutun.';

  @override
  String get favoritesWelcomeTitle => 'Favorilere hoş geldiniz';

  @override
  String get favoritesWelcomeDescription =>
      'Sevdiğiniz kanallara, DM\'lere ve gruplara hızlı erişim için kişisel alanınız. Buraya eklemek için herhangi bir kanaldaki yıldıza basın.';

  @override
  String get favoritesWelcomeTip =>
      'Size göre değil mi? İstediğiniz zaman kapatın.';

  @override
  String get favoritesDisableButton => 'Favorileri devre dışı bırak';

  @override
  String get favoritesAddedToast => 'Favorilere eklendi';

  @override
  String get favoritesRemovedToast => 'Favorilerden kaldırıldı';

  @override
  String get favoritesHiddenToast => 'Favoriler gizlendi';

  @override
  String get favoritesMute => 'Favorileri sessize al';

  @override
  String get favoritesUnmute => 'Favorileri sessizden çıkar';

  @override
  String get favoritesHeaderMenu => 'Favoriler menüsü';

  @override
  String get favoritesCreateCategory => 'Kategori oluştur';

  @override
  String get favoritesCategoryNameLabel => 'Kategori adı';

  @override
  String get favoritesHideMutedChannels => 'Sessize alınmış kanalları gizle';

  @override
  String get favoritesShowMutedChannels => 'Sessize alınmış kanalları göster';

  @override
  String get favoritesSetNickname => 'Takma ad belirle';

  @override
  String get favoritesNicknameLabel => 'Takma ad';

  @override
  String get favoritesSaveNickname => 'Takma adı kaydet';

  @override
  String get favoritesMoveToCategory => 'Kategoriye taşı';

  @override
  String get favoritesUncategorized => 'Kategorisiz';

  @override
  String get favoritesOtherCategory => 'Diğer';

  @override
  String get favoritesRemoveFromFavorites => 'Favorilerden kaldır';

  @override
  String get favoritesAddToFavorites => 'Favorilere ekle';

  @override
  String get favoritesAddToSavedMedia => 'Kayıtlı medyaya ekle';

  @override
  String get favoritesRemoveFromSavedMedia => 'Kayıtlı medyadan kaldır';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'Yalnızca URL\'den kaydedilen GIF favorilerine ekle';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'Yalnızca URL\'den kaydedilen GIF favorilerinden kaldır';

  @override
  String get savedMediaAddTitle => 'Kayıtlı medyaya ekle';

  @override
  String get savedMediaFormNameLabel => 'Ad';

  @override
  String get savedMediaFormNameHint => 'Harika medyam';

  @override
  String get savedMediaFormAltTextLabel => 'Alternatif metin';

  @override
  String get savedMediaFormAltTextHint => 'Medyayı açıklayın';

  @override
  String get savedMediaFormTagsLabel => 'Etiketler';

  @override
  String get savedMediaFormTagsHint => 'komik, tepki, iş';

  @override
  String get savedMediaSaveError => 'Kaydedilen medya güncellenemedi.';

  @override
  String get savedMediaNameRequired => 'Ad gerekli.';

  @override
  String get savedMediaEdit => 'Düzenle';

  @override
  String get savedMediaEditTitle => 'Kayıtlı medyayı düzenle';

  @override
  String get savedMediaDeleteTitle => 'Kayıtlı medyayı sil';

  @override
  String savedMediaDeleteConfirm(String name) {
    return '“$name” kayıtlı medyanızdan kaldırılsın mı?';
  }

  @override
  String get savedMediaDeleteFailed => 'Kayıtlı medya silinemedi.';

  @override
  String get savedMediaSearchHint => 'Kayıtlı medyada ara';

  @override
  String get savedMediaUnavailableTitle => 'Kayıtlı medya kullanılamıyor';

  @override
  String get savedMediaUnavailableBody => 'Birazdan tekrar deneyin.';

  @override
  String get savedMediaEmptyTitle => 'Kayıtlı medya yok';

  @override
  String get savedMediaEmptyBody =>
      'Burada görmek için mesajlardaki medyayı kaydedin.';

  @override
  String get savedMediaNoResultsTitle => 'Sonuç bulunamadı';

  @override
  String get savedMediaNoResultsBody =>
      'Farklı bir arama terimi veya filtre deneyin.';

  @override
  String get savedMediaFilterAll => 'Tümü';

  @override
  String get savedMediaFilterImages => 'Görseller';

  @override
  String get savedMediaFilterVideos => 'Videolar';

  @override
  String get savedMediaFilterAudio => 'Ses';

  @override
  String get savedMediaFilterGifs => 'GIF\'ler';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'GIF favorilerini nasıl kaydetmeliyiz?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'Yıldızlı GIF\'leri yalnızca URL olarak favorilere kaydedebilir veya medyaya yükleyebilirsiniz. Kullanımınıza en uygun olanı seçin. Ayarlar > Gelişmiş > Medya bölümünden istediğiniz zaman değiştirebilirsiniz.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'URL tabanlı favoriler (varsayılan): cihazlarınız arasında eşitlenir, yükleme yapmaz, kayıtlı medyalarınızdan sayılmaz. Orijinal medya barındırıcısı tarafından kaldırılırsa kaybolabilir.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'Kaydedilen medya: yüklenebilir, etiketlenebilir, aranabilir ve kalıcıdır, ancak kayıtlı medya limitinizden düşülür.';

  @override
  String get gifFavoriteFirstTimeHint => 'Yalnızca bir kez soracağız.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly => 'Yalnızca URL kullan (önerilir)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia => 'Kaydedilen medyayı kullan';

  @override
  String get favoritesHideConfirmTitle => 'Favorileri gizle';

  @override
  String get favoritesHideConfirmDescription =>
      'Bu işlem, düğmeler ve menü öğeleri dahil olmak üzere favorilerle ilgili tüm kullanıcı arayüzü öğelerini gizleyecektir. Mevcut favorileriniz korunacak ve Ayarlar > Gelişmiş > Görünüm\'den istediğiniz zaman yeniden etkinleştirilebilecektir.';

  @override
  String get favoritesDirectMessageSubtitle => 'Doğrudan mesaj';

  @override
  String get messagesMediaDisplayGroupTitle => 'Görüntüleme';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Mesajların, medyaların ve diğer içeriklerin nasıl görüntüleneceğini kontrol edin.';

  @override
  String get messagesMediaMediaGroupTitle => 'Medya';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Medya boyutu tercihlerini ve düğmelerini özelleştirin.';

  @override
  String get messagesMediaInputGroupTitle => 'Giriş';

  @override
  String get messagesMediaInputGroupDescription =>
      'Mesaj girdi ayarlarını özelleştirin.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Kenar çubuğu';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Topluluk kenar çubuğunun nasıl görüntüleneceğini yapılandırın.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Sessize alınmış kanalları varsayılan olarak gizle';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Yeni topluluklara katıldığınızda kenar çubuğundaki sessize alınmış kanalları otomatik olarak gizleyin';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Sessize alınmış kanallar varsayılan olarak gizlensin mi?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Katıldığınız yeni topluluklarda sessize alınmış kanallar otomatik olarak gizlenecek. Bu ayarı mevcut tüm topluluklarınıza da uygulamak ister misiniz?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Sessize alınmış kanallar varsayılan olarak gizlenmesin mi?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Katıldığınız yeni topluluklarda artık sessize alınmış kanallar otomatik olarak gizlenmeyecek. Mevcut tüm topluluklarınızdaki sessize alınmış kanalları da göstermek ister misiniz?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Tüm topluluklara uygula';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Tüm topluluklarda göster';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Yalnızca yeni topluluklar';

  @override
  String get messagesMediaDisplaySectionTitle => 'Medya gösterimi';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Resimlerin, videoların ve diğer medyaların nasıl gösterileceğini kontrol edin. Tüm medya yeniden boyutlandırılır ve dönüştürülür. Önizlemeye sıkıştırılamayan aşırı büyük dosyalar, bu ayarlardan bağımsız olarak yerleştirilmez.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Sohbete bağlantı olarak gönderildiğinde';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Doğrudan $productName uygulamasına yüklendiğinde';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Bağlantı önizlemeleri';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Web sitesi bağlantılarının sohbet içinde nasıl önizleneceğini kontrol edin';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Gömülü içerikleri göster ve web sitesi bağlantılarını önizle';

  @override
  String get messagesMediaReactionsSectionTitle => 'Tepkiler';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Mesajlardaki emoji tepkilerini yapılandırın';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Mesajlarda emoji tepkilerini göster';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Spoiler içeriği';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Gizli içeriğin nasıl görüntüleneceğini kontrol edin';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Gizli içeriği göster';

  @override
  String get messagesMediaSpoilersOnClickName => 'Tıklayınca';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Tıklandığında spoiler içeriğini göster';

  @override
  String get messagesMediaSpoilersIfModeratorName => 'Yönettiğim kanallarda';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      '\"Mesajları Yönet\" izniniz olan kanallarda gizli içeriği her zaman göster';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Her zaman';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Spoiler içeriğini her zaman göster';

  @override
  String get messagesMediaSizeSectionTitle => 'Medya Boyutu Tercihleri';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Gömülü ve eklenmiş medyanın maksimum görüntüleme boyutunu özelleştirin. Daha küçük boyutlar daha az ekran alanı kullanırken, daha büyük boyutlar daha fazla ayrıntı gösterir.';

  @override
  String get messagesMediaSizeEmbedLabel =>
      'Bağlantılardan gelen medya (gömülü)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Yüklenen ekler';

  @override
  String get messagesMediaSizeCompactName => 'Kompakt (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Daha küçük medya boyutu';

  @override
  String get messagesMediaSizeComfortableName => 'Rahat (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Daha fazla ayrıntıya sahip daha büyük medya boyutu';

  @override
  String get messagesMediaGifsSectionTitle => 'GIF Davranışı';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Sohbete GIF\'lerin nasıl ekleneceğini kontrol edin';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Seçildiğinde GIF\'leri otomatik gönder';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Kamera yüklemeleri';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Uygulama içi kamerayla çekilen fotoğraf ve videoların cihazınızda saklanıp saklanmayacağını seçin';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => 'Cihaza kaydet';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'İfade otomatik tamamlama (iki nokta üst üste otomatik tamamlama)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'İki nokta üst üste yazdığınızda ifade otomatik tamamlama\'da neyin görüneceğini kontrol edin. Tercihlerinize uyacak şekilde hangi önerilerin görüneceğini özelleştirin.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'İfade otomatik tamamlama özelliğinde varsayılan emojileri göster';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'İfade otomatik tamamlama özelliğinde özel emojileri göster';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'İfade otomatik tamamlama özelliğinde çıkartmaları göster';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'Kayıtlı medyayı ifade otomatik tamamlamada göster';

  @override
  String get accessibilitySaturationTitle => 'Doygunluk';

  @override
  String get accessibilityVisualGroupTitle => 'Görsel';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Bağlantıların her zaman altını çiz';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Görsellerde alternatif metni göster';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Mevcut olduğunda resimlerin altında alternatif metin göster.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Üstü çizili metni soluklaştır';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'DM mesaj önizlemeleri';

  @override
  String get accessibilityDmMessagePreviewModeLabel => 'DM mesaj önizleme modu';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Tüm mesajlar';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Tüm DM sohbetleri için mesaj önizlemelerini göster';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Yalnızca okunmamış DM\'ler';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Yalnızca okunmamış mesajları olan DM\'ler için mesaj önizlemelerini göster';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Yok';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'DM listesinde mesaj önizlemelerini gösterme';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Ekran okuyucu';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Ekran okuyucularla $productName ayarlarını kontrol edin.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Yeni mesajları duyur';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Ekran okuyucuların açık kanala yeni mesajlar geldiğinde bunları duyurmasını sağlayın. Bildirim sesleri etkilenmez.';

  @override
  String get accessibilityTtsGroupTitle => 'Metin okuma';

  @override
  String get accessibilityTtsGroupDescription =>
      'Konuşulan metin için bir hız seçin.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel => 'Konuşma oynatma hızı';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Örnek oynat';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Örneği sustur';

  @override
  String get accessibilityPreviewButtonLabel => 'Önizleme düğmesi';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Bağlantılar şu şekilde görünür: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Önizleme Kullanıcısı';

  @override
  String get accessibilityKeyboardGroupTitle => 'Klavye';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Sohbet metin alanında odak halkasını göster';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Esc tuşu klavye modundan çıkar';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Bağlam menüsü kısayollarını göster';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Aramaları başlatmadan önce onayla';

  @override
  String get accessibilityAnimationGroupTitle => 'Animasyon';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Azaltılmış hareket açık, bu nedenle içerik animasyonları varsayılan olarak duraklatıldı. Yine de oynatmaya devam etmek için bunlardan herhangi birini tekrar açabilirsiniz.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Hareketli emojileri oynat';

  @override
  String get accessibilityAutoPlayGifsMobileLabel => 'GIF\'leri otomatik oynat';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return '$productName odaklandığında GIF\'leri otomatik oynat';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Azaltılmış harekete rağmen oynatılıyor.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Azaltılmış hareket nedeniyle duraklatıldı. Animasyonlu emojilerin oynatılmaya devam etmesi için açın.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Azaltılmış hareket nedeniyle duraklatıldı. GIF\'lerin oynatılmaya devam etmesi için açın.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Çıkartma animasyonları';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Çıkartma animasyonu tercihi';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Her zaman canlandır';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Çıkartmalar her zaman hareketli olur';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Etkileşimde canlandır';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Çıkartmalar, üzerlerine bastığınızda hareket eder';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Çıkartmalar, üzerlerine geldiğinizde veya onlarla etkileşim kurduğunuzda hareket eder';

  @override
  String get accessibilityStickerNeverAnimateName => 'Asla canlandırma';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Çıkartmalar asla hareket etmez';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Azaltılmış harekete rağmen her zaman animasyonlu.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Azaltılmış hareket, çıkartmaların yalnızca etkileşim üzerine canlanmasını sağlar. Geçersiz kılmak için her zaman canlandır seçeneğini belirleyin.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'Pil ömrünü korumak için mobil cihazlarda etkileşimde animasyon varsayılan olarak açıktır.';

  @override
  String get accessibilityMotionGroupTitle => 'Hareket';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Azaltılmış hareket ayarını sistemle senkronize et';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Bu cihazın sistem azaltılmış hareket tercihini kullanın veya aşağıdan özelleştirin.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Hareketi azalt';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Animasyonları ve geçişleri devre dışı bırakın. Şu anda sistem ayarınız tarafından kontrol ediliyor.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Uygulama genelindeki animasyonları ve geçişleri devre dışı bırakın.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Hareketli emojiler, GIF\'ler ve çıkartmalar Animasyon sekmesinde kontrolünüz altında kalır.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Arama başlatılsın mı?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Bu aramayı başlatmak istediğinizden emin misiniz?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Aramayı başlat';

  @override
  String get accessibilityTtsSampleDescription =>
      'Seçtiğiniz hızda okunan örnek satırı dinleyin.';

  @override
  String get accessibilityTtsSampleText =>
      'Doktor, ben gelecekten geliyorum. Senin icat ettiğin bir zaman makinesiyle buraya geldim. Şimdi, 1985 yılına geri dönmek için yardımına ihtiyacım var.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Bu cihazda konuşma sentezi kullanılamıyor.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Konuşma oynatılamadı. Tekrar deneyin veya ses çıkışının çalıştığından emin olun.';

  @override
  String get ttsSubstitutionUnknownUser => 'bilinmeyen kullanıcı';

  @override
  String get ttsSubstitutionUnknownRole => 'bilinmeyen rol';

  @override
  String get ttsSubstitutionUnknownChannel => 'bilinmeyen kanal';

  @override
  String get ttsSubstitutionCodeBlock => 'kod bloğu';

  @override
  String get ttsSubstitutionSpoiler => 'spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return '$emojiName emojisi';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return '$commandName komutu';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName dedi ki: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return '$replyAuthorName adlı kişiye yanıt olarak, $authorName dedi ki: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'bir çıkartma gönderdi';

  @override
  String get ttsSentAttachment => 'bir ek gönderdi';

  @override
  String ttsSentAttachments(int count) {
    return '$count ek gönderme';
  }

  @override
  String get ttsSentEmbed => 'bir yerleştirme gönderdi';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author $summary gönderdi';
  }

  @override
  String get dmListSentAnAttachment => 'Bir ek gönderdi';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username bu kanala bir mesaj sabitledi.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username, $userName kişisini gruba ekledi.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username gruba birini ekledi.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username gruptan ayrıldı.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username, $userName kişisini gruptan çıkardı.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username gruptan birini çıkardı.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username kanalın adını $newName olarak değiştirdi.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username kanal adını değiştirdi.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username kanal simgesini değiştirdi.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username bir arama başlattı.';
  }

  @override
  String get systemCallJoinTheCall => 'Aramaya katıl';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username adlı kişi, $duration süren bir çağrı başlattı.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return '$username adlı kişiden gelen ve $duration süren bir aramayı kaçırdınız.';
  }

  @override
  String systemCallMissed(String username) {
    return '$username adlı kişiden gelen çağrıyı kaçırdınız.';
  }

  @override
  String get systemCallDurationFewSeconds => 'birkaç saniye';

  @override
  String get systemCallDurationMinute => 'bir dakika';

  @override
  String get systemCallDurationOneYear => '1 yıl';

  @override
  String get systemCallDurationOneMonth => '1 ay';

  @override
  String get systemCallDurationOneWeek => '1 hafta';

  @override
  String get systemCallDurationOneDay => '1 gün';

  @override
  String get systemCallDurationOneHour => '1 saat';

  @override
  String systemCallDurationYears(int count) {
    return '$count yıl';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count ay';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count hafta';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count gün';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count saat';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count dakika';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Bu mesajı görüntülemek için $productName uygulamasını güncelleyin.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Ses bağlantısı onayı';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bu sesli kanala zaten $count başka cihazdan bağlısınız. Ne yapmak istersiniz?',
      one:
          'Bu sesli kanala zaten $count başka cihazdan bağlısınız. Ne yapmak istersiniz?',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Bu cihaza geç';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Sadece katıl (diğer bağlantıları koru)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Hiçbir şey yapma, katılmak istemiyorum';

  @override
  String get voiceJoinFailedTitle => 'Sesli sohbete katılamadık';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Diğer cihazlarınızla bağlantı kurulamadı. Bir süre sonra tekrar deneyin.';

  @override
  String get voiceChannelJoin => 'Sesli kanala katıl';

  @override
  String get voiceCallJoin => 'Aramaya katıl';

  @override
  String get voiceChannelJoinConnect => 'Sese bağlan';

  @override
  String get voiceChannelNoConnectPermission =>
      'Bu sesli kanala katılma izniniz yok';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Mikrofon, kamera ve ekran paylaşımı içeriği uçtan uca şifrelenmiştir.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Mikrofon, kamera ve ekran paylaşımı içeriği uçtan uca şifrelenmiştir.';

  @override
  String get voiceChannelE2eeBroken =>
      'Bu sesli kanalda desteklenmeyen bir katılımcı olduğu için uçtan uca şifreleme kullanılamıyor.';

  @override
  String get voiceCallE2eeBroken =>
      'Bu aramada desteklenmeyen bir katılımcı olduğu için uçtan uca şifreleme kullanılamıyor.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Bu şifreli aramaya katılmadan önce bu istemci güncellenmelidir.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Mikrofonunuz başlatılamadı. Aramada kalmaya devam ediyorsunuz.';

  @override
  String get voiceChannelStatusConnecting => 'Bağlanıyor…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Mobil cihaz';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Masaüstü cihaz';

  @override
  String get voiceParticipantTooltipCommunityMuted =>
      'Topluluk tarafından sessize alındı';

  @override
  String get voiceParticipantTooltipMuted => 'Sessize alındı';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Topluluk tarafından sesi kapatıldı';

  @override
  String get voiceParticipantTooltipDeafened => 'Sağırlaştırıldı';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Bağlantı: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count katılımcı',
      one: '$count katılımcı',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Ayrıl';

  @override
  String get voiceControlMute => 'Sesi Kapat';

  @override
  String get voiceControlUnmute => 'Sesi Aç';

  @override
  String get voiceControlDeafen => 'Sağırlaştır';

  @override
  String get voiceControlUndeafen => 'Sağırlaştırmayı kaldır';

  @override
  String get voiceControlVideo => 'Video';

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
  String get voiceControlFlipCamera => 'Kamerayı çevir';

  @override
  String get voiceControlScreenShare => 'Ekran paylaşımı';

  @override
  String get voiceScreenShareNotificationText => 'Ekranınızı paylaşıyorsunuz.';

  @override
  String get voiceControlDisconnect => 'Bağlantıyı kes';

  @override
  String get voiceInChat => 'Sesli sohbette';

  @override
  String get voiceConnectionFailed => 'Bağlantı başarısız oldu';

  @override
  String get voiceConnectionRetry => 'Tekrar dene';

  @override
  String get voiceConnectionDismiss => 'Kapat';

  @override
  String get voiceCallControlsSheetLabel => 'Sesli arama kontrolleri';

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
  String get voiceConnectionDisconnected => 'Bağlantı kesildi';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: ${currentLatency}ms';
  }

  @override
  String get voiceMeasuringLatency => 'Gecikme ölçülüyor...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return '$channelSourceLabel adlı kanala atla';
  }

  @override
  String get shellResizeSidebar => 'Kenar çubuğunu yeniden boyutlandır';

  @override
  String get voiceConnectionTitle => 'Ses bağlantısı';

  @override
  String get voiceConnectionAdvancedStats => 'Gelişmiş';

  @override
  String get voiceShowCallAvatars => 'Arama avatarlarını göster';

  @override
  String get voiceShowConnectionId => 'Bağlantı kimliğini göster';

  @override
  String get voiceAudioProcessing => 'Ses işleme';

  @override
  String get voiceConnectionSessionSection => 'Oturum';

  @override
  String get voiceConnectionDurationLabel => 'Süre';

  @override
  String get voiceConnectionParticipantsLabel => 'Katılımcılar';

  @override
  String get voiceConnectionNetworkSection => 'Ağ';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Titreşim';

  @override
  String get voiceConnectionSendLabel => 'Gönder';

  @override
  String get voiceConnectionReceiveLabel => 'Alınan';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes dk $seconds sn';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency ms';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter ms';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth kbps';
  }

  @override
  String get userAreaMuteMicrophone => 'Mikrofonun sesini kapat';

  @override
  String get userAreaUnmuteMicrophone => 'Mikrofonun sesini aç';

  @override
  String get userAreaUserSettings => 'Kullanıcı ayarları';

  @override
  String get voiceParticipantMenuViewProfile => 'Profili görüntüle';

  @override
  String get voiceParticipantMenuReport => 'Bildir';

  @override
  String get voiceParticipantMenuFocus => 'Bu kişiye odaklan';

  @override
  String get voiceParticipantMenuUnfocus => 'Odağı kaldır';

  @override
  String get voiceParticipantMenuCommunityMute => 'Topluluk sessize alma';

  @override
  String get voiceParticipantMenuCommunityDeafen => 'Topluluk sağırlaştırması';

  @override
  String get voiceParticipantMenuUserVolume => 'Kullanıcı sesi';

  @override
  String get voiceParticipantMenuStreamVolume => 'Yayın sesi';

  @override
  String get voiceParticipantMenuStopStreaming => 'Yayını durdur';

  @override
  String get voiceControlChat => 'Sohbet';

  @override
  String get voiceCallViewModeLabel => 'Görünüm';

  @override
  String get voiceCallViewModeGrid => 'Kare';

  @override
  String get voiceCallViewModeFocus => 'Odak';

  @override
  String get voicePanelSettingsSectionTitle => 'Ses ayarları';

  @override
  String get voicePanelUseEarpieceLabel => 'Ahizeyi kullan';

  @override
  String get voiceOutputRouteSpeaker => 'Hoparlör';

  @override
  String get voiceOutputRouteEarpiece => 'Ahize';

  @override
  String get voiceOutputRouteHeadset => 'Kulaklık';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Ses çıkışını değiştir';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Yalnızca videoları göster';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Yalnızca kamerası açık olan katılımcıları göster.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Kendi kameramı göster';

  @override
  String get voicePrioritizeSpeakersLabel => 'Konuşmacılara öncelik ver';

  @override
  String get voiceTextChatShow => 'Sohbeti göster';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count okunmamış mesaj',
      one: '$count okunmamış mesaj',
    );
    return '$_temp0 ile sohbeti göster';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Video için kamera izni gereklidir.';

  @override
  String get voiceMicPermissionRequired =>
      'Bu aramada sesinizi açmak için mikrofon erişimine izin verin.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Ekran paylaşımı başlatılamadı. Lütfen tekrar deneyin.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Ekran paylaşımı izni reddedildi.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Bu cihazda ekran paylaşımı mevcut değil.';

  @override
  String get voiceWatchStream => 'Yayını izle';

  @override
  String get voiceStopWatching => 'İzlemeyi durdur';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Mevcut akışı izlemeyi durdur';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Tam ekran';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Tam ekrandan çık';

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
    return 'Yakınlaştırma $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Yayın yapıyorsunuz';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Akışınız katılımcılar için yayında.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Engellediğiniz birinin videosu';

  @override
  String get voiceLiveBadge => 'Canlı';

  @override
  String get dmVoiceViewCall => 'Aramayı görüntüle';

  @override
  String get dmVoiceCallFullScreen => 'Tam ekran';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Görüşmeyi tam ekranda aç';

  @override
  String get dmVoiceStripStatusConnecting => 'Bağlanıyor…';

  @override
  String get dmVoiceStripStatusInCall => 'Aramada';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Sesli arama';

  @override
  String get dmVoiceCallBarConnecting => 'Bağlanıyor…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Doğrudan görüşme';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Grup görüşmesi';

  @override
  String get dmVoiceCallBarIssueFallback => 'Ses sorunu';

  @override
  String get dmVoiceFullscreenTitle => 'Sesli';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Ses bağlandı';

  @override
  String get notificationsPageTitle => 'Bildirimler';

  @override
  String get notificationsFilterUnreads => 'Okunmamışlar';

  @override
  String get notificationsFilterMentions => 'Bahsetmeler';

  @override
  String get notificationsBookmarksTooltip => 'Yer işaretleri';

  @override
  String get notificationsMentionFilterTooltip => 'Bahsetmeleri filtrele';

  @override
  String get notificationsMentionFiltersTitle => 'Bahsedilen filtreleri';

  @override
  String get notificationsMentionIncludeEveryone =>
      '@herkes ve @burada bahsedilenleri dahil et';

  @override
  String get notificationsMentionIncludeRoles =>
      'Rol bahsedilenlerini dahil et';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Tüm topluluk bahsetmelerini dahil et';

  @override
  String get notificationsNoUnreadTitle => 'Okunmamış mesaj yok';

  @override
  String get notificationsNoUnreadBody => 'Her şeyi gördünüz.';

  @override
  String get notificationsNoMentionsTitle => 'Yakın zamanda bahsedilmediniz';

  @override
  String get notificationsNoMentionsBody =>
      'Size yapılan tüm @bahsedilenler burada 7 gün boyunca görünecektir.';

  @override
  String get notificationsMentionsEndTitle => 'Sonuna ulaştınız';

  @override
  String get notificationsMentionsEndBody =>
      'Tüm son bahsedilenlerinizi gördünüz. Endişelenmeyin, yakında burada yenileri görünecektir.';

  @override
  String get notificationsJump => 'Git';

  @override
  String get notificationsRemoveMentionTooltip => 'Bahsetmeyi kaldır';

  @override
  String get notificationsViewAllUnread => 'Tüm okunmamışları gör';

  @override
  String get notificationsMarkAsRead => 'Okundu olarak işaretle';

  @override
  String get notificationsExpand => 'Genişlet';

  @override
  String get notificationsCollapse => 'Daralt';

  @override
  String get notificationsMessageUnavailable => 'Bu mesaj yüklenemedi.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author, $place içinde sizden bahsetti:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author, $place içinde size yanıt verdi:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author sizden bahsetti:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author size yanıt verdi:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Yanıt gönder';

  @override
  String get notificationsRecentActivity => 'Son etkinlikler';

  @override
  String get notificationsRemoveNotification => 'Bildirimi kaldır';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining karakter kaldı';
  }

  @override
  String get characterCounterTooLong => 'Mesaj çok uzun';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Mesajlar en fazla $maxLengthString karakter olabilir. Göndermek için bu mesajı kısaltın.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining karakter kaldı. $premiumMaxLength karaktere kadar yazmak için $productName\'ı edinin.';
  }

  @override
  String get chatMessageFailedToSend => 'Mesaj gönderilemedi';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Mesaj gönderilemedi. Seçenekler için dokunun.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Mesajınız teslim edilemedi. Bunun nedeni genellikle alıcıyla bir topluluğu paylaşmamanız veya alıcının yalnızca arkadaşlardan gelen doğrudan mesajları kabul etmesidir. Ayrıca doğrudan mesaj gizlilik ayarlarınızı $settingsPath konumunda düzenlemeniz gerekebilir.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Mesajınız gönderilemedi. Doğrudan mesaj göndermek için hesabınızı sahiplenmeniz gerekiyor.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Mesajınız gönderilemedi. Mesaj göndermek için hesabınızı sahiplenmeniz gerekiyor.';

  @override
  String get chatSendFailureContentBlocked =>
      'Mesajınız güvenlik sistemlerimiz tarafından işaretlendiği için gönderilemedi. Bunun bir hata olduğunu düşünüyorsanız lütfen destek ekibiyle iletişime geçin.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Mesajınız güvenlik sistemlerimiz tarafından işaretlendiği için gönderilemedi. Bunun bir hata olduğunu düşünüyorsanız lütfen bu kurulumun yöneticileriyle iletişime geçin.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Mesajınız, bu bağlamda izin verilmeyen yetişkinlere yönelik emojiler veya çıkartmalar içerdiği için teslim edilemedi.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Bu mesajı yalnızca siz görebilirsiniz.';

  @override
  String get chatClientSystemDismiss => 'Kapat';

  @override
  String get privacyDashboardCommunicationSection => 'İletişim';

  @override
  String get privacyDashboardProfilePrivacySection => 'Profil gizliliği';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Arkadaşlar ve doğrudan mesajlar';

  @override
  String get privacyDashboardActivitySharingSection => 'Etkinlik paylaşımı';

  @override
  String get privacyDashboardSensitiveContentSection => 'Hassas içerik';

  @override
  String get privacyDashboardDataExportSection => 'Veri dışa aktarma';

  @override
  String get privacyDashboardDataDeletionSection => 'Veri silme';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Profilinizin tamamını kimler görebilir';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Arkadaşlar ve tüm topluluklar';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Profilinizin tamamı arkadaşlarınıza ve topluluklarınızdaki herkese görünür';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Sadece arkadaşlar ve küçük topluluklar';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Profilinizin tamamı arkadaşlarınıza ve 200 veya daha az üyeli topluluklarınızın üyelerine görünür';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Sadece arkadaşlar';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Profilinizin tamamı yalnızca arkadaşlarınıza görünür';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Arkadaşlık istekleri';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Herkes';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Arkadaşların arkadaşları';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Topluluk üyeleri';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Doğrudan mesajlar';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Topluluk üyelerinden doğrudan mesajlara izin ver';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Topluluk botlarından doğrudan mesajlara izin ver';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Gelen aramalar';

  @override
  String get privacyDashboardAllowedCallers => 'İzin verilen arayanlar';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Tüm gelen aramaları engelle';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Yalnızca arkadaşlarınızın sizi arama yapmasına izin verin (önerilen)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Arkadaşlara ve seçtiğiniz ek gruplara izin ver';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Herkesin, yabancıların bile sizi arayabilmesine izin verin';

  @override
  String get privacyDashboardAdditionalGroups => 'Ek Gruplar';

  @override
  String get privacyDashboardRingBehavior => 'Zil davranışı';

  @override
  String get privacyDashboardSilentCalls => 'Herkesten sessiz aramalar';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Sizi grup sohbetlerine kimler ekleyebilir';

  @override
  String get privacyDashboardAllowedInvites => 'İzin verilen davetler';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Kimsenin sizi sormadan grup sohbetlerine eklemesine izin vermeyin';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Yalnızca arkadaşların sizi sormadan eklemesine izin verin (önerilen)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Arkadaşların ve ek olarak grupların sana eklenmesine izin ver';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Herkesin sizi sormadan grup sohbetlerine eklemesine izin verin';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Şu an aktif\'te ses etkinliği';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Ses etkinliğinizi arkadaşlarınızla paylaşın';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Ses etkinliğiniz tüm arkadaşlarınızla paylaşılsın mı?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Ses etkinliğini tüm arkadaşlarınızla paylaşmayı durdurmak istiyor musunuz?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Ses etkinliğinizi mevcut ve gelecekteki tüm arkadaşlarınızla paylaşmak üzeresiniz. Bu işlem tüm arkadaşlarınıza bir güncelleme gönderir ve 24 saat içinde tekrar değiştirilemez.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Ses etkinliğinizi mevcut ve gelecekteki tüm arkadaşlarınızla paylaşmayı durdurmak üzeresiniz. Bu işlem tüm arkadaşlarınıza bir güncelleme gönderir ve 24 saat içinde tekrar değiştirilemez.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Evet, tüm arkadaşlarımla paylaş';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Evet, paylaşmayı durdur';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return '$time sonra tekrar kullanılabilir';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Ses etkinliği paylaşımı güncellendi';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Ses etkinliği paylaşımı şu anda güncellenemedi';

  @override
  String get privacyDashboardDataExportDesc =>
      'Mesajlar ve ek URL\'leri dahil olmak üzere hesap verilerinizin indirilebilir bir arşivini oluşturun. Çoğu kişi her şeyi ister ancak kapsamı aşağıdan daraltabilirsiniz.';

  @override
  String get privacyDashboardExportMyData => 'Verilerimi dışa aktar';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'DM\'ler, grup DM\'leri ve topluluklar genelinde gönderdiğiniz mesajları kalıcı olarak kaldırın. İşlem arka planda çalışır ve tamamlandığında bir DM alırsınız.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Mesajlarımı sil';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Topluluk üyelerinden doğrudan mesajlara izin verilsin mi?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Topluluk üyelerinden gelen doğrudan mesajları engellemek ister misiniz?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Botların size doğrudan mesaj göndermesine izin verilsin mi?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Botların size doğrudan mesaj göndermesini engellemek ister misiniz?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Mevcut topluluklarınızdaki üyelerden gelen doğrudan mesajlara da izin vermek ister misiniz?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Mevcut topluluklarınızdaki üyelerden gelen doğrudan mesajları da engellemek ister misiniz?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Mevcut topluluklarınızdaki botların size doğrudan mesaj göndermesine de izin vermek ister misiniz?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Mevcut topluluklarınızdaki botları da engellemek ister misiniz?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Topluluk adına bu ayarı değiştirmek için topluluk adına uzun basın ve Gizlilik Ayarları\'nı seçin.';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'Tüm topluluklara izin ver';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Tüm topluluklar için engelle';

  @override
  String get privacyDashboardDmConfirmSkip => 'Bu adımı atla';

  @override
  String get privacyDashboardDataRequestGoBack => 'Geri dön';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Verilerimi dışa aktar';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Mesajlarımı sil';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Bunu en kısa sürede işleme alacağız. Arşiviniz hazır olduğunda bir e-posta alacaksınız.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Bunu en kısa sürede işleme alacağız. Tamamlandığında bizden bir DM alacaksınız.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Neler dahil edilsin';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Her şey';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Gönderdiğiniz tüm mesajları, hesap ayarlarınızı, üyeliklerinizi ve meta verilerinizi dışa aktarın.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Özel seçim';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Arşive hangi sohbet türlerinin, toplulukların ve zaman aralığının dahil edileceğini seçin.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Neleri dahil edeceğinizi seçin';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Hangi tür sohbetlerin temizleneceğini seçin.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Artık erişemediğim yerler';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Yalnızca ayrıldığınız veya çıkarıldığınız topluluklardaki ve grup DM\'lerindeki mesajlar silinir.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Hangi sohbetler';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Dahil edilmesini istediğiniz sohbet türlerini açıp kapatın.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Açık DM\'ler';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'Kapatılan DM\'ler';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Grup DM\'leri';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Topluluklar';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Hangi topluluklar';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Topluluk filtresi';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Seçilenler dışındakilerin tümünü dahil et';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Yalnızca seçilenler';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Şu anda hiçbir toplulukta değilsiniz.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Zaman aralığı';

  @override
  String get privacyDashboardDataRequestDateMode => 'Zaman aralığı';

  @override
  String get privacyDashboardDataRequestAllTime => 'Tüm zamanlar';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Özel aralık';

  @override
  String get privacyDashboardDataRequestStartDate => 'Başlangıç tarihi';

  @override
  String get privacyDashboardDataRequestEndDate => 'Bitiş tarihi';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Pencerenin o ucunu sınırsız bırakmak için alanlardan birini boş bırakın.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Dahil edilecek en az bir sohbet türü seçin.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Başlangıç tarihi bitiş tarihinden önce olmalı.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'İncele ve onayla';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Gönderdiğiniz tüm mesajların indirilebilir bir arşivini oluşturacağız ve hazır olduğunda size e-posta göndereceğiz. Bu e-postadaki indirme bağlantısının süresi 7 gün sonra dolar.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Aşağıdaki filtrelere uygun indirilebilir bir arşiv oluşturacağız ve hazır olduğunda size e-posta göndereceğiz. Bu e-postadaki indirme bağlantısının süresi 7 gün sonra dolar.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Aşağıdaki filtrelerle eşleşen mesajları kalıcı olarak silin. Bu işlem geri alınamaz.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Bu işlem başladıktan sonra geri alınamaz. Tamamlandığında size DM göndereceğiz.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Dışa aktarma iste';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Mesajları sil';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Kapsam';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Sohbetler';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Topluluklar';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Zaman aralığı';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Yok';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Başlangıç: $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return '$end tarihine kadar';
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
      other: '$count topluluk',
      one: '$count topluluk',
    );
    return 'Şu $_temp0 hariç hepsi';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count topluluk',
      one: '$count topluluk',
    );
    return 'Yalnızca $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Açık doğrudan mesajlar';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Kapatılan doğrudan mesajlar';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Doğrudan mesajlar (açık ve kapalı)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Grup DM\'leri';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Topluluklar';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours saat',
      one: '$hours saat',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '$minutes dakika',
    );
    return '$_temp0 ve $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours saat',
      one: '$hours saat',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '$minutes dakika',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds saniye',
      one: '$seconds saniye',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed => 'Gizlilik ayarları yüklenemedi';

  @override
  String get privacyDashboardRetry => 'Yeniden Dene';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Hassas içerik ayarları kaydedilemedi.';

  @override
  String get privacyDashboardDataRequestFailed => 'İstek tamamlanamadı.';

  @override
  String get chatMessageDeleteFailed => 'Mesaj silme başarısız';

  @override
  String get chatMessageAddReaction => 'Tepki ekle';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Bir mesaja çift dokunarak tepki ver:';

  @override
  String get doubleTapEditHint =>
      'Düzenlemek için kendi mesajınıza çift dokunun';

  @override
  String get doubleTapReactionEdit => 'Düzenle';

  @override
  String get doubleTapReactionEditTitle => 'Varsayılanı düzenle';

  @override
  String get doubleTapReactionEditSubtitle => 'Çift dokunma emojisini seçin';

  @override
  String get messagesMediaGesturesSectionTitle => 'Hareketler';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Mesajlarda çift dokunma ve kaydırmayı yapılandırın.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Tepki emojisi';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Çift dokunma tepki eklemeye ayarlıyken kullanılır.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel => 'Çift dokunma eylemi';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'Tepki ekle';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Varsayılan çift dokunma emojinizi tepki olarak ekler.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Mesajı düzenle';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Gönderdiğiniz mesajlarda düzenleyiciyi açar. Diğer mesajlar etkilenmez.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Hiçbir şey';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Çift dokunma devre dışı.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Sağdan sola kaydırma';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Kaydırarak yanıtla';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Yanıtlamak için bir mesajı kaydırın, kendi mesajlarınızı düzenlemek için basılı tutun.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Kanal ayrıntılarını göster';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Kanal ayrıntılarını yan panelde açmak için bir mesajı kaydırın veya kanal başlığına dokunun.';

  @override
  String get chatMessageEdit => 'Mesajı düzenle';

  @override
  String get chatMessageReply => 'Yanıtla';

  @override
  String get notificationReplyPlaceholder => 'Mesaj';

  @override
  String get notificationReplyFailed => 'Yanıt gönderilemedi';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Mesajlar';

  @override
  String get notificationChannelDirectMessages => 'Doğrudan mesajlar';

  @override
  String get notificationChannelForumPosts => 'Yeni forum gönderileri';

  @override
  String get notificationChannelMessagesSilent => 'Sessiz mesajlar';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Sessiz doğrudan mesajlar';

  @override
  String get notificationChannelDescription => 'Mesajlar ve uyarılar';

  @override
  String get notificationNewMessageFallback => 'Yeni mesaj';

  @override
  String get notificationLocalUserName => 'Ben';

  @override
  String get notificationGroupDmTitle => 'Grup DM';

  @override
  String get notificationUnknownSender => 'Bilinmiyor';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Attachment: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker: $name';
  }

  @override
  String get chatMessageForward => 'İlet';

  @override
  String get forwardMessageTitle => 'Mesajı ilet';

  @override
  String get forwardSearchHint => 'Kanal veya DM ara';

  @override
  String get forwardDirectMessagesSection => 'Doğrudan mesajlar';

  @override
  String get forwardCommentHint => 'Yorum ekle (isteğe bağlı)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Gönder ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Kanal bulunamadı';

  @override
  String get forwardSuccessToast => 'Mesaj iletildi';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Seçilen bir kanalda yavaş mod etkin olduğundan yorumlar kullanılamıyor.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Seçilen bir veya daha fazla kanalda yavaş modun süresinin dolması bekleniyor.';

  @override
  String get slowmodeRateLimitedTitle => 'Yavaş mod etkin';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Yavaş mod açık — başka bir mesaj göndermeden önce $duration bekle.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Yavaş mod sırasında doğrudan yükleme devre dışı bırakıldı.';

  @override
  String get shareMediaTitle => 'Şuraya gönder';

  @override
  String get shareMediaMessageHint => 'İsteğe bağlı bir mesaj ekleyin…';

  @override
  String get shareMediaSendButton => 'Gönder';

  @override
  String get shareMediaSuccessToast => 'Medya paylaşıldı';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return '$count hedefe paylaşıldı';
  }

  @override
  String get shareMediaFailedToast => 'Medya paylaşılamadı';

  @override
  String get forwardDestinationNoSendPermission => 'Buraya mesaj gönderemezsin';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Buraya bağlantı ekleyemezsin';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Buraya dosya ekleyemezsin';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Bu toplulukta mesaj gönderme devre dışı bırakıldı';

  @override
  String get forwardDestinationTimedOut => 'Bu toplulukta zaman aşımındasın';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Yavaş mod - $remaining bekle';
  }

  @override
  String get chatMessageCopyText => 'Mesajı kopyala';

  @override
  String get chatMessageCopyEmbedText => 'Gömülü Metni Kopyala';

  @override
  String get chatMessageTranslate => 'Çevir';

  @override
  String chatMessageTranslatedFrom(String language) {
    return '$language dilinden çevrildi';
  }

  @override
  String get chatMessageSeeOriginal => 'Orijinalini gör';

  @override
  String get chatMessageSeeTranslation => 'Çeviriyi gör';

  @override
  String get chatMessageTranslating => 'Çevriliyor…';

  @override
  String get chatMessageTranslateFailed => 'Bu mesaj çevrilemedi.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Bu cihazda çeviri kullanılamıyor.';

  @override
  String get chatMessageSpeak => 'Mesajı seslendir';

  @override
  String get chatMessageStopSpeaking => 'Konuşmayı durdur';

  @override
  String get chatMessagePin => 'Mesajı sabitle';

  @override
  String get chatMessageUnpin => 'Mesajın sabitlemesini kaldır';

  @override
  String get chatMessageUnpinIt => 'Sabitlemeyi kaldır';

  @override
  String get chatMessageBookmark => 'Mesajı yer işaretlerine ekle';

  @override
  String get chatMessageRemoveBookmark => 'Yer işaretini kaldır';

  @override
  String get chatMessageMarkAsUnread => 'Okunmadı olarak işaretle';

  @override
  String get chatMessageCopyMessageLink => 'Mesaj bağlantısını kopyala';

  @override
  String get chatMessageOpenLink => 'Bağlantıyı aç';

  @override
  String get chatMessageCopyLink => 'Bağlantıyı kopyala';

  @override
  String get chatMessageCopyMessageId => 'Mesaj kimliğini kopyala';

  @override
  String get chatMessageViewReactions => 'Tepkileri görüntüle';

  @override
  String get chatMessageRemoveAllReactions => 'Tüm tepkileri kaldır';

  @override
  String get chatMessageDebug => 'Mesajda hata ayıkla';

  @override
  String get messageAlertNote => 'Not';

  @override
  String get messageAlertTip => 'İpucu';

  @override
  String get messageAlertImportant => 'Önemli';

  @override
  String get messageAlertWarning => 'Uyarı';

  @override
  String get messageAlertCaution => 'Dikkat';

  @override
  String get chatMessageDebugSheetTitle => 'Mesajda hata ayıkla';

  @override
  String get chatMessageDebugCopyJson => 'JSON\'u kopyala';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'Mesaj JSON\'u panoya kopyalandı';

  @override
  String get chatReactionsSheetTitle => 'Tepkiler';

  @override
  String get chatReactionsSheetEmpty =>
      'Henüz kimse bu ifadeyle tepki vermedi.';

  @override
  String get chatReactionAddFailed => 'Tepki eklenemedi';

  @override
  String get chatReactionRemoveFailed => 'Tepki kaldırılamadı';

  @override
  String get chatMessageReport => 'Mesajı bildir';

  @override
  String get reportFlowTitleMessage => 'Mesajı bildir';

  @override
  String get reportFlowTitleUserProfile => 'Profili bildir';

  @override
  String get reportFlowTitleCommunity => 'Topluluğu bildir';

  @override
  String get reportFlowSummaryTitle => 'Raporunuzu kontrol edin';

  @override
  String get reportFlowSummarySubtitle =>
      'Göndermeden önce doğru göründüğünden emin olun.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Yalnızca kuralları ihlal ettiğine dürüstçe inandığınız şeyleri bildirin. Raporları kötüye kullanmak $guidelines aykırıdır.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'Topluluk Kurallarımıza';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Yalnızca kuralları ihlal ettiğine dürüstçe inandığınız şeyleri bildirin ve lütfen aynı raporu iki kez göndermeyin.';

  @override
  String get reportFlowSelectedMessage => 'Bildirdiğiniz mesaj';

  @override
  String get reportFlowSelectedPerson => 'Bildirdiğiniz kişi';

  @override
  String get reportFlowSelectedCommunity => 'Bildirdiğiniz topluluk';

  @override
  String get reportFlowReportCategory => 'Yanıtlarınız';

  @override
  String get reportFlowSubmit => 'Rapor gönder';

  @override
  String get reportFlowBack => 'Geri';

  @override
  String get reportFlowNext => 'İleri';

  @override
  String get reportFlowDone => 'Bitti';

  @override
  String get reportFlowThankYouTitle => 'Rapor gönderildi';

  @override
  String get reportFlowThankYouNoReportTitle =>
      'Bunu bildirdiğiniz için teşekkürler';

  @override
  String reportFlowThankYouBody(String productName) {
    return '$productName güvenlik ekibi raporunuzu inceleyecek. Raporun sizden geldiğini belli etmeyeceğiz.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Bu kurulumun yöneticileri raporunuzu inceleyecek. Raporun sizden geldiğini belli etmeyeceğiz.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Bize bildirdiğiniz için teşekkür ederiz. Bu tek başına kurallarımızı ihlal etmiyor, bu yüzden rapor göndermedik. Birini hedef alıyorsa veya aşağılayıcı ifadeler içeriyorsa, tekrar bildirin ve “Saldırgan veya zararlı içerik” seçeneğini seçin.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Bize bildirdiğiniz için teşekkür ederiz. Bu tek başına kurallarımızı ihlal etmiyor, bu yüzden rapor göndermedik.';

  @override
  String get reportFlowMoreYouCanDo => 'Seçenekleriniz';

  @override
  String reportFlowBlockName(String name) {
    return '$name adlı kullanıcıyı engelle';
  }

  @override
  String get reportFlowBlockDescription =>
      'Mesajlarını gizler ve size mesaj göndermesini engeller';

  @override
  String get reportFlowBlockButton => 'Engelle';

  @override
  String get reportFlowBlockedButton => 'Engellendi';

  @override
  String get reportFlowUrgentBanner =>
      'Biri acil tehlikedeyse önce yerel acil durum servisleriyle iletişime geçin.';

  @override
  String get reportFlowLoadFailed => 'Rapor formu yüklenemedi.';

  @override
  String get reportFlowTryAgain => 'Tekrar dene';

  @override
  String get reportFlowOutdated =>
      'Rapor formu değişti. Lütfen yeniden başlayın.';

  @override
  String get reportFlowAlreadyReported => 'Bu mesajı zaten bildirdiniz.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Bu profili bugün zaten bildirdiniz.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Bu topluluğu zaten bildirdiniz.';

  @override
  String get reportFlowRateLimited =>
      'Çok hızlı rapor gönderiyorsunuz. Daha sonra tekrar deneyin.';

  @override
  String get reportFlowSubmitFailed =>
      'Raporunuz gönderilemedi. Tekrar deneyin.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Hesabınızı sahiplenin ve rapor göndermek için e-postanızı doğrulayın.';

  @override
  String get chatMessageSuppressEmbeds => 'Gömülü içerikleri gizle';

  @override
  String get chatMessageUnsuppressEmbeds => 'Gömülü içerikleri göster';

  @override
  String get chatMessageDelete => 'Mesajı sil';

  @override
  String get chatMessageDeleteConfirmTitle => 'Mesajı sil';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Bu mesajı silmek istediğinden emin misin?';

  @override
  String get chatMessageDeleteAttachment => 'Eki sil';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Bu eki silmek istediğinizden emin misiniz?';

  @override
  String get chatMessageEditAttachmentAltText => 'Alternatif metni düzenle';

  @override
  String get chatMessageMore => 'Daha fazla';

  @override
  String get chatEditingMessage => 'Mesaj düzenleniyor';

  @override
  String get chatReplyOriginalDeleted => 'Orijinal mesaj silindi';

  @override
  String get chatReplyOriginalFailedToLoad => 'Orijinal mesaj yüklenemedi';

  @override
  String get chatReplyAttachedMedia => 'Mesaj ekli medya içeriyor';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count engellenen ileti',
      one: '$count engellenen ileti',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potansiyel spam mesajı',
      one: '$count potansiyel spam mesajı',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Orijinal yazar engellendiği için yanıt gizlendi.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Orijinal yazar spam gönderen olarak işaretlendiği için yanıt gizlendi.';

  @override
  String get devMarkAsSpamLocally => 'Spam olarak işaretle (yerel)';

  @override
  String get devIgnoreSpamFlag => 'Spam işaretini yok say';

  @override
  String get chatMessagesLoadError => 'Mesajlar yüklenemedi.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Mesajlar yüklenemedi';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Bahsetme tercihi geçersiz kılınsın mı?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname, yanıtlarda @bahsedilmeyi tercih ediyor. Yine de bahsetmeden gönderilsin mi?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname, yanıtlarda @bahsetme olmamasını tercih ediyor. Yine de bahsederek gönderilsin mi?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Tercihi yok say';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Yanıtladığınız kullanıcıya bildirim göndermeyi devre dışı bırakmak için tıklayın.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Yanıtladığınız kullanıcıya bildirim göndermeyi etkinleştirmek için tıklayın.';

  @override
  String get chatReplyMentionAccessibilityLabel => 'Yanıtlanan kişiyi etiketle';

  @override
  String get chatReplyMentionOn => 'AÇIK';

  @override
  String get chatReplyMentionOff => 'KAPALI';

  @override
  String chatReplyingTo(String authorName) {
    return '$authorName adlı kişiye yanıt veriliyor';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Şuradan iletildi: $source';
  }

  @override
  String get chatForwardedLabel => 'İletildi';

  @override
  String get chatForwardedFromLabel => 'Şuradan iletildi:';

  @override
  String get chatReplyCancel => 'Yanıtlamayı iptal et';

  @override
  String get chatEditMessageHint => 'Mesajı düzenle';

  @override
  String get chatEditNoChanges => 'Kaydedilecek değişiklik yok';

  @override
  String get chatEditFailed => 'Mesajınız güncellenemedi';

  @override
  String get chatEditFailedEditAgain => 'Yeniden düzenle';

  @override
  String get chatChannelNotReady =>
      'Bu kanal henüz hazır değil. Bir süre sonra tekrar deneyin.';

  @override
  String get chatMessageEdited => '(düzenlendi)';

  @override
  String get chatMessageSilent => 'Bu @sessiz bir mesajdı.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Bugün saat $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Dün saat $time';
  }

  @override
  String get mediaViewerImagePreview => 'Görsel önizlemesi';

  @override
  String get mediaViewerClose => 'Medya görüntüleyiciyi kapat';

  @override
  String get mediaViewerOpenInBrowser => 'Tarayıcıda aç';

  @override
  String get mediaViewerOptions => 'Medya seçenekleri';

  @override
  String get mediaViewerCopyLink => 'Bağlantıyı kopyala';

  @override
  String get mediaViewerForward => 'İlet';

  @override
  String get mediaViewerZoomIn => 'Yakınlaştır';

  @override
  String get mediaViewerZoomOut => 'Uzaklaştır';

  @override
  String get mediaViewerPreviousAttachment => 'Önceki ek';

  @override
  String get mediaViewerNextAttachment => 'Sonraki ek';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Ek $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Kapat';

  @override
  String get videoPlayerPlay => 'Oynat';

  @override
  String get videoPlayerPause => 'Duraklat';

  @override
  String get videoPlayerVolume => 'Ses düzeyi';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Oynatma hızı ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Tam ekran';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Video kontrollerini değiştir';

  @override
  String get chatAttachmentVideoMute => 'Videoyu sessize al';

  @override
  String get chatAttachmentVideoUnmute => 'Videoyu sesi aç';

  @override
  String get chatAttachmentVideoPlay => 'Videoyu oynat';

  @override
  String get chatAttachmentVideoPause => 'Videoyu duraklat';

  @override
  String get chatAttachmentVideoProgress => 'Video ilerlemesi';

  @override
  String get chatVideoPlaybackFailed => 'Bu video oynatılamadı.';

  @override
  String get chatImageCouldNotLoad => 'Bu görsel yüklenemedi.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Bu role sahip olup bu kanalı görüntüleme izni olan kullanıcıları bilgilendir.';

  @override
  String get composerAutocompleteSuggestions => 'Öneriler';

  @override
  String get composerAutocompleteCommandsHeading => 'Komutlar';

  @override
  String get composerAutocompleteChoicesHeading => 'Seçenekler';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'İsteğe bağlı argümanlar';

  @override
  String get composerAutocompleteMediaHeading => 'Medya';

  @override
  String get composerAutocompleteStickersHeading => 'Çıkartmalar';

  @override
  String get composerAutocompleteEmojisHeading => 'Emojiler';

  @override
  String get composerAutocompleteGifsHeading => 'GIF\'ler';

  @override
  String get composerAutocompleteNoGifs => 'GIF bulunamadı';

  @override
  String get composerCommandShrugDescription => 'Mesajınıza ¯\\_(ツ)_/¯ ekler.';

  @override
  String get composerCommandTableflipDescription =>
      'Mesajınıza (╯°□°)╯︵ ┻━┻ ekler.';

  @override
  String get composerCommandUnflipDescription =>
      'Mesajınıza ┬─┬ ノ( ゜-゜ノ) ekler.';

  @override
  String get composerCommandMeDescription =>
      'Bir eylem mesajı gönder (italik olarak gösterilir).';

  @override
  String get composerCommandSpoilerDescription =>
      'Spoiler mesajı gönder (spoiler etiketleriyle sarar).';

  @override
  String get composerCommandTtsDescription => 'Metin okuma mesajı gönder.';

  @override
  String get composerCommandNickDescription =>
      'Bu toplulukta takma adınızı değiştirin.';

  @override
  String get composerCommandKickDescription => 'Bu topluluktan bir üyeyi at.';

  @override
  String get composerCommandBanDescription =>
      'Bu topluluktan bir üyeyi yasakla.';

  @override
  String get composerCommandMsgDescription =>
      'Bir kullanıcıya doğrudan mesaj gönder.';

  @override
  String get composerCommandSavedDescription =>
      'Kayıtlı bir medya öğesi gönder.';

  @override
  String get composerCommandStickerDescription => 'Çıkartma gönder.';

  @override
  String get composerCommandGifDescription => 'GIF ara ve gönder.';

  @override
  String get composerCommandMemberOption => 'Hedef üye.';

  @override
  String get composerCommandReasonOption => 'Neden (isteğe bağlı).';

  @override
  String get composerCommandMessageOption => 'Gönderilecek mesaj.';

  @override
  String get composerCommandQueryOption => 'Ne arayacağınız.';

  @override
  String get composerCommandNicknameOption =>
      'Yeni takma adınız veya sıfırlamak için boş bırakın.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Üyenin son mesaj geçmişinden ne kadarının silineceği.';

  @override
  String get composerCommandDeleteMessagesNone => 'Hiçbirini silme';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Önceki $count gün';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Son 24 saat';

  @override
  String get composerCommandOptionRequired =>
      'Bu seçenek gerekli. Lütfen bir değer girin.';

  @override
  String get composerCommandClear => 'Komutu temizle';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Bu topluluktaki takma adınızı **$previousNickname** yerine **$newNickname** olarak değiştirdiniz.';
  }

  @override
  String get composerCommandUnknownUser => 'Bilinmeyen kullanıcı';

  @override
  String composerCommandMsgFailed(String username) {
    return '**$username**\'e mesaj gönderilemedi. DM\'leri devre dışı bırakmış veya sizi engellemiş olabilir.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count tane daha';
  }

  @override
  String get addGuildModalTitle => 'Topluluk ekle';

  @override
  String get addGuildModalLandingDescription =>
      'Yeni bir topluluk oluşturun veya mevcut bir topluluğa katılın.';

  @override
  String get addGuildCreateCommunity => 'Topluluk oluştur';

  @override
  String get addGuildJoinCommunity => 'Topluluğa katıl';

  @override
  String get addGuildImportDiscordTemplate => 'Discord şablonunu içe aktar';

  @override
  String get addGuildJoinTitle => 'Bir topluluğa katıl';

  @override
  String get addGuildJoinDescription =>
      'Bir topluluğa katılmak için davet bağlantısını girin.';

  @override
  String get addGuildInviteLinkLabel => 'Davet bağlantısı';

  @override
  String get addGuildJoinSubmit => 'Topluluğa katıl';

  @override
  String get addGuildInviteInvalid => 'Bu davet geçersiz veya süresi dolmuş.';

  @override
  String get addGuildCreateTitle => 'Topluluk oluştur';

  @override
  String get addGuildCreateDescription =>
      'Sizin ve arkadaşlarınızın sohbet edebileceği bir topluluk oluşturun.';

  @override
  String get addGuildCreateNameLabel => 'Topluluk adı';

  @override
  String get addGuildCreateSubmit => 'Topluluk oluştur';

  @override
  String get addGuildCreateFailed =>
      'Topluluk oluşturulamadı. Lütfen tekrar dene.';

  @override
  String get addGuildCreateClaimTitle => 'Hesabınızı sahiplenin';

  @override
  String get addGuildCreateClaimDescription =>
      'Topluluk oluşturmadan önce hesabınızı sahiplenmeniz gerekiyor.';

  @override
  String get addGuildCreateVerifyTitle => 'E-postanızı doğrulayın';

  @override
  String get addGuildCreateVerifyDescription =>
      'Bir topluluk oluşturmadan önce e-posta adresinizi doğrulamanız gerekiyor.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Yeni bir topluluk oluştururken hareketli simgeler desteklenmez. Statik bir görsel kullanın.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Topluluk oluşturarak, şunlara uymayı ve bunları desteklemeyi kabul etmiş olursun: ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return '$productName topluluk kuralları';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Bu kurulum tek bir toplulukla sınırlıdır, bu nedenle başka topluluklar oluşturulamaz.';

  @override
  String get addGuildCreateChangeIcon => 'Simgeyi değiştir';

  @override
  String get addGuildCreateIconLabel => 'Topluluk simgesi';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Maks. 10MB. Önerilen: 512×512 piksel';

  @override
  String get addGuildImportDescription =>
      'Topluluğunuza yeni bir yapı aktarmak için bir Discord şablonu URL\'si yapıştırın.';

  @override
  String get addGuildImportUrlLabel => 'Şablon URL\'si';

  @override
  String get addGuildImportUrlInvalid =>
      'Geçerli bir Discord şablonu URL\'si veya kodu girin.';

  @override
  String get addGuildImportFetchFailed =>
      'Topluluk şablonu alınamadı. Şablon mevcut olmayabilir veya harici hizmet kullanılamıyor olabilir.';

  @override
  String get addGuildImportInvalidResponse =>
      'Bu geçerli bir şablon yanıtına benzemiyor.';

  @override
  String get addGuildImportTemplateLabel => 'Şablon';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount metin, $voiceChannelCount ses, $categoryCount kategori, $roleCount rol';
  }

  @override
  String get addGuildImportRemoveIcon => 'Simgeyi kaldır';

  @override
  String get addGuildImportTemplateInvalid =>
      'Topluluk şablonu verileri geçersiz veya bozuk.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Tüm tepkileri kaldır';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Bu mesajdaki tüm tepkileri kaldırmak istediğinizden emin misiniz?';

  @override
  String get chatMessagePinConfirm => 'Sabitle';

  @override
  String get chatMessagePinConfirmDescription =>
      'Bu mesajı herkesin görmesi için kanala sabitleyin.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Mesajın sabitlemesini kaldır';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Bu sabitlemeyi zamanda geriye gönderelim mi?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username, $messageLink mesajını bu kanala sabitledi. $allPinsLink görüntüleyin.';
  }

  @override
  String get systemPinMessageMessageLink => 'bir mesaj';

  @override
  String get systemPinMessageAllPinsLink => 'tüm sabitlenmiş mesajları';

  @override
  String get channelPinsEmptyTitle => 'Sabitlenmiş mesaj yok';

  @override
  String get channelPinsEmptyDescription =>
      'Sabitlenmiş mesajlar burada görünür.';

  @override
  String get channelDetailsFallbackTitle => 'Ayrıntılar';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Grup DM · $count üye';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return '$name ile konuşmanı kapat?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return '$name\'dan ayrıl?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Kanal ayarları';

  @override
  String get channelDetailsGroupSettingsTitle => 'Grup ayarları';

  @override
  String get channelDetailsDmSettingsTitle => 'DM ayarları';

  @override
  String get channelDetailsInvitePeople => 'Kişileri davet et';

  @override
  String get channelDetailsCopyLink => 'Bağlantıyı kopyala';

  @override
  String get channelMenuCopyChannelLink => 'Kanal bağlantısını kopyala';

  @override
  String get channelMenuCopyRedirectLink => 'Yönlendirme bağlantısını kopyala';

  @override
  String get channelDetailsAddFriendsToGroup => 'Gruba arkadaş ekle';

  @override
  String get channelDetailsGroupInvites => 'Grup davetleri';

  @override
  String get channelDetailsEditChannel => 'Kanalı düzenle';

  @override
  String get channelDetailsDeleteChannel => 'Kanalı sil';

  @override
  String get channelSettingsEditCategory => 'Kategoriyi düzenle';

  @override
  String get channelSettingsTabOverview => 'Genel bakış';

  @override
  String get channelSettingsTabPermissions => 'İzinler';

  @override
  String get channelSettingsTabInvites => 'Davetler';

  @override
  String get channelSettingsTabWebhooks => 'Webhook\'lar';

  @override
  String get channelSettingsDeleteChannel => 'Kanalı sil';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return '$channelName kanalını silmek istediğinizden emin misiniz? Bu işlem geri alınamaz.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return '$categoryName silmek istediğinizden emin misiniz? Bu işlem geri alınamaz.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Kategoriyi sil';

  @override
  String get channelSettingsChannelUpdated => 'Kanal güncellendi';

  @override
  String get channelSettingsChannelName => 'Kanal adı';

  @override
  String get channelSettingsCategoryName => 'Kategori adı';

  @override
  String get channelSettingsMyCategory => 'Kategorim';

  @override
  String get categoryExpandCategory => 'Kategoriyi genişlet';

  @override
  String get categoryCollapseCategory => 'Kategoriyi daralt';

  @override
  String get categoryExpandAllCategories => 'Tüm kategorileri genişlet';

  @override
  String get categoryCollapseAllCategories => 'Tüm kategorileri daralt';

  @override
  String get categoryMuteCategory => 'Kategoriyi sessize al';

  @override
  String get categoryUnmuteCategory => 'Kategoriyi sessizden çıkar';

  @override
  String get categoryCopyCategoryId => 'Kategori kimliğini kopyala';

  @override
  String get categoryIdCopied => 'Kategori kimliği kopyalandı';

  @override
  String get channelSettingsChannelNamePlaceholder => 'genel';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://ornek.com';

  @override
  String get channelSettingsTopic => 'Konu';

  @override
  String get channelSettingsTopicPlaceholder => 'Bu kanala bir konu ekle';

  @override
  String get channelSettingsInsertEmoji => 'Emoji ekle';

  @override
  String get channelSettingsTopicTooLongTitle => 'Kanal konusu çok uzun.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Konuyu kısaltıp tekrar deneyin.';

  @override
  String get channelSettingsSlowmode => 'Yavaş mod';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Mesajlar arasında bekleme süresi. \"$bypassSlowmodePermissionLabel\" bunu geçersiz kılabilir.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Kapalı';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds saniye';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes dakika';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours saat';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute dakika';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour saat';
  }

  @override
  String get channelSettingsVoiceQuality => 'Ses kalitesi';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Daha yüksek bit hızı = daha iyi kalite ve daha yüksek bant genişliği kullanımı.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Katılımcı sınırı';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Aynı anda katılabilecek maksimum üye sayısı. 0 sınırsız anlamına gelir.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count katılımcı',
      one: '$count katılımcı',
      zero: '∞ Sınır yok',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Bağlantı sınırı';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Bu kanalda bir üyenin tutabileceği maksimum aktif bağlantı sayısı.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bağlantı',
      one: '$count bağlantı',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Ses bölgesi';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Bu kanal için bir ses bölgesi seçin. Otomatik, en yakın bölgeyi kullanır.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Otomatik';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Ses bölgeleri yüklenemedi';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Birazdan tekrar deneyin.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Bu kanal için $scopeLevel düzeyindeki ayarı geçersiz kıl. Olgun içerik, giriş yapmadan önce bir kapının arkasında gösterilir.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Devral';

  @override
  String get channelSettingsMatureContentOn => 'Açık';

  @override
  String get channelSettingsMatureContentOff => 'Kapalı';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Bu kanalı yetişkinlere yönelik içerik olarak işaretler.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Bu kanalı yetişkinlere yönelik içerikler için denetimsiz bırakın.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return '$inheritedSourceLabel\'dan devralındı: açık';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return '$inheritedSourceLabel\'den devralındı: kapalı';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategori';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Topluluk';

  @override
  String get channelSettingsContentWarningToggle =>
      'Bu kanalda içerik uyarısı göster';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Bu kanala girmeden önce bir onay istemi açar.';

  @override
  String get channelSettingsContentWarningText => 'Özel uyarı metni';

  @override
  String get channelSettingsContentWarningDefault =>
      'Bu hassas içerik barındırıyor.';

  @override
  String get channelSettingsUnknownRole => 'Bilinmeyen rol';

  @override
  String get channelSettingsUnknownUser => 'Bilinmeyen kullanıcı';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Erişim geçersiz kılmaları';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return '$name için erişimi düzenle';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Geçersiz kılmalara geri dön';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Bu kanal için temel erişimi yapılandırın';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Bu rol için geçersiz kılmaları yapılandırın';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Bu üye için geçersiz kılmaları yapılandırın';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'İzinleri ara…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Kanal erişimi güncellendi';

  @override
  String get channelSettingsPermissionsTitle => 'Erişim denetimi';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Bu kanal üst kategoriyle senkronize edildi ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Bu kanal üst kategoriyle senkronize değil ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Kategoriyle senkronize et';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanal üst kategoriyle senkronize edildi';

  @override
  String get channelSettingsPermissionsAddOverride => 'Geçersiz kılma ekle';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Rol veya üye ara…';

  @override
  String get channelSettingsDeleteInvite => 'Daveti sil';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Bu daveti silmek istiyor musunuz? Geri alınamaz.';

  @override
  String get channelSettingsCopyInviteCode => 'Davet kodunu kopyala';

  @override
  String get channelSettingsCopyInviteUrl => 'Davet URL\'sini kopyala';

  @override
  String get channelSettingsWebhookCreated => 'Webhook oluşturuldu';

  @override
  String get channelSettingsWebhookCreateFailed => 'Webhook oluşturulamadı';

  @override
  String get channelSettingsCreateWebhook => 'Webhook oluştur';

  @override
  String get channelSettingsInvitesDescription =>
      'Bu kanal için davet bağlantılarını yönetin.';

  @override
  String get channelSettingsInvitesCreate => 'Davet oluştur';

  @override
  String get channelSettingsInvitesEmpty => 'Davet bağlantısı yok';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Bu kanalın henüz davet bağlantısı yok. Bu kanala kişi davet etmek için bir tane oluşturun.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Bu kanalın davet bağlantıları yüklenirken bir hata oluştu. Tekrar deneyin.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Bu kanala mesaj gönderebilen gelen webhook\'ları yönetin.';

  @override
  String get channelSettingsWebhooksEmpty => 'Webhook yok';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Bu kanal için yapılandırılmış webhook yok. Harici uygulamaların mesaj göndermesine izin vermek için bir webhook oluşturun.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Bu kanal webhook\'ları desteklemiyor.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Bu kanalın webhook\'larını görüntülemek ve düzenlemek için \"$permission\" iznine sahip olmanız gerekir.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Webhook\'lar yüklenemedi';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Bu kanalın webhook\'ları yüklenirken bir hata oluştu. Tekrar deneyin.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return '$creator tarafından $date tarihinde oluşturuldu';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Görsel yükle';

  @override
  String get channelSettingsWebhooksRemove => 'Kaldır';

  @override
  String get channelSettingsWebhooksName => 'Ad';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Webhook adı';

  @override
  String get channelSettingsWebhooksChannel => 'Kanal';

  @override
  String get channelSettingsWebhooksUrl => 'Webhook URL\'si';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Webhook URL\'sini kopyala';

  @override
  String get channelSettingsWebhooksDelete => 'Webhook\'u sil';

  @override
  String get channelSettingsWebhooksDeleteFailed => 'Bu webhook silinemedi';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Bu webhook\'u sil? Geri alınamaz.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Birazdan tekrar deneyin.';

  @override
  String get channelMenuOpenChat => 'Sohbeti aç';

  @override
  String get channelMenuDuplicateChannel => 'Kanalı çoğalt';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Yeni kanal, $channelName kanalının izinlerini kullanacak.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Yeni sesli kanal, $channelName kanalının izinlerini, kullanıcı sınırını ve bit hızını kullanacak.';
  }

  @override
  String get channelMenuMoveToCategory => 'Kategoriye taşı';

  @override
  String get channelMenuNoCategory => 'Kategori yok';

  @override
  String get channelMoveCategoryFullTitle => 'Kategori dolu';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Bu kategori zaten maksimum $maxChannelsPerCategory kanal içeriyor.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Yetişkin içeriği anlaşması durumunu sıfırla';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Bu kanaldaki mesajlarınızı silmek istiyor musunuz?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Bu işlem, bu kanalda gönderdiğiniz tüm mesajları kalıcı olarak siler. Bu işlem geri alınamaz.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Mesajlarımı sil';

  @override
  String get channelMenuDeletedYourMessages => 'Mesajlarını sildin';

  @override
  String get channelMenuCouldNotDeleteYourMessages => 'Mesajlarınız silinemedi';

  @override
  String get channelDetailsSystemMessage => 'Sistem mesajı';

  @override
  String get channelDetailsTextChannel => 'Metin kanalı';

  @override
  String get channelDetailsVoiceChannel => 'Sesli kanal';

  @override
  String get channelDetailsCategory => 'Kategori';

  @override
  String get channelDetailsLinkChannel => 'Kanalı bağla';

  @override
  String get channelDetailsGenericChannel => 'Kanal';

  @override
  String get channelDetailsMutedConversation => 'Sohbet sessize alındı';

  @override
  String get channelDetailsUnmutedConversation => 'Sohbet sessizden çıkarıldı';

  @override
  String get channelDetailsMutedChannel => 'Kanal sessize alındı';

  @override
  String get channelDetailsUnmutedChannel => 'Kanalın sesi açıldı';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Bildirim ayarları güncellendi';

  @override
  String get channelDetailsTabMembers => 'Üyeler';

  @override
  String get channelDetailsTabPins => 'Sabitlenenler';

  @override
  String get channelDetailsActionMute => 'Sessize al';

  @override
  String get channelDetailsActionUnmute => 'Sesi aç';

  @override
  String get channelDetailsActionSearch => 'Ara';

  @override
  String get channelDetailsActionMore => 'Daha fazla';

  @override
  String get channelDetailsMembersEmptyTitle => 'Gösterilecek üye yok';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Üyeler, topluluk verileri yüklendikten sonra burada görünecektir.';

  @override
  String get memberListPermissionDeniedTitle => 'Üyeleri görüntüleyemezsiniz';

  @override
  String get memberListPermissionDeniedBody =>
      'Bu topluluktaki bu kanalın üyelerini görüntüleyemezsiniz';

  @override
  String get memberListUnavailableTitle => 'Üye listesi kullanılamıyor';

  @override
  String get memberListUnavailableBody =>
      'Üye listeleri bu toplulukta geçici olarak kullanılamıyor';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Sabitlenen iletiler yüklenemedi';

  @override
  String get channelDetailsPinsGuildEndHint =>
      '\"Mesajları Sabitle\" iznine sahip üyeler, herkesin görebileceği mesajları sabitleyebilir.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Bu sohbetteki mesajları herkesin görebileceği şekilde sabitleyebilirsiniz.';

  @override
  String get channelDetailsPinsEndReached => 'Sonuna ulaştınız';

  @override
  String get channelHeaderPinnedMessages => 'Sabitlenmiş mesajlar';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Sabitlenmiş mesajlar, okunmamış';

  @override
  String get channelHeaderMemberList => 'Üye listesi';

  @override
  String get channelHeaderInbox => 'Gelen kutusu';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Bildirim ayarları, sessizde';

  @override
  String get channelHeaderOpenDetails => 'Kanal ayrıntılarını aç';

  @override
  String get channelDetailsSearchTitle => 'Ara';

  @override
  String get channelDetailsSearchHint => 'Mesajları ara';

  @override
  String get channelDetailsSearchFilterFrom => 'Kimden';

  @override
  String get channelDetailsSearchFilterHas => 'İçerir';

  @override
  String get channelDetailsSearchFilterIn => 'İçinde';

  @override
  String get channelDetailsSearchFilterMentions => 'Bahsetmeler';

  @override
  String get channelDetailsSearchFilterMore => 'Daha fazla';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktif';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count kanal';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count kullanıcı';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Kullanıcı';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Kanala göre filtrele';

  @override
  String get channelDetailsSearchChannelsHint => 'Kanallarda ara';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Kanal bulunamadı';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Sabitlenmiş';

  @override
  String get channelDetailsSearchPinnedTrue => 'Yalnızca sabitlenmiş';

  @override
  String get channelDetailsSearchPinnedFalse => 'Sabitlenmişleri hariç tut';

  @override
  String get channelDetailsSearchClearFilter => 'Temizle';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Yazar türü';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Tarih';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Tarih modu';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Tarih seçin';

  @override
  String get channelDetailsSearchMoreFiltersLink =>
      'Bağlantı ana bilgisayar adı';

  @override
  String get channelDetailsSearchMoreFiltersFileName =>
      'Dosya adı şunları içeriyor';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Dosya uzantısı';

  @override
  String get channelDetailsSearchContentPoll => 'Anket';

  @override
  String get channelDetailsSearchContentPollDescription => 'Anketli mesajlar';

  @override
  String get channelDetailsSearchContentForward => 'İlet';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'İletilen mesajlar';

  @override
  String get channelDetailsSearchFilterSort => 'Sırala';

  @override
  String get channelHeaderSearchFiltersTitle => 'Arama filtreleri';

  @override
  String get channelHeaderSearchRecentTitle => 'Son aramalar';

  @override
  String get channelHeaderSearchUsersTitle => 'Kullanıcılar';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanallar';

  @override
  String get channelHeaderSearchValuesTitle => 'Değerler';

  @override
  String get channelHeaderSearchDatesTitle => 'Tarihler';

  @override
  String get channelHeaderSearchDefaultBadge => 'Varsayılan';

  @override
  String get channelHeaderSearchClearHistory => 'Temizle';

  @override
  String get channelSearchRemoveRecent => 'Son aramalardan kaldır';

  @override
  String get channelSearchFiltersButton => 'Filtreler';

  @override
  String get channelSearchFilterMenuTitle => 'Sonuçları filtrele';

  @override
  String get channelSearchFilterFromLabel => 'Belirli bir kişiden';

  @override
  String get channelSearchFilterMentionsLabel =>
      'Belirli bir kişiden bahsediyor';

  @override
  String get channelSearchFilterHasLabel =>
      'Bağlantı, dosya veya gömülü içerik var';

  @override
  String get channelSearchFilterInLabel => 'Belirli bir kanalda';

  @override
  String get channelSearchFilterDuringLabel => 'Belirli bir tarihte gönderildi';

  @override
  String get channelSearchFilterBeforeLabel =>
      'Belirli bir tarihten önce gönderildi';

  @override
  String get channelSearchFilterAfterLabel =>
      'Belirli bir tarihten sonra gönderildi';

  @override
  String get channelSearchFilterPinnedLabel => 'Sabitlenmiş veya sabitlenmemiş';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Yazar türüne göre';

  @override
  String get channelSearchDateToday => 'Bugün';

  @override
  String get channelSearchDateYesterday => 'Dün';

  @override
  String get channelSearchTabMessages => 'Mesajlar';

  @override
  String get channelSearchTabImages => 'Görseller';

  @override
  String get channelSearchTabPins => 'Sabitlenenler';

  @override
  String get channelSearchTabLinks => 'Bağlantılar';

  @override
  String get channelSearchTabFiles => 'Dosyalar';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'bir kullanıcı';

  @override
  String get channelHeaderSearchFilterDescMentions => 'bir kullanıcı';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'bağlantı, yerleştirme, resim, video, ses, dosya, çıkartma, …';

  @override
  String get channelHeaderSearchFilterDescBefore =>
      'bir tarih veya tarih aralığı';

  @override
  String get channelHeaderSearchFilterDescOn => 'bir tarih veya tarih aralığı';

  @override
  String get channelHeaderSearchFilterDescDuring =>
      'bir tarih veya tarih aralığı';

  @override
  String get channelHeaderSearchFilterDescAfter =>
      'bir tarih veya tarih aralığı';

  @override
  String get channelHeaderSearchFilterDescIn => 'bir kanal';

  @override
  String get channelHeaderSearchFilterDescPinned => 'doğru veya yanlış';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'kullanıcı, bot veya webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'bir ana bilgisayar adı, örn. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'ek dosya adının bir kısmı';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'bir dosya uzantısı, örn. png';

  @override
  String get channelHeaderSearchFilterDescSort =>
      'zaman damgası veya alaka düzeyi';

  @override
  String get channelHeaderSearchFilterDescOrder => 'artan veya azalan';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Sonuç',
      one: '$countString Sonuç',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Kullanıcıya göre filtrele';

  @override
  String get channelDetailsSearchFilterByContent => 'İçeriğe göre filtrele';

  @override
  String get channelDetailsSearchSortBy => 'Sonuçları sıralama ölçütü';

  @override
  String get channelDetailsSearchIn => 'Şurada ara';

  @override
  String get channelDetailsSearchEmptyTitle => 'Bu konuşmada ara';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Mesajları bulmak için metin, yazar veya içerik filtresi girin.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Mesajlar indeksleniyor';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Bu kapsamın aranması tamamlandıktan kısa bir süre sonra tekrar deneyin.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Sonuç bulunamadı';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Farklı arama terimleri veya filtreler deneyin.';

  @override
  String get channelDetailsMembersOnline => 'Çevrimiçi';

  @override
  String get channelDetailsMembersOffline => 'Çevrimdışı';

  @override
  String get channelDetailsMemberYou => 'Sen';

  @override
  String get channelDetailsSearchUsersHint => 'Kullanıcı ara';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Üyeleri aramak için yazın';

  @override
  String get channelDetailsSearchUsersEmpty => 'Kullanıcı bulunamadı';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'Kullanıcı yok';

  @override
  String get channelDetailsDone => 'Bitti';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Şunları içeren mesajları göster:';

  @override
  String get channelDetailsRetry => 'Yeniden dene';

  @override
  String get channelDetailsPinnedMessageTitle => 'Sabitlenmiş Mesaj';

  @override
  String get channelDetailsSearchResultTitle => 'Arama Sonucu';

  @override
  String get channelDetailsJumpToMessage => 'Mesaja atla';

  @override
  String get channelDetailsUnpinMessage => 'Mesajın sabitlemesini kaldır';

  @override
  String get channelDetailsCopyMessageLink => 'Mesaj bağlantısını kopyala';

  @override
  String get channelDetailsCopyMessageId => 'Mesaj kimliğini kopyala';

  @override
  String get channelDetailsMessageUnpinned => 'Mesajın sabitlemesi kaldırıldı';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Mevcut topluluk';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Mevcut DM';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Tüm topluluklar';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'Yalnızca tüm DM\'ler';

  @override
  String get channelDetailsSearchScopeAllDms => 'Tüm DM\'ler';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Yalnızca açık DM\'ler';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Açık DM\'ler';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Tüm DM\'ler + topluluklar';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Açık DM\'ler + topluluklar';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Yalnızca mevcut toplulukta ara';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Yalnızca bu DM\'de ara';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Şu anda bulunduğun tüm Topluluklarda';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Yalnızca bulunduğunuz tüm DM\'lerde';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Bulunduğunuz tüm DM\'lerde';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Açık olan tüm DM\'lerinizde';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Açık olan tüm DM\'lerinde';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Tüm DM\'lerinde + şu anda bulunduğun tüm Topluluklarda';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Açık olan tüm DM\'leriniz + üye olduğunuz tüm Topluluklar';

  @override
  String get channelDetailsSearchSortNewest => 'Önce en yeni';

  @override
  String get channelDetailsSearchSortOldest => 'Önce en eski';

  @override
  String get channelDetailsSearchSortRelevance => 'En alakalı';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'En yeni mesajları önce göster';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'En eski mesajları önce göster';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'En alakalı mesajları önce göster';

  @override
  String get channelDetailsSearchContentImage => 'Görsel yükleme';

  @override
  String get channelDetailsSearchContentVideo => 'Video yükleme';

  @override
  String get channelDetailsSearchContentAudio => 'Ses yükleme';

  @override
  String get channelDetailsSearchContentFile => 'Dosya yükleme';

  @override
  String get channelDetailsSearchContentLink => 'Bağlantı';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Bağlantı önizlemesi veya gömülü içerik';

  @override
  String get channelDetailsSearchContentSticker => 'Çıkartma';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Yalnızca yüklenen görsel dosyaları';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Yalnızca yüklenen video dosyaları';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Yalnızca yüklenen ses dosyaları';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Yüklenen herhangi bir ek';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'Mesaj metninde yazılı URL';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Yüklemeler değil, çözümlenmiş önizlemeler ve zengin gömülü içerikler';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Mesaja çıkartma eklendi';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count tür';
  }

  @override
  String get personalNotesTitle => 'Kişisel notlar';

  @override
  String get personalNotesSubtitle =>
      'Düşünceleriniz ve hatırlatıcılarınız için özel alanınız';

  @override
  String groupDmWelcome(String displayName) {
    return '$displayName hoş geldin. Sohbeti başlatmak için arkadaşlarını ekle.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Grubu düzenle';

  @override
  String get groupDmWelcomeAddFriends => 'Gruba arkadaş ekle';

  @override
  String get dmGroupInvites => 'Davetler';

  @override
  String get groupDmEditTitle => 'Grubu düzenle';

  @override
  String get groupDmGroupName => 'Grup adı';

  @override
  String get groupDmMyGroup => 'Grubum';

  @override
  String get groupDmGroupNameMaxLength => 'Grup adı 100 karakteri geçmemeli';

  @override
  String get groupDmGroupIcon => 'Grup simgesi';

  @override
  String get groupDmUploadIcon => 'Simge yükle';

  @override
  String get groupDmChangeIcon => 'Simgeyi değiştir';

  @override
  String get groupDmRemoveIcon => 'Simgeyi kaldır';

  @override
  String get groupDmUpdated => 'Grup güncellendi';

  @override
  String get groupDmUpdateFailed =>
      'Grup güncellenemedi. Lütfen tekrar deneyin.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Hareketli simgeler desteklenmez. Statik bir görsel kullanın.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Hareketli simgeler desteklenmiyor';

  @override
  String get groupDmIconFileTooLargeTitle => 'Simge dosyası çok büyük';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'İkon dosyası çok büyük. $maxSize boyutundan daha küçük bir dosya seçin.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Desteklenmeyen simge biçimi';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Desteklenmeyen dosya türü.';

  @override
  String get groupDmInvalidImage => 'Geçersiz görsel';

  @override
  String get groupDmInvalidImageBody =>
      'Bu görsel geçersiz. Başka bir tane deneyin.';

  @override
  String get groupDmAddFriends => 'Ekle';

  @override
  String get groupDmOrSendInvite => 'veya bir arkadaşınıza davet gönderin:';

  @override
  String get groupDmGenerateInviteLink => 'Davet bağlantısı oluştur';

  @override
  String get groupDmCreateInvite => 'Oluştur';

  @override
  String get groupDmInviteExpires24Hours =>
      'Davetiniz 24 saat içinde sona erecek';

  @override
  String get groupDmAddFriendFailed =>
      'Bu arkadaş gruba eklenemedi. Lütfen tekrar deneyin.';

  @override
  String get groupDmGroupFull =>
      'Bu grup dolu. Daha fazla kişi eklemeden önce birini çıkarın.';

  @override
  String get groupDmRateLimited =>
      'Çok hızlı gidiyorsunuz. Biraz bekleyip tekrar deneyin.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Davet bağlantısı oluşturulamadı. Lütfen tekrar deneyin.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Davet bağlantısı oluşturulamadı. Lütfen tekrar deneyin.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Bu kanalda davet oluşturma iznin yok.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Bu topluluk davet sınırına ulaştı.';

  @override
  String get groupDmCopyInviteFailed => 'Davet bağlantısı kopyalanamadı';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Yalnızca grup sahibi davetleri yönetebilir.';

  @override
  String get groupDmNoInvitesCreated => 'Henüz davet oluşturulmadı';

  @override
  String get groupDmLoadingInvites => 'Davetler yükleniyor...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Davetler yüklenemedi. Tekrar deneyin.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Bu davet iptal edilsin mi? Geri alınamaz.';

  @override
  String get groupDmInviteRevoked => 'Davet iptal edildi';

  @override
  String get groupDmRemoveFromGroup => 'Gruptan çıkar';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return '$userName gruptan çıkarılsın mı?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Kaldır';

  @override
  String get groupDmRemovedFromGroup => 'Gruptan çıkarıldı';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName hâlâ grupta. Birazdan tekrar deneyin.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return '$name tarafından oluşturuldu. $time sonra sona eriyor.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Bu, $channelName sohbetinin başlangıcı.';
  }

  @override
  String get personalNotesComposerHint => 'Kendine mesaj gönder';

  @override
  String channelComposerHint(String channelName) {
    return '#$channelName kanalına mesaj gönder';
  }

  @override
  String dmComposerHint(String recipientName) {
    return '@$recipientName kişisine mesaj gönder';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return '$groupName grubuna mesaj gönder';
  }

  @override
  String get groupDmComposerHint => 'Mesaj grubu';

  @override
  String get composerHint => 'Mesaj';

  @override
  String get composerOpenExpressionPicker => 'İfade seçiciyi aç';

  @override
  String get composerShowKeyboard => 'Klavyeyi göster';

  @override
  String get composerCloseAttachmentPanel => 'Ekleri kapat';

  @override
  String get composerSendMessage => 'Mesaj gönder';

  @override
  String get chatAttachmentPanelPhotos => 'Fotoğraflar';

  @override
  String get chatAttachmentPanelFiles => 'Dosyalar';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Fotoğraf kitaplığına erişim gerekiyor';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Son fotoğrafları ve videoları göz atmak ve eklemek için fotoğraf kitaplığına erişime izin ver.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Ayarları aç';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Burada yalnızca paylaşmayı seçtiğiniz fotoğraf ve videolar gösterilir.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Yönet';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', gönderiliyor';

  @override
  String get messageAccessibilityFailedSuffix => 'gönderilemedi';

  @override
  String get messageAccessibilityAttachmentSummary => 'bir ek';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count ek';
  }

  @override
  String get messageAccessibilityImageSummary => 'bir resim';

  @override
  String get messageAccessibilityVideoSummary => 'bir video';

  @override
  String get messageAccessibilityAudioSummary => 'ses dosyası';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return '$name çıkartması';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'dosya $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary => 'gizlenmiş bir ek';

  @override
  String get messageAccessibilityEmbedSummary => 'gömülü içerik';

  @override
  String get messageAccessibilityEmptySummary => 'bir mesaj';

  @override
  String get personalNotesPrivateSpace => 'Özel alanınız';

  @override
  String get purgePersonalNotes => 'Kişisel notları temizle';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Bu işlem, kişisel notlarınızdaki her mesajı ve eki kalıcı olarak silecektir. Bu geri alınamaz.';

  @override
  String get purgePersonalNotesConfirmButton => 'Temizle';

  @override
  String purgePersonalNotesSuccess(int count) {
    return '$count mesaj kişisel notlardan temizlendi';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'Kişisel notlar zaten boştu';

  @override
  String get purgePersonalNotesFailed => 'Kişisel notlar temizlenemedi';

  @override
  String get userSettingsGroupYourAccount => 'Hesabınız';

  @override
  String get userSettingsGroupBilling => 'Faturalandırma';

  @override
  String get userSettingsGroupApplication => 'Uygulama';

  @override
  String get userSettingsGroupDeveloper => 'Geliştirici';

  @override
  String get userSettingsGroupStaffOnly => 'Yalnızca personel';

  @override
  String get userSettingsSearchPlaceholder => 'Ayarlar arasında ara...';

  @override
  String get userSettingsSearchClear => 'Aramayı temizle';

  @override
  String get userSettingsSearchNoResults => 'Ayar bulunamadı';

  @override
  String get userSettingsCopyLinkToSection => 'Bölüm bağlantısını kopyala';

  @override
  String get userSettingsCopyLinkToPage => 'Sayfa bağlantısını kopyala';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return '$productName sayfası';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Güvenlik ve Giriş';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Hediyeler';

  @override
  String get giftSettingsClaimAccountTitle => 'Hesabınızı sahiplenin';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Plutonium hediye kodlarını kullanmak veya yönetmek için hesabını doğrula.';

  @override
  String get giftSettingsRedeemTitle => 'Hediye kullan';

  @override
  String get giftSettingsRedeemDescription =>
      'Hesabınız için Plutonium\'u kullanmak üzere bir hediye kodu girin.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Hediye kodunu girin…';

  @override
  String get giftSettingsRedeemButton => 'Kullan';

  @override
  String get giftSettingsRedeemSuccess =>
      'Plutonium\'unuzu keyifle kullanın. Hediye başarıyla kullanıldı.';

  @override
  String get giftSettingsPurchasedTitle => 'Satın alınan hediyeler';

  @override
  String get giftSettingsPurchasedDescription =>
      'Satın aldığınız Plutonium hediye kodlarını yönetin. Hediye URL\'sini özel biriyle paylaşın veya kendiniz kullanın!';

  @override
  String get giftSettingsEmptyTitle => 'Henüz hediye yok';

  @override
  String get giftSettingsEmptyDescription =>
      'Arkadaşlarınla paylaşmak için Plutonium sekmesinden bir Plutonium hediyesi satın al.';

  @override
  String get giftSettingsGoToPlutonium => 'Plutonium\'a git';

  @override
  String get giftSettingsLoadFailedTitle => 'Hediye envanteri yüklenemedi';

  @override
  String get giftSettingsLoadFailedDescription => 'Daha sonra tekrar deneyin.';

  @override
  String get giftSettingsTryAgain => 'Tekrar dene';

  @override
  String get giftSettingsGiftUrl => 'Hediye URL\'si';

  @override
  String get giftSettingsCopy => 'Kopyala';

  @override
  String get giftSettingsCopied => 'Kopyalandı';

  @override
  String giftSettingsPurchasedDate(String date) {
    return '$date tarihinde satın alındı';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return '$date tarihinde kullanıldı';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return '$name tarafından kullanıldı';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Bu hediye kullanıldı';

  @override
  String get giftSettingsRedeemForYourself => 'Kendiniz için kullan';

  @override
  String get giftSettingsShareWithFriend => 'Bir arkadaşınızla paylaşın';

  @override
  String get premiumPlutoniumTagline =>
      'Bağımsız bir iletişim platformunu desteklerken daha yüksek limitlerin ve ayrıcalıklı özelliklerin kilidini açın.';

  @override
  String get premiumPurchaseMode => 'Satın alma modu';

  @override
  String get premiumForMe => 'Kendim için';

  @override
  String get premiumAsAGift => 'Hediye olarak';

  @override
  String get premiumMonthly => 'Aylık';

  @override
  String get premiumYearly => 'Yıllık';

  @override
  String get premiumPerMonth => 'aylık';

  @override
  String get premiumPerYear => 'yıllık';

  @override
  String get premiumOneTimePurchase => 'tek seferlik satın alma';

  @override
  String get premiumSave17 => '%17 tasarruf edin';

  @override
  String get premiumUpgradeNow => 'Şimdi yükselt';

  @override
  String get premiumBuyGift => 'Hediye satın al';

  @override
  String get premiumOneYearGift => '1 yıllık hediye';

  @override
  String get premiumOneMonthGift => '1 aylık hediye';

  @override
  String get premiumScrollPrompt =>
      'Plutonium\'un sunduğu tüm avantajları görmek için aşağı kaydırın';

  @override
  String get premiumFreeVsPlutonium => 'Ücretsiz ve Plutonium';

  @override
  String get premiumFreeColumn => 'Ücretsiz';

  @override
  String get premiumGiftSectionTitle => 'Plutonium Hediye Et';

  @override
  String get premiumGiftSectionDescription =>
      'Arkadaşlarınızla Plutonium deneyimini hediye abonelik satın alarak paylaşın.';

  @override
  String get premiumGiftBannerOne => 'Yeni bir hediye kodun seni bekliyor!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Size özel $count yeni hediye kodu bekliyor!';
  }

  @override
  String get premiumViewGifts => 'Hediyeleri görüntüle';

  @override
  String get premiumReadyToUpgrade => 'Yükseltmeye hazır mısınız?';

  @override
  String get premiumReadyToBuyGift => 'Hediye almaya hazır mısınız?';

  @override
  String get premiumManageSubscription => 'Aboneliği yönet';

  @override
  String get premiumRedeemGiftCode => 'Hediye kodunu kullan';

  @override
  String get premiumGiftBadge => 'Hediye';

  @override
  String get premiumCancelSubscriptionTitle => 'Abonelik iptal edilsin mi?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Avantajlarınız bir sonraki yenileme tarihinize kadar devam eder, ardından yeniden abone olup abone geçmişinizi korumak için 3 günlük ek süreniz olur.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Aboneliği iptal et';

  @override
  String get premiumPurchaseHistoryTitle => 'Satın alma geçmişi';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Son faturalarınız. Aboneliğinizin ödeme yöntemini değiştirmek için fatura portalına bir tane ekleyin veya seçin ve varsayılan yapın.';

  @override
  String get premiumManagePaymentMethods => 'Ödeme yöntemlerini yönet';

  @override
  String get premiumSelfServeRefundButton => 'Son satın almayı iade et';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Satın alarak <terms>Hizmet Şartları</terms>\'nı ve <privacy>Gizlilik Politikası</privacy>\'nı kabul etmiş olursunuz.',
      'terms':
          'Satın alarak <terms>Hizmet Şartları</terms>\'nı kabul etmiş olursunuz.',
      'other':
          'Satın alarak <privacy>Gizlilik Politikası</privacy>\'nı kabul etmiş olursunuz.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Satın alırken <terms>Hizmet Şartları</terms>\'nı ve <privacy>Gizlilik Politikası</privacy>\'nı kabul ettiniz.',
      'terms':
          'Satın alırken <terms>Hizmet Şartları</terms>\'nı kabul ettiniz.',
      'other':
          'Satın alırken <privacy>Gizlilik Politikası</privacy>\'nı kabul ettiniz.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Hizmet Şartları</terms> ve <privacy>Gizlilik politikası</privacy>',
      'terms': '<terms>Hizmet Şartları</terms>',
      'other': '<privacy>Gizlilik politikası</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return '$date tarihine kadar aktif';
  }

  @override
  String get premiumSubscriptionCanceling => 'İptal ediliyor';

  @override
  String premiumCancelsOn(String date) {
    return '$date tarihinde iptal edilir. Ayrıcalıklar o tarihe kadar aktif kalır.';
  }

  @override
  String get premiumReactivateSubscription => 'Yeniden etkinleştir';

  @override
  String premiumGiftedUntil(String date) {
    return '$date tarihine kadar hediye edildi. Otomatik olarak yenilenmez.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Hediye süreniz sona erdi. Plutonium almaya devam etmek için abone olun.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Şimdi ücretlendirileceksiniz. Hediye sürenizin kalanı, ödeme sürenizin sonuna eklenecek, böylece hiçbiri kaybolmayacak.';

  @override
  String get premiumComparisonFeatureColumn => 'Özellik';

  @override
  String get premiumDisclaimerRefund =>
      'Ödemeden sonraki 3 gün içinde, 30 günde bir olmak üzere iadeyi kendiniz başlatabilirsiniz. Aboneliği iade etmek aboneliği iptal eder. AB/AEA alıcıları, içeriğe hemen erişmek için ödeme sırasında 14 günlük cayma hakkından feragat eder. Ödeme itirazı yerine uygulama içi iade düğmesini kullanın. Ödeme itirazları hesabınızı kalıcı olarak kısıtlayabilir. Stripe ödemeyi güvenli bir şekilde işler. Tam kart numaranızı asla görmeyiz.';

  @override
  String get premiumTermsOfService => 'Hizmet Şartları';

  @override
  String get premiumPrivacyPolicy => 'Gizlilik politikası';

  @override
  String get premiumCheckoutStartFailedTitle => 'Ödeme başlatılamadı';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Ödeme başlatılırken bir sorun oluştu. Lütfen bir süre sonra tekrar deneyin.';

  @override
  String get premiumPlanUnavailable =>
      'Bu plan kullanılamıyor. Destekle iletişime geçin.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Bu plan kullanılamıyor. Bu kurulumun yöneticileriyle iletişime geçin.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Uygulamanın bu sürümünde fiyatlar biraz daha yüksektir, çünkü her ödemenin $percent kadarı dağıtım maliyetine gider.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Ödemeyi tamamla';

  @override
  String get premiumCompletePaymentBody =>
      'Ödemeyi tamamlamak için şimdi Stripe\'a yönlendiriliyorsunuz. Tamamladıktan sonra Fluxer\'a geri dönün.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Ödeme yöntemi seçin';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Otomatik Pix ile Brezilya bankanızdan doğrudan yinelenen ödemeleri yetkilendirin. Veya bir sonraki ekranda Stripe\'a kredi kartı bilgilerinizi girmek için kart kullanmayı seçin.';

  @override
  String get premiumUsePix => 'Pix\'i kullan';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Hindistan bankanızdan RBI uyumlu bir e-talimat ayarlamak için UPI ile ödeme yapın. Veya bir sonraki ekranda Stripe\'a kredi kartı bilgilerinizi girmek için kartı kullanmayı seçin.';

  @override
  String get premiumUseUpi => 'UPI ile ödeme yap';

  @override
  String get premiumUseCard => 'Kart kullan';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Faturalandırma portalı açılamadı';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Fatura portalı açılırken bir sorun oluştu. Lütfen bir süre sonra tekrar deneyin.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Zaten Visionary\'siniz';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary zaten kalıcı erişim içerir, bu yüzden yinelenen bir aboneliğe gerek yok. Yine de başkalarına hediye alabilirsiniz.';

  @override
  String get premiumExistingSubscriptionTitle => 'Abonelik zaten mevcut';

  @override
  String get premiumExistingSubscriptionBody =>
      'Bu hesap için mevcut bir Fluxer Plutonium aboneliği bulduk. Ödeme ayrıntılarını güncellemek veya yenileme durumunu kontrol etmek için güvenli faturalandırma portalında yönetin. Az önce ödeme yaptıysanız, bir dakika bekleyip bu sayfayı yeniden açın.';

  @override
  String get premiumPurchasesDisabledTitle => 'Satın alımlar kullanılamıyor';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Bu hesap için satın alımlar devre dışı bırakıldı. Yanlış görünüyorsa $supportEmail ile iletişime geçin.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Bu hesap için satın alımlar devre dışı bırakıldı. Yanlış görünüyorsa bu kurulumun yöneticileriyle iletişime geçin.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Fluxer Plutonium satın almak için hesabını talep et.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Fluxer Plutonium satın almadan önce e-postanı doğrulaman gerekiyor.';

  @override
  String get premiumPerkCommunities => 'Topluluklar';

  @override
  String get premiumPerkMessageCharacterLimit => 'Mesaj karakter sınırı';

  @override
  String get premiumPerkBookmarkedMessages => 'Yer işaretli mesajlar';

  @override
  String get premiumPerkFileUploadSize => 'Dosya yükleme boyutu';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Hareketli emoji kullanımı';

  @override
  String get premiumPerkVideoQuality => 'Video kalitesi';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Hareketli avatarlar ve profil banner\'ları';

  @override
  String get premiumPerkEarlyAccess => 'Yeni özelliklere erken erişim';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => '4K/60fps\'ye kadar';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly veya $yearly';
  }

  @override
  String get storePlutoniumMonthSuffix => '/ay';

  @override
  String get storePlutoniumYearSuffix => '/yıl';

  @override
  String get storePlutoniumPriceOr => 'veya';

  @override
  String get storePlutoniumEmojiTitle => 'Emojileriniz her yerde';

  @override
  String get storePlutoniumEmojiBody =>
      'Topluluklarınızdaki özel emojileri ve çıkartmaları bulunduğunuz her sohbete ve topluluğa getirin.';

  @override
  String get storePlutoniumProfileTitle => 'Öne çıkan bir profil';

  @override
  String get storePlutoniumProfileBody =>
      'Hareketli bir avatar ve başlık, abone rozeti, kullanıcı adınızdan sonra istediğiniz dört haneli etiket* ve her topluluk için ayrı bir profil edinin.';

  @override
  String get storePlutoniumFilesTitle => '500 MB\'a kadar dosya gönderin';

  @override
  String get storePlutoniumFilesBody =>
      'Videoların ve büyük dosyaların tamamını küçültmeden paylaşın. Ücretsiz hesaplar 25 MB\'a kadar gönderebilir.';

  @override
  String get storePlutoniumStreamTitle => '4K 60 FPS kalitesinde yayın yap';

  @override
  String get storePlutoniumStreamBody =>
      'Ekranınızı veya kameranızı saniyede 60 kare hızında 4K\'ya kadar paylaşın. Ücretsiz hesaplar 30 kare hızında 720p\'ye kadar yayın yapar.';

  @override
  String get storePlutoniumStreamTitleIos => 'Daha yüksek kalitede yayın yapın';

  @override
  String get storePlutoniumStreamBodyIos =>
      'Ekranınızı veya kameranızı uygulamada saniyede 60 kare hızında 1080p\'ye kadar, masaüstü uygulamasında ise 60 kare hızında 4K\'ya kadar paylaşın. Ücretsiz hesaplar 30 kare hızında 720p\'ye kadar yayın yapar.';

  @override
  String get storePlutoniumManageHeading => 'Aboneliğiniz';

  @override
  String get storePlutoniumCompareTitle =>
      'Ücretsiz ve Plutonium karşılaştırması';

  @override
  String get storePlutoniumCompareMobileNote =>
      'Bu özelliklerin tümü mobil uygulamada bulunmamaktadır. Bazıları yalnızca masaüstünde mevcuttur.';

  @override
  String get storePlutoniumNotAvailable => 'Mevcut değil';

  @override
  String get storePlutoniumAvailable => 'Mevcut';

  @override
  String get storePlutoniumCompareTag =>
      'Kullanıcı adınızdan sonraki 4 haneli sayıyı seçin*';

  @override
  String get storePlutoniumCompareProfile =>
      'Her topluluk için ayrı bir profil';

  @override
  String get storePlutoniumCompareBadge => 'Profilinizdeki abone rozeti';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Kaydedebileceğiniz görüntülü arama arka planları';

  @override
  String get storePlutoniumCompareCommunities =>
      'Katılabileceğiniz topluluklar';

  @override
  String get storePlutoniumCompareCharacters => 'Tek bir mesajdaki karakterler';

  @override
  String get storePlutoniumCompareBookmarks =>
      'Yer işaretlerine ekleyebileceğiniz mesajlar';

  @override
  String get storePlutoniumCompareUpload => 'Yükleyebileceğiniz en büyük dosya';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'Daha sonrası için kaydedebileceğiniz medya öğeleri';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Mesajlarda hareketli emojiler kullanın';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Herhangi bir toplulukta özel emojiler ve çıkartmalar kullanın';

  @override
  String get storePlutoniumCompareVideo =>
      'Görüntülü arama ve ekran paylaşımı kalitesi';

  @override
  String get storePlutoniumCompareAvatar =>
      'Animasyonlu avatar ve profil banner\'ı';

  @override
  String get storePlutoniumCompareEarlyAccess =>
      'Yeni özelliklere erken erişim';

  @override
  String get storePlutoniumCompareThemes => 'Uygulama için özel temalar';

  @override
  String get storePlutoniumVideoFree => '30 FPS ile 720p\'ye kadar';

  @override
  String get storePlutoniumVideoPlutonium => '60 FPS ile 4K\'ya kadar';

  @override
  String get storePlutoniumVideoPlutoniumIos =>
      'Uygulamada 60 FPS ile 1080p\'ye kadar, masaüstünde 60 FPS ile 4K\'ya kadar';

  @override
  String get storePlutoniumTagFootnote =>
      'Aynı kullanıcı adına sahip başka kimsenin kullanmadığı bir etiket seçebilirsiniz. Kullanıcı adları büyük/küçük harfe duyarlı değildir, bu nedenle Mina#4821 ve mina#4821 aynı kabul edilir. #0000 etiketi Fluxer Visionary üyeleri için ayrılmıştır.';

  @override
  String get storePlutoniumTagFootnoteIos =>
      'Yalnızca aynı kullanıcı adına sahip başka kimsenin kullanmadığı bir etiket seçebilirsiniz. Kullanıcı adları büyük/küçük harfe duyarlı değildir, bu nedenle Mina#4821 ve mina#4821 aynı kabul edilir.';

  @override
  String get storePlutoniumLearnVisionary =>
      'Visionary hakkında daha fazla bilgi edinin.';

  @override
  String get storePlutoniumDonatePrompt =>
      'Sadece Fluxer\'ın açık kaynak geliştirmesini mi desteklemek istiyorsunuz? ';

  @override
  String get storePlutoniumDonateLink => 'Bunun yerine bağış yapın.';

  @override
  String get storePlutoniumHighlightsLead =>
      'Abone olmak Fluxer\'ı finanse eder ve şunların kilidini açar';

  @override
  String get storePlutoniumHighlightEmoji =>
      'Tüm sohbetlerde özel emojiler ve çıkartmalar';

  @override
  String get storePlutoniumHighlightProfile =>
      'Hareketli profil, rozet ve özel 4 haneli numara';

  @override
  String get storePlutoniumHighlightFiles => '500 MB\'a kadar yükleme';

  @override
  String get storePlutoniumHighlightMessages =>
      '4.000 karaktere kadar mesaj gönderin';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Her topluluk için ayrı bir profil';

  @override
  String get storePlutoniumHighlightsMore => 'Ve daha fazlası';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'İptal edene kadar Google Play üzerinden otomatik olarak yenilenir.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Siz iptal edene kadar App Store üzerinden otomatik olarak yenilenir.';

  @override
  String get storePlutoniumAppleEula =>
      'Apple\'ın standart Kullanım Koşulları (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Satın alımları geri yükle';

  @override
  String get storePlutoniumRestoreDone =>
      'Plutonium aboneliğiniz geri yüklendi.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Bu Apple Account için geri yüklenecek bir Plutonium aboneliği yok.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Satın alımlar geri yüklenemedi. Birazdan tekrar deneyin.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Zaten bir Fluxer Plutonium aboneliğiniz var.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Bu cihazdaki Apple Account, farklı bir Fluxer hesabı için zaten Plutonium ödemesi yapıyor.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium eklenmedi';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store satın alımınızı onayladı ancak Plutonium bu hesaba eklenemedi. Tekrar denemek için “Satın alımları geri yükle” seçeneğine dokunun veya sorun devam ederse destek ekibiyle iletişime geçin.';

  @override
  String storePlutoniumSavePercent(int percent) {
    return '% $percent tasarruf edin';
  }

  @override
  String get storePlutoniumWaiting =>
      'Satın alma işlemi alındı. Plutonium etkinleştirildiğinde burada görünecektir.';

  @override
  String get storePlutoniumApprovalPending =>
      'Satın alımınız onay bekliyor. Onaylandığında Plutonium hesabınıza eklenir.';

  @override
  String get storePlutoniumLoadFailed =>
      'Plutonium planları yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get storePlutoniumRetry => 'Tekrar dene';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary zaten kalıcı erişim içerdiği için yinelenen bir aboneliğe gerek yok.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Gizlilik Paneli';

  @override
  String get userSettingsNavAuthorizedApps => 'Yetkili uygulamalar';

  @override
  String get userSettingsNavBlockedUsers => 'Engellenen kullanıcılar';

  @override
  String get userSettingsNavLinkedDevices => 'Bağlı cihazlar';

  @override
  String get userSettingsNavConnections => 'Bağlantılar';

  @override
  String get userSettingsNavLookAndFeel => 'Görünüm';

  @override
  String get userSettingsNavAccessibility => 'Erişilebilirlik';

  @override
  String get userSettingsNavChat => 'Sohbet';

  @override
  String get userSettingsNavAudioAndVideo => 'Ses ve görüntü';

  @override
  String get userSettingsNavShortcuts => 'Kısayollar';

  @override
  String get audioAndVideoAudioSectionTitle => 'Ses';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Mikrofonunu, hoparlörlerini ve ses işleme ayarlarını yapılandır.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Kameranı ve ekran paylaşımı kaliteni yapılandır.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => 'Arama içi davranış';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Sesli ve görüntülü aramalardaki onay uyarılarını yönet.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Giriş aygıtı';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Çıkış cihazı';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'Varsayılan';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Hoparlörü kullan';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Kapalıyken ses, ahizeden veya bağlı kulaklıktan çalınır.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Giriş sesi düzeyi';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Çıkış sesi düzeyi';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Ses işleme';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Odaklanmış ses';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Önerilen. Mikrofonunuzu temizleyerek net konuşma sağlar.';

  @override
  String get audioAndVideoDirectInputLabel => 'Doğrudan giriş';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Sesinizi olduğu gibi gönderir. Harici ses yazılımı kullanıyorsanız en iyisidir.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Özel';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Gürültü engelleme, yankı giderme ve kazanç ayarlarını kendiniz yapın.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Gürültü engelleme';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Yok';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Yankı engelleme';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Otomatik kazanç kontrolü';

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
  String get audioAndVideoMicTestSectionTitle => 'Mikrofon testi';

  @override
  String get audioAndVideoMicTestStartLabel => 'Mikrofon testini başlat';

  @override
  String get audioAndVideoMicTestStopLabel => 'Mikrofon testini durdur';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Kamerayı yansıt';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Kamera kalitesi';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Ekran paylaşımı kalitesi';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Kare hızı';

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
  String get audioAndVideoSkipHideOwnCameraConfirmLabel =>
      'Kameramı gizlerken sorma';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Ekran paylaşımımı gizlerken sorma';

  @override
  String get userSettingsNavNotifications => 'Bildirimler';

  @override
  String get notificationsGeneralSectionTitle => 'Genel';

  @override
  String get notificationsEnableNotificationsLabel =>
      'Bildirimleri etkinleştir';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Mesaj aldığınızda bildirim alın. Cihaz ayarlarınızda $productName için bildirimlere izin vermeniz gerekebilir. Kanal/topluluk bazında kontroller için bir topluluğun menüsünden bildirim ayarlarını açın.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Masaüstü bildirimlerini etkinleştir';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'İşletim sistemi bildirim merkezini kullanır. Kanal/topluluk bazında denetimler için bir topluluk simgesine sağ tıklayın ve bildirim ayarlarını açın.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Anlık bildirim hareketsizlik süresi';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName, bilgisayarınızın başındayken mobil cihazlarınıza anlık bildirim göndermemeye çalışır. Anlık bildirim almadan önce masaüstünde ne kadar süre hareketsiz kalmanız gerektiğini seçin.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute dakika';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes dakika';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => 'Bahsetme tercihi';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Yanıt bahsetme tercihi';

  @override
  String get notificationsMentionNoPreferenceName => 'Tercih yok';

  @override
  String get notificationsMentionNoPreferenceDescription =>
      'Gönderenin amacına saygı duyulur, @ bahsetme özelliğini açtıklarında uyarı gösterilmez';

  @override
  String get notificationsMentionPreferMentionName => '@bahsedilmeyi tercih et';

  @override
  String get notificationsMentionPreferMentionDescription =>
      'Yanıtlar varsayılan olarak sizden @bahseder, gönderen bunu kapatırsa uyarılır';

  @override
  String get notificationsMentionPreferNoMentionName =>
      '@bahsedilmemeyi tercih et';

  @override
  String get notificationsMentionPreferNoMentionDescription =>
      'Yanıtlar varsayılan olarak @bahsetmeyi atlar, gönderen bunu açarsa uyarılır';

  @override
  String get notificationsTtsSectionTitle => 'Metin okuma bildirimleri';

  @override
  String get notificationsTtsEnableCommandLabel =>
      '/tts konuşma oynatmayı etkinleştir';

  @override
  String get notificationsTtsEnableCommandDescription =>
      '/tts mesajınızı sesli okusun. Bu ayar kapalıyken bu komutlar normal metin olarak kalır.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Oynatma hızını şuradan ayarla ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Erişilebilirlik';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Otomatik mesaj seslendirmesi';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      '/tts komutuyla gelip gelmediğine bakılmaksızın gelen içeriği konuşmaya dönüştürür.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Tüm kanallar';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Hangi kanal açık olursa olsun, gelen her mesaj sesli okunsun.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Yalnızca aktif kanal';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Yalnızca görüntülediğiniz kanalı seslendirir. Seslendirme kanallar arasında sizi takip eder.';

  @override
  String get notificationsTtsModeNeverName => 'Asla otomatik değil';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Birisi /tts komutunu manuel olarak çalıştırmadıkça sessiz kalır.';

  @override
  String get notificationsTtsModeAriaLabel => 'Tüm mesajları sesli oku';

  @override
  String get notificationsSoundsSectionTitle => 'Sesler';

  @override
  String get notificationsMasterVolumeLabel => 'Ana ses düzeyi';

  @override
  String get notificationsMasterVolumeDescription =>
      'Tüm ses efektlerinin düzeyini ayarlar. Sese özel geçersiz kılmalar bunu yok sayar.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Varsayılan ses düzeyine sıfırla';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Tüm bildirim seslerini kapat';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Mevcut bildirim sesi ayarlarınız korunacaktır.';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Daha fazla ses efekti göster';

  @override
  String get notificationsShowFewerSoundEffects => 'Daha az ses efekti göster';

  @override
  String get notificationsPreviewSound => 'Sesi önizle';

  @override
  String get notificationsPerSoundVolumeTitle => 'Sese özel ses düzeyi';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Bireysel sesler için özel ses düzeyleri ayarlayın. Geçersiz kılma yapılmayan sesler ana ses düzeyini takip eder.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Etkin özel ses düzeyi geçersiz kılmaları: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Ana ayarı takip ediyor • %$effectiveValue';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return '$label sesini ana ses düzeyine sıfırla';
  }

  @override
  String get notificationsResetAllOverrides => 'Tüm geçersiz kılmaları sıfırla';

  @override
  String notificationsMuteSound(String label) {
    return '$label sesini kapat';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return '$label sesini aç';
  }

  @override
  String get notificationsSoundMessage => 'Topluluk mesajı bildirimleri';

  @override
  String get notificationsSoundDirectMessage => 'Doğrudan mesaj bildirimleri';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Mevcut kanal mesaj bildirimleri';

  @override
  String get notificationsSoundMute => 'Mikrofon kapatıldı';

  @override
  String get notificationsSoundUnmute => 'Mikrofon açıldı';

  @override
  String get notificationsSoundDeaf => 'Sağırlaştırıldı';

  @override
  String get notificationsSoundUndeaf => 'Sağırlaştırma kaldırıldı';

  @override
  String get notificationsSoundUserJoin => 'Kullanıcı kanala katıldı';

  @override
  String get notificationsSoundUserLeave => 'Kullanıcı kanaldan ayrıldı';

  @override
  String get notificationsSoundUserMove => 'Kullanıcı kanalı taşıdı';

  @override
  String get notificationsSoundViewerJoin => 'İzleyici yayına katıldı';

  @override
  String get notificationsSoundViewerLeave => 'İzleyici yayından ayrıldı';

  @override
  String get notificationsSoundVoiceDisconnect => 'Ses bağlantısı kesildi';

  @override
  String get notificationsSoundIncomingRing => 'Gelen arama';

  @override
  String get notificationsSoundCameraOn => 'Kamera açık';

  @override
  String get notificationsSoundCameraOff => 'Kamera kapalı';

  @override
  String get notificationsSoundScreenShareStart => 'Ekran paylaşımı başlatıldı';

  @override
  String get notificationsSoundScreenShareStop => 'Ekran paylaşımı durduruldu';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Push bildirim zaman aşımı güncellenemedi. Tekrar deneyin.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Bahsetme tercihi güncellenemedi. Tekrar deneyin.';

  @override
  String get notificationsPermissionDeniedTitle => 'Bildirimler engellendi';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Bildirimler etkinleştirilemedi. Devam etmek için bildirim iznine izin verin.';

  @override
  String get notificationsPushDeliveryProviderLabel =>
      'Anlık bildirim sağlayıcısı';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Dağıtıcı';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Seçilmedi';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle => 'Dağıtıcı seçin';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Anlık bildirim dağıtıcısını değiştir';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Ağ geçidi';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow this app to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Fluxer Push aktarıcısı';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Kullanımda';

  @override
  String get notificationsPushDeliveryRelayOff => 'Kapalı';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Kullanılmıyor';

  @override
  String get notificationsPushRelaySectionTitle => 'Anlık bildirim aktarıcısı';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider anlık bildirimleri yalnızca kendi hizmeti üzerinden iletir, bu yüzden bu cihazın bildirimleri Fluxer aktarıcısından geçer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Fluxer anlık bildirim aktarıcısını kullan';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Bunu kapatırsan bu cihazın bildirim kaydı silinir ve cihaz anlık bildirim almayı bırakır.';

  @override
  String get pushRelayConsentTitle => 'Anlık bildirim aktarıcısı';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider anlık bildirimleri yalnızca kendi hizmeti üzerinden iletir, bu yüzden bu cihazın bildirimleri Fluxer aktarıcısından geçer.';
  }

  @override
  String get pushRelayConsentNoticePrefix =>
      'Bu cihazda anlık bildirimleri açmak için ';

  @override
  String get pushRelayConsentNoticeLink =>
      'anlık bildirim aktarıcısı gizlilik bildirimini';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' kabul et. Cihaz başına yalnızca bir kez kabul etmen yeterli.';

  @override
  String get pushRelayConsentAgree => 'Kabul et ve devam et';

  @override
  String get pushRelayConsentDecline => 'Şimdi değil';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Dil ve Saat';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Arayüz dili';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Uygulama genelinde kullanılacak dili seçin';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Saat biçimi';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Uygulama genelinde saatlerin nasıl görüntüleneceğini seçin';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Saat biçimi seçimi';

  @override
  String get languageAndTimeTimeFormatAuto => 'Otomatik';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 saat';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 saat';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Uygulama dilinin saat biçimi: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Sistemin saat biçimi: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Saat biçimi için sistem yerel ayarını kullan';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Saat biçimi güncellenemedi';

  @override
  String get userSettingsNavDefaultApps => 'Varsayılan Uygulamalar';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Web Tarayıcısı';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Bir bağlantıya dokunduğunuzda hangi tarayıcının açılacağını seçin.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Bir site için bir uygulama yüklüyse, bağlantılar önce o uygulamada açılır.';

  @override
  String get defaultAppsWebBrowserInApp => 'Uygulama içi tarayıcı';

  @override
  String get defaultAppsWebBrowserExternal => 'Harici tarayıcı';

  @override
  String get userSettingsNavAppIcon => 'Uygulama simgesi';

  @override
  String get appIconSectionTitle => 'Uygulama simgesi';

  @override
  String get appIconSectionDescription =>
      'Ana ekranınızda hangi simgenin görüneceğini seçin.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Ana ekranınızda hangi simgenin görüneceğini seçin. Simgeyi değiştirmek uygulamayı yeniden başlatır.';

  @override
  String get appIconAndroidChangeTitle => 'Uygulama simgesi değiştirilsin mi?';

  @override
  String appIconAndroidChangeDescription(String productName) {
    return '$productName will restart to apply the new home screen icon.';
  }

  @override
  String get appIconAndroidChangeConfirm => 'Simgeyi değiştir';

  @override
  String get appIconOptionDefault => 'Varsayılan';

  @override
  String get appIconOptionStarfield => 'Yıldız alanı';

  @override
  String get appIconOptionSweden => 'İsveç';

  @override
  String get appIconOptionGreyscale => 'Gri tonlamalı';

  @override
  String get appIconOptionRainbow => 'Gökkuşağı';

  @override
  String get appIconOptionWaves => 'Dalgalar';

  @override
  String get appIconOptionChromaticAberration => 'Renk sapması';

  @override
  String get appIconOptionDefaultBrutalist => 'Brütalist';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Gri tonlamalı brütalist';

  @override
  String get appIconUnsupported =>
      'Uygulama simgesini değiştirme bu cihazda kullanılamıyor.';

  @override
  String get userSettingsNavAdvanced => 'Gelişmiş';

  @override
  String get advancedPerformanceReportingTitle => 'Performans raporlaması';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Share crash and performance data to help fix bugs in this app. This is off by default.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Çökme ve performans raporları gönder';

  @override
  String get advancedCrashReportingDescription =>
      'Reports go to the error tracker this build was set up with, even when you\'re signed in to another instance. They\'re linked to a random ID for this install and don\'t include your account ID, instance names or message content.';

  @override
  String get observabilityReportingConsentTitle =>
      'Çökmeleri düzeltmeye yardım edin';

  @override
  String get observabilityReportingConsentSubtitle =>
      'The app closed unexpectedly. Sending a crash report helps us find and fix the problem faster.';

  @override
  String get observabilityReportingConsentBody =>
      'Reports include crash logs, errors, performance data, network request timings and the screens and taps that led up to a problem, linked to a random ID for this install. They never include message content, and they go only to the error tracker this build was set up with. You can turn this off at any time.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Daha sonra etkinleştirmek için Ayarlar → Gelişmiş → $reportingToggle yolunu izleyin.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Çökme raporları gönder';

  @override
  String get observabilityReportingConsentDecline => 'Bir daha sorma';

  @override
  String get observabilityReportingConsentNotNow => 'Şimdi değil';

  @override
  String get advancedSettingsConfigure => 'Yapılandır';

  @override
  String get advancedSettingsCategoryPrivacy => 'Gizlilik';

  @override
  String get advancedSettingsCategoryAppearance => 'Görünüm';

  @override
  String get advancedSettingsCategoryAccessibility => 'Erişilebilirlik';

  @override
  String get advancedSettingsCategoryChat => 'Sohbet';

  @override
  String get advancedSettingsCategoryMedia => 'Medya';

  @override
  String get advancedSettingsCategoryVoice => 'Sesli';

  @override
  String get advancedSettingsCategoryDeveloper => 'Geliştirici';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Metin seçimini etkinleştir';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Uygulamada metin seçimine izin ver';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Video önizleme küçük resimlerini etkinleştir';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Videoyu sararken küçük resim veya canlı kare göster';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Dokunsal geri bildirim';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Dokunma ve eylemler için titreşim geri bildirimi. Cihazlar arasında eşitlenmez.';

  @override
  String get advancedSettingShowNekoLabel => 'Neko\'yu göster';

  @override
  String get advancedSettingShowNekoDescription =>
      'İmlecinizi takip eden Neko kedisi';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Sohbet girişinde Neko\'yu göster';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Sıçrama yakınlaştırma animasyonu';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Splash ekranından çıkarken logoyu küçült';

  @override
  String get advancedSettingSplashQuotesLabel => 'Açılış ekranı alıntıları';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Açılış ekranında rastgele bir alıntı gösterir. Cihazlar arasında eşitlenmez.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Klavye ipuçları';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Araç ipuçlarında klavye kısayolu ipuçları';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Favorileri etkinleştir';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Uygulama genelinde favorileri göster';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Sesli kanala katılma davranışı';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Topluluk sesli kanallarına katılmak için onay veya çift tıklama';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Sesli kanallara katılmak için çift tıklama gerektir';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Sesli kanallara katılmadan önce onayla';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Seçildiğinde GIF\'leri otomatik gönder';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'GIF\'leri seçiciden onay almadan otomatik olarak gönderin';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'GIF favorilerini kayıtlı medya olarak kaydet';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'Yıldızlı GIF favorilerinin nasıl depolanacağını seçin';

  @override
  String get advancedSettingMediaButtonsLabel => 'Medya düğmeleri';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Medya eklerinde ve gömülü içeriklerde hangi düğmelerin ve göstergelerin görüneceğini özelleştirin';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Göndermeden önce ekleri yükle';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Ekler, mesaj girişine eklenir eklenmez yüklenmeye başlar';

  @override
  String get advancedSettingStripTrackingLabel =>
      'URL\'lerden izleme parametrelerini kaldır';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Gönderdiğiniz mesajlardaki URL\'lerden izleme parametrelerini otomatik olarak kaldırın';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Tüm harici bağlantılara güven';

  @override
  String get advancedSettingSearchEnginesLabel => 'Arama motorları';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Seçili metinden kullanılacak arama motorlarını yapılandırın';

  @override
  String get advancedSettingTranslatorsLabel => 'Çevirmenler';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Seçilen metinden kullanılan çeviri sağlayıcılarını yapılandırın';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Ters görsel arama';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Ters görsel arama sağlayıcıları';

  @override
  String get advancedSettingMessageActionBarLabel => 'Mesaj işlem çubuğu';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Mesajların üzerine gelindiğinde görünen işlem çubuğunu özelleştirin';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'İfade otomatik tamamlama';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Mesaj giriş alanında iki nokta üst üste yazdığınızda neyin görünmesini istediğinizi seçin';

  @override
  String get advancedSettingInputButtonsLabel => 'Mesaj giriş düğmeleri';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Mesaj girişinde hangi düğmelerin gösterileceğini seçin';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Mesaj gönderirken en alta kaydır';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Bir mesaj gönderdikten sonra sohbetin nasıl ilerleyeceğini seçin';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      '\"Tümünü okundu olarak işaretle\" onayını atla';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Tüm okunmamış gelen kutusu kanallarını onay sormadan hemen okundu olarak işaretle';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Sessize alınmış kanalları varsayılan olarak gizle';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Sessize aldığınız kanalları topluluk kenar çubuklarından gizleyin';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'GIF göstergesini göster';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Ek süresi dolma göstergesini göster';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Silme düğmesini göster';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'İndirme düğmesini göster';

  @override
  String get advancedSettingShowMediaFavoriteLabel => 'Favori düğmesini göster';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Gömülü içerik gizleme düğmesini göster';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Mesaj işlem çubuğunu göster';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Sadece daha fazla göster düğmesini göster';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Hızlı tepkileri göster';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Shift ile genişletmeyi etkinleştir';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'İfade otomatik tamamlama özelliğinde varsayılan emojileri göster';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'İfade otomatik tamamlama özelliğinde özel emojileri göster';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'İfade otomatik tamamlama özelliğinde çıkartmaları göster';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'Kayıtlı medyayı ifade otomatik tamamlamada göster';

  @override
  String get advancedSettingShowGifsButtonLabel => 'GIF düğmesini göster';

  @override
  String get advancedSettingShowMediaButtonLabel => 'Medya düğmesini göster';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Çıkartma düğmesini göster';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Emoji düğmesini göster';

  @override
  String get advancedSettingShowSendButtonLabel => 'Gönder düğmesini göster';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Yeni cihaz uyarılarını göster';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Yeni ses cihazı bağlandığında sor';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Bağlantı sesi düzeyi denetimleri';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Ses menülerinde cihaza özel katılımcı ses seviyesi kaydırıcılarını göster';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Ekran paylaşımı önizleme davranışı';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Önizleme, açılır pencere ve yayın küçük resmi davranışı';

  @override
  String get advancedSettingScreenShareCodecLabel => 'Ekran paylaşımı kodeği';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Ekran paylaşımı için video kodeği';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Otomatik (önerilen)';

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
      'Arka planda ekran paylaşımı önizlememi duraklat';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Yayın önizleme küçük resmimi gizle';

  @override
  String get advancedSettingDeveloperModeLabel =>
      'Geliştirici modunu etkinleştir';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Geliştirici modunu etkinleştir';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Varsayılan arama motoru';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Seçili metni ararken varsayılan olarak hangi arama motorunun kullanılacağını seçin.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Yerleşik arama motorları';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Yerleşik arama motorlarını etkinleştirin veya devre dışı bırakın. Etkin motorlar, metin seçildiğinde mesaj bağlam menüsünde görünür.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'Özel arama motorları';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Özel URL deseniyle kendi arama motorlarınızı ekleyin. Arama metni için yer tutucu olarak \'$query\' kullanın.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Arama motoru ekle';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Aşağıdan en az bir arama motorunu etkinleştirin.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Arama motorunu kaldır';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Varsayılan çevirmen';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Seçili metni çevirirken varsayılan olarak hangi çevirmenin kullanılacağını seçin.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Yerleşik çevirmenler';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Yerleşik çevirmenleri etkinleştirin veya devre dışı bırakın. Etkinleştirilen çevirmenler, metin seçildiğinde mesaj bağlam menüsünde görünür.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Özel çevirmenler';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Kendi çevirmenlerinizi özel bir URL deseniyle ekleyin. Çevrilecek metin için yer tutucu olarak \'$query\' kullanın.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Çevirmen ekle';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Aşağıdan en az bir çeviri sağlayıcısını etkinleştirin.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Çevirmeni kaldır';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Varsayılan ters görsel arama';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Bir görseli ararken hangi ters görsel arama hizmetinin varsayılan olarak kullanılacağını seçin.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Yerleşik ters görsel arama';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Yerleşik ters görsel arama sağlayıcılarını etkinleştirin veya devre dışı bırakın. Etkin sağlayıcılar görsel seçeneklerinde görünür.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Özel ters görsel arama';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Özel bir URL deseniyle kendi ters görsel arama sağlayıcılarınızı ekleyin. Görsel URL\'si için yer tutucu olarak \'$url\' kullanın.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Ters görsel arama ekle';

  @override
  String searchProviderSearchWith(String engine) {
    return '$engine ile ara';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return '$engine ile çevir';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Aşağıdan en az bir ters görsel arama sağlayıcısını etkinleştirin.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Ters görsel aramayı kaldır';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Arama motoru ekle';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Arama motorunu düzenle';

  @override
  String get advancedSettingAddTranslatorTitle => 'Çeviri sağlayıcısı ekle';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Çeviri sağlayıcısını düzenle';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Ters görsel arama motoru ekle';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Ters görsel arama motorunu düzenle';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Ad';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL deseni';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Arama motorum';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Çevirmenim';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Ters görsel aramam';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return '\'$query\' yerine arama metnini girin.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return '\'$query\' olarak kullanılır';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Görsel URL\'sinin eklenmesi gereken yere \'$url\' ifadesini kullanın.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Ad gerekli.';

  @override
  String get advancedSettingSearchProviderUrlRequired => 'URL deseni gerekli.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL deseni \'$query\' içermelidir.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL deseni \'$url\' yer tutucusunu içermelidir.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'URL deseni geçerli bir URL olmalıdır.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Ekle';

  @override
  String get advancedSettingEditSearchProviderAction => 'Düzenle';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Kaldır';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return '$engineName kaldırmak istediğinizden emin misiniz?';
  }

  @override
  String get userSettingsNavApplications => 'Uygulamalar';

  @override
  String get userSettingsNavAppLogs => 'Uygulama Günlükleri';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Fluxer uygulaması gizlilik politikası';

  @override
  String get userSettingsTitle => 'Ayarlar';

  @override
  String get userSettingsCopyAppInfo => 'Uygulama bilgilerini kopyala';

  @override
  String get userSettingsNavDeveloperTools => 'Geliştirici araçları';

  @override
  String get userSettingsNavLimitsConfig => 'Limitler Yapılandırması';

  @override
  String get userSettingsNavFeatureFlags => 'Özellik Bayrakları';

  @override
  String get userSettingsNavHelp => 'Yardım ve destek';

  @override
  String get userSettingsNavWhatsNew => 'Yenilikler';

  @override
  String get userSettingsJoinFluxerLabs => 'Fluxer Labs\'a Katıl';

  @override
  String get userSettingsGiveFeedback => 'Geri bildirim ver';

  @override
  String get userSettingsNavAppLicenses => 'Uygulama Lisansları';

  @override
  String get userSettingsAppLicensesDescription =>
      'Bu uygulamada kullanılan açık kaynaklı yazılımlar. Bu uygulama Flutter ile oluşturulmuştur.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Uygulama lisansları yüklenemedi.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lisans',
      one: '$count lisans',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Çıkış yap';

  @override
  String get userSettingsLogOutConfirmTitle => 'Çıkış yapılsın mı?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'İstediğiniz zaman tekrar giriş yapabilirsiniz.';

  @override
  String get quickSwitcherTabSearch => 'Ara';

  @override
  String get quickSwitcherTabFriends => 'Arkadaşlar';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Kanallarda, kişilerde veya topluluklarda ara';

  @override
  String get quickSwitcherSearchFriends => 'Arkadaş ara';

  @override
  String get quickSwitcherNoMatchesFound => 'Eşleşme bulunamadı';

  @override
  String get quickSwitcherEmptyHint =>
      'Farklı bir ad deneyin veya sonuçları filtrelemek için @ / # / ! / * ön eklerini kullanın.';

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
  String get quickSwitcherSectionPeople => 'Kişiler';

  @override
  String get quickSwitcherSectionGroupMessages => 'Grup mesajları';

  @override
  String get quickSwitcherSectionTextChannels => 'Metin kanalları';

  @override
  String get quickSwitcherSectionThreads => 'Alt başlıklar';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Sesli kanallar';

  @override
  String get quickSwitcherSectionCommunities => 'Topluluklar';

  @override
  String get quickSwitcherSectionSettings => 'Ayarlar';

  @override
  String get quickSwitcherHomeLabel => 'Giriş';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Doğrudan mesajlar';

  @override
  String get quickSwitcherFavoritesLabel => 'Favoriler';

  @override
  String get quickSwitcherUserSettingsLabel => 'Kullanıcı ayarları';

  @override
  String get quickSwitcherNotificationsLabel => 'Bildirimler';

  @override
  String get quickSwitcherBookmarksLabel => 'Yer işaretleri';

  @override
  String get savedMessagesEmptyTitle => 'Yer işareti yok';

  @override
  String get savedMessagesEmptyBody =>
      'Mesajları daha sonra görmek için yer işaretlerine ekleyin.';

  @override
  String get savedMessagesEndBody => 'Burada başka gösterilecek bir şey yok.';

  @override
  String get savedMessagesRemoveTooltip => 'Yer işaretini kaldır';

  @override
  String get savedMessagesAddedToast => 'Yer işaretlerine eklendi';

  @override
  String get savedMessagesRemovedToast => 'Yer işaretlerinden kaldırıldı';

  @override
  String get quickSwitcherMentionsLabel => 'Bahsetmeler';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Henüz arkadaş yok';

  @override
  String get quickSwitcherFriendsEmptyHint =>
      'Başlamak için bir arkadaş ekleyin.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Bu aramaya uyan arkadaş bulunamadı';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Farklı bir ad deneyin.';

  @override
  String get quickSwitcherSearchAliasUser => 'Kullanıcı';

  @override
  String get quickSwitcherSearchAliasYou => 'Sen';

  @override
  String get quickSwitcherSearchAliasDm => 'DM';

  @override
  String get quickSwitcherSearchAliasDms => 'DM\'ler';

  @override
  String get quickSwitcherSearchAliasMessages => 'Mesajlar';

  @override
  String get quickSwitcherSearchAliasFav => 'Favoriler';

  @override
  String get quickSwitcherSearchAliasStarred => 'Yıldızlı';

  @override
  String get quickSwitcherSearchAliasInbox => 'Gelen kutusu';

  @override
  String get quickSwitcherSearchAliasSaved => 'Kaydedildi';

  @override
  String get uiClose => 'Kapat';

  @override
  String get chatJumpToBottom => 'Aşağıya atla';

  @override
  String get chatUnreadDividerNew => 'Yeni';

  @override
  String get uiConfirm => 'Onayla';

  @override
  String get uiUnderstood => 'Anladım';

  @override
  String get uiLoading => 'Yükleniyor';

  @override
  String get uiSearch => 'Ara';

  @override
  String get uiStartCall => 'Aramayı başlat';

  @override
  String get uiStartVideoCall => 'Görüntülü arama başlat';

  @override
  String get uiPlay => 'Oynat';

  @override
  String get uiPause => 'Duraklat';

  @override
  String get uiDownload => 'İndir';

  @override
  String get uiMoreActions => 'Diğer işlemler';

  @override
  String get uiUnsavedChanges => 'Kaydedilmemiş değişiklikler';

  @override
  String get uiReset => 'Sıfırla';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Renk seçiciyi aç';

  @override
  String get uiSelectPlaceholder => 'Seç';

  @override
  String get uiSearchPlaceholder => 'Ara';

  @override
  String get uiNoOptionsFound => 'Seçenek bulunamadı';

  @override
  String get uiDismissNotification => 'Bildirimi kapat';

  @override
  String get uiColorPickerTitle => 'Renk seçici';

  @override
  String get mentionConfirmTitle => 'Herkesi etiketle?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return '$count üye bilgilendirilecek. Devam edilsin mi?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return '$count çevrimiçi üye bilgilendirilecek. Devam edilsin mi?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Bu işlem, $roleName rolüne sahip $count üyeyi bilgilendirecek. Devam edilsin mi?';
  }

  @override
  String get mentionConfirmButton => 'Bahset';

  @override
  String get composerEmojiUnavailable => 'Bu emojiyi burada kullanamazsın.';

  @override
  String get instanceUrlLabel => 'Kurulum URL\'si';

  @override
  String get instanceUrlPlaceholder => 'chat.example.org';

  @override
  String get instanceUrlHelper =>
      'Enter the exact address of the instance you want to use, such as chat.example.org or 203.0.113.5:8443.';

  @override
  String get resetToDefaultInstance => 'Reset to default instance';

  @override
  String get instanceConnect => 'Bağlan';

  @override
  String get instanceConnecting => 'Bağlanıyor…';

  @override
  String get instanceConnectFailed => 'Kuruluma bağlanılamadı';

  @override
  String instanceConnectFailedDomain(String domain) {
    return '$domain adresine bağlanılamadı. Tekrar deneyin.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Bu kurulumun yapılandırması okunamadı. Adresi kontrol edip tekrar deneyin.';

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
  String get instanceCompatibilityTitle => 'Bu kurulum kullanılamıyor';

  @override
  String get instanceCompatibilityRetry => 'Tekrar dene';

  @override
  String get instanceCompatibilityUpdateApp => 'Uygulamayı güncelle';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Güncellemeler için durum sayfasını kontrol edin.';

  @override
  String get instanceCompatibilityStatusPageLink => 'durum sayfası';

  @override
  String get recentInstances => 'Son kurulumlar';

  @override
  String removeRecentInstance(String domain) {
    return '$domain kurulumunu son kurulumlardan kaldır';
  }

  @override
  String get instanceSheetTitle => 'Kuruluma bağlan';

  @override
  String get changeInstance => 'Değiştir';

  @override
  String get instanceConnectionRequired =>
      'Giriş yapmak için kuruluma bağlanın';

  @override
  String get guildNavbarDirectMessages => 'Doğrudan mesajlar';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Toplulukları keşfet';

  @override
  String get discoveryExplore => 'Keşfet';

  @override
  String get discoveryExplorePublicCommunities =>
      'Herkese açık toplulukları keşfedin';

  @override
  String get discoveryListingSubheading =>
      'Topluluğunuzu buraya mı listelemek istiyorsunuz? Topluluğunuzun ayarları > Keşfet bölümündeki gereksinimleri karşılıyorsanız başvurun.';

  @override
  String get discoverySearchCommunities => 'Toplulukları ara';

  @override
  String get discoveryFilterByLanguage => 'Dile göre filtrele';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Tüm diller';

  @override
  String get discoveryAllCategories => 'Tümü';

  @override
  String get discoveryCategoryGaming => 'Oyun';

  @override
  String get discoveryCategoryMusic => 'Müzik';

  @override
  String get discoveryCategoryEntertainment => 'Eğlence';

  @override
  String get discoveryCategoryEducation => 'Eğitim';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Bilim ve teknoloji';

  @override
  String get discoveryCategoryContentCreator => 'İçerik üreticisi';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime ve manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Filmler ve TV';

  @override
  String get discoveryCategoryOther => 'Diğer';

  @override
  String get discoveryNoCommunitiesMatch => 'Hiçbir topluluk eşleşmiyor.';

  @override
  String get discoveryJoinCommunity => 'Topluluğa katıl';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Katılundu';

  @override
  String discoveryOnlineCount(String count) {
    return '$count çevrimiçi';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString üye',
      one: '$countString üye',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Açıklama yok.';

  @override
  String get discoveryCommunities => 'Topluluklar';

  @override
  String get discoveryJoinErrorGenericTitle => 'Bu topluluğa katılamadınız';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Bir şeyler ters gitti. Lütfen birazdan tekrar deneyin.';

  @override
  String get discoveryJoinErrorFullTitle => 'Bu topluluk dolu';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Bu topluluk üye sınırına ulaştı, bu yüzden şu anda katılamazsınız.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => 'Topluluk sınırına ulaştınız';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Katılabileceğiniz en fazla topluluk sayısına ulaştınız. Birinden ayrılıp tekrar deneyin.';

  @override
  String get discoveryJoinErrorBannedTitle => 'Bu topluluğa katılamazsınız';

  @override
  String get discoveryJoinErrorBannedMessage => 'Bu topluluktan yasaklandınız.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Bu topluluk artık kullanılamıyor';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Keşfet\'ten kaldırılmış veya yeni katılımları kapatmış olabilir. Sayfayı yenilediğinizde bir daha görmezsiniz.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Çok hızlı gidiyorsunuz';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Lütfen bir süre bekleyip tekrar deneyin.';

  @override
  String get guildNavbarAddCommunity => 'Topluluk ekle';

  @override
  String get guildNavbarHelp => 'Yardım';

  @override
  String get scrollIndicatorNew => 'Yeni';

  @override
  String get scrollIndicatorNewMessages => 'Yeni mesajlar';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return '$folderName klasörünü daralt';
  }

  @override
  String get guildNavbarGuildSelected => 'seçildi';

  @override
  String get guildNavbarGuildUnread => 'okunmadı';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anma',
      one: '$count anma',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'sessize alındı';

  @override
  String get authShowPassword => 'Parolayı göster';

  @override
  String get authHidePassword => 'Parolayı gizle';

  @override
  String get authCheckStillWorking => 'Hâlâ çalışıyor…';

  @override
  String get authVerificationFailed =>
      'Doğrulama tamamlanamadı. Tekrar deneyin.';

  @override
  String get chatLoadingMessages => 'Mesajlar yükleniyor';

  @override
  String get friendsMessageFriend => 'Mesaj';

  @override
  String get friendsFriendActions => 'Arkadaş eylemleri';

  @override
  String get friendsAcceptRequest => 'Arkadaşlık isteğini kabul et';

  @override
  String get friendsDeclineRequest => 'Arkadaşlık isteğini reddet';

  @override
  String get friendsCancelRequest => 'Arkadaşlık isteğini iptal et';

  @override
  String get friendsOpenInbox => 'Gelen kutusu';

  @override
  String get friendsPageTitle => 'Arkadaşlarım';

  @override
  String get friendsActiveNowTitle => 'Şu an aktif';

  @override
  String get friendsActiveNowEmptyTitle => 'Şimdilik sessiz...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Arkadaşlarınız sesli kanallarda aktif olduğunda etkinlikleri burada görünür.';

  @override
  String get friendsTabOnline => 'Çevrimiçi';

  @override
  String get friendsTabAll => 'Tümü';

  @override
  String get friendsTabPending => 'Beklemede';

  @override
  String get friendsTabBlocked => 'Engellendi';

  @override
  String get friendsSearchOnline => 'Çevrimiçi arkadaş ara';

  @override
  String get friendsSearchAll => 'Arkadaş ara';

  @override
  String get friendsSearchPending => 'Bekleyen istekleri ara';

  @override
  String get friendsSearchBlocked => 'Engellenen kullanıcılarda ara';

  @override
  String get friendsEmptySearchTitle => 'Bu aramaya uyan arkadaş bulunamadı';

  @override
  String get friendsEmptySearchBody =>
      'Başka bir ad deneyin veya yazımınızı kontrol edin.';

  @override
  String get friendsEmptyOnlineTitle => 'Çevrimiçi arkadaş yok';

  @override
  String get friendsEmptyOnlineBody =>
      'Çevrimiçi olduklarında burada görünecekler.';

  @override
  String get friendsEmptyAllTitle => 'Henüz arkadaş yok';

  @override
  String get friendsEmptyAllBody => 'Gideceğimiz yere daha çok arkadaş lazım.';

  @override
  String get friendsEmptyPendingTitle => 'Bekleyen istek yok';

  @override
  String get friendsEmptyPendingBody =>
      'Bekleyen arkadaşlık istekleri burada görünür.';

  @override
  String get friendsEmptyBlockedBody => 'Kimseyi engellemediniz.';

  @override
  String get friendsOutgoingStatus => 'Giden arkadaşlık isteği';

  @override
  String get friendsBlockedStatus => 'Engellendi';

  @override
  String get profileRemoveFriend => 'Arkadaşlıktan çıkar';

  @override
  String get profileUnblockUser => 'Kullanıcının engelini kaldır';

  @override
  String get profileAcceptFriendRequest => 'Arkadaşlık isteğini kabul et';

  @override
  String get profileCancelFriendRequest => 'Arkadaşlık isteğini iptal et';

  @override
  String get profileSendFriendRequest => 'Arkadaş ekle';

  @override
  String get accountOverflowMenu => 'Hesap seçenekleri';

  @override
  String get navHome => 'Ana Sayfa';

  @override
  String get navNotifications => 'Bildirimler';

  @override
  String get navYou => 'Sen';

  @override
  String get guildFolderSettingsTitle => 'Klasör ayarları';

  @override
  String get guildFolderNameLabel => 'Klasör adı';

  @override
  String get guildFolderColorLabel => 'Klasör rengi';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Daraltıldığında simgeyi göster';

  @override
  String get guildFolderIconLabel => 'Klasör simgesi';

  @override
  String get guildFolderDelete => 'Klasörü sil';

  @override
  String get guildFolderIconFolder => 'Klasör';

  @override
  String get guildFolderIconStar => 'Yıldız';

  @override
  String get guildFolderIconHeart => 'Kalp';

  @override
  String get guildFolderIconBookmark => 'Yer işareti';

  @override
  String get guildFolderIconGameController => 'Oyun kumandası';

  @override
  String get guildFolderIconShield => 'Kalkan';

  @override
  String get guildFolderIconMusicNote => 'Müzik notu';

  @override
  String get guildFolderMarkAsRead => 'Klasörü okundu olarak işaretle';

  @override
  String get guildBulkMuteCommunities => 'Toplulukları sessize al';

  @override
  String get guildBulkUnmuteCommunities => 'Toplulukları sessizden çıkar';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Topluluk bildirim ayarları';

  @override
  String get guildBulkCommunityPrivacySettings => 'Topluluk gizlilik ayarları';

  @override
  String get guildBulkAllowEveryoneAndHere => '@everyone ve @here\'a izin ver';

  @override
  String get guildBulkAllowRoleMentions => 'Rol bahsetmelerine izin ver';

  @override
  String get guildBulkEnableMobilePush =>
      'Mobil anlık bildirimleri etkinleştir';

  @override
  String get guildBulkDisableMobilePush => 'Mobil anlık bildirimleri kapat';

  @override
  String get guildBulkAllowDirectMessages => 'Doğrudan mesajlara izin ver';

  @override
  String get guildBulkBlockDirectMessages => 'Doğrudan mesajları engelle';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Botlardan doğrudan mesajlara izin ver';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Bot doğrudan mesajlarını engelle';

  @override
  String get guildNavbarGroupDm => 'Grup DM';

  @override
  String get guildNavbarCreateChannel => 'Kanal oluştur';

  @override
  String get guildNavbarChannelType => 'Kanal türü';

  @override
  String get guildNavbarTextChannel => 'Metin kanalı';

  @override
  String get guildNavbarTextChannelDescription =>
      'Mesaj, resim, GIF ve emoji gönderin';

  @override
  String get guildNavbarVoiceChannel => 'Sesli kanal';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Sesli, görüntülü ve ekran paylaşımıyla birlikte takılın';

  @override
  String get guildNavbarLinkChannel => 'Bağlantı Kanalı';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Harici bir web sitesine veya kaynağa hızlı erişim';

  @override
  String get guildNavbarNameLabel => 'Ad';

  @override
  String get guildNavbarNewChannelHint => 'yeni-kanal';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://ornek.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Kanal türü seçimi';

  @override
  String get guildNavbarPrivateChannel => 'Özel kanal';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Yalnızca seçilen üyeler ve roller bu kanalı görebilecek.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Üyeler veya roller ekle';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Üyeleri veya rolleri ara';

  @override
  String get guildNavbarCreateCategory => 'Kategori oluştur';

  @override
  String get guildNavbarNewCategoryHint => 'Yeni kategori';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return '$communityName davet et';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Alıcılar #$channelName kanalına yönlendirilecek';
  }

  @override
  String get guildNavbarSearchFriends => 'Arkadaş ara';

  @override
  String get guildNavbarNoFriendsYet => 'Henüz arkadaş yok';

  @override
  String get guildNavbarNoResults => 'Sonuç bulunamadı';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Veya bir arkadaşınıza davet bağlantısı gönderin:';

  @override
  String get guildNavbarInviteLink => 'Davet bağlantısı';

  @override
  String get guildNavbarCopy => 'Kopyala';

  @override
  String get guildNavbarCopied => 'Kopyalandı!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Davet bağlantınız 7 gün içinde sona erer.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Bu davet bağlantısının süresi hiç dolmaz.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Davet bağlantınız $duration içinde sona erer.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Davet bağlantısını düzenle';

  @override
  String get guildNavbarInviteLinkSettings => 'Davet bağlantısı ayarları';

  @override
  String get guildNavbarExpireAfter => 'Sona erme süresi';

  @override
  String get guildNavbarMaxUses => 'Maksimum kullanım sayısı';

  @override
  String get guildNavbarGrantTemporaryMembership => 'Geçici Üyelik Ver';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Rol atanmadığı sürece üyeler çevrimdışı olduklarında kaldırılacaktır';

  @override
  String get guildNavbarCreateNewLink => 'Yeni bağlantı oluştur';

  @override
  String get guildNavbarSent => 'Gönderildi';

  @override
  String get guildNavbarInvite => 'Davet Et';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Topluluktan ayrıl';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Bu topluluktan ayrılmak istediğinizden emin misiniz? Artık hiçbir mesajı göremeyeceksiniz.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Topluluktan ayrıl';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Bu topluluktaki mesajlarınızı silmek istiyor musunuz?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Burada, her kanalda gönderdiğiniz her mesajı kalıcı olarak silin. Geri alınamaz.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Mesajlarımı sil';

  @override
  String get guildNavbarDeletedYourMessages => 'Mesajlarınız silindi';

  @override
  String get guildNavbarCouldNotDeleteYourMessages => 'Mesajlarınız silinemedi';

  @override
  String get guildNavbarRemoveOverride => 'Geçersiz kılmayı kaldır';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return '$formattedDate tarihine kadar sessize alındı';
  }

  @override
  String get channelMutedHint => 'Sessize alındı';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Yalnızca $productName personeli tarafından erişilebilir';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Bu toplulukta davetler şu anda duraklatıldı';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Davetler şüpheli bir baskından sonra duraklatıldı';

  @override
  String get guildNavbarDurationNever => 'asla';

  @override
  String get guildNavbarDuration30Minutes => '30 dakika';

  @override
  String get guildNavbarDuration1Hour => '1 saat';

  @override
  String get guildNavbarDuration6Hours => '6 saat';

  @override
  String get guildNavbarDuration12Hours => '12 saat';

  @override
  String get guildNavbarDuration1Day => '1 gün';

  @override
  String get guildNavbarDuration7Days => '7 gün';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count saniye';
  }

  @override
  String get guildNavbarNever => 'Asla';

  @override
  String get guildNavbarNoLimit => 'Sınır yok';

  @override
  String get guildNavbarOneUse => '1 kullanım';

  @override
  String guildNavbarUses(int count) {
    return '$count kullanım';
  }

  @override
  String get guildMenuMarkAsRead => 'Okundu olarak işaretle';

  @override
  String get guildMenuInviteMembers => 'Üye davet et';

  @override
  String get guildMenuCommunitySettings => 'Topluluk ayarları';

  @override
  String get guildMenuEditCommunityProfile => 'Topluluk profilini düzenle';

  @override
  String get guildMenuUnmuteCommunity => 'Topluluğu sessizden çıkar';

  @override
  String get guildMenuMuteCommunity => 'Topluluğu sessize al';

  @override
  String get guildMenuHideMutedChannels => 'Sessize alınmış kanalları gizle';

  @override
  String get guildMenuDebugCommunity => 'Toplulukta hata ayıkla';

  @override
  String get guildMenuCopyCommunityId => 'Topluluk kimliğini kopyala';

  @override
  String get guildMenuReportCommunity => 'Topluluğu bildir';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return '$formattedTime kadar';
  }

  @override
  String get guildMenuSettingsGeneral => 'Genel';

  @override
  String get guildMenuSettingsRoles => 'Roller ve İzinler';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Çıkartmalar';

  @override
  String get guildMenuSettingsSafetyModeration => 'Güvenlik ve Moderasyon';

  @override
  String get guildMenuSettingsActivityLog => 'Etkinlik günlüğü';

  @override
  String get guildMenuSettingsWebhooks => 'Webhook\'lar';

  @override
  String get guildMenuSettingsDiscovery => 'Keşfet';

  @override
  String get guildMenuSettingsMembers => 'Üyeler';

  @override
  String get guildMenuSettingsInviteLinks => 'Davetler';

  @override
  String get guildMenuSettingsBans => 'Yasaklamalar';

  @override
  String get guildMenuSettingsChannels => 'Kanallar';

  @override
  String get guildSettingsNoPermission =>
      'Bu ayarlar sekmesini görüntüleme izniniz yok.';

  @override
  String get guildSettingsOverviewIconTitle => 'Simge';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banner';

  @override
  String get guildSettingsOverviewNameTitle => 'Ad';

  @override
  String get guildSettingsOverviewNameHint => 'Harika topluluğum';

  @override
  String get guildSettingsCreateRole => 'Rol oluştur';

  @override
  String get guildSettingsRolesListTitle => 'Roller';

  @override
  String get guildSettingsRolesNewRole => 'Yeni rol';

  @override
  String get guildSettingsRolesDeleteRole => 'Rolü sil';

  @override
  String get guildSettingsRolesBackToRoles => 'Rollere geri dön';

  @override
  String get guildSettingsBackToSettings => 'Ayarlara geri dön';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return '\"$name\" Düzenle';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Rol ayarlarını ve izinlerini yapılandırın';

  @override
  String get guildSettingsRolesDisplaySection => 'Göster';

  @override
  String get guildSettingsRolesRoleName => 'Rol adı';

  @override
  String get guildSettingsRolesRoleColor => 'Rol rengi';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Bir renk yazın (hex, rgb(), hsl() veya ad) ya da seçiciyi kullanın.';

  @override
  String get guildSettingsRolesShowSeparately => 'Bu rolü ayrı göster';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Bu role sahip üyeleri üye listesinde kendi bölümlerinde listeler.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Bu rolden bahsedilmesine izin ver';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Bu ayardan bağımsız olarak, \"$permission\" iznine sahip üyeler rolleri her zaman belirtebilir.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Rol simgesi';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Bir görsel yükleyin veya bir emoji seçin. Üyelerde, simgesi olan en yüksek rollerinin simgesi görünür.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. En az $minimumSize, en fazla $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Rol simgesi yükle';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Geçerli rol simgesi, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Geçerli rol simgesi, yüklenen görsel';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Emoji seç';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Görsel yükle';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Simgeyi kaldır';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Hareketli simgeler desteklenmez. Statik bir görsel kullanın.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Bu dosya türü desteklenmiyor. Desteklenen türler: $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Bu görsel yüklenemedi. Başka bir tane deneyin.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Mesajlar böyle görünür';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Rol simgesi, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Rol simgesini kırp';

  @override
  String get roleIconCropSave => 'Simgeyi kaydet';

  @override
  String get roleIconCropSkip => 'Kırpmayı atla';

  @override
  String get roleIconCropFailed => 'Simge kırpılamadı. Tekrar deneyin.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Rol simgesini yeniden konumlandırmak için sürükleyin ve yakınlaştırmak için kaydırma tekerleğini veya kıstırma hareketini kullanın. Önerilen minimum boyut $minimumWidth×$minimumHeight pikseldir.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Tüm izinleri hızlıca temizlemek için bu düğmeyi kullanın.';

  @override
  String get guildSettingsRolesClearPermissions => 'İzinleri temizle';

  @override
  String get guildSettingsRolesPermissionsSection => 'İzinler';

  @override
  String get guildSettingsRolesSearchPermissions => 'İzinleri ara';

  @override
  String get guildSettingsRolesDenseLayout => 'Yoğun düzen';

  @override
  String get guildSettingsRolesComfyLayout => 'Rahat düzen';

  @override
  String get guildSettingsRolesSingleColumn => 'Tek sütun';

  @override
  String get guildSettingsRolesTwoColumns => 'İki sütun';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'İzin bulunamadı';

  @override
  String get guildSettingsRolesHoistOrder => 'Yükseltme sırası';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Varsayılana sıfırla';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Üye listesinde görünme sıralarını özelleştirmek için rolleri sürükleyin.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Yükseltilmiş rol yok. Bir rolü burada görmek için \"Bu rolü ayrı göster\" seçeneğini etkinleştirin.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Bu izinleri düzenlemek için \"$permission\" iznine ihtiyacın var';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'En yüksek rolünüzle aynı veya daha üst bir rolü düzenleyemezsiniz';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Sahip olmadığınız bir izni veremezsiniz';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Bu izni kaldıramazsınız çünkü kendinizden de kaldırmış olursunuz';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Roller başarıyla güncellendi';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rol başarıyla oluşturuldu';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rol başarıyla silindi';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Yükseltme sırası varsayılana sıfırlandı';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Rol adı gerekli';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Kaydetmeden önce role bir ad verin.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'Rol oluşturulamadı';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'Roller güncellenemedi';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Rol silinemedi';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" silinemedi. Tekrar deneyin.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Yükseltme sırası sıfırlanamadı';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'Birazdan tekrar deneyin.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return '`$name` rolünü silmek istediğinizden emin misiniz? Bu role sahip olan üyeler artık bu role sahip olmayacak.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Topluluk geneli';

  @override
  String get permissionCategoryMessagesMedia => 'Mesajlar ve medya';

  @override
  String get permissionCategoryModeration => 'Moderasyon';

  @override
  String get permissionCategoryChannelAccess => 'Kanal erişimi';

  @override
  String get permissionCategoryChannelManagement => 'Kanal yönetimi';

  @override
  String get permissionCategoryAudioVideo => 'Ses ve görüntü';

  @override
  String get permissionAdministrator => 'Yönetici';

  @override
  String get permissionAdministratorDescription =>
      'Tüm izinleri verir ve kanal kısıtlamalarını atlar. Çok hassastır.';

  @override
  String get permissionViewActivityLog => 'Etkinlik günlüğünü görüntüle';

  @override
  String get permissionViewActivityLogDescription =>
      'Topluluğun değişiklikleri ve moderasyon eylemlerini içeren etkinlik günlüğünü okuyun.';

  @override
  String get permissionManageCommunity => 'Topluluğu yönet';

  @override
  String get permissionManageCommunityDescription =>
      'Ad, açıklama ve simge gibi genel ayarları düzenleyin.';

  @override
  String get permissionManageRoles => 'Rolleri yönet';

  @override
  String get permissionManageRolesDescription =>
      'Kendi en yüksek rolünüzün altındaki rolleri oluşturun, düzenleyin veya silin. Ayrıca kanal izin geçersiz kılmalarını düzenlemeye de olanak tanır.';

  @override
  String get permissionManageChannels => 'Kanalları yönet';

  @override
  String get permissionManageChannel => 'Kanalı yönet';

  @override
  String get permissionManageChannelDescription =>
      'Bu kanalı yeniden adlandırın ve ayarlarını düzenleyin.';

  @override
  String get permissionManagePermissions => 'İzinleri yönet';

  @override
  String get permissionManagePermissionsDescription =>
      'Bu kanaldaki roller ve üyeler için geçersiz kılmaları düzenleyin.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Bu kanal için webhook\'lar oluşturun, düzenleyin veya silin.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Bu kanalın üye listesini görün.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Bu kanal için davet bağlantılarını yönetin.';

  @override
  String get permissionOverwriteDeny => 'Reddet';

  @override
  String get permissionOverwriteInherit => 'Tarafsız (devral)';

  @override
  String get permissionOverwriteAllow => 'İzin ver';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Tüm izinleri hızlıca ayarlamak için bu düğmeleri kullanın.';

  @override
  String get permissionManageChannelsDescription =>
      'Kanalları ve kategorileri oluşturun, düzenleyin veya silin.';

  @override
  String get permissionKickMembers => 'Üyeleri at';

  @override
  String get permissionBanMembers => 'Üyeleri yasakla';

  @override
  String get permissionCreateInviteLinks => 'Davet bağlantıları oluştur';

  @override
  String get permissionChangeOwnNickname => 'Kendi takma adını değiştir';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Kendi takma adınızı güncelleyin.';

  @override
  String get permissionManageNicknames => 'Takma adları yönet';

  @override
  String get permissionManageNicknamesDescription =>
      'Diğer üyelerin takma adlarını değiştirin.';

  @override
  String get permissionCreateEmojiStickers => 'Emoji ve çıkartma oluştur';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Yeni emoji ve çıkartmalar yükleyin, kendi oluşturduklarınızı yönetin.';

  @override
  String get permissionManageEmojiStickers => 'Emoji ve çıkartmaları yönet';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Diğer üyeler tarafından oluşturulan emojileri ve çıkartmaları düzenleyin veya silin.';

  @override
  String get permissionManageWebhooks => 'Webhook\'ları yönet';

  @override
  String get permissionManageWebhooksDescription =>
      'Webhook\'ları oluşturun, düzenleyin veya silin.';

  @override
  String get permissionSendMessages => 'Mesaj gönder';

  @override
  String get permissionSendTtsMessages => 'TTS mesajları gönder';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Metin-konuşma mesajları gönder.';

  @override
  String get permissionManageMessages => 'Mesajları yönet';

  @override
  String get permissionManageMessagesDescription =>
      'Diğer üyelerin mesajlarını silin. Sabitleme ayrı olarak yönetilir.';

  @override
  String get permissionPinMessages => 'Mesajları sabitle';

  @override
  String get permissionEmbedLinks => 'Bağlantıları yerleştir';

  @override
  String get permissionAttachFiles => 'Dosya ekle';

  @override
  String get permissionMentionEveryone => '@everyone/@here ve @rol kullan';

  @override
  String get permissionMentionEveryoneDescription =>
      'Herkesten veya herhangi bir rolden bahset (rol bahsedilebilir olarak ayarlanmamış olsa bile).';

  @override
  String get permissionUseExternalEmoji => 'Harici emojileri kullan';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Diğer topluluklardaki emojileri kullanın.';

  @override
  String get permissionUseExternalStickers => 'Harici çıkartmaları kullan';

  @override
  String get permissionAddReactions => 'Tepki ekle';

  @override
  String get permissionAddReactionsDescription =>
      'Mesajlara yeni tepkiler ekleyin.';

  @override
  String get permissionBypassSlowmode => 'Yavaş modu atla';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Kanal başına mesaj gönderme hız limitlerini yok sayın.';

  @override
  String get permissionTimeOutMembers => 'Üyelere zaman aşımı uygula';

  @override
  String get permissionTimeOutMembersDescription =>
      'Üyelerin belirli bir süre boyunca mesaj göndermesini, tepki vermesini ve sesli sohbete katılmasını engelleyin.';

  @override
  String get permissionViewChannel => 'Kanalı görüntüle';

  @override
  String get permissionViewChannelMembers => 'Kanal üyelerini görüntüle';

  @override
  String get permissionViewChannelMembersDescription =>
      'Bu topluluktaki kanalların üye listesini görün.';

  @override
  String get permissionConnect => 'Bağlan';

  @override
  String get permissionSpeak => 'Konuş';

  @override
  String get permissionStreamVideo => 'Video yayınla';

  @override
  String get permissionUseVoiceActivity => 'Ses etkinliğini kullan';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Bu izin olmadan bas konuş özelliği gerekir.';

  @override
  String get permissionPrioritySpeaker => 'Öncelikli konuşmacı';

  @override
  String get permissionMuteMembers => 'Üyelerin sesini kapat';

  @override
  String get permissionDeafenMembers => 'Üyeleri sağırlaştır';

  @override
  String get permissionMoveMembers => 'Üyeleri taşı';

  @override
  String get permissionMoveMembersDescription =>
      'Erişebildikleri kanallar arasında üyeleri sürükleyip bırakın.';

  @override
  String get permissionSetVoiceRegion => 'Ses bölgesini ayarla';

  @override
  String get permissionManageThreads => 'Alt başlıkları yönet';

  @override
  String get permissionManageThreadsDescription =>
      'Alt başlıkları yeniden adlandırın, arşivleyin, kilitleyin ve silin, yavaş modlarını ayarlayın ve özel alt başlıkları görüntüleyin.';

  @override
  String get permissionCreatePublicThreads =>
      'Herkese açık alt başlıklar oluştur';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Kanalı görüntüleyebilen herkesin görebileceği alt başlıklar başlatın.';

  @override
  String get permissionCreatePrivateThreads => 'Özel alt başlıklar oluştur';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Yalnızca davetle katılınan alt başlıklar başlatın.';

  @override
  String get permissionSendMessagesInThreads => 'Alt başlıklarda mesaj gönder';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Alt başlıklarda ve forum gönderilerinde mesaj gönderin.';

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
  String get threadErrorArchived => 'Bu alt başlık arşivlendi.';

  @override
  String get threadErrorLocked =>
      'Bu alt başlık kilitli. Yalnızca moderatörler mesaj gönderebilir veya yeniden açabilir.';

  @override
  String get threadErrorAlreadyCreated =>
      'Bu mesaj için zaten bir alt başlık var.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Bu topluluk etkin alt başlık sınırına ulaştı.';

  @override
  String get threadErrorMaxMembers => 'Bu alt başlık üye sınırına ulaştı.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Bu forumda yalnızca bir gönderi sabitlenebilir.';

  @override
  String get threadErrorMaxForumTags =>
      'Bir forumda en fazla 20 etiket olabilir.';

  @override
  String get threadErrorTagNamesUnique => 'Etiket adları benzersiz olmalıdır.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Etiketleri zorunlu kılmadan önce herkesin kullanabileceği bir etiket ekleyin.';

  @override
  String get threadErrorTagRequired =>
      'Bu gönderi için en az bir etiket seçin.';

  @override
  String get threadErrorUnknownTag =>
      'Seçilen etiketlerden biri artık mevcut değil.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Bu bildirim ayarları bir alt başlık için geçerli değil.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Gönderiler hâlâ dizinleniyor. Birazdan tekrar deneyin.';

  @override
  String get threadErrorInvalidChannelType =>
      'Bu işlem bu kanalda kullanılamaz.';

  @override
  String get threadCreate => 'Alt başlık oluştur';

  @override
  String get threadName => 'Alt başlık adı';

  @override
  String get threadNameRequired => 'Alt başlığa bir ad verin.';

  @override
  String get threadNewThreadPlaceholder => 'Yeni alt başlık';

  @override
  String get threadPrivate => 'Özel alt başlık';

  @override
  String get threadPrivateDescription =>
      'Bu alt başlığı yalnızca davet ettiğiniz kişiler ve moderatörler görebilir.';

  @override
  String get threadStarterMessage => 'Mesaj';

  @override
  String get threadStarterMessagePlaceholder =>
      'Sohbeti başlatmak için bir mesaj girin!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds saniye sonra yeni bir alt başlık başlatabilirsiniz.',
      one: '$seconds saniye sonra yeni bir alt başlık başlatabilirsiniz.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Alt başlık başlatılamadı: $detail';
  }

  @override
  String get threadBrowserTitle => 'Alt başlıklar';

  @override
  String get threadBrowserActive => 'Aktif';

  @override
  String get threadBrowserArchived => 'Kapalı';

  @override
  String get threadBrowserJoined => 'Katıldıklarınız';

  @override
  String get threadBrowserOtherActive => 'Diğer aktif alt başlıklar';

  @override
  String get threadBrowserPublic => 'Herkese açık alt başlıklar';

  @override
  String get threadBrowserPrivate => 'Özel alt başlıklar';

  @override
  String get threadBrowserEmpty =>
      'Hiç alt başlık yok. Geçici bir metin kanalı olan alt başlıkla bir sohbete odaklanın.';

  @override
  String get threadBrowserArchivedEmpty => 'Kapatılmış alt başlık yok.';

  @override
  String get threadBrowserLoadMore => 'Daha fazla yükle';

  @override
  String get threadBrowserSearch => 'Alt başlıklarda ara';

  @override
  String get threadBrowserSearchEmpty => 'Eşleşen alt başlık yok';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Farklı bir ad deneyin veya diğer sekmeye bakın.';

  @override
  String get threadBrowserSearchFailed =>
      'Alt başlıklarda arama yapılamadı. Daha sonra tekrar deneyin.';

  @override
  String get threadBrowserSearchIndexing =>
      'Bu topluluk için arama hazırlanıyor. Birazdan tekrar denenecek...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesaj',
      one: '$count mesaj',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Bahsedilen bazı roller bu alt başlığa eklenmedi.';

  @override
  String get threadMembers => 'Alt başlık üyeleri';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üye',
      one: '$count üye',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Bu alt başlığa henüz kimse katılmadı.';

  @override
  String threadRemoveMember(String name) {
    return '$name kişisini alt başlıktan çıkar';
  }

  @override
  String get threadJoin => 'Alt başlığa katıl';

  @override
  String get threadLeave => 'Alt başlıktan ayrıl';

  @override
  String get threadJoinNotice =>
      'Bu alt başlığı kanal listenizde takip etmek ve bildirim almak için katılın.';

  @override
  String get threadArchivedNotice =>
      'Bu alt başlık kapatıldı. Mesaj göndermek onu yeniden açar.';

  @override
  String get threadLockedNotice =>
      'Bu alt başlık kilitli. Yalnızca moderatörler mesaj gönderebilir.';

  @override
  String get threadArchive => 'Alt başlığı kapat';

  @override
  String get threadUnarchive => 'Alt başlığı yeniden aç';

  @override
  String get threadLock => 'Alt başlığı kilitle';

  @override
  String get threadUnlock => 'Alt başlığın kilidini aç';

  @override
  String get threadDelete => 'Alt başlığı sil';

  @override
  String threadDeleteConfirm(String threadName) {
    return '$threadName alt başlığını silmek istediğinizden emin misiniz? Bu işlem geri alınamaz.';
  }

  @override
  String get threadDeleted => 'Alt başlık silindi';

  @override
  String get threadMarkAsRead => 'Okundu olarak işaretle';

  @override
  String get threadMute => 'Alt başlığı sessize al';

  @override
  String get threadUnmute => 'Alt başlığı sessizden çıkar';

  @override
  String get threadMuted => 'Alt başlık sessize alındı';

  @override
  String get threadUnmuted => 'Alt başlık sessizden çıkarıldı';

  @override
  String get threadNotificationSettings => 'Bildirim ayarları';

  @override
  String get threadNotificationParentDefault => 'Kanal varsayılanını kullan';

  @override
  String get threadCopyLink => 'Bağlantıyı kopyala';

  @override
  String get threadCopyId => 'Alt başlık kimliğini kopyala';

  @override
  String get threadMoreOptions => 'Diğer seçenekler';

  @override
  String get threadSettings => 'Alt başlık ayarları';

  @override
  String get threadSettingsSaved => 'Alt başlık ayarları kaydedildi';

  @override
  String get threadAutoArchive => 'Etkinlik olmadığında gizle';

  @override
  String get threadAutoArchiveDescription =>
      'Bu süre boyunca etkinlik olmazsa alt başlık kanal listesinde görünmez olur.';

  @override
  String get threadDefaultAutoArchive =>
      'Etkinlik olmadığında varsayılan gizleme süresi';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Bu süre boyunca etkinlik olmazsa yeni alt başlıklar kanal listesinde görünmez olur.';

  @override
  String get threadDefaultSlowmode => 'Varsayılan alt başlık yavaş modu';

  @override
  String get threadAutoArchiveOneHour => '1 Saat';

  @override
  String get threadAutoArchiveOneDay => '24 Saat';

  @override
  String get threadAutoArchiveThreeDays => '3 Gün';

  @override
  String get threadAutoArchiveOneWeek => '1 Hafta';

  @override
  String get threadInvitable => 'Herkesin davet etmesine izin ver';

  @override
  String get threadInvitableDescription =>
      'Bu özel alt başlığın üyeleri başka kişileri ekleyebilir.';

  @override
  String threadStartedBy(String name) {
    return '$name başlattı';
  }

  @override
  String get threadStarterDeleted => 'Orijinal mesaj silindi.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username bir alt başlık başlattı: $threadLink. $allThreadsLink görüntüleyin.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'tüm alt başlıkları';

  @override
  String get systemThreadCreatedThreadFallback => 'bir alt başlık';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username bir alt başlık başlattı.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Henüz özel emoji yok.';

  @override
  String get guildSettingsStickersEmpty => 'Henüz özel çıkartma yok.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Üye doğrulama';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Üyelerin mesaj gönderebilmek veya topluluk üyelerine DM gönderebilmek için nelere sahip olması gerektiğini seçin.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Rolü olan üyeler bu kontrolleri atlayabilir. Herkese açık alanlar için doğrulamayı etkinleştirmenizi öneririz.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Keşfet\'te listelenen topluluklarda en az e-posta doğrulaması gerekir. Topluluğunuz Keşfet\'te listelendiği sürece \"Yok\" seçeneğini seçemezsiniz.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Yetişkinlere uygun içerik ve içerik uyarıları';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Üyeler için müstehcen içerik etiketlemesini ve isteğe bağlı içerik uyarılarını yapılandırın.';

  @override
  String get guildSettingsModerationMatureToggle => 'Yetişkinlere uygun içerik';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Bu topluluğu müstehcen içerik barındırıyor olarak işaretleyin.';

  @override
  String get guildSettingsVerificationNone => 'Yok';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Doğrulama gerekmiyor.';

  @override
  String get guildSettingsVerificationLow => 'Düşük';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Doğrulanmış bir e-posta adresi gerektirir.';

  @override
  String get guildSettingsVerificationMedium => 'Orta';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Doğrulanmış bir e-posta adresi ve en az 5 dakika önce oluşturulmuş bir hesap gerektirir.';

  @override
  String get guildSettingsVerificationHigh => 'Yüksek';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Orta seviyedeki her şeye ek olarak, topluluğun en az 10 dakikadır üyesi olmayı gerektirir.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Topluluk genelindeki moderatör eylemlerini takip edin.';

  @override
  String get guildSettingsAuditLogEmpty => 'Henüz kayıt yok';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Moderasyon işlemleri ve topluluk değişiklikleri burada görünecektir.';

  @override
  String get guildSettingsAuditLogFilterFailed =>
      'Couldn\'t load that filter. Choose it again to retry.';

  @override
  String get guildSettingsAuditLogLoadMoreFailed =>
      'Couldn\'t load older entries.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Tüm kullanıcılar';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Tüm eylemler';

  @override
  String get guildSettingsAuditLogNoReason =>
      'Herhangi bir neden belirtilmedi.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Bilinmeyen kullanıcı';

  @override
  String get guildSettingsAuditLogReason => 'Neden';

  @override
  String get guildSettingsAuditLogSomeone => 'birisi';

  @override
  String get guildSettingsAuditLogSomething => 'bir şey';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'bilinmeyen varlık';

  @override
  String get guildSettingsAuditLogNothing => 'hiçbir şey';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Bilinmeyen hedef';

  @override
  String get auditLogActionGuildUpdate => 'Topluluk güncellendi';

  @override
  String get auditLogActionChannelCreate => 'Kanal oluşturuldu';

  @override
  String get auditLogActionChannelUpdate => 'Kanal güncellendi';

  @override
  String get auditLogActionChannelDelete => 'Kanal silindi';

  @override
  String get auditLogActionThreadCreate => 'Alt başlık oluşturuldu';

  @override
  String get auditLogActionThreadUpdate => 'Alt başlık güncellendi';

  @override
  String get auditLogActionThreadDelete => 'Alt başlık silindi';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Kanal geçersiz kılma eklendi';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Kanal geçersiz kılma güncellendi';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Kanal geçersiz kılma kaldırıldı';

  @override
  String get auditLogActionMemberKick => 'Üye atıldı';

  @override
  String get auditLogActionMemberPrune => 'Üyeler temizlendi';

  @override
  String get auditLogActionMemberBanAdd => 'Üye yasaklandı';

  @override
  String get auditLogActionMemberBanRemove => 'Üyenin yasağı kaldırıldı';

  @override
  String get auditLogActionMemberUpdate => 'Üye güncellendi';

  @override
  String get auditLogActionMemberRoleUpdate => 'Üye rolleri güncellendi';

  @override
  String get auditLogActionMemberMove => 'Üye taşındı';

  @override
  String get auditLogActionMemberDisconnect => 'Üye bağlantısı kesildi';

  @override
  String get auditLogActionBotAdd => 'Bot eklendi';

  @override
  String get auditLogActionRoleCreate => 'Rol oluşturuldu';

  @override
  String get auditLogActionRoleUpdate => 'Rol güncellendi';

  @override
  String get auditLogActionRoleDelete => 'Rol silindi';

  @override
  String get auditLogActionInviteCreate => 'Davet oluşturuldu';

  @override
  String get auditLogActionInviteUpdate => 'Davet güncellendi';

  @override
  String get auditLogActionInviteDelete => 'Davet silindi';

  @override
  String get auditLogActionWebhookCreate => 'Webhook oluşturuldu';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook güncellendi';

  @override
  String get auditLogActionWebhookDelete => 'Webhook silindi';

  @override
  String get auditLogActionEmojiCreate => 'Emoji oluşturuldu';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji güncellendi';

  @override
  String get auditLogActionEmojiDelete => 'Emoji silindi';

  @override
  String get auditLogActionStickerCreate => 'Çıkartma oluşturuldu';

  @override
  String get auditLogActionStickerUpdate => 'Çıkartma güncellendi';

  @override
  String get auditLogActionStickerDelete => 'Çıkartma silindi';

  @override
  String get auditLogActionMessageDelete => 'Mesaj silindi';

  @override
  String get auditLogActionMessageBulkDelete => 'Mesajlar silindi';

  @override
  String get auditLogActionMessagePin => 'Mesaj sabitlendi';

  @override
  String get auditLogActionMessageUnpin => 'Mesajın sabitlemesi kaldırıldı';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor topluluk ayarlarını güncelledi.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor $target kanalını oluşturdu.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor $target kanalını güncelledi.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor $target kanalını sildi.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor, $target alt başlığını başlattı.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor, $target alt başlığını güncelledi.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor, $target alt başlığını sildi.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor, $target için kanal izinleri ekledi.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor, $channel kanalında $target için kanal izinleri ekledi.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor, $target için kanal izinlerini güncelledi.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor, $channel kanalında $target için kanal izinlerini güncelledi.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor, $target için kanal izinlerini kaldırdı.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor, $channel kanalında $target için kanal izinlerini kaldırdı.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor, $target kişisini attı.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor, $target kişisini yasakladı.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor, $target kişisinin yasağını kaldırdı.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor, $target kişisini güncelledi.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor, $target kişisinin rollerini güncelledi.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor, aktif olmayan üyeleri temizledi.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor, $days gündür aktif olmayan üyeleri temizledi.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor, $target kişisini başka bir sesli kanala taşıdı.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor, $target kişisini $channel kanalına taşıdı.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor, $target kişisini sesten ayırdı.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor, $target botunu ekledi.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor, $target rolünü oluşturdu.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor, $target rolünü güncelledi.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor, $target rolünü sildi.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor, $target davetini oluşturdu.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor, $channel kanalı için $target davetini oluşturdu.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor, $target davetini güncelledi.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor, $channel kanalı için $target davetini güncelledi.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor, $target davetini sildi.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor, $channel kanalı için $target davetini sildi.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor, $target webhook\'unu oluşturdu.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor, $target webhook\'unu güncelledi.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor, $target webhook\'unu sildi.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor, $target emojisini ekledi.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor, $target emojisini güncelledi.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor, $target emojisini sildi.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor, $target çıkartmasını ekledi.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor, $target çıkartmasını güncelledi.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor, $target çıkartmasını sildi.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor bir mesaj sildi.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor, $channel kanalında bir mesaj sildi.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor birden fazla mesaj sildi.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor, $count mesaj sildi.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor, $channel kanalında birden fazla mesaj sildi.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor, $channel kanalında $count mesaj sildi.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor bir mesajı sabitledi.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor, $channel kanalında bir mesajı sabitledi.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor bir mesajın sabitlemesini kaldırdı.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor, $channel kanalında bir mesajın sabitlemesini kaldırdı.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor, $target üzerinde bir denetim işlemi gerçekleştirdi.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return '$field, $oldValue değerinden $newValue değerine güncellendi.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return '$field, $newValue olarak ayarlandı.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return '$field temizlendi (önceki değer: $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return '$field güncellendi.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Topluluk $name olarak yeniden adlandırıldı.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Topluluk simgesi güncellendi.';

  @override
  String get auditLogChangePausedInvites => 'Davetleri duraklattı.';

  @override
  String get auditLogChangeResumedInvites => 'Davetleri sürdürdü.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => 'Ayrık banner\'ı açtı.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Ayrık banner\'ı kapattı.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Esnek metin kanalı adlarına izin verdi.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Esnek metin kanalı adlarına izin vermeyi durdurdu.';

  @override
  String get auditLogChangeHidOwnerCrown => 'Topluluk sahibi tacını gizledi.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Topluluk sahibi tacını gizlemeyi durdurdu.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Başkalarının bu topluluğun emojilerini kopyalamasına izin verdi.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Başkalarının bu topluluğun emojilerini kopyalamasına izin vermeyi durdurdu.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Başkalarının bu topluluğun çıkartmalarını kopyalamasına izin verdi.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Başkalarının bu topluluğun çıkartmalarını kopyalamasına izin vermeyi durdurdu.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Kanal $name olarak yeniden adlandırıldı.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Konu temizlendi.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Konuyu $topic olarak güncelledi.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Müstehcen içeriği etkinleştirdi.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Müstehcen içeriği devre dışı bıraktı.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return '$nickname olarak ayarlandı.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return '$nickname takma adı kaldırıldı.';
  }

  @override
  String get auditLogChangeMutedMember => 'Üyeyi susturdu.';

  @override
  String get auditLogChangeUnmutedMember => 'Üyenin susturmasını kaldırdı.';

  @override
  String get auditLogChangeDeafenedMember => 'Üyeyi sağırlaştırdı.';

  @override
  String get auditLogChangeUndeafenedMember =>
      'Üyenin sağırlaştırmasını kaldırdı.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return '$roles eklendi.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return '$roles kaldırıldı.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Rol simgesi $emoji olarak ayarlandı';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Rol simgesi $oldEmoji yerine $newEmoji olarak değiştirildi';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Rol simgesi kaldırıldı';

  @override
  String get auditLogChangeRoleIconSet => 'Özel bir rol simgesi ayarlandı';

  @override
  String get auditLogChangeRoleIconChanged => 'Özel rol simgesi değiştirildi';

  @override
  String get auditLogChangeRoleIconRemoved => 'Özel rol simgesi kaldırıldı';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanal: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Mesaj: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return '$value tarafından davet edildi.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesaj silindi.',
      one: '$count mesaj silindi.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üye kaldırıldı.',
      one: '$count üye kaldırıldı.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires => 'Bu davet asla sona ermez.';

  @override
  String get auditLogOptionTemporaryMembership => 'Geçici üyelik verir.';

  @override
  String get auditLogOptionPermanentMembership => 'Kalıcı üyelik verir.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Topluluğunuzda yapılandırılmış tüm webhook\'ları görüntüleyin ve yönetin.';

  @override
  String get guildSettingsWebhooksEmpty => 'Webhook yok';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Bu toplulukta henüz webhook yok. Bir tane oluşturmak için $channelSettingsPath adresine gidin.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Bu topluluğun webhook\'larını görüntülemek ve düzenlemek için \"$permission\" iznine sahip olmanız gerekir.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'Webhook\'lar yüklenemedi';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Webhook\'lar yüklenirken bir hata oluştu. Tekrar deneyin.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhook\'lar güncellendi';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'Webhook\'lar güncellenemedi';

  @override
  String get guildSettingsUnknownChannel => 'Bilinmeyen kanal';

  @override
  String get guildSettingsCopiedUrl => 'URL panoya kopyalandı';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Topluluğunuzu Keşfet\'te listeleyin, böylece başkaları bulup katılabilsin.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'Yeterli üye yok';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üyesi',
      one: '$count üyesi',
    );
    return 'Topluluğunuzun Keşfet\'te listelenebilmesi için en az $_temp0 olmalı.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Durum:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Beklemede';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Onaylandı';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Reddedildi';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Kaldırıldı';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Sebep: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Topluluğunuz Keşfet\'te listeleniyor. Aşağıdan ilan ayrıntılarınızı güncelleyebilir veya kaldırmak için geri çekebilirsiniz.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Başvurunuz incelenmeyi bekliyor. İlan ayrıntılarınızı yine de güncelleyebilir veya başvuruyu geri çekebilirsiniz.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategori';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Topluluğunuzu en iyi tanımlayan kategoriyi seçin. Bunu istediğiniz zaman değiştirebilirsiniz.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Birincil dil';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Topluluğunuzdaki çoğu kişinin konuştuğu dil. Keşfet\'teki sonuçları filtrelemek için kullanılır.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Açıklama';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Topluluğunuzun neyle ilgili olduğunu açıklayın';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'Açıklama gerekli.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Açıklama en az $minLength karakter olmalıdır.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Açıklama en fazla $maxLength karakter olabilir.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Özel etiketler';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'En fazla $maxTags etiket, insanların topluluğunuzu bulmasına yardımcı olur. İnsanlar Keşfet\'te arama yaptığında görünürler.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Bir etiket ekleyip Enter\'a basın';

  @override
  String get guildSettingsDiscoveryAddTag => 'Ekle';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return '$tag etiketini kaldır';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'Etiket eklenemedi';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Etiketler 2 ila $maxLength karakter uzunluğunda ve alfanümerik olmalıdır.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'En fazla $maxTags etiket ekleyebilirsiniz.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Uygula';

  @override
  String get guildSettingsDiscoverySave => 'Kaydet';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Geri çek';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Keşfet başvurusu gönderildi';

  @override
  String get guildSettingsDiscoveryListingUpdated => 'Keşfet ilanı güncellendi';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Keşfet başvurusu geri çekildi';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Başvuru geri çekilemedi';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Birazdan tekrar deneyin.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Kullanıcı adına veya kimliğe göre ara';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count üye';
  }

  @override
  String get guildMembersRecentTitle => 'Son katılan üyeler';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return '$displayedCount / $totalCount toplam üye gösteriliyor';
  }

  @override
  String get guildMembersSort => 'Sırala';

  @override
  String get guildSettingsMembersSortNewest => 'Önce en yeni';

  @override
  String get guildMembersSortOldest => 'Önce en eski';

  @override
  String get guildMembersColumnName => 'Ad';

  @override
  String get guildMembersColumnMemberSince => 'Üye olma tarihi';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return '$productName\'e katılma tarihi';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Katılma yöntemi';

  @override
  String get guildMembersColumnRoles => 'Roller';

  @override
  String get guildMembersFilterMemberSince => 'Üyelik tarihine göre filtrele';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Hesap oluşturma tarihine göre filtrele';

  @override
  String get guildMembersFilterJoinMethod => 'Katılma yöntemine göre filtrele';

  @override
  String get guildMembersFilterRoles => 'Rollere göre filtrele';

  @override
  String get guildMembersFilterAll => 'Tümü';

  @override
  String get guildMembersFilterPast1Hour => 'Son 1 saat';

  @override
  String get guildMembersFilterPast24Hours => 'Son 24 saat';

  @override
  String get guildMembersFilterPast7Days => 'Son 7 gün';

  @override
  String get guildMembersFilterPast2Weeks => 'Son 2 hafta';

  @override
  String get guildMembersFilterPast3Weeks => 'Son 3 hafta';

  @override
  String get guildMembersFilterPast4Weeks => 'Son 4 hafta';

  @override
  String get guildMembersFilterPast3Months => 'Son 3 ay';

  @override
  String get guildMembersFilterCustomRange => 'Özel aralık...';

  @override
  String get guildMembersDateRangeTitle => 'Özel tarih aralığı';

  @override
  String get guildMembersDateAfter => 'Şu tarihten sonra';

  @override
  String get guildMembersDateBefore => 'Şu tarihten önce';

  @override
  String get guildMembersClearAll => 'Tümünü temizle';

  @override
  String get guildMembersRowsPerPage => 'Sayfa başına satır';

  @override
  String get guildMembersEmptySearch => 'Bu aramaya uyan kimse yok.';

  @override
  String get guildMembersLoadError =>
      'Üyeler yüklenirken bir sorun oluştu. Lütfen daha sonra tekrar deneyin.';

  @override
  String get guildMembersIndexing => 'Üyeler yükleniyor…';

  @override
  String get guildMembersJoinSourceCreator => 'Topluluk kurucusu';

  @override
  String get guildMembersJoinSourceInvite => 'Davet et';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Davet ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return '$name tarafından davet edildi';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Özel URL';

  @override
  String get guildMembersJoinSourceBotInvite => 'Bot daveti';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Platform yöneticisi';

  @override
  String get guildMembersJoinSourceDiscovery => 'Keşfet';

  @override
  String get guildMembersJoinMethodUnknown => 'Bilinmiyor';

  @override
  String get guildMembersCommunityOwner => 'Topluluk sahibi';

  @override
  String get guildMembersViewAllRoles => 'Tüm rolleri görüntüle';

  @override
  String get guildMembersJoinedJustNow => 'Şimdi';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika önce',
      one: '$count dakika önce',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat önce',
      one: '$count saat önce',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Üyeler';

  @override
  String get guildSettingsInvitesTitle => 'Davetler';

  @override
  String get guildSettingsInvitesDescription =>
      'Bu topluluğun tüm davetlerini görüntüleyin. Yeni bir davet oluşturmak için bir kanala gidin ve davet düğmesini kullanın.';

  @override
  String get guildSettingsInvitesEmpty => 'Davet bağlantısı yok';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Bu topluluğun henüz davet bağlantısı yok. Kişileri davet etmek için bir kanala gidip davet oluşturun.';

  @override
  String get guildSettingsInvitesLoadFailedTitle => 'Davetler yüklenemedi';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Davetler yüklenirken bir hata oluştu. Tekrar deneyin.';

  @override
  String get guildSettingsInvitesTryAgain => 'Tekrar dene';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Sona erme tarihi yerine oluşturulma tarihini göster';

  @override
  String get guildSettingsInvitesPauseInvites => 'Davetleri duraklat';

  @override
  String get guildSettingsInvitesEnableInvites => 'Davetleri etkinleştir';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Bu topluluk için davetleri duraklat';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Bu topluluk için davetleri etkinleştir';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Davetler duraklatılsın mı? Yeniden etkinleştirene kadar yeni kullanıcılar davet bağlantılarıyla katılamaz. Mevcut üyeler etkilenmez.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Davetler etkinleştirilsin mi? Kullanıcılar bu topluluğa davet bağlantıları aracılığıyla tekrar katılabilecek.';

  @override
  String get guildSettingsInvitesPause => 'Duraklat';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Bu topluluk için davetler duraklatıldı.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return '$productName olası bir baskın algıladığı için davetler duraklatıldı. Yeni kullanıcılar şu anda katılamaz.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Davet eden:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanal:';

  @override
  String get guildSettingsInvitesLabelCode => 'Kod:';

  @override
  String get guildSettingsInvitesLabelUses => 'Kullanım:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Oluşturuldu:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Sona eriyor:';

  @override
  String get guildSettingsInvitesUnknown => 'Bilinmiyor';

  @override
  String get guildSettingsInvitesNoCategory => 'Kategori yok';

  @override
  String get guildSettingsInvitesExpired => 'Süresi doldu';

  @override
  String get guildSettingsInvitesNever => 'Asla';

  @override
  String get guildSettingsInvitesCopyLink => 'Davet bağlantısını kopyala';

  @override
  String get guildSettingsInvitesRevoke => 'Daveti iptal et';

  @override
  String get guildSettingsInvitesRevokeFailedTitle => 'Davet geri alınamadı';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Bağlantı hâlâ çalışıyor olabilir. Birazdan tekrar deneyin.';

  @override
  String get guildSettingsBansDescription =>
      'Yasaklı kullanıcıları görüntüle ve yönet.';

  @override
  String get guildSettingsBansSearchHint => 'Yasaklıları ara';

  @override
  String get guildSettingsBansEmpty => 'Yasaklanmış kullanıcı yok.';

  @override
  String get guildSettingsBanExpiresLabel => 'Sona eriyor';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Aramanızla eşleşen yasaklama bulunamadı.';

  @override
  String get guildSettingsBanDetailsTitle => 'Yasaklama ayrıntıları';

  @override
  String get guildSettingsBanViewDetails => 'Ayrıntıları görüntüle';

  @override
  String get guildSettingsBannedOn => 'Yasaklanma tarihi';

  @override
  String get guildSettingsBannedBy => 'Yasaklayan';

  @override
  String get guildSettingsRevokeBanTitle => 'Yasağı kaldır';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Yasaklamayı $displayName için kaldırmak istediğinizden emin misiniz? Topluluğa yeniden katılabilirler.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return '$displayName için yasak kaldırıldı';
  }

  @override
  String get guildSettingsCommunitySettings => 'Topluluk ayarları';

  @override
  String get guildSettingsDeleteCommunity => 'Topluluğu sil';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Bu topluluğu silmek istediğinizden emin misiniz? Bu işlem geri alınamaz. Tüm kanallar, mesajlar ve ayarlar kalıcı olarak silinecektir.';

  @override
  String get guildSettingsCommunityDeleted => 'Topluluk silindi';

  @override
  String get guildSettingsDeleteCommunityFailed => 'Bu topluluk silinemedi';

  @override
  String get guildSettingsCategoryExpressions => 'İfadeler';

  @override
  String get guildSettingsCategoryCommunity => 'Topluluk';

  @override
  String get guildSettingsCategoryIntegrations => 'Entegrasyonlar';

  @override
  String get guildSettingsCategoryPeople => 'Kişiler';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Marka';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Simgesini, adını, banner\'ını ve davet arka planını güncelle';

  @override
  String get guildSettingsOverviewBannerUpload => 'Banner yükle';

  @override
  String get guildSettingsOverviewIdleTitle => 'Boşta kalma ayarları';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'AFK kanalı ve zaman aşımını yapılandırın';

  @override
  String get guildSettingsOverviewSystemTitle => 'Sistem ve karşılama';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Sistem ve karşılama mesajları için hedefi seçin';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Varsayılan bildirimler';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      '250\'den fazla kişiye sahip topluluklar \"yalnızca bahsetmeler\" ayarına zorlanır. Orijinal ayarınız korunur ve topluluk 250 üyenin altına düşerse geri yüklenir.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Esnek metin kanalı adlarına izin ver';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Topluluk sahibi tacını gizle';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Ayrılmış başlık';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Banner\'ı topluluk başlığının altındaki kendi bölümünde gösterir.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Simge yükle';

  @override
  String get guildSettingsOverviewRemoveImage => 'Kaldır';

  @override
  String get guildSettingsOverviewSplashTitle => 'Davet arka planı';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Sohbet gömülü içerik arka planı';

  @override
  String get guildSettingsOverviewUploadBackground => 'Arka plan yükle';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'Topluluk afişi yok';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Davet arka planı yok';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Önizleme';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Davetinizin ziyaretçilere nasıl göründüğünü görün.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Metin kanalı adları';

  @override
  String get guildSettingsOverviewOwnerCrownTitle => 'Topluluk sahibi tacı';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Topluluk sahibinin yanındaki taç simgesinin gösterilip gösterilmeyeceğini yapılandırın';

  @override
  String get guildSettingsSplashCardAlignment => 'Kart hizalaması';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Orta';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Sol';

  @override
  String get guildSettingsSplashAlignmentRight => 'Sağ';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Yalnızca geniş ekranlarda geçerlidir.';

  @override
  String get permissionReadMessageHistory => 'Mesaj geçmişini oku';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return '\"$permission\" izni olmayanların görebileceklerini değiştirin';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Sahip olmayan üyeler için bir mesaj geçmişi eşik tarihi belirlemek üzere özel bir pencere kullanın $permission izni.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Mesaj geçmişi eşiği ayarlarını aç';

  @override
  String get guildSettingsMessageHistoryThresholdTitle => 'Mesaj geçmişi eşiği';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Mesaj geçmişi eşiğini etkinleştir';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Eşik tarihi';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Mesaj Geçmişini Oku izni olmayan üyeler bu tarihten sonra gönderilen mesajları görüntüleyebilir.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Mesaj geçmişi eşiği güncellendi';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Metin kanalı adlarında büyük harflere ve boşluklara izin ver. Kapalı olduğunda adlar küçük harflerle, kısa çizgi ve alt çizgiyle sınırlanır.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Topluluk sahibinin yanındaki taç simgesini tüm yüzeylerde gizler.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Animasyonlu simgeler Animasyonlu Simge topluluk özelliğini gerektirir.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Animasyonlu bannerlar Animasyonlu Banner topluluk özelliğini gerektirir.';

  @override
  String get guildSettingsAfkChannel => 'AFK / boşta kanalı';

  @override
  String get guildSettingsAfkChannelHint =>
      'Üyeler AFK olduğunda bu kanala taşı.';

  @override
  String get guildSettingsNoAfkChannel => 'AFK kanalı yok';

  @override
  String get guildSettingsAfkTimeout => 'AFK zaman aşımı';

  @override
  String get guildSettingsAfkTimeout1Min => '1 dakika';

  @override
  String get guildSettingsAfkTimeout5Min => '5 dakika';

  @override
  String get guildSettingsAfkTimeout15Min => '15 dakika';

  @override
  String get guildSettingsAfkTimeout30Min => '30 dakika';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 saat';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds saniye';
  }

  @override
  String get guildSettingsSystemChannel => 'Hedef kanal';

  @override
  String get guildSettingsSystemChannelHint =>
      'Hoş geldin ve sistem mesajları burada görünecektir.';

  @override
  String get guildSettingsNoSystemChannel => 'Sistem kanalı yok';

  @override
  String get guildSettingsHideJoinMessages => 'Katılma mesajlarını gizle';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Katılma mesajlarını hedef kanalda gizler.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Varsayılan bildirim ayarları';

  @override
  String get guildSettingsNotificationsAll => 'Tüm mesajlar';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Tüm mesajlarda bildir';

  @override
  String get guildSettingsNotificationsMentions => 'Yalnızca bahsetmeler';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Yalnızca bahsetmelerde bildir';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maksimum 10MB. Minimum: 960×540 piksel (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maksimum 10MB. Minimum: 960×540 piksel (16:9). Sohbet davet gömmelerinde gösterilir.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'İçerik filtreleme';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Yetişkinlere yönelik içerik olarak işaretlenmemiş kanallardaki mesajları müstehcen içeriğe karşı otomatik olarak tarar.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Keşfet\'te listelenen toplulukların tüm üyelerden gelen mesajları taraması gerekir. Topluluğunuz Keşfet\'te listelendiği sürece bu ayarı değiştiremezsiniz.';

  @override
  String get guildSettingsContentFilterOff => 'Kapalı';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Topluluğun kendi kendini denetlemesine izin ver';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Rolü olmayan üyeleri filtrele';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Çoğu topluluk için önerilir';

  @override
  String get guildSettingsContentFilterAll => 'Herkese filtre uygula';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Aile dostu alanlar için maksimum koruma';

  @override
  String get guildSettingsContentWarningToggle => 'İçerik uyarısı göster';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Herhangi bir kanala girmeden önce bir onay istemini açıp kapatır.';

  @override
  String get guildSettingsContentWarningText => 'Özel uyarı metni';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Bu hassas içerik barındırıyor.';

  @override
  String get guildSettingsModeration2faTitle => '2FA gereksinimi';

  @override
  String get guildSettingsModeration2faDescription =>
      'Yöneticilerin yasaklama, atma, zaman aşımına uğratma veya mesaj silme işlemlerini gerçekleştirebilmeleri için iki faktörlü kimlik doğrulama gerektir.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Moderasyon işlemleri için 2FA zorunlu kıl';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Bu ayarı değiştirmek için hesabınızda 2FA\'yı etkinleştirin';

  @override
  String get guildSettingsEmojiSearchHint => 'Emojileri ara';

  @override
  String get guildSettingsEmojiUploadTitle => 'Emoji yükle';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Emoji yuvaları';

  @override
  String get guildSettingsEmojiDropZone =>
      'Emoji dosyalarını buraya sürükleyip bırakın';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Emojiler yüklenemedi. Daha sonra tekrar deneyin.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Aramanızla eşleşen emoji bulunamadı.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Maksimum emoji sayısına ulaştınız. Yer açmak için mevcut emojilerden bazılarını silin.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Emoji adları en az 2 karakter olmalıdır ve harf, rakam ve alt çizgi içerebilir. Emojiler $maxSize boyutunun altında olmalıdır. Statik görseller otomatik olarak 128x128 piksele yeniden boyutlandırılır ve sıkıştırılır. Hareketli emojiler ve SVG\'ler bu sınıra baştan uymalıdır.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle => 'Bazı emojiler eklenemedi';

  @override
  String get guildSettingsEmojiRenameTitle => 'Emojiyi yeniden adlandır';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 karakter, harf, sayı, alt çizgi.';

  @override
  String get guildSettingsEmojiColumnName => 'Ad';

  @override
  String get guildSettingsEmojiColumnUploader => 'Yükleyen';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Emojiyi sil';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return '$name: silinsin mi? Geri alınamaz.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Bu emojiyi depolama alanından ve CDN\'den temizle';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Emoji adı en az 2 karakter uzunluğunda olmalıdır';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Emoji adı en fazla 32 karakter uzunluğunda olmalıdır';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Geçersiz emoji adı';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Bu emojinin adı değiştirilemedi';

  @override
  String get guildSettingsEmojiDeleteFailedTitle => 'Bu emoji silinemedi';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Emojilerinizin kopyalanmasına izin ver';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Etkinleştirildiğinde, diğer toplulukların üyeleri özel emojilerinizde uygulama içi tek tıklamayla \"Klonla\" kısayolunu kullanabilir. Bu, onların görseli kaydedip kendilerinin yüklemesini engellemez.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Çıkartmalarının kopyalanmasına izin ver';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Etkinleştirildiğinde, diğer toplulukların üyeleri özel çıkartmalarınızda uygulama içi tek tıklamayla \"Klonla\" kısayolunu kullanabilir. Bu, onların görseli kaydetmelerini ve kendilerinin yüklemesini engellemez.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Yalnızca \"$permission\" iznine sahip üyeler bunu değiştirebilir.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Emoji kopyalama güncellenemedi';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Çıkartma kopyalama güncellenemedi';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Animasyonsuz emoji ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Animasyonlu emoji ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Çıkartma ara';

  @override
  String get guildSettingsStickerSlotsTitle => 'Çıkartma yuvaları';

  @override
  String get guildSettingsStickerUploadTitle => 'Çıkartma yükle';

  @override
  String get guildSettingsStickerDropZone =>
      'Bir çıkartma dosyasını buraya sürükleyip bırakın (tek seferde bir tane)';

  @override
  String get guildSettingsStickerDensity => 'Çıkartma yoğunluğu';

  @override
  String get guildSettingsStickerDensityCozy => 'Rahat';

  @override
  String get guildSettingsStickerDensityCompact => 'Kompakt';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'Çıkartmalar yüklenemedi';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Çıkartmalar yüklenirken bir hata oluştu. Tekrar deneyin.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Aramanızla eşleşen çıkartma bulunamadı.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Çıkartma sınırına ulaştınız. Yer açmak için mevcut çıkartmalardan bazılarını silin.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Çıkartmalar 320x320 piksel boyutunda kaydedilir ve $maxSize boyutundan küçük olmalıdır. Statik görseller otomatik olarak yeniden boyutlandırılır ve sıkıştırılır. Animasyonlu çıkartmaların ve SVG\'lerin zaten bu sınıra uyması gerekir.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Çıkartma ekle';

  @override
  String get guildSettingsStickerEditTitle => 'Çıkartmayı düzenle';

  @override
  String get guildSettingsStickerNameLabel => 'Ad';

  @override
  String get guildSettingsStickerNameHint => 'Harika çıkartmam';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Açıklama';

  @override
  String get guildSettingsStickerDescriptionHint => 'Çıkartmayı açıklayın';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Etiketler ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Etiket ekle';

  @override
  String get guildSettingsStickerTagAdd => 'Ekle';

  @override
  String get guildSettingsStickerNameRequired => 'Ad gerekli';

  @override
  String get guildSettingsStickerNameTooShort => 'Ad en az 2 karakter olmalı';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Ad 30 karakter veya daha az olmalı';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Açıklama 500 karakter veya daha az olmalı';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Bu çıkartma oluşturulamadı';

  @override
  String get guildSettingsStickerDeleteTitle => 'Çıkartmayı sil';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return '\"$name\" silinsin mi? Geri alınamaz.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Bu çıkartmayı depolama alanından ve CDN\'den temizle';

  @override
  String get guildSettingsStickerDeleteFailedTitle => 'Bu çıkartma silinemedi';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Webhook oluşturmak için $channelSettingsPath bölümünü açın. Mevcut tüm webhook\'ları buradan düzenleyebilir ve organize edebilirsiniz.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Yasaklı kullanıcılar';

  @override
  String get guildSettingsInvitesTableInviter => 'Davet eden';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanal';

  @override
  String get guildSettingsInvitesTableCode => 'Kod';

  @override
  String get guildSettingsInvitesTableUses => 'Kullanım';

  @override
  String get guildSettingsInvitesTableCreated => 'Oluşturuldu';

  @override
  String get guildSettingsInvitesTableExpires => 'Sona eriyor';

  @override
  String get guildSettingsAuditLogFilterUser => 'Kullanıcıya göre filtrele';

  @override
  String get guildSettingsAuditLogFilterAction => 'Eyleme göre filtrele';

  @override
  String get createDm => 'DM oluştur';

  @override
  String get createGroupDm => 'Grup DM oluştur';

  @override
  String get createDmNewMessage => 'Yeni mesaj';

  @override
  String get createDmSelectFriends => 'Arkadaşları seç';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Mesaj göndermek için arkadaş seçin.';

  @override
  String get createDmSearchFriends => 'Arkadaş ara';

  @override
  String get createDmNoFriendsFound => 'Hiç arkadaş bulunamadı';

  @override
  String get createDmNoFriendsYet => 'Henüz hiç arkadaşınız yok';

  @override
  String get createDmClaimToStartDms =>
      'DM başlatmak için hesabınızı sahiplenin.';

  @override
  String get createDmVerifyToStartDms =>
      'DM başlatmak için e-postanızı doğrulayın.';

  @override
  String get createDmVerifyYourEmail => 'E-postanızı doğrulayın';

  @override
  String get createDmNewGroup => 'Yeni grup';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return '$userName ile yeni bir grup oluştur';
  }

  @override
  String get createDmConfirmNewGroup => 'Yeni grubu onayla';

  @override
  String get createDmCreateNewGroup => 'Yeni grup oluştur';

  @override
  String createDmRemoveFriend(String displayName) {
    return '$displayName adlı kişiyi kaldır';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Bu kullanıcılarla zaten bir grubunuz var. Yeni bir tane oluşturmak istediğinizden emin misiniz? Bu da sorun değil!';

  @override
  String get createDmNoActivityYet => 'Henüz bir etkinlik yok';

  @override
  String get createDmSomeUsersCantBeAdded => 'Bazı kullanıcılar eklenemiyor';

  @override
  String get createDmCreateWithoutThem => 'Onlarsız oluştur';

  @override
  String get createDmUnaddableIntro =>
      'Aşağıdaki kişiler bu grup DM\'ine eklenemiyor:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Kalan $count kişiyi ekleyerek grup DM\'sini oluşturup diğerlerini atla?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Grup DM oluşturmak için başka alıcı kalmadı.';

  @override
  String get createDmUnaddableUserNotFound => 'Kullanıcı bulunamadı';

  @override
  String get createDmUnaddableBlocked => 'Bu kullanıcıya mesaj gönderemezsiniz';

  @override
  String get createDmUnaddableNotFriends => 'Arkadaş listenizde değil';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Grup DM\'lerine eklenmeye izin vermiyor';

  @override
  String get dmListMessagesTitle => 'Mesajlar';

  @override
  String get dmListDirectMessagesTitle => 'Doğrudan mesajlar';

  @override
  String get dmListFriendsButton => 'Arkadaşlar';

  @override
  String get keybindsSearchShortcuts => 'Kısayolları ara';

  @override
  String get keybindSectionDefaults => 'Varsayılanlar';

  @override
  String get keybindSectionMessages => 'Mesajlar';

  @override
  String get keybindSectionNavigation => 'Gezinme';

  @override
  String get keybindSectionDragAndDrop => 'Sürükle ve bırak';

  @override
  String get keybindSectionChat => 'Sohbet';

  @override
  String get keybindSectionVoiceAndVideo => 'Ses ve video';

  @override
  String get keybindSectionMisc => 'Çeşitli';

  @override
  String get keybindActionShowShortcutsList =>
      'Klavye kısayolları listesini göster';

  @override
  String get keybindActionCopyText => 'Metni kopyala';

  @override
  String get keybindActionMarkUnread => 'Okunmadı olarak işaretle';

  @override
  String get keybindActionFocusTextarea => 'Metin alanına odaklan';

  @override
  String get keybindActionSwitchCommunities => 'Topluluklar arasında geçiş yap';

  @override
  String get keybindActionSwitchChannels => 'Kanallar arasında geçiş yap';

  @override
  String get keybindActionHistoryBack =>
      'Görüntülenen kanal geçmişinde geriye git';

  @override
  String get keybindActionHistoryForward =>
      'Görüntülenen kanal geçmişinde ileri git';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Okunmamış kanallar arasında geçiş yap';

  @override
  String get keybindActionJumpMentionChannels =>
      'Bahsedildiğiniz okunmamış kanallar arasında geçiş yap';

  @override
  String get keybindActionJumpCurrentCall => 'Mevcut aramaya atla';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Son topluluk ve DM\'ler arasında geçiş yap';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Önceki topluluğa veya DM\'lere geç';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Sonraki topluluğa veya DM\'lere geç';

  @override
  String get keybindActionGoToDms => 'Doğrudan mesajlara git';

  @override
  String get keybindActionGoToFirstCommunity => 'İlk topluluğa git';

  @override
  String get keybindActionGoToSecondCommunity => 'İkinci topluluğa git';

  @override
  String get keybindActionGoToThirdCommunity => 'Üçüncü topluluğa git';

  @override
  String get keybindActionGoToFourthCommunity => 'Dördüncü topluluğa git';

  @override
  String get keybindActionGoToFifthCommunity => 'Beşinci topluluğa git';

  @override
  String get keybindActionGoToSixthCommunity => 'Altıncı topluluğa git';

  @override
  String get keybindActionGoToSeventhCommunity => 'Yedinci topluluğa git';

  @override
  String get keybindActionGoToEighthCommunity => 'Sekizinci topluluğa git';

  @override
  String get keybindActionToggleQuickSwitcher => 'Hızlı geçişi aç/kapat';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Topluluk oluştur veya topluluğa katıl';

  @override
  String get keybindActionStartDragAndDrop => 'Sürükleyip bırakmayı başlat';

  @override
  String get keybindActionMove => 'Taşı';

  @override
  String get keybindActionDropItem => 'Öğeyi bırak';

  @override
  String get keybindActionCancel => 'İptal';

  @override
  String get keybindActionMarkCommunityRead =>
      'Topluluğu okundu olarak işaretle';

  @override
  String get keybindActionMarkChannelRead => 'Kanalı okundu olarak işaretle';

  @override
  String get keybindActionStartGroupDm => 'Grup DM başlat';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Sabitlenmiş mesajları aç/kapat';

  @override
  String get keybindActionToggleInbox => 'Gelen kutusunu aç/kapat';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Gelen kutusundaki en üstteki kanalı okundu olarak işaretle';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Tüm gelen kutusu kanallarını okundu olarak işaretle';

  @override
  String get keybindActionToggleMemberList =>
      'Üye listesini veya sesli sohbeti aç/kapat';

  @override
  String get keybindActionToggleEmojiPicker => 'Emoji seçiciyi aç/kapat';

  @override
  String get keybindActionToggleGifPicker => 'GIF seçiciyi aç/kapat';

  @override
  String get keybindActionToggleStickerPicker => 'Çıkartma seçiciyi aç/kapat';

  @override
  String get keybindActionScrollChatUp => 'Sohbeti yukarı kaydır';

  @override
  String get keybindActionScrollChatDown => 'Sohbeti aşağı kaydır';

  @override
  String get keybindActionJumpOldestUnread => 'En eski okunmamış mesaja atla';

  @override
  String get keybindActionFocusComposer => 'Metin alanına odaklan';

  @override
  String get keybindActionUploadFile => 'Dosya yükle';

  @override
  String get keybindActionCopyChannelLink => 'Kanal bağlantısını kopyala';

  @override
  String get keybindActionToggleSavedMedia => 'Kayıtlı medyayı aç/kapat';

  @override
  String get keybindActionSendVoiceMessage => 'Sesli mesaj gönder';

  @override
  String get keybindActionAnswerCall => 'Gelen aramayı yanıtla';

  @override
  String get keybindActionDeclineCall => 'Gelen aramayı reddet';

  @override
  String get keybindActionStartDmCall => 'DM\'de veya grupta arama başlat';

  @override
  String get keybindActionToggleSoundboard => 'Ses panosunu aç/kapat';

  @override
  String get keybindActionToggleCompactCallView =>
      'Kompakt arama görünümünü genişlet veya daralt';

  @override
  String get keybindActionPushToTalkPriority => 'Bas konuş (öncelikli)';

  @override
  String get keybindActionVoiceActivityPriority => 'Ses etkinliği önceliği';

  @override
  String get keybindActionOpenHelp => 'Yardımı aç';

  @override
  String get keybindActionSearchMessages => 'Mesajları ara';

  @override
  String get keybindActionOpenContextMenu => 'Bağlam menüsünü aç';

  @override
  String get keybindActionOpenSettings => 'Ayarları aç';

  @override
  String get keybindActionOpenThemeStudio =>
      'Tema stüdyosu açılır penceresini aç';

  @override
  String get keybindActionZoomIn => 'Yakınlaştır';

  @override
  String get keybindActionZoomOut => 'Uzaklaştır';

  @override
  String get keybindActionZoomReset => 'Yakınlaştırmayı sıfırla';

  @override
  String get clipboardPasteFailed =>
      'Yapıştıramadık. Panonuz boştu veya bu uygulama için engellenmişti.';

  @override
  String get homeQuickActionDms => 'DM\'ler';

  @override
  String get assistantNeedsLogin => 'Open the app and sign in first.';

  @override
  String get assistantNotInVoice => 'Bir aramada değilsiniz.';

  @override
  String get assistantNotFound => 'Couldn\'t find that.';

  @override
  String get assistantDmsDisabled =>
      'Bu kurulumda doğrudan mesajlar devre dışı bırakıldı.';

  @override
  String get assistantFailed => 'Couldn\'t complete that.';

  @override
  String get assistantOkMuted => 'Mikrofon kapatıldı.';

  @override
  String get assistantOkUnmuted => 'Mikrofon açıldı.';

  @override
  String get assistantOkLeftVoice => 'Sesli kanaldan ayrıldınız.';

  @override
  String get assistantOkJoinedVoice => 'Sesli kanala katılınıyor.';

  @override
  String get assistantOkStartedCall => 'Arama başlatılıyor.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Durum $status olarak ayarlandı.';
  }

  @override
  String get assistantOkOpened => 'Opening the app.';

  @override
  String get assistantOkMessageSent => 'Mesaj gönderildi.';

  @override
  String get assistantOkCustomStatusSet => 'Özel durum güncellendi.';

  @override
  String get assistantOkCustomStatusCleared => 'Özel durum temizlendi.';

  @override
  String get guildNavbarAnnouncementChannel => 'Duyuru kanalı';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Diğer toplulukların kendi kanallarında takip edebileceği güncellemeler yayınla';

  @override
  String get channelDetailsAnnouncementChannel => 'Duyuru kanalı';

  @override
  String get channelSettingsAnnouncementChannel => 'Duyuru kanalı';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Diğer toplulukların bu kanalı takip etmesini ve yayınladıklarınızın kopyalarını almasını sağlar.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Duyuru kanalı olmaktan çıkılsın mı?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kanal bu kanalı takip ediyor. Bu kanalı bir metin kanalına dönüştürmek, bu takipleri kaldırır.',
      one:
          '$count kanal bu kanalı takip ediyor. Bu kanalı bir metin kanalına dönüştürmek, bu takibi kaldırır.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Bu kanalı bir metin kanalına dönüştürürseniz onu takip eden tüm kanalların takibi kaldırılır.';

  @override
  String get channelSettingsConvertChannel => 'Dönüştür';

  @override
  String get channelSettingsConvertFailed => 'Bu kanal dönüştürülemedi';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Bu kanalı hâlâ başka kanallar takip ediyor. Dönüştürmeden önce bu takipleri kaldırın.';

  @override
  String get channelMenuFollow => 'Kanalı takip et';

  @override
  String get channelFollowTitle => 'Bu kanalı takip et';

  @override
  String get channelFollowBody =>
      'Yayınlanan mesajlarının nereye gideceğini seçin. Topluluk ayarları → Webhook\'lar bölümünden istediğiniz zaman takibi bırakabilirsiniz.';

  @override
  String get channelFollowCommunity => 'Topluluk';

  @override
  String get channelFollowChannel => 'Kanal';

  @override
  String get channelFollowAgeWarning =>
      'Bu, yaş kısıtlamalı bir kanaldır. Güncellemeler yalnızca yaş kısıtlamalı kanallara gidebilir.';

  @override
  String get channelFollowContentWarning =>
      'Bu kanalda içerik uyarısı var. Güncellemeler yalnızca içerik uyarısı veya yaş kısıtlaması olan kanallara gidebilir.';

  @override
  String get channelFollowHiddenHint =>
      'Webhook\'ları yönetemediğiniz topluluklar ve kanallar gizlenir.';

  @override
  String get channelFollowEmpty =>
      'Hiçbir toplulukta webhook\'ları yönetemiyorsunuz. Bu kanalı takip etmesi için bir yöneticiden yardım isteyin.';

  @override
  String get channelFollowSubmit => 'Takip et';

  @override
  String get channelFollowFailed => 'Bu kanal takip edilemedi.';

  @override
  String get channelFollowSuccessTitle => 'Güncellemeler yolda!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return '$sourceName kanalında yayınlanan mesajlar #$targetName kanalında görünecek.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Tamamdır!';

  @override
  String get channelFollowBarrier =>
      'Bu duyuruları seçtiğiniz bir kanalda almak için bu kanalı takip edin.';

  @override
  String get channelHeaderFollow => 'Kanalı takip et';

  @override
  String get chatMessagePublish => 'Yayınla';

  @override
  String get chatMessagePublished => 'Yayınlandı';

  @override
  String get chatMessagePublishConfirmTitle => 'Mesaj yayınlansın mı?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Bu, bu kanalı takip eden her kanala bir kopya gönderir.';

  @override
  String get chatMessagePublishedToast => 'Mesaj yayınlandı';

  @override
  String get chatMessageAlreadyPublished => 'Bu mesaj zaten yayınlandı.';

  @override
  String get chatMessagePublishFailedTitle => 'Bu mesaj yayınlanamadı';

  @override
  String get chatMessagePublishFailedBody =>
      'Bir sorun oluştu. Lütfen birazdan tekrar deneyin.';

  @override
  String get chatMessagePublishLimitTitle => 'Yavaşlayın';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return '$duration sonra tekrar yayınlayabilirsiniz.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Çok hızlı yayın yapıyorsunuz. Birazdan tekrar deneyin.';

  @override
  String get chatMessageDeletePublished =>
      'Bu işlem, bu kanalı takip eden kanallara gönderilen kopyaları da kaldırır.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Yayınlanan mesaj düzenlensin mi?';

  @override
  String get chatMessageEditPublishedBody =>
      'Bu işlem, bu kanalı takip eden kanallara gönderilen kopyaları günceller.';

  @override
  String get chatMessageEditPublishedSave => 'Kaydet';

  @override
  String get chatMessageEditLimitTitle => 'Yavaşlayın';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Bu yayınlanmış mesajı $duration içinde tekrar düzenleyebilirsiniz.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Bu yayınlanmış mesajı çok hızlı düzenliyorsunuz. Lütfen bir süre sonra tekrar deneyin.';

  @override
  String get chatMessageOriginalDeleted => '[Orijinal mesaj silindi]';

  @override
  String get userTagCommunity => 'Topluluk';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username, bu kanalı $source kanalını takip edecek şekilde ayarladı. Orada yayınlanan mesajlar burada görünecek.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username, bu kanalı $source kanalını takip edecek şekilde ayarladı.';
  }

  @override
  String get publishNudgeNotSent => 'Henüz takipçilere gönderilmedi.';

  @override
  String get publishNudgeHideForever => 'Bir daha gösterme';

  @override
  String get publishNudgeDismiss => 'Kapat';

  @override
  String get channelSettingsFollowedChannels => 'Takip edilen kanallar';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Bu kanalın takip ettiği duyuru kanalları. Kopya almayı durdurmak için takibi bırakın.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Bu topluluktaki kanallar tarafından takip edilen duyuru kanalları.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Kaynak: $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Kaynak kanal artık kullanılamadığı için güncellemeler duraklatıldı.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return '$name takibi bırakılsın mı?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Bu kanal, o duyuru kanalından kopya almayı durduracak.';

  @override
  String get channelSettingsUnfollow => 'Takibi bırak';

  @override
  String get crosspostCommunityTitle => 'Topluluk';

  @override
  String get crosspostGoToCommunity => 'Topluluğa git';

  @override
  String get crosspostJoinCommunity => 'Topluluğa katıl';

  @override
  String get crosspostSourceFailed =>
      'Bu topluluk yüklenemedi. Bir süre sonra tekrar deneyin.';

  @override
  String crosspostMembers(int count) {
    return '$count üye';
  }

  @override
  String crosspostOnline(int count) {
    return '$count çevrimiçi';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika',
      one: '$count dakika',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saniye',
      one: '$count saniye',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Desteklenmeyen kanal türü';

  @override
  String get channelUnsupportedBody =>
      'Uygulamanın bu sürümü bu kanal türünü desteklemiyor.';

  @override
  String get channelDetailsUnsupportedChannel => 'Desteklenmeyen kanal';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Konulara ve etiketlere göre düzenlenmiş gönderiler';

  @override
  String get forumChannelTypeMedia => 'Medya';

  @override
  String get forumChannelTypeMediaDescription =>
      'Görsel ve videolar etrafında oluşturulan gönderiler';

  @override
  String get forumNewPost => 'Yeni gönderi';

  @override
  String get forumNewMediaPost => 'Yeni medya gönderisi';

  @override
  String get forumSearchPosts => 'Gönderilerde ara';

  @override
  String get forumViewOptions => 'Sıralama ve görünüm';

  @override
  String get forumSearchIndexing =>
      'Bu topluluk için arama hâlâ hazırlanıyor. Hazır olduğunda gönderiler burada görünecek.';

  @override
  String get forumNoPosts => 'Henüz gönderi yok';

  @override
  String get forumNoPostsHint => 'Burada sohbeti ilk başlatan siz olun.';

  @override
  String get forumNoSearchResults => 'Aramanızla eşleşen gönderi yok';

  @override
  String get forumNoSearchResultsHint =>
      'Farklı kelimeler deneyin veya etiket filtresini temizleyin.';

  @override
  String get forumCreateFirstPost => 'İlk gönderiyi oluştur';

  @override
  String get forumOlderPosts => 'Eski gönderiler';

  @override
  String get forumPostsLoadFailed => 'Gönderiler yüklenemedi.';

  @override
  String get forumRetry => 'Tekrar dene';

  @override
  String get forumPostPinned => 'Sabitlenmiş';

  @override
  String get forumPostLocked => 'Kilitli';

  @override
  String get forumPostArchived => 'Arşivlendi';

  @override
  String get forumPostNewBadge => 'Yeni';

  @override
  String get forumPostStarterDeleted => 'İlk mesaj silindi.';

  @override
  String get forumPostBlockedAuthor => 'Engellediğiniz birinin gönderisi';

  @override
  String get threadBlockedAuthor => 'Engellediğiniz birinin alt başlığı';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yeni mesaj',
      one: '$count yeni mesaj',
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
  String get forumPostReact => 'Varsayılan tepkiyi ekle';

  @override
  String get forumOpenPost => 'Gönderiyi aç';

  @override
  String get forumEditTags => 'Etiketleri düzenle';

  @override
  String get forumSaveTags => 'Etiketleri kaydet';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En fazla $count etiket seçin.',
      one: 'En fazla $count etiket seçin.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Gönderiyi sabitle';

  @override
  String get forumUnpinPost => 'Gönderiyi sabitlemeyi kaldır';

  @override
  String get forumMarkPostRead => 'Okundu olarak işaretle';

  @override
  String get forumReportPost => 'Gönderiyi bildir';

  @override
  String get forumCopyPostLink => 'Bağlantıyı kopyala';

  @override
  String get forumPostGuidelines => 'Gönderi kuralları';

  @override
  String get forumGuidelinesPlaceholder =>
      'İnsanlara burada ne paylaşmaları gerektiğini ve nasıl paylaşacaklarını anlatın.';

  @override
  String get forumPostTitle => 'Başlık';

  @override
  String get forumPostMessage => 'Mesaj';

  @override
  String get forumPostMessagePlaceholder => 'Gönderinizin ilk mesajını yazın';

  @override
  String get forumPostMediaPlaceholder => 'Açıklama ekle';

  @override
  String get forumPostTags => 'Etiketler';

  @override
  String get forumPostTagsRequired => 'Etiketler (zorunlu)';

  @override
  String get forumPostAddMedia => 'Medya ekle';

  @override
  String get forumPostAddFile => 'Dosya ekle';

  @override
  String get forumPostRemoveAttachment => 'Eki kaldır';

  @override
  String get forumPostSubmit => 'Gönder';

  @override
  String get forumPostTitleRequired => 'Gönderinize bir başlık verin.';

  @override
  String get forumPostMediaRequired =>
      'Burada paylaşmak için en az bir görsel veya video ekleyin.';

  @override
  String get forumPostContentRequired =>
      'Bir mesaj yazın veya bir dosya ekleyin.';

  @override
  String get forumSortLatestActivity => 'Son etkinlik';

  @override
  String get forumSortCreationTime => 'Yayınlanma tarihi';

  @override
  String get forumLayoutList => 'Liste görünümü';

  @override
  String get forumLayoutGallery => 'Galeri görünümü';

  @override
  String get forumNewPostsUnread => 'Yeni gönderiler için okunmadı göster';

  @override
  String get forumNewPostsUnreadDescription =>
      'Biri gönderi oluşturduğunda bu kanalı okunmadı olarak işaretle.';

  @override
  String get forumPostSlowmode => 'Gönderi yavaş modu';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Gönderi oluşturma arasındaki bekleme süresi. \"$bypassSlowmodePermissionLabel\" bunu geçersiz kılabilir.';
  }

  @override
  String get forumMessageSlowmode => 'Gönderilerde mesaj yavaş modu';

  @override
  String get forumMessageSlowmodeDescription =>
      'Yeni gönderilerdeki mesajlara uygulanan yavaş mod.';

  @override
  String get forumDefaultAutoArchive => 'Etkinlik olmadığında gizle';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Yeni gönderiler bu süre boyunca etkinlik olmazsa arşivlenir.';

  @override
  String get forumDefaultReaction => 'Varsayılan tepki';

  @override
  String get forumSetDefaultReaction => 'Bir emoji seçin';

  @override
  String get forumChangeDefaultReaction => 'Değiştir';

  @override
  String get forumRemoveDefaultReaction => 'Kaldır';

  @override
  String get forumDefaultSortOrder => 'Varsayılan sıralama düzeni';

  @override
  String get forumDefaultLayout => 'Varsayılan düzen';

  @override
  String get forumTagMatchSetting => 'Etiket filtresi';

  @override
  String get forumTagMatchSome => 'Seçili etiketlerden herhangi biriyle eşleş';

  @override
  String get forumTagMatchAll => 'Seçili tüm etiketlerle eşleş';

  @override
  String get forumRequireTag => 'Etiket zorunlu olsun';

  @override
  String get forumRequireTagDescription =>
      'Kullanıcılar gönderi oluştururken en az bir etiket seçmek zorundadır.';

  @override
  String get forumHideMediaDownloads => 'Medya indirme seçeneklerini gizle';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Gönderilerdeki görsel ve videolar için indirme, tarayıcıda açma ve bağlantıyı kopyalama seçeneklerini gizle.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Etiketler ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Etiketler, kullanıcıların gönderileri bulmasına ve filtrelemesine yardımcı olur. Moderasyonlu etiketleri yalnızca moderatörler uygulayabilir.';

  @override
  String get forumCreateTag => 'Etiket oluştur';

  @override
  String get forumEditTag => 'Etiketi düzenle';

  @override
  String get forumSaveTag => 'Etiketi kaydet';

  @override
  String get forumDeleteTag => 'Etiketi sil';

  @override
  String get forumTagName => 'Etiket adı';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Emojiyi kaldır';

  @override
  String get forumTagModerated => 'Yalnızca moderatörler uygulayabilir';

  @override
  String get forumTagModeratedDescription =>
      'Bu etiketi yalnızca alt başlıkları yönetebilen üyeler uygulayabilir veya kaldırabilir.';

  @override
  String get forumTagModeratedBadge => 'Moderasyonlu';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds saniye sonra tekrar gönderi paylaşabilirsiniz.',
      one: '$seconds saniye sonra tekrar gönderi paylaşabilirsiniz.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'P2P modunda başlatılsın mı?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Ses ve görüntü, katılımcılar arasında daha düşük gecikmeyle doğrudan iletilir. Diğer katılımcılar IP adresinizi görebilir. En fazla $maxParticipants kişi katılabilir. Doğrudan bağlanamayan kişiler, biri standart aramaya geçene kadar katılamaz.';
  }

  @override
  String get voiceP2pStartConfirm => 'P2P modunda başlat';

  @override
  String get voiceP2pStartStandard => 'Standart aramayı başlat';

  @override
  String get voiceP2pJoinTitle => 'P2P aramasına katılmak istiyor musunuz?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Bu arama katılımcıları doğrudan birbirine bağlar. Diğer katılımcılar IP adresinizi görebilir. En fazla $maxParticipants kişi katılabilir. Doğrudan bağlanamazsanız, biri standart aramaya geçene kadar katılamazsınız.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Bu kanal yalnızca P2P aramalarına izin verir. Katılımcılar doğrudan bağlanır ve IP adresinizi görebilir. En fazla $maxParticipants kişi katılabilir. Doğrudan bağlanamazsanız katılamazsınız.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Katıl';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Bir daha sorma, her zaman kabul et';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'P2P aramalarına katılmayı her zaman kabul et';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'P2P aramalarına sormadan katıl. Diğer katılımcılar IP adresinizi görebilir.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Doğrudan bağlantı. Medya katılımcılar arasında şifrelenir.';

  @override
  String get voiceP2pSwitchToStandard => 'Standart aramaya geç';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Aramadaki herkes, sunucu üzerinden yapılan standart bir aramaya geçer.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Doğrudan bağlantı kurulamadı. Aramadan ayrılın veya herkesi standart aramaya geçirin.';

  @override
  String get voiceP2pUnavailableError => 'P2P aramalar şu anda kullanılamıyor.';

  @override
  String get voiceP2pConsentRequiredError =>
      'Bu arama P2P ve katılmak için onayınız gerekiyor.';

  @override
  String get voiceChannelFullError => 'Bu arama dolu.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'P2P aramalarında bu cihazdan ekran paylaşımı kullanılamaz.';

  @override
  String get channelMenuJoinP2p => 'P2P araması başlat';

  @override
  String get channelSettingsRtcP2pLabel => 'Yalnızca P2P aramalar';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Katılımcılar doğrudan bağlanır ve birbirlerinin IP adreslerini görebilir. Herkesin katılmadan önce onay vermesi gerekir. En fazla $maxParticipants kişi katılabilir.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return '$name ile doğrudan bağlantı kurulamıyor';
  }

  @override
  String get favoritesRenameCategory => 'Kategoriyi yeniden adlandır';

  @override
  String get friendAcceptFailedTitle => 'Arkadaşlık isteği kabul edilemedi';

  @override
  String get friendAcceptUnavailable =>
      'Bu arkadaşlık isteği artık mevcut değil. Sayfayı yenileyip tekrar deneyin.';

  @override
  String get friendAcceptClaimToAccept =>
      'Arkadaşlık isteklerini kabul etmek için kaydınızı tamamlayın.';

  @override
  String get friendAcceptFailedMessage =>
      'Arkadaşlık isteği kabul edilemedi. Tekrar deneyin.';

  @override
  String get friendCancelFailedTitle => 'Arkadaşlık isteği iptal edilemedi';

  @override
  String get friendIgnoreFailedTitle => 'Arkadaşlık isteği yok sayılamadı';

  @override
  String get friendIgnoreFailedMessage =>
      'Arkadaşlık isteği yok sayılamadı. Tekrar deneyin.';

  @override
  String get friendRemoveFailedTitle => 'Arkadaş kaldırılamadı';

  @override
  String get friendRemoveFailedMessage =>
      'Bu arkadaş kaldırılamadı. Tekrar deneyin.';

  @override
  String get userBlockFailedTitle => 'Kullanıcı engellenemedi';

  @override
  String get userBlockSystemAccount => 'Bu hesap engellenemez.';

  @override
  String get userBlockFailedMessage =>
      'Bu kullanıcı engellenemedi. Tekrar deneyin.';

  @override
  String get userUnblockFailedTitle => 'Kullanıcının engeli kaldırılamadı';

  @override
  String get userUnblockFailedMessage =>
      'Bu kullanıcının engeli kaldırılamadı. Tekrar deneyin.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return '$userName adlı kişiye gönderdiğiniz arkadaşlık isteği iptal edilsin mi?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Bir şeyler ters gitti';

  @override
  String get errorUnexpectedTryAgain =>
      'Beklenmedik bir hata oluştu. Tekrar deneyin.';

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
  String get errorMessagingPausedTitle => 'Mesajlaşma duraklatıldı';

  @override
  String get errorMessagingPausedMessage =>
      'Hesabınızda mesajlaşma şimdilik duraklatıldı. Devam etmek için e-postanıza göz atın, sizi tek bir kısa adım bekliyor.';

  @override
  String get errorFeatureDisabledTitle =>
      'Özellik geçici olarak devre dışı bırakıldı';

  @override
  String get errorFeatureDisabledMessage =>
      'Bu özellik duraklatıldı. Daha sonra tekrar deneyin.';

  @override
  String get dmErrorStartConversationTitle => 'Bu sohbet başlatılamadı';

  @override
  String get dmErrorCannotMessageMessage =>
      'Sizden mesaj kabul etmiyor olabilir veya artık ortak bir topluluğunuz olmayabilir.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Bu kullanıcı artık mevcut değil. Sayfayı yenileyip tekrar deneyin.';

  @override
  String get dmErrorClaimMessage =>
      'Doğrudan mesaj göndermeden önce hesabınızı sahiplenmeniz gerekir.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Doğrudan mesaj göndermeden önce e-posta adresinizi doğrulamanız gerekiyor.';

  @override
  String get dmErrorTooManyRecipientsTitle => 'Bu grupta çok fazla kişi var';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Grup DM\'lerinin izin verdiğinden daha fazla kişi eklediniz. Birkaç kişiyi çıkarıp tekrar deneyin.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Grup DM sınırına ulaştınız';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Sizin veya eklediğiniz kişinin açık grup DM sayısı üst sınıra ulaşmış. Birinden ayrılıp tekrar deneyin.';

  @override
  String get groupDmAddFailedTitle => 'Gruba eklenemedi';

  @override
  String get groupDmInviteFailedTitle => 'Davet bağlantısı oluşturulamadı';

  @override
  String get dmCloseFailedTitle => 'DM kapatılamadı';

  @override
  String get groupDmLeaveFailedTitle => 'Gruptan çıkılamadı';

  @override
  String get inviteJoinFailedTitle => 'Topluluğa katılamadınız';

  @override
  String get inviteErrorPausedMessage =>
      'Yöneticiler davetleri duraklattı, şu anda katılamazsınız.';

  @override
  String get inviteErrorAtCapacityTitle => 'Topluluk kapasiteye ulaştı';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Bu topluluk maksimum üye sınırına ulaştı ve şu anda yeni üye kabul etmiyor.';

  @override
  String get inviteErrorPresenceTitle => 'Ağ geçidi bağlantısı gerekli';

  @override
  String get inviteErrorPresenceMessage =>
      'Geçici davetler canlı bağlantı gerektirir. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get inviteErrorBannedTitle => 'Yasaklandınız';

  @override
  String get inviteErrorBannedMessage =>
      'Bu topluluktan yasaklandınız ve katılamazsınız.';

  @override
  String get inviteErrorIpBannedTitle => 'IP adresiniz yasaklandı';

  @override
  String get inviteErrorIpBannedMessage =>
      'IP adresiniz bu topluluktan yasaklandı ve katılamazsınız.';

  @override
  String get inviteErrorClaimTitle => 'Hesap doğrulaması gerekli';

  @override
  String get inviteErrorClaimMessage =>
      'Önce hesabınıza bir e-posta ve parola ekleyin.';

  @override
  String get leaveCommunityFailedTitle => 'Topluluktan ayrılınamadı';

  @override
  String get leaveCommunityFailedMessage =>
      'Şu anda ayrılamadınız. Birazdan tekrar deneyin.';

  @override
  String get chatSendFailedTitle => 'Mesajınız gönderilemedi';

  @override
  String get chatSendFailedMessage => 'Mesajınızı tekrar göndermeyi deneyin.';

  @override
  String get chatSendTooQuickTitle => 'Çok hızlı mesaj gönderiyorsunuz';

  @override
  String get chatRateLimitedMessage =>
      'Yavaşlayın — tekrar denemeden önce biraz bekleyin.';

  @override
  String get chatMatureContentTitle =>
      'Yetişkinlere yönelik içeriğe izin verilmiyor';

  @override
  String get chatMatureContentGuildMessage =>
      'Bu kanal yetişkinlere yönelik içerik olarak işaretlenmemiş. Yetişkinlere yönelik içerik yalnızca yetişkinlere yönelik olarak işaretlenmiş kanallarda gönderilebilir. Uygunsa bir moderatörden bu kanalı güncellemesini isteyin.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Siz veya mesajlaştığınız kişi doğrudan mesajlarda hassas medyayı engellemeyi seçmiş. Her ikiniz de bunu $settingsPath ayarlarından değiştirebilirsiniz.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Bu grup, yetişkinlere yönelik içerik için işaretlenmemiş. Gruptaki herkes 18 yaş veya üzeriyse grup sahibi, grup ayarlarından Yetişkinlere yönelik içeriği açabilir.';

  @override
  String get chatFileTooLargeTitle => 'Dosya boyutu çok büyük';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Yüklemeye çalıştığınız bir veya daha fazla dosya, dosya başına $maxSize olan maksimum boyut sınırını aşıyor.';
  }

  @override
  String get chatHeavyTitle => 'Vay canına, bu biraz fazla oldu';

  @override
  String get chatReactionsHeavyMessage =>
      'Bu çok fazla tepki almış bir mesaj. Daha fazla ekleyebilmek için bazı tepkileri kaldırmanız gerekiyor.';

  @override
  String get chatReactionTimedOut =>
      'Zaman aşımındayken yeni tepkiler ekleyemezsiniz.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya',
      one: '$count dosya',
    );
    return 'Bir seferde yalnızca $_temp0 yükleyebilirsiniz. Daha az dosyayla tekrar deneyin.';
  }

  @override
  String get chatEditTooQuickTitle => 'Mesajları çok hızlı düzenliyorsunuz';

  @override
  String get chatEditFailedMessage => 'Mesajınızı tekrar düzenlemeyi deneyin.';

  @override
  String get chatDeleteTooQuickTitle => 'Mesajları çok hızlı siliyorsunuz';

  @override
  String get chatDeleteTooQuickMessage =>
      'Daha fazla mesaj silmeden önce biraz bekleyin.';

  @override
  String get chatDeleteFailedTitle => 'Bu mesaj silinemedi';

  @override
  String get chatDeleteFailedMessage => 'Bu mesajı tekrar silmeyi deneyin.';

  @override
  String get chatAttachmentDeleteFailedTitle => 'Ek silinemedi';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Bu eki tekrar silmeyi deneyin.';

  @override
  String get chatAltTextFailedTitle => 'Alternatif metin güncellenemedi';

  @override
  String get chatAltTextUnknownMessage => 'Bu mesaj artık mevcut değil.';

  @override
  String get chatAltTextNoPermission => 'Bu mesajı düzenleyemezsiniz.';

  @override
  String get chatAltTextUnavailable =>
      'Düzenleme geçici olarak kullanılamıyor. Lütfen daha sonra tekrar deneyin.';

  @override
  String get chatAltTextFailedMessage =>
      'Alternatif metin güncellenemedi. Lütfen tekrar deneyin.';

  @override
  String get chatPinFailedTitle => 'Mesaj sabitlenemedi';

  @override
  String get chatUnpinFailedTitle => 'Mesajın sabitlemesi kaldırılamadı';

  @override
  String get chatPinFailedMessage =>
      'Bir sorun oluştu. Lütfen daha sonra tekrar deneyin.';

  @override
  String get chatPinBlockedMessage =>
      'Şu anda bu kullanıcıyla etkileşim kuramazsınız.';

  @override
  String get bookmarkLimitTitle => 'Yer işareti sınırına ulaşıldı';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yer işareti',
      one: '$count yer işareti',
    );
    return '$_temp0 sınırına ulaştınız. Yenisini eklemek için birini kaldırın.';
  }

  @override
  String get savedMediaLimitTitle => 'Kayıtlı medya sınırına ulaşıldı';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıtlı medya öğesi',
      one: '$count kayıtlı medya öğesi',
    );
    return '$_temp0 sınırına ulaştınız. Yenisini eklemek için birini kaldırın.';
  }

  @override
  String get errorContentBlockedTitle => 'İçerik engellendi';

  @override
  String get errorContentBlockedMessage =>
      'İşleminiz güvenlik sistemlerimiz tarafından işaretlendiği için tamamlanamadı. Bunun bir hata olduğunu düşünüyorsanız lütfen destek ekibiyle iletişime geçin.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'İşleminiz güvenlik sistemlerimiz tarafından işaretlendiği için tamamlanamadı. Bunun bir hata olduğunu düşünüyorsanız lütfen bu kurulumun yöneticileriyle iletişime geçin.';

  @override
  String get channelDeletedToast => 'Kanal silindi';

  @override
  String get categoryDeletedToast => 'Kategori silindi';

  @override
  String get channelDeleteNoPermissionTitle => 'Bunu silemezsiniz';

  @override
  String get channelDeleteNoPermissionChannel => 'Bu kanalı silme izniniz yok.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Bu kategoriyi silme izniniz yok.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Zaten silindi';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Bu kanal artık mevcut değil. Zaten silinmiş olabilir.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Bu kategori artık mevcut değil. Zaten silinmiş olabilir.';

  @override
  String get channelDeleteFailedChannelTitle => 'Bu kanal silinemedi';

  @override
  String get channelDeleteFailedCategoryTitle => 'Bu kategori silinemedi';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Kanal izinleri güncellenemedi';

  @override
  String get channelSettingsSaveFailedTitle => 'Kanal ayarları kaydedilemedi';

  @override
  String get emojiSlotsFullTitle => 'Kullanılabilir emoji alanı yok';

  @override
  String get stickerSlotsFullTitle => 'Kullanılabilir çıkartma alanı yok';

  @override
  String get emojiSomeFailedMessage =>
      'Bu dosyaları inceleyin ve daha küçük veya daha basit görsellerle tekrar deneyin.';

  @override
  String get emojiNameInvalidCharacters =>
      'Emoji adları yalnızca harf, rakam ve alt çizgi içerebilir.';

  @override
  String get emojiErrorGoneTitle => 'Bu emoji artık mevcut değil';

  @override
  String get emojiRenameGoneMessage =>
      'Silinmiş olabilir. Adı önceki haline döndürüldü.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Bu emojiyi yeniden adlandıramazsınız';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Bu emojiyi yeniden adlandırma izniniz yok. Ad önceki haline döndürüldü.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Lütfen bir süre bekleyip yeniden adlandırmayı tekrar deneyin.';

  @override
  String get emojiRenameFailedMessage =>
      'Ad eski haline döndürüldü. Lütfen birazdan tekrar deneyin.';

  @override
  String get emojiDeleteGoneMessage => 'Zaten silinmiş gibi görünüyor.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Bu emojiyi silemezsiniz';

  @override
  String get emojiDeleteNoPermissionMessage => 'Bu emojiyi silme izniniz yok.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Lütfen bir süre bekleyip tekrar silmeyi deneyin.';

  @override
  String get stickerTooLargeTitle => 'Çıkartma çok büyük';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Yükleme hizmeti bu çıkartmayı $maxSize boyutundan büyük olduğu için reddetti. Daha küçük bir dosya, daha basit bir görsel veya daha kısa bir animasyon deneyin.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Bu çıkartma hazırlanırken bir sorun oluştu. Başka bir dosya deneyin veya bir süre sonra tekrar deneyin.';

  @override
  String get stickerUpdateFailedTitle => 'Bu çıkartma güncellenemedi';

  @override
  String get moderationTimeoutFailed =>
      'Üyeye zaman aşımı uygulanamadı. Tekrar deneyin.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Zaman aşımı kaldırılamadı. Tekrar deneyin.';

  @override
  String get moderationKickFailed => 'Üye atılamadı. Tekrar deneyin.';

  @override
  String get moderationBanFailed => 'Üye yasaklanamadı. Tekrar deneyin.';

  @override
  String get transferOwnershipFailedTitle => 'Sahiplik aktarılamadı';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Sahiplik şu anda $username kullanıcısına devredilemedi.';
  }

  @override
  String get revokeBanFailedTitle => 'Yasak kaldırılamadı';

  @override
  String get voiceModerationNoPermissionTitle => 'Bunu yapamazsınız';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Bu üyeye bu işlemi yapmak için izniniz yok.';

  @override
  String get voiceModerationLeftTitle => 'Aramadan ayrıldı';

  @override
  String get voiceModerationLeftMessage =>
      'Bu üye artık sesli sohbete bağlı değil.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Üye bulunamadı';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Bu üye artık toplulukta değil. Sayfayı yenileyip tekrar deneyin.';

  @override
  String get voiceJoinTimedOut => 'Zaman aşımındayken katılamazsınız.';

  @override
  String get voiceJoinClaimAccount =>
      'Bu sesli kanala katılmak için hesabınızı sahiplenin.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Bire bir aramalar başlatmak veya bunlara katılmak için hesabınızı sahiplenin.';

  @override
  String get voiceJoinUserLimit =>
      'Bu sesli kanal kullanıcı sınırına ulaştı. Daha sonra tekrar deneyin veya farklı bir kanala katılın.';

  @override
  String get voiceJoinConnectionLimit =>
      'Bu sesli kanalın bağlantı sınırına ulaştınız.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Bu sesli kanal artık kullanılamıyor.';

  @override
  String get avatarUploadFailedTitle => 'Avatar yüklenemedi';

  @override
  String get bannerUploadFailedTitle => 'Banner yüklenemedi';

  @override
  String get animatedImageUseStatic =>
      'Bunun yerine sabit bir görsel yükleyin.';

  @override
  String get passkeyDeleteFailedTitle => 'Parola anahtarı silinemedi';

  @override
  String get premiumPaymentsUnavailableTitle => 'Ödemeler kullanılamıyor';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Ödemeler geçici olarak kullanılamıyor. Lütfen bir süre sonra tekrar deneyin.';

  @override
  String get premiumNoSubscriptionTitle => 'Aktif abonelik yok';

  @override
  String get premiumNoSubscriptionMessage =>
      'Bu hesapta etkin bir abonelik bulamadık. Yenileyip tekrar deneyin.';

  @override
  String get premiumAlreadyCancelingTitle =>
      'Zaten iptal edilecek şekilde ayarlanmış';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Aboneliğiniz, faturalandırma döneminizin sonunda zaten iptal edilecek şekilde ayarlanmış.';

  @override
  String get premiumNotCancelingTitle => 'Aboneliğin iptali planlanmamış';

  @override
  String get premiumNotCancelingMessage =>
      'Aboneliğiniz iptal edilecek şekilde ayarlanmamış, bu yüzden yeniden etkinleştirilecek bir şey yok.';

  @override
  String get premiumCancelFailedTitle => 'Aboneliğiniz iptal edilemedi';

  @override
  String get premiumCancelFailedMessage =>
      'Aboneliğiniz iptal edilirken bir sorun oluştu. Lütfen bir süre sonra tekrar deneyin.';

  @override
  String get premiumReactivateFailedTitle =>
      'Aboneliğiniz yeniden etkinleştirilemedi';

  @override
  String get premiumReactivateFailedMessage =>
      'Aboneliğiniz yeniden etkinleştirilirken bir sorun oluştu. Lütfen bir süre sonra tekrar deneyin.';

  @override
  String get premiumRefundConfirmTitle =>
      'En son satın alımınızı iade etmek ister misiniz?';

  @override
  String get premiumRefundConfirmBody =>
      'Bu işlem, en son faturanızı iade eder ve ilgili tüm abonelikleri iptal eder. 30 gün boyunca yeniden kendiniz iade talep edemezsiniz.';

  @override
  String get premiumRefundConfirm => 'Satın almayı iade et';

  @override
  String get premiumRefundIssuedToast =>
      'İade yapıldı. Hesabınıza yansıması birkaç iş günü sürebilir.';

  @override
  String get premiumRefundOutsideWindowTitle => 'İade süresi doldu';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Son satın alımınız artık iade süresi içinde değil. Fatura sorunları için destek ekibiyle iletişime geçin.';

  @override
  String get premiumRefundCooldownTitle => 'Yakın zamanda para iadesi aldınız';

  @override
  String get premiumRefundCooldownMessage =>
      'Yakın zamanda zaten kendi kendine iade yaptınız. Bekleme süresi sona erdiğinde tekrar iade alabilirsiniz.';

  @override
  String get premiumRefundNothingTitle => 'İade edilecek bir şey yok';

  @override
  String get premiumRefundNothingMessage =>
      'Bu hesapta iade edilecek yakın tarihli bir satın alma işlemi bulamadık.';

  @override
  String get premiumRefundFailedTitle => 'Bu satın alma iade edilemedi';

  @override
  String get premiumRefundFailedMessage =>
      'Geri ödemeniz yapılırken bir sorun oluştu. Bu durum devam ederse destek ekibiyle iletişime geçin.';

  @override
  String get premiumVerifyEmailTitle => 'Önce e-postanızı doğrulayın';

  @override
  String premiumVerifyEmailBody(String productName) {
    return '$productName satın almadan önce e-postanızı doğrulamanız gerekiyor.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Ödeme yapılamıyor';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Bu hesap için ödeme engellendi. Yardıma ihtiyacınız olursa $supportEmail ile iletişime geçin.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Bu hesap için ödeme engellendi.';

  @override
  String splashGatewayUnreachable(String domain) {
    return '$domain adresine bağlanılamıyor. İnternet bağlantınızı kontrol edip tekrar deneyin.';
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
