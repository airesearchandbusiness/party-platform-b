// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class FluxerLocalizationsId extends FluxerLocalizations {
  FluxerLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get reconnectingTitle => 'Kami salah!';

  @override
  String get chatJumpToPresent => 'Lompat ke pesan terbaru';

  @override
  String get chatViewingOlderMessages => 'Kamu sedang melihat pesan lama';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Lompat ke pesan pertama yang belum dibaca';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Tandai sudah dibaca';

  @override
  String get chatNewMessagesBarMarkRead => 'Tandai sudah dibaca';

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

    return '$unreadCountString+ pesan baru sejak $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount pesan baru',
      one: '$unreadCount pesan baru',
    );
    return '$_temp0 sejak $compactTime';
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

    return '$unreadCountString+ baru sejak $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount baru',
    );
    return '$_temp0 sejak $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Ada yang salah dengan instance ini.\nSeharusnya segera diperbaiki!';

  @override
  String get gatewayReconnectingToast => 'Menyambungkan ulang…';

  @override
  String get gatewayReconnectTryAgain => 'Coba lagi';

  @override
  String get gatewayConnectedToast => 'Terhubung';

  @override
  String gatewayOfflineToast(String productName) {
    return 'You\'re offline. $productName reconnects when you\'re back online.';
  }

  @override
  String get sessionExpiredToast =>
      'Sesi Anda telah kedaluwarsa. Silakan masuk lagi.';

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
    return 'Akunmu akan dihapus pada $date. Masuk sebelum tanggal itu akan membatalkan penghapusan.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Akunmu dijadwalkan untuk dihapus. Masuk sebelum tanggal penghapusan akan membatalkannya.';

  @override
  String get accountDeletionImmediateNotice =>
      'Kami sedang menghapus akunmu sekarang. Jika akunmu punya alamat email, kami akan mengirim email kepadamu setelah selesai.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Kami sedang menghapus akunmu sekarang.';

  @override
  String get accountDisabledNotice =>
      'Akunmu dinonaktifkan. Masuk lagi kapan pun kamu ingin menggunakannya.';

  @override
  String splashStartupFailed(String error) {
    return 'Gagal memulai: $error';
  }

  @override
  String get retry => 'Coba lagi';

  @override
  String get splashConnectionLost => 'Koneksi terputus';

  @override
  String get splashViewOnStatusPage => 'Lihat di halaman status';

  @override
  String get splashConnectionIssuesPrompt => 'Ada masalah koneksi?';

  @override
  String get splashStatusPageLink => 'Halaman status';

  @override
  String get splashReadIncident => 'Baca insiden';

  @override
  String get splashIncidentHistory => 'Riwayat insiden';

  @override
  String get nagbarLearnMore => 'Pelajari selengkapnya';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Pemeliharaan terjadwal pada $localizedTime. Perkiraan durasi: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Pemeliharaan sedang berlangsung. Perkiraan durasi: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Pemeliharaan selesai.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Hai $displayName, klaim akunmu agar tidak kehilangan akses.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Hai $displayName, mohon verifikasi alamat emailmu.';
  }

  @override
  String get verificationResendEmail => 'Kirim ulang email';

  @override
  String get verificationEmailSent =>
      'Email verifikasi telah dikirim. Periksa kotak masukmu.';

  @override
  String get verificationEmailRateLimited =>
      'Kamu sudah terlalu banyak meminta email verifikasi. Tunggu sebentar lalu coba lagi.';

  @override
  String get nagbarOpenSettings => 'Buka pengaturan';

  @override
  String get systemPermissionSettingsTitle => 'Aktifkan izin';

  @override
  String get systemPermissionSettingsOpenSettings => 'Buka pengaturan';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName tidak memiliki akses ke mikrofon Anda. Anda dapat mengaktifkannya di pengaturan privasi perangkat Anda.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName tidak memiliki akses ke kamera Anda. Anda dapat mengaktifkannya di pengaturan privasi perangkat Anda.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName tidak memiliki akses ke pustaka foto Anda. Anda dapat mengaktifkannya di pengaturan privasi perangkat Anda.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName tidak punya izin untuk mengirim notifikasi. Anda bisa mengaktifkannya di pengaturan perangkat Anda.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Langganan Anda gagal diperpanjang, tetapi Anda masih memiliki akses ke keuntungan $productName hingga $graceDate. Ambil tindakan sekarang atau Anda akan kehilangan semua keuntungan.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Langganan $productName-mu gagal diperpanjang. Kamu tetap mendapatkan keuntungan $productName hingga $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Langganan $productName Anda telah kedaluwarsa. Perbarui sekarang untuk mempertahankan keuntungan Anda.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Langganan $productName-mu telah kedaluwarsa.';
  }

  @override
  String get nagbarManageSubscription => 'Kelola langganan';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Selamat datang di $productFullName. Jelajahi keuntungan $productName Anda dan kelola langganan Anda.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Lihat fitur $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Anda punya kode hadiah baru yang menunggu di inventaris hadiah Anda.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Anda punya $count kode hadiah baru yang menunggu di inventaris hadiah Anda.';
  }

  @override
  String get nagbarViewGiftInventory => 'Lihat inventaris hadiah';

  @override
  String get nagbarVisionaryMfa =>
      'Aktifkan autentikasi dua faktor untuk melindungi akun Visionary Anda.';

  @override
  String get nagbarEnableMfa => 'Aktifkan 2FA';

  @override
  String nagbarGuildMembershipCta(String communityName) {
    return 'Gabung ke $communityName untuk mengobrol dengan tim dan mengikuti kabar terbaru.';
  }

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String nagbarJoinCommunity(String communityName) {
    return 'Gabung ke $communityName';
  }

  @override
  String get nagbarPushNotification =>
      'Aktifkan notifikasi agar Anda tidak melewatkan pesan dan sebutan.';

  @override
  String get nagbarEnableNotifications => 'Aktifkan notifikasi';

  @override
  String get email => 'Email';

  @override
  String get emailInvalid => 'Masukkan alamat email yang valid.';

  @override
  String get password => 'Kata sandi';

  @override
  String get forgotPassword => 'Lupa kata sandimu?';

  @override
  String get logIn => 'Masuk';

  @override
  String get logInWithPasskey => 'Masuk dengan passkey';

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
          'Dengan masuk, Anda menyetujui <terms>Ketentuan layanan</terms> dan <privacy>Kebijakan privasi</privacy>.',
      'terms':
          'Dengan masuk, Anda menyetujui <terms>Ketentuan layanan</terms>.',
      'other':
          'Dengan masuk, Anda menyetujui <privacy>Kebijakan privasi</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return 'Lanjutkan dengan $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Masuk dengan penyedia single sign-on organisasimu.';

  @override
  String get failedToStartSso => 'Gagal memulai SSO';

  @override
  String get ssoCancelled => 'Login SSO dibatalkan';

  @override
  String preferSso(String provider) {
    return 'Lebih suka pakai SSO? Lanjutkan dengan $provider.';
  }

  @override
  String get needAccountPrompt => 'Butuh akun? ';

  @override
  String get register => 'Daftar';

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
  String get orDivider => 'ATAU';

  @override
  String get cancel => 'Batal';

  @override
  String get ipAuthCheckEmail => 'Cek emailmu';

  @override
  String ipAuthDescription(String email) {
    return 'Kami mengirimkan tautan ke email Anda untuk mengotorisasi login ini. Silakan buka kotak masuk Anda di $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Koneksi terputus';

  @override
  String get ipAuthConnectionLostDescription =>
      'Kami kehilangan koneksi saat menunggu otorisasi. Coba lagi.';

  @override
  String get ipAuthLinkExpired => 'Tautan masuk kedaluwarsa';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Tautan otorisasi ini telah kedaluwarsa. Silakan masuk lagi.';

  @override
  String get ipAuthResendEmail => 'Kirim ulang email';

  @override
  String get ipAuthResent => 'Dikirim ulang';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}d';
  }

  @override
  String get back => 'Kembali';

  @override
  String get next => 'Berikutnya';

  @override
  String get create => 'Buat';

  @override
  String get mfaTitle => 'Autentikasi dua faktor';

  @override
  String get mfaChooseMethod => 'Pilih metode verifikasi';

  @override
  String get mfaMethodTotp => 'Aplikasi Authenticator';

  @override
  String get mfaMethodWebauthn => 'Kunci keamanan / passkey';

  @override
  String get mfaTotpDescription =>
      'Masukkan kode 6 digit dari aplikasi autentikator Anda atau salah satu kode cadangan Anda.';

  @override
  String get mfaCodeLabel => 'Kode';

  @override
  String get mfaTryAnotherMethod => 'Coba metode lain';

  @override
  String get mfaPasskeyUnavailable =>
      'Passkey dari instance ini tidak berfungsi di aplikasi ini, dan akunmu tidak punya metode verifikasi lain. Masuklah melalui web.';

  @override
  String get mfaUseSecurityKey => 'Coba kunci keamanan/passkey saja';

  @override
  String get mfaUseBackupCode => 'Gunakan kode cadangan';

  @override
  String get mfaUseAuthenticatorCode =>
      'Gunakan kode dari aplikasi autentikator';

  @override
  String get accountSelectorTitle => 'Pilih akun';

  @override
  String get accountSelectorDescription =>
      'Pilih akun untuk melanjutkan, atau tambahkan akun lain.';

  @override
  String get accountAdd => 'Tambah akun';

  @override
  String get accountRemoveDescription =>
      'Ini akan menghapus sesi tersimpan untuk akun ini.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Keluar dari $identifier?';
  }

  @override
  String get accountExpired => 'Kedaluwarsa';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Sesi Anda untuk $name telah kedaluwarsa. Silakan masuk lagi.';
  }

  @override
  String get accountManageTitle => 'Kelola akun';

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
  String get accountSwitchFailed => 'Tidak dapat beralih akun. Coba lagi.';

  @override
  String get profileTabMenuSwitchAccounts => 'Ganti akun';

  @override
  String get statusChangeSheetTitle => 'Atur status';

  @override
  String get statusOnlineStatusSection => 'Status online';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusIdle => 'Tidak aktif';

  @override
  String get statusDnd => 'Jangan ganggu';

  @override
  String get statusInvisible => 'Tidak terlihat';

  @override
  String get statusOffline => 'Offline';

  @override
  String get statusUntilIChangeIt => 'Sampai saya mengubahnya';

  @override
  String get statusDontClear => 'Jangan hapus';

  @override
  String get statusFor10Seconds => 'Selama 10 detik';

  @override
  String get statusClearAfter10Seconds => '10 detik';

  @override
  String get statusClearAfter15Minutes => '15 menit';

  @override
  String get statusClearAfter30Minutes => '30 menit';

  @override
  String get statusClearAfter1Hour => '1 jam';

  @override
  String get statusClearAfter3Hours => '3 jam';

  @override
  String get statusClearAfter4Hours => '4 jam';

  @override
  String get statusClearAfter8Hours => '8 jam';

  @override
  String get statusClearAfter24Hours => '24 jam';

  @override
  String get statusClearAfter3Days => '3 hari';

  @override
  String get statusDndDescription =>
      'Kamu tidak akan menerima notifikasi di desktop';

  @override
  String get statusInvisibleDescription => 'Kamu akan terlihat offline';

  @override
  String get customStatusSetTitle => 'Atur status kustom';

  @override
  String get customStatusCurrentHint => 'Status kustom';

  @override
  String get customStatusClear => 'Hapus status kustom';

  @override
  String get customStatusPlaceholder => 'Ada apa?';

  @override
  String get customStatusChooseEmoji => 'Pilih emoji';

  @override
  String get customStatusClearAfter => 'Hapus setelah';

  @override
  String get customStatusSave => 'Simpan';

  @override
  String get accountActive => 'Akun aktif';

  @override
  String get signOut => 'Keluar';

  @override
  String get suspendedTemporaryTitle => 'Akun Ditangguhkan';

  @override
  String get suspendedBannedTitle => 'Akun diblokir';

  @override
  String get suspendedClosedTitle => 'Akun ditutup';

  @override
  String get suspendedWhatHappened => 'Apa yang terjadi';

  @override
  String get suspendedWhy => 'Alasan';

  @override
  String get suspendedHowWeDecided => 'Cara kami memutuskan';

  @override
  String get suspendedHowToAppeal => 'Cara mengajukan banding';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Catatan dari tim kami: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID keputusan: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Aturan: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Jika menurutmu keputusan ini keliru, kirim email ke $email dan sertakan nama penggunamu.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Jika menurutmu keputusan ini keliru, kirim email ke $email paling lambat $deadline. Sertakan ID keputusan dan nama penggunamu. Banding tidak dipungut biaya, dan setiap banding ditinjau oleh seorang manusia.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Jika menurutmu keputusan ini keliru, kirim email ke $email paling lambat $deadline. Jika bisa, kirim dari alamat email yang terdaftar di akunmu, dan sertakan ID keputusan. Banding tidak dipungut biaya, dan setiap banding ditinjau oleh seorang manusia.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Untuk meminta kami menghapus akun dan datamu, kirim email ke $email dari alamat yang terdaftar di akunmu.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Untuk meminta kami menghapus akun dan datamu, kirim email ke $email dan sertakan nama penggunamu.';
  }

  @override
  String get suspendedBackToLogin => 'Kembali ke Login';

  @override
  String get forgotPasswordTitle => 'Lupa kata sandimu?';

  @override
  String get forgotPasswordDescription =>
      'Masukkan alamat emailmu dan kami akan mengirimkan tautan untuk mengatur ulang kata sandimu.';

  @override
  String get forgotPasswordSubmit => 'Kirim tautan reset';

  @override
  String get forgotPasswordSentTitle => 'Cek emailmu';

  @override
  String get forgotPasswordSentDescription =>
      'Kami telah mengirimkan instruksi pengaturan ulang kata sandi ke alamat email Anda. Silakan periksa kotak masuk Anda dan ikuti tautan untuk mengatur ulang kata sandi Anda.';

  @override
  String get forgotPasswordBackToLogin => 'Kembali ke login';

  @override
  String get resetPasswordTitle => 'Atur kata sandi baru';

  @override
  String get resetPasswordDescription =>
      'Masukkan kata sandi baru Anda di bawah ini untuk menyelesaikan proses pengaturan ulang.';

  @override
  String get resetPasswordNewPassword => 'Kata sandi baru';

  @override
  String get resetPasswordConfirm => 'Konfirmasi kata sandi baru';

  @override
  String get resetPasswordSubmit => 'Setel ulang kata sandi';

  @override
  String get resetPasswordMismatch => 'Kata sandi tidak cocok.';

  @override
  String get recoverAccountTitle => 'Pulihkan akun Anda';

  @override
  String get recoverAccountDescription =>
      'Masukkan nama pengguna dan kunci pemulihan Anda dari kit pemulihan, lalu pilih kata sandi baru.';

  @override
  String get recoverAccountNoKit =>
      'Tidak punya kit pemulihan? Minta tautan pengaturan ulang kata sandi dari admin instance ini.';

  @override
  String get recoveryKitTitle => 'Kit pemulihan Anda';

  @override
  String get recoveryKitCreatedDescription =>
      'Jika Anda lupa kata sandi, kit ini adalah satu-satunya cara untuk kembali ke akun Anda. Simpan di tempat yang aman, seperti pengelola kata sandi atau salinan cetak.';

  @override
  String get recoveryKitReplacedDescription =>
      'Kit pemulihan lama Anda tidak berfungsi lagi. Simpan kit baru ini di tempat yang aman.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Kata sandi Anda telah direset. Kit pemulihan lama Anda tidak lagi berfungsi. Simpan kit baru ini di tempat yang aman.';

  @override
  String get recoveryKitWarning =>
      'Siapa pun yang memiliki kunci ini dapat mengatur ulang sandi Anda. Jangan pernah membagikannya.';

  @override
  String get recoveryKitKeyLabel => 'Kunci pemulihan';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Kit pemulihan $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Simpan halaman ini di tempat yang aman. Jika Anda lupa kata sandi, Anda dapat menggunakannya untuk kembali ke akun Anda. Siapa pun yang memiliki kunci pemulihan ini dapat mengatur ulang kata sandi Anda, jadi jangan pernah membagikannya.';

  @override
  String get recoveryKitInstanceLabel => 'Instance';

  @override
  String get recoveryKitCreatedAtLabel => 'Dibuat';

  @override
  String get recoveryKitQrCaption =>
      'Pindai untuk membuka halaman pemulihan dengan detail Anda terisi.';

  @override
  String get recoveryKitStepsTitle => 'Cara memulihkan akun Anda';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Buka $recoverUrl atau pindai kode QR.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Masukkan nama pengguna Anda dan kunci pemulihan ini.';

  @override
  String get recoveryKitStepPassword =>
      'Pilih kata sandi baru. Anda akan mendapatkan kit pemulihan baru dan yang ini tidak akan berfungsi lagi.';

  @override
  String get recoveryKitBackupCodesTitle => 'Kode cadangan dua faktor';

  @override
  String get recoveryKitBackupCodesNote =>
      'Setiap kode berfungsi sekali sebagai pengganti aplikasi autentikator Anda.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Tidak dapat memuat kode cadangan Anda.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Sertakan kode cadangan autentikasi dua faktor saya di gambar yang disimpan';

  @override
  String get recoveryKitCopy => 'Salin';

  @override
  String get recoveryKitCopied => 'Kunci pemulihan disalin';

  @override
  String get recoveryKitSaveImage => 'Simpan gambar';

  @override
  String get recoveryKitSaved => 'Kit pemulihan disimpan';

  @override
  String get recoveryKitSavedToPhotos => 'Kit pemulihan disimpan ke Foto';

  @override
  String get recoveryKitSaveFailed =>
      'Tidak dapat menyimpan kit pemulihan. Coba lagi atau salin kuncinya saja.';

  @override
  String get recoveryKitAcknowledge =>
      'Saya telah menyimpan kit pemulihan saya di tempat yang aman';

  @override
  String get recoveryKitCreateFailed =>
      'Tidak dapat membuat kit pemulihan Anda. Anda dapat membuatnya nanti di pengaturan akun Anda.';

  @override
  String get recoveryKitSectionTitle => 'Kit pemulihan';

  @override
  String get recoveryKitSectionDescription =>
      'Memungkinkan Anda mengatur ulang sandi jika lupa.';

  @override
  String get recoveryKitNone => 'Anda belum memiliki kit pemulihan';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Dibuat $time';
  }

  @override
  String get recoveryKitCreate => 'Buat kit pemulihan';

  @override
  String get recoveryKitCreateNew => 'Buat kit baru';

  @override
  String get recoveryKitReplaceTitle => 'Buat kit pemulihan baru?';

  @override
  String get recoveryKitReplaceDescription =>
      'Kit Anda saat ini berhenti berfungsi segera setelah kit baru dibuat.';

  @override
  String get recoveryKitReminderTitle => 'Simpan kit pemulihan';

  @override
  String get recoveryKitReminderBody =>
      'Akun Anda tidak memiliki alamat email. Jika Anda lupa kata sandi, kit pemulihan adalah satu-satunya cara untuk masuk kembali. Hanya perlu semenit.';

  @override
  String get registerUsernameSignInHint =>
      'Anda masuk dengan nama pengguna ini. Pilih salah satu yang akan Anda ingat.';

  @override
  String get registerUsernameTaken => 'Nama pengguna ini sudah digunakan';

  @override
  String get registerUsernameAvailable => 'Nama pengguna ini tersedia';

  @override
  String get claimAccountUsernameDescription =>
      'Klaim akun Anda dengan memilih nama pengguna dan kata sandi. Anda masuk menggunakan keduanya, jadi pilihlah yang akan Anda ingat.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Akun Anda belum diklaim. Tanpa nama pengguna dan kata sandi, Anda tidak akan dapat masuk dari perangkat lain dan Anda bisa kehilangan akses ke akun Anda. Klaim akun Anda sekarang untuk mengamankannya.';

  @override
  String get registerTitle => 'Buat akun';

  @override
  String get registerDisplayName => 'Nama tampilan (opsional)';

  @override
  String get registerDisplayNameHint => 'Siapa nama panggilanmu?';

  @override
  String get registerUsername => 'Nama pengguna (opsional)';

  @override
  String get registerUsernameHint => 'Biarkan kosong untuk nama pengguna acak';

  @override
  String get registerUsernameTagHint =>
      'Tag 4 digit akan ditambahkan secara otomatis untuk memastikan keunikan';

  @override
  String get registerDateOfBirth => 'Tanggal lahir';

  @override
  String get registerDateOfBirthDone => 'Selesai';

  @override
  String get registerDateOfBirthNotSet => 'Belum diatur';

  @override
  String get registerMonth => 'Bulan';

  @override
  String get registerDay => 'Hari';

  @override
  String get registerYear => 'Tahun';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Saya menyetujui <terms>Ketentuan layanan</terms> dan <privacy>Kebijakan privasi</privacy>',
      'terms': 'Saya menyetujui <terms>Ketentuan layanan</terms>',
      'other': 'Saya menyetujui <privacy>Kebijakan privasi</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Saya setuju bahwa instance ini tidak menoleransi konten yang tidak pantas atau pengguna yang kasar, dan bahwa administratornya dapat menghapus konten dan akun yang melanggar aturan ini.';

  @override
  String get registerConfirmPassword => 'Konfirmasi kata sandi';

  @override
  String get registerSubmit => 'Buat akun';

  @override
  String get registerHaveAccount => 'Sudah punya akun? ';

  @override
  String get registerPendingApproval =>
      'Permintaan akunmu menunggu persetujuan. Kamu dapat masuk setelah admin menyetujuinya.';

  @override
  String get registerClosed =>
      'Pendaftaran saat ini ditutup. Gunakan tautan pendaftaran dari admin untuk membuat akun.';

  @override
  String get passkeyNoCredentials =>
      'Tidak ada passkey yang ditemukan untuk aplikasi ini. Masuk dengan email dan sandi saja.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Perangkat ini tidak memiliki passkey untuk akun ini. Gunakan perangkat atau pengelola kata sandi tempat Anda menyimpannya.';

  @override
  String get passkeyDeviceNotSupported =>
      'Passkey tidak didukung di perangkat ini.';

  @override
  String get passkeyDomainNotAssociated =>
      'Passkey belum dikonfigurasi untuk aplikasi ini. Masuk dengan email dan sandi saja.';

  @override
  String get passkeyTimeout =>
      'Autentikasi kunci sandi telah habis waktunya. Silakan coba lagi.';

  @override
  String get passkeyFailed => 'Autentikasi kunci sandi gagal. Coba lagi.';

  @override
  String get errorUnableToCreateAccount =>
      'Tidak dapat membuat akun. Silakan coba lagi.';

  @override
  String get errorUnableToSignIn => 'Tidak dapat masuk saat ini. Coba lagi.';

  @override
  String get errorServiceUnavailable =>
      'Instance ini sementara tidak tersedia. Coba lagi sebentar lagi.';

  @override
  String get errorInvalidEmailOrPassword => 'Email atau kata sandi salah.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Nama pengguna atau kata sandi tidak valid.';

  @override
  String get errorUnableToSendResetLink =>
      'Tidak dapat mengirim tautan pengaturan ulang. Silakan coba lagi.';

  @override
  String get errorUnableToResetPassword =>
      'Tidak dapat mengatur ulang kata sandi. Silakan coba lagi.';

  @override
  String get embedInviteJoin => 'Gabung komunitas';

  @override
  String get embedInviteGoTo => 'Buka komunitas';

  @override
  String embedInviteOnline(String count) {
    return '$count Online';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    return '$formattedCount Anggota';
  }

  @override
  String get embedInviteUnknownTitle => 'Undangan tidak dikenal';

  @override
  String get embedInviteUnknownSubtitle => 'Coba minta undangan baru.';

  @override
  String get embedInviteHiddenTitle => 'Invite hidden';

  @override
  String get embedInviteHiddenSubtitle => 'Streamer mode hides invites.';

  @override
  String get inviteLinkHidden => 'Invite link hidden';

  @override
  String get embedInviteUnavailable => 'Undangan tidak tersedia';

  @override
  String get embedInviteJoinGroup => 'Gabung grup';

  @override
  String get embedInviteAlreadyJoined => 'Sudah bergabung';

  @override
  String get embedInviteDisabled => 'Undangan dinonaktifkan';

  @override
  String get embedInvitePaused => 'Undangan dijeda untuk komunitas ini.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName mendeteksi potensi serangan, jadi pengguna baru tidak bisa bergabung sekarang.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Komunitas ini telah menjeda undangan. Kamu bisa coba lagi nanti.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName mendeteksi potensi serangan di komunitas ini. Undangan dijeda, jadi pengguna baru tidak dapat bergabung sekarang.';
  }

  @override
  String get inviteAcceptTitle => 'Kamu diundang untuk bergabung';

  @override
  String get inviteAcceptJoinButton => 'Gabung komunitas';

  @override
  String get inviteAcceptGoToButton => 'Buka komunitas';

  @override
  String get inviteAcceptInvitesPaused => 'Undangan dijeda';

  @override
  String get inviteAcceptNotFoundTitle => 'Undangan Tidak Valid';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Undangan ini mungkin sudah kedaluwarsa atau tidak valid.';

  @override
  String get invalidDeepLinkTitle => 'Tautan tidak dapat dibuka';

  @override
  String get invalidDeepLinkDescription =>
      'Tautan ini mungkin rusak, hanya tersedia di web, atau Anda mungkin tidak memiliki akses. Periksa tautan dan coba lagi.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Ke beranda';

  @override
  String get inviteAcceptJoinGroupButton => 'Gabung grup';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Anda diundang untuk bergabung dengan DM grup oleh $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'seseorang';

  @override
  String get mentionUnknownChannel => 'saluran-tidak-dikenal';

  @override
  String get channelAccessDeniedTitle => 'Akses saluran ditolak';

  @override
  String get channelAccessDeniedDescription =>
      'Kamu tidak memiliki akses ke saluran tempat pesan ini dikirim.';

  @override
  String get messageJumpLinkNoAccess => 'Tidak ada akses';

  @override
  String get okay => 'Oke';

  @override
  String get embedThemeTitle => 'Tema dibagikan';

  @override
  String get embedThemeWebOnly =>
      'Kamu hanya bisa mengimpor tema di web atau desktop.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionary (seumur hidup $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari $productName',
      one: '$count hari $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minggu $productName',
      one: '$count minggu $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulan $productName',
      one: '$count bulan $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tahun $productName',
      one: '$count tahun $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Dari $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Klik untuk mengklaim hadiahmu!';

  @override
  String get embedGiftAlreadyRedeemed => 'Sudah ditukarkan';

  @override
  String get embedGiftClaimAccountHelp =>
      'Klaim akunmu untuk menukarkan hadiah ini.';

  @override
  String get embedGiftClaim => 'Klaim hadiah';

  @override
  String get embedGiftClaimAccount => 'Klaim akun untuk menukarkan';

  @override
  String get embedGiftUnknownTitle => 'Hadiah tidak dikenal';

  @override
  String get embedGiftUnknownSubtitle =>
      'Kode hadiah ini tidak valid atau sudah diklaim.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Klaim hadiah Anda untuk mengaktifkan langganan $productName Anda!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Hadiah ini sudah diklaim.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Hadiah ini tidak dapat diklaim di aplikasi iOS. Anda dapat mengklaimnya di aplikasi desktop.';

  @override
  String get giftAcceptMaybeLater => 'Mungkin nanti';

  @override
  String get giftRedeemedToast => 'Hadiah berhasil ditukarkan!';

  @override
  String get giftRedeemInvalidTitle => 'Kode hadiah tidak valid';

  @override
  String get giftRedeemInvalidMessage =>
      'Kode ini tidak valid atau sudah digunakan.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Hadiah sudah ditukarkan';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Kode ini sudah ditukarkan.';

  @override
  String get giftRedeemNotFoundTitle => 'Hadiah tidak ditemukan';

  @override
  String get giftRedeemNotFoundMessage => 'Kode ini tidak ada.';

  @override
  String get giftRedeemFailedTitle => 'Gagal menukarkan hadiah';

  @override
  String get giftRedeemFailedMessage =>
      'Tidak dapat menukarkan hadiah ini. Coba lagi.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Tidak dapat menukarkan hadiah ini';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Akun Visionary tidak dapat menukarkan hadiah Plutonium. Salin tautannya untuk membagikannya dengan teman saja.';

  @override
  String get giftCopyLink => 'Salin tautan hadiah';

  @override
  String get privacySettings => 'Pengaturan privasi';

  @override
  String get privacyDirectMessages => 'Pesan langsung';

  @override
  String get privacyDirectMessagesDescription =>
      'Izinkan pesan langsung dari anggota lain di komunitas ini';

  @override
  String get privacyBotDirectMessages => 'Pesan langsung bot';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Izinkan bot dari komunitas ini mengirimkan pesan langsung kepada Anda';

  @override
  String get privacyMutualDmsDisabled =>
      'Admin komunitas telah menonaktifkan penerimaan pesan langsung hanya dari anggota bersama di komunitas ini.';

  @override
  String get communityDebug => 'Debug komunitas';

  @override
  String get copiedToClipboard => 'Disalin ke papan klip';

  @override
  String get notificationSettings => 'Pengaturan notifikasi';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Bisukan $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Meredam komunitas akan mencegah indikator belum dibaca dan notifikasi muncul kecuali Anda disebutkan';

  @override
  String get notificationCommunitySettings => 'Pengaturan notifikasi komunitas';

  @override
  String get notificationAllMessages => 'Semua pesan';

  @override
  String get notificationOnlyMentions => 'Hanya sebutan';

  @override
  String get notificationNothing => 'Tidak ada';

  @override
  String get notificationSuppressEveryone => 'Sembunyikan @everyone dan @here';

  @override
  String get notificationSuppressRoles => 'Sembunyikan Semua @penyebutan peran';

  @override
  String get notificationMobilePush => 'Notifikasi push seluler';

  @override
  String get notificationOverrides => 'Penggantian notifikasi';

  @override
  String get notificationSelectChannel => 'Pilih saluran atau kategori';

  @override
  String get notificationOnlyAtMentions => 'Hanya @sebutan';

  @override
  String get notificationMuteChannel => 'Bisukan saluran';

  @override
  String get notificationUnmuteChannel => 'Bunyikan saluran';

  @override
  String get notificationUseCategoryDefault => 'Gunakan default kategori';

  @override
  String get notificationUseCommunityDefault => 'Gunakan Default Komunitas';

  @override
  String get notificationNoCategory => 'Tanpa kategori';

  @override
  String get dmMarkAsRead => 'Tandai sudah dibaca';

  @override
  String get dmMuteConversation => 'Bisukan DM';

  @override
  String get dmUnmuteConversation => 'Bunyikan DM';

  @override
  String get dmPinDm => 'Sematkan DM';

  @override
  String get dmUnpinDm => 'Lepas sematan DM';

  @override
  String get dmAlwaysShowInSidebar => 'Selalu Tampilkan di Bilah Samping';

  @override
  String get dmRemoveFromAlwaysShown => 'Hapus dari Selalu Ditampilkan';

  @override
  String get dmCloseDm => 'Tutup DM';

  @override
  String get dmCloseDmConfirmTitle => 'Tutup DM';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Yakin Anda ingin menutup DM Anda dengan $username? Anda selalu dapat membukanya kembali nanti.';
  }

  @override
  String get dmDeleteMyMessagesTitle => 'Hapus pesanmu di percakapan ini?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Ini akan menghapus secara permanen semua pesan yang pernah kamu kirim di percakapan ini. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get dmCopyChannelId => 'Salin ID saluran';

  @override
  String get dmChannelIdCopied => 'ID saluran disalin';

  @override
  String get dmCopyUserId => 'Salin ID pengguna';

  @override
  String get dmUserIdCopied => 'ID pengguna disalin';

  @override
  String get dmViewProfile => 'Lihat profil';

  @override
  String get dmVoiceCall => 'Mulai panggilan suara';

  @override
  String get incomingVoiceCallTitle => 'Panggilan suara masuk';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Terima';

  @override
  String get incomingVoiceCallDecline => 'Tolak';

  @override
  String get incomingVoiceCallLabel => 'Panggilan masuk';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Abaikan';

  @override
  String get directVoiceCallNotEligible =>
      'Panggilan ini tidak dapat dimulai sekarang. Coba lagi sebentar lagi.';

  @override
  String get voiceJoinCallFailed =>
      'Tidak dapat terhubung ke panggilan ini. Periksa koneksi Anda dan coba lagi.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Tidak dapat bergabung ke panggilan ini. Periksa koneksi Anda dan coba lagi.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Tidak dapat memperbarui panggilan ini di server. Periksa koneksi Anda dan coba lagi.';

  @override
  String get dmAddNote => 'Tambah catatan';

  @override
  String get dmEditGroup => 'Edit grup';

  @override
  String get dmInviteToCommunity => 'Undang ke komunitas';

  @override
  String get dmBlock => 'Blokir';

  @override
  String get dmLeaveGroup => 'Keluar dari grup';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Undangan untuk $communityName telah terkirim';
  }

  @override
  String get dmInviteSendFailed => 'Tidak dapat mengirim undangan. Coba lagi.';

  @override
  String dmGroupMemberCount(int count) {
    return '$count Anggota';
  }

  @override
  String get dmMuteFor15Min => 'Selama 15 menit';

  @override
  String get dmMuteFor30Min => 'Selama 30 menit';

  @override
  String get dmMuteFor1Hour => 'Selama 1 jam';

  @override
  String get dmMuteFor3Hours => 'Selama 3 jam';

  @override
  String get dmMuteFor4Hours => 'Selama 4 jam';

  @override
  String get dmMuteFor8Hours => 'Selama 8 jam';

  @override
  String get dmMuteFor24Hours => 'Selama 24 jam';

  @override
  String get dmMuteFor3Days => 'Selama 3 hari';

  @override
  String get dmMuteForever => 'Sampai saya mengaktifkannya lagi';

  @override
  String get dmPinGroupDm => 'Sematkan DM grup';

  @override
  String get dmUnpinGroupDm => 'Lepas sematan DM grup';

  @override
  String get dmUnnamedGroup => 'Grup tanpa nama';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Grup $resolvedName';
  }

  @override
  String get dmFavoriteDm => 'Tambahkan DM ke favorit';

  @override
  String get dmUnfavoriteDm => 'Hapus DM dari favorit';

  @override
  String get dmFavoriteGroupDm => 'Tambahkan DM grup ke favorit';

  @override
  String get dmUnfavoriteGroupDm => 'Hapus DM grup dari favorit';

  @override
  String get dmChangeFriendNickname => 'Ubah nama panggilan teman';

  @override
  String get dmRemoveFriend => 'Hapus teman';

  @override
  String get dmAddFriend => 'Tambah teman';

  @override
  String get dmAcceptFriendRequest => 'Terima permintaan pertemanan';

  @override
  String get dmIgnoreFriendRequest => 'Abaikan permintaan pertemanan';

  @override
  String get dmFriendRequestSent => 'Permintaan pertemanan terkirim';

  @override
  String get dmUnblock => 'Buka blokir';

  @override
  String get dmDebugUser => 'Debug pengguna';

  @override
  String get dmDebugChannel => 'Saluran debug';

  @override
  String get dmDebugCategory => 'Debug Kategori';

  @override
  String get dmPinned => 'DM tersemat';

  @override
  String get dmUnpinned => 'Sematan DM dilepas';

  @override
  String get dmMuted => 'DM dibisukan';

  @override
  String get dmUnmuted => 'Pesan DM dibuka';

  @override
  String get dmRemoveFriendConfirmTitle => 'Hapus teman';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Apakah Anda yakin ingin menghapus $username dari daftar teman?';
  }

  @override
  String get dmBlockConfirmTitle => 'Blokir pengguna';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Yakin Anda ingin memblokir $username? Mereka tidak akan dapat mengirim pesan atau permintaan pertemanan kepada Anda.';
  }

  @override
  String get dmFriendRequestSentToast => 'Permintaan pertemanan terkirim';

  @override
  String get dmAddFriends => 'Tambah teman';

  @override
  String get addFriendSheetTitle => 'Tambah teman';

  @override
  String get addFriendUsernameLabel => 'Nama pengguna teman';

  @override
  String get addFriendSendRequest => 'Kirim permintaan';

  @override
  String get addFriendNoUserFound =>
      'Tidak ada pengguna yang ditemukan dengan nama pengguna tersebut.';

  @override
  String get addFriendInvalidUsername =>
      'Masukkan nama pengguna yang valid (NamaPengguna#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Permintaan pertemanan terkirim';

  @override
  String get addFriendClaimTitle => 'Klaim akunmu';

  @override
  String get addFriendClaimDescription =>
      'Klaim akunmu untuk mengirim permintaan pertemanan.';

  @override
  String get addFriendVerifyTitle => 'Verifikasi emailmu';

  @override
  String get addFriendVerifyDescription =>
      'Kamu perlu memverifikasi alamat emailmu sebelum bisa mengirim permintaan pertemanan.';

  @override
  String get addFriendVerifyEmail => 'Verifikasi email';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Permintaan pertemanan masuk ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Permintaan pertemanan keluar ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Permintaan pertemanan masuk';

  @override
  String get addFriendOutgoingStatus => 'Permintaan pertemanan terkirim';

  @override
  String get addFriendViewProfile => 'Lihat profil';

  @override
  String get addFriendAccept => 'Terima';

  @override
  String get addFriendIgnore => 'Abaikan';

  @override
  String get addFriendAcceptTitle => 'Terima permintaan pertemanan';

  @override
  String get addFriendIgnoreTitle => 'Abaikan permintaan pertemanan';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Terima permintaan pertemanan dari $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Abaikan permintaan pertemanan dari $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Batalkan permintaan';

  @override
  String get addFriendCancelRequestFailed =>
      'Tidak dapat membatalkan permintaan pertemanan. Coba lagi.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Mereka sedang tidak menerima permintaan pertemanan.';

  @override
  String get addFriendUnblockFirst =>
      'Buka blokir mereka terlebih dahulu untuk mengirim permintaan pertemanan.';

  @override
  String get addFriendCannotSendToSelf =>
      'Kamu tidak bisa mengirim permintaan pertemanan ke diri sendiri.';

  @override
  String get addFriendAlreadyFriends =>
      'Kamu sudah berteman dengan pengguna ini.';

  @override
  String get addFriendClaimToSend =>
      'Selesaikan pendaftaran untuk mengirim permintaan pertemanan.';

  @override
  String get addFriendVerifyToSend =>
      'Verifikasi emailmu sebelum mengirim permintaan pertemanan.';

  @override
  String get addFriendFriendsListFull =>
      'Daftar temanmu atau daftar teman mereka sudah penuh. Hapus seseorang lalu coba lagi.';

  @override
  String get addFriendSendFailedTitle =>
      'Tidak dapat mengirim permintaan pertemanan';

  @override
  String get addFriendSendFailedMessage =>
      'Tidak dapat mengirim permintaan pertemanan. Coba lagi.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Sistem';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Temukan emoji impianmu';

  @override
  String get emojiSearchEmpty =>
      'Tidak ada emoji yang cocok dengan pencarian Anda';

  @override
  String get emojiAutocompleteDefaultLabel => 'Emoji default';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Ini adalah emoji default di $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Emoji ini berasal dari komunitas ini. Anda bisa menggunakannya di mana saja.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Ini adalah emoji kustom dari komunitas.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Ini adalah emoji khusus dari komunitas. Minta penulis untuk mengundang Anda agar bisa menggunakan emoji ini.';

  @override
  String get emojiInfoFromHeader => 'Emoji ini berasal dari';

  @override
  String get emojiInfoDiscoverableCommunity => 'Terdaftar di Jelajahi';

  @override
  String get emojiInfoPrivateCommunity => 'Komunitas pribadi';

  @override
  String get emojiInfoVerifiedCommunity => 'Komunitas terverifikasi';

  @override
  String get emojiInfoAddToFavorites => 'Tambahkan ke favorit';

  @override
  String get emojiInfoRemoveFromFavorites => 'Hapus dari favorit';

  @override
  String get emojiFrequentlyUsed => 'Sering digunakan';

  @override
  String get emojiTabGifs => 'GIF';

  @override
  String get emojiTabMedia => 'Media';

  @override
  String get emojiTabStickers => 'Stiker';

  @override
  String get emojiTabEmojis => 'Emoji';

  @override
  String get gifPickerSearch => 'Cari GIF';

  @override
  String get gifPickerSearchKlipy => 'Cari Klipy';

  @override
  String get gifPickerSearchTenor => 'Cari di Tenor';

  @override
  String get gifPickerFavorites => 'Favorit';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Belum ada GIF favorit';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Beri bintang pada GIF untuk melihatnya di sini.';

  @override
  String get gifPickerTrending => 'GIF populer';

  @override
  String get gifPickerNoResultsTitle => 'Tidak ada hasil pencarian';

  @override
  String get gifPickerNoResultsDescription => 'Coba istilah pencarian lain';

  @override
  String get gifPickerLoadFailedTitle => 'Gagal memuat GIF';

  @override
  String get gifPickerLoadFailedBody => 'Periksa koneksimu dan coba lagi.';

  @override
  String get emojiCategoryPeople => 'Orang';

  @override
  String get emojiCategoryNature => 'Alam';

  @override
  String get emojiCategoryFood => 'Makanan & minuman';

  @override
  String get emojiCategoryActivity => 'Aktivitas';

  @override
  String get emojiCategoryTravel => 'Perjalanan & tempat';

  @override
  String get emojiCategoryObjects => 'Objek';

  @override
  String get emojiCategorySymbols => 'Simbol';

  @override
  String get emojiCategoryFlags => 'Bendera';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Buka $emojiCount dari $communityCount dengan Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Jangan tampilkan ini lagi';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emoji kustom',
      one: '$count emoji kustom',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komunitas',
      one: '$count komunitas',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Cari stiker yang pas';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Tidak ada stiker';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Gabung ke komunitas yang punya stiker untuk menggunakannya di sini.';

  @override
  String get stickerPickerEmptyHereTitle => 'Tidak ada stiker';

  @override
  String get stickerPickerEmptyHereBody =>
      'Tidak ada stiker yang tersedia di percakapan ini.';

  @override
  String get stickerPickerNoResultsTitle => 'Tidak ada stiker yang ditemukan';

  @override
  String get stickerPickerNoResultsBody => 'Coba kata pencarian lain.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Buka $stickerCount dari $communityCount dengan Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stiker',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Peringatan tautan eksternal';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Kamu akan meninggalkan $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Tautan eksternal bisa berbahaya. Harap berhati-hati.';

  @override
  String get externalLinkWarningDestinationUrl => 'URL tujuan:';

  @override
  String get externalLinksSectionTitle => 'Tautan Eksternal';

  @override
  String get externalLinksSectionDescription =>
      'Atur cara peringatan tautan eksternal ditangani.';

  @override
  String get externalLinkWarningTrustPrefix => 'Selalu percaya ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — lewati peringatan ini lain kali';

  @override
  String get externalLinkVisitSite => 'Kunjungi situs';

  @override
  String get externalLinkTrustAllLabel => 'Percayai semua tautan eksternal';

  @override
  String get externalLinkStripTrackingLabel =>
      'Hapus parameter pelacakan dari URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'Hapus parameter pelacakan (seperti utm_source, fbclid, gclid) secara otomatis dari URL di pesan yang kamu kirim. Membersihkan tautan sebelum sampai ke orang lain.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Percayai semua tautan eksternal?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Ini akan memercayai semua tautan eksternal dan melewati peringatan untuk setiap domain. Domain tepercayamu yang sudah ada akan diganti. Ini kurang aman.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Percayai semua';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Berhenti memercayai semua tautan?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Peringatan tautan eksternal akan ditampilkan lagi. Kamu perlu menambahkan domain tepercaya satu per satu.';

  @override
  String get externalLinkStopTrustingAllAction => 'Nonaktifkan percaya semua';

  @override
  String get externalLinkTrustedAllDescription =>
      'Semua tautan eksternal tepercaya. Peringatan tidak akan ditampilkan.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Anda memiliki $count domain tepercaya. Tambahkan lebih banyak dengan mencentang kotak saat mengunjungi tautan eksternal.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Saat diaktifkan, tidak ada peringatan tautan eksternal yang akan ditampilkan. Ini kurang aman.';

  @override
  String get imageFileTooLarge =>
      'File gambar terlalu besar. Pilih file yang ukurannya kurang dari 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Avatar animasi memerlukan Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Banner animasi memerlukan Plutonium';

  @override
  String get animatedAvifNotSupported => 'AVIF Animasi Tidak Didukung';

  @override
  String get animatedAvifNotSupportedBody =>
      'Memotong dan memutar file AVIF animasi belum didukung. Jika Anda melanjutkan, file akan diunggah dalam bentuk aslinya.';

  @override
  String get uploadAsIs => 'Unggah Apa Adanya';

  @override
  String get croppingAnimatedNotSupported =>
      'Memotong gambar animasi belum didukung. Unggahan asli akan digunakan.';

  @override
  String get cropAvatar => 'Pangkas avatar';

  @override
  String get cropBanner => 'Pangkas banner';

  @override
  String get skip => 'Lewati';

  @override
  String get crop => 'Pangkas';

  @override
  String get cropTouchHint =>
      'Cubitz untuk memperbesar, seret untuk memposisikan ulang';

  @override
  String get cropMouseHint =>
      'Seret sudut untuk mengubah ukuran, seret bagian dalam untuk memindahkan';

  @override
  String get changeYourFluxerTag => 'Ubah nama penggunamu';

  @override
  String get fluxerTagDescriptionBase =>
      'Nama pengguna hanya bisa berisi huruf (a-z, A-Z), angka (0-9), dan garis bawah. Nama pengguna tidak peka huruf besar/kecil.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Nama pengguna hanya boleh berisi huruf (a-z, A-Z), angka (0-9), dan garis bawah. Nama pengguna tidak peka huruf besar/kecil. Anda dapat memilih tag 4 digit yang tersedia dari #0000 hingga #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Nama pengguna hanya boleh berisi huruf (a-z, A-Z), angka (0-9), dan garis bawah. Nama pengguna tidak peka huruf besar/kecil. Anda dapat memilih tag 4 digit yang tersedia dari #0001 hingga #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Antara $min dan $max karakter';
  }

  @override
  String get validationAllowedChars =>
      'Hanya huruf (a-z, A-Z), angka (0-9), dan garis bawah (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Nama pengguna sudah dipakai';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Nama pengguna $username#$discriminator sudah digunakan. Melanjutkan akan mengganti diskriminator Anda secara otomatis.';
  }

  @override
  String get customTagIsTemporary => 'Tag Kustom Bersifat Sementara';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Tag 4 digit kustom Anda hanya tersedia selama langganan Plutonium Anda aktif. Saat langganan Anda berakhir pada $date, tag Anda akan kembali ke nomor yang ditetapkan secara acak setelah masa tenggang 3 hari.';
  }

  @override
  String get customTagTemporaryBody =>
      'Tag 4 digit kustom Anda hanya tersedia selama langganan Plutonium Anda aktif. Saat langganan Anda berakhir, tag Anda akan kembali ke nomor yang ditetapkan secara acak setelah masa tenggang 3 hari.';

  @override
  String get iUnderstandContinue => 'Saya Mengerti, Lanjutkan';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Jika Anda menyimpan nama pengguna ini, tag 4 digit kustom Anda akan kembali menjadi nomor acak saat langganan Plutonium Anda berakhir. Jika langganan Anda gagal diperpanjang, Anda akan memiliki masa tenggang 3 hari sebelum tag berubah.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Tag 4 digit kustom Anda (#$discriminator) aktif selama langganan Plutonium Anda aktif. Jika langganan Anda berakhir atau gagal diperpanjang setelah masa tenggang 3 hari, tag Anda akan kembali menjadi nomor acak.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Sesuaikan tag 4 digit Anda atau simpan saat mengganti nama pengguna Anda';

  @override
  String get fluxerTagUpdated => 'Nama pengguna diperbarui';

  @override
  String get fluxerTagUpdateFailed =>
      'Gagal memperbarui nama pengguna. Coba lagi.';

  @override
  String get continueAction => 'Lanjutkan';

  @override
  String get profileCustomizationTitle => 'Kustomisasi profil';

  @override
  String get profileCustomizationDescription =>
      'Edit tampilan profilmu dan lihat pratinjau langsung';

  @override
  String get usernameLabel => 'Nama pengguna';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Klaim akunmu untuk mengubah nama penggunamu';

  @override
  String get changeFluxerTag => 'Ubah nama pengguna';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Sesuaikan tag 4 digit Anda (#$discriminator) sesuka hati dengan Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Ubah nama pengguna dan tag 4 digit Anda';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Tag kustom Anda (#$discriminator) terikat pada langganan Plutonium Anda dan akan kembali menjadi tag acak jika kedaluwarsa.';
  }

  @override
  String get displayNameLabel => 'Nama tampilan';

  @override
  String get pronounsLabel => 'Kata ganti';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Ganti avatar';

  @override
  String get removeAvatar => 'Hapus avatar';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Maks 10MB. Rekomendasi: 512×512px';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get changeBanner => 'Ganti banner';

  @override
  String get removeBanner => 'Hapus banner';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Maks 10MB. Minimum: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Warna aksen';

  @override
  String get accentColorDescription =>
      'Menyesuaikan warna bingkai dan banner di profilmu';

  @override
  String get aboutMeLabel => 'Tentang saya';

  @override
  String get aboutMeHelperText =>
      'Kamu bisa pakai tautan, emoji, dan Markdown.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Lencana';

  @override
  String get profileBadgesSettingsDescription =>
      'Pilih lencana mana yang dilihat orang lain di profilmu.';

  @override
  String get profileBadgesSettingsEmpty => 'Kamu belum punya lencana.';

  @override
  String get profileBadgesSettingsLoadFailed => 'Lencanamu tidak dapat dimuat.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Tampilkan $badgeLabel di profilmu';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Tampilkan semua lencana';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count lencana lagi, tampilkan semua',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Hanya ditampilkan saat lencana Visionary-mu terlihat dan tidak disamarkan sebagai langganan.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Privasi Lencana Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Atur cara lencana Plutonium Anda ditampilkan kepada orang lain';

  @override
  String get hidePlutoniumBadgeLabel =>
      'Sembunyikan lencana Plutonium sepenuhnya';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Sembunyikan lencana Plutonium Anda sepenuhnya dari pengguna lain';

  @override
  String get hidePlutoniumPurchaseDate =>
      'Sembunyikan tanggal pembelian Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Sembunyikan tanggal pembelian Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Hapus saat Anda pertama kali membeli Plutonium dari lencana Anda';

  @override
  String get maskVisionaryAsSubscription =>
      'Samarkan Visionary sebagai langganan';

  @override
  String get maskVisionaryDescription =>
      'Tampilkan Visionary-mu sebagai langganan biasa saja';

  @override
  String get hideVisionaryIdBadge => 'Sembunyikan badge ID Visionary';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Sembunyikan lencana ID Visioner (nomor #$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Hapus lencana ID Visionary milikmu';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass sejak $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Tampilkan lencana di profil saya';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Sembunyikan kapan kamu mendapatkan $operatorPassName';
  }

  @override
  String get operatorPassHideCount =>
      'Sembunyikan jumlah Operator Pass yang kamu punya';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Maks 10MB. Rekomendasi: 512×512px. Avatar animasi (GIF) memerlukan Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Sesuaikan profil Anda dengan gambar banner statis atau animasi agar profil Anda menonjol.';

  @override
  String get getPlutonium => 'Dapatkan Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium tidak dapat dibeli di versi aplikasi ini.';

  @override
  String get profilePreviewLabel => 'Pratinjau';

  @override
  String get profilePreviewMessage => 'Pesan';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Anggota $productName sejak';
  }

  @override
  String get unclaimedAccountTitle => 'Akun belum diklaim';

  @override
  String get unclaimedAccountDescription =>
      'Akun Anda belum diklaim. Tanpa email dan sandi, Anda bisa kehilangan akses. Klaim akun Anda sekarang untuk mengamankannya.';

  @override
  String get claimAccount => 'Klaim akun';

  @override
  String get profileTypeLabel => 'Jenis profil';

  @override
  String get profileTypeGlobal => 'Profil global';

  @override
  String get profileTypeGuildDescription =>
      'Kamu sedang mengedit profil per-komunitasmu. Profil ini hanya akan terlihat di komunitas ini dan akan menimpa profil globalmu.';

  @override
  String get communityNicknameLabel => 'Nama panggilan komunitas';

  @override
  String get perGuildPremiumUpsellText =>
      'Kustomisasi avatar, banner, warna aksen, dan bio Anda untuk komunitas tertentu memerlukan Plutonium. Nama panggilan dan kata ganti komunitas gratis untuk semua orang.';

  @override
  String get avatarModeInherit => 'Gunakan profil global';

  @override
  String get avatarModeCustom => 'Gunakan gambar khusus';

  @override
  String get avatarModeUnset => 'Jangan tampilkan';

  @override
  String get profileSavedToast => 'Profil diperbarui';

  @override
  String get sudoTitle => 'Verifikasi Identitas Anda';

  @override
  String get sudoDescription =>
      'Tindakan ini memerlukan verifikasi untuk melanjutkan.';

  @override
  String get sudoAuthenticatorCode => 'Kode autentikator';

  @override
  String get sudoMethodPassword => 'Kata sandi';

  @override
  String get sudoMethodTotp => 'Autentikator';

  @override
  String get sudoVerificationFailed => 'Verifikasi gagal. Coba lagi.';

  @override
  String get sudoWrongPassword => 'Kata sandi salah. Coba lagi.';

  @override
  String get sudoEmailCodeSend => 'Kirim kode ke email saya';

  @override
  String get sudoEmailCodeSent =>
      'Kami telah mengirim kode 6 digit ke alamat emailmu.';

  @override
  String get sudoEmailCodeLabel => 'Kode dari email';

  @override
  String get sudoEmailCodeResend => 'Kirim kode baru';

  @override
  String get sudoSsoReauthHint =>
      'Masuk lagi untuk mengonfirmasi bahwa ini memang kamu.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Masuk lagi';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Masuk dengan $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Kamu masuk ke akun lain. Masuk dengan akun yang kamu gunakan di sini.';

  @override
  String get sudoPasskeyUnavailable =>
      'Passkey dari instance ini tidak berfungsi di aplikasi ini. Gunakan aplikasi autentikator atau kode cadangan, atau konfirmasi melalui web.';

  @override
  String get securityAccountTitle => 'Akun';

  @override
  String get securityAccountDescription =>
      'Kelola email, sandi, dan setelan akun Anda';

  @override
  String get securitySectionTitle => 'Keamanan';

  @override
  String get securitySectionDescription =>
      'Lindungi akun Anda dengan autentikasi dua faktor dan passkey';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Lindungi akun Anda dengan autentikasi dua faktor';

  @override
  String get securityLoginEmailSectionTitle => 'Pengaturan Email';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Kelola alamat email yang Anda gunakan untuk masuk ke $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Alamat email';

  @override
  String get securityLoginNoEmailSet => 'Tidak ada alamat email yang diatur';

  @override
  String get securityLoginChangeEmail => 'Ubah email';

  @override
  String get securityLoginAddEmail => 'Tambah email';

  @override
  String get securityLoginReveal => 'Tampilkan';

  @override
  String get securityLoginHide => 'Sembunyikan';

  @override
  String get securityLoginPasswordSectionTitle => 'Kata sandi';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Ubah sandi Anda untuk menjaga keamanan akun';

  @override
  String get securityLoginCurrentPasswordLabel => 'Kata Sandi Saat Ini';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Terakhir diubah: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'Terakhir diubah: Tidak pernah';

  @override
  String get securityLoginNoPasswordSet => 'Belum ada kata sandi yang diatur';

  @override
  String get securityLoginChangePassword => 'Ubah kata sandi';

  @override
  String get securityLoginSetPassword => 'Atur kata sandi';

  @override
  String get passwordChangeTitle => 'Ubah kata sandi';

  @override
  String get passwordChangeIntroDescription =>
      'Kami akan mengirimkan kode verifikasi ke alamat email Anda untuk mengonfirmasi identitas Anda sebelum mengubah sandi.';

  @override
  String get passwordChangeStart => 'Mulai';

  @override
  String get passwordChangeVerifyTitle => 'Verifikasi emailmu';

  @override
  String get passwordChangeVerifyDescription =>
      'Masukkan kode verifikasi yang dikirim ke alamat email Anda.';

  @override
  String get passwordChangeVerificationCode => 'Kode verifikasi';

  @override
  String get passwordChangeVerify => 'Verifikasi';

  @override
  String get passwordChangeNewPasswordTitle => 'Atur kata sandi baru';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Masukkan kata sandi baru Anda di bawah ini.';

  @override
  String get passwordChangeNewPassword => 'Kata sandi baru';

  @override
  String get passwordChangeConfirmPassword => 'Konfirmasi kata sandi baru';

  @override
  String get passwordChangeSubmit => 'Ubah kata sandi';

  @override
  String get passwordChangeSuccess => 'Kata sandi diubah';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Kata sandi tidak cocok';

  @override
  String get passwordChangeInvalidCode => 'Kode tidak valid atau kedaluwarsa';

  @override
  String get emailChangeTitle => 'Ubah email';

  @override
  String get emailChangeIntroDescription =>
      'Kami akan mengirimkan kode verifikasi untuk memverifikasi identitas Anda sebelum mengubah alamat email Anda.';

  @override
  String get emailChangeStart => 'Mulai';

  @override
  String get emailChangeVerifyOriginalTitle => 'Verifikasi Email Saat Ini';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Masukkan kode verifikasi yang dikirim ke alamat email Anda saat ini.';

  @override
  String get emailChangeNewEmailTitle => 'Masukkan email baru';

  @override
  String get emailChangeNewEmailDescription =>
      'Masukkan alamat email baru yang ingin Anda gunakan.';

  @override
  String get emailChangeNewEmailLabel => 'Email baru';

  @override
  String get emailChangeNewEmailSubmit => 'Kirim kode verifikasi';

  @override
  String get emailChangeVerifyNewTitle => 'Verifikasi Email Baru';

  @override
  String get emailChangeVerifyNewDescription =>
      'Masukkan kode verifikasi yang dikirim ke alamat email baru Anda.';

  @override
  String get emailChangeSuccess => 'Email berhasil diubah';

  @override
  String get emailChangeInvalidCode => 'Kode tidak valid atau kedaluwarsa';

  @override
  String get resend => 'Kirim ulang';

  @override
  String resendCountdown(int seconds) {
    return 'Kirim ulang (${seconds}d)';
  }

  @override
  String get verificationCode => 'Kode verifikasi';

  @override
  String get verify => 'Verifikasi';

  @override
  String get enable => 'Aktifkan';

  @override
  String get disable => 'Nonaktifkan';

  @override
  String get delete => 'Hapus';

  @override
  String get save => 'Simpan';

  @override
  String get securityTfaSectionTitle => 'Autentikasi dua faktor';

  @override
  String get securityTfaSectionDescription =>
      'Tambahkan lapisan keamanan ekstra ke akunmu';

  @override
  String get securityTfaAuthenticatorApp => 'Aplikasi Autentikator';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Autentikasi dua faktor diaktifkan';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Gunakan aplikasi autentikator untuk membuat kode autentikasi dua faktor';

  @override
  String get securityTfaBackupCodes => 'Kode cadangan';

  @override
  String get securityTfaBackupCodesDescription =>
      'Lihat dan kelola kode cadanganmu untuk pemulihan akun';

  @override
  String get securityTfaViewCodes => 'Lihat kode';

  @override
  String get securityPasskeysSectionTitle => 'Passkey';

  @override
  String get securityPasskeysSectionDescription =>
      'Gunakan kunci sandi untuk masuk tanpa sandi dan autentikasi dua faktor';

  @override
  String get securityPasskeysRegistered => 'Passkey terdaftar';

  @override
  String get securityPasskeysNone => 'Tidak ada passkey yang terdaftar';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'passkeys',
      one: 'passkey',
    );
    return '$count $_temp0 terdaftar (maks 10)';
  }

  @override
  String get securityPasskeysAdd => 'Tambahkan passkey';

  @override
  String securityPasskeysAdded(String date) {
    return 'Ditambahkan: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Terakhir digunakan: $date';
  }

  @override
  String get securityPasskeysRename => 'Ganti nama';

  @override
  String get securityPasskeysDeleteTitle => 'Hapus passkey';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Apakah Anda yakin ingin menghapus passkey \"$name\"?';
  }

  @override
  String get securityPasskeyNameTitle => 'Beri nama passkey';

  @override
  String get securityPasskeyNameLabel => 'Nama passkey';

  @override
  String get securityPasskeyNameHint =>
      'misalnya, YubiKey, iPhone, komputer kantor';

  @override
  String get securityClaimTitle => 'Fitur keamanan';

  @override
  String get securityClaimDescription =>
      'Klaim akunmu untuk mengakses fitur keamanan seperti autentikasi dua faktor dan passkey.';

  @override
  String get securityVerifyEmailRequired =>
      'Anda harus memverifikasi alamat email Anda sebelum dapat menyiapkan otentikasi dua faktor atau kunci sandi.';

  @override
  String get totpEnableTitle => 'Siapkan Aplikasi Authenticator';

  @override
  String get totpEnableDescription =>
      'Pindai kode QR dengan aplikasi autentikator Anda untuk menghasilkan kode autentikasi dua faktor.';

  @override
  String get totpEnableCodeLabel => 'Kode';

  @override
  String get totpEnableCodeHint =>
      'Masukkan kode 6 digit dari aplikasi autentikator Anda';

  @override
  String get totpEnableSuccess => 'Autentikasi dua faktor telah diaktifkan';

  @override
  String get totpDisableTitle => 'Hapus aplikasi autentikator';

  @override
  String get totpDisableDescription =>
      'Masukkan kode 6 digit dari aplikasi autentikator Anda untuk menonaktifkan autentikasi dua faktor.';

  @override
  String get totpDisableSuccess => 'Autentikasi dua faktor dinonaktifkan';

  @override
  String get backupCodesTitle => 'Kode cadangan';

  @override
  String get backupCodesWarning =>
      'Jika Anda kehilangan akses ke aplikasi autentikator dan tidak memiliki kode-kode ini, Anda akan terkunci permanen dari akun Anda. Unduh atau salin sekarang dan simpan di tempat yang aman.';

  @override
  String get backupCodesCopy => 'Salin';

  @override
  String get backupCodesCopied => 'Kode cadangan disalin ke papan klip';

  @override
  String get backupCodesAcknowledge =>
      'Saya telah mengunduh atau menyalin kode cadangan saya dan menyimpannya di tempat yang aman.';

  @override
  String get backupCodesDone => 'Selesai';

  @override
  String get dangerZoneSectionTitle => 'Zona bahaya';

  @override
  String get dangerZoneSectionDescription =>
      'Tindakan yang tidak dapat diubah dan merusak';

  @override
  String get dangerZoneDisableTitle => 'Nonaktifkan akun';

  @override
  String get dangerZoneDisableDescription =>
      'Nonaktifkan akunmu untuk sementara. Kamu bisa mengaktifkannya lagi nanti dengan masuk kembali.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Hapus akun dan data pribadimu. Kamu juga bisa menghapus pesan-pesanmu.';

  @override
  String get dangerZoneDeleteIntro =>
      'Akun, profil, dan data pribadimu akan dihapus. Pesan yang tidak kamu hapus tetap berada di tempat kamu mengirimnya, tanpa nama atau profilmu.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Hapus juga pesan saya';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Menghapus setiap pesan yang kamu kirim di DM, DM grup, dan komunitas, bersama dengan akunmu.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Untuk menyimpan salinan datamu, minta ekspor di $privacyDashboard terlebih dahulu.';
  }

  @override
  String get dangerZoneDeleteLater => 'Hapus dalam 14 hari';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Kamu bisa membatalkannya dengan masuk selama 14 hari itu.';

  @override
  String get dangerZoneDeleteSchedule => 'Jadwalkan penghapusan';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Akunmu akan dihapus setelah masa tunggu instance ini. Masuk sebelum itu akan membatalkannya.';

  @override
  String get dangerZoneDeleteNow => 'Hapus sekarang';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Hapus akunmu sekarang?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Akunmu akan langsung dihapus dan tidak dapat dipulihkan.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Langganan Plutonium-mu ditagih oleh Apple. Menghapus akun tidak membatalkannya, jadi batalkan dulu di App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Langganan Plutonium-mu ditagih oleh Google Play. Menghapus akun tidak membatalkannya, jadi batalkan dulu di Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Menonaktifkan akun Anda akan mengeluarkan Anda dari semua sesi. Anda dapat mengaktifkan kembali akun Anda kapan saja dengan masuk lagi.';

  @override
  String get dangerZoneDeleteTitle => 'Hapus akun';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'Tidak bisa menghapus akun';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Kamu memiliki komunitas-komunitas ini. Hapus masing-masing, atau serahkan ke anggota lain, sebelum kamu menghapus akunmu.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Ketuk komunitas untuk membuka pengaturannya. \"Hapus komunitas\" ada di bagian bawah. Untuk menyerahkannya, buka \"Anggota\", ketuk seorang anggota, ketuk tiga titik di profilnya, lalu pilih \"Transfer kepemilikan\".';

  @override
  String get claimAccountTitle => 'Klaim akunmu';

  @override
  String get claimAccountDescription =>
      'Klaim akunmu dengan menambahkan email dan kata sandi. Kami akan mengirimkan kode verifikasi untuk mengonfirmasi emailmu sebelum selesai.';

  @override
  String get claimAccountEmailLabel => 'Email';

  @override
  String get claimAccountPasswordLabel => 'Kata sandi';

  @override
  String get claimAccountSendCode => 'Kirim kode';

  @override
  String get claimAccountVerifyDescription =>
      'Masukkan kode yang kami kirim ke emailmu untuk memverifikasinya. Kata sandimu akan diatur setelah kode dikonfirmasi.';

  @override
  String get claimAccountSuccess => 'Akun berhasil diklaim';

  @override
  String get genericError => 'Terjadi kesalahan';

  @override
  String get networkErrorMessage => 'Terjadi kesalahan. Coba lagi.';

  @override
  String get invalidCode => 'Kode tidak valid';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tahun lalu',
      one: '$count tahun lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulan lalu',
      one: '$count bulan lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari yang lalu',
      one: '$count hari yang lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam yang lalu',
      one: '$count jam yang lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menit yang lalu',
      one: '$count menit yang lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minggu lalu',
      one: '$count minggu lalu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dalam $count menit',
      one: 'dalam $count menit',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dalam $count jam',
      one: 'dalam $count jam',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dalam $count hari',
      one: 'dalam $count hari',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dalam $count minggu',
      one: 'dalam $count minggu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dalam $count bulan',
      one: 'dalam $count bulan',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dalam $count tahun',
      one: 'dalam $count tahun',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'baru saja';

  @override
  String get authorizedAppsTitle => 'Aplikasi yang diotorisasi';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Aplikasi-aplikasi ini telah diberikan akses ke akun $productName Anda.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Tidak ada aplikasi yang diotorisasi';

  @override
  String get authorizedAppsEmptyDescription =>
      'Kamu belum mengizinkan aplikasi apa pun untuk mengakses akunmu.';

  @override
  String get authorizedAppsLoadError =>
      'Gagal memuat aplikasi yang diotorisasi';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Diizinkan pada $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Izin yang diberikan';

  @override
  String get authorizedAppsRevoke => 'Cabut';

  @override
  String get authorizedAppsRevokeTitle => 'Cabut akses aplikasi';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Apakah Anda yakin ingin mencabut akses untuk $appName? Aplikasi ini tidak akan lagi memiliki akses ke akun Anda.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Akses informasi profil dasarmu (nama pengguna, avatar, dll.)';

  @override
  String get authorizedAppsScopeEmail => 'Lihat alamat emailmu';

  @override
  String get authorizedAppsScopeGuilds =>
      'Lihat komunitas tempat kamu menjadi anggota';

  @override
  String get authorizedAppsScopeConnections => 'Lihat akun terhubungmu';

  @override
  String get authorizedAppsScopeBot =>
      'Tambahkan bot ke komunitas dengan izin yang diminta';

  @override
  String get authorizedAppsScopeAdmin => 'Akses endpoint administratif';

  @override
  String get applicationsTitle => 'Aplikasi';

  @override
  String get applicationsCreate => 'Buat aplikasi';

  @override
  String get applicationsCreateSubmit => 'Buat';

  @override
  String get applicationsCreateClaimTooltip =>
      'Klaim akunmu untuk membuat aplikasi.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Baca dokumentasi ($domain)';
  }

  @override
  String get applicationsLoadError => 'Tidak dapat memuat aplikasi';

  @override
  String get applicationsLoadErrorDescription =>
      'Periksa koneksimu dan coba lagi.';

  @override
  String get applicationsEmptyTitle => 'Belum ada aplikasi';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Buat aplikasi pertamamu untuk memulai dengan $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Dibuat $date';
  }

  @override
  String get applicationsName => 'Nama aplikasi';

  @override
  String get applicationsNameHint => 'Aplikasi saya';

  @override
  String get applicationsNameRequired => 'Nama aplikasi wajib diisi';

  @override
  String get applicationsBackToList => 'Kembali ke daftar';

  @override
  String get applicationsDetailLoadError => 'Tidak dapat memuat aplikasi ini';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Coba lagi atau kembali ke daftar aplikasi.';

  @override
  String get applicationsId => 'ID aplikasi';

  @override
  String get applicationsCopyId => 'Salin ID';

  @override
  String get applicationsSecretsTitle => 'Rahasia & token';

  @override
  String get applicationsSecretsDescription =>
      'Jaga kerahasiaan ini. Membuat ulang akan merusak integrasi yang ada.';

  @override
  String get applicationsClientSecret => 'Rahasia klien';

  @override
  String get applicationsBotToken => 'Token bot';

  @override
  String get applicationsRegenerate => 'Buat ulang';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Buat ulang rahasia klien?';

  @override
  String get applicationsRegenerateBotTokenTitle => 'Buat ulang token bot?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Membuat ulang akan membatalkan rahasia saat ini. Perbarui kode apa pun yang menggunakan nilai lama.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Membuat ulang akan membatalkan token saat ini. Perbarui kode apa pun yang menggunakan nilai lama.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Rahasia klien dibuat ulang. Perbarui kode apa pun yang menggunakan rahasia lama.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Token bot berhasil dibuat ulang. Perbarui kode apa pun yang menggunakan token lama.';

  @override
  String get applicationsRegenerateFailed =>
      'Tidak dapat membuat ulang rahasia';

  @override
  String get applicationsInfoTitle => 'Informasi aplikasi';

  @override
  String get applicationsInfoDescription =>
      'Pengaturan dasar dan URI pengalihan yang diizinkan.';

  @override
  String get applicationsPublicBot => 'Bot publik';

  @override
  String get applicationsPublicBotDescription =>
      'Izinkan siapa pun mengundang bot ini ke komunitas mereka.';

  @override
  String get applicationsRequireCodeGrant => 'Wajibkan pemberian kode OAuth2';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Memerlukan URI pengalihan dan kode otorisasi saat mengundang bot ini.';

  @override
  String get applicationsRedirectUris => 'URI pengalihan';

  @override
  String get applicationsAddRedirect => 'Tambahkan pengalihan';

  @override
  String get applicationsDeleteRedirect => 'Hapus URI pengalihan';

  @override
  String get applicationsBotProfileTitle => 'Profil bot';

  @override
  String get applicationsBotProfileDescription =>
      'Avatar, tag, dan detail profil lengkap untuk botmu.';

  @override
  String get applicationsBotAvatar => 'Avatar bot';

  @override
  String get applicationsUsernameRequired => 'Nama pengguna wajib diisi';

  @override
  String get applicationsUsernameTooLong =>
      'Nama pengguna maksimal 32 karakter';

  @override
  String get applicationsUsernameInvalid =>
      'Nama pengguna hanya bisa berisi huruf, angka, dan garis bawah';

  @override
  String get applicationsBotUsername => 'Nama pengguna bot';

  @override
  String get applicationsDiscriminator => 'Diskriminator';

  @override
  String get applicationsBotBio => 'Bio bot';

  @override
  String get applicationsBotBioHint =>
      'Bot penolong yang bisa melakukan hal-hal menakjubkan!';

  @override
  String get applicationsNoBotBanner => 'Tidak ada banner bot';

  @override
  String get applicationsFriendlyBot => 'Bot ramah';

  @override
  String get applicationsFriendlyBotDescription =>
      'Izinkan pengguna mengirim permintaan pertemanan ke bot ini untuk persetujuan manual.';

  @override
  String get applicationsManualFriendApproval =>
      'Wajibkan persetujuan teman secara manual';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Permintaan pertemanan ke bot ini memerlukan persetujuan manual.';

  @override
  String get applicationsOauthBuilderTitle => 'Pembuat URL OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Buat URL otorisasi dengan cakupan dan izin.';

  @override
  String get applicationsScopes => 'Cakupan';

  @override
  String get applicationsRedirectUri => 'URI pengalihan';

  @override
  String get applicationsSelectRedirectUri => 'Pilih URI pengalihan';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'URI pengalihan diperlukan karena bot ini membutuhkan pemberian kode OAuth2.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'URI pengalihan wajib diisi jika tidak hanya menggunakan cakupan bot.';

  @override
  String get applicationsBotPermissions => 'Izin bot';

  @override
  String get applicationsAuthorizeUrl => 'URL otorisasi';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Pilih cakupan (dan URI pengalihan jika diperlukan)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Salin URL otorisasi';

  @override
  String get applicationsCopiedUrl => 'URL disalin ke papan klip';

  @override
  String get applicationsDangerTitle => 'Zona bahaya';

  @override
  String get applicationsDangerSubtitle =>
      'Tindakan ini tidak dapat dibatalkan. Menghapus aplikasi juga akan menghapus botnya.';

  @override
  String get applicationsDangerHelper =>
      'Setelah dihapus, aplikasi dan kredensialnya akan terhapus secara permanen.';

  @override
  String get applicationsDelete => 'Hapus aplikasi';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Apakah Anda yakin ingin menghapus $name? Tindakan ini tidak dapat dibatalkan. Semua data terkait, termasuk pengguna bot, akan dihapus secara permanen.';
  }

  @override
  String get applicationsDeleteFailed => 'Tidak dapat menghapus aplikasi';

  @override
  String get applicationsUpdated => 'Aplikasi berhasil diperbarui';

  @override
  String get applicationsNoChanges => 'Tidak ada perubahan untuk disimpan';

  @override
  String get applicationsSearchBots => 'Aplikasi & bot';

  @override
  String get applicationsSearchBotsDescription =>
      'Buat dan kelola aplikasi serta bot untuk akunmu';

  @override
  String get applicationsSearchInfoDescription =>
      'Edit pengaturan dasar aplikasi dan URI pengalihan';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Edit avatar, tag, bio, banner, dan perilaku permintaan pertemanan bot';

  @override
  String get applicationsSearchOauthDescription =>
      'Buat URL otorisasi dengan cakupan, pengalihan, dan izin bot';

  @override
  String get applicationsSearchSecretsDescription =>
      'Lihat dan buat ulang rahasia klien serta token bot';

  @override
  String get applicationsSearchBotsKeyword => 'Bot';

  @override
  String get applicationsSearchDocumentation => 'Dokumentasi';

  @override
  String get blockedUsersTitle => 'Pengguna yang diblokir';

  @override
  String get blockedUsersDescription =>
      'Pengguna yang diblokir tidak bisa mengirim permintaan pertemanan atau mengirimi kamu pesan langsung.';

  @override
  String get blockedUsersEmptyTitle => 'Tidak ada pengguna yang diblokir';

  @override
  String get blockedUsersEmptyDescription => 'Kamu belum memblokir siapa pun.';

  @override
  String get blockedUsersLoadError => 'Gagal Memuat Pengguna yang Diblokir';

  @override
  String get blockedUsersUnblock => 'Buka blokir';

  @override
  String get blockedUsersUnblockTitle => 'Buka blokir pengguna';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Apakah Anda yakin ingin membuka blokir $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Salin nama pengguna';

  @override
  String get blockedUsersCopyId => 'Salin ID pengguna';

  @override
  String get userProfileLoadError => 'Profil tidak dapat dimuat';

  @override
  String get userProfileLoading => 'Memuat profil';

  @override
  String get userProfileRetry => 'Coba lagi';

  @override
  String get userProfileMessage => 'Pesan';

  @override
  String get userProfileVoiceCall => 'Panggilan suara';

  @override
  String get userProfileVideoCall => 'Panggilan video';

  @override
  String get userProfileEditProfile => 'Edit profil';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Staf $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Tim Komunitas $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Mitra $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Pemburu Bug $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Pelanggan $premiumProductFullName sejak $date';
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
    return '$productName Visioner sejak $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID Visioner #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Teman bersama ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Komunitas bersama ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Teman bersama';

  @override
  String get userProfileMutualCommunitiesTitle => 'Komunitas bersama';

  @override
  String get userProfileNoMutualFriends =>
      'Tidak ada teman bersama yang ditemukan.';

  @override
  String get userProfileNoMutualCommunities =>
      'Tidak ada komunitas bersama yang ditemukan.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Nama panggilan: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Buka DM';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Anda memblokir $username. Anda tidak akan dapat mengirim pesan kecuali Anda membuka blokirnya.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Buka blokir';

  @override
  String get userProfileOpenDm => 'Buka DM';

  @override
  String get userProfileNoteTitle => 'Catatan';

  @override
  String get userProfileNoteVisibility => '(hanya terlihat olehmu)';

  @override
  String get userProfileNoteSave => 'Simpan';

  @override
  String get userProfileNoteDelete => 'Hapus';

  @override
  String get userProfileMemberSince => 'Anggota sejak';

  @override
  String get userProfileAboutMe => 'Tentang saya';

  @override
  String get userProfileRoles => 'Peran';

  @override
  String get memberRoleAdd => 'Tambah peran';

  @override
  String memberRoleRemove(String roleName) {
    return 'Hapus peran $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Pengguna ini tidak memiliki peran di komunitas ini.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Belum ada peran. Tambahkan peran di $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Tidak ada peran yang tersedia';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Saat ini tidak ada peran yang dapat ditetapkan di komunitas ini, tetapi Anda dapat membuat peran baru di $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Pengaturan komunitas';

  @override
  String get guildSettingsRolesTab => 'Peran';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Waktu setempat';

  @override
  String get profileLocalTimeSettingsTitle => 'Waktu lokal profil';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Atur zona waktumu sekali agar $productName dapat menjaga selisih UTC kamu tetap akurat saat waktu musim panas berubah. Orang lain hanya dapat melihat selisih UTC kamu, bukan pengenal zona waktu kamu yang persis.';
  }

  @override
  String get profileLocalTimeEditButton => 'Edit waktu lokal profil';

  @override
  String get profileLocalTimeTimezoneLabel => 'Zona waktu';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Pilih zona waktu yang digunakan $productName untuk menghitung selisih UTC-mu guna menampilkan waktu lokal di profilmu.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Cari zona waktu';

  @override
  String get profileLocalTimeNotSet => 'Belum diatur';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Orang lain hanya bisa melihat selisih UTC-mu saat ini ketika kamu memilih untuk membagikan waktu lokal profil. Mereka tidak melihat pengidentifikasi zona waktu yang tepat, seperti $timezoneIdentifierExample. $productName menyimpan pengidentifikasi itu hanya agar selisihnya bisa diperbarui otomatis ketika waktu musim panas berubah.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Semua orang';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Izinkan siapa pun yang dapat melihat profil lengkapmu untuk melihat waktu lokalmu';

  @override
  String get profileLocalTimePrivacyFriends => 'Teman';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Izinkan temanmu melihat waktu lokalmu';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Anggota komunitas';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Izinkan anggota dari komunitas yang kamu ikuti melihat waktu lokalmu';

  @override
  String get userProfileSameTimeAsYou => 'Sama dengan zona waktumu';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration lebih cepat darimu';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration lebih lambat darimu';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours jam',
      one: '$hours jam',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
      one: '$minutes menit',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours jam',
      one: '$hours jam',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
      one: '$minutes menit',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Salin nama pengguna';

  @override
  String get userProfileCopyUserId => 'Salin ID pengguna';

  @override
  String get userProfileViewMainProfile => 'Lihat Profil Utama';

  @override
  String get userProfileViewCommunityProfile => 'Lihat profil komunitas';

  @override
  String get userProfileBlockUser => 'Blokir pengguna';

  @override
  String get userProfileUnblockUser => 'Buka blokir pengguna';

  @override
  String get userProfileRemoveFriend => 'Hapus teman';

  @override
  String get userProfileBlockConfirmTitle => 'Blokir pengguna';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Apakah Anda yakin ingin memblokir $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Buka blokir pengguna';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Yakin Anda ingin membuka blokir $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Hapus teman';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Apakah Anda yakin ingin menghapus $username sebagai teman?';
  }

  @override
  String get userProfileFailedSaveNote => 'Gagal menyimpan catatan';

  @override
  String get userProfileChangeNickname => 'Ubah nama panggilan';

  @override
  String get userProfileKick => 'Keluarkan';

  @override
  String get userProfileBan => 'Blokir';

  @override
  String get userProfileTimeout => 'Beri batas waktu';

  @override
  String get userProfileRemoveTimeout => 'Hapus batas waktu';

  @override
  String get userProfileTransferOwnership => 'Transfer kepemilikan';

  @override
  String get userProfileReportMessage => 'Laporkan pesan';

  @override
  String get userProfileReportUserProfile => 'Laporkan profil';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Keluarkan $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Yakin Anda ingin mengeluarkan $username? Mereka dapat bergabung kembali dengan undangan baru.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Hapus batas waktu?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Menghapus batas waktu akan mengizinkan $username untuk mengirim pesan, bereaksi, dan bergabung kembali ke saluran suara.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Transfer kepemilikan?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Pindahkan kepemilikan komunitas ini ke $username? Tindakan ini tidak dapat diubah dan Anda akan kehilangan semua hak pemilik.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Blokir $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Durasi pemblokiran';

  @override
  String get userProfileBanCustomSecondsLabel => 'Durasi kustom (detik)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Nilai apa pun dari $min hingga $max detik';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Hapus riwayat pesan';

  @override
  String get userProfileBanDeleteNone => 'Jangan hapus apa pun';

  @override
  String get userProfileBanDelete24h => '24 jam terakhir';

  @override
  String get userProfileBanDelete7d => '7 hari terakhir';

  @override
  String get userProfileBanReasonLabel => 'Alasan (opsional)';

  @override
  String get userProfileBanReasonHint => 'Masukkan alasan pemblokiran';

  @override
  String get userProfileBanSubmit => 'Blokir anggota';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Beri batas waktu $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Durasi batas waktu';

  @override
  String get userProfileTimeoutSubmit => 'Keluarkan anggota';

  @override
  String get userProfileNicknameLabel => 'Nama panggilan';

  @override
  String get userProfileNicknameHint => 'Masukkan nama panggilan';

  @override
  String get userProfileNicknameSave => 'Simpan';

  @override
  String userProfileKickSuccess(String username) {
    return 'Dikeluarkan $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Diblokir $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Berhasil mengeluarkan $username';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Menghapus batas waktu untuk $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Nama panggilan diperbarui';

  @override
  String get userProfileTransferSuccess => 'Kepemilikan dialihkan';

  @override
  String get durationPermanent => 'Permanen';

  @override
  String get duration60Seconds => '60 detik';

  @override
  String get duration5Minutes => '5 menit';

  @override
  String get duration10Minutes => '10 menit';

  @override
  String get duration1Hour => '1 jam';

  @override
  String get duration12Hours => '12 jam';

  @override
  String get duration1Day => '1 hari';

  @override
  String get duration3Days => '3 hari';

  @override
  String get duration5Days => '5 hari';

  @override
  String get duration1Week => '1 minggu';

  @override
  String get duration2Weeks => '2 minggu';

  @override
  String get duration1Month => '1 bulan';

  @override
  String get durationCustom => 'Kustom…';

  @override
  String typingIndicatorOne(String name) {
    return '$name sedang mengetik...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 dan $name2 sedang mengetik...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2, dan $name3 sedang mengetik...';
  }

  @override
  String get typingIndicatorMultiple => 'Beberapa orang sedang mengetik...';

  @override
  String get typingIndicatorHandful => 'Beberapa orang sedang mengetik...';

  @override
  String get typingIndicatorSymphony => 'Seseorang sedang mengetik...';

  @override
  String get typingIndicatorFiesta =>
      'Ramai sekali yang sedang mengetik di sini';

  @override
  String get typingIndicatorApocalypse => 'Wah, banyak banget yang ngetik';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Senang kamu ada di sini, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Selamat datang, $username! Anggap saja rumah sendiri.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Halo, $username! Senang kamu ada di sini.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Halo, $username! Gabung kapan pun kamu siap.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Hai $username, senang melihatmu di sini!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Hai, $username! Semoga betah ya di sini.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Hai, $username, selamat datang!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Senang kamu berhasil bergabung, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Selamat bergabung, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Selamat datang, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Selamat datang, $username! Kami senang kamu ada di sini.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Selamat datang, $username! Semoga betah di sini.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Selamat datang, $username! Obrolan berikutnya dimulai di sini.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Selamat datang, $username. Senang kamu bergabung di sini.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Senang bertemu denganmu, $username! Selamat datang.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Kamu di sini, $username! Senang kamu bergabung.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Kamu sudah tiba, $username! Ayo mulai.';
  }

  @override
  String get relativeTimeShortNow => 'baru';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnt',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam',
      one: '$count jam',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}j',
      one: '${count}h',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bln',
      one: '$count bln',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thn',
      one: '$count thn',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Perangkat saya';

  @override
  String get linkedDevicesDescription =>
      'Lihat semua perangkat yang saat ini masuk ke akun Anda. Cabut sesi apa pun yang tidak Anda kenali.';

  @override
  String get linkedDevicesCurrentDevice => 'Perangkat saat ini';

  @override
  String get linkedDevicesOtherDevices => 'Perangkat lain';

  @override
  String get linkedDevicesEnterSelection => 'Masuk Mode Pilihan';

  @override
  String get linkedDevicesExitSelection => 'Keluar dari Mode Pilihan';

  @override
  String get linkedDevicesSelectAll => 'Pilih semua';

  @override
  String get linkedDevicesClearSelection => 'Hapus pilihan';

  @override
  String get linkedDevicesRevokeTooltip => 'Cabut akses perangkat';

  @override
  String get linkedDevicesSignOutAll => 'Keluar dari semua perangkat lain';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Keluar dari $count perangkat',
      one: 'Keluar dari $count perangkat',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Keluar dari $count perangkat',
      one: 'Keluar dari $count perangkat',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Keluar dari semua perangkat lain';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ini akan mengeluarkan perangkat yang dipilih dari akun Anda. Anda perlu masuk lagi di perangkat tersebut.',
      one:
          'Ini akan mengeluarkan perangkat yang dipilih dari akun Anda. Anda perlu masuk lagi di perangkat tersebut.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Ini akan mengeluarkan perangkat yang dipilih dari akun Anda. Anda perlu masuk lagi di perangkat tersebut.';

  @override
  String get linkedDevicesSignOutConfirm => 'Lanjutkan';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Anda harus masuk kembali di semua perangkat yang keluar';

  @override
  String get linkedDevicesLoadErrorTitle => 'Kesalahan jaringan';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Kami mengalami masalah saat terhubung ke ruang-waktu. Periksa koneksi Anda dan coba lagi.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Perangkat dicabut',
      one: 'Perangkat dicabut',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'Tidak dapat keluar. Coba lagi.';

  @override
  String get linkedDevicesUnknownOs => 'OS Tidak Diketahui';

  @override
  String get linkedDevicesUnknownPlatform => 'Platform Tidak Diketahui';

  @override
  String get linkedDevicesViewDetails => 'Lihat detail';

  @override
  String get linkedDevicesDetailsTitle => 'Detail perangkat';

  @override
  String get linkedDevicesDetailsDevice => 'Perangkat';

  @override
  String get linkedDevicesDetailsClient => 'Klien';

  @override
  String get linkedDevicesDetailsLocation => 'Lokasi';

  @override
  String get linkedDevicesDetailsIp => 'Alamat IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'Terakhir digunakan';

  @override
  String get linkedDevicesCurrentSession => 'Sesi saat ini';

  @override
  String get linkedDevicesUnknown => 'Tidak diketahui';

  @override
  String slowmodeLabel(String duration) {
    return '$duration mode lambat';
  }

  @override
  String get slowmodeTooltipActive =>
      'Anda sedang dalam mode lambat. Harap tunggu sebelum mengirim pesan lain.';

  @override
  String get slowmodeTooltipImmune =>
      'Mode lambat diaktifkan, tetapi Anda kebal.';

  @override
  String get slowmodeStatusEnabled => 'Mode lambat diaktifkan';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Mode lambat aktif ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Mode lambat diatur ke $durationLabel, tetapi kamu dikecualikan.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Mode lambat diatur ke $durationLabel. Tunggu sebelum mengirim pesan lagi.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Mode lambat diatur ke $durationLabel untuk saluran ini.';
  }

  @override
  String get channelNoSendPermissionHint =>
      'Kamu tidak dapat mengirim pesan di saluran ini.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Pengumuman sistem dari staf $productName. Kamu tidak bisa membalas di sini.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Pengiriman pesan di komunitas ini dijeda sementara.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Kamu sedang diberi batas waktu. Pesan, reaksi, dan suara dijeda sampai batas waktunya berakhir.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Kamu perlu mengklaim akunmu untuk mengirim pesan di komunitas ini.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Kamu perlu memverifikasi email untuk mengirim pesan di komunitas ini.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Akunmu terlalu baru untuk mengirim pesan di komunitas ini.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Kamu belum cukup lama menjadi anggota komunitas ini untuk bisa mengirim pesan.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Verifikasi email';

  @override
  String get accountLimitedNotice =>
      'Fitur pesan di akunmu sedang dijeda. Cek emailmu untuk satu langkah singkat agar bisa lanjut.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'SMS saya tidak sampai';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Kirim email ke $supportEmail dan seseorang dari tim kami akan memeriksa akunmu. Kamu juga bisa membalas email yang kami kirimkan.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Negara tempat kamu berada';

  @override
  String get messagingPausedHelpCopyDetails => 'Salin detail';

  @override
  String get messagingPausedHelpEmailSupport => 'Kirim email ke dukungan';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID akun: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Nama pengguna: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Akun dibuat: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Negara: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'File-file tersebut terlalu besar untuk dikirim bersamaan';

  @override
  String get chatAttachmentDropToUpload => 'Jatuhkan file untuk mengunggah';

  @override
  String get chatAttachmentDropToSend => 'Jatuhkan file untuk dikirim sekarang';

  @override
  String get voiceMessageTitle => 'Pesan suara';

  @override
  String get voiceMessageHoldHint =>
      'Tahan untuk merekam. Seret ke tempat sampah untuk menghapus, geser ke atas untuk mengunci, atau lepas untuk mengirim.';

  @override
  String get voiceMessageDiscard => 'Buang pesan suara';

  @override
  String get voiceMessageSend => 'Kirim pesan suara';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Tidak dapat memulai perekaman. Izinkan akses mikrofon.';

  @override
  String get voiceMessageMicInUse =>
      'Tinggalkan panggilan suara untuk merekam pesan suara.';

  @override
  String get voiceMessageRecordingFailed => 'Perekaman gagal. Coba lagi.';

  @override
  String get voiceMessageSendFailed =>
      'Tidak dapat mengirim pesan suara. Coba lagi.';

  @override
  String get voiceMessagePlay => 'Putar';

  @override
  String get voiceMessagePause => 'Jeda';

  @override
  String get voiceMessageSeekForward => 'Maju';

  @override
  String get voiceMessageSeekBackward => 'Putar mundur';

  @override
  String get chatAttachmentEditTitle => 'Edit lampiran';

  @override
  String get chatAttachmentFilenameLabel => 'Nama file';

  @override
  String get chatAttachmentDescriptionLabel => 'Deskripsi';

  @override
  String get chatAttachmentDescriptionHint => 'Teks alternatif opsional';

  @override
  String get chatAttachmentSpoilerLabel => 'Tandai sebagai spoiler';

  @override
  String get chatAttachmentRemove => 'Hapus lampiran';

  @override
  String get chatAttachmentDownload => 'Unduh';

  @override
  String get chatAttachmentDownloadedToast => 'Tersimpan ke foto';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Tidak dapat mengunduh lampiran';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName memerlukan akses ke pustaka foto kamu untuk menyimpan lampiran ini.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Lampiran kedaluwarsa';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Buka ($count baris)',
      one: 'Buka ($count baris)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tutup ($count baris)',
      one: 'Tutup ($count baris)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Buka ($count baris)',
      one: 'Buka ($count baris)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ciutkan ($count baris)',
      one: 'Ciutkan ($count baris)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count baris tersisa)',
      one: '... ($count baris tersisa)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count baris tersisa)',
      one: '... ($count baris tersisa)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Lihat seluruh file';

  @override
  String get chatTextualPreviewChangeLanguage => 'Ganti bahasa';

  @override
  String get chatTextualPreviewSearchLanguage => 'Cari bahasa…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Penyorotan sintaks';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Tidak ada hasil';

  @override
  String get chatTextualPreviewMoreOptions => 'Opsi lainnya';

  @override
  String get chatTextualPreviewWrapText => 'Bungkus teks';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Ukuran file terlalu besar untuk pratinjau sebaris (batas $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Tidak dapat memuat pratinjau.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Teks biasa';

  @override
  String get chatTextualPreviewCopy => 'Salin';

  @override
  String get chatAttachmentSourceGallery => 'Galeri';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Jelajahi file';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Tampilkan spoiler';

  @override
  String get matureMediaRevealButton => 'Tampilkan';

  @override
  String get matureMediaRevealLabel => 'Tampilkan media sensitif';

  @override
  String get matureMediaAppLockedLabel =>
      'Media sensitif disembunyikan di iPhone dan iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Media sensitif disembunyikan untuk akunmu.';

  @override
  String get matureContentTitle => 'Konten dewasa';

  @override
  String get matureCommunityTitle => 'Komunitas dewasa';

  @override
  String get matureCategoryTitle => 'Kategori dewasa';

  @override
  String get matureChannelTitle => 'Saluran dewasa';

  @override
  String get communityContentWarningTitle => 'Peringatan konten komunitas';

  @override
  String get categoryContentWarningTitle => 'Peringatan konten kategori';

  @override
  String get channelContentWarningTitle => 'Peringatan konten saluran';

  @override
  String get defaultContentWarningBody => 'Ini berisi konten sensitif.';

  @override
  String get matureCommunityBody =>
      'Komunitas ini ditandai untuk konten dewasa dan mungkin berisi materi yang tidak pantas untuk sebagian pengguna.';

  @override
  String get matureCategoryBody =>
      'Kategori ini ditandai untuk konten dewasa dan mungkin berisi materi yang tidak pantas untuk sebagian pengguna.';

  @override
  String get matureChannelBody =>
      'Saluran ini ditandai untuk konten dewasa dan mungkin berisi materi yang tidak pantas untuk sebagian pengguna.';

  @override
  String get matureVoiceChannelBody =>
      'Saluran suara ini ditandai untuk konten dewasa dan mungkin berisi materi yang tidak pantas untuk sebagian pengguna.';

  @override
  String get matureLinkChannelBody =>
      'Saluran tautan ini ditandai untuk konten dewasa dan mungkin membuka materi yang tidak pantas untuk sebagian pengguna.';

  @override
  String get matureCommunityUnavailableBody =>
      'Komunitas dewasa ini tidak tersedia untuk akunmu.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Kategori dewasa ini tidak tersedia untuk akunmu.';

  @override
  String get matureChannelUnavailableBody =>
      'Saluran dewasa ini tidak tersedia untuk akunmu.';

  @override
  String get matureContentAppLockedBody =>
      'Konten 18+ nonaktif di iPhone dan iPad. Untuk melihat komunitas dan saluran bertanda 18+ di sini, buka Fluxer di web atau desktop, buka \"Privasi\" di pengaturanmu, lalu aktifkan \"Izinkan konten 18+ di iPhone dan iPad\".';

  @override
  String get matureContentRegionLockedBody =>
      'Karena undang-undang tentang konten dewasa di wilayahmu, konten dewasa tidak tersedia dari sini.';

  @override
  String get matureMessageHiddenPreview => 'Pesan di saluran 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer tidak tersedia untuk akun ini';

  @override
  String get ageRangeUnderMinimumBody =>
      'Rentang usia yang dibagikan oleh Apple Account-mu di bawah 13 tahun. Fluxer hanya untuk orang berusia 13 tahun ke atas.';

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
  String get matureContentProceedButton => 'Lanjutkan';

  @override
  String get matureContentUnderstandButton => 'Saya mengerti';

  @override
  String get matureContentOpenLinkButton => 'Buka tautan';

  @override
  String get sensitiveContentFriendDmLabel => 'Pesan langsung dari teman';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Pesan langsung dari orang lain';

  @override
  String get sensitiveContentGuildLabel => 'Pesan di saluran komunitas';

  @override
  String get sensitiveContentFilterShow => 'Tampilkan';

  @override
  String get sensitiveContentFilterBlur => 'Buramkan';

  @override
  String get sensitiveContentFilterBlock => 'Blokir';

  @override
  String get sensitiveContentResetButton => 'Setel ulang';

  @override
  String get sensitiveContentSaveButton => 'Simpan';

  @override
  String get sensitiveContentAppLockedHint =>
      'Untuk memilih \"Tampilkan\" di sini, buka Fluxer di web atau desktop, buka \"Privasi\" di pengaturanmu, lalu aktifkan \"Izinkan konten 18+ di iPhone dan iPad\".';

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
      other: '$count file',
      one: '$count file',
    );
    return 'Mengunggah $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Kedaluwarsa pada $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Kedaluwarsa antara $start dan $end';
  }

  @override
  String get connectionsTitle => 'Koneksi';

  @override
  String connectionsDescription(String productName) {
    return 'Tautkan akun dan domain eksternal ke profil $productName Anda. Koneksi yang terverifikasi akan ditampilkan di profil Anda agar orang lain dapat melihatnya.';
  }

  @override
  String get connectionsEmptyTitle => 'Belum ada koneksi';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Tautkan akun Bluesky Anda atau verifikasi kepemilikan domain untuk menampilkannya di profil Anda.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Verifikasi kepemilikan domain untuk menampilkannya di profil Anda.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domain';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Tambahkan koneksi Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Tambahkan koneksi domain';

  @override
  String get connectionEdit => 'Edit';

  @override
  String get connectionRemove => 'Hapus';

  @override
  String get connectionVerifiedLabel => 'Koneksi ini sudah diverifikasi.';

  @override
  String get connectionUnverifiedLabel => 'Koneksi ini belum diverifikasi.';

  @override
  String get connectionAddTitle => 'Tambah koneksi';

  @override
  String get connectionTypeLabel => 'Jenis koneksi';

  @override
  String get connectionHandleLabel => 'Nama pengguna';

  @override
  String get connectionDomainLabel => 'Domain';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'Kamu sudah punya koneksi ini.';

  @override
  String get connectionConnectBluesky => 'Hubungkan dengan Bluesky';

  @override
  String get connectionContinue => 'Lanjutkan';

  @override
  String get connectionVerifyTitle => 'Verifikasi koneksi';

  @override
  String get connectionVerifyInstructions =>
      'Gunakan catatan di bawah ini untuk membuktikan kepemilikan domain.';

  @override
  String get connectionDnsRecordTitle => 'Catatan DNS TXT';

  @override
  String get connectionDnsHostLabel => 'Host';

  @override
  String get connectionDnsValueLabel => 'Nilai';

  @override
  String get connectionCopyHost => 'Salin host';

  @override
  String get connectionCopyValue => 'Salin nilai';

  @override
  String get connectionCopied => 'Tersalin!';

  @override
  String get connectionTokenFileTitle => 'Sajikan file token';

  @override
  String get connectionTokenFileDescription =>
      'Unduh **fluxer-verification** dan letakkan di folder **.well-known** Anda agar kami dapat memvalidasi domain.';

  @override
  String get connectionTokenFileDownload => 'Unduh fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'File ini berisi token verifikasi yang akan kami ambil dari **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Simpan verifikasi fluxer';

  @override
  String get connectionVerifyButton => 'Verifikasi';

  @override
  String get connectionBack => 'Kembali';

  @override
  String get connectionEditTitle => 'Edit koneksi';

  @override
  String get connectionEditDescription =>
      'Pilih siapa yang bisa melihat koneksi ini di profilmu.';

  @override
  String get connectionVisibilityEveryone => 'Semua orang';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Izinkan siapa pun melihat koneksi ini di profilmu';

  @override
  String get connectionVisibilityFriends => 'Teman';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Izinkan temanmu melihat koneksi ini';

  @override
  String get connectionVisibilityCommunityMembers => 'Anggota komunitas';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Izinkan anggota dari komunitas yang kamu ikuti melihat koneksi ini';

  @override
  String get connectionRemoveTitle => 'Hapus koneksi';

  @override
  String get connectionRemoveDescription =>
      'Yakin Anda ingin menghapus koneksi ini? Tindakan ini tidak dapat dibatalkan.';

  @override
  String get connectionRemoveConfirm => 'Hapus';

  @override
  String get connectionsLoadError => 'Gagal memuat koneksi';

  @override
  String get connectionsReorderError => 'Gagal memperbarui urutan';

  @override
  String get connectionInitiateFailed =>
      'Tidak dapat memulai verifikasi. Coba lagi.';

  @override
  String get connectionVerifyFailed =>
      'Tidak dapat memverifikasi. Periksa catatan DNS Anda dan coba lagi.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Otorisasi Bluesky tidak dapat dimulai.';

  @override
  String get connectionUpdateFailed => 'Tidak dapat memperbarui koneksi';

  @override
  String get connectionRemoveFailed => 'Tidak dapat menghapus koneksi';

  @override
  String get connectionTokenSavedToast => 'Fluxer-verifikasi tersimpan';

  @override
  String get connectionTokenSaveFailedToast => 'Gagal menyimpan file';

  @override
  String get connectionEnterHandle => 'Masukkan handle Bluesky.';

  @override
  String get connectionEnterDomain => 'Masukkan domain.';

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
      'Pilih antara tampilan sistem, gelap, batu bara, atau terang.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Rentang dinamis tinggi';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Kontrol cara gambar HDR ditampilkan di monitor yang mendukung HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Rentang dinamis penuh';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Tampilkan gambar HDR dengan kecerahan dan rentang warna penuh.';

  @override
  String get lookAndFeelHdrStandardName => 'Rentang standar';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Petakan nada gambar HDR ke rentang standar untuk mengurangi kecerahan puncak.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Mode tampilan rentang dinamis tinggi';

  @override
  String get lookAndFeelThemeDark => 'Tema gelap';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Tema gelap (lama)';

  @override
  String get lookAndFeelThemeCoal => 'Tema batu bara';

  @override
  String get lookAndFeelThemeLight => 'Tema terang';

  @override
  String get lookAndFeelThemeSystem => 'Tema sistem';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Sinkronkan tema di semua perangkat';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Saat diaktifkan, perubahan tema akan disinkronkan ke semua perangkat Anda. Saat dinonaktifkan, perangkat ini akan menggunakan pengaturan tema sendiri.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Tema sistem secara otomatis menonaktifkan sinkronisasi untuk melacak preferensi sistem Anda di perangkat ini.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Tema tidak dapat disinkronkan ke akun Anda. Coba lagi.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Warna tema';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Sesuaikan warna tema satu per satu untuk perangkat ini.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Mengedit $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Sinkronisasi Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Gunakan warna dari Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Saat diaktifkan, perubahan warna dari Theme Studio di desktop diterapkan di perangkat ini. Saat dinonaktifkan, perangkat ini tetap memakai warnanya sendiri.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Kirim perubahan warna ke Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Saat diaktifkan, warna yang Anda ubah di sini disinkronkan ke Theme Studio di perangkat Anda yang lain. Saat dinonaktifkan, Theme Studio di desktop tetap memakai warnanya sendiri.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Perubahan warna dari Theme Studio di desktop tidak akan diterapkan di perangkat ini.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Warna utama';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Jika Anda memasang wallpaper obrolan, warna ini tidak akan terlihat.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Atur ulang semua warna untuk $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Atur ulang warna tema?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Ini menghapus penyesuaian warna kustom Anda untuk $mode di perangkat ini.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Merek & tombol';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Obrolan & pesan';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Bilah sisi & navigasi';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Teks';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Header';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Status';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup => 'Sematan & sebutan';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Aksen & peringatan';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Permukaan & kontrol';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Skala font obrolan';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Sesuaikan ukuran font di area obrolan.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Ukuran font obrolan';

  @override
  String get lookAndFeelAppZoomTitle => 'Tingkat zoom aplikasi';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Sesuaikan tingkat zoom aplikasi.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Wallpaper Obrolan';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Pilih latar belakang untuk chat. Ini akan tersimpan di perangkat ini.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Pengaturan ini tetap di perangkat ini';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Wallpaper chat disimpan hanya di perangkat ini dan tidak disinkronkan ke perangkat lain.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Default';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Gambar kustom';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Bidang bintang';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Warna $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Gradien $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Redupkan wallpaper';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Tidak dapat mengatur gambar itu sebagai wallpaper Anda.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Pesan';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Pilih cara pesan ditampilkan di saluran obrolan.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel => 'Jarak antargrup pesan';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'Mode tampilan pesan';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Nyaman';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Tata letak lapang dengan pemisahan visual yang jelas antarpesan.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Rapat';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Memaksimalkan pesan yang terlihat dengan spasi minimal.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Sembunyikan avatar pengguna';

  @override
  String get lookAndFeelInterfaceTitle => 'Antarmuka';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Sesuaikan elemen dan perilaku antarmuka.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Indikator mengetik di daftar saluran';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Pilih cara indikator pengetikan muncul di daftar saluran saat seseorang sedang mengetik di saluran.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Indikator mengetik + avatar';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Tampilkan indikator mengetik dengan avatar pengguna di daftar saluran';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Hanya indikator mengetik';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Tampilkan hanya indikator mengetik tanpa avatar';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Tersembunyi';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Jangan tampilkan indikator mengetik di daftar saluran';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Tampilkan pengetikan di saluran yang dipilih';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Saat dinonaktifkan (default), indikator pengetikan tidak akan muncul di saluran yang sedang Anda lihat.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'umum';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Petunjuk keyboard';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Atur apakah petunjuk pintasan keyboard muncul di dalam tooltip.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Sembunyikan petunjuk keyboard di tooltip';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Saat diaktifkan, lencana pintasan disembunyikan di popup tooltip.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Sidebar guild';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Atur cara bilah sisi guild menampilkan pesan langsung.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count komunitas tidak tersedia sementara karena malfungsi kapasitor fluks.',
      one:
          '$count komunitas tidak tersedia sementara karena malfungsi kapasitor fluks.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Komunitas sementara tidak tersedia';

  @override
  String get guildUnavailableDescription =>
      'Terjadi kesalahan. Kami sedang mengatasinya.';

  @override
  String get guildNotFoundTitle => 'Ini bukan komunitas yang kamu cari.';

  @override
  String get guildNotFoundDescription =>
      'Komunitas yang kamu cari mungkin sudah dihapus atau kamu tidak punya akses ke sana.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName saat ini hanya dapat diakses oleh staf $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'sementara tidak tersedia';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Ringkas DM ke Folder';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Jika diaktifkan, DM yang belum dibaca di bilah sisi guild akan diciutkan ke dalam folder pada tombol $productName. Klik tombol $productName saat berada di halaman DM untuk memperluas atau menciutkan folder.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Buka komunitas di saluran terakhir Anda';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Mengetuk komunitas langsung membawa Anda ke saluran terakhir yang Anda lihat di sana. Geser ke kanan untuk melihat daftar salurannya.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Daftar saluran';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Kontrol perilaku indikator belum dibaca untuk saluran yang dibisukan di daftar saluran.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Tampilkan indikator belum dibaca di saluran yang dibisukan';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Saat diaktifkan, saluran yang dibisukan akan menampilkan indikator belum dibaca yang memudar di sisi kiri. Sebutan tetap muncul terlepas dari pengaturan ini.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Aktif sekarang';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Atur cara \"Sedang Aktif\" ditampilkan di seluruh aplikasi.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Tampilkan status aktif sekarang di layar utama';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Tampilkan status aktif sekarang di layar utama untuk memunculkan teman yang sedang aktif di saluran suara. Kamu akan melihat pratinjau, konteks saluran, siapa saja yang sudah ada di sana, dan cara cepat untuk bergabung.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorit';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Atur visibilitas favorit di seluruh aplikasi.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Aktifkan favorit';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Saat diaktifkan, Anda dapat menandai saluran favorit dan saluran tersebut akan muncul di bagian Favorit. Saat dinonaktifkan, semua elemen UI terkait favorit (tombol, item menu) akan disembunyikan. Favorit Anda yang sudah ada akan tetap disimpan.';

  @override
  String get favoritesTitle => 'Favorit';

  @override
  String get favoritesEmptyTitle => 'Belum ada favorit';

  @override
  String get favoritesEmptyDescription =>
      'Tandai saluran dari header chat agar tetap ada di sini.';

  @override
  String get favoritesWelcomeTitle => 'Selamat datang di favorit';

  @override
  String get favoritesWelcomeDescription =>
      'Ruang pribadimu untuk akses cepat ke saluran, DM, dan grup favoritmu. Tekan bintang di saluran mana pun untuk menambahkannya ke sini.';

  @override
  String get favoritesWelcomeTip => 'Bukan untukmu? Nonaktifkan kapan saja.';

  @override
  String get favoritesDisableButton => 'Nonaktifkan favorit';

  @override
  String get favoritesAddedToast => 'Ditambahkan ke favorit';

  @override
  String get favoritesRemovedToast => 'Dihapus dari favorit';

  @override
  String get favoritesHiddenToast => 'Favorit disembunyikan';

  @override
  String get favoritesMute => 'Bisukan favorit';

  @override
  String get favoritesUnmute => 'Bunyikan favorit';

  @override
  String get favoritesHeaderMenu => 'Menu favorit';

  @override
  String get favoritesCreateCategory => 'Buat kategori';

  @override
  String get favoritesCategoryNameLabel => 'Nama kategori';

  @override
  String get favoritesHideMutedChannels => 'Sembunyikan saluran yang dibisukan';

  @override
  String get favoritesShowMutedChannels => 'Tampilkan saluran yang dibisukan';

  @override
  String get favoritesSetNickname => 'Atur nama panggilan';

  @override
  String get favoritesNicknameLabel => 'Nama panggilan';

  @override
  String get favoritesSaveNickname => 'Simpan nama panggilan';

  @override
  String get favoritesMoveToCategory => 'Pindahkan ke kategori';

  @override
  String get favoritesUncategorized => 'Tanpa kategori';

  @override
  String get favoritesOtherCategory => 'Lainnya';

  @override
  String get favoritesRemoveFromFavorites => 'Hapus dari favorit';

  @override
  String get favoritesAddToFavorites => 'Tambahkan ke favorit';

  @override
  String get favoritesAddToSavedMedia => 'Tambahkan ke media tersimpan';

  @override
  String get favoritesRemoveFromSavedMedia => 'Hapus dari media tersimpan';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'Tambahkan ke GIF favorit khusus URL';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'Hapus dari GIF favorit khusus URL';

  @override
  String get savedMediaAddTitle => 'Tambahkan ke media tersimpan';

  @override
  String get savedMediaFormNameLabel => 'Nama';

  @override
  String get savedMediaFormNameHint => 'Media saya yang keren';

  @override
  String get savedMediaFormAltTextLabel => 'Teks alternatif';

  @override
  String get savedMediaFormAltTextHint => 'Jelaskan media';

  @override
  String get savedMediaFormTagsLabel => 'Tag';

  @override
  String get savedMediaFormTagsHint => 'lucu, reaksi, kerja';

  @override
  String get savedMediaSaveError => 'Gagal memperbarui media yang disimpan.';

  @override
  String get savedMediaNameRequired => 'Nama wajib diisi.';

  @override
  String get savedMediaEdit => 'Edit';

  @override
  String get savedMediaEditTitle => 'Edit media tersimpan';

  @override
  String get savedMediaDeleteTitle => 'Hapus media tersimpan';

  @override
  String savedMediaDeleteConfirm(String name) {
    return 'Hapus \"$name\" dari media tersimpanmu?';
  }

  @override
  String get savedMediaDeleteFailed => 'Tidak dapat menghapus media tersimpan.';

  @override
  String get savedMediaSearchHint => 'Cari media tersimpan';

  @override
  String get savedMediaUnavailableTitle => 'Media tersimpan tidak tersedia';

  @override
  String get savedMediaUnavailableBody => 'Coba lagi sebentar lagi.';

  @override
  String get savedMediaEmptyTitle => 'Tidak ada media tersimpan';

  @override
  String get savedMediaEmptyBody =>
      'Simpan media dari pesan untuk melihatnya di sini.';

  @override
  String get savedMediaNoResultsTitle => 'Tidak ada hasil';

  @override
  String get savedMediaNoResultsBody => 'Coba kata pencarian atau filter lain.';

  @override
  String get savedMediaFilterAll => 'Semua';

  @override
  String get savedMediaFilterImages => 'Gambar';

  @override
  String get savedMediaFilterVideos => 'Video';

  @override
  String get savedMediaFilterAudio => 'Audio';

  @override
  String get savedMediaFilterGifs => 'GIF';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'Bagaimana kami harus menyimpan GIF favorit Anda?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'Anda dapat menyimpan GIF favorit sebagai favorit hanya URL atau mengunggahnya ke media tersimpan Anda. Pilih yang sesuai dengan cara Anda menggunakannya. Anda dapat mengubahnya kapan saja di Pengaturan > Lanjutan > Media.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'Favorit hanya URL (default): tersinkronisasi di seluruh perangkat Anda, tanpa unggah, tidak terhitung dalam media tersimpan. Media asli dapat hilang jika host-nya menghapusnya.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'Media yang disimpan: dapat diunggah, ditandai, dicari, dan persisten, tetapi mengurangi batas media tersimpan Anda.';

  @override
  String get gifFavoriteFirstTimeHint => 'Kami hanya akan bertanya sekali.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly => 'Gunakan hanya URL (disarankan)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia => 'Gunakan media yang disimpan';

  @override
  String get favoritesHideConfirmTitle => 'Sembunyikan favorit';

  @override
  String get favoritesHideConfirmDescription =>
      'Ini akan menyembunyikan semua elemen UI terkait favorit, termasuk tombol dan item menu. Favorit Anda yang sudah ada akan tetap tersimpan dan dapat diaktifkan kembali kapan saja dari Pengaturan > Lanjutan > Tampilan.';

  @override
  String get favoritesDirectMessageSubtitle => 'Pesan langsung';

  @override
  String get messagesMediaDisplayGroupTitle => 'Tampilan';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Atur cara pesan, media, dan konten lainnya ditampilkan.';

  @override
  String get messagesMediaMediaGroupTitle => 'Media';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Sesuaikan preferensi ukuran media dan tombol.';

  @override
  String get messagesMediaInputGroupTitle => 'Input';

  @override
  String get messagesMediaInputGroupDescription =>
      'Sesuaikan pengaturan input pesan.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Bilah sisi';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Atur tampilan bilah sisi komunitas.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Sembunyikan saluran yang dibisukan secara default';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Sembunyikan saluran yang dibisukan secara otomatis di bilah sisi saat Anda bergabung dengan komunitas baru';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Sembunyikan saluran yang dibisukan secara default?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Komunitas baru yang kamu ikuti akan otomatis menyembunyikan saluran yang dibisukan. Terapkan juga ke semua komunitas yang sudah kamu ikuti?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Berhenti menyembunyikan saluran yang dibisukan secara default?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Komunitas baru yang kamu ikuti tidak akan lagi otomatis menyembunyikan saluran yang dibisukan. Tampilkan juga saluran yang dibisukan di semua komunitas yang sudah kamu ikuti?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Terapkan ke semua komunitas';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Tampilkan di semua komunitas';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Hanya komunitas baru';

  @override
  String get messagesMediaDisplaySectionTitle => 'Tampilan media';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Atur cara gambar, video, dan media lainnya ditampilkan. Semua media akan diubah ukurannya dan dikonversi. File yang sangat besar yang tidak dapat dikompres menjadi pratinjau tidak akan disematkan terlepas dari pengaturan ini.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Saat diposting sebagai tautan ke chat';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Saat diunggah langsung ke $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Pratinjau tautan';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Atur pratinjau tautan situs web di chat';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Tampilkan sematan dan pratinjau tautan situs web';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reaksi';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Atur reaksi emoji pada pesan';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Tampilkan reaksi emoji di pesan';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Konten spoiler';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Atur cara konten spoiler ditampilkan';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Tampilkan konten spoiler';

  @override
  String get messagesMediaSpoilersOnClickName => 'Saat diklik';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Tampilkan konten spoiler saat diklik';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'Di saluran yang saya moderasi';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Selalu tampilkan konten spoiler di channel tempat Anda memiliki izin \"Kelola Pesan\"';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Selalu';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Selalu tampilkan konten spoiler';

  @override
  String get messagesMediaSizeSectionTitle => 'Preferensi Ukuran Media';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Sesuaikan ukuran tampilan maksimum untuk media yang disematkan dan dilampirkan. Ukuran yang lebih kecil menggunakan lebih sedikit ruang layar, sementara ukuran yang lebih besar menampilkan lebih banyak detail.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Media dari tautan (sematan)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Lampiran yang diunggah';

  @override
  String get messagesMediaSizeCompactName => 'Ringkas (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Ukuran media lebih kecil';

  @override
  String get messagesMediaSizeComfortableName => 'Nyaman (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Ukuran media lebih besar dengan lebih banyak detail';

  @override
  String get messagesMediaGifsSectionTitle => 'Perilaku GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Atur cara GIF dimasukkan ke dalam chat';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Kirim GIF secara otomatis saat dipilih';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Unggahan kamera';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Pilih apakah foto dan video yang diambil dengan kamera dalam aplikasi disimpan di perangkat Anda';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Simpan ke perangkat';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Otomatisasi ekspresi (otomatisasi titik dua)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Atur apa yang muncul di pelengkapan otomatis ekspresi saat Anda mengetik titik dua. Sesuaikan saran yang muncul agar sesuai dengan preferensi Anda.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Tampilkan emoji default di pelengkapan otomatis ekspresi';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Tampilkan emoji kustom di pelengkapan otomatis ekspresi';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Tampilkan stiker di pelengkapan otomatis ekspresi';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'Tampilkan media tersimpan di pelengkapan otomatis ekspresi';

  @override
  String get accessibilitySaturationTitle => 'Saturasi';

  @override
  String get accessibilityVisualGroupTitle => 'Visual';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Selalu garis bawahi tautan';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Tampilkan teks alternatif pada gambar';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Tampilkan teks alternatif di bawah gambar jika tersedia.';

  @override
  String get accessibilityDimStrikethroughTextLabel => 'Redupkan teks coret';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'Pratinjau pesan DM';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Mode pratinjau pesan DM';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Semua pesan';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Tampilkan pratinjau pesan untuk semua percakapan DM';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Hanya DM belum dibaca';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Hanya tampilkan pratinjau pesan untuk DM dengan pesan yang belum dibaca';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Tidak ada';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Jangan tampilkan pratinjau pesan di daftar DM';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Pembaca layar';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Atur cara $productName bekerja dengan pembaca layar.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Umumkan pesan baru';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Biarkan pembaca layar mengumumkan pesan baru yang masuk di saluran yang sedang dibuka. Suara notifikasi tidak terpengaruh.';

  @override
  String get accessibilityTtsGroupTitle => 'Teks ke suara';

  @override
  String get accessibilityTtsGroupDescription =>
      'Pilih kecepatan untuk teks yang dibacakan.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Kecepatan putar ucapan';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Putar contoh';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Senyapkan contoh';

  @override
  String get accessibilityPreviewButtonLabel => 'Tombol pratinjau';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Begini tampilan tautan: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Pratinjau Pengguna';

  @override
  String get accessibilityKeyboardGroupTitle => 'Papan ketik';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Tampilkan cincin fokus di area teks chat';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Tombol Escape keluar dari mode keyboard';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Tampilkan pintasan menu konteks';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Konfirmasi sebelum memulai panggilan';

  @override
  String get accessibilityAnimationGroupTitle => 'Animasi';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Gerakan yang dikurangi aktif, jadi animasi konten dijeda secara default. Anda masih dapat mengaktifkan kembali salah satu animasi ini agar tetap diputar.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => 'Putar emoji animasi';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Putar GIF secara otomatis';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Putar GIF secara otomatis saat $productName dalam fokus';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Diputar meskipun gerakan dikurangi.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Dijeda karena gerakan dikurangi. Aktifkan untuk tetap memutar emoji animasi.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Dijeda karena gerakan dikurangi. Aktifkan untuk tetap memutar GIF.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Animasi stiker';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Preferensi animasi stiker';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Selalu animasikan';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Stiker akan selalu bergerak';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animasikan saat interaksi';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Stiker akan beranimasi saat kamu menekannya';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Stiker akan beranimasi saat kamu mengarahkan kursor atau berinteraksi dengannya';

  @override
  String get accessibilityStickerNeverAnimateName => 'Jangan animasikan';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Stiker tidak akan pernah beranimasi';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Selalu dianimasikan meskipun gerakan dikurangi.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Gerakan yang dikurangi membatasi stiker untuk menganimasikan interaksi. Pilih selalu menganimasikan untuk menimpa.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'Defaultnya adalah animasi saat interaksi di perangkat seluler untuk menghemat baterai.';

  @override
  String get accessibilityMotionGroupTitle => 'Gerakan';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Sinkronkan pengaturan kurangi gerakan dengan sistem';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Gunakan preferensi gerakan yang dikurangi dari sistem perangkat ini, atau sesuaikan di bawah.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Kurangi gerakan';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Nonaktifkan animasi dan transisi. Saat ini mengikuti pengaturan sistemmu.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Nonaktifkan animasi dan transisi di seluruh aplikasi.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Emoji animasi, GIF, dan stiker tetap dalam kendalimu di tab Animasi.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Mulai panggilan?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Yakin ingin memulai panggilan ini?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Mulai panggilan';

  @override
  String get accessibilityTtsSampleDescription =>
      'Dengarkan contoh baris yang diucapkan dengan kecepatan pilihan Anda.';

  @override
  String get accessibilityTtsSampleText =>
      'Dok, saya dari masa depan. Saya datang ke sini dengan mesin waktu yang kamu ciptakan. Sekarang, saya butuh bantuanmu untuk kembali ke tahun 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Sintesis ucapan tidak tersedia di perangkat ini.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Pemutaran ucapan gagal. Coba lagi, atau periksa apakah output audio berfungsi.';

  @override
  String get ttsSubstitutionUnknownUser => 'pengguna tidak dikenal';

  @override
  String get ttsSubstitutionUnknownRole => 'peran tidak diketahui';

  @override
  String get ttsSubstitutionUnknownChannel => 'saluran tidak dikenal';

  @override
  String get ttsSubstitutionCodeBlock => 'blok kode';

  @override
  String get ttsSubstitutionSpoiler => 'spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'garis miring $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName berkata: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'Membalas $replyAuthorName, $authorName berkata: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName oleh $description';
  }

  @override
  String get ttsSentSticker => 'mengirim stiker';

  @override
  String get ttsSentAttachment => 'mengirim lampiran';

  @override
  String ttsSentAttachments(int count) {
    return 'terkirim $count lampiran';
  }

  @override
  String get ttsSentEmbed => 'mengirimkan sematan';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author mengirim $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Mengirim lampiran';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username menyematkan pesan ke saluran ini.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username menambahkan $userName ke grup.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username menambahkan seseorang ke grup.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username telah keluar dari grup.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username mengeluarkan $userName dari grup.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username mengeluarkan seseorang dari grup.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username mengubah nama saluran menjadi $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username mengubah nama saluran.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username mengubah ikon saluran.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username memulai panggilan.';
  }

  @override
  String get systemCallJoinTheCall => 'Gabung panggilan';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username memulai panggilan yang berlangsung selama $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Anda melewatkan panggilan dari $username yang berlangsung selama $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Anda melewatkan panggilan dari $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'beberapa detik';

  @override
  String get systemCallDurationMinute => 'satu menit';

  @override
  String get systemCallDurationOneYear => '1 tahun';

  @override
  String get systemCallDurationOneMonth => '1 bulan';

  @override
  String get systemCallDurationOneWeek => '1 minggu';

  @override
  String get systemCallDurationOneDay => '1 hari';

  @override
  String get systemCallDurationOneHour => '1 jam';

  @override
  String systemCallDurationYears(int count) {
    return '$count tahun';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count bulan';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count minggu';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count hari';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count jam';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count menit';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Perbarui $productName untuk melihat pesan ini.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Konfirmasi koneksi suara';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Anda sudah terhubung ke saluran suara ini dari $count perangkat lain. Apa yang ingin Anda lakukan?',
      one:
          'Anda sudah terhubung ke saluran suara ini dari $count perangkat lain. Apa yang ingin Anda lakukan?',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Beralih ke perangkat ini';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Gabung saja (pertahankan koneksi lain)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Jangan lakukan apa pun, saya tidak ingin bergabung';

  @override
  String get voiceJoinFailedTitle => 'Tidak dapat Bergabung ke Suara';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Tidak dapat memutuskan sambungan perangkat Anda yang lain. Coba lagi sebentar lagi.';

  @override
  String get voiceChannelJoin => 'Gabung ke saluran suara';

  @override
  String get voiceCallJoin => 'Gabung panggilan';

  @override
  String get voiceChannelJoinConnect => 'Sambungkan ke suara';

  @override
  String get voiceChannelNoConnectPermission =>
      'Kamu tidak memiliki izin untuk bergabung ke saluran suara ini';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Mikrofon, kamera, dan konten berbagi layar dienkripsi ujung ke ujung.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Mikrofon, kamera, dan konten berbagi layar dienkripsi ujung ke ujung.';

  @override
  String get voiceChannelE2eeBroken =>
      'Enkripsi end-to-end tidak tersedia karena ada peserta yang tidak didukung di saluran suara ini.';

  @override
  String get voiceCallE2eeBroken =>
      'Enkripsi end-to-end tidak tersedia karena ada peserta yang tidak didukung dalam panggilan ini.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Klien ini harus diperbarui sebelum bergabung ke panggilan terenkripsi ini.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Mikrofon Anda tidak dapat dimulai. Anda masih dalam panggilan.';

  @override
  String get voiceChannelStatusConnecting => 'Menyambungkan…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Perangkat seluler';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Perangkat desktop';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Komunitas dibisukan';

  @override
  String get voiceParticipantTooltipMuted => 'Dibisukan';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Diredam oleh komunitas';

  @override
  String get voiceParticipantTooltipDeafened => 'Suara masuk dibisukan';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Koneksi: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count peserta',
      one: '$count peserta',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Keluar';

  @override
  String get voiceControlMute => 'Bisukan';

  @override
  String get voiceControlUnmute => 'Buka suara';

  @override
  String get voiceControlDeafen => 'Bisukan suara masuk';

  @override
  String get voiceControlUndeafen => 'Aktifkan suara masuk';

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
  String get voiceControlFlipCamera => 'Balik kamera';

  @override
  String get voiceControlScreenShare => 'Berbagi layar';

  @override
  String get voiceScreenShareNotificationText => 'Membagikan layar Anda.';

  @override
  String get voiceControlDisconnect => 'Putuskan sambungan';

  @override
  String get voiceInChat => 'Dalam obrolan suara';

  @override
  String get voiceConnectionFailed => 'Koneksi gagal';

  @override
  String get voiceConnectionRetry => 'Coba lagi';

  @override
  String get voiceConnectionDismiss => 'Tutup';

  @override
  String get voiceCallControlsSheetLabel => 'Kontrol panggilan suara';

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
  String get voiceConnectionDisconnected => 'Terputus';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Mengukur latensi...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Lompat ke $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Ubah ukuran bilah sisi';

  @override
  String get voiceConnectionTitle => 'Koneksi suara';

  @override
  String get voiceConnectionAdvancedStats => 'Lanjutan';

  @override
  String get voiceShowCallAvatars => 'Tampilkan avatar panggilan';

  @override
  String get voiceShowConnectionId => 'Tampilkan ID koneksi';

  @override
  String get voiceAudioProcessing => 'Pemrosesan audio';

  @override
  String get voiceConnectionSessionSection => 'Sesi';

  @override
  String get voiceConnectionDurationLabel => 'Durasi';

  @override
  String get voiceConnectionParticipantsLabel => 'Peserta';

  @override
  String get voiceConnectionNetworkSection => 'Jaringan';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Jitter';

  @override
  String get voiceConnectionSendLabel => 'Kirim';

  @override
  String get voiceConnectionReceiveLabel => 'Terima';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes m $seconds d';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency md';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter md';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth kbps';
  }

  @override
  String get userAreaMuteMicrophone => 'Bisukan mikrofon';

  @override
  String get userAreaUnmuteMicrophone => 'Aktifkan mikrofon';

  @override
  String get userAreaUserSettings => 'Pengaturan pengguna';

  @override
  String get voiceParticipantMenuViewProfile => 'Lihat profil';

  @override
  String get voiceParticipantMenuReport => 'Laporkan';

  @override
  String get voiceParticipantMenuFocus => 'Fokuskan orang ini';

  @override
  String get voiceParticipantMenuUnfocus => 'Batalkan fokus';

  @override
  String get voiceParticipantMenuCommunityMute => 'Bisukan di komunitas';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Bisukan suara masuk di komunitas';

  @override
  String get voiceParticipantMenuUserVolume => 'Volume pengguna';

  @override
  String get voiceParticipantMenuStreamVolume => 'Volume streaming';

  @override
  String get voiceParticipantMenuStopStreaming => 'Hentikan streaming';

  @override
  String get voiceControlChat => 'Obrolan';

  @override
  String get voiceCallViewModeLabel => 'Lihat';

  @override
  String get voiceCallViewModeGrid => 'Kisi';

  @override
  String get voiceCallViewModeFocus => 'Fokus';

  @override
  String get voicePanelSettingsSectionTitle => 'Pengaturan suara';

  @override
  String get voicePanelUseEarpieceLabel => 'Gunakan gagang telepon';

  @override
  String get voiceOutputRouteSpeaker => 'Pengeras suara';

  @override
  String get voiceOutputRouteEarpiece => 'Gagang telepon';

  @override
  String get voiceOutputRouteHeadset => 'Headphone';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Ubah output audio';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Tampilkan video saja';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Tampilkan hanya peserta yang menyalakan kamera.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Tampilkan kamera saya';

  @override
  String get voicePrioritizeSpeakersLabel => 'Prioritaskan pembicara';

  @override
  String get voiceTextChatShow => 'Tampilkan obrolan';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan belum dibaca',
      one: '$count pesan belum dibaca',
    );
    return 'Tampilkan obrolan dengan $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Izin kamera diperlukan untuk video.';

  @override
  String get voiceMicPermissionRequired =>
      'Izinkan akses mikrofon untuk membuka suara di panggilan ini.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Tidak dapat memulai berbagi layar. Coba lagi.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Izin berbagi layar ditolak.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Berbagi layar tidak tersedia di perangkat ini.';

  @override
  String get voiceWatchStream => 'Tonton siaran';

  @override
  String get voiceStopWatching => 'Berhenti menonton';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Berhenti menonton stream saat ini';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Layar penuh';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Keluar dari layar penuh';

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
    return 'Zoom $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Anda sedang siaran';

  @override
  String get voiceOwnScreenShareSubtitle => 'Siaran Anda tayang untuk peserta.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Video dari seseorang yang kamu blokir';

  @override
  String get voiceLiveBadge => 'Langsung';

  @override
  String get dmVoiceViewCall => 'Lihat panggilan';

  @override
  String get dmVoiceCallFullScreen => 'Layar penuh';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Buka panggilan layar penuh';

  @override
  String get dmVoiceStripStatusConnecting => 'Menyambungkan…';

  @override
  String get dmVoiceStripStatusInCall => 'Dalam panggilan';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Panggilan suara';

  @override
  String get dmVoiceCallBarConnecting => 'Menyambungkan…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Panggilan langsung';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Panggilan grup';

  @override
  String get dmVoiceCallBarIssueFallback => 'Masalah suara';

  @override
  String get dmVoiceFullscreenTitle => 'Suara';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Terhubung ke suara';

  @override
  String get notificationsPageTitle => 'Notifikasi';

  @override
  String get notificationsFilterUnreads => 'Belum dibaca';

  @override
  String get notificationsFilterMentions => 'Sebutan';

  @override
  String get notificationsBookmarksTooltip => 'Bookmark';

  @override
  String get notificationsMentionFilterTooltip => 'Filter sebutan';

  @override
  String get notificationsMentionFiltersTitle => 'Filter sebutan';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Sertakan sebutan @everyone dan @here';

  @override
  String get notificationsMentionIncludeRoles => 'Sertakan sebutan peran';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Sertakan semua sebutan komunitas';

  @override
  String get notificationsNoUnreadTitle => 'Tidak ada pesan yang belum dibaca';

  @override
  String get notificationsNoUnreadBody => 'Kamu sudah membaca semuanya.';

  @override
  String get notificationsNoMentionsTitle => 'Tidak ada sebutan terbaru';

  @override
  String get notificationsNoMentionsBody =>
      'Semua @mention Anda akan muncul di sini selama 7 hari.';

  @override
  String get notificationsMentionsEndTitle => 'Kamu sudah mencapai akhir';

  @override
  String get notificationsMentionsEndBody =>
      'Anda telah melihat semua sebutan terbaru Anda. Jangan khawatir, lebih banyak yang akan segera muncul di sini.';

  @override
  String get notificationsJump => 'Lompat';

  @override
  String get notificationsRemoveMentionTooltip => 'Hapus sebutan';

  @override
  String get notificationsViewAllUnread => 'Lihat semua yang belum dibaca';

  @override
  String get notificationsMarkAsRead => 'Tandai sudah dibaca';

  @override
  String get notificationsExpand => 'Perluas';

  @override
  String get notificationsCollapse => 'Ciutkan';

  @override
  String get notificationsMessageUnavailable => 'Pesan ini tidak dapat dimuat.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author menyebut Anda di $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author membalas Anda di $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author menyebut Anda:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author membalas Anda:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Kirim balasan';

  @override
  String get notificationsRecentActivity => 'Aktivitas terbaru';

  @override
  String get notificationsRemoveNotification => 'Hapus notifikasi';

  @override
  String characterCounterRemaining(int remaining) {
    return 'Sisa $remaining karakter';
  }

  @override
  String get characterCounterTooLong => 'Pesan terlalu panjang';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Pesan dapat berisi hingga $maxLengthString karakter. Persingkat pesan ini untuk mengirimnya.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining karakter tersisa. Dapatkan $productName untuk menulis hingga $premiumMaxLength karakter.';
  }

  @override
  String get chatMessageFailedToSend => 'Gagal mengirim pesan';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Gagal mengirim pesan. Ketuk untuk opsi.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Pesan Anda tidak dapat terkirim. Ini biasanya karena Anda tidak berbagi komunitas dengan penerima atau penerima hanya menerima pesan langsung dari teman. Anda mungkin juga perlu menyesuaikan pengaturan privasi pesan langsung Anda sendiri di $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Pesanmu tidak dapat dikirim. Kamu perlu mengklaim akunmu untuk mengirim pesan langsung.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Pesanmu tidak dapat dikirim. Kamu perlu mengklaim akunmu untuk mengirim pesan.';

  @override
  String get chatSendFailureContentBlocked =>
      'Pesanmu tidak dapat dikirim karena ditandai oleh sistem keamanan kami. Jika menurutmu ini keliru, silakan hubungi dukungan.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Pesanmu tidak dapat dikirim karena ditandai oleh sistem keamanan kami. Jika menurutmu ini keliru, silakan hubungi administrator instance ini.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Pesan Anda tidak dapat terkirim karena berisi emoji atau stiker dewasa yang tidak diizinkan dalam konteks ini.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Hanya Anda yang dapat melihat pesan ini.';

  @override
  String get chatClientSystemDismiss => 'Tutup';

  @override
  String get privacyDashboardCommunicationSection => 'Komunikasi';

  @override
  String get privacyDashboardProfilePrivacySection => 'Privasi profil';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Teman & pesan langsung';

  @override
  String get privacyDashboardActivitySharingSection => 'Berbagi aktivitas';

  @override
  String get privacyDashboardSensitiveContentSection => 'Konten sensitif';

  @override
  String get privacyDashboardDataExportSection => 'Ekspor data';

  @override
  String get privacyDashboardDataDeletionSection => 'Penghapusan data';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Siapa yang dapat melihat profil lengkapmu';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Teman dan semua komunitas';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Profil lengkapmu bisa dilihat oleh teman dan siapa pun di komunitasmu';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Hanya teman dan komunitas kecil';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Profil lengkapmu bisa dilihat oleh teman dan anggota komunitasmu yang punya 200 anggota atau kurang';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Hanya teman';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Profil lengkapmu hanya bisa dilihat oleh temanmu';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Permintaan pertemanan';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Semua orang';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Teman dari teman';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Anggota komunitas';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Pesan langsung';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Izinkan pesan langsung dari anggota komunitas';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Izinkan pesan langsung dari bot komunitas';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Panggilan masuk';

  @override
  String get privacyDashboardAllowedCallers => 'Penelepon yang diizinkan';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Blokir semua panggilan masuk';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Izinkan hanya teman yang menelepon Anda (disarankan)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Izinkan teman dan grup tambahan yang Anda pilih';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Izinkan siapa saja menelepon Anda, bahkan orang asing';

  @override
  String get privacyDashboardAdditionalGroups => 'Grup Tambahan';

  @override
  String get privacyDashboardRingBehavior => 'Perilaku dering';

  @override
  String get privacyDashboardSilentCalls => 'Panggilan senyap dari semua orang';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Siapa yang bisa menambahkanmu ke obrolan grup';

  @override
  String get privacyDashboardAllowedInvites => 'Undangan yang diizinkan';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Jangan biarkan siapa pun menambahkan Anda ke obrolan grup tanpa bertanya';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Izinkan hanya teman untuk menambahkan Anda tanpa meminta (disarankan)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Izinkan teman plus grup tambahan untuk menambahkan Anda';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Izinkan siapa saja menambahkan Anda ke chat grup tanpa bertanya';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Aktivitas suara di Aktif sekarang';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Bagikan aktivitas suaramu dengan teman';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Bagikan aktivitas suara dengan semua teman?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Berhenti membagikan aktivitas suara dengan semua teman?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Kamu akan mulai membagikan aktivitas suaramu dengan semua temanmu, termasuk teman baru nanti. Ini mengirim pembaruan ke mereka semua dan baru bisa diubah lagi setelah 24 jam.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Kamu akan berhenti membagikan aktivitas suaramu dengan semua temanmu, termasuk teman baru nanti. Ini mengirim pembaruan ke mereka semua dan baru bisa diubah lagi setelah 24 jam.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Ya, bagikan dengan semua teman';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Ya, berhenti berbagi';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Tersedia lagi dalam $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Berbagi aktivitas suara telah diperbarui';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Tidak dapat memperbarui berbagi aktivitas suara sekarang';

  @override
  String get privacyDashboardDataExportDesc =>
      'Buat arsip data akunmu yang dapat diunduh, termasuk pesan dan URL lampiran. Kebanyakan orang memilih semuanya, tetapi kamu bisa mempersempit cakupannya di bawah.';

  @override
  String get privacyDashboardExportMyData => 'Ekspor data saya';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Hapus permanen pesan yang kamu kirim di DM, DM grup, dan komunitas. Proses ini berjalan di latar belakang, dan kamu akan menerima DM setelah selesai.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Hapus pesan saya';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Izinkan pesan langsung dari anggota komunitas?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Blokir pesan langsung dari anggota komunitas?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Izinkan bot mengirimimu pesan langsung?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Blokir bot agar tidak mengirimi kamu pesan langsung?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Apakah kamu juga ingin mengizinkan pesan langsung dari anggota komunitas yang sudah kamu ikuti?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Apakah kamu juga ingin memblokir pesan langsung dari anggota komunitas yang sudah kamu ikuti?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Apakah kamu juga ingin mengizinkan bot dari komunitas yang sudah kamu ikuti mengirimimu pesan langsung?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Apakah Anda juga ingin memblokir bot dari komunitas yang ada?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Anda juga dapat mengubah setelan ini per komunitas dengan menekan lama nama komunitas dan memilih Setelan Privasi.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Izinkan untuk semua komunitas';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Blokir untuk semua komunitas';

  @override
  String get privacyDashboardDmConfirmSkip => 'Lewati langkah ini';

  @override
  String get privacyDashboardDataRequestGoBack => 'Kembali';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Ekspor data saya';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Hapus pesan saya';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Kami akan memproses ini sesegera mungkin. Kamu akan menerima email saat arsipmu siap.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Kami akan memproses ini sesegera mungkin. Kamu akan menerima DM dari kami setelah selesai.';

  @override
  String get privacyDashboardDataRequestScopeTitle =>
      'Apa yang akan disertakan';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Semua';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Ekspor semua pesan yang pernah kamu kirim, ditambah semua pengaturan akun, keanggotaan, dan metadatamu.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Pilihan khusus';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Pilih jenis percakapan, komunitas, dan rentang waktu yang akan disertakan dalam arsip.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Pilih apa yang akan disertakan';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Pilih jenis percakapan yang ingin dibersihkan.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Hanya tempat yang tidak bisa saya akses lagi';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Hanya hapus pesan dari komunitas dan DM grup tempat kamu sudah keluar atau dikeluarkan.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Percakapan mana';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Pilih jenis percakapan yang ingin kamu sertakan.';

  @override
  String get privacyDashboardDataRequestKindDms => 'DM terbuka';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'DM yang ditutup';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'DM grup';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Komunitas';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Komunitas mana';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Filter komunitas';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Sertakan semua kecuali yang dipilih';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Hanya yang dipilih';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Kamu belum bergabung dengan komunitas mana pun.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Rentang waktu';

  @override
  String get privacyDashboardDataRequestDateMode => 'Rentang waktu';

  @override
  String get privacyDashboardDataRequestAllTime => 'Sepanjang waktu';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Rentang khusus';

  @override
  String get privacyDashboardDataRequestStartDate => 'Tanggal mulai';

  @override
  String get privacyDashboardDataRequestEndDate => 'Tanggal akhir';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Biarkan salah satu kolom kosong agar ujung rentang itu tidak dibatasi.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Pilih setidaknya satu jenis percakapan untuk disertakan.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Tanggal mulai harus sebelum tanggal berakhir.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'Tinjau dan konfirmasi';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Kami akan membuat arsip yang dapat diunduh berisi semua pesan yang pernah kamu kirim dan mengirimimu email setelah siap. Tautan unduhan di email tersebut akan kedaluwarsa setelah 7 hari.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Kami akan membuat arsip yang dapat diunduh sesuai filter di bawah dan mengirimimu email setelah siap. Tautan unduhan di email tersebut akan kedaluwarsa setelah 7 hari.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Hapus permanen pesan yang cocok dengan filter di bawah. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Setelah ini dimulai, tidak ada cara untuk memulihkannya. Kami akan mengirimi kamu DM setelah selesai.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Minta ekspor';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Hapus pesan';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Cakupan';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Percakapan';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Komunitas';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Rentang waktu';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Tidak ada';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Mulai $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Sampai $end';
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
      other: '$count komunitas',
      one: '$count komunitas',
    );
    return 'Semua kecuali $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komunitas',
      one: '$count komunitas',
    );
    return 'Hanya $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Pesan langsung yang terbuka';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Pesan langsung yang ditutup';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Pesan langsung (terbuka dan tertutup)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'DM grup';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Komunitas';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours jam',
      one: '$hours jam',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
      one: '$minutes menit',
    );
    return '$_temp0 dan $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours jam',
      one: '$hours jam',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
      one: '$minutes menit',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds detik',
      one: '$seconds detik',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed => 'Gagal memuat setelan privasi';

  @override
  String get privacyDashboardRetry => 'Coba lagi';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Gagal menyimpan setelan konten sensitif.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Gagal menyelesaikan permintaan.';

  @override
  String get chatMessageDeleteFailed => 'Hapus Pesan Gagal';

  @override
  String get chatMessageAddReaction => 'Tambahkan reaksi';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint =>
      'Ketuk dua kali pesan untuk bereaksi dengan';

  @override
  String get doubleTapEditHint =>
      'Ketuk dua kali pesan Anda sendiri untuk mengeditnya';

  @override
  String get doubleTapReactionEdit => 'Edit';

  @override
  String get doubleTapReactionEditTitle => 'Ubah default';

  @override
  String get doubleTapReactionEditSubtitle => 'Pilih emoji ketuk dua kali';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gestur';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Atur ketuk dua kali dan geser pada pesan.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Emoji reaksi';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Digunakan saat ketuk dua kali diatur untuk menambahkan reaksi.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Tindakan ketuk dua kali';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Tambahkan reaksi';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Menambahkan emoji ketuk dua kali default Anda sebagai reaksi.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Edit pesan';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Membuka editor pada pesan yang Anda kirim. Pesan lain tidak terpengaruh.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Tidak ada';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Ketuk dua kali dinonaktifkan.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Geser dari kanan ke kiri';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Geser untuk membalas';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Geser pesan untuk membalas, dan tahan untuk mengedit pesan Anda sendiri.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Tampilkan detail saluran';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Geser pesan atau ketuk header saluran untuk membuka detail saluran di panel samping.';

  @override
  String get chatMessageEdit => 'Edit pesan';

  @override
  String get chatMessageReply => 'Balas';

  @override
  String get notificationReplyPlaceholder => 'Pesan';

  @override
  String get notificationReplyFailed => 'Tidak dapat mengirim balasan';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Pesan';

  @override
  String get notificationChannelDirectMessages => 'Pesan langsung';

  @override
  String get notificationChannelForumPosts => 'Postingan forum baru';

  @override
  String get notificationChannelMessagesSilent => 'Pesan tanpa suara';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Pesan langsung tanpa suara';

  @override
  String get notificationChannelDescription => 'Pesan dan peringatan';

  @override
  String get notificationNewMessageFallback => 'Pesan baru';

  @override
  String get notificationLocalUserName => 'Saya';

  @override
  String get notificationGroupDmTitle => 'DM grup';

  @override
  String get notificationUnknownSender => 'Tidak diketahui';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Attachment: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker: $name';
  }

  @override
  String get chatMessageForward => 'Teruskan';

  @override
  String get forwardMessageTitle => 'Teruskan pesan';

  @override
  String get forwardSearchHint => 'Cari channel atau DM';

  @override
  String get forwardDirectMessagesSection => 'Pesan langsung';

  @override
  String get forwardCommentHint => 'Tambah komentar (opsional)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Kirim ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Tidak ada saluran yang ditemukan';

  @override
  String get forwardSuccessToast => 'Pesan diteruskan';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Komentar tidak tersedia karena saluran yang dipilih mengaktifkan mode lambat.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Menunggu mode lambat di satu atau beberapa saluran yang dipilih berakhir.';

  @override
  String get slowmodeRateLimitedTitle => 'Mode lambat aktif';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Mode lambat aktif — tunggu $duration sebelum mengirim pesan lagi.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Unggah langsung dinonaktifkan selama mode lambat.';

  @override
  String get shareMediaTitle => 'Bagikan ke';

  @override
  String get shareMediaMessageHint => 'Tambahkan pesan opsional…';

  @override
  String get shareMediaSendButton => 'Kirim';

  @override
  String get shareMediaSuccessToast => 'Media dibagikan';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Dibagikan ke $count tujuan';
  }

  @override
  String get shareMediaFailedToast => 'Gagal membagikan media';

  @override
  String get forwardDestinationNoSendPermission =>
      'Anda tidak dapat mengirim pesan di sini';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Anda tidak dapat menyematkan tautan di sini';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Anda tidak dapat melampirkan file di sini';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Pengiriman pesan dinonaktifkan di komunitas ini';

  @override
  String get forwardDestinationTimedOut =>
      'Anda sedang dibisukan di komunitas ini';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Slowmode - tunggu $remaining';
  }

  @override
  String get chatMessageCopyText => 'Salin pesan';

  @override
  String get chatMessageCopyEmbedText => 'Salin Teks Sematan';

  @override
  String get chatMessageTranslate => 'Terjemahkan';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Diterjemahkan dari $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Lihat aslinya';

  @override
  String get chatMessageSeeTranslation => 'Lihat terjemahan';

  @override
  String get chatMessageTranslating => 'Menerjemahkan…';

  @override
  String get chatMessageTranslateFailed =>
      'Tidak dapat menerjemahkan pesan ini.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Terjemahan tidak tersedia di perangkat ini.';

  @override
  String get chatMessageSpeak => 'Ucapkan pesan';

  @override
  String get chatMessageStopSpeaking => 'Hentikan pembacaan';

  @override
  String get chatMessagePin => 'Sematkan pesan';

  @override
  String get chatMessageUnpin => 'Lepas sematan pesan';

  @override
  String get chatMessageUnpinIt => 'Lepas sematan';

  @override
  String get chatMessageBookmark => 'Simpan pesan ke bookmark';

  @override
  String get chatMessageRemoveBookmark => 'Hapus bookmark';

  @override
  String get chatMessageMarkAsUnread => 'Tandai sebagai belum dibaca';

  @override
  String get chatMessageCopyMessageLink => 'Salin tautan pesan';

  @override
  String get chatMessageOpenLink => 'Buka tautan';

  @override
  String get chatMessageCopyLink => 'Salin tautan';

  @override
  String get chatMessageCopyMessageId => 'Salin ID pesan';

  @override
  String get chatMessageViewReactions => 'Lihat reaksi';

  @override
  String get chatMessageRemoveAllReactions => 'Hapus semua reaksi';

  @override
  String get chatMessageDebug => 'Pesan debug';

  @override
  String get messageAlertNote => 'Catatan';

  @override
  String get messageAlertTip => 'Tips';

  @override
  String get messageAlertImportant => 'Penting';

  @override
  String get messageAlertWarning => 'Peringatan';

  @override
  String get messageAlertCaution => 'Perhatian';

  @override
  String get chatMessageDebugSheetTitle => 'Pesan debug';

  @override
  String get chatMessageDebugCopyJson => 'Salin JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON pesan disalin ke papan klip';

  @override
  String get chatReactionsSheetTitle => 'Reaksi';

  @override
  String get chatReactionsSheetEmpty => 'Belum ada yang bereaksi dengan ini.';

  @override
  String get chatReactionAddFailed => 'Gagal menambahkan reaksi';

  @override
  String get chatReactionRemoveFailed => 'Gagal menghapus reaksi';

  @override
  String get chatMessageReport => 'Laporkan pesan';

  @override
  String get reportFlowTitleMessage => 'Laporkan pesan';

  @override
  String get reportFlowTitleUserProfile => 'Laporkan profil';

  @override
  String get reportFlowTitleCommunity => 'Laporkan komunitas';

  @override
  String get reportFlowSummaryTitle => 'Periksa laporanmu';

  @override
  String get reportFlowSummarySubtitle =>
      'Pastikan ini sudah benar sebelum kamu mengirimnya.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Laporkan hanya hal yang kamu yakini dengan jujur melanggar aturan. Penyalahgunaan laporan bertentangan dengan $guidelines kami.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'panduan komunitas';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Laporkan hanya hal yang kamu yakini dengan jujur melanggar aturan, dan mohon jangan mengirim laporan yang sama dua kali.';

  @override
  String get reportFlowSelectedMessage => 'Pesan yang kamu laporkan';

  @override
  String get reportFlowSelectedPerson => 'Orang yang kamu laporkan';

  @override
  String get reportFlowSelectedCommunity => 'Komunitas yang kamu laporkan';

  @override
  String get reportFlowReportCategory => 'Jawabanmu';

  @override
  String get reportFlowSubmit => 'Kirim laporan';

  @override
  String get reportFlowBack => 'Kembali';

  @override
  String get reportFlowNext => 'Berikutnya';

  @override
  String get reportFlowDone => 'Selesai';

  @override
  String get reportFlowThankYouTitle => 'Laporan terkirim';

  @override
  String get reportFlowThankYouNoReportTitle =>
      'Terima kasih telah menandainya';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Tim Keamanan $productName akan meninjau laporanmu. Kami tidak akan mengungkapkan bahwa laporan itu berasal darimu.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Administrator instance ini akan meninjau laporanmu. Kami tidak akan mengungkapkan bahwa laporan itu berasal darimu.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Terima kasih sudah memberi tahu kami. Hal ini saja tidak melanggar aturan kami, jadi kami tidak mengirim laporan. Jika ini menargetkan seseorang atau menggunakan hinaan, laporkan lagi dan pilih “Konten yang kasar atau berbahaya”.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Terima kasih sudah memberi tahu kami. Hal ini saja tidak melanggar aturan kami, jadi kami tidak mengirim laporan.';

  @override
  String get reportFlowMoreYouCanDo => 'Pilihanmu';

  @override
  String reportFlowBlockName(String name) {
    return 'Blokir $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Menyembunyikan pesan mereka dan mencegah mereka mengirim pesan kepadamu';

  @override
  String get reportFlowBlockButton => 'Blokir';

  @override
  String get reportFlowBlockedButton => 'Diblokir';

  @override
  String get reportFlowUrgentBanner =>
      'Jika seseorang berada dalam bahaya mendesak, hubungi layanan darurat setempat terlebih dahulu.';

  @override
  String get reportFlowLoadFailed => 'Tidak dapat memuat formulir laporan.';

  @override
  String get reportFlowTryAgain => 'Coba lagi';

  @override
  String get reportFlowOutdated => 'Formulir laporan berubah. Mulai lagi.';

  @override
  String get reportFlowAlreadyReported => 'Kamu sudah melaporkan pesan ini.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Kamu sudah melaporkan profil ini hari ini.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Kamu sudah melaporkan komunitas ini.';

  @override
  String get reportFlowRateLimited =>
      'Kamu mengirim laporan terlalu cepat. Coba lagi nanti.';

  @override
  String get reportFlowSubmitFailed => 'Laporanmu tidak terkirim. Coba lagi.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Klaim akunmu dan verifikasi emailmu untuk mengirim laporan.';

  @override
  String get chatMessageSuppressEmbeds => 'Sembunyikan sematan';

  @override
  String get chatMessageUnsuppressEmbeds => 'Tampilkan sematan';

  @override
  String get chatMessageDelete => 'Hapus pesan';

  @override
  String get chatMessageDeleteConfirmTitle => 'Hapus pesan';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Apakah Anda yakin ingin menghapus pesan ini?';

  @override
  String get chatMessageDeleteAttachment => 'Hapus lampiran';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Apakah Anda yakin ingin menghapus lampiran ini?';

  @override
  String get chatMessageEditAttachmentAltText => 'Edit teks alternatif';

  @override
  String get chatMessageMore => 'Lainnya';

  @override
  String get chatEditingMessage => 'Mengedit pesan';

  @override
  String get chatReplyOriginalDeleted => 'Pesan asli telah dihapus';

  @override
  String get chatReplyOriginalFailedToLoad => 'Pesan asli gagal dimuat';

  @override
  String get chatReplyAttachedMedia => 'Pesan berisi media terlampir';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan diblokir',
      one: '$count pesan diblokir',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan spam potensial',
      one: '$count pesan spam potensial',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Balasan disembunyikan karena penulis asli diblokir.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Balasan disembunyikan karena penulis asli ditandai sebagai spammer.';

  @override
  String get devMarkAsSpamLocally => 'Tandai sebagai spam secara lokal';

  @override
  String get devIgnoreSpamFlag => 'Abaikan tanda spam';

  @override
  String get chatMessagesLoadError => 'Tidak dapat memuat pesan.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Pesan gagal dimuat';

  @override
  String get chatReplyMentionOverrideTitle => 'Timpa preferensi sebutan?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname lebih suka disebut dengan @sebutan saat dibalas. Tetap kirim tanpa sebutan?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname lebih suka balasan tanpa @sebutan. Tetap kirim dengan sebutan?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Abaikan preferensi';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Klik untuk menonaktifkan notifikasi ke pengguna yang kamu balas.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Klik untuk mengaktifkan notifikasi ke pengguna yang kamu balas.';

  @override
  String get chatReplyMentionAccessibilityLabel =>
      'Sebut pengguna yang dibalas';

  @override
  String get chatReplyMentionOn => 'AKTIF';

  @override
  String get chatReplyMentionOff => 'NONAKTIF';

  @override
  String chatReplyingTo(String authorName) {
    return 'Membalas $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Diteruskan dari $source';
  }

  @override
  String get chatForwardedLabel => 'Diteruskan';

  @override
  String get chatForwardedFromLabel => 'Diteruskan dari';

  @override
  String get chatReplyCancel => 'Batalkan balasan';

  @override
  String get chatEditMessageHint => 'Edit pesan';

  @override
  String get chatEditNoChanges => 'Tidak ada perubahan untuk disimpan';

  @override
  String get chatEditFailed => 'Pesanmu gagal diperbarui';

  @override
  String get chatEditFailedEditAgain => 'Edit lagi';

  @override
  String get chatChannelNotReady =>
      'Saluran ini belum siap. Coba lagi sebentar lagi.';

  @override
  String get chatMessageEdited => '(diedit)';

  @override
  String get chatMessageSilent => 'Ini adalah pesan @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Hari ini pukul $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Kemarin pukul $time';
  }

  @override
  String get mediaViewerImagePreview => 'Pratinjau gambar';

  @override
  String get mediaViewerClose => 'Tutup penampil media';

  @override
  String get mediaViewerOpenInBrowser => 'Buka di browser';

  @override
  String get mediaViewerOptions => 'Opsi media';

  @override
  String get mediaViewerCopyLink => 'Salin tautan';

  @override
  String get mediaViewerForward => 'Teruskan';

  @override
  String get mediaViewerZoomIn => 'Perbesar';

  @override
  String get mediaViewerZoomOut => 'Perkecil';

  @override
  String get mediaViewerPreviousAttachment => 'Lampiran sebelumnya';

  @override
  String get mediaViewerNextAttachment => 'Lampiran berikutnya';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Lampiran $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Tutup';

  @override
  String get videoPlayerPlay => 'Putar';

  @override
  String get videoPlayerPause => 'Jeda';

  @override
  String get videoPlayerVolume => 'Volume';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Kecepatan putar ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Layar penuh';

  @override
  String get chatAttachmentVideoToggleControls => 'Beralih kontrol video';

  @override
  String get chatAttachmentVideoMute => 'Bisukan video';

  @override
  String get chatAttachmentVideoUnmute => 'Buka suara video';

  @override
  String get chatAttachmentVideoPlay => 'Putar video';

  @override
  String get chatAttachmentVideoPause => 'Jeda video';

  @override
  String get chatAttachmentVideoProgress => 'Progres video';

  @override
  String get chatVideoPlaybackFailed => 'Tidak dapat memutar video ini.';

  @override
  String get chatImageCouldNotLoad => 'Tidak dapat memuat gambar ini.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Beri tahu pengguna dengan peran ini yang memiliki izin untuk melihat saluran ini.';

  @override
  String get composerAutocompleteSuggestions => 'Saran';

  @override
  String get composerAutocompleteCommandsHeading => 'Perintah';

  @override
  String get composerAutocompleteChoicesHeading => 'Pilihan';

  @override
  String get composerAutocompleteOptionalArgumentsHeading => 'Argumen opsional';

  @override
  String get composerAutocompleteMediaHeading => 'Media';

  @override
  String get composerAutocompleteStickersHeading => 'Stiker';

  @override
  String get composerAutocompleteEmojisHeading => 'Emoji';

  @override
  String get composerAutocompleteGifsHeading => 'GIF';

  @override
  String get composerAutocompleteNoGifs => 'Tidak ada GIF yang ditemukan';

  @override
  String get composerCommandShrugDescription =>
      'Menambahkan ¯\\_(ツ)_/¯ ke pesanmu.';

  @override
  String get composerCommandTableflipDescription =>
      'Menambahkan (╯°□°)╯︵ ┻━┻ ke pesanmu.';

  @override
  String get composerCommandUnflipDescription =>
      'Menambahkan ┬─┬ ノ( ゜-゜ノ) ke pesanmu.';

  @override
  String get composerCommandMeDescription =>
      'Kirim pesan tindakan (ditulis miring).';

  @override
  String get composerCommandSpoilerDescription =>
      'Kirim pesan spoiler (dibungkus dalam tag spoiler).';

  @override
  String get composerCommandTtsDescription => 'Kirim pesan text-to-speech.';

  @override
  String get composerCommandNickDescription =>
      'Ubah nama panggilanmu di komunitas ini.';

  @override
  String get composerCommandKickDescription =>
      'Keluarkan anggota dari komunitas ini.';

  @override
  String get composerCommandBanDescription =>
      'Blokir anggota dari komunitas ini.';

  @override
  String get composerCommandMsgDescription =>
      'Kirim pesan langsung ke pengguna.';

  @override
  String get composerCommandSavedDescription => 'Kirim item media tersimpan.';

  @override
  String get composerCommandStickerDescription => 'Kirim stiker.';

  @override
  String get composerCommandGifDescription => 'Cari dan kirim GIF.';

  @override
  String get composerCommandMemberOption => 'Anggota yang dituju.';

  @override
  String get composerCommandReasonOption => 'Alasan (opsional).';

  @override
  String get composerCommandMessageOption => 'Pesan yang akan dikirim.';

  @override
  String get composerCommandQueryOption => 'Apa yang ingin kamu cari.';

  @override
  String get composerCommandNicknameOption =>
      'Nama panggilan barumu, atau kosongkan untuk mengatur ulang.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Berapa banyak riwayat pesan terbaru anggota yang akan dihapus.';

  @override
  String get composerCommandDeleteMessagesNone => 'Jangan hapus apa pun';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return '$count hari sebelumnya';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => '24 jam terakhir';

  @override
  String get composerCommandOptionRequired =>
      'Opsi ini wajib diisi. Masukkan nilainya.';

  @override
  String get composerCommandClear => 'Hapus perintah';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Kamu mengubah nama panggilanmu di komunitas ini dari **$previousNickname** menjadi **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Pengguna tidak dikenal';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Gagal mengirim pesan ke **$username**. Mungkin mereka menonaktifkan DM atau Anda diblokir.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count lainnya';
  }

  @override
  String get addGuildModalTitle => 'Tambahkan komunitas';

  @override
  String get addGuildModalLandingDescription =>
      'Buat komunitas baru atau gabung ke komunitas yang sudah ada.';

  @override
  String get addGuildCreateCommunity => 'Buat komunitas';

  @override
  String get addGuildJoinCommunity => 'Gabung komunitas';

  @override
  String get addGuildImportDiscordTemplate => 'Impor template Discord';

  @override
  String get addGuildJoinTitle => 'Gabung komunitas';

  @override
  String get addGuildJoinDescription =>
      'Masukkan tautan undangan untuk bergabung ke komunitas.';

  @override
  String get addGuildInviteLinkLabel => 'Tautan undangan';

  @override
  String get addGuildJoinSubmit => 'Gabung komunitas';

  @override
  String get addGuildInviteInvalid =>
      'Undangan ini tidak valid atau telah kedaluwarsa.';

  @override
  String get addGuildCreateTitle => 'Buat komunitas';

  @override
  String get addGuildCreateDescription =>
      'Buat komunitas tempat kamu dan teman-temanmu bisa mengobrol.';

  @override
  String get addGuildCreateNameLabel => 'Nama komunitas';

  @override
  String get addGuildCreateSubmit => 'Buat komunitas';

  @override
  String get addGuildCreateFailed =>
      'Gagal membuat komunitas. Silakan coba lagi.';

  @override
  String get addGuildCreateClaimTitle => 'Klaim akunmu';

  @override
  String get addGuildCreateClaimDescription =>
      'Kamu perlu mengklaim akunmu sebelum bisa membuat komunitas.';

  @override
  String get addGuildCreateVerifyTitle => 'Verifikasi emailmu';

  @override
  String get addGuildCreateVerifyDescription =>
      'Kamu perlu memverifikasi alamat emailmu sebelum bisa membuat komunitas.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Ikon animasi tidak didukung saat membuat komunitas baru. Gunakan gambar statis.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Dengan membuat komunitas, Anda setuju untuk mengikuti dan menjunjung ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Pedoman komunitas $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Instance ini adalah satu komunitas, jadi komunitas tambahan tidak dapat dibuat.';

  @override
  String get addGuildCreateChangeIcon => 'Ubah ikon';

  @override
  String get addGuildCreateIconLabel => 'Ikon komunitas';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Maks 10MB. Rekomendasi: 512×512px';

  @override
  String get addGuildImportDescription =>
      'Tempel URL template Discord untuk mengimpor strukturnya ke komunitas baru.';

  @override
  String get addGuildImportUrlLabel => 'URL template';

  @override
  String get addGuildImportUrlInvalid =>
      'Masukkan URL atau kode template Discord yang valid.';

  @override
  String get addGuildImportFetchFailed =>
      'Gagal mengambil templat komunitas. Templat mungkin tidak ada atau layanan eksternal tidak tersedia.';

  @override
  String get addGuildImportInvalidResponse =>
      'Ini sepertinya bukan respons templat yang valid.';

  @override
  String get addGuildImportTemplateLabel => 'Templat';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount teks, $voiceChannelCount suara, $categoryCount kategori, $roleCount peran';
  }

  @override
  String get addGuildImportRemoveIcon => 'Hapus ikon';

  @override
  String get addGuildImportTemplateInvalid =>
      'Data templat komunitas tidak valid atau rusak.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => 'Hapus semua reaksi';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Apakah Anda yakin ingin menghapus semua reaksi dari pesan ini?';

  @override
  String get chatMessagePinConfirm => 'Sematkan';

  @override
  String get chatMessagePinConfirmDescription =>
      'Sematkan pesan ini ke saluran agar semua orang bisa melihatnya.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Lepas sematan pesan';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Kirim sematan ini kembali ke masa lalu?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username menyematkan $messageLink ke saluran ini. Lihat $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'sebuah pesan';

  @override
  String get systemPinMessageAllPinsLink => 'semua pesan yang disematkan';

  @override
  String get channelPinsEmptyTitle => 'Tidak ada pesan tersemat';

  @override
  String get channelPinsEmptyDescription =>
      'Pesan tersemat akan muncul di sini.';

  @override
  String get channelDetailsFallbackTitle => 'Detail';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Grup pribadi · $count anggota';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Tutup percakapan Anda dengan $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Keluar dari $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Pengaturan saluran';

  @override
  String get channelDetailsGroupSettingsTitle => 'Pengaturan grup';

  @override
  String get channelDetailsDmSettingsTitle => 'Pengaturan DM';

  @override
  String get channelDetailsInvitePeople => 'Undang orang';

  @override
  String get channelDetailsCopyLink => 'Salin tautan';

  @override
  String get channelMenuCopyChannelLink => 'Salin tautan saluran';

  @override
  String get channelMenuCopyRedirectLink => 'Salin tautan pengalihan';

  @override
  String get channelDetailsAddFriendsToGroup => 'Tambahkan teman ke grup';

  @override
  String get channelDetailsGroupInvites => 'Undangan grup';

  @override
  String get channelDetailsEditChannel => 'Edit saluran';

  @override
  String get channelDetailsDeleteChannel => 'Hapus saluran';

  @override
  String get channelSettingsEditCategory => 'Edit kategori';

  @override
  String get channelSettingsTabOverview => 'Ringkasan';

  @override
  String get channelSettingsTabPermissions => 'Izin';

  @override
  String get channelSettingsTabInvites => 'Undangan';

  @override
  String get channelSettingsTabWebhooks => 'Webhook';

  @override
  String get channelSettingsDeleteChannel => 'Hapus saluran';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Apakah Anda yakin ingin menghapus $channelName? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Apakah Anda yakin ingin menghapus $categoryName? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Hapus kategori';

  @override
  String get channelSettingsChannelUpdated => 'Saluran diperbarui';

  @override
  String get channelSettingsChannelName => 'Nama saluran';

  @override
  String get channelSettingsCategoryName => 'Nama kategori';

  @override
  String get channelSettingsMyCategory => 'Kategori saya';

  @override
  String get categoryExpandCategory => 'Perluas kategori';

  @override
  String get categoryCollapseCategory => 'Ciutkan kategori';

  @override
  String get categoryExpandAllCategories => 'Perluas semua kategori';

  @override
  String get categoryCollapseAllCategories => 'Ciutkan semua kategori';

  @override
  String get categoryMuteCategory => 'Bisukan kategori';

  @override
  String get categoryUnmuteCategory => 'Bunyikan kategori';

  @override
  String get categoryCopyCategoryId => 'Salin ID kategori';

  @override
  String get categoryIdCopied => 'ID kategori disalin';

  @override
  String get channelSettingsChannelNamePlaceholder => 'umum';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Topik';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Tambahkan topik ke saluran ini';

  @override
  String get channelSettingsInsertEmoji => 'Sisipkan emoji';

  @override
  String get channelSettingsTopicTooLongTitle =>
      'Topik saluran terlalu panjang.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Persingkat topik dan coba lagi.';

  @override
  String get channelSettingsSlowmode => 'Mode lambat';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Jeda antar pesan. \"$bypassSlowmodePermissionLabel\" dapat melewati ini.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Nonaktif';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds detik';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes menit';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours jam';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute menit';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour jam';
  }

  @override
  String get channelSettingsVoiceQuality => 'Kualitas suara';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Bitrate lebih tinggi = kualitas lebih baik dan penggunaan bandwidth lebih tinggi.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Batas peserta';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Jumlah maksimum anggota yang dapat bergabung sekaligus. 0 berarti tidak terbatas.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count peserta',
      one: '$count peserta',
      zero: '∞ Tanpa batas',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Batas koneksi';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Koneksi aktif maksimum yang dapat dimiliki satu anggota di saluran ini.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count koneksi',
      one: '$count koneksi',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Wilayah suara';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Pilih wilayah suara untuk saluran ini. Otomatis menggunakan wilayah terdekat.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Otomatis';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Tidak dapat memuat wilayah suara';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Coba lagi sebentar lagi.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Timpa pengaturan tingkat $scopeLevel untuk saluran ini. Konten dewasa akan ditampilkan di balik gerbang sebelum masuk.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Ikuti pengaturan';

  @override
  String get channelSettingsMatureContentOn => 'Aktif';

  @override
  String get channelSettingsMatureContentOff => 'Nonaktif';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Tandai saluran ini untuk konten dewasa.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Biarkan saluran ini tidak dibatasi untuk konten dewasa.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Diwariskan dari $inheritedSourceLabel: aktif';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Diwariskan dari $inheritedSourceLabel: nonaktif';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategori';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Komunitas';

  @override
  String get channelSettingsContentWarningToggle =>
      'Tampilkan peringatan konten di saluran ini';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Menyalakan permintaan persetujuan sebelum memasuki saluran ini.';

  @override
  String get channelSettingsContentWarningText => 'Teks peringatan khusus';

  @override
  String get channelSettingsContentWarningDefault =>
      'Ini berisi konten sensitif.';

  @override
  String get channelSettingsUnknownRole => 'Peran tidak diketahui';

  @override
  String get channelSettingsUnknownUser => 'Pengguna tidak dikenal';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides => 'Penggantian akses';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Edit akses untuk $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Kembali ke penggantian';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Konfigurasi akses dasar untuk saluran ini';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Konfigurasi penggantian untuk peran ini';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Konfigurasi penggantian untuk anggota ini';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'Cari izin…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Akses saluran diperbarui';

  @override
  String get channelSettingsPermissionsTitle => 'Kontrol akses';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Saluran ini disinkronkan dengan kategori induk ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Saluran ini tidak disinkronkan dengan kategori induk ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Sinkronkan dengan kategori';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Saluran disinkronkan dengan kategori induk';

  @override
  String get channelSettingsPermissionsAddOverride => 'Tambah penggantian';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Cari peran atau anggota…';

  @override
  String get channelSettingsDeleteInvite => 'Hapus undangan';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Hapus undangan ini? Tidak dapat dibatalkan.';

  @override
  String get channelSettingsCopyInviteCode => 'Salin kode undangan';

  @override
  String get channelSettingsCopyInviteUrl => 'Salin URL undangan';

  @override
  String get channelSettingsWebhookCreated => 'Webhook dibuat';

  @override
  String get channelSettingsWebhookCreateFailed => 'Gagal membuat webhook';

  @override
  String get channelSettingsCreateWebhook => 'Buat webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'Kelola tautan undangan untuk saluran ini.';

  @override
  String get channelSettingsInvitesCreate => 'Buat undangan';

  @override
  String get channelSettingsInvitesEmpty => 'Tidak ada tautan undangan';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Saluran ini belum memiliki tautan undangan. Buat tautan untuk mengundang orang ke saluran ini.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Terjadi error saat memuat tautan undangan untuk saluran ini. Coba lagi.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Kelola webhook masuk yang dapat mengirim pesan ke saluran ini.';

  @override
  String get channelSettingsWebhooksEmpty => 'Tidak ada webhook';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Tidak ada webhook yang dikonfigurasi untuk saluran ini. Buat webhook agar aplikasi eksternal dapat mengirim pesan.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Saluran ini tidak mendukung webhook.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Anda memerlukan izin \"$permission\" untuk melihat dan mengedit webhook untuk saluran ini.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => 'Gagal memuat webhook';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Terjadi error saat memuat webhook untuk saluran ini. Coba lagi.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Dibuat oleh $creator pada $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Unggah gambar';

  @override
  String get channelSettingsWebhooksRemove => 'Hapus';

  @override
  String get channelSettingsWebhooksName => 'Nama';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Nama webhook';

  @override
  String get channelSettingsWebhooksChannel => 'Saluran';

  @override
  String get channelSettingsWebhooksUrl => 'URL webhook';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Salin URL webhook';

  @override
  String get channelSettingsWebhooksDelete => 'Hapus webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Tidak dapat menghapus webhook ini';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Hapus webhook ini? Tindakan ini tidak dapat dibatalkan.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Coba lagi sebentar lagi.';

  @override
  String get channelMenuOpenChat => 'Buka obrolan';

  @override
  String get channelMenuDuplicateChannel => 'Duplikat saluran';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Saluran baru akan memakai izin yang sama dengan $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Saluran suara baru akan memakai izin, batas pengguna, dan bitrate yang sama dengan $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Pindahkan ke kategori';

  @override
  String get channelMenuNoCategory => 'Tanpa kategori';

  @override
  String get channelMoveCategoryFullTitle => 'Kategori penuh';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Kategori ini sudah berisi jumlah maksimum $maxChannelsPerCategory saluran.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Setel ulang status persetujuan konten dewasa';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Hapus pesanmu di saluran ini?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Ini akan menghapus secara permanen semua pesan yang pernah kamu kirim di saluran ini. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Hapus pesan saya';

  @override
  String get channelMenuDeletedYourMessages => 'Pesan Anda telah dihapus';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Tidak dapat menghapus pesanmu';

  @override
  String get channelDetailsSystemMessage => 'Pesan sistem';

  @override
  String get channelDetailsTextChannel => 'Saluran teks';

  @override
  String get channelDetailsVoiceChannel => 'Saluran suara';

  @override
  String get channelDetailsCategory => 'Kategori';

  @override
  String get channelDetailsLinkChannel => 'Tautkan saluran';

  @override
  String get channelDetailsGenericChannel => 'Saluran';

  @override
  String get channelDetailsMutedConversation => 'Percakapan dibisukan';

  @override
  String get channelDetailsUnmutedConversation =>
      'Percakapan dibuka dari senyap';

  @override
  String get channelDetailsMutedChannel => 'Saluran dibisukan';

  @override
  String get channelDetailsUnmutedChannel => 'Saluran dibuka</div>';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Pengaturan notifikasi diperbarui';

  @override
  String get channelDetailsTabMembers => 'Anggota';

  @override
  String get channelDetailsTabPins => 'Sematan';

  @override
  String get channelDetailsActionMute => 'Bisukan';

  @override
  String get channelDetailsActionUnmute => 'Buka suara';

  @override
  String get channelDetailsActionSearch => 'Cari';

  @override
  String get channelDetailsActionMore => 'Lainnya';

  @override
  String get channelDetailsMembersEmptyTitle =>
      'Tidak ada anggota untuk ditampilkan';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Anggota akan muncul di sini setelah data komunitas dimuat.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Kamu tidak dapat melihat anggota';

  @override
  String get memberListPermissionDeniedBody =>
      'Kamu tidak dapat melihat anggota saluran ini di komunitas ini';

  @override
  String get memberListUnavailableTitle => 'Daftar anggota tidak tersedia';

  @override
  String get memberListUnavailableBody =>
      'Daftar anggota sementara tidak tersedia di komunitas ini';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'Pin tidak dapat dimuat';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Anggota dengan izin \"Sematkan Pesan\" dapat menyematkan pesan agar dapat dilihat semua orang.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Anda dapat menyematkan pesan dalam percakapan ini agar dapat dilihat semua orang.';

  @override
  String get channelDetailsPinsEndReached => 'Kamu sudah mencapai akhir';

  @override
  String get channelHeaderPinnedMessages => 'Pesan tersemat';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Pesan yang disematkan, belum dibaca';

  @override
  String get channelHeaderMemberList => 'Daftar anggota';

  @override
  String get channelHeaderInbox => 'Kotak masuk';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Pengaturan notifikasi, dibisukan';

  @override
  String get channelHeaderOpenDetails => 'Buka detail saluran';

  @override
  String get channelDetailsSearchTitle => 'Cari';

  @override
  String get channelDetailsSearchHint => 'Cari pesan';

  @override
  String get channelDetailsSearchFilterFrom => 'Dari';

  @override
  String get channelDetailsSearchFilterHas => 'Berisi';

  @override
  String get channelDetailsSearchFilterIn => 'Di';

  @override
  String get channelDetailsSearchFilterMentions => 'Sebutan';

  @override
  String get channelDetailsSearchFilterMore => 'Lainnya';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktif';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count channel';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count pengguna';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Pengguna';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel =>
      'Filter berdasarkan saluran';

  @override
  String get channelDetailsSearchChannelsHint => 'Cari saluran';

  @override
  String get channelDetailsSearchChannelsEmpty =>
      'Tidak ada saluran yang ditemukan';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Disematkan';

  @override
  String get channelDetailsSearchPinnedTrue => 'Hanya disematkan';

  @override
  String get channelDetailsSearchPinnedFalse => 'Kecualikan yang disematkan';

  @override
  String get channelDetailsSearchClearFilter => 'Hapus';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Jenis penulis';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Tanggal';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Mode tanggal';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Pilih tanggal';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Nama host link';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Nama file berisi';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Ekstensi file';

  @override
  String get channelDetailsSearchContentPoll => 'Polling';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Pesan dengan jajak pendapat';

  @override
  String get channelDetailsSearchContentForward => 'Teruskan';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Pesan diteruskan';

  @override
  String get channelDetailsSearchFilterSort => 'Urutkan';

  @override
  String get channelHeaderSearchFiltersTitle => 'Filter pencarian';

  @override
  String get channelHeaderSearchRecentTitle => 'Pencarian terbaru';

  @override
  String get channelHeaderSearchUsersTitle => 'Pengguna';

  @override
  String get channelHeaderSearchChannelsTitle => 'Saluran';

  @override
  String get channelHeaderSearchValuesTitle => 'Nilai';

  @override
  String get channelHeaderSearchDatesTitle => 'Tanggal';

  @override
  String get channelHeaderSearchDefaultBadge => 'Default';

  @override
  String get channelHeaderSearchClearHistory => 'Hapus';

  @override
  String get channelSearchRemoveRecent => 'Hapus dari pencarian terbaru';

  @override
  String get channelSearchFiltersButton => 'Filter';

  @override
  String get channelSearchFilterMenuTitle => 'Filter hasil';

  @override
  String get channelSearchFilterFromLabel => 'Dari orang tertentu';

  @override
  String get channelSearchFilterMentionsLabel => 'Menyebut orang tertentu';

  @override
  String get channelSearchFilterHasLabel => 'Berisi tautan, file, atau sematan';

  @override
  String get channelSearchFilterInLabel => 'Di saluran tertentu';

  @override
  String get channelSearchFilterDuringLabel => 'Dikirim pada tanggal tertentu';

  @override
  String get channelSearchFilterBeforeLabel =>
      'Dikirim sebelum tanggal tertentu';

  @override
  String get channelSearchFilterAfterLabel =>
      'Dikirim setelah tanggal tertentu';

  @override
  String get channelSearchFilterPinnedLabel => 'Disematkan atau tidak';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Berdasarkan jenis penulis';

  @override
  String get channelSearchDateToday => 'Hari ini';

  @override
  String get channelSearchDateYesterday => 'Kemarin';

  @override
  String get channelSearchTabMessages => 'Pesan';

  @override
  String get channelSearchTabImages => 'Gambar';

  @override
  String get channelSearchTabPins => 'Sematan';

  @override
  String get channelSearchTabLinks => 'Tautan';

  @override
  String get channelSearchTabFiles => 'File';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'pengguna';

  @override
  String get channelHeaderSearchFilterDescMentions => 'pengguna';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'tautan, sematan, gambar, video, suara, file, stiker, …';

  @override
  String get channelHeaderSearchFilterDescBefore =>
      'tanggal atau rentang tanggal';

  @override
  String get channelHeaderSearchFilterDescOn => 'tanggal atau rentang tanggal';

  @override
  String get channelHeaderSearchFilterDescDuring =>
      'tanggal atau rentang tanggal';

  @override
  String get channelHeaderSearchFilterDescAfter =>
      'tanggal atau rentang tanggal';

  @override
  String get channelHeaderSearchFilterDescIn => 'saluran';

  @override
  String get channelHeaderSearchFilterDescPinned => 'benar atau salah';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'pengguna, bot, atau webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'nama host, contohnya example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'bagian dari nama file lampiran';

  @override
  String get channelHeaderSearchFilterDescFileType => 'ekstensi file, mis. png';

  @override
  String get channelHeaderSearchFilterDescSort =>
      'stempel waktu atau relevansi';

  @override
  String get channelHeaderSearchFilterDescOrder => 'naik atau turun';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hasil',
      one: '$countString hasil',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filter berdasarkan pengguna';

  @override
  String get channelDetailsSearchFilterByContent => 'Filter berdasarkan konten';

  @override
  String get channelDetailsSearchSortBy => 'Urutkan hasil berdasarkan';

  @override
  String get channelDetailsSearchIn => 'Cari di';

  @override
  String get channelDetailsSearchEmptyTitle => 'Cari di percakapan ini';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Masukkan teks, penulis, atau filter konten untuk menemukan pesan.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Pesan sedang diindeks';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Coba lagi segera setelah penelusuran selesai mengindeks cakupan ini.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Tidak ada hasil';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Coba istilah atau filter pencarian yang berbeda.';

  @override
  String get channelDetailsMembersOnline => 'Online';

  @override
  String get channelDetailsMembersOffline => 'Offline';

  @override
  String get channelDetailsMemberYou => 'Kamu';

  @override
  String get channelDetailsSearchUsersHint => 'Cari pengguna';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Ketik untuk mencari anggota';

  @override
  String get channelDetailsSearchUsersEmpty =>
      'Tidak ada pengguna yang ditemukan';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Tidak ada pengguna yang tersedia';

  @override
  String get channelDetailsDone => 'Selesai';

  @override
  String get channelDetailsHasFilterPrompt => 'Tampilkan pesan yang berisi:';

  @override
  String get channelDetailsRetry => 'Coba lagi';

  @override
  String get channelDetailsPinnedMessageTitle => 'Pesan yang disematkan';

  @override
  String get channelDetailsSearchResultTitle => 'Hasil Pencarian';

  @override
  String get channelDetailsJumpToMessage => 'Lompat ke pesan';

  @override
  String get channelDetailsUnpinMessage => 'Lepas sematan pesan';

  @override
  String get channelDetailsCopyMessageLink => 'Salin tautan pesan';

  @override
  String get channelDetailsCopyMessageId => 'Salin ID pesan';

  @override
  String get channelDetailsMessageUnpinned => 'Sematan pesan dilepas';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Komunitas saat ini';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'DM saat ini';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Semua komunitas';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'Hanya semua DM';

  @override
  String get channelDetailsSearchScopeAllDms => 'Semua DM';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => 'Hanya DM terbuka';

  @override
  String get channelDetailsSearchScopeOpenDms => 'DM terbuka';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Semua DM + komunitas';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'DM terbuka + komunitas';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Cari hanya di komunitas ini';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Cari hanya di DM ini';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Di semua Komunitas yang sedang Anda ikuti';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Hanya di semua DM yang pernah kamu ikuti';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Di semua DM yang pernah kamu ikuti';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Di semua DM yang sedang Anda buka saja';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Di semua DM yang sedang Anda buka';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Di semua DM yang pernah Anda ikuti + semua Komunitas yang sedang Anda ikuti';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Di semua DM yang sedang Anda buka + semua Komunitas yang sedang Anda ikuti';

  @override
  String get channelDetailsSearchSortNewest => 'Terbaru dulu';

  @override
  String get channelDetailsSearchSortOldest => 'Terlama dulu';

  @override
  String get channelDetailsSearchSortRelevance => 'Paling relevan';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Tampilkan pesan terbaru dulu';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Tampilkan pesan terlama dulu';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Tampilkan pesan paling relevan dulu';

  @override
  String get channelDetailsSearchContentImage => 'Unggah gambar';

  @override
  String get channelDetailsSearchContentVideo => 'Unggahan video';

  @override
  String get channelDetailsSearchContentAudio => 'Unggahan audio';

  @override
  String get channelDetailsSearchContentFile => 'Unggahan file';

  @override
  String get channelDetailsSearchContentLink => 'Tautan';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Pratinjau atau sematan tautan';

  @override
  String get channelDetailsSearchContentSticker => 'Stiker';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Hanya file gambar yang diunggah';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Hanya file video yang diunggah';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Hanya file audio yang diunggah';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Lampiran apa pun yang diunggah';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL yang diketik di teks pesan';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Pratinjau tautan dan sematan kaya, bukan unggahan';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Stiker terlampir pada pesan';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count jenis';
  }

  @override
  String get personalNotesTitle => 'Catatan pribadi';

  @override
  String get personalNotesSubtitle =>
      'Ruang pribadimu untuk catatan dan pengingat';

  @override
  String groupDmWelcome(String displayName) {
    return 'Selamat datang di $displayName. Tambahkan teman untuk memulai grup.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Edit grup';

  @override
  String get groupDmWelcomeAddFriends => 'Tambahkan teman ke grup';

  @override
  String get dmGroupInvites => 'Undangan';

  @override
  String get groupDmEditTitle => 'Edit grup';

  @override
  String get groupDmGroupName => 'Nama grup';

  @override
  String get groupDmMyGroup => 'Grup saya';

  @override
  String get groupDmGroupNameMaxLength =>
      'Nama grup tidak boleh lebih dari 100 karakter';

  @override
  String get groupDmGroupIcon => 'Ikon grup';

  @override
  String get groupDmUploadIcon => 'Unggah ikon';

  @override
  String get groupDmChangeIcon => 'Ubah ikon';

  @override
  String get groupDmRemoveIcon => 'Hapus ikon';

  @override
  String get groupDmUpdated => 'Grup diperbarui';

  @override
  String get groupDmUpdateFailed => 'Gagal memperbarui grup. Coba lagi.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Ikon animasi tidak didukung. Gunakan gambar statis.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Ikon animasi tidak didukung';

  @override
  String get groupDmIconFileTooLargeTitle => 'Ukuran file ikon terlalu besar';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'File ikon terlalu besar. Pilih file yang ukurannya kurang dari $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Format ikon tidak didukung';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Jenis file tidak didukung.';

  @override
  String get groupDmInvalidImage => 'Gambar tidak valid';

  @override
  String get groupDmInvalidImageBody => 'Gambar tidak valid. Coba gambar lain.';

  @override
  String get groupDmAddFriends => 'Tambah';

  @override
  String get groupDmOrSendInvite => 'atau kirim undangan ke teman:';

  @override
  String get groupDmGenerateInviteLink => 'Buat tautan undangan';

  @override
  String get groupDmCreateInvite => 'Buat';

  @override
  String get groupDmInviteExpires24Hours =>
      'Undanganmu kedaluwarsa dalam 24 jam';

  @override
  String get groupDmAddFriendFailed =>
      'Tidak dapat menambahkan teman ini ke grup. Silakan coba lagi.';

  @override
  String get groupDmGroupFull =>
      'Grup ini penuh. Keluarkan seseorang sebelum menambahkan orang lain.';

  @override
  String get groupDmRateLimited =>
      'Kamu terlalu cepat. Tunggu sebentar dan coba lagi.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Tidak dapat membuat tautan undangan. Silakan coba lagi.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Gagal membuat tautan undangan. Coba lagi.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Anda tidak punya izin untuk membuat undangan di saluran ini.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Komunitas ini telah mencapai batas undangannya.';

  @override
  String get groupDmCopyInviteFailed => 'Gagal menyalin tautan undangan';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Hanya pemilik grup yang dapat mengelola undangan.';

  @override
  String get groupDmNoInvitesCreated => 'Belum ada undangan yang dibuat';

  @override
  String get groupDmLoadingInvites => 'Memuat undangan...';

  @override
  String get groupDmInvitesLoadFailed => 'Gagal memuat undangan. Coba lagi.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Cabut undangan ini? Tidak dapat dibatalkan.';

  @override
  String get groupDmInviteRevoked => 'Undangan dicabut';

  @override
  String get groupDmRemoveFromGroup => 'Keluarkan dari grup';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Keluarkan $userName dari grup?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Hapus';

  @override
  String get groupDmRemovedFromGroup => 'Dihapus dari grup';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName masih ada di grup. Coba lagi sebentar lagi.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Dibuat oleh $name. Kedaluwarsa dalam $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Ini adalah awal dari $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Kirim pesan ke diri Anda sendiri';

  @override
  String channelComposerHint(String channelName) {
    return 'Kirim pesan ke #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Kirim pesan ke @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Kirim pesan ke $groupName';
  }

  @override
  String get groupDmComposerHint => 'Grup pesan';

  @override
  String get composerHint => 'Pesan';

  @override
  String get composerOpenExpressionPicker => 'Buka pemilih ekspresi';

  @override
  String get composerShowKeyboard => 'Tampilkan keyboard';

  @override
  String get composerCloseAttachmentPanel => 'Tutup pemilih lampiran';

  @override
  String get composerSendMessage => 'Kirim pesan';

  @override
  String get chatAttachmentPanelPhotos => 'Foto';

  @override
  String get chatAttachmentPanelFiles => 'File';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Akses pustaka foto diperlukan';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Izinkan akses pustaka foto untuk menelusuri dan melampirkan foto dan video terbaru.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Buka pengaturan';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Hanya foto dan video yang Anda pilih untuk dibagikan yang ditampilkan di sini.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Kelola';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', sedang mengirim';

  @override
  String get messageAccessibilityFailedSuffix => ', gagal terkirim';

  @override
  String get messageAccessibilityAttachmentSummary => 'lampiran';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count lampiran';
  }

  @override
  String get messageAccessibilityImageSummary => 'gambar';

  @override
  String get messageAccessibilityVideoSummary => 'video';

  @override
  String get messageAccessibilityAudioSummary => 'file audio';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'stiker $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'file $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary => 'lampiran spoiler';

  @override
  String get messageAccessibilityEmbedSummary => 'sematan';

  @override
  String get messageAccessibilityEmptySummary => 'pesan';

  @override
  String get personalNotesPrivateSpace => 'Ruang pribadimu';

  @override
  String get purgePersonalNotes => 'Hapus catatan pribadi';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Ini akan menghapus permanen setiap pesan dan lampiran di catatan pribadi Anda. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get purgePersonalNotesConfirmButton => 'Hapus';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Pesan $count dihapus dari catatan pribadi';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'Catatan pribadi sudah kosong';

  @override
  String get purgePersonalNotesFailed =>
      'Tidak dapat menghapus catatan pribadi';

  @override
  String get userSettingsGroupYourAccount => 'Akun Anda';

  @override
  String get userSettingsGroupBilling => 'Penagihan';

  @override
  String get userSettingsGroupApplication => 'Aplikasi';

  @override
  String get userSettingsGroupDeveloper => 'Pengembang';

  @override
  String get userSettingsGroupStaffOnly => 'Khusus staf';

  @override
  String get userSettingsSearchPlaceholder => 'Cari setelan...';

  @override
  String get userSettingsSearchClear => 'Hapus pencarian';

  @override
  String get userSettingsSearchNoResults =>
      'Tidak ada pengaturan yang ditemukan';

  @override
  String get userSettingsCopyLinkToSection => 'Salin tautan ke bagian';

  @override
  String get userSettingsCopyLinkToPage => 'Salin tautan ke halaman';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Halaman $productName';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Keamanan & Login';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Hadiah';

  @override
  String get giftSettingsClaimAccountTitle => 'Klaim akunmu';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Klaim akun Anda untuk menukarkan atau mengelola kode hadiah Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Tukarkan hadiah';

  @override
  String get giftSettingsRedeemDescription =>
      'Masukkan kode hadiah untuk menukarkan Plutonium ke akun Anda.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Masukkan kode hadiah…';

  @override
  String get giftSettingsRedeemButton => 'Tukarkan';

  @override
  String get giftSettingsRedeemSuccess =>
      'Hadiah berhasil ditukarkan. Nikmati Plutonium Anda.';

  @override
  String get giftSettingsPurchasedTitle => 'Hadiah yang dibeli';

  @override
  String get giftSettingsPurchasedDescription =>
      'Kelola kode hadiah Plutonium yang telah Anda beli. Bagikan URL hadiah kepada seseorang yang spesial atau tukarkan untuk diri Anda sendiri!';

  @override
  String get giftSettingsEmptyTitle => 'Belum ada hadiah';

  @override
  String get giftSettingsEmptyDescription =>
      'Beli hadiah Plutonium dari tab Plutonium untuk dibagikan kepada teman.';

  @override
  String get giftSettingsGoToPlutonium => 'Buka Plutonium';

  @override
  String get giftSettingsLoadFailedTitle => 'Gagal memuat inventaris hadiah';

  @override
  String get giftSettingsLoadFailedDescription => 'Coba lagi nanti.';

  @override
  String get giftSettingsTryAgain => 'Coba lagi';

  @override
  String get giftSettingsGiftUrl => 'URL hadiah';

  @override
  String get giftSettingsCopy => 'Salin';

  @override
  String get giftSettingsCopied => 'Disalin';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Dibeli $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Ditebus $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Ditebus oleh $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Hadiah ini sudah ditukarkan';

  @override
  String get giftSettingsRedeemForYourself => 'Tukarkan untuk diri sendiri';

  @override
  String get giftSettingsShareWithFriend => 'Bagikan ke teman';

  @override
  String get premiumPlutoniumTagline =>
      'Dapatkan batas lebih tinggi dan fitur eksklusif sambil mendukung platform komunikasi independen.';

  @override
  String get premiumPurchaseMode => 'Mode pembelian';

  @override
  String get premiumForMe => 'Untuk saya';

  @override
  String get premiumAsAGift => 'Sebagai hadiah';

  @override
  String get premiumMonthly => 'Bulanan';

  @override
  String get premiumYearly => 'Tahunan';

  @override
  String get premiumPerMonth => 'per bulan';

  @override
  String get premiumPerYear => 'per tahun';

  @override
  String get premiumOneTimePurchase => 'pembelian satu kali';

  @override
  String get premiumSave17 => 'Hemat 17%';

  @override
  String get premiumUpgradeNow => 'Upgrade sekarang';

  @override
  String get premiumBuyGift => 'Beli hadiah';

  @override
  String get premiumOneYearGift => 'Hadiah 1 tahun';

  @override
  String get premiumOneMonthGift => 'Hadiah 1 bulan';

  @override
  String get premiumScrollPrompt =>
      'Gulir ke bawah untuk melihat semua keuntungan yang disertakan dengan Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Gratis vs Plutonium';

  @override
  String get premiumFreeColumn => 'Gratis';

  @override
  String get premiumGiftSectionTitle => 'Hadiah Plutonium';

  @override
  String get premiumGiftSectionDescription =>
      'Bagikan pengalaman Plutonium dengan teman Anda dengan membeli langganan hadiah.';

  @override
  String get premiumGiftBannerOne =>
      'Anda punya kode hadiah baru yang menunggu!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Anda punya $count kode hadiah baru yang menunggu!';
  }

  @override
  String get premiumViewGifts => 'Lihat hadiah';

  @override
  String get premiumReadyToUpgrade => 'Siap upgrade?';

  @override
  String get premiumReadyToBuyGift => 'Siap membeli hadiah?';

  @override
  String get premiumManageSubscription => 'Kelola langganan';

  @override
  String get premiumRedeemGiftCode => 'Tukarkan kode hadiah';

  @override
  String get premiumGiftBadge => 'Hadiah';

  @override
  String get premiumCancelSubscriptionTitle => 'Batalkan langganan?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Kamu tetap mendapat semua keuntungan hingga tanggal perpanjangan berikutnya, lalu ada masa tenggang 3 hari untuk berlangganan lagi dan mempertahankan riwayat langgananmu.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Batalkan langganan';

  @override
  String get premiumPurchaseHistoryTitle => 'Riwayat pembelian';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Tagihan terbaru Anda. Untuk mengubah metode pembayaran langganan Anda, tambahkan atau pilih salah satu di portal penagihan dan jadikan itu default.';

  @override
  String get premiumManagePaymentMethods => 'Kelola metode pembayaran';

  @override
  String get premiumSelfServeRefundButton => 'Kembalikan pembelian terakhir';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Dengan membeli, Anda menyetujui <terms>Ketentuan layanan</terms> dan <privacy>Kebijakan privasi</privacy>.',
      'terms':
          'Dengan membeli, Anda menyetujui <terms>Ketentuan layanan</terms>.',
      'other':
          'Dengan membeli, Anda menyetujui <privacy>Kebijakan privasi</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Dengan membeli, Anda telah menyetujui <terms>Ketentuan layanan</terms> dan <privacy>Kebijakan privasi</privacy>.',
      'terms':
          'Dengan membeli, Anda telah menyetujui <terms>Ketentuan layanan</terms>.',
      'other':
          'Dengan membeli, Anda telah menyetujui <privacy>Kebijakan privasi</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Ketentuan layanan</terms> dan <privacy>Kebijakan privasi</privacy>',
      'terms': '<terms>Ketentuan layanan</terms>',
      'other': '<privacy>Kebijakan privasi</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Aktif hingga $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Akan dibatalkan';

  @override
  String premiumCancelsOn(String date) {
    return 'Dibatalkan pada $date. Manfaat tetap aktif hingga saat itu.';
  }

  @override
  String get premiumReactivateSubscription => 'Aktifkan lagi';

  @override
  String premiumGiftedUntil(String date) {
    return 'Hadiah hingga $date. Tidak diperpanjang secara otomatis.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Waktu gratis Anda telah berakhir. Berlangganan untuk melanjutkan Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Anda akan dikenakan biaya sekarang. Sisa waktu hadiah Anda ditambahkan setelah periode berbayar Anda, jadi tidak ada yang terbuang.';

  @override
  String get premiumComparisonFeatureColumn => 'Fitur';

  @override
  String get premiumDisclaimerRefund =>
      'Pengembalian dana mandiri tersedia dalam 3 hari setelah pembayaran, sekali setiap 30 hari. Mengembalikan dana langganan akan membatalkannya. Pembeli di UE/EEA melepaskan hak penarikan 14 hari saat checkout untuk mengakses konten segera. Gunakan tombol pengembalian dana dalam aplikasi, bukan tolak bayar. Tolak bayar dapat membatasi akunmu secara permanen. Stripe menangani pembayaran dengan aman. Kami tidak pernah melihat nomor kartu lengkapmu.';

  @override
  String get premiumTermsOfService => 'Ketentuan layanan';

  @override
  String get premiumPrivacyPolicy => 'Kebijakan privasi';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Tidak dapat memulai pembayaran';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Terjadi kesalahan saat memulai pembayaran. Silakan coba lagi sebentar lagi.';

  @override
  String get premiumPlanUnavailable =>
      'Paket ini tidak tersedia. Hubungi dukungan.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Paket ini tidak tersedia. Hubungi administrator instance ini.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Harga di versi aplikasi ini sedikit lebih tinggi karena $percent dari setiap pembayaran digunakan untuk biaya distribusinya.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Selesaikan pembayaran';

  @override
  String get premiumCompletePaymentBody =>
      'Anda sekarang diarahkan ke Stripe untuk menyelesaikan pembayaran. Kembali ke Fluxer setelah selesai.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Pilih metode pembayaran';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Bayar dengan Pix otomatis untuk mengotorisasi tagihan berulang langsung dari bank Brasil Anda. Atau pilih gunakan kartu untuk memasukkan kartu kredit di layar Stripe berikutnya.';

  @override
  String get premiumUsePix => 'Gunakan Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Bayar dengan UPI untuk menyiapkan e-mandat yang patuh pada RBI dari bank India Anda. Atau pilih gunakan kartu untuk memasukkan kartu kredit di layar Stripe berikutnya.';

  @override
  String get premiumUseUpi => 'Gunakan UPI';

  @override
  String get premiumUseCard => 'Gunakan kartu';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Tidak dapat membuka portal penagihan';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Terjadi kesalahan saat membuka portal penagihan. Silakan coba lagi sebentar lagi.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Kamu sudah menjadi Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary sudah mencakup akses permanen, jadi langganan berulang tidak diperlukan. Kamu masih bisa membeli hadiah untuk orang lain.';

  @override
  String get premiumExistingSubscriptionTitle => 'Langganan sudah ada';

  @override
  String get premiumExistingSubscriptionBody =>
      'Kami menemukan langganan Fluxer Plutonium yang sudah ada untuk akun ini. Kelola di portal penagihan aman untuk memperbarui detail pembayaran atau memeriksa status perpanjangan. Jika baru saja membayar, tunggu sebentar dan buka kembali halaman ini.';

  @override
  String get premiumPurchasesDisabledTitle => 'Pembelian tidak tersedia';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Pembelian dinonaktifkan untuk akun ini. Hubungi $supportEmail jika ini terlihat salah.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Pembelian dinonaktifkan untuk akun ini. Hubungi administrator instance ini jika ini terlihat salah.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Klaim akun Anda untuk membeli Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Anda perlu memverifikasi email Anda sebelum dapat membeli Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'Komunitas';

  @override
  String get premiumPerkMessageCharacterLimit => 'Batas karakter pesan';

  @override
  String get premiumPerkBookmarkedMessages => 'Pesan di bookmark';

  @override
  String get premiumPerkFileUploadSize => 'Ukuran unggahan file';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Gunakan emoji animasi';

  @override
  String get premiumPerkVideoQuality => 'Kualitas video';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Avatar & banner profil animasi';

  @override
  String get premiumPerkEarlyAccess => 'Akses awal ke fitur baru';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Hingga 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly atau $yearly';
  }

  @override
  String get storePlutoniumMonthSuffix => '/bln';

  @override
  String get storePlutoniumYearSuffix => '/thn';

  @override
  String get storePlutoniumPriceOr => 'atau';

  @override
  String get storePlutoniumEmojiTitle => 'Emoji Anda, di mana saja';

  @override
  String get storePlutoniumEmojiBody =>
      'Bawa emoji dan stiker kustom dari komunitas mana pun ke setiap chat dan komunitas tempat Anda berada.';

  @override
  String get storePlutoniumProfileTitle => 'Profil yang menonjol';

  @override
  String get storePlutoniumProfileBody =>
      'Dapatkan avatar dan banner animasi, lencana pelanggan, tag empat digit yang Anda inginkan setelah nama pengguna Anda*, dan profil terpisah untuk setiap komunitas.';

  @override
  String get storePlutoniumFilesTitle => 'Kirim file hingga 500 MB';

  @override
  String get storePlutoniumFilesBody =>
      'Bagikan video berdurasi penuh dan file besar tanpa mengecilkannya terlebih dahulu. Akun gratis dapat mengirim hingga 25 MB.';

  @override
  String get storePlutoniumStreamTitle => 'Streaming dalam 4K pada 60 FPS';

  @override
  String get storePlutoniumStreamBody =>
      'Bagikan layar atau kamera Anda dalam kualitas hingga 4K pada 60 frame per detik. Akun gratis melakukan streaming hingga 720p pada 30.';

  @override
  String get storePlutoniumStreamTitleIos =>
      'Streaming dalam kualitas lebih tinggi';

  @override
  String get storePlutoniumStreamBodyIos =>
      'Bagikan layar atau kameramu hingga 1080p pada 60 frame per detik di aplikasi ini, dan hingga 4K pada 60 di aplikasi desktop. Akun gratis melakukan streaming hingga 720p pada 30.';

  @override
  String get storePlutoniumManageHeading => 'Langgananmu';

  @override
  String get storePlutoniumCompareTitle => 'Bandingkan Gratis dan Plutonium';

  @override
  String get storePlutoniumCompareMobileNote =>
      'Tidak semua fitur ini ada di aplikasi seluler. Beberapa hanya tersedia di desktop.';

  @override
  String get storePlutoniumNotAvailable => 'Tidak tersedia';

  @override
  String get storePlutoniumAvailable => 'Tersedia';

  @override
  String get storePlutoniumCompareTag =>
      'Pilih 4 digit angka setelah nama pengguna Anda*';

  @override
  String get storePlutoniumCompareProfile =>
      'Profil terpisah untuk setiap komunitas';

  @override
  String get storePlutoniumCompareBadge => 'Lencana pelanggan di profil Anda';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Latar belakang panggilan video yang bisa Anda simpan';

  @override
  String get storePlutoniumCompareCommunities =>
      'Komunitas yang bisa Anda ikuti';

  @override
  String get storePlutoniumCompareCharacters => 'Karakter dalam satu pesan';

  @override
  String get storePlutoniumCompareBookmarks => 'Pesan yang dapat Anda tandai';

  @override
  String get storePlutoniumCompareUpload =>
      'File terbesar yang dapat Anda unggah';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'Item media yang bisa Anda simpan nanti';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Gunakan emoji animasi dalam pesan';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Gunakan emoji dan stiker kustom di komunitas mana pun';

  @override
  String get storePlutoniumCompareVideo =>
      'Kualitas panggilan video dan berbagi layar';

  @override
  String get storePlutoniumCompareAvatar => 'Avatar dan banner profil animasi';

  @override
  String get storePlutoniumCompareEarlyAccess => 'Akses awal ke fitur baru';

  @override
  String get storePlutoniumCompareThemes => 'Tema kustom untuk aplikasi';

  @override
  String get storePlutoniumVideoFree => 'Hingga 720p pada 30 FPS';

  @override
  String get storePlutoniumVideoPlutonium => 'Hingga 4K pada 60 FPS';

  @override
  String get storePlutoniumVideoPlutoniumIos =>
      'Hingga 1080p pada 60 FPS di aplikasi ini, hingga 4K pada 60 FPS di desktop';

  @override
  String get storePlutoniumTagFootnote =>
      'Anda hanya dapat memilih tag yang belum dimiliki oleh orang lain dengan nama pengguna yang sama. Nama pengguna tidak peka huruf besar/kecil, jadi Mina#4821 dan mina#4821 dianggap sama. Tag #0000 dicadangkan untuk anggota Fluxer Visionary.';

  @override
  String get storePlutoniumTagFootnoteIos =>
      'Kamu hanya bisa memilih tag yang belum dimiliki orang lain dengan nama pengguna yang sama. Nama pengguna tidak membedakan huruf besar dan kecil, jadi Mina#4821 dan mina#4821 dianggap sama.';

  @override
  String get storePlutoniumLearnVisionary =>
      'Pelajari lebih lanjut tentang Visionary.';

  @override
  String get storePlutoniumDonatePrompt =>
      'Hanya ingin mendukung pengembangan sumber terbuka Fluxer? ';

  @override
  String get storePlutoniumDonateLink => 'Donasi saja.';

  @override
  String get storePlutoniumHighlightsLead =>
      'Berlangganan mendanai Fluxer dan membuka kunci';

  @override
  String get storePlutoniumHighlightEmoji =>
      'Emoji dan stiker kustom di chat mana pun';

  @override
  String get storePlutoniumHighlightProfile =>
      'Profil animasi, lencana, dan nomor 4 digit kustom';

  @override
  String get storePlutoniumHighlightFiles => 'Unggah hingga 500 MB';

  @override
  String get storePlutoniumHighlightMessages =>
      'Kirim pesan hingga 4.000 karakter';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Profil terpisah untuk setiap komunitas';

  @override
  String get storePlutoniumHighlightsMore => 'Dan lainnya';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Diperbarui secara otomatis melalui Google Play sampai Anda membatalkan.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Diperbarui secara otomatis melalui App Store sampai Anda membatalkan.';

  @override
  String get storePlutoniumAppleEula =>
      'Ketentuan Penggunaan standar Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Pulihkan pembelian';

  @override
  String get storePlutoniumRestoreDone =>
      'Langganan Plutonium-mu telah dipulihkan.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Tidak ada langganan Plutonium yang bisa dipulihkan untuk Apple Account ini.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Tidak dapat memulihkan pembelian. Coba lagi sebentar lagi.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Anda sudah memiliki langganan Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account di perangkat ini sudah membayar Plutonium untuk akun Fluxer lain.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium tidak ditambahkan';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store telah mengonfirmasi pembelianmu, tetapi Plutonium tidak dapat ditambahkan ke akun ini. Ketuk \"Pulihkan pembelian\" untuk mencoba lagi, atau hubungi dukungan jika masih tidak berhasil.';

  @override
  String storePlutoniumSavePercent(int percent) {
    return 'Hemat $percent%';
  }

  @override
  String get storePlutoniumWaiting =>
      'Pembelian diterima. Plutonium akan muncul di sini setelah aktif.';

  @override
  String get storePlutoniumApprovalPending =>
      'Pembelianmu sedang menunggu persetujuan. Plutonium akan ditambahkan ke akunmu setelah disetujui.';

  @override
  String get storePlutoniumLoadFailed =>
      'Tidak dapat memuat paket Plutonium. Periksa koneksimu dan coba lagi.';

  @override
  String get storePlutoniumRetry => 'Coba lagi';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary sudah termasuk akses permanen, jadi langganan berulang tidak diperlukan.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Dasbor Privasi';

  @override
  String get userSettingsNavAuthorizedApps => 'Aplikasi yang diotorisasi';

  @override
  String get userSettingsNavBlockedUsers => 'Pengguna yang diblokir';

  @override
  String get userSettingsNavLinkedDevices => 'Perangkat tertaut';

  @override
  String get userSettingsNavConnections => 'Koneksi';

  @override
  String get userSettingsNavLookAndFeel => 'Tampilan & Nuansa';

  @override
  String get userSettingsNavAccessibility => 'Aksesibilitas';

  @override
  String get userSettingsNavChat => 'Obrolan';

  @override
  String get userSettingsNavAudioAndVideo => 'Audio & video';

  @override
  String get userSettingsNavShortcuts => 'Pintasan';

  @override
  String get audioAndVideoAudioSectionTitle => 'Audio';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Atur mikrofon, speaker, dan pemrosesan suara Anda.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Atur kualitas kamera dan berbagi layar Anda.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Perilaku saat panggilan';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Kontrol permintaan konfirmasi selama panggilan suara dan video.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Perangkat input';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Perangkat output';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'Default';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Gunakan speaker';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Saat nonaktif, audio akan diputar melalui earpiece atau headphone yang terhubung.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Volume input';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Volume output';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Pemrosesan suara';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Suara terfokus';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Direkomendasikan. Membersihkan mikrofonmu agar suara lebih jernih.';

  @override
  String get audioAndVideoDirectInputLabel => 'Input langsung';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Mengirim audiomu tanpa perubahan. Paling cocok jika kamu menggunakan perangkat lunak audio eksternal.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Kustom';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Sesuaikan sendiri setiap pengaturan: peredam bising, pembatalan gema, dan penguatan.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Peredam bising';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Tidak ada';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Pembatalan gema';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Kontrol penguatan otomatis';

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
  String get audioAndVideoMicTestSectionTitle => 'Tes mikrofon';

  @override
  String get audioAndVideoMicTestStartLabel => 'Mulai tes mikrofon';

  @override
  String get audioAndVideoMicTestStopLabel => 'Hentikan tes mikrofon';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Cerminkan kamera';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Kualitas kamera';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Kualitas berbagi layar';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Laju bingkai';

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
      'Jangan tanya saat menyembunyikan kamera saya';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Jangan tanya saat menyembunyikan berbagi layar saya';

  @override
  String get userSettingsNavNotifications => 'Notifikasi';

  @override
  String get notificationsGeneralSectionTitle => 'Umum';

  @override
  String get notificationsEnableNotificationsLabel => 'Aktifkan notifikasi';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Dapatkan notifikasi saat kamu menerima pesan. Kamu mungkin perlu mengizinkan notifikasi untuk $productName di pengaturan perangkatmu. Untuk kontrol per saluran/per komunitas, buka pengaturan notifikasi dari menu komunitas.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Aktifkan notifikasi desktop';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Menggunakan pusat notifikasi OS. Untuk kontrol per-saluran/per-komunitas, klik kanan ikon komunitas dan buka pengaturan notifikasi.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Batas waktu tidak aktif untuk notifikasi push';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName menghindari pengiriman notifikasi push ke perangkat selulermu saat kamu sedang di depan komputer. Pilih berapa lama kamu harus tidak aktif di desktop sebelum menerima notifikasi push.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute menit';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes menit';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => 'Preferensi sebutan';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Preferensi sebutan balasan';

  @override
  String get notificationsMentionNoPreferenceName => 'Tidak ada preferensi';

  @override
  String get notificationsMentionNoPreferenceDescription =>
      'Ikuti keinginan pengirim, tanpa peringatan saat mereka mengaktifkan atau menonaktifkan sebutan @';

  @override
  String get notificationsMentionPreferMentionName => 'Pakai @sebutan';

  @override
  String get notificationsMentionPreferMentionDescription =>
      'Balasan secara default menyertakan @sebutan untukmu, dan pengirim akan diperingatkan jika mereka menonaktifkannya';

  @override
  String get notificationsMentionPreferNoMentionName => 'Tanpa @sebutan';

  @override
  String get notificationsMentionPreferNoMentionDescription =>
      'Balasan secara default menghilangkan @sebutan, dan pengirim akan diperingatkan jika mereka mengaktifkannya';

  @override
  String get notificationsTtsSectionTitle => 'Notifikasi teks ke suara';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Aktifkan pemutaran suara /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Biarkan /tts membacakan pesanmu. Menonaktifkan pengaturan ini akan membuat perintah tersebut menjadi teks biasa.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Sesuaikan kecepatan pemutaran di ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Aksesibilitas';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle => 'Narasi pesan otomatis';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Mengubah konten masuk menjadi ucapan, terlepas dari apakah konten tersebut berasal dari /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Setiap saluran';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Biarkan setiap pesan masuk dibacakan, terlepas dari saluran mana yang sedang dibuka.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Hanya saluran aktif';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Hanya menarasikan saluran yang sedang kamu lihat. Narasi akan mengikuti kamu saat berpindah saluran.';

  @override
  String get notificationsTtsModeNeverName => 'Tidak pernah otomatis';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Tetap diam kecuali seseorang menjalankan /tts secara manual.';

  @override
  String get notificationsTtsModeAriaLabel =>
      'Ucapkan semua pesan dengan lantang';

  @override
  String get notificationsSoundsSectionTitle => 'Suara';

  @override
  String get notificationsMasterVolumeLabel => 'Volume utama';

  @override
  String get notificationsMasterVolumeDescription =>
      'Mengatur level untuk setiap efek suara. Penggantian per suara mengabaikan ini.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Setel ulang ke volume default';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Nonaktifkan semua suara notifikasi';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Pengaturan suara notifikasimu yang sudah ada akan dipertahankan.';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Tampilkan lebih banyak efek suara';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Tampilkan lebih sedikit efek suara';

  @override
  String get notificationsPreviewSound => 'Pratinjau suara';

  @override
  String get notificationsPerSoundVolumeTitle => 'Volume per suara';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Atur volume khusus untuk masing-masing suara. Suara yang tidak memiliki pengaturan khusus akan mengikuti volume utama.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Jumlah pengaturan volume suara khusus yang aktif: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Mengikuti master • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Setel ulang $label ke volume utama';
  }

  @override
  String get notificationsResetAllOverrides => 'Setel ulang semua penggantian';

  @override
  String notificationsMuteSound(String label) {
    return 'Bisukan $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Bunyikan $label';
  }

  @override
  String get notificationsSoundMessage => 'Notifikasi pesan komunitas';

  @override
  String get notificationsSoundDirectMessage => 'Notifikasi pesan langsung';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Notifikasi pesan saluran saat ini';

  @override
  String get notificationsSoundMute => 'Bisukan mikrofon';

  @override
  String get notificationsSoundUnmute => 'Aktifkan mikrofon';

  @override
  String get notificationsSoundDeaf => 'Bisukan suara masuk';

  @override
  String get notificationsSoundUndeaf => 'Aktifkan suara masuk';

  @override
  String get notificationsSoundUserJoin => 'Pengguna bergabung ke saluran';

  @override
  String get notificationsSoundUserLeave => 'Pengguna meninggalkan saluran';

  @override
  String get notificationsSoundUserMove => 'Pengguna memindahkan saluran';

  @override
  String get notificationsSoundViewerJoin => 'Penonton bergabung ke siaran';

  @override
  String get notificationsSoundViewerLeave => 'Penonton meninggalkan siaran';

  @override
  String get notificationsSoundVoiceDisconnect => 'Panggilan suara terputus';

  @override
  String get notificationsSoundIncomingRing => 'Panggilan masuk';

  @override
  String get notificationsSoundCameraOn => 'Kamera aktif';

  @override
  String get notificationsSoundCameraOff => 'Kamera mati';

  @override
  String get notificationsSoundScreenShareStart => 'Berbagi layar dimulai';

  @override
  String get notificationsSoundScreenShareStop => 'Berbagi layar berhenti';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Tidak dapat memperbarui batas waktu notifikasi push. Coba lagi.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Tidak dapat memperbarui preferensi sebutan. Coba lagi.';

  @override
  String get notificationsPermissionDeniedTitle => 'Notifikasi diblokir';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Tidak dapat mengaktifkan notifikasi. Izinkan izin notifikasi untuk melanjutkan.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Penyedia push';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Distributor';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Belum dipilih';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Pilih distributor';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Ubah distributor push';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Gateway';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow this app to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Relai Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Digunakan';

  @override
  String get notificationsPushDeliveryRelayOff => 'Nonaktif';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Tidak digunakan';

  @override
  String get notificationsPushRelaySectionTitle => 'Relai notifikasi push';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider hanya mengirim notifikasi push lewat layanannya sendiri, jadi notifikasi untuk perangkat ini melewati relai Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel => 'Gunakan relai push Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Menonaktifkan ini menghapus pendaftaran push perangkat ini, sehingga perangkat berhenti menerima notifikasi push.';

  @override
  String get pushRelayConsentTitle => 'Relai notifikasi push';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider hanya mengirim notifikasi push lewat layanannya sendiri, jadi notifikasi untuk perangkat ini melewati relai Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Setujui ';

  @override
  String get pushRelayConsentNoticeLink => 'pemberitahuan privasi relai push';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' untuk mengaktifkan notifikasi push di perangkat ini. Kamu hanya perlu menyetujui sekali per perangkat.';

  @override
  String get pushRelayConsentAgree => 'Setujui dan lanjutkan';

  @override
  String get pushRelayConsentDecline => 'Nanti saja';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Bahasa & Waktu';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Bahasa antarmuka';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Pilih bahasa yang digunakan di seluruh aplikasi';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Format waktu';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Pilih cara waktu ditampilkan di seluruh aplikasi';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Pilihan format waktu';

  @override
  String get languageAndTimeTimeFormatAuto => 'Otomatis';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 jam';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 jam';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Format waktu bahasa aplikasi: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Format waktu sistem: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Gunakan lokal sistem untuk format waktu';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Gagal memperbarui format waktu';

  @override
  String get userSettingsNavDefaultApps => 'Aplikasi Default';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Peramban Web';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Pilih peramban yang terbuka saat Anda mengetuk tautan.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Jika sebuah aplikasi terinstal untuk sebuah situs, tautan akan dibuka di aplikasi tersebut terlebih dahulu.';

  @override
  String get defaultAppsWebBrowserInApp => 'Peramban dalam aplikasi';

  @override
  String get defaultAppsWebBrowserExternal => 'Peramban eksternal';

  @override
  String get userSettingsNavAppIcon => 'Ikon aplikasi';

  @override
  String get appIconSectionTitle => 'Ikon aplikasi';

  @override
  String get appIconSectionDescription =>
      'Pilih ikon yang muncul di layar utama Anda.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Pilih ikon yang muncul di layar utama Anda. Mengganti ikon akan memulai ulang aplikasi.';

  @override
  String get appIconAndroidChangeTitle => 'Ganti ikon aplikasi?';

  @override
  String appIconAndroidChangeDescription(String productName) {
    return '$productName will restart to apply the new home screen icon.';
  }

  @override
  String get appIconAndroidChangeConfirm => 'Ubah ikon';

  @override
  String get appIconOptionDefault => 'Default';

  @override
  String get appIconOptionStarfield => 'Bidang bintang';

  @override
  String get appIconOptionSweden => 'Swedia';

  @override
  String get appIconOptionGreyscale => 'Abu-abu';

  @override
  String get appIconOptionRainbow => 'Pelangi';

  @override
  String get appIconOptionWaves => 'Gelombang';

  @override
  String get appIconOptionChromaticAberration => 'Aberasi kromatik';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalis';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Brutalis abu-abu';

  @override
  String get appIconUnsupported =>
      'Mengganti ikon aplikasi tidak tersedia di perangkat ini.';

  @override
  String get userSettingsNavAdvanced => 'Lanjutan';

  @override
  String get advancedPerformanceReportingTitle => 'Pelaporan performa';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Share crash and performance data to help fix bugs in this app. This is off by default.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Kirim laporan kerusakan dan performa';

  @override
  String get advancedCrashReportingDescription =>
      'Reports go to the error tracker this build was set up with, even when you\'re signed in to another instance. They\'re linked to a random ID for this install and don\'t include your account ID, instance names or message content.';

  @override
  String get observabilityReportingConsentTitle => 'Bantu perbaiki crash';

  @override
  String get observabilityReportingConsentSubtitle =>
      'The app closed unexpectedly. Sending a crash report helps us find and fix the problem faster.';

  @override
  String get observabilityReportingConsentBody =>
      'Reports include crash logs, errors, performance data, network request timings and the screens and taps that led up to a problem, linked to a random ID for this install. They never include message content, and they go only to the error tracker this build was set up with. You can turn this off at any time.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Untuk mengaktifkannya nanti, buka Pengaturan → Lanjutan → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Kirim laporan crash';

  @override
  String get observabilityReportingConsentDecline => 'Jangan tanya lagi';

  @override
  String get observabilityReportingConsentNotNow => 'Nanti saja';

  @override
  String get advancedSettingsConfigure => 'Konfigurasi';

  @override
  String get advancedSettingsCategoryPrivacy => 'Privasi';

  @override
  String get advancedSettingsCategoryAppearance => 'Tampilan';

  @override
  String get advancedSettingsCategoryAccessibility => 'Aksesibilitas';

  @override
  String get advancedSettingsCategoryChat => 'Obrolan';

  @override
  String get advancedSettingsCategoryMedia => 'Media';

  @override
  String get advancedSettingsCategoryVoice => 'Suara';

  @override
  String get advancedSettingsCategoryDeveloper => 'Pengembang';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Aktifkan pemilihan teks';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Izinkan memilih teks di aplikasi';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Aktifkan thumbnail saat menggeser video';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Gambar mini atau bingkai langsung saat menggeser video';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Umpan balik haptik';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Umpan balik getaran untuk ketukan dan tindakan. Tidak akan disinkronkan di seluruh perangkat.';

  @override
  String get advancedSettingShowNekoLabel => 'Tampilkan Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Kucing Neko yang mengejar kursormu';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Tampilkan Neko di input chat Anda';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Animasi zoom splash';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Perkecil logo saat keluar dari layar pembuka';

  @override
  String get advancedSettingSplashQuotesLabel => 'Kutipan layar pembuka';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Tampilkan kutipan acak di layar pembuka. Tidak disinkronkan ke perangkat lain.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Petunjuk keyboard';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Petunjuk pintasan keyboard di tooltip';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Aktifkan favorit';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Tampilkan favorit di seluruh aplikasi';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Perilaku bergabung ke saluran suara';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Konfirmasi atau klik dua kali untuk bergabung dengan saluran suara komunitas';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Wajibkan klik ganda untuk bergabung ke saluran suara';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Konfirmasi sebelum bergabung ke saluran suara';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Kirim GIF secara otomatis saat dipilih';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Kirim GIF secara otomatis dari pemilih tanpa konfirmasi';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'Simpan GIF favorit sebagai media tersimpan';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'Pilih cara favorit GIF berbintang disimpan';

  @override
  String get advancedSettingMediaButtonsLabel => 'Tombol media';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Sesuaikan tombol dan indikator mana yang muncul pada lampiran dan sematan';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Unggah lampiran sebelum mengirim';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Mulai unggah lampiran segera setelah ditambahkan ke kotak pesan';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Hapus parameter pelacakan dari URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Hapus parameter pelacakan secara otomatis dari URL di pesan yang kamu kirim';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Percayai semua tautan eksternal';

  @override
  String get advancedSettingSearchEnginesLabel => 'Mesin pencari';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Konfigurasi mesin pencari yang digunakan dari teks yang dipilih';

  @override
  String get advancedSettingTranslatorsLabel => 'Penerjemah';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Konfigurasi penyedia terjemahan yang digunakan dari teks yang dipilih';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Pencarian gambar terbalik';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Penyedia pencarian gambar terbalik';

  @override
  String get advancedSettingMessageActionBarLabel => 'Bilah tindakan pesan';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Sesuaikan bilah tindakan yang muncul saat mengarahkan kursor ke pesan';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Pelengkapan otomatis ekspresi';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Pilih apa yang muncul saat kamu mengetik titik dua di input pesan';

  @override
  String get advancedSettingInputButtonsLabel => 'Tombol input pesan';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Pilih tombol mana yang ditampilkan di input pesan';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Gulir ke bawah saat mengirim pesan';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Pilih cara obrolan bergulir setelah kamu mengirim pesan';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Lewati konfirmasi \"Tandai semua sudah dibaca\"';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Langsung tandai semua saluran kotak masuk yang belum dibaca sebagai sudah dibaca, tanpa meminta konfirmasi';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Sembunyikan saluran yang dibisukan secara default';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Sembunyikan saluran yang kamu bisukan dari bilah sisi komunitas';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Tampilkan indikator GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Tampilkan indikator kedaluwarsa lampiran';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Tampilkan tombol hapus';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'Tampilkan tombol unduh';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Tampilkan tombol favorit';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Tampilkan tombol sembunyikan sematan';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Tampilkan bilah tindakan pesan';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Tampilkan hanya tombol lainnya';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Tampilkan reaksi cepat';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Aktifkan Shift untuk memperluas';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Tampilkan emoji default di pelengkapan otomatis ekspresi';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Tampilkan emoji kustom di pelengkapan otomatis ekspresi';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Tampilkan stiker di pelengkapan otomatis ekspresi';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'Tampilkan media tersimpan di pelengkapan otomatis ekspresi';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Tampilkan tombol GIF';

  @override
  String get advancedSettingShowMediaButtonLabel => 'Tampilkan tombol media';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Tampilkan tombol stiker';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Tampilkan tombol emoji';

  @override
  String get advancedSettingShowSendButtonLabel => 'Tampilkan tombol kirim';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Tampilkan peringatan perangkat baru';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Tanya saat ada perangkat audio baru';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Kontrol volume koneksi';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Tampilkan penggeser volume peserta per perangkat di menu suara';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Perilaku pratinjau berbagi layar';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Pratinjau, pop-out, dan perilaku gambar mini streaming';

  @override
  String get advancedSettingScreenShareCodecLabel => 'Codec berbagi layar';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Codec video untuk berbagi layar';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Otomatis (disarankan)';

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
      'Jeda pratinjau berbagi layar saya di latar belakang';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Sembunyikan gambar mini pratinjau streaming saya';

  @override
  String get advancedSettingDeveloperModeLabel => 'Aktifkan mode pengembang';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Aktifkan mode pengembang';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'Mesin pencari default';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Pilih mesin pencari yang digunakan secara default saat mencari teks yang dipilih.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel => 'Mesin pencari bawaan';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Aktifkan atau nonaktifkan mesin pencari bawaan. Mesin yang diaktifkan akan muncul di menu konteks pesan saat teks dipilih.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'Mesin pencari khusus';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Tambahkan mesin pencari Anda sendiri dengan pola URL kustom. Gunakan \'$query\' sebagai placeholder untuk teks pencarian.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Tambah mesin pencari';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Aktifkan setidaknya satu mesin pencari di bawah.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Hapus mesin pencari';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Penerjemah default';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Pilih penerjemah yang digunakan secara default saat menerjemahkan teks yang dipilih.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Penerjemah bawaan';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Aktifkan atau nonaktifkan penerjemah bawaan. Penerjemah yang diaktifkan akan muncul di menu konteks pesan saat teks dipilih.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Penerjemah khusus';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Tambahkan penerjemah Anda sendiri dengan pola URL kustom. Gunakan \'$query\' sebagai placeholder untuk teks yang akan diterjemahkan.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Tambah penerjemah';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Aktifkan setidaknya satu penerjemah di bawah.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Hapus penerjemah';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Pencarian gambar terbalik default';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Pilih layanan pencarian gambar terbalik yang digunakan secara default saat mencari gambar.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Pencarian gambar terbalik bawaan';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Aktifkan atau nonaktifkan penyedia pencarian gambar terbalik bawaan. Penyedia yang aktif muncul di opsi gambar.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Pencarian gambar terbalik khusus';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Tambahkan penyedia pencarian gambar terbalik Anda sendiri dengan pola URL kustom. Gunakan \'$url\' sebagai placeholder untuk URL gambar.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Tambahkan pencarian gambar terbalik';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Cari dengan $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Terjemahkan dengan $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Aktifkan setidaknya satu penyedia pencarian gambar terbalik di bawah.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Hapus pencarian gambar terbalik';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Tambah mesin pencari';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Edit mesin pencari';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Tambahkan penyedia terjemahan';

  @override
  String get advancedSettingEditTranslatorTitle => 'Edit penyedia terjemahan';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Tambahkan mesin pencari gambar terbalik';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Edit mesin pencari gambar terbalik';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Nama';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Pola URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Mesin pencari saya';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Penerjemah saya';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Pencarian gambar terbalik saya';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Gunakan \'$query\' tempat teks penelusuran akan disisipkan.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Gunakan \'$query\' tempat teks yang akan diterjemahkan harus disisipkan.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Gunakan \'$url\' tempat URL gambar akan disisipkan.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Nama wajib diisi.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Pola URL wajib diisi.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Pola URL harus berisi placeholder \'$query\'.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Pola URL harus berisi placeholder \'$url\'.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Pola URL harus berupa URL yang valid.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Tambah';

  @override
  String get advancedSettingEditSearchProviderAction => 'Edit';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Hapus';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Yakin Anda ingin menghapus $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Aplikasi';

  @override
  String get userSettingsNavAppLogs => 'Log Aplikasi';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Kebijakan privasi aplikasi Fluxer';

  @override
  String get userSettingsTitle => 'Pengaturan';

  @override
  String get userSettingsCopyAppInfo => 'Salin info aplikasi';

  @override
  String get userSettingsNavDeveloperTools => 'Alat pengembang';

  @override
  String get userSettingsNavLimitsConfig => 'Konfigurasi Batas';

  @override
  String get userSettingsNavFeatureFlags => 'Fitur';

  @override
  String get userSettingsNavHelp => 'Bantuan dan dukungan';

  @override
  String get userSettingsNavWhatsNew => 'Yang baru';

  @override
  String get userSettingsJoinFluxerLabs => 'Gabung Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Beri masukan';

  @override
  String get userSettingsNavAppLicenses => 'Lisensi Aplikasi';

  @override
  String get userSettingsAppLicensesDescription =>
      'Perangkat lunak sumber terbuka yang digunakan oleh aplikasi ini. Aplikasi ini dibuat dengan Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Lisensi aplikasi tidak dapat dimuat.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lisensi',
      one: '$count lisensi',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Keluar';

  @override
  String get userSettingsLogOutConfirmTitle => 'Keluar?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Kamu dapat masuk kembali kapan saja.';

  @override
  String get quickSwitcherTabSearch => 'Cari';

  @override
  String get quickSwitcherTabFriends => 'Teman';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Cari saluran, orang, atau komunitas';

  @override
  String get quickSwitcherSearchFriends => 'Cari teman';

  @override
  String get quickSwitcherNoMatchesFound => 'Tidak ada yang cocok';

  @override
  String get quickSwitcherEmptyHint =>
      'Coba nama lain atau gunakan awalan @ / # / ! / * untuk memfilter hasil.';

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
  String get quickSwitcherSectionPeople => 'Orang';

  @override
  String get quickSwitcherSectionGroupMessages => 'Pesan grup';

  @override
  String get quickSwitcherSectionTextChannels => 'Saluran teks';

  @override
  String get quickSwitcherSectionThreads => 'Utas';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Saluran suara';

  @override
  String get quickSwitcherSectionCommunities => 'Komunitas';

  @override
  String get quickSwitcherSectionSettings => 'Pengaturan';

  @override
  String get quickSwitcherHomeLabel => 'Beranda';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Pesan langsung';

  @override
  String get quickSwitcherFavoritesLabel => 'Favorit';

  @override
  String get quickSwitcherUserSettingsLabel => 'Pengaturan pengguna';

  @override
  String get quickSwitcherNotificationsLabel => 'Notifikasi';

  @override
  String get quickSwitcherBookmarksLabel => 'Bookmark';

  @override
  String get savedMessagesEmptyTitle => 'Tidak ada bookmark';

  @override
  String get savedMessagesEmptyBody =>
      'Simpan pesan ke bookmark untuk dibaca nanti.';

  @override
  String get savedMessagesEndBody =>
      'Tidak ada lagi yang bisa dilihat di sini.';

  @override
  String get savedMessagesRemoveTooltip => 'Hapus bookmark';

  @override
  String get savedMessagesAddedToast => 'Ditambahkan ke bookmark';

  @override
  String get savedMessagesRemovedToast => 'Dihapus dari bookmark';

  @override
  String get quickSwitcherMentionsLabel => 'Sebutan';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Belum ada teman';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Tambahkan teman untuk memulai.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Tidak ada teman yang cocok dengan pencarian itu';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Coba nama lain.';

  @override
  String get quickSwitcherSearchAliasUser => 'Pengguna';

  @override
  String get quickSwitcherSearchAliasYou => 'Kamu';

  @override
  String get quickSwitcherSearchAliasDm => 'DM';

  @override
  String get quickSwitcherSearchAliasDms => 'Chat pribadi';

  @override
  String get quickSwitcherSearchAliasMessages => 'Pesan';

  @override
  String get quickSwitcherSearchAliasFav => 'Favorit';

  @override
  String get quickSwitcherSearchAliasStarred => 'Ditandai';

  @override
  String get quickSwitcherSearchAliasInbox => 'Kotak masuk';

  @override
  String get quickSwitcherSearchAliasSaved => 'Tersimpan';

  @override
  String get uiClose => 'Tutup';

  @override
  String get chatJumpToBottom => 'Lompat ke bawah';

  @override
  String get chatUnreadDividerNew => 'Baru';

  @override
  String get uiConfirm => 'Konfirmasi';

  @override
  String get uiUnderstood => 'Mengerti';

  @override
  String get uiLoading => 'Memuat';

  @override
  String get uiSearch => 'Cari';

  @override
  String get uiStartCall => 'Mulai panggilan';

  @override
  String get uiStartVideoCall => 'Mulai panggilan video';

  @override
  String get uiPlay => 'Putar';

  @override
  String get uiPause => 'Jeda';

  @override
  String get uiDownload => 'Unduh';

  @override
  String get uiMoreActions => 'Tindakan lainnya';

  @override
  String get uiUnsavedChanges => 'Perubahan belum disimpan';

  @override
  String get uiReset => 'Setel ulang';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Buka pemilih warna';

  @override
  String get uiSelectPlaceholder => 'Pilih';

  @override
  String get uiSearchPlaceholder => 'Cari';

  @override
  String get uiNoOptionsFound => 'Tidak ada opsi yang ditemukan';

  @override
  String get uiDismissNotification => 'Tutup notifikasi';

  @override
  String get uiColorPickerTitle => 'Pemilih warna';

  @override
  String get mentionConfirmTitle => 'Sebut semua orang?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Ini akan memberi tahu $count anggota. Lanjutkan?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Ini akan memberi tahu $count anggota yang sedang online. Lanjutkan?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Ini akan memberi tahu $count anggota dengan peran $roleName. Lanjutkan?';
  }

  @override
  String get mentionConfirmButton => 'Sebut';

  @override
  String get composerEmojiUnavailable =>
      'Anda tidak dapat menggunakan emoji itu di sini.';

  @override
  String get instanceUrlLabel => 'URL Instance';

  @override
  String get instanceUrlPlaceholder => 'chat.example.org';

  @override
  String get instanceUrlHelper =>
      'Enter the exact address of the instance you want to use, such as chat.example.org or 203.0.113.5:8443.';

  @override
  String get resetToDefaultInstance => 'Reset to default instance';

  @override
  String get instanceConnect => 'Sambungkan';

  @override
  String get instanceConnecting => 'Menyambungkan…';

  @override
  String get instanceConnectFailed => 'Gagal terhubung ke instance';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Tidak dapat terhubung ke $domain. Coba lagi.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Tidak dapat membaca konfigurasi instance ini. Periksa alamatnya lalu coba lagi.';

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
  String get instanceCompatibilityTitle =>
      'Tidak dapat menggunakan instance ini';

  @override
  String get instanceCompatibilityRetry => 'Coba lagi';

  @override
  String get instanceCompatibilityUpdateApp => 'Perbarui aplikasi';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Periksa halaman status untuk info terbaru.';

  @override
  String get instanceCompatibilityStatusPageLink => 'halaman status';

  @override
  String get recentInstances => 'Instance terbaru';

  @override
  String removeRecentInstance(String domain) {
    return 'Hapus $domain dari instance terbaru';
  }

  @override
  String get instanceSheetTitle => 'Hubungkan ke instance';

  @override
  String get changeInstance => 'Ubah';

  @override
  String get instanceConnectionRequired => 'Hubungkan ke instance untuk masuk';

  @override
  String get guildNavbarDirectMessages => 'Pesan langsung';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Jelajahi komunitas';

  @override
  String get discoveryExplore => 'Jelajahi';

  @override
  String get discoveryExplorePublicCommunities => 'Jelajahi komunitas publik';

  @override
  String get discoveryListingSubheading =>
      'Ingin mendaftarkan komunitas Anda di sini? Ajukan jika Anda memenuhi persyaratan di pengaturan komunitas Anda > Jelajahi.';

  @override
  String get discoverySearchCommunities => 'Cari komunitas';

  @override
  String get discoveryFilterByLanguage => 'Filter berdasarkan bahasa';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Semua bahasa';

  @override
  String get discoveryAllCategories => 'Semua';

  @override
  String get discoveryCategoryGaming => 'Game';

  @override
  String get discoveryCategoryMusic => 'Musik';

  @override
  String get discoveryCategoryEntertainment => 'Hiburan';

  @override
  String get discoveryCategoryEducation => 'Edukasi';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Sains & teknologi';

  @override
  String get discoveryCategoryContentCreator => 'Kreator konten';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime & manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Film & TV';

  @override
  String get discoveryCategoryOther => 'Lainnya';

  @override
  String get discoveryNoCommunitiesMatch => 'Tidak ada komunitas yang cocok.';

  @override
  String get discoveryJoinCommunity => 'Gabung komunitas';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Sudah bergabung';

  @override
  String discoveryOnlineCount(String count) {
    return '$count online';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString anggota',
      one: '$countString anggota',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Tidak ada deskripsi.';

  @override
  String get discoveryCommunities => 'Komunitas';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Tidak dapat bergabung dengan komunitas ini';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Terjadi kesalahan. Silakan coba lagi sebentar lagi.';

  @override
  String get discoveryJoinErrorFullTitle => 'Komunitas ini sudah penuh';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Komunitas ini telah mencapai batas anggotanya, jadi kamu tidak bisa bergabung sekarang.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Kamu sudah mencapai batas komunitas';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Kamu sudah bergabung dengan jumlah maksimum komunitas. Keluar dari salah satunya lalu coba lagi.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Kamu tidak dapat bergabung dengan komunitas ini';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Kamu telah diblokir dari komunitas ini.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Komunitas ini tidak lagi tersedia';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Mungkin komunitas ini sudah keluar dari Jelajahi atau tidak lagi menerima anggota baru. Segarkan halaman dan kamu tidak akan melihatnya lagi.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Kamu terlalu cepat';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Harap tunggu sebentar dan coba lagi.';

  @override
  String get guildNavbarAddCommunity => 'Tambahkan komunitas';

  @override
  String get guildNavbarHelp => 'Bantuan';

  @override
  String get scrollIndicatorNew => 'Baru';

  @override
  String get scrollIndicatorNewMessages => 'Pesan baru';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Ciutkan $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'dipilih';

  @override
  String get guildNavbarGuildUnread => 'belum dibaca';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sebutan',
      one: '$count sebutan',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'dibisukan';

  @override
  String get authShowPassword => 'Tampilkan kata sandi';

  @override
  String get authHidePassword => 'Sembunyikan kata sandi';

  @override
  String get authCheckStillWorking => 'Masih dikerjakan…';

  @override
  String get authVerificationFailed =>
      'Verifikasi tidak dapat diselesaikan. Coba lagi.';

  @override
  String get chatLoadingMessages => 'Memuat pesan';

  @override
  String get friendsMessageFriend => 'Pesan';

  @override
  String get friendsFriendActions => 'Tindakan teman';

  @override
  String get friendsAcceptRequest => 'Terima permintaan pertemanan';

  @override
  String get friendsDeclineRequest => 'Tolak permintaan pertemanan';

  @override
  String get friendsCancelRequest => 'Batalkan permintaan pertemanan';

  @override
  String get friendsOpenInbox => 'Kotak masuk';

  @override
  String get friendsPageTitle => 'Teman saya';

  @override
  String get friendsActiveNowTitle => 'Aktif sekarang';

  @override
  String get friendsActiveNowEmptyTitle => 'Lagi sepi nih...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Saat teman-teman aktif di saluran suara, aktivitas mereka akan muncul di sini.';

  @override
  String get friendsTabOnline => 'Online';

  @override
  String get friendsTabAll => 'Semua';

  @override
  String get friendsTabPending => 'Tertunda';

  @override
  String get friendsTabBlocked => 'Diblokir';

  @override
  String get friendsSearchOnline => 'Cari teman online';

  @override
  String get friendsSearchAll => 'Cari teman';

  @override
  String get friendsSearchPending => 'Cari permintaan tertunda';

  @override
  String get friendsSearchBlocked => 'Cari pengguna yang diblokir';

  @override
  String get friendsEmptySearchTitle =>
      'Tidak ada teman yang cocok dengan pencarian itu';

  @override
  String get friendsEmptySearchBody => 'Coba nama lain atau periksa ejaanmu.';

  @override
  String get friendsEmptyOnlineTitle => 'Tidak ada teman yang online';

  @override
  String get friendsEmptyOnlineBody =>
      'Saat mereka online, mereka akan muncul di sini.';

  @override
  String get friendsEmptyAllTitle => 'Belum ada teman';

  @override
  String get friendsEmptyAllBody =>
      'Ke mana pun kita pergi, kita butuh lebih banyak teman.';

  @override
  String get friendsEmptyPendingTitle => 'Tidak ada permintaan tertunda';

  @override
  String get friendsEmptyPendingBody =>
      'Permintaan pertemanan tertunda akan muncul di sini.';

  @override
  String get friendsEmptyBlockedBody => 'Kamu belum memblokir siapa pun.';

  @override
  String get friendsOutgoingStatus => 'Permintaan pertemanan keluar';

  @override
  String get friendsBlockedStatus => 'Diblokir';

  @override
  String get profileRemoveFriend => 'Hapus teman';

  @override
  String get profileUnblockUser => 'Buka blokir pengguna';

  @override
  String get profileAcceptFriendRequest => 'Terima permintaan pertemanan';

  @override
  String get profileCancelFriendRequest => 'Batalkan permintaan pertemanan';

  @override
  String get profileSendFriendRequest => 'Tambah teman';

  @override
  String get accountOverflowMenu => 'Opsi akun';

  @override
  String get navHome => 'Beranda';

  @override
  String get navNotifications => 'Notifikasi';

  @override
  String get navYou => 'Kamu';

  @override
  String get guildFolderSettingsTitle => 'Pengaturan folder';

  @override
  String get guildFolderNameLabel => 'Nama folder';

  @override
  String get guildFolderColorLabel => 'Warna folder';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Tampilkan ikon saat diciutkan';

  @override
  String get guildFolderIconLabel => 'Ikon folder';

  @override
  String get guildFolderDelete => 'Hapus folder';

  @override
  String get guildFolderIconFolder => 'Folder';

  @override
  String get guildFolderIconStar => 'Bintang';

  @override
  String get guildFolderIconHeart => 'Hati';

  @override
  String get guildFolderIconBookmark => 'Penanda';

  @override
  String get guildFolderIconGameController => 'Pengontrol game';

  @override
  String get guildFolderIconShield => 'Perisai';

  @override
  String get guildFolderIconMusicNote => 'Not musik';

  @override
  String get guildFolderMarkAsRead => 'Tandai folder sebagai sudah dibaca';

  @override
  String get guildBulkMuteCommunities => 'Bisukan komunitas';

  @override
  String get guildBulkUnmuteCommunities => 'Bunyikan komunitas';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Pengaturan notifikasi komunitas';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Pengaturan privasi komunitas';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Izinkan @everyone dan @here';

  @override
  String get guildBulkAllowRoleMentions => 'Izinkan sebutan peran';

  @override
  String get guildBulkEnableMobilePush => 'Aktifkan notifikasi push seluler';

  @override
  String get guildBulkDisableMobilePush =>
      'Nonaktifkan notifikasi push seluler';

  @override
  String get guildBulkAllowDirectMessages => 'Izinkan pesan langsung';

  @override
  String get guildBulkBlockDirectMessages => 'Blokir pesan langsung';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Izinkan pesan langsung dari bot';

  @override
  String get guildBulkBlockBotDirectMessages => 'Blokir pesan langsung bot';

  @override
  String get guildNavbarGroupDm => 'DM grup';

  @override
  String get guildNavbarCreateChannel => 'Buat saluran';

  @override
  String get guildNavbarChannelType => 'Jenis saluran';

  @override
  String get guildNavbarTextChannel => 'Saluran teks';

  @override
  String get guildNavbarTextChannelDescription =>
      'Kirim pesan, gambar, GIF, dan emoji';

  @override
  String get guildNavbarVoiceChannel => 'Saluran suara';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Ngobrol bareng pakai suara, video, dan berbagi layar';

  @override
  String get guildNavbarLinkChannel => 'Tautkan Saluran';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Akses cepat ke situs web atau sumber daya eksternal';

  @override
  String get guildNavbarNameLabel => 'Nama';

  @override
  String get guildNavbarNewChannelHint => 'saluran-baru';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Pilih jenis saluran';

  @override
  String get guildNavbarPrivateChannel => 'Saluran pribadi';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Hanya anggota dan peran yang dipilih yang dapat melihat saluran ini.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Tambahkan anggota atau peran';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Cari anggota atau peran';

  @override
  String get guildNavbarCreateCategory => 'Buat kategori';

  @override
  String get guildNavbarNewCategoryHint => 'Kategori baru';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Undang teman ke $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Penerima akan dibawa ke #$channelName';
  }

  @override
  String get guildNavbarSearchFriends => 'Cari teman';

  @override
  String get guildNavbarNoFriendsYet => 'Belum ada teman';

  @override
  String get guildNavbarNoResults => 'Tidak ada hasil';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Atau, kirim tautan undangan ke teman:';

  @override
  String get guildNavbarInviteLink => 'Tautan undangan';

  @override
  String get guildNavbarCopy => 'Salin';

  @override
  String get guildNavbarCopied => 'Disalin!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Tautan undangan Anda kedaluwarsa dalam 7 hari.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Tautan undangan ini tidak akan kedaluwarsa.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Tautan undangan Anda kedaluwarsa dalam $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Edit tautan undangan';

  @override
  String get guildNavbarInviteLinkSettings => 'Pengaturan tautan undangan';

  @override
  String get guildNavbarExpireAfter => 'Kedaluwarsa setelah';

  @override
  String get guildNavbarMaxUses => 'Jumlah penggunaan maksimal';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Berikan Keanggotaan Sementara';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Anggota akan dihapus saat offline kecuali peran diberikan';

  @override
  String get guildNavbarCreateNewLink => 'Buat tautan baru';

  @override
  String get guildNavbarSent => 'Terkirim';

  @override
  String get guildNavbarInvite => 'Undang';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Tinggalkan komunitas';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Apakah Anda yakin ingin meninggalkan komunitas ini? Anda tidak akan dapat melihat pesan apa pun lagi.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Tinggalkan komunitas';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Hapus pesanmu di komunitas ini?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Hapus permanen semua pesan yang Anda kirim di sini, di semua saluran. Tidak dapat dibatalkan.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Hapus pesan saya';

  @override
  String get guildNavbarDeletedYourMessages => 'Pesan Anda telah dihapus';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Tidak dapat menghapus pesanmu';

  @override
  String get guildNavbarRemoveOverride => 'Hapus penggantian';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Dibisukan hingga $formattedDate';
  }

  @override
  String get channelMutedHint => 'Dibisukan';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Hanya dapat diakses oleh staf $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Undangan saat ini dijeda di komunitas ini';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Undangan dijeda setelah dugaan serangan';

  @override
  String get guildNavbarDurationNever => 'tidak pernah';

  @override
  String get guildNavbarDuration30Minutes => '30 menit';

  @override
  String get guildNavbarDuration1Hour => '1 jam';

  @override
  String get guildNavbarDuration6Hours => '6 jam';

  @override
  String get guildNavbarDuration12Hours => '12 jam';

  @override
  String get guildNavbarDuration1Day => '1 hari';

  @override
  String get guildNavbarDuration7Days => '7 hari';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count detik';
  }

  @override
  String get guildNavbarNever => 'Tidak pernah';

  @override
  String get guildNavbarNoLimit => 'Tanpa batas';

  @override
  String get guildNavbarOneUse => '1 kali pakai';

  @override
  String guildNavbarUses(int count) {
    return '$count penggunaan';
  }

  @override
  String get guildMenuMarkAsRead => 'Tandai sudah dibaca';

  @override
  String get guildMenuInviteMembers => 'Undang anggota';

  @override
  String get guildMenuCommunitySettings => 'Pengaturan komunitas';

  @override
  String get guildMenuEditCommunityProfile => 'Edit profil komunitas';

  @override
  String get guildMenuUnmuteCommunity => 'Bunyikan komunitas';

  @override
  String get guildMenuMuteCommunity => 'Bisukan komunitas';

  @override
  String get guildMenuHideMutedChannels => 'Sembunyikan saluran yang dibisukan';

  @override
  String get guildMenuDebugCommunity => 'Debug komunitas';

  @override
  String get guildMenuCopyCommunityId => 'Salin ID komunitas';

  @override
  String get guildMenuReportCommunity => 'Laporkan komunitas';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Hingga $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Umum';

  @override
  String get guildMenuSettingsRoles => 'Peran & Izin';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Stiker';

  @override
  String get guildMenuSettingsSafetyModeration => 'Keamanan & Moderasi';

  @override
  String get guildMenuSettingsActivityLog => 'Log aktivitas';

  @override
  String get guildMenuSettingsWebhooks => 'Webhook';

  @override
  String get guildMenuSettingsDiscovery => 'Jelajahi';

  @override
  String get guildMenuSettingsMembers => 'Anggota';

  @override
  String get guildMenuSettingsInviteLinks => 'Undangan';

  @override
  String get guildMenuSettingsBans => 'Pemblokiran';

  @override
  String get guildMenuSettingsChannels => 'Saluran';

  @override
  String get guildSettingsNoPermission =>
      'Anda tidak punya izin untuk melihat tab pengaturan ini.';

  @override
  String get guildSettingsOverviewIconTitle => 'Ikon';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banner';

  @override
  String get guildSettingsOverviewNameTitle => 'Nama';

  @override
  String get guildSettingsOverviewNameHint => 'Komunitas saya yang keren';

  @override
  String get guildSettingsCreateRole => 'Buat peran';

  @override
  String get guildSettingsRolesListTitle => 'Peran';

  @override
  String get guildSettingsRolesNewRole => 'Peran baru';

  @override
  String get guildSettingsRolesDeleteRole => 'Hapus peran';

  @override
  String get guildSettingsRolesBackToRoles => 'Kembali ke peran';

  @override
  String get guildSettingsBackToSettings => 'Kembali ke pengaturan';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Edit \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Konfigurasi pengaturan dan izin peran';

  @override
  String get guildSettingsRolesDisplaySection => 'Tampilan';

  @override
  String get guildSettingsRolesRoleName => 'Nama peran';

  @override
  String get guildSettingsRolesRoleColor => 'Warna peran';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Ketik warna (hex, rgb(), hsl(), atau nama) atau gunakan pemilih.';

  @override
  String get guildSettingsRolesShowSeparately =>
      'Tampilkan peran ini secara terpisah';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Mencantumkan anggota dengan peran ini di bagiannya sendiri dalam daftar anggota.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Izinkan sebutan untuk peran ini';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Anggota dengan izin \"$permission\" selalu dapat menyebut peran, terlepas dari pengaturan ini.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Ikon peran';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Unggah gambar atau pilih emoji. Di samping nama anggota tampil ikon dari peran tertingginya yang punya ikon.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Minimal $minimumSize, maksimal $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Unggah ikon peran';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Ikon peran saat ini, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Ikon peran saat ini, gambar yang diunggah';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Pilih emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Unggah gambar';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Hapus ikon';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Ikon animasi tidak didukung. Gunakan gambar statis.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Jenis file ini tidak didukung. Jenis yang didukung: $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Gambar ini tidak bisa dimuat. Coba gambar lain.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Begini tampilan pesan';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Ikon peran, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Pangkas ikon peran';

  @override
  String get roleIconCropSave => 'Simpan ikon';

  @override
  String get roleIconCropSkip => 'Lewati pemotongan';

  @override
  String get roleIconCropFailed => 'Gagal memotong ikon. Coba lagi.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Seret untuk mengubah posisi ikon peran dan gunakan roda gulir atau cubit untuk memperbesar. Ukuran minimum yang disarankan adalah $minimumWidth×$minimumHeight piksel.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Gunakan tombol ini untuk menghapus semua izin dengan cepat.';

  @override
  String get guildSettingsRolesClearPermissions => 'Hapus izin';

  @override
  String get guildSettingsRolesPermissionsSection => 'Izin';

  @override
  String get guildSettingsRolesSearchPermissions => 'Cari izin';

  @override
  String get guildSettingsRolesDenseLayout => 'Tata letak rapat';

  @override
  String get guildSettingsRolesComfyLayout => 'Tata letak nyaman';

  @override
  String get guildSettingsRolesSingleColumn => 'Satu kolom';

  @override
  String get guildSettingsRolesTwoColumns => 'Dua kolom';

  @override
  String get guildSettingsRolesNoPermissionsFound =>
      'Tidak ada izin yang ditemukan';

  @override
  String get guildSettingsRolesHoistOrder => 'Urutan hoist';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Setel ulang ke default';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Seret peran untuk menyesuaikan urutan kemunculannya di daftar anggota.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Tidak ada peran yang ditampilkan terpisah. Aktifkan \"Tampilkan peran ini secara terpisah\" pada sebuah peran untuk melihatnya di sini.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Anda memerlukan izin \"$permission\" untuk mengedit izin ini';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Kamu tidak dapat mengedit peran yang setara atau di atas peran tertinggimu';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Kamu tidak dapat memberikan izin yang tidak kamu miliki';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Anda tidak dapat menghapus izin ini karena akan menghapusnya dari diri Anda sendiri';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Peran berhasil diperbarui';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Peran berhasil dibuat';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Peran berhasil dihapus';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Urutan hoist diatur ulang ke default';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Nama peran wajib diisi';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Beri nama peran sebelum menyimpan.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'Tidak dapat membuat peran';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Tidak dapat memperbarui peran';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Tidak dapat menghapus peran';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" tidak dapat dihapus. Coba lagi.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Tidak dapat mengatur ulang urutan tampilan';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'Coba lagi sebentar lagi.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Yakin Anda ingin menghapus peran $name? Anggota mana pun dengan peran ini tidak akan memilikinya lagi.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Seluruh komunitas';

  @override
  String get permissionCategoryMessagesMedia => 'Pesan & media';

  @override
  String get permissionCategoryModeration => 'Moderasi';

  @override
  String get permissionCategoryChannelAccess => 'Akses saluran';

  @override
  String get permissionCategoryChannelManagement => 'Manajemen saluran';

  @override
  String get permissionCategoryAudioVideo => 'Audio & video';

  @override
  String get permissionAdministrator => 'Administrator';

  @override
  String get permissionAdministratorDescription =>
      'Memberikan semua izin dan melewati pembatasan saluran. Sangat sensitif.';

  @override
  String get permissionViewActivityLog => 'Lihat log aktivitas';

  @override
  String get permissionViewActivityLogDescription =>
      'Melihat log aktivitas komunitas tentang perubahan dan tindakan moderasi.';

  @override
  String get permissionManageCommunity => 'Kelola komunitas';

  @override
  String get permissionManageCommunityDescription =>
      'Edit pengaturan global seperti nama, deskripsi, dan ikon.';

  @override
  String get permissionManageRoles => 'Kelola peran';

  @override
  String get permissionManageRolesDescription =>
      'Buat, edit, atau hapus peran di bawah peran tertinggimu. Juga memungkinkan pengeditan penimpaan izin saluran.';

  @override
  String get permissionManageChannels => 'Kelola saluran';

  @override
  String get permissionManageChannel => 'Kelola saluran';

  @override
  String get permissionManageChannelDescription =>
      'Ganti nama dan edit pengaturan saluran ini.';

  @override
  String get permissionManagePermissions => 'Kelola izin';

  @override
  String get permissionManagePermissionsDescription =>
      'Edit penimpaan untuk peran dan anggota di saluran ini.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Buat, edit, atau hapus webhook untuk saluran ini.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Lihat daftar anggota untuk saluran ini.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Kelola tautan undangan untuk saluran ini.';

  @override
  String get permissionOverwriteDeny => 'Tolak';

  @override
  String get permissionOverwriteInherit => 'Netral (ikuti pengaturan)';

  @override
  String get permissionOverwriteAllow => 'Izinkan';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Gunakan tombol ini untuk mengatur semua izin dengan cepat.';

  @override
  String get permissionManageChannelsDescription =>
      'Buat, edit, atau hapus saluran dan kategori.';

  @override
  String get permissionKickMembers => 'Keluarkan anggota';

  @override
  String get permissionBanMembers => 'Blokir anggota';

  @override
  String get permissionCreateInviteLinks => 'Buat tautan undangan';

  @override
  String get permissionChangeOwnNickname => 'Ubah nama panggilan sendiri';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Perbarui nama panggilanmu sendiri.';

  @override
  String get permissionManageNicknames => 'Kelola nama panggilan';

  @override
  String get permissionManageNicknamesDescription =>
      'Ubah nama panggilan anggota lain.';

  @override
  String get permissionCreateEmojiStickers => 'Buat emoji & stiker';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Unggah emoji dan stiker baru, serta kelola kreasimu sendiri.';

  @override
  String get permissionManageEmojiStickers => 'Kelola emoji & stiker';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Edit atau hapus emoji dan stiker yang dibuat oleh anggota lain.';

  @override
  String get permissionManageWebhooks => 'Kelola webhook';

  @override
  String get permissionManageWebhooksDescription =>
      'Buat, edit, atau hapus webhook.';

  @override
  String get permissionSendMessages => 'Kirim pesan';

  @override
  String get permissionSendTtsMessages => 'Kirim pesan TTS';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Kirim pesan text-to-speech.';

  @override
  String get permissionManageMessages => 'Kelola pesan';

  @override
  String get permissionManageMessagesDescription =>
      'Hapus pesan anggota lain. Penyematan diatur secara terpisah.';

  @override
  String get permissionPinMessages => 'Sematkan pesan';

  @override
  String get permissionEmbedLinks => 'Sematkan tautan';

  @override
  String get permissionAttachFiles => 'Lampirkan file';

  @override
  String get permissionMentionEveryone => 'Gunakan @everyone/@here dan @role';

  @override
  String get permissionMentionEveryoneDescription =>
      'Sebut semua orang atau peran apa pun (meskipun peran tersebut tidak disetel agar dapat disebut).';

  @override
  String get permissionUseExternalEmoji => 'Gunakan emoji eksternal';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Gunakan emoji dari komunitas lain.';

  @override
  String get permissionUseExternalStickers => 'Gunakan stiker eksternal';

  @override
  String get permissionAddReactions => 'Tambahkan reaksi';

  @override
  String get permissionAddReactionsDescription =>
      'Tambahkan reaksi baru ke pesan.';

  @override
  String get permissionBypassSlowmode => 'Lewati mode lambat';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Abaikan batas laju pesan per saluran.';

  @override
  String get permissionTimeOutMembers => 'Beri batas waktu anggota';

  @override
  String get permissionTimeOutMembersDescription =>
      'Mencegah anggota mengirim pesan, bereaksi, dan bergabung ke saluran suara selama durasi tertentu.';

  @override
  String get permissionViewChannel => 'Lihat saluran';

  @override
  String get permissionViewChannelMembers => 'Lihat anggota saluran';

  @override
  String get permissionViewChannelMembersDescription =>
      'Lihat daftar anggota untuk saluran di komunitas ini.';

  @override
  String get permissionConnect => 'Sambungkan';

  @override
  String get permissionSpeak => 'Bicara';

  @override
  String get permissionStreamVideo => 'Streaming video';

  @override
  String get permissionUseVoiceActivity => 'Gunakan aktivitas suara';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Tanpa izin ini, push-to-talk wajib digunakan.';

  @override
  String get permissionPrioritySpeaker => 'Pembicara prioritas';

  @override
  String get permissionMuteMembers => 'Bisukan anggota';

  @override
  String get permissionDeafenMembers => 'Bisukan suara masuk anggota';

  @override
  String get permissionMoveMembers => 'Pindahkan anggota';

  @override
  String get permissionMoveMembersDescription =>
      'Seret anggota antar saluran yang dapat mereka akses.';

  @override
  String get permissionSetVoiceRegion => 'Atur wilayah suara';

  @override
  String get permissionManageThreads => 'Kelola utas';

  @override
  String get permissionManageThreadsDescription =>
      'Ganti nama, arsipkan, kunci, dan hapus utas, atur mode lambatnya, dan lihat utas pribadi.';

  @override
  String get permissionCreatePublicThreads => 'Buat utas publik';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Memulai utas yang dapat dilihat oleh semua orang yang dapat melihat saluran.';

  @override
  String get permissionCreatePrivateThreads => 'Buat utas pribadi';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Memulai utas khusus undangan.';

  @override
  String get permissionSendMessagesInThreads => 'Kirim pesan di utas';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Mengirim pesan di utas dan postingan forum.';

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
  String get threadErrorArchived => 'Utas ini telah diarsipkan.';

  @override
  String get threadErrorLocked =>
      'Utas ini dikunci. Hanya moderator yang dapat memposting atau membukanya kembali.';

  @override
  String get threadErrorAlreadyCreated => 'Pesan ini sudah memiliki utas.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Komunitas ini telah mencapai batas utas aktif.';

  @override
  String get threadErrorMaxMembers => 'Utas ini telah mencapai batas anggota.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Hanya satu postingan yang bisa disematkan di forum ini.';

  @override
  String get threadErrorMaxForumTags =>
      'Forum bisa memiliki paling banyak 20 tag.';

  @override
  String get threadErrorTagNamesUnique => 'Nama tag harus unik.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Tambahkan tag yang bisa dipakai semua orang sebelum mewajibkan tag.';

  @override
  String get threadErrorTagRequired =>
      'Pilih setidaknya satu tag untuk postingan ini.';

  @override
  String get threadErrorUnknownTag =>
      'Salah satu tag yang dipilih sudah tidak ada.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Pengaturan notifikasi tersebut tidak valid untuk utas.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Postingan masih diindeks. Coba lagi sebentar lagi.';

  @override
  String get threadErrorInvalidChannelType =>
      'Tindakan ini tidak tersedia di saluran ini.';

  @override
  String get threadCreate => 'Buat utas';

  @override
  String get threadName => 'Nama utas';

  @override
  String get threadNameRequired => 'Beri nama untuk utas ini.';

  @override
  String get threadNewThreadPlaceholder => 'Utas baru';

  @override
  String get threadPrivate => 'Utas pribadi';

  @override
  String get threadPrivateDescription =>
      'Hanya orang yang Anda undang dan moderator yang dapat melihat utas ini.';

  @override
  String get threadStarterMessage => 'Pesan';

  @override
  String get threadStarterMessagePlaceholder =>
      'Masukkan pesan untuk memulai percakapan!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Kamu bisa memulai utas lain dalam $seconds detik.',
      one: 'Kamu bisa memulai utas lain dalam $seconds detik.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Gagal memulai utas: $detail';
  }

  @override
  String get threadBrowserTitle => 'Utas';

  @override
  String get threadBrowserActive => 'Aktif';

  @override
  String get threadBrowserArchived => 'Ditutup';

  @override
  String get threadBrowserJoined => 'Bergabung';

  @override
  String get threadBrowserOtherActive => 'Utas aktif lainnya';

  @override
  String get threadBrowserPublic => 'Utas publik';

  @override
  String get threadBrowserPrivate => 'Utas pribadi';

  @override
  String get threadBrowserEmpty =>
      'Tidak ada utas. Tetap fokus pada satu percakapan dengan utas, saluran teks sementara.';

  @override
  String get threadBrowserArchivedEmpty => 'Tidak ada utas yang ditutup.';

  @override
  String get threadBrowserLoadMore => 'Muat lainnya';

  @override
  String get threadBrowserSearch => 'Cari utas';

  @override
  String get threadBrowserSearchEmpty => 'Tidak ada utas yang cocok';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Coba nama lain atau periksa tab lainnya.';

  @override
  String get threadBrowserSearchFailed =>
      'Tidak dapat mencari utas. Coba lagi nanti.';

  @override
  String get threadBrowserSearchIndexing =>
      'Pencarian sedang disiapkan untuk komunitas ini. Mencoba lagi segera...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan',
      one: '$count pesan',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Beberapa peran yang disebut tidak ditambahkan ke utas ini.';

  @override
  String get threadMembers => 'Anggota utas';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anggota',
      one: '$count anggota',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Belum ada yang bergabung ke utas ini.';

  @override
  String threadRemoveMember(String name) {
    return 'Keluarkan $name dari utas';
  }

  @override
  String get threadJoin => 'Gabung ke utas';

  @override
  String get threadLeave => 'Tinggalkan utas';

  @override
  String get threadJoinNotice =>
      'Gabung ke utas ini untuk mengikutinya di daftar saluran Anda dan mendapatkan notifikasi.';

  @override
  String get threadArchivedNotice =>
      'Utas ini ditutup. Mengirim pesan akan membukanya kembali.';

  @override
  String get threadLockedNotice =>
      'Utas ini dikunci. Hanya moderator yang dapat mengirim pesan.';

  @override
  String get threadArchive => 'Tutup utas';

  @override
  String get threadUnarchive => 'Buka kembali utas';

  @override
  String get threadLock => 'Kunci utas';

  @override
  String get threadUnlock => 'Buka kunci utas';

  @override
  String get threadDelete => 'Hapus utas';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Yakin ingin menghapus $threadName? Tindakan ini tidak bisa dibatalkan.';
  }

  @override
  String get threadDeleted => 'Utas dihapus';

  @override
  String get threadMarkAsRead => 'Tandai sudah dibaca';

  @override
  String get threadMute => 'Bisukan utas';

  @override
  String get threadUnmute => 'Bunyikan utas';

  @override
  String get threadMuted => 'Utas dibisukan';

  @override
  String get threadUnmuted => 'Utas dibunyikan';

  @override
  String get threadNotificationSettings => 'Pengaturan notifikasi';

  @override
  String get threadNotificationParentDefault => 'Gunakan default saluran';

  @override
  String get threadCopyLink => 'Salin tautan';

  @override
  String get threadCopyId => 'Salin ID utas';

  @override
  String get threadMoreOptions => 'Opsi lainnya';

  @override
  String get threadSettings => 'Pengaturan utas';

  @override
  String get threadSettingsSaved => 'Pengaturan utas disimpan';

  @override
  String get threadAutoArchive => 'Sembunyikan setelah tidak aktif';

  @override
  String get threadAutoArchiveDescription =>
      'Utas tidak lagi muncul di daftar saluran setelah tidak aktif selama periode ini.';

  @override
  String get threadDefaultAutoArchive =>
      'Sembunyikan setelah tidak aktif secara default';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Utas baru tidak lagi muncul di daftar saluran setelah tidak aktif selama periode ini.';

  @override
  String get threadDefaultSlowmode => 'Mode lambat utas default';

  @override
  String get threadAutoArchiveOneHour => '1 Jam';

  @override
  String get threadAutoArchiveOneDay => '24 Jam';

  @override
  String get threadAutoArchiveThreeDays => '3 Hari';

  @override
  String get threadAutoArchiveOneWeek => '1 Minggu';

  @override
  String get threadInvitable => 'Izinkan siapa saja untuk mengundang';

  @override
  String get threadInvitableDescription =>
      'Anggota utas pribadi ini bisa menambahkan orang lain.';

  @override
  String threadStartedBy(String name) {
    return 'Dimulai oleh $name';
  }

  @override
  String get threadStarterDeleted => 'Pesan asli telah dihapus.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username memulai utas: $threadLink. Lihat $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'semua utas';

  @override
  String get systemThreadCreatedThreadFallback => 'sebuah utas';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username memulai utas.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Belum ada emoji kustom.';

  @override
  String get guildSettingsStickersEmpty => 'Belum ada stiker kustom.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Verifikasi anggota';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Pilih apa yang harus dimiliki anggota sebelum mereka dapat memposting atau mengirim DM ke anggota komunitas.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Anggota dengan peran dapat melewati pemeriksaan ini. Untuk ruang publik, kami sarankan untuk mengaktifkan verifikasi.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Komunitas yang terdaftar di Jelajahi minimal memerlukan verifikasi email. Kamu tidak bisa memilih \"Tidak ada\" selama komunitasmu terdaftar di Jelajahi.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Konten dewasa & peringatan konten';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Konfigurasikan pelabelan konten dewasa dan peringatan konten opsional untuk anggota.';

  @override
  String get guildSettingsModerationMatureToggle => 'Konten dewasa';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Tandai komunitas ini sebagai berisi konten dewasa.';

  @override
  String get guildSettingsVerificationNone => 'Tidak ada';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Tidak perlu verifikasi.';

  @override
  String get guildSettingsVerificationLow => 'Rendah';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Memerlukan alamat email terverifikasi.';

  @override
  String get guildSettingsVerificationMedium => 'Sedang';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Membutuhkan alamat email terverifikasi, dan akun yang berusia minimal 5 menit.';

  @override
  String get guildSettingsVerificationHigh => 'Tinggi';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Memerlukan semua yang ada di tingkat sedang, ditambah menjadi anggota komunitas setidaknya selama 10 menit.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Lacak tindakan moderator di seluruh komunitas.';

  @override
  String get guildSettingsAuditLogEmpty => 'Belum ada log';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Tindakan moderasi dan perubahan komunitas akan muncul di sini.';

  @override
  String get guildSettingsAuditLogFilterFailed =>
      'Couldn\'t load that filter. Choose it again to retry.';

  @override
  String get guildSettingsAuditLogLoadMoreFailed =>
      'Couldn\'t load older entries.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Semua pengguna';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Semua tindakan';

  @override
  String get guildSettingsAuditLogNoReason =>
      'Tidak ada alasan yang diberikan.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Pengguna tidak dikenal';

  @override
  String get guildSettingsAuditLogReason => 'Alasan';

  @override
  String get guildSettingsAuditLogSomeone => 'seseorang';

  @override
  String get guildSettingsAuditLogSomething => 'sesuatu';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'entitas tidak dikenal';

  @override
  String get guildSettingsAuditLogNothing => 'tidak ada';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Target tidak diketahui';

  @override
  String get auditLogActionGuildUpdate => 'Komunitas diperbarui';

  @override
  String get auditLogActionChannelCreate => 'Saluran dibuat';

  @override
  String get auditLogActionChannelUpdate => 'Saluran diperbarui';

  @override
  String get auditLogActionChannelDelete => 'Saluran dihapus';

  @override
  String get auditLogActionThreadCreate => 'Utas dibuat';

  @override
  String get auditLogActionThreadUpdate => 'Utas diperbarui';

  @override
  String get auditLogActionThreadDelete => 'Utas dihapus';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Timpa saluran ditambahkan';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Timpaan saluran diperbarui';

  @override
  String get auditLogActionChannelOverwriteDelete => 'Timpaan saluran dihapus';

  @override
  String get auditLogActionMemberKick => 'Anggota dikeluarkan';

  @override
  String get auditLogActionMemberPrune => 'Anggota dihapus';

  @override
  String get auditLogActionMemberBanAdd => 'Anggota diblokir';

  @override
  String get auditLogActionMemberBanRemove => 'Pemblokiran anggota dibatalkan';

  @override
  String get auditLogActionMemberUpdate => 'Anggota diperbarui';

  @override
  String get auditLogActionMemberRoleUpdate => 'Peran anggota diperbarui';

  @override
  String get auditLogActionMemberMove => 'Anggota dipindahkan';

  @override
  String get auditLogActionMemberDisconnect => 'Anggota diputus dari suara';

  @override
  String get auditLogActionBotAdd => 'Bot ditambahkan';

  @override
  String get auditLogActionRoleCreate => 'Peran dibuat';

  @override
  String get auditLogActionRoleUpdate => 'Peran diperbarui';

  @override
  String get auditLogActionRoleDelete => 'Peran dihapus';

  @override
  String get auditLogActionInviteCreate => 'Undangan dibuat';

  @override
  String get auditLogActionInviteUpdate => 'Undangan diperbarui';

  @override
  String get auditLogActionInviteDelete => 'Undangan dihapus';

  @override
  String get auditLogActionWebhookCreate => 'Webhook dibuat';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook diperbarui';

  @override
  String get auditLogActionWebhookDelete => 'Webhook dihapus';

  @override
  String get auditLogActionEmojiCreate => 'Emoji dibuat';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji diperbarui';

  @override
  String get auditLogActionEmojiDelete => 'Emoji dihapus';

  @override
  String get auditLogActionStickerCreate => 'Stiker dibuat';

  @override
  String get auditLogActionStickerUpdate => 'Stiker diperbarui';

  @override
  String get auditLogActionStickerDelete => 'Stiker dihapus';

  @override
  String get auditLogActionMessageDelete => 'Pesan dihapus';

  @override
  String get auditLogActionMessageBulkDelete => 'Pesan dihapus';

  @override
  String get auditLogActionMessagePin => 'Pesan disematkan';

  @override
  String get auditLogActionMessageUnpin => 'Sematan pesan dilepas';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor memperbarui pengaturan komunitas.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor membuat saluran $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor memperbarui saluran $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor menghapus saluran $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor memulai utas $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor memperbarui utas $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor menghapus utas $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor menambahkan izin saluran untuk $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor menambahkan izin saluran untuk $target di $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor memperbarui izin saluran untuk $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor memperbarui izin saluran untuk $target di $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor menghapus izin saluran untuk $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor menghapus izin saluran untuk $target di $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor mengeluarkan $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor memblokir $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor mengeluarkan $target dari daftar blokir.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor memperbarui $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor memperbarui peran untuk $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor membersihkan anggota tidak aktif.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor menghapus anggota yang tidak aktif selama $days hari.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor memindahkan $target ke saluran suara lain.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor memindahkan $target ke $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor memutuskan sambungan $target dari suara.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor menambahkan bot $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor membuat peran $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor memperbarui peran $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor menghapus peran $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor membuat undangan $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor membuat undangan $target untuk $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor memperbarui undangan $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor memperbarui undangan $target untuk $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor menghapus undangan $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor menghapus undangan $target untuk $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor membuat webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor memperbarui webhook $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor menghapus webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor menambahkan emoji $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor memperbarui emoji $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor menghapus emoji $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor menambahkan stiker $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor memperbarui stiker $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor menghapus stiker $target.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor menghapus pesan.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor menghapus pesan di $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor menghapus beberapa pesan.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor menghapus $count pesan.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor menghapus beberapa pesan di $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor menghapus $count pesan di $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor menyematkan pesan.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor menyematkan pesan di $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor mengeluarkan pesan dari sematan.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor menghapus sematan pesan di $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor melakukan tindakan audit pada $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Mengubah $field dari $oldValue ke $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Ubah $field menjadi $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Menghapus $field (sebelumnya $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Diperbarui $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Mengganti nama komunitas menjadi $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Memperbarui ikon komunitas.';

  @override
  String get auditLogChangePausedInvites => 'Menjeda undangan.';

  @override
  String get auditLogChangeResumedInvites => 'Melanjutkan undangan.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Mengaktifkan banner terpisah.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Menonaktifkan banner terpisah.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Mengizinkan nama saluran teks yang fleksibel.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Berhenti mengizinkan nama saluran teks yang fleksibel.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Menyembunyikan mahkota pemilik komunitas.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Berhenti menyembunyikan mahkota pemilik komunitas.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Mengizinkan pihak lain menyalin emoji komunitas ini.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Berhenti mengizinkan pihak lain menyalin emoji komunitas ini.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Mengizinkan pihak lain menyalin stiker komunitas ini.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Berhenti mengizinkan pihak lain menyalin stiker komunitas ini.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Mengganti nama saluran menjadi $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Menghapus topik.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Mengubah topik menjadi $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent => 'Konten dewasa diaktifkan.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Konten dewasa dinonaktifkan.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Ubah nama panggilan menjadi $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Menghapus nama panggilan $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Membisukan anggota.';

  @override
  String get auditLogChangeUnmutedMember => 'Membatalkan pembungkaman anggota.';

  @override
  String get auditLogChangeDeafenedMember => 'Meredam anggota.';

  @override
  String get auditLogChangeUndeafenedMember =>
      'Membatalkan pembungkaman anggota.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Menambahkan $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Menghapus $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Mengatur ikon peran ke $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Mengubah ikon peran dari $oldEmoji menjadi $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Menghapus ikon peran';

  @override
  String get auditLogChangeRoleIconSet => 'Mengatur ikon peran kustom';

  @override
  String get auditLogChangeRoleIconChanged => 'Mengubah ikon peran kustom';

  @override
  String get auditLogChangeRoleIconRemoved => 'Menghapus ikon peran kustom';

  @override
  String auditLogOptionChannel(String value) {
    return 'Saluran: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Pesan: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Diundang oleh $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menghapus $count pesan.',
      one: 'Menghapus $count pesan.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menghapus $count anggota.',
      one: 'Menghapus $count anggota.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Undangan ini tidak akan kedaluwarsa.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Memberikan keanggotaan sementara.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Memberikan keanggotaan permanen.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Lihat dan kelola setiap webhook yang dikonfigurasi di seluruh komunitasmu.';

  @override
  String get guildSettingsWebhooksEmpty => 'Tidak ada webhook';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Komunitas ini belum memiliki webhook. Buka $channelSettingsPath untuk membuatnya.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Anda memerlukan izin \"$permission\" untuk melihat dan mengedit webhook untuk komunitas ini.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'Gagal memuat webhook';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Terjadi error saat memuat webhook. Coba lagi.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhook diperbarui';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'Gagal memperbarui webhook';

  @override
  String get guildSettingsUnknownChannel => 'Saluran tidak dikenal';

  @override
  String get guildSettingsCopiedUrl => 'URL disalin ke papan klip';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Daftarkan komunitasmu di Jelajahi agar orang lain dapat menemukannya dan bergabung.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Anggota tidak cukup';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anggota',
    );
    return 'Komunitasmu perlu memiliki setidaknya $_temp0 sebelum bisa terdaftar di Jelajahi.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Status:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Tertunda';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Disetujui';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Ditolak';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Dihapus';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Alasan: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Komunitasmu terdaftar di Jelajahi. Kamu bisa memperbarui detail pendaftaranmu di bawah atau menarik pengajuan untuk menghapusnya.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Pengajuanmu sedang ditinjau. Kamu masih bisa memperbarui detail pendaftaranmu atau menarik pengajuannya.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategori';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Pilih kategori yang paling sesuai dengan komunitasmu. Kamu bisa mengubahnya kapan saja.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Bahasa utama';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Bahasa yang digunakan sebagian besar anggota komunitasmu. Dipakai untuk memfilter hasil di Jelajahi.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Deskripsi';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Jelaskan tentang komunitasmu';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'Deskripsi wajib diisi.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Deskripsi harus minimal $minLength karakter.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Deskripsi tidak boleh lebih dari $maxLength karakter.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Tag khusus';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Hingga $maxTags tag membantu orang menemukan komunitasmu. Tag ini muncul saat orang mencari di Jelajahi.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'Tambahkan tag lalu tekan Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Tambah';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Hapus tag $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Tidak dapat menambahkan tag';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Tag harus terdiri dari 2 hingga $maxLength karakter dan alfanumerik.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Kamu hanya dapat menambahkan hingga $maxTags tag.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Terapkan';

  @override
  String get guildSettingsDiscoverySave => 'Simpan';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Tarik pengajuan';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Pengajuan ke Jelajahi terkirim';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Pendaftaran di Jelajahi diperbarui';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Pengajuan ke Jelajahi ditarik';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Tidak dapat menarik pengajuan';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Coba lagi sebentar lagi.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Cari berdasarkan nama pengguna atau ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count anggota';
  }

  @override
  String get guildMembersRecentTitle => 'Anggota terbaru';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Menampilkan $displayedCount dari $totalCount total anggota';
  }

  @override
  String get guildMembersSort => 'Urutkan';

  @override
  String get guildSettingsMembersSortNewest => 'Terbaru dulu';

  @override
  String get guildMembersSortOldest => 'Terlama dulu';

  @override
  String get guildMembersColumnName => 'Nama';

  @override
  String get guildMembersColumnMemberSince => 'Anggota sejak';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Bergabung dengan $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Metode gabung';

  @override
  String get guildMembersColumnRoles => 'Peran';

  @override
  String get guildMembersFilterMemberSince =>
      'Filter berdasarkan tanggal bergabung';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filter berdasarkan tanggal pembuatan akun';

  @override
  String get guildMembersFilterJoinMethod => 'Filter berdasarkan metode gabung';

  @override
  String get guildMembersFilterRoles => 'Filter berdasarkan peran';

  @override
  String get guildMembersFilterAll => 'Semua';

  @override
  String get guildMembersFilterPast1Hour => '1 jam terakhir';

  @override
  String get guildMembersFilterPast24Hours => '24 jam terakhir';

  @override
  String get guildMembersFilterPast7Days => '7 hari terakhir';

  @override
  String get guildMembersFilterPast2Weeks => '2 minggu terakhir';

  @override
  String get guildMembersFilterPast3Weeks => '3 minggu terakhir';

  @override
  String get guildMembersFilterPast4Weeks => '4 minggu terakhir';

  @override
  String get guildMembersFilterPast3Months => '3 bulan terakhir';

  @override
  String get guildMembersFilterCustomRange => 'Rentang khusus...';

  @override
  String get guildMembersDateRangeTitle => 'Rentang tanggal khusus';

  @override
  String get guildMembersDateAfter => 'Setelah tanggal';

  @override
  String get guildMembersDateBefore => 'Sebelum tanggal';

  @override
  String get guildMembersClearAll => 'Hapus semua';

  @override
  String get guildMembersRowsPerPage => 'Baris per halaman';

  @override
  String get guildMembersEmptySearch =>
      'Tidak ada yang cocok dengan pencarian itu.';

  @override
  String get guildMembersLoadError =>
      'Terjadi kesalahan saat memuat anggota. Coba lagi nanti.';

  @override
  String get guildMembersIndexing => 'Mengindeks anggota…';

  @override
  String get guildMembersJoinSourceCreator => 'Pembuat komunitas';

  @override
  String get guildMembersJoinSourceInvite => 'Undang';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Undangan ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Diundang oleh $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'URL kustom';

  @override
  String get guildMembersJoinSourceBotInvite => 'Undangan bot';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Admin platform';

  @override
  String get guildMembersJoinSourceDiscovery => 'Jelajahi';

  @override
  String get guildMembersJoinMethodUnknown => 'Tidak diketahui';

  @override
  String get guildMembersCommunityOwner => 'Pemilik komunitas';

  @override
  String get guildMembersViewAllRoles => 'Lihat semua peran';

  @override
  String get guildMembersJoinedJustNow => 'Baru saja';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menit yang lalu',
      one: '$count menit yang lalu',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam yang lalu',
      one: '$count jam yang lalu',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Anggota';

  @override
  String get guildSettingsInvitesTitle => 'Undangan';

  @override
  String get guildSettingsInvitesDescription =>
      'Lihat semua undangan untuk komunitas ini. Untuk membuat undangan baru, buka saluran dan gunakan tombol undang.';

  @override
  String get guildSettingsInvitesEmpty => 'Tidak ada tautan undangan';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Komunitas ini belum punya tautan undangan. Buka saluran dan buat undangan untuk mengundang orang.';

  @override
  String get guildSettingsInvitesLoadFailedTitle => 'Gagal memuat undangan';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Terjadi error saat memuat undangan. Coba lagi.';

  @override
  String get guildSettingsInvitesTryAgain => 'Coba lagi';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Tampilkan tanggal pembuatan, bukan tanggal kedaluwarsa';

  @override
  String get guildSettingsInvitesPauseInvites => 'Jeda undangan';

  @override
  String get guildSettingsInvitesEnableInvites => 'Aktifkan undangan';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Jeda undangan untuk komunitas ini';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Aktifkan undangan untuk komunitas ini';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Jeda undangan? Pengguna baru tidak akan bisa bergabung melalui tautan undangan sampai kamu mengaktifkannya lagi. Anggota yang sudah ada tidak akan terpengaruh.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Aktifkan undangan? Pengguna akan dapat bergabung ke komunitas ini melalui tautan undangan lagi.';

  @override
  String get guildSettingsInvitesPause => 'Jeda';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Undangan dijeda untuk komunitas ini.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Undangan dijeda karena $productName mendeteksi potensi serangan. Pengguna baru tidak dapat bergabung sekarang.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Pengundang:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Saluran:';

  @override
  String get guildSettingsInvitesLabelCode => 'Kode:';

  @override
  String get guildSettingsInvitesLabelUses => 'Penggunaan:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Dibuat:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Kedaluwarsa:';

  @override
  String get guildSettingsInvitesUnknown => 'Tidak diketahui';

  @override
  String get guildSettingsInvitesNoCategory => 'Tanpa kategori';

  @override
  String get guildSettingsInvitesExpired => 'Kedaluwarsa';

  @override
  String get guildSettingsInvitesNever => 'Tidak pernah';

  @override
  String get guildSettingsInvitesCopyLink => 'Salin tautan undangan';

  @override
  String get guildSettingsInvitesRevoke => 'Cabut undangan';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Tidak dapat mencabut undangan';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Tautan mungkin masih berfungsi. Coba lagi sebentar lagi.';

  @override
  String get guildSettingsBansDescription =>
      'Lihat dan kelola pengguna yang diblokir.';

  @override
  String get guildSettingsBansSearchHint => 'Cari pemblokiran';

  @override
  String get guildSettingsBansEmpty => 'Tidak ada pengguna yang diblokir.';

  @override
  String get guildSettingsBanExpiresLabel => 'Kedaluwarsa';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Tidak ada pemblokiran yang cocok dengan pencarianmu.';

  @override
  String get guildSettingsBanDetailsTitle => 'Detail pemblokiran';

  @override
  String get guildSettingsBanViewDetails => 'Lihat detail';

  @override
  String get guildSettingsBannedOn => 'Diblokir pada';

  @override
  String get guildSettingsBannedBy => 'Diblokir oleh';

  @override
  String get guildSettingsRevokeBanTitle => 'Cabut pemblokiran';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Yakin Anda ingin mencabut larangan untuk $displayName? Mereka akan dapat bergabung kembali ke komunitas.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Cabut larangan untuk $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Pengaturan komunitas';

  @override
  String get guildSettingsDeleteCommunity => 'Hapus komunitas';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Yakin ingin menghapus komunitas ini? Tindakan ini tidak bisa dibatalkan. Semua saluran, pesan, dan pengaturan akan dihapus secara permanen.';

  @override
  String get guildSettingsCommunityDeleted => 'Komunitas dihapus';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Tidak dapat menghapus komunitas ini';

  @override
  String get guildSettingsCategoryExpressions => 'Ekspresi';

  @override
  String get guildSettingsCategoryCommunity => 'Komunitas';

  @override
  String get guildSettingsCategoryIntegrations => 'Integrasi';

  @override
  String get guildSettingsCategoryPeople => 'Orang';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Merek';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Perbarui ikon, nama, banner, dan latar belakang undangan Anda';

  @override
  String get guildSettingsOverviewBannerUpload => 'Unggah banner';

  @override
  String get guildSettingsOverviewIdleTitle => 'Pengaturan tidak aktif';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Atur saluran AFK dan batas waktu';

  @override
  String get guildSettingsOverviewSystemTitle => 'Sistem & sambutan';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Pilih tujuan untuk pesan sistem dan selamat datang';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'Notifikasi default';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Komunitas dengan lebih dari 250 orang akan otomatis menggunakan pengaturan \"Hanya sebutan\". Pengaturan awalmu tetap disimpan dan akan dipulihkan jika jumlah anggota komunitas turun di bawah 250.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Izinkan nama saluran teks fleksibel';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Sembunyikan mahkota pemilik komunitas';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Banner terpisah';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Menampilkan banner di bagiannya sendiri di bawah header komunitas.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Unggah ikon';

  @override
  String get guildSettingsOverviewRemoveImage => 'Hapus';

  @override
  String get guildSettingsOverviewSplashTitle => 'Latar belakang undangan';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Latar belakang sematan obrolan';

  @override
  String get guildSettingsOverviewUploadBackground => 'Unggah latar belakang';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Tidak ada banner komunitas';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Tanpa latar belakang undangan';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Pratinjau';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Lihat tampilan undanganmu bagi pengunjung.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle => 'Nama saluran teks';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Mahkota pemilik komunitas';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Atur apakah ikon mahkota ditampilkan di sebelah pemilik komunitas';

  @override
  String get guildSettingsSplashCardAlignment => 'Perataan kartu';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Tengah';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Kiri';

  @override
  String get guildSettingsSplashAlignmentRight => 'Kanan';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Hanya berlaku di layar lebar.';

  @override
  String get permissionReadMessageHistory => 'Baca riwayat pesan';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Ubah apa yang dapat dilihat oleh pengguna tanpa \"$permission\"';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Gunakan modal khusus untuk menetapkan tanggal batas riwayat pesan bagi anggota yang tidak memiliki izin $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Buka batas riwayat pesan';

  @override
  String get guildSettingsMessageHistoryThresholdTitle => 'Batas riwayat pesan';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Aktifkan batas riwayat pesan';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Tanggal batas';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Anggota tanpa Riwayat Baca Pesan dapat melihat pesan yang dikirim setelah tanggal ini.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Batas riwayat pesan diperbarui';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Izinkan huruf kapital dan spasi dalam nama saluran teks. Jika dinonaktifkan, nama akan dibatasi menjadi huruf kecil dengan tanda hubung dan garis bawah.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Menyembunyikan ikon mahkota di sebelah pemilik komunitas di semua tampilan.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Ikon animasi memerlukan fitur komunitas Ikon Animasi.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Banner animasi memerlukan fitur komunitas Banner Animasi.';

  @override
  String get guildSettingsAfkChannel => 'Saluran AFK / tidak aktif';

  @override
  String get guildSettingsAfkChannelHint =>
      'Pindahkan anggota ke saluran ini saat mereka AFK.';

  @override
  String get guildSettingsNoAfkChannel => 'Tidak ada saluran AFK';

  @override
  String get guildSettingsAfkTimeout => 'Batas waktu AFK';

  @override
  String get guildSettingsAfkTimeout1Min => '1 menit';

  @override
  String get guildSettingsAfkTimeout5Min => '5 menit';

  @override
  String get guildSettingsAfkTimeout15Min => '15 menit';

  @override
  String get guildSettingsAfkTimeout30Min => '30 menit';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 jam';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds detik';
  }

  @override
  String get guildSettingsSystemChannel => 'Saluran tujuan';

  @override
  String get guildSettingsSystemChannelHint =>
      'Pesan selamat datang dan sistem akan muncul di sini.';

  @override
  String get guildSettingsNoSystemChannel => 'Tidak ada saluran sistem';

  @override
  String get guildSettingsHideJoinMessages => 'Sembunyikan pesan bergabung';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Menekan pesan bergabung di saluran tujuan.';

  @override
  String get guildSettingsDefaultNotifications => 'Setelan notifikasi default';

  @override
  String get guildSettingsNotificationsAll => 'Semua pesan';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Beri tahu saya tentang semua pesan';

  @override
  String get guildSettingsNotificationsMentions => 'Hanya sebutan';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Beri tahu hanya saat disebutkan';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks 10MB. Minimum: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks 10MB. Minimum: 960×540px (16:9). Ditampilkan di sematan undangan dalam chat.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Filter konten';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Saring pesan secara otomatis dari konten eksplisit di saluran yang tidak ditandai sebagai konten dewasa.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Komunitas yang terdaftar di Jelajahi wajib memindai pesan dari semua anggota. Kamu tidak bisa mengubah pengaturan ini selama komunitasmu terdaftar di Jelajahi.';

  @override
  String get guildSettingsContentFilterOff => 'Nonaktif';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Biarkan komunitas memoderasi sendiri';

  @override
  String get guildSettingsContentFilterNoRole => 'Filter anggota tanpa peran';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Disarankan untuk sebagian besar komunitas';

  @override
  String get guildSettingsContentFilterAll => 'Filter semua orang';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Perlindungan maksimal untuk ruang yang ramah keluarga';

  @override
  String get guildSettingsContentWarningToggle => 'Tampilkan peringatan konten';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Mengaktifkan permintaan persetujuan sebelum memasuki saluran mana pun.';

  @override
  String get guildSettingsContentWarningText => 'Teks peringatan khusus';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Ini berisi konten sensitif.';

  @override
  String get guildSettingsModeration2faTitle => 'Wajib 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Wajibkan autentikasi dua faktor untuk moderator sebelum mereka dapat memblokir, mengeluarkan, menangguhkan, atau menghapus pesan.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Wajibkan 2FA untuk tindakan moderasi';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Aktifkan 2FA di akunmu untuk mengubah pengaturan ini';

  @override
  String get guildSettingsEmojiSearchHint => 'Cari emoji';

  @override
  String get guildSettingsEmojiUploadTitle => 'Unggah emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Slot emoji';

  @override
  String get guildSettingsEmojiDropZone => 'Seret dan lepas file emoji di sini';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Gagal memuat emoji. Coba lagi nanti.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Tidak ada emoji yang cocok dengan pencarianmu.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Kamu sudah mencapai jumlah emoji maksimum. Hapus beberapa emoji yang ada untuk memberi ruang.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Nama emoji harus memiliki setidaknya 2 karakter dan dapat menggunakan huruf, angka, dan garis bawah. Emoji harus berukuran kurang dari $maxSize. Gambar statis akan diubah ukurannya menjadi 128x128 piksel dan dikompresi secara otomatis. Emoji animasi dan SVG harus sudah sesuai dengan batas ukuran.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Beberapa emoji tidak dapat ditambahkan';

  @override
  String get guildSettingsEmojiRenameTitle => 'Ganti nama emoji';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 karakter, huruf, angka, garis bawah.';

  @override
  String get guildSettingsEmojiColumnName => 'Nama';

  @override
  String get guildSettingsEmojiColumnUploader => 'Diunggah oleh';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Hapus emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Hapus :$name:? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Hapus emoji ini dari penyimpanan dan CDN';

  @override
  String get guildSettingsEmojiNameTooShort => 'Nama emoji minimal 2 karakter';

  @override
  String get guildSettingsEmojiNameTooLong => 'Nama emoji maksimal 32 karakter';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Nama emoji tidak valid';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Tidak dapat mengganti nama emoji ini';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Tidak dapat menghapus emoji ini';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Izinkan orang lain mengkloning emoji Anda';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Saat diaktifkan, anggota komunitas lain dapat menggunakan pintasan \"Kloning\" sekali klik dalam aplikasi pada emoji kustom Anda. Ini tidak mencegah mereka menyimpan gambar dan mengunggahnya sendiri.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Izinkan orang lain mengkloning stiker Anda';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Jika diaktifkan, anggota komunitas lain dapat menggunakan pintasan \"Kloning\" sekali klik dalam aplikasi pada stiker kustom Anda. Ini tidak mencegah mereka menyimpan gambar dan mengunggahnya sendiri.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Hanya anggota dengan izin \"$permission\" yang dapat mengubah ini.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Tidak dapat memperbarui kloning emoji';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Tidak dapat memperbarui kloning stiker';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Emoji non-animasi ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Emoji animasi ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Cari stiker';

  @override
  String get guildSettingsStickerSlotsTitle => 'Slot stiker';

  @override
  String get guildSettingsStickerUploadTitle => 'Unggah stiker';

  @override
  String get guildSettingsStickerDropZone =>
      'Seret dan lepas file stiker di sini (satu per satu)';

  @override
  String get guildSettingsStickerDensity => 'Kepadatan stiker';

  @override
  String get guildSettingsStickerDensityCozy => 'Nyaman';

  @override
  String get guildSettingsStickerDensityCompact => 'Ringkas';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'Gagal memuat stiker';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Terjadi error saat memuat stiker. Coba lagi.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Tidak ada stiker yang cocok dengan pencarianmu.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Kamu sudah mencapai jumlah stiker maksimum. Hapus beberapa stiker yang ada untuk memberi ruang.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Stiker disimpan pada 320x320 piksel dan harus berukuran kurang dari $maxSize. Gambar statis akan diubah ukurannya dan dikompresi secara otomatis. Stiker animasi dan SVG harus sudah sesuai dengan batas ukuran.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Tambah stiker';

  @override
  String get guildSettingsStickerEditTitle => 'Edit stiker';

  @override
  String get guildSettingsStickerNameLabel => 'Nama';

  @override
  String get guildSettingsStickerNameHint => 'Stiker saya yang keren';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Deskripsi';

  @override
  String get guildSettingsStickerDescriptionHint => 'Jelaskan stiker';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Tag ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Tambah tag';

  @override
  String get guildSettingsStickerTagAdd => 'Tambah';

  @override
  String get guildSettingsStickerNameRequired => 'Nama wajib diisi';

  @override
  String get guildSettingsStickerNameTooShort => 'Nama minimal 2 karakter';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Nama harus 30 karakter atau kurang';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Deskripsi harus 500 karakter atau kurang';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Tidak dapat membuat stiker ini';

  @override
  String get guildSettingsStickerDeleteTitle => 'Hapus stiker';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Hapus \"$name\"? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Hapus stiker ini dari penyimpanan dan CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Tidak dapat menghapus stiker ini';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Untuk membuat webhook, buka $channelSettingsPath. Anda masih dapat mengedit dan mengatur semua webhook yang ada di sini.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Pengguna yang diblokir';

  @override
  String get guildSettingsInvitesTableInviter => 'Pengundang';

  @override
  String get guildSettingsInvitesTableChannel => 'Saluran';

  @override
  String get guildSettingsInvitesTableCode => 'Kode';

  @override
  String get guildSettingsInvitesTableUses => 'Penggunaan';

  @override
  String get guildSettingsInvitesTableCreated => 'Dibuat';

  @override
  String get guildSettingsInvitesTableExpires => 'Kedaluwarsa';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filter berdasarkan pengguna';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filter berdasarkan tindakan';

  @override
  String get createDm => 'Buat DM';

  @override
  String get createGroupDm => 'Buat DM grup';

  @override
  String get createDmNewMessage => 'Pesan baru';

  @override
  String get createDmSelectFriends => 'Pilih teman';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Pilih teman untuk dikirimi pesan.';

  @override
  String get createDmSearchFriends => 'Cari teman';

  @override
  String get createDmNoFriendsFound => 'Tidak ada teman yang ditemukan';

  @override
  String get createDmNoFriendsYet => 'Kamu belum punya teman';

  @override
  String get createDmClaimToStartDms => 'Klaim akunmu untuk mulai DM.';

  @override
  String get createDmVerifyToStartDms => 'Verifikasi emailmu untuk memulai DM.';

  @override
  String get createDmVerifyYourEmail => 'Verifikasi emailmu';

  @override
  String get createDmNewGroup => 'Grup baru';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Buat grup baru dengan $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Konfirmasi grup baru';

  @override
  String get createDmCreateNewGroup => 'Buat grup baru';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Hapus $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Kamu sudah punya grup dengan pengguna ini. Kamu yakin mau buat yang baru? Boleh juga kok!';

  @override
  String get createDmNoActivityYet => 'Belum ada aktivitas';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Beberapa pengguna tidak dapat ditambahkan';

  @override
  String get createDmCreateWithoutThem => 'Buat tanpa mereka';

  @override
  String get createDmUnaddableIntro =>
      'Orang-orang berikut tidak bisa ditambahkan ke DM grup ini:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Buat DM grup dengan sisa penerima $count dan lewati yang lain?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Tidak ada penerima tersisa untuk membuat DM grup.';

  @override
  String get createDmUnaddableUserNotFound => 'Pengguna tidak ditemukan';

  @override
  String get createDmUnaddableBlocked =>
      'Kamu tidak bisa mengirim pesan ke pengguna ini';

  @override
  String get createDmUnaddableNotFriends => 'Tidak ada di daftar temanmu';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Tidak mengizinkan ditambahkan ke DM grup';

  @override
  String get dmListMessagesTitle => 'Pesan';

  @override
  String get dmListDirectMessagesTitle => 'Pesan langsung';

  @override
  String get dmListFriendsButton => 'Teman';

  @override
  String get keybindsSearchShortcuts => 'Cari pintasan';

  @override
  String get keybindSectionDefaults => 'Bawaan';

  @override
  String get keybindSectionMessages => 'Pesan';

  @override
  String get keybindSectionNavigation => 'Navigasi';

  @override
  String get keybindSectionDragAndDrop => 'Seret dan lepas';

  @override
  String get keybindSectionChat => 'Obrolan';

  @override
  String get keybindSectionVoiceAndVideo => 'Suara dan video';

  @override
  String get keybindSectionMisc => 'Lain-lain';

  @override
  String get keybindActionShowShortcutsList =>
      'Tampilkan daftar pintasan keyboard';

  @override
  String get keybindActionCopyText => 'Salin teks';

  @override
  String get keybindActionMarkUnread => 'Tandai sebagai belum dibaca';

  @override
  String get keybindActionFocusTextarea => 'Fokuskan area teks';

  @override
  String get keybindActionSwitchCommunities => 'Beralih antar komunitas';

  @override
  String get keybindActionSwitchChannels => 'Beralih antar saluran';

  @override
  String get keybindActionHistoryBack =>
      'Mundur melalui riwayat saluran yang dilihat';

  @override
  String get keybindActionHistoryForward =>
      'Maju melalui riwayat saluran yang dilihat';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Lompat antarsaluran yang belum dibaca';

  @override
  String get keybindActionJumpMentionChannels =>
      'Lompat antarsaluran yang belum dibaca dengan sebutan';

  @override
  String get keybindActionJumpCurrentCall => 'Lompat ke panggilan saat ini';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Beralih antara komunitas terakhir dan DM';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Beralih ke komunitas atau DM sebelumnya';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Beralih ke komunitas atau DM berikutnya';

  @override
  String get keybindActionGoToDms => 'Buka pesan langsung';

  @override
  String get keybindActionGoToFirstCommunity => 'Buka komunitas pertama';

  @override
  String get keybindActionGoToSecondCommunity => 'Buka komunitas kedua';

  @override
  String get keybindActionGoToThirdCommunity => 'Buka komunitas ketiga';

  @override
  String get keybindActionGoToFourthCommunity => 'Buka komunitas keempat';

  @override
  String get keybindActionGoToFifthCommunity => 'Buka komunitas kelima';

  @override
  String get keybindActionGoToSixthCommunity => 'Buka komunitas keenam';

  @override
  String get keybindActionGoToSeventhCommunity => 'Buka komunitas ketujuh';

  @override
  String get keybindActionGoToEighthCommunity => 'Buka komunitas kedelapan';

  @override
  String get keybindActionToggleQuickSwitcher => 'Alihkan pengalih cepat';

  @override
  String get keybindActionCreateOrJoinCommunity => 'Buat atau gabung komunitas';

  @override
  String get keybindActionStartDragAndDrop => 'Mulai seret dan lepas';

  @override
  String get keybindActionMove => 'Pindahkan';

  @override
  String get keybindActionDropItem => 'Lepas item';

  @override
  String get keybindActionCancel => 'Batal';

  @override
  String get keybindActionMarkCommunityRead =>
      'Tandai komunitas sebagai sudah dibaca';

  @override
  String get keybindActionMarkChannelRead =>
      'Tandai saluran sebagai sudah dibaca';

  @override
  String get keybindActionStartGroupDm => 'Mulai DM grup';

  @override
  String get keybindActionTogglePinnedMessages => 'Alihkan pesan tersemat';

  @override
  String get keybindActionToggleInbox => 'Alihkan kotak masuk';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Tandai saluran teratas di kotak masuk sebagai sudah dibaca';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Tandai semua saluran kotak masuk sebagai sudah dibaca';

  @override
  String get keybindActionToggleMemberList =>
      'Alihkan daftar anggota atau obrolan suara';

  @override
  String get keybindActionToggleEmojiPicker => 'Alihkan pemilih emoji';

  @override
  String get keybindActionToggleGifPicker => 'Alihkan pemilih GIF';

  @override
  String get keybindActionToggleStickerPicker => 'Alihkan pemilih stiker';

  @override
  String get keybindActionScrollChatUp => 'Gulir obrolan ke atas';

  @override
  String get keybindActionScrollChatDown => 'Gulir obrolan ke bawah';

  @override
  String get keybindActionJumpOldestUnread =>
      'Lompat ke pesan terlama yang belum dibaca';

  @override
  String get keybindActionFocusComposer => 'Fokuskan area teks';

  @override
  String get keybindActionUploadFile => 'Unggah file';

  @override
  String get keybindActionCopyChannelLink => 'Salin tautan saluran';

  @override
  String get keybindActionToggleSavedMedia => 'Alihkan media tersimpan';

  @override
  String get keybindActionSendVoiceMessage => 'Kirim pesan suara';

  @override
  String get keybindActionAnswerCall => 'Jawab panggilan masuk';

  @override
  String get keybindActionDeclineCall => 'Tolak panggilan masuk';

  @override
  String get keybindActionStartDmCall => 'Mulai panggilan di DM atau grup';

  @override
  String get keybindActionToggleSoundboard => 'Alihkan papan suara';

  @override
  String get keybindActionToggleCompactCallView =>
      'Perluas atau ciutkan tampilan panggilan ringkas';

  @override
  String get keybindActionPushToTalkPriority =>
      'Tekan untuk bicara (prioritas)';

  @override
  String get keybindActionVoiceActivityPriority => 'Prioritas aktivitas suara';

  @override
  String get keybindActionOpenHelp => 'Buka bantuan';

  @override
  String get keybindActionSearchMessages => 'Cari pesan';

  @override
  String get keybindActionOpenContextMenu => 'Buka menu konteks';

  @override
  String get keybindActionOpenSettings => 'Buka pengaturanmu';

  @override
  String get keybindActionOpenThemeStudio => 'Buka pop-out studio tema';

  @override
  String get keybindActionZoomIn => 'Perbesar';

  @override
  String get keybindActionZoomOut => 'Perkecil';

  @override
  String get keybindActionZoomReset => 'Setel ulang zoom';

  @override
  String get clipboardPasteFailed =>
      'Tidak dapat menempel. Papan klip kosong atau diblokir untuk aplikasi ini.';

  @override
  String get homeQuickActionDms => 'Pesan Langsung';

  @override
  String get assistantNeedsLogin => 'Open the app and sign in first.';

  @override
  String get assistantNotInVoice => 'Anda tidak sedang dalam panggilan.';

  @override
  String get assistantNotFound => 'Couldn\'t find that.';

  @override
  String get assistantDmsDisabled =>
      'Pesan langsung dinonaktifkan di instance ini.';

  @override
  String get assistantFailed => 'Couldn\'t complete that.';

  @override
  String get assistantOkMuted => 'Mikrofon dibisukan.';

  @override
  String get assistantOkUnmuted => 'Mikrofon diaktifkan.';

  @override
  String get assistantOkLeftVoice => 'Keluar dari saluran suara.';

  @override
  String get assistantOkJoinedVoice => 'Bergabung ke saluran suara.';

  @override
  String get assistantOkStartedCall => 'Memulai panggilan.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Status diatur ke $status.';
  }

  @override
  String get assistantOkOpened => 'Opening the app.';

  @override
  String get assistantOkMessageSent => 'Pesan terkirim.';

  @override
  String get assistantOkCustomStatusSet => 'Status kustom diperbarui.';

  @override
  String get assistantOkCustomStatusCleared => 'Status kustom dihapus.';

  @override
  String get guildNavbarAnnouncementChannel => 'Saluran pengumuman';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Posting pembaruan yang dapat diikuti komunitas lain ke saluran mereka sendiri';

  @override
  String get channelDetailsAnnouncementChannel => 'Saluran pengumuman';

  @override
  String get channelSettingsAnnouncementChannel => 'Saluran pengumuman';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Izinkan komunitas lain mengikuti saluran ini dan mendapatkan salinan dari apa yang Anda publikasikan.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Berhenti menjadi saluran pengumuman?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count saluran mengikuti saluran ini. Mengubahnya menjadi saluran teks akan menghapus pengikut tersebut.',
      one:
          '$count saluran mengikuti saluran ini. Mengubahnya menjadi saluran teks akan menghapus pengikut tersebut.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Mengubah saluran ini menjadi saluran teks akan membuat semua saluran yang mengikutinya berhenti mengikuti.';

  @override
  String get channelSettingsConvertChannel => 'Konversi';

  @override
  String get channelSettingsConvertFailed =>
      'Tidak dapat mengonversi saluran ini';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Saluran ini masih memiliki pengikut. Hapus pengikut tersebut sebelum mengonversinya.';

  @override
  String get channelMenuFollow => 'Ikuti saluran';

  @override
  String get channelFollowTitle => 'Ikuti saluran ini';

  @override
  String get channelFollowBody =>
      'Pilih tempat pesan yang dipublikasikan akan dikirim. Anda dapat berhenti mengikuti kapan saja di pengaturan Komunitas → Webhook.';

  @override
  String get channelFollowCommunity => 'Komunitas';

  @override
  String get channelFollowChannel => 'Saluran';

  @override
  String get channelFollowAgeWarning =>
      'Saluran ini dibatasi usia. Pembaruan hanya dapat dikirim ke saluran yang dibatasi usia.';

  @override
  String get channelFollowContentWarning =>
      'Saluran ini memiliki peringatan konten. Pembaruan hanya dapat dikirim ke saluran dengan peringatan konten atau batasan usia.';

  @override
  String get channelFollowHiddenHint =>
      'Komunitas dan saluran tempat Anda tidak dapat mengelola webhook disembunyikan.';

  @override
  String get channelFollowEmpty =>
      'Anda tidak dapat mengelola webhook di komunitas mana pun. Minta admin untuk mengikuti saluran ini.';

  @override
  String get channelFollowSubmit => 'Ikuti';

  @override
  String get channelFollowFailed => 'Tidak dapat mengikuti saluran ini.';

  @override
  String get channelFollowSuccessTitle => 'Pembaruan sedang dikirim!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Pesan yang dipublikasikan di $sourceName akan muncul di #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Oke!';

  @override
  String get channelFollowBarrier =>
      'Ikuti saluran ini untuk mendapatkan pengumuman ini di saluran pilihan Anda.';

  @override
  String get channelHeaderFollow => 'Ikuti saluran';

  @override
  String get chatMessagePublish => 'Terbitkan';

  @override
  String get chatMessagePublished => 'Dipublikasikan';

  @override
  String get chatMessagePublishConfirmTitle => 'Terbitkan pesan?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Ini akan mengirimkan salinan ke setiap saluran yang mengikuti saluran ini.';

  @override
  String get chatMessagePublishedToast => 'Pesan dipublikasikan';

  @override
  String get chatMessageAlreadyPublished => 'Pesan ini sudah dipublikasikan.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Tidak dapat menerbitkan pesan ini';

  @override
  String get chatMessagePublishFailedBody =>
      'Terjadi kesalahan. Coba lagi sebentar lagi.';

  @override
  String get chatMessagePublishLimitTitle => 'Pelan-pelan';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Anda dapat menerbitkan lagi dalam $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Anda memublikasikan terlalu cepat. Coba lagi sebentar lagi.';

  @override
  String get chatMessageDeletePublished =>
      'Ini juga menghapus salinan yang dikirim ke saluran yang mengikuti saluran ini.';

  @override
  String get chatMessageEditPublishedTitle => 'Edit pesan yang dipublikasikan?';

  @override
  String get chatMessageEditPublishedBody =>
      'Ini akan memperbarui salinan yang dikirim ke saluran-saluran yang mengikuti saluran ini.';

  @override
  String get chatMessageEditPublishedSave => 'Simpan';

  @override
  String get chatMessageEditLimitTitle => 'Pelan-pelan';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Anda dapat mengedit pesan terbitan ini lagi dalam $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Anda mengedit pesan terbitan ini terlalu cepat. Coba lagi sebentar lagi.';

  @override
  String get chatMessageOriginalDeleted => '[Pesan asli dihapus]';

  @override
  String get userTagCommunity => 'Komunitas';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username mengatur saluran ini untuk mengikuti $source. Pesan yang dipublikasikan di sana akan muncul di sini.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username mengatur saluran ini untuk mengikuti $source.';
  }

  @override
  String get publishNudgeNotSent => 'Belum dikirim ke pengikut.';

  @override
  String get publishNudgeHideForever => 'Jangan tampilkan lagi';

  @override
  String get publishNudgeDismiss => 'Tutup';

  @override
  String get channelSettingsFollowedChannels => 'Saluran yang diikuti';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Saluran pengumuman yang diikuti saluran ini. Berhenti mengikuti untuk berhenti menerima salinan.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Saluran pengumuman yang diikuti oleh saluran di komunitas ini.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Dari $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Pembaruan dijeda karena saluran sumber tidak lagi tersedia.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Berhenti mengikuti $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Saluran ini akan berhenti menerima salinan dari saluran pengumuman tersebut.';

  @override
  String get channelSettingsUnfollow => 'Berhenti mengikuti';

  @override
  String get crosspostCommunityTitle => 'Komunitas';

  @override
  String get crosspostGoToCommunity => 'Buka komunitas';

  @override
  String get crosspostJoinCommunity => 'Gabung komunitas';

  @override
  String get crosspostSourceFailed =>
      'Tidak dapat memuat komunitas ini. Coba lagi sebentar lagi.';

  @override
  String crosspostMembers(int count) {
    return '$count anggota';
  }

  @override
  String crosspostOnline(int count) {
    return '$count online';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count menit',
      one: '$count menit',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count detik',
      one: '$count detik',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Jenis saluran tidak didukung';

  @override
  String get channelUnsupportedBody =>
      'Versi aplikasi ini tidak mendukung jenis saluran ini.';

  @override
  String get channelDetailsUnsupportedChannel => 'Saluran tidak didukung';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Postingan yang diatur berdasarkan topik dan tag';

  @override
  String get forumChannelTypeMedia => 'Media';

  @override
  String get forumChannelTypeMediaDescription =>
      'Postingan yang berpusat pada gambar dan video';

  @override
  String get forumNewPost => 'Postingan baru';

  @override
  String get forumNewMediaPost => 'Postingan media baru';

  @override
  String get forumSearchPosts => 'Cari postingan';

  @override
  String get forumViewOptions => 'Urutan dan tampilan';

  @override
  String get forumSearchIndexing =>
      'Pencarian masih disiapkan untuk komunitas ini. Postingan akan muncul di sini segera setelah siap.';

  @override
  String get forumNoPosts => 'Belum ada postingan';

  @override
  String get forumNoPostsHint =>
      'Jadilah yang pertama memulai percakapan di sini.';

  @override
  String get forumNoSearchResults =>
      'Tidak ada postingan yang cocok dengan pencarian Anda';

  @override
  String get forumNoSearchResultsHint =>
      'Coba kata lain atau hapus filter tag.';

  @override
  String get forumCreateFirstPost => 'Buat postingan pertama';

  @override
  String get forumOlderPosts => 'Postingan lama';

  @override
  String get forumPostsLoadFailed => 'Postingan tidak dapat dimuat.';

  @override
  String get forumRetry => 'Coba lagi';

  @override
  String get forumPostPinned => 'Disematkan';

  @override
  String get forumPostLocked => 'Dikunci';

  @override
  String get forumPostArchived => 'Diarsipkan';

  @override
  String get forumPostNewBadge => 'Baru';

  @override
  String get forumPostStarterDeleted => 'Pesan aslinya telah dihapus.';

  @override
  String get forumPostBlockedAuthor =>
      'Postingan dari seseorang yang kamu blokir';

  @override
  String get threadBlockedAuthor => 'Utas dari seseorang yang kamu blokir';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan baru',
      one: '$count pesan baru',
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
  String get forumPostReact => 'Tambahkan reaksi default';

  @override
  String get forumOpenPost => 'Buka postingan';

  @override
  String get forumEditTags => 'Edit tag';

  @override
  String get forumSaveTags => 'Simpan tag';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pilih hingga $count tag.',
      one: 'Pilih hingga $count tag.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Sematkan postingan';

  @override
  String get forumUnpinPost => 'Lepas sematan postingan';

  @override
  String get forumMarkPostRead => 'Tandai sudah dibaca';

  @override
  String get forumReportPost => 'Laporkan postingan';

  @override
  String get forumCopyPostLink => 'Salin tautan';

  @override
  String get forumPostGuidelines => 'Panduan postingan';

  @override
  String get forumGuidelinesPlaceholder =>
      'Beri tahu orang apa yang boleh diposting di sini dan bagaimana caranya.';

  @override
  String get forumPostTitle => 'Judul';

  @override
  String get forumPostMessage => 'Pesan';

  @override
  String get forumPostMessagePlaceholder => 'Tulis pesan pertama postinganmu';

  @override
  String get forumPostMediaPlaceholder => 'Tambahkan keterangan';

  @override
  String get forumPostTags => 'Tag';

  @override
  String get forumPostTagsRequired => 'Tag (wajib)';

  @override
  String get forumPostAddMedia => 'Tambahkan media';

  @override
  String get forumPostAddFile => 'Tambahkan file';

  @override
  String get forumPostRemoveAttachment => 'Hapus lampiran';

  @override
  String get forumPostSubmit => 'Kirim';

  @override
  String get forumPostTitleRequired => 'Beri judul untuk postinganmu.';

  @override
  String get forumPostMediaRequired =>
      'Tambahkan setidaknya satu gambar atau video untuk memposting di sini.';

  @override
  String get forumPostContentRequired => 'Tulis pesan atau tambahkan file.';

  @override
  String get forumSortLatestActivity => 'Aktivitas terbaru';

  @override
  String get forumSortCreationTime => 'Tanggal diposting';

  @override
  String get forumLayoutList => 'Tampilan daftar';

  @override
  String get forumLayoutGallery => 'Tampilan galeri';

  @override
  String get forumNewPostsUnread =>
      'Tampilkan status belum dibaca untuk postingan baru';

  @override
  String get forumNewPostsUnreadDescription =>
      'Tandai saluran ini belum dibaca saat seseorang membuat postingan.';

  @override
  String get forumPostSlowmode => 'Mode lambat postingan';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Jeda waktu antar pembuatan postingan. \"$bypassSlowmodePermissionLabel\" dapat melewatinya.';
  }

  @override
  String get forumMessageSlowmode => 'Mode lambat pesan di postingan';

  @override
  String get forumMessageSlowmodeDescription =>
      'Mode lambat yang diterapkan pada pesan di postingan baru.';

  @override
  String get forumDefaultAutoArchive => 'Sembunyikan setelah tidak aktif';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Postingan baru diarsipkan setelah tidak ada aktivitas selama jangka waktu ini.';

  @override
  String get forumDefaultReaction => 'Reaksi default';

  @override
  String get forumSetDefaultReaction => 'Pilih emoji';

  @override
  String get forumChangeDefaultReaction => 'Ubah';

  @override
  String get forumRemoveDefaultReaction => 'Hapus';

  @override
  String get forumDefaultSortOrder => 'Urutan default';

  @override
  String get forumDefaultLayout => 'Tata letak default';

  @override
  String get forumTagMatchSetting => 'Filter tag';

  @override
  String get forumTagMatchSome => 'Cocokkan salah satu tag yang dipilih';

  @override
  String get forumTagMatchAll => 'Cocokkan semua tag yang dipilih';

  @override
  String get forumRequireTag => 'Wajibkan tag';

  @override
  String get forumRequireTagDescription =>
      'Orang harus memilih setidaknya satu tag saat membuat postingan.';

  @override
  String get forumHideMediaDownloads => 'Sembunyikan opsi unduh media';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Sembunyikan opsi unduh, buka di browser, dan salin tautan untuk gambar dan video di postingan.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tag ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Tag membantu orang menemukan dan memfilter postingan. Hanya moderator yang bisa memasang tag yang dimoderasi.';

  @override
  String get forumCreateTag => 'Buat tag';

  @override
  String get forumEditTag => 'Edit tag';

  @override
  String get forumSaveTag => 'Simpan tag';

  @override
  String get forumDeleteTag => 'Hapus tag';

  @override
  String get forumTagName => 'Nama tag';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Hapus emoji';

  @override
  String get forumTagModerated => 'Hanya moderator yang bisa memasang';

  @override
  String get forumTagModeratedDescription =>
      'Hanya anggota yang bisa mengelola utas yang dapat memasang atau melepas tag ini.';

  @override
  String get forumTagModeratedBadge => 'Dimoderasi';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Kamu bisa memposting lagi dalam $seconds detik.',
      one: 'Kamu bisa memposting lagi dalam $seconds detik.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Mulai dalam mode P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Audio dan video langsung mengalir antarpeserta, dengan latensi lebih rendah. Peserta lain bisa melihat alamat IP-mu. Hingga $maxParticipants orang bisa ikut. Siapa pun yang tidak bisa terhubung langsung tidak bisa ikut sampai seseorang beralih ke panggilan standar.';
  }

  @override
  String get voiceP2pStartConfirm => 'Mulai dalam mode P2P';

  @override
  String get voiceP2pStartStandard => 'Mulai panggilan standar';

  @override
  String get voiceP2pJoinTitle => 'Gabung ke panggilan P2P?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Panggilan ini menghubungkan peserta secara langsung. Peserta lain bisa melihat alamat IP-mu. Hingga $maxParticipants orang bisa ikut. Jika kamu tidak bisa terhubung langsung, kamu tidak bisa ikut sampai seseorang beralih ke panggilan standar.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Saluran ini hanya mengizinkan panggilan P2P. Peserta terhubung secara langsung dan bisa melihat alamat IP-mu. Hingga $maxParticipants orang bisa ikut. Jika kamu tidak bisa terhubung langsung, kamu tidak bisa ikut.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Gabung';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Jangan tanya lagi, selalu setuju';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Selalu setujui bergabung ke panggilan P2P';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Bergabung ke panggilan P2P tanpa bertanya. Peserta lain bisa melihat alamat IP-mu.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Koneksi langsung. Media terenkripsi antar peserta.';

  @override
  String get voiceP2pSwitchToStandard => 'Beralih ke panggilan standar';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Semua orang di panggilan beralih ke panggilan standar melalui server.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Koneksi langsung tidak dapat dibuat. Tinggalkan panggilan atau alihkan semua orang ke panggilan standar.';

  @override
  String get voiceP2pUnavailableError =>
      'Panggilan P2P tidak tersedia saat ini.';

  @override
  String get voiceP2pConsentRequiredError =>
      'Panggilan ini adalah P2P dan memerlukan persetujuanmu untuk bergabung.';

  @override
  String get voiceChannelFullError => 'Panggilan ini sudah penuh.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Berbagi layar dari perangkat ini tidak tersedia di panggilan P2P.';

  @override
  String get channelMenuJoinP2p => 'Mulai panggilan P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'Panggilan P2P saja';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Peserta terhubung secara langsung dan bisa melihat alamat IP satu sama lain. Semua orang harus setuju sebelum bergabung. Hingga $maxParticipants orang bisa ikut.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Tidak dapat terhubung langsung ke $name';
  }

  @override
  String get favoritesRenameCategory => 'Ganti nama kategori';

  @override
  String get friendAcceptFailedTitle =>
      'Tidak dapat menerima permintaan pertemanan';

  @override
  String get friendAcceptUnavailable =>
      'Permintaan pertemanan itu tidak lagi tersedia. Segarkan dan coba lagi.';

  @override
  String get friendAcceptClaimToAccept =>
      'Selesaikan pendaftaran untuk menerima permintaan pertemanan.';

  @override
  String get friendAcceptFailedMessage =>
      'Tidak dapat menerima permintaan pertemanan. Coba lagi.';

  @override
  String get friendCancelFailedTitle =>
      'Tidak dapat membatalkan permintaan pertemanan';

  @override
  String get friendIgnoreFailedTitle =>
      'Tidak dapat mengabaikan permintaan pertemanan';

  @override
  String get friendIgnoreFailedMessage =>
      'Tidak dapat mengabaikan permintaan pertemanan. Coba lagi.';

  @override
  String get friendRemoveFailedTitle => 'Tidak dapat menghapus teman';

  @override
  String get friendRemoveFailedMessage =>
      'Tidak dapat menghapus teman ini. Coba lagi.';

  @override
  String get userBlockFailedTitle => 'Tidak dapat memblokir pengguna';

  @override
  String get userBlockSystemAccount => 'Akun ini tidak dapat diblokir.';

  @override
  String get userBlockFailedMessage =>
      'Tidak dapat memblokir pengguna ini. Coba lagi.';

  @override
  String get userUnblockFailedTitle => 'Tidak dapat membuka blokir pengguna';

  @override
  String get userUnblockFailedMessage =>
      'Tidak dapat membuka blokir pengguna ini. Coba lagi.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Batalkan permintaan pertemananmu ke $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Terjadi kesalahan';

  @override
  String get errorUnexpectedTryAgain =>
      'Terjadi kesalahan tak terduga. Coba lagi.';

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
  String get errorMessagingPausedTitle => 'Fitur pesan sedang dijeda';

  @override
  String get errorMessagingPausedMessage =>
      'Fitur pesan di akunmu sedang dijeda. Cek emailmu untuk satu langkah singkat agar bisa lanjut.';

  @override
  String get errorFeatureDisabledTitle => 'Fitur dinonaktifkan sementara';

  @override
  String get errorFeatureDisabledMessage =>
      'Fitur ini dijeda. Coba lagi nanti.';

  @override
  String get dmErrorStartConversationTitle =>
      'Tidak dapat memulai percakapan ini';

  @override
  String get dmErrorCannotMessageMessage =>
      'Mereka mungkin tidak menerima pesan darimu, atau kalian sudah tidak berada di komunitas yang sama.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Pengguna ini sudah tidak ada. Segarkan dan coba lagi.';

  @override
  String get dmErrorClaimMessage =>
      'Kamu perlu mengklaim akunmu sebelum bisa memulai pesan langsung.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Kamu perlu memverifikasi alamat emailmu sebelum bisa memulai pesan langsung.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Grup ini terlalu banyak orangnya';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Kamu menambahkan lebih banyak orang daripada yang diizinkan di DM grup. Hapus beberapa lalu coba lagi.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Kamu sudah mencapai batas DM grup';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Kamu atau orang yang kamu tambahkan sudah mencapai jumlah maksimum DM grup yang terbuka. Keluar dari salah satunya lalu coba lagi.';

  @override
  String get groupDmAddFailedTitle => 'Tidak dapat menambahkan ke grup';

  @override
  String get groupDmInviteFailedTitle => 'Tidak dapat membuat tautan undangan';

  @override
  String get dmCloseFailedTitle => 'Tidak dapat menutup DM';

  @override
  String get groupDmLeaveFailedTitle => 'Tidak dapat meninggalkan grup';

  @override
  String get inviteJoinFailedTitle => 'Tidak dapat bergabung ke komunitas';

  @override
  String get inviteErrorPausedMessage =>
      'Admin menjeda undangan. Kamu tidak bisa bergabung sekarang.';

  @override
  String get inviteErrorAtCapacityTitle => 'Komunitas sudah penuh';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Komunitas ini sudah mencapai batas anggota maksimum dan tidak bisa menerima anggota baru saat ini.';

  @override
  String get inviteErrorPresenceTitle => 'Perlu koneksi gateway';

  @override
  String get inviteErrorPresenceMessage =>
      'Undangan sementara memerlukan koneksi aktif. Periksa koneksimu dan coba lagi.';

  @override
  String get inviteErrorBannedTitle => 'Kamu diblokir';

  @override
  String get inviteErrorBannedMessage =>
      'Kamu diblokir dari komunitas ini dan tidak dapat bergabung.';

  @override
  String get inviteErrorIpBannedTitle => 'IP-mu diblokir';

  @override
  String get inviteErrorIpBannedMessage =>
      'Alamat IP-mu diblokir dari komunitas ini dan kamu tidak bisa bergabung.';

  @override
  String get inviteErrorClaimTitle => 'Verifikasi akun diperlukan';

  @override
  String get inviteErrorClaimMessage =>
      'Tambahkan email dan kata sandi ke akunmu terlebih dahulu.';

  @override
  String get leaveCommunityFailedTitle => 'Gagal meninggalkan komunitas';

  @override
  String get leaveCommunityFailedMessage =>
      'Tidak dapat keluar sekarang. Coba lagi dalam beberapa saat.';

  @override
  String get chatSendFailedTitle => 'Pesanmu gagal terkirim';

  @override
  String get chatSendFailedMessage => 'Coba kirim pesanmu lagi.';

  @override
  String get chatSendTooQuickTitle => 'Kamu mengirim pesan terlalu cepat';

  @override
  String get chatRateLimitedMessage =>
      'Pelan-pelan — tunggu sebentar sebelum mencoba lagi.';

  @override
  String get chatMatureContentTitle => 'Konten dewasa tidak diizinkan';

  @override
  String get chatMatureContentGuildMessage =>
      'Saluran ini tidak ditandai untuk konten dewasa. Konten dewasa hanya dapat dikirim di saluran yang ditandai untuk konten dewasa. Minta moderator untuk memperbarui saluran ini jika sesuai.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Anda atau orang yang Anda kirimi pesan telah memilih untuk memblokir media sensitif dalam pesan langsung. Anda masing-masing dapat mengubah ini di $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Grup ini tidak ditandai untuk konten dewasa. Pemilik grup dapat mengaktifkan Konten dewasa di pengaturan grup jika semua orang di grup berusia 18 tahun ke atas.';

  @override
  String get chatFileTooLargeTitle => 'Ukuran file terlalu besar';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Satu atau beberapa file yang kamu coba unggah melebihi batas ukuran maksimum $maxSize per file.';
  }

  @override
  String get chatHeavyTitle => 'Wah, berat banget nih';

  @override
  String get chatReactionsHeavyMessage =>
      'Pesan ini berat sekali. Beberapa reaksi perlu dihapus sebelum kamu bisa menambahkan lagi.';

  @override
  String get chatReactionTimedOut =>
      'Kamu tidak bisa menambahkan reaksi baru saat sedang diberi batas waktu.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
    );
    return 'Kamu hanya bisa mengunggah $_temp0 sekaligus. Coba lagi dengan lebih sedikit file.';
  }

  @override
  String get chatEditTooQuickTitle => 'Kamu mengedit pesan terlalu cepat';

  @override
  String get chatEditFailedMessage => 'Coba edit pesanmu lagi.';

  @override
  String get chatDeleteTooQuickTitle => 'Kamu menghapus pesan terlalu cepat';

  @override
  String get chatDeleteTooQuickMessage =>
      'Tunggu sebentar sebelum menghapus pesan lagi.';

  @override
  String get chatDeleteFailedTitle => 'Pesan itu tidak bisa dihapus';

  @override
  String get chatDeleteFailedMessage => 'Coba hapus pesan itu lagi.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Tidak dapat menghapus lampiran';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Coba hapus lampiran itu lagi.';

  @override
  String get chatAltTextFailedTitle =>
      'Tidak dapat memperbarui teks alternatif';

  @override
  String get chatAltTextUnknownMessage => 'Pesan ini sudah tidak ada.';

  @override
  String get chatAltTextNoPermission => 'Kamu tidak dapat mengedit pesan ini.';

  @override
  String get chatAltTextUnavailable =>
      'Pengeditan tidak tersedia untuk sementara. Silakan coba lagi nanti.';

  @override
  String get chatAltTextFailedMessage =>
      'Tidak dapat memperbarui teks alternatif. Silakan coba lagi.';

  @override
  String get chatPinFailedTitle => 'Gagal menyematkan pesan';

  @override
  String get chatUnpinFailedTitle => 'Gagal melepas sematan pesan';

  @override
  String get chatPinFailedMessage => 'Terjadi kesalahan. Coba lagi nanti.';

  @override
  String get chatPinBlockedMessage =>
      'Kamu tidak dapat berinteraksi dengan pengguna ini sekarang.';

  @override
  String get bookmarkLimitTitle => 'Batas bookmark tercapai';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bookmark',
    );
    return 'Kamu sudah mencapai $_temp0. Hapus satu untuk menambahkan yang lain.';
  }

  @override
  String get savedMediaLimitTitle => 'Batas media tersimpan tercapai';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item media tersimpan',
    );
    return 'Kamu sudah mencapai batas $_temp0. Hapus satu untuk menambahkan yang lain.';
  }

  @override
  String get errorContentBlockedTitle => 'Konten diblokir';

  @override
  String get errorContentBlockedMessage =>
      'Tindakanmu tidak dapat diselesaikan karena ditandai oleh sistem keamanan kami. Jika menurutmu ini keliru, silakan hubungi dukungan.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Tindakanmu tidak dapat diselesaikan karena ditandai oleh sistem keamanan kami. Jika menurutmu ini keliru, silakan hubungi administrator instance ini.';

  @override
  String get channelDeletedToast => 'Saluran dihapus';

  @override
  String get categoryDeletedToast => 'Kategori dihapus';

  @override
  String get channelDeleteNoPermissionTitle => 'Kamu tidak dapat menghapus ini';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Kamu tidak memiliki izin untuk menghapus saluran ini.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Kamu tidak memiliki izin untuk menghapus kategori ini.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Sudah dihapus';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Saluran ini sudah tidak ada. Mungkin sudah dihapus.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Kategori ini sudah tidak ada. Mungkin sudah dihapus.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Tidak dapat menghapus saluran ini';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Tidak dapat menghapus kategori ini';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Tidak dapat memperbarui izin saluran';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Tidak dapat menyimpan pengaturan saluran';

  @override
  String get emojiSlotsFullTitle => 'Tidak ada slot emoji yang tersedia';

  @override
  String get stickerSlotsFullTitle => 'Tidak ada slot stiker yang tersedia';

  @override
  String get emojiSomeFailedMessage =>
      'Tinjau file ini dan coba lagi dengan gambar yang lebih kecil atau lebih sederhana.';

  @override
  String get emojiNameInvalidCharacters =>
      'Nama emoji hanya boleh berisi huruf, angka, dan garis bawah.';

  @override
  String get emojiErrorGoneTitle => 'Emoji ini sudah tidak ada';

  @override
  String get emojiRenameGoneMessage =>
      'Mungkin emoji ini sudah dihapus. Namanya dikembalikan seperti semula.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Kamu tidak dapat mengganti nama emoji ini';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Kamu tidak memiliki izin untuk mengganti nama emoji ini. Nama dikembalikan ke nama sebelumnya.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Harap tunggu sebentar dan coba ganti nama lagi.';

  @override
  String get emojiRenameFailedMessage =>
      'Nama dikembalikan seperti semula. Silakan coba lagi sebentar lagi.';

  @override
  String get emojiDeleteGoneMessage => 'Sepertinya emoji ini sudah dihapus.';

  @override
  String get emojiDeleteNoPermissionTitle =>
      'Kamu tidak dapat menghapus emoji ini';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Kamu tidak memiliki izin untuk menghapus emoji ini.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Harap tunggu sebentar dan coba hapus lagi.';

  @override
  String get stickerTooLargeTitle => 'Stiker terlalu besar';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Layanan unggah menolak stiker ini karena ukurannya lebih besar dari $maxSize. Coba file yang lebih kecil, gambar yang lebih sederhana, atau animasi yang lebih pendek.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Terjadi kesalahan saat menyiapkan stiker ini. Coba file lain atau coba lagi sebentar lagi.';

  @override
  String get stickerUpdateFailedTitle => 'Tidak dapat memperbarui stiker ini';

  @override
  String get moderationTimeoutFailed =>
      'Gagal memberi batas waktu anggota. Coba lagi.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Gagal menghapus batas waktu. Coba lagi.';

  @override
  String get moderationKickFailed => 'Gagal mengeluarkan anggota. Coba lagi.';

  @override
  String get moderationBanFailed => 'Gagal memblokir anggota. Coba lagi.';

  @override
  String get transferOwnershipFailedTitle => 'Gagal mentransfer kepemilikan';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Kepemilikan tidak dapat dipindahkan ke $username saat ini.';
  }

  @override
  String get revokeBanFailedTitle => 'Tidak dapat mencabut pemblokiran';

  @override
  String get voiceModerationNoPermissionTitle =>
      'Kamu tidak dapat melakukan itu';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Kamu tidak memiliki izin untuk melakukan ini pada anggota ini.';

  @override
  String get voiceModerationLeftTitle => 'Mereka meninggalkan panggilan';

  @override
  String get voiceModerationLeftMessage =>
      'Anggota ini sudah tidak terhubung ke suara.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Anggota tidak ditemukan';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Anggota ini tidak lagi berada di komunitas. Segarkan dan coba lagi.';

  @override
  String get voiceJoinTimedOut =>
      'Kamu tidak bisa bergabung saat sedang diberi batas waktu.';

  @override
  String get voiceJoinClaimAccount =>
      'Klaim akunmu untuk bergabung ke saluran suara ini.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Klaim akunmu untuk memulai atau bergabung ke panggilan 1:1.';

  @override
  String get voiceJoinUserLimit =>
      'Saluran suara ini telah mencapai batas penggunanya. Coba lagi nanti atau bergabunglah dengan saluran lain.';

  @override
  String get voiceJoinConnectionLimit =>
      'Kamu sudah mencapai batas koneksi saluran suara ini.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Saluran suara ini tidak lagi tersedia.';

  @override
  String get avatarUploadFailedTitle => 'Tidak dapat mengunggah avatar';

  @override
  String get bannerUploadFailedTitle => 'Tidak dapat mengunggah banner';

  @override
  String get animatedImageUseStatic => 'Unggah gambar statis sebagai gantinya.';

  @override
  String get passkeyDeleteFailedTitle => 'Tidak dapat menghapus passkey';

  @override
  String get premiumPaymentsUnavailableTitle => 'Pembayaran tidak tersedia';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Pembayaran tidak tersedia untuk sementara. Silakan coba lagi sebentar lagi.';

  @override
  String get premiumNoSubscriptionTitle => 'Tidak ada langganan aktif';

  @override
  String get premiumNoSubscriptionMessage =>
      'Kami tidak dapat menemukan langganan aktif di akun ini. Muat ulang dan coba lagi.';

  @override
  String get premiumAlreadyCancelingTitle => 'Sudah diatur untuk dibatalkan';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Langgananmu sudah diatur untuk dibatalkan pada akhir periode tagihanmu.';

  @override
  String get premiumNotCancelingTitle =>
      'Langganan tidak dijadwalkan untuk dibatalkan';

  @override
  String get premiumNotCancelingMessage =>
      'Langgananmu tidak diatur untuk dibatalkan, jadi tidak ada yang bisa diaktifkan kembali.';

  @override
  String get premiumCancelFailedTitle => 'Tidak dapat membatalkan langgananmu';

  @override
  String get premiumCancelFailedMessage =>
      'Terjadi kesalahan saat membatalkan langgananmu. Silakan coba lagi sebentar lagi.';

  @override
  String get premiumReactivateFailedTitle =>
      'Tidak dapat mengaktifkan kembali langgananmu';

  @override
  String get premiumReactivateFailedMessage =>
      'Terjadi kesalahan saat mengaktifkan kembali langgananmu. Silakan coba lagi sebentar lagi.';

  @override
  String get premiumRefundConfirmTitle =>
      'Kembalikan dana pembelian terakhirmu?';

  @override
  String get premiumRefundConfirmBody =>
      'Ini mengembalikan dana tagihan terbarumu dan membatalkan langganan terkait. Kamu tidak akan bisa mengembalikan dana sendiri lagi selama 30 hari.';

  @override
  String get premiumRefundConfirm => 'Ajukan pengembalian dana pembelian';

  @override
  String get premiumRefundIssuedToast =>
      'Pengembalian dana berhasil. Mungkin perlu beberapa hari kerja agar dana muncul.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Di luar jangka waktu pengembalian dana';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Pembelian terbarumu tidak lagi berada dalam jangka waktu pengembalian dana. Hubungi dukungan untuk masalah penagihan.';

  @override
  String get premiumRefundCooldownTitle =>
      'Kamu baru saja melakukan pengembalian dana';

  @override
  String get premiumRefundCooldownMessage =>
      'Kamu baru saja menggunakan pengembalian dana mandiri. Kamu bisa mengajukan pengembalian dana lagi setelah masa tunggunya berakhir.';

  @override
  String get premiumRefundNothingTitle => 'Tidak ada yang bisa dikembalikan';

  @override
  String get premiumRefundNothingMessage =>
      'Kami tidak dapat menemukan pembelian terbaru yang dapat dikembalikan dananya di akun ini.';

  @override
  String get premiumRefundFailedTitle =>
      'Tidak dapat mengembalikan dana pembelian ini';

  @override
  String get premiumRefundFailedMessage =>
      'Terjadi kesalahan saat memproses pengembalian danamu. Hubungi dukungan jika masalah ini terus berlanjut.';

  @override
  String get premiumVerifyEmailTitle => 'Verifikasi emailmu terlebih dahulu';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Kamu perlu memverifikasi emailmu sebelum bisa membeli $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Pembayaran tidak tersedia';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Pembayaran diblokir untuk akun ini. Hubungi $supportEmail jika kamu butuh bantuan.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Pembayaran diblokir untuk akun ini.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Tidak dapat terhubung ke $domain. Periksa koneksi internetmu, lalu coba lagi.';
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
