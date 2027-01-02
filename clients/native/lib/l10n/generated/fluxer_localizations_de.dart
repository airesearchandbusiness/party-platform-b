// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class FluxerLocalizationsDe extends FluxerLocalizations {
  FluxerLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get reconnectingTitle => 'Wir haben\'s vermasselt!';

  @override
  String get chatJumpToPresent => 'Zum Ende springen';

  @override
  String get chatViewingOlderMessages => 'Du siehst dir ältere Nachrichten an';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Zur ersten ungelesenen Nachricht springen';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Als gelesen markieren';

  @override
  String get chatNewMessagesBarMarkRead => 'Als gelesen markieren';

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

    return '$unreadCountString+ neue Nachrichten seit $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount neue Nachrichten',
      one: '$unreadCount neue Nachricht',
    );
    return '$_temp0 seit $compactTime';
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

    return '$unreadCountString+ neue seit $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount neue',
      one: '$unreadCount neue',
    );
    return '$_temp0 seit $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Mit der Instanz stimmt etwas nicht.\nSollte gleich behoben sein!';

  @override
  String get gatewayReconnectingToast => 'Verbindung wird wiederhergestellt…';

  @override
  String get gatewayReconnectTryAgain => 'Erneut versuchen';

  @override
  String get gatewayConnectedToast => 'Verbunden';

  @override
  String gatewayOfflineToast(String productName) {
    return 'You\'re offline. $productName reconnects when you\'re back online.';
  }

  @override
  String get sessionExpiredToast =>
      'Deine Sitzung ist abgelaufen. Bitte melde dich erneut an.';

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
    return 'Dein Account wird am $date gelöscht. Wenn du dich vorher anmeldest, wird die Löschung abgebrochen.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Dein Account ist zur Löschung vorgemerkt. Wenn du dich vor dem Löschdatum anmeldest, wird die Löschung abgebrochen.';

  @override
  String get accountDeletionImmediateNotice =>
      'Wir löschen deinen Account jetzt. Wenn dein Account eine E-Mail-Adresse hat, schicken wir dir eine E-Mail, sobald das erledigt ist.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Wir löschen deinen Account jetzt.';

  @override
  String get accountDisabledNotice =>
      'Dein Account ist deaktiviert. Melde dich wieder an, wann immer du ihn nutzen möchtest.';

  @override
  String splashStartupFailed(String error) {
    return 'Konnte nicht starten: $error';
  }

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get splashConnectionLost => 'Verbindung unterbrochen';

  @override
  String get splashViewOnStatusPage => 'Auf der Statusseite anzeigen';

  @override
  String get splashConnectionIssuesPrompt => 'Verbindungsprobleme?';

  @override
  String get splashStatusPageLink => 'Statusseite';

  @override
  String get splashReadIncident => 'Störung anzeigen';

  @override
  String get splashIncidentHistory => 'Störungsverlauf';

  @override
  String get nagbarLearnMore => 'Mehr erfahren';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Wartungsarbeiten sind für $localizedTime geplant. Voraussichtliche Dauer: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Wartungsarbeiten laufen. Voraussichtliche Dauer: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Wartung abgeschlossen.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Hallo $displayName, beanspruche deinen Account, um den Verlust des Zugriffs zu verhindern.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Hallo $displayName, bitte bestätige deine E-Mail-Adresse.';
  }

  @override
  String get verificationResendEmail => 'E-Mail erneut senden';

  @override
  String get verificationEmailSent =>
      'Verifizierungs-E-Mail gesendet. Posteingang prüfen.';

  @override
  String get verificationEmailRateLimited =>
      'Du hast zu viele Verifizierungs-E-Mails angefordert. Bitte warte einen Moment und versuche es erneut.';

  @override
  String get nagbarOpenSettings => 'Einstellungen öffnen';

  @override
  String get systemPermissionSettingsTitle => 'Berechtigung aktivieren';

  @override
  String get systemPermissionSettingsOpenSettings => 'Einstellungen öffnen';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName hat keinen Zugriff auf dein Mikrofon. Du kannst den Zugriff in den Datenschutzeinstellungen deines Geräts aktivieren.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName hat keinen Zugriff auf deine Kamera. Du kannst den Zugriff in den Datenschutzeinstellungen deines Geräts aktivieren.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName hat keinen Zugriff auf deine Fotomediathek. Du kannst den Zugriff in den Privatsphäre-Einstellungen deines Geräts aktivieren.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName hat keine Berechtigung, Benachrichtigungen zu senden. Du kannst sie in deinen Geräteeinstellungen aktivieren.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Dein Abonnement konnte nicht erneuert werden, aber du hast bis zum $graceDate weiterhin Zugriff auf die $productName-Vorteile. Handle jetzt, sonst verlierst du alle Vorteile.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Dein $productName-Abonnement konnte nicht verlängert werden. Du behältst deine $productName-Vorteile bis zum $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Dein $productName-Abonnement ist abgelaufen. Erneuere es jetzt, um deine Vorteile zu behalten.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Dein $productName-Abonnement ist abgelaufen.';
  }

  @override
  String get nagbarManageSubscription => 'Abonnement verwalten';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Willkommen bei $productFullName. Entdecke deine $productName-Vorteile und verwalte dein Abonnement.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return '$productName-Funktionen ansehen';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Du hast einen neuen Geschenkcode in deinem Geschenkelager.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Du hast $count neue Geschenk-Codes in deinem Inventar.';
  }

  @override
  String get nagbarViewGiftInventory => 'Geschenkinventar ansehen';

  @override
  String get nagbarVisionaryMfa =>
      'Aktiviere die Zwei-Faktor-Authentifizierung, um dein Visionary-Konto zu schützen.';

  @override
  String get nagbarEnableMfa => '2FA aktivieren';

  @override
  String nagbarGuildMembershipCta(String communityName) {
    return 'Tritt $communityName bei, um mit dem Team zu chatten und auf dem Laufenden zu bleiben.';
  }

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String nagbarJoinCommunity(String communityName) {
    return '$communityName beitreten';
  }

  @override
  String get nagbarPushNotification =>
      'Aktiviere Benachrichtigungen, damit du keine Nachrichten und Erwähnungen verpasst.';

  @override
  String get nagbarEnableNotifications => 'Benachrichtigungen aktivieren';

  @override
  String get email => 'E-Mail';

  @override
  String get emailInvalid => 'Bitte gib eine gültige E-Mail-Adresse ein.';

  @override
  String get password => 'Passwort';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get logIn => 'Anmelden';

  @override
  String get logInWithPasskey => 'Mit einem Passkey anmelden';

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
          'Mit der Anmeldung akzeptierst du die <terms>Nutzungsbedingungen</terms> und die <privacy>Datenschutzerklärung</privacy>.',
      'terms':
          'Mit der Anmeldung akzeptierst du die <terms>Nutzungsbedingungen</terms>.',
      'other':
          'Mit der Anmeldung akzeptierst du die <privacy>Datenschutzerklärung</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return 'Mit $provider fortfahren';
  }

  @override
  String get organizationSsoProvider =>
      'Melde dich mit dem SSO-Anbieter deiner Organisation an.';

  @override
  String get failedToStartSso => 'SSO konnte nicht gestartet werden';

  @override
  String get ssoCancelled => 'SSO-Anmeldung wurde abgebrochen';

  @override
  String preferSso(String provider) {
    return 'Bevorzugst du SSO? Mit $provider fortfahren.';
  }

  @override
  String get needAccountPrompt => 'Du brauchst einen Account? ';

  @override
  String get register => 'Registrieren';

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
  String get orDivider => 'ODER';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get ipAuthCheckEmail => 'Prüfe deine E-Mails';

  @override
  String ipAuthDescription(String email) {
    return 'Wir haben einen Link zur Autorisierung dieser Anmeldung per E-Mail gesendet. Bitte öffne deinen Posteingang für $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Verbindung unterbrochen';

  @override
  String get ipAuthConnectionLostDescription =>
      'Die Verbindung ist während des Wartens auf die Autorisierung verloren gegangen. Bitte versuche es erneut.';

  @override
  String get ipAuthLinkExpired => 'Anmelde-Link abgelaufen';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Dieser Autorisierungslink ist abgelaufen. Bitte melde dich erneut an.';

  @override
  String get ipAuthResendEmail => 'E-Mail erneut senden';

  @override
  String get ipAuthResent => 'Erneut gesendet';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Zurück';

  @override
  String get next => 'Weiter';

  @override
  String get create => 'Erstellen';

  @override
  String get mfaTitle => 'Zwei-Faktor-Authentifizierung';

  @override
  String get mfaChooseMethod => 'Wähle eine Verifizierungsmethode';

  @override
  String get mfaMethodTotp => 'Authenticator-App';

  @override
  String get mfaMethodWebauthn => 'Sicherheitsschlüssel / Passkey';

  @override
  String get mfaTotpDescription =>
      'Gib den 6-stelligen Code aus deiner Authenticator-App oder einen deiner Backup-Codes ein.';

  @override
  String get mfaCodeLabel => 'Code';

  @override
  String get mfaTryAnotherMethod => 'Andere Methode versuchen';

  @override
  String get mfaPasskeyUnavailable =>
      'Passkeys dieser Instanz funktionieren in dieser App nicht, und dein Account hat keine andere Verifizierungsmethode. Melde dich stattdessen im Web an.';

  @override
  String get mfaUseSecurityKey =>
      'Stattdessen Sicherheitsschlüssel/Passkey verwenden';

  @override
  String get mfaUseBackupCode => 'Backup-Code verwenden';

  @override
  String get mfaUseAuthenticatorCode =>
      'Code aus der Authenticator-App verwenden';

  @override
  String get accountSelectorTitle => 'Account auswählen';

  @override
  String get accountSelectorDescription =>
      'Wähle einen Account aus, um fortzufahren, oder füge einen anderen hinzu.';

  @override
  String get accountAdd => 'Einen Account hinzufügen';

  @override
  String get accountRemoveDescription =>
      'Dadurch wird die gespeicherte Sitzung für diesen Account entfernt.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Von $identifier abmelden?';
  }

  @override
  String get accountExpired => 'Abgelaufen';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Deine Sitzung für $name ist abgelaufen. Melde dich erneut an.';
  }

  @override
  String get accountManageTitle => 'Accounts verwalten';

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
      'Accountwechsel fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get profileTabMenuSwitchAccounts => 'Accounts wechseln';

  @override
  String get statusChangeSheetTitle => 'Status festlegen';

  @override
  String get statusOnlineStatusSection => 'Online-Status';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusIdle => 'Inaktiv';

  @override
  String get statusDnd => 'Bitte nicht stören';

  @override
  String get statusInvisible => 'Unsichtbar';

  @override
  String get statusOffline => 'Offline';

  @override
  String get statusUntilIChangeIt => 'Bis ich es ändere';

  @override
  String get statusDontClear => 'Nicht löschen';

  @override
  String get statusFor10Seconds => 'Für 10 Sekunden';

  @override
  String get statusClearAfter10Seconds => '10 Sekunden';

  @override
  String get statusClearAfter15Minutes => '15 Minuten';

  @override
  String get statusClearAfter30Minutes => '30 Minuten';

  @override
  String get statusClearAfter1Hour => '1 Stunde';

  @override
  String get statusClearAfter3Hours => '3 Stunden';

  @override
  String get statusClearAfter4Hours => '4 Stunden';

  @override
  String get statusClearAfter8Hours => '8 Stunden';

  @override
  String get statusClearAfter24Hours => '24 Stunden';

  @override
  String get statusClearAfter3Days => '3 Tage';

  @override
  String get statusDndDescription =>
      'Du erhältst keine Benachrichtigungen auf dem Desktop';

  @override
  String get statusInvisibleDescription => 'Du wirst als offline angezeigt';

  @override
  String get customStatusSetTitle => 'Eigenen Status festlegen';

  @override
  String get customStatusCurrentHint => 'Eigener Status';

  @override
  String get customStatusClear => 'Eigenen Status löschen';

  @override
  String get customStatusPlaceholder => 'Was gibt\'s Neues?';

  @override
  String get customStatusChooseEmoji => 'Emoji auswählen';

  @override
  String get customStatusClearAfter => 'Löschen nach';

  @override
  String get customStatusSave => 'Speichern';

  @override
  String get accountActive => 'Aktiver Account';

  @override
  String get signOut => 'Abmelden';

  @override
  String get suspendedTemporaryTitle => 'Account gesperrt';

  @override
  String get suspendedBannedTitle => 'Account dauerhaft gesperrt';

  @override
  String get suspendedClosedTitle => 'Account geschlossen';

  @override
  String get suspendedWhatHappened => 'Was passiert ist';

  @override
  String get suspendedWhy => 'Warum';

  @override
  String get suspendedHowWeDecided => 'So haben wir entschieden';

  @override
  String get suspendedHowToAppeal => 'So legst du Einspruch ein';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Hinweis von unserem Team: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Entscheidungs-ID: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Regel: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Wenn du denkst, dass wir uns geirrt haben, schreib eine E-Mail an $email und gib deinen Benutzernamen an.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Wenn du denkst, dass wir uns geirrt haben, schreib bis zum $deadline eine E-Mail an $email. Gib die Entscheidungs-ID und deinen Benutzernamen an. Einsprüche sind kostenlos, und jeder wird von einer Person geprüft.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Wenn du denkst, dass wir uns geirrt haben, schreib bis zum $deadline eine E-Mail an $email. Schreib nach Möglichkeit von der E-Mail-Adresse deines Accounts und gib die Entscheidungs-ID an. Einsprüche sind kostenlos, und jeder wird von einer Person geprüft.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Wenn du möchtest, dass wir deinen Account und deine Daten löschen, schreib von der Adresse deines Accounts eine E-Mail an $email.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Wenn du möchtest, dass wir deinen Account und deine Daten löschen, schreib eine E-Mail an $email und gib deinen Benutzernamen an.';
  }

  @override
  String get suspendedBackToLogin => 'Zurück zum Login';

  @override
  String get forgotPasswordTitle => 'Passwort vergessen?';

  @override
  String get forgotPasswordDescription =>
      'Gib deine E-Mail-Adresse ein, und wir senden dir einen Link zum Zurücksetzen deines Passworts.';

  @override
  String get forgotPasswordSubmit => 'Zurücksetzungslink senden';

  @override
  String get forgotPasswordSentTitle => 'Prüfe deine E-Mails';

  @override
  String get forgotPasswordSentDescription =>
      'Wir haben Anweisungen zum Zurücksetzen des Passworts an deine E-Mail-Adresse gesendet. Bitte überprüfe deinen Posteingang und folge dem Link, um dein Passwort zurückzusetzen.';

  @override
  String get forgotPasswordBackToLogin => 'Zurück zum Login';

  @override
  String get resetPasswordTitle => 'Neues Passwort festlegen';

  @override
  String get resetPasswordDescription =>
      'Gib unten dein neues Passwort ein, um den Zurücksetzungsvorgang abzuschließen.';

  @override
  String get resetPasswordNewPassword => 'Neues Passwort';

  @override
  String get resetPasswordConfirm => 'Neues Passwort bestätigen';

  @override
  String get resetPasswordSubmit => 'Passwort zurücksetzen';

  @override
  String get resetPasswordMismatch => 'Passwörter stimmen nicht überein.';

  @override
  String get recoverAccountTitle => 'Konto wiederherstellen';

  @override
  String get recoverAccountDescription =>
      'Gib deinen Benutzernamen und den Wiederherstellungsschlüssel aus deinem Wiederherstellungskit ein und wähle dann ein neues Passwort.';

  @override
  String get recoverAccountNoKit =>
      'Kein Wiederherstellungsschlüssel? Frage einen Administrator dieser Instanz nach einem Link zum Zurücksetzen des Passworts.';

  @override
  String get recoveryKitTitle => 'Dein Wiederherstellungskit';

  @override
  String get recoveryKitCreatedDescription =>
      'Wenn du dein Passwort vergisst, ist dieses Kit der einzige Weg zurück in dein Konto. Bewahre es sicher auf, zum Beispiel in einem Passwort-Manager oder als ausgedruckte Kopie.';

  @override
  String get recoveryKitReplacedDescription =>
      'Dein altes Wiederherstellungsset funktioniert nicht mehr. Bewahre dieses neue sicher auf.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Dein Passwort wurde zurückgesetzt. Dein altes Recovery Kit ist nicht mehr gültig. Bewahre dieses neue sicher auf.';

  @override
  String get recoveryKitWarning =>
      'Jeder mit diesem Schlüssel kann dein Passwort zurücksetzen. Teile ihn niemals.';

  @override
  String get recoveryKitKeyLabel => 'Wiederherstellungsschlüssel';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName Wiederherstellungsschlüssel';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Bewahre diese Seite gut auf. Wenn du dein Passwort vergisst, kannst du sie verwenden, um wieder auf dein Konto zuzugreifen. Jeder, der diesen Wiederherstellungsschlüssel hat, kann dein Passwort zurücksetzen. Teile ihn also niemals.';

  @override
  String get recoveryKitInstanceLabel => 'Instanz';

  @override
  String get recoveryKitCreatedAtLabel => 'Erstellt';

  @override
  String get recoveryKitQrCaption =>
      'Scanne, um die Wiederherstellungsseite mit deinen ausgefüllten Daten zu öffnen.';

  @override
  String get recoveryKitStepsTitle => 'So stellen Sie Ihr Konto wieder her';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Gehe zu $recoverUrl oder scanne den QR-Code.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Gib deinen Benutzernamen und diesen Wiederherstellungsschlüssel ein.';

  @override
  String get recoveryKitStepPassword =>
      'Wähle ein neues Passwort. Du erhältst ein neues Recovery Kit und dieses hier wird ungültig.';

  @override
  String get recoveryKitBackupCodesTitle => 'Zwei-Faktor-Backup-Codes';

  @override
  String get recoveryKitBackupCodesNote =>
      'Jeder Code funktioniert einmal anstelle deiner Authentifizierungs-App.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Deine Backup-Codes konnten nicht geladen werden.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Meine Backup-Codes für die Zwei-Faktor-Authentifizierung in das gespeicherte Bild aufnehmen';

  @override
  String get recoveryKitCopy => 'Kopieren';

  @override
  String get recoveryKitCopied => 'Wiederherstellungsschlüssel kopiert';

  @override
  String get recoveryKitSaveImage => 'Bild speichern';

  @override
  String get recoveryKitSaved => 'Wiederherstellungskit gespeichert';

  @override
  String get recoveryKitSavedToPhotos =>
      'Wiederherstellungskit in Fotos gespeichert';

  @override
  String get recoveryKitSaveFailed =>
      'Das Wiederherstellungskit konnte nicht gespeichert werden. Versuche es erneut oder kopiere stattdessen den Schlüssel.';

  @override
  String get recoveryKitAcknowledge =>
      'Ich habe mein Wiederherstellungspaket irgendwo sicher abgelegt';

  @override
  String get recoveryKitCreateFailed =>
      'Wiederherstellungsschlüssel konnte nicht erstellt werden. Du kannst ihn später in deinen Kontoeinstellungen erstellen.';

  @override
  String get recoveryKitSectionTitle => 'Wiederherstellungskit';

  @override
  String get recoveryKitSectionDescription =>
      'Damit kannst du dein Passwort zurücksetzen, falls du es vergisst.';

  @override
  String get recoveryKitNone => 'Du hast noch kein Wiederherstellungspaket';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Erstellt $time';
  }

  @override
  String get recoveryKitCreate => 'Wiederherstellungspaket erstellen';

  @override
  String get recoveryKitCreateNew => 'Neues Kit erstellen';

  @override
  String get recoveryKitReplaceTitle =>
      'Neues Wiederherstellungspaket erstellen?';

  @override
  String get recoveryKitReplaceDescription =>
      'Dein aktuelles Kit funktioniert nicht mehr, sobald das neue erstellt wurde.';

  @override
  String get recoveryKitReminderTitle =>
      'Wiederherstellungsschlüssel speichern';

  @override
  String get recoveryKitReminderBody =>
      'Dein Konto hat keine E-Mail-Adresse. Wenn du dein Passwort vergisst, ist ein Wiederherstellungskit der einzige Weg zurück. Das dauert nur eine Minute.';

  @override
  String get registerUsernameSignInHint =>
      'Du meldest dich mit diesem Benutzernamen an. Wähle einen, den du dir merken kannst.';

  @override
  String get registerUsernameTaken =>
      'Dieser Benutzername ist bereits vergeben';

  @override
  String get registerUsernameAvailable => 'Dieser Benutzername ist verfügbar';

  @override
  String get claimAccountUsernameDescription =>
      'Beanspruche dein Konto, indem du einen Benutzernamen und ein Passwort wählst. Du meldest dich damit an, wähle also welche, die du dir merken kannst.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Dein Konto ist noch nicht beansprucht. Ohne Benutzername und Passwort kannst du dich nicht von anderen Geräten aus anmelden und könntest den Zugriff auf dein Konto verlieren. Beanspruche dein Konto jetzt, um es zu sichern.';

  @override
  String get registerTitle => 'Account erstellen';

  @override
  String get registerDisplayName => 'Anzeigename (optional)';

  @override
  String get registerDisplayNameHint => 'Wie sollen dich andere nennen?';

  @override
  String get registerUsername => 'Benutzername (optional)';

  @override
  String get registerUsernameHint =>
      'Für einen zufälligen Benutzernamen leer lassen';

  @override
  String get registerUsernameTagHint =>
      'Eine 4-stellige Kennung wird automatisch hinzugefügt, um die Einzigartigkeit zu gewährleisten';

  @override
  String get registerDateOfBirth => 'Geburtsdatum';

  @override
  String get registerDateOfBirthDone => 'Fertig';

  @override
  String get registerDateOfBirthNotSet => 'Nicht festgelegt';

  @override
  String get registerMonth => 'Monat';

  @override
  String get registerDay => 'Tag';

  @override
  String get registerYear => 'Jahr';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Ich stimme den <terms>Nutzungsbedingungen</terms> und der <privacy>Datenschutzerklärung</privacy> zu',
      'terms': 'Ich stimme den <terms>Nutzungsbedingungen</terms> zu',
      'other': 'Ich stimme der <privacy>Datenschutzerklärung</privacy> zu',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Ich stimme zu, dass diese Instanz keine anstößigen Inhalte und keine missbräuchlichen Nutzer duldet und dass ihre Administratoren Inhalte und Accounts entfernen können, die gegen diese Regeln verstoßen.';

  @override
  String get registerConfirmPassword => 'Passwort bestätigen';

  @override
  String get registerSubmit => 'Account erstellen';

  @override
  String get registerHaveAccount => 'Du hast bereits einen Account? ';

  @override
  String get registerPendingApproval =>
      'Deine Accountanfrage wartet auf Genehmigung. Du kannst dich anmelden, nachdem ein Admin sie genehmigt hat.';

  @override
  String get registerClosed =>
      'Die Registrierung ist derzeit geschlossen. Verwende einen Registrierungslink von einem Admin, um einen Account zu erstellen.';

  @override
  String get passkeyNoCredentials =>
      'Keine Passkeys für diese App gefunden. Melde dich stattdessen mit E-Mail und Passwort an.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Auf diesem Gerät gibt es keinen Passkey für diesen Account. Verwende das Gerät oder den Passwortmanager, in dem du ihn gespeichert hast.';

  @override
  String get passkeyDeviceNotSupported =>
      'Passkeys werden auf diesem Gerät nicht unterstützt.';

  @override
  String get passkeyDomainNotAssociated =>
      'Passkeys sind für diese App nicht konfiguriert. Melde dich stattdessen mit E-Mail und Passwort an.';

  @override
  String get passkeyTimeout =>
      'Passkey-Authentifizierung Zeitüberschreitung. Bitte versuche es erneut.';

  @override
  String get passkeyFailed =>
      'Die Passkey-Authentifizierung ist fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get errorUnableToCreateAccount =>
      'Account konnte nicht erstellt werden. Bitte versuche es erneut.';

  @override
  String get errorUnableToSignIn =>
      'Anmeldung derzeit nicht möglich. Bitte versuche es erneut.';

  @override
  String get errorServiceUnavailable =>
      'Diese Instanz ist vorübergehend nicht verfügbar. Versuche es gleich noch einmal.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Ungültige E-Mail-Adresse oder Passwort.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Ungültiger Benutzername oder ungültiges Passwort.';

  @override
  String get errorUnableToSendResetLink =>
      'Zurücksetzungslink konnte nicht gesendet werden. Bitte versuche es erneut.';

  @override
  String get errorUnableToResetPassword =>
      'Passwort konnte nicht zurückgesetzt werden. Bitte versuche es erneut.';

  @override
  String get embedInviteJoin => 'Community beitreten';

  @override
  String get embedInviteGoTo => 'Zur Community';

  @override
  String embedInviteOnline(String count) {
    return '$count online';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount Mitglieder',
      one: '$formattedCount Mitglied',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Unbekannte Einladung';

  @override
  String get embedInviteUnknownSubtitle =>
      'Versuch, eine neue Einladung anzufordern.';

  @override
  String get embedInviteHiddenTitle => 'Invite hidden';

  @override
  String get embedInviteHiddenSubtitle => 'Streamer mode hides invites.';

  @override
  String get inviteLinkHidden => 'Invite link hidden';

  @override
  String get embedInviteUnavailable => 'Einladung nicht verfügbar';

  @override
  String get embedInviteJoinGroup => 'Gruppe beitreten';

  @override
  String get embedInviteAlreadyJoined => 'Bereits beigetreten';

  @override
  String get embedInviteDisabled => 'Einladungen deaktiviert';

  @override
  String get embedInvitePaused =>
      'Einladungen für diese Community sind pausiert.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName hat einen potenziellen Raid erkannt. Neue Nutzer können deshalb derzeit nicht beitreten.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Diese Community hat Einladungen pausiert. Du kannst es später erneut versuchen.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName hat einen potenziellen Raid in dieser Community erkannt. Einladungen sind pausiert, daher können neue Benutzer derzeit nicht beitreten.';
  }

  @override
  String get inviteAcceptTitle => 'Du wurdest eingeladen zu';

  @override
  String get inviteAcceptJoinButton => 'Community beitreten';

  @override
  String get inviteAcceptGoToButton => 'Zur Community';

  @override
  String get inviteAcceptInvitesPaused => 'Einladungen pausiert';

  @override
  String get inviteAcceptNotFoundTitle => 'Einladung ungültig';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Diese Einladung ist möglicherweise abgelaufen oder ungültig.';

  @override
  String get invalidDeepLinkTitle => 'Link konnte nicht geöffnet werden';

  @override
  String get invalidDeepLinkDescription =>
      'Dieser Link ist möglicherweise fehlerhaft, nur im Web verfügbar oder du hast keinen Zugriff darauf. Überprüfe den Link und versuche es erneut.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Zur Startseite';

  @override
  String get inviteAcceptJoinGroupButton => 'Gruppe beitreten';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Du wurdest von $inviterName eingeladen, einer Gruppen-DM beizutreten';
  }

  @override
  String get inviteAcceptSomeone => 'jemand';

  @override
  String get mentionUnknownChannel => 'unbekannter-kanal';

  @override
  String get channelAccessDeniedTitle => 'Kanalzugriff verweigert';

  @override
  String get channelAccessDeniedDescription =>
      'Du hast keinen Zugriff auf den Kanal, in dem diese Nachricht gesendet wurde.';

  @override
  String get messageJumpLinkNoAccess => 'Kein Zugriff';

  @override
  String get okay => 'Okay';

  @override
  String get embedThemeTitle => 'Geteiltes Design';

  @override
  String get embedThemeWebOnly =>
      'Du kannst Designs nur im Web oder auf dem Desktop importieren.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionary (lebenslang $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage $productName',
      one: '$count Tag $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wochen $productName',
      one: '$count Woche $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate $productName',
      one: '$count Monat $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Jahre $productName',
      one: '$count Jahr $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Von $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Hier klicken, um dein Geschenk einzulösen!';

  @override
  String get embedGiftAlreadyRedeemed => 'Bereits eingelöst';

  @override
  String get embedGiftClaimAccountHelp =>
      'Beanspruche deinen Account, um dieses Geschenk einzulösen.';

  @override
  String get embedGiftClaim => 'Geschenk einlösen';

  @override
  String get embedGiftClaimAccount => 'Zum Einlösen Account beanspruchen';

  @override
  String get embedGiftUnknownTitle => 'Unbekanntes Geschenk';

  @override
  String get embedGiftUnknownSubtitle =>
      'Dieser Geschenkcode ist ungültig oder wurde bereits eingelöst.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Fordere dein Geschenk an, um dein $productName-Abonnement zu aktivieren!';
  }

  @override
  String get giftAcceptAlreadyClaimed =>
      'Dieses Geschenk wurde bereits eingelöst.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Dieses Geschenk kann nicht in der iOS-App eingelöst werden. Du kannst es in der Desktop-App einlösen.';

  @override
  String get giftAcceptMaybeLater => 'Vielleicht später';

  @override
  String get giftRedeemedToast => 'Geschenk eingelöst!';

  @override
  String get giftRedeemInvalidTitle => 'Ungültiger Geschenkcode';

  @override
  String get giftRedeemInvalidMessage =>
      'Dieser Code ist ungültig oder wurde bereits verwendet.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Geschenk bereits eingelöst';

  @override
  String get giftRedeemAlreadyRedeemedMessage =>
      'Dieser Code wurde bereits eingelöst.';

  @override
  String get giftRedeemNotFoundTitle => 'Geschenk nicht gefunden';

  @override
  String get giftRedeemNotFoundMessage => 'Dieser Code existiert nicht.';

  @override
  String get giftRedeemFailedTitle => 'Geschenk konnte nicht eingelöst werden';

  @override
  String get giftRedeemFailedMessage =>
      'Dieses Geschenk konnte nicht eingelöst werden. Bitte versuche es noch einmal.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Dieses Geschenk kann nicht eingelöst werden';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Visionary-Konten können keine Plutonium-Geschenke einlösen. Kopiere stattdessen den Link, um ihn mit einem Freund zu teilen.';

  @override
  String get giftCopyLink => 'Geschenklink kopieren';

  @override
  String get privacySettings => 'Datenschutzeinstellungen';

  @override
  String get privacyDirectMessages => 'Direktnachrichten';

  @override
  String get privacyDirectMessagesDescription =>
      'Direktnachrichten von anderen Mitgliedern in dieser Community zulassen';

  @override
  String get privacyBotDirectMessages => 'Direktnachrichten von Bots';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Bots aus dieser Community erlauben, dir Direktnachrichten zu senden';

  @override
  String get privacyMutualDmsDisabled =>
      'Die Community-Administratoren haben den Empfang von Direktnachrichten nur von gemeinsamen Mitgliedern in dieser Community deaktiviert.';

  @override
  String get communityDebug => 'Community-Debug';

  @override
  String get copiedToClipboard => 'In die Zwischenablage kopiert';

  @override
  String get notificationSettings => 'Benachrichtigungseinstellungen';

  @override
  String notificationMuteGuild(String guildName) {
    return '$guildName stummschalten';
  }

  @override
  String get notificationMuteDescription =>
      'Das Stummschalten einer Community verhindert, dass ungelesene Indikatoren und Benachrichtigungen angezeigt werden, es sei denn, du wirst erwähnt.';

  @override
  String get notificationCommunitySettings =>
      'Benachrichtigungseinstellungen für die Community';

  @override
  String get notificationAllMessages => 'Alle Nachrichten';

  @override
  String get notificationOnlyMentions => 'Nur Erwähnungen';

  @override
  String get notificationNothing => 'Nichts';

  @override
  String get notificationSuppressEveryone => '@everyone und @here unterdrücken';

  @override
  String get notificationSuppressRoles => 'Alle Rollenerwähnungen unterdrücken';

  @override
  String get notificationMobilePush => 'Mobile Push-Benachrichtigungen';

  @override
  String get notificationOverrides =>
      'Abweichende Benachrichtigungseinstellungen';

  @override
  String get notificationSelectChannel => 'Kanal oder Kategorie auswählen';

  @override
  String get notificationOnlyAtMentions => 'Nur @Erwähnungen';

  @override
  String get notificationMuteChannel => 'Kanal stummschalten';

  @override
  String get notificationUnmuteChannel => 'Kanal-Stummschaltung aufheben';

  @override
  String get notificationUseCategoryDefault => 'Kategorie-Standard verwenden';

  @override
  String get notificationUseCommunityDefault =>
      'Standard der Community verwenden';

  @override
  String get notificationNoCategory => 'Keine Kategorie';

  @override
  String get dmMarkAsRead => 'Als gelesen markieren';

  @override
  String get dmMuteConversation => 'DM stummschalten';

  @override
  String get dmUnmuteConversation => 'DM-Stummschaltung aufheben';

  @override
  String get dmPinDm => 'DM anpinnen';

  @override
  String get dmUnpinDm => 'Anheftung der DM aufheben';

  @override
  String get dmAlwaysShowInSidebar => 'Immer in der Seitenleiste anzeigen';

  @override
  String get dmRemoveFromAlwaysShown => 'Aus „Immer anzeigen“ entfernen';

  @override
  String get dmCloseDm => 'DM schließen';

  @override
  String get dmCloseDmConfirmTitle => 'DM schließen';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Möchtest du deine Direktnachricht mit $username wirklich schließen? Du kannst sie jederzeit wieder öffnen.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Eigene Nachrichten in dieser Unterhaltung löschen?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Dadurch werden alle Nachrichten, die du jemals in dieser Unterhaltung gesendet hast, dauerhaft gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get dmCopyChannelId => 'Kanal-ID kopieren';

  @override
  String get dmChannelIdCopied => 'Kanal-ID kopiert';

  @override
  String get dmCopyUserId => 'Nutzer-ID kopieren';

  @override
  String get dmUserIdCopied => 'Nutzer-ID kopiert';

  @override
  String get dmViewProfile => 'Profil ansehen';

  @override
  String get dmVoiceCall => 'Sprachanruf starten';

  @override
  String get incomingVoiceCallTitle => 'Eingehender Sprachanruf';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Annehmen';

  @override
  String get incomingVoiceCallDecline => 'Ablehnen';

  @override
  String get incomingVoiceCallLabel => 'Eingehender Anruf';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Ignorieren';

  @override
  String get directVoiceCallNotEligible =>
      'Dieser Anruf kann gerade nicht gestartet werden. Versuche es gleich noch einmal.';

  @override
  String get voiceJoinCallFailed =>
      'Verbindung zu diesem Anruf konnte nicht hergestellt werden. Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Verbindung zu diesem Anruf konnte nicht hergestellt werden. Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Dieser Anruf konnte auf dem Server nicht aktualisiert werden. Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get dmAddNote => 'Notiz hinzufügen';

  @override
  String get dmEditGroup => 'Gruppe bearbeiten';

  @override
  String get dmInviteToCommunity => 'Zur Community einladen';

  @override
  String get dmBlock => 'Blockieren';

  @override
  String get dmLeaveGroup => 'Gruppe verlassen';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Einladung für $communityName gesendet';
  }

  @override
  String get dmInviteSendFailed =>
      'Einladung konnte nicht gesendet werden. Bitte versuche es erneut.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mitglieder',
      one: '$count Mitglied',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'Für 15 Minuten';

  @override
  String get dmMuteFor30Min => 'Für 30 Minuten';

  @override
  String get dmMuteFor1Hour => 'Für 1 Stunde';

  @override
  String get dmMuteFor3Hours => 'Für 3 Stunden';

  @override
  String get dmMuteFor4Hours => 'Für 4 Stunden';

  @override
  String get dmMuteFor8Hours => 'Für 8 Stunden';

  @override
  String get dmMuteFor24Hours => 'Für 24 Stunden';

  @override
  String get dmMuteFor3Days => 'Für 3 Tage';

  @override
  String get dmMuteForever => 'Bis ich es wieder einschalte';

  @override
  String get dmPinGroupDm => 'Gruppen-DM anpinnen';

  @override
  String get dmUnpinGroupDm => 'Anheftung der Gruppen-DM aufheben';

  @override
  String get dmUnnamedGroup => 'Unbenannte Gruppe';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Gruppe von $resolvedName';
  }

  @override
  String get dmFavoriteDm => 'DM favorisieren';

  @override
  String get dmUnfavoriteDm => 'DM aus Favoriten entfernen';

  @override
  String get dmFavoriteGroupDm => 'Gruppen-DM favorisieren';

  @override
  String get dmUnfavoriteGroupDm => 'Gruppen-DM aus Favoriten entfernen';

  @override
  String get dmChangeFriendNickname => 'Spitznamen des Freundes ändern';

  @override
  String get dmRemoveFriend => 'Freund entfernen';

  @override
  String get dmAddFriend => 'Freund hinzufügen';

  @override
  String get dmAcceptFriendRequest => 'Freundschaftsanfrage annehmen';

  @override
  String get dmIgnoreFriendRequest => 'Freundschaftsanfrage ignorieren';

  @override
  String get dmFriendRequestSent => 'Freundschaftsanfrage gesendet';

  @override
  String get dmUnblock => 'Blockierung aufheben';

  @override
  String get dmDebugUser => 'Nutzer debuggen';

  @override
  String get dmDebugChannel => 'Kanal debuggen';

  @override
  String get dmDebugCategory => 'Kategorie debuggen';

  @override
  String get dmPinned => 'Angepinnte DM';

  @override
  String get dmUnpinned => 'Anheftung der DM aufgehoben';

  @override
  String get dmMuted => 'DM stummgeschaltet';

  @override
  String get dmUnmuted => 'DM-Stummschaltung aufgehoben';

  @override
  String get dmRemoveFriendConfirmTitle => 'Freund entfernen';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Möchtest du $username wirklich als Freund entfernen?';
  }

  @override
  String get dmBlockConfirmTitle => 'Nutzer blockieren';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Möchtest du $username wirklich blockieren? Er/Sie kann dir dann keine Nachrichten mehr senden oder Freundschaftsanfragen stellen.';
  }

  @override
  String get dmFriendRequestSentToast => 'Freundschaftsanfrage gesendet';

  @override
  String get dmAddFriends => 'Freunde hinzufügen';

  @override
  String get addFriendSheetTitle => 'Freund hinzufügen';

  @override
  String get addFriendUsernameLabel => 'Nutzername des Freundes';

  @override
  String get addFriendSendRequest => 'Anfrage senden';

  @override
  String get addFriendNoUserFound =>
      'Kein Nutzer mit diesem Nutzernamen gefunden.';

  @override
  String get addFriendInvalidUsername =>
      'Gib einen gültigen Benutzernamen ein (Benutzername#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Freundschaftsanfrage gesendet';

  @override
  String get addFriendClaimTitle => 'Deinen Account beanspruchen';

  @override
  String get addFriendClaimDescription =>
      'Beanspruche deinen Account, um Freundschaftsanfragen zu senden.';

  @override
  String get addFriendVerifyTitle => 'E-Mail-Adresse bestätigen';

  @override
  String get addFriendVerifyDescription =>
      'Du musst deine E-Mail-Adresse bestätigen, bevor du Freundschaftsanfragen senden kannst.';

  @override
  String get addFriendVerifyEmail => 'E-Mail bestätigen';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Eingehende Freundschaftsanfragen ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Ausgehende Freundschaftsanfragen ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Eingehende Freundschaftsanfrage';

  @override
  String get addFriendOutgoingStatus => 'Freundschaftsanfrage gesendet';

  @override
  String get addFriendViewProfile => 'Profil ansehen';

  @override
  String get addFriendAccept => 'Annehmen';

  @override
  String get addFriendIgnore => 'Ignorieren';

  @override
  String get addFriendAcceptTitle => 'Freundschaftsanfrage annehmen';

  @override
  String get addFriendIgnoreTitle => 'Freundschaftsanfrage ignorieren';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Freundschaftsanfrage von $userName annehmen?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Freundschaftsanfrage von $displayName ignorieren?';
  }

  @override
  String get addFriendCancelRequest => 'Anfrage zurückziehen';

  @override
  String get addFriendCancelRequestFailed =>
      'Freundschaftsanfrage konnte nicht zurückgezogen werden. Bitte versuche es erneut.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Diese Person nimmt derzeit keine Freundschaftsanfragen an.';

  @override
  String get addFriendUnblockFirst =>
      'Blockierung zuerst aufheben, um eine Freundschaftsanfrage zu senden.';

  @override
  String get addFriendCannotSendToSelf =>
      'Du kannst dir selbst keine Freundschaftsanfrage senden.';

  @override
  String get addFriendAlreadyFriends => 'Ihr seid bereits befreundet.';

  @override
  String get addFriendClaimToSend =>
      'Schließe die Registrierung ab, um Freundschaftsanfragen zu senden.';

  @override
  String get addFriendVerifyToSend =>
      'Bestätige deine E-Mail-Adresse, bevor du Freundschaftsanfragen sendest.';

  @override
  String get addFriendFriendsListFull =>
      'Deine Freundesliste oder die andere ist voll. Entferne jemanden und versuche es erneut.';

  @override
  String get addFriendSendFailedTitle =>
      'Freundschaftsanfrage konnte nicht gesendet werden';

  @override
  String get addFriendSendFailedMessage =>
      'Freundschaftsanfrage konnte nicht gesendet werden. Versuche es noch einmal.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'System';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Finde dein Traum-Emoji';

  @override
  String get emojiSearchEmpty => 'Keine Emojis entsprechen deiner Suche';

  @override
  String get emojiAutocompleteDefaultLabel => 'Standard-Emoji';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Dies ist ein Standard-Emoji auf $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Dieses Emoji stammt aus dieser Community. Du kannst es überall verwenden.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Dies ist ein benutzerdefiniertes Emoji aus einer Community.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Dies ist ein benutzerdefiniertes Emoji aus einer Community. Bitte den Autor um eine Einladung, um dieses Emoji zu verwenden.';

  @override
  String get emojiInfoFromHeader => 'Dieses Emoji stammt aus';

  @override
  String get emojiInfoDiscoverableCommunity => 'Unter „Entdecken“ aufgeführt';

  @override
  String get emojiInfoPrivateCommunity => 'Private Community';

  @override
  String get emojiInfoVerifiedCommunity => 'Verifizierte Community';

  @override
  String get emojiInfoAddToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get emojiInfoRemoveFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get emojiFrequentlyUsed => 'Häufig verwendet';

  @override
  String get emojiTabGifs => 'GIFs';

  @override
  String get emojiTabMedia => 'Medien';

  @override
  String get emojiTabStickers => 'Sticker';

  @override
  String get emojiTabEmojis => 'Emojis';

  @override
  String get gifPickerSearch => 'GIFs suchen';

  @override
  String get gifPickerSearchKlipy => 'Klipy suchen';

  @override
  String get gifPickerSearchTenor => 'Tenor suchen';

  @override
  String get gifPickerFavorites => 'Favoriten';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Noch keine Lieblings-GIFs';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'GIFs mit einem Stern versehen, um sie hier anzuzeigen.';

  @override
  String get gifPickerTrending => 'Angesagte GIFs';

  @override
  String get gifPickerNoResultsTitle => 'Keine Suchergebnisse';

  @override
  String get gifPickerNoResultsDescription => 'Anderen Suchbegriff versuchen';

  @override
  String get gifPickerLoadFailedTitle => 'GIFs konnten nicht geladen werden';

  @override
  String get gifPickerLoadFailedBody =>
      'Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get emojiCategoryPeople => 'Personen';

  @override
  String get emojiCategoryNature => 'Natur';

  @override
  String get emojiCategoryFood => 'Essen & Trinken';

  @override
  String get emojiCategoryActivity => 'Aktivitäten';

  @override
  String get emojiCategoryTravel => 'Reisen & Orte';

  @override
  String get emojiCategoryObjects => 'Objekte';

  @override
  String get emojiCategorySymbols => 'Symbole';

  @override
  String get emojiCategoryFlags => 'Flaggen';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Schalte $emojiCount aus $communityCount mit Plutonium frei.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Nicht mehr anzeigen';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count benutzerdefinierte Emojis',
      one: '$count benutzerdefiniertes Emoji',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Communitys',
      one: '$count Community',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Finde den passenden Sticker';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Keine Sticker verfügbar';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Tritt einer Community mit Stickern bei, um sie hier zu verwenden.';

  @override
  String get stickerPickerEmptyHereTitle => 'Keine Sticker verfügbar';

  @override
  String get stickerPickerEmptyHereBody =>
      'In dieser Unterhaltung sind keine Sticker verfügbar.';

  @override
  String get stickerPickerNoResultsTitle => 'Keine Sticker gefunden';

  @override
  String get stickerPickerNoResultsBody =>
      'Versuche es mit einem anderen Suchbegriff.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Schalte mit Plutonium $stickerCount aus $communityCount frei.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sticker',
      one: '$count Sticker',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Warnung vor externem Link';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Du verlässt gleich $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Externe Links können gefährlich sein. Bitte sei vorsichtig.';

  @override
  String get externalLinkWarningDestinationUrl => 'Ziel-URL:';

  @override
  String get externalLinksSectionTitle => 'Externe Links';

  @override
  String get externalLinksSectionDescription =>
      'Konfiguriere, wie externe Link-Warnungen behandelt werden.';

  @override
  String get externalLinkWarningTrustPrefix => 'Immer vertrauen ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' – diese Warnung beim nächsten Mal überspringen';

  @override
  String get externalLinkVisitSite => 'Website besuchen';

  @override
  String get externalLinkTrustAllLabel => 'Allen externen Links vertrauen';

  @override
  String get externalLinkStripTrackingLabel =>
      'Tracking-Parameter aus URLs entfernen';

  @override
  String get externalLinkStripTrackingDescription =>
      'Tracking-Parameter (wie utm_source, fbclid, gclid) werden automatisch aus Links in Nachrichten entfernt, die du sendest. Der Link wird bereinigt, bevor er andere erreicht.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Allen externen Links vertrauen?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Dadurch werden alle externen Links als vertrauenswürdig eingestuft und die Warnung für jede Domain übersprungen. Deine bestehenden vertrauenswürdigen Domains werden ersetzt. Dies ist weniger sicher.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Allen vertrauen';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Allen Links nicht mehr vertrauen?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Warnungen für externe Links werden wieder angezeigt. Vertrauenswürdige Domains müssen einzeln hinzugefügt werden.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Vertrauen für alle deaktivieren';

  @override
  String get externalLinkTrustedAllDescription =>
      'Allen externen Links wird vertraut. Warnungen werden nicht angezeigt.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Du hast $count vertrauenswürdige Domain(s). Füge weitere hinzu, indem du das Kästchen anklickst, wenn du externe Links besuchst.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Wenn aktiviert, werden keine Warnungen für externe Links angezeigt. Dies ist weniger sicher.';

  @override
  String get imageFileTooLarge =>
      'Bilddatei ist zu groß. Bitte wähle eine Datei, die kleiner als 10 MB ist.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Animierte Avatare erfordern Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Animierte Banner erfordern Plutonium';

  @override
  String get animatedAvifNotSupported => 'Animiertes AVIF nicht unterstützt';

  @override
  String get animatedAvifNotSupportedBody =>
      'Das Zuschneiden und Drehen von animierten AVIF-Dateien wird noch nicht unterstützt. Wenn du fortfährst, wird es in seiner ursprünglichen Form hochgeladen.';

  @override
  String get uploadAsIs => 'Wie vorhanden hochladen';

  @override
  String get croppingAnimatedNotSupported =>
      'Das Zuschneiden animierter Bilder wird noch nicht unterstützt. Die ursprüngliche Datei wird verwendet.';

  @override
  String get cropAvatar => 'Avatar zuschneiden';

  @override
  String get cropBanner => 'Banner zuschneiden';

  @override
  String get skip => 'Überspringen';

  @override
  String get crop => 'Zuschneiden';

  @override
  String get cropTouchHint =>
      'Zum Zoomen zusammenziehen, zum Verschieben ziehen';

  @override
  String get cropMouseHint =>
      'Ecken ziehen zum Ändern der Größe, innen ziehen zum Verschieben';

  @override
  String get changeYourFluxerTag => 'Benutzernamen ändern';

  @override
  String get fluxerTagDescriptionBase =>
      'Nutzernamen dürfen nur Buchstaben (a-z, A-Z), Zahlen (0-9) und Unterstriche enthalten. Bei Nutzernamen wird nicht zwischen Groß- und Kleinschreibung unterschieden.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Benutzernamen dürfen nur Buchstaben (a-z, A-Z), Zahlen (0-9) und Unterstriche enthalten. Benutzernamen sind nicht case-sensitiv. Du kannst jeden verfügbaren 4-stelligen Tag von #0000 bis #9999 auswählen.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Benutzernamen dürfen nur Buchstaben (a-z, A-Z), Zahlen (0-9) und Unterstriche enthalten. Benutzernamen sind nicht case-sensitiv. Du kannst jeden verfügbaren 4-stelligen Tag von #0001 bis #9999 auswählen.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Zwischen $min und $max Zeichen';
  }

  @override
  String get validationAllowedChars =>
      'Nur Buchstaben (a-z, A-Z), Zahlen (0-9) und Unterstriche (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Benutzername bereits vergeben';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Der Benutzername $username#$discriminator ist bereits vergeben. Wenn du fortfährst, wird dein Diskriminator automatisch neu ausgewürfelt.';
  }

  @override
  String get customTagIsTemporary => 'Benutzerdefinierter Tag ist temporär';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Dein benutzerdefinierter 4-stelliger Tag ist nur verfügbar, solange dein Plutonium-Abo aktiv ist. Wenn dein Abo am $date abläuft, wird dein Tag nach einer 3-tägigen Kulanzfrist auf eine zufällig zugewiesene Nummer zurückgesetzt.';
  }

  @override
  String get customTagTemporaryBody =>
      'Dein benutzerdefinierter 4-stelliger Tag ist nur verfügbar, solange dein Plutonium-Abo aktiv ist. Wenn dein Abo abläuft, wird dein Tag nach einer 3-tägigen Kulanzfrist auf eine zufällig zugewiesene Nummer zurückgesetzt.';

  @override
  String get iUnderstandContinue => 'Ich verstehe, weiter';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Wenn du diesen Benutzername speicherst, wird dein benutzerdefinierter 4-stelliger Tag auf eine zufällige Nummer zurückgesetzt, wenn dein Plutonium-Abo endet. Wenn dein Abo nicht erneuert wird, hast du eine 3-tägige Kulanzfrist, bevor sich der Tag ändert.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Dein benutzerdefinierter 4-stelliger Tag (#$discriminator) ist aktiv, solange dein Plutonium-Abo aktiv ist. Wenn dein Abo nach einer 3-tägigen Kulanzfrist endet oder nicht erneuert wird, wird dein Tag auf eine zufällige Nummer zurückgesetzt.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Passe deinen 4-stelligen Tag an oder behalte ihn, wenn du deinen Benutzernamen änderst';

  @override
  String get fluxerTagUpdated => 'Nutzername aktualisiert';

  @override
  String get fluxerTagUpdateFailed =>
      'Benutzername konnte nicht aktualisiert werden. Bitte versuche es erneut.';

  @override
  String get continueAction => 'Weiter';

  @override
  String get profileCustomizationTitle => 'Profil anpassen';

  @override
  String get profileCustomizationDescription =>
      'Bearbeite dein Profil und sieh dir eine Live-Vorschau an';

  @override
  String get usernameLabel => 'Benutzername';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Beanspruche deinen Account, um deinen Benutzernamen zu ändern';

  @override
  String get changeFluxerTag => 'Benutzernamen ändern';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Passe deinen 4-stelligen Tag (#$discriminator) mit Plutonium nach Belieben an';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Ändere deinen Benutzernamen und 4-stelligen Tag';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Dein benutzerdefinierter Tag (#$discriminator) ist an dein Plutonium-Abo gebunden und wird zu einem zufälligen Tag, wenn es abläuft.';
  }

  @override
  String get displayNameLabel => 'Anzeigename';

  @override
  String get pronounsLabel => 'Pronomen';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Profilbild ändern';

  @override
  String get removeAvatar => 'Profilbild entfernen';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Max. 10 MB. Empfohlen: 512×512px';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get changeBanner => 'Banner ändern';

  @override
  String get removeBanner => 'Banner entfernen';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Max. 10 MB. Mindestens: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Akzentfarbe';

  @override
  String get accentColorDescription =>
      'Passt die Rahmen- und Bannerfarbe deines Profils an';

  @override
  String get aboutMeLabel => 'Über mich';

  @override
  String get aboutMeHelperText =>
      'Du kannst Links, Emojis und Markdown verwenden.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Abzeichen';

  @override
  String get profileBadgesSettingsDescription =>
      'Wähle, welche Abzeichen andere auf deinem Profil sehen.';

  @override
  String get profileBadgesSettingsEmpty => 'Du hast noch keine Abzeichen.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Deine Abzeichen konnten nicht geladen werden.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return '$badgeLabel auf deinem Profil anzeigen';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Alle Abzeichen anzeigen';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count weitere Abzeichen, alle anzeigen',
      one: '+$count weiteres Abzeichen, alle anzeigen',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Wird nur angezeigt, wenn dein Visionary-Abzeichen sichtbar und nicht als Abo getarnt ist.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutonium-Abzeichen-Datenschutz';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Lege fest, wie dein Plutonium-Abzeichen anderen angezeigt wird';

  @override
  String get hidePlutoniumBadgeLabel =>
      'Plutonium-Abzeichen komplett ausblenden';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Blende dein Plutonium-Abzeichen vollständig für andere Benutzer aus';

  @override
  String get hidePlutoniumPurchaseDate => 'Plutonium-Kaufdatum ausblenden';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Plutonium-Kaufdatum ausblenden ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Entferne das Datum deines ersten Plutonium-Kaufs von deinem Abzeichen';

  @override
  String get maskVisionaryAsSubscription => 'Visionary als Abo tarnen';

  @override
  String get maskVisionaryDescription =>
      'Dein Visionary stattdessen als reguläres Abo anzeigen';

  @override
  String get hideVisionaryIdBadge => 'Visionary-ID-Abzeichen ausblenden';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Visionary-ID-Abzeichen ausblenden (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription =>
      'Dein Visionary-ID-Abzeichen entfernen';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass seit $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Abzeichen auf meinem Profil anzeigen';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Ausblenden, seit wann du deinen $operatorPassName hast';
  }

  @override
  String get operatorPassHideCount =>
      'Ausblenden, wie viele Operator Passes du hast';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Max. 10 MB. Empfohlen: 512×512px. Animierte Avatare (GIF) erfordern Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Passe dein Profil mit einem statischen oder animierten Bannerbild an, um es hervorzuheben.';

  @override
  String get getPlutonium => 'Plutonium erhalten';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium kann in dieser Version der App nicht gekauft werden.';

  @override
  String get profilePreviewLabel => 'Vorschau';

  @override
  String get profilePreviewMessage => 'Nachricht';

  @override
  String profilePreviewMemberSince(String productName) {
    return '$productName-Mitglied seit';
  }

  @override
  String get unclaimedAccountTitle => 'Nicht beanspruchter Account';

  @override
  String get unclaimedAccountDescription =>
      'Dein Account wurde noch nicht beansprucht. Ohne E-Mail und Passwort könntest du den Zugriff verlieren. Beanspruche deinen Account jetzt, um ihn zu sichern.';

  @override
  String get claimAccount => 'Account beanspruchen';

  @override
  String get profileTypeLabel => 'Profiltyp';

  @override
  String get profileTypeGlobal => 'Globales Profil';

  @override
  String get profileTypeGuildDescription =>
      'Du bearbeitest dein Profil für diese Community. Dieses Profil ist nur in dieser Community sichtbar und überschreibt dein globales Profil.';

  @override
  String get communityNicknameLabel => 'Community-Spitzname';

  @override
  String get perGuildPremiumUpsellText =>
      'Das Anpassen deines Avatars, Banners, deiner Akzentfarbe und deines Profils für einzelne Communitys erfordert Plutonium. Community-Anzeigenamen und Pronomen sind für alle kostenlos.';

  @override
  String get avatarModeInherit => 'Globales Profil verwenden';

  @override
  String get avatarModeCustom => 'Eigenes Bild verwenden';

  @override
  String get avatarModeUnset => 'Nicht anzeigen';

  @override
  String get profileSavedToast => 'Profil aktualisiert';

  @override
  String get sudoTitle => 'Identität verifizieren';

  @override
  String get sudoDescription =>
      'Diese Aktion erfordert eine Verifizierung, um fortzufahren.';

  @override
  String get sudoAuthenticatorCode => 'Authentifizierungscode';

  @override
  String get sudoMethodPassword => 'Passwort';

  @override
  String get sudoMethodTotp => 'Authentifizierungs-App';

  @override
  String get sudoVerificationFailed =>
      'Verifizierung fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get sudoWrongPassword =>
      'Das Passwort ist falsch. Versuche es erneut.';

  @override
  String get sudoEmailCodeSend => 'Code per E-Mail senden';

  @override
  String get sudoEmailCodeSent =>
      'Wir haben einen 6-stelligen Code an deine E-Mail-Adresse gesendet.';

  @override
  String get sudoEmailCodeLabel => 'Code aus der E-Mail';

  @override
  String get sudoEmailCodeResend => 'Neuen Code senden';

  @override
  String get sudoSsoReauthHint =>
      'Melde dich erneut an, um zu bestätigen, dass du es bist.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Erneut anmelden';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Mit $provider anmelden';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Du hast dich bei einem anderen Konto angemeldet. Melde dich mit dem Konto an, das du hier verwendest.';

  @override
  String get sudoPasskeyUnavailable =>
      'Passkeys dieser Instanz funktionieren in dieser App nicht. Verwende deine Authenticator-App oder einen Backup-Code oder bestätige im Web.';

  @override
  String get securityAccountTitle => 'Konto';

  @override
  String get securityAccountDescription =>
      'Verwalte deine E-Mail-Adresse, dein Passwort und deine Accounteinstellungen';

  @override
  String get securitySectionTitle => 'Sicherheit';

  @override
  String get securitySectionDescription =>
      'Schütze deinen Account mit Zwei-Faktor-Authentifizierung und Passkeys';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Schütze deinen Account mit Zwei-Faktor-Authentifizierung';

  @override
  String get securityLoginEmailSectionTitle => 'E-Mail-Einstellungen';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Verwalte die E-Mail-Adresse, mit der du dich bei $productName anmeldest';
  }

  @override
  String get securityLoginEmailAddressLabel => 'E-Mail-Adresse';

  @override
  String get securityLoginNoEmailSet => 'Keine E-Mail-Adresse festgelegt';

  @override
  String get securityLoginChangeEmail => 'E-Mail-Adresse ändern';

  @override
  String get securityLoginAddEmail => 'E-Mail-Adresse hinzufügen';

  @override
  String get securityLoginReveal => 'Anzeigen';

  @override
  String get securityLoginHide => 'Ausblenden';

  @override
  String get securityLoginPasswordSectionTitle => 'Passwort';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Ändere dein Passwort, um deinen Account zu schützen';

  @override
  String get securityLoginCurrentPasswordLabel => 'Aktuelles Passwort';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Zuletzt geändert: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Zuletzt geändert: Nie';

  @override
  String get securityLoginNoPasswordSet => 'Kein Passwort festgelegt';

  @override
  String get securityLoginChangePassword => 'Passwort ändern';

  @override
  String get securityLoginSetPassword => 'Passwort festlegen';

  @override
  String get passwordChangeTitle => 'Passwort ändern';

  @override
  String get passwordChangeIntroDescription =>
      'Wir senden dir einen Verifizierungscode an deine E-Mail-Adresse, um deine Identität zu bestätigen, bevor du dein Passwort änderst.';

  @override
  String get passwordChangeStart => 'Starten';

  @override
  String get passwordChangeVerifyTitle => 'E-Mail-Adresse bestätigen';

  @override
  String get passwordChangeVerifyDescription =>
      'Gib den Verifizierungscode ein, der an deine E-Mail-Adresse gesendet wurde.';

  @override
  String get passwordChangeVerificationCode => 'Bestätigungscode';

  @override
  String get passwordChangeVerify => 'Verifizieren';

  @override
  String get passwordChangeNewPasswordTitle => 'Neues Passwort festlegen';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Gib unten dein neues Passwort ein.';

  @override
  String get passwordChangeNewPassword => 'Neues Passwort';

  @override
  String get passwordChangeConfirmPassword => 'Neues Passwort bestätigen';

  @override
  String get passwordChangeSubmit => 'Passwort ändern';

  @override
  String get passwordChangeSuccess => 'Passwort geändert';

  @override
  String get passwordChangePasswordsDoNotMatch =>
      'Passwörter stimmen nicht überein';

  @override
  String get passwordChangeInvalidCode => 'Ungültiger oder abgelaufener Code';

  @override
  String get emailChangeTitle => 'E-Mail-Adresse ändern';

  @override
  String get emailChangeIntroDescription =>
      'Wir senden dir Verifizierungscodes, um deine Identität zu bestätigen, bevor wir deine E-Mail-Adresse ändern.';

  @override
  String get emailChangeStart => 'Starten';

  @override
  String get emailChangeVerifyOriginalTitle => 'Aktuelle E-Mail verifizieren';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Gib den Verifizierungscode ein, der an deine aktuelle E-Mail-Adresse gesendet wurde.';

  @override
  String get emailChangeNewEmailTitle => 'Neue E-Mail-Adresse eingeben';

  @override
  String get emailChangeNewEmailDescription =>
      'Gib die neue E-Mail-Adresse ein, die du verwenden möchtest.';

  @override
  String get emailChangeNewEmailLabel => 'Neue E-Mail-Adresse';

  @override
  String get emailChangeNewEmailSubmit => 'Verifizierungscode senden';

  @override
  String get emailChangeVerifyNewTitle => 'Neue E-Mail verifizieren';

  @override
  String get emailChangeVerifyNewDescription =>
      'Gib den Verifizierungscode ein, der an deine neue E-Mail-Adresse gesendet wurde.';

  @override
  String get emailChangeSuccess => 'E-Mail-Adresse geändert';

  @override
  String get emailChangeInvalidCode => 'Ungültiger oder abgelaufener Code';

  @override
  String get resend => 'Erneut senden';

  @override
  String resendCountdown(int seconds) {
    return 'Erneut senden (${seconds}s)';
  }

  @override
  String get verificationCode => 'Bestätigungscode';

  @override
  String get verify => 'Verifizieren';

  @override
  String get enable => 'Aktivieren';

  @override
  String get disable => 'Deaktivieren';

  @override
  String get delete => 'Löschen';

  @override
  String get save => 'Speichern';

  @override
  String get securityTfaSectionTitle => 'Zwei-Faktor-Authentifizierung';

  @override
  String get securityTfaSectionDescription =>
      'Füge deinem Account eine zusätzliche Sicherheitsebene hinzu';

  @override
  String get securityTfaAuthenticatorApp => 'Authenticator-App';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Zwei-Faktor-Authentifizierung ist aktiviert';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Authenticator-App zur Generierung von Codes für die Zwei-Faktor-Authentifizierung verwenden';

  @override
  String get securityTfaBackupCodes => 'Backup-Codes';

  @override
  String get securityTfaBackupCodesDescription =>
      'Backup-Codes zur Accountwiederherstellung ansehen und verwalten';

  @override
  String get securityTfaViewCodes => 'Codes ansehen';

  @override
  String get securityPasskeysSectionTitle => 'Passkeys';

  @override
  String get securityPasskeysSectionDescription =>
      'Verwende Passkeys für die passwortlose Anmeldung und Zwei-Faktor-Authentifizierung';

  @override
  String get securityPasskeysRegistered => 'Registrierte Passkeys';

  @override
  String get securityPasskeysNone => 'Keine Passkeys registriert';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Passkeys',
      one: 'Passkey',
    );
    return '$count $_temp0 registriert (max. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Passkey hinzufügen';

  @override
  String securityPasskeysAdded(String date) {
    return 'Hinzugefügt: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Zuletzt verwendet: $date';
  }

  @override
  String get securityPasskeysRename => 'Umbenennen';

  @override
  String get securityPasskeysDeleteTitle => 'Passkey löschen';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Möchtest du den Passkey „$name“ wirklich löschen?';
  }

  @override
  String get securityPasskeyNameTitle => 'Passkey benennen';

  @override
  String get securityPasskeyNameLabel => 'Passkey-Name';

  @override
  String get securityPasskeyNameHint =>
      'z. B. YubiKey, iPhone, Arbeitscomputer';

  @override
  String get securityClaimTitle => 'Sicherheitsfunktionen';

  @override
  String get securityClaimDescription =>
      'Beanspruche deinen Account, um Sicherheitsfunktionen wie die Zwei-Faktor-Authentifizierung und Passkeys zu nutzen.';

  @override
  String get securityVerifyEmailRequired =>
      'Du musst deine E-Mail-Adresse verifizieren, bevor du Zwei-Faktor-Authentifizierung oder Passkeys einrichten kannst.';

  @override
  String get totpEnableTitle => 'Authenticator-App einrichten';

  @override
  String get totpEnableDescription =>
      'Scanne den QR-Code mit deiner Authenticator-App, um Codes für die Zwei-Faktor-Authentifizierung zu generieren.';

  @override
  String get totpEnableCodeLabel => 'Code';

  @override
  String get totpEnableCodeHint =>
      'Gib den 6-stelligen Code aus deiner Authenticator-App ein';

  @override
  String get totpEnableSuccess =>
      'Zwei-Faktor-Authentifizierung wurde aktiviert';

  @override
  String get totpDisableTitle => 'Authenticator-App entfernen';

  @override
  String get totpDisableDescription =>
      'Gib den 6-stelligen Code aus deiner Authenticator-App ein, um die Zwei-Faktor-Authentifizierung zu deaktivieren.';

  @override
  String get totpDisableSuccess => 'Zwei-Faktor-Authentifizierung deaktiviert';

  @override
  String get backupCodesTitle => 'Backup-Codes';

  @override
  String get backupCodesWarning =>
      'Wenn du den Zugriff auf deine Authenticator-App verlierst und diese Codes nicht hast, wirst du dauerhaft von deinem Account ausgesperrt. Lade sie herunter oder kopiere sie jetzt und bewahre sie sicher auf.';

  @override
  String get backupCodesCopy => 'Kopieren';

  @override
  String get backupCodesCopied => 'Backup-Codes in die Zwischenablage kopiert';

  @override
  String get backupCodesAcknowledge =>
      'Ich habe meine Backup-Codes heruntergeladen oder kopiert und sicher aufbewahrt.';

  @override
  String get backupCodesDone => 'Fertig';

  @override
  String get dangerZoneSectionTitle => 'Gefahrenzone';

  @override
  String get dangerZoneSectionDescription =>
      'Dauerhafte und nicht rückgängig zu machende Aktionen';

  @override
  String get dangerZoneDisableTitle => 'Account deaktivieren';

  @override
  String get dangerZoneDisableDescription =>
      'Deinen Account vorübergehend deaktivieren. Du kannst ihn später durch erneutes Anmelden wieder aktivieren.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Lösche deinen Account und deine personenbezogenen Daten. Du kannst auch deine Nachrichten löschen.';

  @override
  String get dangerZoneDeleteIntro =>
      'Dein Account, dein Profil und deine personenbezogenen Daten werden gelöscht. Nachrichten, die du nicht löschst, bleiben dort, wo du sie gesendet hast, ohne deinen Namen oder dein Profil.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Auch meine Nachrichten löschen';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Löscht zusammen mit deinem Account jede Nachricht, die du in DMs, Gruppen-DMs und Communitys gesendet hast.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Wenn du eine Kopie deiner Daten behalten möchtest, fordere zuerst einen Export im $privacyDashboard an.';
  }

  @override
  String get dangerZoneDeleteLater => 'In 14 Tagen löschen';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Du kannst die Löschung abbrechen, indem du dich innerhalb der 14 Tage anmeldest.';

  @override
  String get dangerZoneDeleteSchedule => 'Löschung planen';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Dein Account wird nach der Wartezeit dieser Instanz gelöscht. Wenn du dich vorher anmeldest, wird die Löschung abgebrochen.';

  @override
  String get dangerZoneDeleteNow => 'Jetzt löschen';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Account jetzt löschen?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Dein Account wird sofort gelöscht und kann nicht wiederhergestellt werden.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Dein Plutonium-Abonnement wird über Apple abgerechnet. Das Löschen deines Accounts kündigt es nicht, kündige es daher zuerst im App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Dein Plutonium-Abonnement wird über Google Play abgerechnet. Das Löschen deines Accounts kündigt es nicht, kündige es daher zuerst in Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Das Deaktivieren deines Accounts wird dich aus allen Sitzungen abmelden. Du kannst deinen Account jederzeit wieder aktivieren, indem du dich erneut anmeldest.';

  @override
  String get dangerZoneDeleteTitle => 'Account löschen';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Account kann nicht gelöscht werden';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Diese Communitys gehören dir. Lösche jede davon oder übertrage sie an ein anderes Mitglied, bevor du deinen Account löschst.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Tippe auf eine Community, um ihre Einstellungen zu öffnen. „Community löschen“ findest du ganz unten. Um sie abzugeben, öffne „Mitglieder“, tippe auf ein Mitglied, tippe auf die drei Punkte in seinem Profil und wähle „Eigentumsrechte übertragen“.';

  @override
  String get claimAccountTitle => 'Deinen Account beanspruchen';

  @override
  String get claimAccountDescription =>
      'Beanspruche deinen Account, indem du eine E-Mail-Adresse und ein Passwort hinzufügst. Wir senden dir einen Code, mit dem du deine E-Mail-Adresse vor dem Abschluss bestätigst.';

  @override
  String get claimAccountEmailLabel => 'E-Mail';

  @override
  String get claimAccountPasswordLabel => 'Passwort';

  @override
  String get claimAccountSendCode => 'Code senden';

  @override
  String get claimAccountVerifyDescription =>
      'Gib den Code ein, den wir dir per E-Mail geschickt haben, um sie zu verifizieren. Dein Passwort wird festgelegt, sobald der Code bestätigt wurde.';

  @override
  String get claimAccountSuccess => 'Account erfolgreich beansprucht';

  @override
  String get genericError => 'Ein Fehler ist aufgetreten';

  @override
  String get networkErrorMessage =>
      'Etwas ist schiefgelaufen. Bitte versuche es erneut.';

  @override
  String get invalidCode => 'Ungültiger Code';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Jahren',
      one: 'vor $count Jahr',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Monaten',
      one: 'vor $count Monat',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Tagen',
      one: 'vor $count Tag',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Stunden',
      one: 'vor $count Stunde',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Minuten',
      one: 'vor $count Minute',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Wochen',
      one: 'vor $count Woche',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count Minuten',
      one: 'in einer Minute',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count Stunden',
      one: 'in einer Stunde',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count Tagen',
      one: 'in $count Tag',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count Wochen',
      one: 'in $count Woche',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count Monaten',
      one: 'in einem Monat',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count Jahren',
      one: 'in $count Jahr',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'gerade eben';

  @override
  String get authorizedAppsTitle => 'Autorisierte Apps';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Diesen Anwendungen wurde der Zugriff auf deinen $productName-Account gewährt.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Keine autorisierten Apps';

  @override
  String get authorizedAppsEmptyDescription =>
      'Du hast noch keine Anwendungen autorisiert, auf deinen Account zuzugreifen.';

  @override
  String get authorizedAppsLoadError =>
      'Autorisierte Apps konnten nicht geladen werden';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Autorisiert am $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Erteilte Berechtigungen';

  @override
  String get authorizedAppsRevoke => 'Widerrufen';

  @override
  String get authorizedAppsRevokeTitle => 'Anwendungszugriff entziehen';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Möchtest du den Zugriff für $appName wirklich entziehen? Diese Anwendung hat dann keinen Zugriff mehr auf deinen Account.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Auf deine grundlegenden Profilinformationen (Benutzername, Avatar usw.) zugreifen';

  @override
  String get authorizedAppsScopeEmail => 'E-Mail-Adresse ansehen';

  @override
  String get authorizedAppsScopeGuilds =>
      'Sieh dir die Communitys an, in denen du Mitglied bist';

  @override
  String get authorizedAppsScopeConnections => 'Verbundene Accounts ansehen';

  @override
  String get authorizedAppsScopeBot =>
      'Einen Bot mit den angeforderten Berechtigungen zu einer Community hinzufügen';

  @override
  String get authorizedAppsScopeAdmin =>
      'Auf administrative Endpunkte zugreifen';

  @override
  String get applicationsTitle => 'Anwendungen';

  @override
  String get applicationsCreate => 'Anwendung erstellen';

  @override
  String get applicationsCreateSubmit => 'Erstellen';

  @override
  String get applicationsCreateClaimTooltip =>
      'Beanspruche deinen Account, um Anwendungen zu erstellen.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Dokumentation lesen ($domain)';
  }

  @override
  String get applicationsLoadError =>
      'Anwendungen konnten nicht geladen werden';

  @override
  String get applicationsLoadErrorDescription =>
      'Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get applicationsEmptyTitle => 'Noch keine Anwendungen';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Erstelle deine erste Anwendung, um mit der $apiName zu beginnen.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Erstellt am $date';
  }

  @override
  String get applicationsName => 'Name der Anwendung';

  @override
  String get applicationsNameHint => 'Meine Anwendung';

  @override
  String get applicationsNameRequired => 'Anwendungsname ist erforderlich';

  @override
  String get applicationsBackToList => 'Zurück zur Liste';

  @override
  String get applicationsDetailLoadError =>
      'Diese Anwendung konnte nicht geladen werden';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Erneut versuchen oder zur Anwendungsliste zurückkehren.';

  @override
  String get applicationsId => 'Anwendungs-ID';

  @override
  String get applicationsCopyId => 'ID kopieren';

  @override
  String get applicationsSecretsTitle => 'Geheime Schlüssel und Token';

  @override
  String get applicationsSecretsDescription =>
      'Bitte sicher aufbewahren. Eine Neuerstellung unterbricht bestehende Integrationen.';

  @override
  String get applicationsClientSecret => 'Client-Geheimnis';

  @override
  String get applicationsBotToken => 'Bot-Token';

  @override
  String get applicationsRegenerate => 'Neu generieren';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Client-Secret neu generieren?';

  @override
  String get applicationsRegenerateBotTokenTitle => 'Bot-Token neu generieren?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Durch die Neuerstellung wird das aktuelle Client-Secret ungültig. Aktualisiere jeden Code, der den alten Wert verwendet.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Durch das Neuerstellen wird der aktuelle Token ungültig. Aktualisiere jeglichen Code, der den alten Wert verwendet.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Client-Geheimnis neu generiert. Aktualisiere jeglichen Code, der das alte Geheimnis verwendet.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Bot-Token neu generiert. Aktualisiere jeglichen Code, der den alten Token verwendet.';

  @override
  String get applicationsRegenerateFailed =>
      'Geheimnis konnte nicht neu generiert werden';

  @override
  String get applicationsInfoTitle => 'App-Informationen';

  @override
  String get applicationsInfoDescription =>
      'Grundeinstellungen und erlaubte Weiterleitungs-URIs.';

  @override
  String get applicationsPublicBot => 'Öffentlicher Bot';

  @override
  String get applicationsPublicBotDescription =>
      'Jeder kann diesen Bot zu seinen Communitys einladen.';

  @override
  String get applicationsRequireCodeGrant => 'OAuth2-Code-Grant erforderlich';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Erfordert eine Weiterleitungs-URL und einen Autorisierungscode, wenn dieser Bot eingeladen wird.';

  @override
  String get applicationsRedirectUris => 'Weiterleitungs-URIs';

  @override
  String get applicationsAddRedirect => 'Weiterleitung hinzufügen';

  @override
  String get applicationsDeleteRedirect => 'Weiterleitungs-URI löschen';

  @override
  String get applicationsBotProfileTitle => 'Bot-Profil';

  @override
  String get applicationsBotProfileDescription =>
      'Avatar, Tag und ausführliche Profilinformationen für deinen Bot.';

  @override
  String get applicationsBotAvatar => 'Bot-Avatar';

  @override
  String get applicationsUsernameRequired => 'Nutzername ist erforderlich';

  @override
  String get applicationsUsernameTooLong =>
      'Der Benutzername darf höchstens 32 Zeichen lang sein';

  @override
  String get applicationsUsernameInvalid =>
      'Der Benutzername darf nur Buchstaben, Zahlen und Unterstriche enthalten';

  @override
  String get applicationsBotUsername => 'Bot-Benutzername';

  @override
  String get applicationsDiscriminator => 'Diskriminator';

  @override
  String get applicationsBotBio => 'Bot-Biografie';

  @override
  String get applicationsBotBioHint =>
      'Ein hilfreicher Bot, der tolle Dinge tut!';

  @override
  String get applicationsNoBotBanner => 'Kein Bot-Banner';

  @override
  String get applicationsFriendlyBot => 'Freundlicher Bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'Nutzern erlauben, diesem Bot Freundschaftsanfragen zur manuellen Genehmigung zu senden.';

  @override
  String get applicationsManualFriendApproval =>
      'Manuelle Freundschaftsanfragen-Genehmigung erforderlich';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Freundschaftsanfragen an diesen Bot müssen manuell genehmigt werden.';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2-URL-Generator';

  @override
  String get applicationsOauthBuilderDescription =>
      'Erstelle eine Autorisierungs-URL mit Scopes und Berechtigungen.';

  @override
  String get applicationsScopes => 'Berechtigungen';

  @override
  String get applicationsRedirectUri => 'Weiterleitungs-URI';

  @override
  String get applicationsSelectRedirectUri => 'Weiterleitungs-URI auswählen';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Die Weiterleitungs-URI ist erforderlich, da dieser Bot eine OAuth2-Code-Autorisierung benötigt.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Weiterleitungs-URI ist erforderlich, wenn nicht nur der Bot-Scope verwendet wird.';

  @override
  String get applicationsBotPermissions => 'Bot-Berechtigungen';

  @override
  String get applicationsAuthorizeUrl => 'Autorisierungs-URL';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Berechtigungen auswählen (und ggf. Weiterleitungs-URI)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Autorisierungs-URL kopieren';

  @override
  String get applicationsCopiedUrl => 'URL in Zwischenablage kopiert';

  @override
  String get applicationsDangerTitle => 'Gefahrenzone';

  @override
  String get applicationsDangerSubtitle =>
      'Dies kann nicht rückgängig gemacht werden. Durch das Entfernen der Anwendung wird auch der Bot gelöscht.';

  @override
  String get applicationsDangerHelper =>
      'Nach dem Löschen werden die Anwendung und ihre Anmeldeinformationen dauerhaft entfernt.';

  @override
  String get applicationsDelete => 'Anwendung löschen';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Möchtest du $name wirklich löschen? Diese Aktion kann nicht rückgängig gemacht werden. Alle zugehörigen Daten, einschließlich des Bot-Benutzers, werden dauerhaft gelöscht.';
  }

  @override
  String get applicationsDeleteFailed =>
      'Anwendung konnte nicht gelöscht werden';

  @override
  String get applicationsUpdated => 'Anwendung erfolgreich aktualisiert';

  @override
  String get applicationsNoChanges => 'Keine Änderungen zum Speichern';

  @override
  String get applicationsSearchBots => 'Apps & Bots';

  @override
  String get applicationsSearchBotsDescription =>
      'Anwendungen und Bots für deinen Account erstellen und verwalten';

  @override
  String get applicationsSearchInfoDescription =>
      'Anwendungsgrundlagen und Weiterleitungs-URIs bearbeiten';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Avatar, Tag, Biografie und Banner des Bots sowie sein Verhalten bei Freundschaftsanfragen bearbeiten';

  @override
  String get applicationsSearchOauthDescription =>
      'Autorisierungs-URL mit Scopes, Weiterleitungen und Bot-Berechtigungen erstellen';

  @override
  String get applicationsSearchSecretsDescription =>
      'Client-Secrets und Bot-Tokens ansehen und neu generieren';

  @override
  String get applicationsSearchBotsKeyword => 'Bots';

  @override
  String get applicationsSearchDocumentation => 'Dokumentation';

  @override
  String get blockedUsersTitle => 'Blockierte Nutzer';

  @override
  String get blockedUsersDescription =>
      'Blockierte Nutzer können dir keine Freundschaftsanfragen senden oder dich direkt anschreiben.';

  @override
  String get blockedUsersEmptyTitle => 'Keine blockierten Nutzer';

  @override
  String get blockedUsersEmptyDescription =>
      'Du hast noch niemanden blockiert.';

  @override
  String get blockedUsersLoadError =>
      'Blockierte Benutzer konnten nicht geladen werden';

  @override
  String get blockedUsersUnblock => 'Blockierung aufheben';

  @override
  String get blockedUsersUnblockTitle => 'Blockierung des Nutzers aufheben';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Möchtest du $username wirklich entsperren?';
  }

  @override
  String get blockedUsersCopyTag => 'Benutzernamen kopieren';

  @override
  String get blockedUsersCopyId => 'Nutzer-ID kopieren';

  @override
  String get userProfileLoadError => 'Profil konnte nicht geladen werden';

  @override
  String get userProfileLoading => 'Profil wird geladen';

  @override
  String get userProfileRetry => 'Erneut versuchen';

  @override
  String get userProfileMessage => 'Nachricht';

  @override
  String get userProfileVoiceCall => 'Sprachanruf';

  @override
  String get userProfileVideoCall => 'Videoanruf';

  @override
  String get userProfileEditProfile => 'Profil bearbeiten';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productName-Mitarbeiter';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return '$productName-Community-Team';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productName-Partner';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productName-Fehlerjäger';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullName-Abonnent seit $date';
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
    return '$productName Visionary seit $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionary-ID #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Gemeinsame Freunde ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Gemeinsame Communitys ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Gemeinsame Freunde';

  @override
  String get userProfileMutualCommunitiesTitle => 'Gemeinsame Communitys';

  @override
  String get userProfileNoMutualFriends =>
      'Keine gemeinsamen Freunde gefunden.';

  @override
  String get userProfileNoMutualCommunities =>
      'Keine gemeinsamen Communitys gefunden.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Anzeigename: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'DM öffnen';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Du hast $username blockiert. Du kannst keine Nachrichten senden, es sei denn, du hebst die Blockierung auf.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Blockierung aufheben';

  @override
  String get userProfileOpenDm => 'DM öffnen';

  @override
  String get userProfileNoteTitle => 'Notiz';

  @override
  String get userProfileNoteVisibility => '(nur für dich sichtbar)';

  @override
  String get userProfileNoteSave => 'Speichern';

  @override
  String get userProfileNoteDelete => 'Löschen';

  @override
  String get userProfileMemberSince => 'Mitglied seit';

  @override
  String get userProfileAboutMe => 'Über mich';

  @override
  String get userProfileRoles => 'Rollen';

  @override
  String get memberRoleAdd => 'Rolle hinzufügen';

  @override
  String memberRoleRemove(String roleName) {
    return 'Rolle \"$roleName\" entfernen';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Dieser Nutzer hat keine Rollen in dieser Community.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Noch keine Rollen. Füge Rollen in $rolesSettingsPath hinzu';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Keine Rollen verfügbar';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Derzeit gibt es in dieser Community keine Rollen zum Zuweisen, aber du kannst eine neue Rolle in $rolesSettingsPath erstellen.';
  }

  @override
  String get guildSettingsTitle => 'Community-Einstellungen';

  @override
  String get guildSettingsRolesTab => 'Rollen';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Ortszeit';

  @override
  String get profileLocalTimeSettingsTitle => 'Ortszeit im Profil';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Lege deine Zeitzone einmal fest, damit $productName deinen UTC-Offset aktuell halten kann, wenn die Sommerzeit geändert wird. Andere können nur deinen UTC-Offset sehen, nicht jedoch deine genaue Zeitzone.';
  }

  @override
  String get profileLocalTimeEditButton => 'Ortszeit im Profil bearbeiten';

  @override
  String get profileLocalTimeTimezoneLabel => 'Zeitzone';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Wähle die Zeitzone, mit der $productName deine Abweichung von UTC für die Ortszeit im Profil berechnet.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Zeitzonen suchen';

  @override
  String get profileLocalTimeNotSet => 'Nicht festgelegt';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Andere Nutzer können nur deine aktuelle UTC-Zeitzonenverschiebung sehen, wenn du entscheidest, die lokale Zeit in deinem Profil anzuzeigen. Sie sehen nicht deinen genauen Zeitzonenbezeichner, wie z. B. $timezoneIdentifierExample. $productName speichert diesen Bezeichner nur, damit sich die Verschiebung automatisch aktualisieren kann, wenn die Sommerzeit geändert wird.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Jeder';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Allen, die dein vollständiges Profil sehen können, erlauben, deine Ortszeit zu sehen';

  @override
  String get profileLocalTimePrivacyFriends => 'Freunde';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Erlaube deinen Freunden, deine Ortszeit zu sehen';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Community-Mitglieder';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Erlaube Mitgliedern aus deinen Communitys, deine Ortszeit zu sehen';

  @override
  String get userProfileSameTimeAsYou => 'Gleiche Uhrzeit wie bei dir';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration voraus';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration zurück';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden',
      one: '$hours Stunde',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '$minutes Minute',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden',
      one: '$hours Stunde',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '$minutes Minute',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Benutzernamen kopieren';

  @override
  String get userProfileCopyUserId => 'Nutzer-ID kopieren';

  @override
  String get userProfileViewMainProfile => 'Hauptprofil anzeigen';

  @override
  String get userProfileViewCommunityProfile => 'Community-Profil ansehen';

  @override
  String get userProfileBlockUser => 'Nutzer blockieren';

  @override
  String get userProfileUnblockUser => 'Blockierung des Nutzers aufheben';

  @override
  String get userProfileRemoveFriend => 'Freund entfernen';

  @override
  String get userProfileBlockConfirmTitle => 'Nutzer blockieren';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Möchtest du $username wirklich blockieren?';
  }

  @override
  String get userProfileUnblockConfirmTitle =>
      'Blockierung des Nutzers aufheben';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Möchtest du $username wirklich blockieren aufheben?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Freund entfernen';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Möchtest du $username wirklich als Freund entfernen?';
  }

  @override
  String get userProfileFailedSaveNote =>
      'Notiz konnte nicht gespeichert werden';

  @override
  String get userProfileChangeNickname => 'Spitznamen ändern';

  @override
  String get userProfileKick => 'Rauswerfen';

  @override
  String get userProfileBan => 'Bannen';

  @override
  String get userProfileTimeout => 'Timeout';

  @override
  String get userProfileRemoveTimeout => 'Timeout aufheben';

  @override
  String get userProfileTransferOwnership => 'Eigentumsrechte übertragen';

  @override
  String get userProfileReportMessage => 'Nachricht melden';

  @override
  String get userProfileReportUserProfile => 'Profil melden';

  @override
  String userProfileKickConfirmTitle(String username) {
    return '$username entfernen?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Möchtest du $username wirklich entfernen? Die Person kann mit einer neuen Einladung wieder beitreten.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Zeitlimit aufheben?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Wenn das Zeitlimit aufgehoben wird, kann $username wieder Nachrichten senden, reagieren und an Sprachkanälen teilnehmen.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Besitz übertragen?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Eigentumsrechte dieser Community an $username übertragen? Das kann nicht rückgängig gemacht werden und du verlierst alle Eigentümerrechte.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return '$username sperren';
  }

  @override
  String get userProfileBanDurationLabel => 'Dauer des Bans';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Benutzerdefinierte Dauer (Sekunden)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Jeder Wert von $min bis $max Sekunden';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Nachrichtenverlauf löschen';

  @override
  String get userProfileBanDeleteNone => 'Nichts löschen';

  @override
  String get userProfileBanDelete24h => 'Letzte 24 Stunden';

  @override
  String get userProfileBanDelete7d => 'Letzte 7 Tage';

  @override
  String get userProfileBanReasonLabel => 'Grund (optional)';

  @override
  String get userProfileBanReasonHint => 'Grund für den Ban eingeben';

  @override
  String get userProfileBanSubmit => 'Mitglied bannen';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return '$username stummschalten';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Timeout-Dauer';

  @override
  String get userProfileTimeoutSubmit => 'Mitglied stummschalten';

  @override
  String get userProfileNicknameLabel => 'Spitzname';

  @override
  String get userProfileNicknameHint => 'Anzeigename eingeben';

  @override
  String get userProfileNicknameSave => 'Speichern';

  @override
  String userProfileKickSuccess(String username) {
    return '$username wurde gekickt';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username wurde gebannt';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return '$username wurde stummgeschaltet';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Zeitlimit für $username aufgehoben';
  }

  @override
  String get userProfileNicknameSuccess => 'Spitzname aktualisiert';

  @override
  String get userProfileTransferSuccess => 'Eigentumsrechte wurden übertragen';

  @override
  String get durationPermanent => 'Dauerhaft';

  @override
  String get duration60Seconds => '60 Sekunden';

  @override
  String get duration5Minutes => '5 Minuten';

  @override
  String get duration10Minutes => '10 Minuten';

  @override
  String get duration1Hour => '1 Stunde';

  @override
  String get duration12Hours => '12 Stunden';

  @override
  String get duration1Day => '1 Tag';

  @override
  String get duration3Days => '3 Tage';

  @override
  String get duration5Days => '5 Tage';

  @override
  String get duration1Week => '1 Woche';

  @override
  String get duration2Weeks => '2 Wochen';

  @override
  String get duration1Month => '1 Monat';

  @override
  String get durationCustom => 'Benutzerdefiniert …';

  @override
  String typingIndicatorOne(String name) {
    return '$name tippt...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 und $name2 tippen...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 und $name3 tippen...';
  }

  @override
  String get typingIndicatorMultiple => 'Mehrere Personen tippen …';

  @override
  String get typingIndicatorHandful =>
      'Eine Handvoll Tastatur-Krieger versammelt sich...';

  @override
  String get typingIndicatorSymphony =>
      'Eine Symphonie aus klappernden Tasten ist im Gange...';

  @override
  String get typingIndicatorFiesta =>
      'Hier ist eine ausgewachsene Tipp-Fiesta im Gange';

  @override
  String get typingIndicatorApocalypse => 'Wer, das ist eine Tipp-Apokalypse';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Schön, dass du da bist, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Willkommen, $username! Mach\'s dir bequem.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Hallo, $username! Schön, dass du da bist.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Hallo, $username! Leg los, sobald du bereit bist.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Hallo $username, schön, dich hier zu sehen!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Hallo $username! Wir hoffen, dir gefällt es hier.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Hallo, $username, willkommen an Bord!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Schön, dass du da bist, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Willkommen, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Willkommen, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Willkommen, $username! Wir freuen uns, dass du hier bist.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Willkommen, $username! Wir hoffen, du hast hier eine gute Zeit.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Willkommen, $username! Deine nächste Unterhaltung beginnt hier.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Willkommen, $username. Wir freuen uns, dich hier zu haben.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Schön, dich zu sehen, $username! Willkommen.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Du bist da, $username! Schön, dich bei uns zu haben.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Willkommen, $username! Lass uns anfangen.';
  }

  @override
  String get relativeTimeShortNow => 'Jetzt';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Min.',
      one: '$count Min.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Std.',
      one: '$count Std.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count T.',
      one: '$count T.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mon.',
      one: '$count Mon.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count J.',
      one: '$count J.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Meine Geräte';

  @override
  String get linkedDevicesDescription =>
      'Alle Geräte anzeigen, die derzeit bei deinem Account angemeldet sind. Melde alle Sitzungen ab, die du nicht erkennst.';

  @override
  String get linkedDevicesCurrentDevice => 'Aktuelles Gerät';

  @override
  String get linkedDevicesOtherDevices => 'Andere Geräte';

  @override
  String get linkedDevicesEnterSelection => 'Auswahlmodus aktivieren';

  @override
  String get linkedDevicesExitSelection => 'Auswahlmodus beenden';

  @override
  String get linkedDevicesSelectAll => 'Alle auswählen';

  @override
  String get linkedDevicesClearSelection => 'Auswahl aufheben';

  @override
  String get linkedDevicesRevokeTooltip => 'Gerät entfernen';

  @override
  String get linkedDevicesSignOutAll => 'Auf allen anderen Geräten abmelden';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräte abmelden',
      one: '$count Gerät abmelden',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräte abmelden',
      one: '$count Gerät abmelden',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Auf allen anderen Geräten abmelden';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Dadurch werden die ausgewählten Geräte von deinem Account abgemeldet. Du musst dich auf diesen Geräten erneut anmelden.',
      one:
          'Dadurch wird das ausgewählte Gerät von deinem Account abgemeldet. Du musst dich auf diesem Gerät erneut anmelden.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Dadurch werden die ausgewählten Geräte von deinem Account abgemeldet. Du musst dich auf diesen Geräten erneut anmelden.';

  @override
  String get linkedDevicesSignOutConfirm => 'Weiter';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Du musst dich auf allen abgemeldeten Geräten erneut anmelden';

  @override
  String get linkedDevicesLoadErrorTitle => 'Netzwerkfehler';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Wir haben Probleme, eine Verbindung zum Raum-Zeit-Kontinuum herzustellen. Bitte überprüfe deine Verbindung und versuche es erneut.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Geräte widerrufen',
      one: 'Gerät widerrufen',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Abmeldung fehlgeschlagen. Versuche es erneut.';

  @override
  String get linkedDevicesUnknownOs => 'Unbekanntes Betriebssystem';

  @override
  String get linkedDevicesUnknownPlatform => 'Unbekannte Plattform';

  @override
  String get linkedDevicesViewDetails => 'Details ansehen';

  @override
  String get linkedDevicesDetailsTitle => 'Gerätedetails';

  @override
  String get linkedDevicesDetailsDevice => 'Gerät';

  @override
  String get linkedDevicesDetailsClient => 'Client';

  @override
  String get linkedDevicesDetailsLocation => 'Standort';

  @override
  String get linkedDevicesDetailsIp => 'IP-Adresse';

  @override
  String get linkedDevicesDetailsLastUsed => 'Letztmalig verwendet';

  @override
  String get linkedDevicesCurrentSession => 'Aktuelle Sitzung';

  @override
  String get linkedDevicesUnknown => 'Unbekannt';

  @override
  String slowmodeLabel(String duration) {
    return '$duration Slow-Modus';
  }

  @override
  String get slowmodeTooltipActive =>
      'Du befindest dich im Slow-Modus. Bitte warte, bevor du eine weitere Nachricht sendest.';

  @override
  String get slowmodeTooltipImmune =>
      'Slow-Modus ist aktiviert, aber du bist ausgenommen.';

  @override
  String get slowmodeStatusEnabled => 'Slow-Modus ist aktiviert';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Slow-Modus ist aktiv ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Der Slow-Modus ist auf $durationLabel eingestellt, aber du bist davon ausgenommen.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Der Slow-Modus ist auf $durationLabel eingestellt. Warte, bevor du eine weitere Nachricht sendest.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Der Slow-Modus ist für diesen Kanal auf $durationLabel eingestellt.';
  }

  @override
  String get channelNoSendPermissionHint =>
      'Du kannst in diesem Kanal keine Nachrichten senden.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Systemankündigungen vom $productName-Team. Hier kannst du nicht antworten.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Nachrichten sind in dieser Community vorübergehend pausiert.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Für dich gilt ein Timeout. Du kannst keine Nachrichten senden, reagieren oder am Sprachchat teilnehmen, bis er abgelaufen ist.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Du musst deinen Account beanspruchen, um Nachrichten in dieser Community senden zu können.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Du musst deine E-Mail-Adresse bestätigen, um Nachrichten in dieser Community senden zu können.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Dein Account ist zu neu, um Nachrichten in dieser Community zu senden.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Du bist noch nicht lange genug Mitglied dieser Community, um Nachrichten senden zu können.';

  @override
  String get channelComposerBarrierVerifyEmail => 'E-Mail bestätigen';

  @override
  String get accountLimitedNotice =>
      'Das Senden von Nachrichten ist für deinen Account pausiert. Schau in deine E-Mails, dort erfährst du, wie es mit einem kurzen Schritt weitergeht.';

  @override
  String get messagingPausedTextDidNotGoThrough =>
      'Meine SMS ist nicht angekommen';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Schreib an $supportEmail, dann sieht sich jemand aus dem Team dein Konto an. Du kannst auch auf die E-Mail antworten, die wir dir geschickt haben.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Land, in dem du bist';

  @override
  String get messagingPausedHelpCopyDetails => 'Details kopieren';

  @override
  String get messagingPausedHelpEmailSupport => 'Support anschreiben';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'Konto-ID: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Benutzername: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Konto erstellt: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Land: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Diese Dateien sind zu groß, um sie zusammen zu senden';

  @override
  String get chatAttachmentDropToUpload =>
      'Dateien hierher ziehen zum Hochladen';

  @override
  String get chatAttachmentDropToSend =>
      'Dateien hierher ziehen zum sofortigen Senden';

  @override
  String get voiceMessageTitle => 'Sprachnachricht';

  @override
  String get voiceMessageHoldHint =>
      'Gedrückt halten zum Aufnehmen. Ziehe zum Löschen in den Papierkorb, schiebe nach oben zum Sperren oder lass los zum Senden.';

  @override
  String get voiceMessageDiscard => 'Sprachnachricht verwerfen';

  @override
  String get voiceMessageSend => 'Sprachnachricht senden';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Aufnahme kann nicht gestartet werden. Mikrofonzugriff erlauben.';

  @override
  String get voiceMessageMicInUse =>
      'Verlasse den Sprachanruf, um eine Sprachnachricht aufzunehmen.';

  @override
  String get voiceMessageRecordingFailed =>
      'Aufnahme fehlgeschlagen. Versuche es erneut.';

  @override
  String get voiceMessageSendFailed =>
      'Sprachnachricht konnte nicht gesendet werden. Bitte versuche es erneut.';

  @override
  String get voiceMessagePlay => 'Wiedergabe';

  @override
  String get voiceMessagePause => 'Pause';

  @override
  String get voiceMessageSeekForward => 'Vorwärts spulen';

  @override
  String get voiceMessageSeekBackward => 'Rückwärts spulen';

  @override
  String get chatAttachmentEditTitle => 'Anhang bearbeiten';

  @override
  String get chatAttachmentFilenameLabel => 'Dateiname';

  @override
  String get chatAttachmentDescriptionLabel => 'Beschreibung';

  @override
  String get chatAttachmentDescriptionHint => 'Optionale Alternativtext';

  @override
  String get chatAttachmentSpoilerLabel => 'Als Spoiler markieren';

  @override
  String get chatAttachmentRemove => 'Anhang entfernen';

  @override
  String get chatAttachmentDownload => 'Herunterladen';

  @override
  String get chatAttachmentDownloadedToast => 'Gespeichert in Fotos';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Anhang konnte nicht heruntergeladen werden';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName braucht Zugriff auf deine Fotomediathek, um diesen Anhang zu speichern.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Anhang abgelaufen';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Erweitern ($count Zeilen)',
      one: 'Erweitern ($count Zeile)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zuklappen ($count Zeilen)',
      one: 'Zuklappen ($count Zeile)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Erweitern ($count Zeilen)',
      one: 'Erweitern ($count Zeile)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ausblenden ($count Zeilen)',
      one: 'Ausblenden ($count Zeile)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count Zeilen übrig)',
      one: '... ($count Zeile übrig)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count Zeilen übrig)',
      one: '... ($count Zeile übrig)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Ganze Datei ansehen';

  @override
  String get chatTextualPreviewChangeLanguage => 'Sprache ändern';

  @override
  String get chatTextualPreviewSearchLanguage => 'Sprache suchen…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Syntaxhervorhebung';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Keine Ergebnisse gefunden';

  @override
  String get chatTextualPreviewMoreOptions => 'Weitere Optionen';

  @override
  String get chatTextualPreviewWrapText => 'Text umbrechen';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Die Datei ist zu groß für die Inline-Vorschau (Limit $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError =>
      'Vorschau konnte nicht geladen werden.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Nur Text';

  @override
  String get chatTextualPreviewCopy => 'Kopieren';

  @override
  String get chatAttachmentSourceGallery => 'Galerie';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Dateien durchsuchen';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Spoiler anzeigen';

  @override
  String get matureMediaRevealButton => 'Anzeigen';

  @override
  String get matureMediaRevealLabel => 'Sensible Medien anzeigen';

  @override
  String get matureMediaAppLockedLabel =>
      'Sensible Medien sind auf iPhone und iPad ausgeblendet.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Sensible Medien sind für deinen Account ausgeblendet.';

  @override
  String get matureContentTitle => 'Nicht jugendfreie Inhalte';

  @override
  String get matureCommunityTitle => 'Community für Erwachsene';

  @override
  String get matureCategoryTitle => 'Kategorie für nicht jugendfreie Inhalte';

  @override
  String get matureChannelTitle => 'Kanal für Erwachsene';

  @override
  String get communityContentWarningTitle => 'Inhaltswarnung der Community';

  @override
  String get categoryContentWarningTitle => 'Inhaltswarnung für Kategorie';

  @override
  String get channelContentWarningTitle => 'Inhaltswarnung für Kanal';

  @override
  String get defaultContentWarningBody => 'Dieser Inhalt ist sensibel.';

  @override
  String get matureCommunityBody =>
      'Diese Community ist für nicht jugendfreie Inhalte gekennzeichnet und kann Material enthalten, das für einige Nutzer unangemessen sein könnte.';

  @override
  String get matureCategoryBody =>
      'Diese Kategorie ist für nicht jugendfreie Inhalte markiert und kann Material enthalten, das für manche Nutzer unangemessen sein könnte.';

  @override
  String get matureChannelBody =>
      'Dieser Kanal ist für nicht jugendfreie Inhalte markiert und kann Material enthalten, das für einige Nutzer unangemessen sein könnte.';

  @override
  String get matureVoiceChannelBody =>
      'Dieser Sprachkanal ist für nicht jugendfreie Inhalte gekennzeichnet und kann Material enthalten, das für einige Nutzer unangemessen sein könnte.';

  @override
  String get matureLinkChannelBody =>
      'Dieser Link-Kanal ist als nicht jugendfrei gekennzeichnet und kann Inhalte enthalten, die für manche Nutzer unangemessen sein könnten.';

  @override
  String get matureCommunityUnavailableBody =>
      'Diese Community mit nicht jugendfreien Inhalten ist für deinen Account nicht verfügbar.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Diese Kategorie mit nicht jugendfreien Inhalten ist für deinen Account nicht verfügbar.';

  @override
  String get matureChannelUnavailableBody =>
      'Dieser nicht jugendfreie Kanal ist für deinen Account nicht verfügbar.';

  @override
  String get matureContentAppLockedBody =>
      '18+-Inhalte sind auf iPhone und iPad deaktiviert. Um hier Communitys und Kanäle mit 18+-Kennzeichnung anzusehen, öffne Fluxer im Web oder auf dem Desktop, gehe in deinen Einstellungen zu „Datenschutz“ und aktiviere „18+-Inhalte auf iPhone und iPad erlauben“.';

  @override
  String get matureContentRegionLockedBody =>
      'Aufgrund der Gesetze zu nicht jugendfreien Inhalten an deinem Standort sind nicht jugendfreie Inhalte von hier aus nicht verfügbar.';

  @override
  String get matureMessageHiddenPreview => 'Nachricht in einem 18+-Kanal';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer ist für diesen Account nicht verfügbar';

  @override
  String get ageRangeUnderMinimumBody =>
      'Die von deinem Apple Account geteilte Altersspanne liegt unter 13. Fluxer ist nur für Personen ab 13 Jahren.';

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
  String get matureContentProceedButton => 'Weiter';

  @override
  String get matureContentUnderstandButton => 'Ich verstehe';

  @override
  String get matureContentOpenLinkButton => 'Link öffnen';

  @override
  String get sensitiveContentFriendDmLabel => 'Direktnachrichten von Freunden';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Direktnachrichten von anderen';

  @override
  String get sensitiveContentGuildLabel => 'Nachrichten in Community-Kanälen';

  @override
  String get sensitiveContentFilterShow => 'Anzeigen';

  @override
  String get sensitiveContentFilterBlur => 'Weichzeichnen';

  @override
  String get sensitiveContentFilterBlock => 'Blockieren';

  @override
  String get sensitiveContentResetButton => 'Zurücksetzen';

  @override
  String get sensitiveContentSaveButton => 'Speichern';

  @override
  String get sensitiveContentAppLockedHint =>
      'Um hier „Anzeigen“ zu wählen, öffne Fluxer im Web oder auf dem Desktop, gehe in deinen Einstellungen zu „Datenschutz“ und aktiviere „18+-Inhalte auf iPhone und iPad erlauben“.';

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
      other: '$count Dateien',
      one: '$count Datei',
    );
    return 'Lade $_temp0 hoch';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Läuft ab am $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Läuft ab zwischen $start und $end';
  }

  @override
  String get connectionsTitle => 'Verbindungen';

  @override
  String connectionsDescription(String productName) {
    return 'Verknüpfe externe Accounts und Domains mit deinem $productName-Profil. Verifizierte Verbindungen werden auf deinem Profil angezeigt.';
  }

  @override
  String get connectionsEmptyTitle => 'Noch keine Verbindungen';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Verknüpfe deinen Bluesky-Account oder verifiziere den Besitz der Domain, um ihn auf deinem Profil anzuzeigen.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Verifiziere den Domainbesitz, um sie auf deinem Profil anzuzeigen.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domain';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Bluesky-Verbindung hinzufügen';

  @override
  String get connectionsAddDomainAriaLabel => 'Domain-Verbindung hinzufügen';

  @override
  String get connectionEdit => 'Bearbeiten';

  @override
  String get connectionRemove => 'Entfernen';

  @override
  String get connectionVerifiedLabel => 'Diese Verbindung wurde verifiziert.';

  @override
  String get connectionUnverifiedLabel =>
      'Diese Verbindung wurde nicht verifiziert.';

  @override
  String get connectionAddTitle => 'Verbindung hinzufügen';

  @override
  String get connectionTypeLabel => 'Verbindungstyp';

  @override
  String get connectionHandleLabel => 'Benutzername';

  @override
  String get connectionDomainLabel => 'Domain';

  @override
  String get connectionHandlePlaceholder => 'benutzername.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists =>
      'Diese Verbindung ist bereits vorhanden.';

  @override
  String get connectionConnectBluesky => 'Mit Bluesky verbinden';

  @override
  String get connectionContinue => 'Weiter';

  @override
  String get connectionVerifyTitle => 'Verbindung verifizieren';

  @override
  String get connectionVerifyInstructions =>
      'Verwende den unten stehenden Eintrag, um den Besitz der Domain nachzuweisen.';

  @override
  String get connectionDnsRecordTitle => 'DNS-TXT-Eintrag';

  @override
  String get connectionDnsHostLabel => 'Host';

  @override
  String get connectionDnsValueLabel => 'Wert';

  @override
  String get connectionCopyHost => 'Host kopieren';

  @override
  String get connectionCopyValue => 'Wert kopieren';

  @override
  String get connectionCopied => 'Kopiert!';

  @override
  String get connectionTokenFileTitle => 'Token-Datei bereitstellen';

  @override
  String get connectionTokenFileDescription =>
      'Lade **fluxer-verification** herunter und lege es in deinem **.well-known**-Ordner ab, damit wir die Domain validieren können.';

  @override
  String get connectionTokenFileDownload => 'fluxer-verification herunterladen';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Die Datei enthält das Verifizierungstoken, das wir von **$dnsUrl** abrufen.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'fluxer-verification speichern';

  @override
  String get connectionVerifyButton => 'Verifizieren';

  @override
  String get connectionBack => 'Zurück';

  @override
  String get connectionEditTitle => 'Verbindung bearbeiten';

  @override
  String get connectionEditDescription =>
      'Wähle aus, wer diese Verbindung in deinem Profil sehen kann.';

  @override
  String get connectionVisibilityEveryone => 'Jeder';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Allen erlauben, diese Verbindung in deinem Profil zu sehen';

  @override
  String get connectionVisibilityFriends => 'Freunde';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Erlaube deinen Freunden, diese Verbindung zu sehen';

  @override
  String get connectionVisibilityCommunityMembers => 'Community-Mitglieder';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Erlaube Mitgliedern aus deinen Communitys, diese Verbindung zu sehen';

  @override
  String get connectionRemoveTitle => 'Verbindung entfernen';

  @override
  String get connectionRemoveDescription =>
      'Möchtest du diese Verbindung wirklich entfernen? Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get connectionRemoveConfirm => 'Entfernen';

  @override
  String get connectionsLoadError =>
      'Verbindungen konnten nicht geladen werden';

  @override
  String get connectionsReorderError =>
      'Reihenfolge konnte nicht aktualisiert werden';

  @override
  String get connectionInitiateFailed =>
      'Verifizierung konnte nicht gestartet werden. Versuche es erneut.';

  @override
  String get connectionVerifyFailed =>
      'Konnte nicht verifizieren. Überprüfe deinen DNS-Eintrag und versuche es erneut.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Bluesky-Autorisierung konnte nicht gestartet werden.';

  @override
  String get connectionUpdateFailed =>
      'Verbindung konnte nicht aktualisiert werden';

  @override
  String get connectionRemoveFailed =>
      'Verbindung konnte nicht entfernt werden';

  @override
  String get connectionTokenSavedToast => 'fluxer-verification gespeichert';

  @override
  String get connectionTokenSaveFailedToast =>
      'Datei konnte nicht gespeichert werden';

  @override
  String get connectionEnterHandle => 'Gib einen Bluesky-Handle ein.';

  @override
  String get connectionEnterDomain => 'Gib eine Domain ein.';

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
  String get lookAndFeelThemeSectionTitle => 'Design';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Wähle die Systemdarstellung oder eine dunkle, kohlefarbene oder helle Darstellung.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Hoher Dynamikbereich';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Lege fest, wie HDR-Bilder auf HDR-fähigen Monitoren angezeigt werden.';

  @override
  String get lookAndFeelHdrFullName => 'Voller Dynamikbereich';

  @override
  String get lookAndFeelHdrFullDescription =>
      'HDR-Bilder mit voller Helligkeit und vollem Farbumfang anzeigen.';

  @override
  String get lookAndFeelHdrStandardName => 'Standardbereich';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'HDR-Bilder auf den Standardbereich tonemappen, wodurch die Spitzenhelligkeit reduziert wird.';

  @override
  String get lookAndFeelHdrDisplayModeLabel => 'HDR-Anzeigemodus';

  @override
  String get lookAndFeelThemeDark => 'Dunkles Design';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Dunkles Design (Legacy)';

  @override
  String get lookAndFeelThemeCoal => 'Kohle-Design';

  @override
  String get lookAndFeelThemeLight => 'Helles Design';

  @override
  String get lookAndFeelThemeSystem => 'Systemdesign';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Design auf allen Geräten synchronisieren';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Wenn aktiviert, werden Designänderungen auf allen deinen Geräten synchronisiert. Wenn deaktiviert, verwendet dieses Gerät seine eigene Designeinstellung.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Das Systemdesign deaktiviert die Synchronisierung automatisch, um deine Systemeinstellungen auf diesem Gerät zu verfolgen.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Das Theme konnte nicht mit deinem Account synchronisiert werden. Bitte versuche es erneut.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Designfarben';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Passe einzelne Designfarben für dieses Gerät an.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return '$mode wird bearbeitet';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Theme-Studio-Synchronisierung';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Farben aus dem Theme Studio verwenden';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Wenn aktiviert, werden Farbänderungen aus dem Theme Studio auf dem Desktop auf diesem Gerät übernommen. Wenn deaktiviert, behält dieses Gerät seine eigenen Farben.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Farbänderungen an das Theme Studio senden';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Wenn aktiviert, werden Farben, die du hier änderst, mit dem Theme Studio auf deinen anderen Geräten synchronisiert. Wenn deaktiviert, behält das Theme Studio auf dem Desktop seine eigenen Farben.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Farbänderungen aus dem Theme Studio auf dem Desktop werden auf diesem Gerät nicht übernommen.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Wichtigste Farben';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Wenn du ein Chat-Hintergrundbild eingestellt hast, ist diese Farbe nicht sichtbar.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Alle Farben für $mode zurücksetzen';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Designfarben zurücksetzen?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Dadurch werden deine eigenen Farbanpassungen für $mode auf diesem Gerät entfernt.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Marke & Schaltflächen';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Chat & Nachrichten';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Seitenleisten & Navigation';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Text';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Kopfzeilen';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Status';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Einbettungen & Erwähnungen';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Akzente & Hinweise';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Flächen & Bedienelemente';

  @override
  String get lookAndFeelChatFontScalingTitle =>
      'Skalierung der Chat-Schriftart';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Passe die Schriftgröße im Chatbereich an.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Schriftgröße im Chat';

  @override
  String get lookAndFeelAppZoomTitle => 'App-Zoomstufe';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Zoomstufe der Anwendung anpassen.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Chat-Hintergrund';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Wähle einen Hintergrund für Chats. Dieser bleibt auf diesem Gerät.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Diese Einstellung bleibt auf diesem Gerät';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Das Chat-Hintergrundbild wird nur auf diesem Gerät gespeichert und nicht mit anderen Geräten synchronisiert.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Standard';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Benutzerdefiniertes Bild';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Sternenfeld';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Farbe $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Verlauf $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Hintergrund abdunkeln';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Das Bild konnte nicht als Hintergrund festgelegt werden.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Nachrichten';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Wähle aus, wie Nachrichten in Chat-Kanälen angezeigt werden.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Abstand zwischen Nachrichtengruppen';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel =>
      'Anzeigemodus für Nachrichten';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Komfortabel';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Großzügiges Layout mit klarer visueller Trennung zwischen Nachrichten.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Kompakt';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Maximiert die sichtbaren Nachrichten bei minimalem Abstand.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Benutzer-Avatare ausblenden';

  @override
  String get lookAndFeelInterfaceTitle => 'Oberfläche';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Oberflächenelemente und Verhalten anpassen.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Tipp-Indikatoren in der Kanalliste';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Wähle aus, wie Tipp-Indikatoren in der Kanalliste angezeigt werden, wenn jemand in einem Kanal tippt.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Tipp-Indikator + Avatare';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Tipp-Indikator mit Benutzer-Avataren in der Kanalliste anzeigen';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName => 'Nur Tipp-Indikator';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Nur die Tippanzeige ohne Avatare anzeigen';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Ausgeblendet';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Tipp-Indikatoren in der Kanalliste nicht anzeigen';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Tippen im ausgewählten Kanal anzeigen';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Wenn deaktiviert (Standard), werden Tipp-Indikatoren nicht im aktuell angezeigten Kanal angezeigt.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'allgemein';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Tastaturhinweise';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Lege fest, ob Tastaturkürzel-Hinweise in Tooltips angezeigt werden.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Tastaturhinweise in Tooltips ausblenden';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Wenn aktiviert, werden Kürzel-Badges in Tooltip-Popups ausgeblendet.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Server-Seitenleiste';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Konfiguriere, wie die Server-Seitenleiste Direktnachrichten anzeigt.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Communitys sind aufgrund einer Störung des Fluxkondensators vorübergehend nicht verfügbar.',
      one:
          '$count Community ist aufgrund einer Störung des Fluxkondensators vorübergehend nicht verfügbar.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Community vorübergehend nicht verfügbar';

  @override
  String get guildUnavailableDescription =>
      'Etwas ist schiefgelaufen. Wir arbeiten daran.';

  @override
  String get guildNotFoundTitle =>
      'Das ist nicht die Community, die du suchst.';

  @override
  String get guildNotFoundDescription =>
      'Die gesuchte Community wurde möglicherweise gelöscht oder du hast keinen Zugriff darauf.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName ist derzeit nur für $productName-Mitarbeiter zugänglich';
  }

  @override
  String get guildNavbarTemporarilyUnavailable =>
      'vorübergehend nicht verfügbar';

  @override
  String get lookAndFeelCollapseDMsLabel => 'DMs in Ordner einklappen';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Wenn aktiviert, werden ungelesene DMs in der Server-Seitenleiste in einem Ordner auf der $productName-Schaltfläche eingeklappt. Klicke auf die $productName-Schaltfläche, während du dich auf der DMs-Seite befindest, um den Ordner ein- oder auszuklappen.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Communitys im zuletzt besuchten Kanal öffnen';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Wenn du auf eine Community tippst, gelangst du direkt zum Kanal, den du dort zuletzt angesehen hast. Wische nach rechts, um die Kanalliste zu sehen.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Kanalliste';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Lege das Verhalten der Ungelesen-Anzeige für stummgeschaltete Kanäle in Kanallisten fest.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Markierung für ungelesene Nachrichten bei stummgeschalteten Kanälen anzeigen';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Wenn aktiviert, zeigen stummgeschaltete Kanäle einen verblassten ungelesenen Indikator auf der linken Seite an. Erwähnungen erscheinen unabhängig von dieser Einstellung.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Jetzt aktiv';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Lege fest, wie „Jetzt aktiv“ in der App angezeigt wird.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      '„Jetzt aktiv“ auf dem Startbildschirm anzeigen';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Zeige „Jetzt aktiv“ auf dem Startbildschirm an, um Freunde zu sehen, die gerade in einem Sprachkanal aktiv sind. Du siehst eine Vorschau, den Kanal-Kontext, wer bereits da ist und eine schnelle Möglichkeit, beizutreten.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favoriten';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Lege die Sichtbarkeit von Favoriten in der gesamten App fest.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Favoriten aktivieren';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Wenn aktiviert, kannst du Kanäle zu Favoriten hinzufügen und sie werden im Abschnitt „Favoriten“ angezeigt. Wenn deaktiviert, werden alle favoritenbezogenen UI-Elemente (Schaltflächen, Menüpunkte) ausgeblendet. Deine vorhandenen Favoriten bleiben erhalten.';

  @override
  String get favoritesTitle => 'Favoriten';

  @override
  String get favoritesEmptyTitle => 'Noch keine Favoriten';

  @override
  String get favoritesEmptyDescription =>
      'Markiere Kanäle im Chat-Header, um sie hier zu behalten.';

  @override
  String get favoritesWelcomeTitle => 'Willkommen bei Favoriten';

  @override
  String get favoritesWelcomeDescription =>
      'Dein persönlicher Bereich für schnellen Zugriff auf deine Lieblingskanäle, DMs und Gruppen. Tippe auf den Stern bei einem beliebigen Kanal, um ihn hier hinzuzufügen.';

  @override
  String get favoritesWelcomeTip =>
      'Nichts für dich? Du kannst es jederzeit deaktivieren.';

  @override
  String get favoritesDisableButton => 'Favoriten deaktivieren';

  @override
  String get favoritesAddedToast => 'Zu Favoriten hinzugefügt';

  @override
  String get favoritesRemovedToast => 'Aus Favoriten entfernt';

  @override
  String get favoritesHiddenToast => 'Favoriten ausgeblendet';

  @override
  String get favoritesMute => 'Favoriten stummschalten';

  @override
  String get favoritesUnmute => 'Stummschaltung der Favoriten aufheben';

  @override
  String get favoritesHeaderMenu => 'Favoriten-Menü';

  @override
  String get favoritesCreateCategory => 'Kategorie erstellen';

  @override
  String get favoritesCategoryNameLabel => 'Kategoriename';

  @override
  String get favoritesHideMutedChannels => 'Stummgeschaltete Kanäle ausblenden';

  @override
  String get favoritesShowMutedChannels => 'Stummgeschaltete Kanäle anzeigen';

  @override
  String get favoritesSetNickname => 'Anzeigename festlegen';

  @override
  String get favoritesNicknameLabel => 'Spitzname';

  @override
  String get favoritesSaveNickname => 'Anzeigename speichern';

  @override
  String get favoritesMoveToCategory => 'In Kategorie verschieben';

  @override
  String get favoritesUncategorized => 'Nicht kategorisiert';

  @override
  String get favoritesOtherCategory => 'Sonstiges';

  @override
  String get favoritesRemoveFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get favoritesAddToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get favoritesAddToSavedMedia =>
      'Zu \"Gespeicherte Medien\" hinzufügen';

  @override
  String get favoritesRemoveFromSavedMedia =>
      'Aus den gespeicherten Medien entfernen';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'Zu den URL-basierten GIF-Favoriten hinzufügen';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'Aus der Liste der per URL gespeicherten GIFs entfernen';

  @override
  String get savedMediaAddTitle => 'Zu \"Gespeicherte Medien\" hinzufügen';

  @override
  String get savedMediaFormNameLabel => 'Name';

  @override
  String get savedMediaFormNameHint => 'Meine tollen Medien';

  @override
  String get savedMediaFormAltTextLabel => 'Alternativtext';

  @override
  String get savedMediaFormAltTextHint => 'Medien beschreiben';

  @override
  String get savedMediaFormTagsLabel => 'Tags';

  @override
  String get savedMediaFormTagsHint => 'lustig, Reaktion, Arbeit';

  @override
  String get savedMediaSaveError =>
      'Gespeicherte Medien konnten nicht aktualisiert werden.';

  @override
  String get savedMediaNameRequired => 'Name ist erforderlich.';

  @override
  String get savedMediaEdit => 'Bearbeiten';

  @override
  String get savedMediaEditTitle => 'Gespeicherte Medien bearbeiten';

  @override
  String get savedMediaDeleteTitle => 'Gespeicherte Medien löschen';

  @override
  String savedMediaDeleteConfirm(String name) {
    return '„$name“ aus deinen gespeicherten Medien entfernen?';
  }

  @override
  String get savedMediaDeleteFailed =>
      'Gespeicherte Medien konnten nicht gelöscht werden.';

  @override
  String get savedMediaSearchHint => 'Gespeicherte Medien suchen';

  @override
  String get savedMediaUnavailableTitle =>
      'Gespeicherte Medien nicht verfügbar';

  @override
  String get savedMediaUnavailableBody => 'Versuch es später noch einmal.';

  @override
  String get savedMediaEmptyTitle => 'Keine gespeicherten Medien';

  @override
  String get savedMediaEmptyBody =>
      'Speichere Medien aus Nachrichten, um sie hier zu sehen.';

  @override
  String get savedMediaNoResultsTitle => 'Keine Ergebnisse';

  @override
  String get savedMediaNoResultsBody =>
      'Versuche es mit einem anderen Suchbegriff oder Filter.';

  @override
  String get savedMediaFilterAll => 'Alle';

  @override
  String get savedMediaFilterImages => 'Bilder';

  @override
  String get savedMediaFilterVideos => 'Videos';

  @override
  String get savedMediaFilterAudio => 'Audio';

  @override
  String get savedMediaFilterGifs => 'GIFs';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'Wie sollen wir deine GIF-Favoriten speichern?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'Du kannst markierte GIFs als Favoriten nur mit URL speichern oder sie in deine gespeicherten Medien hochladen. Wähle die Option, die am besten zu deiner Nutzung passt. Du kannst dies jederzeit in Einstellungen > Erweitert > Medien ändern.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'URL-Favoriten (Standard): synchronisiert über deine Geräte, kein Upload, zählt nicht zum gespeicherten Speicherplatz. Die Originalmedien können verschwinden, wenn der Host sie entfernt.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'Gespeicherte Medien: hochgeladen, tagbar, durchsuchbar und persistent, aber sie zählen zu deinem Limit für gespeicherte Medien.';

  @override
  String get gifFavoriteFirstTimeHint => 'Wir fragen nur einmal.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly => 'Nur URL verwenden (empfohlen)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia =>
      'Gespeicherte Medien verwenden';

  @override
  String get favoritesHideConfirmTitle => 'Favoriten ausblenden';

  @override
  String get favoritesHideConfirmDescription =>
      'Dies blendet alle Favoriten-bezogenen UI-Elemente aus, einschließlich Schaltflächen und Menüpunkte. Deine vorhandenen Favoriten bleiben erhalten und können jederzeit unter Einstellungen > Erweitert > Darstellung wieder aktiviert werden.';

  @override
  String get favoritesDirectMessageSubtitle => 'Direktnachricht';

  @override
  String get messagesMediaDisplayGroupTitle => 'Anzeige';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Lege fest, wie Nachrichten, Medien und andere Inhalte angezeigt werden.';

  @override
  String get messagesMediaMediaGroupTitle => 'Medien';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Passe Medien-Größen und Schaltflächen an.';

  @override
  String get messagesMediaInputGroupTitle => 'Eingabe';

  @override
  String get messagesMediaInputGroupDescription =>
      'Passe die Einstellungen für die Nachrichteneingabe an.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Seitenleiste';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Konfiguriere, wie die Community-Seitenleiste angezeigt wird.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Stummgeschaltete Kanäle standardmäßig ausblenden';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Blendet stummgeschaltete Kanäle in der Seitenleiste automatisch aus, wenn du neuen Communitys beitrittst';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Stummgeschaltete Kanäle standardmäßig ausblenden?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'In neuen Communitys, denen du beitrittst, werden stummgeschaltete Kanäle automatisch ausgeblendet. Möchtest du diese Einstellung auch auf alle deine bestehenden Communitys anwenden?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Stummgeschaltete Kanäle nicht mehr standardmäßig ausblenden?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'In neuen Communitys, denen du beitrittst, werden stummgeschaltete Kanäle nicht mehr automatisch ausgeblendet. Möchtest du stummgeschaltete Kanäle auch in all deinen bestehenden Communitys anzeigen?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Auf alle Communitys anwenden';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'In allen Communitys anzeigen';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Nur neue Communitys';

  @override
  String get messagesMediaDisplaySectionTitle => 'Medienanzeige';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Lege fest, wie Bilder, Videos und andere Medien angezeigt werden. Alle Medien werden in der Größe angepasst und konvertiert. Extrem große Dateien, die nicht in eine Vorschau komprimiert werden können, werden unabhängig von diesen Einstellungen nicht eingebettet.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Wenn als Links zum Chat gepostet';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Beim direkten Hochladen zu $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Link-Vorschauen';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Lege fest, wie Website-Links im Chat in der Vorschau angezeigt werden';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Einbettungen und Website-Vorschauen anzeigen';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reaktionen';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Emoji-Reaktionen auf Nachrichten konfigurieren';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Emoji-Reaktionen in Nachrichten anzeigen';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Spoiler-Inhalt';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Steuern, wie Spoiler-Inhalt angezeigt wird';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Spoiler-Inhalt anzeigen';

  @override
  String get messagesMediaSpoilersOnClickName => 'Beim Klicken';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Spoiler-Inhalt beim Antippen anzeigen';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'In Kanälen, die ich moderiere';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Spoiler-Inhalt immer in Kanälen anzeigen, in denen du die Berechtigung „Nachrichten verwalten“ hast';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Immer';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Spoiler-Inhalte immer anzeigen';

  @override
  String get messagesMediaSizeSectionTitle => 'Medien-Größen-Einstellungen';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Passe die maximale Anzeigegröße für eingebettete und angehängte Medien an. Kleinere Größen verbrauchen weniger Speicherplatz, während größere Größen mehr Details anzeigen.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Medien aus Links (Embeds)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Hochgeladene Anhänge';

  @override
  String get messagesMediaSizeCompactName => 'Kompakt (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Kleinere Mediengröße';

  @override
  String get messagesMediaSizeComfortableName => 'Bequem (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Größere Mediengröße mit mehr Details';

  @override
  String get messagesMediaGifsSectionTitle => 'GIF-Verhalten';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Steuern, wie GIFs in den Chat eingefügt werden';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'GIFs nach Auswahl automatisch senden';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Kamera-Uploads';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Wähle aus, ob Fotos und Videos, die mit der In-App-Kamera aufgenommen werden, auf deinem Gerät gespeichert werden sollen';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Auf Gerät speichern';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Ausdruck-Autovervollständigung (Doppelpunkt-Autovervollständigung)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Steuern Sie, was in der Ausdruck-Autovervollständigung angezeigt wird, wenn Sie einen Doppelpunkt eingeben. Passen Sie an, welche Vorschläge angezeigt werden, um Ihren Vorlieben zu entsprechen.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Standard-Emojis in der Ausdrucksvervollständigung anzeigen';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Eigene Emojis in der Ausdrucksvervollständigung anzeigen';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Sticker in der Ausdrucks-Autovervollständigung anzeigen';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'Gespeicherte Medien in der Ausdrucksvervollständigung anzeigen';

  @override
  String get accessibilitySaturationTitle => 'Sättigung';

  @override
  String get accessibilityVisualGroupTitle => 'Visuell';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Links immer unterstreichen';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Alternativtext bei Bildern anzeigen';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Alternativtext unter Bildern anzeigen, wenn verfügbar.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Durchgestrichenen Text abdunkeln';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'DM-Nachrichtenvorschauen';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Modus für DM-Nachrichtenvorschauen';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Alle Nachrichten';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Nachrichtenvorschauen für alle DMs anzeigen';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Nur ungelesene DMs';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Nachrichtenvorschauen nur für DMs mit ungelesenen Nachrichten anzeigen';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Keine';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Keine Nachrichtenvorschauen in der DM-Liste anzeigen';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Bildschirmleser';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Steuere, wie $productName mit Screenreadern funktioniert.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Neue Nachrichten ankündigen';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Bildschirmleser neue Nachrichten ankündigen lassen, sobald sie im geöffneten Kanal eingehen. Benachrichtigungstöne sind davon nicht betroffen.';

  @override
  String get accessibilityTtsGroupTitle => 'Text-to-Speech';

  @override
  String get accessibilityTtsGroupDescription =>
      'Wähle eine Geschwindigkeit für den vorgelesenen Text aus.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Wiedergabegeschwindigkeit für Sprache';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Beispiel abspielen';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Beispiel stummschalten';

  @override
  String get accessibilityPreviewButtonLabel => 'Vorschau-Button';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'So werden Links angezeigt: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Vorschau-Benutzer';

  @override
  String get accessibilityKeyboardGroupTitle => 'Tastatur';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Fokusring im Texteingabefeld anzeigen';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Escape-Taste beendet den Tastaturmodus';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Tastenkombinationen im Kontextmenü anzeigen';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Vor Anrufen bestätigen';

  @override
  String get accessibilityAnimationGroupTitle => 'Animation';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Reduzierte Bewegung ist aktiviert, daher sind Inhaltsanimationen standardmäßig pausiert. Du kannst sie aber jederzeit wieder aktivieren, um sie abzuspielen.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Animierte Emojis abspielen';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'GIFs automatisch abspielen';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'GIFs automatisch abspielen, wenn $productName fokussiert ist';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Wird trotz reduzierter Bewegung wiedergegeben.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Angehalten durch reduzierte Bewegung. Einschalten, um animierte Emojis weiterhin abzuspielen.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Angehalten durch reduzierte Bewegung. Einschalten, damit GIFs weiter abgespielt werden.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Sticker-Animationen';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Sticker-Animationseinstellungen';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Immer animieren';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Sticker werden immer animiert';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animation bei Interaktion';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Sticker werden animiert, wenn du sie antippst';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Sticker werden animiert, wenn du mit der Maus darüberfährst oder mit ihnen interagierst';

  @override
  String get accessibilityStickerNeverAnimateName => 'Nie animieren';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Sticker werden nie animiert';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Immer animiert, obwohl Bewegung reduziert ist.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Bei reduzierter Bewegung werden Sticker nur bei Interaktion animiert. Wähle „Immer animieren“, um dies zu überschreiben.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'Standardmäßig werden Animationen auf Mobilgeräten bei Interaktion abgespielt, um Akkulaufzeit zu sparen.';

  @override
  String get accessibilityMotionGroupTitle => 'Bewegung';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Reduzierte Bewegung mit Systemeinstellungen synchronisieren';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Verwende die Einstellung für reduzierte Bewegung dieses Geräts oder passe sie unten an.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Bewegung reduzieren';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Deaktiviert Animationen und Übergänge. Derzeit über deine Systemeinstellungen gesteuert.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Animationen und Übergänge in der App deaktivieren.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Animierte Emojis, GIFs und Sticker bleiben im Tab „Animation“ unter deiner Kontrolle.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Anruf starten?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Möchtest du diesen Anruf wirklich starten?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Anruf starten';

  @override
  String get accessibilityTtsSampleDescription =>
      'Höre den Beispielsatz in der von dir gewählten Geschwindigkeit.';

  @override
  String get accessibilityTtsSampleText =>
      'Doc, ich komme aus der Zukunft. Ich bin in einer Zeitmaschine hierhergekommen, die du erfunden hast. Jetzt brauche ich deine Hilfe, um zurück ins Jahr 1985 zu gelangen.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Sprachsynthese ist auf diesem Gerät nicht verfügbar.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Sprachwiedergabe fehlgeschlagen. Versuche es noch einmal oder prüfe, ob die Audioausgabe funktioniert.';

  @override
  String get ttsSubstitutionUnknownUser => 'unbekannter Nutzer';

  @override
  String get ttsSubstitutionUnknownRole => 'unbekannte Rolle';

  @override
  String get ttsSubstitutionUnknownChannel => 'unbekannter Kanal';

  @override
  String get ttsSubstitutionCodeBlock => 'Codeblock';

  @override
  String get ttsSubstitutionSpoiler => 'Spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'Emoji \"$emojiName\"';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'Slash $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName sagte: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'Antwort auf $replyAuthorName: $authorName sagte: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName von $description';
  }

  @override
  String get ttsSentSticker => 'hat einen Sticker gesendet';

  @override
  String get ttsSentAttachment => 'hat einen Anhang gesendet';

  @override
  String ttsSentAttachments(int count) {
    return '$count Anhänge gesendet';
  }

  @override
  String get ttsSentEmbed => 'hat eine Einbettung gesendet';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author hat $summary gesendet';
  }

  @override
  String get dmListSentAnAttachment => 'Hat einen Anhang gesendet';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username hat eine Nachricht in diesem Kanal angepinnt.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username hat $userName zur Gruppe hinzugefügt.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username hat jemanden zur Gruppe hinzugefügt.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username hat die Gruppe verlassen.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username hat $userName aus der Gruppe entfernt.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username hat jemanden aus der Gruppe entfernt.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username hat den Kanalnamen in „$newName“ geändert.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username hat den Kanalnamen geändert.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username hat das Kanalbild geändert.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username hat einen Anruf gestartet.';
  }

  @override
  String get systemCallJoinTheCall => 'Anruf beitreten';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username hat einen Anruf gestartet, der $duration dauerte.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Du hast einen Anruf von $username verpasst, der $duration dauerte.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Du hast einen Anruf von $username verpasst.';
  }

  @override
  String get systemCallDurationFewSeconds => 'ein paar Sekunden';

  @override
  String get systemCallDurationMinute => 'eine Minute';

  @override
  String get systemCallDurationOneYear => '1 Jahr';

  @override
  String get systemCallDurationOneMonth => '1 Monat';

  @override
  String get systemCallDurationOneWeek => '1 Woche';

  @override
  String get systemCallDurationOneDay => '1 Tag';

  @override
  String get systemCallDurationOneHour => '1 Stunde';

  @override
  String systemCallDurationYears(int count) {
    return '$count Jahre';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count Monate';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count Wochen';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count Tage';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count Stunden';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count Minuten';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Aktualisiere $productName, um diese Nachricht anzuzeigen.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Sprachverbindung bestätigen';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Du bist bereits von $count anderen Geräten mit diesem Sprachkanal verbunden. Was möchtest du tun?',
      one:
          'Du bist bereits von $count anderen Gerät mit diesem Sprachkanal verbunden. Was möchtest du tun?',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Auf dieses Gerät wechseln';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Einfach beitreten (andere Verbindungen beibehalten)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Nichts tun, ich möchte nicht beitreten';

  @override
  String get voiceJoinFailedTitle => 'Konnte Stimme nicht beitreten';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Deine anderen Geräte konnten nicht getrennt werden. Versuche es gleich noch einmal.';

  @override
  String get voiceChannelJoin => 'Sprachkanal beitreten';

  @override
  String get voiceCallJoin => 'Anruf beitreten';

  @override
  String get voiceChannelJoinConnect => 'Mit Sprachchat verbinden';

  @override
  String get voiceChannelNoConnectPermission =>
      'Du hast keine Berechtigung, diesem Sprachkanal beizutreten';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Mikrofon-, Kamera- und Bildschirmfreigabeinhalte sind Ende-zu-Ende-verschlüsselt.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Mikrofon-, Kamera- und Bildschirmfreigabeinhalte sind Ende-zu-Ende-verschlüsselt.';

  @override
  String get voiceChannelE2eeBroken =>
      'Die Ende-zu-Ende-Verschlüsselung ist nicht verfügbar, da ein nicht unterstützter Teilnehmer in diesem Sprachkanal ist.';

  @override
  String get voiceCallE2eeBroken =>
      'Die Ende-zu-Ende-Verschlüsselung ist nicht verfügbar, da ein nicht unterstützter Teilnehmer in diesem Anruf ist.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Dieser Client muss aktualisiert werden, bevor er diesem verschlüsselten Anruf beitritt.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Dein Mikrofon konnte nicht gestartet werden. Du bist noch im Anruf.';

  @override
  String get voiceChannelStatusConnecting => 'Verbindung wird hergestellt …';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Mobilgerät';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Desktop-Gerät';

  @override
  String get voiceParticipantTooltipCommunityMuted =>
      'Von der Community stummgeschaltet';

  @override
  String get voiceParticipantTooltipMuted => 'Stummgeschaltet';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Von der Community taubgeschaltet';

  @override
  String get voiceParticipantTooltipDeafened => 'Ton ausgeschaltet';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Verbindung: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Teilnehmer',
      one: '$count Teilnehmer',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Verlassen';

  @override
  String get voiceControlMute => 'Stummschalten';

  @override
  String get voiceControlUnmute => 'Stummschaltung aufheben';

  @override
  String get voiceControlDeafen => 'Ton ausschalten';

  @override
  String get voiceControlUndeafen => 'Ton einschalten';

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
  String get voiceControlFlipCamera => 'Kamera wechseln';

  @override
  String get voiceControlScreenShare => 'Bildschirm teilen';

  @override
  String get voiceScreenShareNotificationText => 'Bildschirm wird geteilt.';

  @override
  String get voiceControlDisconnect => 'Trennen';

  @override
  String get voiceInChat => 'Im Sprachchat';

  @override
  String get voiceConnectionFailed => 'Verbindung fehlgeschlagen';

  @override
  String get voiceConnectionRetry => 'Erneut versuchen';

  @override
  String get voiceConnectionDismiss => 'Schließen';

  @override
  String get voiceCallControlsSheetLabel => 'Anrufsteuerung';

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
  String get voiceConnectionDisconnected => 'Getrennt';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Latenz wird gemessen …';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Zu $channelSourceLabel springen';
  }

  @override
  String get shellResizeSidebar => 'Größe der Seitenleiste ändern';

  @override
  String get voiceConnectionTitle => 'Sprachverbindung';

  @override
  String get voiceConnectionAdvancedStats => 'Erweitert';

  @override
  String get voiceShowCallAvatars => 'Anruf-Avatare anzeigen';

  @override
  String get voiceShowConnectionId => 'Verbindungs-ID anzeigen';

  @override
  String get voiceAudioProcessing => 'Audioverarbeitung';

  @override
  String get voiceConnectionSessionSection => 'Sitzung';

  @override
  String get voiceConnectionDurationLabel => 'Dauer';

  @override
  String get voiceConnectionParticipantsLabel => 'Teilnehmer';

  @override
  String get voiceConnectionNetworkSection => 'Netzwerk';

  @override
  String get voiceConnectionPingLabel => 'Anpingen';

  @override
  String get voiceConnectionJitterLabel => 'Jitter';

  @override
  String get voiceConnectionSendLabel => 'Senden';

  @override
  String get voiceConnectionReceiveLabel => 'Empfangen';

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
    return '$bandwidth kbit/s';
  }

  @override
  String get userAreaMuteMicrophone => 'Mikrofon stummschalten';

  @override
  String get userAreaUnmuteMicrophone =>
      'Stummschaltung des Mikrofons aufheben';

  @override
  String get userAreaUserSettings => 'Benutzereinstellungen';

  @override
  String get voiceParticipantMenuViewProfile => 'Profil ansehen';

  @override
  String get voiceParticipantMenuReport => 'Melden';

  @override
  String get voiceParticipantMenuFocus => 'Diese Person fokussieren';

  @override
  String get voiceParticipantMenuUnfocus => 'Fokus aufheben';

  @override
  String get voiceParticipantMenuCommunityMute => 'Community-Stummschaltung';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Ton in der Community ausschalten';

  @override
  String get voiceParticipantMenuUserVolume => 'Nutzerlautstärke';

  @override
  String get voiceParticipantMenuStreamVolume => 'Stream-Lautstärke';

  @override
  String get voiceParticipantMenuStopStreaming => 'Streaming beenden';

  @override
  String get voiceControlChat => 'Chat';

  @override
  String get voiceCallViewModeLabel => 'Anzeigen';

  @override
  String get voiceCallViewModeGrid => 'Raster';

  @override
  String get voiceCallViewModeFocus => 'Fokus';

  @override
  String get voicePanelSettingsSectionTitle => 'Sprachchat-Einstellungen';

  @override
  String get voicePanelUseEarpieceLabel => 'Mit Ohrhörer verwenden';

  @override
  String get voiceOutputRouteSpeaker => 'Lautsprecher';

  @override
  String get voiceOutputRouteEarpiece => 'Hörer';

  @override
  String get voiceOutputRouteHeadset => 'Kopfhörer';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Audioausgabe ändern';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Nur Videos anzeigen';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Nur Teilnehmer anzeigen, die ihre Kamera eingeschaltet haben.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Eigene Kamera anzeigen';

  @override
  String get voicePrioritizeSpeakersLabel => 'Sprecher priorisieren';

  @override
  String get voiceTextChatShow => 'Chat anzeigen';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ungelesenen Nachrichten',
      one: '$count ungelesener Nachricht',
    );
    return 'Chat anzeigen mit $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Kamera-Berechtigung ist für Video erforderlich.';

  @override
  String get voiceMicPermissionRequired =>
      'Erlaube den Mikrofonzugriff, um in diesem Anruf die Stummschaltung aufzuheben.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Bildschirmfreigabe konnte nicht gestartet werden. Bitte versuche es erneut.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Berechtigung zur Bildschirmfreigabe wurde verweigert.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Bildschirmfreigabe ist auf diesem Gerät nicht verfügbar.';

  @override
  String get voiceWatchStream => 'Stream ansehen';

  @override
  String get voiceStopWatching => 'Ansehen beenden';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Aktuellen Stream nicht mehr ansehen';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Vollbild';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Vollbild beenden';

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
  String get voiceOwnScreenShareTitle => 'Du sendest';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Dein Stream ist für Teilnehmer live.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Video von jemandem, den du blockiert hast';

  @override
  String get voiceLiveBadge => 'Live';

  @override
  String get dmVoiceViewCall => 'Anruf ansehen';

  @override
  String get dmVoiceCallFullScreen => 'Vollbild';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Anruf im Vollbildmodus öffnen';

  @override
  String get dmVoiceStripStatusConnecting => 'Verbindung wird hergestellt …';

  @override
  String get dmVoiceStripStatusInCall => 'Im Anruf';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Sprachanruf';

  @override
  String get dmVoiceCallBarConnecting => 'Verbindung wird hergestellt …';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Direkter Anruf';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Gruppenanruf';

  @override
  String get dmVoiceCallBarIssueFallback => 'Sprachproblem';

  @override
  String get dmVoiceFullscreenTitle => 'Sprachanruf';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Sprachkanal beigetreten';

  @override
  String get notificationsPageTitle => 'Benachrichtigungen';

  @override
  String get notificationsFilterUnreads => 'Ungelesene';

  @override
  String get notificationsFilterMentions => 'Erwähnungen';

  @override
  String get notificationsBookmarksTooltip => 'Lesezeichen';

  @override
  String get notificationsMentionFilterTooltip => 'Erwähnungen filtern';

  @override
  String get notificationsMentionFiltersTitle => 'Erwähnungsfilter';

  @override
  String get notificationsMentionIncludeEveryone =>
      '@everyone und @here-Erwähnungen einschließen';

  @override
  String get notificationsMentionIncludeRoles =>
      'Rollen-Erwähnungen einschließen';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Alle Community-Erwähnungen einbeziehen';

  @override
  String get notificationsNoUnreadTitle => 'Keine ungelesenen Nachrichten';

  @override
  String get notificationsNoUnreadBody => 'Du bist auf dem neuesten Stand.';

  @override
  String get notificationsNoMentionsTitle => 'Keine neuen Erwähnungen';

  @override
  String get notificationsNoMentionsBody =>
      'Alle @-Erwähnungen von dir erscheinen hier für 7 Tage.';

  @override
  String get notificationsMentionsEndTitle => 'Du hast das Ende erreicht';

  @override
  String get notificationsMentionsEndBody =>
      'Du hast alle deine letzten Erwähnungen gesehen. Keine Sorge, hier werden bald mehr erscheinen.';

  @override
  String get notificationsJump => 'Springen';

  @override
  String get notificationsRemoveMentionTooltip => 'Erwähnung entfernen';

  @override
  String get notificationsViewAllUnread => 'Alle ungelesenen anzeigen';

  @override
  String get notificationsMarkAsRead => 'Als gelesen markieren';

  @override
  String get notificationsExpand => 'Erweitern';

  @override
  String get notificationsCollapse => 'Einklappen';

  @override
  String get notificationsMessageUnavailable =>
      'Diese Nachricht konnte nicht geladen werden.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author hat dich in $place erwähnt:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author hat dir in $place geantwortet:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author hat dich erwähnt:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author hat dir geantwortet:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Antworten';

  @override
  String get notificationsRecentActivity => 'Letzte Aktivität';

  @override
  String get notificationsRemoveNotification => 'Benachrichtigung entfernen';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining Zeichen übrig';
  }

  @override
  String get characterCounterTooLong => 'Nachricht ist zu lang';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Nachrichten können bis zu $maxLengthString Zeichen lang sein. Kürze diese Nachricht, um sie zu senden.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining Zeichen übrig. Hol dir $productName, um bis zu $premiumMaxLength Zeichen zu schreiben.';
  }

  @override
  String get chatMessageFailedToSend =>
      'Nachricht konnte nicht gesendet werden';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Nachricht konnte nicht gesendet werden. Tippe für Optionen.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Deine Nachricht konnte nicht zugestellt werden. Das liegt meist daran, dass du keine Community mit dem Empfänger teilst oder der Empfänger nur Direktnachrichten von Freunden akzeptiert. Möglicherweise musst du auch deine eigenen Datenschutzeinstellungen für Direktnachrichten in $settingsPath anpassen.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Deine Nachricht konnte nicht zugestellt werden. Du musst deinen Account beanspruchen, um Direktnachrichten senden zu können.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Deine Nachricht konnte nicht zugestellt werden. Du musst deinen Account beanspruchen, um Nachrichten senden zu können.';

  @override
  String get chatSendFailureContentBlocked =>
      'Deine Nachricht konnte nicht zugestellt werden, da sie von unseren Sicherheitssystemen als bedenklich eingestuft wurde. Falls du denkst, dass dies ein Fehler ist, kontaktiere bitte den Support.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Deine Nachricht konnte nicht zugestellt werden, da sie von unseren Sicherheitssystemen als bedenklich eingestuft wurde. Falls du denkst, dass dies ein Fehler ist, kontaktiere bitte die Administratoren dieser Instanz.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Deine Nachricht konnte nicht zugestellt werden, da sie jugendgefährdende Emoji oder Sticker enthält, die in diesem Kontext nicht erlaubt sind.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Nur du kannst diese Nachricht sehen.';

  @override
  String get chatClientSystemDismiss => 'Schließen';

  @override
  String get privacyDashboardCommunicationSection => 'Kommunikation';

  @override
  String get privacyDashboardProfilePrivacySection => 'Profil-Datenschutz';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Freunde und Direktnachrichten';

  @override
  String get privacyDashboardActivitySharingSection => 'Aktivitätsfreigabe';

  @override
  String get privacyDashboardSensitiveContentSection => 'Sensible Inhalte';

  @override
  String get privacyDashboardDataExportSection => 'Datenexport';

  @override
  String get privacyDashboardDataDeletionSection => 'Datenlöschung';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Wer dein vollständiges Profil sehen kann';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Freunde und alle Communitys';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Dein vollständiges Profil ist für Freunde und für alle in deinen Communitys sichtbar';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Nur Freunde und kleine Communitys';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Dein vollständiges Profil ist für Freunde und Mitglieder deiner Communitys mit 200 oder weniger Mitgliedern sichtbar';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Nur Freunde';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Dein vollständiges Profil ist nur für deine Freunde sichtbar';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Freundschaftsanfragen';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Jeder';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Freunde von Freunden';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Community-Mitglieder';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Direktnachrichten';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Direktnachrichten von Community-Mitgliedern zulassen';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Direktnachrichten von Community-Bots zulassen';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Eingehende Anrufe';

  @override
  String get privacyDashboardAllowedCallers => 'Erlaubte Anrufer';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Alle eingehenden Anrufe blockieren';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Nur Freunde dürfen dich anrufen (empfohlen)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Freunde plus zusätzliche Gruppen, die du auswählst';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Erlaube jedem, dich anzurufen, auch Fremden';

  @override
  String get privacyDashboardAdditionalGroups => 'Zusätzliche Gruppen';

  @override
  String get privacyDashboardRingBehavior => 'Klingelverhalten';

  @override
  String get privacyDashboardSilentCalls => 'Lautlose Anrufe von allen';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Wer dich zu Gruppenchats hinzufügen kann';

  @override
  String get privacyDashboardAllowedInvites => 'Erlaubte Einladungen';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Lass dich nicht ohne deine Zustimmung zu Gruppenchats hinzufügen';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Nur Freunde dürfen dich ohne Anfrage hinzufügen (empfohlen)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Freunde und zusätzliche Gruppen können dich hinzufügen';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Jeder kann dich zu Gruppenchats hinzufügen, ohne zu fragen';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Sprachaktivität unter „Jetzt aktiv“';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Sprachaktivität mit Freunden teilen';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Sprachaktivität mit allen Freunden teilen?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Sprachaktivität nicht mehr mit allen Freunden teilen?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Du bist dabei, deine Sprachaktivität mit all deinen Freunden – auch zukünftigen – zu teilen. Dadurch erhalten alle eine Benachrichtigung und die Einstellung kann erst in 24 Stunden wieder geändert werden.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Du bist dabei, deine Sprachaktivität nicht mehr mit deinen aktuellen und zukünftigen Freunden zu teilen. Dadurch wird eine Benachrichtigung an alle gesendet und die Einstellung kann erst in 24 Stunden wieder geändert werden.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Ja, mit allen Freunden teilen';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Ja, Teilen beenden';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Wieder verfügbar in $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Sprachaktivitätsfreigabe aktualisiert';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Freigabe der Sprachaktivität konnte derzeit nicht aktualisiert werden';

  @override
  String get privacyDashboardDataExportDesc =>
      'Erstelle ein herunterladbares Archiv deiner Accountdaten, einschließlich Nachrichten und Anhang-URLs. Die meisten Leute möchten alles, aber du kannst den Umfang unten einschränken.';

  @override
  String get privacyDashboardExportMyData => 'Meine Daten exportieren';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Entfernt dauerhaft Nachrichten, die du in DMs, Gruppen-DMs und Communitys gesendet hast. Der Vorgang läuft im Hintergrund und du erhältst eine DM, wenn er abgeschlossen ist.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Meine Nachrichten löschen';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Direktnachrichten von Community-Mitgliedern zulassen?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Direktnachrichten von Community-Mitgliedern blockieren?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Sollen Bots dir Direktnachrichten senden dürfen?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Bots am Senden von Direktnachrichten hindern?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Möchtest du auch Direktnachrichten von Mitgliedern deiner bestehenden Communitys zulassen?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Möchtest du auch Direktnachrichten von Mitgliedern deiner bestehenden Communitys blockieren?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Möchtest du auch Bots aus deinen bestehenden Communitys erlauben, dir Direktnachrichten zu senden?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Möchtest du auch Bots aus deinen bestehenden Communitys blockieren?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Du kannst diese Einstellung auch pro Community ändern, indem du lange auf den Community-Namen drückst und \"Privatsphäre-Einstellungen\" auswählst.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Für alle Communitys zulassen';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Für alle Communitys blockieren';

  @override
  String get privacyDashboardDmConfirmSkip => 'Diesen Schritt überspringen';

  @override
  String get privacyDashboardDataRequestGoBack => 'Zurück';

  @override
  String get privacyDashboardDataRequestExportTitle =>
      'Meine Daten exportieren';

  @override
  String get privacyDashboardDataRequestDeleteTitle =>
      'Meine Nachrichten löschen';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Wir verarbeiten deine Anfrage so schnell wie möglich. Du erhältst eine E-Mail, sobald dein Export fertig ist.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Wir bearbeiten dies so schnell wie möglich. Du erhältst eine DM von uns, wenn es erledigt ist.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Was enthalten sein soll';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Alles';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Exportiert jede Nachricht, die du jemals gesendet hast, sowie alle deine Accounteinstellungen, Mitgliedschaften und Metadaten.';

  @override
  String get privacyDashboardDataRequestExportCustom =>
      'Benutzerdefinierte Auswahl';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Wähle aus, welche Arten von Konversationen, Communitys und Zeiträume im Archiv enthalten sein sollen.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Auswählen, was einbezogen werden soll';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Wähle aus, welche Arten von Unterhaltungen bereinigt werden sollen.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Nur Orte, auf die ich nicht mehr zugreifen kann';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Nur Nachrichten aus Communitys und Gruppen-DMs löschen, die du verlassen hast oder aus denen du entfernt wurdest.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Welche Unterhaltungen';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Wähle die Art von Unterhaltungen aus, die du einbeziehen möchtest.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Offene DMs';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'Geschlossene DMs';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Gruppen-DMs';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Communitys';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Welche Communitys';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Community-Filter';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Alle außer ausgewählten einschließen';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Nur die ausgewählten';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Du bist derzeit in keiner Community.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Zeitraum';

  @override
  String get privacyDashboardDataRequestDateMode => 'Zeitraum';

  @override
  String get privacyDashboardDataRequestAllTime => 'Gesamter Zeitraum';

  @override
  String get privacyDashboardDataRequestCustomRange =>
      'Benutzerdefinierter Bereich';

  @override
  String get privacyDashboardDataRequestStartDate => 'Startdatum';

  @override
  String get privacyDashboardDataRequestEndDate => 'Enddatum';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Lass ein Feld leer, um den Zeitraum an dieser Seite nicht zu begrenzen.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Wähle mindestens eine Konversationsart aus, die einbezogen werden soll.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Das Startdatum muss vor dem Enddatum liegen.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Überprüfen und bestätigen';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Wir erstellen ein herunterladbares Archiv aller Nachrichten, die du jemals gesendet hast, und schicken dir eine E-Mail, sobald es fertig ist. Der Download-Link in dieser E-Mail läuft nach 7 Tagen ab.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Wir erstellen ein herunterladbares Archiv, das den unten stehenden Filtern entspricht, und schicken dir eine E-Mail, sobald es fertig ist. Der Download-Link in dieser E-Mail läuft nach 7 Tagen ab.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Die Nachrichten, die den unten stehenden Filtern entsprechen, werden dauerhaft gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Sobald dies beginnt, gibt es keine Wiederherstellung mehr. Wir senden dir eine Direktnachricht, wenn es abgeschlossen ist.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Export anfordern';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Nachrichten löschen';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Umfang';

  @override
  String get privacyDashboardDataRequestSummaryConversations =>
      'Unterhaltungen';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Communitys';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Zeitraum';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Keine';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Ab $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Bis $end';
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
      other: '$count Communitys',
      one: '$count Community',
    );
    return 'Alle außer $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Communitys',
      one: '$count Community',
    );
    return 'Nur $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Offene Direktnachrichten';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Geschlossene Direktnachrichten';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Direktnachrichten (offen und geschlossen)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Gruppen-DMs';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Communitys';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden',
      one: '$hours Stunde',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '$minutes Minute',
    );
    return '$_temp0 und $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden',
      one: '$hours Stunde',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '$minutes Minute',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds Sekunden',
      one: '$seconds Sekunde',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Datenschutzeinstellungen konnten nicht geladen werden';

  @override
  String get privacyDashboardRetry => 'Erneut versuchen';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Einstellungen für sensible Inhalte konnten nicht gespeichert werden.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Anfrage konnte nicht abgeschlossen werden.';

  @override
  String get chatMessageDeleteFailed =>
      'Nachricht konnte nicht gelöscht werden';

  @override
  String get chatMessageAddReaction => 'Reaktion hinzufügen';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Tippe doppelt auf eine Nachricht für';

  @override
  String get doubleTapEditHint =>
      'Tippe doppelt auf deine eigene Nachricht, um sie zu bearbeiten';

  @override
  String get doubleTapReactionEdit => 'Bearbeiten';

  @override
  String get doubleTapReactionEditTitle => 'Standard bearbeiten';

  @override
  String get doubleTapReactionEditSubtitle => 'Doppeltipp-Emoji auswählen';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gesten';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Doppeltippen und Wischen bei Nachrichten konfigurieren.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Reaktions-Emoji';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Wird verwendet, wenn Doppeltippen eine Reaktion hinzufügt.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Aktion bei Doppeltippen';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Reaktion hinzufügen';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Fügt dein Standard-Emoji für Doppeltippen als Reaktion hinzu.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName =>
      'Nachricht bearbeiten';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Öffnet den Editor bei Nachrichten, die du gesendet hast. Andere Nachrichten bleiben unverändert.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Nichts';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Doppeltippen ist deaktiviert.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Von rechts nach links wischen';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Zum Antworten wischen';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Wische über eine Nachricht, um zu antworten, und halte gedrückt, um deine eigenen Nachrichten zu bearbeiten.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Kanaldetails anzeigen';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Wische über eine Nachricht oder tippe auf die Kanalkopfzeile, um die Kanaldetails in einem Seitenbereich zu öffnen.';

  @override
  String get chatMessageEdit => 'Nachricht bearbeiten';

  @override
  String get chatMessageReply => 'Antworten';

  @override
  String get notificationReplyPlaceholder => 'Nachricht';

  @override
  String get notificationReplyFailed => 'Antwort konnte nicht gesendet werden';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Nachrichten';

  @override
  String get notificationChannelDirectMessages => 'Direktnachrichten';

  @override
  String get notificationChannelForumPosts => 'Neue Forumsbeiträge';

  @override
  String get notificationChannelMessagesSilent => 'Nachrichten ohne Ton';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Direktnachrichten ohne Ton';

  @override
  String get notificationChannelDescription => 'Nachrichten und Hinweise';

  @override
  String get notificationNewMessageFallback => 'Neue Nachricht';

  @override
  String get notificationLocalUserName => 'Ich';

  @override
  String get notificationGroupDmTitle => 'Gruppen-DM';

  @override
  String get notificationUnknownSender => 'Unbekannt';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Attachment: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker: $name';
  }

  @override
  String get chatMessageForward => 'Weiterleiten';

  @override
  String get forwardMessageTitle => 'Nachricht weiterleiten';

  @override
  String get forwardSearchHint => 'Kanäle oder Direktnachrichten suchen';

  @override
  String get forwardDirectMessagesSection => 'Direktnachrichten';

  @override
  String get forwardCommentHint => 'Kommentar hinzufügen (optional)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Senden ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Keine Kanäle gefunden';

  @override
  String get forwardSuccessToast => 'Nachricht weitergeleitet';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Kommentare sind nicht verfügbar, da in einem ausgewählten Kanal der Zeitlimit-Modus aktiviert ist.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Warten, bis die Wartezeit des Slow-Modus in einem oder mehreren ausgewählten Kanälen abgelaufen ist.';

  @override
  String get slowmodeRateLimitedTitle => 'Slow-Modus aktiv';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Der Langsam-Modus ist aktiv – warte $duration, bevor du eine weitere Nachricht sendest.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Direkter Upload ist während des Zeitlimits deaktiviert.';

  @override
  String get shareMediaTitle => 'Teilen mit';

  @override
  String get shareMediaMessageHint => 'Eine optionale Nachricht hinzufügen…';

  @override
  String get shareMediaSendButton => 'Senden';

  @override
  String get shareMediaSuccessToast => 'Medien geteilt';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'An $count Ziele gesendet';
  }

  @override
  String get shareMediaFailedToast => 'Medienfreigabe fehlgeschlagen';

  @override
  String get forwardDestinationNoSendPermission =>
      'Du kannst hier keine Nachrichten senden';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Du kannst hier keine Links einbetten';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Du kannst hier keine Dateien anhängen';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Das Senden von Nachrichten ist in dieser Community deaktiviert';

  @override
  String get forwardDestinationTimedOut =>
      'Du bist in dieser Community im Zeitlimit';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Zeitlimit-Modus – warte $remaining';
  }

  @override
  String get chatMessageCopyText => 'Nachricht kopieren';

  @override
  String get chatMessageCopyEmbedText => 'Embed-Text kopieren';

  @override
  String get chatMessageTranslate => 'Übersetzen';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Übersetzt aus $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Original anzeigen';

  @override
  String get chatMessageSeeTranslation => 'Übersetzung anzeigen';

  @override
  String get chatMessageTranslating => 'Übersetze…';

  @override
  String get chatMessageTranslateFailed =>
      'Diese Nachricht konnte nicht übersetzt werden.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Übersetzung ist auf diesem Gerät nicht verfügbar.';

  @override
  String get chatMessageSpeak => 'Nachricht vorlesen';

  @override
  String get chatMessageStopSpeaking => 'Vorlesen beenden';

  @override
  String get chatMessagePin => 'Nachricht anpinnen';

  @override
  String get chatMessageUnpin => 'Anheftung der Nachricht aufheben';

  @override
  String get chatMessageUnpinIt => 'Anheftung aufheben';

  @override
  String get chatMessageBookmark => 'Nachricht als Lesezeichen speichern';

  @override
  String get chatMessageRemoveBookmark => 'Lesezeichen entfernen';

  @override
  String get chatMessageMarkAsUnread => 'Als ungelesen markieren';

  @override
  String get chatMessageCopyMessageLink => 'Nachrichtenlink kopieren';

  @override
  String get chatMessageOpenLink => 'Link öffnen';

  @override
  String get chatMessageCopyLink => 'Link kopieren';

  @override
  String get chatMessageCopyMessageId => 'Nachrichten-ID kopieren';

  @override
  String get chatMessageViewReactions => 'Reaktionen ansehen';

  @override
  String get chatMessageRemoveAllReactions => 'Alle Reaktionen entfernen';

  @override
  String get chatMessageDebug => 'Nachricht debuggen';

  @override
  String get messageAlertNote => 'Notiz';

  @override
  String get messageAlertTip => 'Tipp';

  @override
  String get messageAlertImportant => 'Wichtig';

  @override
  String get messageAlertWarning => 'Warnung';

  @override
  String get messageAlertCaution => 'Vorsicht';

  @override
  String get chatMessageDebugSheetTitle => 'Nachricht debuggen';

  @override
  String get chatMessageDebugCopyJson => 'JSON kopieren';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'Nachrichten-JSON in die Zwischenablage kopiert';

  @override
  String get chatReactionsSheetTitle => 'Reaktionen';

  @override
  String get chatReactionsSheetEmpty => 'Noch niemand hat damit reagiert.';

  @override
  String get chatReactionAddFailed =>
      'Reaktion konnte nicht hinzugefügt werden';

  @override
  String get chatReactionRemoveFailed =>
      'Reaktion konnte nicht entfernt werden';

  @override
  String get chatMessageReport => 'Nachricht melden';

  @override
  String get reportFlowTitleMessage => 'Nachricht melden';

  @override
  String get reportFlowTitleUserProfile => 'Profil melden';

  @override
  String get reportFlowTitleCommunity => 'Community melden';

  @override
  String get reportFlowSummaryTitle => 'Überprüfe deine Meldung';

  @override
  String get reportFlowSummarySubtitle =>
      'Stell sicher, dass das so richtig ist, bevor du es abschickst.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Melde nur, was du ehrlich für einen Regelverstoß hältst. Missbrauch von Meldungen verstößt gegen unsere $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'Community-Richtlinien';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Melde nur, was du ehrlich für einen Regelverstoß hältst, und sende bitte dieselbe Meldung nicht zweimal.';

  @override
  String get reportFlowSelectedMessage => 'Nachricht, die du meldest';

  @override
  String get reportFlowSelectedPerson => 'Person, die du meldest';

  @override
  String get reportFlowSelectedCommunity => 'Community, die du meldest';

  @override
  String get reportFlowReportCategory => 'Deine Antworten';

  @override
  String get reportFlowSubmit => 'Meldung senden';

  @override
  String get reportFlowBack => 'Zurück';

  @override
  String get reportFlowNext => 'Weiter';

  @override
  String get reportFlowDone => 'Fertig';

  @override
  String get reportFlowThankYouTitle => 'Meldung gesendet';

  @override
  String get reportFlowThankYouNoReportTitle => 'Danke für deinen Hinweis';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Das $productName-Sicherheitsteam prüft deine Meldung. Wir geben nicht preis, dass sie von dir kommt.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Die Administratoren dieser Instanz prüfen deine Meldung. Wir geben nicht preis, dass sie von dir kommt.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Danke, dass du uns Bescheid gibst. Das verstößt für sich genommen nicht gegen unsere Regeln, daher haben wir keine Meldung gesendet. Wenn es sich gegen jemanden richtet oder diskriminierende Ausdrücke verwendet, melde es erneut und wähle „Missbräuchliche oder schädliche Inhalte“.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Danke, dass du uns Bescheid gibst. Das verstößt für sich genommen nicht gegen unsere Regeln, daher haben wir keine Meldung gesendet.';

  @override
  String get reportFlowMoreYouCanDo => 'Deine Optionen';

  @override
  String reportFlowBlockName(String name) {
    return '$name blockieren';
  }

  @override
  String get reportFlowBlockDescription =>
      'Blendet die Nachrichten dieser Person aus und verhindert, dass sie dir schreibt';

  @override
  String get reportFlowBlockButton => 'Blockieren';

  @override
  String get reportFlowBlockedButton => 'Blockiert';

  @override
  String get reportFlowUrgentBanner =>
      'Wenn jemand in unmittelbarer Gefahr ist, wende dich zuerst an die örtlichen Notdienste.';

  @override
  String get reportFlowLoadFailed =>
      'Das Formular für die Meldung konnte nicht geladen werden.';

  @override
  String get reportFlowTryAgain => 'Erneut versuchen';

  @override
  String get reportFlowOutdated =>
      'Das Formular für die Meldung wurde geändert. Bitte beginne erneut.';

  @override
  String get reportFlowAlreadyReported =>
      'Du hast diese Nachricht bereits gemeldet.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Du hast dieses Profil heute bereits gemeldet.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Du hast diese Community bereits gemeldet.';

  @override
  String get reportFlowRateLimited =>
      'Du sendest Meldungen zu schnell. Versuche es später erneut.';

  @override
  String get reportFlowSubmitFailed =>
      'Deine Meldung wurde nicht gesendet. Versuche es noch einmal.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Beanspruche deinen Account und bestätige deine E-Mail-Adresse, um Meldungen zu senden.';

  @override
  String get chatMessageSuppressEmbeds => 'Einbettungen unterdrücken';

  @override
  String get chatMessageUnsuppressEmbeds => 'Einbettungen wieder anzeigen';

  @override
  String get chatMessageDelete => 'Nachricht löschen';

  @override
  String get chatMessageDeleteConfirmTitle => 'Nachricht löschen';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Möchtest du diese Nachricht wirklich löschen?';

  @override
  String get chatMessageDeleteAttachment => 'Anhang löschen';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Möchtest du diesen Anhang wirklich löschen?';

  @override
  String get chatMessageEditAttachmentAltText => 'Alternativtext bearbeiten';

  @override
  String get chatMessageMore => 'Mehr';

  @override
  String get chatEditingMessage => 'Nachricht bearbeiten';

  @override
  String get chatReplyOriginalDeleted => 'Originalnachricht wurde gelöscht';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Originalnachricht konnte nicht geladen werden';

  @override
  String get chatReplyAttachedMedia => 'Nachricht enthält Medienanhang';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blockierte Nachrichten',
      one: '$count blockierte Nachricht',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potenziell Spam-Nachrichten',
      one: '$count potenziell Spam-Nachricht',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Antwort ausgeblendet, da der ursprüngliche Autor blockiert ist.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Antwort ausgeblendet, da der ursprüngliche Autor als Spammer markiert ist.';

  @override
  String get devMarkAsSpamLocally => 'Lokal als Spam markieren';

  @override
  String get devIgnoreSpamFlag => 'Spam-Markierung ignorieren';

  @override
  String get chatMessagesLoadError =>
      'Nachrichten konnten nicht geladen werden.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad =>
      'Nachrichten konnten nicht geladen werden';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Erwähnungspräferenz überschreiben?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname möchte bei Antworten eine @-Erwähnung erhalten. Trotzdem ohne Erwähnung senden?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname bevorzugt Antworten ohne @-Erwähnung. Trotzdem mit Erwähnung senden?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Präferenz ignorieren';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Klicken, um das Pingen des Nutzers, dem du antwortest, zu deaktivieren.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Klicken, um den Nutzer, dem du antwortest, zu pingen.';

  @override
  String get chatReplyMentionAccessibilityLabel =>
      'Antwortenden Benutzer erwähnen';

  @override
  String get chatReplyMentionOn => 'AN';

  @override
  String get chatReplyMentionOff => 'AUS';

  @override
  String chatReplyingTo(String authorName) {
    return 'Antwort an $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Weitergeleitet aus $source';
  }

  @override
  String get chatForwardedLabel => 'Weitergeleitet';

  @override
  String get chatForwardedFromLabel => 'Weitergeleitet aus';

  @override
  String get chatReplyCancel => 'Antwort abbrechen';

  @override
  String get chatEditMessageHint => 'Nachricht bearbeiten';

  @override
  String get chatEditNoChanges => 'Keine Änderungen zum Speichern';

  @override
  String get chatEditFailed => 'Deine Nachricht wurde nicht aktualisiert';

  @override
  String get chatEditFailedEditAgain => 'Erneut bearbeiten';

  @override
  String get chatChannelNotReady =>
      'Dieser Kanal ist noch nicht bereit. Versuchen Sie es in einem Moment erneut.';

  @override
  String get chatMessageEdited => '(bearbeitet)';

  @override
  String get chatMessageSilent => 'Dies war eine @silent-Nachricht.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Heute um $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Gestern um $time';
  }

  @override
  String get mediaViewerImagePreview => 'Bildvorschau';

  @override
  String get mediaViewerClose => 'Medienbetrachter schließen';

  @override
  String get mediaViewerOpenInBrowser => 'Im Browser öffnen';

  @override
  String get mediaViewerOptions => 'Medienoptionen';

  @override
  String get mediaViewerCopyLink => 'Link kopieren';

  @override
  String get mediaViewerForward => 'Weiterleiten';

  @override
  String get mediaViewerZoomIn => 'Vergrößern';

  @override
  String get mediaViewerZoomOut => 'Verkleinern';

  @override
  String get mediaViewerPreviousAttachment => 'Vorheriger Anhang';

  @override
  String get mediaViewerNextAttachment => 'Nächster Anhang';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Anhang $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Schließen';

  @override
  String get videoPlayerPlay => 'Wiedergabe';

  @override
  String get videoPlayerPause => 'Pause';

  @override
  String get videoPlayerVolume => 'Lautstärke';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Wiedergabegeschwindigkeit ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Vollbild';

  @override
  String get chatAttachmentVideoToggleControls => 'Videosteuerung umschalten';

  @override
  String get chatAttachmentVideoMute => 'Video stummschalten';

  @override
  String get chatAttachmentVideoUnmute => 'Video-Ton einschalten';

  @override
  String get chatAttachmentVideoPlay => 'Video abspielen';

  @override
  String get chatAttachmentVideoPause => 'Video anhalten';

  @override
  String get chatAttachmentVideoProgress => 'Videofortschritt';

  @override
  String get chatVideoPlaybackFailed =>
      'Dieses Video konnte nicht abgespielt werden.';

  @override
  String get chatImageCouldNotLoad => 'Bild konnte nicht geladen werden.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Benachrichtige Nutzer mit dieser Rolle, die die Berechtigung haben, diesen Kanal anzuzeigen.';

  @override
  String get composerAutocompleteSuggestions => 'Vorschläge';

  @override
  String get composerAutocompleteCommandsHeading => 'Befehle';

  @override
  String get composerAutocompleteChoicesHeading => 'Auswahl';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Optionale Argumente';

  @override
  String get composerAutocompleteMediaHeading => 'Medien';

  @override
  String get composerAutocompleteStickersHeading => 'Sticker';

  @override
  String get composerAutocompleteEmojisHeading => 'Emojis';

  @override
  String get composerAutocompleteGifsHeading => 'GIFs';

  @override
  String get composerAutocompleteNoGifs => 'Keine GIFs gefunden';

  @override
  String get composerCommandShrugDescription =>
      'Fügt ¯\\_(ツ)_/¯ zu deiner Nachricht hinzu.';

  @override
  String get composerCommandTableflipDescription =>
      'Fügt (╯°□°)╯︵ ┻━┻ an deine Nachricht an.';

  @override
  String get composerCommandUnflipDescription =>
      'Fügt ┬─┬ ノ( ゜-゜ノ) zu deiner Nachricht hinzu.';

  @override
  String get composerCommandMeDescription =>
      'Aktionsnachricht senden (wird kursiv angezeigt).';

  @override
  String get composerCommandSpoilerDescription =>
      'Spoiler-Nachricht senden (wird in Spoiler-Tags verpackt).';

  @override
  String get composerCommandTtsDescription =>
      'Text-to-Speech-Nachricht senden.';

  @override
  String get composerCommandNickDescription =>
      'Ändere deinen Spitznamen in dieser Community.';

  @override
  String get composerCommandKickDescription =>
      'Ein Mitglied aus dieser Community entfernen.';

  @override
  String get composerCommandBanDescription =>
      'Ein Mitglied aus dieser Community bannen.';

  @override
  String get composerCommandMsgDescription =>
      'Direktnachricht an einen Nutzer senden.';

  @override
  String get composerCommandSavedDescription => 'Gespeichertes Medium senden.';

  @override
  String get composerCommandStickerDescription => 'Sticker senden.';

  @override
  String get composerCommandGifDescription => 'GIF suchen und senden.';

  @override
  String get composerCommandMemberOption =>
      'Das Mitglied, das angesprochen werden soll.';

  @override
  String get composerCommandReasonOption => 'Grund (optional).';

  @override
  String get composerCommandMessageOption =>
      'Die Nachricht, die gesendet werden soll.';

  @override
  String get composerCommandQueryOption => 'Wonach gesucht werden soll.';

  @override
  String get composerCommandNicknameOption =>
      'Dein neuer Spitzname. Lass das Feld leer, um ihn zurückzusetzen.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Wie viele der letzten Nachrichten des Mitglieds gelöscht werden sollen.';

  @override
  String get composerCommandDeleteMessagesNone => 'Nichts löschen';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Vorherige $count Tage';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Letzte 24 Stunden';

  @override
  String get composerCommandOptionRequired =>
      'Diese Option ist erforderlich. Bitte gib einen Wert an.';

  @override
  String get composerCommandClear => 'Befehl löschen';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Du hast deinen Spitznamen in dieser Community von **$previousNickname** zu **$newNickname** geändert.';
  }

  @override
  String get composerCommandUnknownUser => 'Unbekannter Nutzer';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Nachricht an **$username** konnte nicht gesendet werden. Möglicherweise sind Direktnachrichten für diese Person deaktiviert oder du wurdest blockiert.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+ $count mehr';
  }

  @override
  String get addGuildModalTitle => 'Community hinzufügen';

  @override
  String get addGuildModalLandingDescription =>
      'Erstelle eine neue Community oder tritt einer bestehenden bei.';

  @override
  String get addGuildCreateCommunity => 'Community erstellen';

  @override
  String get addGuildJoinCommunity => 'Community beitreten';

  @override
  String get addGuildImportDiscordTemplate => 'Discord-Vorlage importieren';

  @override
  String get addGuildJoinTitle => 'Einer Community beitreten';

  @override
  String get addGuildJoinDescription =>
      'Gib den Einladungslink ein, um einer Community beizutreten.';

  @override
  String get addGuildInviteLinkLabel => 'Einladungslink';

  @override
  String get addGuildJoinSubmit => 'Community beitreten';

  @override
  String get addGuildInviteInvalid =>
      'Diese Einladung ist ungültig oder abgelaufen.';

  @override
  String get addGuildCreateTitle => 'Community erstellen';

  @override
  String get addGuildCreateDescription =>
      'Erstelle eine Community, in der du und deine Freunde chatten können.';

  @override
  String get addGuildCreateNameLabel => 'Community-Name';

  @override
  String get addGuildCreateSubmit => 'Community erstellen';

  @override
  String get addGuildCreateFailed =>
      'Konnte die Community nicht erstellen. Bitte versuche es erneut.';

  @override
  String get addGuildCreateClaimTitle => 'Deinen Account beanspruchen';

  @override
  String get addGuildCreateClaimDescription =>
      'Du musst zuerst deinen Account beanspruchen, bevor du eine Community erstellen kannst.';

  @override
  String get addGuildCreateVerifyTitle => 'E-Mail-Adresse bestätigen';

  @override
  String get addGuildCreateVerifyDescription =>
      'Du musst deine E-Mail-Adresse bestätigen, bevor du eine Community erstellen kannst.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Animierte Symbole werden beim Erstellen einer neuen Community nicht unterstützt. Verwende ein statisches Bild.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Mit dem Erstellen einer Community stimmst du zu, die ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return '$productName Community-Richtlinien';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Auf dieser Instanz gibt es nur eine Community. Zusätzliche Communities können nicht erstellt werden.';

  @override
  String get addGuildCreateChangeIcon => 'Symbol ändern';

  @override
  String get addGuildCreateIconLabel => 'Community-Icon';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Max. 10 MB. Empfohlen: 512×512px';

  @override
  String get addGuildImportDescription =>
      'Füge eine Discord-Vorlagen-URL ein, um deren Struktur in eine neue Community zu importieren.';

  @override
  String get addGuildImportUrlLabel => 'Vorlagen-URL';

  @override
  String get addGuildImportUrlInvalid =>
      'Gib eine gültige Discord-Vorlagen-URL oder einen gültigen Code ein.';

  @override
  String get addGuildImportFetchFailed =>
      'Die Community-Vorlage konnte nicht abgerufen werden. Die Vorlage existiert möglicherweise nicht oder der externe Dienst ist nicht verfügbar.';

  @override
  String get addGuildImportInvalidResponse =>
      'Das sieht nicht wie eine gültige Vorlagenantwort aus.';

  @override
  String get addGuildImportTemplateLabel => 'Vorlage';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount Text, $voiceChannelCount Sprach, $categoryCount Kategorien, $roleCount Rollen';
  }

  @override
  String get addGuildImportRemoveIcon => 'Symbol entfernen';

  @override
  String get addGuildImportTemplateInvalid =>
      'Die Community-Vorlagendaten sind ungültig oder fehlerhaft.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Alle Reaktionen entfernen';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Möchten Sie wirklich alle Reaktionen von dieser Nachricht entfernen?';

  @override
  String get chatMessagePinConfirm => 'Anpinnen';

  @override
  String get chatMessagePinConfirmDescription =>
      'Diese Nachricht für alle sichtbar im Kanal anpinnen.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Anheftung der Nachricht aufheben';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Diesen Pin in die Vergangenheit schicken?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username hat $messageLink in diesem Kanal angepinnt. Alle angepinnten Nachrichten anzeigen: $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'eine Nachricht';

  @override
  String get systemPinMessageAllPinsLink => 'alle angepinnten Nachrichten';

  @override
  String get channelPinsEmptyTitle => 'Keine angepinnten Nachrichten';

  @override
  String get channelPinsEmptyDescription =>
      'Angepinnte Nachrichten werden hier angezeigt.';

  @override
  String get channelDetailsFallbackTitle => 'Details';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Gruppen-DM · $count Mitglieder';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Gespräch mit $name schließen?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Gruppe verlassen $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Kanaleinstellungen';

  @override
  String get channelDetailsGroupSettingsTitle => 'Gruppeneinstellungen';

  @override
  String get channelDetailsDmSettingsTitle => 'DM-Einstellungen';

  @override
  String get channelDetailsInvitePeople => 'Leute einladen';

  @override
  String get channelDetailsCopyLink => 'Link kopieren';

  @override
  String get channelMenuCopyChannelLink => 'Kanallink kopieren';

  @override
  String get channelMenuCopyRedirectLink => 'Weiterleitungslink kopieren';

  @override
  String get channelDetailsAddFriendsToGroup => 'Freunde zur Gruppe hinzufügen';

  @override
  String get channelDetailsGroupInvites => 'Gruppeneinladungen';

  @override
  String get channelDetailsEditChannel => 'Kanal bearbeiten';

  @override
  String get channelDetailsDeleteChannel => 'Kanal löschen';

  @override
  String get channelSettingsEditCategory => 'Kategorie bearbeiten';

  @override
  String get channelSettingsTabOverview => 'Übersicht';

  @override
  String get channelSettingsTabPermissions => 'Berechtigungen';

  @override
  String get channelSettingsTabInvites => 'Einladungen';

  @override
  String get channelSettingsTabWebhooks => 'Webhooks';

  @override
  String get channelSettingsDeleteChannel => 'Kanal löschen';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Möchtest du $channelName wirklich löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Möchtest du $categoryName wirklich löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Kategorie löschen';

  @override
  String get channelSettingsChannelUpdated => 'Kanal aktualisiert';

  @override
  String get channelSettingsChannelName => 'Kanalname';

  @override
  String get channelSettingsCategoryName => 'Kategoriename';

  @override
  String get channelSettingsMyCategory => 'Meine Kategorie';

  @override
  String get categoryExpandCategory => 'Kategorie erweitern';

  @override
  String get categoryCollapseCategory => 'Kategorie einklappen';

  @override
  String get categoryExpandAllCategories => 'Alle Kategorien erweitern';

  @override
  String get categoryCollapseAllCategories => 'Alle Kategorien einklappen';

  @override
  String get categoryMuteCategory => 'Kategorie stummschalten';

  @override
  String get categoryUnmuteCategory => 'Kategorie-Stummschaltung aufheben';

  @override
  String get categoryCopyCategoryId => 'Kategorie-ID kopieren';

  @override
  String get categoryIdCopied => 'Kategorie-ID kopiert';

  @override
  String get channelSettingsChannelNamePlaceholder => 'Allgemein';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Thema';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Thema zu diesem Kanal hinzufügen';

  @override
  String get channelSettingsInsertEmoji => 'Emoji einfügen';

  @override
  String get channelSettingsTopicTooLongTitle => 'Kanalthema ist zu lang.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Kürze das Thema und versuche es erneut.';

  @override
  String get channelSettingsSlowmode => 'Slow-Modus';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Wartezeit zwischen Nachrichten. \"$bypassSlowmodePermissionLabel\" kann diese umgehen.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Aus';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds Sekunden';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes Minuten';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours Stunden';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute Minute';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour Stunde';
  }

  @override
  String get channelSettingsVoiceQuality => 'Sprachqualität';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Höhere Bitrate = bessere Qualität und höherer Bandbreitenverbrauch.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Teilnehmerlimit';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Maximale Mitglieder, die gleichzeitig beitreten können. 0 bedeutet unbegrenzt.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Teilnehmer',
      one: '$count Teilnehmer',
      zero: '∞ Keine Beschränkung',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Verbindungslimit';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Maximale aktive Verbindungen, die ein Mitglied in diesem Kanal aufrechterhalten kann.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Verbindungen',
      one: '$count Verbindung',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Sprachregion';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Wähle eine Sprachregion für diesen Kanal. Automatisch verwendet die nächstgelegene Region.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatisch';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Sprachregionen konnten nicht geladen werden';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Versuch es später noch einmal.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Überschreibe die Einstellung auf $scopeLevel-Ebene für diesen Kanal. Inhalte für Erwachsene werden vor dem Betreten hinter einem Tor angezeigt.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Übernehmen';

  @override
  String get channelSettingsMatureContentOn => 'An';

  @override
  String get channelSettingsMatureContentOff => 'Aus';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Kennzeichnet diesen Kanal als für ein erwachsenes Publikum bestimmt.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Lass diesen Kanal für Inhalte für Erwachsene unbeschränkt.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Übernommen von $inheritedSourceLabel: an';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Übernommen von $inheritedSourceLabel: aus';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategorie';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Community';

  @override
  String get channelSettingsContentWarningToggle =>
      'In diesem Kanal eine Inhaltswarnung anzeigen';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Zeigt eine Zustimmungsaufforderung an, bevor dieser Kanal betreten wird.';

  @override
  String get channelSettingsContentWarningText =>
      'Benutzerdefinierter Warntext';

  @override
  String get channelSettingsContentWarningDefault =>
      'Dieser Inhalt ist sensibel.';

  @override
  String get channelSettingsUnknownRole => 'Unbekannte Rolle';

  @override
  String get channelSettingsUnknownUser => 'Unbekannter Nutzer';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Zugriffsüberschreibungen';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Zugriff für $name bearbeiten';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Zurück zu den Überschreibungen';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Basiszugriff für diesen Kanal konfigurieren';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Berechtigungsüberschreibungen für diese Rolle konfigurieren';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Berechtigungsüberschreibungen für dieses Mitglied konfigurieren';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'Berechtigungen suchen …';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Kanalzugriff aktualisiert';

  @override
  String get channelSettingsPermissionsTitle => 'Zugriffskontrolle';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Dieser Kanal ist mit der übergeordneten Kategorie synchronisiert ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Dieser Kanal ist nicht mit der übergeordneten Kategorie synchronisiert ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Mit Kategorie synchronisieren';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanal mit übergeordneter Kategorie synchronisiert';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Berechtigungsüberschreibung hinzufügen';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Rollen oder Mitglieder suchen …';

  @override
  String get channelSettingsDeleteInvite => 'Einladung löschen';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Diese Einladung löschen? Kann nicht rückgängig gemacht werden.';

  @override
  String get channelSettingsCopyInviteCode => 'Einladungscode kopieren';

  @override
  String get channelSettingsCopyInviteUrl => 'Einladungs-URL kopieren';

  @override
  String get channelSettingsWebhookCreated => 'Webhook erstellt';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Webhook konnte nicht erstellt werden';

  @override
  String get channelSettingsCreateWebhook => 'Webhook erstellen';

  @override
  String get channelSettingsInvitesDescription =>
      'Einladungslinks für diesen Kanal verwalten.';

  @override
  String get channelSettingsInvitesCreate => 'Einladung erstellen';

  @override
  String get channelSettingsInvitesEmpty => 'Keine Einladungslinks';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Dieser Kanal hat noch keine Einladungslinks. Erstelle einen, um Leute in diesen Kanal einzuladen.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Beim Laden der Einladungslinks für diesen Kanal ist ein Fehler aufgetreten. Versuche es erneut.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Eingehende Webhooks verwalten, die Nachrichten in diesen Kanal posten können.';

  @override
  String get channelSettingsWebhooksEmpty => 'Keine Webhooks';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Für diesen Kanal sind keine Webhooks konfiguriert. Erstelle einen Webhook, damit externe Anwendungen Nachrichten posten können.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Dieser Kanal unterstützt keine Webhooks.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Du benötigst die Berechtigung \"$permission\", um Webhooks für diesen Kanal anzuzeigen und zu bearbeiten.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Webhooks konnten nicht geladen werden';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Beim Laden der Webhooks für diesen Kanal ist ein Fehler aufgetreten. Versuche es erneut.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Erstellt von $creator am $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Bild hochladen';

  @override
  String get channelSettingsWebhooksRemove => 'Entfernen';

  @override
  String get channelSettingsWebhooksName => 'Name';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Webhook-Name';

  @override
  String get channelSettingsWebhooksChannel => 'Kanal';

  @override
  String get channelSettingsWebhooksUrl => 'Webhook-URL';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Webhook-URL kopieren';

  @override
  String get channelSettingsWebhooksDelete => 'Webhook löschen';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Webhook konnte nicht gelöscht werden';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Diesen Webhook löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Versuch es später noch einmal.';

  @override
  String get channelMenuOpenChat => 'Chat öffnen';

  @override
  String get channelMenuDuplicateChannel => 'Kanal duplizieren';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Der neue Kanal übernimmt die Berechtigungen von $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Der neue Sprachkanal übernimmt die Berechtigungen, das Benutzerlimit und die Bitrate von $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'In Kategorie verschieben';

  @override
  String get channelMenuNoCategory => 'Keine Kategorie';

  @override
  String get channelMoveCategoryFullTitle => 'Kategorie voll';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Diese Kategorie enthält bereits die maximale Anzahl von $maxChannelsPerCategory Kanälen.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Vereinbarung zu nicht jugendfreien Inhalten zurücksetzen';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Eigene Nachrichten in diesem Kanal löschen?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Dadurch werden alle Nachrichten, die du jemals in diesem Kanal gesendet hast, dauerhaft gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Meine Nachrichten löschen';

  @override
  String get channelMenuDeletedYourMessages =>
      'Deine Nachrichten wurden gelöscht';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Nachrichten konnten nicht gelöscht werden';

  @override
  String get channelDetailsSystemMessage => 'Systemnachricht';

  @override
  String get channelDetailsTextChannel => 'Textkanal';

  @override
  String get channelDetailsVoiceChannel => 'Sprachkanal';

  @override
  String get channelDetailsCategory => 'Kategorie';

  @override
  String get channelDetailsLinkChannel => 'Kanal verknüpfen';

  @override
  String get channelDetailsGenericChannel => 'Kanal';

  @override
  String get channelDetailsMutedConversation =>
      'Unterhaltungen stummgeschaltet';

  @override
  String get channelDetailsUnmutedConversation =>
      'Unterhaltung stummgeschaltet';

  @override
  String get channelDetailsMutedChannel => 'Kanal stummgeschaltet';

  @override
  String get channelDetailsUnmutedChannel => 'Kanal stummgeschaltet';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Benachrichtigungseinstellungen aktualisiert';

  @override
  String get channelDetailsTabMembers => 'Mitglieder';

  @override
  String get channelDetailsTabPins => 'Angepinnte Nachrichten';

  @override
  String get channelDetailsActionMute => 'Stummschalten';

  @override
  String get channelDetailsActionUnmute => 'Stummschaltung aufheben';

  @override
  String get channelDetailsActionSearch => 'Suchen';

  @override
  String get channelDetailsActionMore => 'Mehr';

  @override
  String get channelDetailsMembersEmptyTitle => 'Keine Mitglieder vorhanden';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Mitglieder werden hier angezeigt, sobald die Community-Daten geladen wurden.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Mitglieder können nicht angezeigt werden';

  @override
  String get memberListPermissionDeniedBody =>
      'Du kannst die Mitglieder dieses Kanals in dieser Community nicht sehen';

  @override
  String get memberListUnavailableTitle => 'Mitgliederliste nicht verfügbar';

  @override
  String get memberListUnavailableBody =>
      'Mitgliederlisten sind in dieser Community vorübergehend nicht verfügbar';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Pins konnten nicht geladen werden';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Mitglieder mit der Berechtigung \"Nachrichten anheften\" können Nachrichten anheften, die für alle sichtbar sind.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Du kannst Nachrichten in diesem Chat für alle anpinnen.';

  @override
  String get channelDetailsPinsEndReached => 'Du hast das Ende erreicht';

  @override
  String get channelHeaderPinnedMessages => 'Angepinnte Nachrichten';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Angeheftete Nachrichten, ungelesen';

  @override
  String get channelHeaderMemberList => 'Mitgliederliste';

  @override
  String get channelHeaderInbox => 'Posteingang';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Benachrichtigungseinstellungen, stummgeschaltet';

  @override
  String get channelHeaderOpenDetails => 'Kanaldetails öffnen';

  @override
  String get channelDetailsSearchTitle => 'Suchen';

  @override
  String get channelDetailsSearchHint => 'Nachrichten suchen';

  @override
  String get channelDetailsSearchFilterFrom => 'Von';

  @override
  String get channelDetailsSearchFilterHas => 'Enthält';

  @override
  String get channelDetailsSearchFilterIn => 'In';

  @override
  String get channelDetailsSearchFilterMentions => 'Erwähnungen';

  @override
  String get channelDetailsSearchFilterMore => 'Mehr';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktiv';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count Kanäle';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count Nutzer';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Benutzer';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Nach Kanal filtern';

  @override
  String get channelDetailsSearchChannelsHint => 'Kanäle suchen';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Keine Kanäle gefunden';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Angeheftet';

  @override
  String get channelDetailsSearchPinnedTrue => 'Nur angeheftete';

  @override
  String get channelDetailsSearchPinnedFalse => 'Ohne angeheftete';

  @override
  String get channelDetailsSearchClearFilter => 'Löschen';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Art des Autors';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Datum';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Datumsmodus';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Datum auswählen';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Link-Hostname';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Dateiname enthält';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Dateiendung';

  @override
  String get channelDetailsSearchContentPoll => 'Umfrage';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Nachrichten mit einer Umfrage';

  @override
  String get channelDetailsSearchContentForward => 'Weiterleiten';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Weitergeleitete Nachrichten';

  @override
  String get channelDetailsSearchFilterSort => 'Sortieren';

  @override
  String get channelHeaderSearchFiltersTitle => 'Suchfilter';

  @override
  String get channelHeaderSearchRecentTitle => 'Letzte Suchanfragen';

  @override
  String get channelHeaderSearchUsersTitle => 'Nutzer';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanäle';

  @override
  String get channelHeaderSearchValuesTitle => 'Werte';

  @override
  String get channelHeaderSearchDatesTitle => 'Daten';

  @override
  String get channelHeaderSearchDefaultBadge => 'Standard';

  @override
  String get channelHeaderSearchClearHistory => 'Löschen';

  @override
  String get channelSearchRemoveRecent => 'Aus den letzten Suchen entfernen';

  @override
  String get channelSearchFiltersButton => 'Filter';

  @override
  String get channelSearchFilterMenuTitle => 'Ergebnisse filtern';

  @override
  String get channelSearchFilterFromLabel => 'Von einer bestimmten Person';

  @override
  String get channelSearchFilterMentionsLabel =>
      'Erwähnt eine bestimmte Person';

  @override
  String get channelSearchFilterHasLabel =>
      'Enthält einen Link, eine Datei oder eine Einbettung';

  @override
  String get channelSearchFilterInLabel => 'In einem bestimmten Kanal';

  @override
  String get channelSearchFilterDuringLabel => 'An einem Datum gesendet';

  @override
  String get channelSearchFilterBeforeLabel => 'Vor einem Datum gesendet';

  @override
  String get channelSearchFilterAfterLabel => 'Nach einem Datum gesendet';

  @override
  String get channelSearchFilterPinnedLabel =>
      'Angeheftet oder nicht angeheftet';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Nach Art des Autors';

  @override
  String get channelSearchDateToday => 'Heute';

  @override
  String get channelSearchDateYesterday => 'Gestern';

  @override
  String get channelSearchTabMessages => 'Nachrichten';

  @override
  String get channelSearchTabImages => 'Bilder';

  @override
  String get channelSearchTabPins => 'Angepinnte Nachrichten';

  @override
  String get channelSearchTabLinks => 'Links';

  @override
  String get channelSearchTabFiles => 'Dateien';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'ein Nutzer';

  @override
  String get channelHeaderSearchFilterDescMentions => 'ein Nutzer';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'Link, Einbettung, Bild, Video, Ton, Datei, Sticker, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'ein Datum oder Zeitraum';

  @override
  String get channelHeaderSearchFilterDescOn => 'ein Datum oder Zeitraum';

  @override
  String get channelHeaderSearchFilterDescDuring => 'ein Datum oder Zeitraum';

  @override
  String get channelHeaderSearchFilterDescAfter => 'ein Datum oder Zeitraum';

  @override
  String get channelHeaderSearchFilterDescIn => 'ein Kanal';

  @override
  String get channelHeaderSearchFilterDescPinned => 'wahr oder falsch';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'Nutzer, Bot oder Webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'ein Hostname, z. B. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'Teil des Dateinamens eines Anhangs';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'eine Dateierweiterung, z. B. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'Zeitstempel oder Relevanz';

  @override
  String get channelHeaderSearchFilterDescOrder => 'auf- oder absteigend';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Ergebnisse',
      one: '$countString Ergebnis',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Nach Nutzer filtern';

  @override
  String get channelDetailsSearchFilterByContent => 'Nach Inhalt filtern';

  @override
  String get channelDetailsSearchSortBy => 'Suchergebnisse sortieren nach';

  @override
  String get channelDetailsSearchIn => 'Suchen in';

  @override
  String get channelDetailsSearchEmptyTitle => 'In dieser Unterhaltung suchen';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Gib Text, einen Autor oder einen Inhaltsfilter ein, um Nachrichten zu finden.';

  @override
  String get channelDetailsSearchIndexingTitle =>
      'Nachrichten werden indiziert';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Versuche es kurz darauf erneut, sobald die Suche diesen Bereich indiziert hat.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Keine Ergebnisse';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Versuche es mit anderen Suchbegriffen oder Filtern.';

  @override
  String get channelDetailsMembersOnline => 'Online';

  @override
  String get channelDetailsMembersOffline => 'Offline';

  @override
  String get channelDetailsMemberYou => 'Du';

  @override
  String get channelDetailsSearchUsersHint => 'Nutzer suchen';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Tippe, um Mitglieder zu suchen';

  @override
  String get channelDetailsSearchUsersEmpty => 'Keine Benutzer gefunden';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'Keine Benutzer verfügbar';

  @override
  String get channelDetailsDone => 'Fertig';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Nachrichten anzeigen, die Folgendes enthalten:';

  @override
  String get channelDetailsRetry => 'Erneut versuchen';

  @override
  String get channelDetailsPinnedMessageTitle => 'Angeheftete Nachricht';

  @override
  String get channelDetailsSearchResultTitle => 'Suchergebnis';

  @override
  String get channelDetailsJumpToMessage => 'Zur Nachricht springen';

  @override
  String get channelDetailsUnpinMessage => 'Anheftung der Nachricht aufheben';

  @override
  String get channelDetailsCopyMessageLink => 'Nachrichtenlink kopieren';

  @override
  String get channelDetailsCopyMessageId => 'Nachrichten-ID kopieren';

  @override
  String get channelDetailsMessageUnpinned =>
      'Anheftung der Nachricht aufgehoben';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Aktuelle Community';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Aktuelle DM';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Alle Communitys';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Nur Direktnachrichten';

  @override
  String get channelDetailsSearchScopeAllDms => 'Alle DMs';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => 'Nur offene DMs';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Offene DMs';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Alle DMs + Communitys';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Offene DMs + Communitys';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Nur in dieser Community suchen';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Nur in der aktuellen DM suchen';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'In allen Communities, in denen du dich gerade befindest';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Nur in allen DMs, in denen du jemals warst';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'In allen DMs, in denen du jemals warst';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'In all deinen offenen DMs';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'In allen offenen Direktnachrichten';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'In allen DMs, in denen du je warst + allen Communities, in denen du gerade bist';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'In allen offenen Direktnachrichten + allen Communities, in denen du gerade bist';

  @override
  String get channelDetailsSearchSortNewest => 'Neueste zuerst';

  @override
  String get channelDetailsSearchSortOldest => 'Älteste zuerst';

  @override
  String get channelDetailsSearchSortRelevance => 'Relevanteste';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Neueste Nachrichten zuerst anzeigen';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Älteste Nachrichten zuerst anzeigen';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Relevanteste Nachrichten zuerst anzeigen';

  @override
  String get channelDetailsSearchContentImage => 'Bild-Upload';

  @override
  String get channelDetailsSearchContentVideo => 'Video-Upload';

  @override
  String get channelDetailsSearchContentAudio => 'Audio-Upload';

  @override
  String get channelDetailsSearchContentFile => 'Dateiupload';

  @override
  String get channelDetailsSearchContentLink => 'Link';

  @override
  String get channelDetailsSearchContentEmbed => 'Linkvorschau oder Einbettung';

  @override
  String get channelDetailsSearchContentSticker => 'Sticker';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Nur hochgeladene Bilder';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Nur hochgeladene Videos';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Nur hochgeladene Audiodateien';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Beliebiger hochgeladener Anhang';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL im Nachrichtentext eingegeben';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Abgerufene Vorschauen und Rich Embeds, keine Uploads';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Sticker an die Nachricht angehängt';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count Typen';
  }

  @override
  String get personalNotesTitle => 'Persönliche Notizen';

  @override
  String get personalNotesSubtitle =>
      'Dein privater Bereich für Gedanken und Erinnerungen';

  @override
  String groupDmWelcome(String displayName) {
    return 'Willkommen bei $displayName. Füge Freunde hinzu, um die Gruppe zu beleben.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Gruppe bearbeiten';

  @override
  String get groupDmWelcomeAddFriends => 'Freunde zur Gruppe hinzufügen';

  @override
  String get dmGroupInvites => 'Einladungen';

  @override
  String get groupDmEditTitle => 'Gruppe bearbeiten';

  @override
  String get groupDmGroupName => 'Gruppenname';

  @override
  String get groupDmMyGroup => 'Meine Gruppe';

  @override
  String get groupDmGroupNameMaxLength =>
      'Der Gruppenname darf 100 Zeichen nicht überschreiten';

  @override
  String get groupDmGroupIcon => 'Gruppensymbol';

  @override
  String get groupDmUploadIcon => 'Symbol hochladen';

  @override
  String get groupDmChangeIcon => 'Symbol ändern';

  @override
  String get groupDmRemoveIcon => 'Symbol entfernen';

  @override
  String get groupDmUpdated => 'Gruppe aktualisiert';

  @override
  String get groupDmUpdateFailed =>
      'Konnte die Gruppe nicht aktualisieren. Versuche es erneut.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Animierte Symbole werden nicht unterstützt. Verwende ein statisches Bild.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Animierte Symbole werden nicht unterstützt';

  @override
  String get groupDmIconFileTooLargeTitle => 'Die Symboldatei ist zu groß';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Das Symbol ist zu groß. Wähle eine Datei, die kleiner als $maxSize ist.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Nicht unterstütztes Symbolformat';

  @override
  String get groupDmUnsupportedIconFormatBody =>
      'Nicht unterstützter Dateityp.';

  @override
  String get groupDmInvalidImage => 'Ungültiges Bild';

  @override
  String get groupDmInvalidImageBody =>
      'Das Bild ist ungültig. Versuche es mit einem anderen.';

  @override
  String get groupDmAddFriends => 'Hinzufügen';

  @override
  String get groupDmOrSendInvite =>
      'oder sende eine Einladung an einen Freund:';

  @override
  String get groupDmGenerateInviteLink => 'Einladungslink erstellen';

  @override
  String get groupDmCreateInvite => 'Erstellen';

  @override
  String get groupDmInviteExpires24Hours =>
      'Deine Einladung läuft in 24 Stunden ab';

  @override
  String get groupDmAddFriendFailed =>
      'Dieser Freund konnte der Gruppe nicht hinzugefügt werden. Bitte versuche es erneut.';

  @override
  String get groupDmGroupFull =>
      'Diese Gruppe ist voll. Entferne jemanden, bevor du weitere Personen hinzufügst.';

  @override
  String get groupDmRateLimited =>
      'Du bist zu schnell. Warte einen Moment und versuch es noch einmal.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Einladungslink konnte nicht erstellt werden. Bitte versuche es erneut.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Ein Einladungslink konnte nicht erstellt werden. Bitte versuche es erneut.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Du hast keine Berechtigung, in diesem Kanal eine Einladung zu erstellen.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Diese Community hat ihr Einladungs­limit erreicht.';

  @override
  String get groupDmCopyInviteFailed =>
      'Einladungslink konnte nicht kopiert werden';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Nur der Gruppeneigentümer kann Einladungen verwalten.';

  @override
  String get groupDmNoInvitesCreated => 'Noch keine Einladungen erstellt';

  @override
  String get groupDmLoadingInvites => 'Einladungen werden geladen …';

  @override
  String get groupDmInvitesLoadFailed =>
      'Einladungen konnten nicht geladen werden. Bitte versuche es erneut.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Einladung widerrufen? Dies kann nicht rückgängig gemacht werden.';

  @override
  String get groupDmInviteRevoked => 'Einladung widerrufen';

  @override
  String get groupDmRemoveFromGroup => 'Aus Gruppe entfernen';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return '$userName aus der Gruppe entfernen?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Entfernen';

  @override
  String get groupDmRemovedFromGroup => 'Aus Gruppe entfernt';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName ist noch in der Gruppe. Versuche es gleich noch einmal.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Erstellt von $name. Läuft ab in $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Das ist der Anfang von $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Schreib dir selbst eine Nachricht';

  @override
  String channelComposerHint(String channelName) {
    return 'Nachricht an #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Nachricht an @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Nachricht an $groupName';
  }

  @override
  String get groupDmComposerHint => 'Nachrichtengruppe';

  @override
  String get composerHint => 'Nachricht';

  @override
  String get composerOpenExpressionPicker => 'Emoji- und Medienauswahl öffnen';

  @override
  String get composerShowKeyboard => 'Tastatur anzeigen';

  @override
  String get composerCloseAttachmentPanel => 'Anhängeauswahl schließen';

  @override
  String get composerSendMessage => 'Nachricht senden';

  @override
  String get chatAttachmentPanelPhotos => 'Fotos';

  @override
  String get chatAttachmentPanelFiles => 'Dateien';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Zugriff auf die Fotomediathek erforderlich';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Erlaube den Zugriff auf die Fotomediathek, um aktuelle Fotos und Videos anzuzeigen und anzuhängen.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Einstellungen öffnen';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Hier werden nur Fotos und Videos angezeigt, die du zum Teilen ausgewählt hast.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Verwalten';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', wird gesendet';

  @override
  String get messageAccessibilityFailedSuffix =>
      ', konnte nicht gesendet werden';

  @override
  String get messageAccessibilityAttachmentSummary => 'ein Anhang';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count Anhänge';
  }

  @override
  String get messageAccessibilityImageSummary => 'ein Bild';

  @override
  String get messageAccessibilityVideoSummary => 'ein Video';

  @override
  String get messageAccessibilityAudioSummary => 'eine Audiodatei';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'Sticker $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'Datei $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'Ein Spoiler-Anhang';

  @override
  String get messageAccessibilityEmbedSummary => 'eine Einbettung';

  @override
  String get messageAccessibilityEmptySummary => 'eine Nachricht';

  @override
  String get personalNotesPrivateSpace => 'Dein privater Bereich';

  @override
  String get purgePersonalNotes => 'Persönliche Notizen löschen';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Dadurch werden alle Nachrichten und Anhänge in deinen persönlichen Notizen dauerhaft gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get purgePersonalNotesConfirmButton => 'Leeren';

  @override
  String purgePersonalNotesSuccess(int count) {
    return '$count Nachrichten aus persönlichen Notizen gelöscht';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Persönliche Notizen waren bereits leer';

  @override
  String get purgePersonalNotesFailed =>
      'Persönliche Notizen konnten nicht geleert werden';

  @override
  String get userSettingsGroupYourAccount => 'Dein Account';

  @override
  String get userSettingsGroupBilling => 'Abrechnung';

  @override
  String get userSettingsGroupApplication => 'App';

  @override
  String get userSettingsGroupDeveloper => 'Entwickler';

  @override
  String get userSettingsGroupStaffOnly => 'Nur für Mitarbeitende';

  @override
  String get userSettingsSearchPlaceholder => 'Einstellungen durchsuchen...';

  @override
  String get userSettingsSearchClear => 'Suche löschen';

  @override
  String get userSettingsSearchNoResults => 'Keine Einstellungen gefunden';

  @override
  String get userSettingsCopyLinkToSection => 'Link zum Abschnitt kopieren';

  @override
  String get userSettingsCopyLinkToPage => 'Link zur Seite kopieren';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return '$productName-Seite';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Sicherheit & Anmeldung';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Geschenke';

  @override
  String get giftSettingsClaimAccountTitle => 'Deinen Account beanspruchen';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Fordere dein Konto an, um Plutonium-Geschenkeinlösungscodes einzulösen oder zu verwalten.';

  @override
  String get giftSettingsRedeemTitle => 'Geschenk einlösen';

  @override
  String get giftSettingsRedeemDescription =>
      'Gib einen Geschenkcode ein, um Plutonium für dein Konto einzulösen.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Geschenkcode eingeben …';

  @override
  String get giftSettingsRedeemButton => 'Einlösen';

  @override
  String get giftSettingsRedeemSuccess =>
      'Plutonium erfolgreich eingelöst. Viel Spaß damit.';

  @override
  String get giftSettingsPurchasedTitle => 'Gekaufte Geschenke';

  @override
  String get giftSettingsPurchasedDescription =>
      'Verwalte deine gekauften Plutonium-Geschenke. Teile die Geschenk-URL mit jemand Besonderem oder löse sie selbst ein!';

  @override
  String get giftSettingsEmptyTitle => 'Noch keine Geschenke';

  @override
  String get giftSettingsEmptyDescription =>
      'Kaufe ein Plutonium-Geschenk im Plutonium-Tab, um es mit Freunden zu teilen.';

  @override
  String get giftSettingsGoToPlutonium => 'Zu Plutonium gehen';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Geschenkinventar konnte nicht geladen werden';

  @override
  String get giftSettingsLoadFailedDescription => 'Später erneut versuchen.';

  @override
  String get giftSettingsTryAgain => 'Erneut versuchen';

  @override
  String get giftSettingsGiftUrl => 'Geschenk-URL';

  @override
  String get giftSettingsCopy => 'Kopieren';

  @override
  String get giftSettingsCopied => 'Kopiert';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Gekauft am $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Eingelöst am $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Eingelöst von $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Dieses Geschenk wurde eingelöst';

  @override
  String get giftSettingsRedeemForYourself => 'Für dich einlösen';

  @override
  String get giftSettingsShareWithFriend => 'Mit einem Freund teilen';

  @override
  String get premiumPlutoniumTagline =>
      'Schalte höhere Limits und exklusive Funktionen frei und unterstütze gleichzeitig eine unabhängige Kommunikationsplattform.';

  @override
  String get premiumPurchaseMode => 'Kaufmodus';

  @override
  String get premiumForMe => 'Für mich';

  @override
  String get premiumAsAGift => 'Als Geschenk';

  @override
  String get premiumMonthly => 'Monatlich';

  @override
  String get premiumYearly => 'Jährlich';

  @override
  String get premiumPerMonth => 'pro Monat';

  @override
  String get premiumPerYear => 'pro Jahr';

  @override
  String get premiumOneTimePurchase => 'Einmalkauf';

  @override
  String get premiumSave17 => '17 % sparen';

  @override
  String get premiumUpgradeNow => 'Jetzt upgraden';

  @override
  String get premiumBuyGift => 'Geschenk kaufen';

  @override
  String get premiumOneYearGift => '1 Jahr Geschenk';

  @override
  String get premiumOneMonthGift => '1 Monat Geschenk';

  @override
  String get premiumScrollPrompt =>
      'Scrolle nach unten, um alle Vorteile von Plutonium anzuzeigen';

  @override
  String get premiumFreeVsPlutonium => 'Kostenlos vs. Plutonium';

  @override
  String get premiumFreeColumn => 'Kostenlos';

  @override
  String get premiumGiftSectionTitle => 'Plutonium verschenken';

  @override
  String get premiumGiftSectionDescription =>
      'Teile das Plutonium-Erlebnis mit deinen Freunden, indem du ein Geschenk-Abonnement kaufst.';

  @override
  String get premiumGiftBannerOne =>
      'Du hast einen neuen Geschenkcode, der auf dich wartet!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Du hast $count neue Geschenkcodes, die auf dich warten!';
  }

  @override
  String get premiumViewGifts => 'Geschenke ansehen';

  @override
  String get premiumReadyToUpgrade => 'Bereit zum Upgrade?';

  @override
  String get premiumReadyToBuyGift => 'Möchtest du ein Geschenk kaufen?';

  @override
  String get premiumManageSubscription => 'Abonnement verwalten';

  @override
  String get premiumRedeemGiftCode => 'Geschenkcode einlösen';

  @override
  String get premiumGiftBadge => 'Geschenk';

  @override
  String get premiumCancelSubscriptionTitle => 'Abo kündigen?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Du behältst deine Vorteile bis zum nächsten Verlängerungsdatum. Danach hast du eine Übergangsfrist von 3 Tagen, um erneut zu abonnieren und deinen Abo-Verlauf zu behalten.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Abo kündigen';

  @override
  String get premiumPurchaseHistoryTitle => 'Kaufhistorie';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Deine letzten Rechnungen. Um die Zahlungsmethode für dein Abonnement zu ändern, füge eine hinzu oder wähle eine im Abrechnungsportal aus und lege sie als Standard fest.';

  @override
  String get premiumManagePaymentMethods => 'Zahlungsmethoden verwalten';

  @override
  String get premiumSelfServeRefundButton => 'Letzte Zahlung zurückerstatten';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Mit dem Kauf stimmst du den <terms>Nutzungsbedingungen</terms> und der <privacy>Datenschutzerklärung</privacy> zu.',
      'terms':
          'Mit dem Kauf stimmst du den <terms>Nutzungsbedingungen</terms> zu.',
      'other':
          'Mit dem Kauf stimmst du der <privacy>Datenschutzerklärung</privacy> zu.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Mit dem Kauf hast du den <terms>Nutzungsbedingungen</terms> und der <privacy>Datenschutzerklärung</privacy> zugestimmt.',
      'terms':
          'Mit dem Kauf hast du den <terms>Nutzungsbedingungen</terms> zugestimmt.',
      'other':
          'Mit dem Kauf hast du der <privacy>Datenschutzerklärung</privacy> zugestimmt.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Nutzungsbedingungen</terms> und <privacy>Datenschutzerklärung</privacy>',
      'terms': '<terms>Nutzungsbedingungen</terms>',
      'other': '<privacy>Datenschutzerklärung</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Aktiv bis zum $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Wird gekündigt';

  @override
  String premiumCancelsOn(String date) {
    return 'Wird am $date gekündigt. Die Vorteile bleiben bis dahin aktiv.';
  }

  @override
  String get premiumReactivateSubscription => 'Reaktivieren';

  @override
  String premiumGiftedUntil(String date) {
    return 'Geschenkt bis zum $date. Erneuert sich nicht automatisch.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Deine Geschenkzeit ist abgelaufen. Abonniere, um Plutonium weiterhin nutzen zu können.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Du wirst jetzt abgerechnet. Deine verbleibende Geschenkzeit wird nach deiner bezahlten Laufzeit hinzugefügt, damit nichts davon verloren geht.';

  @override
  String get premiumComparisonFeatureColumn => 'Funktion';

  @override
  String get premiumDisclaimerRefund =>
      'Rückerstattungen kannst du innerhalb von 3 Tagen nach Zahlung und einmal alle 30 Tage selbst anfordern. Die Rückerstattung eines Abos kündigt es. Käufer aus der EU/dem EWR verzichten beim Bezahlen auf ihr 14-tägiges Widerrufsrecht, um sofort auf Inhalte zugreifen zu können. Verwende den Rückerstattungsbutton in der App statt einer Rückbuchung. Rückbuchungen können deinen Account dauerhaft einschränken. Stripe wickelt Zahlungen sicher ab. Wir sehen niemals deine vollständige Kartennummer.';

  @override
  String get premiumTermsOfService => 'Nutzungsbedingungen';

  @override
  String get premiumPrivacyPolicy => 'Datenschutzerklärung';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Kauf konnte nicht gestartet werden';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Beim Starten des Bezahlvorgangs ist ein Fehler aufgetreten. Bitte versuche es gleich noch einmal.';

  @override
  String get premiumPlanUnavailable =>
      'Dieser Tarif ist nicht verfügbar. Kontaktiere den Support.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Dieser Tarif ist nicht verfügbar. Kontaktiere die Administratoren dieser Instanz.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Die Preise in dieser Version der App sind etwas höher, weil $percent jeder Zahlung in die Kosten für ihren Vertrieb gehen.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Zahlung abschließen';

  @override
  String get premiumCompletePaymentBody =>
      'Du wirst jetzt zu Stripe weitergeleitet, um die Zahlung abzuschließen. Kehre zu Fluxer zurück, sobald du fertig bist.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Zahlungsmethode auswählen';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Mit Pix automatisch bezahlen, um wiederkehrende Abbuchungen direkt von deinem brasilianischen Bankkonto zu autorisieren. Oder wähle Karte verwenden, um deine Kreditkarte auf dem nächsten Bildschirm von Stripe einzugeben.';

  @override
  String get premiumUsePix => 'Mit Pix bezahlen';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Zahle mit UPI, um ein RBI-konformes E-Mandat von deiner indischen Bank einzurichten. Oder wähle Karte verwenden, um deine Kreditkarte auf dem nächsten Bildschirm von Stripe einzugeben.';

  @override
  String get premiumUseUpi => 'UPI verwenden';

  @override
  String get premiumUseCard => 'Karte verwenden';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Das Abrechnungsportal konnte nicht geöffnet werden';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Beim Öffnen des Abrechnungsportals ist ein Fehler aufgetreten. Bitte versuche es gleich erneut.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Du hast bereits Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary beinhaltet bereits permanenten Zugang, daher ist kein wiederkehrendes Abo nötig. Du kannst trotzdem Geschenke für andere kaufen.';

  @override
  String get premiumExistingSubscriptionTitle => 'Abo ist bereits vorhanden';

  @override
  String get premiumExistingSubscriptionBody =>
      'Wir haben ein bestehendes Fluxer Plutonium-Abonnement für dieses Konto gefunden. Verwalte es im sicheren Abrechnungsportal, um Zahlungsdetails zu aktualisieren oder den Verlängerungsstatus zu überprüfen. Wenn du gerade bezahlt hast, warte eine Minute und öffne diese Seite erneut.';

  @override
  String get premiumPurchasesDisabledTitle => 'Käufe nicht verfügbar';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Käufe sind für dieses Konto deaktiviert. Kontaktiere $supportEmail, falls dies falsch aussieht.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Käufe sind für dieses Konto deaktiviert. Kontaktiere die Administratoren dieser Instanz, falls dies falsch aussieht.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Fordere dein Konto an, um Fluxer Plutonium zu kaufen.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Du musst deine E-Mail verifizieren, bevor du Fluxer Plutonium kaufen kannst.';

  @override
  String get premiumPerkCommunities => 'Communitys';

  @override
  String get premiumPerkMessageCharacterLimit => 'Nachrichten-Zeichenlimit';

  @override
  String get premiumPerkBookmarkedMessages => 'Nachrichten mit Lesezeichen';

  @override
  String get premiumPerkFileUploadSize => 'Dateigröße für Uploads';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Animierte Emojis verwenden';

  @override
  String get premiumPerkVideoQuality => 'Videoqualität';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Animierte Avatare und Profilbanner';

  @override
  String get premiumPerkEarlyAccess => 'Früher Zugriff auf neue Funktionen';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Bis zu 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly oder $yearly';
  }

  @override
  String get storePlutoniumMonthSuffix => '/Monat';

  @override
  String get storePlutoniumYearSuffix => '/Jahr';

  @override
  String get storePlutoniumPriceOr => 'oder';

  @override
  String get storePlutoniumEmojiTitle => 'Deine Emojis, überall';

  @override
  String get storePlutoniumEmojiBody =>
      'Verwende eigene Emojis und Sticker aus all deinen Communitys in jedem Chat und jeder Community, in der du bist.';

  @override
  String get storePlutoniumProfileTitle => 'Ein Profil, das auffällt';

  @override
  String get storePlutoniumProfileBody =>
      'Erhalte einen animierten Avatar und Banner, ein Abonnenten-Abzeichen, den gewünschten vierstelligen Tag nach deinem Benutzernamen* und ein separates Profil für jede Community.';

  @override
  String get storePlutoniumFilesTitle => 'Dateien bis zu 500 MB senden';

  @override
  String get storePlutoniumFilesBody =>
      'Teile Videos in voller Länge und große Dateien, ohne sie vorher zu verkleinern. Kostenlose Konten können bis zu 25 MB senden.';

  @override
  String get storePlutoniumStreamTitle => 'In 4K mit 60 FPS streamen';

  @override
  String get storePlutoniumStreamBody =>
      'Teile deinen Bildschirm oder deine Kamera in bis zu 4K bei 60 Bildern pro Sekunde. Kostenlose Konten streamen in bis zu 720p bei 30.';

  @override
  String get storePlutoniumStreamTitleIos => 'In höherer Qualität streamen';

  @override
  String get storePlutoniumStreamBodyIos =>
      'Teile deinen Bildschirm oder deine Kamera in der App in bis zu 1080p mit 60 Bildern pro Sekunde und in der Desktop-App in bis zu 4K mit 60. Kostenlose Accounts streamen in bis zu 720p mit 30.';

  @override
  String get storePlutoniumManageHeading => 'Dein Abonnement';

  @override
  String get storePlutoniumCompareTitle =>
      'Kostenlos und Plutonium vergleichen';

  @override
  String get storePlutoniumCompareMobileNote =>
      'Nicht alle dieser Funktionen sind in der mobilen App verfügbar. Einige sind nur auf dem Desktop verfügbar.';

  @override
  String get storePlutoniumNotAvailable => 'Nicht verfügbar';

  @override
  String get storePlutoniumAvailable => 'Verfügbar';

  @override
  String get storePlutoniumCompareTag =>
      'Wähle die 4-stellige Zahl nach deinem Benutzernamen*';

  @override
  String get storePlutoniumCompareProfile =>
      'Ein separates Profil für jede Community';

  @override
  String get storePlutoniumCompareBadge =>
      'Abonnenten-Abzeichen auf deinem Profil';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Gespeicherte Hintergründe für Videoanrufe';

  @override
  String get storePlutoniumCompareCommunities =>
      'Communitys, denen du beitreten kannst';

  @override
  String get storePlutoniumCompareCharacters =>
      'Zeichen in einer einzelnen Nachricht';

  @override
  String get storePlutoniumCompareBookmarks =>
      'Nachrichten, die du als Lesezeichen speichern kannst';

  @override
  String get storePlutoniumCompareUpload =>
      'Größte Datei, die du hochladen kannst';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'Medienobjekte, die du für später speichern kannst';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Animierte Emojis in Nachrichten verwenden';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Benutzerdefinierte Emojis und Sticker in jeder Community verwenden';

  @override
  String get storePlutoniumCompareVideo =>
      'Videoanruf- und Bildschirmfreigabe-Qualität';

  @override
  String get storePlutoniumCompareAvatar =>
      'Animierter Avatar und Profilbanner';

  @override
  String get storePlutoniumCompareEarlyAccess =>
      'Früher Zugriff auf neue Funktionen';

  @override
  String get storePlutoniumCompareThemes =>
      'Benutzerdefinierte Themes für die App';

  @override
  String get storePlutoniumVideoFree => 'Bis zu 720p bei 30 FPS';

  @override
  String get storePlutoniumVideoPlutonium => 'Bis zu 4K bei 60 FPS';

  @override
  String get storePlutoniumVideoPlutoniumIos =>
      'Bis zu 1080p bei 60 FPS in der App, bis zu 4K bei 60 FPS auf dem Desktop';

  @override
  String get storePlutoniumTagFootnote =>
      'Du kannst nur einen Tag wählen, den noch niemand mit demselben Benutzernamen hat. Bei Benutzernamen wird nicht zwischen Groß- und Kleinschreibung unterschieden, daher gelten Mina#4821 und mina#4821 als gleich. Der Tag #0000 ist Fluxer Visionary-Mitgliedern vorbehalten.';

  @override
  String get storePlutoniumTagFootnoteIos =>
      'Du kannst nur einen Tag wählen, den noch niemand mit demselben Benutzernamen hat. Bei Benutzernamen wird nicht zwischen Groß- und Kleinschreibung unterschieden, daher gelten Mina#4821 und mina#4821 als gleich.';

  @override
  String get storePlutoniumLearnVisionary => 'Mehr über Visionary erfahren.';

  @override
  String get storePlutoniumDonatePrompt =>
      'Möchtest du einfach nur die Open-Source-Entwicklung von Fluxer unterstützen? ';

  @override
  String get storePlutoniumDonateLink => 'Stattdessen spenden.';

  @override
  String get storePlutoniumHighlightsLead =>
      'Mit einem Abo unterstützt du Fluxer und schaltest frei';

  @override
  String get storePlutoniumHighlightEmoji =>
      'Benutzerdefinierte Emojis und Sticker in jedem Chat';

  @override
  String get storePlutoniumHighlightProfile =>
      'Animiertes Profil, Abzeichen und benutzerdefinierte 4-stellige Nummer';

  @override
  String get storePlutoniumHighlightFiles => 'Uploads bis zu 500 MB';

  @override
  String get storePlutoniumHighlightMessages =>
      'Nachrichten mit bis zu 4.000 Zeichen senden';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Ein separates Profil für jede Community';

  @override
  String get storePlutoniumHighlightsMore => 'Und mehr';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Verlängert sich automatisch über Google Play, bis du kündigst.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Verlängert sich automatisch über den App Store, bis du kündigst.';

  @override
  String get storePlutoniumAppleEula =>
      'Apples Standard-Nutzungsbedingungen (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Käufe wiederherstellen';

  @override
  String get storePlutoniumRestoreDone =>
      'Dein Plutonium-Abonnement wurde wiederhergestellt.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Für diesen Apple Account gibt es kein Plutonium-Abonnement, das wiederhergestellt werden kann.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Käufe konnten nicht wiederhergestellt werden. Versuche es gleich noch einmal.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Du hast bereits ein Fluxer Plutonium-Abonnement.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Der Apple Account auf diesem Gerät bezahlt Plutonium bereits für einen anderen Fluxer-Account.';

  @override
  String get storePlutoniumClaimFailedTitle =>
      'Plutonium wurde nicht hinzugefügt';

  @override
  String get storePlutoniumClaimFailedBody =>
      'Der App Store hat deinen Kauf bestätigt, aber Plutonium konnte diesem Account nicht hinzugefügt werden. Tippe auf „Käufe wiederherstellen“, um es erneut zu versuchen, oder kontaktiere den Support, wenn es weiterhin nicht funktioniert.';

  @override
  String storePlutoniumSavePercent(int percent) {
    return 'Spare $percent%';
  }

  @override
  String get storePlutoniumWaiting =>
      'Kauf erhalten. Plutonium wird hier angezeigt, sobald es aktiviert ist.';

  @override
  String get storePlutoniumApprovalPending =>
      'Dein Kauf wartet auf Genehmigung. Plutonium wird deinem Account hinzugefügt, sobald er genehmigt ist.';

  @override
  String get storePlutoniumLoadFailed =>
      'Plutonium-Tarife konnten nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get storePlutoniumRetry => 'Erneut versuchen';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary beinhaltet bereits dauerhaften Zugriff, daher ist kein wiederkehrendes Abonnement nötig.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Datenschutz-Dashboard';

  @override
  String get userSettingsNavAuthorizedApps => 'Autorisierte Apps';

  @override
  String get userSettingsNavBlockedUsers => 'Blockierte Nutzer';

  @override
  String get userSettingsNavLinkedDevices => 'Verknüpfte Geräte';

  @override
  String get userSettingsNavConnections => 'Verbindungen';

  @override
  String get userSettingsNavLookAndFeel => 'Darstellung';

  @override
  String get userSettingsNavAccessibility => 'Bedienungshilfen';

  @override
  String get userSettingsNavChat => 'Chat';

  @override
  String get userSettingsNavAudioAndVideo => 'Audio & Video';

  @override
  String get userSettingsNavShortcuts => 'Tastenkombinationen';

  @override
  String get audioAndVideoAudioSectionTitle => 'Audio';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Mikrofon, Lautsprecher und Sprachverarbeitung einrichten.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Lege die Qualität deiner Kamera und Bildschirmfreigabe fest.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Verhalten während des Anrufs';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Bestätigungsaufforderungen während Sprach- und Videoanrufen steuern.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Eingabegerät';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Ausgabegerät';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'Standard';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Lautsprecher verwenden';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Wenn ausgeschaltet, wird Audio über den Hörer oder angeschlossene Kopfhörer wiedergegeben.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Eingabelautstärke';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Ausgabelautstärke';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Sprachverarbeitung';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Fokussierter Sprachchat';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Empfohlen. Filtert dein Mikrofonsignal für klare Sprache.';

  @override
  String get audioAndVideoDirectInputLabel => 'Direkteingabe';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Sendet dein Audio unverändert. Am besten geeignet, wenn du externe Audiosoftware verwendest.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Benutzerdefiniert';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Jede Einstellung selbst anpassen: Rauschunterdrückung, Echokompensation und Verstärkung.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Rauschunterdrückung';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Keine';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Echo-Unterdrückung';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Automatische Lautstärkeregelung';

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
  String get audioAndVideoMicTestSectionTitle => 'Mikrofon-Test';

  @override
  String get audioAndVideoMicTestStartLabel => 'Mikrofontest starten';

  @override
  String get audioAndVideoMicTestStopLabel => 'Mikrofontest beenden';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Kamera spiegeln';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Kameraqualität';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Qualität der Bildschirmfreigabe';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Bildrate';

  @override
  String get audioAndVideoFrameRate15Label => '15 Bilder/Sek.';

  @override
  String get audioAndVideoFrameRate30Label => '30 Bilder/Sek.';

  @override
  String get audioAndVideoFrameRate60Label => '60 Bilder/Sek.';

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
      'Nicht fragen, wenn ich meine Kamera ausblende';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Nicht fragen, wenn ich meinen Bildschirm freigebe';

  @override
  String get userSettingsNavNotifications => 'Benachrichtigungen';

  @override
  String get notificationsGeneralSectionTitle => 'Allgemein';

  @override
  String get notificationsEnableNotificationsLabel =>
      'Benachrichtigungen aktivieren';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Benachrichtigungen erhalten, wenn du Nachrichten empfängst. Möglicherweise musst du Benachrichtigungen für $productName in deinen Geräteeinstellungen zulassen. Um Benachrichtigungen pro Kanal/Community zu steuern, öffne die Benachrichtigungseinstellungen über das Menü einer Community.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Desktop-Benachrichtigungen aktivieren';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Verwendet die Benachrichtigungszentrale des Betriebssystems. Für Benachrichtigungseinstellungen pro Kanal/Community klicke mit der rechten Maustaste auf ein Community-Symbol und öffne die Benachrichtigungseinstellungen.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Inaktivitäts-Timeout für Push-Benachrichtigungen';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName verhindert, dass Push-Benachrichtigungen an deine mobilen Geräte gesendet werden, während du an deinem Computer aktiv bist. Wähle aus, wie lange du am Desktop inaktiv sein musst, bevor du Push-Benachrichtigungen erhältst.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute Minute';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes Minuten';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Erwähnungspräferenz';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Erwähnungspräferenz für Antworten';

  @override
  String get notificationsMentionNoPreferenceName => 'Keine Präferenz';

  @override
  String get notificationsMentionNoPreferenceDescription =>
      'Absenderabsicht respektieren, keine Warnung beim Umschalten der @-Erwähnung';

  @override
  String get notificationsMentionPreferMentionName => '@-Erwähnung bevorzugen';

  @override
  String get notificationsMentionPreferMentionDescription =>
      'Dich in Antworten standardmäßig mit @ erwähnen und den Absender warnen, wenn er die Erwähnung deaktiviert';

  @override
  String get notificationsMentionPreferNoMentionName =>
      'Keine @-Erwähnungen bevorzugen';

  @override
  String get notificationsMentionPreferNoMentionDescription =>
      'Die @-Erwähnung in Antworten standardmäßig weglassen und den Absender warnen, wenn er sie aktiviert';

  @override
  String get notificationsTtsSectionTitle =>
      'Text-to-Speech-Benachrichtigungen';

  @override
  String get notificationsTtsEnableCommandLabel =>
      '/tts-Sprachwiedergabe aktivieren';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Lass /tts deine Nachricht vorlesen. Wenn du die Einstellung deaktivierst, werden diese Befehle als normaler Text angezeigt.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Wiedergabegeschwindigkeit anpassen in ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Bedienungshilfen';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Automatische Nachrichtenvorlesefunktion';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Wandelt eingehende Inhalte in Sprache um, unabhängig davon, ob sie von /tts stammen.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Jeder Kanal';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Jede eingehende Nachricht vorlesen lassen, egal welcher Kanal geöffnet ist.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Nur aktiver Kanal';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Liest nur den Kanal vor, den du gerade ansiehst. Die Vorlesefunktion folgt dir beim Wechsel zwischen Kanälen.';

  @override
  String get notificationsTtsModeNeverName => 'Nie automatisch';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Bleibe stumm, es sei denn, jemand führt /tts manuell aus.';

  @override
  String get notificationsTtsModeAriaLabel => 'Alle Nachrichten laut vorlesen';

  @override
  String get notificationsSoundsSectionTitle => 'Töne';

  @override
  String get notificationsMasterVolumeLabel => 'Gesamtlautstärke';

  @override
  String get notificationsMasterVolumeDescription =>
      'Legt die Lautstärke für alle Soundeffekte fest. Einzelne Sound-Einstellungen ignorieren dies.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Lautstärke auf Standard zurücksetzen';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Alle Benachrichtigungstöne deaktivieren';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Deine bestehenden Benachrichtigungston-Einstellungen bleiben erhalten.';

  @override
  String get notificationsShowMoreSoundEffects => 'Mehr Soundeffekte anzeigen';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Weniger Soundeffekte anzeigen';

  @override
  String get notificationsPreviewSound => 'Ton vorhören';

  @override
  String get notificationsPerSoundVolumeTitle => 'Lautstärke pro Ton';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Lege eigene Lautstärken für einzelne Töne fest. Töne ohne eigene Einstellung verwenden die Gesamtlautstärke.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Aktive benutzerdefinierte Lautstärkeüberschreibungen für Sounds: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Master folgen • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return '$label auf Gesamtlautstärke zurücksetzen';
  }

  @override
  String get notificationsResetAllOverrides =>
      'Alle Überschreibungen zurücksetzen';

  @override
  String notificationsMuteSound(String label) {
    return '$label stummschalten';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Stummschaltung von $label aufheben';
  }

  @override
  String get notificationsSoundMessage =>
      'Benachrichtigungen für Community-Nachrichten';

  @override
  String get notificationsSoundDirectMessage =>
      'Benachrichtigungen für Direktnachrichten';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Benachrichtigungen für Nachrichten im aktuellen Kanal';

  @override
  String get notificationsSoundMute => 'Im Sprachchat stummschalten';

  @override
  String get notificationsSoundUnmute => 'Stummschaltung aufheben';

  @override
  String get notificationsSoundDeaf => 'Ton im Sprachchat ausschalten';

  @override
  String get notificationsSoundUndeaf => 'Ton im Sprachchat einschalten';

  @override
  String get notificationsSoundUserJoin => 'Nutzer tritt Kanal bei';

  @override
  String get notificationsSoundUserLeave => 'Nutzer verlässt Kanal';

  @override
  String get notificationsSoundUserMove => 'Nutzer hat Kanal verschoben';

  @override
  String get notificationsSoundViewerJoin => 'Zuschauer tritt Stream bei';

  @override
  String get notificationsSoundViewerLeave => 'Zuschauer verlässt Stream';

  @override
  String get notificationsSoundVoiceDisconnect => 'Sprachanruf getrennt';

  @override
  String get notificationsSoundIncomingRing => 'Eingehender Anruf';

  @override
  String get notificationsSoundCameraOn => 'Kamera an';

  @override
  String get notificationsSoundCameraOff => 'Kamera aus';

  @override
  String get notificationsSoundScreenShareStart => 'Bildschirmfreigabe starten';

  @override
  String get notificationsSoundScreenShareStop => 'Bildschirmfreigabe beenden';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Push-Benachrichtigungszeitlimit konnte nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Aktualisierung der Erwähnungseinstellungen fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get notificationsPermissionDeniedTitle =>
      'Benachrichtigungen blockiert';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Benachrichtigungen konnten nicht aktiviert werden. Erlaube Benachrichtigungsberechtigungen, um fortzufahren.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Push-Anbieter';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Distributor';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Nicht ausgewählt';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Distributor auswählen';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Push-Distributor ändern';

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
  String get notificationsPushDeliveryRelayLabel => 'Fluxer-Push-Relay';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Aktiv';

  @override
  String get notificationsPushDeliveryRelayOff => 'Aus';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Nicht verwendet';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Relais für Push-Benachrichtigungen';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider liefert Push-Benachrichtigungen nur über den eigenen Dienst aus, daher laufen Pushes für dieses Gerät über das Fluxer-Relais.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Fluxer-Push-Relais verwenden';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Wenn du das ausschaltest, wird die Push-Registrierung dieses Geräts entfernt, sodass es keine Push-Benachrichtigungen mehr erhält.';

  @override
  String get pushRelayConsentTitle => 'Relais für Push-Benachrichtigungen';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider liefert Push-Benachrichtigungen nur über den eigenen Dienst aus, daher laufen Pushes für dieses Gerät über das Fluxer-Relais.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Stimme dem ';

  @override
  String get pushRelayConsentNoticeLink => 'Datenschutzhinweis zum Push-Relais';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' zu, um Push-Benachrichtigungen auf diesem Gerät zu aktivieren. Du musst nur einmal pro Gerät zustimmen.';

  @override
  String get pushRelayConsentAgree => 'Zustimmen und fortfahren';

  @override
  String get pushRelayConsentDecline => 'Später';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Sprache & Uhrzeit';

  @override
  String get languageAndTimeLanguageSectionTitle =>
      'Sprache der Benutzeroberfläche';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Wähle die Sprache, die in der gesamten App verwendet wird';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Zeitformat';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Wähle aus, wie Uhrzeiten in der App angezeigt werden';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Zeitanzeige auswählen';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automatisch';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-Stunden-Format';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-Stunden-Format';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Zeitformat der App-Sprache: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Zeitformat des Systems: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Systemeinstellungen für das Zeitformat verwenden';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Zeitformat konnte nicht aktualisiert werden';

  @override
  String get userSettingsNavDefaultApps => 'Standard-Apps';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Webbrowser';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Wähle, welcher Browser geöffnet wird, wenn du auf einen Link tippst.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Wenn eine App für eine Website installiert ist, werden Links zuerst in dieser App geöffnet.';

  @override
  String get defaultAppsWebBrowserInApp => 'In-App-Browser';

  @override
  String get defaultAppsWebBrowserExternal => 'Externer Browser';

  @override
  String get userSettingsNavAppIcon => 'App-Symbol';

  @override
  String get appIconSectionTitle => 'App-Symbol';

  @override
  String get appIconSectionDescription =>
      'Wähle aus, welches Symbol auf deinem Startbildschirm angezeigt wird.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Wähle aus, welches Symbol auf deinem Startbildschirm erscheint. Beim Ändern des Symbols wird die App neu gestartet.';

  @override
  String get appIconAndroidChangeTitle => 'App-Symbol ändern?';

  @override
  String appIconAndroidChangeDescription(String productName) {
    return '$productName will restart to apply the new home screen icon.';
  }

  @override
  String get appIconAndroidChangeConfirm => 'Symbol ändern';

  @override
  String get appIconOptionDefault => 'Standard';

  @override
  String get appIconOptionStarfield => 'Sternenfeld';

  @override
  String get appIconOptionSweden => 'Schweden';

  @override
  String get appIconOptionGreyscale => 'Graustufen';

  @override
  String get appIconOptionRainbow => 'Regenbogen';

  @override
  String get appIconOptionWaves => 'Wellen';

  @override
  String get appIconOptionChromaticAberration => 'Chromatische Aberration';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalistisch';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Graustufen brutalistisch';

  @override
  String get appIconUnsupported =>
      'Das Ändern des App-Symbols ist auf diesem Gerät nicht verfügbar.';

  @override
  String get userSettingsNavAdvanced => 'Erweitert';

  @override
  String get advancedPerformanceReportingTitle => 'Leistungsberichte';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Share crash and performance data to help fix bugs in this app. This is off by default.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Absturz- und Leistungsberichte senden';

  @override
  String get advancedCrashReportingDescription =>
      'Reports go to the error tracker this build was set up with, even when you\'re signed in to another instance. They\'re linked to a random ID for this install and don\'t include your account ID, instance names or message content.';

  @override
  String get observabilityReportingConsentTitle => 'Hilf, Abstürze zu beheben';

  @override
  String get observabilityReportingConsentSubtitle =>
      'The app closed unexpectedly. Sending a crash report helps us find and fix the problem faster.';

  @override
  String get observabilityReportingConsentBody =>
      'Reports include crash logs, errors, performance data, network request timings and the screens and taps that led up to a problem, linked to a random ID for this install. They never include message content, and they go only to the error tracker this build was set up with. You can turn this off at any time.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Um dies später zu aktivieren, öffne Einstellungen → Erweitert → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Absturzberichte senden';

  @override
  String get observabilityReportingConsentDecline => 'Nicht mehr fragen';

  @override
  String get observabilityReportingConsentNotNow => 'Später';

  @override
  String get advancedSettingsConfigure => 'Konfigurieren';

  @override
  String get advancedSettingsCategoryPrivacy => 'Datenschutz';

  @override
  String get advancedSettingsCategoryAppearance => 'Erscheinungsbild';

  @override
  String get advancedSettingsCategoryAccessibility => 'Bedienungshilfen';

  @override
  String get advancedSettingsCategoryChat => 'Chat';

  @override
  String get advancedSettingsCategoryMedia => 'Medien';

  @override
  String get advancedSettingsCategoryVoice => 'Sprachanruf';

  @override
  String get advancedSettingsCategoryDeveloper => 'Entwickler';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Textauswahl aktivieren';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Erlaubt die Textauswahl in der App';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Video-Vorschau für die Zeitleiste aktivieren';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Vorschaubild oder aktuelles Einzelbild beim Spulen im Video';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Haptisches Feedback';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Vibrationsfeedback für Tippen und Aktionen. Wird nicht geräteübergreifend synchronisiert.';

  @override
  String get advancedSettingShowNekoLabel => 'Neko anzeigen';

  @override
  String get advancedSettingShowNekoDescription =>
      'Neko-Katze, die deinem Mauszeiger folgt';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Neko in deiner Chat-Eingabe anzeigen';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Splash-Zoom-Animation';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Das Logo beim Verlassen des Startbildschirms verkleinern';

  @override
  String get advancedSettingSplashQuotesLabel =>
      'Zitate auf dem Startbildschirm';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Zeigt ein zufälliges Zitat auf dem Startbildschirm. Wird nicht zwischen Geräten synchronisiert.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Tastaturhinweise';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Tastenkombinationshinweise in Tooltips anzeigen';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Favoriten aktivieren';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Favoriten in der gesamten App anzeigen';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Verhalten beim Beitreten von Sprachkanälen';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Bestätigung oder Doppelklick zum Beitreten zu einem Sprachkanal in der Community';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Doppelklick zum Beitreten von Sprachkanälen erforderlich';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Vor Beitritt zu Sprachkanälen bestätigen';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'GIFs nach Auswahl automatisch senden';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'GIFs aus der Auswahl ohne Bestätigung automatisch senden';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'GIF-Favoriten als gespeicherte Medien sichern';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'Auswählen, wie mit Stern markierte GIF-Favoriten gespeichert werden';

  @override
  String get advancedSettingMediaButtonsLabel => 'Medien-Buttons';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Passe an, welche Schaltflächen und Anzeigen auf Medienanhängen und -einbettungen angezeigt werden';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Anhänge vor dem Senden hochladen';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Beginne mit dem Hochladen von Anhängen, sobald diese zum Nachrichtenfeld hinzugefügt wurden';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Tracking-Parameter aus URLs entfernen';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Tracking-Parameter automatisch aus URLs in deinen gesendeten Nachrichten entfernen';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Allen externen Links vertrauen';

  @override
  String get advancedSettingSearchEnginesLabel => 'Suchmaschinen';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Suchmaschinen konfigurieren, die bei der Auswahl von Text verwendet werden';

  @override
  String get advancedSettingTranslatorsLabel => 'Übersetzer';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Konfiguriere die verwendeten Übersetzungsdienste für den ausgewählten Text';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Bilderrückwärtssuche';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Anbieter für die Bilderrückwärtssuche';

  @override
  String get advancedSettingMessageActionBarLabel =>
      'Nachrichten-Aktionsleiste';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Die Aktionsleiste anpassen, die beim Bewegen des Mauszeigers über Nachrichten angezeigt wird';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Ausdrucksvervollständigung';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Wähle aus, was angezeigt wird, wenn du einen Doppelpunkt im Nachrichtenfeld eingibst';

  @override
  String get advancedSettingInputButtonsLabel =>
      'Schaltflächen für die Nachrichteneingabe';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Wähle aus, welche Schaltflächen im Eingabefeld für Nachrichten angezeigt werden sollen';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Beim Senden einer Nachricht nach unten scrollen';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Wähle, wie sich der Chat nach dem Senden einer Nachricht bewegt';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Bestätigung für \"Alle als gelesen markieren\" überspringen';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Alle ungelesenen Posteingangskanäle sofort als gelesen markieren, ohne Bestätigung';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Stummgeschaltete Kanäle standardmäßig ausblenden';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Stummgeschaltete Kanäle in den Community-Seitenleisten ausblenden';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'GIF-Indikator anzeigen';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Ablaufanzeige für Anhänge zeigen';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Löschen-Button anzeigen';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Download-Button anzeigen';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Favoriten-Button anzeigen';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Schaltfläche „Einbettungen unterdrücken“ anzeigen';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Nachrichten-Aktionsleiste anzeigen';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Nur die Schaltfläche \"Mehr\" anzeigen';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'Schnelle Reaktionen anzeigen';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Umschalttaste zum Erweitern aktivieren';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Standard-Emojis in der Ausdrucksvervollständigung anzeigen';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Eigene Emojis in der Ausdrucksvervollständigung anzeigen';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Sticker in der Ausdrucks-Autovervollständigung anzeigen';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'Gespeicherte Medien in der Ausdrucksvervollständigung anzeigen';

  @override
  String get advancedSettingShowGifsButtonLabel => 'GIF-Schaltfläche anzeigen';

  @override
  String get advancedSettingShowMediaButtonLabel => 'Medien-Button anzeigen';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Sticker-Button anzeigen';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Emoji-Taste anzeigen';

  @override
  String get advancedSettingShowSendButtonLabel => 'Senden-Button anzeigen';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Benachrichtigungen für neue Geräte anzeigen';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Bei neuen Audiogeräten nachfragen';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Verbindungslautstärkeregelung';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Lautstärkeregler für einzelne Geräte der Teilnehmer in Sprachchat-Menüs anzeigen';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Verhalten der Bildschirmfreigabe-Vorschau';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Vorschau-, Popout- und Stream-Thumbnail-Verhalten';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Codec für Bildschirmfreigabe';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Videocodec für Bildschirmfreigabe';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automatisch (empfohlen)';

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
      'Bildschirmfreigabe-Vorschau im Hintergrund pausieren';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Vorschaubild meines Streams ausblenden';

  @override
  String get advancedSettingDeveloperModeLabel => 'Entwicklermodus aktivieren';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Entwicklermodus aktivieren';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'Standardsuchmaschine';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Wähle, welche Suchmaschine standardmäßig verwendet wird, wenn du ausgewählten Text suchst.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Integrierte Suchmaschinen';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Integrierte Suchmaschinen aktivieren oder deaktivieren. Aktivierte Suchmaschinen erscheinen im Kontextmenü der Nachricht, wenn Text ausgewählt ist.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Benutzerdefinierte Suchmaschinen';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Füge eigene Suchmaschinen mit einem benutzerdefinierten URL-Muster hinzu. Verwende „$query“ als Platzhalter für den Suchtext.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Suchmaschine hinzufügen';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Aktiviere mindestens eine Suchmaschine unten.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Suchmaschine entfernen';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Standard-Übersetzer';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Wähle, welcher Übersetzer standardmäßig verwendet wird, wenn du ausgewählten Text übersetzt.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Integrierte Übersetzer';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Integrierte Übersetzer aktivieren oder deaktivieren. Aktivierte Übersetzer erscheinen im Nachrichten-Kontextmenü, wenn Text ausgewählt ist.';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'Benutzerdefinierte Übersetzer';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Füge eigene Übersetzer mit einem benutzerdefinierten URL-Muster hinzu. Verwende „$query“ als Platzhalter für den zu übersetzenden Text.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Übersetzer hinzufügen';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Aktiviere mindestens einen Übersetzer unten.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Übersetzer entfernen';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Standard-Rückwärtssuche für Bilder';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Wähle, welcher Dienst standardmäßig für die Bilderrückwärtssuche verwendet wird.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Integrierte Bilderrückwärtssuche';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Integrierte Anbieter für die Bilderrückwärtssuche aktivieren oder deaktivieren. Aktivierte Anbieter erscheinen in den Optionen von Bildern.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Benutzerdefinierte Bilderrückwärtssuche';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Füge eigene Anbieter für die umgekehrte Bildersuche mit einem benutzerdefinierten URL-Muster hinzu. Verwende \'$url\' als Platzhalter für die Bild-URL.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Rückwärtssuche für Bilder hinzufügen';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Mit $engine suchen';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Mit $engine übersetzen';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Aktiviere unten mindestens einen Anbieter für die Bilderrückwärtssuche.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Bilderrückwärtssuche entfernen';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Suchmaschine hinzufügen';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Suchmaschine bearbeiten';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Übersetzungsanbieter hinzufügen';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Übersetzungsanbieter bearbeiten';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Suchmaschine für die Bilderrückwärtssuche hinzufügen';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Suchmaschine für die Bilderrückwärtssuche bearbeiten';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Name';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL-Muster';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Meine Suchmaschine';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Mein Übersetzer';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Meine Bilderrückwärtssuche';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Gib \'$query\' ein, wo der Suchtext eingefügt werden soll.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Verwende „$query“, wo der zu übersetzende Text eingefügt werden soll.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Verwende \'$url\', um die Bild-URL einzufügen.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired =>
      'Name ist erforderlich.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'URL-Muster ist erforderlich.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Das URL-Muster muss den Platzhalter „$query“ enthalten.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Das URL-Muster muss den Platzhalter \"$url\" enthalten.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Das URL-Muster muss eine gültige URL sein.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Hinzufügen';

  @override
  String get advancedSettingEditSearchProviderAction => 'Bearbeiten';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Entfernen';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Möchtest du $engineName wirklich entfernen?';
  }

  @override
  String get userSettingsNavApplications => 'Anwendungen';

  @override
  String get userSettingsNavAppLogs => 'App-Protokolle';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Datenschutzerklärung der Fluxer-App';

  @override
  String get userSettingsTitle => 'Einstellungen';

  @override
  String get userSettingsCopyAppInfo => 'App-Infos kopieren';

  @override
  String get userSettingsNavDeveloperTools => 'Entwicklertools';

  @override
  String get userSettingsNavLimitsConfig => 'Limits-Konfiguration';

  @override
  String get userSettingsNavFeatureFlags => 'Feature Flags';

  @override
  String get userSettingsNavHelp => 'Hilfe und Support';

  @override
  String get userSettingsNavWhatsNew => 'Neuigkeiten';

  @override
  String get userSettingsJoinFluxerLabs => 'Fluxer Labs beitreten';

  @override
  String get userSettingsGiveFeedback => 'Feedback geben';

  @override
  String get userSettingsNavAppLicenses => 'App-Lizenzen';

  @override
  String get userSettingsAppLicensesDescription =>
      'Open-Source-Software, die von dieser App verwendet wird. Diese App wurde mit Flutter erstellt.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'App-Lizenzen konnten nicht geladen werden.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lizenzen',
      one: '$count Lizenz',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Abmelden';

  @override
  String get userSettingsLogOutConfirmTitle => 'Abmelden?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Du kannst dich jederzeit wieder anmelden.';

  @override
  String get quickSwitcherTabSearch => 'Suchen';

  @override
  String get quickSwitcherTabFriends => 'Freunde';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Nach Kanälen, Personen oder Communitys suchen';

  @override
  String get quickSwitcherSearchFriends => 'Freunde suchen';

  @override
  String get quickSwitcherNoMatchesFound => 'Keine Treffer gefunden';

  @override
  String get quickSwitcherEmptyHint =>
      'Versuch einen anderen Namen oder nutze die Präfixe @ / # / ! / *, um die Ergebnisse zu filtern.';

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
  String get quickSwitcherSectionPeople => 'Personen';

  @override
  String get quickSwitcherSectionGroupMessages => 'Gruppenchats';

  @override
  String get quickSwitcherSectionTextChannels => 'Textkanäle';

  @override
  String get quickSwitcherSectionThreads => 'Threads';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Sprachkanäle';

  @override
  String get quickSwitcherSectionCommunities => 'Communitys';

  @override
  String get quickSwitcherSectionSettings => 'Einstellungen';

  @override
  String get quickSwitcherHomeLabel => 'Startseite';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Direktnachrichten';

  @override
  String get quickSwitcherFavoritesLabel => 'Favoriten';

  @override
  String get quickSwitcherUserSettingsLabel => 'Benutzereinstellungen';

  @override
  String get quickSwitcherNotificationsLabel => 'Benachrichtigungen';

  @override
  String get quickSwitcherBookmarksLabel => 'Lesezeichen';

  @override
  String get savedMessagesEmptyTitle => 'Keine Lesezeichen';

  @override
  String get savedMessagesEmptyBody =>
      'Nachrichten als Lesezeichen speichern, um sie später wiederzufinden.';

  @override
  String get savedMessagesEndBody => 'Hier gibt es nichts weiter zu sehen.';

  @override
  String get savedMessagesRemoveTooltip => 'Lesezeichen entfernen';

  @override
  String get savedMessagesAddedToast => 'Zu Lesezeichen hinzugefügt';

  @override
  String get savedMessagesRemovedToast => 'Aus Lesezeichen entfernt';

  @override
  String get quickSwitcherMentionsLabel => 'Erwähnungen';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Noch keine Freunde';

  @override
  String get quickSwitcherFriendsEmptyHint =>
      'Füge einen Freund hinzu, um loszulegen.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Keine Freunde entsprechen der Suche';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Anderen Namen versuchen.';

  @override
  String get quickSwitcherSearchAliasUser => 'Benutzer';

  @override
  String get quickSwitcherSearchAliasYou => 'Du';

  @override
  String get quickSwitcherSearchAliasDm => 'DM';

  @override
  String get quickSwitcherSearchAliasDms => 'DMs';

  @override
  String get quickSwitcherSearchAliasMessages => 'Nachrichten';

  @override
  String get quickSwitcherSearchAliasFav => 'Favoriten';

  @override
  String get quickSwitcherSearchAliasStarred => 'Markiert';

  @override
  String get quickSwitcherSearchAliasInbox => 'Posteingang';

  @override
  String get quickSwitcherSearchAliasSaved => 'Gespeichert';

  @override
  String get uiClose => 'Schließen';

  @override
  String get chatJumpToBottom => 'Zum Ende springen';

  @override
  String get chatUnreadDividerNew => 'Neu';

  @override
  String get uiConfirm => 'Bestätigen';

  @override
  String get uiUnderstood => 'Verstanden';

  @override
  String get uiLoading => 'Lädt';

  @override
  String get uiSearch => 'Suchen';

  @override
  String get uiStartCall => 'Anruf starten';

  @override
  String get uiStartVideoCall => 'Videoanruf starten';

  @override
  String get uiPlay => 'Wiedergabe';

  @override
  String get uiPause => 'Pause';

  @override
  String get uiDownload => 'Herunterladen';

  @override
  String get uiMoreActions => 'Weitere Aktionen';

  @override
  String get uiUnsavedChanges => 'Ungespeicherte Änderungen';

  @override
  String get uiReset => 'Zurücksetzen';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Farbwähler öffnen';

  @override
  String get uiSelectPlaceholder => 'Auswählen';

  @override
  String get uiSearchPlaceholder => 'Suchen';

  @override
  String get uiNoOptionsFound => 'Keine Optionen gefunden';

  @override
  String get uiDismissNotification => 'Benachrichtigung schließen';

  @override
  String get uiColorPickerTitle => 'Farbauswahl';

  @override
  String get mentionConfirmTitle => 'Alle erwähnen?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Dies benachrichtigt $count Mitglieder. Fortfahren?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Dies benachrichtigt $count Mitglieder, die online sind. Fortfahren?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Dies benachrichtigt $count Mitglieder mit der Rolle $roleName. Fortfahren?';
  }

  @override
  String get mentionConfirmButton => 'Erwähnen';

  @override
  String get composerEmojiUnavailable =>
      'Dieses Emoji kannst du hier nicht verwenden.';

  @override
  String get instanceUrlLabel => 'Instanz-URL';

  @override
  String get instanceUrlPlaceholder => 'chat.example.org';

  @override
  String get instanceUrlHelper =>
      'Enter the exact address of the instance you want to use, such as chat.example.org or 203.0.113.5:8443.';

  @override
  String get resetToDefaultInstance => 'Reset to default instance';

  @override
  String get instanceConnect => 'Verbinden';

  @override
  String get instanceConnecting => 'Verbindung wird hergestellt …';

  @override
  String get instanceConnectFailed => 'Verbindung zur Instanz fehlgeschlagen';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Verbindung zu $domain konnte nicht hergestellt werden. Versuche es noch einmal.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Die Konfiguration dieser Instanz konnte nicht gelesen werden. Überprüfe die Adresse und versuche es erneut.';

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
      'Diese Instanz kann nicht verwendet werden';

  @override
  String get instanceCompatibilityRetry => 'Erneut versuchen';

  @override
  String get instanceCompatibilityUpdateApp => 'App aktualisieren';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Auf der Statusseite findest du Neuigkeiten.';

  @override
  String get instanceCompatibilityStatusPageLink => 'Statusseite';

  @override
  String get recentInstances => 'Kürzliche Instanzen';

  @override
  String removeRecentInstance(String domain) {
    return '$domain aus kürzlichen Instanzen entfernen';
  }

  @override
  String get instanceSheetTitle => 'Mit Instanz verbinden';

  @override
  String get changeInstance => 'Ändern';

  @override
  String get instanceConnectionRequired =>
      'Verbinde dich mit der Instanz, um dich anzumelden';

  @override
  String get guildNavbarDirectMessages => 'Direktnachrichten';

  @override
  String get guildNavbarExploreDiscoverableCommunities =>
      'Communitys entdecken';

  @override
  String get discoveryExplore => 'Entdecken';

  @override
  String get discoveryExplorePublicCommunities =>
      'Öffentliche Communitys entdecken';

  @override
  String get discoveryListingSubheading =>
      'Möchtest du deine Community hier auflisten? Bewirb dich, wenn du die Anforderungen in den Einstellungen deiner Community > Entdecken erfüllst.';

  @override
  String get discoverySearchCommunities => 'Communitys suchen';

  @override
  String get discoveryFilterByLanguage => 'Nach Sprache filtern';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Alle Sprachen';

  @override
  String get discoveryAllCategories => 'Alle';

  @override
  String get discoveryCategoryGaming => 'Gaming';

  @override
  String get discoveryCategoryMusic => 'Musik';

  @override
  String get discoveryCategoryEntertainment => 'Unterhaltung';

  @override
  String get discoveryCategoryEducation => 'Bildung';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Wissenschaft & Technik';

  @override
  String get discoveryCategoryContentCreator => 'Content Creator';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime & Manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Filme & TV';

  @override
  String get discoveryCategoryOther => 'Sonstiges';

  @override
  String get discoveryNoCommunitiesMatch => 'Keine Communitys gefunden.';

  @override
  String get discoveryJoinCommunity => 'Community beitreten';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Beigetreten';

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
      other: '$countString Mitglieder',
      one: '$countString Mitglied',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Keine Beschreibung.';

  @override
  String get discoveryCommunities => 'Communitys';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Dieser Community konnte nicht beigetreten werden';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Es ist ein Fehler aufgetreten. Bitte versuche es gleich erneut.';

  @override
  String get discoveryJoinErrorFullTitle => 'Diese Community ist voll';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Diese Community hat ihre Mitgliederbegrenzung erreicht, daher kannst du ihr im Moment nicht beitreten.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Du bist der maximalen Anzahl an Communitys beigetreten';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Du bist der maximalen Anzahl von Communitys beigetreten. Verlasse eine und versuche es erneut.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Du kannst dieser Community nicht beitreten';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Du wurdest aus dieser Community ausgeschlossen.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Diese Community ist nicht mehr verfügbar';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Sie ist möglicherweise nicht mehr unter „Entdecken“ aufgeführt oder hat neue Beitritte deaktiviert. Aktualisiere die Seite, dann wird sie nicht mehr angezeigt.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Du bist zu schnell';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Bitte warte einen Moment und versuche es erneut.';

  @override
  String get guildNavbarAddCommunity => 'Community hinzufügen';

  @override
  String get guildNavbarHelp => 'Hilfe';

  @override
  String get scrollIndicatorNew => 'Neu';

  @override
  String get scrollIndicatorNewMessages => 'Neue Nachrichten';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return '$folderName einklappen';
  }

  @override
  String get guildNavbarGuildSelected => 'ausgewählt';

  @override
  String get guildNavbarGuildUnread => 'ungelesen';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Erwähnungen',
      one: '$count Erwähnung',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'stummgeschaltet';

  @override
  String get authShowPassword => 'Passwort anzeigen';

  @override
  String get authHidePassword => 'Passwort ausblenden';

  @override
  String get authCheckStillWorking => 'Wird noch bearbeitet…';

  @override
  String get authVerificationFailed =>
      'Verifizierung konnte nicht abgeschlossen werden. Versuche es erneut.';

  @override
  String get chatLoadingMessages => 'Nachrichten werden geladen';

  @override
  String get friendsMessageFriend => 'Nachricht';

  @override
  String get friendsFriendActions => 'Aktionen für Freunde';

  @override
  String get friendsAcceptRequest => 'Freundschaftsanfrage annehmen';

  @override
  String get friendsDeclineRequest => 'Freundschaftsanfrage ablehnen';

  @override
  String get friendsCancelRequest => 'Freundschaftsanfrage zurückziehen';

  @override
  String get friendsOpenInbox => 'Posteingang';

  @override
  String get friendsPageTitle => 'Meine Freunde';

  @override
  String get friendsActiveNowTitle => 'Jetzt aktiv';

  @override
  String get friendsActiveNowEmptyTitle => 'Gerade ist es ruhig hier …';

  @override
  String get friendsActiveNowEmptyBody =>
      'Wenn Freunde in Sprachkanälen aktiv sind, wird ihre Aktivität hier angezeigt.';

  @override
  String get friendsTabOnline => 'Online';

  @override
  String get friendsTabAll => 'Alle';

  @override
  String get friendsTabPending => 'Ausstehend';

  @override
  String get friendsTabBlocked => 'Blockiert';

  @override
  String get friendsSearchOnline => 'Online-Freunde suchen';

  @override
  String get friendsSearchAll => 'Freunde suchen';

  @override
  String get friendsSearchPending => 'Ausstehende Anfragen suchen';

  @override
  String get friendsSearchBlocked => 'Blockierte Nutzer durchsuchen';

  @override
  String get friendsEmptySearchTitle => 'Keine Freunde entsprechen der Suche';

  @override
  String get friendsEmptySearchBody =>
      'Versuch einen anderen Namen oder überprüf die Schreibweise.';

  @override
  String get friendsEmptyOnlineTitle => 'Keine Freunde online';

  @override
  String get friendsEmptyOnlineBody =>
      'Wenn sie online sind, erscheinen sie hier.';

  @override
  String get friendsEmptyAllTitle => 'Noch keine Freunde';

  @override
  String get friendsEmptyAllBody =>
      'Wo wir hingehen, brauchen wir mehr Freunde.';

  @override
  String get friendsEmptyPendingTitle => 'Keine ausstehenden Anfragen';

  @override
  String get friendsEmptyPendingBody =>
      'Ausstehende Freundschaftsanfragen werden hier angezeigt.';

  @override
  String get friendsEmptyBlockedBody => 'Du hast niemanden blockiert.';

  @override
  String get friendsOutgoingStatus => 'Ausgehende Freundschaftsanfrage';

  @override
  String get friendsBlockedStatus => 'Blockiert';

  @override
  String get profileRemoveFriend => 'Freund entfernen';

  @override
  String get profileUnblockUser => 'Blockierung des Nutzers aufheben';

  @override
  String get profileAcceptFriendRequest => 'Freundschaftsanfrage annehmen';

  @override
  String get profileCancelFriendRequest => 'Freundschaftsanfrage zurückziehen';

  @override
  String get profileSendFriendRequest => 'Freund hinzufügen';

  @override
  String get accountOverflowMenu => 'Kontooptionen';

  @override
  String get navHome => 'Startseite';

  @override
  String get navNotifications => 'Benachrichtigungen';

  @override
  String get navYou => 'Du';

  @override
  String get guildFolderSettingsTitle => 'Ordnereinstellungen';

  @override
  String get guildFolderNameLabel => 'Ordnername';

  @override
  String get guildFolderColorLabel => 'Ordnerfarbe';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Symbol anzeigen, wenn eingeklappt';

  @override
  String get guildFolderIconLabel => 'Ordnersymbol';

  @override
  String get guildFolderDelete => 'Ordner löschen';

  @override
  String get guildFolderIconFolder => 'Ordner';

  @override
  String get guildFolderIconStar => 'Stern';

  @override
  String get guildFolderIconHeart => 'Herz';

  @override
  String get guildFolderIconBookmark => 'Lesezeichen';

  @override
  String get guildFolderIconGameController => 'Gamecontroller';

  @override
  String get guildFolderIconShield => 'Schild';

  @override
  String get guildFolderIconMusicNote => 'Musiknote';

  @override
  String get guildFolderMarkAsRead => 'Ordner als gelesen markieren';

  @override
  String get guildBulkMuteCommunities => 'Communitys stummschalten';

  @override
  String get guildBulkUnmuteCommunities =>
      'Stummschaltung der Communitys aufheben';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Benachrichtigungseinstellungen für die Community';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Datenschutzeinstellungen der Community';

  @override
  String get guildBulkAllowEveryoneAndHere => '@everyone und @here erlauben';

  @override
  String get guildBulkAllowRoleMentions => 'Rollen-Erwähnungen zulassen';

  @override
  String get guildBulkEnableMobilePush =>
      'Mobile Push-Benachrichtigungen aktivieren';

  @override
  String get guildBulkDisableMobilePush =>
      'Mobile Push-Benachrichtigungen deaktivieren';

  @override
  String get guildBulkAllowDirectMessages => 'Direktnachrichten erlauben';

  @override
  String get guildBulkBlockDirectMessages => 'Direktnachrichten blockieren';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Direktnachrichten von Bots zulassen';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Direktnachrichten von Bots blockieren';

  @override
  String get guildNavbarGroupDm => 'Gruppen-DM';

  @override
  String get guildNavbarCreateChannel => 'Kanal erstellen';

  @override
  String get guildNavbarChannelType => 'Kanaltyp';

  @override
  String get guildNavbarTextChannel => 'Textkanal';

  @override
  String get guildNavbarTextChannelDescription =>
      'Nachrichten, Bilder, GIFs und Emojis senden';

  @override
  String get guildNavbarVoiceChannel => 'Sprachkanal';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Gemeinsam per Sprache, Video und Bildschirmfreigabe abhängen';

  @override
  String get guildNavbarLinkChannel => 'Kanal verknüpfen';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Schneller Zugriff auf eine externe Website oder Ressource';

  @override
  String get guildNavbarNameLabel => 'Name';

  @override
  String get guildNavbarNewChannelHint => 'neuer-kanal';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Kanaltyp auswählen';

  @override
  String get guildNavbarPrivateChannel => 'Privater Kanal';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Nur ausgewählte Mitglieder und Rollen können diesen Kanal sehen.';

  @override
  String get guildNavbarAddMembersOrRoles =>
      'Mitglieder oder Rollen hinzufügen';

  @override
  String get guildNavbarAddMembersOrRolesHint =>
      'Mitglieder oder Rollen suchen';

  @override
  String get guildNavbarCreateCategory => 'Kategorie erstellen';

  @override
  String get guildNavbarNewCategoryHint => 'Neue Kategorie';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Freunde zu $communityName einladen';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Empfänger gelangen zu #$channelName';
  }

  @override
  String get guildNavbarSearchFriends => 'Freunde suchen';

  @override
  String get guildNavbarNoFriendsYet => 'Noch keine Freunde';

  @override
  String get guildNavbarNoResults => 'Keine Ergebnisse';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Oder sende einen Einladungslink an einen Freund:';

  @override
  String get guildNavbarInviteLink => 'Einladungslink';

  @override
  String get guildNavbarCopy => 'Kopieren';

  @override
  String get guildNavbarCopied => 'Kopiert!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Dein Einladungslink läuft in 7 Tagen ab.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Dieser Einladungslink läuft nie ab.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Dein Einladungslink läuft in $duration ab.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Einladungslink bearbeiten';

  @override
  String get guildNavbarInviteLinkSettings =>
      'Einstellungen zum Einladungslink';

  @override
  String get guildNavbarExpireAfter => 'Läuft ab nach';

  @override
  String get guildNavbarMaxUses => 'Max. Anzahl der Nutzungen';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Temporäre Mitgliedschaft gewähren';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Mitglieder werden entfernt, wenn sie offline gehen, es sei denn, eine Rolle ist zugewiesen';

  @override
  String get guildNavbarCreateNewLink => 'Neuen Link erstellen';

  @override
  String get guildNavbarSent => 'Gesendet';

  @override
  String get guildNavbarInvite => 'Einladen';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Community verlassen';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Möchtest du diese Community wirklich verlassen? Du kannst dann keine Nachrichten mehr sehen.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Community verlassen';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Eigene Nachrichten in dieser Community löschen?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Alle deine Nachrichten hier, in jedem Kanal, dauerhaft löschen. Kann nicht rückgängig gemacht werden.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Meine Nachrichten löschen';

  @override
  String get guildNavbarDeletedYourMessages => 'Deine Nachrichten gelöscht';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Nachrichten konnten nicht gelöscht werden';

  @override
  String get guildNavbarRemoveOverride => 'Überschreibung entfernen';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Stummgeschaltet bis $formattedDate';
  }

  @override
  String get channelMutedHint => 'Stummgeschaltet';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Nur für $productName-Mitarbeiter zugänglich';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Einladungen sind in dieser Community derzeit pausiert';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Einladungen sind nach einem vermuteten Raid pausiert';

  @override
  String get guildNavbarDurationNever => 'nie';

  @override
  String get guildNavbarDuration30Minutes => '30 Minuten';

  @override
  String get guildNavbarDuration1Hour => '1 Stunde';

  @override
  String get guildNavbarDuration6Hours => '6 Stunden';

  @override
  String get guildNavbarDuration12Hours => '12 Stunden';

  @override
  String get guildNavbarDuration1Day => '1 Tag';

  @override
  String get guildNavbarDuration7Days => '7 Tage';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count Sekunden';
  }

  @override
  String get guildNavbarNever => 'Nie';

  @override
  String get guildNavbarNoLimit => 'Kein Limit';

  @override
  String get guildNavbarOneUse => '1 Nutzung';

  @override
  String guildNavbarUses(int count) {
    return '$count Nutzungen';
  }

  @override
  String get guildMenuMarkAsRead => 'Als gelesen markieren';

  @override
  String get guildMenuInviteMembers => 'Mitglieder einladen';

  @override
  String get guildMenuCommunitySettings => 'Community-Einstellungen';

  @override
  String get guildMenuEditCommunityProfile => 'Community-Profil bearbeiten';

  @override
  String get guildMenuUnmuteCommunity => 'Community-Stummschaltung aufheben';

  @override
  String get guildMenuMuteCommunity => 'Community stummschalten';

  @override
  String get guildMenuHideMutedChannels => 'Stummgeschaltete Kanäle ausblenden';

  @override
  String get guildMenuDebugCommunity => 'Community debuggen';

  @override
  String get guildMenuCopyCommunityId => 'Community-ID kopieren';

  @override
  String get guildMenuReportCommunity => 'Community melden';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Bis $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Allgemein';

  @override
  String get guildMenuSettingsRoles => 'Rollen & Berechtigungen';

  @override
  String get guildMenuSettingsEmoji => 'Emojis';

  @override
  String get guildMenuSettingsStickers => 'Sticker';

  @override
  String get guildMenuSettingsSafetyModeration => 'Sicherheit & Moderation';

  @override
  String get guildMenuSettingsActivityLog => 'Aktivitätsprotokoll';

  @override
  String get guildMenuSettingsWebhooks => 'Webhooks';

  @override
  String get guildMenuSettingsDiscovery => 'Entdecken';

  @override
  String get guildMenuSettingsMembers => 'Mitglieder';

  @override
  String get guildMenuSettingsInviteLinks => 'Einladungen';

  @override
  String get guildMenuSettingsBans => 'Gebannte Nutzer';

  @override
  String get guildMenuSettingsChannels => 'Kanäle';

  @override
  String get guildSettingsNoPermission =>
      'Du hast keine Berechtigung, diesen Einstellungsbereich anzuzeigen.';

  @override
  String get guildSettingsOverviewIconTitle => 'Symbol';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banner';

  @override
  String get guildSettingsOverviewNameTitle => 'Name';

  @override
  String get guildSettingsOverviewNameHint => 'Meine tolle Community';

  @override
  String get guildSettingsCreateRole => 'Rolle erstellen';

  @override
  String get guildSettingsRolesListTitle => 'Rollen';

  @override
  String get guildSettingsRolesNewRole => 'Neue Rolle';

  @override
  String get guildSettingsRolesDeleteRole => 'Rolle löschen';

  @override
  String get guildSettingsRolesBackToRoles => 'Zurück zu Rollen';

  @override
  String get guildSettingsBackToSettings => 'Zurück zu den Einstellungen';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return '\"$name\" bearbeiten';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Rollen-Einstellungen und Berechtigungen konfigurieren';

  @override
  String get guildSettingsRolesDisplaySection => 'Anzeige';

  @override
  String get guildSettingsRolesRoleName => 'Rollenname';

  @override
  String get guildSettingsRolesRoleColor => 'Rollenfarbe';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Gib eine Farbe ein (Hex, rgb(), hsl() oder Name) oder verwende die Farbauswahl.';

  @override
  String get guildSettingsRolesShowSeparately => 'Diese Rolle separat anzeigen';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Listet Mitglieder mit dieser Rolle in einem eigenen Abschnitt in der Mitgliederliste auf.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Erwähnungen für diese Rolle zulassen';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Mitglieder mit der Berechtigung \"$permission\" können Rollen immer erwähnen, unabhängig von dieser Einstellung.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Rollensymbol';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Lade ein Bild hoch oder wähle ein Emoji. Neben dem Namen eines Mitglieds erscheint das Symbol seiner höchsten Rolle, die ein Symbol hat.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Mindestens $minimumSize, höchstens $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Rollensymbol hochladen';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Aktuelles Rollensymbol, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Aktuelles Rollensymbol, hochgeladenes Bild';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Emoji auswählen';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Bild hochladen';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Symbol entfernen';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Animierte Symbole werden nicht unterstützt. Verwende ein statisches Bild.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Dieser Dateityp wird nicht unterstützt. Unterstützte Typen sind $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Dieses Bild konnte nicht geladen werden. Versuch es mit einem anderen.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'So werden Nachrichten angezeigt';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Rollensymbol, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Rollensymbol zuschneiden';

  @override
  String get roleIconCropSave => 'Symbol speichern';

  @override
  String get roleIconCropSkip => 'Zuschneiden überspringen';

  @override
  String get roleIconCropFailed =>
      'Zuschneiden des Symbols fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Ziehe, um das Rollensymbol neu zu positionieren, und verwende das Mausrad oder die Pinch-Geste zum Zoomen. Die empfohlene Mindestgröße beträgt $minimumWidth×$minimumHeight Pixel.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Mit dieser Schaltfläche kannst du schnell alle Berechtigungen löschen.';

  @override
  String get guildSettingsRolesClearPermissions => 'Berechtigungen löschen';

  @override
  String get guildSettingsRolesPermissionsSection => 'Berechtigungen';

  @override
  String get guildSettingsRolesSearchPermissions => 'Berechtigungen suchen';

  @override
  String get guildSettingsRolesDenseLayout => 'Kompakte Ansicht';

  @override
  String get guildSettingsRolesComfyLayout => 'Komfortables Layout';

  @override
  String get guildSettingsRolesSingleColumn => 'Einspaltig';

  @override
  String get guildSettingsRolesTwoColumns => 'Zwei Spalten';

  @override
  String get guildSettingsRolesNoPermissionsFound =>
      'Keine Berechtigungen gefunden';

  @override
  String get guildSettingsRolesHoistOrder => 'Anzeigereihenfolge';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Auf Standard zurücksetzen';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Ziehe Rollen, um die Reihenfolge in der Mitgliederliste anzupassen.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Keine hervorgehobenen Rollen. Aktiviere \"Rolle separat anzeigen\" für eine Rolle, um sie hier zu sehen.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Du benötigst die Berechtigung \"$permission\", um diese Berechtigungen zu bearbeiten.';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Du kannst keine Rolle bearbeiten, die auf oder über deiner höchsten Rolle ist';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Du kannst keine Berechtigung erteilen, die du selbst nicht hast';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Du kannst diese Berechtigung nicht entfernen, da du sie dir selbst entziehen würdest';

  @override
  String get guildSettingsRolesUpdatedSuccess =>
      'Rollen erfolgreich aktualisiert';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rolle erfolgreich erstellt';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rolle erfolgreich gelöscht';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Reihenfolge der Rollenanzeige auf Standard zurückgesetzt';

  @override
  String get guildSettingsRolesNameRequiredTitle =>
      'Rollenname ist erforderlich';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Bitte gib der Rolle einen Namen, bevor du speicherst.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Rolle konnte nicht erstellt werden';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Rollen konnten nicht aktualisiert werden';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Rolle konnte nicht gelöscht werden';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '„$name“ konnte nicht gelöscht werden. Versuche es erneut.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Reihenfolge konnte nicht zurückgesetzt werden';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Versuch es später noch einmal.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Möchtest du die Rolle $name wirklich löschen? Mitglieder mit dieser Rolle werden sie nicht mehr haben.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Gesamte Community';

  @override
  String get permissionCategoryMessagesMedia => 'Nachrichten & Medien';

  @override
  String get permissionCategoryModeration => 'Moderation';

  @override
  String get permissionCategoryChannelAccess => 'Kanalzugriff';

  @override
  String get permissionCategoryChannelManagement => 'Kanalverwaltung';

  @override
  String get permissionCategoryAudioVideo => 'Audio & Video';

  @override
  String get permissionAdministrator => 'Administrator';

  @override
  String get permissionAdministratorDescription =>
      'Gewährt alle Berechtigungen und umgeht Kanalbeschränkungen. Hochsensibel.';

  @override
  String get permissionViewActivityLog => 'Aktivitätsprotokoll ansehen';

  @override
  String get permissionViewActivityLogDescription =>
      'Das Aktivitätsprotokoll der Community mit Änderungen und Moderationsaktionen lesen.';

  @override
  String get permissionManageCommunity => 'Community verwalten';

  @override
  String get permissionManageCommunityDescription =>
      'Globale Einstellungen wie Name, Beschreibung und Symbol bearbeiten.';

  @override
  String get permissionManageRoles => 'Rollen verwalten';

  @override
  String get permissionManageRolesDescription =>
      'Rollen erstellen, bearbeiten oder löschen, die unter deiner höchsten Rolle liegen. Ermöglicht auch das Bearbeiten von Kanalberechtigungsüberschreibungen.';

  @override
  String get permissionManageChannels => 'Kanäle verwalten';

  @override
  String get permissionManageChannel => 'Kanal verwalten';

  @override
  String get permissionManageChannelDescription =>
      'Diesen Kanal umbenennen und seine Einstellungen bearbeiten.';

  @override
  String get permissionManagePermissions => 'Berechtigungen verwalten';

  @override
  String get permissionManagePermissionsDescription =>
      'Berechtigungsüberschreibungen für Rollen und Mitglieder in diesem Kanal bearbeiten.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Webhooks für diesen Kanal erstellen, bearbeiten oder löschen.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Mitgliederliste dieses Kanals ansehen.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Einladungslinks für diesen Kanal verwalten.';

  @override
  String get permissionOverwriteDeny => 'Ablehnen';

  @override
  String get permissionOverwriteInherit => 'Neutral (übernehmen)';

  @override
  String get permissionOverwriteAllow => 'Zulassen';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Mit diesen Schaltflächen kannst du schnell alle Berechtigungen festlegen.';

  @override
  String get permissionManageChannelsDescription =>
      'Kanäle und Kategorien erstellen, bearbeiten oder löschen.';

  @override
  String get permissionKickMembers => 'Mitglieder entfernen';

  @override
  String get permissionBanMembers => 'Mitglieder bannen';

  @override
  String get permissionCreateInviteLinks => 'Einladungslinks erstellen';

  @override
  String get permissionChangeOwnNickname => 'Eigenen Spitznamen ändern';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Deinen Spitznamen aktualisieren.';

  @override
  String get permissionManageNicknames => 'Spitznamen verwalten';

  @override
  String get permissionManageNicknamesDescription =>
      'Spitznamen anderer Mitglieder ändern.';

  @override
  String get permissionCreateEmojiStickers => 'Emojis und Sticker erstellen';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Neue Emojis und Sticker hochladen und eigene Kreationen verwalten.';

  @override
  String get permissionManageEmojiStickers => 'Emoji und Sticker verwalten';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Emojis und Sticker bearbeiten oder löschen, die von anderen Mitgliedern erstellt wurden.';

  @override
  String get permissionManageWebhooks => 'Webhooks verwalten';

  @override
  String get permissionManageWebhooksDescription =>
      'Webhooks erstellen, bearbeiten oder löschen.';

  @override
  String get permissionSendMessages => 'Nachrichten senden';

  @override
  String get permissionSendTtsMessages => 'TTS-Nachrichten senden';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Text-to-Speech-Nachrichten senden.';

  @override
  String get permissionManageMessages => 'Nachrichten verwalten';

  @override
  String get permissionManageMessagesDescription =>
      'Nachrichten anderer Mitglieder löschen. Das Anpinnen wird separat gesteuert.';

  @override
  String get permissionPinMessages => 'Nachrichten anpinnen';

  @override
  String get permissionEmbedLinks => 'Links einbetten';

  @override
  String get permissionAttachFiles => 'Dateien anhängen';

  @override
  String get permissionMentionEveryone =>
      '@everyone/@here und @Rolle verwenden';

  @override
  String get permissionMentionEveryoneDescription =>
      'Alle oder eine beliebige Rolle erwähnen (auch wenn die Rolle nicht als erwähnbar festgelegt ist).';

  @override
  String get permissionUseExternalEmoji => 'Externe Emojis verwenden';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Emojis aus anderen Communitys verwenden.';

  @override
  String get permissionUseExternalStickers => 'Externe Sticker verwenden';

  @override
  String get permissionAddReactions => 'Reaktionen hinzufügen';

  @override
  String get permissionAddReactionsDescription =>
      'Neue Reaktionen zu Nachrichten hinzufügen.';

  @override
  String get permissionBypassSlowmode => 'Slowmode umgehen';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Nachrichten-Ratenbegrenzungen pro Kanal ignorieren.';

  @override
  String get permissionTimeOutMembers => 'Timeouts für Mitglieder verhängen';

  @override
  String get permissionTimeOutMembersDescription =>
      'Mitglieder für einen bestimmten Zeitraum am Senden von Nachrichten, Reagieren und Beitreten zu Sprachkanälen hindern.';

  @override
  String get permissionViewChannel => 'Kanal ansehen';

  @override
  String get permissionViewChannelMembers => 'Kanalmitglieder anzeigen';

  @override
  String get permissionViewChannelMembersDescription =>
      'Die Mitgliederliste für Kanäle in dieser Community ansehen.';

  @override
  String get permissionConnect => 'Verbinden';

  @override
  String get permissionSpeak => 'Sprechen';

  @override
  String get permissionStreamVideo => 'Video streamen';

  @override
  String get permissionUseVoiceActivity => 'Sprachaktivierung nutzen';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Ohne diese Berechtigung ist Push-to-Talk erforderlich.';

  @override
  String get permissionPrioritySpeaker => 'Prioritätssprecher';

  @override
  String get permissionMuteMembers => 'Mitglieder stummschalten';

  @override
  String get permissionDeafenMembers => 'Ton für Mitglieder ausschalten';

  @override
  String get permissionMoveMembers => 'Mitglieder verschieben';

  @override
  String get permissionMoveMembersDescription =>
      'Ziehe Mitglieder zwischen Kanälen, auf die sie zugreifen können.';

  @override
  String get permissionSetVoiceRegion => 'Sprachregion festlegen';

  @override
  String get permissionManageThreads => 'Threads verwalten';

  @override
  String get permissionManageThreadsDescription =>
      'Threads umbenennen, archivieren, sperren und löschen, ihren Slowmode festlegen und private Threads ansehen.';

  @override
  String get permissionCreatePublicThreads => 'Öffentliche Threads erstellen';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Threads starten, die alle sehen können, die den Kanal ansehen können.';

  @override
  String get permissionCreatePrivateThreads => 'Private Threads erstellen';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Threads starten, denen man nur auf Einladung beitreten kann.';

  @override
  String get permissionSendMessagesInThreads => 'Nachrichten in Threads senden';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Nachrichten in Threads und Forenbeiträgen senden.';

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
  String get threadErrorArchived => 'Dieser Thread ist archiviert.';

  @override
  String get threadErrorLocked =>
      'Dieser Thread ist gesperrt. Nur Moderatoren können darin posten oder ihn wieder öffnen.';

  @override
  String get threadErrorAlreadyCreated =>
      'Für diese Nachricht gibt es bereits einen Thread.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Diese Community hat ihr Limit an aktiven Threads erreicht.';

  @override
  String get threadErrorMaxMembers =>
      'Dieser Thread hat sein Mitgliederlimit erreicht.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'In diesem Forum kann nur ein Beitrag angeheftet werden.';

  @override
  String get threadErrorMaxForumTags =>
      'Ein Forum kann höchstens 20 Tags haben.';

  @override
  String get threadErrorTagNamesUnique => 'Tag-Namen müssen eindeutig sein.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Füge einen Tag hinzu, den alle verwenden können, bevor du Tags verpflichtend machst.';

  @override
  String get threadErrorTagRequired =>
      'Wähle mindestens einen Tag für diesen Beitrag.';

  @override
  String get threadErrorUnknownTag =>
      'Einer der ausgewählten Tags existiert nicht mehr.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Diese Benachrichtigungseinstellungen sind für einen Thread nicht gültig.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Die Beiträge werden noch indexiert. Versuche es gleich noch einmal.';

  @override
  String get threadErrorInvalidChannelType =>
      'Diese Aktion ist in diesem Kanal nicht verfügbar.';

  @override
  String get threadCreate => 'Thread erstellen';

  @override
  String get threadName => 'Thread-Name';

  @override
  String get threadNameRequired => 'Gib dem Thread einen Namen.';

  @override
  String get threadNewThreadPlaceholder => 'Neuer Thread';

  @override
  String get threadPrivate => 'Privater Thread';

  @override
  String get threadPrivateDescription =>
      'Nur Personen, die du einlädst, und Moderatoren können diesen Thread sehen.';

  @override
  String get threadStarterMessage => 'Nachricht';

  @override
  String get threadStarterMessagePlaceholder =>
      'Nachricht eingeben, um das Gespräch zu beginnen!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Du kannst in $seconds Sekunden einen weiteren Thread starten.',
      one: 'Du kannst in $seconds Sekunde einen weiteren Thread starten.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Thread konnte nicht gestartet werden: $detail';
  }

  @override
  String get threadBrowserTitle => 'Threads';

  @override
  String get threadBrowserActive => 'Aktiv';

  @override
  String get threadBrowserArchived => 'Geschlossen';

  @override
  String get threadBrowserJoined => 'Beigetreten';

  @override
  String get threadBrowserOtherActive => 'Andere aktive Threads';

  @override
  String get threadBrowserPublic => 'Öffentliche Threads';

  @override
  String get threadBrowserPrivate => 'Private Threads';

  @override
  String get threadBrowserEmpty =>
      'Es gibt keine Threads. Mit einem Thread, einem temporären Textkanal, bleibt ein Gespräch beim Thema.';

  @override
  String get threadBrowserArchivedEmpty =>
      'Es gibt keine geschlossenen Threads.';

  @override
  String get threadBrowserLoadMore => 'Mehr laden';

  @override
  String get threadBrowserSearch => 'Threads durchsuchen';

  @override
  String get threadBrowserSearchEmpty => 'Keine Threads gefunden';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Versuche einen anderen Namen oder schau im anderen Tab nach.';

  @override
  String get threadBrowserSearchFailed =>
      'Threads konnten nicht durchsucht werden. Versuche es später erneut.';

  @override
  String get threadBrowserSearchIndexing =>
      'Die Suche wird für diese Community vorbereitet. Versuche es gleich noch einmal ...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nachrichten',
      one: '$count Nachricht',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Einige erwähnte Rollen wurden diesem Thread nicht hinzugefügt.';

  @override
  String get threadMembers => 'Thread-Mitglieder';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mitglieder',
      one: '$count Mitglied',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty =>
      'Diesem Thread ist noch niemand beigetreten.';

  @override
  String threadRemoveMember(String name) {
    return '$name aus dem Thread entfernen';
  }

  @override
  String get threadJoin => 'Thread beitreten';

  @override
  String get threadLeave => 'Thread verlassen';

  @override
  String get threadJoinNotice =>
      'Tritt diesem Thread bei, um ihn in deiner Kanalliste zu verfolgen und Benachrichtigungen zu erhalten.';

  @override
  String get threadArchivedNotice =>
      'Dieser Thread ist geschlossen. Wenn du eine Nachricht sendest, wird er wieder geöffnet.';

  @override
  String get threadLockedNotice =>
      'Dieser Thread ist gesperrt. Nur Moderatoren können Nachrichten senden.';

  @override
  String get threadArchive => 'Thread schließen';

  @override
  String get threadUnarchive => 'Thread wieder öffnen';

  @override
  String get threadLock => 'Thread sperren';

  @override
  String get threadUnlock => 'Thread entsperren';

  @override
  String get threadDelete => 'Thread löschen';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Möchtest du $threadName wirklich löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get threadDeleted => 'Thread gelöscht';

  @override
  String get threadMarkAsRead => 'Als gelesen markieren';

  @override
  String get threadMute => 'Thread stummschalten';

  @override
  String get threadUnmute => 'Stummschaltung des Threads aufheben';

  @override
  String get threadMuted => 'Thread stummgeschaltet';

  @override
  String get threadUnmuted => 'Thread-Stummschaltung aufgehoben';

  @override
  String get threadNotificationSettings => 'Benachrichtigungseinstellungen';

  @override
  String get threadNotificationParentDefault => 'Kanalstandard verwenden';

  @override
  String get threadCopyLink => 'Link kopieren';

  @override
  String get threadCopyId => 'Thread-ID kopieren';

  @override
  String get threadMoreOptions => 'Weitere Optionen';

  @override
  String get threadSettings => 'Thread-Einstellungen';

  @override
  String get threadSettingsSaved => 'Thread-Einstellungen gespeichert';

  @override
  String get threadAutoArchive => 'Nach Inaktivität ausblenden';

  @override
  String get threadAutoArchiveDescription =>
      'Nach dieser Zeit ohne Aktivität wird der Thread nicht mehr in der Kanalliste angezeigt.';

  @override
  String get threadDefaultAutoArchive =>
      'Standardmäßig nach Inaktivität ausblenden';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Nach dieser Zeit ohne Aktivität werden neue Threads nicht mehr in der Kanalliste angezeigt.';

  @override
  String get threadDefaultSlowmode => 'Standard-Slowmode für Threads';

  @override
  String get threadAutoArchiveOneHour => '1 Stunde';

  @override
  String get threadAutoArchiveOneDay => '24 Stunden';

  @override
  String get threadAutoArchiveThreeDays => '3 Tage';

  @override
  String get threadAutoArchiveOneWeek => '1 Woche';

  @override
  String get threadInvitable => 'Jeder kann einladen';

  @override
  String get threadInvitableDescription =>
      'Mitglieder dieses privaten Threads können weitere Personen hinzufügen.';

  @override
  String threadStartedBy(String name) {
    return 'Gestartet von $name';
  }

  @override
  String get threadStarterDeleted => 'Originalnachricht wurde gelöscht.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username hat einen Thread gestartet: $threadLink. Siehe $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'alle Threads';

  @override
  String get systemThreadCreatedThreadFallback => 'einen Thread';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username hat einen Thread gestartet.';
  }

  @override
  String get guildSettingsEmojiEmpty =>
      'Noch keine benutzerdefinierten Emojis.';

  @override
  String get guildSettingsStickersEmpty =>
      'Noch keine benutzerdefinierten Sticker.';

  @override
  String get guildSettingsModerationVerificationTitle =>
      'Mitgliederverifizierung';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Lege fest, welche Voraussetzungen Mitglieder erfüllen müssen, bevor sie Nachrichten posten oder Community-Mitgliedern DMs senden können.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Mitglieder mit Rollen können diese Prüfungen umgehen. Für öffentliche Bereiche empfehlen wir, die Verifizierung zu aktivieren.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Unter „Entdecken“ aufgeführte Communitys brauchen mindestens eine verifizierte E-Mail-Adresse. Solange deine Community unter „Entdecken“ aufgeführt ist, kannst du „Keine“ nicht auswählen.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Nicht jugendfreie Inhalte und Inhaltswarnungen';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Konfiguriere die Kennzeichnung altersbeschränkter Inhalte und optionale Inhaltswarnungen für Mitglieder.';

  @override
  String get guildSettingsModerationMatureToggle => 'Nicht jugendfreie Inhalte';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Markiere diese Community als altersbeschränkte Inhalte enthaltend.';

  @override
  String get guildSettingsVerificationNone => 'Keine';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Keine Verifizierung erforderlich.';

  @override
  String get guildSettingsVerificationLow => 'Niedrig';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Erfordert eine verifizierte E-Mail-Adresse.';

  @override
  String get guildSettingsVerificationMedium => 'Mittel';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Erfordert eine verifizierte E-Mail-Adresse und einen Account, der mindestens 5 Minuten alt ist.';

  @override
  String get guildSettingsVerificationHigh => 'Hoch';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Erfordert alles, was in „Mittel“ enthalten ist, plus eine Mitgliedschaft in der Community von mindestens 10 Minuten.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Moderatoraktionen in der Community verfolgen.';

  @override
  String get guildSettingsAuditLogEmpty => 'Noch keine Protokolle';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Moderationsaktionen und Community-Änderungen werden hier angezeigt.';

  @override
  String get guildSettingsAuditLogFilterFailed =>
      'Couldn\'t load that filter. Choose it again to retry.';

  @override
  String get guildSettingsAuditLogLoadMoreFailed =>
      'Couldn\'t load older entries.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Alle Nutzer';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Alle Aktionen';

  @override
  String get guildSettingsAuditLogNoReason => 'Es wurde kein Grund angegeben.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Unbekannter Nutzer';

  @override
  String get guildSettingsAuditLogReason => 'Grund';

  @override
  String get guildSettingsAuditLogSomeone => 'jemand';

  @override
  String get guildSettingsAuditLogSomething => 'etwas';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'unbekannte Entität';

  @override
  String get guildSettingsAuditLogNothing => 'nichts';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Unbekanntes Ziel';

  @override
  String get auditLogActionGuildUpdate => 'Community aktualisiert';

  @override
  String get auditLogActionChannelCreate => 'Kanal erstellt';

  @override
  String get auditLogActionChannelUpdate => 'Kanal aktualisiert';

  @override
  String get auditLogActionChannelDelete => 'Kanal gelöscht';

  @override
  String get auditLogActionThreadCreate => 'Thread erstellt';

  @override
  String get auditLogActionThreadUpdate => 'Thread aktualisiert';

  @override
  String get auditLogActionThreadDelete => 'Thread gelöscht';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Kanal-Berechtigung hinzugefügt';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Kanal-Berechtigung aktualisiert';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Kanal-Berechtigung entfernt';

  @override
  String get auditLogActionMemberKick => 'Mitglied entfernt';

  @override
  String get auditLogActionMemberPrune => 'Mitglieder bereinigt';

  @override
  String get auditLogActionMemberBanAdd => 'Mitglied gebannt';

  @override
  String get auditLogActionMemberBanRemove => 'Mitglied entbannt';

  @override
  String get auditLogActionMemberUpdate => 'Mitglied aktualisiert';

  @override
  String get auditLogActionMemberRoleUpdate => 'Mitgliederrollen aktualisiert';

  @override
  String get auditLogActionMemberMove => 'Mitglied verschoben';

  @override
  String get auditLogActionMemberDisconnect =>
      'Sprachverbindung des Mitglieds getrennt';

  @override
  String get auditLogActionBotAdd => 'Bot hinzugefügt';

  @override
  String get auditLogActionRoleCreate => 'Rolle erstellt';

  @override
  String get auditLogActionRoleUpdate => 'Rolle aktualisiert';

  @override
  String get auditLogActionRoleDelete => 'Rolle gelöscht';

  @override
  String get auditLogActionInviteCreate => 'Einladung erstellt';

  @override
  String get auditLogActionInviteUpdate => 'Einladung aktualisiert';

  @override
  String get auditLogActionInviteDelete => 'Einladung gelöscht';

  @override
  String get auditLogActionWebhookCreate => 'Webhook erstellt';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook aktualisiert';

  @override
  String get auditLogActionWebhookDelete => 'Webhook gelöscht';

  @override
  String get auditLogActionEmojiCreate => 'Emoji erstellt';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji aktualisiert';

  @override
  String get auditLogActionEmojiDelete => 'Emoji gelöscht';

  @override
  String get auditLogActionStickerCreate => 'Sticker erstellt';

  @override
  String get auditLogActionStickerUpdate => 'Sticker aktualisiert';

  @override
  String get auditLogActionStickerDelete => 'Sticker gelöscht';

  @override
  String get auditLogActionMessageDelete => 'Nachricht gelöscht';

  @override
  String get auditLogActionMessageBulkDelete => 'Nachrichten gelöscht';

  @override
  String get auditLogActionMessagePin => 'Nachricht angepinnt';

  @override
  String get auditLogActionMessageUnpin => 'Anheftung der Nachricht aufgehoben';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor hat die Community-Einstellungen aktualisiert.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor hat den Kanal $target erstellt.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor hat den Kanal $target aktualisiert.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor hat den Kanal $target gelöscht.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor hat den Thread $target gestartet.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor hat den Thread $target aktualisiert.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor hat den Thread $target gelöscht.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor hat Kanalberechtigungen für $target hinzugefügt.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor hat Kanalberechtigungen für $target in $channel hinzugefügt.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor hat Kanalberechtigungen für $target aktualisiert.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor hat Kanalberechtigungen für $target in $channel aktualisiert.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor hat die Berechtigungen für den Kanal für $target entfernt.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor hat die Berechtigungen für den Kanal für $target in $channel entfernt.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor hat $target gekickt.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor hat $target gebannt.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor hat $target entbannt.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor hat $target aktualisiert.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor hat die Rollen für $target aktualisiert.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor hat inaktive Mitglieder bereinigt.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor hat Mitglieder bereinigt, die $days Tage inaktiv waren.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor hat $target in einen anderen Sprachkanal verschoben.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor hat $target nach $channel verschoben.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor hat $target vom Sprachkanal getrennt.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor hat den Bot $target hinzugefügt.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor hat die Rolle $target erstellt.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor hat die Rolle $target aktualisiert.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor hat die Rolle $target gelöscht.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor hat die Einladung $target erstellt.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor hat die Einladung $target für $channel erstellt.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor hat die Einladung $target aktualisiert.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor hat die Einladung $target für $channel aktualisiert.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor hat die Einladung $target gelöscht.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor hat die Einladung $target für $channel gelöscht.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor hat den Webhook $target erstellt.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor hat den Webhook $target aktualisiert.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor hat den Webhook $target gelöscht.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor hat das Emoji $target hinzugefügt.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor hat das Emoji $target aktualisiert.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor hat das Emoji $target gelöscht.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor hat den Sticker $target hinzugefügt.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor hat den Sticker $target aktualisiert.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor hat den Sticker $target gelöscht.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor hat eine Nachricht gelöscht.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor hat eine Nachricht in $channel gelöscht.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor hat mehrere Nachrichten gelöscht.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor hat $count Nachrichten gelöscht.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor hat mehrere Nachrichten in $channel gelöscht.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor hat $count Nachrichten in $channel gelöscht.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor hat eine Nachricht angepinnt.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor hat eine Nachricht in $channel angepinnt.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor hat eine Nachricht entpinnt.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor hat eine Nachricht in $channel entpinnt.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor hat eine Audit-Aktion für $target durchgeführt.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return '$field von $oldValue auf $newValue aktualisiert.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return '$field auf $newValue gesetzt.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return '$field gelöscht (war $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return '$field aktualisiert.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Die Community wurde in $name umbenannt.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Das Community-Icon wurde aktualisiert.';

  @override
  String get auditLogChangePausedInvites => 'Einladungen pausiert.';

  @override
  String get auditLogChangeResumedInvites => 'Einladungen fortgesetzt.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Abgesetztes Banner aktiviert.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Abgesetztes Banner deaktiviert.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Flexible Textkanalnamen zugelassen.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Flexible Textkanalnamen nicht mehr zugelassen.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Krone des Community-Eigentümers ausgeblendet.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Krone des Community-Eigentümers wieder eingeblendet.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Anderen das Klonen der Emojis dieser Community erlaubt.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Anderen das Klonen der Emojis dieser Community nicht mehr erlaubt.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Anderen das Klonen der Sticker dieser Community erlaubt.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Anderen das Klonen der Sticker dieser Community nicht mehr erlaubt.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Der Kanal wurde in $name umbenannt.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Das Thema wurde gelöscht.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Das Thema wurde zu $topic geändert.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Erwachseneninhalte aktiviert.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Erwachseneninhalte deaktiviert.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Anzeigename auf $nickname gesetzt.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Anzeigename $nickname entfernt.';
  }

  @override
  String get auditLogChangeMutedMember => 'Mitglied stummgeschaltet.';

  @override
  String get auditLogChangeUnmutedMember => 'Mitglied entstummgeschaltet.';

  @override
  String get auditLogChangeDeafenedMember => 'Mitglied taubgeschaltet.';

  @override
  String get auditLogChangeUndeafenedMember => 'Mitglied enttaubgeschaltet.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return '$roles hinzugefügt.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return '$roles entfernt.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Das Rollensymbol wurde auf $emoji gesetzt';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Das Rollensymbol wurde von $oldEmoji zu $newEmoji geändert';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved =>
      'Das Rollensymbol wurde entfernt';

  @override
  String get auditLogChangeRoleIconSet =>
      'Ein benutzerdefiniertes Rollensymbol festgelegt';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Das benutzerdefinierte Rollensymbol wurde geändert';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Das benutzerdefinierte Rollensymbol wurde entfernt';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanal: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Nachricht: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Eingeladen von $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nachrichten gelöscht.',
      one: '$count Nachricht gelöscht.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mitglieder entfernt.',
      one: '$count Mitglied entfernt.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Diese Einladung läuft nie ab.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Gewährt temporäre Mitgliedschaft.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Gewährt permanente Mitgliedschaft.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Alle für deine Community konfigurierten Webhooks ansehen und verwalten.';

  @override
  String get guildSettingsWebhooksEmpty => 'Keine Webhooks';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Diese Community hat noch keine Webhooks. Gehe zu $channelSettingsPath, um einen zu erstellen.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Du benötigst die Berechtigung \"$permission\", um Webhooks für diese Community anzuzeigen und zu bearbeiten.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Webhooks konnten nicht geladen werden';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Beim Laden der Webhooks ist ein Fehler aufgetreten. Versuche es noch einmal.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhooks aktualisiert';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Webhooks konnten nicht aktualisiert werden';

  @override
  String get guildSettingsUnknownChannel => 'Unbekannter Kanal';

  @override
  String get guildSettingsCopiedUrl => 'URL in Zwischenablage kopiert';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Führe deine Community unter „Entdecken“ auf, damit andere sie finden und ihr beitreten können.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Nicht genügend Mitglieder';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mitglieder',
      one: '$count Mitglied',
    );
    return 'Deine Community braucht mindestens $_temp0, bevor sie unter „Entdecken“ aufgeführt werden kann.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Status:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Ausstehend';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Genehmigt';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Abgelehnt';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Entfernt';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Grund: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Deine Community ist unter „Entdecken“ aufgeführt. Du kannst die Details deines Eintrags unten aktualisieren oder ihn zurückziehen, um ihn zu entfernen.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Dein Antrag wartet auf Prüfung. Du kannst die Details deines Eintrags weiterhin aktualisieren oder den Antrag zurückziehen.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategorie';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Wähle die Kategorie, die deine Community am besten beschreibt. Du kannst dies jederzeit ändern.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Primäre Sprache';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Die Sprache, die die meisten Mitglieder deiner Community sprechen. Damit werden die Ergebnisse unter „Entdecken“ gefiltert.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Beschreibung';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Beschreibe, worum es in deiner Community geht';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'Eine Beschreibung ist erforderlich.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Beschreibung muss mindestens $minLength Zeichen lang sein.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Die Beschreibung darf nicht länger als $maxLength Zeichen sein.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Eigene Tags';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Bis zu $maxTags Tags helfen anderen, deine Community zu finden. Sie erscheinen, wenn jemand unter „Entdecken“ sucht.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Tag hinzufügen und Enter drücken';

  @override
  String get guildSettingsDiscoveryAddTag => 'Hinzufügen';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Tag \"$tag\" entfernen';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Tag konnte nicht hinzugefügt werden';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Tags müssen 2 bis $maxLength alphanumerische Zeichen lang sein.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Du kannst nur bis zu $maxTags Tags hinzufügen.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Anwenden';

  @override
  String get guildSettingsDiscoverySave => 'Speichern';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Zurückziehen';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Antrag für „Entdecken“ gesendet';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Eintrag unter „Entdecken“ aktualisiert';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Antrag für „Entdecken“ zurückgezogen';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Bewerbung konnte nicht zurückgezogen werden';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Versuch es später noch einmal.';

  @override
  String get guildSettingsMembersSearchHint => 'Nach Nutzername oder ID suchen';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count Mitglieder';
  }

  @override
  String get guildMembersRecentTitle => 'Neue Mitglieder';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Zeigt $displayedCount von insgesamt $totalCount Mitgliedern an';
  }

  @override
  String get guildMembersSort => 'Sortieren';

  @override
  String get guildSettingsMembersSortNewest => 'Neueste zuerst';

  @override
  String get guildMembersSortOldest => 'Älteste zuerst';

  @override
  String get guildMembersColumnName => 'Name';

  @override
  String get guildMembersColumnMemberSince => 'Mitglied seit';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Beigetreten bei $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Beitrittsmethode';

  @override
  String get guildMembersColumnRoles => 'Rollen';

  @override
  String get guildMembersFilterMemberSince => 'Nach Beitrittsdatum filtern';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Nach Erstellungsdatum des Accounts filtern';

  @override
  String get guildMembersFilterJoinMethod => 'Nach Beitrittsmethode filtern';

  @override
  String get guildMembersFilterRoles => 'Nach Rollen filtern';

  @override
  String get guildMembersFilterAll => 'Alle';

  @override
  String get guildMembersFilterPast1Hour => 'Letzte Stunde';

  @override
  String get guildMembersFilterPast24Hours => 'Letzte 24 Stunden';

  @override
  String get guildMembersFilterPast7Days => 'Letzte 7 Tage';

  @override
  String get guildMembersFilterPast2Weeks => 'Letzte 2 Wochen';

  @override
  String get guildMembersFilterPast3Weeks => 'Letzte 3 Wochen';

  @override
  String get guildMembersFilterPast4Weeks => 'Letzte 4 Wochen';

  @override
  String get guildMembersFilterPast3Months => 'Letzte 3 Monate';

  @override
  String get guildMembersFilterCustomRange => 'Benutzerdefinierter Bereich …';

  @override
  String get guildMembersDateRangeTitle => 'Benutzerdefinierter Datumsbereich';

  @override
  String get guildMembersDateAfter => 'Nach Datum';

  @override
  String get guildMembersDateBefore => 'Vor Datum';

  @override
  String get guildMembersClearAll => 'Alle löschen';

  @override
  String get guildMembersRowsPerPage => 'Zeilen pro Seite';

  @override
  String get guildMembersEmptySearch => 'Niemand entspricht dieser Suche.';

  @override
  String get guildMembersLoadError =>
      'Beim Laden der Mitglieder ist ein Fehler aufgetreten. Bitte versuche es später noch einmal.';

  @override
  String get guildMembersIndexing => 'Mitglieder werden indiziert…';

  @override
  String get guildMembersJoinSourceCreator => 'Community-Ersteller';

  @override
  String get guildMembersJoinSourceInvite => 'Einladen';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Einladung ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Eingeladen von $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Vanity-URL';

  @override
  String get guildMembersJoinSourceBotInvite => 'Bot-Einladung';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Plattform-Admin';

  @override
  String get guildMembersJoinSourceDiscovery => 'Entdecken';

  @override
  String get guildMembersJoinMethodUnknown => 'Unbekannt';

  @override
  String get guildMembersCommunityOwner => 'Community-Eigentümer';

  @override
  String get guildMembersViewAllRoles => 'Alle Rollen ansehen';

  @override
  String get guildMembersJoinedJustNow => 'Gerade eben';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Minuten',
      one: 'vor $count Minute',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Stunden',
      one: 'vor $count Stunde',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Mitglieder';

  @override
  String get guildSettingsInvitesTitle => 'Einladungen';

  @override
  String get guildSettingsInvitesDescription =>
      'Alle Einladungen für diese Community ansehen. Um eine neue Einladung zu erstellen, gehe zu einem Kanal und nutze den Einladungs-Button.';

  @override
  String get guildSettingsInvitesEmpty => 'Keine Einladungslinks';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Diese Community hat noch keine Einladungslinks. Gehe zu einem Kanal und erstelle eine Einladung, um Leute einzuladen.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Einladungen konnten nicht geladen werden';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Beim Laden der Einladungen ist ein Fehler aufgetreten. Versuche es noch einmal.';

  @override
  String get guildSettingsInvitesTryAgain => 'Erneut versuchen';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Erstellungsdatum statt Ablaufdatum anzeigen';

  @override
  String get guildSettingsInvitesPauseInvites => 'Einladungen pausieren';

  @override
  String get guildSettingsInvitesEnableInvites => 'Einladungen aktivieren';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Einladungen für diese Community pausieren';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Einladungen für diese Community aktivieren';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Einladungen pausieren? Neue Nutzer können über Einladungslinks nicht beitreten, bis du sie wieder aktivierst. Bestehende Mitglieder sind davon nicht betroffen.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Einladungen aktivieren? Nutzer können dieser Community dann wieder über Einladungslinks beitreten.';

  @override
  String get guildSettingsInvitesPause => 'Pausieren';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Einladungen für diese Community sind pausiert.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Einladungen sind pausiert, da $productName einen potenziellen Raid erkannt hat. Neue Benutzer können derzeit nicht beitreten.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Einladende Person:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanal:';

  @override
  String get guildSettingsInvitesLabelCode => 'Code:';

  @override
  String get guildSettingsInvitesLabelUses => 'Nutzungen:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Erstellt:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Läuft ab:';

  @override
  String get guildSettingsInvitesUnknown => 'Unbekannt';

  @override
  String get guildSettingsInvitesNoCategory => 'Keine Kategorie';

  @override
  String get guildSettingsInvitesExpired => 'Abgelaufen';

  @override
  String get guildSettingsInvitesNever => 'Nie';

  @override
  String get guildSettingsInvitesCopyLink => 'Einladungslink kopieren';

  @override
  String get guildSettingsInvitesRevoke => 'Einladung widerrufen';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Einladung konnte nicht widerrufen werden';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Der Link funktioniert möglicherweise noch. Versuche es gleich erneut.';

  @override
  String get guildSettingsBansDescription =>
      'Gebannte Nutzer ansehen und verwalten.';

  @override
  String get guildSettingsBansSearchHint => 'Bans durchsuchen';

  @override
  String get guildSettingsBansEmpty => 'Keine gebannten Nutzer.';

  @override
  String get guildSettingsBanExpiresLabel => 'Läuft ab';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Keine Bans gefunden, die deiner Suche entsprechen.';

  @override
  String get guildSettingsBanDetailsTitle => 'Details zum Ban';

  @override
  String get guildSettingsBanViewDetails => 'Details ansehen';

  @override
  String get guildSettingsBannedOn => 'Gebannt am';

  @override
  String get guildSettingsBannedBy => 'Gebannt von';

  @override
  String get guildSettingsRevokeBanTitle => 'Ban aufheben';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Möchtest du die Sperre für $displayName wirklich widerrufen? Die Person kann der Community dann wieder beitreten.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Sperre für $displayName widerrufen';
  }

  @override
  String get guildSettingsCommunitySettings => 'Community-Einstellungen';

  @override
  String get guildSettingsDeleteCommunity => 'Community löschen';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Möchtest du diese Community wirklich löschen? Diese Aktion kann nicht rückgängig gemacht werden. Alle Kanäle, Nachrichten und Einstellungen werden dauerhaft gelöscht.';

  @override
  String get guildSettingsCommunityDeleted => 'Community gelöscht';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Diese Community konnte nicht gelöscht werden';

  @override
  String get guildSettingsCategoryExpressions => 'Ausdrücke';

  @override
  String get guildSettingsCategoryCommunity => 'Community';

  @override
  String get guildSettingsCategoryIntegrations => 'Integrationen';

  @override
  String get guildSettingsCategoryPeople => 'Personen';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Branding';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Aktualisiere dein Icon, deinen Namen, dein Banner und den Einladungshintergrund';

  @override
  String get guildSettingsOverviewBannerUpload => 'Banner hochladen';

  @override
  String get guildSettingsOverviewIdleTitle => 'Inaktivitätseinstellungen';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'AFK-Kanal und Timeout konfigurieren';

  @override
  String get guildSettingsOverviewSystemTitle => 'System & Willkommen';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Ziel für System- und Willkommensnachrichten auswählen';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Standardbenachrichtigungen';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Communitys mit über 250 Mitgliedern werden automatisch auf die Einstellung „Nur Erwähnungen“ gesetzt. Deine ursprüngliche Einstellung bleibt erhalten und wird wiederhergestellt, wenn die Community weniger als 250 Mitglieder hat.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Flexible Textkanalnamen erlauben';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Krone des Community-Eigentümers ausblenden';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Abgesetztes Banner';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Zeigt das Banner in einem eigenen Bereich unterhalb des Community-Headers an.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Symbol hochladen';

  @override
  String get guildSettingsOverviewRemoveImage => 'Entfernen';

  @override
  String get guildSettingsOverviewSplashTitle => 'Hintergrund für Einladung';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Hintergrund für Chat-Einbettungen';

  @override
  String get guildSettingsOverviewUploadBackground => 'Hintergrund hochladen';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'Kein Community-Banner';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Kein Einladungshintergrund';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Vorschau';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'So sieht deine Einladung für Besucher aus.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle => 'Textkanalnamen';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Community-Eigentümer-Krone';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Lege fest, ob das Kronen-Icon neben dem Community-Besitzer angezeigt wird';

  @override
  String get guildSettingsSplashCardAlignment => 'Kartenausrichtung';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Zentrieren';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Links';

  @override
  String get guildSettingsSplashAlignmentRight => 'Rechts';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Gilt nur für breite Bildschirme.';

  @override
  String get permissionReadMessageHistory => 'Nachrichtenverlauf lesen';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Ändere, was Benutzer ohne \"$permission\" sehen können';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Verwende ein separates Modal, um ein Datum für den Nachrichtenverlaufsschwellenwert für Mitglieder festzulegen, die nicht über die Berechtigung \"$permission\" verfügen.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Einstellungen zum Stichtag für den Nachrichtenverlauf öffnen';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Stichtag für den Nachrichtenverlauf';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Nachrichtenverlauf-Grenzwert aktivieren';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Stichtag';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Mitglieder ohne Nachrichtenverlauf lesen können Nachrichten anzeigen, die nach diesem Datum gesendet wurden.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Stichtag für den Nachrichtenverlauf aktualisiert';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Großbuchstaben und Leerzeichen in Textkanalnamen zulassen. Wenn diese Option deaktiviert ist, sind nur Kleinbuchstaben, Bindestriche und Unterstriche erlaubt.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Blendet das Kronen-Icon neben dem Community-Besitzer auf allen Oberflächen aus.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Animierte Icons erfordern die Community-Funktion \"Animiertes Icon\".';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Animierte Banner erfordern die Community-Funktion \"Animierter Banner\".';

  @override
  String get guildSettingsAfkChannel => 'AFK- / Inaktivitätskanal';

  @override
  String get guildSettingsAfkChannelHint =>
      'Verschiebe Mitglieder in diesen Kanal, wenn sie AFK sind.';

  @override
  String get guildSettingsNoAfkChannel => 'Kein AFK-Kanal';

  @override
  String get guildSettingsAfkTimeout => 'AFK-Timeout';

  @override
  String get guildSettingsAfkTimeout1Min => '1 Minute';

  @override
  String get guildSettingsAfkTimeout5Min => '5 Minuten';

  @override
  String get guildSettingsAfkTimeout15Min => '15 Minuten';

  @override
  String get guildSettingsAfkTimeout30Min => '30 Minuten';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 Stunde';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds Sekunden';
  }

  @override
  String get guildSettingsSystemChannel => 'Zielkanal';

  @override
  String get guildSettingsSystemChannelHint =>
      'Willkommens- und Systemnachrichten werden hier angezeigt.';

  @override
  String get guildSettingsNoSystemChannel => 'Kein Systemkanal';

  @override
  String get guildSettingsHideJoinMessages => 'Beitrittsnachrichten ausblenden';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Unterdrückt Beitrittsnachrichten im Zielkanal.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Standard-Benachrichtigungseinstellungen';

  @override
  String get guildSettingsNotificationsAll => 'Alle Nachrichten';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Benachrichtige bei allen Nachrichten';

  @override
  String get guildSettingsNotificationsMentions => 'Nur Erwähnungen';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Benachrichtige nur bei Erwähnungen';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max. 10 MB. Minimum: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max. 10 MB. Minimum: 960×540px (16:9). Wird in Einladungs-Embeds im Chat angezeigt.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Inhaltsfilter';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Nachrichten in Kanälen, die nicht als nicht jugendfrei markiert sind, automatisch auf explizite Inhalte prüfen.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Unter „Entdecken“ aufgeführte Communitys müssen die Nachrichten aller Mitglieder prüfen. Solange deine Community unter „Entdecken“ aufgeführt ist, kannst du diese Einstellung nicht ändern.';

  @override
  String get guildSettingsContentFilterOff => 'Aus';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Community selbst moderieren lassen';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Mitglieder ohne Rollen filtern';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Für die meisten Communitys empfohlen';

  @override
  String get guildSettingsContentFilterAll => 'Alle filtern';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Maximaler Schutz für familienfreundliche Bereiche';

  @override
  String get guildSettingsContentWarningToggle => 'Inhaltswarnung anzeigen';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Schaltet eine Zustimmungsaufforderung vor dem Betreten eines Kanals um.';

  @override
  String get guildSettingsContentWarningText => 'Benutzerdefinierter Warntext';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Dieser Inhalt ist sensibel.';

  @override
  String get guildSettingsModeration2faTitle => '2FA-Anforderung';

  @override
  String get guildSettingsModeration2faDescription =>
      'Fordere Zwei-Faktor-Authentifizierung für Moderatoren an, bevor sie verbannen, kicken, stumm schalten oder Nachrichten entfernen können.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      '2FA für Moderationsaktionen erforderlich';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Aktiviere die 2FA für deinen Account, um diese Einstellung zu ändern';

  @override
  String get guildSettingsEmojiSearchHint => 'Emojis suchen';

  @override
  String get guildSettingsEmojiUploadTitle => 'Emoji hochladen';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Emoji-Slots';

  @override
  String get guildSettingsEmojiDropZone => 'Emoji-Dateien hierher ziehen';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Emojis konnten nicht geladen werden. Bitte versuche es später noch einmal.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Keine Emojis gefunden, die deiner Suche entsprechen.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Du hast die maximale Anzahl an Emojis erreicht. Lösche vorhandene Emojis, um Platz zu schaffen.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Emoji-Namen müssen mindestens 2 Zeichen lang sein und können Buchstaben, Zahlen und Unterstriche enthalten. Emojis dürfen $maxSize nicht überschreiten. Statische Bilder werden automatisch auf 128x128 Pixel skaliert und komprimiert. Animierte Emojis und SVGs müssen bereits die Größenbeschränkung einhalten.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Einige Emojis konnten nicht hinzugefügt werden';

  @override
  String get guildSettingsEmojiRenameTitle => 'Emoji umbenennen';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2–32 Zeichen, Buchstaben, Zahlen, Unterstriche.';

  @override
  String get guildSettingsEmojiColumnName => 'Name';

  @override
  String get guildSettingsEmojiColumnUploader => 'Hochgeladen von';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Emoji löschen';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Löschen Sie :$name:? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Dieses Emoji aus Speicher und CDN löschen';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Der Emoji-Name muss mindestens 2 Zeichen lang sein';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Der Emoji-Name darf höchstens 32 Zeichen lang sein';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Ungültiger Emoji-Name';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Emoji konnte nicht umbenannt werden';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Emoji konnte nicht gelöscht werden';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Anderen erlauben, deine Emojis zu klonen';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Wenn aktiviert, können Mitglieder anderer Communitys den In-App-\"Klonen\"-Shortcut für deine benutzerdefinierten Emojis verwenden. Dies hindert sie nicht daran, das Bild zu speichern und selbst hochzuladen.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Anderen erlauben, deine Sticker zu klonen';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Wenn aktiviert, können Mitglieder anderer Communitys die In-App-\"Klonen\"-Verknüpfung für deine benutzerdefinierten Sticker verwenden. Dies hindert sie nicht daran, das Bild zu speichern und selbst hochzuladen.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Nur Mitglieder mit der Berechtigung \"$permission\" können dies ändern.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Emoji-Klonen konnte nicht aktualisiert werden';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Sticker-Klonen konnte nicht aktualisiert werden';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Nicht animierte Emojis ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Animierte Emojis ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Sticker suchen';

  @override
  String get guildSettingsStickerSlotsTitle => 'Sticker-Slots';

  @override
  String get guildSettingsStickerUploadTitle => 'Sticker hochladen';

  @override
  String get guildSettingsStickerDropZone =>
      'Ziehe eine Sticker-Datei hierher (immer nur eine)';

  @override
  String get guildSettingsStickerDensity => 'Sticker-Dichte';

  @override
  String get guildSettingsStickerDensityCozy => 'Gemütlich';

  @override
  String get guildSettingsStickerDensityCompact => 'Kompakt';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Sticker konnten nicht geladen werden';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Beim Laden der Sticker ist ein Fehler aufgetreten. Bitte versuche es erneut.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Keine Sticker gefunden, die deiner Suche entsprechen.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Du hast die maximale Anzahl an Stickern erreicht. Lösche vorhandene Sticker, um Platz zu schaffen.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Sticker werden mit 320x320 Pixeln gespeichert und dürfen $maxSize nicht überschreiten. Statische Bilder werden automatisch skaliert und komprimiert. Animierte Sticker und SVGs müssen bereits die Größenbeschränkung einhalten.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Sticker hinzufügen';

  @override
  String get guildSettingsStickerEditTitle => 'Sticker bearbeiten';

  @override
  String get guildSettingsStickerNameLabel => 'Name';

  @override
  String get guildSettingsStickerNameHint => 'Mein toller Sticker';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Beschreibung';

  @override
  String get guildSettingsStickerDescriptionHint => 'Sticker beschreiben';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Tags ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Tag hinzufügen';

  @override
  String get guildSettingsStickerTagAdd => 'Hinzufügen';

  @override
  String get guildSettingsStickerNameRequired => 'Name ist erforderlich';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Name muss mindestens 2 Zeichen lang sein';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Name muss aus maximal 30 Zeichen bestehen';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Beschreibung muss 500 Zeichen oder weniger haben';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Sticker konnte nicht erstellt werden';

  @override
  String get guildSettingsStickerDeleteTitle => 'Sticker löschen';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return '„$name“ löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Diesen Sticker aus Speicher und CDN löschen';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Dieser Sticker konnte nicht gelöscht werden';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Um einen Webhook zu erstellen, öffne $channelSettingsPath. Du kannst alle vorhandenen Webhooks hier weiterhin bearbeiten und organisieren.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Gebannte Nutzer';

  @override
  String get guildSettingsInvitesTableInviter => 'Einlader';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanal';

  @override
  String get guildSettingsInvitesTableCode => 'Code';

  @override
  String get guildSettingsInvitesTableUses => 'Nutzungen';

  @override
  String get guildSettingsInvitesTableCreated => 'Erstellt';

  @override
  String get guildSettingsInvitesTableExpires => 'Läuft ab';

  @override
  String get guildSettingsAuditLogFilterUser => 'Nach Nutzer filtern';

  @override
  String get guildSettingsAuditLogFilterAction => 'Nach Aktion filtern';

  @override
  String get createDm => 'Neue Direktnachricht';

  @override
  String get createGroupDm => 'Gruppen-DM erstellen';

  @override
  String get createDmNewMessage => 'Neue Nachricht';

  @override
  String get createDmSelectFriends => 'Freunde auswählen';

  @override
  String get createDmChooseFriendsSubtitle => 'Wähle Freunde zum Chatten aus.';

  @override
  String get createDmSearchFriends => 'Freunde suchen';

  @override
  String get createDmNoFriendsFound => 'Keine Freunde gefunden';

  @override
  String get createDmNoFriendsYet => 'Du hast noch keine Freunde';

  @override
  String get createDmClaimToStartDms =>
      'Beanspruche deinen Account, um DMs zu beginnen.';

  @override
  String get createDmVerifyToStartDms =>
      'Bestätige deine E-Mail-Adresse, um DMs zu starten.';

  @override
  String get createDmVerifyYourEmail => 'E-Mail-Adresse bestätigen';

  @override
  String get createDmNewGroup => 'Neue Gruppe';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Neue Gruppe mit $userName erstellen';
  }

  @override
  String get createDmConfirmNewGroup => 'Neue Gruppe bestätigen';

  @override
  String get createDmCreateNewGroup => 'Neue Gruppe erstellen';

  @override
  String createDmRemoveFriend(String displayName) {
    return '$displayName entfernen';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Du hast bereits eine Gruppe mit diesen Nutzern. Möchtest du wirklich eine neue erstellen? Das ist auch in Ordnung!';

  @override
  String get createDmNoActivityYet => 'Noch keine Aktivität';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Einige Nutzer können nicht hinzugefügt werden';

  @override
  String get createDmCreateWithoutThem => 'Ohne sie erstellen';

  @override
  String get createDmUnaddableIntro =>
      'Die folgenden Personen können dieser Gruppen-DM nicht hinzugefügt werden:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Die Gruppen-DM mit den verbleibenden $count Empfänger(n) erstellen und die anderen überspringen?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Keine verbleibenden Empfänger, um eine Gruppen-DM zu erstellen.';

  @override
  String get createDmUnaddableUserNotFound => 'Nutzer nicht gefunden';

  @override
  String get createDmUnaddableBlocked =>
      'Du kannst diesem Nutzer keine Nachricht senden';

  @override
  String get createDmUnaddableNotFriends => 'Nicht auf deiner Freundesliste';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Erlaubt nicht, zu Gruppen-DMs hinzugefügt zu werden';

  @override
  String get dmListMessagesTitle => 'Nachrichten';

  @override
  String get dmListDirectMessagesTitle => 'Direktnachrichten';

  @override
  String get dmListFriendsButton => 'Freunde';

  @override
  String get keybindsSearchShortcuts => 'Tastenkombinationen suchen';

  @override
  String get keybindSectionDefaults => 'Standard';

  @override
  String get keybindSectionMessages => 'Nachrichten';

  @override
  String get keybindSectionNavigation => 'Navigation';

  @override
  String get keybindSectionDragAndDrop => 'Ziehen und ablegen';

  @override
  String get keybindSectionChat => 'Chat';

  @override
  String get keybindSectionVoiceAndVideo => 'Sprach- und Videoanrufe';

  @override
  String get keybindSectionMisc => 'Verschiedenes';

  @override
  String get keybindActionShowShortcutsList => 'Tastenkombinationen anzeigen';

  @override
  String get keybindActionCopyText => 'Text kopieren';

  @override
  String get keybindActionMarkUnread => 'Als ungelesen markieren';

  @override
  String get keybindActionFocusTextarea => 'Textfeld fokussieren';

  @override
  String get keybindActionSwitchCommunities => 'Zwischen Communitys wechseln';

  @override
  String get keybindActionSwitchChannels => 'Zwischen Kanälen wechseln';

  @override
  String get keybindActionHistoryBack => 'Im Kanalverlauf zurückgehen';

  @override
  String get keybindActionHistoryForward =>
      'Im Kanalverlauf vorwärts navigieren';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Zwischen ungelesenen Kanälen springen';

  @override
  String get keybindActionJumpMentionChannels =>
      'Zwischen ungelesenen Kanälen mit Erwähnungen springen';

  @override
  String get keybindActionJumpCurrentCall => 'Zum aktuellen Anruf springen';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Zwischen letzter Community und DMs wechseln';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Zur vorherigen Community oder zu DMs wechseln';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Zur nächsten Community oder zu DMs wechseln';

  @override
  String get keybindActionGoToDms => 'Zu Direktnachrichten';

  @override
  String get keybindActionGoToFirstCommunity => 'Zur ersten Community';

  @override
  String get keybindActionGoToSecondCommunity => 'Zur zweiten Community';

  @override
  String get keybindActionGoToThirdCommunity => 'Zur dritten Community';

  @override
  String get keybindActionGoToFourthCommunity => 'Zur vierten Community';

  @override
  String get keybindActionGoToFifthCommunity => 'Zur fünften Community gehen';

  @override
  String get keybindActionGoToSixthCommunity => 'Zur sechsten Community';

  @override
  String get keybindActionGoToSeventhCommunity => 'Zur siebten Community';

  @override
  String get keybindActionGoToEighthCommunity => 'Zur achten Community gehen';

  @override
  String get keybindActionToggleQuickSwitcher => 'Schnellwechsler umschalten';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Eine Community erstellen oder einer beitreten';

  @override
  String get keybindActionStartDragAndDrop => 'Ziehen und Ablegen starten';

  @override
  String get keybindActionMove => 'Verschieben';

  @override
  String get keybindActionDropItem => 'Objekt ablegen';

  @override
  String get keybindActionCancel => 'Abbrechen';

  @override
  String get keybindActionMarkCommunityRead =>
      'Community als gelesen markieren';

  @override
  String get keybindActionMarkChannelRead => 'Kanal als gelesen markieren';

  @override
  String get keybindActionStartGroupDm => 'Gruppen-DM starten';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Angepinnte Nachrichten umschalten';

  @override
  String get keybindActionToggleInbox => 'Posteingang umschalten';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Obersten Posteingangskanal als gelesen markieren';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Alle Posteingangskanäle als gelesen markieren';

  @override
  String get keybindActionToggleMemberList =>
      'Mitgliederliste oder Sprachchat ein-/ausblenden';

  @override
  String get keybindActionToggleEmojiPicker => 'Emoji-Auswahl ein-/ausschalten';

  @override
  String get keybindActionToggleGifPicker => 'GIF-Auswahl ein-/ausschalten';

  @override
  String get keybindActionToggleStickerPicker =>
      'Sticker-Auswahl ein-/ausblenden';

  @override
  String get keybindActionScrollChatUp => 'Chat nach oben scrollen';

  @override
  String get keybindActionScrollChatDown => 'Chat nach unten scrollen';

  @override
  String get keybindActionJumpOldestUnread =>
      'Zur ältesten ungelesenen Nachricht springen';

  @override
  String get keybindActionFocusComposer => 'Textfeld fokussieren';

  @override
  String get keybindActionUploadFile => 'Datei hochladen';

  @override
  String get keybindActionCopyChannelLink => 'Kanallink kopieren';

  @override
  String get keybindActionToggleSavedMedia => 'Gespeicherte Medien umschalten';

  @override
  String get keybindActionSendVoiceMessage => 'Sprachnachricht senden';

  @override
  String get keybindActionAnswerCall => 'Eingehenden Anruf annehmen';

  @override
  String get keybindActionDeclineCall => 'Eingehenden Anruf ablehnen';

  @override
  String get keybindActionStartDmCall =>
      'Anruf in einer DM oder einer Gruppe starten';

  @override
  String get keybindActionToggleSoundboard => 'Soundboard umschalten';

  @override
  String get keybindActionToggleCompactCallView =>
      'Kompakte Anrufansicht erweitern oder minimieren';

  @override
  String get keybindActionPushToTalkPriority => 'Push-to-Talk (Priorität)';

  @override
  String get keybindActionVoiceActivityPriority => 'Sprachaktivitätspriorität';

  @override
  String get keybindActionOpenHelp => 'Hilfe öffnen';

  @override
  String get keybindActionSearchMessages => 'Nachrichten suchen';

  @override
  String get keybindActionOpenContextMenu => 'Kontextmenü öffnen';

  @override
  String get keybindActionOpenSettings => 'Einstellungen öffnen';

  @override
  String get keybindActionOpenThemeStudio => 'Designstudio-Pop-out öffnen';

  @override
  String get keybindActionZoomIn => 'Vergrößern';

  @override
  String get keybindActionZoomOut => 'Verkleinern';

  @override
  String get keybindActionZoomReset => 'Zoom zurücksetzen';

  @override
  String get clipboardPasteFailed =>
      'Konnte nicht einfügen. Die Zwischenablage war leer oder für diese App gesperrt.';

  @override
  String get homeQuickActionDms => 'Direktnachrichten';

  @override
  String get assistantNeedsLogin => 'Open the app and sign in first.';

  @override
  String get assistantNotInVoice => 'Du bist in keinem Anruf.';

  @override
  String get assistantNotFound => 'Couldn\'t find that.';

  @override
  String get assistantDmsDisabled =>
      'Direktnachrichten sind auf dieser Instanz deaktiviert.';

  @override
  String get assistantFailed => 'Couldn\'t complete that.';

  @override
  String get assistantOkMuted => 'Stummgeschaltet.';

  @override
  String get assistantOkUnmuted => 'Stummschaltung aufgehoben.';

  @override
  String get assistantOkLeftVoice => 'Sprachkanal verlassen.';

  @override
  String get assistantOkJoinedVoice => 'Sprachkanal wird betreten.';

  @override
  String get assistantOkStartedCall => 'Anruf wird gestartet.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Status auf $status gesetzt.';
  }

  @override
  String get assistantOkOpened => 'Opening the app.';

  @override
  String get assistantOkMessageSent => 'Nachricht gesendet.';

  @override
  String get assistantOkCustomStatusSet => 'Eigener Status aktualisiert.';

  @override
  String get assistantOkCustomStatusCleared => 'Eigener Status gelöscht.';

  @override
  String get guildNavbarAnnouncementChannel => 'Ankündigungskanal';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Veröffentliche Updates, denen andere Communitys in ihren eigenen Kanälen folgen können';

  @override
  String get channelDetailsAnnouncementChannel => 'Ankündigungskanal';

  @override
  String get channelSettingsAnnouncementChannel => 'Ankündigungskanal';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Ermöglicht anderen Communitys, diesem Kanal zu folgen und Kopien deiner Veröffentlichungen zu erhalten.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Kein Ankündigungskanal mehr?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Kanäle folgen diesem Kanal. Wenn du ihn in einen Textkanal umwandelst, werden diese Verknüpfungen entfernt.',
      one:
          '$count Kanal folgt diesem Kanal. Wenn du ihn in einen Textkanal umwandelst, wird diese Verknüpfung entfernt.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Wenn du diesen Kanal in einen Textkanal umwandelst, folgt ihm kein Kanal mehr.';

  @override
  String get channelSettingsConvertChannel => 'Umwandeln';

  @override
  String get channelSettingsConvertFailed =>
      'Kanal konnte nicht umgewandelt werden';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Diesem Kanal folgen noch andere Kanäle. Entferne diese Verknüpfungen, bevor du ihn umwandelst.';

  @override
  String get channelMenuFollow => 'Kanal folgen';

  @override
  String get channelFollowTitle => 'Diesem Kanal folgen';

  @override
  String get channelFollowBody =>
      'Wähle, wohin die veröffentlichten Nachrichten gesendet werden sollen. Du kannst jederzeit in den Community-Einstellungen → Webhooks entfolgen.';

  @override
  String get channelFollowCommunity => 'Community';

  @override
  String get channelFollowChannel => 'Kanal';

  @override
  String get channelFollowAgeWarning =>
      'Dies ist ein Kanal mit Altersbeschränkung. Updates können nur an Kanäle mit Altersbeschränkung gesendet werden.';

  @override
  String get channelFollowContentWarning =>
      'Dieser Kanal hat eine Inhaltswarnung. Updates können nur an Kanäle mit einer Inhaltswarnung oder einer Altersbeschränkung gesendet werden.';

  @override
  String get channelFollowHiddenHint =>
      'Communitys und Kanäle, in denen du Webhooks nicht verwalten kannst, sind ausgeblendet.';

  @override
  String get channelFollowEmpty =>
      'Du kannst in keiner Community Webhooks verwalten. Bitte einen Admin, diesem Kanal zu folgen.';

  @override
  String get channelFollowSubmit => 'Folgen';

  @override
  String get channelFollowFailed => 'Diesem Kanal konnte nicht gefolgt werden.';

  @override
  String get channelFollowSuccessTitle => 'Updates sind unterwegs!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Nachrichten, die in $sourceName veröffentlicht werden, erscheinen in #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Verstanden!';

  @override
  String get channelFollowBarrier =>
      'Folge diesem Kanal, um diese Ankündigungen in einem Kanal deiner Wahl zu erhalten.';

  @override
  String get channelHeaderFollow => 'Kanal folgen';

  @override
  String get chatMessagePublish => 'Veröffentlichen';

  @override
  String get chatMessagePublished => 'Veröffentlicht';

  @override
  String get chatMessagePublishConfirmTitle => 'Nachricht veröffentlichen?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Dadurch wird eine Kopie an jeden Kanal gesendet, der diesem folgt.';

  @override
  String get chatMessagePublishedToast => 'Nachricht veröffentlicht';

  @override
  String get chatMessageAlreadyPublished =>
      'Diese Nachricht ist bereits veröffentlicht.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Nachricht konnte nicht veröffentlicht werden';

  @override
  String get chatMessagePublishFailedBody =>
      'Etwas ist schiefgelaufen. Versuche es gleich noch einmal.';

  @override
  String get chatMessagePublishLimitTitle => 'Langsamer';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Du kannst in $duration wieder veröffentlichen.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Du veröffentlichst zu schnell. Versuche es gleich noch einmal.';

  @override
  String get chatMessageDeletePublished =>
      'Dadurch werden auch die Kopien entfernt, die an Kanäle gesendet wurden, die diesem Kanal folgen.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Veröffentlichte Nachricht bearbeiten?';

  @override
  String get chatMessageEditPublishedBody =>
      'Dies aktualisiert die Kopien, die an Kanäle gesendet wurden, die diesem Kanal folgen.';

  @override
  String get chatMessageEditPublishedSave => 'Speichern';

  @override
  String get chatMessageEditLimitTitle => 'Langsamer';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Du kannst diese veröffentlichte Nachricht in $duration erneut bearbeiten.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Du bearbeitest diese veröffentlichte Nachricht zu schnell. Versuche es gleich noch einmal.';

  @override
  String get chatMessageOriginalDeleted => '[Originalnachricht gelöscht]';

  @override
  String get userTagCommunity => 'Community';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username lässt diesen Kanal jetzt $source folgen. Dort veröffentlichte Nachrichten erscheinen hier.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username lässt diesen Kanal jetzt $source folgen.';
  }

  @override
  String get publishNudgeNotSent => 'Noch nicht an Follower gesendet.';

  @override
  String get publishNudgeHideForever => 'Nicht mehr anzeigen';

  @override
  String get publishNudgeDismiss => 'Schließen';

  @override
  String get channelSettingsFollowedChannels => 'Gefolgte Kanäle';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Ankündigungskanäle, denen dieser Kanal folgt. Entfolge, um keine Kopien mehr zu erhalten.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Ankündigungskanäle, denen Kanäle in dieser Community folgen.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Von $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Updates sind pausiert, da der Quellkanal nicht mehr verfügbar ist.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return '$name entfolgen?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Dieser Kanal empfängt dann keine Kopien mehr von diesem Ankündigungskanal.';

  @override
  String get channelSettingsUnfollow => 'Entfolgen';

  @override
  String get crosspostCommunityTitle => 'Community';

  @override
  String get crosspostGoToCommunity => 'Zur Community';

  @override
  String get crosspostJoinCommunity => 'Community beitreten';

  @override
  String get crosspostSourceFailed =>
      'Diese Community konnte nicht geladen werden. Versuche es gleich noch einmal.';

  @override
  String crosspostMembers(int count) {
    return '$count Mitglieder';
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
      other: '$count Minuten',
      one: '$count Minute',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sekunden',
      one: '$count Sekunde',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Nicht unterstützter Kanaltyp';

  @override
  String get channelUnsupportedBody =>
      'Diese Version der App unterstützt diesen Kanaltyp nicht.';

  @override
  String get channelDetailsUnsupportedChannel => 'Nicht unterstützter Kanal';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Beiträge nach Thema und Schlagwörtern organisiert';

  @override
  String get forumChannelTypeMedia => 'Medien';

  @override
  String get forumChannelTypeMediaDescription =>
      'Beiträge rund um Bilder und Videos';

  @override
  String get forumNewPost => 'Neuer Beitrag';

  @override
  String get forumNewMediaPost => 'Neuer Medienbeitrag';

  @override
  String get forumSearchPosts => 'Beiträge durchsuchen';

  @override
  String get forumViewOptions => 'Sortieren und Ansicht';

  @override
  String get forumSearchIndexing =>
      'Die Suche wird für diese Community noch vorbereitet. Beiträge erscheinen hier, sobald sie bereit ist.';

  @override
  String get forumNoPosts => 'Noch keine Beiträge';

  @override
  String get forumNoPostsHint =>
      'Sei der Erste, der hier eine Unterhaltung beginnt.';

  @override
  String get forumNoSearchResults => 'Keine Beiträge entsprechen deiner Suche';

  @override
  String get forumNoSearchResultsHint =>
      'Versuche andere Wörter oder lösche den Tag-Filter.';

  @override
  String get forumCreateFirstPost => 'Ersten Beitrag erstellen';

  @override
  String get forumOlderPosts => 'Ältere Beiträge';

  @override
  String get forumPostsLoadFailed =>
      'Die Beiträge konnten nicht geladen werden.';

  @override
  String get forumRetry => 'Erneut versuchen';

  @override
  String get forumPostPinned => 'Angepinnt';

  @override
  String get forumPostLocked => 'Gesperrt';

  @override
  String get forumPostArchived => 'Archiviert';

  @override
  String get forumPostNewBadge => 'Neu';

  @override
  String get forumPostStarterDeleted =>
      'Die ursprüngliche Nachricht wurde gelöscht.';

  @override
  String get forumPostBlockedAuthor =>
      'Beitrag von jemandem, den du blockiert hast';

  @override
  String get threadBlockedAuthor =>
      'Thread von jemandem, den du blockiert hast';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Nachrichten',
      one: '$count neue Nachricht',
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
  String get forumPostReact => 'Standardreaktion hinzufügen';

  @override
  String get forumOpenPost => 'Beitrag öffnen';

  @override
  String get forumEditTags => 'Tags bearbeiten';

  @override
  String get forumSaveTags => 'Tags speichern';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wähle bis zu $count Tags.',
      one: 'Wähle bis zu $count Tag.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Beitrag anheften';

  @override
  String get forumUnpinPost => 'Anheftung des Beitrags aufheben';

  @override
  String get forumMarkPostRead => 'Als gelesen markieren';

  @override
  String get forumReportPost => 'Beitrag melden';

  @override
  String get forumCopyPostLink => 'Link kopieren';

  @override
  String get forumPostGuidelines => 'Richtlinien für Beiträge';

  @override
  String get forumGuidelinesPlaceholder =>
      'Erkläre, was hier gepostet werden soll und wie.';

  @override
  String get forumPostTitle => 'Titel';

  @override
  String get forumPostMessage => 'Nachricht';

  @override
  String get forumPostMessagePlaceholder =>
      'Schreib die erste Nachricht deines Beitrags';

  @override
  String get forumPostMediaPlaceholder => 'Bildunterschrift hinzufügen';

  @override
  String get forumPostTags => 'Tags';

  @override
  String get forumPostTagsRequired => 'Tags (erforderlich)';

  @override
  String get forumPostAddMedia => 'Medien hinzufügen';

  @override
  String get forumPostAddFile => 'Datei hinzufügen';

  @override
  String get forumPostRemoveAttachment => 'Anhang entfernen';

  @override
  String get forumPostSubmit => 'Posten';

  @override
  String get forumPostTitleRequired => 'Gib deinem Beitrag einen Titel.';

  @override
  String get forumPostMediaRequired =>
      'Füge mindestens ein Bild oder Video hinzu, um hier zu posten.';

  @override
  String get forumPostContentRequired =>
      'Schreib eine Nachricht oder füge eine Datei hinzu.';

  @override
  String get forumSortLatestActivity => 'Kürzlich aktiv';

  @override
  String get forumSortCreationTime => 'Erstellungsdatum';

  @override
  String get forumLayoutList => 'Listenansicht';

  @override
  String get forumLayoutGallery => 'Galerieansicht';

  @override
  String get forumNewPostsUnread => 'Neue Beiträge als ungelesen anzeigen';

  @override
  String get forumNewPostsUnreadDescription =>
      'Diesen Kanal als ungelesen markieren, wenn jemand einen Beitrag erstellt.';

  @override
  String get forumPostSlowmode => 'Slowmode für Beiträge';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Wartezeit zwischen dem Erstellen von Beiträgen. \"$bypassSlowmodePermissionLabel\" kann diese umgehen.';
  }

  @override
  String get forumMessageSlowmode => 'Slowmode für Nachrichten in Beiträgen';

  @override
  String get forumMessageSlowmodeDescription =>
      'Slowmode, der für Nachrichten in neuen Beiträgen gilt.';

  @override
  String get forumDefaultAutoArchive => 'Nach Inaktivität ausblenden';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Neue Beiträge werden nach dieser Zeit ohne Aktivität archiviert.';

  @override
  String get forumDefaultReaction => 'Standardreaktion';

  @override
  String get forumSetDefaultReaction => 'Emoji auswählen';

  @override
  String get forumChangeDefaultReaction => 'Ändern';

  @override
  String get forumRemoveDefaultReaction => 'Entfernen';

  @override
  String get forumDefaultSortOrder => 'Standard-Sortierung';

  @override
  String get forumDefaultLayout => 'Standardlayout';

  @override
  String get forumTagMatchSetting => 'Tag-Filter';

  @override
  String get forumTagMatchSome => 'Einem der ausgewählten Tags entsprechen';

  @override
  String get forumTagMatchAll => 'Allen ausgewählten Tags entsprechen';

  @override
  String get forumRequireTag => 'Tags verpflichtend';

  @override
  String get forumRequireTagDescription =>
      'Beim Erstellen eines Beitrags muss mindestens ein Tag ausgewählt werden.';

  @override
  String get forumHideMediaDownloads => 'Medien-Download-Optionen ausblenden';

  @override
  String get forumHideMediaDownloadsDescription =>
      '„Herunterladen“, „Im Browser öffnen“ und „Link kopieren“ für Bilder und Videos in Beiträgen ausblenden.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tags ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Tags helfen dabei, Beiträge zu finden und zu filtern. Moderierte Tags können nur Moderatoren vergeben.';

  @override
  String get forumCreateTag => 'Tag erstellen';

  @override
  String get forumEditTag => 'Tag bearbeiten';

  @override
  String get forumSaveTag => 'Tag speichern';

  @override
  String get forumDeleteTag => 'Tag löschen';

  @override
  String get forumTagName => 'Tag-Name';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Emoji entfernen';

  @override
  String get forumTagModerated => 'Nur Moderatoren können ihn vergeben';

  @override
  String get forumTagModeratedDescription =>
      'Nur Mitglieder, die Threads verwalten können, können diesen Tag vergeben oder entfernen.';

  @override
  String get forumTagModeratedBadge => 'Moderiert';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Du kannst in $seconds Sekunden wieder posten.',
      one: 'Du kannst in $seconds Sekunde wieder posten.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Im P2P-Modus starten?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Audio und Video werden direkt zwischen den Teilnehmenden übertragen, mit geringerer Latenz. Andere Teilnehmende können deine IP-Adresse sehen. Bis zu $maxParticipants Personen können teilnehmen. Wer keine direkte Verbindung herstellen kann, kann erst teilnehmen, wenn jemand zu einem Standardanruf wechselt.';
  }

  @override
  String get voiceP2pStartConfirm => 'Im P2P-Modus starten';

  @override
  String get voiceP2pStartStandard => 'Standardanruf starten';

  @override
  String get voiceP2pJoinTitle => 'An einem P2P-Anruf teilnehmen?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Bei diesem Anruf verbinden sich die Teilnehmenden direkt. Andere Teilnehmende können deine IP-Adresse sehen. Bis zu $maxParticipants Personen können teilnehmen. Wenn du keine direkte Verbindung herstellen kannst, kannst du erst teilnehmen, wenn jemand zu einem Standardanruf wechselt.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'In diesem Kanal sind nur P2P-Anrufe erlaubt. Die Teilnehmenden verbinden sich direkt und können deine IP-Adresse sehen. Bis zu $maxParticipants Personen können teilnehmen. Wenn du keine direkte Verbindung herstellen kannst, kannst du nicht teilnehmen.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Beitreten';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Nicht mehr fragen, immer zustimmen';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel => 'P2P-Anrufen immer zustimmen';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'P2P-Anrufen ohne Nachfrage beitreten. Andere Teilnehmende können deine IP-Adresse sehen.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Direkte Verbindung. Medien sind zwischen den Teilnehmern verschlüsselt.';

  @override
  String get voiceP2pSwitchToStandard => 'Zum Standardanruf wechseln';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Alle im Anruf wechseln zu einem Standardanruf über den Server.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Es konnte keine direkte Verbindung hergestellt werden. Verlasse den Anruf oder lass alle zu einem Standardanruf wechseln.';

  @override
  String get voiceP2pUnavailableError =>
      'P2P-Anrufe sind derzeit nicht verfügbar.';

  @override
  String get voiceP2pConsentRequiredError =>
      'Dieser Anruf ist ein P2P-Anruf und braucht deine Zustimmung zum Beitreten.';

  @override
  String get voiceChannelFullError => 'Dieser Anruf ist voll.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Bildschirmfreigabe von diesem Gerät ist in P2P-Anrufen nicht verfügbar.';

  @override
  String get channelMenuJoinP2p => 'P2P-Anruf starten';

  @override
  String get channelSettingsRtcP2pLabel => 'Nur P2P-Anrufe';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Die Teilnehmenden verbinden sich direkt und können gegenseitig ihre IP-Adressen sehen. Alle müssen vor dem Beitreten zustimmen. Bis zu $maxParticipants Personen können teilnehmen.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Keine direkte Verbindung zu $name möglich';
  }

  @override
  String get favoritesRenameCategory => 'Kategorie umbenennen';

  @override
  String get friendAcceptFailedTitle =>
      'Freundschaftsanfrage konnte nicht angenommen werden';

  @override
  String get friendAcceptUnavailable =>
      'Diese Freundschaftsanfrage ist nicht mehr verfügbar. Aktualisiere die Seite und versuche es erneut.';

  @override
  String get friendAcceptClaimToAccept =>
      'Schließe die Registrierung ab, um Freundschaftsanfragen anzunehmen.';

  @override
  String get friendAcceptFailedMessage =>
      'Freundschaftsanfrage konnte nicht angenommen werden. Bitte versuche es erneut.';

  @override
  String get friendCancelFailedTitle =>
      'Freundschaftsanfrage konnte nicht zurückgezogen werden';

  @override
  String get friendIgnoreFailedTitle =>
      'Freundschaftsanfrage konnte nicht ignoriert werden';

  @override
  String get friendIgnoreFailedMessage =>
      'Freundschaftsanfrage konnte nicht ignoriert werden. Bitte versuche es erneut.';

  @override
  String get friendRemoveFailedTitle => 'Freund konnte nicht entfernt werden';

  @override
  String get friendRemoveFailedMessage =>
      'Freund konnte nicht entfernt werden. Bitte versuche es noch einmal.';

  @override
  String get userBlockFailedTitle => 'Nutzer konnte nicht blockiert werden';

  @override
  String get userBlockSystemAccount =>
      'Dieser Account kann nicht blockiert werden.';

  @override
  String get userBlockFailedMessage =>
      'Nutzer konnte nicht blockiert werden. Versuche es noch einmal.';

  @override
  String get userUnblockFailedTitle =>
      'Blockierung des Nutzers konnte nicht aufgehoben werden';

  @override
  String get userUnblockFailedMessage =>
      'Blockierung dieses Nutzers konnte nicht aufgehoben werden. Bitte versuche es erneut.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Freundschaftsanfrage an $userName zurückziehen?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Etwas ist schiefgelaufen';

  @override
  String get errorUnexpectedTryAgain =>
      'Es ist ein unerwarteter Fehler aufgetreten. Bitte versuche es noch einmal.';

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
  String get errorMessagingPausedTitle =>
      'Das Senden von Nachrichten ist pausiert';

  @override
  String get errorMessagingPausedMessage =>
      'Das Senden von Nachrichten ist für deinen Account pausiert. Schau in deine E-Mails, dort erfährst du, wie es mit einem kurzen Schritt weitergeht.';

  @override
  String get errorFeatureDisabledTitle => 'Funktion vorübergehend deaktiviert';

  @override
  String get errorFeatureDisabledMessage =>
      'Diese Funktion ist pausiert. Versuche es später erneut.';

  @override
  String get dmErrorStartConversationTitle =>
      'Konversation konnte nicht gestartet werden';

  @override
  String get dmErrorCannotMessageMessage =>
      'Möglicherweise akzeptiert die Person keine Nachrichten von dir, oder ihr teilt euch keine Community mehr.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Dieser Benutzer existiert nicht mehr. Aktualisiere die Seite und versuche es erneut.';

  @override
  String get dmErrorClaimMessage =>
      'Du musst deinen Account beanspruchen, bevor du eine Direktnachricht starten kannst.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Du musst deine E-Mail-Adresse bestätigen, bevor du eine Direktnachricht starten kannst.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Diese Gruppe hat zu viele Mitglieder';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Du hast mehr Personen hinzugefügt, als eine Gruppen-DM erlaubt. Entferne ein paar und versuche es erneut.';

  @override
  String get dmErrorMaxGroupDmsTitle =>
      'Du hast die Gruppen-DM-Grenze erreicht';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Du oder jemand, den du hinzufügst, hat bereits die maximale Anzahl offener Gruppen-DMs erreicht. Verlasse eine und versuche es erneut.';

  @override
  String get groupDmAddFailedTitle => 'Hinzufügen zur Gruppe fehlgeschlagen';

  @override
  String get groupDmInviteFailedTitle =>
      'Einladungslink konnte nicht erstellt werden';

  @override
  String get dmCloseFailedTitle => 'DM konnte nicht geschlossen werden';

  @override
  String get groupDmLeaveFailedTitle => 'Gruppe konnte nicht verlassen werden';

  @override
  String get inviteJoinFailedTitle =>
      'Der Community konnte nicht beigetreten werden';

  @override
  String get inviteErrorPausedMessage =>
      'Admins haben Einladungen pausiert – du kannst jetzt nicht beitreten.';

  @override
  String get inviteErrorAtCapacityTitle => 'Community voll';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Diese Community hat die maximale Mitgliederanzahl erreicht und nimmt zurzeit keine neuen Mitglieder auf.';

  @override
  String get inviteErrorPresenceTitle => 'Gateway-Verbindung erforderlich';

  @override
  String get inviteErrorPresenceMessage =>
      'Temporäre Einladungen erfordern eine Live-Verbindung. Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get inviteErrorBannedTitle => 'Du wurdest gebannt';

  @override
  String get inviteErrorBannedMessage =>
      'Du wurdest aus dieser Community gebannt und kannst ihr nicht beitreten.';

  @override
  String get inviteErrorIpBannedTitle => 'Deine IP-Adresse ist gebannt';

  @override
  String get inviteErrorIpBannedMessage =>
      'Deine IP-Adresse wurde in dieser Community gebannt und du kannst ihr nicht beitreten.';

  @override
  String get inviteErrorClaimTitle => 'Accountverifizierung erforderlich';

  @override
  String get inviteErrorClaimMessage =>
      'Füge deinem Account zuerst eine E-Mail-Adresse und ein Passwort hinzu.';

  @override
  String get leaveCommunityFailedTitle =>
      'Community konnte nicht verlassen werden';

  @override
  String get leaveCommunityFailedMessage =>
      'Verlassen derzeit nicht möglich. Bitte versuche es gleich noch einmal.';

  @override
  String get chatSendFailedTitle => 'Deine Nachricht wurde nicht gesendet';

  @override
  String get chatSendFailedMessage =>
      'Versuche, deine Nachricht noch einmal zu senden.';

  @override
  String get chatSendTooQuickTitle => 'Du sendest zu schnell Nachrichten';

  @override
  String get chatRateLimitedMessage =>
      'Langsamer – warte einen Moment, bevor du es erneut versuchst.';

  @override
  String get chatMatureContentTitle => 'Inhalte für Erwachsene nicht erlaubt';

  @override
  String get chatMatureContentGuildMessage =>
      'Dieser Kanal ist nicht für nicht jugendfreie Inhalte markiert. Nicht jugendfreie Inhalte können nur in Kanälen gesendet werden, die dafür markiert sind. Bitte einen Moderator, diesen Kanal bei Bedarf zu aktualisieren.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Du oder die Person, mit der du chattest, hast dich entschieden, sensible Medien in Direktnachrichten zu blockieren. Jeder von euch kann dies in $settingsPath ändern.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Diese Gruppe ist nicht für Inhalte für Erwachsene markiert. Der Gruppenbesitzer kann „Inhalte für Erwachsene“ in den Gruppeneinstellungen aktivieren, wenn alle in der Gruppe 18 Jahre oder älter sind.';

  @override
  String get chatFileTooLargeTitle => 'Datei zu groß';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Eine oder mehrere Dateien, die du hochladen möchtest, überschreiten die maximale Größe von $maxSize pro Datei.';
  }

  @override
  String get chatHeavyTitle => 'Uff, ganz schön viel';

  @override
  String get chatReactionsHeavyMessage =>
      'An dieser Nachricht hängt ganz schön viel. Einige Reaktionen müssen entfernt werden, bevor du weitere hinzufügen kannst.';

  @override
  String get chatReactionTimedOut =>
      'Du kannst keine neuen Reaktionen hinzufügen, solange dein Timeout aktiv ist.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien',
      one: '$count Datei',
    );
    return 'Du kannst nur $_temp0 auf einmal hochladen. Versuche es mit weniger Dateien erneut.';
  }

  @override
  String get chatEditTooQuickTitle => 'Du bearbeitest Nachrichten zu schnell';

  @override
  String get chatEditFailedMessage =>
      'Versuche, deine Nachricht noch einmal zu bearbeiten.';

  @override
  String get chatDeleteTooQuickTitle => 'Du löschst Nachrichten zu schnell';

  @override
  String get chatDeleteTooQuickMessage =>
      'Warte einen Moment, bevor du weitere Nachrichten löschst.';

  @override
  String get chatDeleteFailedTitle => 'Nachricht konnte nicht gelöscht werden';

  @override
  String get chatDeleteFailedMessage =>
      'Versuche, diese Nachricht noch einmal zu löschen.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Anhang konnte nicht gelöscht werden';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Versuche noch einmal, diesen Anhang zu löschen.';

  @override
  String get chatAltTextFailedTitle =>
      'Alternativtext konnte nicht aktualisiert werden';

  @override
  String get chatAltTextUnknownMessage =>
      'Diese Nachricht existiert nicht mehr.';

  @override
  String get chatAltTextNoPermission =>
      'Du kannst diese Nachricht nicht bearbeiten.';

  @override
  String get chatAltTextUnavailable =>
      'Bearbeiten ist vorübergehend nicht verfügbar. Bitte versuche es später noch einmal.';

  @override
  String get chatAltTextFailedMessage =>
      'Alternativtext konnte nicht aktualisiert werden. Bitte versuche es erneut.';

  @override
  String get chatPinFailedTitle => 'Nachricht konnte nicht angepinnt werden';

  @override
  String get chatUnpinFailedTitle =>
      'Anheftung der Nachricht konnte nicht aufgehoben werden';

  @override
  String get chatPinFailedMessage =>
      'Es ist ein Fehler aufgetreten. Bitte versuche es später erneut.';

  @override
  String get chatPinBlockedMessage =>
      'Du kannst mit diesem Nutzer gerade nicht interagieren.';

  @override
  String get bookmarkLimitTitle => 'Lesezeichen-Limit erreicht';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lesezeichen',
      one: '$count Lesezeichen',
    );
    return 'Du hast $_temp0. Entferne eins, um ein weiteres hinzuzufügen.';
  }

  @override
  String get savedMediaLimitTitle =>
      'Maximale Anzahl gespeicherter Medien erreicht';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gespeicherten Medienelementen',
      one: '$count gespeicherten Medienelement',
    );
    return 'Du hast das Limit von $_temp0 erreicht. Entferne eins, um ein weiteres hinzuzufügen.';
  }

  @override
  String get errorContentBlockedTitle => 'Inhalt blockiert';

  @override
  String get errorContentBlockedMessage =>
      'Deine Aktion konnte nicht abgeschlossen werden, da sie von unseren Sicherheitssystemen als bedenklich eingestuft wurde. Wenn du glaubst, dass dies ein Fehler ist, kontaktiere bitte den Support.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Deine Aktion konnte nicht abgeschlossen werden, da sie von unseren Sicherheitssystemen als bedenklich eingestuft wurde. Wenn du glaubst, dass dies ein Fehler ist, kontaktiere bitte die Administratoren dieser Instanz.';

  @override
  String get channelDeletedToast => 'Kanal gelöscht';

  @override
  String get categoryDeletedToast => 'Kategorie gelöscht';

  @override
  String get channelDeleteNoPermissionTitle => 'Du kannst dies nicht löschen';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Du hast keine Berechtigung, diesen Kanal zu löschen.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Du hast keine Berechtigung, diese Kategorie zu löschen.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Bereits gelöscht';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Dieser Kanal existiert nicht mehr. Er wurde möglicherweise bereits gelöscht.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Diese Kategorie existiert nicht mehr. Sie wurde möglicherweise bereits gelöscht.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Kanal konnte nicht gelöscht werden';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Kategorie konnte nicht gelöscht werden';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Kanalberechtigungen konnten nicht aktualisiert werden';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Kanaleinstellungen konnten nicht gespeichert werden';

  @override
  String get emojiSlotsFullTitle => 'Keine Emoji-Slots verfügbar';

  @override
  String get stickerSlotsFullTitle => 'Keine Sticker-Slots verfügbar';

  @override
  String get emojiSomeFailedMessage =>
      'Überprüfe diese Dateien und versuche es noch einmal mit kleineren oder einfacheren Bildern.';

  @override
  String get emojiNameInvalidCharacters =>
      'Emoji-Namen dürfen nur Buchstaben, Zahlen und Unterstriche enthalten.';

  @override
  String get emojiErrorGoneTitle => 'Dieses Emoji existiert nicht mehr';

  @override
  String get emojiRenameGoneMessage =>
      'Es wurde möglicherweise gelöscht. Der Name wurde auf den vorherigen Wert zurückgesetzt.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Du kannst dieses Emoji nicht umbenennen';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Du hast keine Berechtigung, dieses Emoji umzubenennen. Der Name wurde auf den vorherigen Zustand zurückgesetzt.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Bitte warte einen Moment und versuche die Umbenennung erneut.';

  @override
  String get emojiRenameFailedMessage =>
      'Der Name wurde auf den vorherigen Zustand zurückgesetzt. Bitte versuche es in Kürze erneut.';

  @override
  String get emojiDeleteGoneMessage =>
      'Es sieht so aus, als wäre es bereits gelöscht worden.';

  @override
  String get emojiDeleteNoPermissionTitle =>
      'Du kannst dieses Emoji nicht löschen';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Du hast keine Berechtigung, dieses Emoji zu löschen.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Bitte warte einen Moment und versuche dann erneut, es zu löschen.';

  @override
  String get stickerTooLargeTitle => 'Sticker ist zu groß';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Der Upload-Dienst hat diesen Sticker abgelehnt, da er größer als $maxSize ist. Versuche es mit einer kleineren Datei, einem einfacheren Bild oder einer kürzeren Animation.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Beim Vorbereiten dieses Stickers ist ein Fehler aufgetreten. Versuche es mit einer anderen Datei oder versuche es später noch einmal.';

  @override
  String get stickerUpdateFailedTitle =>
      'Dieser Sticker konnte nicht aktualisiert werden';

  @override
  String get moderationTimeoutFailed =>
      'Timeout für das Mitglied konnte nicht verhängt werden. Bitte versuche es erneut.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Timeout konnte nicht aufgehoben werden. Bitte versuche es noch einmal.';

  @override
  String get moderationKickFailed =>
      'Mitglied konnte nicht entfernt werden. Bitte versuche es noch einmal.';

  @override
  String get moderationBanFailed =>
      'Mitglied konnte nicht gebannt werden. Bitte versuche es noch einmal.';

  @override
  String get transferOwnershipFailedTitle =>
      'Übertragung der Eigentumsrechte fehlgeschlagen';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Die Eigentümerschaft konnte gerade nicht an $username übertragen werden.';
  }

  @override
  String get revokeBanFailedTitle => 'Ban konnte nicht aufgehoben werden';

  @override
  String get voiceModerationNoPermissionTitle => 'Das kannst du nicht tun';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Du hast keine Berechtigung, dies für dieses Mitglied zu tun.';

  @override
  String get voiceModerationLeftTitle => 'Die Person hat den Anruf verlassen';

  @override
  String get voiceModerationLeftMessage =>
      'Dieses Mitglied ist nicht mehr mit dem Sprachkanal verbunden.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Mitglied nicht gefunden';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Dieses Mitglied ist nicht mehr in der Community. Aktualisiere die Seite und versuche es erneut.';

  @override
  String get voiceJoinTimedOut =>
      'Du kannst nicht beitreten, solange dein Timeout aktiv ist.';

  @override
  String get voiceJoinClaimAccount =>
      'Beanspruche deinen Account, um diesem Sprachkanal beizutreten.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Beanspruche deinen Account, um 1:1-Anrufe zu starten oder daran teilzunehmen.';

  @override
  String get voiceJoinUserLimit =>
      'Dieser Sprachkanal hat sein Nutzerlimit erreicht. Versuche es später erneut oder tritt einem anderen Kanal bei.';

  @override
  String get voiceJoinConnectionLimit =>
      'Du hast die Verbindungsgrenze dieses Sprachkanals erreicht.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Dieser Sprachkanal ist nicht mehr verfügbar.';

  @override
  String get avatarUploadFailedTitle =>
      'Avatar konnte nicht hochgeladen werden';

  @override
  String get bannerUploadFailedTitle =>
      'Banner konnte nicht hochgeladen werden';

  @override
  String get animatedImageUseStatic =>
      'Lade stattdessen ein statisches Bild hoch.';

  @override
  String get passkeyDeleteFailedTitle => 'Passkey konnte nicht gelöscht werden';

  @override
  String get premiumPaymentsUnavailableTitle =>
      'Zahlungen sind nicht verfügbar';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Zahlungen sind vorübergehend nicht verfügbar. Bitte versuche es gleich erneut.';

  @override
  String get premiumNoSubscriptionTitle => 'Kein aktives Abo';

  @override
  String get premiumNoSubscriptionMessage =>
      'Wir konnten kein aktives Abo für diesen Account finden. Aktualisiere die Seite und versuche es erneut.';

  @override
  String get premiumAlreadyCancelingTitle => 'Kündigung bereits geplant';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Dein Abo ist bereits so eingestellt, dass es am Ende deines Abrechnungszeitraums gekündigt wird.';

  @override
  String get premiumNotCancelingTitle => 'Abo wird nicht gekündigt';

  @override
  String get premiumNotCancelingMessage =>
      'Dein Abo ist nicht zur Kündigung vorgemerkt, daher gibt es nichts zu reaktivieren.';

  @override
  String get premiumCancelFailedTitle => 'Abo konnte nicht gekündigt werden';

  @override
  String get premiumCancelFailedMessage =>
      'Beim Kündigen deines Abonnements ist ein Fehler aufgetreten. Bitte versuche es gleich noch einmal.';

  @override
  String get premiumReactivateFailedTitle =>
      'Abonnement konnte nicht reaktiviert werden';

  @override
  String get premiumReactivateFailedMessage =>
      'Beim Reaktivieren deines Abonnements ist ein Fehler aufgetreten. Bitte versuche es in Kürze erneut.';

  @override
  String get premiumRefundConfirmTitle => 'Deinen letzten Kauf erstatten?';

  @override
  String get premiumRefundConfirmBody =>
      'Dadurch wird deine letzte Rechnung erstattet und ein damit verbundenes Abo gekündigt. Du kannst 30 Tage lang keine weitere Rückerstattung selbst anfordern.';

  @override
  String get premiumRefundConfirm => 'Kauf erstatten';

  @override
  String get premiumRefundIssuedToast =>
      'Rückerstattung veranlasst. Es kann einige Werktage dauern, bis sie angezeigt wird.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Außerhalb des Rückerstattungszeitraums';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Dein jüngster Kauf liegt nicht mehr innerhalb des Rückerstattungszeitraums. Kontaktiere den Support bei Abrechnungsproblemen.';

  @override
  String get premiumRefundCooldownTitle =>
      'Du hast vor Kurzem eine Rückerstattung vorgenommen';

  @override
  String get premiumRefundCooldownMessage =>
      'Du hast vor Kurzem bereits selbst eine Rückerstattung angefordert. Sobald die Wartezeit vorbei ist, kannst du eine weitere anfordern.';

  @override
  String get premiumRefundNothingTitle => 'Nichts zu erstatten';

  @override
  String get premiumRefundNothingMessage =>
      'Wir konnten auf diesem Account keinen kürzlich getätigten Kauf finden, der erstattet werden könnte.';

  @override
  String get premiumRefundFailedTitle => 'Kauf konnte nicht erstattet werden';

  @override
  String get premiumRefundFailedMessage =>
      'Bei der Rückerstattung ist ein Fehler aufgetreten. Kontaktiere den Support, falls dies weiterhin passiert.';

  @override
  String get premiumVerifyEmailTitle =>
      'Verifiziere zuerst deine E-Mail-Adresse';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Du musst deine E-Mail-Adresse bestätigen, bevor du $productName kaufen kannst.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Kaufabwicklung nicht verfügbar';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Käufe sind für diesen Account gesperrt. Wenn du Hilfe benötigst, wende dich an $supportEmail.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Käufe sind für diesen Account gesperrt.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Keine Verbindung zu $domain. Prüfe deine Internetverbindung und versuche es erneut.';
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
