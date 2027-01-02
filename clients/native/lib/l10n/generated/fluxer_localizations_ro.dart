// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class FluxerLocalizationsRo extends FluxerLocalizations {
  FluxerLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get reconnectingTitle => 'Am dat-o în bară!';

  @override
  String get chatJumpToPresent => 'Salt la prezent';

  @override
  String get chatViewingOlderMessages => 'Vizualizezi mesaje mai vechi';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Salt la primul mesaj necitit';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Marchează ca citit';

  @override
  String get chatNewMessagesBarMarkRead => 'Marchează ca citit';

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

    return '$unreadCountString+ mesaje noi de la $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount de mesaje noi',
      few: '$unreadCount mesaje noi',
      one: '$unreadCount mesaj nou',
    );
    return '$_temp0 de la $compactTime';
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

    return '$unreadCountString+ mesaje noi de la $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount de mesaje noi',
      few: '$unreadCount mesaje noi',
      one: '$unreadCount mesaj nou',
    );
    return '$_temp0 de la $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Ceva nu este în regulă cu instanța.\nAr trebui să se rezolve într-o secundă!';

  @override
  String get gatewayReconnectingToast => 'Se reconectează…';

  @override
  String get gatewayReconnectTryAgain => 'Încearcă din nou';

  @override
  String get gatewayConnectedToast => 'Conectat';

  @override
  String gatewayOfflineToast(String productName) {
    return 'You\'re offline. $productName reconnects when you\'re back online.';
  }

  @override
  String get sessionExpiredToast =>
      'Sesiunea ta a expirat. Te rugăm să te autentifici din nou.';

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
    return 'Contul tău va fi șters pe $date. Dacă te autentifici înainte de această dată, ștergerea se anulează.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Contul tău este programat pentru ștergere. Dacă te autentifici înainte de data ștergerii, aceasta se anulează.';

  @override
  String get accountDeletionImmediateNotice =>
      'Îți ștergem contul acum. Dacă ai o adresă de e-mail în cont, îți trimitem un e-mail când ștergerea este gata.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Îți ștergem contul acum.';

  @override
  String get accountDisabledNotice =>
      'Contul tău este dezactivat. Autentifică-te din nou oricând vrei să-l folosești.';

  @override
  String splashStartupFailed(String error) {
    return 'Eroare la pornire: $error';
  }

  @override
  String get retry => 'Reîncearcă';

  @override
  String get splashConnectionLost => 'Conexiune pierdută';

  @override
  String get splashViewOnStatusPage => 'Vezi pe pagina de stare';

  @override
  String get splashConnectionIssuesPrompt => 'Probleme de conexiune?';

  @override
  String get splashStatusPageLink => 'Pagină de stare';

  @override
  String get splashReadIncident => 'Citește incidentul';

  @override
  String get splashIncidentHistory => 'Istoric incidente';

  @override
  String get nagbarLearnMore => 'Află mai multe';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Mentenanță programată pentru $localizedTime. Durata estimată: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Mentenanța este în curs. Durata estimată: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Mentenanța s-a încheiat.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Salut, $displayName, revendică-ți contul pentru a nu pierde accesul.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Salut, $displayName, te rugăm să-ți verifici adresa de e-mail.';
  }

  @override
  String get verificationResendEmail => 'Retrimite e-mailul';

  @override
  String get verificationEmailSent =>
      'E-mailul de verificare a fost trimis. Verifică-ți căsuța de e-mail.';

  @override
  String get verificationEmailRateLimited =>
      'Ai solicitat prea multe e-mailuri de verificare. Așteaptă un moment și încearcă din nou.';

  @override
  String get nagbarOpenSettings => 'Deschide setările';

  @override
  String get systemPermissionSettingsTitle => 'Activare permisiune';

  @override
  String get systemPermissionSettingsOpenSettings => 'Deschide setările';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName nu are acces la microfonul tău. Îl poți activa în setările de confidențialitate ale dispozitivului.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName nu are acces la camera ta. Poți activa accesul în setările de confidențialitate ale dispozitivului.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName nu are acces la biblioteca foto. Poți activa accesul în setările de confidențialitate ale dispozitivului.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName nu are permisiunea de a trimite notificări. O poți activa în setările dispozitivului tău.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Abonamentul tău nu a putut fi reînnoit, dar încă ai acces la beneficiile $productName până pe $graceDate. Acționează acum sau vei pierde toate beneficiile.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Abonamentul tău $productName nu a putut fi reînnoit. Păstrezi beneficiile $productName până pe $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Abonamentul tău $productName a expirat. Reînnoiește acum pentru a păstra beneficiile.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Abonamentul tău $productName a expirat.';
  }

  @override
  String get nagbarManageSubscription => 'Gestionează abonamentul';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Bine ai venit pe $productFullName. Explorează beneficiile $productName și gestionează-ți abonamentul.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Vezi funcționalitățile $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Ai un nou cod cadou care te așteaptă în inventarul de cadouri.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Ai $count coduri cadou noi care te așteaptă în inventarul de cadouri.';
  }

  @override
  String get nagbarViewGiftInventory => 'Vezi inventarul de cadouri';

  @override
  String get nagbarVisionaryMfa =>
      'Activează autentificarea în doi pași pentru a-ți proteja contul Visionary.';

  @override
  String get nagbarEnableMfa => 'Activează autentificarea în doi pași';

  @override
  String nagbarGuildMembershipCta(String communityName) {
    return 'Alătură-te $communityName pentru a discuta cu echipa și a fi la curent cu noutățile.';
  }

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String nagbarJoinCommunity(String communityName) {
    return 'Alătură-te $communityName';
  }

  @override
  String get nagbarPushNotification =>
      'Activează notificările ca să nu ratezi mesaje și mențiuni.';

  @override
  String get nagbarEnableNotifications => 'Activează notificările';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalid => 'Te rugăm să introduci o adresă de email validă.';

  @override
  String get password => 'Parolă';

  @override
  String get forgotPassword => 'Ai uitat parola?';

  @override
  String get logIn => 'Autentificare';

  @override
  String get logInWithPasskey => 'Autentificare cu o cheie de acces';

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
          'Conectându-te, ești de acord cu <terms>Termenii serviciului</terms> și <privacy>Politica de confidențialitate</privacy>.',
      'terms':
          'Conectându-te, ești de acord cu <terms>Termenii serviciului</terms>.',
      'other':
          'Conectându-te, ești de acord cu <privacy>Politica de confidențialitate</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return 'Continuă cu $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Conectează-te cu furnizorul de autentificare unică al organizației tale.';

  @override
  String get failedToStartSso => 'Nu s-a putut iniția autentificarea SSO';

  @override
  String get ssoCancelled => 'Autentificarea SSO a fost anulată';

  @override
  String preferSso(String provider) {
    return 'Preferi să folosești SSO? Continuă cu $provider.';
  }

  @override
  String get needAccountPrompt => 'Ai nevoie de un cont? ';

  @override
  String get register => 'Înregistrare';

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
  String get orDivider => 'SAU';

  @override
  String get cancel => 'Anulează';

  @override
  String get ipAuthCheckEmail => 'Verifică-ți e-mailul';

  @override
  String ipAuthDescription(String email) {
    return 'Am trimis un link pe email pentru a autoriza această autentificare. Deschide-ți inboxul la $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Conexiune pierdută';

  @override
  String get ipAuthConnectionLostDescription =>
      'Am pierdut conexiunea în timp ce așteptam autorizarea. Te rugăm să încerci din nou.';

  @override
  String get ipAuthLinkExpired => 'Linkul de conectare a expirat';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Acest link de autorizare a expirat. Te rugăm să te autentifici din nou.';

  @override
  String get ipAuthResendEmail => 'Retrimite e-mailul';

  @override
  String get ipAuthResent => 'Retrimis';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Înapoi';

  @override
  String get next => 'Înainte';

  @override
  String get create => 'Creează';

  @override
  String get mfaTitle => 'Autentificare în doi pași';

  @override
  String get mfaChooseMethod => 'Alege o metodă de verificare';

  @override
  String get mfaMethodTotp => 'Aplicație de autentificare';

  @override
  String get mfaMethodWebauthn => 'Cheie de securitate / cheie de acces';

  @override
  String get mfaTotpDescription =>
      'Introdu codul de 6 cifre din aplicația de autentificare sau unul dintre codurile de rezervă.';

  @override
  String get mfaCodeLabel => 'Cod';

  @override
  String get mfaTryAnotherMethod => 'Încearcă altă metodă';

  @override
  String get mfaPasskeyUnavailable =>
      'Cheile de acces de pe această instanță nu funcționează în această aplicație, iar contul tău nu are altă metodă de verificare. Autentifică-te pe web.';

  @override
  String get mfaUseSecurityKey =>
      'Încearcă în schimb o cheie de securitate / cheie de acces';

  @override
  String get mfaUseBackupCode => 'Folosește un cod de rezervă';

  @override
  String get mfaUseAuthenticatorCode =>
      'Folosește un cod din aplicația de autentificare';

  @override
  String get accountSelectorTitle => 'Alege un cont';

  @override
  String get accountSelectorDescription =>
      'Selectează un cont pentru a continua sau adaugă altul.';

  @override
  String get accountAdd => 'Adaugă un cont';

  @override
  String get accountRemoveDescription =>
      'Aceasta va elimina sesiunea salvată pentru acest cont.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Te deconectezi de la $identifier?';
  }

  @override
  String get accountExpired => 'Expirat';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Sesiunea ta pentru $name a expirat. Autentifică-te din nou.';
  }

  @override
  String get accountManageTitle => 'Gestionează conturile';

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
  String get accountSwitchFailed =>
      'Nu s-a putut schimba contul. Încearcă din nou.';

  @override
  String get profileTabMenuSwitchAccounts => 'Comută între conturi';

  @override
  String get statusChangeSheetTitle => 'Setează starea';

  @override
  String get statusOnlineStatusSection => 'Status online';

  @override
  String get statusOnline => 'Conectat';

  @override
  String get statusIdle => 'Inactiv';

  @override
  String get statusDnd => 'Nu deranjați';

  @override
  String get statusInvisible => 'Invizibil';

  @override
  String get statusOffline => 'Deconectat';

  @override
  String get statusUntilIChangeIt => 'Până o modific eu';

  @override
  String get statusDontClear => 'Nu șterge';

  @override
  String get statusFor10Seconds => 'Pentru 10 secunde';

  @override
  String get statusClearAfter10Seconds => '10 secunde';

  @override
  String get statusClearAfter15Minutes => '15 minute';

  @override
  String get statusClearAfter30Minutes => '30 de minute';

  @override
  String get statusClearAfter1Hour => '1 oră';

  @override
  String get statusClearAfter3Hours => '3 ore';

  @override
  String get statusClearAfter4Hours => '4 ore';

  @override
  String get statusClearAfter8Hours => '8 ore';

  @override
  String get statusClearAfter24Hours => '24 de ore';

  @override
  String get statusClearAfter3Days => '3 zile';

  @override
  String get statusDndDescription => 'Nu vei primi notificări pe desktop';

  @override
  String get statusInvisibleDescription => 'Vei apărea offline';

  @override
  String get customStatusSetTitle => 'Setează o stare personalizată';

  @override
  String get customStatusCurrentHint => 'Stare personalizată';

  @override
  String get customStatusClear => 'Șterge starea personalizată';

  @override
  String get customStatusPlaceholder => 'Ce se întâmplă?';

  @override
  String get customStatusChooseEmoji => 'Alege un emoji';

  @override
  String get customStatusClearAfter => 'Șterge după';

  @override
  String get customStatusSave => 'Salvează';

  @override
  String get accountActive => 'Cont activ';

  @override
  String get signOut => 'Deconectare';

  @override
  String get suspendedTemporaryTitle => 'Cont suspendat';

  @override
  String get suspendedBannedTitle => 'Cont suspendat permanent';

  @override
  String get suspendedClosedTitle => 'Cont închis';

  @override
  String get suspendedWhatHappened => 'Ce s-a întâmplat';

  @override
  String get suspendedWhy => 'De ce';

  @override
  String get suspendedHowWeDecided => 'Cum am decis';

  @override
  String get suspendedHowToAppeal => 'Cum poți contesta decizia';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Notă de la echipa noastră: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID decizie: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Regulă: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Dacă crezi că am greșit, scrie-ne la $email și include numele tău de utilizator.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Dacă crezi că am greșit, scrie-ne la $email până pe $deadline. Include ID-ul deciziei și numele tău de utilizator. Contestațiile sunt gratuite și fiecare este analizată de o persoană.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Dacă crezi că am greșit, scrie-ne la $email până pe $deadline. Scrie de pe adresa de e-mail asociată contului tău, dacă poți, și include ID-ul deciziei. Contestațiile sunt gratuite și fiecare este analizată de o persoană.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Pentru a ne cere să îți ștergem contul și datele, scrie-ne la $email de pe adresa asociată contului tău.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Pentru a ne cere să îți ștergem contul și datele, scrie-ne la $email și include numele tău de utilizator.';
  }

  @override
  String get suspendedBackToLogin => 'Înapoi la autentificare';

  @override
  String get forgotPasswordTitle => 'Ai uitat parola?';

  @override
  String get forgotPasswordDescription =>
      'Introdu adresa ta de e-mail și îți vom trimite un link pentru a-ți reseta parola.';

  @override
  String get forgotPasswordSubmit => 'Trimite link de resetare';

  @override
  String get forgotPasswordSentTitle => 'Verifică-ți e-mailul';

  @override
  String get forgotPasswordSentDescription =>
      'Am trimis instrucțiuni de resetare a parolei la adresa ta de e-mail. Verifică inboxul și urmează linkul pentru a-ți reseta parola.';

  @override
  String get forgotPasswordBackToLogin => 'Înapoi la autentificare';

  @override
  String get resetPasswordTitle => 'Setează o parolă nouă';

  @override
  String get resetPasswordDescription =>
      'Introdu noua parolă mai jos pentru a finaliza procesul de resetare.';

  @override
  String get resetPasswordNewPassword => 'Parolă nouă';

  @override
  String get resetPasswordConfirm => 'Confirmă parola nouă';

  @override
  String get resetPasswordSubmit => 'Resetare parolă';

  @override
  String get resetPasswordMismatch => 'Parolele nu se potrivesc.';

  @override
  String get recoverAccountTitle => 'Recuperează-ți contul';

  @override
  String get recoverAccountDescription =>
      'Introdu numele de utilizator și cheia de recuperare din kitul tău de recuperare, apoi alege o parolă nouă.';

  @override
  String get recoverAccountNoKit =>
      'Nu ai un kit de recuperare? Cere administratorului acestei instanțe un link pentru resetarea parolei.';

  @override
  String get recoveryKitTitle => 'Kitul tău de recuperare';

  @override
  String get recoveryKitCreatedDescription =>
      'Dacă uiți parola, acest kit este singura modalitate de a reveni în contul tău. Păstrează-l într-un loc sigur, cum ar fi un manager de parole sau o copie tipărită.';

  @override
  String get recoveryKitReplacedDescription =>
      'Vechiul tău kit de recuperare nu mai funcționează. Păstrează-l pe acesta nou undeva în siguranță.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Parola ta a fost resetată. Vechiul tău kit de recuperare nu mai funcționează. Păstrează-l pe acesta nou undeva în siguranță.';

  @override
  String get recoveryKitWarning =>
      'Oricine deține această cheie îți poate reseta parola. Nu o distribui niciodată.';

  @override
  String get recoveryKitKeyLabel => 'Cheie de recuperare';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Kit de recuperare $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Păstrează această pagină într-un loc sigur. Dacă uiți parola, o poți folosi pentru a-ți recupera accesul la cont. Oricine deține această cheie de recuperare îți poate reseta parola, așa că nu o împărtăși niciodată.';

  @override
  String get recoveryKitInstanceLabel => 'Instanță';

  @override
  String get recoveryKitCreatedAtLabel => 'Creată';

  @override
  String get recoveryKitQrCaption =>
      'Scanează pentru a deschide pagina de recuperare cu detaliile tale completate.';

  @override
  String get recoveryKitStepsTitle => 'Cum să-ți recuperezi contul';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Mergi la $recoverUrl sau scanează codul QR.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Introdu numele de utilizator și această cheie de recuperare.';

  @override
  String get recoveryKitStepPassword =>
      'Alege o parolă nouă. Primești un kit de recuperare nou, iar acesta nu va mai funcționa.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Coduri de rezervă pentru autentificare în doi pași';

  @override
  String get recoveryKitBackupCodesNote =>
      'Fiecare cod funcționează o singură dată în locul aplicației tale de autentificare.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Nu am putut încărca codurile de rezervă.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Include codurile mele de rezervă pentru autentificarea în doi pași în imaginea salvată';

  @override
  String get recoveryKitCopy => 'Copiază';

  @override
  String get recoveryKitCopied => 'Cheia de recuperare a fost copiată';

  @override
  String get recoveryKitSaveImage => 'Salvează imaginea';

  @override
  String get recoveryKitSaved => 'Kitul de recuperare a fost salvat';

  @override
  String get recoveryKitSavedToPhotos =>
      'Kitul de recuperare a fost salvat în Fotografii';

  @override
  String get recoveryKitSaveFailed =>
      'Kitul de recuperare nu a putut fi salvat. Încearcă din nou sau copiază cheia.';

  @override
  String get recoveryKitAcknowledge =>
      'Mi-am salvat kitul de recuperare într-un loc sigur';

  @override
  String get recoveryKitCreateFailed =>
      'Nu am putut crea kitul de recuperare. Îl poți crea mai târziu în setările contului tău.';

  @override
  String get recoveryKitSectionTitle => 'Kit de recuperare';

  @override
  String get recoveryKitSectionDescription =>
      'Îți permite să-ți resetezi parola dacă o uiți.';

  @override
  String get recoveryKitNone => 'Nu ai încă un kit de recuperare';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Creat $time';
  }

  @override
  String get recoveryKitCreate => 'Creează kit de recuperare';

  @override
  String get recoveryKitCreateNew => 'Creează un kit nou';

  @override
  String get recoveryKitReplaceTitle => 'Creezi un nou kit de recuperare?';

  @override
  String get recoveryKitReplaceDescription =>
      'Kitul tău actual nu va mai funcționa imediat ce cel nou va fi creat.';

  @override
  String get recoveryKitReminderTitle => 'Salvează un kit de recuperare';

  @override
  String get recoveryKitReminderBody =>
      'Contul tău nu are o adresă de e-mail. Dacă uiți parola, un kit de recuperare este singura modalitate de a reveni. Durează doar un minut.';

  @override
  String get registerUsernameSignInHint =>
      'Te autentifici cu acest nume de utilizator. Alege unul pe care ți-l vei aminti.';

  @override
  String get registerUsernameTaken =>
      'Acest nume de utilizator este deja ocupat';

  @override
  String get registerUsernameAvailable =>
      'Acest nume de utilizator este disponibil';

  @override
  String get claimAccountUsernameDescription =>
      'Revendică-ți contul alegând un nume de utilizator și o parolă. Te vei conecta cu ele, așa că alege unele pe care ți le vei aminti.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Contul tău nu a fost încă revendicat. Fără un nume de utilizator și o parolă, nu vei putea să te conectezi de pe alte dispozitive și ai putea pierde accesul la contul tău. Revendică-ți acum contul pentru a-l securiza.';

  @override
  String get registerTitle => 'Creează un cont';

  @override
  String get registerDisplayName => 'Nume afișat (opțional)';

  @override
  String get registerDisplayNameHint => 'Cum vrei să ți se spună?';

  @override
  String get registerUsername => 'Nume de utilizator (opțional)';

  @override
  String get registerUsernameHint =>
      'Lasă necompletat pentru un nume de utilizator aleatoriu';

  @override
  String get registerUsernameTagHint =>
      'Se va adăuga automat o etichetă de 4 cifre pentru a asigura unicitatea';

  @override
  String get registerDateOfBirth => 'Data nașterii';

  @override
  String get registerDateOfBirthDone => 'Gata';

  @override
  String get registerDateOfBirthNotSet => 'Nesetat';

  @override
  String get registerMonth => 'Lună';

  @override
  String get registerDay => 'Zi';

  @override
  String get registerYear => 'An';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Sunt de acord cu <terms>Termenii serviciului</terms> și <privacy>Politica de confidențialitate</privacy>',
      'terms': 'Sunt de acord cu <terms>Termenii serviciului</terms>',
      'other':
          'Sunt de acord cu <privacy>Politica de confidențialitate</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Sunt de acord că această instanță nu tolerează conținutul inacceptabil sau utilizatorii abuzivi și că administratorii ei pot elimina conținutul și conturile care încalcă aceste reguli.';

  @override
  String get registerConfirmPassword => 'Confirmă parola';

  @override
  String get registerSubmit => 'Creează cont';

  @override
  String get registerHaveAccount => 'Ai deja un cont? ';

  @override
  String get registerPendingApproval =>
      'Solicitarea ta de cont așteaptă aprobare. Te poți conecta după ce un administrator o aprobă.';

  @override
  String get registerClosed =>
      'Înregistrarea este închisă momentan. Folosește un link de înregistrare de la un administrator pentru a crea un cont.';

  @override
  String get passkeyNoCredentials =>
      'Nu au fost găsite chei de acces pentru această aplicație. Conectați-vă în schimb cu e-mail și parolă.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Acest dispozitiv nu are o cheie de acces pentru acest cont. Folosește dispozitivul sau managerul de parole în care ai salvat-o.';

  @override
  String get passkeyDeviceNotSupported =>
      'Cheile de acces nu sunt acceptate pe acest dispozitiv.';

  @override
  String get passkeyDomainNotAssociated =>
      'Cheile de acces nu sunt configurate pentru această aplicație. Conectați-vă în schimb cu e-mail și parolă.';

  @override
  String get passkeyTimeout =>
      'Autentificarea cu cheia de acces a expirat. Te rugăm să încerci din nou.';

  @override
  String get passkeyFailed =>
      'Autentificarea cu cheia de acces a eșuat. Te rugăm să încerci din nou.';

  @override
  String get errorUnableToCreateAccount =>
      'Nu am putut crea contul. Te rugăm să încerci din nou.';

  @override
  String get errorUnableToSignIn =>
      'Nu te putem conecta acum. Te rugăm să încerci din nou.';

  @override
  String get errorServiceUnavailable =>
      'Instanța aceasta este indisponibilă temporar. Încearcă din nou peste o clipă.';

  @override
  String get errorInvalidEmailOrPassword => 'Email sau parolă invalidă.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Nume de utilizator sau parolă nevalide.';

  @override
  String get errorUnableToSendResetLink =>
      'Nu am putut trimite linkul de resetare. Te rugăm să încerci din nou.';

  @override
  String get errorUnableToResetPassword =>
      'Nu am putut reseta parola. Te rugăm să încerci din nou.';

  @override
  String get embedInviteJoin => 'Alătură-te comunității';

  @override
  String get embedInviteGoTo => 'Mergi la comunitate';

  @override
  String embedInviteOnline(String count) {
    return '$count online';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount de membri',
      few: '$formattedCount membri',
      one: '$formattedCount membru',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Invitație necunoscută';

  @override
  String get embedInviteUnknownSubtitle => 'Încearcă să ceri o nouă invitație.';

  @override
  String get embedInviteHiddenTitle => 'Invite hidden';

  @override
  String get embedInviteHiddenSubtitle => 'Streamer mode hides invites.';

  @override
  String get inviteLinkHidden => 'Invite link hidden';

  @override
  String get embedInviteUnavailable => 'Invitație indisponibilă';

  @override
  String get embedInviteJoinGroup => 'Alătură-te grupului';

  @override
  String get embedInviteAlreadyJoined => 'Te-ai alăturat deja';

  @override
  String get embedInviteDisabled => 'Invitații dezactivate';

  @override
  String get embedInvitePaused =>
      'Invitațiile sunt întrerupte pentru această comunitate.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName a detectat un potențial raid, așa că utilizatorii noi nu se pot alătura momentan.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Această comunitate a întrerupt invitațiile. Poți încerca din nou mai târziu.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName a detectat un potențial raid în această comunitate. Invitațiile sunt întrerupte, așa că utilizatorii noi nu se pot alătura momentan.';
  }

  @override
  String get inviteAcceptTitle => 'Ai fost invitat să te alături';

  @override
  String get inviteAcceptJoinButton => 'Alătură-te comunității';

  @override
  String get inviteAcceptGoToButton => 'Mergi la comunitate';

  @override
  String get inviteAcceptInvitesPaused => 'Invitații întrerupte';

  @override
  String get inviteAcceptNotFoundTitle => 'Invitație invalidă';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Este posibil ca această invitație să fi expirat sau să fie invalidă.';

  @override
  String get invalidDeepLinkTitle => 'Linkul nu a putut fi deschis';

  @override
  String get invalidDeepLinkDescription =>
      'Acest link ar putea fi greșit, disponibil doar pe web sau s-ar putea să nu ai acces. Verifică linkul și încearcă din nou.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Mergi la pagina principală';

  @override
  String get inviteAcceptJoinGroupButton => 'Alătură-te grupului';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Ai fost invitat(ă) să te alături la un mesaj privat de grup de către $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'cineva';

  @override
  String get mentionUnknownChannel => 'canal-necunoscut';

  @override
  String get channelAccessDeniedTitle => 'Acces la canal refuzat';

  @override
  String get channelAccessDeniedDescription =>
      'Nu ai acces la canalul unde a fost trimis acest mesaj.';

  @override
  String get messageJumpLinkNoAccess => 'Fără acces';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => 'Temă partajată';

  @override
  String get embedThemeWebOnly =>
      'Poți importa teme doar pe web sau pe desktop.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Vizionar (pe viață $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zile de $productName',
      one: '$count zi de $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count săptămâni de $productName',
      one: '$count săptămână de $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count luni de $productName',
      one: '$count lună de $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ani de $productName',
      one: '$count an de $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'De la $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Dă clic pentru a-ți revendica cadoul!';

  @override
  String get embedGiftAlreadyRedeemed => 'Deja valorificat';

  @override
  String get embedGiftClaimAccountHelp =>
      'Revendică-ți contul pentru a valorifica acest cadou.';

  @override
  String get embedGiftClaim => 'Revendică cadoul';

  @override
  String get embedGiftClaimAccount => 'Revendică contul pentru a-l valorifica';

  @override
  String get embedGiftUnknownTitle => 'Cadou necunoscut';

  @override
  String get embedGiftUnknownSubtitle =>
      'Acest cod cadou este nevalid sau a fost deja revendicat.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Revendică-ți cadoul pentru a-ți activa abonamentul la $productName!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Acest cadou a fost deja revendicat.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Acest cadou nu poate fi revendicat în aplicația iOS. Îl poți revendica în aplicația desktop.';

  @override
  String get giftAcceptMaybeLater => 'Poate mai târziu';

  @override
  String get giftRedeemedToast => 'Cadou valorificat!';

  @override
  String get giftRedeemInvalidTitle => 'Cod cadou nevalid';

  @override
  String get giftRedeemInvalidMessage =>
      'Acest cod este nevalid sau a fost deja utilizat.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Cadoul a fost deja valorificat';

  @override
  String get giftRedeemAlreadyRedeemedMessage =>
      'Acest cod a fost deja valorificat.';

  @override
  String get giftRedeemNotFoundTitle => 'Cadoul nu a fost găsit';

  @override
  String get giftRedeemNotFoundMessage => 'Acest cod nu există.';

  @override
  String get giftRedeemFailedTitle => 'Nu s-a putut răscumpăra cadoul';

  @override
  String get giftRedeemFailedMessage =>
      'Nu s-a putut revendica acest cadou. Încearcă din nou.';

  @override
  String get giftVisionaryCannotRedeemTitle => 'Nu poți revendica acest cadou';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Conturile Visionary nu pot revendica cadouri Plutonium. Copiază linkul pentru a-l trimite unui prieten.';

  @override
  String get giftCopyLink => 'Copiază linkul cadoului';

  @override
  String get privacySettings => 'Setări de confidențialitate';

  @override
  String get privacyDirectMessages => 'Mesaje directe';

  @override
  String get privacyDirectMessagesDescription =>
      'Permite mesaje directe de la alți membri din această comunitate';

  @override
  String get privacyBotDirectMessages => 'Mesaje directe de la boți';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Permite roboților din această comunitate să-ți trimită mesaje directe';

  @override
  String get privacyMutualDmsDisabled =>
      'Administratorii comunității au dezactivat primirea mesajelor directe doar de la membrii comuni în această comunitate.';

  @override
  String get communityDebug => 'Depanare comunitate';

  @override
  String get copiedToClipboard => 'Copiat în clipboard';

  @override
  String get notificationSettings => 'Setări notificări';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Pune $guildName pe silențios';
  }

  @override
  String get notificationMuteDescription =>
      'Dezactivarea sunetului unei comunități împiedică apariția indicatorilor de necitit și a notificărilor, cu excepția cazului în care ești menționat';

  @override
  String get notificationCommunitySettings => 'Setări notificări comunitate';

  @override
  String get notificationAllMessages => 'Toate mesajele';

  @override
  String get notificationOnlyMentions => 'Doar mențiunile';

  @override
  String get notificationNothing => 'Nimic';

  @override
  String get notificationSuppressEveryone => 'Suprimă @everyone și @here';

  @override
  String get notificationSuppressRoles => 'Suprimă toate mențiunile de rol';

  @override
  String get notificationMobilePush => 'Notificări push pe mobil';

  @override
  String get notificationOverrides => 'Suprascrieri notificări';

  @override
  String get notificationSelectChannel => 'Selectează un canal sau o categorie';

  @override
  String get notificationOnlyAtMentions => 'Doar @mențiuni';

  @override
  String get notificationMuteChannel => 'Pune canalul pe silențios';

  @override
  String get notificationUnmuteChannel => 'Scoate canalul de pe silențios';

  @override
  String get notificationUseCategoryDefault =>
      'Folosește setările implicite ale categoriei';

  @override
  String get notificationUseCommunityDefault => 'Folosește implicit comunitar';

  @override
  String get notificationNoCategory => 'Fără categorie';

  @override
  String get dmMarkAsRead => 'Marchează ca citit';

  @override
  String get dmMuteConversation => 'Pune DM-ul pe silențios';

  @override
  String get dmUnmuteConversation => 'Scoate DM-ul de pe silențios';

  @override
  String get dmPinDm => 'Fixează DM-ul';

  @override
  String get dmUnpinDm => 'Anulează fixarea DM-ului';

  @override
  String get dmAlwaysShowInSidebar => 'Afișează mereu în bara laterală';

  @override
  String get dmRemoveFromAlwaysShown => 'Eliminare din Afișare permanentă';

  @override
  String get dmCloseDm => 'Închide DM-ul';

  @override
  String get dmCloseDmConfirmTitle => 'Închide DM-ul';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Ești sigur că vrei să închizi conversația privată cu $username? O poți redeschide oricând.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Ștergi mesajele tale din această conversație?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Aceasta va șterge definitiv toate mesajele pe care le-ai trimis vreodată în această conversație. Această acțiune nu poate fi anulată.';

  @override
  String get dmCopyChannelId => 'Copiază ID-ul canalului';

  @override
  String get dmChannelIdCopied => 'ID canal copiat';

  @override
  String get dmCopyUserId => 'Copiază ID-ul utilizatorului';

  @override
  String get dmUserIdCopied => 'ID utilizator copiat';

  @override
  String get dmViewProfile => 'Vezi profilul';

  @override
  String get dmVoiceCall => 'Inițiază apel vocal';

  @override
  String get incomingVoiceCallTitle => 'Apel vocal primit';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Acceptă';

  @override
  String get incomingVoiceCallDecline => 'Refuză';

  @override
  String get incomingVoiceCallLabel => 'Apel primit';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Ignoră';

  @override
  String get directVoiceCallNotEligible =>
      'Apelul nu poate fi inițiat acum. Încearcă din nou peste o clipă.';

  @override
  String get voiceJoinCallFailed =>
      'Nu am putut să mă conectez la acest apel. Verifică-ți conexiunea și încearcă din nou.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Nu am putut să te alături la acest apel. Verifică-ți conexiunea și încearcă din nou.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Nu am putut actualiza acest apel pe server. Verifică-ți conexiunea și încearcă din nou.';

  @override
  String get dmAddNote => 'Adaugă notă';

  @override
  String get dmEditGroup => 'Editează grupul';

  @override
  String get dmInviteToCommunity => 'Invită în comunitate';

  @override
  String get dmBlock => 'Blochează';

  @override
  String get dmLeaveGroup => 'Părăsește grupul';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Invitație trimisă pentru $communityName';
  }

  @override
  String get dmInviteSendFailed =>
      'Nu s-a putut trimite invitația. Încearcă din nou.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de membri',
      few: '$count membri',
      one: '$count membru',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'Pentru 15 minute';

  @override
  String get dmMuteFor30Min => 'Pentru 30 de minute';

  @override
  String get dmMuteFor1Hour => 'Pentru 1 oră';

  @override
  String get dmMuteFor3Hours => 'Pentru 3 ore';

  @override
  String get dmMuteFor4Hours => 'Pentru 4 ore';

  @override
  String get dmMuteFor8Hours => 'Pentru 8 ore';

  @override
  String get dmMuteFor24Hours => 'Pentru 24 de ore';

  @override
  String get dmMuteFor3Days => 'Pentru 3 zile';

  @override
  String get dmMuteForever => 'Până le reactivez eu';

  @override
  String get dmPinGroupDm => 'Fixează DM-ul de grup';

  @override
  String get dmUnpinGroupDm => 'Anulează fixarea DM-ului de grup';

  @override
  String get dmUnnamedGroup => 'Grup fără nume';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Grupul lui $resolvedName';
  }

  @override
  String get dmFavoriteDm => 'Adaugă DM-ul la favorite';

  @override
  String get dmUnfavoriteDm => 'Elimină DM-ul din favorite';

  @override
  String get dmFavoriteGroupDm => 'Adaugă DM-ul de grup la favorite';

  @override
  String get dmUnfavoriteGroupDm => 'Elimină DM-ul de grup din favorite';

  @override
  String get dmChangeFriendNickname => 'Schimbă pseudonimul prietenului';

  @override
  String get dmRemoveFriend => 'Elimină prietenul';

  @override
  String get dmAddFriend => 'Adaugă prieten';

  @override
  String get dmAcceptFriendRequest => 'Acceptă cererea de prietenie';

  @override
  String get dmIgnoreFriendRequest => 'Ignoră cererea de prietenie';

  @override
  String get dmFriendRequestSent => 'Cerere de prietenie trimisă';

  @override
  String get dmUnblock => 'Deblochează';

  @override
  String get dmDebugUser => 'Depanare utilizator';

  @override
  String get dmDebugChannel => 'Depanare canal';

  @override
  String get dmDebugCategory => 'Depanează categoria';

  @override
  String get dmPinned => 'DM fixat';

  @override
  String get dmUnpinned => 'Fixarea DM-ului a fost anulată';

  @override
  String get dmMuted => 'Mesaj privat dezactivat';

  @override
  String get dmUnmuted => 'DM deblocat';

  @override
  String get dmRemoveFriendConfirmTitle => 'Elimină prietenul';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Ești sigur că vrei să-l elimini pe $username din lista de prieteni?';
  }

  @override
  String get dmBlockConfirmTitle => 'Blochează utilizatorul';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Ești sigur că vrei să blochezi $username? Nu te vor mai putea contacta sau trimite cereri de prietenie.';
  }

  @override
  String get dmFriendRequestSentToast => 'Cerere de prietenie trimisă';

  @override
  String get dmAddFriends => 'Adaugă prieteni';

  @override
  String get addFriendSheetTitle => 'Adaugă prieten';

  @override
  String get addFriendUsernameLabel => 'Numele de utilizator al prietenului';

  @override
  String get addFriendSendRequest => 'Trimite cererea';

  @override
  String get addFriendNoUserFound =>
      'Nu s-a găsit niciun utilizator cu acest nume de utilizator.';

  @override
  String get addFriendInvalidUsername =>
      'Introdu un nume de utilizator valid (NumeUtilizator#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Cerere de prietenie trimisă';

  @override
  String get addFriendClaimTitle => 'Revendică-ți contul';

  @override
  String get addFriendClaimDescription =>
      'Revendică-ți contul pentru a trimite cereri de prietenie.';

  @override
  String get addFriendVerifyTitle => 'Verifică-ți adresa de e-mail';

  @override
  String get addFriendVerifyDescription =>
      'Trebuie să-ți verifici adresa de e-mail înainte de a putea trimite cereri de prietenie.';

  @override
  String get addFriendVerifyEmail => 'Verifică adresa de e-mail';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Solicitări de prietenie primite ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Solicitări de prietenie trimise ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Cerere de prietenie primită';

  @override
  String get addFriendOutgoingStatus => 'Cerere de prietenie trimisă';

  @override
  String get addFriendViewProfile => 'Vezi profilul';

  @override
  String get addFriendAccept => 'Acceptă';

  @override
  String get addFriendIgnore => 'Ignoră';

  @override
  String get addFriendAcceptTitle => 'Acceptă cererea de prietenie';

  @override
  String get addFriendIgnoreTitle => 'Ignoră cererea de prietenie';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Accepți cererea de prietenie de la $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Ignori cererea de prietenie de la $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Anulează cererea';

  @override
  String get addFriendCancelRequestFailed =>
      'Nu s-a putut anula cererea de prietenie. Încearcă din nou.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Nu acceptă cereri de prietenie momentan.';

  @override
  String get addFriendUnblockFirst =>
      'Deblochează mai întâi utilizatorul pentru a-i trimite o cerere de prietenie.';

  @override
  String get addFriendCannotSendToSelf =>
      'Nu îți poți trimite o cerere de prietenie.';

  @override
  String get addFriendAlreadyFriends =>
      'Ești deja prieten cu acest utilizator.';

  @override
  String get addFriendClaimToSend =>
      'Finalizează înregistrarea pentru a trimite cereri de prietenie.';

  @override
  String get addFriendVerifyToSend =>
      'Verifică-ți adresa de e-mail înainte de a trimite cereri de prietenie.';

  @override
  String get addFriendFriendsListFull =>
      'Lista ta de prieteni sau a lor este plină. Elimină pe cineva și încearcă din nou.';

  @override
  String get addFriendSendFailedTitle =>
      'Nu s-a putut trimite cererea de prietenie';

  @override
  String get addFriendSendFailedMessage =>
      'Nu s-a putut trimite cererea de prietenie. Încearcă din nou.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Sistem';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Găsește emoji-ul visurilor tale';

  @override
  String get emojiSearchEmpty => 'Niciun emoji nu corespunde căutării tale';

  @override
  String get emojiAutocompleteDefaultLabel => 'Emoji implicit';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Acesta este un emoji implicit pe $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Acest emoji provine din această comunitate. Îl poți folosi oriunde.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Acesta este un emoji personalizat dintr-o comunitate.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Acesta este un emoji personalizat dintr-o comunitate. Roagă autorul să te invite să folosești acest emoji.';

  @override
  String get emojiInfoFromHeader => 'Acest emoji provine din';

  @override
  String get emojiInfoDiscoverableCommunity =>
      'Listată în secțiunea „Explorează”';

  @override
  String get emojiInfoPrivateCommunity => 'Comunitate privată';

  @override
  String get emojiInfoVerifiedCommunity => 'Comunitate verificată';

  @override
  String get emojiInfoAddToFavorites => 'Adaugă la favorite';

  @override
  String get emojiInfoRemoveFromFavorites => 'Elimină din favorite';

  @override
  String get emojiFrequentlyUsed => 'Folosite frecvent';

  @override
  String get emojiTabGifs => 'GIF-uri';

  @override
  String get emojiTabMedia => 'Media';

  @override
  String get emojiTabStickers => 'Stickere';

  @override
  String get emojiTabEmojis => 'Emoji';

  @override
  String get gifPickerSearch => 'Caută GIF-uri';

  @override
  String get gifPickerSearchKlipy => 'Caută în Klipy';

  @override
  String get gifPickerSearchTenor => 'Caută pe Tenor';

  @override
  String get gifPickerFavorites => 'Favorite';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Încă nu ai GIF-uri favorite';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Salvează un GIF pentru a-l vedea aici.';

  @override
  String get gifPickerTrending => 'GIF-uri populare';

  @override
  String get gifPickerNoResultsTitle => 'Niciun rezultat';

  @override
  String get gifPickerNoResultsDescription => 'Încearcă alt termen de căutare';

  @override
  String get gifPickerLoadFailedTitle => 'Nu s-au putut încărca GIF-urile';

  @override
  String get gifPickerLoadFailedBody =>
      'Verifică-ți conexiunea și încearcă din nou.';

  @override
  String get emojiCategoryPeople => 'Persoane';

  @override
  String get emojiCategoryNature => 'Natură';

  @override
  String get emojiCategoryFood => 'Mâncare și băutură';

  @override
  String get emojiCategoryActivity => 'Activități';

  @override
  String get emojiCategoryTravel => 'Călătorii și locuri';

  @override
  String get emojiCategoryObjects => 'Obiecte';

  @override
  String get emojiCategorySymbols => 'Simboluri';

  @override
  String get emojiCategoryFlags => 'Steaguri';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Deblochează $emojiCount din $communityCount cu Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Nu mai afișa asta';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emoji personalizate',
      one: '$count emoji personalizat',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comunități',
      one: '$count comunitate',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Găsește stickerul perfect';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle =>
      'Niciun sticker disponibil';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Alătură-te unei comunități cu stickere pentru a le folosi aici.';

  @override
  String get stickerPickerEmptyHereTitle => 'Niciun sticker disponibil';

  @override
  String get stickerPickerEmptyHereBody =>
      'Nu există stickere disponibile în această conversație.';

  @override
  String get stickerPickerNoResultsTitle => 'Nu s-au găsit stickere';

  @override
  String get stickerPickerNoResultsBody => 'Încearcă alt termen de căutare.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Deblochează $stickerCount din $communityCount cu Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de stickere',
      few: '$count stickere',
      one: '$count sticker',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Avertisment pentru linkuri externe';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Ești pe cale să părăsești $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Linkurile externe pot fi periculoase. Te rugăm să fii atent.';

  @override
  String get externalLinkWarningDestinationUrl => 'Adresa URL de destinație:';

  @override
  String get externalLinksSectionTitle => 'Linkuri externe';

  @override
  String get externalLinksSectionDescription =>
      'Configure cum sunt gestionate avertismentele pentru linkurile externe.';

  @override
  String get externalLinkWarningTrustPrefix => 'Încredere permanentă ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — omite acest avertisment data viitoare';

  @override
  String get externalLinkVisitSite => 'Accesează site-ul';

  @override
  String get externalLinkTrustAllLabel =>
      'Acordă încredere tuturor linkurilor externe';

  @override
  String get externalLinkStripTrackingLabel =>
      'Elimină parametrii de urmărire din URL-uri';

  @override
  String get externalLinkStripTrackingDescription =>
      'Elimină automat parametrii de urmărire (precum utm_source, fbclid, gclid) din URL-urile mesajelor pe care le trimiți. Curăță linkul înainte ca acesta să ajungă la altcineva.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Ai încredere în toate linkurile externe?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Aceasta va acorda încredere tuturor linkurilor externe și va omite avertismentul pentru fiecare domeniu. Domeniile tale de încredere existente vor fi înlocuite. Această opțiune este mai puțin sigură.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Acordă încredere tuturor';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Nu mai ai încredere în toate linkurile?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Avertismentele pentru linkurile externe vor fi afișate din nou. Va trebui să adaugi individual domeniile de încredere.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Dezactivează încrederea totală';

  @override
  String get externalLinkTrustedAllDescription =>
      'Toate linkurile externe sunt de încredere. Nu se vor afișa avertismente.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Ai $count domeniu(i) de încredere. Adaugă mai multe bifând căsuța atunci când vizitezi linkuri externe.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Când este activată, nu vor fi afișate avertismente pentru linkurile externe. Acest lucru este mai puțin sigur.';

  @override
  String get imageFileTooLarge =>
      'Fișierul imagine este prea mare. Alege un fișier mai mic de 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Avatarurile animate necesită Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Banner-ele animate necesită Plutonium';

  @override
  String get animatedAvifNotSupported => 'AVIF animat nu este acceptat';

  @override
  String get animatedAvifNotSupportedBody =>
      'Decuparea și rotirea fișierelor AVIF animate nu este încă acceptată. Dacă vei continua, fișierul va fi încărcat în forma sa originală.';

  @override
  String get uploadAsIs => 'Încarcă ca atare';

  @override
  String get croppingAnimatedNotSupported =>
      'Decuparea imaginilor animate nu este încă acceptată. Se va folosi încărcarea originală.';

  @override
  String get cropAvatar => 'Decupează avatarul';

  @override
  String get cropBanner => 'Decupează bannerul';

  @override
  String get skip => 'Omitere';

  @override
  String get crop => 'Decupează';

  @override
  String get cropTouchHint =>
      'Atinge pentru a mări, trage pentru a repoziționa';

  @override
  String get cropMouseHint =>
      'Trage de colțuri pentru a redimensiona, trage în interior pentru a muta';

  @override
  String get changeYourFluxerTag => 'Schimbă-ți numele de utilizator';

  @override
  String get fluxerTagDescriptionBase =>
      'Numele de utilizator pot conține doar litere (a-z, A-Z), cifre (0-9) și liniuțe de subliniere. Numele de utilizator nu țin cont de majuscule/minuscule.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Numele de utilizator pot conține doar litere (a-z, A-Z), numere (0-9) și underscore (_). Numele de utilizator nu fac distincție între majuscule și minuscule. Poți alege orice etichetă disponibilă de 4 cifre de la #0000 la #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Numele de utilizator pot conține doar litere (a-z, A-Z), numere (0-9) și underscore (_). Numele de utilizator nu fac distincție între majuscule și minuscule. Poți alege orice etichetă disponibilă de 4 cifre de la #0001 la #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Între $min și $max caractere';
  }

  @override
  String get validationAllowedChars =>
      'Doar litere (a-z, A-Z), cifre (0-9) și liniuțe de subliniere (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Nume de utilizator deja folosit';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Numele de utilizator $username#$discriminator este deja ocupat. Continuarea va genera automat un nou discriminator.';
  }

  @override
  String get customTagIsTemporary => 'Etichetă personalizată este temporară';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Eticheta personalizată de 4 cifre este disponibilă doar cât timp abonamentul tău Plutonium este activ. Când abonamentul tău expiră pe $date, eticheta ta va reveni la un număr atribuit aleatoriu, după o perioadă de grație de 3 zile.';
  }

  @override
  String get customTagTemporaryBody =>
      'Eticheta ta personalizată de 4 cifre este disponibilă doar cât timp abonamentul tău Plutonium este activ. Când abonamentul tău expiră, eticheta ta va reveni la un număr atribuit aleatoriu după o perioadă de grație de 3 zile.';

  @override
  String get iUnderstandContinue => 'Am înțeles, continuă';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Dacă salvezi acest nume de utilizator, eticheta ta personalizată de 4 cifre va reveni la un număr aleatoriu când abonamentul tău Plutonium se va încheia. Dacă abonamentul tău nu se reînnoiește, vei avea o perioadă de grație de 3 zile înainte ca eticheta să se schimbe.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Eticheta ta personalizată de 4 cifre (#$discriminator) este activă cât timp abonamentul tău Plutonium este activ. Dacă abonamentul tău se încheie sau nu se reînnoiește după o perioadă de grație de 3 zile, eticheta ta va reveni la un număr aleatoriu.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Personalizează-ți eticheta de 4 cifre sau păstreaz-o când îți schimbi numele de utilizator';

  @override
  String get fluxerTagUpdated => 'Nume de utilizator actualizat';

  @override
  String get fluxerTagUpdateFailed =>
      'Nu s-a putut actualiza numele de utilizator. Te rugăm să încerci din nou.';

  @override
  String get continueAction => 'Continuă';

  @override
  String get profileCustomizationTitle => 'Personalizare profil';

  @override
  String get profileCustomizationDescription =>
      'Editează-ți aspectul profilului și vezi o previzualizare live';

  @override
  String get usernameLabel => 'Nume de utilizator';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Revendică-ți contul pentru a-ți schimba numele de utilizator';

  @override
  String get changeFluxerTag => 'Schimbă numele de utilizator';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Personalizează-ți eticheta cu 4 cifre (#$discriminator) după bunul plac cu Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Schimbă-ți numele de utilizator și eticheta de 4 cifre';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Eticheta ta personalizată (#$discriminator) este legată de abonamentul tău Plutonium și va reveni la o etichetă aleatorie dacă expiră.';
  }

  @override
  String get displayNameLabel => 'Nume afișat';

  @override
  String get pronounsLabel => 'Pronume';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Schimbă avatarul';

  @override
  String get removeAvatar => 'Elimină avatarul';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Max 10 MB. Recomandat: 512×512px';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get changeBanner => 'Schimbă bannerul';

  @override
  String get removeBanner => 'Elimină bannerul';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Maxim 10 MB. Minim: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Culoare accent';

  @override
  String get accentColorDescription =>
      'Personalizează culoarea chenarului și a bannerului din profilul tău';

  @override
  String get aboutMeLabel => 'Despre mine';

  @override
  String get aboutMeHelperText => 'Poți folosi linkuri, emoji și Markdown.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Insigne';

  @override
  String get profileBadgesSettingsDescription =>
      'Alege ce insigne văd ceilalți pe profilul tău.';

  @override
  String get profileBadgesSettingsEmpty => 'Încă nu ai nicio insignă.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Insignele tale nu au putut fi încărcate.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Afișează $badgeLabel pe profilul tău';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Afișează toate insignele';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Încă +$count de insigne, afișează-le pe toate',
      few: 'Încă +$count insigne, afișează-le pe toate',
      one: 'Încă +$count insignă, afișează-le pe toate',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Apare doar când insigna ta Visionary este vizibilă și nu este mascată ca abonament.';

  @override
  String get plutoniumBadgePrivacyTitle =>
      'Confidențialitate insignă Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Controlează cum este afișată insigna ta Plutonium altora';

  @override
  String get hidePlutoniumBadgeLabel => 'Ascunde complet insigna Plutonium';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Ascunde complet insigna ta Plutonium de alți utilizatori';

  @override
  String get hidePlutoniumPurchaseDate => 'Ascunde data achiziției Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Ascunde data achiziției Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Elimină data primei achiziții de Plutonium de pe ecusonul tău';

  @override
  String get maskVisionaryAsSubscription => 'Maschează Visionary ca abonament';

  @override
  String get maskVisionaryDescription =>
      'Afișează-ți abonamentul Visionary ca un abonament obișnuit';

  @override
  String get hideVisionaryIdBadge => 'Ascunde insigna cu ID-ul Visionary';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Ascunde insigna ID Visionary (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Elimină-ți insigna ID vizionar';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass din $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Afișează insigna pe profilul meu';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Ascunde când ai primit $operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'Ascunde câte Operator Pass-uri ai';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Maxim 10 MB. Recomandat: 512×512 px. Avatarele animate (GIF) necesită Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Personalizează-ți profilul cu o imagine statică sau animată pentru banner, ca să iasă în evidență.';

  @override
  String get getPlutonium => 'Obține Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium nu poate fi cumpărat în această versiune a aplicației.';

  @override
  String get profilePreviewLabel => 'Previzualizare';

  @override
  String get profilePreviewMessage => 'Trimite mesaj';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Membru $productName din';
  }

  @override
  String get unclaimedAccountTitle => 'Cont nerevendicat';

  @override
  String get unclaimedAccountDescription =>
      'Contul tău nu a fost încă revendicat. Fără o adresă de e-mail și o parolă, ai putea pierde accesul. Revendică-ți contul acum pentru a-l securiza.';

  @override
  String get claimAccount => 'Revendică contul';

  @override
  String get profileTypeLabel => 'Tip profil';

  @override
  String get profileTypeGlobal => 'Profil global';

  @override
  String get profileTypeGuildDescription =>
      'Îți editezi profilul pentru această comunitate. Va fi vizibil doar în această comunitate și va avea prioritate față de profilul tău global.';

  @override
  String get communityNicknameLabel => 'Pseudonim în comunitate';

  @override
  String get perGuildPremiumUpsellText =>
      'Personalizarea avatarului, bannerului, culorii de accent și a biografiei pentru comunități individuale necesită Plutonium. Porecla și pronumele comunității sunt gratuite pentru toată lumea.';

  @override
  String get avatarModeInherit => 'Folosește profilul global';

  @override
  String get avatarModeCustom => 'Folosește o imagine personalizată';

  @override
  String get avatarModeUnset => 'Nu afișa';

  @override
  String get profileSavedToast => 'Profil actualizat';

  @override
  String get sudoTitle => 'Verifică-ți identitatea';

  @override
  String get sudoDescription =>
      'Această acțiune necesită verificare pentru a continua.';

  @override
  String get sudoAuthenticatorCode => 'Cod de autentificare';

  @override
  String get sudoMethodPassword => 'Parolă';

  @override
  String get sudoMethodTotp => 'Autentificator';

  @override
  String get sudoVerificationFailed =>
      'Verificarea a eșuat. Te rugăm să încerci din nou.';

  @override
  String get sudoWrongPassword => 'Parola este greșită. Încearcă din nou.';

  @override
  String get sudoEmailCodeSend => 'Trimite-mi un cod prin e-mail';

  @override
  String get sudoEmailCodeSent =>
      'Am trimis un cod de 6 cifre la adresa ta de e-mail.';

  @override
  String get sudoEmailCodeLabel => 'Codul din e-mail';

  @override
  String get sudoEmailCodeResend => 'Trimite un cod nou';

  @override
  String get sudoSsoReauthHint =>
      'Autentifică-te din nou pentru a confirma că ești tu.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Autentifică-te din nou';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Autentifică-te cu $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Te-ai autentificat într-un alt cont. Autentifică-te cu contul pe care îl folosești aici.';

  @override
  String get sudoPasskeyUnavailable =>
      'Cheile de acces de pe această instanță nu funcționează în această aplicație. Folosește aplicația de autentificare sau un cod de rezervă, ori confirmă pe web.';

  @override
  String get securityAccountTitle => 'Cont';

  @override
  String get securityAccountDescription =>
      'Gestionează-ți e-mailul, parola și setările contului';

  @override
  String get securitySectionTitle => 'Securitate';

  @override
  String get securitySectionDescription =>
      'Protejează-ți contul cu autentificare în doi pași și chei de acces';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Protejează-ți contul cu autentificare în doi pași';

  @override
  String get securityLoginEmailSectionTitle => 'Setări e-mail';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Gestionează adresa de e-mail pe care o folosești pentru a te conecta la $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Adresă de e-mail';

  @override
  String get securityLoginNoEmailSet => 'Nicio adresă de e-mail setată';

  @override
  String get securityLoginChangeEmail => 'Schimbă adresa de e-mail';

  @override
  String get securityLoginAddEmail => 'Adaugă e-mail';

  @override
  String get securityLoginReveal => 'Arată';

  @override
  String get securityLoginHide => 'Ascunde';

  @override
  String get securityLoginPasswordSectionTitle => 'Parolă';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Schimbă-ți parola pentru a-ți securiza contul';

  @override
  String get securityLoginCurrentPasswordLabel => 'Parola curentă';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Ultima modificare: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'Ultima modificare: Niciodată';

  @override
  String get securityLoginNoPasswordSet => 'Nicio parolă setată';

  @override
  String get securityLoginChangePassword => 'Schimbă parola';

  @override
  String get securityLoginSetPassword => 'Setează parola';

  @override
  String get passwordChangeTitle => 'Schimbă parola';

  @override
  String get passwordChangeIntroDescription =>
      'Vom trimite un cod de verificare la adresa ta de e-mail pentru a-ți confirma identitatea înainte de a schimba parola.';

  @override
  String get passwordChangeStart => 'Începe';

  @override
  String get passwordChangeVerifyTitle => 'Verifică-ți adresa de e-mail';

  @override
  String get passwordChangeVerifyDescription =>
      'Introdu codul de verificare trimis pe adresa ta de e-mail.';

  @override
  String get passwordChangeVerificationCode => 'Cod de verificare';

  @override
  String get passwordChangeVerify => 'Verifică';

  @override
  String get passwordChangeNewPasswordTitle => 'Setează o parolă nouă';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Introdu parola nouă mai jos.';

  @override
  String get passwordChangeNewPassword => 'Parolă nouă';

  @override
  String get passwordChangeConfirmPassword => 'Confirmă parola nouă';

  @override
  String get passwordChangeSubmit => 'Schimbă parola';

  @override
  String get passwordChangeSuccess => 'Parola a fost schimbată';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Parolele nu corespund';

  @override
  String get passwordChangeInvalidCode => 'Cod nevalid sau expirat';

  @override
  String get emailChangeTitle => 'Schimbă adresa de e-mail';

  @override
  String get emailChangeIntroDescription =>
      'Vom trimite coduri de verificare pentru a vă confirma identitatea înainte de a vă schimba adresa de e-mail.';

  @override
  String get emailChangeStart => 'Începe';

  @override
  String get emailChangeVerifyOriginalTitle => 'Verifică emailul curent';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Introdu codul de verificare trimis la adresa ta de email curentă.';

  @override
  String get emailChangeNewEmailTitle => 'Introdu o adresă de e-mail nouă';

  @override
  String get emailChangeNewEmailDescription =>
      'Introdu noua adresă de e-mail pe care dorești să o folosești.';

  @override
  String get emailChangeNewEmailLabel => 'E-mail nou';

  @override
  String get emailChangeNewEmailSubmit => 'Trimite codul de verificare';

  @override
  String get emailChangeVerifyNewTitle => 'Verifică noul e-mail';

  @override
  String get emailChangeVerifyNewDescription =>
      'Introdu codul de verificare trimis la noua adresă de e-mail.';

  @override
  String get emailChangeSuccess => 'E-mail modificat';

  @override
  String get emailChangeInvalidCode => 'Cod nevalid sau expirat';

  @override
  String get resend => 'Retrimite';

  @override
  String resendCountdown(int seconds) {
    return 'Retrimite (${seconds}s)';
  }

  @override
  String get verificationCode => 'Cod de verificare';

  @override
  String get verify => 'Verifică';

  @override
  String get enable => 'Activează';

  @override
  String get disable => 'Dezactivează';

  @override
  String get delete => 'Șterge';

  @override
  String get save => 'Salvează';

  @override
  String get securityTfaSectionTitle => 'Autentificare în doi pași';

  @override
  String get securityTfaSectionDescription =>
      'Adaugă un nivel suplimentar de securitate pentru contul tău';

  @override
  String get securityTfaAuthenticatorApp => 'Aplicație de autentificare';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Autentificarea în doi pași este activată';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Folosește o aplicație de autentificare pentru a genera coduri pentru autentificarea în doi pași';

  @override
  String get securityTfaBackupCodes => 'Coduri de rezervă';

  @override
  String get securityTfaBackupCodesDescription =>
      'Vizualizează și gestionează codurile de rezervă pentru recuperarea contului';

  @override
  String get securityTfaViewCodes => 'Vezi codurile';

  @override
  String get securityPasskeysSectionTitle => 'Chei de acces';

  @override
  String get securityPasskeysSectionDescription =>
      'Folosește cheile de acces pentru conectare fără parolă și autentificare în doi pași';

  @override
  String get securityPasskeysRegistered => 'Chei de acces înregistrate';

  @override
  String get securityPasskeysNone => 'Nu sunt înregistrate chei de acces';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'chei de acces',
      one: 'cheie de acces',
    );
    return '$count $_temp0 înregistrate (max. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Adaugă o cheie de acces';

  @override
  String securityPasskeysAdded(String date) {
    return 'Adăugat: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Ultima utilizare: $date';
  }

  @override
  String get securityPasskeysRename => 'Redenumește';

  @override
  String get securityPasskeysDeleteTitle => 'Șterge cheia de acces';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Ești sigur că vrei să ștergi cheia de acces „$name”?';
  }

  @override
  String get securityPasskeyNameTitle => 'Denumește cheia de acces';

  @override
  String get securityPasskeyNameLabel => 'Numele cheii de acces';

  @override
  String get securityPasskeyNameHint =>
      'de ex.: YubiKey, iPhone, computer de serviciu';

  @override
  String get securityClaimTitle => 'Funcții de securitate';

  @override
  String get securityClaimDescription =>
      'Revendică-ți contul pentru a accesa funcții de securitate precum autentificarea în doi pași și cheile de acces.';

  @override
  String get securityVerifyEmailRequired =>
      'Trebuie să îți verifici adresa de e-mail înainte de a putea configura autentificarea în doi pași sau cheile de acces.';

  @override
  String get totpEnableTitle => 'Configurare aplicație de autentificare';

  @override
  String get totpEnableDescription =>
      'Scanează codul QR cu aplicația ta de autentificare pentru a genera coduri pentru autentificare în doi pași.';

  @override
  String get totpEnableCodeLabel => 'Cod';

  @override
  String get totpEnableCodeHint =>
      'Introdu codul de 6 cifre din aplicația de autentificare';

  @override
  String get totpEnableSuccess =>
      'Autentificarea cu doi factori a fost activată';

  @override
  String get totpDisableTitle => 'Elimină aplicația de autentificare';

  @override
  String get totpDisableDescription =>
      'Introdu codul de 6 cifre din aplicația de autentificare pentru a dezactiva autentificarea în doi pași.';

  @override
  String get totpDisableSuccess =>
      'Autentificarea în doi pași a fost dezactivată';

  @override
  String get backupCodesTitle => 'Coduri de rezervă';

  @override
  String get backupCodesWarning =>
      'Dacă pierzi accesul la aplicația de autentificare și nu ai aceste coduri, vei fi blocat permanent din contul tău. Descarcă-le sau copiază-le acum și păstrează-le într-un loc sigur.';

  @override
  String get backupCodesCopy => 'Copiază';

  @override
  String get backupCodesCopied =>
      'Codurile de rezervă au fost copiate în clipboard';

  @override
  String get backupCodesAcknowledge =>
      'Am descărcat sau copiat codurile de rezervă și le-am stocat într-un loc sigur.';

  @override
  String get backupCodesDone => 'Gata';

  @override
  String get dangerZoneSectionTitle => 'Zonă de risc';

  @override
  String get dangerZoneSectionDescription =>
      'Acțiuni ireversibile și distructive';

  @override
  String get dangerZoneDisableTitle => 'Dezactivează contul';

  @override
  String get dangerZoneDisableDescription =>
      'Dezactivează-ți temporar contul. Îl poți reactiva mai târziu, conectându-te din nou.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Șterge-ți contul și datele personale. Poți șterge și mesajele.';

  @override
  String get dangerZoneDeleteIntro =>
      'Contul, profilul și datele tale personale sunt șterse. Mesajele pe care nu le ștergi rămân unde le-ai trimis, fără numele sau profilul tău.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Șterge și mesajele mele';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Șterge, odată cu contul, toate mesajele pe care le-ai trimis în DM-uri, DM-uri de grup și comunități.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Pentru a păstra o copie a datelor tale, solicită mai întâi un export din $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Șterge peste 14 zile';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Poți anula ștergerea autentificându-te în cele 14 zile.';

  @override
  String get dangerZoneDeleteSchedule => 'Programează ștergerea';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Contul tău este șters după perioada de așteptare a acestei instanțe. Dacă te autentifici înainte, ștergerea se anulează.';

  @override
  String get dangerZoneDeleteNow => 'Șterge acum';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Îți ștergi contul acum?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Contul tău este șters imediat și nu poate fi recuperat.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Abonamentul tău Plutonium este facturat de Apple. Ștergerea contului nu îl anulează, așa că anulează-l mai întâi în App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Abonamentul tău Plutonium este facturat de Google Play. Ștergerea contului nu îl anulează, așa că anulează-l mai întâi în Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Dezactivarea contului te va deconecta din toate sesiunile. Îți poți reactiva contul oricând, reconectându-te.';

  @override
  String get dangerZoneDeleteTitle => 'Șterge contul';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'Nu se poate șterge contul';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Deții aceste comunități. Șterge-le pe fiecare sau cedează-le altui membru înainte să îți ștergi contul.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Atinge o comunitate pentru a-i deschide setările. „Șterge comunitatea” se află în partea de jos. Pentru a o ceda, deschide „Membri”, atinge un membru, atinge cele trei puncte de pe profilul lui și alege „Transferă proprietatea”.';

  @override
  String get claimAccountTitle => 'Revendică-ți contul';

  @override
  String get claimAccountDescription =>
      'Revendică-ți contul adăugând o adresă de e-mail și o parolă. Îți vom trimite un cod de verificare pentru a-ți confirma e-mailul înainte de finalizare.';

  @override
  String get claimAccountEmailLabel => 'E-mail';

  @override
  String get claimAccountPasswordLabel => 'Parolă';

  @override
  String get claimAccountSendCode => 'Trimite codul';

  @override
  String get claimAccountVerifyDescription =>
      'Introdu codul pe care l-am trimis pe e-mail pentru a-l verifica. Parola ta va fi setată după confirmarea codului.';

  @override
  String get claimAccountSuccess => 'Cont revendicat cu succes';

  @override
  String get genericError => 'A apărut o eroare';

  @override
  String get networkErrorMessage =>
      'A apărut o eroare. Te rugăm să încerci din nou.';

  @override
  String get invalidCode => 'Cod invalid';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'acum $count ani',
      one: 'acum $count an',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'acum $count luni',
      one: 'acum $count lună',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'acum $count zile',
      one: 'acum $count zi',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'acum $count ore',
      one: 'acum $count oră',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'acum $count minute',
      one: 'acum $count minut',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'acum $count săptămâni',
      one: 'acum $count săptămână',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'peste $count minute',
      one: 'peste $count minut',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'peste $count ore',
      one: 'peste o oră',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'peste $count zile',
      one: 'peste o zi',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'peste $count săptămâni',
      one: 'peste o săptămână',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'peste $count luni',
      one: 'peste o lună',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'peste $count ani',
      one: 'peste $count an',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'chiar acum';

  @override
  String get authorizedAppsTitle => 'Aplicații autorizate';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Aceste aplicații au primit acces la contul tău $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Nicio aplicație autorizată';

  @override
  String get authorizedAppsEmptyDescription =>
      'Nu ai autorizat nicio aplicație să-ți acceseze contul.';

  @override
  String get authorizedAppsLoadError =>
      'Nu s-au putut încărca aplicațiile autorizate';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Autorizat pe $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Permisiuni acordate';

  @override
  String get authorizedAppsRevoke => 'Revocă';

  @override
  String get authorizedAppsRevokeTitle => 'Revocare acces aplicație';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Ești sigur că vrei să revoce accesul pentru $appName? Această aplicație nu va mai avea acces la contul tău.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Accesează-ți informațiile de bază ale profilului (nume de utilizator, avatar etc.)';

  @override
  String get authorizedAppsScopeEmail => 'Vezi-ți adresa de e-mail';

  @override
  String get authorizedAppsScopeGuilds =>
      'Vezi comunitățile din care faci parte';

  @override
  String get authorizedAppsScopeConnections => 'Vezi conturile conectate';

  @override
  String get authorizedAppsScopeBot =>
      'Adaugă un bot într-o comunitate cu permisiunile solicitate';

  @override
  String get authorizedAppsScopeAdmin =>
      'Accesează punctele finale administrative';

  @override
  String get applicationsTitle => 'Aplicații';

  @override
  String get applicationsCreate => 'Creează aplicație';

  @override
  String get applicationsCreateSubmit => 'Creează';

  @override
  String get applicationsCreateClaimTooltip =>
      'Revendică-ți contul pentru a crea aplicații.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Citește documentația ($domain)';
  }

  @override
  String get applicationsLoadError => 'Nu se pot încărca aplicațiile';

  @override
  String get applicationsLoadErrorDescription =>
      'Verifică-ți conexiunea și încearcă din nou.';

  @override
  String get applicationsEmptyTitle => 'Încă nicio aplicație';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Creează prima ta aplicație pentru a începe cu $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Creat la $date';
  }

  @override
  String get applicationsName => 'Numele aplicației';

  @override
  String get applicationsNameHint => 'Aplicația mea';

  @override
  String get applicationsNameRequired => 'Numele aplicației este obligatoriu';

  @override
  String get applicationsBackToList => 'Înapoi la listă';

  @override
  String get applicationsDetailLoadError =>
      'Nu s-a putut încărca această aplicație';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Încearcă din nou sau revino la lista de aplicații.';

  @override
  String get applicationsId => 'ID aplicație';

  @override
  String get applicationsCopyId => 'Copiază ID-ul';

  @override
  String get applicationsSecretsTitle => 'Secrete și tokenuri';

  @override
  String get applicationsSecretsDescription =>
      'Păstrează-le în siguranță. Regenerarea va întrerupe integrările existente.';

  @override
  String get applicationsClientSecret => 'Secret client';

  @override
  String get applicationsBotToken => 'Token bot';

  @override
  String get applicationsRegenerate => 'Regenerează';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Regenerezi secretul clientului?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Regenerezi tokenul botului?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Regenerarea va invalida secretul curent. Actualizează orice cod care folosește valoarea veche.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Regenerarea va invalida tokenul curent. Actualizează orice cod care folosește valoarea veche.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Secretul clientului a fost regenerat. Actualizează orice cod care folosește vechiul secret.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Tokenul botului a fost regenerat. Actualizează orice cod care folosește vechiul token.';

  @override
  String get applicationsRegenerateFailed => 'Nu s-a putut regenera secretul';

  @override
  String get applicationsInfoTitle => 'Informații despre aplicație';

  @override
  String get applicationsInfoDescription =>
      'Setări de bază și URI-uri de redirecționare permise.';

  @override
  String get applicationsPublicBot => 'Bot public';

  @override
  String get applicationsPublicBotDescription =>
      'Permite oricui să invite acest bot în comunitățile sale.';

  @override
  String get applicationsRequireCodeGrant =>
      'Necesită acordarea codului OAuth2';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Necesită un URI de redirecționare și un cod de autorizare la invitarea acestui bot.';

  @override
  String get applicationsRedirectUris => 'URI-uri de redirecționare';

  @override
  String get applicationsAddRedirect => 'Adaugă redirecționare';

  @override
  String get applicationsDeleteRedirect => 'Șterge URI-ul de redirecționare';

  @override
  String get applicationsBotProfileTitle => 'Profil bot';

  @override
  String get applicationsBotProfileDescription =>
      'Avatar, tag și detalii complexe de profil pentru botul tău.';

  @override
  String get applicationsBotAvatar => 'Avatar bot';

  @override
  String get applicationsUsernameRequired =>
      'Numele de utilizator este obligatoriu';

  @override
  String get applicationsUsernameTooLong =>
      'Numele de utilizator trebuie să aibă maximum 32 de caractere';

  @override
  String get applicationsUsernameInvalid =>
      'Numele de utilizator poate conține doar litere, cifre și liniuțe de subliniere';

  @override
  String get applicationsBotUsername => 'Nume de utilizator bot';

  @override
  String get applicationsDiscriminator => 'Discriminator';

  @override
  String get applicationsBotBio => 'Biografie bot';

  @override
  String get applicationsBotBioHint =>
      'Un bot util care face lucruri uimitoare!';

  @override
  String get applicationsNoBotBanner => 'Fără banner de bot';

  @override
  String get applicationsFriendlyBot => 'Bot prietenos';

  @override
  String get applicationsFriendlyBotDescription =>
      'Permite utilizatorilor să trimită cereri de prietenie acestui bot, pentru aprobare manuală.';

  @override
  String get applicationsManualFriendApproval =>
      'Necesită aprobare manuală a cererii de prietenie';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Cererile de prietenie către acest bot necesită aprobare manuală.';

  @override
  String get applicationsOauthBuilderTitle => 'Constructor de URL-uri OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Creează un URL de autorizare cu scopuri și permisiuni.';

  @override
  String get applicationsScopes => 'Domenii';

  @override
  String get applicationsRedirectUri => 'URI de redirecționare';

  @override
  String get applicationsSelectRedirectUri =>
      'Selectează un URI de redirecționare';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'URI-ul de redirecționare este obligatoriu, deoarece acest bot necesită acordarea codului OAuth2.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'URI-ul de redirecționare este necesar atunci când nu se utilizează doar domeniul bot.';

  @override
  String get applicationsBotPermissions => 'Permisiuni bot';

  @override
  String get applicationsAuthorizeUrl => 'URL de autorizare';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Selectează domeniile (și URI-ul de redirecționare, dacă este necesar)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Copiază URL-ul de autorizare';

  @override
  String get applicationsCopiedUrl => 'URL copiat în clipboard';

  @override
  String get applicationsDangerTitle => 'Zonă de risc';

  @override
  String get applicationsDangerSubtitle =>
      'Această acțiune nu poate fi anulată. Eliminarea aplicației șterge și botul acesteia.';

  @override
  String get applicationsDangerHelper =>
      'Odată ștearsă, aplicația și credențialele ei sunt eliminate definitiv.';

  @override
  String get applicationsDelete => 'Șterge aplicația';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Sigur vrei să ștergi $name? Această acțiune nu poate fi anulată. Toate datele asociate, inclusiv utilizatorul bot, vor fi șterse definitiv.';
  }

  @override
  String get applicationsDeleteFailed => 'Nu s-a putut șterge aplicația';

  @override
  String get applicationsUpdated => 'Aplicație actualizată cu succes';

  @override
  String get applicationsNoChanges => 'Nicio modificare de salvat';

  @override
  String get applicationsSearchBots => 'Aplicații și boți';

  @override
  String get applicationsSearchBotsDescription =>
      'Creează și gestionează aplicații și boți pentru contul tău';

  @override
  String get applicationsSearchInfoDescription =>
      'Editează elementele de bază ale aplicației și URI-urile de redirecționare';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Editează avatarul, tagul, biografia, bannerul și comportamentul cererilor de prietenie ale botului';

  @override
  String get applicationsSearchOauthDescription =>
      'Construiește un URL de autorizare cu domenii, redirecționări și permisiuni bot';

  @override
  String get applicationsSearchSecretsDescription =>
      'Vezi și regenerează secretele clientului și tokenurile botului';

  @override
  String get applicationsSearchBotsKeyword => 'Boți';

  @override
  String get applicationsSearchDocumentation => 'Documentație';

  @override
  String get blockedUsersTitle => 'Utilizatori blocați';

  @override
  String get blockedUsersDescription =>
      'Utilizatorii blocați nu-ți pot trimite cereri de prietenie sau mesaje directe.';

  @override
  String get blockedUsersEmptyTitle => 'Niciun utilizator blocat';

  @override
  String get blockedUsersEmptyDescription => 'Nu ai blocat încă pe nimeni.';

  @override
  String get blockedUsersLoadError =>
      'Nu s-au putut încărca utilizatorii blocați';

  @override
  String get blockedUsersUnblock => 'Deblochează';

  @override
  String get blockedUsersUnblockTitle => 'Deblochează utilizatorul';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Ești sigur că vrei să deblochezi $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Copiază numele de utilizator';

  @override
  String get blockedUsersCopyId => 'Copiază ID-ul utilizatorului';

  @override
  String get userProfileLoadError => 'Nu am putut încărca profilul';

  @override
  String get userProfileLoading => 'Se încarcă profilul';

  @override
  String get userProfileRetry => 'Reîncercați';

  @override
  String get userProfileMessage => 'Trimite mesaj';

  @override
  String get userProfileVoiceCall => 'Apel vocal';

  @override
  String get userProfileVideoCall => 'Apel video';

  @override
  String get userProfileEditProfile => 'Editează profilul';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Echipa $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Echipa Comunității $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Partener $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Vânător de buguri $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Abonat la $premiumProductFullName din $date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return 'Vizionar $productName';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return '$productName Vizionar din $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID vizionar #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Prieteni comuni ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Comunități comune ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Prieteni comuni';

  @override
  String get userProfileMutualCommunitiesTitle => 'Comunități comune';

  @override
  String get userProfileNoMutualFriends => 'Nu s-au găsit prieteni comuni.';

  @override
  String get userProfileNoMutualCommunities =>
      'Nu s-au găsit comunități comune.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Poreclă: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Deschide DM-ul';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'L-ai blocat pe $username. Nu vei putea trimite mesaje decât dacă îl deblochezi.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Deblochează';

  @override
  String get userProfileOpenDm => 'Deschide DM-ul';

  @override
  String get userProfileNoteTitle => 'Notă';

  @override
  String get userProfileNoteVisibility => '(vizibil doar pentru tine)';

  @override
  String get userProfileNoteSave => 'Salvează';

  @override
  String get userProfileNoteDelete => 'Șterge';

  @override
  String get userProfileMemberSince => 'Membru din';

  @override
  String get userProfileAboutMe => 'Despre mine';

  @override
  String get userProfileRoles => 'Roluri';

  @override
  String get memberRoleAdd => 'Adaugă rol';

  @override
  String memberRoleRemove(String roleName) {
    return 'Elimină rolul $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Acest utilizator nu are roluri în această comunitate.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Încă nu există roluri. Adaugă roluri în $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Niciun rol disponibil';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'În acest moment, nu există roluri de atribuit în această comunitate, dar poți crea un rol nou în $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Setări comunitate';

  @override
  String get guildSettingsRolesTab => 'Roluri';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Ora locală';

  @override
  String get profileLocalTimeSettingsTitle => 'Ora locală a profilului';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Stabilește-ți fusul orar o singură dată, astfel încât $productName să poată menține actualizat decalajul UTC atunci când ora de vară se schimbă. Alți utilizatori pot vedea doar decalajul tău UTC, nu și identificatorul exact al fusului orar.';
  }

  @override
  String get profileLocalTimeEditButton => 'Editează ora locală a profilului';

  @override
  String get profileLocalTimeTimezoneLabel => 'Fus orar';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Alege fusul orar pe care $productName îl folosește pentru a calcula decalajul tău UTC pentru ora locală din profil.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Caută fusuri orare';

  @override
  String get profileLocalTimeNotSet => 'Nesetat';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Când alegi să partajezi ora locală din profil, ceilalți utilizatori vor vedea doar decalajul tău UTC actual. Nu vor vedea identificatorul exact al fusului orar, cum ar fi $timezoneIdentifierExample. $productName stochează acest identificator doar pentru ca decalajul să se poată actualiza automat atunci când se schimbă ora de vară.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Toată lumea';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Permite oricui îți poate vedea profilul complet să-ți vadă ora locală';

  @override
  String get profileLocalTimePrivacyFriends => 'Prieteni';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Permite-le prietenilor să vadă ora ta locală';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Membrii comunității';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Permite membrilor din comunitățile în care te afli să vadă ora ta locală';

  @override
  String get userProfileSameTimeAsYou => 'Același fus orar ca al tău';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'cu $duration înaintea ta';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'cu $duration în urma ta';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      one: '$hours oră',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minute',
      one: '$minutes minut',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      one: '$hours oră',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minute',
      one: '$minutes minut',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Copiază numele de utilizator';

  @override
  String get userProfileCopyUserId => 'Copiază ID-ul utilizatorului';

  @override
  String get userProfileViewMainProfile => 'Vizualizați profilul principal';

  @override
  String get userProfileViewCommunityProfile => 'Vezi profilul comunității';

  @override
  String get userProfileBlockUser => 'Blochează utilizatorul';

  @override
  String get userProfileUnblockUser => 'Deblochează utilizatorul';

  @override
  String get userProfileRemoveFriend => 'Elimină prietenul';

  @override
  String get userProfileBlockConfirmTitle => 'Blochează utilizatorul';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Ești sigur că vrei să blochezi $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Deblochează utilizatorul';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Ești sigur că vrei să deblochezi $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Elimină prietenul';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Ești sigur că vrei să-l/s-o elimini pe $username din lista de prieteni?';
  }

  @override
  String get userProfileFailedSaveNote => 'Nu am reușit să salvez nota';

  @override
  String get userProfileChangeNickname => 'Schimbă pseudonimul';

  @override
  String get userProfileKick => 'Elimină';

  @override
  String get userProfileBan => 'Banează';

  @override
  String get userProfileTimeout => 'Aplică timeout';

  @override
  String get userProfileRemoveTimeout => 'Elimină timeoutul';

  @override
  String get userProfileTransferOwnership => 'Transferă proprietatea';

  @override
  String get userProfileReportMessage => 'Raportează mesajul';

  @override
  String get userProfileReportUserProfile => 'Raportează profilul';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Elimină-l pe $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Ești sigur că vrei să-l dai afară pe $username? Se poate alătura din nou cu o invitație nouă.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Elimini temporizarea?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Eliminarea temporizării îi va permite lui $username să trimită din nou mesaje, să reacționeze și să se alăture canalelor vocale.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Transferi proprietatea?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Transferiți proprietatea acestei comunități către $username? Acest lucru este ireversibil și veți pierde toate privilegiile de proprietar.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Interzice $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Durată interdicție';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Durată personalizată (secunde)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Orice valoare de la $min la $max secunde';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Șterge istoricul mesajelor';

  @override
  String get userProfileBanDeleteNone => 'Nu șterge nimic';

  @override
  String get userProfileBanDelete24h => 'Ultimele 24 de ore';

  @override
  String get userProfileBanDelete7d => 'Ultimele 7 zile';

  @override
  String get userProfileBanReasonLabel => 'Motiv (opțional)';

  @override
  String get userProfileBanReasonHint => 'Introdu un motiv pentru interdicție';

  @override
  String get userProfileBanSubmit => 'Banează membrul';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Excludere temporară $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Durata timeoutului';

  @override
  String get userProfileTimeoutSubmit => 'Elimină membru din comunitate';

  @override
  String get userProfileNicknameLabel => 'Pseudonim';

  @override
  String get userProfileNicknameHint => 'Introdu un pseudonim';

  @override
  String get userProfileNicknameSave => 'Salvează';

  @override
  String userProfileKickSuccess(String username) {
    return 'L-ai eliminat pe $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'L-ai banat pe $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'L-ai eliminat temporar pe $username';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Ați eliminat temporizarea pentru $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Pseudonim actualizat';

  @override
  String get userProfileTransferSuccess => 'Proprietate transferată';

  @override
  String get durationPermanent => 'Permanent';

  @override
  String get duration60Seconds => '60 de secunde';

  @override
  String get duration5Minutes => '5 minute';

  @override
  String get duration10Minutes => '10 minute';

  @override
  String get duration1Hour => '1 oră';

  @override
  String get duration12Hours => '12 ore';

  @override
  String get duration1Day => '1 zi';

  @override
  String get duration3Days => '3 zile';

  @override
  String get duration5Days => '5 zile';

  @override
  String get duration1Week => '1 săptămână';

  @override
  String get duration2Weeks => '2 săptămâni';

  @override
  String get duration1Month => '1 lună';

  @override
  String get durationCustom => 'Personalizat…';

  @override
  String typingIndicatorOne(String name) {
    return '$name scrie...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 și $name2 scriu...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 și $name3 scriu...';
  }

  @override
  String get typingIndicatorMultiple => 'Mai multe persoane scriu...';

  @override
  String get typingIndicatorHandful =>
      'Câțiva luptători de tastatură se adună...';

  @override
  String get typingIndicatorSymphony => 'Se tastează...';

  @override
  String get typingIndicatorFiesta => 'E o nebunie de tastat aici';

  @override
  String get typingIndicatorApocalypse => 'Uau, e o apocalipsă a tastatului';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Ne bucurăm că ești aici, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Bun venit, $username! Fă-te comod.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Salut, $username! Ne bucurăm să te avem alături.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Salut, $username! Intră în conversație oricând ești gata.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Salut, $username, mă bucur să te văd aici!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Salut, $username! Sperăm să te simți bine aici.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Salut, $username, bine ai venit!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Ne bucurăm că ai ajuns, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Bine ai venit, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Bun venit, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Bun venit, $username! Ne bucurăm că ești alături de noi.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Bun venit, $username! Sperăm să te simți bine aici.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Bun venit, $username! Următoarea ta conversație începe aici.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Bun venit, $username. Ne bucurăm să te avem alături.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Ne bucurăm să te vedem, $username! Bine ai venit.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Ești aici, $username! Ne bucurăm că ești alături de noi.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Ai ajuns, $username! Să începem.';
  }

  @override
  String get relativeTimeShortNow => 'acum';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '$count min',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}h',
      one: '${count}h',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}z',
      one: '$count zi',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count luni',
      one: '$count lună',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ani',
      one: '$count an',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Dispozitivele mele';

  @override
  String get linkedDevicesDescription =>
      'Vezi toate dispozitivele conectate la contul tău. Revocare sesiunile pe care nu le recunoști.';

  @override
  String get linkedDevicesCurrentDevice => 'Dispozitiv curent';

  @override
  String get linkedDevicesOtherDevices => 'Alte dispozitive';

  @override
  String get linkedDevicesEnterSelection => 'Intră în modul de selecție';

  @override
  String get linkedDevicesExitSelection => 'Ieși din modul de selecție';

  @override
  String get linkedDevicesSelectAll => 'Selectează tot';

  @override
  String get linkedDevicesClearSelection => 'Anulează selecția';

  @override
  String get linkedDevicesRevokeTooltip => 'Revocă dispozitivul';

  @override
  String get linkedDevicesSignOutAll =>
      'Deconectează-te de pe toate celelalte dispozitive';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deconectează $count dispozitive',
      one: 'Deconectează $count dispozitiv',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deconectează $count dispozitive',
      one: 'Deconectează $count dispozitiv',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Deconectează-te de pe toate celelalte dispozitive';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Aceasta va deconecta dispozitivele selectate din contul tău. Va trebui să te conectezi din nou pe acele dispozitive.',
      one:
          'Aceasta va deconecta dispozitivul selectat din contul tău. Va trebui să te conectezi din nou pe acel dispozitiv.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Aceasta va deconecta dispozitivele selectate din contul tău. Va trebui să te autentifici din nou pe acele dispozitive.';

  @override
  String get linkedDevicesSignOutConfirm => 'Continuă';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Va trebui să vă autentificați din nou pe toate dispozitivele pe care ați fost deconectat';

  @override
  String get linkedDevicesLoadErrorTitle => 'Eroare de rețea';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Întâmpinăm probleme la conectarea la continuumul spațiu-timp. Verifică-ți conexiunea și încearcă din nou.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dispozitive revocate',
      one: 'Dispozitiv revocat',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Nu am putut să te deconectezi. Încearcă din nou.';

  @override
  String get linkedDevicesUnknownOs => 'Sistem de operare necunoscut';

  @override
  String get linkedDevicesUnknownPlatform => 'Platform necunoscută';

  @override
  String get linkedDevicesViewDetails => 'Vezi detalii';

  @override
  String get linkedDevicesDetailsTitle => 'Detalii dispozitiv';

  @override
  String get linkedDevicesDetailsDevice => 'Dispozitiv';

  @override
  String get linkedDevicesDetailsClient => 'Client';

  @override
  String get linkedDevicesDetailsLocation => 'Locație';

  @override
  String get linkedDevicesDetailsIp => 'Adresa IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'Ultima utilizare';

  @override
  String get linkedDevicesCurrentSession => 'Sesiunea curentă';

  @override
  String get linkedDevicesUnknown => 'Necunoscut';

  @override
  String slowmodeLabel(String duration) {
    return '$duration mod lent';
  }

  @override
  String get slowmodeTooltipActive =>
      'Ești în modul lent. Te rugăm să aștepți înainte de a trimite alt mesaj.';

  @override
  String get slowmodeTooltipImmune => 'Modul lent este activat, dar ești imun.';

  @override
  String get slowmodeStatusEnabled => 'Modul lent este activat';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Modul lent este activ ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Modul lent este setat la $durationLabel, dar ești exceptat.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Modul lent este setat la $durationLabel. Așteaptă înainte de a trimite un alt mesaj.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Modul lent este setat la $durationLabel pentru acest canal.';
  }

  @override
  String get channelNoSendPermissionHint =>
      'Nu poți trimite mesaje pe acest canal.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Anunțuri de sistem de la personalul $productName. Nu poți răspunde aici.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Mesageria este întreruptă temporar în această comunitate.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Ești în timeout. Mesajele, reacțiile și vocea sunt suspendate până la expirarea timeoutului.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Trebuie să-ți revendici contul pentru a trimite mesaje în această comunitate.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Trebuie să-ți verifici adresa de e-mail pentru a trimite mesaje în această comunitate.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Contul tău este prea nou pentru a trimite mesaje în această comunitate.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Nu ești membru al acestei comunități de suficient timp pentru a trimite mesaje.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Verifică adresa de e-mail';

  @override
  String get accountLimitedNotice =>
      'Trimiterea de mesaje este în pauză pentru contul tău. Uită-te în e-mail: te așteaptă un pas rapid ca să poți continua.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'SMS-ul meu nu a ajuns';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Scrie la $supportEmail și cineva din echipă îți va verifica contul. Poți și să răspunzi la e-mailul pe care ți l-am trimis.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Țara în care te afli';

  @override
  String get messagingPausedHelpCopyDetails => 'Copiază detaliile';

  @override
  String get messagingPausedHelpEmailSupport => 'Scrie echipei de suport';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID cont: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Nume de utilizator: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Cont creat: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Țară: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Fișierele sunt prea mari pentru a fi trimise împreună';

  @override
  String get chatAttachmentDropToUpload =>
      'Eliberează fișierele pentru a le încărca';

  @override
  String get chatAttachmentDropToSend =>
      'Eliberează fișierele pentru a le trimite acum';

  @override
  String get voiceMessageTitle => 'Mesaj vocal';

  @override
  String get voiceMessageHoldHint =>
      'Ține apăsat pentru a înregistra. Trage spre coș pentru a șterge, glisează în sus pentru a bloca sau eliberează pentru a trimite.';

  @override
  String get voiceMessageDiscard => 'Renunță la mesajul vocal';

  @override
  String get voiceMessageSend => 'Trimite mesaj vocal';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Nu se poate începe înregistrarea. Permite accesul la microfon.';

  @override
  String get voiceMessageMicInUse =>
      'Părăsește apelul vocal pentru a înregistra un mesaj vocal.';

  @override
  String get voiceMessageRecordingFailed =>
      'Înregistrarea a eșuat. Încearcă din nou.';

  @override
  String get voiceMessageSendFailed =>
      'Nu s-a putut trimite mesajul vocal. Încearcă din nou.';

  @override
  String get voiceMessagePlay => 'Redă';

  @override
  String get voiceMessagePause => 'Pauză';

  @override
  String get voiceMessageSeekForward => 'Derulează înainte';

  @override
  String get voiceMessageSeekBackward => 'Derulează înapoi';

  @override
  String get chatAttachmentEditTitle => 'Editează atașamentul';

  @override
  String get chatAttachmentFilenameLabel => 'Nume fișier';

  @override
  String get chatAttachmentDescriptionLabel => 'Descriere';

  @override
  String get chatAttachmentDescriptionHint => 'Text alternativ opțional';

  @override
  String get chatAttachmentSpoilerLabel => 'Marchează ca spoiler';

  @override
  String get chatAttachmentRemove => 'Elimină atașamentul';

  @override
  String get chatAttachmentDownload => 'Descarcă';

  @override
  String get chatAttachmentDownloadedToast => 'Salvat în fotografii';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Nu s-a putut descărca atașamentul';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName are nevoie de acces la biblioteca foto pentru a salva acest atașament.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Atașament expirat';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Extinde ($count rânduri)',
      one: 'Extinde ($count rând)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restrânge ($count rânduri)',
      one: 'Restrânge ($count rând)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Extinde ($count rânduri)',
      one: 'Extinde ($count rând)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restrânge ($count rânduri)',
      one: 'Restrânge ($count rând)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count linii rămase)',
      one: '... ($count linie rămasă)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count rânduri rămase)',
      one: '... ($count rând rămas)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Vezi fișierul complet';

  @override
  String get chatTextualPreviewChangeLanguage => 'Schimbă limba';

  @override
  String get chatTextualPreviewSearchLanguage => 'Caută limbă…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Evidențierea sintaxei';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Nu s-au găsit rezultate';

  @override
  String get chatTextualPreviewMoreOptions => 'Mai multe opțiuni';

  @override
  String get chatTextualPreviewWrapText => 'Încadrează textul';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Fișierul este prea mare pentru previzualizare (limită $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError =>
      'Nu se poate încărca previzualizarea.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Text simplu';

  @override
  String get chatTextualPreviewCopy => 'Copiază';

  @override
  String get chatAttachmentSourceGallery => 'Galerie';

  @override
  String get chatAttachmentSourceCamera => 'Cameră';

  @override
  String get chatAttachmentSourceBrowse => 'Răsfoiește fișiere';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Dezvăluie spoilerul';

  @override
  String get matureMediaRevealButton => 'Arată';

  @override
  String get matureMediaRevealLabel => 'Dezvăluie conținutul media sensibil';

  @override
  String get matureMediaAppLockedLabel =>
      'Conținutul media sensibil este ascuns pe iPhone și iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Conținutul media sensibil este ascuns pentru contul tău.';

  @override
  String get matureContentTitle => 'Conținut matur';

  @override
  String get matureCommunityTitle => 'Comunitate pentru adulți';

  @override
  String get matureCategoryTitle => 'Categorie pentru adulți';

  @override
  String get matureChannelTitle => 'Canal pentru adulți';

  @override
  String get communityContentWarningTitle => 'Avertisment conținut comunitate';

  @override
  String get categoryContentWarningTitle => 'Avertisment conținut categorie';

  @override
  String get channelContentWarningTitle => 'Avertisment conținut canal';

  @override
  String get defaultContentWarningBody => 'Acest conținut este sensibil.';

  @override
  String get matureCommunityBody =>
      'Această comunitate este marcată pentru conținut matur și poate conține materiale care ar putea fi nepotrivite pentru unii utilizatori.';

  @override
  String get matureCategoryBody =>
      'Această categorie este marcată pentru conținut matur și poate conține materiale care ar putea fi nepotrivite pentru unii utilizatori.';

  @override
  String get matureChannelBody =>
      'Acest canal este marcat pentru conținut matur și poate conține materiale care ar putea fi nepotrivite pentru unii utilizatori.';

  @override
  String get matureVoiceChannelBody =>
      'Acest canal vocal este marcat ca având conținut matur și poate conține materiale nepotrivite pentru unii utilizatori.';

  @override
  String get matureLinkChannelBody =>
      'Acest canal de linkuri este marcat ca având conținut matur și poate deschide materiale care ar putea fi nepotrivite pentru unii utilizatori.';

  @override
  String get matureCommunityUnavailableBody =>
      'Această comunitate pentru adulți nu este disponibilă pentru contul tău.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Această categorie pentru adulți nu este disponibilă pentru contul tău.';

  @override
  String get matureChannelUnavailableBody =>
      'Acest canal pentru adulți nu este disponibil pentru contul tău.';

  @override
  String get matureContentAppLockedBody =>
      'Conținutul 18+ este dezactivat pe iPhone și iPad. Pentru a vedea aici comunitățile și canalele marcate 18+, deschide Fluxer pe web sau pe desktop, mergi la „Confidențialitate” în setări și activează „Permite conținut 18+ pe iPhone și iPad”.';

  @override
  String get matureContentRegionLockedBody =>
      'Din cauza legilor privind conținutul matur din zona ta, conținutul matur nu este disponibil de aici.';

  @override
  String get matureMessageHiddenPreview => 'Mesaj într-un canal 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer nu este disponibil pentru acest cont';

  @override
  String get ageRangeUnderMinimumBody =>
      'Intervalul de vârstă partajat de Apple Account este sub 13 ani. Fluxer este doar pentru persoane de 13 ani sau mai mult.';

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
  String get matureContentProceedButton => 'Continuă';

  @override
  String get matureContentUnderstandButton => 'Am înțeles';

  @override
  String get matureContentOpenLinkButton => 'Deschide linkul';

  @override
  String get sensitiveContentFriendDmLabel => 'Mesaje directe de la prieteni';

  @override
  String get sensitiveContentNonFriendDmLabel => 'Mesaje directe de la alții';

  @override
  String get sensitiveContentGuildLabel => 'Mesaje în canalele comunității';

  @override
  String get sensitiveContentFilterShow => 'Afișare';

  @override
  String get sensitiveContentFilterBlur => 'Estompare';

  @override
  String get sensitiveContentFilterBlock => 'Blochează';

  @override
  String get sensitiveContentResetButton => 'Resetare';

  @override
  String get sensitiveContentSaveButton => 'Salvează';

  @override
  String get sensitiveContentAppLockedHint =>
      'Pentru a alege „Afișare” aici, deschide Fluxer pe web sau pe desktop, mergi la „Confidențialitate” în setări și activează „Permite conținut 18+ pe iPhone și iPad”.';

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
      other: '$count fișiere',
      one: '$count fișier',
    );
    return 'Se încarcă $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Expiră la $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Expiră între $start și $end';
  }

  @override
  String get connectionsTitle => 'Conexiuni';

  @override
  String connectionsDescription(String productName) {
    return 'Conectează conturi și domenii externe la profilul tău $productName. Conexiunile verificate vor fi afișate pe profilul tău pentru ca alții să le vadă.';
  }

  @override
  String get connectionsEmptyTitle => 'Încă nicio conexiune';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Conectează-ți contul Bluesky sau verifică proprietatea domeniului pentru a le afișa pe profilul tău.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Verifică proprietatea domeniului pentru a-l afișa pe profilul tău.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domeniu';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Adaugă conexiune Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Adaugă conexiune domeniu';

  @override
  String get connectionEdit => 'Editează';

  @override
  String get connectionRemove => 'Elimină';

  @override
  String get connectionVerifiedLabel => 'Această conexiune a fost verificată.';

  @override
  String get connectionUnverifiedLabel =>
      'Această conexiune nu a fost verificată.';

  @override
  String get connectionAddTitle => 'Adaugă o conexiune';

  @override
  String get connectionTypeLabel => 'Tip de conexiune';

  @override
  String get connectionHandleLabel => 'Nume de utilizator';

  @override
  String get connectionDomainLabel => 'Domeniu';

  @override
  String get connectionHandlePlaceholder => 'utilizator.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'exemplu.ro';

  @override
  String get connectionAlreadyExists => 'Ai deja această conexiune.';

  @override
  String get connectionConnectBluesky => 'Conectează-te cu Bluesky';

  @override
  String get connectionContinue => 'Continuă';

  @override
  String get connectionVerifyTitle => 'Verifică conexiunea';

  @override
  String get connectionVerifyInstructions =>
      'Folosește înregistrarea de mai jos pentru a dovedi proprietatea asupra domeniului.';

  @override
  String get connectionDnsRecordTitle => 'Înregistrare DNS TXT';

  @override
  String get connectionDnsHostLabel => 'Gazdă';

  @override
  String get connectionDnsValueLabel => 'Valoare';

  @override
  String get connectionCopyHost => 'Copiază gazda';

  @override
  String get connectionCopyValue => 'Copiază valoarea';

  @override
  String get connectionCopied => 'Copiat!';

  @override
  String get connectionTokenFileTitle => 'Publică fișierul token';

  @override
  String get connectionTokenFileDescription =>
      'Descarcă **fluxer-verification** și plasează-l în folderul **.well-known** pentru a valida domeniul.';

  @override
  String get connectionTokenFileDownload => 'Descarcă fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Fișierul conține tokenul de verificare pe care îl vom prelua de la **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Salvează fluxer-verificare';

  @override
  String get connectionVerifyButton => 'Verifică';

  @override
  String get connectionBack => 'Înapoi';

  @override
  String get connectionEditTitle => 'Editează conexiunea';

  @override
  String get connectionEditDescription =>
      'Alege cine poate vedea această conexiune pe profilul tău.';

  @override
  String get connectionVisibilityEveryone => 'Toată lumea';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Permite oricui să vadă această conexiune pe profilul tău';

  @override
  String get connectionVisibilityFriends => 'Prieteni';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Permite-le prietenilor să vadă această conexiune';

  @override
  String get connectionVisibilityCommunityMembers => 'Membrii comunității';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Permite membrilor din comunitățile în care te afli să vadă această conexiune';

  @override
  String get connectionRemoveTitle => 'Elimină conexiunea';

  @override
  String get connectionRemoveDescription =>
      'Ești sigur că vrei să elimini această conexiune? Această acțiune nu poate fi anulată.';

  @override
  String get connectionRemoveConfirm => 'Elimină';

  @override
  String get connectionsLoadError => 'Nu s-au putut încărca conexiunile';

  @override
  String get connectionsReorderError => 'Nu s-a putut actualiza ordinea';

  @override
  String get connectionInitiateFailed =>
      'Nu am putut începe verificarea. Încearcă din nou.';

  @override
  String get connectionVerifyFailed =>
      'Nu am putut verifica. Verifică înregistrarea DNS și încearcă din nou.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Nu am putut începe autorizarea Bluesky.';

  @override
  String get connectionUpdateFailed => 'Nu s-a putut actualiza conexiunea';

  @override
  String get connectionRemoveFailed => 'Nu am putut elimina conexiunea';

  @override
  String get connectionTokenSavedToast => 'Fluxer-verification salvat';

  @override
  String get connectionTokenSaveFailedToast => 'Nu am putut salva fișierul';

  @override
  String get connectionEnterHandle => 'Introdu un nume de utilizator Bluesky.';

  @override
  String get connectionEnterDomain => 'Introdu un domeniu.';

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
  String get lookAndFeelThemeSectionTitle => 'Temă';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Alege între aspectul sistemului, întunecat, cărbune sau luminos.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Gamă dinamică înaltă';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Controlează cum sunt afișate imaginile HDR pe monitoarele compatibile HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Gamă dinamică completă';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Afișează imaginile HDR la luminozitate și gamă cromatică complete.';

  @override
  String get lookAndFeelHdrStandardName => 'Gamă standard';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Mapează imaginile HDR la un interval standard, reducând luminozitatea maximă.';

  @override
  String get lookAndFeelHdrDisplayModeLabel => 'Mod de afișare HDR';

  @override
  String get lookAndFeelThemeDark => 'Temă întunecată';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Temă întunecată (veche)';

  @override
  String get lookAndFeelThemeCoal => 'Temă cărbune';

  @override
  String get lookAndFeelThemeLight => 'Temă luminoasă';

  @override
  String get lookAndFeelThemeSystem => 'Temă de sistem';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Sincronizează tema pe toate dispozitivele';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Când este activată, modificările temei se vor sincroniza pe toate dispozitivele tale. Când este dezactivată, acest dispozitiv va folosi propria setare de temă.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Tema sistemului dezactivează automat sincronizarea pentru a urmări preferința sistemului tău pe acest dispozitiv.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Nu am putut sincroniza tema în contul tău. Te rugăm să încerci din nou.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Culorile temei';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Personalizează culorile individuale ale temei pe acest dispozitiv.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Editezi $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Sincronizare cu Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Folosește culorile din Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Când este activată, modificările de culoare din Theme Studio de pe desktop se aplică pe acest dispozitiv. Când este dezactivată, acest dispozitiv își păstrează propriile culori.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Trimite modificările de culoare către Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Când este activată, culorile pe care le modifici aici se sincronizează cu Theme Studio pe celelalte dispozitive ale tale. Când este dezactivată, Theme Studio de pe desktop își păstrează propriile culori.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Modificările de culoare din Theme Studio de pe desktop nu se vor aplica pe acest dispozitiv.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Culori esențiale';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Dacă ai setat un fundal pentru chat, nu vei vedea această culoare.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Resetează toate culorile pentru $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Resetezi culorile temei?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Această acțiune elimină culorile personalizate pentru $mode de pe acest dispozitiv.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Brand și butoane';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Chat și mesaje';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Bare laterale și navigare';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Text';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Antete';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Stare';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Încorporări și mențiuni';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Accente și alerte';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Suprafețe și controale';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Scalare font chat';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Ajustează dimensiunea fontului în zona de chat.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Dimensiune font chat';

  @override
  String get lookAndFeelAppZoomTitle => 'Nivel de zoom al aplicației';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Ajustează nivelul de zoom al aplicației.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Fundal chat';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Alege un fundal pentru conversație. Acesta va rămâne pe acest dispozitiv.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Această setare rămâne pe acest dispozitiv';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Imaginea de fundal a conversației este salvată doar pe acest dispozitiv și nu se sincronizează cu alte dispozitive.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Implicit';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Imagine personalizată';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Câmp stelar';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Culoare $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Gradient $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Estompare fundal';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Nu am putut seta acea imagine ca fundal.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Mesaje';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Alege cum sunt afișate mesajele în canalele de chat.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Spațiu între grupurile de mesaje';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'Mod de afișare a mesajelor';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Confortabil';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Aspect spațios, cu o separare vizuală clară între mesaje.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Dens';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Maximizează mesajele vizibile cu spațiere minimă.';

  @override
  String get lookAndFeelHideUserAvatarsLabel =>
      'Ascunde avatarele utilizatorilor';

  @override
  String get lookAndFeelInterfaceTitle => 'Interfață';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Personalizează elementele și comportamentele interfeței.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Indicatori de tastare în lista de canale';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Alege cum apar indicatorii de tastare în lista de canale atunci când cineva tastează într-un canal.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Indicator de tastare + avatare';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Afișează indicatorul de tastare cu avatare de utilizator în lista de canale';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Doar indicatorul de tastare';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Afișează doar indicatorul de tastare, fără avatare';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Ascuns';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Nu afișa indicatorii de tastare în lista de canale';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Afișează tastarea în canalul selectat';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Când este dezactivat (implicit), indicatorii de tastare nu vor apărea în canalul pe care îl vizualizezi în prezent.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'general';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Indicații de tastatură';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Controlează dacă indiciile pentru scurtăturile de la tastatură apar în sfaturile de instrumente.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Ascunde indiciile tastaturii în sfaturi';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Când este activată, insignele de scurtătură sunt ascunse în ferestrele pop-up de ajutor.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Bară laterală a comunității';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Configurează cum afișează bara laterală a comunității mesajele directe.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count comunități sunt temporar indisponibile din cauza unei defecțiuni a condensatorului de flux.',
      one:
          '$count comunitate este temporar indisponibilă din cauza unei defecțiuni a condensatorului de flux.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Comunitatea este temporar indisponibilă';

  @override
  String get guildUnavailableDescription =>
      'Ceva nu a mers bine. Lucrăm la remedierea problemei.';

  @override
  String get guildNotFoundTitle =>
      'Aceasta nu este comunitatea pe care o cauți.';

  @override
  String get guildNotFoundDescription =>
      'Comunitatea pe care o cauți ar fi putut fi ștearsă sau este posibil să nu ai acces la ea.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName este accesibilă momentan doar membrilor echipei $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'indisponibil temporar';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Restrânge DM-urile în dosar';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Când este activată, mesajele directe necitite din bara laterală a serverului sunt restrânse într-un folder pe butonul $productName. Apăsați butonul $productName când sunteți pe pagina Mesaje directe pentru a extinde sau restrânge folderul.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Deschide comunitățile la ultimul canal';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Când atingi o comunitate, ajungi direct la ultimul canal pe care l-ai vizualizat acolo. Glisează spre dreapta ca să vezi lista de canale.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Listă canale';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Controlează comportamentul indicatorului de mesaje necitite pentru canalele puse pe silențios din listele de canale.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Afișează indicatorul de mesaje necitite pe canalele puse pe silențios';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Când este activat, canalele dezactivate afișează un indicator estompat pentru mesajele necitite în partea stângă. Mențiunile apar în continuare, indiferent de această setare.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Activi acum';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Controlează cum apare „Activ acum” în aplicație.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Afișează „Activ acum” pe ecranul principal';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Afișează „Activ acum” pe ecranul principal pentru a vedea prietenii activi în apeluri vocale. Vei vedea o previzualizare, contextul canalului, cine este deja acolo și o modalitate rapidă de a te alătura.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorite';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Controlează vizibilitatea elementelor favorite în întreaga aplicație.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Activează favoritele';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Când este activată, poți marca canalele ca favorite și acestea vor apărea în secțiunea Favorite. Când este dezactivată, toate elementele UI legate de favorite (butoane, elemente de meniu) vor fi ascunse. Favoritele tale existente vor fi păstrate.';

  @override
  String get favoritesTitle => 'Favorite';

  @override
  String get favoritesEmptyTitle => 'Nicio favorită încă';

  @override
  String get favoritesEmptyDescription =>
      'Marchează canalele din antetul conversației pentru a le păstra aici.';

  @override
  String get favoritesWelcomeTitle => 'Bun venit la favorite';

  @override
  String get favoritesWelcomeDescription =>
      'Spațiul tău personal pentru acces rapid la canalele, DM-urile și grupurile tale preferate. Apasă pe steluța de lângă orice canal pentru a-l adăuga aici.';

  @override
  String get favoritesWelcomeTip =>
      'Nu e pentru tine? O poți dezactiva oricând.';

  @override
  String get favoritesDisableButton => 'Dezactivează favoritele';

  @override
  String get favoritesAddedToast => 'Adăugat la favorite';

  @override
  String get favoritesRemovedToast => 'Eliminat din favorite';

  @override
  String get favoritesHiddenToast => 'Favoritele au fost ascunse';

  @override
  String get favoritesMute => 'Pune favoritele pe silențios';

  @override
  String get favoritesUnmute => 'Scoate favoritele de pe silențios';

  @override
  String get favoritesHeaderMenu => 'Meniu favorite';

  @override
  String get favoritesCreateCategory => 'Creează categorie';

  @override
  String get favoritesCategoryNameLabel => 'Numele categoriei';

  @override
  String get favoritesHideMutedChannels => 'Ascunde canalele puse pe silențios';

  @override
  String get favoritesShowMutedChannels =>
      'Afișează canalele puse pe silențios';

  @override
  String get favoritesSetNickname => 'Setare poreclă';

  @override
  String get favoritesNicknameLabel => 'Pseudonim';

  @override
  String get favoritesSaveNickname => 'Salvează porecla';

  @override
  String get favoritesMoveToCategory => 'Mută în categorie';

  @override
  String get favoritesUncategorized => 'Necategorizat';

  @override
  String get favoritesOtherCategory => 'Altele';

  @override
  String get favoritesRemoveFromFavorites => 'Elimină din favorite';

  @override
  String get favoritesAddToFavorites => 'Adaugă la favorite';

  @override
  String get favoritesAddToSavedMedia => 'Adaugă la media salvată';

  @override
  String get favoritesRemoveFromSavedMedia => 'Elimină din media salvată';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'Adaugă la favoritele GIF salvate doar prin URL';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'Elimină din favoritele GIF salvate doar prin URL';

  @override
  String get savedMediaAddTitle => 'Adaugă la media salvată';

  @override
  String get savedMediaFormNameLabel => 'Nume';

  @override
  String get savedMediaFormNameHint => 'Media mea grozavă';

  @override
  String get savedMediaFormAltTextLabel => 'Text alternativ';

  @override
  String get savedMediaFormAltTextHint => 'Descrie media';

  @override
  String get savedMediaFormTagsLabel => 'Etichete';

  @override
  String get savedMediaFormTagsHint => 'amuzant, reacție, muncă';

  @override
  String get savedMediaSaveError => 'Nu am putut actualiza media salvată.';

  @override
  String get savedMediaNameRequired => 'Numele este obligatoriu.';

  @override
  String get savedMediaEdit => 'Editează';

  @override
  String get savedMediaEditTitle => 'Editează media salvată';

  @override
  String get savedMediaDeleteTitle => 'Șterge media salvată';

  @override
  String savedMediaDeleteConfirm(String name) {
    return 'Elimini „$name” din media salvată?';
  }

  @override
  String get savedMediaDeleteFailed =>
      'Nu am putut șterge elementul din media salvată.';

  @override
  String get savedMediaSearchHint => 'Caută în media salvată';

  @override
  String get savedMediaUnavailableTitle => 'Media salvată nu este disponibilă';

  @override
  String get savedMediaUnavailableBody => 'Încearcă din nou peste un moment.';

  @override
  String get savedMediaEmptyTitle => 'Niciun element media salvat';

  @override
  String get savedMediaEmptyBody =>
      'Salvează media din mesaje pentru a le vedea aici.';

  @override
  String get savedMediaNoResultsTitle => 'Niciun rezultat';

  @override
  String get savedMediaNoResultsBody =>
      'Încearcă alt termen de căutare sau alt filtru.';

  @override
  String get savedMediaFilterAll => 'Toate';

  @override
  String get savedMediaFilterImages => 'Imagini';

  @override
  String get savedMediaFilterVideos => 'Videoclipuri';

  @override
  String get savedMediaFilterAudio => 'Audio';

  @override
  String get savedMediaFilterGifs => 'GIF-uri';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'Cum să salvăm GIF-urile tale favorite?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'Poți salva GIF-urile marcate ca favorite doar cu URL sau le poți încărca în media salvată. Alege opțiunea care se potrivește modului în care le folosești. O poți schimba oricând în Setări > Avansat > Media.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'Favorite doar cu URL (implicit): sincronizate pe toate dispozitivele tale, fără încărcare, nu se contorizează la spațiul de stocare media. Media originală poate dispărea dacă gazda o elimină.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'Media salvate: încărcate, etichetabile, căutabile și persistente, dar se contorizează la limita de media salvată.';

  @override
  String get gifFavoriteFirstTimeHint => 'Vom întreba o singură dată.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly =>
      'Folosește doar URL (recomandat)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia => 'Folosește media salvată';

  @override
  String get favoritesHideConfirmTitle => 'Ascunde favoritele';

  @override
  String get favoritesHideConfirmDescription =>
      'Aceasta va ascunde toate elementele UI legate de favorite, inclusiv butoanele și elementele de meniu. Favoritele tale existente vor fi păstrate și pot fi reactivate oricând din Setări > Avansat > Aspect.';

  @override
  String get favoritesDirectMessageSubtitle => 'Mesaj direct';

  @override
  String get messagesMediaDisplayGroupTitle => 'Afișare';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Controlează cum sunt afișate mesajele, mediile și alt conținut.';

  @override
  String get messagesMediaMediaGroupTitle => 'Media';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Personalizează preferințele pentru dimensiunea media și butoanele.';

  @override
  String get messagesMediaInputGroupTitle => 'Introducere';

  @override
  String get messagesMediaInputGroupDescription =>
      'Personalizează setările de introducere a mesajelor.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Bară laterală';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Configurează cum este afișată bara laterală a comunității.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Ascunde implicit canalele puse pe silențios';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Ascunde automat canalele dezactivate în bara laterală când te alături unor comunități noi';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Ascunzi implicit canalele puse pe silențios?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'În comunitățile noi la care te alături, canalele puse pe silențios vor fi ascunse automat. Vrei să aplici această setare și comunităților tale existente?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Nu mai ascunzi canalele puse pe silențios în mod implicit?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'În comunitățile noi la care te alături, canalele puse pe silențios nu vor mai fi ascunse automat. Vrei să afișezi canalele puse pe silențios și în comunitățile tale existente?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Aplică tuturor comunităților';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Afișează în toate comunitățile';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Doar comunități noi';

  @override
  String get messagesMediaDisplaySectionTitle => 'Afișare media';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Controlează cum sunt afișate imaginile, videoclipurile și alte fișiere media. Toate fișierele media sunt redimensionate și convertite. Fișierele extrem de mari care nu pot fi comprimate într-o previzualizare nu vor fi încorporate indiferent de aceste setări.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Când sunt postate ca linkuri în chat';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Când este încărcat direct în $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Previzualizări linkuri';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Controlează cum sunt previzualizate linkurile către site-uri web în chat';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Afișează încorporări și previzualizări pentru linkuri web';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reacții';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Configurează reacțiile emoji la mesaje';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Afișează reacțiile emoji la mesaje';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Conținut spoiler';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Controlează cum este afișat conținutul spoiler';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Afișează conținutul spoiler';

  @override
  String get messagesMediaSpoilersOnClickName => 'La clic';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Afișează conținutul spoiler la clic';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'În canalele pe care le moderez';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Afișează întotdeauna conținutul spoiler în canalele unde ai permisiunea „Gestionare mesaje”';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Întotdeauna';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Afișează întotdeauna conținutul spoiler';

  @override
  String get messagesMediaSizeSectionTitle => 'Preferințe dimensiune media';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Personalizează dimensiunea maximă de afișare pentru conținutul media încorporat și atașat. Dimensiunile mai mici folosesc mai puțin spațiu pe ecran, în timp ce dimensiunile mai mari arată mai multe detalii.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Media din linkuri (încorporări)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Fișiere atașate încărcate';

  @override
  String get messagesMediaSizeCompactName => 'Compact (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Dimensiune media mai mică';

  @override
  String get messagesMediaSizeComfortableName => 'Confortabil (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Dimensiune media mai mare, cu mai multe detalii';

  @override
  String get messagesMediaGifsSectionTitle => 'Comportament GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Controlează cum sunt inserate GIF-urile în chat';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Trimite automat GIF-urile când sunt selectate';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Încărcări cameră';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Alege dacă fotografiile și videoclipurile realizate cu camera din aplicație sunt păstrate pe dispozitivul tău';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Salvează pe dispozitiv';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Autocompletare expresii (autocompletare cu două puncte)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Controlează ce apare în completarea automată a expresiilor când tastezi două puncte. Personalizează ce sugestii apar pentru a se potrivi preferințelor tale.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Afișează emoji implicite în completarea automată a expresiilor';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Afișează emoji personalizate în completarea automată a expresiilor';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Afișează stickere în completarea automată a expresiilor';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'Afișează media salvată în completarea automată a expresiilor';

  @override
  String get accessibilitySaturationTitle => 'Saturație';

  @override
  String get accessibilityVisualGroupTitle => 'Vizual';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Subliniază mereu linkurile';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Afișează textul alternativ pe imagini';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Afișează textul alternativ sub imagini, atunci când este disponibil.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Estompează textul tăiat';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Previzualizări mesaje DM';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Mod de previzualizare mesaje DM';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Toate mesajele';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Afișează previzualizări mesaje pentru toate conversațiile DM';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Doar DM-uri necitite';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Afișează previzualizările mesajelor doar pentru DM-urile cu mesaje necitite';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Niciunul';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Nu afișa previzualizări ale mesajelor în lista de DM-uri';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Cititor de ecran';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Controlează cum funcționează $productName cu cititoarele de ecran.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Anunță mesajele noi';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Permite cititoarelor de ecran să anunțe mesajele noi pe măsură ce sosesc în canalul deschis. Sunetele de notificare nu sunt afectate.';

  @override
  String get accessibilityTtsGroupTitle => 'Text în vorbire';

  @override
  String get accessibilityTtsGroupDescription =>
      'Alege o viteză pentru textul citit cu voce tare.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Viteza de redare a vorbirii';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Redă exemplu';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Oprește exemplul';

  @override
  String get accessibilityPreviewButtonLabel => 'Buton de previzualizare';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Așa arată previzualizarea linkurilor: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Utilizator previzualizare';

  @override
  String get accessibilityKeyboardGroupTitle => 'Tastatură';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Afișează inelul de focalizare pe zona de text a conversației';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Tasta Esc iese din modul tastatură';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Afișează comenzile rapide pentru meniul contextual';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Confirmă înainte de a iniția apeluri';

  @override
  String get accessibilityAnimationGroupTitle => 'Animație';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Mișcarea redusă este activată, așa că animațiile de conținut sunt întrerupte în mod implicit. Le poți activa în continuare pe oricare dintre ele pentru a le menține în redare.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => 'Redă emoji animate';

  @override
  String get accessibilityAutoPlayGifsMobileLabel => 'Redă automat GIF-urile';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Redă automat GIF-urile când $productName este în prim-plan';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Se redă în ciuda mișcării reduse.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Întrerupt din cauza mișcării reduse. Activează pentru a menține emoji-urile animate în redare.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Întrerupt din cauza mișcării reduse. Activează pentru a menține GIF-urile în redare.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Animații pentru stickere';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Preferință pentru animația stickerelor';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Animează întotdeauna';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Stickerele vor fi întotdeauna animate';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animează la interacțiune';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Stickerele se vor anima când le apeși';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Stickerele se vor anima când treci cu mouse-ul peste ele sau interacționezi cu ele';

  @override
  String get accessibilityStickerNeverAnimateName => 'Nu anima niciodată';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Stickerele nu se vor anima niciodată';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Se animă întotdeauna, în ciuda mișcării reduse.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Mișcarea redusă limitează animarea autocolantelor la interacțiune. Alegeți „Animați întotdeauna” pentru a anula.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'Implicit, se animă la interacțiune pe mobil pentru a conserva bateria.';

  @override
  String get accessibilityMotionGroupTitle => 'Mișcare';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Sincronizează setarea de reducere a mișcării cu sistemul';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Folosește preferința de mișcare redusă a sistemului acestui dispozitiv sau personalizeaz-o mai jos.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Reducerea mișcării';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Dezactivează animațiile și tranzițiile. Controlate în prezent de setările sistemului tău.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Dezactivează animațiile și tranzițiile în toată aplicația.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Emoji-urile animate, GIF-urile și stickerele rămân sub controlul tău în fila Animație.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Începe apelul?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Ești sigur că vrei să începi acest apel?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Inițiază apelul';

  @override
  String get accessibilityTtsSampleDescription =>
      'Ascultă un exemplu de propoziție rostită cu viteza aleasă.';

  @override
  String get accessibilityTtsSampleText =>
      'Doc, sunt din viitor. Am venit aici într-o mașină a timpului pe care ai inventat-o. Acum, am nevoie de ajutorul tău ca să mă întorc în anul 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Sinteza vocală nu este disponibilă pe acest dispozitiv.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Redarea vocală a eșuat. Încearcă din nou sau verifică dacă funcționează ieșirea audio.';

  @override
  String get ttsSubstitutionUnknownUser => 'utilizator necunoscut';

  @override
  String get ttsSubstitutionUnknownRole => 'rol necunoscut';

  @override
  String get ttsSubstitutionUnknownChannel => 'canal necunoscut';

  @override
  String get ttsSubstitutionCodeBlock => 'bloc de cod';

  @override
  String get ttsSubstitutionSpoiler => 'spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'comanda slash $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName a spus: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'Ca răspuns la $replyAuthorName, $authorName a spus: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'a trimis un sticker';

  @override
  String get ttsSentAttachment => 'a trimis un atașament';

  @override
  String ttsSentAttachments(int count) {
    return 'trimis $count atașamente';
  }

  @override
  String get ttsSentEmbed => 'a trimis un conținut încorporat';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author a trimis $summary';
  }

  @override
  String get dmListSentAnAttachment => 'A trimis un atașament';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username a fixat un mesaj pe acest canal.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username a adăugat pe $userName în grup.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username a adăugat pe cineva în grup.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username a părăsit grupul.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username a eliminat pe $userName din grup.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username a eliminat pe cineva din grup.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username a schimbat numele canalului în $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username a schimbat numele canalului.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username a schimbat pictograma canalului.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username a inițiat un apel.';
  }

  @override
  String get systemCallJoinTheCall => 'Alătură-te apelului';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username a început un apel care a durat $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Ai ratat un apel de la $username care a durat $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Ai ratat un apel de la $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'câteva secunde';

  @override
  String get systemCallDurationMinute => 'un minut';

  @override
  String get systemCallDurationOneYear => '1 an';

  @override
  String get systemCallDurationOneMonth => '1 lună';

  @override
  String get systemCallDurationOneWeek => '1 săptămână';

  @override
  String get systemCallDurationOneDay => '1 zi';

  @override
  String get systemCallDurationOneHour => '1 oră';

  @override
  String systemCallDurationYears(int count) {
    return '$count ani';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count luni';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count săptămâni';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count zile';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count ore';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count minute';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Actualizează $productName pentru a vedea acest mesaj.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Confirmare conexiune vocală';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Te-ai conectat deja la acest canal vocal de pe $count alte dispozitive. Ce dorești să faci?',
      one:
          'Te-ai conectat deja la acest canal vocal de pe $count alt dispozitiv. Ce dorești să faci?',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Comută la acest dispozitiv';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Doar alătură-te (păstrează celelalte conexiuni)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Nu face nimic, nu vreau să mă alătur';

  @override
  String get voiceJoinFailedTitle => 'Nu am putut să te alături la voce';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Nu am putut deconecta celelalte dispozitive. Încearcă din nou peste o clipă.';

  @override
  String get voiceChannelJoin => 'Alătură-te canalului vocal';

  @override
  String get voiceCallJoin => 'Alătură-te apelului';

  @override
  String get voiceChannelJoinConnect => 'Conectare la voce';

  @override
  String get voiceChannelNoConnectPermission =>
      'Nu ai permisiunea de a te alătura acestui canal vocal';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Conținutul microfonului, al camerei și al partajării ecranului este criptat de la un capăt la altul.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Conținutul microfonului, al camerei și al partajării ecranului este criptat de la un capăt la altul.';

  @override
  String get voiceChannelE2eeBroken =>
      'Criptarea end-to-end nu este disponibilă, deoarece pe acest canal vocal se află un participant incompatibil.';

  @override
  String get voiceCallE2eeBroken =>
      'Criptarea end-to-end nu este disponibilă, deoarece în acest apel se află un participant incompatibil.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Acest client trebuie actualizat înainte de a vă alătura apelului criptat.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Nu am putut porni microfonul. Rămâi în apel.';

  @override
  String get voiceChannelStatusConnecting => 'Se conectează…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Dispozitiv mobil';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Dispozitiv desktop';

  @override
  String get voiceParticipantTooltipCommunityMuted =>
      'Comunitatea a dezactivat sunetul';

  @override
  String get voiceParticipantTooltipMuted => 'Dezactivat';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Comunitatea a dezactivat microfonul';

  @override
  String get voiceParticipantTooltipDeafened => 'Sunet dezactivat';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Conexiune: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participanți',
      one: '$count participant',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Părăsește';

  @override
  String get voiceControlMute => 'Dezactivează sunetul';

  @override
  String get voiceControlUnmute => 'Anulează mutarea';

  @override
  String get voiceControlDeafen => 'Dezactivează sunetul';

  @override
  String get voiceControlUndeafen => 'Activează sunetul';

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
  String get voiceControlFlipCamera => 'Inversează camera';

  @override
  String get voiceControlScreenShare => 'Partajare ecran';

  @override
  String get voiceScreenShareNotificationText => 'Se partajează ecranul.';

  @override
  String get voiceControlDisconnect => 'Deconectare';

  @override
  String get voiceInChat => 'În chatul vocal';

  @override
  String get voiceConnectionFailed => 'Conexiune eșuată';

  @override
  String get voiceConnectionRetry => 'Încearcă din nou';

  @override
  String get voiceConnectionDismiss => 'Închide';

  @override
  String get voiceCallControlsSheetLabel => 'Comenzi apel vocal';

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
  String get voiceConnectionDisconnected => 'Deconectat';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Se măsoară latența...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Salt la $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Redimensionează bara laterală';

  @override
  String get voiceConnectionTitle => 'Conexiune vocală';

  @override
  String get voiceConnectionAdvancedStats => 'Avansat';

  @override
  String get voiceShowCallAvatars => 'Afișează avatarele apelului';

  @override
  String get voiceShowConnectionId => 'Afișează ID-ul conexiunii';

  @override
  String get voiceAudioProcessing => 'Procesare audio';

  @override
  String get voiceConnectionSessionSection => 'Sesiune';

  @override
  String get voiceConnectionDurationLabel => 'Durată';

  @override
  String get voiceConnectionParticipantsLabel => 'Participanți';

  @override
  String get voiceConnectionNetworkSection => 'Rețea';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Jitter';

  @override
  String get voiceConnectionSendLabel => 'Trimite';

  @override
  String get voiceConnectionReceiveLabel => 'Primit';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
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
  String get userAreaMuteMicrophone => 'Dezactivează microfonul';

  @override
  String get userAreaUnmuteMicrophone => 'Activează microfonul';

  @override
  String get userAreaUserSettings => 'Setări utilizator';

  @override
  String get voiceParticipantMenuViewProfile => 'Vezi profilul';

  @override
  String get voiceParticipantMenuReport => 'Raportează';

  @override
  String get voiceParticipantMenuFocus => 'Focalizează această persoană';

  @override
  String get voiceParticipantMenuUnfocus => 'Anulează focalizarea';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Dezactivează microfonul în comunitate';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Dezactivează sunetul în comunitate';

  @override
  String get voiceParticipantMenuUserVolume => 'Volum utilizator';

  @override
  String get voiceParticipantMenuStreamVolume => 'Volum stream';

  @override
  String get voiceParticipantMenuStopStreaming => 'Oprește streamingul';

  @override
  String get voiceControlChat => 'Chat';

  @override
  String get voiceCallViewModeLabel => 'Vizualizare';

  @override
  String get voiceCallViewModeGrid => 'Grilă';

  @override
  String get voiceCallViewModeFocus => 'Focalizare';

  @override
  String get voicePanelSettingsSectionTitle => 'Setări voce';

  @override
  String get voicePanelUseEarpieceLabel => 'Folosește receptorul';

  @override
  String get voiceOutputRouteSpeaker => 'Difuzor';

  @override
  String get voiceOutputRouteEarpiece => 'Receptor';

  @override
  String get voiceOutputRouteHeadset => 'Căști';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Schimbă ieșirea audio';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Afișează doar videoclipuri';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Afișează doar participanții care au camera pornită.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Afișează-mi propria cameră';

  @override
  String get voicePrioritizeSpeakersLabel => 'Prioritizează vorbitorii';

  @override
  String get voiceTextChatShow => 'Afișează chatul';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesaje necitite',
      one: '$count mesaj necitit',
    );
    return 'Afișează chatul cu $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Este necesară permisiunea camerei pentru video.';

  @override
  String get voiceMicPermissionRequired =>
      'Permite accesul la microfon pentru a-ți activa sunetul în acest apel.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Nu am putut porni partajarea ecranului. Te rugăm să încerci din nou.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Permisiunea de partajare a ecranului a fost refuzată.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Partajarea ecranului nu este disponibilă pe acest dispozitiv.';

  @override
  String get voiceWatchStream => 'Urmărește streamul';

  @override
  String get voiceStopWatching => 'Oprește vizionarea';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Nu mai urmări fluxul curent';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Ecran complet';

  @override
  String get voiceScreenShareExitFullscreenTooltip =>
      'Ieși din ecranul complet';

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
  String get voiceOwnScreenShareTitle => 'Transmiteți';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Streamul tău este live pentru participanți.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Video de la cineva pe care l-ai blocat';

  @override
  String get voiceLiveBadge => 'În direct';

  @override
  String get dmVoiceViewCall => 'Vezi apelul';

  @override
  String get dmVoiceCallFullScreen => 'Ecran complet';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Deschide apelul pe tot ecranul';

  @override
  String get dmVoiceStripStatusConnecting => 'Se conectează…';

  @override
  String get dmVoiceStripStatusInCall => 'În apel';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Apel vocal';

  @override
  String get dmVoiceCallBarConnecting => 'Se conectează…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Apel direct';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Apel de grup';

  @override
  String get dmVoiceCallBarIssueFallback => 'Problem vocal';

  @override
  String get dmVoiceFullscreenTitle => 'Vocal';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Conectat la apel';

  @override
  String get notificationsPageTitle => 'Notificări';

  @override
  String get notificationsFilterUnreads => 'Necitite';

  @override
  String get notificationsFilterMentions => 'Mențiuni';

  @override
  String get notificationsBookmarksTooltip => 'Mesaje salvate';

  @override
  String get notificationsMentionFilterTooltip => 'Filtrează mențiunile';

  @override
  String get notificationsMentionFiltersTitle => 'Filtre pentru mențiuni';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Include mențiunile @everyone și @here';

  @override
  String get notificationsMentionIncludeRoles => 'Include mențiunile rolurilor';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Include toate mențiunile din comunitate';

  @override
  String get notificationsNoUnreadTitle => 'Fără mesaje necitite';

  @override
  String get notificationsNoUnreadBody => 'Ești la zi.';

  @override
  String get notificationsNoMentionsTitle => 'Fără mențiuni recente';

  @override
  String get notificationsNoMentionsBody =>
      'Toate @mențiunile tale vor apărea aici timp de 7 zile.';

  @override
  String get notificationsMentionsEndTitle => 'Ai ajuns la final';

  @override
  String get notificationsMentionsEndBody =>
      'Ai văzut toate mențiunile tale recente. Nu-ți face griji, vor apărea mai multe aici curând.';

  @override
  String get notificationsJump => 'Salt';

  @override
  String get notificationsRemoveMentionTooltip => 'Elimină mențiunea';

  @override
  String get notificationsViewAllUnread => 'Vezi toate mesajele necitite';

  @override
  String get notificationsMarkAsRead => 'Marchează ca citit';

  @override
  String get notificationsExpand => 'Extinde';

  @override
  String get notificationsCollapse => 'Restrânge';

  @override
  String get notificationsMessageUnavailable =>
      'Acest mesaj nu a putut fi încărcat.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author te-a menționat în $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author ți-a răspuns în $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author te-a menționat:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author ți-a răspuns:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Trimite un răspuns';

  @override
  String get notificationsRecentActivity => 'Activitate recentă';

  @override
  String get notificationsRemoveNotification => 'Elimină notificarea';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining caractere rămase';
  }

  @override
  String get characterCounterTooLong => 'Mesajul este prea lung';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Mesajele pot avea cel mult $maxLengthString de caractere. Scurtează acest mesaj ca să-l poți trimite.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining caractere rămase. Obține $productName pentru a scrie până la $premiumMaxLength caractere.';
  }

  @override
  String get chatMessageFailedToSend => 'Mesaj netrimis';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Nu am putut trimite mesajul. Atingeți pentru opțiuni.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Mesajul tău nu a putut fi livrat. Acest lucru se întâmplă de obicei deoarece nu împărtășiți o comunitate cu destinatarul sau destinatarul acceptă mesaje directe doar de la prieteni. De asemenea, este posibil să fie necesar să ajustezi propriile setări de confidențialitate pentru mesajele directe în $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Mesajul tău nu a putut fi livrat. Trebuie să-ți revendici contul pentru a trimite mesaje directe.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Mesajul tău nu a putut fi livrat. Trebuie să-ți revendici contul pentru a trimite mesaje.';

  @override
  String get chatSendFailureContentBlocked =>
      'Mesajul tău nu a putut fi livrat deoarece a fost semnalat de sistemele noastre de siguranță. Dacă crezi că este o greșeală, te rugăm să contactezi asistența.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Mesajul tău nu a putut fi livrat deoarece a fost semnalat de sistemele noastre de siguranță. Dacă crezi că este o greșeală, te rugăm să contactezi administratorii acestei instanțe.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Mesajul tău nu a putut fi livrat deoarece conține emoji sau stickere mature, care nu sunt permise în acest context.';

  @override
  String get chatClientSystemOnlyYouCanSee => 'Doar tu poți vedea acest mesaj.';

  @override
  String get chatClientSystemDismiss => 'Închide';

  @override
  String get privacyDashboardCommunicationSection => 'Comunicare';

  @override
  String get privacyDashboardProfilePrivacySection =>
      'Confidențialitatea profilului';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Prieteni și mesaje directe';

  @override
  String get privacyDashboardActivitySharingSection => 'Partajarea activității';

  @override
  String get privacyDashboardSensitiveContentSection => 'Conținut sensibil';

  @override
  String get privacyDashboardDataExportSection => 'Exportul datelor';

  @override
  String get privacyDashboardDataDeletionSection => 'Ștergerea datelor';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Cine îți poate vedea profilul complet';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Prieteni și toate comunitățile';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Profilul tău complet este vizibil prietenilor și oricui din comunitățile tale';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Doar prietenii și comunitățile mici';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Profilul tău complet este vizibil pentru prieteni și membrii comunităților tale cu 200 sau mai puțini membri';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Doar prietenii';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Profilul tău complet este vizibil doar pentru prietenii tăi';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Cereri de prietenie';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Toată lumea';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Prieteni ai prietenilor';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Membrii comunității';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Mesaje directe';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Permite mesaje directe de la membrii comunității';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Permite mesaje directe de la boții comunității';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Apeluri primite';

  @override
  String get privacyDashboardAllowedCallers => 'Apelanți permiși';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Blochează toate apelurile primite';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Permite doar prietenilor să te sune (recomandat)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Permite prietenilor plus grupuri suplimentare pe care le alegi';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Permite oricui să te sune, chiar și străinilor';

  @override
  String get privacyDashboardAdditionalGroups => 'Grupuri suplimentare';

  @override
  String get privacyDashboardRingBehavior => 'Comportament sonerie';

  @override
  String get privacyDashboardSilentCalls =>
      'Apeluri silențioase de la toată lumea';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Cine te poate adăuga la conversații de grup';

  @override
  String get privacyDashboardAllowedInvites => 'Invitații permise';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Nu lăsa pe nimeni să te adauge în conversații de grup fără să întrebe';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Permite doar prietenilor să te adauge fără confirmare (recomandat)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Permite prietenilor și grupurilor suplimentare să te adauge';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Permite oricui să te adauge în conversații de grup fără să ceară permisiunea';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Activitate vocală în „Activ acum”';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Partajează activitatea vocală cu prietenii';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Partajezi activitatea vocală cu toți prietenii?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Oprești partajarea activității vocale cu toți prietenii?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Ești pe cale să începi să partajezi activitatea vocală cu toți prietenii tăi, inclusiv cu cei viitori. Aceasta trimite o actualizare tuturor și poate fi modificată din nou abia peste 24 de ore.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Ești pe cale să nu mai partajezi activitatea vocală cu toți prietenii tăi, inclusiv cu cei viitori. Aceasta trimite o actualizare tuturor și poate fi modificată din nou abia peste 24 de ore.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Da, partajează cu toți prietenii';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Da, nu mai partaja';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Disponibil din nou în $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Partajarea activității vocale a fost actualizată';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Nu s-a putut actualiza acum partajarea activității vocale';

  @override
  String get privacyDashboardDataExportDesc =>
      'Creează o arhivă descărcabilă cu datele contului tău, inclusiv mesajele și adresele URL ale atașamentelor. Majoritatea oamenilor vor tot, dar poți restrânge selecția mai jos.';

  @override
  String get privacyDashboardExportMyData => 'Exportă-mi datele';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Șterge definitiv mesajele pe care le-ai trimis în DM-uri, DM-uri de grup și comunități. Procesul rulează în fundal și vei primi un DM când se finalizează.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Șterge-mi mesajele';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Permiți mesaje directe de la membrii comunității?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Blochezi mesajele directe de la membrii comunității?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Permiți boților să-ți trimită mesaje directe?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Blochezi mesajele directe de la boți?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Vrei să permiți și mesajele directe de la membrii comunităților tale existente?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Vrei să blochezi și mesajele directe de la membrii comunităților tale existente?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Vrei să permiți și boților din comunitățile tale existente să-ți trimită mesaje directe?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Vrei să blochezi roboții și din comunitățile tale existente?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Poți schimba și această setare per-comunitate apăsând lung pe numele comunității și selectând Setări de confidențialitate.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Permite pentru toate comunitățile';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Blochează pentru toate comunitățile';

  @override
  String get privacyDashboardDmConfirmSkip => 'Omite acest pas';

  @override
  String get privacyDashboardDataRequestGoBack => 'Înapoi';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Exportă-mi datele';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Șterge-mi mesajele';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Vom procesa asta cât mai curând posibil. Vei primi un e-mail când arhiva ta este gata.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Vom procesa asta cât mai curând posibil. Vei primi un DM de la noi când e gata.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Ce să includem';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Totul';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Exportă fiecare mesaj pe care l-ai trimis vreodată, plus toate setările contului, apartenența la comunități și metadatele.';

  @override
  String get privacyDashboardDataRequestExportCustom =>
      'Selecție personalizată';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Alege ce tipuri de conversații, comunități și interval de timp să incluzi în arhivă.';

  @override
  String get privacyDashboardDataRequestDeleteSelected => 'Alege ce să incluzi';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Alege ce tipuri de conversații să ștergi.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Doar locurile la care nu mai am acces';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Șterge doar mesajele din comunitățile și DM-urile de grup pe care le-ai părăsit sau din care ai fost eliminat.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Ce conversații';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Activează tipurile de conversații pe care vrei să le incluzi.';

  @override
  String get privacyDashboardDataRequestKindDms => 'DM-uri deschise';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'DM-uri închise';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'DM-uri de grup';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Comunități';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Ce comunități';

  @override
  String get privacyDashboardDataRequestGuildFilterMode =>
      'Filtru de comunități';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Include tot, cu excepția celor selectate';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Doar cele selectate';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Nu ești în nicio comunitate în acest moment.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Interval de timp';

  @override
  String get privacyDashboardDataRequestDateMode => 'Interval de timp';

  @override
  String get privacyDashboardDataRequestAllTime => 'Oricând';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Interval personalizat';

  @override
  String get privacyDashboardDataRequestStartDate => 'Data de început';

  @override
  String get privacyDashboardDataRequestEndDate => 'Data de încheiere';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Lasă oricare câmp necompletat pentru ca acel capăt al intervalului să rămână nelimitat.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Alege cel puțin un tip de conversație de inclus.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Data de început trebuie să fie anterioară datei de sfârșit.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Revizuiește și confirmă';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Vom crea o arhivă descărcabilă cu toate mesajele pe care le-ai trimis vreodată și te vom anunța prin e-mail când este gata. Linkul de descărcare din acel e-mail expiră după 7 zile.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Vom crea o arhivă descărcabilă care corespunde filtrelor de mai jos și îți vom trimite un e-mail când este gata. Linkul de descărcare din acel e-mail expiră după 7 zile.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Șterge definitiv mesajele care corespund filtrelor de mai jos. Această acțiune nu poate fi anulată.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Nu se mai poate reveni după ce începe. Îți vom trimite un DM când se termină.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Solicită exportul';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Șterge mesajele';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Domeniu';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Conversații';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Comunități';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Interval de timp';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Niciunul';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'De la $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Până la $end';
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
      other: '$count comunități',
      one: '$count comunitate',
    );
    return 'Toate, cu excepția $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comunități',
      one: '$count comunitate',
    );
    return 'Doar $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Mesaje directe deschise';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Mesaje directe închise';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Mesaje directe (deschise și închise)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'DM-uri de grup';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Comunități';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      one: '$hours oră',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minute',
      one: '$minutes minut',
    );
    return '$_temp0 și $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      one: '$hours oră',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minute',
      one: '$minutes minut',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secunde',
      one: '$seconds secundă',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Nu s-au putut încărca setările de confidențialitate';

  @override
  String get privacyDashboardRetry => 'Reîncercați';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Nu am putut salva setările pentru conținut sensibil.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Solicitarea nu a putut fi finalizată.';

  @override
  String get chatMessageDeleteFailed => 'Șterge mesajul eșuat';

  @override
  String get chatMessageAddReaction => 'Adaugă o reacție';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Atinge de două ori un mesaj pentru a';

  @override
  String get doubleTapEditHint =>
      'Atinge de două ori propriul mesaj ca să-l editezi';

  @override
  String get doubleTapReactionEdit => 'Editează';

  @override
  String get doubleTapReactionEditTitle => 'Editează implicitul';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Alege emoji-ul pentru atingere dublă';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gesturi';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Configurează atingerea dublă și glisarea pe mesaje.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Emoji pentru reacție';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Folosit când atingerea dublă este setată să adauge o reacție.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Acțiune la atingere dublă';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Adaugă o reacție';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Adaugă emoji-ul tău implicit pentru atingere dublă ca reacție.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Editează mesajul';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Deschide editorul pe mesajele trimise de tine. Celelalte mesaje nu sunt afectate.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Nimic';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Atingerea dublă este dezactivată.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Glisare de la dreapta la stânga';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Glisează pentru a răspunde';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Glisează un mesaj ca să răspunzi și ține apăsat ca să-ți editezi propriile mesaje.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Afișează detaliile canalului';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Glisează un mesaj sau atinge antetul canalului ca să deschizi detaliile canalului într-un panou lateral.';

  @override
  String get chatMessageEdit => 'Editează mesajul';

  @override
  String get chatMessageReply => 'Răspunde';

  @override
  String get notificationReplyPlaceholder => 'Mesaj';

  @override
  String get notificationReplyFailed => 'Nu s-a putut trimite răspunsul';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Mesaje';

  @override
  String get notificationChannelDirectMessages => 'Mesaje directe';

  @override
  String get notificationChannelForumPosts => 'Postări noi pe forum';

  @override
  String get notificationChannelMessagesSilent => 'Mesaje fără sunet';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Mesaje directe fără sunet';

  @override
  String get notificationChannelDescription => 'Mesaje și alerte';

  @override
  String get notificationNewMessageFallback => 'Mesaj nou';

  @override
  String get notificationLocalUserName => 'Eu';

  @override
  String get notificationGroupDmTitle => 'Mesaj de grup';

  @override
  String get notificationUnknownSender => 'Necunoscut';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Attachment: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker: $name';
  }

  @override
  String get chatMessageForward => 'Redirecționează';

  @override
  String get forwardMessageTitle => 'Redirecționează mesajul';

  @override
  String get forwardSearchHint => 'Căutați canale sau mesaje directe';

  @override
  String get forwardDirectMessagesSection => 'Mesaje directe';

  @override
  String get forwardCommentHint => 'Adaugă un comentariu (opțional)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Trimite ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Nu s-au găsit canale';

  @override
  String get forwardSuccessToast => 'Mesaj redirecționat';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Comentariile nu sunt disponibile, deoarece un canal selectat are activată funcția de încetinire.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Se așteaptă expirarea modului lent în unul sau mai multe canale selectate.';

  @override
  String get slowmodeRateLimitedTitle => 'Modul lent activ';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Modul lent este activat — așteaptă $duration înainte de a trimite un alt mesaj.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Încărcarea directă este dezactivată în timpul modului lent.';

  @override
  String get shareMediaTitle => 'Trimite către';

  @override
  String get shareMediaMessageHint => 'Adaugă un mesaj opțional…';

  @override
  String get shareMediaSendButton => 'Trimite';

  @override
  String get shareMediaSuccessToast => 'Media distribuită';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Partajat către $count destinații';
  }

  @override
  String get shareMediaFailedToast => 'Nu s-a putut partaja media';

  @override
  String get forwardDestinationNoSendPermission =>
      'Nu poți trimite mesaje aici';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Nu poți încorpora linkuri aici';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Nu poți atașa fișiere aici';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Trimiterea mesajelor este dezactivată în această comunitate';

  @override
  String get forwardDestinationTimedOut =>
      'Ai primit o penalizare în această comunitate';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Slowmode - așteaptă $remaining';
  }

  @override
  String get chatMessageCopyText => 'Copiază mesajul';

  @override
  String get chatMessageCopyEmbedText => 'Copiază textul încorporat';

  @override
  String get chatMessageTranslate => 'Tradu';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Tradus din $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Vezi originalul';

  @override
  String get chatMessageSeeTranslation => 'Vezi traducerea';

  @override
  String get chatMessageTranslating => 'Se traduce…';

  @override
  String get chatMessageTranslateFailed => 'Nu am putut traduce acest mesaj.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Traducerea nu este disponibilă pe acest dispozitiv.';

  @override
  String get chatMessageSpeak => 'Citește mesajul';

  @override
  String get chatMessageStopSpeaking => 'Oprește citirea';

  @override
  String get chatMessagePin => 'Fixare mesaj';

  @override
  String get chatMessageUnpin => 'Anulează fixarea mesajului';

  @override
  String get chatMessageUnpinIt => 'Anulează fixarea';

  @override
  String get chatMessageBookmark => 'Salvează mesajul';

  @override
  String get chatMessageRemoveBookmark => 'Elimină din mesaje salvate';

  @override
  String get chatMessageMarkAsUnread => 'Marchează ca necitit';

  @override
  String get chatMessageCopyMessageLink => 'Copiază linkul mesajului';

  @override
  String get chatMessageOpenLink => 'Deschide linkul';

  @override
  String get chatMessageCopyLink => 'Copiază linkul';

  @override
  String get chatMessageCopyMessageId => 'Copiază ID-ul mesajului';

  @override
  String get chatMessageViewReactions => 'Vezi reacțiile';

  @override
  String get chatMessageRemoveAllReactions => 'Elimină toate reacțiile';

  @override
  String get chatMessageDebug => 'Depanare mesaj';

  @override
  String get messageAlertNote => 'Notă';

  @override
  String get messageAlertTip => 'Sfat';

  @override
  String get messageAlertImportant => 'Important';

  @override
  String get messageAlertWarning => 'Avertisment';

  @override
  String get messageAlertCaution => 'Atenție';

  @override
  String get chatMessageDebugSheetTitle => 'Depanare mesaj';

  @override
  String get chatMessageDebugCopyJson => 'Copiază JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON-ul mesajului a fost copiat în clipboard';

  @override
  String get chatReactionsSheetTitle => 'Reacții';

  @override
  String get chatReactionsSheetEmpty =>
      'Nimeni nu a reacționat încă cu acest emoji.';

  @override
  String get chatReactionAddFailed => 'Nu am putut adăuga reacția';

  @override
  String get chatReactionRemoveFailed => 'Nu am putut elimina reacția';

  @override
  String get chatMessageReport => 'Raportează mesajul';

  @override
  String get reportFlowTitleMessage => 'Raportează mesajul';

  @override
  String get reportFlowTitleUserProfile => 'Raportează profilul';

  @override
  String get reportFlowTitleCommunity => 'Raportează comunitatea';

  @override
  String get reportFlowSummaryTitle => 'Verifică raportul tău';

  @override
  String get reportFlowSummarySubtitle =>
      'Asigură-te că totul arată corect înainte de a trimite.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Raportează doar ce crezi sincer că încalcă regulile. Utilizarea greșită a rapoartelor contravine $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'regulile comunității';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Raportează doar ce crezi sincer că încalcă regulile și, te rog, nu trimite același raport de două ori.';

  @override
  String get reportFlowSelectedMessage => 'Mesajul pe care îl raportezi';

  @override
  String get reportFlowSelectedPerson => 'Persoana pe care o raportezi';

  @override
  String get reportFlowSelectedCommunity => 'Comunitatea pe care o raportezi';

  @override
  String get reportFlowReportCategory => 'Răspunsurile tale';

  @override
  String get reportFlowSubmit => 'Trimite raportul';

  @override
  String get reportFlowBack => 'Înapoi';

  @override
  String get reportFlowNext => 'Înainte';

  @override
  String get reportFlowDone => 'Gata';

  @override
  String get reportFlowThankYouTitle => 'Raport trimis';

  @override
  String get reportFlowThankYouNoReportTitle =>
      'Mulțumim că ai semnalat acest lucru';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Echipa de siguranță $productName va analiza raportul tău. Nu vom dezvălui că a venit de la tine.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Administratorii acestei instanțe vor analiza raportul tău. Nu vom dezvălui că a venit de la tine.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Mulțumim că ne-ai spus. Acest lucru nu încalcă regulile noastre de la sine, așa că nu am trimis un raport. Dacă vizează pe cineva sau folosește insulte, raportează din nou și alege „Conținut abuziv sau dăunător”.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Mulțumim că ne-ai spus. Acest lucru nu încalcă regulile noastre de la sine, așa că nu am trimis un raport.';

  @override
  String get reportFlowMoreYouCanDo => 'Opțiunile tale';

  @override
  String reportFlowBlockName(String name) {
    return 'Blochează $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Ascunde mesajele acestei persoane și o împiedică să-ți trimită mesaje';

  @override
  String get reportFlowBlockButton => 'Blochează';

  @override
  String get reportFlowBlockedButton => 'Blocat';

  @override
  String get reportFlowUrgentBanner =>
      'Dacă cineva este în pericol imediat, contactează mai întâi serviciile de urgență locale.';

  @override
  String get reportFlowLoadFailed =>
      'Nu am putut încărca formularul de raportare.';

  @override
  String get reportFlowTryAgain => 'Încearcă din nou';

  @override
  String get reportFlowOutdated =>
      'Formularul de raportare s-a modificat. Te rugăm să începi din nou.';

  @override
  String get reportFlowAlreadyReported => 'Ai raportat deja acest mesaj.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Ai raportat deja acest profil astăzi.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Ai raportat deja această comunitate.';

  @override
  String get reportFlowRateLimited =>
      'Trimiți rapoarte prea repede. Încearcă din nou mai târziu.';

  @override
  String get reportFlowSubmitFailed =>
      'Raportul tău nu a fost trimis. Încearcă din nou.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Revendică-ți contul și verifică-ți e-mailul pentru a trimite rapoarte.';

  @override
  String get chatMessageSuppressEmbeds => 'Suprimă încorporările';

  @override
  String get chatMessageUnsuppressEmbeds => 'Afișează previzualizările';

  @override
  String get chatMessageDelete => 'Șterge mesajul';

  @override
  String get chatMessageDeleteConfirmTitle => 'Șterge mesajul';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Ești sigur că vrei să ștergi acest mesaj?';

  @override
  String get chatMessageDeleteAttachment => 'Șterge atașamentul';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Sigur vrei să ștergi acest atașament?';

  @override
  String get chatMessageEditAttachmentAltText => 'Editează textul alternativ';

  @override
  String get chatMessageMore => 'Mai multe';

  @override
  String get chatEditingMessage => 'Se editează mesajul';

  @override
  String get chatReplyOriginalDeleted => 'Mesajul original a fost șters';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Mesajul original nu a putut fi încărcat';

  @override
  String get chatReplyAttachedMedia => 'Mesajul conține fișiere media atașate';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesaje blocate',
      one: '$count mesaj blocat',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesaje potențiale de spammer',
      one: '$count mesaj potențial de spammer',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Răspunsul este ascuns deoarece autorul original este blocat.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Răspunsul este ascuns deoarece autorul original este marcat ca spammer.';

  @override
  String get devMarkAsSpamLocally => 'Marchează local ca spam';

  @override
  String get devIgnoreSpamFlag => 'Ignoră semnalarea ca spam';

  @override
  String get chatMessagesLoadError => 'Nu am putut încărca mesajele.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Mesajele nu s-au putut încărca';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Suprascrii preferința de menționare?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname preferă să fie menționat(ă) în răspunsuri. Trimiți oricum, fără mențiune?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname preferă răspunsurile fără mențiune @. Trimiți oricum cu mențiune?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Ignoră preferința';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Dă clic pentru a dezactiva notificarea utilizatorului căruia îi răspunzi.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Dă clic pentru a activa notificarea utilizatorului căruia îi răspunzi.';

  @override
  String get chatReplyMentionAccessibilityLabel =>
      'Menționează utilizatorul care a răspuns';

  @override
  String get chatReplyMentionOn => 'ACTIVAT';

  @override
  String get chatReplyMentionOff => 'DEZACTIVAT';

  @override
  String chatReplyingTo(String authorName) {
    return 'Răspunzi lui $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Redirecționat din $source';
  }

  @override
  String get chatForwardedLabel => 'Redirecționat';

  @override
  String get chatForwardedFromLabel => 'Redirecționat din';

  @override
  String get chatReplyCancel => 'Anulează răspunsul';

  @override
  String get chatEditMessageHint => 'Editează mesajul';

  @override
  String get chatEditNoChanges => 'Nicio modificare de salvat';

  @override
  String get chatEditFailed => 'Mesajul tău nu a fost actualizat';

  @override
  String get chatEditFailedEditAgain => 'Editează din nou';

  @override
  String get chatChannelNotReady =>
      'Acest canal nu este gata încă. Încearcă din nou peste o clipă.';

  @override
  String get chatMessageEdited => '(editat)';

  @override
  String get chatMessageSilent => 'Aceasta a fost un mesaj @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Azi la $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Ieri la $time';
  }

  @override
  String get mediaViewerImagePreview => 'Previzualizare imagine';

  @override
  String get mediaViewerClose => 'Închide vizualizatorul media';

  @override
  String get mediaViewerOpenInBrowser => 'Deschide în browser';

  @override
  String get mediaViewerOptions => 'Opțiuni media';

  @override
  String get mediaViewerCopyLink => 'Copiază linkul';

  @override
  String get mediaViewerForward => 'Redirecționează';

  @override
  String get mediaViewerZoomIn => 'Mărire';

  @override
  String get mediaViewerZoomOut => 'Micșorare';

  @override
  String get mediaViewerPreviousAttachment => 'Atașamentul anterior';

  @override
  String get mediaViewerNextAttachment => 'Atașamentul următor';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Fișier atașat $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Închide';

  @override
  String get videoPlayerPlay => 'Redă';

  @override
  String get videoPlayerPause => 'Pauză';

  @override
  String get videoPlayerVolume => 'Volum';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Viteză de redare ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Ecran complet';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Afișează/ascunde controalele video';

  @override
  String get chatAttachmentVideoMute => 'Dezactivează sunetul videoclipului';

  @override
  String get chatAttachmentVideoUnmute => 'Dezactivează sunetul videoclipului';

  @override
  String get chatAttachmentVideoPlay => 'Redă videoclipul';

  @override
  String get chatAttachmentVideoPause => 'Oprește videoclipul';

  @override
  String get chatAttachmentVideoProgress => 'Progres video';

  @override
  String get chatVideoPlaybackFailed => 'Nu s-a putut reda acest videoclip.';

  @override
  String get chatImageCouldNotLoad => 'Nu s-a putut încărca această imagine.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Notifică-i pe utilizatorii cu acest rol care au permisiunea de a vedea acest canal.';

  @override
  String get composerAutocompleteSuggestions => 'Sugestii';

  @override
  String get composerAutocompleteCommandsHeading => 'Comenzi';

  @override
  String get composerAutocompleteChoicesHeading => 'Opțiuni';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Argumente opționale';

  @override
  String get composerAutocompleteMediaHeading => 'Media';

  @override
  String get composerAutocompleteStickersHeading => 'Stickere';

  @override
  String get composerAutocompleteEmojisHeading => 'Emoji';

  @override
  String get composerAutocompleteGifsHeading => 'GIF-uri';

  @override
  String get composerAutocompleteNoGifs => 'Nu s-au găsit GIF-uri';

  @override
  String get composerCommandShrugDescription =>
      'Adaugă ¯\\_(ツ)_/¯ la mesajul tău.';

  @override
  String get composerCommandTableflipDescription =>
      'Adaugă (╯°□°)╯︵ ┻━┻ la mesajul tău.';

  @override
  String get composerCommandUnflipDescription =>
      'Adaugă ┬─┬ ノ( ゜-゜ノ) la mesajul tău.';

  @override
  String get composerCommandMeDescription =>
      'Trimite un mesaj de acțiune (se afișează în italic).';

  @override
  String get composerCommandSpoilerDescription =>
      'Trimite un mesaj spoiler (îl încadrează în etichete spoiler).';

  @override
  String get composerCommandTtsDescription =>
      'Trimite un mesaj text-to-speech.';

  @override
  String get composerCommandNickDescription =>
      'Schimbă-ți pseudonimul în această comunitate.';

  @override
  String get composerCommandKickDescription =>
      'Elimină un membru din această comunitate.';

  @override
  String get composerCommandBanDescription =>
      'Banează un membru din această comunitate.';

  @override
  String get composerCommandMsgDescription =>
      'Trimite un mesaj direct unui utilizator.';

  @override
  String get composerCommandSavedDescription =>
      'Trimite un element media salvat.';

  @override
  String get composerCommandStickerDescription => 'Trimite un sticker.';

  @override
  String get composerCommandGifDescription => 'Caută și trimite un GIF.';

  @override
  String get composerCommandMemberOption => 'Membrul vizat.';

  @override
  String get composerCommandReasonOption => 'Motiv (opțional).';

  @override
  String get composerCommandMessageOption => 'Mesajul de trimis.';

  @override
  String get composerCommandQueryOption => 'Ce să cauți.';

  @override
  String get composerCommandNicknameOption =>
      'Noul tău pseudonim sau lasă gol pentru a-l reseta.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Cât din istoricul mesajelor recente ale membrului să fie șters.';

  @override
  String get composerCommandDeleteMessagesNone => 'Nu șterge nimic';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Ultimele $count zile';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Ultimele 24 de ore';

  @override
  String get composerCommandOptionRequired =>
      'Această opțiune este obligatorie. Introdu o valoare.';

  @override
  String get composerCommandClear => 'Șterge comanda';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Ți-ai schimbat pseudonimul în această comunitate din **$previousNickname** în **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Utilizator necunoscut';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Nu am putut trimite un mesaj către **$username**. Este posibil ca persoana respectivă să aibă dezactivate mesajele directe sau să fiți blocat.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+ $count mai multe';
  }

  @override
  String get addGuildModalTitle => 'Adaugă o comunitate';

  @override
  String get addGuildModalLandingDescription =>
      'Creează o comunitate nouă sau alătură-te uneia existente.';

  @override
  String get addGuildCreateCommunity => 'Creează o comunitate';

  @override
  String get addGuildJoinCommunity => 'Alătură-te comunității';

  @override
  String get addGuildImportDiscordTemplate => 'Importă șablon Discord';

  @override
  String get addGuildJoinTitle => 'Alătură-te unei comunități';

  @override
  String get addGuildJoinDescription =>
      'Introdu linkul de invitație pentru a te alătura unei comunități.';

  @override
  String get addGuildInviteLinkLabel => 'Link de invitație';

  @override
  String get addGuildJoinSubmit => 'Alătură-te comunității';

  @override
  String get addGuildInviteInvalid =>
      'Acest link de invitație este invalid sau a expirat.';

  @override
  String get addGuildCreateTitle => 'Creează o comunitate';

  @override
  String get addGuildCreateDescription =>
      'Creează o comunitate pentru tine și prietenii tăi, unde puteți discuta.';

  @override
  String get addGuildCreateNameLabel => 'Numele comunității';

  @override
  String get addGuildCreateSubmit => 'Creează o comunitate';

  @override
  String get addGuildCreateFailed =>
      'Nu s-a putut crea comunitatea. Te rugăm să încerci din nou.';

  @override
  String get addGuildCreateClaimTitle => 'Revendică-ți contul';

  @override
  String get addGuildCreateClaimDescription =>
      'Trebuie să-ți revendici contul înainte de a putea crea o comunitate.';

  @override
  String get addGuildCreateVerifyTitle => 'Verifică-ți adresa de e-mail';

  @override
  String get addGuildCreateVerifyDescription =>
      'Trebuie să-ți verifici adresa de e-mail înainte de a putea crea o comunitate.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Nu se acceptă pictograme animate la crearea unei noi comunități. Folosește o imagine statică.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Prin crearea unei comunități, ești de acord să respecți și să susții ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Ghidul comunității $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Instanța este o singură comunitate, deci nu pot fi create comunități suplimentare.';

  @override
  String get addGuildCreateChangeIcon => 'Schimbă pictograma';

  @override
  String get addGuildCreateIconLabel => 'Pictogramă comunitate';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Maxim 10 MB. Recomandat: 512×512px';

  @override
  String get addGuildImportDescription =>
      'Lipește un URL de șablon Discord pentru a-i importa structura într-o comunitate nouă.';

  @override
  String get addGuildImportUrlLabel => 'URL șablon';

  @override
  String get addGuildImportUrlInvalid =>
      'Introdu o adresă URL sau un cod de șablon Discord valid.';

  @override
  String get addGuildImportFetchFailed =>
      'Nu am putut prelua șablonul comunității. Este posibil ca șablonul să nu existe sau serviciul extern să fie indisponibil.';

  @override
  String get addGuildImportInvalidResponse =>
      'Acesta nu pare a fi un răspuns de șablon valid.';

  @override
  String get addGuildImportTemplateLabel => 'Șablon';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount text, $voiceChannelCount voce, $categoryCount categorii, $roleCount roluri';
  }

  @override
  String get addGuildImportRemoveIcon => 'Elimină pictograma';

  @override
  String get addGuildImportTemplateInvalid =>
      'Datele șablonului comunității sunt invalide sau incorecte.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Elimină toate reacțiile';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Ești sigur că vrei să elimini toate reacțiile de la acest mesaj?';

  @override
  String get chatMessagePinConfirm => 'Fixare';

  @override
  String get chatMessagePinConfirmDescription =>
      'Fixează acest mesaj pe canal pentru ca toată lumea să-l vadă.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Anulează fixarea mesajului';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Trimiți acest mesaj fixat înapoi în timp?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username a afișat $messageLink în acest canal. Vezi $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'un mesaj';

  @override
  String get systemPinMessageAllPinsLink => 'toate mesajele fixate';

  @override
  String get channelPinsEmptyTitle => 'Niciun mesaj fixat';

  @override
  String get channelPinsEmptyDescription => 'Mesajele fixate apar aici.';

  @override
  String get channelDetailsFallbackTitle => 'Detalii';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Grup privat · $count membri';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Închizi conversația cu $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Părăsești $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Setări canal';

  @override
  String get channelDetailsGroupSettingsTitle => 'Setări grup';

  @override
  String get channelDetailsDmSettingsTitle => 'Setări DM';

  @override
  String get channelDetailsInvitePeople => 'Invită persoane';

  @override
  String get channelDetailsCopyLink => 'Copiază linkul';

  @override
  String get channelMenuCopyChannelLink => 'Copiază linkul canalului';

  @override
  String get channelMenuCopyRedirectLink => 'Copiază linkul de redirecționare';

  @override
  String get channelDetailsAddFriendsToGroup => 'Adaugă prieteni în grup';

  @override
  String get channelDetailsGroupInvites => 'Invitații de grup';

  @override
  String get channelDetailsEditChannel => 'Editează canalul';

  @override
  String get channelDetailsDeleteChannel => 'Șterge canalul';

  @override
  String get channelSettingsEditCategory => 'Editează categoria';

  @override
  String get channelSettingsTabOverview => 'Prezentare generală';

  @override
  String get channelSettingsTabPermissions => 'Permisiuni';

  @override
  String get channelSettingsTabInvites => 'Invitații';

  @override
  String get channelSettingsTabWebhooks => 'Webhook-uri';

  @override
  String get channelSettingsDeleteChannel => 'Șterge canalul';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Ești sigur că vrei să ștergi $channelName? Această acțiune nu poate fi anulată.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Ești sigur că vrei să ștergi $categoryName? Această acțiune nu poate fi anulată.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Șterge categoria';

  @override
  String get channelSettingsChannelUpdated => 'Canal actualizat';

  @override
  String get channelSettingsChannelName => 'Numele canalului';

  @override
  String get channelSettingsCategoryName => 'Numele categoriei';

  @override
  String get channelSettingsMyCategory => 'Categoria mea';

  @override
  String get categoryExpandCategory => 'Extinde categoria';

  @override
  String get categoryCollapseCategory => 'Restrânge categoria';

  @override
  String get categoryExpandAllCategories => 'Extinde toate categoriile';

  @override
  String get categoryCollapseAllCategories => 'Restrânge toate categoriile';

  @override
  String get categoryMuteCategory => 'Pune categoria pe silențios';

  @override
  String get categoryUnmuteCategory => 'Scoate categoria de pe silențios';

  @override
  String get categoryCopyCategoryId => 'Copiază ID-ul categoriei';

  @override
  String get categoryIdCopied => 'ID categorie copiat';

  @override
  String get channelSettingsChannelNamePlaceholder => 'general';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://exemplu.ro';

  @override
  String get channelSettingsTopic => 'Subiect';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Adaugă un subiect acestui canal';

  @override
  String get channelSettingsInsertEmoji => 'Inserează emoji';

  @override
  String get channelSettingsTopicTooLongTitle =>
      'Subiectul canalului este prea lung.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Scurtează subiectul și încearcă din nou.';

  @override
  String get channelSettingsSlowmode => 'Mod lent';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Așteaptă între mesaje. „$bypassSlowmodePermissionLabel” poate să ocolească această limită.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Dezactivat';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds secunde';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes minute';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours ore';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute minut';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour oră';
  }

  @override
  String get channelSettingsVoiceQuality => 'Calitatea vocii';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'O rată de biți mai mare = calitate mai bună și utilizare mai mare a lățimii de bandă.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Limită de participanți';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Numărul maxim de membri care se pot alătura simultan. 0 înseamnă nelimitat.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participanți',
      one: '$count participant',
      zero: '∞ Fără limită',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Limită de conexiuni';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Numărul maxim de conexiuni active pe care un membru le poate menține în acest canal.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conexiuni',
      one: '$count conexiune',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Regiune vocală';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Selectează o regiune vocală pentru acest canal. Automată folosește cea mai apropiată regiune.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automat';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Nu s-au putut încărca regiunile vocale';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Încearcă din nou peste un moment.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Înlocuiește setarea de nivel $scopeLevel pentru acest canal. Conținutul matur este afișat în spatele unui filtru înainte de intrare.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Moștenit';

  @override
  String get channelSettingsMatureContentOn => 'Activat';

  @override
  String get channelSettingsMatureContentOff => 'Dezactivat';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Marchează acest canal pentru conținut pentru adulți.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Părăsește acest canal neblocat pentru conținut matur.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Moștenit de la $inheritedSourceLabel: activat';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Moștenit de la $inheritedSourceLabel: dezactivat';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Categorie';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Comunitate';

  @override
  String get channelSettingsContentWarningToggle =>
      'Afișează un avertisment de conținut în acest canal';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Afișează o solicitare de consimțământ înainte de a intra în acest canal.';

  @override
  String get channelSettingsContentWarningText =>
      'Text de avertizare personalizat';

  @override
  String get channelSettingsContentWarningDefault =>
      'Acest conținut este sensibil.';

  @override
  String get channelSettingsUnknownRole => 'Rol necunoscut';

  @override
  String get channelSettingsUnknownUser => 'Utilizator necunoscut';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides => 'Suprascrieri acces';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Editează accesul pentru $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Înapoi la suprascrieri';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Configurează accesul de bază pentru acest canal';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Configurează suprascrieri pentru acest rol';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Configurează suprascrieri pentru acest membru';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'Caută permisiuni…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Accesul la canal a fost actualizat';

  @override
  String get channelSettingsPermissionsTitle => 'Controlul accesului';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Acest canal este sincronizat cu categoria părinte ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Acest canal nu este sincronizat cu categoria părinte ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Sincronizează cu categoria';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Canal sincronizat cu categoria părinte';

  @override
  String get channelSettingsPermissionsAddOverride => 'Adaugă suprascriere';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Caută roluri sau membri…';

  @override
  String get channelSettingsDeleteInvite => 'Șterge invitația';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Ștergi această invitație? Acțiunea nu poate fi anulată.';

  @override
  String get channelSettingsCopyInviteCode => 'Copiază codul de invitație';

  @override
  String get channelSettingsCopyInviteUrl => 'Copiază URL-ul invitației';

  @override
  String get channelSettingsWebhookCreated => 'Webhook creat';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Crearea webhook-ului a eșuat';

  @override
  String get channelSettingsCreateWebhook => 'Creează webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'Gestionează linkurile de invitație pentru acest canal.';

  @override
  String get channelSettingsInvitesCreate => 'Creează invitație';

  @override
  String get channelSettingsInvitesEmpty => 'Nu există linkuri de invitație';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Acest canal nu are încă linkuri de invitație. Creează unul pentru a invita persoane pe acest canal.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'A apărut o eroare la încărcarea linkurilor de invitație pentru acest canal. Încearcă din nou.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Gestionează webhook-urile de intrare care pot posta mesaje în acest canal.';

  @override
  String get channelSettingsWebhooksEmpty => 'Niciun webhook';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Nu există webhook-uri configurate pentru acest canal. Creează un webhook pentru a permite aplicațiilor externe să posteze mesaje.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Acest canal nu acceptă webhook-uri.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Ai nevoie de permisiunea „$permission” pentru a vizualiza și edita webhook-urile pentru acest canal.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Nu s-au putut încărca webhook-urile';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'A apărut o eroare la încărcarea webhook-urilor pentru acest canal. Încearcă din nou.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Creat de $creator pe $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Încarcă imaginea';

  @override
  String get channelSettingsWebhooksRemove => 'Elimină';

  @override
  String get channelSettingsWebhooksName => 'Nume';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Nume webhook';

  @override
  String get channelSettingsWebhooksChannel => 'Canal';

  @override
  String get channelSettingsWebhooksUrl => 'URL webhook';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Copiază URL-ul webhook-ului';

  @override
  String get channelSettingsWebhooksDelete => 'Șterge webhook-ul';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Nu s-a putut șterge acest webhook';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Ștergi acest webhook? Nu poate fi anulat.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Încearcă din nou peste un moment.';

  @override
  String get channelMenuOpenChat => 'Deschide chatul';

  @override
  String get channelMenuDuplicateChannel => 'Duplică canalul';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Noul canal va prelua permisiunile de la $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Noul canal vocal va prelua permisiunile, limita de utilizatori și rata de biți de la $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Mută în categorie';

  @override
  String get channelMenuNoCategory => 'Fără categorie';

  @override
  String get channelMoveCategoryFullTitle => 'Categorie plină';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Această categorie conține deja numărul maxim de $maxChannelsPerCategory canale.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Resetează starea acordului privind conținutul matur';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Ștergi mesajele tale din acest canal?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Aceasta va șterge definitiv toate mesajele pe care le-ai trimis vreodată pe acest canal. Această acțiune nu poate fi anulată.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Șterge-mi mesajele';

  @override
  String get channelMenuDeletedYourMessages => 'Mesajele tale au fost șterse';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Nu s-au putut șterge mesajele tale';

  @override
  String get channelDetailsSystemMessage => 'Mesaj de sistem';

  @override
  String get channelDetailsTextChannel => 'Canal text';

  @override
  String get channelDetailsVoiceChannel => 'Canal vocal';

  @override
  String get channelDetailsCategory => 'Categorie';

  @override
  String get channelDetailsLinkChannel => 'Conectează canalul';

  @override
  String get channelDetailsGenericChannel => 'Canal';

  @override
  String get channelDetailsMutedConversation => 'Conversație dezactivată';

  @override
  String get channelDetailsUnmutedConversation => 'Conversație demutedă';

  @override
  String get channelDetailsMutedChannel => 'Canal dezactivat';

  @override
  String get channelDetailsUnmutedChannel => 'Canalul a fost dezactivat';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Setări de notificări actualizate';

  @override
  String get channelDetailsTabMembers => 'Membri';

  @override
  String get channelDetailsTabPins => 'Mesaje fixate';

  @override
  String get channelDetailsActionMute => 'Dezactivează sunetul';

  @override
  String get channelDetailsActionUnmute => 'Reactivați';

  @override
  String get channelDetailsActionSearch => 'Căutare';

  @override
  String get channelDetailsActionMore => 'Mai multe';

  @override
  String get channelDetailsMembersEmptyTitle => 'Nu există membri de afișat';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Membrii vor apărea aici odată ce datele comunității vor fi încărcate.';

  @override
  String get memberListPermissionDeniedTitle => 'Nu poți vedea membrii';

  @override
  String get memberListPermissionDeniedBody =>
      'Nu poți vedea membrii acestui canal în această comunitate';

  @override
  String get memberListUnavailableTitle =>
      'Lista de membri nu este disponibilă';

  @override
  String get memberListUnavailableBody =>
      'Listele de membri sunt temporar indisponibile în această comunitate';

  @override
  String get channelDetailsPinsLoadFailedTitle => 'Nu s-au putut încărca pinii';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Membrii cu permisiunea „Fixează mesaje” pot fixa mesaje pentru ca toată lumea să le vadă.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Poți fixa mesaje în această conversație pentru ca toată lumea să le vadă.';

  @override
  String get channelDetailsPinsEndReached => 'Ai ajuns la final';

  @override
  String get channelHeaderPinnedMessages => 'Mesaje fixate';

  @override
  String get channelHeaderPinnedMessagesUnread => 'Mesaje fixate, necitite';

  @override
  String get channelHeaderMemberList => 'Listă membri';

  @override
  String get channelHeaderInbox => 'Mesaje primite';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Setări notificări, dezactivat';

  @override
  String get channelHeaderOpenDetails => 'Deschide detaliile canalului';

  @override
  String get channelDetailsSearchTitle => 'Căutare';

  @override
  String get channelDetailsSearchHint => 'Caută mesaje';

  @override
  String get channelDetailsSearchFilterFrom => 'De la';

  @override
  String get channelDetailsSearchFilterHas => 'Conține';

  @override
  String get channelDetailsSearchFilterIn => 'În';

  @override
  String get channelDetailsSearchFilterMentions => 'Mențiuni';

  @override
  String get channelDetailsSearchFilterMore => 'Mai multe';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Activ';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count canale';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count utilizatori';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Utilizator';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Filtrează după canal';

  @override
  String get channelDetailsSearchChannelsHint => 'Caută canale';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Nu s-au găsit canale';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Fixate';

  @override
  String get channelDetailsSearchPinnedTrue => 'Doar fixate';

  @override
  String get channelDetailsSearchPinnedFalse => 'Exclude de la fixate';

  @override
  String get channelDetailsSearchClearFilter => 'Șterge';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Tip autor';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Dată';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Mod dată';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Alege o dată';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Nume gazdă link';

  @override
  String get channelDetailsSearchMoreFiltersFileName =>
      'Numele fișierului conține';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Extensie fișier';

  @override
  String get channelDetailsSearchContentPoll => 'Sondaj';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Mesaje cu un sondaj';

  @override
  String get channelDetailsSearchContentForward => 'Redirecționează';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Mesaje redirecționate';

  @override
  String get channelDetailsSearchFilterSort => 'Sortare';

  @override
  String get channelHeaderSearchFiltersTitle => 'Filtre de căutare';

  @override
  String get channelHeaderSearchRecentTitle => 'Căutări recente';

  @override
  String get channelHeaderSearchUsersTitle => 'Utilizatori';

  @override
  String get channelHeaderSearchChannelsTitle => 'Canale';

  @override
  String get channelHeaderSearchValuesTitle => 'Valori';

  @override
  String get channelHeaderSearchDatesTitle => 'Date';

  @override
  String get channelHeaderSearchDefaultBadge => 'Implicit';

  @override
  String get channelHeaderSearchClearHistory => 'Șterge';

  @override
  String get channelSearchRemoveRecent => 'Elimină din căutările recente';

  @override
  String get channelSearchFiltersButton => 'Filtre';

  @override
  String get channelSearchFilterMenuTitle => 'Filtrează rezultatele';

  @override
  String get channelSearchFilterFromLabel => 'De la o anumită persoană';

  @override
  String get channelSearchFilterMentionsLabel =>
      'Menționează o anumită persoană';

  @override
  String get channelSearchFilterHasLabel =>
      'Conține un link, fișier sau o încorporare';

  @override
  String get channelSearchFilterInLabel => 'Într-un anumit canal';

  @override
  String get channelSearchFilterDuringLabel => 'Trimis la o dată';

  @override
  String get channelSearchFilterBeforeLabel => 'Trimis înainte de o dată';

  @override
  String get channelSearchFilterAfterLabel => 'Trimis după o dată';

  @override
  String get channelSearchFilterPinnedLabel => 'Fixat sau nefixat';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'După tipul autorului';

  @override
  String get channelSearchDateToday => 'Azi';

  @override
  String get channelSearchDateYesterday => 'Ieri';

  @override
  String get channelSearchTabMessages => 'Mesaje';

  @override
  String get channelSearchTabImages => 'Imagini';

  @override
  String get channelSearchTabPins => 'Mesaje fixate';

  @override
  String get channelSearchTabLinks => 'Linkuri';

  @override
  String get channelSearchTabFiles => 'Fișiere';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'un utilizator';

  @override
  String get channelHeaderSearchFilterDescMentions => 'un utilizator';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'link, embed, imagine, video, sunet, fișier, sticker, …';

  @override
  String get channelHeaderSearchFilterDescBefore =>
      'o dată sau un interval de date';

  @override
  String get channelHeaderSearchFilterDescOn =>
      'o dată sau un interval de date';

  @override
  String get channelHeaderSearchFilterDescDuring =>
      'o dată sau un interval de date';

  @override
  String get channelHeaderSearchFilterDescAfter =>
      'o dată sau un interval de date';

  @override
  String get channelHeaderSearchFilterDescIn => 'un canal';

  @override
  String get channelHeaderSearchFilterDescPinned => 'adevărat sau fals';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'utilizator, bot sau webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'un nume de gazdă, de ex. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'parte dintr-un nume de fișier atașat';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'o extensie de fișier, de ex. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'dată sau relevanță';

  @override
  String get channelHeaderSearchFilterDescOrder => 'asc sau desc';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rezultate',
      one: '$countString rezultat',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filtrează după utilizator';

  @override
  String get channelDetailsSearchFilterByContent => 'Filtrează după conținut';

  @override
  String get channelDetailsSearchSortBy => 'Sortează rezultatele după';

  @override
  String get channelDetailsSearchIn => 'Caută în';

  @override
  String get channelDetailsSearchEmptyTitle => 'Caută în această conversație';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Introdu text, un autor sau un filtru de conținut pentru a găsi mesaje.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Mesajele sunt indexate';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Încearcă din nou în scurt timp, după ce căutarea termină de indexat acest domeniu.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Niciun rezultat';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Încearcă alți termeni de căutare sau filtre.';

  @override
  String get channelDetailsMembersOnline => 'Conectat';

  @override
  String get channelDetailsMembersOffline => 'Deconectat';

  @override
  String get channelDetailsMemberYou => 'Tu';

  @override
  String get channelDetailsSearchUsersHint => 'Caută utilizatori';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Scrie pentru a căuta membri';

  @override
  String get channelDetailsSearchUsersEmpty => 'Nu s-au găsit utilizatori';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Niciun utilizator disponibil';

  @override
  String get channelDetailsDone => 'Gata';

  @override
  String get channelDetailsHasFilterPrompt => 'Afișează mesajele care conțin:';

  @override
  String get channelDetailsRetry => 'Reîncercați';

  @override
  String get channelDetailsPinnedMessageTitle => 'Mesaj fixat';

  @override
  String get channelDetailsSearchResultTitle => 'Rezultat căutare';

  @override
  String get channelDetailsJumpToMessage => 'Salt la mesaj';

  @override
  String get channelDetailsUnpinMessage => 'Anulează fixarea mesajului';

  @override
  String get channelDetailsCopyMessageLink => 'Copiază linkul mesajului';

  @override
  String get channelDetailsCopyMessageId => 'Copiază ID-ul mesajului';

  @override
  String get channelDetailsMessageUnpinned => 'Fixare mesaj anulată';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Comunitatea curentă';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'DM-ul curent';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Toate comunitățile';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'Doar toate DM-urile';

  @override
  String get channelDetailsSearchScopeAllDms => 'Toate DM-urile';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Doar DM-uri deschise';

  @override
  String get channelDetailsSearchScopeOpenDms => 'DM-uri deschise';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Toate DM-urile + comunitățile';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'DM-uri deschise + comunități';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Caută doar în comunitatea curentă';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Caută doar în DM-ul curent';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'În toate comunitățile în care te afli în prezent';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Doar în toate DM-urile în care ai fost vreodată';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'În toate DM-urile în care ai fost vreodată';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'În toate conversațiile tale private deschise acum';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'În toate conversațiile tale private deschise';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'În toate conversațiile directe în care ai fost vreodată + toate comunitățile în care ești în prezent';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'În toate conversațiile tale directe deschise + toate comunitățile din care faci parte';

  @override
  String get channelDetailsSearchSortNewest => 'Cele mai noi mai întâi';

  @override
  String get channelDetailsSearchSortOldest => 'Cele mai vechi mai întâi';

  @override
  String get channelDetailsSearchSortRelevance => 'Cele mai relevante';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Afișează mai întâi cele mai recente mesaje';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Afișează mai întâi cele mai vechi mesaje';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Afișează mai întâi cele mai relevante mesaje';

  @override
  String get channelDetailsSearchContentImage => 'Încărcare imagine';

  @override
  String get channelDetailsSearchContentVideo => 'Încărcare video';

  @override
  String get channelDetailsSearchContentAudio => 'Încărcare audio';

  @override
  String get channelDetailsSearchContentFile => 'Încărcare fișier';

  @override
  String get channelDetailsSearchContentLink => 'Link';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Previzualizare link sau încorporare';

  @override
  String get channelDetailsSearchContentSticker => 'Sticker';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Doar fișiere imagine încărcate';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Doar fișiere video încărcate';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Doar fișiere audio încărcate';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Orice atașament încărcat';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL tastat în textul mesajului';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Previzualizări generate și încorporări îmbogățite, nu fișiere încărcate';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Sticker atașat mesajului';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count tipuri';
  }

  @override
  String get personalNotesTitle => 'Note personale';

  @override
  String get personalNotesSubtitle =>
      'Spațiul tău privat pentru gânduri și memento-uri';

  @override
  String groupDmWelcome(String displayName) {
    return 'Bun venit pe $displayName. Adaugă prieteni pentru a porni conversația.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Editează grupul';

  @override
  String get groupDmWelcomeAddFriends => 'Adaugă prieteni în grup';

  @override
  String get dmGroupInvites => 'Invitații';

  @override
  String get groupDmEditTitle => 'Editează grupul';

  @override
  String get groupDmGroupName => 'Numele grupului';

  @override
  String get groupDmMyGroup => 'Grupul meu';

  @override
  String get groupDmGroupNameMaxLength =>
      'Numele grupului nu poate depăși 100 de caractere';

  @override
  String get groupDmGroupIcon => 'Pictograma grupului';

  @override
  String get groupDmUploadIcon => 'Încarcă pictogramă';

  @override
  String get groupDmChangeIcon => 'Schimbă pictograma';

  @override
  String get groupDmRemoveIcon => 'Elimină pictograma';

  @override
  String get groupDmUpdated => 'Grup actualizat';

  @override
  String get groupDmUpdateFailed =>
      'Nu am putut actualiza grupul. Încearcă din nou.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Pictogramele animate nu sunt acceptate. Folosește o imagine statică.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Pictogramele animate nu sunt acceptate';

  @override
  String get groupDmIconFileTooLargeTitle =>
      'Fișierul pictogramei este prea mare';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Fișierul pictogramei este prea mare. Alege un fișier mai mic de $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Format pictogramă neacceptat';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Tip de fișier neacceptat.';

  @override
  String get groupDmInvalidImage => 'Imagine nevalidă';

  @override
  String get groupDmInvalidImageBody =>
      'Această imagine este nevalidă. Încearcă alta.';

  @override
  String get groupDmAddFriends => 'Adaugă';

  @override
  String get groupDmOrSendInvite => 'sau trimite o invitație unui prieten:';

  @override
  String get groupDmGenerateInviteLink => 'Generează link de invitație';

  @override
  String get groupDmCreateInvite => 'Creează';

  @override
  String get groupDmInviteExpires24Hours => 'Invitația ta expiră în 24 de ore';

  @override
  String get groupDmAddFriendFailed =>
      'Nu s-a putut adăuga acest prieten în grup. Te rugăm să încerci din nou.';

  @override
  String get groupDmGroupFull =>
      'Acest grup este plin. Elimină pe cineva înainte de a adăuga mai multe persoane.';

  @override
  String get groupDmRateLimited =>
      'Mergi prea repede. Așteaptă un moment și încearcă din nou.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Nu s-a putut genera un link de invitație. Te rugăm să încerci din nou.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Nu am putut crea un link de invitație. Te rugăm să încerci din nou.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Nu ai permisiunea de a crea o invitație în acest canal.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Comunitatea a atins limita de invitații.';

  @override
  String get groupDmCopyInviteFailed =>
      'Nu s-a putut copia linkul de invitație';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Doar proprietarul grupului poate gestiona invitațiile.';

  @override
  String get groupDmNoInvitesCreated => 'Nu au fost create invitații';

  @override
  String get groupDmLoadingInvites => 'Se încarcă invitațiile...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Nu s-au putut încărca invitațiile. Încearcă din nou.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Revoci această invitație? Acțiunea nu poate fi anulată.';

  @override
  String get groupDmInviteRevoked => 'Invitație revocată';

  @override
  String get groupDmRemoveFromGroup => 'Elimină din grup';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Elimini $userName din grup?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Elimină';

  @override
  String get groupDmRemovedFromGroup => 'Eliminat din grup';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName este încă în grup. Încearcă din nou peste câteva momente.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Creat de $name. Expiră în $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Aceasta este începutul lui $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Trimite-ți un mesaj';

  @override
  String channelComposerHint(String channelName) {
    return 'Scrie un mesaj în #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Trimite mesaj lui @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Scrie un mesaj în $groupName';
  }

  @override
  String get groupDmComposerHint => 'Grup de mesaje';

  @override
  String get composerHint => 'Trimite mesaj';

  @override
  String get composerOpenExpressionPicker => 'Deschide selectorul de expresii';

  @override
  String get composerShowKeyboard => 'Afișează tastatura';

  @override
  String get composerCloseAttachmentPanel => 'Închide selectorul de atașamente';

  @override
  String get composerSendMessage => 'Trimite mesajul';

  @override
  String get chatAttachmentPanelPhotos => 'Fotografii';

  @override
  String get chatAttachmentPanelFiles => 'Fișiere';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Acces la biblioteca foto necesar';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Permite accesul la biblioteca foto pentru a răsfoi și atașa fotografii și videoclipuri recente.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Deschide setările';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Aici apar doar fotografiile și videoclipurile pe care ai ales să le partajezi.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Gestionează';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', trimițând';

  @override
  String get messageAccessibilityFailedSuffix => ', a eșuat trimiterea';

  @override
  String get messageAccessibilityAttachmentSummary => 'un atașament';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count atașamente';
  }

  @override
  String get messageAccessibilityImageSummary => 'o imagine';

  @override
  String get messageAccessibilityVideoSummary => 'un videoclip';

  @override
  String get messageAccessibilityAudioSummary => 'un fișier audio';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'sticker $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'fișierul $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'un atașament spoiler';

  @override
  String get messageAccessibilityEmbedSummary => 'o încorporare';

  @override
  String get messageAccessibilityEmptySummary => 'un mesaj';

  @override
  String get personalNotesPrivateSpace => 'Spațiul tău privat';

  @override
  String get purgePersonalNotes => 'Șterge notițele personale';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Aceasta va șterge permanent fiecare mesaj și atașament din notele tale personale. Această acțiune nu poate fi anulată.';

  @override
  String get purgePersonalNotesConfirmButton => 'Șterge';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Au fost șterse $count mesaje din notele personale';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Notele personale erau deja goale';

  @override
  String get purgePersonalNotesFailed =>
      'Nu s-au putut șterge notele personale';

  @override
  String get userSettingsGroupYourAccount => 'Contul tău';

  @override
  String get userSettingsGroupBilling => 'Facturare';

  @override
  String get userSettingsGroupApplication => 'Aplicație';

  @override
  String get userSettingsGroupDeveloper => 'Dezvoltator';

  @override
  String get userSettingsGroupStaffOnly => 'Doar pentru staff';

  @override
  String get userSettingsSearchPlaceholder => 'Caută setări...';

  @override
  String get userSettingsSearchClear => 'Șterge căutarea';

  @override
  String get userSettingsSearchNoResults => 'Nu s-au găsit setări';

  @override
  String get userSettingsCopyLinkToSection => 'Copiază linkul către secțiune';

  @override
  String get userSettingsCopyLinkToPage => 'Copiază linkul către pagină';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Pagina $productName';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Securitate și autentificare';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Cadouri';

  @override
  String get giftSettingsClaimAccountTitle => 'Revendică-ți contul';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Revendică-ți contul pentru a răscumpăra sau gestiona codurile cadou Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Valorifică un cadou';

  @override
  String get giftSettingsRedeemDescription =>
      'Introdu un cod cadou pentru a răscumpăra Plutonium pentru contul tău.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Introdu codul cadou…';

  @override
  String get giftSettingsRedeemButton => 'Valorifică';

  @override
  String get giftSettingsRedeemSuccess =>
      'Cadou răscumpărat cu succes. Bucură-te de Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Cadouri cumpărate';

  @override
  String get giftSettingsPurchasedDescription =>
      'Gestionează codurile cadou Plutonium pe care le-ai achiziționat. Distribuie URL-ul cadoului cu cineva drag sau valorifică-l pentru tine!';

  @override
  String get giftSettingsEmptyTitle => 'Încă niciun cadou';

  @override
  String get giftSettingsEmptyDescription =>
      'Cumpără un cadou Plutonium din fila Plutonium pentru a-l împărtăși cu prietenii.';

  @override
  String get giftSettingsGoToPlutonium => 'Mergi la Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Nu s-a putut încărca inventarul de cadouri';

  @override
  String get giftSettingsLoadFailedDescription =>
      'Încearcă din nou mai târziu.';

  @override
  String get giftSettingsTryAgain => 'Încearcă din nou';

  @override
  String get giftSettingsGiftUrl => 'URL cadou';

  @override
  String get giftSettingsCopy => 'Copiază';

  @override
  String get giftSettingsCopied => 'Copiat';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Cumpărat $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Reținut $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Răscumpărat de $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Acest cadou a fost revendicat';

  @override
  String get giftSettingsRedeemForYourself => 'Valorifică pentru tine';

  @override
  String get giftSettingsShareWithFriend => 'Trimite unui prieten';

  @override
  String get premiumPlutoniumTagline =>
      'Deblochează limite mai mari și funcții exclusive, susținând în același timp o platformă de comunicare independentă.';

  @override
  String get premiumPurchaseMode => 'Mod de achiziție';

  @override
  String get premiumForMe => 'Pentru mine';

  @override
  String get premiumAsAGift => 'Ca un cadou';

  @override
  String get premiumMonthly => 'Lunar';

  @override
  String get premiumYearly => 'Anual';

  @override
  String get premiumPerMonth => 'pe lună';

  @override
  String get premiumPerYear => 'pe an';

  @override
  String get premiumOneTimePurchase => 'achiziție unică';

  @override
  String get premiumSave17 => 'Economisește 17%';

  @override
  String get premiumUpgradeNow => 'Fă upgrade acum';

  @override
  String get premiumBuyGift => 'Cumpără cadou';

  @override
  String get premiumOneYearGift => 'Cadou 1 an';

  @override
  String get premiumOneMonthGift => 'Cadou 1 lună';

  @override
  String get premiumScrollPrompt =>
      'Derulează în jos pentru a vedea toate beneficiile incluse cu Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Gratuit vs Plutonium';

  @override
  String get premiumFreeColumn => 'Gratuit';

  @override
  String get premiumGiftSectionTitle => 'Oferă Plutonium';

  @override
  String get premiumGiftSectionDescription =>
      'Oferă-le prietenilor tăi experiența Plutonium cumpărând un abonament cadou.';

  @override
  String get premiumGiftBannerOne => 'Ai un nou cod cadou care te așteaptă!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Ai $count coduri cadou noi care te așteaptă!';
  }

  @override
  String get premiumViewGifts => 'Vezi cadourile';

  @override
  String get premiumReadyToUpgrade => 'Ești gata să faci upgrade?';

  @override
  String get premiumReadyToBuyGift => 'Ești gata să cumperi un cadou?';

  @override
  String get premiumManageSubscription => 'Gestionează abonamentul';

  @override
  String get premiumRedeemGiftCode => 'Valorifică codul cadou';

  @override
  String get premiumGiftBadge => 'Cadou';

  @override
  String get premiumCancelSubscriptionTitle => 'Anulezi abonamentul?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Îți păstrezi beneficiile până la următoarea dată de reînnoire, apoi ai o perioadă de grație de 3 zile pentru a te reabona și a-ți păstra istoricul de abonat.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Anulează abonamentul';

  @override
  String get premiumPurchaseHistoryTitle => 'Istoric achiziții';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Facturile tale recente. Pentru a schimba metoda de plată pentru abonamentul tău, adaugă sau alege una în portalul de facturare și seteaz-o ca implicită.';

  @override
  String get premiumManagePaymentMethods => 'Gestionează metodele de plată';

  @override
  String get premiumSelfServeRefundButton => 'Restituie ultima achiziție';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Prin cumpărare, ești de acord cu <terms>Termenii serviciului</terms> și <privacy>Politica de confidențialitate</privacy>.',
      'terms':
          'Prin cumpărare, ești de acord cu <terms>Termenii serviciului</terms>.',
      'other':
          'Prin cumpărare, ești de acord cu <privacy>Politica de confidențialitate</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Prin cumpărare, ai fost de acord cu <terms>Termenii serviciului</terms> și <privacy>Politica de confidențialitate</privacy>.',
      'terms':
          'Prin cumpărare, ai fost de acord cu <terms>Termenii serviciului</terms>.',
      'other':
          'Prin cumpărare, ai fost de acord cu <privacy>Politica de confidențialitate</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Termeni și condiții</terms> și <privacy>Politica de confidențialitate</privacy>',
      'terms': '<terms>Termeni și condiții</terms>',
      'other': '<privacy>Politica de confidențialitate</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Activ până la $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Se anulează';

  @override
  String premiumCancelsOn(String date) {
    return 'Se anulează pe $date. Avantajele rămân active până atunci.';
  }

  @override
  String get premiumReactivateSubscription => 'Reactivează';

  @override
  String premiumGiftedUntil(String date) {
    return 'Cadou până la $date. Nu se reînnoiește automat.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Timpul tău cadou s-a încheiat. Abonează-te pentru a păstra Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Vei fi taxat acum. Timpul tău cadou rămas se adaugă după perioada plătită, astfel încât nimic din el să nu se piardă.';

  @override
  String get premiumComparisonFeatureColumn => 'Funcție';

  @override
  String get premiumDisclaimerRefund =>
      'Rambursări self-service disponibile în termen de 3 zile de la plată, o dată la 30 de zile. Rambursarea unui abonament îl anulează. Cumpărătorii din UE/SEE renunță la dreptul de retragere de 14 zile la finalizarea comenzii pentru a accesa conținutul imediat. Folosește butonul de rambursare din aplicație în loc de o anulare a plății. Anulările plăților pot restricționa permanent contul tău. Stripe gestionează plățile în siguranță. Nu vedem niciodată numărul complet al cardului tău.';

  @override
  String get premiumTermsOfService => 'Termeni și condiții';

  @override
  String get premiumPrivacyPolicy => 'Politica de confidențialitate';

  @override
  String get premiumCheckoutStartFailedTitle => 'Nu s-a putut iniția plata';

  @override
  String get premiumCheckoutStartFailedBody =>
      'A apărut o eroare la inițierea plății. Te rugăm să încerci din nou mai târziu.';

  @override
  String get premiumPlanUnavailable =>
      'Acest plan nu este disponibil. Contactează asistența.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Acest plan nu este disponibil. Contactează administratorii acestei instanțe.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Prețurile din această versiune a aplicației sunt puțin mai mari, deoarece $percent din fiecare plată merge către costurile de distribuire a acesteia.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Finalizează plata';

  @override
  String get premiumCompletePaymentBody =>
      'Acum vei fi redirecționat către Stripe pentru a finaliza plata. Revino la Fluxer după ce ai terminat.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Alege metoda de plată';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Plătește cu Pix automat pentru a autoriza direct de pe banca ta braziliană taxele recurente. Sau alege să folosești cardul pentru a introduce un card de credit pe ecranul următor al Stripe.';

  @override
  String get premiumUsePix => 'Folosește Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Plătește cu UPI pentru a configura un e-mandat conform RBI de la banca ta indiană. Sau alege să folosești cardul pentru a introduce un card de credit pe ecranul următor al Stripe.';

  @override
  String get premiumUseUpi => 'Folosește UPI';

  @override
  String get premiumUseCard => 'Folosește cardul';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Nu s-a putut deschide portalul de facturare';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'A apărut o eroare la deschiderea portalului de facturare. Te rugăm să încerci din nou mai târziu.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Ești deja Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary include deja acces permanent, deci nu este necesar un abonament recurent. Poți cumpăra în continuare cadouri pentru alții.';

  @override
  String get premiumExistingSubscriptionTitle => 'Abonamentul există deja';

  @override
  String get premiumExistingSubscriptionBody =>
      'Am găsit un abonament Fluxer Plutonium existent pentru acest cont. Gestionați-l în portalul de facturare securizat pentru a actualiza detaliile de plată sau pentru a verifica starea reînnoirii. Dacă tocmai ați plătit, așteptați un minut și redeschideți această pagină.';

  @override
  String get premiumPurchasesDisabledTitle => 'Achizițiile nu sunt disponibile';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Achizițiile sunt dezactivate pentru acest cont. Contactați $supportEmail dacă credeți că este o greșeală.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Achizițiile sunt dezactivate pentru acest cont. Contactați administratorii acestei instanțe dacă credeți că este o greșeală.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Revendică-ți contul pentru a cumpăra Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Trebuie să îți verifici emailul înainte de a putea achiziționa Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'Comunități';

  @override
  String get premiumPerkMessageCharacterLimit => 'Limită de caractere mesaj';

  @override
  String get premiumPerkBookmarkedMessages => 'Mesaje salvate';

  @override
  String get premiumPerkFileUploadSize => 'Dimensiune fișier încărcat';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Folosește emoji animate';

  @override
  String get premiumPerkVideoQuality => 'Calitatea video';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Avatare animate și bannere de profil';

  @override
  String get premiumPerkEarlyAccess => 'Acces timpuriu la funcții noi';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Până la 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly sau $yearly';
  }

  @override
  String get storePlutoniumMonthSuffix => '/lună';

  @override
  String get storePlutoniumYearSuffix => '/an';

  @override
  String get storePlutoniumPriceOr => 'sau';

  @override
  String get storePlutoniumEmojiTitle => 'Emoji-urile tale, peste tot';

  @override
  String get storePlutoniumEmojiBody =>
      'Adu emojiuri și stickere personalizate din oricare dintre comunitățile tale în fiecare conversație și comunitate în care te afli.';

  @override
  String get storePlutoniumProfileTitle => 'Un profil care iese în evidență';

  @override
  String get storePlutoniumProfileBody =>
      'Obține un avatar și un banner animate, o insignă de abonat, eticheta din patru cifre pe care o vrei după numele de utilizator* și un profil separat pentru fiecare comunitate.';

  @override
  String get storePlutoniumFilesTitle => 'Trimite fișiere de până la 500 MB';

  @override
  String get storePlutoniumFilesBody =>
      'Distribuie videoclipuri integrale și fișiere mari fără să le micșorezi mai întâi. Conturile gratuite pot trimite până la 25 MB.';

  @override
  String get storePlutoniumStreamTitle => 'Transmite în 4K la 60 FPS';

  @override
  String get storePlutoniumStreamBody =>
      'Partajează-ți ecranul sau camera în rezoluție de până la 4K la 60 de cadre pe secundă. Conturile gratuite transmit în rezoluție de până la 720p la 30.';

  @override
  String get storePlutoniumStreamTitleIos => 'Transmite la o calitate mai bună';

  @override
  String get storePlutoniumStreamBodyIos =>
      'Partajează ecranul sau camera la până la 1080p cu 60 de cadre pe secundă în aplicație și la până la 4K cu 60 în aplicația desktop. Conturile gratuite transmit la până la 720p cu 30.';

  @override
  String get storePlutoniumManageHeading => 'Abonamentul tău';

  @override
  String get storePlutoniumCompareTitle =>
      'Compară planul gratuit cu Plutonium';

  @override
  String get storePlutoniumCompareMobileNote =>
      'Nu toate aceste funcții sunt disponibile în aplicația mobilă. Unele sunt disponibile doar pe desktop.';

  @override
  String get storePlutoniumNotAvailable => 'Indisponibil';

  @override
  String get storePlutoniumAvailable => 'Disponibil';

  @override
  String get storePlutoniumCompareTag =>
      'Alege numărul din 4 cifre de după numele tău de utilizator*';

  @override
  String get storePlutoniumCompareProfile =>
      'Un profil separat pentru fiecare comunitate';

  @override
  String get storePlutoniumCompareBadge => 'Insigna de abonat din profilul tău';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Fundaluri pentru apeluri video pe care le poți salva';

  @override
  String get storePlutoniumCompareCommunities =>
      'Comunități la care te poți alătura';

  @override
  String get storePlutoniumCompareCharacters =>
      'Caractere într-un singur mesaj';

  @override
  String get storePlutoniumCompareBookmarks => 'Mesaje pe care le poți salva';

  @override
  String get storePlutoniumCompareUpload =>
      'Cel mai mare fișier pe care îl poți încărca';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'Elemente media pe care le poți salva pentru mai târziu';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Folosește emoji animate în mesaje';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Folosește emojiuri și stickere personalizate în orice comunitate';

  @override
  String get storePlutoniumCompareVideo =>
      'Calitatea apelurilor video și a partajării ecranului';

  @override
  String get storePlutoniumCompareAvatar => 'Avatar animat și banner de profil';

  @override
  String get storePlutoniumCompareEarlyAccess =>
      'Acces timpuriu la funcții noi';

  @override
  String get storePlutoniumCompareThemes =>
      'Teme personalizate pentru aplicație';

  @override
  String get storePlutoniumVideoFree => 'Până la 720p la 30 FPS';

  @override
  String get storePlutoniumVideoPlutonium => 'Până la 4K la 60 FPS';

  @override
  String get storePlutoniumVideoPlutoniumIos =>
      'Până la 1080p la 60 FPS în aplicație, până la 4K la 60 FPS pe desktop';

  @override
  String get storePlutoniumTagFootnote =>
      'Poți alege doar un tag pe care nimeni altcineva cu același nume de utilizator nu-l are deja. Numele de utilizator nu sunt sensibile la majuscule, așa că Mina#4821 și mina#4821 sunt considerate la fel. Tagul #0000 este rezervat membrilor Fluxer Visionary.';

  @override
  String get storePlutoniumTagFootnoteIos =>
      'Poți alege doar o etichetă pe care nu o mai are nimeni cu același nume de utilizator. Numele de utilizator nu țin cont de majuscule, așa că Mina#4821 și mina#4821 sunt considerate la fel.';

  @override
  String get storePlutoniumLearnVisionary => 'Află mai multe despre Visionary.';

  @override
  String get storePlutoniumDonatePrompt =>
      'Vrei doar să susții dezvoltarea open source a Fluxer? ';

  @override
  String get storePlutoniumDonateLink => 'Donează în schimb.';

  @override
  String get storePlutoniumHighlightsLead =>
      'Abonarea finanțează Fluxer și deblochează';

  @override
  String get storePlutoniumHighlightEmoji =>
      'Emoji și stickere personalizate în orice chat';

  @override
  String get storePlutoniumHighlightProfile =>
      'Profil animat, insignă și număr personalizat din 4 cifre';

  @override
  String get storePlutoniumHighlightFiles => 'Încărcări de până la 500 MB';

  @override
  String get storePlutoniumHighlightMessages =>
      'Trimite mesaje de până la 4.000 de caractere';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Un profil separat pentru fiecare comunitate';

  @override
  String get storePlutoniumHighlightsMore => 'Și multe altele';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Se reînnoiește automat prin Google Play până la anulare.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Se reînnoiește automat prin App Store până la anulare.';

  @override
  String get storePlutoniumAppleEula =>
      'Termenii de utilizare standard ai Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Restaurează achizițiile';

  @override
  String get storePlutoniumRestoreDone =>
      'Abonamentul tău Plutonium a fost restaurat.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Nu există niciun abonament Plutonium de restaurat pentru acest Apple Account.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Nu am putut restaura achizițiile. Încearcă din nou peste o clipă.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Ai deja un abonament Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account de pe acest dispozitiv plătește deja Plutonium pentru un alt cont Fluxer.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium nu a fost adăugat';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store a confirmat achiziția, dar Plutonium nu a putut fi adăugat în acest cont. Atinge „Restaurează achizițiile” pentru a încerca din nou sau contactează asistența dacă tot nu funcționează.';

  @override
  String storePlutoniumSavePercent(int percent) {
    return 'Economisește $percent%';
  }

  @override
  String get storePlutoniumWaiting =>
      'Achiziție primită. Plutonium va apărea aici odată ce se activează.';

  @override
  String get storePlutoniumApprovalPending =>
      'Achiziția ta așteaptă aprobarea. Plutonium este adăugat în contul tău după ce este aprobată.';

  @override
  String get storePlutoniumLoadFailed =>
      'Nu am putut încărca planurile Plutonium. Verifică-ți conexiunea și încearcă din nou.';

  @override
  String get storePlutoniumRetry => 'Încearcă din nou';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary include deja acces permanent, așa că nu este necesar un abonament recurent.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Panou de confidențialitate';

  @override
  String get userSettingsNavAuthorizedApps => 'Aplicații autorizate';

  @override
  String get userSettingsNavBlockedUsers => 'Utilizatori blocați';

  @override
  String get userSettingsNavLinkedDevices => 'Dispozitive conectate';

  @override
  String get userSettingsNavConnections => 'Conexiuni';

  @override
  String get userSettingsNavLookAndFeel => 'Aspect';

  @override
  String get userSettingsNavAccessibility => 'Accesibilitate';

  @override
  String get userSettingsNavChat => 'Chat';

  @override
  String get userSettingsNavAudioAndVideo => 'Audio și video';

  @override
  String get userSettingsNavShortcuts => 'Comenzi rapide';

  @override
  String get audioAndVideoAudioSectionTitle => 'Audio';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Configurează microfonul, difuzoarele și procesarea vocii.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Configurează calitatea camerei tale și a partajării ecranului.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => 'Comportament în apel';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Controlează solicitările de confirmare în timpul apelurilor vocale și video.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Dispozitiv de intrare';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Dispozitiv de ieșire';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'Implicit';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Folosește difuzorul';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Când este dezactivat, sunetul se redă prin receptor sau prin căștile conectate.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Volum de intrare';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Volum ieșire';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Procesarea vocii';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Voce focalizată';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Recomandat. Îți curăță sunetul microfonului pentru o voce clară.';

  @override
  String get audioAndVideoDirectInputLabel => 'Intrare directă';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Trimite sunetul tău nemodificat. Cel mai bine dacă folosești software audio extern.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Personalizat';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Ajustează manual fiecare setare: suprimarea zgomotului, anularea ecoului și amplificarea.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle =>
      'Suprimarea zgomotului';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Niciuna';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Anulare ecou';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Control automat al amplificării';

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
  String get audioAndVideoMicTestSectionTitle => 'Test microfon';

  @override
  String get audioAndVideoMicTestStartLabel => 'Pornește testul microfonului';

  @override
  String get audioAndVideoMicTestStopLabel => 'Oprește testul microfonului';

  @override
  String get audioAndVideoCameraLabel => 'Cameră';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Oglindește camera';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Calitatea camerei';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Calitatea partajării ecranului';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Rată de cadre';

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
      'Nu mă mai întreba când îmi ascund camera';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Nu mă mai întreba când îmi ascund partajarea ecranului';

  @override
  String get userSettingsNavNotifications => 'Notificări';

  @override
  String get notificationsGeneralSectionTitle => 'General';

  @override
  String get notificationsEnableNotificationsLabel => 'Activează notificările';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Primești notificări când îți sosesc mesaje. S-ar putea să fie nevoie să permiți notificările pentru $productName în setările dispozitivului. Pentru controlul pe canal sau pe comunitate, deschide setările de notificare din meniul unei comunități.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Activează notificările pe desktop';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Folosește centrul de notificări al sistemului de operare. Pentru control la nivel de canal/comunitate, dă clic dreapta pe o pictogramă de comunitate și deschide setările de notificare.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Timp de inactivitate pentru notificările push';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName evită trimiterea de notificări push către dispozitivele tale mobile când ești la calculator. Alege cât timp trebuie să fii inactiv pe desktop înainte de a primi notificări push.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minut';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minute';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Preferințe mențiuni';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Preferință pentru mențiuni la răspuns';

  @override
  String get notificationsMentionNoPreferenceName => 'Fără preferință';

  @override
  String get notificationsMentionNoPreferenceDescription =>
      'Respectă intenția expeditorului, fără avertisment când activează mențiunea @';

  @override
  String get notificationsMentionPreferMentionName => 'Cu @mențiune';

  @override
  String get notificationsMentionPreferMentionDescription =>
      'Implicit, răspunsurile te @menționează, iar expeditorul este avertizat dacă dezactivează opțiunea';

  @override
  String get notificationsMentionPreferNoMentionName => 'Fără @mențiune';

  @override
  String get notificationsMentionPreferNoMentionDescription =>
      'Implicit, răspunsurile omit @mențiunea, iar expeditorul este avertizat dacă o activează';

  @override
  String get notificationsTtsSectionTitle => 'Notificări text în vorbire';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Activează redarea vocală /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Permite ca /tts să-ți citească mesajul cu voce tare. Dezactivarea setării păstrează aceste comenzi ca text obișnuit.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Ajustează viteza de redare în ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Accesibilitate';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Nararea automată a mesajelor';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Convertește conținutul primit în vorbire, indiferent dacă provine de la /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Fiecare canal';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Fiecare mesaj primit va fi citit, indiferent de canalul deschis.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Doar canalul activ';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Narează doar canalul pe care îl vizualizezi. Narațiunea te însoțește între canale.';

  @override
  String get notificationsTtsModeNeverName => 'Niciodată automat';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Nu se aude nimic decât dacă cineva rulează manual /tts.';

  @override
  String get notificationsTtsModeAriaLabel =>
      'Citește toate mesajele cu voce tare';

  @override
  String get notificationsSoundsSectionTitle => 'Sunete';

  @override
  String get notificationsMasterVolumeLabel => 'Volum principal';

  @override
  String get notificationsMasterVolumeDescription =>
      'Setează nivelul pentru fiecare efect sonor. Suprascrierile individuale ale sunetelor ignoră această setare.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Resetează volumul la valoarea implicită';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Dezactivează toate sunetele de notificare';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Setările tale existente pentru sunetul notificărilor vor fi păstrate.';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Afișează mai multe efecte sonore';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Afișează mai puține efecte sonore';

  @override
  String get notificationsPreviewSound => 'Previzualizează sunetul';

  @override
  String get notificationsPerSoundVolumeTitle => 'Volum pentru fiecare sunet';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Setează volume personalizate pentru sunete individuale. Sunetele fără o setare personalizată vor urma volumul principal.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Setări personalizate active pentru volumul sunetelor: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Urmărește master • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Resetează $label la volumul principal';
  }

  @override
  String get notificationsResetAllOverrides =>
      'Resetează toate setările personalizate';

  @override
  String notificationsMuteSound(String label) {
    return 'Dezactivează sunetul pentru $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Activează sunetul pentru $label';
  }

  @override
  String get notificationsSoundMessage =>
      'Notificări pentru mesajele comunității';

  @override
  String get notificationsSoundDirectMessage =>
      'Notificări pentru mesaje directe';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Notificări pentru mesajele din canalul curent';

  @override
  String get notificationsSoundMute => 'Dezactivare microfon';

  @override
  String get notificationsSoundUnmute => 'Activare microfon';

  @override
  String get notificationsSoundDeaf => 'Dezactivare sunet';

  @override
  String get notificationsSoundUndeaf => 'Activare sunet';

  @override
  String get notificationsSoundUserJoin => 'Utilizatorul intră pe canal';

  @override
  String get notificationsSoundUserLeave => 'Utilizatorul părăsește canalul';

  @override
  String get notificationsSoundUserMove => 'Utilizatorul a mutat canalul';

  @override
  String get notificationsSoundViewerJoin =>
      'Spectatorul se alătură transmisiunii';

  @override
  String get notificationsSoundViewerLeave =>
      'Spectatorul părăsește transmisiunea';

  @override
  String get notificationsSoundVoiceDisconnect => 'Voce deconectată';

  @override
  String get notificationsSoundIncomingRing => 'Apel primit';

  @override
  String get notificationsSoundCameraOn => 'Cameră pornită';

  @override
  String get notificationsSoundCameraOff => 'Cameră oprită';

  @override
  String get notificationsSoundScreenShareStart => 'Pornire partajare ecran';

  @override
  String get notificationsSoundScreenShareStop => 'Oprire partajare ecran';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Nu am putut actualiza timpul de expirare al notificărilor push. Încearcă din nou.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Nu am putut actualiza preferința pentru mențiuni. Încearcă din nou.';

  @override
  String get notificationsPermissionDeniedTitle => 'Notificări blocate';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Nu am putut activa notificările. Permite permisiunea de notificare pentru a continua.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Furnizor push';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Distribuitor';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Neselectat';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Alege distribuitorul';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Schimbă distribuitorul push';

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
  String get notificationsPushDeliveryRelayLabel => 'Releu Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'În uz';

  @override
  String get notificationsPushDeliveryRelayOff => 'Dezactivat';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Nefolosit';

  @override
  String get notificationsPushRelaySectionTitle => 'Releu de notificări push';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider livrează notificări push doar prin propriul serviciu, așa că notificările pentru acest dispozitiv trec prin releul Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Folosește releul push Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Dacă dezactivezi asta, înregistrarea push a acestui dispozitiv este eliminată, iar dispozitivul nu mai primește notificări push.';

  @override
  String get pushRelayConsentTitle => 'Releu de notificări push';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider livrează notificări push doar prin propriul serviciu, așa că notificările pentru acest dispozitiv trec prin releul Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Acceptă ';

  @override
  String get pushRelayConsentNoticeLink =>
      'nota de confidențialitate a releului push';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' pentru a activa notificările push pe acest dispozitiv. Trebuie să accepți o singură dată per dispozitiv.';

  @override
  String get pushRelayConsentAgree => 'Acceptă și continuă';

  @override
  String get pushRelayConsentDecline => 'Nu acum';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Limbă și timp';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Limba interfeței';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Alege limba folosită în aplicație';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Format oră';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Alege cum sunt afișate orele în aplicație';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Selectare format oră';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automat';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 ore';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 ore';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Formatul orei pentru limba aplicației: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Formatul orei din sistem: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Folosește setările regionale ale sistemului pentru formatul orei';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Nu s-a putut actualiza formatul orei';

  @override
  String get userSettingsNavDefaultApps => 'Aplicații implicite';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Browser web';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Alege ce browser se deschide când apeși pe un link.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Dacă o aplicație este instalată pentru un site, linkurile se vor deschide mai întâi în acea aplicație.';

  @override
  String get defaultAppsWebBrowserInApp => 'Browser în aplicație';

  @override
  String get defaultAppsWebBrowserExternal => 'Browser extern';

  @override
  String get userSettingsNavAppIcon => 'Pictograma aplicației';

  @override
  String get appIconSectionTitle => 'Pictograma aplicației';

  @override
  String get appIconSectionDescription =>
      'Alege ce pictogramă apare pe ecranul tău principal.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Alege pictograma care apare pe ecranul de pornire. Schimbarea pictogramei repornește aplicația.';

  @override
  String get appIconAndroidChangeTitle => 'Schimbi pictograma aplicației?';

  @override
  String appIconAndroidChangeDescription(String productName) {
    return '$productName will restart to apply the new home screen icon.';
  }

  @override
  String get appIconAndroidChangeConfirm => 'Schimbă pictograma';

  @override
  String get appIconOptionDefault => 'Implicit';

  @override
  String get appIconOptionStarfield => 'Câmp stelar';

  @override
  String get appIconOptionSweden => 'Suedia';

  @override
  String get appIconOptionGreyscale => 'Tonuri de gri';

  @override
  String get appIconOptionRainbow => 'Curcubeu';

  @override
  String get appIconOptionWaves => 'Valuri';

  @override
  String get appIconOptionChromaticAberration => 'Aberație cromatică';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalist';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Brutalist în tonuri de gri';

  @override
  String get appIconUnsupported =>
      'Schimbarea pictogramei aplicației nu este disponibilă pe acest dispozitiv.';

  @override
  String get userSettingsNavAdvanced => 'Avansat';

  @override
  String get advancedPerformanceReportingTitle => 'Raportare performanță';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Share crash and performance data to help fix bugs in this app. This is off by default.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Trimite rapoarte de blocare și performanță';

  @override
  String get advancedCrashReportingDescription =>
      'Reports go to the error tracker this build was set up with, even when you\'re signed in to another instance. They\'re linked to a random ID for this install and don\'t include your account ID, instance names or message content.';

  @override
  String get observabilityReportingConsentTitle =>
      'Ajută la remedierea blocărilor';

  @override
  String get observabilityReportingConsentSubtitle =>
      'The app closed unexpectedly. Sending a crash report helps us find and fix the problem faster.';

  @override
  String get observabilityReportingConsentBody =>
      'Reports include crash logs, errors, performance data, network request timings and the screens and taps that led up to a problem, linked to a random ID for this install. They never include message content, and they go only to the error tracker this build was set up with. You can turn this off at any time.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Ca să activezi mai târziu, deschide Setări → Avansat → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree =>
      'Trimite rapoarte de blocare';

  @override
  String get observabilityReportingConsentDecline => 'Nu mă mai întreba';

  @override
  String get observabilityReportingConsentNotNow => 'Nu acum';

  @override
  String get advancedSettingsConfigure => 'Configurează';

  @override
  String get advancedSettingsCategoryPrivacy => 'Confidențialitate';

  @override
  String get advancedSettingsCategoryAppearance => 'Aspect';

  @override
  String get advancedSettingsCategoryAccessibility => 'Accesibilitate';

  @override
  String get advancedSettingsCategoryChat => 'Chat';

  @override
  String get advancedSettingsCategoryMedia => 'Media';

  @override
  String get advancedSettingsCategoryVoice => 'Vocal';

  @override
  String get advancedSettingsCategoryDeveloper => 'Dezvoltator';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Activează selectarea textului';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Permite selectarea textului în aplicație';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Activează miniaturile pentru navigarea în videoclipuri';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Miniatură sau cadru live în timpul derulării video';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Feedback haptic';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Feedback de vibrații pentru atingeri și acțiuni. Nu se va sincroniza pe alte dispozitive.';

  @override
  String get advancedSettingShowNekoLabel => 'Afișează Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Pisica Neko care îți urmărește cursorul';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Afișează Neko la intrarea de chat';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Animație de zoom la pornire';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Micșorează logo-ul la ieșirea din ecranul de pornire';

  @override
  String get advancedSettingSplashQuotesLabel => 'Citate pe ecranul de pornire';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Afișează un citat aleatoriu pe ecranul de pornire. Nu se sincronizează între dispozitive.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Indicații de tastatură';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Indicații pentru comenzile rapide de la tastatură în tooltip-uri';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Activează favoritele';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Afișează favoritele în toată aplicația';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Comportamentul la intrarea în canalul vocal';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Confirmare sau dublu clic pentru a intra în canalele vocale ale comunităților';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Solicită dublu clic pentru a te alătura canalelor vocale';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Confirmă înainte de a te alătura canalelor vocale';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Trimite automat GIF-urile când sunt selectate';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Trimite automat GIF-uri din selector, fără confirmare';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'Salvează GIF-urile favorite ca media salvată';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'Alege cum sunt stocate GIF-urile marcate ca favorite';

  @override
  String get advancedSettingMediaButtonsLabel => 'Butoane media';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Personalizează ce butoane și indicatori apar pe atașamentele media și pe încorporări';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Încarcă atașamente înainte de a trimite';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Începe încărcarea atașamentelor imediat ce sunt adăugate în câmpul de mesaj';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Elimină parametrii de urmărire din URL-uri';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Elimină automat parametrii de urmărire din URL-urile mesajelor pe care le trimiți';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Acordă încredere tuturor linkurilor externe';

  @override
  String get advancedSettingSearchEnginesLabel => 'Motoare de căutare';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Configurează motoarele de căutare utilizate pentru textul selectat';

  @override
  String get advancedSettingTranslatorsLabel => 'Traducători';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Configurează furnizorii de traducere utilizați pentru textul selectat';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Căutare inversă a imaginii';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Furnizori pentru căutarea inversă a imaginilor';

  @override
  String get advancedSettingMessageActionBarLabel => 'Bară de acțiuni mesaje';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Personalizează bara de acțiuni care apare la trecerea cu mouse-ul peste mesaje';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Completare automată expresii';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Alege ce apare când tastezi două puncte în câmpul de mesaj';

  @override
  String get advancedSettingInputButtonsLabel =>
      'Butoane de introducere a mesajului';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Alege ce butoane apar în câmpul de mesaj';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Derulează în jos la trimiterea unui mesaj';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Alege cum se derulează conversația după ce trimiți un mesaj';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Omitere confirmare „Marchează tot ca citit”';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Marchează imediat toate canalele necitite din inbox ca fiind citite, fără a cere confirmare';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Ascunde implicit canalele puse pe silențios';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Ascunde canalele puse pe silențios din barele laterale ale comunităților';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Afișează indicatorul GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Afișează indicatorul de expirare a atașamentelor';

  @override
  String get advancedSettingShowMediaDeleteLabel =>
      'Afișează butonul de ștergere';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Afișează butonul de descărcare';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Afișează butonul de favorite';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Afișează butonul de suprimare a încorporărilor';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Afișează bara de acțiuni a mesajelor';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Afișează doar butonul \"Mai multe\"';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'Afișează reacții rapide';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Activează Shift pentru a extinde';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Afișează emoji implicite în completarea automată a expresiilor';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Afișează emoji personalizate în completarea automată a expresiilor';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Afișează stickere în completarea automată a expresiilor';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'Afișează media salvată în completarea automată a expresiilor';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Afișează butonul GIF-uri';

  @override
  String get advancedSettingShowMediaButtonLabel => 'Afișează butonul media';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Afișează butonul de stickere';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Afișează butonul de emoji';

  @override
  String get advancedSettingShowSendButtonLabel =>
      'Afișează butonul de trimitere';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Afișează alerte pentru dispozitive noi';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Afișează o alertă când se conectează un dispozitiv audio nou';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Controale pentru volumul conexiunii';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Afișează glisoare de volum per dispozitiv pentru participanți în meniurile vocale';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Comportamentul previzualizării la partajarea ecranului';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Comportamentul previzualizării, al ferestrelor separate și al miniaturilor de stream';

  @override
  String get advancedSettingScreenShareCodecLabel => 'Codec partajare ecran';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Codec video pentru partajarea ecranului';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automat (recomandat)';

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
      'Întrerupe previzualizarea partajării ecranului în fundal';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Ascunde miniatura de previzualizare a streamului meu';

  @override
  String get advancedSettingDeveloperModeLabel => 'Activează modul dezvoltator';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Activează modul dezvoltator';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Motor de căutare implicit';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Alege motorul de căutare folosit implicit la căutarea textului selectat.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Motoare de căutare încorporate';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Activează sau dezactivează motoarele de căutare încorporate. Motoarele activate apar în meniul contextual al mesajelor atunci când este selectat text.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Motoare de căutare personalizate';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Adaugă propriile motoare de căutare cu un model URL personalizat. Folosește „$query” ca placeholder pentru textul căutării.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Adaugă motor de căutare';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Activează cel puțin un motor de căutare de mai jos.';

  @override
  String get advancedSettingRemoveSearchEngineLabel =>
      'Elimină motorul de căutare';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Traducător implicit';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Alege traducătorul folosit implicit la traducerea textului selectat.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel =>
      'Traducători încorporați';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Activează sau dezactivează traducătorii încorporați. Traducătorii activați apar în meniul contextual al mesajelor când este selectat text.';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'Traducători personalizați';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Adaugă propriile traducătoare cu un model URL personalizat. Folosește „$query” ca placeholder pentru textul de tradus.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Adaugă traducător';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Activează cel puțin un traducător de mai jos.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Elimină traducătorul';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Căutare inversă implicită a imaginii';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Alege serviciul de căutare inversă a imaginilor folosit implicit la căutarea unei imagini.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Căutare inversă a imaginii încorporată';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Activează sau dezactivează furnizorii încorporați de căutare inversă a imaginilor. Furnizorii activați apar în opțiunile imaginilor.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Căutare inversă personalizată a imaginii';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Adaugă propriii furnizori de căutare inversă de imagini cu un model URL personalizat. Folosește \'$url\' ca placeholder pentru URL-ul imaginii.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Adaugă căutare inversă a imaginii';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Caută cu $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Traduce cu $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Activează cel puțin un furnizor de căutare inversă a imaginii de mai jos.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Elimină căutarea inversă a imaginii';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Adaugă motor de căutare';

  @override
  String get advancedSettingEditSearchEngineTitle =>
      'Editează motorul de căutare';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Adaugă furnizor de traduceri';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Editează furnizorul de traduceri';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Adaugă motor de căutare inversă a imaginii';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Editează motorul de căutare inversă a imaginii';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Nume';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Model URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Motorul meu de căutare';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Traducătorul meu';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Căutarea mea inversă de imagini';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Folosește \'$query\' unde ar trebui inserat textul căutării.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Folosește \'$query\' unde ar trebui inserat textul de tradus.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Folosește \'$url\' unde ar trebui inserat URL-ul imaginii.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired =>
      'Numele este obligatoriu.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Modelul URL este obligatoriu.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Modelul URL trebuie să conțină placeholder-ul „$query”.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Modelul URL trebuie să conțină placeholder-ul „$url”.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Modelul URL trebuie să fie un URL valid.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Adaugă';

  @override
  String get advancedSettingEditSearchProviderAction => 'Editează';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Elimină';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Ești sigur că vrei să elimini $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Aplicații';

  @override
  String get userSettingsNavAppLogs => 'Jurnale aplicație';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Politica de confidențialitate a aplicației Fluxer';

  @override
  String get userSettingsTitle => 'Setări';

  @override
  String get userSettingsCopyAppInfo => 'Copiază informațiile aplicației';

  @override
  String get userSettingsNavDeveloperTools => 'Instrumente pentru dezvoltatori';

  @override
  String get userSettingsNavLimitsConfig => 'Config. limite';

  @override
  String get userSettingsNavFeatureFlags => 'Drapele funcționalități';

  @override
  String get userSettingsNavHelp => 'Ajutor și asistență';

  @override
  String get userSettingsNavWhatsNew => 'Noutăți';

  @override
  String get userSettingsJoinFluxerLabs => 'Alătură-te Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Trimite feedback';

  @override
  String get userSettingsNavAppLicenses => 'Licențe aplicație';

  @override
  String get userSettingsAppLicensesDescription =>
      'Software open-source utilizat de această aplicație. Această aplicație este construită cu Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Nu am putut încărca licențele aplicației.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licențe',
      one: '$count licență',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Deconectare';

  @override
  String get userSettingsLogOutConfirmTitle => 'Deconectare?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Te poți conecta oricând din nou.';

  @override
  String get quickSwitcherTabSearch => 'Căutare';

  @override
  String get quickSwitcherTabFriends => 'Prieteni';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Caută canale, persoane sau comunități';

  @override
  String get quickSwitcherSearchFriends => 'Caută prieteni';

  @override
  String get quickSwitcherNoMatchesFound => 'Niciun rezultat găsit';

  @override
  String get quickSwitcherEmptyHint =>
      'Încearcă un alt nume sau folosește prefixele @ / # / ! / * pentru a filtra rezultatele.';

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
  String get quickSwitcherSectionPeople => 'Persoane';

  @override
  String get quickSwitcherSectionGroupMessages => 'Mesaje de grup';

  @override
  String get quickSwitcherSectionTextChannels => 'Canale text';

  @override
  String get quickSwitcherSectionThreads => 'Fire de discuție';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Canale vocale';

  @override
  String get quickSwitcherSectionCommunities => 'Comunități';

  @override
  String get quickSwitcherSectionSettings => 'Setări';

  @override
  String get quickSwitcherHomeLabel => 'Acasă';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Mesaje directe';

  @override
  String get quickSwitcherFavoritesLabel => 'Favorite';

  @override
  String get quickSwitcherUserSettingsLabel => 'Setări utilizator';

  @override
  String get quickSwitcherNotificationsLabel => 'Notificări';

  @override
  String get quickSwitcherBookmarksLabel => 'Mesaje salvate';

  @override
  String get savedMessagesEmptyTitle => 'Niciun mesaj salvat';

  @override
  String get savedMessagesEmptyBody =>
      'Salvează mesajele ca să le regăsești mai târziu.';

  @override
  String get savedMessagesEndBody => 'Nu mai sunt alte elemente de afișat.';

  @override
  String get savedMessagesRemoveTooltip => 'Elimină din mesaje salvate';

  @override
  String get savedMessagesAddedToast => 'Adăugat la mesaje salvate';

  @override
  String get savedMessagesRemovedToast => 'Eliminat din mesaje salvate';

  @override
  String get quickSwitcherMentionsLabel => 'Mențiuni';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Încă nu ai prieteni';

  @override
  String get quickSwitcherFriendsEmptyHint =>
      'Adaugă un prieten pentru a începe.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Niciun prieten nu corespunde căutării';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Încearcă un alt nume.';

  @override
  String get quickSwitcherSearchAliasUser => 'Utilizator';

  @override
  String get quickSwitcherSearchAliasYou => 'Tu';

  @override
  String get quickSwitcherSearchAliasDm => 'DM';

  @override
  String get quickSwitcherSearchAliasDms => 'Conversații';

  @override
  String get quickSwitcherSearchAliasMessages => 'Mesaje';

  @override
  String get quickSwitcherSearchAliasFav => 'Favorite';

  @override
  String get quickSwitcherSearchAliasStarred => 'Favorite';

  @override
  String get quickSwitcherSearchAliasInbox => 'Mesaje primite';

  @override
  String get quickSwitcherSearchAliasSaved => 'Salvat';

  @override
  String get uiClose => 'Închide';

  @override
  String get chatJumpToBottom => 'Mergi la ultimul mesaj';

  @override
  String get chatUnreadDividerNew => 'Nou';

  @override
  String get uiConfirm => 'Confirmă';

  @override
  String get uiUnderstood => 'Am înțeles';

  @override
  String get uiLoading => 'Se încarcă';

  @override
  String get uiSearch => 'Căutare';

  @override
  String get uiStartCall => 'Inițiază apelul';

  @override
  String get uiStartVideoCall => 'Inițiază apel video';

  @override
  String get uiPlay => 'Redă';

  @override
  String get uiPause => 'Pauză';

  @override
  String get uiDownload => 'Descarcă';

  @override
  String get uiMoreActions => 'Mai multe acțiuni';

  @override
  String get uiUnsavedChanges => 'Modificări nesalvate';

  @override
  String get uiReset => 'Resetare';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Deschide selectorul de culori';

  @override
  String get uiSelectPlaceholder => 'Selectează';

  @override
  String get uiSearchPlaceholder => 'Căutare';

  @override
  String get uiNoOptionsFound => 'Nu s-au găsit opțiuni';

  @override
  String get uiDismissNotification => 'Închide notificarea';

  @override
  String get uiColorPickerTitle => 'Selector de culori';

  @override
  String get mentionConfirmTitle => 'Menționezi pe toată lumea?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Aceasta va notifica $count membri. Continuați?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Aceasta va notifica $count membri online. Continuare?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Aceasta va notifica $count membri cu rolul $roleName. Continuați?';
  }

  @override
  String get mentionConfirmButton => 'Menționează';

  @override
  String get composerEmojiUnavailable => 'Nu poți folosi acel emoji aici.';

  @override
  String get instanceUrlLabel => 'URL instanță';

  @override
  String get instanceUrlPlaceholder => 'chat.example.org';

  @override
  String get instanceUrlHelper =>
      'Enter the exact address of the instance you want to use, such as chat.example.org or 203.0.113.5:8443.';

  @override
  String get resetToDefaultInstance => 'Reset to default instance';

  @override
  String get instanceConnect => 'Conectare';

  @override
  String get instanceConnecting => 'Se conectează…';

  @override
  String get instanceConnectFailed => 'Nu s-a putut conecta la instanță';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Nu am putut să mă conectez la $domain. Încearcă din nou.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Nu am putut citi configurația acestei instanțe. Verifică adresa și încearcă din nou.';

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
  String get instanceCompatibilityTitle => 'Nu poți folosi această instanță';

  @override
  String get instanceCompatibilityRetry => 'Încearcă din nou';

  @override
  String get instanceCompatibilityUpdateApp => 'Actualizează aplicația';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Verifică pagina de stare pentru noutăți.';

  @override
  String get instanceCompatibilityStatusPageLink => 'pagina de stare';

  @override
  String get recentInstances => 'Instanțe recente';

  @override
  String removeRecentInstance(String domain) {
    return 'Elimină $domain din instanțele recente';
  }

  @override
  String get instanceSheetTitle => 'Conectare la instanță';

  @override
  String get changeInstance => 'Schimbă';

  @override
  String get instanceConnectionRequired =>
      'Conectează-te la instanță pentru a te autentifica';

  @override
  String get guildNavbarDirectMessages => 'Mesaje directe';

  @override
  String get guildNavbarExploreDiscoverableCommunities =>
      'Explorează comunități';

  @override
  String get discoveryExplore => 'Explorează';

  @override
  String get discoveryExplorePublicCommunities => 'Explore comunități publice';

  @override
  String get discoveryListingSubheading =>
      'Vrei să-ți listezi comunitatea aici? Aplică dacă îndeplinești cerințele din setările comunității tale > Explorează.';

  @override
  String get discoverySearchCommunities => 'Caută comunități';

  @override
  String get discoveryFilterByLanguage => 'Filtrează după limbă';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Toate limbile';

  @override
  String get discoveryAllCategories => 'Toate';

  @override
  String get discoveryCategoryGaming => 'Jocuri';

  @override
  String get discoveryCategoryMusic => 'Muzică';

  @override
  String get discoveryCategoryEntertainment => 'Divertisment';

  @override
  String get discoveryCategoryEducation => 'Educație';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Știință și tehnologie';

  @override
  String get discoveryCategoryContentCreator => 'Creator de conținut';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime și manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Filme și TV';

  @override
  String get discoveryCategoryOther => 'Altele';

  @override
  String get discoveryNoCommunitiesMatch =>
      'Nicio comunitate nu se potrivește.';

  @override
  String get discoveryJoinCommunity => 'Alătură-te comunității';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Alăturat';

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
      other: '$countString membri',
      one: '$countString membru',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Fără descriere.';

  @override
  String get discoveryCommunities => 'Comunități';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Nu te-ai putut alătura acestei comunități';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Ceva nu a mers bine. Te rugăm să încerci din nou mai târziu.';

  @override
  String get discoveryJoinErrorFullTitle => 'Această comunitate este plină';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Această comunitate a atins limita de membri, așa că nu te poți alătura acum.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Ai atins limita de comunități';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Ai atins numărul maxim de comunități. Părăsește una și încearcă din nou.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Nu te poți alătura acestei comunități';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Ai interdicție în această comunitate.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Această comunitate nu mai este disponibilă';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Este posibil să fi părăsit secțiunea „Explorează” sau să fi dezactivat înscrierile noi. Reîmprospătează pagina și nu o vei mai vedea.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Mergi prea repede';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Te rugăm să aștepți un moment și să încerci din nou.';

  @override
  String get guildNavbarAddCommunity => 'Adaugă o comunitate';

  @override
  String get guildNavbarHelp => 'Ajutor';

  @override
  String get scrollIndicatorNew => 'Nou';

  @override
  String get scrollIndicatorNewMessages => 'Mesaje noi';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Restrânge $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'selectat';

  @override
  String get guildNavbarGuildUnread => 'necitite';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mențiuni',
      one: '$count mențiune',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'pe silențios';

  @override
  String get authShowPassword => 'Afișează parola';

  @override
  String get authHidePassword => 'Ascunde parola';

  @override
  String get authCheckStillWorking => 'Încă procesăm…';

  @override
  String get authVerificationFailed =>
      'Verificarea nu a putut fi finalizată. Încearcă din nou.';

  @override
  String get chatLoadingMessages => 'Se încarcă mesajele';

  @override
  String get friendsMessageFriend => 'Trimite mesaj';

  @override
  String get friendsFriendActions => 'Acțiuni prieten';

  @override
  String get friendsAcceptRequest => 'Acceptă cererea de prietenie';

  @override
  String get friendsDeclineRequest => 'Respinge cererea de prietenie';

  @override
  String get friendsCancelRequest => 'Anulează cererea de prietenie';

  @override
  String get friendsOpenInbox => 'Mesaje primite';

  @override
  String get friendsPageTitle => 'Prietenii mei';

  @override
  String get friendsActiveNowTitle => 'Activi acum';

  @override
  String get friendsActiveNowEmptyTitle => 'E liniște acum...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Când prietenii sunt activi în canalele vocale, activitatea lor va apărea aici.';

  @override
  String get friendsTabOnline => 'Conectat';

  @override
  String get friendsTabAll => 'Toate';

  @override
  String get friendsTabPending => 'În așteptare';

  @override
  String get friendsTabBlocked => 'Blocați';

  @override
  String get friendsSearchOnline => 'Caută prieteni online';

  @override
  String get friendsSearchAll => 'Caută prieteni';

  @override
  String get friendsSearchPending => 'Caută cereri în așteptare';

  @override
  String get friendsSearchBlocked => 'Caută utilizatori blocați';

  @override
  String get friendsEmptySearchTitle => 'Niciun prieten nu corespunde căutării';

  @override
  String get friendsEmptySearchBody =>
      'Încearcă un alt nume sau verifică ortografia.';

  @override
  String get friendsEmptyOnlineTitle => 'Niciun prieten conectat';

  @override
  String get friendsEmptyOnlineBody =>
      'Când vor fi online, vor apărea chiar aici.';

  @override
  String get friendsEmptyAllTitle => 'Încă nu ai prieteni';

  @override
  String get friendsEmptyAllBody =>
      'Acolo unde mergem, avem nevoie de mai mulți prieteni.';

  @override
  String get friendsEmptyPendingTitle => 'Nicio cerere în așteptare';

  @override
  String get friendsEmptyPendingBody =>
      'Solicitările de prietenie în așteptare apar aici.';

  @override
  String get friendsEmptyBlockedBody => 'Nu ai blocat pe nimeni.';

  @override
  String get friendsOutgoingStatus => 'Cerere de prietenie trimisă';

  @override
  String get friendsBlockedStatus => 'Blocat';

  @override
  String get profileRemoveFriend => 'Elimină prietenul';

  @override
  String get profileUnblockUser => 'Deblochează utilizatorul';

  @override
  String get profileAcceptFriendRequest => 'Acceptă cererea de prietenie';

  @override
  String get profileCancelFriendRequest => 'Anulează cererea de prietenie';

  @override
  String get profileSendFriendRequest => 'Adaugă prieten';

  @override
  String get accountOverflowMenu => 'Opțiuni cont';

  @override
  String get navHome => 'Acasă';

  @override
  String get navNotifications => 'Notificări';

  @override
  String get navYou => 'Tu';

  @override
  String get guildFolderSettingsTitle => 'Setări dosar';

  @override
  String get guildFolderNameLabel => 'Numele dosarului';

  @override
  String get guildFolderColorLabel => 'Culoare dosar';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Afișează pictograma când este restrâns';

  @override
  String get guildFolderIconLabel => 'Pictogramă dosar';

  @override
  String get guildFolderDelete => 'Șterge dosarul';

  @override
  String get guildFolderIconFolder => 'Dosar';

  @override
  String get guildFolderIconStar => 'Stea';

  @override
  String get guildFolderIconHeart => 'Inimă';

  @override
  String get guildFolderIconBookmark => 'Semn de carte';

  @override
  String get guildFolderIconGameController => 'Controler de joc';

  @override
  String get guildFolderIconShield => 'Scut';

  @override
  String get guildFolderIconMusicNote => 'Notă muzicală';

  @override
  String get guildFolderMarkAsRead => 'Marchează dosarul ca citit';

  @override
  String get guildBulkMuteCommunities => 'Pune comunitățile pe silențios';

  @override
  String get guildBulkUnmuteCommunities =>
      'Scoate comunitățile de pe silențios';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Setări notificări comunitate';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Setări de confidențialitate pentru comunitate';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Permite @everyone și @here';

  @override
  String get guildBulkAllowRoleMentions => 'Permite menționarea rolurilor';

  @override
  String get guildBulkEnableMobilePush =>
      'Activează notificările push pe mobil';

  @override
  String get guildBulkDisableMobilePush =>
      'Dezactivează notificările push pe mobil';

  @override
  String get guildBulkAllowDirectMessages => 'Permite mesaje directe';

  @override
  String get guildBulkBlockDirectMessages => 'Blochează mesajele directe';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Permite mesaje directe de la boți';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Blochează mesajele directe de la boți';

  @override
  String get guildNavbarGroupDm => 'DM de grup';

  @override
  String get guildNavbarCreateChannel => 'Creează canal';

  @override
  String get guildNavbarChannelType => 'Tip canal';

  @override
  String get guildNavbarTextChannel => 'Canal text';

  @override
  String get guildNavbarTextChannelDescription =>
      'Trimite mesaje, imagini, GIF-uri și emoji';

  @override
  String get guildNavbarVoiceChannel => 'Canal vocal';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Petreceți timp împreună cu voce, video și partajare de ecran';

  @override
  String get guildNavbarLinkChannel => 'Canal legat';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Acces rapid la un site web sau o resursă externă';

  @override
  String get guildNavbarNameLabel => 'Nume';

  @override
  String get guildNavbarNewChannelHint => 'canal-nou';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://exemplu.ro';

  @override
  String get guildNavbarChannelTypeSelection => 'Selectare tip canal';

  @override
  String get guildNavbarPrivateChannel => 'Canal privat';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Doar membrii și rolurile selectate vor putea vedea acest canal.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Adaugă membri sau roluri';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Caută membri sau roluri';

  @override
  String get guildNavbarCreateCategory => 'Creează categorie';

  @override
  String get guildNavbarNewCategoryHint => 'Categorie nouă';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Invită prieteni în $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Destinatarii vor fi direcționați către #$channelName';
  }

  @override
  String get guildNavbarSearchFriends => 'Caută prieteni';

  @override
  String get guildNavbarNoFriendsYet => 'Încă nu ai prieteni';

  @override
  String get guildNavbarNoResults => 'Niciun rezultat';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Sau trimite un link de invitație unui prieten:';

  @override
  String get guildNavbarInviteLink => 'Link de invitație';

  @override
  String get guildNavbarCopy => 'Copiază';

  @override
  String get guildNavbarCopied => 'Copiat!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Linkul tău de invitație expiră în 7 zile.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Acest link de invitație nu expiră niciodată.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Linkul tău de invitație expiră în $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Editează linkul de invitație';

  @override
  String get guildNavbarInviteLinkSettings =>
      'Setări pentru linkul de invitație';

  @override
  String get guildNavbarExpireAfter => 'Expiră după';

  @override
  String get guildNavbarMaxUses => 'Număr maxim de utilizări';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Acordă apartenență temporară';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Membrii vor fi eliminați când devin offline, cu excepția cazului în care li se atribuie un rol';

  @override
  String get guildNavbarCreateNewLink => 'Creează un link nou';

  @override
  String get guildNavbarSent => 'Trimis';

  @override
  String get guildNavbarInvite => 'Invită';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Părăsește comunitatea';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Ești sigur că vrei să părăsești această comunitate? Nu vei mai putea vedea niciun mesaj.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Părăsește comunitatea';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Ștergi mesajele tale din această comunitate?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Șterge permanent toate mesajele pe care le-ai trimis aici, în toate canalele. Nu poate fi anulat.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Șterge-mi mesajele';

  @override
  String get guildNavbarDeletedYourMessages => 'Ai șters mesajele tale';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Nu s-au putut șterge mesajele tale';

  @override
  String get guildNavbarRemoveOverride => 'Elimină suprascrierea';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Dezactivat până la $formattedDate';
  }

  @override
  String get channelMutedHint => 'Sunet dezactivat';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Accesibil doar personalului $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Invitațiile sunt momentan întrerupte în această comunitate';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Invitațiile sunt întrerupte după un posibil raid';

  @override
  String get guildNavbarDurationNever => 'niciodată';

  @override
  String get guildNavbarDuration30Minutes => '30 de minute';

  @override
  String get guildNavbarDuration1Hour => '1 oră';

  @override
  String get guildNavbarDuration6Hours => '6 ore';

  @override
  String get guildNavbarDuration12Hours => '12 ore';

  @override
  String get guildNavbarDuration1Day => '1 zi';

  @override
  String get guildNavbarDuration7Days => '7 zile';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count secunde';
  }

  @override
  String get guildNavbarNever => 'Niciodată';

  @override
  String get guildNavbarNoLimit => 'Fără limită';

  @override
  String get guildNavbarOneUse => '1 utilizare';

  @override
  String guildNavbarUses(int count) {
    return '$count utilizări';
  }

  @override
  String get guildMenuMarkAsRead => 'Marchează ca citit';

  @override
  String get guildMenuInviteMembers => 'Invită membri';

  @override
  String get guildMenuCommunitySettings => 'Setări comunitate';

  @override
  String get guildMenuEditCommunityProfile => 'Editează profilul comunității';

  @override
  String get guildMenuUnmuteCommunity => 'Scoate comunitatea de pe silențios';

  @override
  String get guildMenuMuteCommunity => 'Pune comunitatea pe silențios';

  @override
  String get guildMenuHideMutedChannels => 'Ascunde canalele puse pe silențios';

  @override
  String get guildMenuDebugCommunity => 'Depanare comunitate';

  @override
  String get guildMenuCopyCommunityId => 'Copiază ID-ul comunității';

  @override
  String get guildMenuReportCommunity => 'Raportează comunitatea';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Până la $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'General';

  @override
  String get guildMenuSettingsRoles => 'Roluri și permisiuni';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Stickere';

  @override
  String get guildMenuSettingsSafetyModeration => 'Siguranță și moderare';

  @override
  String get guildMenuSettingsActivityLog => 'Jurnal de activitate';

  @override
  String get guildMenuSettingsWebhooks => 'Webhook-uri';

  @override
  String get guildMenuSettingsDiscovery => 'Explorează';

  @override
  String get guildMenuSettingsMembers => 'Membri';

  @override
  String get guildMenuSettingsInviteLinks => 'Invitații';

  @override
  String get guildMenuSettingsBans => 'Interdicții';

  @override
  String get guildMenuSettingsChannels => 'Canale';

  @override
  String get guildSettingsNoPermission =>
      'Nu ai permisiunea de a vizualiza această filă de setări.';

  @override
  String get guildSettingsOverviewIconTitle => 'Pictogramă';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banner';

  @override
  String get guildSettingsOverviewNameTitle => 'Nume';

  @override
  String get guildSettingsOverviewNameHint => 'Comunitatea mea minunată';

  @override
  String get guildSettingsCreateRole => 'Creează rol';

  @override
  String get guildSettingsRolesListTitle => 'Roluri';

  @override
  String get guildSettingsRolesNewRole => 'Rol nou';

  @override
  String get guildSettingsRolesDeleteRole => 'Șterge rolul';

  @override
  String get guildSettingsRolesBackToRoles => 'Înapoi la roluri';

  @override
  String get guildSettingsBackToSettings => 'Înapoi la setări';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Editează \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Configurează setările și permisiunile rolului';

  @override
  String get guildSettingsRolesDisplaySection => 'Afișare';

  @override
  String get guildSettingsRolesRoleName => 'Nume rol';

  @override
  String get guildSettingsRolesRoleColor => 'Culoarea rolului';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Introdu o culoare (hex, rgb(), hsl() sau nume) sau folosește selectorul.';

  @override
  String get guildSettingsRolesShowSeparately => 'Afișează acest rol separat';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Listează membrii cu acest rol în propria secțiune din lista de membri.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Permite menționări pentru acest rol';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Membrii cu permisiunea „$permission” pot menționa întotdeauna roluri, indiferent de această setare.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Pictograma rolului';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Încarcă o imagine sau alege un emoji. Lângă numele fiecărui membru apare pictograma celui mai înalt rol al său care are una.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Cel puțin $minimumSize, până la $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Încarcă pictograma rolului';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Pictograma actuală a rolului, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Pictograma actuală a rolului, imagine încărcată';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Alege emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Încarcă imaginea';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Elimină pictograma';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Pictogramele animate nu sunt acceptate. Folosește o imagine statică.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Acest tip de fișier nu este acceptat. Tipurile acceptate sunt $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Imaginea nu a putut fi încărcată. Încearcă alta.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Așa apar mesajele';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Pictograma rolului, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Decupează pictograma rolului';

  @override
  String get roleIconCropSave => 'Salvează pictograma';

  @override
  String get roleIconCropSkip => 'Omite decuparea';

  @override
  String get roleIconCropFailed =>
      'Decuparea pictogramei a eșuat. Încearcă din nou.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Trage pentru a repoziționa pictograma rolului și folosește rotița de derulare sau gestul de ciupire pentru a mări. Dimensiunea minimă recomandată este de $minimumWidth×$minimumHeight pixeli.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Folosește acest buton pentru a șterge rapid toate permisiunile.';

  @override
  String get guildSettingsRolesClearPermissions => 'Șterge permisiunile';

  @override
  String get guildSettingsRolesPermissionsSection => 'Permisiuni';

  @override
  String get guildSettingsRolesSearchPermissions => 'Caută permisiuni';

  @override
  String get guildSettingsRolesDenseLayout => 'Aspect compact';

  @override
  String get guildSettingsRolesComfyLayout => 'Aspect confortabil';

  @override
  String get guildSettingsRolesSingleColumn => 'O singură coloană';

  @override
  String get guildSettingsRolesTwoColumns => 'Două coloane';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Nu s-au găsit permisiuni';

  @override
  String get guildSettingsRolesHoistOrder => 'Ordine de afișare';

  @override
  String get guildSettingsRolesResetHoistOrder =>
      'Resetare la valorile implicite';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Trage rolurile pentru a personaliza ordinea în care apar în lista de membri.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Nu există roluri afișate separat. Activează „Afișează acest rol separat” pentru un rol ca să-l vezi aici.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Ai nevoie de permisiunea „$permission” pentru a edita aceste permisiuni';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Nu poți edita un rol egal sau superior celui mai înalt rol al tău';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Nu poți acorda o permisiune pe care nu o ai';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Nu poți elimina această permisiune, deoarece te-ar elimina și pe tine';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Roluri actualizate cu succes';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rol creat cu succes';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rol șters cu succes';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Ordinea de afișare a fost resetată la cea implicită';

  @override
  String get guildSettingsRolesNameRequiredTitle =>
      'Numele rolului este obligatoriu';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Dă un nume rolului înainte de a salva.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'Nu s-a putut crea rolul';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Nu s-au putut actualiza rolurile';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Nu s-a putut șterge rolul';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '„$name” nu a putut fi șters. Încearcă din nou.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Nu s-a putut reseta ordinea de afișare';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Încearcă din nou peste un moment.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Ești sigur că vrei să ștergi rolul $name? Membrii care au acest rol nu îl vor mai avea.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Întreaga comunitate';

  @override
  String get permissionCategoryMessagesMedia => 'Mesaje și media';

  @override
  String get permissionCategoryModeration => 'Moderare';

  @override
  String get permissionCategoryChannelAccess => 'Acces la canal';

  @override
  String get permissionCategoryChannelManagement => 'Gestionare canale';

  @override
  String get permissionCategoryAudioVideo => 'Audio și video';

  @override
  String get permissionAdministrator => 'Administrator';

  @override
  String get permissionAdministratorDescription =>
      'Acordă toate permisiunile și ocolește restricțiile canalului. Foarte sensibil.';

  @override
  String get permissionViewActivityLog => 'Vizualizează jurnalul de activitate';

  @override
  String get permissionViewActivityLogDescription =>
      'Citește jurnalul de activitate al comunității, cu modificări și acțiuni de moderare.';

  @override
  String get permissionManageCommunity => 'Gestionează comunitatea';

  @override
  String get permissionManageCommunityDescription =>
      'Editează setările globale, cum ar fi numele, descrierea și pictograma.';

  @override
  String get permissionManageRoles => 'Gestionează rolurile';

  @override
  String get permissionManageRolesDescription =>
      'Creează, editează sau șterge roluri sub rolul tău cel mai înalt. Permite, de asemenea, editarea suprascrierilor de permisiuni ale canalului.';

  @override
  String get permissionManageChannels => 'Gestionează canalele';

  @override
  String get permissionManageChannel => 'Gestionează canalul';

  @override
  String get permissionManageChannelDescription =>
      'Redenumește și editează setările acestui canal.';

  @override
  String get permissionManagePermissions => 'Gestionează permisiunile';

  @override
  String get permissionManagePermissionsDescription =>
      'Editează suprascrierile pentru roluri și membri în acest canal.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Creează, editează sau șterge webhook-uri pentru acest canal.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Vezi lista de membri a acestui canal.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Gestionează linkurile de invitație pentru acest canal.';

  @override
  String get permissionOverwriteDeny => 'Refuză';

  @override
  String get permissionOverwriteInherit => 'Neutru (moștenit)';

  @override
  String get permissionOverwriteAllow => 'Permite';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Folosește aceste butoane pentru a seta rapid toate permisiunile.';

  @override
  String get permissionManageChannelsDescription =>
      'Creează, editează sau șterge canale și categorii.';

  @override
  String get permissionKickMembers => 'Elimină membri';

  @override
  String get permissionBanMembers => 'Banează membri';

  @override
  String get permissionCreateInviteLinks => 'Creează linkuri de invitație';

  @override
  String get permissionChangeOwnNickname => 'Schimbă-ți propriul pseudonim';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Actualizează-ți propriul pseudonim.';

  @override
  String get permissionManageNicknames => 'Gestionează pseudonimele';

  @override
  String get permissionManageNicknamesDescription =>
      'Schimbă pseudonimele altor membri.';

  @override
  String get permissionCreateEmojiStickers => 'Creează emoji și stickere';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Încarcă emoji și stickere noi și gestionează-ți propriile creații.';

  @override
  String get permissionManageEmojiStickers => 'Gestionează emoji și stickere';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Editează sau șterge emoji și stickere create de alți membri.';

  @override
  String get permissionManageWebhooks => 'Gestionează webhook-urile';

  @override
  String get permissionManageWebhooksDescription =>
      'Creează, editează sau șterge webhook-uri.';

  @override
  String get permissionSendMessages => 'Trimite mesaje';

  @override
  String get permissionSendTtsMessages => 'Trimite mesaje TTS';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Trimite mesaje text-to-speech.';

  @override
  String get permissionManageMessages => 'Gestionează mesajele';

  @override
  String get permissionManageMessagesDescription =>
      'Șterge mesajele altor membri. Fixarea este controlată separat.';

  @override
  String get permissionPinMessages => 'Fixare mesaje';

  @override
  String get permissionEmbedLinks => 'Încorporează linkuri';

  @override
  String get permissionAttachFiles => 'Atașează fișiere';

  @override
  String get permissionMentionEveryone => 'Folosește @everyone/@here și @rol';

  @override
  String get permissionMentionEveryoneDescription =>
      'Menționează pe toată lumea sau orice rol (chiar dacă rolul nu este setat ca menționabil).';

  @override
  String get permissionUseExternalEmoji => 'Folosește emoji externe';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Folosește emoji din alte comunități.';

  @override
  String get permissionUseExternalStickers => 'Folosește stickere externe';

  @override
  String get permissionAddReactions => 'Adaugă reacții';

  @override
  String get permissionAddReactionsDescription =>
      'Adaugă reacții noi la mesaje.';

  @override
  String get permissionBypassSlowmode => 'Ocolire mod lent';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Ignoră limitele de frecvență a mesajelor pe canal.';

  @override
  String get permissionTimeOutMembers => 'Aplică timeout membrilor';

  @override
  String get permissionTimeOutMembersDescription =>
      'Împiedică membrii să trimită mesaje, să reacționeze și să se alăture canalelor vocale pentru o anumită perioadă.';

  @override
  String get permissionViewChannel => 'Vizualizare canal';

  @override
  String get permissionViewChannelMembers => 'Vizualizează membrii canalului';

  @override
  String get permissionViewChannelMembersDescription =>
      'Vezi lista de membri pentru canalele din această comunitate.';

  @override
  String get permissionConnect => 'Conectare';

  @override
  String get permissionSpeak => 'Vorbește';

  @override
  String get permissionStreamVideo => 'Transmite video';

  @override
  String get permissionUseVoiceActivity => 'Folosește activitatea vocală';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Fără această permisiune, este necesar push-to-talk.';

  @override
  String get permissionPrioritySpeaker => 'Vorbitor prioritar';

  @override
  String get permissionMuteMembers => 'Dezactivează microfonul membrilor';

  @override
  String get permissionDeafenMembers => 'Dezactivează sunetul membrilor';

  @override
  String get permissionMoveMembers => 'Mută membri';

  @override
  String get permissionMoveMembersDescription =>
      'Mută membrii între canalele la care au acces.';

  @override
  String get permissionSetVoiceRegion => 'Setează regiunea vocală';

  @override
  String get permissionManageThreads => 'Gestionează firele de discuție';

  @override
  String get permissionManageThreadsDescription =>
      'Redenumește, arhivează, blochează și șterge fire de discuție, setează modul lent al acestora și vizualizează firele private.';

  @override
  String get permissionCreatePublicThreads =>
      'Creează fire de discuție publice';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Creează fire de discuție vizibile pentru toți cei care pot vedea canalul.';

  @override
  String get permissionCreatePrivateThreads =>
      'Creează fire de discuție private';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Creează fire de discuție doar pe bază de invitație.';

  @override
  String get permissionSendMessagesInThreads =>
      'Trimite mesaje în firele de discuție';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Trimite mesaje în fire de discuție și postări de forum.';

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
  String get threadErrorArchived => 'Acest fir de discuție este arhivat.';

  @override
  String get threadErrorLocked =>
      'Acest fir de discuție este blocat. Doar moderatorii pot posta în el sau îl pot redeschide.';

  @override
  String get threadErrorAlreadyCreated =>
      'Există deja un fir de discuție pentru acest mesaj.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Această comunitate a atins limita de fire de discuție active.';

  @override
  String get threadErrorMaxMembers =>
      'Acest fir de discuție a atins limita de membri.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Doar o postare poate fi fixată în acest forum.';

  @override
  String get threadErrorMaxForumTags =>
      'Un forum poate avea cel mult 20 de etichete.';

  @override
  String get threadErrorTagNamesUnique =>
      'Numele etichetelor trebuie să fie unice.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Adaugă o etichetă pe care o poate folosi oricine înainte să faci etichetele obligatorii.';

  @override
  String get threadErrorTagRequired =>
      'Alege cel puțin o etichetă pentru această postare.';

  @override
  String get threadErrorUnknownTag =>
      'Una dintre etichetele selectate nu mai există.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Aceste setări de notificări nu sunt valide pentru un fir de discuție.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Postările sunt încă indexate. Încearcă din nou peste câteva momente.';

  @override
  String get threadErrorInvalidChannelType =>
      'Această acțiune nu este disponibilă în acest canal.';

  @override
  String get threadCreate => 'Creează un fir de discuție';

  @override
  String get threadName => 'Numele firului';

  @override
  String get threadNameRequired => 'Dă un nume firului de discuție.';

  @override
  String get threadNewThreadPlaceholder => 'Fir de discuție nou';

  @override
  String get threadPrivate => 'Fir de discuție privat';

  @override
  String get threadPrivateDescription =>
      'Doar persoanele pe care le inviți și moderatorii pot vedea acest fir.';

  @override
  String get threadStarterMessage => 'Mesaj';

  @override
  String get threadStarterMessagePlaceholder =>
      'Scrie un mesaj pentru a începe conversația!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Poți începe un alt fir de discuție peste $seconds de secunde.',
      few: 'Poți începe un alt fir de discuție peste $seconds secunde.',
      one: 'Poți începe un alt fir de discuție peste o secundă.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Nu am putut porni firul: $detail';
  }

  @override
  String get threadBrowserTitle => 'Fire de discuție';

  @override
  String get threadBrowserActive => 'Active';

  @override
  String get threadBrowserArchived => 'Închise';

  @override
  String get threadBrowserJoined => 'Urmărite';

  @override
  String get threadBrowserOtherActive => 'Alte fire active';

  @override
  String get threadBrowserPublic => 'Fire de discuție publice';

  @override
  String get threadBrowserPrivate => 'Fire de discuție private';

  @override
  String get threadBrowserEmpty =>
      'Nu există fire de discuție. Rămâi concentrat pe o conversație cu un fir de discuție, un canal text temporar.';

  @override
  String get threadBrowserArchivedEmpty =>
      'Nu există fire de discuție închise.';

  @override
  String get threadBrowserLoadMore => 'Încarcă mai multe';

  @override
  String get threadBrowserSearch => 'Caută fire de discuție';

  @override
  String get threadBrowserSearchEmpty => 'Niciun fir de discuție nu corespunde';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Încearcă un alt nume sau verifică fila cealaltă.';

  @override
  String get threadBrowserSearchFailed =>
      'Nu am putut căuta firele. Încearcă din nou mai târziu.';

  @override
  String get threadBrowserSearchIndexing =>
      'Căutarea se pregătește pentru această comunitate. Reîncercăm în scurt timp...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de mesaje',
      few: '$count mesaje',
      one: '$count mesaj',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Unele roluri menționate nu au fost adăugate în acest fir de discuție.';

  @override
  String get threadMembers => 'Membrii firului';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de membri',
      few: '$count membri',
      one: '$count membru',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty =>
      'Nimeni nu s-a alăturat încă acestui fir de discuție.';

  @override
  String threadRemoveMember(String name) {
    return 'Elimină $name din firul de discuție';
  }

  @override
  String get threadJoin => 'Alătură-te firului';

  @override
  String get threadLeave => 'Părăsește firul';

  @override
  String get threadJoinNotice =>
      'Alătură-te acestui fir pentru a-l urmări în lista ta de canale și a primi notificări.';

  @override
  String get threadArchivedNotice =>
      'Acest fir este închis. Trimiterea unui mesaj îl va redeschide.';

  @override
  String get threadLockedNotice =>
      'Acest fir de discuție este blocat. Doar moderatorii pot trimite mesaje.';

  @override
  String get threadArchive => 'Închide firul';

  @override
  String get threadUnarchive => 'Redeschide firul';

  @override
  String get threadLock => 'Blochează firul';

  @override
  String get threadUnlock => 'Deblochează firul';

  @override
  String get threadDelete => 'Șterge firul';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Sigur vrei să ștergi $threadName? Această acțiune nu poate fi anulată.';
  }

  @override
  String get threadDeleted => 'Fir șters';

  @override
  String get threadMarkAsRead => 'Marchează ca citit';

  @override
  String get threadMute => 'Pune firul pe silențios';

  @override
  String get threadUnmute => 'Scoate firul de pe silențios';

  @override
  String get threadMuted => 'Firul a fost pus pe silențios';

  @override
  String get threadUnmuted => 'Firul a fost scos de pe silențios';

  @override
  String get threadNotificationSettings => 'Setări notificări';

  @override
  String get threadNotificationParentDefault =>
      'Folosește setarea implicită a canalului';

  @override
  String get threadCopyLink => 'Copiază linkul';

  @override
  String get threadCopyId => 'Copiază ID-ul firului';

  @override
  String get threadMoreOptions => 'Mai multe opțiuni';

  @override
  String get threadSettings => 'Setările firului';

  @override
  String get threadSettingsSaved =>
      'Setările firului de discuție au fost salvate';

  @override
  String get threadAutoArchive => 'Ascunde după inactivitate';

  @override
  String get threadAutoArchiveDescription =>
      'Firul de discuție nu mai apare în lista de canale după această perioadă de inactivitate.';

  @override
  String get threadDefaultAutoArchive => 'Ascunde implicit după inactivitate';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Firele de discuție noi nu mai apar în lista de canale după această perioadă de inactivitate.';

  @override
  String get threadDefaultSlowmode => 'Mod lent implicit pentru fire';

  @override
  String get threadAutoArchiveOneHour => '1 oră';

  @override
  String get threadAutoArchiveOneDay => '24 de ore';

  @override
  String get threadAutoArchiveThreeDays => '3 zile';

  @override
  String get threadAutoArchiveOneWeek => '1 săptămână';

  @override
  String get threadInvitable => 'Permite oricui să invite';

  @override
  String get threadInvitableDescription =>
      'Membrii acestui fir de discuție privat pot adăuga alte persoane.';

  @override
  String threadStartedBy(String name) {
    return 'Început de $name';
  }

  @override
  String get threadStarterDeleted => 'Mesajul original a fost șters.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username a început un fir de discuție: $threadLink. Vezi $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'toate firele de discuție';

  @override
  String get systemThreadCreatedThreadFallback => 'un fir de discuție';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username a început un fir de discuție.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Încă nu există emoji personalizate.';

  @override
  String get guildSettingsStickersEmpty =>
      'Încă nu există stickere personalizate.';

  @override
  String get guildSettingsModerationVerificationTitle =>
      'Verificarea membrilor';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Alege ce trebuie să aibă membrii înainte de a putea posta sau de a trimite DM-uri membrilor comunității.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Membrii cu roluri pot ocoli aceste verificări. Pentru spațiile publice, recomandăm activarea verificării.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Comunitățile listate în secțiunea „Explorează” au nevoie cel puțin de verificarea adresei de e-mail. Nu poți alege „Niciunul” cât timp comunitatea ta este listată în secțiunea „Explorează”.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Conținut matur și avertismente de conținut';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Configurează etichetarea conținutului matur și avertismentele opționale de conținut pentru membri.';

  @override
  String get guildSettingsModerationMatureToggle => 'Conținut matur';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Marchează această comunitate ca având conținut pentru adulți.';

  @override
  String get guildSettingsVerificationNone => 'Niciunul';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Nu este necesară verificarea.';

  @override
  String get guildSettingsVerificationLow => 'Scăzut';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Necesită o adresă de e-mail verificată.';

  @override
  String get guildSettingsVerificationMedium => 'Mediu';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Necesită o adresă de e-mail verificată și un cont vechi de cel puțin 5 minute.';

  @override
  String get guildSettingsVerificationHigh => 'Ridicat';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Necesită totul la nivel mediu, plus să fii membru al comunității de cel puțin 10 minute.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Urmărește acțiunile moderatorilor în comunitate.';

  @override
  String get guildSettingsAuditLogEmpty => 'Încă nu există jurnale';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Acțiunile de moderare și modificările comunității vor apărea aici.';

  @override
  String get guildSettingsAuditLogFilterFailed =>
      'Couldn\'t load that filter. Choose it again to retry.';

  @override
  String get guildSettingsAuditLogLoadMoreFailed =>
      'Couldn\'t load older entries.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Toți utilizatorii';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Toate acțiunile';

  @override
  String get guildSettingsAuditLogNoReason =>
      'Nu a fost furnizat niciun motiv.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Utilizator necunoscut';

  @override
  String get guildSettingsAuditLogReason => 'Motiv';

  @override
  String get guildSettingsAuditLogSomeone => 'cineva';

  @override
  String get guildSettingsAuditLogSomething => 'ceva';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'entitate necunoscută';

  @override
  String get guildSettingsAuditLogNothing => 'nimic';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Țintă necunoscută';

  @override
  String get auditLogActionGuildUpdate => 'Comunitate actualizată';

  @override
  String get auditLogActionChannelCreate => 'Canal creat';

  @override
  String get auditLogActionChannelUpdate => 'Canal actualizat';

  @override
  String get auditLogActionChannelDelete => 'Canal șters';

  @override
  String get auditLogActionThreadCreate => 'Fir creat';

  @override
  String get auditLogActionThreadUpdate => 'Fir actualizat';

  @override
  String get auditLogActionThreadDelete => 'Fir șters';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Suprascriere canal adăugată';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Permisiunile canalului au fost actualizate';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Suprascrierea canalului a fost eliminată';

  @override
  String get auditLogActionMemberKick => 'Membru eliminat';

  @override
  String get auditLogActionMemberPrune => 'Membri eliminați';

  @override
  String get auditLogActionMemberBanAdd => 'Membru banat';

  @override
  String get auditLogActionMemberBanRemove =>
      'Interdicție anulată pentru membru';

  @override
  String get auditLogActionMemberUpdate => 'Membru actualizat';

  @override
  String get auditLogActionMemberRoleUpdate =>
      'Rolurile membrilor au fost actualizate';

  @override
  String get auditLogActionMemberMove => 'Membru mutat';

  @override
  String get auditLogActionMemberDisconnect => 'Membru deconectat';

  @override
  String get auditLogActionBotAdd => 'Bot adăugat';

  @override
  String get auditLogActionRoleCreate => 'Rol creat';

  @override
  String get auditLogActionRoleUpdate => 'Rol actualizat';

  @override
  String get auditLogActionRoleDelete => 'Rol șters';

  @override
  String get auditLogActionInviteCreate => 'Invitație creată';

  @override
  String get auditLogActionInviteUpdate => 'Invitație actualizată';

  @override
  String get auditLogActionInviteDelete => 'Invitație ștearsă';

  @override
  String get auditLogActionWebhookCreate => 'Webhook creat';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook actualizat';

  @override
  String get auditLogActionWebhookDelete => 'Webhook șters';

  @override
  String get auditLogActionEmojiCreate => 'Emoji creat';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji actualizat';

  @override
  String get auditLogActionEmojiDelete => 'Emoji șters';

  @override
  String get auditLogActionStickerCreate => 'Sticker creat';

  @override
  String get auditLogActionStickerUpdate => 'Sticker actualizat';

  @override
  String get auditLogActionStickerDelete => 'Sticker șters';

  @override
  String get auditLogActionMessageDelete => 'Mesaj șters';

  @override
  String get auditLogActionMessageBulkDelete => 'Mesaje șterse';

  @override
  String get auditLogActionMessagePin => 'Mesaj fixat';

  @override
  String get auditLogActionMessageUnpin => 'Fixare mesaj anulată';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor a actualizat setările comunității.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor a creat canalul $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor a actualizat canalul $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor a șters canalul $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor a început firul de discuție $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor a actualizat firul de discuție $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor a șters firul de discuție $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor a adăugat permisiuni pentru canalul $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a adăugat permisiuni pentru canal pentru $target în $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor a actualizat permisiunile canalului pentru $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a actualizat permisiunile canalului pentru $target în $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor a eliminat permisiunile canalului pentru $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a eliminat permisiunile canalului pentru $target în $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor a eliminat $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor a banat $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor a deblocat $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor a actualizat $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor a actualizat rolurile pentru $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor a eliminat membrii inactivi.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor a eliminat membrii inactivi de peste $days zile.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor a mutat $target într-un alt canal vocal.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a mutat $target în $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor a deconectat $target de la voce.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor a adăugat botul $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor a creat rolul $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor a actualizat rolul $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor a șters rolul $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor a creat invitația $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a creat invitația $target pentru $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor a actualizat invitația $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a actualizat invitația $target pentru $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor a șters invitația $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a șters invitația $target pentru $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor a creat webhook-ul $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor a actualizat webhook-ul $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor a șters webhook-ul $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor a adăugat emoji-ul $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor a actualizat emoji-ul $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor a șters emoji-ul $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor a adăugat stickerul $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor a actualizat pachetul de stickere $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor a șters stickerul $target.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor a șters un mesaj.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor a șters un mesaj în $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor a șters mai multe mesaje.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor a șters $count mesaje.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor a șters mai multe mesaje din $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor a șters $count mesaje din $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor a afișat o postare.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor a afișat un mesaj în $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor a demontat un mesaj.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor a demontat un mesaj în $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor a efectuat o acțiune de audit asupra lui $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Ați actualizat $field de la $oldValue la $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Set $field la $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Ați șters $field (era $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Ați actualizat $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Am redenumit comunitatea în $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'A actualizat pictograma comunității.';

  @override
  String get auditLogChangePausedInvites => 'A întrerupt invitațiile.';

  @override
  String get auditLogChangeResumedInvites => 'A reluat invitațiile.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'A activat bannerul detașat.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'A dezactivat bannerul detașat.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'A permis nume flexibile pentru canalele text.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Nu a mai permis nume flexibile pentru canalele text.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'A ascuns coroana proprietarului comunității.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Nu a mai ascuns coroana proprietarului comunității.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'A permis altora să cloneze emoji-urile acestei comunități.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Nu a mai permis altora să cloneze emoji-urile acestei comunități.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'A permis altora să cloneze stickerele acestei comunități.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Nu a mai permis altora să cloneze stickerele acestei comunități.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'A redenumit canalul în $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'A șters subiectul.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Am actualizat subiectul la $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent => 'Conținut matur activat.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Conținut matur dezactivat.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'A set porecla la $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'A eliminat porecla $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Ați dezactivat sunetul membrului.';

  @override
  String get auditLogChangeUnmutedMember => 'A dezactivat sunetul membrului.';

  @override
  String get auditLogChangeDeafenedMember =>
      'Ați dezactivat sunetul membrului.';

  @override
  String get auditLogChangeUndeafenedMember =>
      'A dezactivat sunetul membrului.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'A adăugat $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'A eliminat $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'A setat pictograma rolului la $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'A modificat pictograma rolului din $oldEmoji în $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'A eliminat pictograma rolului';

  @override
  String get auditLogChangeRoleIconSet =>
      'A setat o pictogramă personalizată pentru rol';

  @override
  String get auditLogChangeRoleIconChanged =>
      'A modificat pictograma personalizată a rolului';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'A eliminat pictograma personalizată a rolului';

  @override
  String auditLogOptionChannel(String value) {
    return 'Canal: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Mesaj: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Invitat de $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Au șters $count mesaje.',
      one: 'A șters $count mesaj.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Au fost eliminați $count membri.',
      one: 'A eliminat $count membru.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Această invitație nu expiră niciodată.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Acordă calitatea de membru temporar.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Acordă calitatea de membru permanent.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Vezi și gestionează fiecare webhook configurat în comunitatea ta.';

  @override
  String get guildSettingsWebhooksEmpty => 'Niciun webhook';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Comunitatea nu are încă nicio integrare webhook. Accesează $channelSettingsPath pentru a crea una.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Ai nevoie de permisiunea „$permission” pentru a vizualiza și edita webhook-urile acestei comunități.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Nu s-au putut încărca webhook-urile';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'A apărut o eroare la încărcarea webhook-urilor. Încearcă din nou.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhook-uri actualizate';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Nu s-au putut actualiza webhook-urile';

  @override
  String get guildSettingsUnknownChannel => 'Canal necunoscut';

  @override
  String get guildSettingsCopiedUrl => 'URL copiat în clipboard';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Listează-ți comunitatea în secțiunea „Explorează”, ca alții să o poată găsi și să i se alăture.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Nu sunt suficienți membri';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de membri',
      few: '$count membri',
      one: '$count membru',
    );
    return 'Comunitatea ta are nevoie de cel puțin $_temp0 pentru a putea fi listată în secțiunea „Explorează”.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Stare:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'În așteptare';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Aprobat';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Respins';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Eliminat';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Motiv: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Comunitatea ta este listată în secțiunea „Explorează”. Poți actualiza detaliile listării mai jos sau o poți retrage pentru a o elimina.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Cererea ta este în curs de examinare. Poți actualiza în continuare detaliile listării sau poți retrage cererea.';

  @override
  String get guildSettingsDiscoveryCategory => 'Categorie';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Alege categoria care descrie cel mai bine comunitatea ta. O poți schimba oricând.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Limba principală';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Limba vorbită de majoritatea membrilor comunității tale. Este folosită pentru a filtra rezultatele din secțiunea „Explorează”.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Descriere';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Descrie despre ce este vorba în comunitatea ta';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'Este necesară o descriere.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Descrierea trebuie să aibă cel puțin $minLength caractere.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Descrierea nu poate depăși $maxLength de caractere.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Etichete personalizate';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Până la $maxTags etichete îi ajută pe oameni să-ți găsească comunitatea. Acestea apar când oamenii caută în secțiunea „Explorează”.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Adaugă o etichetă și apasă Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Adaugă';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Elimină eticheta $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Nu s-a putut adăuga eticheta';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Etichetele trebuie să aibă între 2 și $maxLength caractere și să fie alfanumerice.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Poți adăuga maximum $maxTags etichete.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Aplică';

  @override
  String get guildSettingsDiscoverySave => 'Salvează';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Retrage';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Cererea pentru secțiunea „Explorează” a fost trimisă';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Listarea din secțiunea „Explorează” a fost actualizată';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Cererea pentru secțiunea „Explorează” a fost retrasă';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Nu s-a putut retrage cererea';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Încearcă din nou peste un moment.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Caută după nume de utilizator sau ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count membri';
  }

  @override
  String get guildMembersRecentTitle => 'Membri recenți';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Se afișează $displayedCount din $totalCount membri în total';
  }

  @override
  String get guildMembersSort => 'Sortare';

  @override
  String get guildSettingsMembersSortNewest => 'Cele mai noi mai întâi';

  @override
  String get guildMembersSortOldest => 'Cele mai vechi mai întâi';

  @override
  String get guildMembersColumnName => 'Nume';

  @override
  String get guildMembersColumnMemberSince => 'Membru din';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Înscris pe $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Metodă de alăturare';

  @override
  String get guildMembersColumnRoles => 'Roluri';

  @override
  String get guildMembersFilterMemberSince => 'Filtrează după data alăturării';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filtrează după data creării contului';

  @override
  String get guildMembersFilterJoinMethod =>
      'Filtrează după metoda de alăturare';

  @override
  String get guildMembersFilterRoles => 'Filtrează după roluri';

  @override
  String get guildMembersFilterAll => 'Toate';

  @override
  String get guildMembersFilterPast1Hour => 'Ultima oră';

  @override
  String get guildMembersFilterPast24Hours => 'Ultimele 24 de ore';

  @override
  String get guildMembersFilterPast7Days => 'Ultimele 7 zile';

  @override
  String get guildMembersFilterPast2Weeks => 'Ultimele 2 săptămâni';

  @override
  String get guildMembersFilterPast3Weeks => 'Ultimele 3 săptămâni';

  @override
  String get guildMembersFilterPast4Weeks => 'Ultimele 4 săptămâni';

  @override
  String get guildMembersFilterPast3Months => 'Ultimele 3 luni';

  @override
  String get guildMembersFilterCustomRange => 'Interval personalizat...';

  @override
  String get guildMembersDateRangeTitle => 'Interval de date personalizat';

  @override
  String get guildMembersDateAfter => 'După data de';

  @override
  String get guildMembersDateBefore => 'Înainte de data de';

  @override
  String get guildMembersClearAll => 'Șterge tot';

  @override
  String get guildMembersRowsPerPage => 'Rânduri pe pagină';

  @override
  String get guildMembersEmptySearch => 'Nimeni nu corespunde căutării.';

  @override
  String get guildMembersLoadError =>
      'A apărut o eroare la încărcarea membrilor. Încearcă din nou mai târziu.';

  @override
  String get guildMembersIndexing => 'Se indexează membrii…';

  @override
  String get guildMembersJoinSourceCreator => 'Creatorul comunității';

  @override
  String get guildMembersJoinSourceInvite => 'Invită';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Invitație ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Invitat de $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'URL personalizat';

  @override
  String get guildMembersJoinSourceBotInvite => 'Invitație bot';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Administrator platformă';

  @override
  String get guildMembersJoinSourceDiscovery => 'Explorează';

  @override
  String get guildMembersJoinMethodUnknown => 'Necunoscut';

  @override
  String get guildMembersCommunityOwner => 'Proprietar comunitate';

  @override
  String get guildMembersViewAllRoles => 'Vezi toate rolurile';

  @override
  String get guildMembersJoinedJustNow => 'Chiar acum';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'acum $count minute',
      one: 'acum $count minut',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acum $count ore',
      one: 'Acum $count oră',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Membri';

  @override
  String get guildSettingsInvitesTitle => 'Invitații';

  @override
  String get guildSettingsInvitesDescription =>
      'Vezi toate invitațiile pentru această comunitate. Pentru a crea o invitație nouă, accesează un canal și folosește butonul de invitare.';

  @override
  String get guildSettingsInvitesEmpty => 'Nu există linkuri de invitație';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Această comunitate nu are încă linkuri de invitație. Accesează un canal și creează o invitație pentru a invita persoane.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Nu s-au putut încărca invitațiile';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'A apărut o eroare la încărcarea invitațiilor. Încearcă din nou.';

  @override
  String get guildSettingsInvitesTryAgain => 'Încearcă din nou';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Afișează data creării în loc de data expirării';

  @override
  String get guildSettingsInvitesPauseInvites => 'Întrerupe invitațiile';

  @override
  String get guildSettingsInvitesEnableInvites => 'Activează invitațiile';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Întrerupe invitațiile pentru această comunitate';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Activează invitațiile pentru această comunitate';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Întrerupi invitațiile? Utilizatorii noi nu se vor putea alătura prin linkuri de invitație până când nu le reactivezi. Membrii existenți nu vor fi afectați.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Activezi invitațiile? Utilizatorii se vor putea alătura din nou acestei comunități prin linkuri de invitație.';

  @override
  String get guildSettingsInvitesPause => 'Pauză';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Invitațiile sunt întrerupte pentru această comunitate.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Invitațiile sunt întrerupte deoarece $productName a detectat un potențial raid. Utilizatorii noi nu se pot alătura acum.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Invitat de:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Canal:';

  @override
  String get guildSettingsInvitesLabelCode => 'Cod:';

  @override
  String get guildSettingsInvitesLabelUses => 'Utilizări:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Creată:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Expiră:';

  @override
  String get guildSettingsInvitesUnknown => 'Necunoscut';

  @override
  String get guildSettingsInvitesNoCategory => 'Fără categorie';

  @override
  String get guildSettingsInvitesExpired => 'Expirat';

  @override
  String get guildSettingsInvitesNever => 'Niciodată';

  @override
  String get guildSettingsInvitesCopyLink => 'Copiază linkul de invitație';

  @override
  String get guildSettingsInvitesRevoke => 'Revocă invitația';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Nu s-a putut revoca invitația';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Linkul ar putea fi încă activ. Încearcă din nou mai târziu.';

  @override
  String get guildSettingsBansDescription =>
      'Vizualizează și gestionează utilizatorii banați.';

  @override
  String get guildSettingsBansSearchHint => 'Caută interdicții';

  @override
  String get guildSettingsBansEmpty => 'Niciun utilizator blocat.';

  @override
  String get guildSettingsBanExpiresLabel => 'Expiră';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Nu s-au găsit interdicții care să corespundă căutării tale.';

  @override
  String get guildSettingsBanDetailsTitle => 'Detalii interdicție';

  @override
  String get guildSettingsBanViewDetails => 'Vezi detalii';

  @override
  String get guildSettingsBannedOn => 'Data interdicției';

  @override
  String get guildSettingsBannedBy => 'Banat de';

  @override
  String get guildSettingsRevokeBanTitle => 'Revocă interdicția';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Ești sigur că vrei să anulezi banarea pentru $displayName? Va putea să se alăture din nou comunității.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'A anulat interdicția pentru $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Setări comunitate';

  @override
  String get guildSettingsDeleteCommunity => 'Șterge comunitatea';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Sigur dorești să ștergi această comunitate? Această acțiune nu poate fi anulată. Toate canalele, mesajele și setările vor fi șterse definitiv.';

  @override
  String get guildSettingsCommunityDeleted => 'Comunitate ștearsă';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Nu s-a putut șterge această comunitate';

  @override
  String get guildSettingsCategoryExpressions => 'Expresii';

  @override
  String get guildSettingsCategoryCommunity => 'Comunitate';

  @override
  String get guildSettingsCategoryIntegrations => 'Integrări';

  @override
  String get guildSettingsCategoryPeople => 'Persoane';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Identitate vizuală';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Actualizează-ți pictograma, numele, bannerul și fundalul invitației';

  @override
  String get guildSettingsOverviewBannerUpload => 'Încarcă bannerul';

  @override
  String get guildSettingsOverviewIdleTitle => 'Setări de inactivitate';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Configurează canalul AFK și timpul de inactivitate';

  @override
  String get guildSettingsOverviewSystemTitle => 'Sistem și bun venit';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Alege destinația pentru mesajele de sistem și de bun venit';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'Notificări implicite';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Comunitățile cu peste 250 de persoane sunt forțate să utilizeze setarea „doar mențiuni”. Setarea ta inițială este păstrată și va fi restabilită dacă numărul membrilor comunității scade sub 250.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Permite nume flexibile pentru canalele text';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Ascunde coroana proprietarului comunității';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Banner detașat';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Afișează bannerul în propria secțiune, sub antetul comunității.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Încarcă pictogramă';

  @override
  String get guildSettingsOverviewRemoveImage => 'Elimină';

  @override
  String get guildSettingsOverviewSplashTitle => 'Fundalul invitației';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Fundalul încorporării din chat';

  @override
  String get guildSettingsOverviewUploadBackground =>
      'Încarcă imaginea de fundal';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Fără banner de comunitate';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Fără fundal de invitație';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Previzualizare';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Vezi cum arată invitația ta pentru vizitatori.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Numele canalelor text';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Coroana proprietarului comunității';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Configurează dacă pictograma coroană este afișată lângă proprietarul comunității';

  @override
  String get guildSettingsSplashCardAlignment => 'Aliniere card';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Centru';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Stânga';

  @override
  String get guildSettingsSplashAlignmentRight => 'Dreapta';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Se aplică doar pe ecrane late.';

  @override
  String get permissionReadMessageHistory => 'Citește istoricul mesajelor';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Modifică ce pot vedea utilizatorii fără $permission';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Folosește o fereastră dedicată pentru a seta o dată limită pentru istoricul mesajelor membrilor care nu au permisiunea $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Deschide pragul istoricului mesajelor';

  @override
  String get guildSettingsMessageHistoryThresholdTitle => 'Prag istoric mesaje';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Activează pragul istoricului mesajelor';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Data limită';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Membrii fără Istoric mesaje citite pot vedea mesajele trimise după această dată.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Pragul istoricului mesajelor a fost actualizat';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Permite litere mari și spații în numele canalelor text. Dezactivarea restricționează numele la litere mici, cu cratime și liniuțe de subliniere.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Ascunde pictograma coroanei de lângă proprietarul comunității pe toate suprafețele.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Antipodele animate necesită funcționalitatea comunității Antipode Animate.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Banner-ele animate necesită funcționalitatea de comunitate Banner animat.';

  @override
  String get guildSettingsAfkChannel => 'Canal AFK / inactiv';

  @override
  String get guildSettingsAfkChannelHint =>
      'Mută membrii în acest canal când sunt inactivi.';

  @override
  String get guildSettingsNoAfkChannel => 'Fără canal AFK';

  @override
  String get guildSettingsAfkTimeout => 'Timp de inactivitate';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minut';

  @override
  String get guildSettingsAfkTimeout5Min => '5 minute';

  @override
  String get guildSettingsAfkTimeout15Min => '15 minute';

  @override
  String get guildSettingsAfkTimeout30Min => '30 de minute';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 oră';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds secunde';
  }

  @override
  String get guildSettingsSystemChannel => 'Canal de destinație';

  @override
  String get guildSettingsSystemChannelHint =>
      'Mesajele de bun venit și de sistem vor apărea aici.';

  @override
  String get guildSettingsNoSystemChannel => 'Fără canal de sistem';

  @override
  String get guildSettingsHideJoinMessages => 'Ascunde mesajele de alăturare';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Suprimă mesajele de intrare în canalul de destinație.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Setări implicite de notificare';

  @override
  String get guildSettingsNotificationsAll => 'Toate mesajele';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Notifică la toate mesajele';

  @override
  String get guildSettingsNotificationsMentions => 'Doar mențiuni';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Notifică doar la mențiuni';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maxim 10 MB. Minim: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max. 10 MB. Minim: 960×540px (16:9). Afișat în previzualizările invitațiilor în chat.';

  @override
  String get guildSettingsModerationContentFilterTitle =>
      'Filtrarea conținutului';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Filtrează automat mesajele cu conținut explicit în canalele care nu sunt marcate pentru conținut matur.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Comunitățile listate în secțiunea „Explorează” trebuie să scaneze mesajele tuturor membrilor. Nu poți modifica această setare cât timp comunitatea ta este listată în secțiunea „Explorează”.';

  @override
  String get guildSettingsContentFilterOff => 'Dezactivat';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Permite comunității să se automodereze';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Filtrează membrii fără roluri';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Sugerat pentru majoritatea comunităților';

  @override
  String get guildSettingsContentFilterAll => 'Filtrează pe toată lumea';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Protecție maximă pentru spații potrivite familiilor';

  @override
  String get guildSettingsContentWarningToggle =>
      'Afișează un avertisment de conținut';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Activează o solicitare de consimțământ înainte de a intra în orice canal.';

  @override
  String get guildSettingsContentWarningText =>
      'Text de avertizare personalizat';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Acest conținut este sensibil.';

  @override
  String get guildSettingsModeration2faTitle => 'Cerință 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Solicită autentificarea în doi pași pentru moderatori înainte ca aceștia să poată bana, elimina, suspenda sau șterge mesaje.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Solicită 2FA pentru acțiunile de moderare';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Activează autentificarea în doi pași pentru a schimba această setare';

  @override
  String get guildSettingsEmojiSearchHint => 'Caută emoji';

  @override
  String get guildSettingsEmojiUploadTitle => 'Încarcă emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Sloturi emoji';

  @override
  String get guildSettingsEmojiDropZone =>
      'Trage și plasează fișierele emoji aici';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Nu s-au putut încărca emoji-urile. Încearcă din nou mai târziu.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Nu s-au găsit emoji-uri care să corespundă căutării tale.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Ai atins numărul maxim de emoji-uri. Șterge câteva emoji-uri existente pentru a face loc.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Numele emoji-urilor trebuie să aibă cel puțin 2 caractere și pot conține litere, numere și liniuțe de subliniere. Emoji-urile trebuie să aibă mai puțin de $maxSize. Imaginile statice sunt redimensionate automat la 128x128 pixeli și sunt comprimate. Emoji-urile animate și SVG-urile trebuie să respecte deja limita.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Unele emoji-uri nu au putut fi adăugate';

  @override
  String get guildSettingsEmojiRenameTitle => 'Redenumește emoji-ul';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 caractere, litere, cifre, cratime de subliniere.';

  @override
  String get guildSettingsEmojiColumnName => 'Nume';

  @override
  String get guildSettingsEmojiColumnUploader => 'Încărcat de';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Șterge emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Ștergi :$name:? Nu poate fi anulat.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Șterge acest emoji din stocare și CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Numele emojiului trebuie să aibă cel puțin 2 caractere';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Numele emojiului trebuie să aibă maximum 32 de caractere';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Nume emoji nevalid';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Nu s-a putut redenumi acest emoji';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Nu s-a putut șterge acest emoji';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Permite altora să-ți cloneze emoji-urile';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Când este activată, membrii altor comunități pot folosi scurtătura \"Clonare\" cu un singur clic din aplicație pentru emoji-urile tale personalizate. Acest lucru nu îi împiedică să salveze imaginea și să o încarce ei înșiși.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Permite altora să-ți cloneze stickerele';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Când este activată, membrii altor comunități pot folosi scurtătura \"Clonare\" cu un singur clic din aplicație pentru stickerele tale personalizate. Acest lucru nu îi împiedică să salveze imaginea și să o încarce ei înșiși.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Doar membrii cu permisiunea „$permission” pot modifica acest lucru.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Nu s-a putut actualiza clonarea emoji-urilor';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Nu s-a putut actualiza clonarea stickerelor';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Emoji non-animate ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Emoji animate ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Caută stickere';

  @override
  String get guildSettingsStickerSlotsTitle => 'Sloturi pentru stickere';

  @override
  String get guildSettingsStickerUploadTitle => 'Încarcă un sticker';

  @override
  String get guildSettingsStickerDropZone =>
      'Trage și plasează un fișier sticker aici (unul pe rând)';

  @override
  String get guildSettingsStickerDensity => 'Densitatea stickerelor';

  @override
  String get guildSettingsStickerDensityCozy => 'Confortabil';

  @override
  String get guildSettingsStickerDensityCompact => 'Compact';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Nu s-au putut încărca stickerele';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'A apărut o eroare la încărcarea stickerelor. Încearcă din nou.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Nu s-au găsit stickere care să se potrivească căutării tale.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Ai atins numărul maxim de stickere. Șterge câteva stickere existente pentru a face loc.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Stickerele sunt salvate la 320x320 pixeli și trebuie să aibă mai puțin de $maxSize. Imaginile statice sunt redimensionate și comprimate automat. Stickerele animate și SVG-urile trebuie să respecte deja limita.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Adaugă sticker';

  @override
  String get guildSettingsStickerEditTitle => 'Editează stickerul';

  @override
  String get guildSettingsStickerNameLabel => 'Nume';

  @override
  String get guildSettingsStickerNameHint => 'Stickerul meu minunat';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Descriere';

  @override
  String get guildSettingsStickerDescriptionHint => 'Descrie stickerul';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Etichete ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Adaugă o etichetă';

  @override
  String get guildSettingsStickerTagAdd => 'Adaugă';

  @override
  String get guildSettingsStickerNameRequired => 'Numele este obligatoriu';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Numele trebuie să aibă cel puțin 2 caractere';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Numele trebuie să aibă maximum 30 de caractere';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Descrierea trebuie să aibă maximum 500 de caractere';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Nu s-a putut crea acest sticker';

  @override
  String get guildSettingsStickerDeleteTitle => 'Șterge stickerul';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Ștergi „$name”? Nu poate fi anulat.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Șterge acest sticker din stocare și CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Nu s-a putut șterge acest sticker';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Pentru a crea un webhook, deschide $channelSettingsPath. Poți edita și organiza în continuare toți webhook-urile existente aici.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Utilizatori banați';

  @override
  String get guildSettingsInvitesTableInviter => 'Invitat de';

  @override
  String get guildSettingsInvitesTableChannel => 'Canal';

  @override
  String get guildSettingsInvitesTableCode => 'Cod';

  @override
  String get guildSettingsInvitesTableUses => 'Utilizări';

  @override
  String get guildSettingsInvitesTableCreated => 'Creată';

  @override
  String get guildSettingsInvitesTableExpires => 'Expiră';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filtrează după utilizator';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filtrează după acțiune';

  @override
  String get createDm => 'Creează un DM';

  @override
  String get createGroupDm => 'Creează un DM de grup';

  @override
  String get createDmNewMessage => 'Mesaj nou';

  @override
  String get createDmSelectFriends => 'Selectează prieteni';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Alege prieteni cărora să le trimiți mesaje.';

  @override
  String get createDmSearchFriends => 'Caută prieteni';

  @override
  String get createDmNoFriendsFound => 'Niciun prieten găsit';

  @override
  String get createDmNoFriendsYet => 'Nu ai încă prieteni';

  @override
  String get createDmClaimToStartDms =>
      'Revendică-ți contul pentru a începe DM-uri.';

  @override
  String get createDmVerifyToStartDms =>
      'Verifică-ți adresa de e-mail pentru a începe DM-uri.';

  @override
  String get createDmVerifyYourEmail => 'Verifică-ți adresa de e-mail';

  @override
  String get createDmNewGroup => 'Grup nou';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Creează un grup nou cu $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Confirmă grupul nou';

  @override
  String get createDmCreateNewGroup => 'Creează un grup nou';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Elimină $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Ai deja un grup cu acești utilizatori. Chiar vrei să creezi unul nou? E în regulă și așa!';

  @override
  String get createDmNoActivityYet => 'Încă nicio activitate';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Unii utilizatori nu pot fi adăugați';

  @override
  String get createDmCreateWithoutThem => 'Creează fără ei';

  @override
  String get createDmUnaddableIntro =>
      'Următoarele persoane nu pot fi adăugate la acest DM de grup:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Creezi grupul de mesaje directe cu ceilalți $count participanți și îi sari pe ceilalți?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Nu mai sunt destinatari cu care să creezi un DM de grup.';

  @override
  String get createDmUnaddableUserNotFound => 'Utilizatorul nu a fost găsit';

  @override
  String get createDmUnaddableBlocked =>
      'Nu poți trimite mesaje acestui utilizator';

  @override
  String get createDmUnaddableNotFriends => 'Nu e în lista ta de prieteni';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Nu permite adăugarea la DM-uri de grup';

  @override
  String get dmListMessagesTitle => 'Mesaje';

  @override
  String get dmListDirectMessagesTitle => 'Mesaje directe';

  @override
  String get dmListFriendsButton => 'Prieteni';

  @override
  String get keybindsSearchShortcuts => 'Caută scurtături';

  @override
  String get keybindSectionDefaults => 'Implicit';

  @override
  String get keybindSectionMessages => 'Mesaje';

  @override
  String get keybindSectionNavigation => 'Navigare';

  @override
  String get keybindSectionDragAndDrop => 'Trage și plasează';

  @override
  String get keybindSectionChat => 'Chat';

  @override
  String get keybindSectionVoiceAndVideo => 'Voce și video';

  @override
  String get keybindSectionMisc => 'Diverse';

  @override
  String get keybindActionShowShortcutsList =>
      'Afișează lista de comenzi rapide de la tastatură';

  @override
  String get keybindActionCopyText => 'Copiază textul';

  @override
  String get keybindActionMarkUnread => 'Marchează ca necitit';

  @override
  String get keybindActionFocusTextarea => 'Focalizează zona de text';

  @override
  String get keybindActionSwitchCommunities => 'Comută între comunități';

  @override
  String get keybindActionSwitchChannels => 'Comută între canale';

  @override
  String get keybindActionHistoryBack =>
      'Înapoi în istoricul canalelor vizualizate';

  @override
  String get keybindActionHistoryForward =>
      'Înainte în istoricul canalelor vizualizate';

  @override
  String get keybindActionJumpUnreadChannels => 'Salt între canalele necitite';

  @override
  String get keybindActionJumpMentionChannels =>
      'Salt între canalele necitite cu mențiuni';

  @override
  String get keybindActionJumpCurrentCall => 'Salt la apelul curent';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Comută între ultima comunitate și DM-uri';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Comută la comunitatea anterioară sau la DM-uri';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Comută la comunitatea următoare sau la DM-uri';

  @override
  String get keybindActionGoToDms => 'Mergi la mesaje directe';

  @override
  String get keybindActionGoToFirstCommunity => 'Mergi la prima comunitate';

  @override
  String get keybindActionGoToSecondCommunity => 'Mergi la a doua comunitate';

  @override
  String get keybindActionGoToThirdCommunity => 'Mergi la a treia comunitate';

  @override
  String get keybindActionGoToFourthCommunity => 'Mergi la a patra comunitate';

  @override
  String get keybindActionGoToFifthCommunity => 'Mergi la a cincea comunitate';

  @override
  String get keybindActionGoToSixthCommunity => 'Mergi la a șasea comunitate';

  @override
  String get keybindActionGoToSeventhCommunity =>
      'Mergi la a șaptea comunitate';

  @override
  String get keybindActionGoToEighthCommunity => 'Mergi la a opta comunitate';

  @override
  String get keybindActionToggleQuickSwitcher => 'Comută comutatorul rapid';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Creează sau alătură-te unei comunități';

  @override
  String get keybindActionStartDragAndDrop => 'Începe glisarea și fixarea';

  @override
  String get keybindActionMove => 'Mută';

  @override
  String get keybindActionDropItem => 'Plasează elementul';

  @override
  String get keybindActionCancel => 'Anulează';

  @override
  String get keybindActionMarkCommunityRead =>
      'Marchează comunitatea ca citită';

  @override
  String get keybindActionMarkChannelRead => 'Marchează canalul ca citit';

  @override
  String get keybindActionStartGroupDm => 'Începe un DM de grup';

  @override
  String get keybindActionTogglePinnedMessages => 'Comută mesajele fixate';

  @override
  String get keybindActionToggleInbox => 'Comută mesajele primite';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Marchează primul canal din inbox ca citit';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Marchează toate canalele din inbox ca citite';

  @override
  String get keybindActionToggleMemberList =>
      'Comută lista de membri sau chatul vocal';

  @override
  String get keybindActionToggleEmojiPicker => 'Comută selectorul de emoji';

  @override
  String get keybindActionToggleGifPicker => 'Comută selectorul de GIF-uri';

  @override
  String get keybindActionToggleStickerPicker =>
      'Comută selectorul de stickere';

  @override
  String get keybindActionScrollChatUp => 'Derulează chatul în sus';

  @override
  String get keybindActionScrollChatDown => 'Derulează chatul în jos';

  @override
  String get keybindActionJumpOldestUnread =>
      'Salt la cel mai vechi mesaj necitit';

  @override
  String get keybindActionFocusComposer => 'Focalizează zona de text';

  @override
  String get keybindActionUploadFile => 'Încarcă un fișier';

  @override
  String get keybindActionCopyChannelLink => 'Copiază linkul canalului';

  @override
  String get keybindActionToggleSavedMedia => 'Comută media salvată';

  @override
  String get keybindActionSendVoiceMessage => 'Trimite mesaj vocal';

  @override
  String get keybindActionAnswerCall => 'Răspunde la apelul primit';

  @override
  String get keybindActionDeclineCall => 'Refuză apelul primit';

  @override
  String get keybindActionStartDmCall => 'Inițiază un apel într-un DM sau grup';

  @override
  String get keybindActionToggleSoundboard => 'Comută panoul de sunete';

  @override
  String get keybindActionToggleCompactCallView =>
      'Extinde sau restrânge vizualizarea compactă a apelului';

  @override
  String get keybindActionPushToTalkPriority => 'Push-to-talk (prioritate)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Prioritate pentru activitatea vocală';

  @override
  String get keybindActionOpenHelp => 'Deschide Ajutor';

  @override
  String get keybindActionSearchMessages => 'Caută mesaje';

  @override
  String get keybindActionOpenContextMenu => 'Deschide meniul contextual';

  @override
  String get keybindActionOpenSettings => 'Deschide setările';

  @override
  String get keybindActionOpenThemeStudio =>
      'Deschide fereastra pop-out a studioului de teme';

  @override
  String get keybindActionZoomIn => 'Mărire';

  @override
  String get keybindActionZoomOut => 'Micșorare';

  @override
  String get keybindActionZoomReset => 'Resetare zoom';

  @override
  String get clipboardPasteFailed =>
      'Nu am putut lipi. Clipboardul era gol sau blocat pentru această aplicație.';

  @override
  String get homeQuickActionDms => 'Mesaje directe';

  @override
  String get assistantNeedsLogin => 'Open the app and sign in first.';

  @override
  String get assistantNotInVoice => 'Nu ești într-un apel.';

  @override
  String get assistantNotFound => 'Couldn\'t find that.';

  @override
  String get assistantDmsDisabled =>
      'Mesajele directe sunt dezactivate pe această instanță.';

  @override
  String get assistantFailed => 'Couldn\'t complete that.';

  @override
  String get assistantOkMuted => 'Microfon dezactivat.';

  @override
  String get assistantOkUnmuted => 'Microfon activat.';

  @override
  String get assistantOkLeftVoice => 'Ai părăsit canalul vocal.';

  @override
  String get assistantOkJoinedVoice => 'Mă alătur canalului vocal.';

  @override
  String get assistantOkStartedCall => 'Pornesc apelul.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Status setat la $status.';
  }

  @override
  String get assistantOkOpened => 'Opening the app.';

  @override
  String get assistantOkMessageSent => 'Mesaj trimis.';

  @override
  String get assistantOkCustomStatusSet => 'Stare personalizată actualizată.';

  @override
  String get assistantOkCustomStatusCleared => 'Stare personalizată ștearsă.';

  @override
  String get guildNavbarAnnouncementChannel => 'Canal de anunțuri';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Postează actualizări pe care alte comunități le pot urmări în propriile lor canale';

  @override
  String get channelDetailsAnnouncementChannel => 'Canal de anunțuri';

  @override
  String get channelSettingsAnnouncementChannel => 'Canal de anunțuri';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Permite altor comunități să urmărească acest canal și să primească copii ale celor publicate.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Renunți la canalul de anunțuri?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count de canale urmăresc acest canal. Dacă îl convertești în canal text, aceste urmăriri vor fi eliminate.',
      few:
          '$count canale urmăresc acest canal. Dacă îl convertești în canal text, aceste urmăriri vor fi eliminate.',
      one:
          '$count canal urmărește acest canal. Dacă îl convertești în canal text, această urmărire va fi eliminată.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Dacă convertești acest canal în canal text, niciun canal nu îl va mai urmări.';

  @override
  String get channelSettingsConvertChannel => 'Convertește';

  @override
  String get channelSettingsConvertFailed => 'Nu am putut converti acest canal';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Alte canale încă urmăresc acest canal. Elimină aceste urmăriri înainte de a-l converti.';

  @override
  String get channelMenuFollow => 'Urmărește canalul';

  @override
  String get channelFollowTitle => 'Urmărește acest canal';

  @override
  String get channelFollowBody =>
      'Alege unde să apară mesajele publicate. Poți renunța oricând la urmărire din Setări comunitate → Webhook-uri.';

  @override
  String get channelFollowCommunity => 'Comunitate';

  @override
  String get channelFollowChannel => 'Canal';

  @override
  String get channelFollowAgeWarning =>
      'Acesta este un canal cu restricție de vârstă. Actualizările pot merge doar către canale cu restricție de vârstă.';

  @override
  String get channelFollowContentWarning =>
      'Acest canal are un avertisment de conținut. Actualizările pot fi trimise doar către canale cu un avertisment de conținut sau o restricție de vârstă.';

  @override
  String get channelFollowHiddenHint =>
      'Comunitățile și canalele unde nu poți gestiona webhook-uri sunt ascunse.';

  @override
  String get channelFollowEmpty =>
      'Nu poți gestiona webhook-uri în nicio comunitate. Cere unui administrator să urmărească acest canal.';

  @override
  String get channelFollowSubmit => 'Urmărește';

  @override
  String get channelFollowFailed => 'Nu s-a putut urmări acest canal.';

  @override
  String get channelFollowSuccessTitle => 'Actualizări pe drum!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Mesajele publicate în $sourceName vor apărea în #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Am înțeles!';

  @override
  String get channelFollowBarrier =>
      'Urmărește acest canal pentru a primi aceste anunțuri într-un canal ales de tine.';

  @override
  String get channelHeaderFollow => 'Urmărește canalul';

  @override
  String get chatMessagePublish => 'Publică';

  @override
  String get chatMessagePublished => 'Publicat';

  @override
  String get chatMessagePublishConfirmTitle => 'Publici mesajul?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Aceasta trimite o copie către fiecare canal care îl urmărește pe acesta.';

  @override
  String get chatMessagePublishedToast => 'Mesaj publicat';

  @override
  String get chatMessageAlreadyPublished => 'Acest mesaj este deja publicat.';

  @override
  String get chatMessagePublishFailedTitle => 'Nu am putut publica acest mesaj';

  @override
  String get chatMessagePublishFailedBody =>
      'Ceva nu a mers bine. Încearcă din nou într-un moment.';

  @override
  String get chatMessagePublishLimitTitle => 'Mai încet';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Poți publica din nou în $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Publici prea repede. Încearcă din nou într-un moment.';

  @override
  String get chatMessageDeletePublished =>
      'Aceasta elimină și copiile trimise către canalele care urmăresc acest canal.';

  @override
  String get chatMessageEditPublishedTitle => 'Editezi mesajul publicat?';

  @override
  String get chatMessageEditPublishedBody =>
      'Aceasta actualizează copiile trimise către canalele care urmăresc acest canal.';

  @override
  String get chatMessageEditPublishedSave => 'Salvează';

  @override
  String get chatMessageEditLimitTitle => 'Mai încet';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Poți edita din nou acest mesaj publicat în $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Editezi acest mesaj publicat prea repede. Încearcă din nou într-o clipă.';

  @override
  String get chatMessageOriginalDeleted => '[Mesajul original a fost șters]';

  @override
  String get userTagCommunity => 'Comunitate';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username a setat acest canal să urmărească $source. Mesajele publicate acolo vor apărea aici.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username a setat acest canal să urmărească $source.';
  }

  @override
  String get publishNudgeNotSent => 'Încă nu a fost trimis urmăritorilor.';

  @override
  String get publishNudgeHideForever => 'Nu mai afișa';

  @override
  String get publishNudgeDismiss => 'Închide';

  @override
  String get channelSettingsFollowedChannels => 'Canale urmărite';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Canale de anunțuri pe care le urmărește acest canal. Nu mai urmări pentru a nu mai primi copii.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Canale de anunțuri urmărite de canalele din această comunitate.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'De la $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Actualizările sunt întrerupte deoarece canalul sursă nu mai este disponibil.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Nu mai urmări $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Acest canal nu va mai primi copii de la acel canal de anunțuri.';

  @override
  String get channelSettingsUnfollow => 'Nu mai urmări';

  @override
  String get crosspostCommunityTitle => 'Comunitate';

  @override
  String get crosspostGoToCommunity => 'Mergi la comunitate';

  @override
  String get crosspostJoinCommunity => 'Alătură-te comunității';

  @override
  String get crosspostSourceFailed =>
      'Nu am putut încărca această comunitate. Încearcă din nou peste o clipă.';

  @override
  String crosspostMembers(int count) {
    return '$count membri';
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
      other: '$count de minute',
      few: '$count minute',
      one: '$count minut',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de secunde',
      few: '$count secunde',
      one: '$count secundă',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Tip de canal neacceptat';

  @override
  String get channelUnsupportedBody =>
      'Această versiune a aplicației nu acceptă acest tip de canal.';

  @override
  String get channelDetailsUnsupportedChannel => 'Canal neacceptat';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Postări organizate pe subiecte și etichete';

  @override
  String get forumChannelTypeMedia => 'Media';

  @override
  String get forumChannelTypeMediaDescription =>
      'Postări construite în jurul imaginilor și videoclipurilor';

  @override
  String get forumNewPost => 'Postare nouă';

  @override
  String get forumNewMediaPost => 'Postare media nouă';

  @override
  String get forumSearchPosts => 'Caută postări';

  @override
  String get forumViewOptions => 'Sortare și afișare';

  @override
  String get forumSearchIndexing =>
      'Căutarea este încă în pregătire pentru această comunitate. Postările vor apărea aici imediat ce este gata.';

  @override
  String get forumNoPosts => 'Încă nu există postări';

  @override
  String get forumNoPostsHint => 'Fii primul care pornește o conversație aici.';

  @override
  String get forumNoSearchResults =>
      'Nicio postare nu corespunde căutării tale';

  @override
  String get forumNoSearchResultsHint =>
      'Încearcă alte cuvinte sau șterge filtrul de etichetă.';

  @override
  String get forumCreateFirstPost => 'Creează prima postare';

  @override
  String get forumOlderPosts => 'Postări mai vechi';

  @override
  String get forumPostsLoadFailed => 'Postările nu au putut fi încărcate.';

  @override
  String get forumRetry => 'Încearcă din nou';

  @override
  String get forumPostPinned => 'Fixat';

  @override
  String get forumPostLocked => 'Blocată';

  @override
  String get forumPostArchived => 'Arhivată';

  @override
  String get forumPostNewBadge => 'Nou';

  @override
  String get forumPostStarterDeleted => 'Mesajul original a fost șters.';

  @override
  String get forumPostBlockedAuthor =>
      'Postare de la cineva pe care l-ai blocat';

  @override
  String get threadBlockedAuthor =>
      'Fir de discuție de la cineva pe care l-ai blocat';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesaje noi',
      one: '$count mesaj nou',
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
  String get forumPostReact => 'Adaugă reacția implicită';

  @override
  String get forumOpenPost => 'Deschide postarea';

  @override
  String get forumEditTags => 'Editează etichetele';

  @override
  String get forumSaveTags => 'Salvează etichetele';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alege cel mult $count de etichete.',
      few: 'Alege cel mult $count etichete.',
      one: 'Alege cel mult o etichetă.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Fixează postarea';

  @override
  String get forumUnpinPost => 'Anulează fixarea postării';

  @override
  String get forumMarkPostRead => 'Marchează ca citit';

  @override
  String get forumReportPost => 'Raportează postarea';

  @override
  String get forumCopyPostLink => 'Copiază linkul';

  @override
  String get forumPostGuidelines => 'Reguli de postare';

  @override
  String get forumGuidelinesPlaceholder =>
      'Spune-le oamenilor ce să posteze aici și cum să posteze.';

  @override
  String get forumPostTitle => 'Titlu';

  @override
  String get forumPostMessage => 'Mesaj';

  @override
  String get forumPostMessagePlaceholder =>
      'Scrie primul mesaj al postării tale';

  @override
  String get forumPostMediaPlaceholder => 'Adaugă o descriere';

  @override
  String get forumPostTags => 'Etichete';

  @override
  String get forumPostTagsRequired => 'Etichete (obligatorii)';

  @override
  String get forumPostAddMedia => 'Adaugă media';

  @override
  String get forumPostAddFile => 'Adaugă fișier';

  @override
  String get forumPostRemoveAttachment => 'Elimină atașamentul';

  @override
  String get forumPostSubmit => 'Publică';

  @override
  String get forumPostTitleRequired => 'Dă un titlu postării tale.';

  @override
  String get forumPostMediaRequired =>
      'Adaugă cel puțin o imagine sau un videoclip pentru a posta aici.';

  @override
  String get forumPostContentRequired => 'Scrie un mesaj sau adaugă un fișier.';

  @override
  String get forumSortLatestActivity => 'Activitate recentă';

  @override
  String get forumSortCreationTime => 'Data postării';

  @override
  String get forumLayoutList => 'Vizualizare listă';

  @override
  String get forumLayoutGallery => 'Vizualizare galerie';

  @override
  String get forumNewPostsUnread => 'Afișează postările noi ca necitite';

  @override
  String get forumNewPostsUnreadDescription =>
      'Marchează acest canal ca necitit când cineva creează o postare.';

  @override
  String get forumPostSlowmode => 'Mod lent pentru postări';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Așteaptă între crearea postărilor. „$bypassSlowmodePermissionLabel” poate să ocolească această limită.';
  }

  @override
  String get forumMessageSlowmode => 'Mod lent pentru mesajele din postări';

  @override
  String get forumMessageSlowmodeDescription =>
      'Modul lent aplicat mesajelor din postările noi.';

  @override
  String get forumDefaultAutoArchive => 'Ascunde după inactivitate';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Postările noi sunt arhivate după această perioadă fără activitate.';

  @override
  String get forumDefaultReaction => 'Reacție implicită';

  @override
  String get forumSetDefaultReaction => 'Alege un emoji';

  @override
  String get forumChangeDefaultReaction => 'Schimbă';

  @override
  String get forumRemoveDefaultReaction => 'Elimină';

  @override
  String get forumDefaultSortOrder => 'Ordine implicită de sortare';

  @override
  String get forumDefaultLayout => 'Aspect implicit';

  @override
  String get forumTagMatchSetting => 'Filtru de etichete';

  @override
  String get forumTagMatchSome =>
      'Potrivește oricare dintre etichetele selectate';

  @override
  String get forumTagMatchAll => 'Potrivește toate etichetele selectate';

  @override
  String get forumRequireTag => 'Etichete obligatorii';

  @override
  String get forumRequireTagDescription =>
      'Oamenii trebuie să aleagă cel puțin o etichetă când creează o postare.';

  @override
  String get forumHideMediaDownloads => 'Ascunde opțiunile de descărcare media';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Ascunde opțiunile de descărcare, deschidere în browser și copiere a linkului pentru imaginile și videoclipurile din postări.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Etichete ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Etichetele îi ajută pe oameni să găsească și să filtreze postările. Doar moderatorii pot aplica etichetele moderate.';

  @override
  String get forumCreateTag => 'Creează etichetă';

  @override
  String get forumEditTag => 'Editează eticheta';

  @override
  String get forumSaveTag => 'Salvează eticheta';

  @override
  String get forumDeleteTag => 'Șterge eticheta';

  @override
  String get forumTagName => 'Nume etichetă';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Elimină emoji-ul';

  @override
  String get forumTagModerated => 'Doar moderatorii o pot aplica';

  @override
  String get forumTagModeratedDescription =>
      'Doar membrii care pot gestiona firele de discuție pot aplica sau elimina această etichetă.';

  @override
  String get forumTagModeratedBadge => 'Moderată';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Poți posta din nou peste $seconds de secunde.',
      few: 'Poți posta din nou peste $seconds secunde.',
      one: 'Poți posta din nou peste o secundă.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Începe în modul P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Audio și video circulă direct între participanți, cu o latență mai mică. Ceilalți participanți îți pot vedea adresa IP. Pot participa până la $maxParticipants persoane. Cine nu se poate conecta direct nu poate participa până când cineva trece la un apel standard.';
  }

  @override
  String get voiceP2pStartConfirm => 'Pornește în modul P2P';

  @override
  String get voiceP2pStartStandard => 'Pornește apel standard';

  @override
  String get voiceP2pJoinTitle => 'Participi la un apel P2P?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Acest apel conectează participanții direct. Ceilalți participanți îți pot vedea adresa IP. Pot participa până la $maxParticipants persoane. Dacă nu te poți conecta direct, nu poți participa până când cineva trece la un apel standard.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Acest canal permite doar apeluri P2P. Participanții se conectează direct și îți pot vedea adresa IP. Pot participa până la $maxParticipants persoane. Dacă nu te poți conecta direct, nu poți participa.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Alătură-te';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Nu mai întreba, acceptă întotdeauna';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Acceptă întotdeauna să te alături apelurilor P2P';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Alătură-te apelurilor P2P fără confirmare. Ceilalți participanți îți pot vedea adresa IP.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Conexiune directă. Media este criptată între participanți.';

  @override
  String get voiceP2pSwitchToStandard => 'Comută la apel standard';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Toți cei din apel trec la un apel standard prin server.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Nu s-a putut stabili o conexiune directă. Părăsește apelul sau trece-i pe toți la un apel standard.';

  @override
  String get voiceP2pUnavailableError =>
      'Apelurile P2P nu sunt disponibile momentan.';

  @override
  String get voiceP2pConsentRequiredError =>
      'Acest apel este P2P și are nevoie de acordul tău ca să te alături.';

  @override
  String get voiceChannelFullError => 'Acest apel este plin.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Partajarea ecranului de pe acest dispozitiv nu este disponibilă în apelurile P2P.';

  @override
  String get channelMenuJoinP2p => 'Pornește apel P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'Doar apeluri P2P';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Participanții se conectează direct și își pot vedea unii altora adresele IP. Toată lumea trebuie să fie de acord înainte de a se alătura. Pot participa până la $maxParticipants persoane.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Nu se poate stabili o conexiune directă cu $name';
  }

  @override
  String get favoritesRenameCategory => 'Redenumește categoria';

  @override
  String get friendAcceptFailedTitle =>
      'Nu s-a putut accepta cererea de prietenie';

  @override
  String get friendAcceptUnavailable =>
      'Această cerere de prietenie nu mai este disponibilă. Reîmprospătează și încearcă din nou.';

  @override
  String get friendAcceptClaimToAccept =>
      'Finalizează înregistrarea pentru a accepta cererile de prietenie.';

  @override
  String get friendAcceptFailedMessage =>
      'Nu s-a putut accepta cererea de prietenie. Încearcă din nou.';

  @override
  String get friendCancelFailedTitle =>
      'Nu s-a putut anula cererea de prietenie';

  @override
  String get friendIgnoreFailedTitle =>
      'Nu s-a putut ignora cererea de prietenie';

  @override
  String get friendIgnoreFailedMessage =>
      'Nu s-a putut ignora cererea de prietenie. Încearcă din nou.';

  @override
  String get friendRemoveFailedTitle => 'Nu s-a putut elimina prietenul';

  @override
  String get friendRemoveFailedMessage =>
      'Nu s-a putut elimina acest prieten. Încearcă din nou.';

  @override
  String get userBlockFailedTitle => 'Nu s-a putut bloca utilizatorul';

  @override
  String get userBlockSystemAccount => 'Acest cont nu poate fi blocat.';

  @override
  String get userBlockFailedMessage =>
      'Nu s-a putut bloca acest utilizator. Încearcă din nou.';

  @override
  String get userUnblockFailedTitle => 'Nu s-a putut debloca utilizatorul';

  @override
  String get userUnblockFailedMessage =>
      'Nu s-a putut debloca acest utilizator. Încearcă din nou.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Anulezi cererea de prietenie către $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Ceva nu a mers bine';

  @override
  String get errorUnexpectedTryAgain =>
      'A apărut o eroare neașteptată. Încearcă din nou.';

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
  String get errorMessagingPausedTitle => 'Trimiterea de mesaje este în pauză';

  @override
  String get errorMessagingPausedMessage =>
      'Trimiterea de mesaje este în pauză pentru contul tău. Uită-te în e-mail: te așteaptă un pas rapid ca să poți continua.';

  @override
  String get errorFeatureDisabledTitle => 'Funcție dezactivată temporar';

  @override
  String get errorFeatureDisabledMessage =>
      'Această funcție este întreruptă. Încearcă din nou mai târziu.';

  @override
  String get dmErrorStartConversationTitle =>
      'Nu s-a putut începe această conversație';

  @override
  String get dmErrorCannotMessageMessage =>
      'Este posibil să nu accepte mesaje de la tine sau să nu mai aveți o comunitate în comun.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Acest utilizator nu mai există. Reîmprospătează și încearcă din nou.';

  @override
  String get dmErrorClaimMessage =>
      'Trebuie să-ți revendici contul înainte de a putea începe un mesaj direct.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Trebuie să-ți verifici adresa de e-mail înainte de a putea începe un mesaj direct.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Acest grup are prea multe persoane';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Ai adăugat mai multe persoane decât permite un DM de grup. Elimină câteva și încearcă din nou.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Ai atins limita de DM-uri de grup';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Tu sau cineva pe care îl adaugi a atins deja numărul maxim de DM-uri de grup deschise. Părăsește unul și încearcă din nou.';

  @override
  String get groupDmAddFailedTitle => 'Nu s-a putut adăuga în grup';

  @override
  String get groupDmInviteFailedTitle =>
      'Nu s-a putut crea linkul de invitație';

  @override
  String get dmCloseFailedTitle => 'Nu s-a putut închide DM-ul';

  @override
  String get groupDmLeaveFailedTitle => 'Nu s-a putut părăsi grupul';

  @override
  String get inviteJoinFailedTitle => 'Nu te-ai putut alătura comunității';

  @override
  String get inviteErrorPausedMessage =>
      'Administratorii au întrerupt invitațiile, așa că nu te poți alătura acum.';

  @override
  String get inviteErrorAtCapacityTitle =>
      'Comunitatea a atins capacitatea maximă';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Această comunitate a atins numărul maxim de membri și nu mai acceptă alți membri în acest moment.';

  @override
  String get inviteErrorPresenceTitle => 'Este necesară o conexiune la gateway';

  @override
  String get inviteErrorPresenceMessage =>
      'Invitațiile temporare necesită o conexiune activă. Verifică-ți conexiunea și încearcă din nou.';

  @override
  String get inviteErrorBannedTitle => 'Ai interdicție';

  @override
  String get inviteErrorBannedMessage =>
      'Ai interdicție în această comunitate și nu te poți alătura.';

  @override
  String get inviteErrorIpBannedTitle => 'IP-ul tău are interdicție';

  @override
  String get inviteErrorIpBannedMessage =>
      'Adresa ta IP are interdicție în această comunitate și nu te poți alătura.';

  @override
  String get inviteErrorClaimTitle => 'Verificarea contului este necesară';

  @override
  String get inviteErrorClaimMessage =>
      'Adaugă mai întâi o adresă de e-mail și o parolă la contul tău.';

  @override
  String get leaveCommunityFailedTitle => 'Nu s-a putut părăsi comunitatea';

  @override
  String get leaveCommunityFailedMessage =>
      'Nu s-a putut părăsi comunitatea acum. Încearcă din nou mai târziu.';

  @override
  String get chatSendFailedTitle => 'Mesajul tău nu a fost trimis';

  @override
  String get chatSendFailedMessage => 'Încearcă să trimiți din nou mesajul.';

  @override
  String get chatSendTooQuickTitle => 'Trimiți mesaje prea repede';

  @override
  String get chatRateLimitedMessage =>
      'Mai încet – așteaptă un moment înainte de a încerca din nou.';

  @override
  String get chatMatureContentTitle => 'Conținutul matur nu este permis';

  @override
  String get chatMatureContentGuildMessage =>
      'Acest canal nu este marcat pentru conținut matur. Conținutul matur poate fi trimis doar în canalele marcate pentru conținut matur. Roagă un moderator să actualizeze acest canal, dacă este cazul.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Tu sau persoana căreia îi scrii ați ales să blocați conținutul sensibil în mesajele directe. Fiecare dintre voi poate modifica acest lucru în $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Acest grup nu este marcat pentru conținut matur. Proprietarul grupului poate activa „Conținut matur” în setările grupului dacă toți membrii grupului au cel puțin 18 ani.';

  @override
  String get chatFileTooLargeTitle => 'Fișierul este prea mare';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Unul sau mai multe fișiere pe care încerci să le încarci depășesc dimensiunea maximă de $maxSize per fișier.';
  }

  @override
  String get chatHeavyTitle => 'Uau, e prea mult';

  @override
  String get chatReactionsHeavyMessage =>
      'Acesta este un mesaj foarte încărcat. Unele reacții trebuie eliminate înainte de a putea adăuga altele.';

  @override
  String get chatReactionTimedOut =>
      'Nu poți adăuga reacții noi cât timp ești în timeout.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de fișiere',
      few: '$count fișiere',
      one: '$count fișier',
    );
    return 'Poți încărca doar $_temp0 o dată. Încearcă din nou cu mai puține fișiere.';
  }

  @override
  String get chatEditTooQuickTitle => 'Editezi mesajele prea repede';

  @override
  String get chatEditFailedMessage => 'Încearcă să-ți editezi din nou mesajul.';

  @override
  String get chatDeleteTooQuickTitle => 'Ștergi mesajele prea repede';

  @override
  String get chatDeleteTooQuickMessage =>
      'Așteaptă un moment înainte să ștergi mai multe mesaje.';

  @override
  String get chatDeleteFailedTitle => 'Mesajul nu a putut fi șters';

  @override
  String get chatDeleteFailedMessage => 'Încearcă să ștergi din nou mesajul.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Nu s-a putut șterge atașamentul';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Încearcă din nou să ștergi atașamentul.';

  @override
  String get chatAltTextFailedTitle =>
      'Nu s-a putut actualiza textul alternativ';

  @override
  String get chatAltTextUnknownMessage => 'Acest mesaj nu mai există.';

  @override
  String get chatAltTextNoPermission => 'Nu poți edita acest mesaj.';

  @override
  String get chatAltTextUnavailable =>
      'Editarea este temporar indisponibilă. Te rugăm să încerci din nou mai târziu.';

  @override
  String get chatAltTextFailedMessage =>
      'Nu s-a putut actualiza textul alternativ. Încearcă din nou.';

  @override
  String get chatPinFailedTitle => 'Nu s-a putut fixa mesajul';

  @override
  String get chatUnpinFailedTitle => 'Nu s-a putut anula fixarea mesajului';

  @override
  String get chatPinFailedMessage =>
      'Ceva nu a mers bine. Încearcă din nou mai târziu.';

  @override
  String get chatPinBlockedMessage =>
      'Nu poți interacționa cu acest utilizator acum.';

  @override
  String get bookmarkLimitTitle => 'Limită de mesaje salvate atinsă';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de mesaje salvate',
      few: '$count mesaje salvate',
      one: '$count mesaj salvat',
    );
    return 'Ai ajuns la $_temp0. Elimină unul ca să adaugi altul.';
  }

  @override
  String get savedMediaLimitTitle => 'Limita de media salvată a fost atinsă';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de elemente media salvate',
      few: '$count elemente media salvate',
      one: '$count element media salvat',
    );
    return 'Ai ajuns la limita de $_temp0. Elimină unul ca să adaugi altul.';
  }

  @override
  String get errorContentBlockedTitle => 'Conținut blocat';

  @override
  String get errorContentBlockedMessage =>
      'Acțiunea ta nu a putut fi finalizată deoarece a fost semnalată de sistemele noastre de siguranță. Dacă crezi că este o greșeală, te rugăm să contactezi asistența.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Acțiunea ta nu a putut fi finalizată deoarece a fost semnalată de sistemele noastre de siguranță. Dacă crezi că este o greșeală, te rugăm să contactezi administratorii acestei instanțe.';

  @override
  String get channelDeletedToast => 'Canal șters';

  @override
  String get categoryDeletedToast => 'Categorie ștearsă';

  @override
  String get channelDeleteNoPermissionTitle => 'Nu poți șterge asta';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Nu ai permisiunea de a șterge acest canal.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Nu ai permisiunea de a șterge această categorie.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Deja șters';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Acest canal nu mai există. Este posibil să fi fost deja șters.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Această categorie nu mai există. Este posibil să fi fost deja ștearsă.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Nu s-a putut șterge acest canal';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Nu s-a putut șterge această categorie';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Nu s-au putut actualiza permisiunile canalului';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Nu am putut salva setările canalului';

  @override
  String get emojiSlotsFullTitle =>
      'Nu sunt sloturi disponibile pentru emoji-uri';

  @override
  String get stickerSlotsFullTitle =>
      'Nu sunt sloturi disponibile pentru stickere';

  @override
  String get emojiSomeFailedMessage =>
      'Revizuiește aceste fișiere și încearcă din nou cu imagini mai mici sau mai simple.';

  @override
  String get emojiNameInvalidCharacters =>
      'Numele emoji-urilor pot conține doar litere, cifre și underscore.';

  @override
  String get emojiErrorGoneTitle => 'Acest emoji nu mai există';

  @override
  String get emojiRenameGoneMessage =>
      'Este posibil să fi fost șters. Numele a revenit la cel inițial.';

  @override
  String get emojiRenameNoPermissionTitle => 'Nu poți redenumi acest emoji';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Nu ai permisiunea de a redenumi acest emoji. Numele a revenit la cel anterior.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Te rugăm să aștepți un moment și să încerci să redenumești din nou.';

  @override
  String get emojiRenameFailedMessage =>
      'Numele a revenit la cel anterior. Încearcă din nou mai târziu.';

  @override
  String get emojiDeleteGoneMessage => 'Se pare că a fost deja șters.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Nu poți șterge acest emoji';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Nu ai permisiunea de a șterge acest emoji.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Te rugăm să aștepți un moment și să încerci să ștergi din nou.';

  @override
  String get stickerTooLargeTitle => 'Stickerul este prea mare';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Serviciul de încărcare a respins acest sticker deoarece este mai mare de $maxSize. Încearcă un fișier mai mic, o imagine mai simplă sau o animație mai scurtă.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'A apărut o eroare la pregătirea acestui sticker. Încearcă alt fișier sau încearcă din nou mai târziu.';

  @override
  String get stickerUpdateFailedTitle => 'Nu s-a putut actualiza acest sticker';

  @override
  String get moderationTimeoutFailed =>
      'Nu s-a putut aplica timeout membrului. Încearcă din nou.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Nu s-a putut elimina timeoutul. Încearcă din nou.';

  @override
  String get moderationKickFailed =>
      'Nu s-a putut elimina membrul. Încearcă din nou.';

  @override
  String get moderationBanFailed =>
      'Nu s-a putut aplica interdicția membrului. Încearcă din nou.';

  @override
  String get transferOwnershipFailedTitle => 'Transferul proprietății a eșuat';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Proprietatea nu a putut fi transferată către $username momentan.';
  }

  @override
  String get revokeBanFailedTitle => 'Nu s-a putut revoca interdicția';

  @override
  String get voiceModerationNoPermissionTitle => 'Nu poți face asta';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Nu ai permisiunea să faci asta acestui membru.';

  @override
  String get voiceModerationLeftTitle => 'A părăsit apelul';

  @override
  String get voiceModerationLeftMessage =>
      'Acest membru nu mai este conectat la canalul vocal.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Membrul nu a fost găsit';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Acest membru nu mai este în comunitate. Reîmprospătează și încearcă din nou.';

  @override
  String get voiceJoinTimedOut =>
      'Nu te poți alătura cât timp ești în timeout.';

  @override
  String get voiceJoinClaimAccount =>
      'Revendică-ți contul pentru a te alătura acestui canal vocal.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Revendică-ți contul pentru a iniția sau a te alătura apelurilor 1:1.';

  @override
  String get voiceJoinUserLimit =>
      'Acest canal vocal a atins limita de utilizatori. Încearcă din nou mai târziu sau alătură-te unui alt canal.';

  @override
  String get voiceJoinConnectionLimit =>
      'Ai atins limita de conexiuni a acestui canal vocal.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Acest canal vocal nu mai este disponibil.';

  @override
  String get avatarUploadFailedTitle => 'Nu s-a putut încărca avatarul';

  @override
  String get bannerUploadFailedTitle => 'Nu s-a putut încărca bannerul';

  @override
  String get animatedImageUseStatic => 'Încarcă în schimb o imagine statică.';

  @override
  String get passkeyDeleteFailedTitle => 'Nu s-a putut șterge cheia de acces';

  @override
  String get premiumPaymentsUnavailableTitle => 'Plățile nu sunt disponibile';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Plățile sunt temporar indisponibile. Încearcă din nou peste câteva momente.';

  @override
  String get premiumNoSubscriptionTitle => 'Fără abonament activ';

  @override
  String get premiumNoSubscriptionMessage =>
      'Nu am putut găsi un abonament activ pentru acest cont. Reîmprospătează și încearcă din nou.';

  @override
  String get premiumAlreadyCancelingTitle => 'Anulare deja programată';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Abonamentul tău este deja setat să se anuleze la sfârșitul perioadei de facturare.';

  @override
  String get premiumNotCancelingTitle =>
      'Abonamentul nu este programat pentru anulare';

  @override
  String get premiumNotCancelingMessage =>
      'Abonamentul tău nu este setat pentru anulare, așa că nu este nimic de reactivat.';

  @override
  String get premiumCancelFailedTitle => 'Nu s-a putut anula abonamentul';

  @override
  String get premiumCancelFailedMessage =>
      'A apărut o eroare la anularea abonamentului. Te rugăm să încerci din nou mai târziu.';

  @override
  String get premiumReactivateFailedTitle =>
      'Nu s-a putut reactiva abonamentul';

  @override
  String get premiumReactivateFailedMessage =>
      'A apărut o eroare la reactivarea abonamentului. Te rugăm să încerci din nou mai târziu.';

  @override
  String get premiumRefundConfirmTitle =>
      'Rambursezi cea mai recentă achiziție?';

  @override
  String get premiumRefundConfirmBody =>
      'Aceasta rambursează cea mai recentă factură și anulează orice abonament asociat. Nu vei mai putea să-ți rambursezi singur banii timp de 30 de zile.';

  @override
  String get premiumRefundConfirm => 'Rambursează achiziția';

  @override
  String get premiumRefundIssuedToast =>
      'Rambursare emisă. Poate dura câteva zile lucrătoare până apare.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'În afara perioadei de rambursare';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Cea mai recentă achiziție nu mai este în perioada de rambursare. Contactează asistența pentru probleme de facturare.';

  @override
  String get premiumRefundCooldownTitle => 'Ai cerut recent o rambursare';

  @override
  String get premiumRefundCooldownMessage =>
      'Ai folosit deja recent o rambursare self-service. Poți cere din nou o rambursare după ce se încheie perioada de așteptare.';

  @override
  String get premiumRefundNothingTitle => 'Nimic de rambursat';

  @override
  String get premiumRefundNothingMessage =>
      'Nu am putut găsi o achiziție recentă de rambursat în acest cont.';

  @override
  String get premiumRefundFailedTitle =>
      'Nu s-a putut rambursa această achiziție';

  @override
  String get premiumRefundFailedMessage =>
      'A apărut o eroare la emiterea rambursării. Contactează asistența dacă problema persistă.';

  @override
  String get premiumVerifyEmailTitle =>
      'Verifică-ți mai întâi adresa de e-mail';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Trebuie să-ți verifici adresa de e-mail înainte de a putea achiziționa $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle =>
      'Finalizarea comenzii nu este disponibilă';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Finalizarea comenzii este blocată pentru acest cont. Contactează $supportEmail dacă ai nevoie de ajutor.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Finalizarea comenzii este blocată pentru acest cont.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Nu se poate realiza conexiunea la $domain. Verifică conexiunea la internet și încearcă din nou.';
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
