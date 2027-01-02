// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class FluxerLocalizationsNl extends FluxerLocalizations {
  FluxerLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get reconnectingTitle => 'We hebben een fout gemaakt!';

  @override
  String get chatJumpToPresent => 'Ga naar meest recente';

  @override
  String get chatViewingOlderMessages => 'Je bekijkt oudere berichten';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Ga naar het eerste ongelezen bericht';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Markeren als gelezen';

  @override
  String get chatNewMessagesBarMarkRead => 'Als gelezen markeren';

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

    return '$unreadCountString+ nieuwe berichten sinds $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nieuwe berichten',
      one: '$unreadCount nieuw bericht',
    );
    return '$_temp0 sinds $compactTime';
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

    return '$unreadCountString+ nieuw sinds $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nieuw',
      one: '$unreadCount nieuw',
    );
    return '$_temp0 sinds $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Er is iets mis met de instantie.\nHet zou zo opgelost moeten zijn!';

  @override
  String get gatewayReconnectingToast => 'Opnieuw verbinden…';

  @override
  String get gatewayReconnectTryAgain => 'Opnieuw proberen';

  @override
  String get gatewayConnectedToast => 'Verbonden';

  @override
  String gatewayOfflineToast(String productName) {
    return 'You\'re offline. $productName reconnects when you\'re back online.';
  }

  @override
  String get sessionExpiredToast =>
      'Je sessie is verlopen. Meld je opnieuw aan.';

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
    return 'Je account wordt op $date verwijderd. Als je je voor die datum aanmeldt, wordt de verwijdering geannuleerd.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Je account staat gepland voor verwijdering. Als je je voor de verwijderingsdatum aanmeldt, wordt de verwijdering geannuleerd.';

  @override
  String get accountDeletionImmediateNotice =>
      'We verwijderen je account nu. Als je account een e-mailadres heeft, sturen we je een e-mail zodra het klaar is.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'We verwijderen je account nu.';

  @override
  String get accountDisabledNotice =>
      'Je account is uitgeschakeld. Meld je opnieuw aan wanneer je het weer wilt gebruiken.';

  @override
  String splashStartupFailed(String error) {
    return 'Kon niet starten: $error';
  }

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get splashConnectionLost => 'Verbinding verbroken';

  @override
  String get splashViewOnStatusPage => 'Bekijk op statuspagina';

  @override
  String get splashConnectionIssuesPrompt => 'Verbindingsproblemen?';

  @override
  String get splashStatusPageLink => 'Statuspagina';

  @override
  String get splashReadIncident => 'Incident lezen';

  @override
  String get splashIncidentHistory => 'Geschiedenis van incidenten';

  @override
  String get nagbarLearnMore => 'Meer informatie';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Onderhoud gepland voor $localizedTime. Verwachte duur: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Er wordt onderhoud uitgevoerd. Verwachte duur: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Onderhoud is voltooid.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Hé $displayName, voltooi de registratie van je account om te voorkomen dat je de toegang verliest.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Hé $displayName, verifieer je e-mailadres.';
  }

  @override
  String get verificationResendEmail => 'E-mail opnieuw verzenden';

  @override
  String get verificationEmailSent =>
      'Verificatie-e-mail verzonden. Controleer je inbox.';

  @override
  String get verificationEmailRateLimited =>
      'Je hebt te veel verificatie-e-mails aangevraagd. Wacht even en probeer het opnieuw.';

  @override
  String get nagbarOpenSettings => 'Instellingen openen';

  @override
  String get systemPermissionSettingsTitle => 'Schakel toestemming in';

  @override
  String get systemPermissionSettingsOpenSettings => 'Instellingen openen';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName heeft geen toegang tot je microfoon. Je kunt dit inschakelen in de privacyinstellingen van je apparaat.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName heeft geen toegang tot je camera. Je kunt dit inschakelen in de privacyinstellingen van je apparaat.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName heeft geen toegang tot je fotoalbum. Je kunt dit inschakelen in de privacyinstellingen van je apparaat.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName heeft geen toestemming om meldingen te sturen. Je kunt dit inschakelen in je apparaatinstellingen.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Je abonnement kon niet worden verlengd, maar je hebt nog steeds toegang tot de voordelen van $productName tot $graceDate. Neem nu actie, anders verlies je alle voordelen.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Je $productName-abonnement kon niet worden verlengd. Je behoudt je $productName-voordelen tot $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Uw $productName-abonnement is verlopen. Vernieuw nu om uw voordelen te behouden.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Je $productName-abonnement is verlopen.';
  }

  @override
  String get nagbarManageSubscription => 'Abonnement beheren';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Welkom bij $productFullName. Ontdek je $productName-voordelen en beheer je abonnement.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Bekijk de functies van $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Je hebt een nieuwe cadeaubon die klaar ligt in je cadeaulijst.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Je hebt $count nieuwe cadeaucodes die wachten in je cadeaulijst.';
  }

  @override
  String get nagbarViewGiftInventory => 'Cadeau-inventaris bekijken';

  @override
  String get nagbarVisionaryMfa =>
      'Schakel tweefactorauthenticatie in om uw Visionary-account te beschermen.';

  @override
  String get nagbarEnableMfa => 'Schakel 2FA in';

  @override
  String nagbarGuildMembershipCta(String communityName) {
    return 'Word lid van $communityName om met het team te chatten en op de hoogte te blijven.';
  }

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String nagbarJoinCommunity(String communityName) {
    return 'Word lid van $communityName';
  }

  @override
  String get nagbarPushNotification =>
      'Schakel meldingen in, zodat je geen berichten en vermeldingen mist.';

  @override
  String get nagbarEnableNotifications => 'Meldingen inschakelen';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalid => 'Voer een geldig e-mailadres in.';

  @override
  String get password => 'Wachtwoord';

  @override
  String get forgotPassword => 'Wachtwoord vergeten?';

  @override
  String get logIn => 'Inloggen';

  @override
  String get logInWithPasskey => 'Log in met een wachtleutel';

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
          'Door in te loggen ga je akkoord met de <terms>Servicevoorwaarden</terms> en het <privacy>Privacybeleid</privacy>.',
      'terms':
          'Door in te loggen ga je akkoord met de <terms>Servicevoorwaarden</terms>.',
      'other':
          'Door in te loggen ga je akkoord met het <privacy>Privacybeleid</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return 'Doorgaan met $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Log in via de aanbieder van eenmalige aanmelding van je organisatie.';

  @override
  String get failedToStartSso => 'Kan SSO niet starten';

  @override
  String get ssoCancelled => 'SSO-login is geannuleerd';

  @override
  String preferSso(String provider) {
    return 'Liever inloggen met SSO? Ga verder met $provider.';
  }

  @override
  String get needAccountPrompt => 'Account nodig? ';

  @override
  String get register => 'Registreren';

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
  String get orDivider => 'OF';

  @override
  String get cancel => 'Annuleren';

  @override
  String get ipAuthCheckEmail => 'Controleer je e-mail';

  @override
  String ipAuthDescription(String email) {
    return 'We hebben een link gestuurd om deze login te autoriseren. Open je inbox voor $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Verbinding verbroken';

  @override
  String get ipAuthConnectionLostDescription =>
      'We hebben de verbinding verloren tijdens het wachten op autorisatie. Probeer het opnieuw.';

  @override
  String get ipAuthLinkExpired => 'Inloglink verlopen';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Deze autorisatielink is verlopen. Meld u opnieuw aan.';

  @override
  String get ipAuthResendEmail => 'E-mail opnieuw verzenden';

  @override
  String get ipAuthResent => 'Opnieuw verzonden';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Terug';

  @override
  String get next => 'Volgende';

  @override
  String get create => 'Maken';

  @override
  String get mfaTitle => 'Tweefactorauthenticatie';

  @override
  String get mfaChooseMethod => 'Kies een verificatiemethode';

  @override
  String get mfaMethodTotp => 'Authenticatie-app';

  @override
  String get mfaMethodWebauthn => 'Beveiligingssleutel / passkey';

  @override
  String get mfaTotpDescription =>
      'Voer de 6-cijferige code in van je authenticatie-app of een van je back-upcodes.';

  @override
  String get mfaCodeLabel => 'Code';

  @override
  String get mfaTryAnotherMethod => 'Probeer een andere methode';

  @override
  String get mfaPasskeyUnavailable =>
      'Passkeys van deze instantie werken niet in deze app en je account heeft geen andere verificatiemethode. Meld je in plaats daarvan aan op het web.';

  @override
  String get mfaUseSecurityKey => 'Beveiligingssleutel/passkey gebruiken';

  @override
  String get mfaUseBackupCode => 'Back-upcode gebruiken';

  @override
  String get mfaUseAuthenticatorCode => 'Code uit authenticatie-app gebruiken';

  @override
  String get accountSelectorTitle => 'Kies een account';

  @override
  String get accountSelectorDescription =>
      'Selecteer een account om door te gaan, of voeg een ander account toe.';

  @override
  String get accountAdd => 'Account toevoegen';

  @override
  String get accountRemoveDescription =>
      'Hiermee wordt de opgeslagen sessie voor dit account verwijderd.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Afmelden bij $identifier?';
  }

  @override
  String get accountExpired => 'Verlopen';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Je sessie voor $name is verlopen. Log opnieuw in.';
  }

  @override
  String get accountManageTitle => 'Accounts beheren';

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
      'Kon niet van account wisselen. Probeer het opnieuw.';

  @override
  String get profileTabMenuSwitchAccounts => 'Van account wisselen';

  @override
  String get statusChangeSheetTitle => 'Status instellen';

  @override
  String get statusOnlineStatusSection => 'Onlinestatus';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusIdle => 'Inactief';

  @override
  String get statusDnd => 'Niet storen';

  @override
  String get statusInvisible => 'Onzichtbaar';

  @override
  String get statusOffline => 'Offline';

  @override
  String get statusUntilIChangeIt => 'Tot ik het wijzig';

  @override
  String get statusDontClear => 'Niet wissen';

  @override
  String get statusFor10Seconds => 'Voor 10 seconden';

  @override
  String get statusClearAfter10Seconds => '10 seconden';

  @override
  String get statusClearAfter15Minutes => '15 minuten';

  @override
  String get statusClearAfter30Minutes => '30 minuten';

  @override
  String get statusClearAfter1Hour => '1 uur';

  @override
  String get statusClearAfter3Hours => '3 uur';

  @override
  String get statusClearAfter4Hours => '4 uur';

  @override
  String get statusClearAfter8Hours => '8 uur';

  @override
  String get statusClearAfter24Hours => '24 uur';

  @override
  String get statusClearAfter3Days => '3 dagen';

  @override
  String get statusDndDescription =>
      'Je ontvangt geen meldingen op je computer';

  @override
  String get statusInvisibleDescription => 'Je verschijnt als offline';

  @override
  String get customStatusSetTitle => 'Aangepaste status instellen';

  @override
  String get customStatusCurrentHint => 'Aangepaste status';

  @override
  String get customStatusClear => 'Aangepaste status wissen';

  @override
  String get customStatusPlaceholder => 'Wat is er aan de hand?';

  @override
  String get customStatusChooseEmoji => 'Kies een emoji';

  @override
  String get customStatusClearAfter => 'Wissen na';

  @override
  String get customStatusSave => 'Opslaan';

  @override
  String get accountActive => 'Actief account';

  @override
  String get signOut => 'Uitloggen';

  @override
  String get suspendedTemporaryTitle => 'Account tijdelijk geschorst';

  @override
  String get suspendedBannedTitle => 'Account verbannen';

  @override
  String get suspendedClosedTitle => 'Account gesloten';

  @override
  String get suspendedWhatHappened => 'Wat er is gebeurd';

  @override
  String get suspendedWhy => 'Waarom';

  @override
  String get suspendedHowWeDecided => 'Zo hebben we besloten';

  @override
  String get suspendedHowToAppeal => 'Zo maak je bezwaar';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Opmerking van ons team: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Beslissings-ID: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Regel: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Denk je dat we een fout hebben gemaakt? Stuur een e-mail naar $email en vermeld je gebruikersnaam.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Denk je dat we een fout hebben gemaakt? Stuur uiterlijk $deadline een e-mail naar $email. Vermeld de beslissings-ID en je gebruikersnaam. Bezwaar maken is gratis en elk bezwaar wordt door een mens beoordeeld.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Denk je dat we een fout hebben gemaakt? Stuur uiterlijk $deadline een e-mail naar $email. Mail indien mogelijk vanaf het e-mailadres van je account en vermeld de beslissings-ID. Bezwaar maken is gratis en elk bezwaar wordt door een mens beoordeeld.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Wil je dat we je account en gegevens verwijderen? Stuur dan een e-mail naar $email vanaf het adres van je account.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Wil je dat we je account en gegevens verwijderen? Stuur dan een e-mail naar $email en vermeld je gebruikersnaam.';
  }

  @override
  String get suspendedBackToLogin => 'Terug naar login';

  @override
  String get forgotPasswordTitle => 'Wachtwoord vergeten?';

  @override
  String get forgotPasswordDescription =>
      'Voer je e-mailadres in en we sturen je een link om je wachtwoord opnieuw in te stellen.';

  @override
  String get forgotPasswordSubmit => 'Herstelkoppeling verzenden';

  @override
  String get forgotPasswordSentTitle => 'Controleer je e-mail';

  @override
  String get forgotPasswordSentDescription =>
      'We hebben instructies voor het opnieuw instellen van je wachtwoord naar je e-mailadres gestuurd. Controleer je inbox en volg de link om je wachtwoord opnieuw in te stellen.';

  @override
  String get forgotPasswordBackToLogin => 'Terug naar login';

  @override
  String get resetPasswordTitle => 'Nieuw wachtwoord instellen';

  @override
  String get resetPasswordDescription =>
      'Voer hieronder je nieuwe wachtwoord in om het resetproces te voltooien.';

  @override
  String get resetPasswordNewPassword => 'Nieuw wachtwoord';

  @override
  String get resetPasswordConfirm => 'Bevestig nieuw wachtwoord';

  @override
  String get resetPasswordSubmit => 'Wachtwoord opnieuw instellen';

  @override
  String get resetPasswordMismatch => 'Wachtwoorden komen niet overeen.';

  @override
  String get recoverAccountTitle => 'Herstel je account';

  @override
  String get recoverAccountDescription =>
      'Voer uw gebruikersnaam en de herstelsleutel uit uw herstelkit in, kies dan een nieuw wachtwoord.';

  @override
  String get recoverAccountNoKit =>
      'Geen herstelkit? Vraag een beheerder van dit exemplaar om een link om je wachtwoord opnieuw in te stellen.';

  @override
  String get recoveryKitTitle => 'Je herstelkit';

  @override
  String get recoveryKitCreatedDescription =>
      'Als je je wachtwoord vergeet, is deze kit de enige manier om weer toegang te krijgen tot je account. Bewaar hem ergens veilig, zoals in een wachtwoordmanager of een afgedrukte kopie.';

  @override
  String get recoveryKitReplacedDescription =>
      'Je oude herstelkit werkt niet meer. Bewaar deze nieuwe ergens veilig.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Je wachtwoord is gereset. Je oude herstelkit werkt niet meer. Bewaar deze nieuwe ergens veilig.';

  @override
  String get recoveryKitWarning =>
      'Iedereen met deze sleutel kan je wachtwoord opnieuw instellen. Deel deze nooit.';

  @override
  String get recoveryKitKeyLabel => 'Herstelcode';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName herstelkit';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Bewaar deze pagina ergens veilig. Als je je wachtwoord vergeet, kun je het gebruiken om weer toegang te krijgen tot je account. Iedereen met deze herstelsleutel kan je wachtwoord opnieuw instellen, dus deel hem nooit.';

  @override
  String get recoveryKitInstanceLabel => 'Instantie';

  @override
  String get recoveryKitCreatedAtLabel => 'Aangemaakt';

  @override
  String get recoveryKitQrCaption =>
      'Scan om de herstelpagina te openen met uw gegevens ingevuld.';

  @override
  String get recoveryKitStepsTitle => 'Hoe u uw account herstelt';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Ga naar $recoverUrl of scan de QR-code.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Voer je gebruikersnaam en deze herstelsleutel in.';

  @override
  String get recoveryKitStepPassword =>
      'Kies een nieuw wachtwoord. Je krijgt een nieuwe herstelkit en deze werkt dan niet meer.';

  @override
  String get recoveryKitBackupCodesTitle => 'Back-upcodes voor twee stappen';

  @override
  String get recoveryKitBackupCodesNote =>
      'Elke code werkt één keer in plaats van je authenticatie-app.';

  @override
  String get recoveryKitBackupCodesFailed => 'Kon uw back-upcodes niet laden.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Mijn back-upcodes voor tweestapsverificatie opnemen in de opgeslagen afbeelding';

  @override
  String get recoveryKitCopy => 'Kopiëren';

  @override
  String get recoveryKitCopied => 'Herstelsleutel gekopieerd';

  @override
  String get recoveryKitSaveImage => 'Afbeelding opslaan';

  @override
  String get recoveryKitSaved => 'Herstelkit opgeslagen';

  @override
  String get recoveryKitSavedToPhotos => 'Herstelkit opgeslagen in Foto\'s';

  @override
  String get recoveryKitSaveFailed =>
      'Kan de herstelkit niet opslaan. Probeer het opnieuw of kopieer de sleutel.';

  @override
  String get recoveryKitAcknowledge =>
      'Ik heb mijn herstelkit ergens veilig opgeslagen';

  @override
  String get recoveryKitCreateFailed =>
      'Kon uw herstelkit niet aanmaken. U kunt er later een aanmaken in uw accountinstellingen.';

  @override
  String get recoveryKitSectionTitle => 'Herstelkit';

  @override
  String get recoveryKitSectionDescription =>
      'Hiermee kun je je wachtwoord opnieuw instellen als je het vergeet.';

  @override
  String get recoveryKitNone => 'Je hebt nog geen herstelkit';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Gemaakt $time';
  }

  @override
  String get recoveryKitCreate => 'Maak herstelkit';

  @override
  String get recoveryKitCreateNew => 'Maak een nieuwe kit';

  @override
  String get recoveryKitReplaceTitle => 'Nieuwe herstelkit aanmaken?';

  @override
  String get recoveryKitReplaceDescription =>
      'Je huidige kit werkt niet meer zodra de nieuwe is aangemaakt.';

  @override
  String get recoveryKitReminderTitle => 'Bewaar een herstelkit';

  @override
  String get recoveryKitReminderBody =>
      'Uw account heeft geen e-mailadres. Als u uw wachtwoord vergeet, is een herstelkit de enige manier om weer toegang te krijgen. Het duurt maar een minuut.';

  @override
  String get registerUsernameSignInHint =>
      'Je meldt je aan met deze gebruikersnaam. Kies er een die je onthoudt.';

  @override
  String get registerUsernameTaken => 'Deze gebruikersnaam is al in gebruik';

  @override
  String get registerUsernameAvailable => 'Deze gebruikersnaam is beschikbaar';

  @override
  String get claimAccountUsernameDescription =>
      'Claim je account door een gebruikersnaam en wachtwoord te kiezen. Je meldt je hiermee aan, dus kies er een die je kunt onthouden.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Je account is nog niet geclaimd. Zonder gebruikersnaam en wachtwoord kun je niet inloggen vanaf andere apparaten en kun je de toegang tot je account verliezen. Claim je account nu om het te beveiligen.';

  @override
  String get registerTitle => 'Account aanmaken';

  @override
  String get registerDisplayName => 'Weergavenaam (optioneel)';

  @override
  String get registerDisplayNameHint => 'Hoe moeten mensen je noemen?';

  @override
  String get registerUsername => 'Gebruikersnaam (optioneel)';

  @override
  String get registerUsernameHint =>
      'Laat leeg voor een willekeurige gebruikersnaam';

  @override
  String get registerUsernameTagHint =>
      'Er wordt automatisch een 4-cijferige tag toegevoegd om uniciteit te garanderen';

  @override
  String get registerDateOfBirth => 'Geboortedatum';

  @override
  String get registerDateOfBirthDone => 'Klaar';

  @override
  String get registerDateOfBirthNotSet => 'Niet ingesteld';

  @override
  String get registerMonth => 'Maand';

  @override
  String get registerDay => 'Dag';

  @override
  String get registerYear => 'Jaar';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Ik ga akkoord met de <terms>Servicevoorwaarden</terms> en het <privacy>Privacybeleid</privacy>',
      'terms': 'Ik ga akkoord met de <terms>Servicevoorwaarden</terms>',
      'other': 'Ik ga akkoord met het <privacy>Privacybeleid</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Ik ga ermee akkoord dat deze instantie geen enkele tolerantie heeft voor aanstootgevende inhoud of gebruikers die zich misdragen, en dat de beheerders inhoud en accounts kunnen verwijderen die deze regels overtreden.';

  @override
  String get registerConfirmPassword => 'Wachtwoord bevestigen';

  @override
  String get registerSubmit => 'Account aanmaken';

  @override
  String get registerHaveAccount => 'Heb je al een account? ';

  @override
  String get registerPendingApproval =>
      'Je accountaanvraag wacht op goedkeuring. Je kunt inloggen nadat een beheerder deze heeft goedgekeurd.';

  @override
  String get registerClosed =>
      'Registratie is momenteel gesloten. Gebruik een registratielink van een beheerder om een account aan te maken.';

  @override
  String get passkeyNoCredentials =>
      'Geen toegangssleutels gevonden voor deze app. Log in in plaats daarvan met e-mail en wachtwoord.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Dit apparaat heeft geen passkey voor dit account. Gebruik het apparaat of de wachtwoordmanager waarin je hem hebt opgeslagen.';

  @override
  String get passkeyDeviceNotSupported =>
      'Passkeys worden niet ondersteund op dit apparaat.';

  @override
  String get passkeyDomainNotAssociated =>
      'Passkeys zijn niet geconfigureerd voor deze app. Log in met e-mail en wachtwoord in plaats daarvan.';

  @override
  String get passkeyTimeout =>
      'Authenticatie met de passkey is verlopen. Probeer het opnieuw.';

  @override
  String get passkeyFailed =>
      'Authenticatie met de passkey is mislukt. Probeer het opnieuw.';

  @override
  String get errorUnableToCreateAccount =>
      'Kon account niet aanmaken. Probeer het opnieuw.';

  @override
  String get errorUnableToSignIn =>
      'Kan nu niet aanmelden. Probeer het opnieuw.';

  @override
  String get errorServiceUnavailable =>
      'Dit exemplaar is tijdelijk niet beschikbaar. Probeer het over een moment opnieuw.';

  @override
  String get errorInvalidEmailOrPassword => 'Ongeldige e-mail of wachtwoord.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Ongeldige gebruikersnaam of wachtwoord.';

  @override
  String get errorUnableToSendResetLink =>
      'Kon het reset-e-mailadres niet verzenden. Probeer het opnieuw.';

  @override
  String get errorUnableToResetPassword =>
      'Kan wachtwoord niet opnieuw instellen. Probeer het opnieuw.';

  @override
  String get embedInviteJoin => 'Word lid van community';

  @override
  String get embedInviteGoTo => 'Ga naar community';

  @override
  String embedInviteOnline(String count) {
    return '$count online';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount leden',
      one: '$formattedCount lid',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Onbekende uitnodiging';

  @override
  String get embedInviteUnknownSubtitle =>
      'Probeer een nieuwe uitnodiging aan te vragen.';

  @override
  String get embedInviteHiddenTitle => 'Invite hidden';

  @override
  String get embedInviteHiddenSubtitle => 'Streamer mode hides invites.';

  @override
  String get inviteLinkHidden => 'Invite link hidden';

  @override
  String get embedInviteUnavailable => 'Uitnodiging niet beschikbaar';

  @override
  String get embedInviteJoinGroup => 'Word lid van groep';

  @override
  String get embedInviteAlreadyJoined => 'Al lid';

  @override
  String get embedInviteDisabled => 'Uitnodigingen uitgeschakeld';

  @override
  String get embedInvitePaused =>
      'Uitnodigingen zijn gepauzeerd voor deze community.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName heeft een mogelijke raid gedetecteerd, dus nieuwe gebruikers kunnen nu niet deelnemen.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Deze community heeft uitnodigingen gepauzeerd. Je kunt het later opnieuw proberen.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName heeft een mogelijke raid gedetecteerd in deze community. Uitnodigingen zijn gepauzeerd, dus nieuwe gebruikers kunnen nu niet deelnemen.';
  }

  @override
  String get inviteAcceptTitle => 'Je bent uitgenodigd om deel te nemen';

  @override
  String get inviteAcceptJoinButton => 'Word lid van community';

  @override
  String get inviteAcceptGoToButton => 'Ga naar community';

  @override
  String get inviteAcceptInvitesPaused => 'Uitnodigingen gepauzeerd';

  @override
  String get inviteAcceptNotFoundTitle => 'Uitnodiging ongeldig';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Deze uitnodiging is mogelijk verlopen of ongeldig.';

  @override
  String get invalidDeepLinkTitle => 'Link kon niet worden geopend';

  @override
  String get invalidDeepLinkDescription =>
      'Deze link is mogelijk ongeldig, alleen beschikbaar op het web, of je hebt er geen toegang toe. Controleer de link en probeer het opnieuw.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Ga naar startpagina';

  @override
  String get inviteAcceptJoinGroupButton => 'Word lid van groep';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Je bent uitgenodigd voor een groeps-DM door $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'iemand';

  @override
  String get mentionUnknownChannel => 'onbekend-kanaal';

  @override
  String get channelAccessDeniedTitle => 'Toegang tot kanaal geweigerd';

  @override
  String get channelAccessDeniedDescription =>
      'Je hebt geen toegang tot het kanaal waar dit bericht is verzonden.';

  @override
  String get messageJumpLinkNoAccess => 'Geen toegang';

  @override
  String get okay => 'Oké';

  @override
  String get embedThemeTitle => 'Gedeeld thema';

  @override
  String get embedThemeWebOnly =>
      'Je kunt thema\'s alleen op het web of de desktop importeren.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionair (lifetime $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen $productName',
      one: '$count dag $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weken $productName',
      one: '$count week $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maanden $productName',
      one: '$count maand $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jaar $productName',
      one: '$count jaar $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Van $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Klik om je cadeau in te wisselen!';

  @override
  String get embedGiftAlreadyRedeemed => 'Al ingewisseld';

  @override
  String get embedGiftClaimAccountHelp =>
      'Voltooi de registratie van je account om dit cadeau in te wisselen.';

  @override
  String get embedGiftClaim => 'Cadeau inwisselen';

  @override
  String get embedGiftClaimAccount => 'Registratie voltooien om in te wisselen';

  @override
  String get embedGiftUnknownTitle => 'Onbekend cadeau';

  @override
  String get embedGiftUnknownSubtitle =>
      'Deze cadeaucode is ongeldig of al ingewisseld.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Claim je cadeau om je $productName-abonnement te activeren!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Dit cadeau is al ingewisseld.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Dit cadeau kan niet worden ingewisseld in de iOS-app. Je kunt het inwisselen in de desktop-app.';

  @override
  String get giftAcceptMaybeLater => 'Misschien later';

  @override
  String get giftRedeemedToast => 'Cadeau ingewisseld!';

  @override
  String get giftRedeemInvalidTitle => 'Ongeldige cadeaucode';

  @override
  String get giftRedeemInvalidMessage =>
      'Deze code is ongeldig of al gebruikt.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Cadeau al ingewisseld';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Deze code is al ingewisseld.';

  @override
  String get giftRedeemNotFoundTitle => 'Cadeau niet gevonden';

  @override
  String get giftRedeemNotFoundMessage => 'Deze code bestaat niet.';

  @override
  String get giftRedeemFailedTitle => 'Inwisselen van cadeau mislukt';

  @override
  String get giftRedeemFailedMessage =>
      'Dit cadeau kon niet worden ingewisseld. Probeer het opnieuw.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Dit cadeau kan niet worden ingewisseld';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Visionary-accounts kunnen geen Plutonium-cadeaus inwisselen. Kopieer de link om deze in plaats daarvan met een vriend te delen.';

  @override
  String get giftCopyLink => 'Cadeaulink kopiëren';

  @override
  String get privacySettings => 'Privacyinstellingen';

  @override
  String get privacyDirectMessages => 'Directe berichten';

  @override
  String get privacyDirectMessagesDescription =>
      'Directe berichten van andere leden in deze community toestaan';

  @override
  String get privacyBotDirectMessages => 'Directe berichten van bots';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Sta bots uit deze community toe om je directe berichten te sturen';

  @override
  String get privacyMutualDmsDisabled =>
      'De communitybeheerders hebben het ontvangen van directe berichten uitsluitend van wederzijdse leden in deze community uitgeschakeld.';

  @override
  String get communityDebug => 'Community debuggen';

  @override
  String get copiedToClipboard => 'Gekopieerd naar klembord';

  @override
  String get notificationSettings => 'Meldingsinstellingen';

  @override
  String notificationMuteGuild(String guildName) {
    return '$guildName dempen';
  }

  @override
  String get notificationMuteDescription =>
      'Door een community te dempen, voorkom je dat er ongelezen-indicatoren en meldingen verschijnen, tenzij je wordt vermeld';

  @override
  String get notificationCommunitySettings => 'Meldingsinstellingen community';

  @override
  String get notificationAllMessages => 'Alle berichten';

  @override
  String get notificationOnlyMentions => 'Alleen @vermeldingen';

  @override
  String get notificationNothing => 'Niets';

  @override
  String get notificationSuppressEveryone => 'Onderdruk @everyone en @here';

  @override
  String get notificationSuppressRoles => 'Alle rolvermeldingen onderdrukken';

  @override
  String get notificationMobilePush => 'Mobiele pushmeldingen';

  @override
  String get notificationOverrides => 'Afwijkende meldingsinstellingen';

  @override
  String get notificationSelectChannel => 'Kies een kanaal of categorie';

  @override
  String get notificationOnlyAtMentions => 'Alleen @vermeldingen';

  @override
  String get notificationMuteChannel => 'Kanaal dempen';

  @override
  String get notificationUnmuteChannel => 'Dempen van kanaal opheffen';

  @override
  String get notificationUseCategoryDefault =>
      'Standaardinstelling categorie gebruiken';

  @override
  String get notificationUseCommunityDefault =>
      'Gebruik standaard van community';

  @override
  String get notificationNoCategory => 'Geen categorie';

  @override
  String get dmMarkAsRead => 'Markeren als gelezen';

  @override
  String get dmMuteConversation => 'DM dempen';

  @override
  String get dmUnmuteConversation => 'Dempen van DM opheffen';

  @override
  String get dmPinDm => 'DM vastzetten';

  @override
  String get dmUnpinDm => 'DM losmaken';

  @override
  String get dmAlwaysShowInSidebar => 'Altijd weergeven in zijbalk';

  @override
  String get dmRemoveFromAlwaysShown => 'Verwijderen uit Altijd weergeven';

  @override
  String get dmCloseDm => 'DM sluiten';

  @override
  String get dmCloseDmConfirmTitle => 'DM sluiten';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Weet je zeker dat je je DM met $username wilt sluiten? Je kunt deze altijd later weer openen.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Je berichten in dit gesprek verwijderen?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Hiermee worden alle berichten die je ooit in dit gesprek hebt verzonden permanent verwijderd. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get dmCopyChannelId => 'Kanaal-ID kopiëren';

  @override
  String get dmChannelIdCopied => 'Kanaal-ID gekopieerd';

  @override
  String get dmCopyUserId => 'Gebruikers-ID kopiëren';

  @override
  String get dmUserIdCopied => 'Gebruikers-ID gekopieerd';

  @override
  String get dmViewProfile => 'Profiel bekijken';

  @override
  String get dmVoiceCall => 'Start spraakoproep';

  @override
  String get incomingVoiceCallTitle => 'Inkomende spraakoproep';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Accepteren';

  @override
  String get incomingVoiceCallDecline => 'Weigeren';

  @override
  String get incomingVoiceCallLabel => 'Inkomende oproep';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Negeren';

  @override
  String get directVoiceCallNotEligible =>
      'Dit gesprek kan nu niet gestart worden. Probeer het zo meteen opnieuw.';

  @override
  String get voiceJoinCallFailed =>
      'Kon geen verbinding maken met dit gesprek. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Kon deze oproep niet joinen. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Kon de server niet informeren over dit gesprek. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get dmAddNote => 'Notitie toevoegen';

  @override
  String get dmEditGroup => 'Groep bewerken';

  @override
  String get dmInviteToCommunity => 'Uitnodigen voor community';

  @override
  String get dmBlock => 'Blokkeren';

  @override
  String get dmLeaveGroup => 'Groep verlaten';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Uitnodiging voor $communityName verzonden';
  }

  @override
  String get dmInviteSendFailed =>
      'Kon uitnodiging niet versturen. Probeer opnieuw.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leden',
      one: '$count lid',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'Voor 15 minuten';

  @override
  String get dmMuteFor30Min => 'Voor 30 minuten';

  @override
  String get dmMuteFor1Hour => 'Voor 1 uur';

  @override
  String get dmMuteFor3Hours => 'Voor 3 uur';

  @override
  String get dmMuteFor4Hours => 'Voor 4 uur';

  @override
  String get dmMuteFor8Hours => 'Voor 8 uur';

  @override
  String get dmMuteFor24Hours => 'Voor 24 uur';

  @override
  String get dmMuteFor3Days => 'Voor 3 dagen';

  @override
  String get dmMuteForever => 'Tot ik het weer aanzet';

  @override
  String get dmPinGroupDm => 'Groeps-DM vastzetten';

  @override
  String get dmUnpinGroupDm => 'Groeps-DM losmaken';

  @override
  String get dmUnnamedGroup => 'Naamloze groep';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Groep van $resolvedName';
  }

  @override
  String get dmFavoriteDm => 'DM toevoegen aan favorieten';

  @override
  String get dmUnfavoriteDm => 'DM uit favorieten verwijderen';

  @override
  String get dmFavoriteGroupDm => 'Groeps-DM toevoegen aan favorieten';

  @override
  String get dmUnfavoriteGroupDm => 'Groeps-DM uit favorieten verwijderen';

  @override
  String get dmChangeFriendNickname => 'Bijnaam van vriend wijzigen';

  @override
  String get dmRemoveFriend => 'Vriend verwijderen';

  @override
  String get dmAddFriend => 'Vriend toevoegen';

  @override
  String get dmAcceptFriendRequest => 'Vriendschapsverzoek accepteren';

  @override
  String get dmIgnoreFriendRequest => 'Vriendschapsverzoek negeren';

  @override
  String get dmFriendRequestSent => 'Vriendschapsverzoek verzonden';

  @override
  String get dmUnblock => 'Deblokkeren';

  @override
  String get dmDebugUser => 'Gebruiker debuggen';

  @override
  String get dmDebugChannel => 'Kanaal debuggen';

  @override
  String get dmDebugCategory => 'Debug categorie';

  @override
  String get dmPinned => 'Vastgezet DM-gesprek';

  @override
  String get dmUnpinned => 'DM losgemaakt';

  @override
  String get dmMuted => 'Gedempte DM';

  @override
  String get dmUnmuted => 'DM gedempt';

  @override
  String get dmRemoveFriendConfirmTitle => 'Vriend verwijderen';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Weet je zeker dat je $username als vriend wilt verwijderen?';
  }

  @override
  String get dmBlockConfirmTitle => 'Gebruiker blokkeren';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Weet je zeker dat je $username wilt blokkeren? Diegene kan je geen berichten meer sturen of vriendschapsverzoeken doen.';
  }

  @override
  String get dmFriendRequestSentToast => 'Vriendschapsverzoek verzonden';

  @override
  String get dmAddFriends => 'Vrienden toevoegen';

  @override
  String get addFriendSheetTitle => 'Vriend toevoegen';

  @override
  String get addFriendUsernameLabel => 'Gebruikersnaam van vriend';

  @override
  String get addFriendSendRequest => 'Verzoek verzenden';

  @override
  String get addFriendNoUserFound =>
      'Geen gebruiker gevonden met die gebruikersnaam.';

  @override
  String get addFriendInvalidUsername =>
      'Voer een geldige gebruikersnaam in (Gebruikersnaam#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Vriendschapsverzoek verzonden';

  @override
  String get addFriendClaimTitle => 'Voltooi de registratie van je account';

  @override
  String get addFriendClaimDescription =>
      'Voltooi de registratie van je account om vriendschapsverzoeken te versturen.';

  @override
  String get addFriendVerifyTitle => 'Verifieer je e-mailadres';

  @override
  String get addFriendVerifyDescription =>
      'Je moet je e-mailadres verifiëren voordat je vriendschapsverzoeken kunt versturen.';

  @override
  String get addFriendVerifyEmail => 'E-mailadres verifiëren';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Binnenkomende vriendschapsverzoeken ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Uitgaande vriendschapsverzoeken ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Inkomend vriendschapsverzoek';

  @override
  String get addFriendOutgoingStatus => 'Vriendschapsverzoek verzonden';

  @override
  String get addFriendViewProfile => 'Profiel bekijken';

  @override
  String get addFriendAccept => 'Accepteren';

  @override
  String get addFriendIgnore => 'Negeren';

  @override
  String get addFriendAcceptTitle => 'Vriendschapsverzoek accepteren';

  @override
  String get addFriendIgnoreTitle => 'Vriendschapsverzoek negeren';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Vriendschapsverzoek van $userName accepteren?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Vriendschapsverzoek van $displayName negeren?';
  }

  @override
  String get addFriendCancelRequest => 'Verzoek annuleren';

  @override
  String get addFriendCancelRequestFailed =>
      'Vriendschapsverzoek kon niet worden geannuleerd. Probeer het opnieuw.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Deze gebruiker accepteert momenteel geen vriendschapsverzoeken.';

  @override
  String get addFriendUnblockFirst =>
      'Deblokkeer diegene eerst om een vriendschapsverzoek te sturen.';

  @override
  String get addFriendCannotSendToSelf =>
      'Je kunt jezelf geen vriendschapsverzoek sturen.';

  @override
  String get addFriendAlreadyFriends =>
      'Je bent al vrienden met deze gebruiker.';

  @override
  String get addFriendClaimToSend =>
      'Voltooi je registratie om vriendschapsverzoeken te versturen.';

  @override
  String get addFriendVerifyToSend =>
      'Verifieer je e-mailadres voordat je vriendschapsverzoeken verstuurt.';

  @override
  String get addFriendFriendsListFull =>
      'Je vriendenlijst is vol, of die van de ander. Verwijder iemand en probeer het opnieuw.';

  @override
  String get addFriendSendFailedTitle =>
      'Vriendschapsverzoek kon niet worden verzonden';

  @override
  String get addFriendSendFailedMessage =>
      'Vriendschapsverzoek kon niet worden verzonden. Probeer het opnieuw.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Systeem';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Vind de emoji van je dromen';

  @override
  String get emojiSearchEmpty =>
      'Geen emoji\'s komen overeen met je zoekopdracht';

  @override
  String get emojiAutocompleteDefaultLabel => 'Standaardemoji';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Dit is een standaardemoji op $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Deze emoji komt uit deze community. Je kunt hem overal gebruiken.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Dit is een aangepaste emoji uit een community.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Dit is een aangepaste emoji uit een community. Vraag de auteur om een uitnodiging om deze emoji te gebruiken.';

  @override
  String get emojiInfoFromHeader => 'Deze emoji is van';

  @override
  String get emojiInfoDiscoverableCommunity => 'Staat in Ontdekken';

  @override
  String get emojiInfoPrivateCommunity => 'Privécommunity';

  @override
  String get emojiInfoVerifiedCommunity => 'Geverifieerde community';

  @override
  String get emojiInfoAddToFavorites => 'Toevoegen aan favorieten';

  @override
  String get emojiInfoRemoveFromFavorites => 'Verwijderen uit favorieten';

  @override
  String get emojiFrequentlyUsed => 'Veelgebruikt';

  @override
  String get emojiTabGifs => 'GIF\'s';

  @override
  String get emojiTabMedia => 'Media';

  @override
  String get emojiTabStickers => 'Stickers';

  @override
  String get emojiTabEmojis => 'Emoji\'s';

  @override
  String get gifPickerSearch => 'Zoek GIF\'s';

  @override
  String get gifPickerSearchKlipy => 'Zoek Klipy';

  @override
  String get gifPickerSearchTenor => 'Zoek op Tenor';

  @override
  String get gifPickerFavorites => 'Favorieten';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Nog geen favoriete GIF\'s';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Ster een GIF om hem hier te zien.';

  @override
  String get gifPickerTrending => 'Trending GIF\'s';

  @override
  String get gifPickerNoResultsTitle => 'Geen zoekresultaten';

  @override
  String get gifPickerNoResultsDescription => 'Probeer een andere zoekterm';

  @override
  String get gifPickerLoadFailedTitle => 'GIF\'s konden niet worden geladen';

  @override
  String get gifPickerLoadFailedBody =>
      'Controleer je verbinding en probeer het opnieuw.';

  @override
  String get emojiCategoryPeople => 'Mensen';

  @override
  String get emojiCategoryNature => 'Natuur';

  @override
  String get emojiCategoryFood => 'Eten en drinken';

  @override
  String get emojiCategoryActivity => 'Activiteiten';

  @override
  String get emojiCategoryTravel => 'Reizen en plaatsen';

  @override
  String get emojiCategoryObjects => 'Objecten';

  @override
  String get emojiCategorySymbols => 'Symbolen';

  @override
  String get emojiCategoryFlags => 'Vlaggen';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Ontgrendel $emojiCount uit $communityCount met Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Niet meer tonen';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aangepaste emoji\'s',
      one: '$count aangepaste emoji',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count communities',
      one: '$count community',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Vind de perfecte sticker';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle =>
      'Geen stickers beschikbaar';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Word lid van een community met stickers om ze hier te gebruiken.';

  @override
  String get stickerPickerEmptyHereTitle => 'Geen stickers beschikbaar';

  @override
  String get stickerPickerEmptyHereBody =>
      'Er zijn geen stickers beschikbaar in dit gesprek.';

  @override
  String get stickerPickerNoResultsTitle => 'Geen stickers gevonden';

  @override
  String get stickerPickerNoResultsBody => 'Probeer een andere zoekterm.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Ontgrendel $stickerCount uit $communityCount met Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stickers',
      one: '$count sticker',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Waarschuwing externe link';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Je staat op het punt om $productName te verlaten';
  }

  @override
  String get externalLinkWarningDescription =>
      'Externe links kunnen gevaarlijk zijn. Wees voorzichtig.';

  @override
  String get externalLinkWarningDestinationUrl => 'Bestemmings-URL:';

  @override
  String get externalLinksSectionTitle => 'Externe links';

  @override
  String get externalLinksSectionDescription =>
      'Configureer hoe waarschuwingen voor externe links worden afgehandeld.';

  @override
  String get externalLinkWarningTrustPrefix => 'Vertrouw altijd ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — sla deze waarschuwing de volgende keer over';

  @override
  String get externalLinkVisitSite => 'Site bezoeken';

  @override
  String get externalLinkTrustAllLabel => 'Alle externe links vertrouwen';

  @override
  String get externalLinkStripTrackingLabel =>
      'Trackingparameters uit URL\'s verwijderen';

  @override
  String get externalLinkStripTrackingDescription =>
      'Verwijder automatisch trackingparameters (zoals utm_source, fbclid, gclid) uit URL\'s in berichten die je verzendt. De link wordt opgeschoond voordat deze iemand anders bereikt.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Alle externe links vertrouwen?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Hiermee worden alle externe links vertrouwd en wordt de waarschuwing voor elk domein overgeslagen. Je bestaande vertrouwde domeinen worden vervangen. Dit is minder veilig.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Alles vertrouwen';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Alle links niet meer vertrouwen?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Waarschuwingen voor externe links worden opnieuw weergegeven. Je moet vertrouwde domeinen afzonderlijk toevoegen.';

  @override
  String get externalLinkStopTrustingAllAction =>
      '\"Alles vertrouwen\" uitschakelen';

  @override
  String get externalLinkTrustedAllDescription =>
      'Alle externe links worden vertrouwd. Er worden geen waarschuwingen getoond.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Je hebt $count vertrouwde domein(en). Voeg meer toe door het vakje aan te vinken wanneer je externe links bezoekt.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Wanneer ingeschakeld, worden er geen waarschuwingen voor externe links getoond. Dit is minder veilig.';

  @override
  String get imageFileTooLarge =>
      'Bestand te groot. Kies een bestand van minder dan 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Geanimeerde avatars vereisen Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Geanimeerde banners vereisen Plutonium';

  @override
  String get animatedAvifNotSupported => 'Geanimeerde AVIF niet ondersteund';

  @override
  String get animatedAvifNotSupportedBody =>
      'Het bijsnijden en roteren van geanimeerde AVIF-bestanden wordt nog niet ondersteund. Als je doorgaat, wordt het bestand in de originele vorm geüpload.';

  @override
  String get uploadAsIs => 'Uploaden zoals het is';

  @override
  String get croppingAnimatedNotSupported =>
      'Het bijsnijden van geanimeerde afbeeldingen wordt nog niet ondersteund. De originele upload wordt gebruikt.';

  @override
  String get cropAvatar => 'Avatar bijsnijden';

  @override
  String get cropBanner => 'Banner bijsnijden';

  @override
  String get skip => 'Overslaan';

  @override
  String get crop => 'Bijsnijden';

  @override
  String get cropTouchHint => 'Knijp om te zoomen, sleep om te verplaatsen';

  @override
  String get cropMouseHint =>
      'Sleep de hoeken om te vergroten of te verkleinen, sleep binnen het kader om te verplaatsen';

  @override
  String get changeYourFluxerTag => 'Gebruikersnaam wijzigen';

  @override
  String get fluxerTagDescriptionBase =>
      'Gebruikersnamen mogen alleen letters (a-z, A-Z), cijfers (0-9) en underscores bevatten. Gebruikersnamen zijn niet hoofdlettergevoelig.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Gebruikersnamen mogen alleen letters (a-z, A-Z), cijfers (0-9) en underscores bevatten. Gebruikersnamen zijn hoofdletterongevoelig. Je kunt elke beschikbare 4-cijferige tag kiezen van #0000 tot #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Gebruikersnamen mogen alleen letters (a-z, A-Z), cijfers (0-9) en underscores bevatten. Gebruikersnamen zijn hoofdletterongevoelig. Je kunt elke beschikbare 4-cijferige tag kiezen van #0001 tot #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Tussen $min en $max tekens';
  }

  @override
  String get validationAllowedChars =>
      'Alleen letters (a-z, A-Z), cijfers (0-9) en underscores (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Gebruikersnaam is al in gebruik';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'De gebruikersnaam $username#$discriminator is al in gebruik. Als je doorgaat, wordt je discriminator automatisch opnieuw gegenereerd.';
  }

  @override
  String get customTagIsTemporary => 'Aangepaste tag is tijdelijk';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Je aangepaste 4-cijferige tag is alleen beschikbaar zolang je Plutonium-abonnement actief is. Wanneer je abonnement afloopt op $date, wordt je tag na een respijtperiode van 3 dagen teruggezet naar een willekeurig toegewezen nummer.';
  }

  @override
  String get customTagTemporaryBody =>
      'Je aangepaste 4-cijferige tag is alleen beschikbaar zolang je Plutonium-abonnement actief is. Wanneer je abonnement verloopt, wordt je tag na een respijtperiode van 3 dagen teruggezet naar een willekeurig toegewezen nummer.';

  @override
  String get iUnderstandContinue => 'Ik begrijp het, ga door';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Als je deze gebruikersnaam opslaat, wordt je aangepaste 4-cijferige tag een willekeurig nummer wanneer je Plutonium-abonnement eindigt. Als je abonnement niet wordt verlengd, heb je een respijtperiode van 3 dagen voordat de tag verandert.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Je aangepaste 4-cijferige tag (#$discriminator) is actief zolang je Plutonium-abonnement actief is. Als je abonnement eindigt of na een respijtperiode van 3 dagen niet wordt verlengd, wordt je tag teruggezet naar een willekeurig nummer.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Pas je 4-cijferige tag aan of behoud deze bij het wijzigen van je gebruikersnaam';

  @override
  String get fluxerTagUpdated => 'Gebruikersnaam bijgewerkt';

  @override
  String get fluxerTagUpdateFailed =>
      'Kon gebruikersnaam niet bijwerken. Probeer het opnieuw.';

  @override
  String get continueAction => 'Doorgaan';

  @override
  String get profileCustomizationTitle => 'Profiel aanpassen';

  @override
  String get profileCustomizationDescription =>
      'Bewerk je profielweergave en zie een live voorbeeld';

  @override
  String get usernameLabel => 'Gebruikersnaam';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Voltooi de registratie van je account om je gebruikersnaam te wijzigen';

  @override
  String get changeFluxerTag => 'Gebruikersnaam wijzigen';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Pas je 4-cijferige tag (#$discriminator) naar wens aan met Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Wijzig je gebruikersnaam en 4-cijferige tag';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Je aangepaste tag (#$discriminator) is gekoppeld aan je Plutonium-abonnement en wordt een willekeurige tag als deze verloopt.';
  }

  @override
  String get displayNameLabel => 'Weergavenaam';

  @override
  String get pronounsLabel => 'Voornaamwoorden';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Avatar wijzigen';

  @override
  String get removeAvatar => 'Avatar verwijderen';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Max. 10 MB. Aanbevolen: 512×512px';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get changeBanner => 'Banner wijzigen';

  @override
  String get removeBanner => 'Banner verwijderen';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Max. 10 MB. Minimaal: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Accentkleur';

  @override
  String get accentColorDescription =>
      'Hiermee pas je de kleur van de rand en de banner op je profiel aan';

  @override
  String get aboutMeLabel => 'Over mij';

  @override
  String get aboutMeHelperText => 'Je kunt links, emoji en Markdown gebruiken.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Badges';

  @override
  String get profileBadgesSettingsDescription =>
      'Kies welke badges anderen op je profiel zien.';

  @override
  String get profileBadgesSettingsEmpty => 'Je hebt nog geen badges.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Je badges konden niet worden geladen.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return '$badgeLabel op je profiel tonen';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Alle badges tonen';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nog +$count badges, alles tonen',
      one: 'nog +$count badge, alles tonen',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Alleen zichtbaar als je Visionary-badge zichtbaar is en niet als abonnement wordt weergegeven.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutonium-badgeprivacy';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Bepaal hoe je Plutonium-badge wordt weergegeven aan anderen';

  @override
  String get hidePlutoniumBadgeLabel => 'Verberg Plutonium-badge volledig';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Verberg je Plutonium-badge volledig voor andere gebruikers';

  @override
  String get hidePlutoniumPurchaseDate => 'Verberg Plutonium-aankoopdatum';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Verberg Plutonium-aankoopdatum ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Verwijder wanneer je Plutonium voor het eerst hebt gekocht uit je badge';

  @override
  String get maskVisionaryAsSubscription =>
      'Visionary weergeven als abonnement';

  @override
  String get maskVisionaryDescription =>
      'Toon je Visionary als een normaal abonnement';

  @override
  String get hideVisionaryIdBadge => 'Visionary ID-badge verbergen';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Verberg Visionary ID-badge (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Verwijder je Visionary ID-badge';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass sinds $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'Badge op mijn profiel tonen';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Verberg sinds wanneer je je $operatorPassName hebt';
  }

  @override
  String get operatorPassHideCount => 'Verberg hoeveel Operator Passes je hebt';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Max. 10 MB. Aanbevolen: 512×512px. Geanimeerde avatars (GIF) vereisen Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Pas je profiel aan met een statische of geanimeerde banner om het te laten opvallen.';

  @override
  String get getPlutonium => 'Plutonium ophalen';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium kan niet worden gekocht in deze versie van de app.';

  @override
  String get profilePreviewLabel => 'Voorbeeld';

  @override
  String get profilePreviewMessage => 'Bericht';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Lid van $productName sinds';
  }

  @override
  String get unclaimedAccountTitle => 'Account met onvoltooide registratie';

  @override
  String get unclaimedAccountDescription =>
      'Uw account is nog niet geclaimd. Zonder e-mailadres en wachtwoord kunt u de toegang verliezen. Claim uw account nu om het te beveiligen.';

  @override
  String get claimAccount => 'Registratie voltooien';

  @override
  String get profileTypeLabel => 'Profieltype';

  @override
  String get profileTypeGlobal => 'Algemeen profiel';

  @override
  String get profileTypeGuildDescription =>
      'Je bewerkt je profiel voor deze community. Dit profiel is alleen zichtbaar in deze community en overschrijft je algemene profiel.';

  @override
  String get communityNicknameLabel => 'Communitybijnaam';

  @override
  String get perGuildPremiumUpsellText =>
      'Het aanpassen van je avatar, banner, accentkleur en bio voor individuele communities vereist Plutonium. Community-bijnaam en voornaamwoorden zijn gratis voor iedereen.';

  @override
  String get avatarModeInherit => 'Algemeen profiel gebruiken';

  @override
  String get avatarModeCustom => 'Aangepaste afbeelding gebruiken';

  @override
  String get avatarModeUnset => 'Niet tonen';

  @override
  String get profileSavedToast => 'Profiel bijgewerkt';

  @override
  String get sudoTitle => 'Verifieer je identiteit';

  @override
  String get sudoDescription =>
      'Deze actie vereist verificatie om door te gaan.';

  @override
  String get sudoAuthenticatorCode => 'Code uit authenticator-app';

  @override
  String get sudoMethodPassword => 'Wachtwoord';

  @override
  String get sudoMethodTotp => 'Authenticatie-app';

  @override
  String get sudoVerificationFailed =>
      'Verificatie mislukt. Probeer het opnieuw.';

  @override
  String get sudoWrongPassword =>
      'Dit wachtwoord klopt niet. Probeer het opnieuw.';

  @override
  String get sudoEmailCodeSend => 'Code per e-mail sturen';

  @override
  String get sudoEmailCodeSent =>
      'We hebben een 6-cijferige code naar je e-mailadres gestuurd.';

  @override
  String get sudoEmailCodeLabel => 'Code uit de e-mail';

  @override
  String get sudoEmailCodeResend => 'Nieuwe code sturen';

  @override
  String get sudoSsoReauthHint =>
      'Meld je opnieuw aan om te bevestigen dat jij het bent.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Opnieuw aanmelden';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Aanmelden met $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Je hebt je aangemeld bij een ander account. Meld je aan met het account dat je hier gebruikt.';

  @override
  String get sudoPasskeyUnavailable =>
      'Passkeys van deze instantie werken niet in deze app. Gebruik je authenticatie-app of een back-upcode, of bevestig op het web.';

  @override
  String get securityAccountTitle => 'Account';

  @override
  String get securityAccountDescription =>
      'Beheer je e-mailadres, wachtwoord en accountinstellingen';

  @override
  String get securitySectionTitle => 'Beveiliging';

  @override
  String get securitySectionDescription =>
      'Beveilig je account met tweefactorauthenticatie en passkeys';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Beveilig je account met tweefactorauthenticatie';

  @override
  String get securityLoginEmailSectionTitle => 'E-mailinstellingen';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Beheer het e-mailadres waarmee je inlogt op $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'E-mailadres';

  @override
  String get securityLoginNoEmailSet => 'Geen e-mailadres ingesteld';

  @override
  String get securityLoginChangeEmail => 'E-mailadres wijzigen';

  @override
  String get securityLoginAddEmail => 'E-mailadres toevoegen';

  @override
  String get securityLoginReveal => 'Tonen';

  @override
  String get securityLoginHide => 'Verbergen';

  @override
  String get securityLoginPasswordSectionTitle => 'Wachtwoord';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Wijzig je wachtwoord om je account veilig te houden';

  @override
  String get securityLoginCurrentPasswordLabel => 'Huidig wachtwoord';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Laatst gewijzigd: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Laatst gewijzigd: Nooit';

  @override
  String get securityLoginNoPasswordSet => 'Geen wachtwoord ingesteld';

  @override
  String get securityLoginChangePassword => 'Wachtwoord wijzigen';

  @override
  String get securityLoginSetPassword => 'Wachtwoord instellen';

  @override
  String get passwordChangeTitle => 'Wachtwoord wijzigen';

  @override
  String get passwordChangeIntroDescription =>
      'We sturen een verificatiecode naar je e-mailadres om je identiteit te bevestigen voordat je je wachtwoord wijzigt.';

  @override
  String get passwordChangeStart => 'Starten';

  @override
  String get passwordChangeVerifyTitle => 'Verifieer je e-mailadres';

  @override
  String get passwordChangeVerifyDescription =>
      'Voer de verificatiecode in die naar je e-mailadres is verzonden.';

  @override
  String get passwordChangeVerificationCode => 'Verificatiecode';

  @override
  String get passwordChangeVerify => 'Verifiëren';

  @override
  String get passwordChangeNewPasswordTitle => 'Nieuw wachtwoord instellen';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Voer hieronder je nieuwe wachtwoord in.';

  @override
  String get passwordChangeNewPassword => 'Nieuw wachtwoord';

  @override
  String get passwordChangeConfirmPassword => 'Bevestig nieuw wachtwoord';

  @override
  String get passwordChangeSubmit => 'Wachtwoord wijzigen';

  @override
  String get passwordChangeSuccess => 'Wachtwoord gewijzigd';

  @override
  String get passwordChangePasswordsDoNotMatch =>
      'Wachtwoorden komen niet overeen';

  @override
  String get passwordChangeInvalidCode => 'Ongeldige of verlopen code';

  @override
  String get emailChangeTitle => 'E-mailadres wijzigen';

  @override
  String get emailChangeIntroDescription =>
      'We sturen verificatiecodes om je identiteit te verifiëren voordat we je e-mailadres wijzigen.';

  @override
  String get emailChangeStart => 'Starten';

  @override
  String get emailChangeVerifyOriginalTitle => 'Verifieer huidige e-mailadres';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Voer de verificatiecode in die naar uw huidige e-mailadres is verzonden.';

  @override
  String get emailChangeNewEmailTitle => 'Nieuw e-mailadres invoeren';

  @override
  String get emailChangeNewEmailDescription =>
      'Voer het nieuwe e-mailadres in dat je wilt gebruiken.';

  @override
  String get emailChangeNewEmailLabel => 'Nieuw e-mailadres';

  @override
  String get emailChangeNewEmailSubmit => 'Verificatiecode verzenden';

  @override
  String get emailChangeVerifyNewTitle => 'Verifieer nieuw e-mailadres';

  @override
  String get emailChangeVerifyNewDescription =>
      'Voer de verificatiecode in die naar je nieuwe e-mailadres is verzonden.';

  @override
  String get emailChangeSuccess => 'E-mailadres gewijzigd';

  @override
  String get emailChangeInvalidCode => 'Ongeldige of verlopen code';

  @override
  String get resend => 'Opnieuw verzenden';

  @override
  String resendCountdown(int seconds) {
    return 'Opnieuw verzenden (${seconds}s)';
  }

  @override
  String get verificationCode => 'Verificatiecode';

  @override
  String get verify => 'Verifiëren';

  @override
  String get enable => 'Inschakelen';

  @override
  String get disable => 'Uitschakelen';

  @override
  String get delete => 'Verwijderen';

  @override
  String get save => 'Opslaan';

  @override
  String get securityTfaSectionTitle => 'Tweefactorauthenticatie';

  @override
  String get securityTfaSectionDescription =>
      'Voeg een extra beveiligingslaag toe aan je account';

  @override
  String get securityTfaAuthenticatorApp => 'Authenticatie-app';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Tweefactorauthenticatie is ingeschakeld';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Gebruik een authenticator-app om codes te genereren voor tweefactorauthenticatie';

  @override
  String get securityTfaBackupCodes => 'Back-upcodes';

  @override
  String get securityTfaBackupCodesDescription =>
      'Bekijk en beheer je back-upcodes voor accountherstel';

  @override
  String get securityTfaViewCodes => 'Codes bekijken';

  @override
  String get securityPasskeysSectionTitle => 'Passkeys';

  @override
  String get securityPasskeysSectionDescription =>
      'Gebruik passkeys voor wachtwoordloos inloggen en twee-factor-authenticatie';

  @override
  String get securityPasskeysRegistered => 'Geregistreerde passkeys';

  @override
  String get securityPasskeysNone => 'Geen passkeys geregistreerd';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'wachtwoordcodes',
      one: 'wachtwoordcode',
    );
    return '$count $_temp0 geregistreerd (max. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Passkey toevoegen';

  @override
  String securityPasskeysAdded(String date) {
    return 'Toegevoegd: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Laatst gebruikt: $date';
  }

  @override
  String get securityPasskeysRename => 'Naam wijzigen';

  @override
  String get securityPasskeysDeleteTitle => 'Passkey verwijderen';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Weet je zeker dat je de beveiligingssleutel \"$name\" wilt verwijderen?';
  }

  @override
  String get securityPasskeyNameTitle => 'Passkey een naam geven';

  @override
  String get securityPasskeyNameLabel => 'Naam van passkey';

  @override
  String get securityPasskeyNameHint => 'bijv. YubiKey, iPhone, werkcomputer';

  @override
  String get securityClaimTitle => 'Beveiligingsfuncties';

  @override
  String get securityClaimDescription =>
      'Voltooi de registratie van je account om toegang te krijgen tot beveiligingsfuncties zoals tweestapsverificatie en passkeys.';

  @override
  String get securityVerifyEmailRequired =>
      'Je moet je e-mailadres verifiëren voordat je tweefactorauthenticatie of wachtwoorden kunt instellen.';

  @override
  String get totpEnableTitle => 'Authenticator-app instellen';

  @override
  String get totpEnableDescription =>
      'Scan de QR-code met je authenticatie-app om codes te genereren voor tweefactorauthenticatie.';

  @override
  String get totpEnableCodeLabel => 'Code';

  @override
  String get totpEnableCodeHint =>
      'Voer de 6-cijferige code uit je verificatie-app in';

  @override
  String get totpEnableSuccess => 'Twee-factorauthenticatie is ingeschakeld';

  @override
  String get totpDisableTitle => 'Authenticator-app verwijderen';

  @override
  String get totpDisableDescription =>
      'Voer de 6-cijferige code van je authenticatie-app in om tweefactorauthenticatie uit te schakelen.';

  @override
  String get totpDisableSuccess => 'Tweefactorauthenticatie uitgeschakeld';

  @override
  String get backupCodesTitle => 'Back-upcodes';

  @override
  String get backupCodesWarning =>
      'Als je de toegang tot je authenticatie-app verliest en deze codes niet hebt, wordt je account permanent vergrendeld. Download of kopieer ze nu en bewaar ze ergens veilig.';

  @override
  String get backupCodesCopy => 'Kopiëren';

  @override
  String get backupCodesCopied => 'Back-upcodes gekopieerd naar klembord';

  @override
  String get backupCodesAcknowledge =>
      'Ik heb mijn back-upcodes gedownload of gekopieerd en op een veilige plek bewaard.';

  @override
  String get backupCodesDone => 'Klaar';

  @override
  String get dangerZoneSectionTitle => 'Gevarenzone';

  @override
  String get dangerZoneSectionDescription =>
      'Onomkeerbare en destructieve acties';

  @override
  String get dangerZoneDisableTitle => 'Account uitschakelen';

  @override
  String get dangerZoneDisableDescription =>
      'Je account tijdelijk uitschakelen. Je kunt het later opnieuw activeren door weer in te loggen.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Verwijder je account en persoonsgegevens. Je kunt ook je berichten verwijderen.';

  @override
  String get dangerZoneDeleteIntro =>
      'Je account, profiel en persoonsgegevens worden verwijderd. Berichten die je niet verwijdert, blijven staan waar je ze hebt verstuurd, zonder je naam of profiel.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Ook mijn berichten verwijderen';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Verwijdert samen met je account alle berichten die je hebt verstuurd in DM\'s, groeps-DM\'s en communities.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Wil je een kopie van je gegevens bewaren? Vraag dan eerst een export aan in het $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Over 14 dagen verwijderen';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Je kunt dit annuleren door je binnen die 14 dagen aan te melden.';

  @override
  String get dangerZoneDeleteSchedule => 'Verwijdering plannen';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Je account wordt verwijderd na de wachttijd van deze instantie. Als je je daarvoor aanmeldt, wordt de verwijdering geannuleerd.';

  @override
  String get dangerZoneDeleteNow => 'Nu verwijderen';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Je account nu verwijderen?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Je account wordt direct verwijderd en kan niet worden hersteld.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Je Plutonium-abonnement wordt gefactureerd door Apple. Als je je account verwijdert, wordt het abonnement niet opgezegd. Zeg het dus eerst op in de App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Je Plutonium-abonnement wordt gefactureerd door Google Play. Als je je account verwijdert, wordt het abonnement niet opgezegd. Zeg het dus eerst op in Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Uw account uitschakelen logt u uit bij alle sessies. U kunt uw account op elk moment opnieuw inschakelen door opnieuw in te loggen.';

  @override
  String get dangerZoneDeleteTitle => 'Account verwijderen';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Account kan niet worden verwijderd';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Je bent eigenaar van deze communities. Verwijder ze allemaal of draag ze over aan een ander lid voordat je je account verwijdert.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Tik op een community om de instellingen te openen. \"Community verwijderen\" staat onderaan. Om een community over te dragen, open je \"Leden\", tik je op een lid, tik je op de drie puntjes in het profiel en kies je \"Eigendom overdragen\".';

  @override
  String get claimAccountTitle => 'Voltooi de registratie van je account';

  @override
  String get claimAccountDescription =>
      'Voltooi de registratie van je account door een e-mailadres en wachtwoord toe te voegen. We sturen een verificatiecode om je e-mailadres te bevestigen voordat de registratie wordt afgerond.';

  @override
  String get claimAccountEmailLabel => 'E-mail';

  @override
  String get claimAccountPasswordLabel => 'Wachtwoord';

  @override
  String get claimAccountSendCode => 'Code verzenden';

  @override
  String get claimAccountVerifyDescription =>
      'Voer de code in die we naar je e-mailadres hebben gestuurd om het te verifiëren. Je wachtwoord wordt ingesteld zodra de code is bevestigd.';

  @override
  String get claimAccountSuccess => 'Registratie van account voltooid';

  @override
  String get genericError => 'Er is een fout opgetreden';

  @override
  String get networkErrorMessage => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get invalidCode => 'Ongeldige code';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jaar geleden',
      one: '$count jaar geleden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maanden geleden',
      one: '$count maand geleden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen geleden',
      one: '$count dag geleden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uur geleden',
      one: '$count uur geleden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten geleden',
      one: '$count minuut geleden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weken geleden',
      one: '$count week geleden',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count minuten',
      one: 'over $count minuut',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count uur',
      one: 'over een uur',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count dagen',
      one: 'over $count dag',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count weken',
      one: 'over $count week',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count maanden',
      one: 'over $count maand',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'over $count jaar',
      one: 'over $count jaar',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'net nu';

  @override
  String get authorizedAppsTitle => 'Geautoriseerde apps';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Deze applicaties hebben toegang gekregen tot je $productName-account.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Geen geautoriseerde apps';

  @override
  String get authorizedAppsEmptyDescription =>
      'Je hebt nog geen apps gemachtigd om toegang te krijgen tot je account.';

  @override
  String get authorizedAppsLoadError => 'Laden van geautoriseerde apps mislukt';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Geautoriseerd op $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Verleende machtigingen';

  @override
  String get authorizedAppsRevoke => 'Intrekken';

  @override
  String get authorizedAppsRevokeTitle => 'Toegang tot app intrekken';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Weet je zeker dat je de toegang voor $appName wilt intrekken? Deze applicatie heeft dan geen toegang meer tot je account.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Toegang tot je basisprofielinformatie (gebruikersnaam, avatar, etc.)';

  @override
  String get authorizedAppsScopeEmail => 'Je e-mailadres bekijken';

  @override
  String get authorizedAppsScopeGuilds =>
      'Bekijk de communities waarvan je lid bent';

  @override
  String get authorizedAppsScopeConnections => 'Bekijk je gekoppelde accounts';

  @override
  String get authorizedAppsScopeBot =>
      'Voeg een bot toe aan een community met de gevraagde machtigingen';

  @override
  String get authorizedAppsScopeAdmin =>
      'Toegang tot administratieve eindpunten';

  @override
  String get applicationsTitle => 'Applicaties';

  @override
  String get applicationsCreate => 'Applicatie aanmaken';

  @override
  String get applicationsCreateSubmit => 'Maken';

  @override
  String get applicationsCreateClaimTooltip =>
      'Voltooi de registratie van je account om applicaties aan te maken.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Lees de documentatie ($domain)';
  }

  @override
  String get applicationsLoadError => 'Kan apps niet laden';

  @override
  String get applicationsLoadErrorDescription =>
      'Controleer je verbinding en probeer het opnieuw.';

  @override
  String get applicationsEmptyTitle => 'Nog geen apps';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Maak je eerste applicatie aan om aan de slag te gaan met de $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Gemaakt op $date';
  }

  @override
  String get applicationsName => 'Naam van de applicatie';

  @override
  String get applicationsNameHint => 'Mijn app';

  @override
  String get applicationsNameRequired => 'Applicatienaam is vereist';

  @override
  String get applicationsBackToList => 'Terug naar lijst';

  @override
  String get applicationsDetailLoadError =>
      'Deze applicatie kon niet worden geladen';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Probeer het opnieuw of ga terug naar de lijst met apps.';

  @override
  String get applicationsId => 'Applicatie-ID';

  @override
  String get applicationsCopyId => 'ID kopiëren';

  @override
  String get applicationsSecretsTitle => 'Geheimen en tokens';

  @override
  String get applicationsSecretsDescription =>
      'Bewaar deze goed. Als je ze opnieuw genereert, werken bestaande integraties niet meer.';

  @override
  String get applicationsClientSecret => 'Clientgeheim';

  @override
  String get applicationsBotToken => 'Bottoken';

  @override
  String get applicationsRegenerate => 'Opnieuw genereren';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Clientgeheim opnieuw genereren?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Bottoken opnieuw genereren?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Als je een nieuw clientgeheim genereert, wordt het huidige ongeldig. Werk alle code bij die de oude waarde gebruikt.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Als je dit opnieuw genereert, wordt de huidige token ongeldig. Werk alle code bij die de oude waarde gebruikt.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Clientgeheim opnieuw gegenereerd. Werk alle code bij die het oude geheim gebruikt.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Bottoken opnieuw gegenereerd. Werk alle code bij die het oude token gebruikt.';

  @override
  String get applicationsRegenerateFailed =>
      'Geheim kon niet opnieuw worden gegenereerd';

  @override
  String get applicationsInfoTitle => 'Appinformatie';

  @override
  String get applicationsInfoDescription =>
      'Basisinstellingen en toegestane omleidings-URI\'s.';

  @override
  String get applicationsPublicBot => 'Openbare bot';

  @override
  String get applicationsPublicBotDescription =>
      'Sta iedereen toe om deze bot voor eigen communities uit te nodigen.';

  @override
  String get applicationsRequireCodeGrant => 'OAuth2-codetoekenning vereisen';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Vereist een omleidings-URI en een autorisatiecode bij het uitnodigen van deze bot.';

  @override
  String get applicationsRedirectUris => 'Omleidings-URI\'s';

  @override
  String get applicationsAddRedirect => 'Omleiding toevoegen';

  @override
  String get applicationsDeleteRedirect => 'Omleidings-URI verwijderen';

  @override
  String get applicationsBotProfileTitle => 'Botprofiel';

  @override
  String get applicationsBotProfileDescription =>
      'Avatar, tag en uitgebreide profielgegevens voor je bot.';

  @override
  String get applicationsBotAvatar => 'Botavatar';

  @override
  String get applicationsUsernameRequired => 'Gebruikersnaam is vereist';

  @override
  String get applicationsUsernameTooLong =>
      'Gebruikersnaam mag maximaal 32 tekens lang zijn';

  @override
  String get applicationsUsernameInvalid =>
      'Gebruikersnaam mag alleen letters, cijfers en underscores bevatten';

  @override
  String get applicationsBotUsername => 'Botgebruikersnaam';

  @override
  String get applicationsDiscriminator => 'Discriminator';

  @override
  String get applicationsBotBio => 'Botbio';

  @override
  String get applicationsBotBioHint =>
      'Een behulpzame bot die geweldige dingen doet!';

  @override
  String get applicationsNoBotBanner => 'Geen botbanner';

  @override
  String get applicationsFriendlyBot => 'Vriendelijke bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'Gebruikers toestaan om vriendschapsverzoeken naar deze bot te sturen voor handmatige goedkeuring.';

  @override
  String get applicationsManualFriendApproval =>
      'Handmatige goedkeuring van vriendschapsverzoeken vereisen';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Vriendschapsverzoeken aan deze bot moeten handmatig worden goedgekeurd.';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2-URL-bouwer';

  @override
  String get applicationsOauthBuilderDescription =>
      'Stel een autorisatie-URL samen met scopes en machtigingen.';

  @override
  String get applicationsScopes => 'Machtigingsbereiken';

  @override
  String get applicationsRedirectUri => 'Omleidings-URI';

  @override
  String get applicationsSelectRedirectUri => 'Selecteer een omleidings-URI';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Om deze bot te gebruiken, is een omleidings-URI vereist voor de OAuth2-codetoekenning.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Een omleidings-URI is vereist als je niet uitsluitend het machtigingsbereik bot gebruikt.';

  @override
  String get applicationsBotPermissions => 'Botmachtigingen';

  @override
  String get applicationsAuthorizeUrl => 'Autorisatie-URL';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Selecteer machtigingsbereiken (en een omleidings-URI indien vereist)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Autorisatie-URL kopiëren';

  @override
  String get applicationsCopiedUrl => 'URL gekopieerd naar klembord';

  @override
  String get applicationsDangerTitle => 'Gevarenzone';

  @override
  String get applicationsDangerSubtitle =>
      'Dit kan niet ongedaan worden gemaakt. Als je de app verwijdert, wordt ook de bijbehorende bot verwijderd.';

  @override
  String get applicationsDangerHelper =>
      'Na verwijdering zijn de app en de bijbehorende toegangsgegevens definitief gewist.';

  @override
  String get applicationsDelete => 'App verwijderen';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Weet je zeker dat je $name wilt verwijderen? Deze actie kan niet ongedaan worden gemaakt. Alle bijbehorende gegevens, inclusief de botgebruiker, worden permanent verwijderd.';
  }

  @override
  String get applicationsDeleteFailed =>
      'Applicatie kon niet worden verwijderd';

  @override
  String get applicationsUpdated => 'App bijgewerkt';

  @override
  String get applicationsNoChanges => 'Geen wijzigingen om op te slaan';

  @override
  String get applicationsSearchBots => 'Apps en bots';

  @override
  String get applicationsSearchBotsDescription =>
      'Applicaties en bots voor je account maken en beheren';

  @override
  String get applicationsSearchInfoDescription =>
      'Basisinstellingen en omleidings-URI\'s van de app bewerken';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Bewerk de avatar, tag, bio en banner van de bot en hoe deze met vriendschapsverzoeken omgaat';

  @override
  String get applicationsSearchOauthDescription =>
      'Maak een autorisatie-URL met machtigingsbereiken, omleidingen en botmachtigingen';

  @override
  String get applicationsSearchSecretsDescription =>
      'Clientgeheimen en bottokens bekijken en opnieuw genereren';

  @override
  String get applicationsSearchBotsKeyword => 'Bots';

  @override
  String get applicationsSearchDocumentation => 'Documentatie';

  @override
  String get blockedUsersTitle => 'Geblokkeerde gebruikers';

  @override
  String get blockedUsersDescription =>
      'Geblokkeerde gebruikers kunnen je geen vriendschapsverzoeken sturen of je direct berichten sturen.';

  @override
  String get blockedUsersEmptyTitle => 'Geen geblokkeerde gebruikers';

  @override
  String get blockedUsersEmptyDescription => 'Je hebt nog niemand geblokkeerd.';

  @override
  String get blockedUsersLoadError =>
      'Blokkeeracties konden niet worden geladen';

  @override
  String get blockedUsersUnblock => 'Deblokkeren';

  @override
  String get blockedUsersUnblockTitle => 'Deblokkeer gebruiker';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Weet je zeker dat je $username wilt deblokkeren?';
  }

  @override
  String get blockedUsersCopyTag => 'Gebruikersnaam kopiëren';

  @override
  String get blockedUsersCopyId => 'Gebruikers-ID kopiëren';

  @override
  String get userProfileLoadError => 'Profiel kon niet worden geladen';

  @override
  String get userProfileLoading => 'Profiel laden';

  @override
  String get userProfileRetry => 'Opnieuw proberen';

  @override
  String get userProfileMessage => 'Bericht';

  @override
  String get userProfileVoiceCall => 'Spraakoproep';

  @override
  String get userProfileVideoCall => 'Videogesprek';

  @override
  String get userProfileEditProfile => 'Profiel bewerken';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productName-medewerker';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Communityteam van $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productName-partner';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productName-bugjager';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullName-abonnee sinds $date';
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
    return '$productName Visionair sinds $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionair-ID #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Gedeelde vrienden ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Gedeelde communities ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Gedeelde vrienden';

  @override
  String get userProfileMutualCommunitiesTitle => 'Gedeelde communities';

  @override
  String get userProfileNoMutualFriends => 'Geen gedeelde vrienden gevonden.';

  @override
  String get userProfileNoMutualCommunities =>
      'Geen gedeelde communities gevonden.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Bijnaam: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'DM openen';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Je hebt $username geblokkeerd. Je kunt geen berichten sturen, tenzij je ze deblokkeert.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Deblokkeren';

  @override
  String get userProfileOpenDm => 'DM openen';

  @override
  String get userProfileNoteTitle => 'Notitie';

  @override
  String get userProfileNoteVisibility => '(alleen voor jou zichtbaar)';

  @override
  String get userProfileNoteSave => 'Opslaan';

  @override
  String get userProfileNoteDelete => 'Verwijderen';

  @override
  String get userProfileMemberSince => 'Lid sinds';

  @override
  String get userProfileAboutMe => 'Over mij';

  @override
  String get userProfileRoles => 'Rollen';

  @override
  String get memberRoleAdd => 'Rol toevoegen';

  @override
  String memberRoleRemove(String roleName) {
    return 'Rol $roleName verwijderen';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Deze gebruiker heeft geen rollen in deze community.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Nog geen rollen. Voeg rollen toe via $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Geen rollen beschikbaar';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Er zijn op dit moment geen rollen om toe te wijzen in deze community, maar je kunt een nieuwe rol aanmaken in $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Community-instellingen';

  @override
  String get guildSettingsRolesTab => 'Rollen';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Lokale tijd';

  @override
  String get profileLocalTimeSettingsTitle => 'Lokale tijd in profiel';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Stel je tijdzone één keer in zodat $productName je tijdsverschil met UTC kan bijwerken bij het ingaan of eindigen van de zomertijd. Anderen kunnen alleen je tijdsverschil met UTC zien, niet de exacte identificatiecode van je tijdzone.';
  }

  @override
  String get profileLocalTimeEditButton => 'Lokale tijd profiel bewerken';

  @override
  String get profileLocalTimeTimezoneLabel => 'Tijdzone';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Kies de tijdzone die $productName gebruikt om je UTC-offset te berekenen voor de lokale tijd in je profiel.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Tijdzones zoeken';

  @override
  String get profileLocalTimeNotSet => 'Niet ingesteld';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Anderen kunnen alleen je huidige tijdsverschil met UTC zien als je ervoor kiest je lokale tijd op je profiel te delen. Ze zien niet de exacte identificatiecode van je tijdzone, zoals $timezoneIdentifierExample. $productName slaat die code alleen op om het tijdsverschil automatisch te kunnen bijwerken bij het ingaan of eindigen van de zomertijd.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Iedereen';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Sta iedereen die je volledige profiel kan bekijken toe om je lokale tijd te zien';

  @override
  String get profileLocalTimePrivacyFriends => 'Vrienden';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Sta je vrienden toe om je lokale tijd te zien';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Communityleden';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Sta leden van communities waar je lid van bent toe om je lokale tijd te zien';

  @override
  String get userProfileSameTimeAsYou => 'Zelfde lokale tijd als jij';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'Loopt $duration op je voor';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'Loopt $duration op je achter';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur',
      one: '$hours uur',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '$minutes minuut',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur',
      one: '$hours uur',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '$minutes minuut',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Gebruikersnaam kopiëren';

  @override
  String get userProfileCopyUserId => 'Gebruikers-ID kopiëren';

  @override
  String get userProfileViewMainProfile => 'Hoofdprofiel bekijken';

  @override
  String get userProfileViewCommunityProfile => 'Communityprofiel bekijken';

  @override
  String get userProfileBlockUser => 'Gebruiker blokkeren';

  @override
  String get userProfileUnblockUser => 'Deblokkeer gebruiker';

  @override
  String get userProfileRemoveFriend => 'Vriend verwijderen';

  @override
  String get userProfileBlockConfirmTitle => 'Gebruiker blokkeren';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Weet je zeker dat je $username wilt blokkeren?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Deblokkeer gebruiker';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Weet je zeker dat je $username wilt deblokkeren?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Vriend verwijderen';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Weet je zeker dat je $username als vriend wilt verwijderen?';
  }

  @override
  String get userProfileFailedSaveNote => 'Notitie opslaan mislukt';

  @override
  String get userProfileChangeNickname => 'Bijnaam wijzigen';

  @override
  String get userProfileKick => 'Uit community verwijderen';

  @override
  String get userProfileBan => 'Verbannen';

  @override
  String get userProfileTimeout => 'Time-out';

  @override
  String get userProfileRemoveTimeout => 'Time-out opheffen';

  @override
  String get userProfileTransferOwnership => 'Eigendom overdragen';

  @override
  String get userProfileReportMessage => 'Bericht melden';

  @override
  String get userProfileReportUserProfile => 'Profiel melden';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Lid $username verwijderen?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Weet je zeker dat je $username wilt verwijderen? Diegene kan opnieuw deelnemen met een nieuwe uitnodiging.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Tijdslimiet verwijderen?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Het verwijderen van de time-out staat $username weer toe om berichten te sturen, te reageren en spraakkanalen te betreden.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Eigendom overdragen?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Eigendom van deze community overdragen aan $username? Dit is onomkeerbaar en je verliest alle beheerdersrechten.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return '$username verbannen';
  }

  @override
  String get userProfileBanDurationLabel => 'Duur van verbanning';

  @override
  String get userProfileBanCustomSecondsLabel => 'Aangepaste duur (seconden)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Elke waarde van $min tot $max seconden';
  }

  @override
  String get userProfileBanDeleteHistoryLabel =>
      'Berichtgeschiedenis verwijderen';

  @override
  String get userProfileBanDeleteNone => 'Geen berichten verwijderen';

  @override
  String get userProfileBanDelete24h => 'Afgelopen 24 uur';

  @override
  String get userProfileBanDelete7d => 'Afgelopen 7 dagen';

  @override
  String get userProfileBanReasonLabel => 'Reden (optioneel)';

  @override
  String get userProfileBanReasonHint => 'Geef een reden op voor de verbanning';

  @override
  String get userProfileBanSubmit => 'Lid verbannen';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Tijdelijk blokkeren $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Duur van time-out';

  @override
  String get userProfileTimeoutSubmit => 'Lid uitsluiten';

  @override
  String get userProfileNicknameLabel => 'Bijnaam';

  @override
  String get userProfileNicknameHint => 'Voer een bijnaam in';

  @override
  String get userProfileNicknameSave => 'Opslaan';

  @override
  String userProfileKickSuccess(String username) {
    return '$username is verwijderd';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username is verbannen';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Gebruiker $username is verwijderd.';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Tijdelijke blokkering van $username verwijderd';
  }

  @override
  String get userProfileNicknameSuccess => 'Bijnaam bijgewerkt';

  @override
  String get userProfileTransferSuccess => 'Eigendom overgedragen';

  @override
  String get durationPermanent => 'Permanent';

  @override
  String get duration60Seconds => '60 seconden';

  @override
  String get duration5Minutes => '5 minuten';

  @override
  String get duration10Minutes => '10 minuten';

  @override
  String get duration1Hour => '1 uur';

  @override
  String get duration12Hours => '12 uur';

  @override
  String get duration1Day => '1 dag';

  @override
  String get duration3Days => '3 dagen';

  @override
  String get duration5Days => '5 dagen';

  @override
  String get duration1Week => '1 week';

  @override
  String get duration2Weeks => '2 weken';

  @override
  String get duration1Month => '1 maand';

  @override
  String get durationCustom => 'Aangepast…';

  @override
  String typingIndicatorOne(String name) {
    return '$name typt...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 en $name2 typen...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 en $name3 typen...';
  }

  @override
  String get typingIndicatorMultiple => 'Verschillende mensen typen...';

  @override
  String get typingIndicatorHandful =>
      'Een paar toetsenbordridders zijn zich aan het verzamelen...';

  @override
  String get typingIndicatorSymphony => 'Iemand is aan het typen...';

  @override
  String get typingIndicatorFiesta => 'Er wordt hier volop getypt';

  @override
  String get typingIndicatorApocalypse => 'Wow, wat een typfestijn';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Fijn dat je er bent, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Welkom, $username! Maak het je gemakkelijk.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Hallo, $username! Leuk dat je er bent.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Hallo, $username! Je kunt meedoen wanneer je wilt.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Hoi $username, leuk je hier te zien!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Hoi $username! Veel plezier hier.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Hoi, $username, welkom!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Fijn dat je er bent, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Welkom, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Welkom, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Welkom, $username! Fijn dat je er bent.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Welkom, $username! We hopen dat je het hier naar je zin hebt.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Welkom, $username! Je volgende gesprek begint hier.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Welkom, $username. Fijn dat je er bent.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Leuk je te zien, $username! Welkom.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Je bent er, $username! Fijn dat je erbij bent.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Je bent er, $username! Laten we beginnen.';
  }

  @override
  String get relativeTimeShortNow => 'nu';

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
      other: '${count}u',
      one: '${count}u',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen',
      one: '$count dag',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mnd',
      one: '$count mnd',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}j',
      one: '${count}j',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Mijn apparaten';

  @override
  String get linkedDevicesDescription =>
      'Bekijk alle apparaten die momenteel zijn ingelogd op je account. Verbreek alle sessies die je niet herkent.';

  @override
  String get linkedDevicesCurrentDevice => 'Huidig apparaat';

  @override
  String get linkedDevicesOtherDevices => 'Andere apparaten';

  @override
  String get linkedDevicesEnterSelection => 'Selectiemodus starten';

  @override
  String get linkedDevicesExitSelection => 'Verlaat selectiemodus';

  @override
  String get linkedDevicesSelectAll => 'Alles selecteren';

  @override
  String get linkedDevicesClearSelection => 'Selectie wissen';

  @override
  String get linkedDevicesRevokeTooltip => 'Toegang van apparaat intrekken';

  @override
  String get linkedDevicesSignOutAll => 'Afmelden op alle andere apparaten';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Meld $count apparaten af',
      one: 'Meld $count apparaat af',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Meld $count apparaten af',
      one: 'Meld $count apparaat af',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Afmelden op alle andere apparaten';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Dit logt de geselecteerde apparaten uit je account. Je moet op die apparaten opnieuw inloggen.',
      one:
          'Dit logt het geselecteerde apparaat uit je account. Je moet op dat apparaat opnieuw inloggen.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Hiermee meld je de geselecteerde apparaten af van je account. Je moet op die apparaten opnieuw inloggen.';

  @override
  String get linkedDevicesSignOutConfirm => 'Doorgaan';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Je moet op alle uitgelogde apparaten opnieuw inloggen';

  @override
  String get linkedDevicesLoadErrorTitle => 'Netwerkfout';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Het spijt ons, we hebben moeite om verbinding te maken met het ruimte-tijd-continuüm. Controleer je verbinding en probeer het opnieuw.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apparaten ingetrokken',
      one: 'Apparaat ingetrokken',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Kon niet afmelden. Probeer het opnieuw.';

  @override
  String get linkedDevicesUnknownOs => 'Onbekend besturingssysteem';

  @override
  String get linkedDevicesUnknownPlatform => 'Onbekend platform';

  @override
  String get linkedDevicesViewDetails => 'Details bekijken';

  @override
  String get linkedDevicesDetailsTitle => 'Apparaatgegevens';

  @override
  String get linkedDevicesDetailsDevice => 'Apparaat';

  @override
  String get linkedDevicesDetailsClient => 'Client';

  @override
  String get linkedDevicesDetailsLocation => 'Locatie';

  @override
  String get linkedDevicesDetailsIp => 'IP-adres';

  @override
  String get linkedDevicesDetailsLastUsed => 'Laatst gebruikt';

  @override
  String get linkedDevicesCurrentSession => 'Huidige sessie';

  @override
  String get linkedDevicesUnknown => 'Onbekend';

  @override
  String slowmodeLabel(String duration) {
    return '$duration langzaam';
  }

  @override
  String get slowmodeTooltipActive =>
      'Je zit in slowmode. Wacht even voordat je weer een bericht stuurt.';

  @override
  String get slowmodeTooltipImmune =>
      'Slowmode is ingeschakeld, maar jij bent immuun.';

  @override
  String get slowmodeStatusEnabled => 'Slowmodus is ingeschakeld';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Slowmodus is actief ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Slowmodus is ingesteld op $durationLabel, maar je bent vrijgesteld.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Slowmodus is ingesteld op $durationLabel. Wacht voordat je nog een bericht verzendt.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Slowmodus is ingesteld op $durationLabel voor dit kanaal.';
  }

  @override
  String get channelNoSendPermissionHint =>
      'Je kunt geen berichten verzenden in dit kanaal.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Systeemaankondigingen van $productName-medewerkers. Je kunt hier niet antwoorden.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Het versturen van berichten is tijdelijk gepauzeerd in deze community.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Je hebt een time-out. Berichten, reacties en spraak zijn gepauzeerd totdat de time-out verloopt.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Je moet de registratie van je account voltooien om berichten in deze community te kunnen versturen.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Je moet je e-mailadres verifiëren om berichten te kunnen versturen in deze community.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Je account is te nieuw om berichten te versturen in deze community.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Je bent nog niet lang genoeg lid van deze community om berichten te kunnen versturen.';

  @override
  String get channelComposerBarrierVerifyEmail => 'E-mailadres verifiëren';

  @override
  String get accountLimitedNotice =>
      'Berichten sturen is gepauzeerd voor je account. Kijk in je e-mail voor één snelle stap om verder te gaan.';

  @override
  String get messagingPausedTextDidNotGoThrough =>
      'Mijn sms is niet aangekomen';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Mail $supportEmail en iemand van ons team bekijkt je account. Je kunt ook reageren op de e-mail die we je hebben gestuurd.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Land waar je bent';

  @override
  String get messagingPausedHelpCopyDetails => 'Gegevens kopiëren';

  @override
  String get messagingPausedHelpEmailSupport => 'Support mailen';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'Account-ID: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Gebruikersnaam: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Account aangemaakt: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Land: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Die bestanden zijn te groot om samen te versturen';

  @override
  String get chatAttachmentDropToUpload => 'Zet bestanden neer om te uploaden';

  @override
  String get chatAttachmentDropToSend =>
      'Laat bestanden vallen om nu te verzenden';

  @override
  String get voiceMessageTitle => 'Spraakbericht';

  @override
  String get voiceMessageHoldHint =>
      'Houd ingedrukt om op te nemen. Sleep naar de prullenbak om te verwijderen, schuif omhoog om te vergrendelen of laat los om te verzenden.';

  @override
  String get voiceMessageDiscard => 'Spraakbericht weggooien';

  @override
  String get voiceMessageSend => 'Spraakbericht verzenden';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Kan opname niet starten. Geef microfoontoegang.';

  @override
  String get voiceMessageMicInUse =>
      'Verlaat het videogesprek om een spraakbericht op te nemen.';

  @override
  String get voiceMessageRecordingFailed =>
      'Opname mislukt. Probeer het opnieuw.';

  @override
  String get voiceMessageSendFailed =>
      'Spraakbericht kan niet worden verzonden. Probeer het opnieuw.';

  @override
  String get voiceMessagePlay => 'Afspelen';

  @override
  String get voiceMessagePause => 'Pauzeren';

  @override
  String get voiceMessageSeekForward => 'Spoel vooruit';

  @override
  String get voiceMessageSeekBackward => 'Terugspoelen';

  @override
  String get chatAttachmentEditTitle => 'Bijlage bewerken';

  @override
  String get chatAttachmentFilenameLabel => 'Bestandsnaam';

  @override
  String get chatAttachmentDescriptionLabel => 'Beschrijving';

  @override
  String get chatAttachmentDescriptionHint => 'Optionele alternatieve tekst';

  @override
  String get chatAttachmentSpoilerLabel => 'Markeren als spoiler';

  @override
  String get chatAttachmentRemove => 'Bijlage verwijderen';

  @override
  String get chatAttachmentDownload => 'Downloaden';

  @override
  String get chatAttachmentDownloadedToast => 'Opgeslagen in foto\'s';

  @override
  String get chatAttachmentDownloadFailedToast => 'Kon bijlage niet downloaden';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName heeft toegang tot je fotoalbum nodig om deze bijlage op te slaan.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Bijlage verlopen';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uitvouwen ($count regels)',
      one: 'Uitvouwen ($count regel)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count regels verbergen',
      one: '$count regel verbergen',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uitvouwen ($count rijen)',
      one: 'Uitvouwen ($count rij)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alles inklappen ($count rijen)',
      one: 'Alles inklappen ($count rij)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count regels over)',
      one: '... ($count regel over)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count rijen over)',
      one: '... ($count rij over)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Bekijk hele bestand';

  @override
  String get chatTextualPreviewChangeLanguage => 'Taal wijzigen';

  @override
  String get chatTextualPreviewSearchLanguage => 'Taal zoeken…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Syntaxiskleuring';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Geen resultaten gevonden';

  @override
  String get chatTextualPreviewMoreOptions => 'Meer opties';

  @override
  String get chatTextualPreviewWrapText => 'Tekstterugloop';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Bestand is te groot voor inline voorbeeld (limiet $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Kan voorbeeld niet laden.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Platte tekst';

  @override
  String get chatTextualPreviewCopy => 'Kopiëren';

  @override
  String get chatAttachmentSourceGallery => 'Galerij';

  @override
  String get chatAttachmentSourceCamera => 'Camera';

  @override
  String get chatAttachmentSourceBrowse => 'Bestanden doorzoeken';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Spoiler weergeven';

  @override
  String get matureMediaRevealButton => 'Tonen';

  @override
  String get matureMediaRevealLabel => 'Gevoelige media tonen';

  @override
  String get matureMediaAppLockedLabel =>
      'Gevoelige media zijn verborgen op iPhone en iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Gevoelige media zijn verborgen voor je account.';

  @override
  String get matureContentTitle => 'Inhoud voor volwassenen';

  @override
  String get matureCommunityTitle => 'Community voor volwassenen';

  @override
  String get matureCategoryTitle => 'Categorie voor volwassenen';

  @override
  String get matureChannelTitle => 'Kanaal voor volwassenen';

  @override
  String get communityContentWarningTitle =>
      'Waarschuwing over community-inhoud';

  @override
  String get categoryContentWarningTitle =>
      'Waarschuwing over categorie-inhoud';

  @override
  String get channelContentWarningTitle => 'Waarschuwing over kanaalinhoud';

  @override
  String get defaultContentWarningBody => 'Dit bevat gevoelige inhoud.';

  @override
  String get matureCommunityBody =>
      'Deze community is gemarkeerd voor inhoud voor volwassenen en kan materiaal bevatten dat ongeschikt is voor sommige gebruikers.';

  @override
  String get matureCategoryBody =>
      'Deze categorie is gemarkeerd voor inhoud voor volwassenen en kan materiaal bevatten dat ongeschikt is voor sommige gebruikers.';

  @override
  String get matureChannelBody =>
      'Dit kanaal is gemarkeerd voor inhoud voor volwassenen en kan materiaal bevatten dat ongeschikt is voor sommige gebruikers.';

  @override
  String get matureVoiceChannelBody =>
      'Dit spraakkanaal is gemarkeerd voor inhoud voor volwassenen en kan materiaal bevatten dat ongeschikt is voor sommige gebruikers.';

  @override
  String get matureLinkChannelBody =>
      'Dit linkkanaal is gemarkeerd voor inhoud voor volwassenen en kan materiaal openen dat ongeschikt is voor sommige gebruikers.';

  @override
  String get matureCommunityUnavailableBody =>
      'Deze community voor volwassenen is niet beschikbaar voor je account.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Deze categorie voor volwassenen is niet beschikbaar voor je account.';

  @override
  String get matureChannelUnavailableBody =>
      'Dit kanaal voor volwassenen is niet beschikbaar voor je account.';

  @override
  String get matureContentAppLockedBody =>
      '18+-inhoud staat uit op iPhone en iPad. Om communities en kanalen die als 18+ zijn gemarkeerd hier te bekijken, open je Fluxer op het web of in de desktop-app, ga je in je instellingen naar \"Privacy\" en schakel je \"18+-inhoud toestaan op iPhone en iPad\" in.';

  @override
  String get matureContentRegionLockedBody =>
      'Door de wetgeving over inhoud voor volwassenen op je locatie is inhoud voor volwassenen hier niet beschikbaar.';

  @override
  String get matureMessageHiddenPreview => 'Bericht in een 18+-kanaal';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer is niet beschikbaar voor dit account';

  @override
  String get ageRangeUnderMinimumBody =>
      'De leeftijdscategorie die je Apple Account deelt, is jonger dan 13. Fluxer is alleen voor mensen van 13 jaar en ouder.';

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
  String get matureContentProceedButton => 'Doorgaan';

  @override
  String get matureContentUnderstandButton => 'Ik begrijp het';

  @override
  String get matureContentOpenLinkButton => 'Link openen';

  @override
  String get sensitiveContentFriendDmLabel => 'Directe berichten van vrienden';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Directe berichten van anderen';

  @override
  String get sensitiveContentGuildLabel => 'Berichten in communitykanalen';

  @override
  String get sensitiveContentFilterShow => 'Tonen';

  @override
  String get sensitiveContentFilterBlur => 'Vervagen';

  @override
  String get sensitiveContentFilterBlock => 'Blokkeren';

  @override
  String get sensitiveContentResetButton => 'Opnieuw instellen';

  @override
  String get sensitiveContentSaveButton => 'Opslaan';

  @override
  String get sensitiveContentAppLockedHint =>
      'Om hier \"Tonen\" te kiezen, open je Fluxer op het web of in de desktop-app, ga je in je instellingen naar \"Privacy\" en schakel je \"18+-inhoud toestaan op iPhone en iPad\" in.';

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
      other: '$count bestanden',
      one: '$count bestand',
    );
    return 'Uploaden $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Verloopt op $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Vervalt tussen $start en $end';
  }

  @override
  String get connectionsTitle => 'Verbindingen';

  @override
  String connectionsDescription(String productName) {
    return 'Koppel externe accounts en domeinen aan je $productName-profiel. Geverifieerde koppelingen worden op je profiel weergegeven zodat anderen ze kunnen zien.';
  }

  @override
  String get connectionsEmptyTitle => 'Nog geen verbindingen';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Koppel je Bluesky-account of verifieer domeineigendom om ze op je profiel weer te geven.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Verifieer domeineigendom om het op je profiel weer te geven.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domein';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Bluesky-verbinding toevoegen';

  @override
  String get connectionsAddDomainAriaLabel => 'Domeinverbinding toevoegen';

  @override
  String get connectionEdit => 'Bewerken';

  @override
  String get connectionRemove => 'Verwijderen';

  @override
  String get connectionVerifiedLabel => 'Deze verbinding is geverifieerd.';

  @override
  String get connectionUnverifiedLabel =>
      'Deze verbinding is niet geverifieerd.';

  @override
  String get connectionAddTitle => 'Verbinding toevoegen';

  @override
  String get connectionTypeLabel => 'Verbindingstype';

  @override
  String get connectionHandleLabel => 'Gebruikersnaam';

  @override
  String get connectionDomainLabel => 'Domein';

  @override
  String get connectionHandlePlaceholder => 'gebruikersnaam.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'voorbeeld.nl';

  @override
  String get connectionAlreadyExists => 'Je hebt deze verbinding al.';

  @override
  String get connectionConnectBluesky => 'Verbind met Bluesky';

  @override
  String get connectionContinue => 'Doorgaan';

  @override
  String get connectionVerifyTitle => 'Verbinding verifiëren';

  @override
  String get connectionVerifyInstructions =>
      'Gebruik het onderstaande record om eigendom van het domein te bewijzen.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT-record';

  @override
  String get connectionDnsHostLabel => 'Host';

  @override
  String get connectionDnsValueLabel => 'Waarde';

  @override
  String get connectionCopyHost => 'Host kopiëren';

  @override
  String get connectionCopyValue => 'Waarde kopiëren';

  @override
  String get connectionCopied => 'Gekopieerd!';

  @override
  String get connectionTokenFileTitle => 'Tokenbestand aanbieden';

  @override
  String get connectionTokenFileDescription =>
      'Download **fluxer-verification** en plaats dit in je **.well-known** map zodat we het domein kunnen valideren.';

  @override
  String get connectionTokenFileDownload => 'fluxer-verification downloaden';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Het bestand bevat de verificatietoken die we ophalen van **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Fluxer-verificatie opslaan';

  @override
  String get connectionVerifyButton => 'Verifiëren';

  @override
  String get connectionBack => 'Terug';

  @override
  String get connectionEditTitle => 'Verbinding bewerken';

  @override
  String get connectionEditDescription =>
      'Kies wie deze verbinding op je profiel kan zien.';

  @override
  String get connectionVisibilityEveryone => 'Iedereen';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Sta iedereen toe deze verbinding op je profiel te zien';

  @override
  String get connectionVisibilityFriends => 'Vrienden';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Sta je vrienden toe deze verbinding te zien';

  @override
  String get connectionVisibilityCommunityMembers => 'Communityleden';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Sta leden van communities waar je lid van bent toe om deze verbinding te zien';

  @override
  String get connectionRemoveTitle => 'Verbinding verwijderen';

  @override
  String get connectionRemoveDescription =>
      'Weet je zeker dat je deze verbinding wilt verwijderen? Deze actie kan niet ongedaan worden gemaakt.';

  @override
  String get connectionRemoveConfirm => 'Verwijderen';

  @override
  String get connectionsLoadError => 'Verbindingen konden niet worden geladen';

  @override
  String get connectionsReorderError => 'Volgorde bijwerken mislukt';

  @override
  String get connectionInitiateFailed =>
      'Kon de verificatie niet starten. Probeer het opnieuw.';

  @override
  String get connectionVerifyFailed =>
      'Kon niet verifiëren. Controleer uw DNS-record en probeer het opnieuw.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Kon de Bluesky-autorisatie niet starten.';

  @override
  String get connectionUpdateFailed => 'Kon de verbinding niet bijwerken';

  @override
  String get connectionRemoveFailed => 'Verbinding kon niet worden verwijderd';

  @override
  String get connectionTokenSavedToast => 'Fluxer-verificatie opgeslagen';

  @override
  String get connectionTokenSaveFailedToast => 'Kon het bestand niet opslaan';

  @override
  String get connectionEnterHandle => 'Voer een Bluesky-handle in.';

  @override
  String get connectionEnterDomain => 'Voer een domein in.';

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
  String get lookAndFeelThemeSectionTitle => 'Thema';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Kies het systeemuiterlijk of een donker, steenkool of licht uiterlijk.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Hoog dynamisch bereik';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Bepaal hoe HDR-afbeeldingen worden weergegeven op HDR-compatibele schermen.';

  @override
  String get lookAndFeelHdrFullName => 'Volledig dynamisch bereik';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Toon HDR-afbeeldingen met volledige helderheid en kleurbereik.';

  @override
  String get lookAndFeelHdrStandardName => 'Standaardbereik';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'HDR-afbeeldingen omzetten naar standaardbereik, waardoor de piekhelderheid wordt verminderd.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Weergavemodus met hoog dynamisch bereik';

  @override
  String get lookAndFeelThemeDark => 'Donker thema';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Donker thema (oud)';

  @override
  String get lookAndFeelThemeCoal => 'Kolenzwart thema';

  @override
  String get lookAndFeelThemeLight => 'Licht thema';

  @override
  String get lookAndFeelThemeSystem => 'Systeemthema';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Thema synchroniseren op al je apparaten';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Wanneer ingeschakeld, worden themawijzigingen gesynchroniseerd met al je apparaten. Wanneer uitgeschakeld, gebruikt dit apparaat zijn eigen thema-instelling.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Systeemthema schakelt synchronisatie automatisch uit om de voorkeur van uw systeem op dit apparaat te volgen.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Kon de thema-instellingen niet synchroniseren met je account. Probeer het opnieuw.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Themakleuren';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Pas afzonderlijke themakleuren aan voor dit apparaat.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return '$mode bewerken';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Synchronisatie met Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Kleuren uit Theme Studio gebruiken';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Wanneer ingeschakeld, worden kleurwijzigingen uit Theme Studio op desktop toegepast op dit apparaat. Wanneer uitgeschakeld, houdt dit apparaat zijn eigen kleuren.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Kleurwijzigingen naar Theme Studio sturen';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Wanneer ingeschakeld, worden kleuren die je hier wijzigt gesynchroniseerd met Theme Studio op je andere apparaten. Wanneer uitgeschakeld, houdt Theme Studio op desktop zijn eigen kleuren.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Kleurwijzigingen uit Theme Studio op desktop worden niet toegepast op dit apparaat.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle =>
      'Belangrijkste kleuren';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Als je een chatachtergrond hebt ingesteld, zie je deze kleur niet.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Alle kleuren voor $mode herstellen';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Themakleuren herstellen?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Hiermee verwijder je je aangepaste kleuren voor $mode op dit apparaat.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Merk en knoppen';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Chat en berichten';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Zijbalken en navigatie';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Tekst';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Kopteksten';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Status';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Embeds en vermeldingen';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'Accenten en waarschuwingen';

  @override
  String get lookAndFeelThemeColorsGroupControls =>
      'Vlakken en bedieningselementen';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Lettergrootte chats';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Pas de lettergrootte aan in het chatvenster.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Lettergrootte chat';

  @override
  String get lookAndFeelAppZoomTitle => 'Zoomniveau van app';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Pas het zoomniveau van de app aan.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Chatachtergrond';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Kies een achtergrond voor je chat. Deze blijft op dit apparaat.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Deze instelling blijft op dit apparaat';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Chatachtergrond wordt alleen op dit apparaat opgeslagen en synchroniseert niet met andere apparaten.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Standaard';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Aangepaste afbeelding';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Sterrenveld';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Kleur $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Verloop $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Achtergrond dimmen';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Kon deze afbeelding niet als achtergrond instellen.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Berichten';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Kies hoe berichten worden weergegeven in chatkanalen.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Ruimte tussen berichtengroepen';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => 'Weergavemodus berichten';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Comfortabel';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Ruime lay-out met duidelijke visuele scheiding tussen berichten.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Compact';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Toont zo veel mogelijk berichten met minimale tussenruimte.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Gebruikersavatars verbergen';

  @override
  String get lookAndFeelInterfaceTitle => 'Interface';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Pas interface-elementen en -gedrag aan.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Typindicatoren in de kanalenlijst';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Kies hoe type-indicatoren worden weergegeven in de kanaallijst wanneer iemand in een kanaal typt.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Typindicator + avatars';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Typindicator met gebruikersavatars tonen in de kanaallijst';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName => 'Alleen typindicator';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Toon alleen de typindicator zonder avatars';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Verborgen';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Typindicatoren niet tonen in de kanalenlijst';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Typen in geselecteerd kanaal tonen';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Wanneer uitgeschakeld (standaard), verschijnen typindicatoren niet in het kanaal dat je momenteel bekijkt.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'algemeen';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Toetsenbordtips';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Bepaal of sneltoetstips in de pop-ups worden weergegeven.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Verberg toetsenbordhints in tooltips';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Wanneer ingeschakeld, worden snelkoppelingbadges verborgen in tooltip-pop-ups.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Zijbalk van de community';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Configure hoe de zijbalk van de community directe berichten weergeeft.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count communities zijn tijdelijk niet beschikbaar vanwege een flux-condensatorstoring.',
      one:
          '$count community is tijdelijk niet beschikbaar vanwege een flux-condensatorstoring.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Community tijdelijk niet beschikbaar';

  @override
  String get guildUnavailableDescription =>
      'Er is iets misgegaan. We werken eraan.';

  @override
  String get guildNotFoundTitle => 'Dit is niet de community die je zoekt.';

  @override
  String get guildNotFoundDescription =>
      'De community die je zoekt is mogelijk verwijderd of je hebt er geen toegang toe.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName is momenteel alleen toegankelijk voor medewerkers van $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'tijdelijk niet beschikbaar';

  @override
  String get lookAndFeelCollapseDMsLabel => 'DMs samenvouwen in map';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Wanneer ingeschakeld, worden ongelezen DM\'s in de zijbalk van de community samengeklapt in een map op de $productName-knop. Klik op de $productName-knop terwijl je op de DM-pagina bent om de map uit te vouwen of in te klappen.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Communities openen in je laatste kanaal';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Als je op een community tikt, ga je direct naar het laatste kanaal dat je daar hebt bekeken. Veeg naar rechts om de kanaallijst te zien.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Kanalenlijst';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Bepaal hoe ongelezen berichten in gedempte kanalen worden aangegeven in kanalenlijsten.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Ongelezenindicator tonen op gedempte kanalen';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Wanneer ingeschakeld, tonen gedempte kanalen een vervaagde indicator voor ongelezen berichten aan de linkerkant. Vermeldingen verschijnen nog steeds, ongeacht deze instelling.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Nu actief';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Bepaal hoe \'Nu actief\' in de app wordt weergegeven.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Nu actief op het startscherm tonen';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Toon Nu actief op het startscherm om vrienden te zien die actief zijn in spraakkanalen. Je ziet een voorbeeld, het kanaal, wie er al is en een snelle manier om deel te nemen.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favorieten';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Beheer de zichtbaarheid van favorieten in de hele app.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Favorieten inschakelen';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Wanneer ingeschakeld, kun je kanalen favoriet maken en verschijnen ze in de sectie Favorieten. Wanneer uitgeschakeld, worden alle favorietgerelateerde UI-elementen (knoppen, menu-items) verborgen. Je bestaande favorieten blijven behouden.';

  @override
  String get favoritesTitle => 'Favorieten';

  @override
  String get favoritesEmptyTitle => 'Nog geen favorieten';

  @override
  String get favoritesEmptyDescription =>
      'Sterkanalen vanuit de chatkop om ze hier te bewaren.';

  @override
  String get favoritesWelcomeTitle => 'Welkom bij favorieten';

  @override
  String get favoritesWelcomeDescription =>
      'Jouw persoonlijke plek voor snelle toegang tot kanalen, DM\'s en groepen die je belangrijk vindt. Tik op de ster bij een kanaal om het hier toe te voegen.';

  @override
  String get favoritesWelcomeTip =>
      'Niet voor jou? Je kunt het altijd uitschakelen.';

  @override
  String get favoritesDisableButton => 'Favorieten uitschakelen';

  @override
  String get favoritesAddedToast => 'Toegevoegd aan favorieten';

  @override
  String get favoritesRemovedToast => 'Verwijderd uit favorieten';

  @override
  String get favoritesHiddenToast => 'Favorieten verborgen';

  @override
  String get favoritesMute => 'Favorieten dempen';

  @override
  String get favoritesUnmute => 'Dempen van favorieten opheffen';

  @override
  String get favoritesHeaderMenu => 'Favorietenmenu';

  @override
  String get favoritesCreateCategory => 'Categorie aanmaken';

  @override
  String get favoritesCategoryNameLabel => 'Categorienaam';

  @override
  String get favoritesHideMutedChannels => 'Gedempte kanalen verbergen';

  @override
  String get favoritesShowMutedChannels => 'Gedempte kanalen tonen';

  @override
  String get favoritesSetNickname => 'Nickname instellen';

  @override
  String get favoritesNicknameLabel => 'Bijnaam';

  @override
  String get favoritesSaveNickname => 'Nickname opslaan';

  @override
  String get favoritesMoveToCategory => 'Verplaatsen naar categorie';

  @override
  String get favoritesUncategorized => 'Ongecategoriseerd';

  @override
  String get favoritesOtherCategory => 'Overig';

  @override
  String get favoritesRemoveFromFavorites => 'Verwijderen uit favorieten';

  @override
  String get favoritesAddToFavorites => 'Toevoegen aan favorieten';

  @override
  String get favoritesAddToSavedMedia => 'Toevoegen aan opgeslagen media';

  @override
  String get favoritesRemoveFromSavedMedia =>
      'Verwijderen uit opgeslagen media';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'Toevoegen aan GIF-favorieten (alleen URL’s)';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'Verwijderen uit URL-gebaseerde GIF-favorieten';

  @override
  String get savedMediaAddTitle => 'Toevoegen aan opgeslagen media';

  @override
  String get savedMediaFormNameLabel => 'Naam';

  @override
  String get savedMediaFormNameHint => 'Mijn geweldige media';

  @override
  String get savedMediaFormAltTextLabel => 'Alternatieve tekst';

  @override
  String get savedMediaFormAltTextHint => 'Beschrijf het media-item';

  @override
  String get savedMediaFormTagsLabel => 'Tags';

  @override
  String get savedMediaFormTagsHint => 'grappig, reactie, werk';

  @override
  String get savedMediaSaveError => 'Kon opgeslagen media niet bijwerken.';

  @override
  String get savedMediaNameRequired => 'Naam is vereist.';

  @override
  String get savedMediaEdit => 'Bewerken';

  @override
  String get savedMediaEditTitle => 'Opgeslagen media bewerken';

  @override
  String get savedMediaDeleteTitle => 'Opgeslagen media verwijderen';

  @override
  String savedMediaDeleteConfirm(String name) {
    return '\"$name\" verwijderen uit je opgeslagen media?';
  }

  @override
  String get savedMediaDeleteFailed => 'Kon opgeslagen media niet verwijderen.';

  @override
  String get savedMediaSearchHint => 'Opgeslagen media zoeken';

  @override
  String get savedMediaUnavailableTitle => 'Opgeslagen media niet beschikbaar';

  @override
  String get savedMediaUnavailableBody =>
      'Probeer het over een ogenblik opnieuw.';

  @override
  String get savedMediaEmptyTitle => 'Geen opgeslagen media';

  @override
  String get savedMediaEmptyBody =>
      'Sla media uit berichten op om ze hier te zien.';

  @override
  String get savedMediaNoResultsTitle => 'Geen resultaten';

  @override
  String get savedMediaNoResultsBody =>
      'Probeer een andere zoekterm of een ander filter.';

  @override
  String get savedMediaFilterAll => 'Alles';

  @override
  String get savedMediaFilterImages => 'Afbeeldingen';

  @override
  String get savedMediaFilterVideos => 'Video\'s';

  @override
  String get savedMediaFilterAudio => 'Audio';

  @override
  String get savedMediaFilterGifs => 'GIF\'s';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle => 'Hoe slaan we je GIF-favorieten op?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'Je kunt favoriete GIF\'s opslaan als alleen-URL favorieten of ze uploaden naar je opgeslagen media. Kies de optie die het beste bij jouw gebruik past. Je kunt dit op elk moment wijzigen in Instellingen > Geavanceerd > Media.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'URL-only favorieten (standaard): gesynchroniseerd op al je apparaten, geen upload, telt niet mee voor opgeslagen media. De originele media kunnen verdwijnen als de host ze verwijdert.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'Opgeslagen media: geüpload, tagbaar, doorzoekbaar en persistent, maar telt mee voor je limiet aan opgeslagen media.';

  @override
  String get gifFavoriteFirstTimeHint => 'We vragen het maar één keer.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly =>
      'Gebruik alleen URL (aanbevolen)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia => 'Gebruik opgeslagen media';

  @override
  String get favoritesHideConfirmTitle => 'Favorieten verbergen';

  @override
  String get favoritesHideConfirmDescription =>
      'Dit verbergt alle favorieten-gerelateerde UI-elementen, inclusief knoppen en menu-items. Je bestaande favorieten blijven behouden en kunnen op elk moment opnieuw worden ingeschakeld via Instellingen > Geavanceerd > Uiterlijk.';

  @override
  String get favoritesDirectMessageSubtitle => 'Direct bericht';

  @override
  String get messagesMediaDisplayGroupTitle => 'Weergave';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Bepaal hoe berichten, media en andere inhoud worden weergegeven.';

  @override
  String get messagesMediaMediaGroupTitle => 'Media';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Pas mediagroottevoorkeuren en knoppen aan.';

  @override
  String get messagesMediaInputGroupTitle => 'Invoer';

  @override
  String get messagesMediaInputGroupDescription =>
      'Pas de instellingen voor het invoeren van berichten aan.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Zijbalk';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Configureer hoe de community-zijbalk wordt weergegeven.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Gedempte kanalen standaard verbergen';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Verberg gedempte kanalen automatisch in de zijbalk wanneer je nieuwe communities toevoegt';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Gedempte kanalen standaard verbergen?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'In nieuwe communities waar je lid van wordt, worden gedempte kanalen automatisch verborgen. Wil je deze instelling ook toepassen op al je bestaande communities?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Gedempte kanalen niet meer standaard verbergen?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'In nieuwe communities waar je lid van wordt, worden gedempte kanalen niet meer automatisch verborgen. Wil je gedempte kanalen ook weergeven in al je bestaande communities?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Toepassen op alle communities';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'In alle communities weergeven';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Alleen nieuwe communities';

  @override
  String get messagesMediaDisplaySectionTitle => 'Mediaweergave';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Bepaal hoe afbeeldingen, video\'s en andere media worden weergegeven. Alle media worden verkleind en geconverteerd. Extreem grote bestanden die niet tot een voorbeeld kunnen worden gecomprimeerd, worden ongeacht deze instellingen niet ingesloten.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Wanneer als links in chats geplaatst';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Wanneer rechtstreeks geüpload naar $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Linkvoorbeelden';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Bepaal hoe websitekoppelingen worden voorvertonen in chats';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Ingesloten inhoud en voorbeelden van weblinks tonen';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reacties';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Emoji-reacties op berichten instellen';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Toon emojireacties op berichten';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Spoilerinhoud';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Bepaal hoe spoilerinhoud wordt weergegeven';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Toon spoilerinhoud';

  @override
  String get messagesMediaSpoilersOnClickName => 'Bij klikken';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Toon spoilerinhoud na klikken';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'In kanalen die ik modereer';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Altijd spoilerinhoud tonen in kanalen waar je de machtiging \"Berichten beheren\" hebt';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Altijd';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Spoilerinhoud altijd tonen';

  @override
  String get messagesMediaSizeSectionTitle => 'Voorkeuren voor mediagrootte';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Pas de maximale weergavegrootte aan voor ingesloten en bijgevoegde media. Kleinere formaten nemen minder schermruimte in beslag, terwijl grotere formaten meer details tonen.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Media van links (embeds)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Geüploade bijlagen';

  @override
  String get messagesMediaSizeCompactName => 'Compact (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Kleinere mediagrootte';

  @override
  String get messagesMediaSizeComfortableName => 'Comfortabel (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Grotere mediagrootte met meer details';

  @override
  String get messagesMediaGifsSectionTitle => 'GIF-gedrag';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Bepaal hoe GIF\'s in de chat worden ingevoegd';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'GIF\'s automatisch verzenden zodra je ze selecteert';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Camera-uploads';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Kies of foto\'s en video\'s die met de camera in de app zijn gemaakt, op je apparaat worden bewaard';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Opslaan op apparaat';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Automatisch aanvullen van expressies (dubbele punt-aanvulling)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Bepaal wat er wordt weergegeven in de expressie-autocomplete wanneer je een dubbele punt typt. Pas de suggesties aan om aan je voorkeuren te voldoen.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Standaardemoji\'s tonen in suggesties voor expressies';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Aangepaste emoji\'s tonen in suggesties voor expressies';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Toon stickers in suggesties voor expressies';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'Opgeslagen media tonen in suggesties voor expressies';

  @override
  String get accessibilitySaturationTitle => 'Verzadiging';

  @override
  String get accessibilityVisualGroupTitle => 'Weergave';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Links altijd onderstrepen';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Alternatieve tekst op afbeeldingen weergeven';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Toon alternatieve tekst onder afbeeldingen wanneer deze beschikbaar is.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Doorgestreepte tekst dimmen';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Voorbeelden van DM-berichten';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Voorbeeldmodus DM-berichten';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Alle berichten';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Toon berichtvoorbeelden voor alle DM-gesprekken';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Alleen ongelezen DM\'s';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Toon alleen berichtvoorbeelden voor DM\'s met ongelezen berichten';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Geen';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Geen berichtvoorbeelden tonen in de DM-lijst';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Schermlezer';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Configureer hoe $productName werkt met schermlezers.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Nieuwe berichten aankondigen';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Laat schermlezers nieuwe berichten aankondigen zodra ze binnenkomen in het open kanaal. Meldingsgeluiden worden niet beïnvloed.';

  @override
  String get accessibilityTtsGroupTitle => 'Tekst naar spraak';

  @override
  String get accessibilityTtsGroupDescription =>
      'Kies een snelheid voor gesproken tekst.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Afspeelsnelheid spraak';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Voorbeeld afspelen';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Voorbeeld stoppen';

  @override
  String get accessibilityPreviewButtonLabel => 'Voorbeeldknop';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Dit is hoe links worden weergegeven: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Voorbeeldgebruiker';

  @override
  String get accessibilityKeyboardGroupTitle => 'Toetsenbord';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Focusring tonen op chattekstgebied';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Esc-toets sluit toetsenbordmodus af';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Sneltoetsen voor contextmenu weergeven';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Bevestigen voor het starten van oproepen';

  @override
  String get accessibilityAnimationGroupTitle => 'Animatie';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Verminderde beweging is ingeschakeld, dus animaties van content zijn standaard gepauzeerd. Je kunt ze nog steeds inschakelen om ze af te spelen.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Geanimeerde emoji\'s afspelen';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'GIF\'s automatisch afspelen';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'GIF\'s automatisch afspelen wanneer het venster van $productName actief is';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Wordt afgespeeld ondanks verminderde beweging.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Gepauzeerd door verminderde beweging. Schakel in om geanimeerde emoji\'s af te blijven spelen.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Gepauzeerd door verminderde beweging. Schakel in om GIF\'s af te spelen.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Stickeranimaties';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Voorkeur voor stickeranimatie';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Altijd animeren';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Stickers worden altijd geanimeerd';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animatie bij interactie';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Stickers animeren als je erop tikt';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Stickers animeren wanneer je ze aanwijst of ermee interacteert';

  @override
  String get accessibilityStickerNeverAnimateName => 'Nooit animeren';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Stickers worden nooit geanimeerd';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Altijd animeren ondanks verminderde beweging.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Beperkte beweging zorgt ervoor dat stickers alleen bij interactie animeren. Kies \'altijd animeren\' om dit te overschrijven.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'Standaard geanimeerd bij interactie op mobiel om de batterij te sparen.';

  @override
  String get accessibilityMotionGroupTitle => 'Beweging';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Instelling voor minder beweging synchroniseren met het systeem';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Gebruik de voorkeur voor verminderde beweging van dit apparaat, of pas deze hieronder aan.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Beweging verminderen';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Schakel animaties en overgangen uit. Dit wordt momenteel beheerd via je systeeminstellingen.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Schakel animaties en overgangen in de hele app uit.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Op het tabblad Animatie bepaal je zelf hoe geanimeerde emoji\'s, GIF\'s en stickers worden afgespeeld.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Gesprek starten?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Weet je zeker dat je dit gesprek wilt starten?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Oproep starten';

  @override
  String get accessibilityTtsSampleDescription =>
      'Hoor de voorbeeldzin uitgesproken met de gekozen snelheid.';

  @override
  String get accessibilityTtsSampleText =>
      'Doc, ik kom uit de toekomst. Ik ben hierheen gekomen met een tijdmachine die jij hebt uitgevonden. Nu heb ik je hulp nodig om terug te gaan naar het jaar 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Spraaksynthese is niet beschikbaar op dit apparaat.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Spraakweergave mislukt. Probeer het opnieuw of controleer of de audio-uitvoer werkt.';

  @override
  String get ttsSubstitutionUnknownUser => 'onbekende gebruiker';

  @override
  String get ttsSubstitutionUnknownRole => 'onbekende rol';

  @override
  String get ttsSubstitutionUnknownChannel => 'onbekend kanaal';

  @override
  String get ttsSubstitutionCodeBlock => 'codeblok';

  @override
  String get ttsSubstitutionSpoiler => 'spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'slash $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName zei: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'Antwoord op $replyAuthorName: $authorName zei: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'stuurde een sticker';

  @override
  String get ttsSentAttachment => 'heeft een bijlage verzonden';

  @override
  String ttsSentAttachments(int count) {
    return '$count bijlagen verzonden';
  }

  @override
  String get ttsSentEmbed => 'heeft een embed verstuurd';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author heeft $summary verzonden';
  }

  @override
  String get dmListSentAnAttachment => 'Heeft een bijlage verstuurd';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username heeft een bericht vastgezet in dit kanaal.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username heeft $userName toegevoegd aan de groep.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username heeft iemand aan de groep toegevoegd.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username heeft de groep verlaten.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username heeft $userName uit de groep verwijderd.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username heeft iemand uit de groep verwijderd.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username heeft de kanaalnaam gewijzigd naar $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username heeft de kanaalnaam gewijzigd.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username heeft het kanaalpictogram gewijzigd.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username is een gesprek gestart.';
  }

  @override
  String get systemCallJoinTheCall => 'Deelnemen aan gesprek';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username is een gesprek gestart dat $duration duurde.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Je hebt een oproep van $username gemist die $duration duurde.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Je hebt een oproep gemist van $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'een paar seconden';

  @override
  String get systemCallDurationMinute => 'een minuut';

  @override
  String get systemCallDurationOneYear => '1 jaar';

  @override
  String get systemCallDurationOneMonth => '1 maand';

  @override
  String get systemCallDurationOneWeek => '1 week';

  @override
  String get systemCallDurationOneDay => '1 dag';

  @override
  String get systemCallDurationOneHour => '1 uur';

  @override
  String systemCallDurationYears(int count) {
    return '$count jaar';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count maanden';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count weken';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count dagen';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count uur';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count minuten';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Update $productName om dit bericht te bekijken.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Bevestiging spraakverbinding';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Je bent al verbonden met dit spraakkanaal vanaf $count andere apparaten. Wat wil je doen?',
      one:
          'Je bent al verbonden met dit spraakkanaal vanaf $count ander apparaat. Wat wil je doen?',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Overschakelen naar dit apparaat';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Deelnemen (andere verbindingen behouden)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Niks doen, ik wil niet deelnemen';

  @override
  String get voiceJoinFailedTitle => 'Kon geen spraakverbinding maken';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Kon uw andere apparaten niet verbreken. Probeer het later opnieuw.';

  @override
  String get voiceChannelJoin => 'Deelnemen aan spraakkanaal';

  @override
  String get voiceCallJoin => 'Deelnemen aan gesprek';

  @override
  String get voiceChannelJoinConnect => 'Verbinden met spraakchat';

  @override
  String get voiceChannelNoConnectPermission =>
      'Je hebt geen toestemming om deel te nemen aan dit spraakkanaal';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Audio van je microfoon, camerabeelden en gedeelde scherminhoud zijn van begin tot eind versleuteld.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Audio van je microfoon, camerabeelden en gedeelde scherminhoud zijn van begin tot eind versleuteld.';

  @override
  String get voiceChannelE2eeBroken =>
      'End-to-end-versleuteling is niet beschikbaar omdat een deelnemer in dit spraakkanaal deze niet ondersteunt.';

  @override
  String get voiceCallE2eeBroken =>
      'End-to-end-versleuteling is niet beschikbaar omdat een deelnemer in dit gesprek deze niet ondersteunt.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Deze client moet worden bijgewerkt voordat u deelneemt aan dit versleutelde gesprek.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Je microfoon kon niet worden gestart. Je bent nog steeds in het gesprek.';

  @override
  String get voiceChannelStatusConnecting => 'Verbinden…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Mobiel apparaat';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Desktopapparaat';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Door community gedempt';

  @override
  String get voiceParticipantTooltipMuted => 'Gedempt';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Door de community gedempt';

  @override
  String get voiceParticipantTooltipDeafened => 'Geluid uitgeschakeld';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Verbinding: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deelnemers',
      one: '$count deelnemer',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Verlaten';

  @override
  String get voiceControlMute => 'Dempen';

  @override
  String get voiceControlUnmute => 'Dempen opheffen';

  @override
  String get voiceControlDeafen => 'Geluid uitschakelen';

  @override
  String get voiceControlUndeafen => 'Geluid inschakelen';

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
  String get voiceControlFlipCamera => 'Camera omdraaien';

  @override
  String get voiceControlScreenShare => 'Scherm delen';

  @override
  String get voiceScreenShareNotificationText => 'Uw scherm wordt gedeeld.';

  @override
  String get voiceControlDisconnect => 'Verbinding verbreken';

  @override
  String get voiceInChat => 'In spraakchat';

  @override
  String get voiceConnectionFailed => 'Verbinding mislukt';

  @override
  String get voiceConnectionRetry => 'Opnieuw proberen';

  @override
  String get voiceConnectionDismiss => 'Sluiten';

  @override
  String get voiceCallControlsSheetLabel => 'Bediening spraakoproep';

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
  String get voiceConnectionDisconnected => 'Verbinding verbroken';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Latentie meten...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Ga naar $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Formaat van zijbalk wijzigen';

  @override
  String get voiceConnectionTitle => 'Spraakverbinding';

  @override
  String get voiceConnectionAdvancedStats => 'Geavanceerd';

  @override
  String get voiceShowCallAvatars => 'Avatars in gesprekken tonen';

  @override
  String get voiceShowConnectionId => 'Verbindings-ID tonen';

  @override
  String get voiceAudioProcessing => 'Audioverwerking';

  @override
  String get voiceConnectionSessionSection => 'Sessie';

  @override
  String get voiceConnectionDurationLabel => 'Duur';

  @override
  String get voiceConnectionParticipantsLabel => 'Deelnemers';

  @override
  String get voiceConnectionNetworkSection => 'Netwerk';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Jitter';

  @override
  String get voiceConnectionSendLabel => 'Verzenden';

  @override
  String get voiceConnectionReceiveLabel => 'Ontvangen';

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
  String get userAreaMuteMicrophone => 'Microfoon dempen';

  @override
  String get userAreaUnmuteMicrophone => 'Microfoon inschakelen';

  @override
  String get userAreaUserSettings => 'Gebruikersinstellingen';

  @override
  String get voiceParticipantMenuViewProfile => 'Profiel bekijken';

  @override
  String get voiceParticipantMenuReport => 'Melden';

  @override
  String get voiceParticipantMenuFocus => 'Focus op deze persoon';

  @override
  String get voiceParticipantMenuUnfocus => 'Focus opheffen';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Microfoon dempen in community';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Geluid uitschakelen in community';

  @override
  String get voiceParticipantMenuUserVolume => 'Volume van gebruiker';

  @override
  String get voiceParticipantMenuStreamVolume => 'Streamvolume';

  @override
  String get voiceParticipantMenuStopStreaming => 'Stoppen met streamen';

  @override
  String get voiceControlChat => 'Chat';

  @override
  String get voiceCallViewModeLabel => 'Bekijken';

  @override
  String get voiceCallViewModeGrid => 'Raster';

  @override
  String get voiceCallViewModeFocus => 'Focus';

  @override
  String get voicePanelSettingsSectionTitle => 'Spraakinstellingen';

  @override
  String get voicePanelUseEarpieceLabel => 'Gebruik oortelefoon';

  @override
  String get voiceOutputRouteSpeaker => 'Luidspreker';

  @override
  String get voiceOutputRouteEarpiece => 'Oortelefoon';

  @override
  String get voiceOutputRouteHeadset => 'Koptelefoon';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Audio-uitvoer wijzigen';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Alleen video\'s tonen';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Toon alleen deelnemers die hun camera aan hebben staan.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Mijn camera tonen';

  @override
  String get voicePrioritizeSpeakersLabel => 'Sprekers voorrang geven';

  @override
  String get voiceTextChatShow => 'Chat weergeven';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ongelezen berichten',
      one: '$count ongelezen bericht',
    );
    return 'Toon chat met $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Cameratoestemming is vereist voor video.';

  @override
  String get voiceMicPermissionRequired =>
      'Geef toegang tot je microfoon om het dempen in dit gesprek op te heffen.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Kon het delen van het scherm niet starten. Probeer het opnieuw.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Scherm delen is geweigerd.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Scherm delen is niet beschikbaar op dit apparaat.';

  @override
  String get voiceWatchStream => 'Stream bekijken';

  @override
  String get voiceStopWatching => 'Stoppen met kijken';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Stop met het bekijken van de huidige stream';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Volledig scherm';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Volledig scherm sluiten';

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
  String get voiceOwnScreenShareTitle => 'Je zendt uit';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Je stream is live voor deelnemers.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Video van iemand die je hebt geblokkeerd';

  @override
  String get voiceLiveBadge => 'Live';

  @override
  String get dmVoiceViewCall => 'Oproep bekijken';

  @override
  String get dmVoiceCallFullScreen => 'Volledig scherm';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Volledig scherm';

  @override
  String get dmVoiceStripStatusConnecting => 'Verbinden…';

  @override
  String get dmVoiceStripStatusInCall => 'In gesprek';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Spraakoproep';

  @override
  String get dmVoiceCallBarConnecting => 'Verbinden…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Direct gesprek';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Groepsgesprek';

  @override
  String get dmVoiceCallBarIssueFallback => 'Probleem met spraak';

  @override
  String get dmVoiceFullscreenTitle => 'Spraak';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Stem verbonden';

  @override
  String get notificationsPageTitle => 'Meldingen';

  @override
  String get notificationsFilterUnreads => 'Ongelezen';

  @override
  String get notificationsFilterMentions => 'Vermeldingen';

  @override
  String get notificationsBookmarksTooltip => 'Opgeslagen berichten';

  @override
  String get notificationsMentionFilterTooltip => 'Vermeldingen filteren';

  @override
  String get notificationsMentionFiltersTitle => 'Vermeldingsfilters';

  @override
  String get notificationsMentionIncludeEveryone =>
      '@everyone- en @here-vermeldingen opnemen';

  @override
  String get notificationsMentionIncludeRoles => 'Neem rolvermeldingen op';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Alle vermeldingen van de community opnemen';

  @override
  String get notificationsNoUnreadTitle => 'Geen ongelezen berichten';

  @override
  String get notificationsNoUnreadBody => 'Je bent helemaal bij.';

  @override
  String get notificationsNoMentionsTitle => 'Geen recente vermeldingen';

  @override
  String get notificationsNoMentionsBody =>
      'Al je @vermeldingen verschijnen hier 7 dagen lang.';

  @override
  String get notificationsMentionsEndTitle => 'Je hebt het einde bereikt';

  @override
  String get notificationsMentionsEndBody =>
      'Je hebt al je recente vermeldingen gezien. Geen zorgen, er komen er snel meer bij.';

  @override
  String get notificationsJump => 'Ga naar';

  @override
  String get notificationsRemoveMentionTooltip => 'Vermelding verwijderen';

  @override
  String get notificationsViewAllUnread => 'Alle ongelezen bekijken';

  @override
  String get notificationsMarkAsRead => 'Markeren als gelezen';

  @override
  String get notificationsExpand => 'Uitvouwen';

  @override
  String get notificationsCollapse => 'Inklappen';

  @override
  String get notificationsMessageUnavailable =>
      'Dit bericht kon niet worden geladen.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author heeft je vermeld in $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author heeft je geantwoord in $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author heeft je vermeld:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author heeft je geantwoord:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Antwoord sturen';

  @override
  String get notificationsRecentActivity => 'Recente activiteit';

  @override
  String get notificationsRemoveNotification => 'Melding verwijderen';

  @override
  String characterCounterRemaining(int remaining) {
    return 'Nog $remaining tekens over';
  }

  @override
  String get characterCounterTooLong => 'Bericht is te lang';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Berichten mogen maximaal $maxLengthString tekens lang zijn. Maak dit bericht korter om het te versturen.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return 'Nog $remaining tekens over. Krijg $productName om tot $premiumMaxLength tekens te schrijven.';
  }

  @override
  String get chatMessageFailedToSend => 'Bericht kon niet worden verzonden';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Bericht kon niet worden verzonden. Tik voor opties.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Je bericht kon niet worden bezorgd. Dit komt meestal doordat je geen community deelt met de ontvanger of omdat de ontvanger alleen directe berichten van vrienden accepteert. Mogelijk moet je ook je eigen privacy-instellingen voor directe berichten aanpassen in $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Je bericht kon niet worden bezorgd. Je moet de registratie van je account voltooien om privéberichten te kunnen versturen.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Je bericht kon niet worden bezorgd. Je moet de registratie van je account voltooien om berichten te kunnen versturen.';

  @override
  String get chatSendFailureContentBlocked =>
      'Je bericht kon niet worden bezorgd omdat het is gemarkeerd door onze veiligheidssystemen. Als je denkt dat dit een fout is, neem dan contact op met de ondersteuning.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Je bericht kon niet worden bezorgd omdat het is gemarkeerd door onze veiligheidssystemen. Als je denkt dat dit een fout is, neem dan contact op met de beheerders van deze instantie.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Je bericht kon niet worden bezorgd omdat het volwassen emoji of stickers bevat die in deze context niet zijn toegestaan.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Alleen jij kunt dit bericht zien.';

  @override
  String get chatClientSystemDismiss => 'Sluiten';

  @override
  String get privacyDashboardCommunicationSection => 'Communicatie';

  @override
  String get privacyDashboardProfilePrivacySection => 'Profielprivacy';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Vrienden en directe berichten';

  @override
  String get privacyDashboardActivitySharingSection => 'Activiteit delen';

  @override
  String get privacyDashboardSensitiveContentSection => 'Gevoelige inhoud';

  @override
  String get privacyDashboardDataExportSection => 'Gegevensexport';

  @override
  String get privacyDashboardDataDeletionSection => 'Gegevens verwijderen';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Wie je volledige profiel kan zien';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Vrienden en alle communities';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Je volledige profiel is zichtbaar voor vrienden en iedereen in je communities';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Alleen vrienden en kleine communities';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Je volledige profiel is zichtbaar voor vrienden en leden van je communities met 200 of minder leden';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Alleen vrienden';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Je volledige profiel is alleen zichtbaar voor je vrienden';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Vriendschapsverzoeken';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Iedereen';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Vrienden van vrienden';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers => 'Communityleden';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Directe berichten';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Directe berichten van communityleden toestaan';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Directe berichten van communitybots toestaan';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Inkomende oproepen';

  @override
  String get privacyDashboardAllowedCallers => 'Toegestane bellers';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Blokkeer alle inkomende oproepen';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Sta alleen toe dat vrienden je bellen (aanbevolen)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Sta vrienden toe plus extra groepen die je kiest';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Sta iedereen toe om je te bellen, zelfs onbekenden';

  @override
  String get privacyDashboardAdditionalGroups => 'Extra groepen';

  @override
  String get privacyDashboardRingBehavior => 'Belgedrag';

  @override
  String get privacyDashboardSilentCalls => 'Stille oproepen van iedereen';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Wie jou kan toevoegen aan groepschats';

  @override
  String get privacyDashboardAllowedInvites => 'Toegestane uitnodigingen';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Niemand mag je zonder toestemming toevoegen aan groepschats';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Sta alleen vrienden toe om je toe te voegen zonder te vragen (aanbevolen)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Sta vrienden plus extra groepen toe om je toe te voegen';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Iedereen toestaan je toe te voegen aan groepschats zonder toestemming';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Spraakactiviteit in Nu actief';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Deel je spraakactiviteit met vrienden';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Spraakactiviteit delen met alle vrienden?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Spraakactiviteit niet meer delen met alle vrienden?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Je staat op het punt je spraakactiviteit te delen met al je vrienden, inclusief toekomstige vrienden. Dit verstuurt een update naar hen allemaal. Je kunt dit pas over 24 uur weer wijzigen.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Je staat op het punt je spraakactiviteit niet meer te delen met al je vrienden, inclusief toekomstige vrienden. Dit verstuurt een update naar hen allemaal. Je kunt dit pas over 24 uur weer wijzigen.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Ja, delen met alle vrienden';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Ja, stoppen met delen';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Weer beschikbaar over $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Delen van spraakactiviteit bijgewerkt';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Het delen van spraakchatactiviteit kon nu niet worden bijgewerkt';

  @override
  String get privacyDashboardDataExportDesc =>
      'Maak een downloadbaar archief van je accountgegevens, inclusief berichten en URL\'s van bijlagen. De meeste mensen willen alles, maar je kunt hieronder kiezen welke gegevens je wilt opnemen.';

  @override
  String get privacyDashboardExportMyData => 'Mijn gegevens exporteren';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Verwijder permanent de berichten die je hebt verzonden in DM\'s, groeps-DM\'s en communities. Dit proces wordt op de achtergrond uitgevoerd en je ontvangt een DM wanneer het is voltooid.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Mijn berichten verwijderen';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Directe berichten van communityleden toestaan?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Directe berichten van communityleden blokkeren?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Bots toestaan om je directe berichten te sturen?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Voorkomen dat bots je directe berichten sturen?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Wil je ook directe berichten toestaan van leden van je bestaande communities?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Wil je ook directe berichten van leden van je bestaande communities blokkeren?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Wil je ook toestaan dat bots uit je bestaande communities je directe berichten sturen?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Wil je ook bots uit je bestaande community\'s blokkeren?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Je kunt deze instelling ook per community wijzigen door de communitynaam lang ingedrukt te houden en \'Privacy-instellingen\' te selecteren.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Toestaan voor alle communities';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Blokkeren voor alle communities';

  @override
  String get privacyDashboardDmConfirmSkip => 'Deze stap overslaan';

  @override
  String get privacyDashboardDataRequestGoBack => 'Terug';

  @override
  String get privacyDashboardDataRequestExportTitle =>
      'Mijn gegevens exporteren';

  @override
  String get privacyDashboardDataRequestDeleteTitle =>
      'Mijn berichten verwijderen';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'We verwerken dit zo snel mogelijk. Je ontvangt een e-mail wanneer je archief klaar is.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'We verwerken dit zo snel mogelijk. Je ontvangt een DM van ons wanneer het klaar is.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Wat opnemen';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Alles';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Exporteer elk bericht dat je ooit hebt verzonden, plus al je accountinstellingen, lidmaatschappen en metadata.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Aangepaste selectie';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Kies welke soorten gesprekken, communities en tijdsperiode je wilt opnemen in het archief.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Kies wat je wilt opnemen';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Kies welke soorten gesprekken je wilt opschonen.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Alleen plaatsen waar ik geen toegang meer toe heb';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Verwijder alleen berichten uit communities en groeps-DM\'s die je hebt verlaten of waaruit je bent verwijderd.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Welke gesprekken';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Schakel de soorten gesprekken in die je wilt opnemen.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Geopende DM\'s';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'Gesloten DM\'s';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Groeps-DM\'s';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Communities';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Welke communities';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Communityfilter';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Alles behalve geselecteerde opnemen';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Alleen de geselecteerde';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Je zit momenteel in geen enkele community.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Periode';

  @override
  String get privacyDashboardDataRequestDateMode => 'Periode';

  @override
  String get privacyDashboardDataRequestAllTime => 'Gehele periode';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Aangepast bereik';

  @override
  String get privacyDashboardDataRequestStartDate => 'Startdatum';

  @override
  String get privacyDashboardDataRequestEndDate => 'Einddatum';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Laat een veld leeg om geen begin- of eindgrens aan de periode te stellen.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Kies ten minste één type gesprek om op te nemen.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Startdatum moet vóór einddatum liggen.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Controleren en bevestigen';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'We maken een downloadbaar archief van elk bericht dat je ooit hebt verzonden en sturen je een e-mail wanneer het klaar is. De downloadlink in die e-mail verloopt na 7 dagen.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'We maken een downloadbaar archief aan dat overeenkomt met de onderstaande filters en sturen je een e-mail wanneer het klaar is. De downloadlink in die e-mail verloopt na 7 dagen.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Verwijder permanent de berichten die overeenkomen met de onderstaande filters. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Er is geen herstel mogelijk als dit eenmaal is gestart. We sturen je een DM wanneer het klaar is.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Export aanvragen';

  @override
  String get privacyDashboardDataRequestDeleteMessages =>
      'Berichten verwijderen';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Bereik';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Gesprekken';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Communities';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Periode';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Geen';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Vanaf $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Tot $end';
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
      other: '$count communities',
      one: '$count community',
    );
    return 'Allemaal behalve $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count communities',
      one: '$count community',
    );
    return 'Alleen $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Geopende directe berichten';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Gesloten DM-gesprekken';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'DM-gesprekken (open en gesloten)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Groeps-DM\'s';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Communities';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur',
      one: '$hours uur',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '$minutes minuut',
    );
    return '$_temp0 en $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur',
      one: '$hours uur',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '$minutes minuut',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconden',
      one: '$seconds seconde',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Privacyinstellingen konden niet worden geladen';

  @override
  String get privacyDashboardRetry => 'Opnieuw proberen';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Instellingen voor gevoelige inhoud konden niet worden opgeslagen.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Kon de aanvraag niet voltooien.';

  @override
  String get chatMessageDeleteFailed => 'Verwijder mislukt bericht';

  @override
  String get chatMessageAddReaction => 'Reactie toevoegen';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Dubbeltik op een bericht om';

  @override
  String get doubleTapEditHint =>
      'Dubbeltik op je eigen bericht om het te bewerken';

  @override
  String get doubleTapReactionEdit => 'Bewerken';

  @override
  String get doubleTapReactionEditTitle => 'Standaard bewerken';

  @override
  String get doubleTapReactionEditSubtitle => 'Kies dubbeltik-emoji';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gebaren';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Stel dubbeltikken en vegen op berichten in.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Reactie-emoji';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Wordt gebruikt als dubbeltikken een reactie toevoegt.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Actie bij dubbeltikken';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Reactie toevoegen';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Voegt je standaard dubbeltik-emoji toe als reactie.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Bericht bewerken';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Opent de editor bij berichten die je hebt verstuurd. Andere berichten blijven ongewijzigd.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Niets';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Dubbeltikken is uitgeschakeld.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Van rechts naar links vegen';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Vegen om te antwoorden';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Veeg over een bericht om te antwoorden en houd ingedrukt om je eigen berichten te bewerken.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Kanaaldetails tonen';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Veeg over een bericht of tik op de kanaalkop om kanaaldetails in een zijpaneel te openen.';

  @override
  String get chatMessageEdit => 'Bericht bewerken';

  @override
  String get chatMessageReply => 'Antwoorden';

  @override
  String get notificationReplyPlaceholder => 'Bericht';

  @override
  String get notificationReplyFailed => 'Antwoord kon niet worden verzonden';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Berichten';

  @override
  String get notificationChannelDirectMessages => 'Directe berichten';

  @override
  String get notificationChannelForumPosts => 'Nieuwe forumberichten';

  @override
  String get notificationChannelMessagesSilent => 'Berichten zonder geluid';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Directe berichten zonder geluid';

  @override
  String get notificationChannelDescription => 'Berichten en meldingen';

  @override
  String get notificationNewMessageFallback => 'Nieuw bericht';

  @override
  String get notificationLocalUserName => 'Ik';

  @override
  String get notificationGroupDmTitle => 'Groeps-DM';

  @override
  String get notificationUnknownSender => 'Onbekend';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Attachment: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker: $name';
  }

  @override
  String get chatMessageForward => 'Doorsturen';

  @override
  String get forwardMessageTitle => 'Bericht doorsturen';

  @override
  String get forwardSearchHint => 'Zoek kanalen of privéberichten';

  @override
  String get forwardDirectMessagesSection => 'Directe berichten';

  @override
  String get forwardCommentHint => 'Opmerking toevoegen (optioneel)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Verzenden ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Geen kanalen gevonden';

  @override
  String get forwardSuccessToast => 'Bericht doorgestuurd';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Opmerkingen zijn niet beschikbaar omdat een geselecteerd kanaal slowmode heeft ingeschakeld.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Wachten tot de slowmodus in een of meer geselecteerde kanalen is verlopen.';

  @override
  String get slowmodeRateLimitedTitle => 'Slowmodus actief';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Slowmodus is ingeschakeld — wacht $duration voordat je nog een bericht verzendt.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Direct upload is uitgeschakeld tijdens slowmode.';

  @override
  String get shareMediaTitle => 'Delen met';

  @override
  String get shareMediaMessageHint => 'Voeg een optioneel bericht toe…';

  @override
  String get shareMediaSendButton => 'Verzenden';

  @override
  String get shareMediaSuccessToast => 'Media gedeeld';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Gedeeld met $count bestemmingen';
  }

  @override
  String get shareMediaFailedToast => 'Media delen mislukt';

  @override
  String get forwardDestinationNoSendPermission =>
      'Je kunt hier geen berichten sturen';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Je kunt hier geen links insluiten';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Je kunt hier geen bestanden bijvoegen';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Berichten versturen is uitgeschakeld in deze community';

  @override
  String get forwardDestinationTimedOut =>
      'Je hebt een timeout in deze community';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Slowmode - wacht $remaining';
  }

  @override
  String get chatMessageCopyText => 'Bericht kopiëren';

  @override
  String get chatMessageCopyEmbedText => 'Kopieer ingesloten tekst';

  @override
  String get chatMessageTranslate => 'Vertalen';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Vertaald vanuit $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Bekijk origineel';

  @override
  String get chatMessageSeeTranslation => 'Zie vertaling';

  @override
  String get chatMessageTranslating => 'Vertalen…';

  @override
  String get chatMessageTranslateFailed => 'Kon dit bericht niet vertalen.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Vertalen is niet beschikbaar op dit apparaat.';

  @override
  String get chatMessageSpeak => 'Bericht voorlezen';

  @override
  String get chatMessageStopSpeaking => 'Voorlezen stoppen';

  @override
  String get chatMessagePin => 'Bericht vastzetten';

  @override
  String get chatMessageUnpin => 'Bericht losmaken';

  @override
  String get chatMessageUnpinIt => 'Losmaken';

  @override
  String get chatMessageBookmark => 'Bericht opslaan';

  @override
  String get chatMessageRemoveBookmark =>
      'Verwijderen uit opgeslagen berichten';

  @override
  String get chatMessageMarkAsUnread => 'Markeren als ongelezen';

  @override
  String get chatMessageCopyMessageLink => 'Link van bericht kopiëren';

  @override
  String get chatMessageOpenLink => 'Link openen';

  @override
  String get chatMessageCopyLink => 'Link kopiëren';

  @override
  String get chatMessageCopyMessageId => 'Bericht-ID kopiëren';

  @override
  String get chatMessageViewReactions => 'Reacties bekijken';

  @override
  String get chatMessageRemoveAllReactions => 'Alle reacties verwijderen';

  @override
  String get chatMessageDebug => 'Bericht debuggen';

  @override
  String get messageAlertNote => 'Notitie';

  @override
  String get messageAlertTip => 'Tip';

  @override
  String get messageAlertImportant => 'Belangrijk';

  @override
  String get messageAlertWarning => 'Waarschuwing';

  @override
  String get messageAlertCaution => 'Let op';

  @override
  String get chatMessageDebugSheetTitle => 'Bericht debuggen';

  @override
  String get chatMessageDebugCopyJson => 'Kopieer JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'Bericht-JSON gekopieerd naar klembord';

  @override
  String get chatReactionsSheetTitle => 'Reacties';

  @override
  String get chatReactionsSheetEmpty => 'Nog niemand heeft hiermee gereageerd.';

  @override
  String get chatReactionAddFailed => 'Reactie toevoegen mislukt';

  @override
  String get chatReactionRemoveFailed => 'Reactie verwijderen mislukt';

  @override
  String get chatMessageReport => 'Bericht melden';

  @override
  String get reportFlowTitleMessage => 'Bericht melden';

  @override
  String get reportFlowTitleUserProfile => 'Profiel melden';

  @override
  String get reportFlowTitleCommunity => 'Community melden';

  @override
  String get reportFlowSummaryTitle => 'Controleer je melding';

  @override
  String get reportFlowSummarySubtitle =>
      'Controleer of dit klopt voordat je het verstuurt.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Meld alleen iets waarvan je oprecht denkt dat het de regels overtreedt. Misbruik van meldingen gaat in tegen onze $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'communityrichtlijnen';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Meld alleen iets waarvan je oprecht denkt dat het de regels overtreedt, en stuur niet twee keer dezelfde melding.';

  @override
  String get reportFlowSelectedMessage => 'Bericht dat je meldt';

  @override
  String get reportFlowSelectedPerson => 'Persoon die je meldt';

  @override
  String get reportFlowSelectedCommunity => 'Community die je meldt';

  @override
  String get reportFlowReportCategory => 'Je antwoorden';

  @override
  String get reportFlowSubmit => 'Melding verzenden';

  @override
  String get reportFlowBack => 'Terug';

  @override
  String get reportFlowNext => 'Volgende';

  @override
  String get reportFlowDone => 'Klaar';

  @override
  String get reportFlowThankYouTitle => 'Melding verzonden';

  @override
  String get reportFlowThankYouNoReportTitle => 'Bedankt dat je dit aankaart';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Het veiligheidsteam van $productName bekijkt je melding. We maken niet bekend dat de melding van jou komt.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'De beheerders van deze instantie bekijken je melding. We maken niet bekend dat de melding van jou komt.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Bedankt dat je het ons laat weten. Dit is op zichzelf geen overtreding van onze regels, dus we hebben geen melding verstuurd. Als het op iemand gericht is of scheldwoorden bevat, meld het dan opnieuw en kies “Beledigende of schadelijke inhoud”.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Bedankt dat je het ons laat weten. Dit is op zichzelf geen overtreding van onze regels, dus we hebben geen melding verstuurd.';

  @override
  String get reportFlowMoreYouCanDo => 'Je opties';

  @override
  String reportFlowBlockName(String name) {
    return '$name blokkeren';
  }

  @override
  String get reportFlowBlockDescription =>
      'Verbergt de berichten van deze persoon en voorkomt dat diegene je berichten stuurt';

  @override
  String get reportFlowBlockButton => 'Blokkeren';

  @override
  String get reportFlowBlockedButton => 'Geblokkeerd';

  @override
  String get reportFlowUrgentBanner =>
      'Als iemand in direct gevaar is, neem dan eerst contact op met de lokale hulpdiensten.';

  @override
  String get reportFlowLoadFailed => 'Kon het meldingsformulier niet laden.';

  @override
  String get reportFlowTryAgain => 'Opnieuw proberen';

  @override
  String get reportFlowOutdated =>
      'Het meldingsformulier is gewijzigd. Begin opnieuw.';

  @override
  String get reportFlowAlreadyReported => 'Je hebt dit bericht al gemeld.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Je hebt dit profiel vandaag al gemeld.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Je hebt deze community al gemeld.';

  @override
  String get reportFlowRateLimited =>
      'Je stuurt te snel meldingen. Probeer het later opnieuw.';

  @override
  String get reportFlowSubmitFailed =>
      'Je melding is niet verzonden. Probeer het opnieuw.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Voltooi de registratie van je account en verifieer je e-mailadres om meldingen te versturen.';

  @override
  String get chatMessageSuppressEmbeds => 'Ingesloten inhoud verbergen';

  @override
  String get chatMessageUnsuppressEmbeds => 'Ingesloten inhoud weergeven';

  @override
  String get chatMessageDelete => 'Bericht verwijderen';

  @override
  String get chatMessageDeleteConfirmTitle => 'Bericht verwijderen';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Weet je zeker dat je dit bericht wilt verwijderen?';

  @override
  String get chatMessageDeleteAttachment => 'Bijlage verwijderen';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Weet je zeker dat je deze bijlage wilt verwijderen?';

  @override
  String get chatMessageEditAttachmentAltText => 'Alternatieve tekst bewerken';

  @override
  String get chatMessageMore => 'Meer';

  @override
  String get chatEditingMessage => 'Bericht bewerken';

  @override
  String get chatReplyOriginalDeleted => 'Oorspronkelijk bericht is verwijderd';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Oorspronkelijk bericht kon niet worden geladen';

  @override
  String get chatReplyAttachedMedia => 'Bericht bevat bijgevoegde media';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geblokkeerde berichten',
      one: '$count geblokkeerd bericht',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potentiële spammer-berichten',
      one: '$count potentiële spammer-bericht',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Antwoord verborgen omdat de oorspronkelijke auteur is geblokkeerd.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Antwoord verborgen omdat de oorspronkelijke auteur is gemarkeerd als spammer.';

  @override
  String get devMarkAsSpamLocally => 'Lokaal als spam markeren';

  @override
  String get devIgnoreSpamFlag => 'Spammarkering negeren';

  @override
  String get chatMessagesLoadError => 'Berichten konden niet worden geladen.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Berichten konden niet worden geladen';

  @override
  String get chatReplyMentionOverrideTitle => 'Vermeldingsvoorkeur aanpassen?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname wil graag een @vermelding ontvangen bij antwoorden. Toch verzenden zonder vermelding?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname geeft de voorkeur aan antwoorden zonder @vermelding. Toch verzenden met vermelding?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Voorkeur negeren';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Klik om het pingen van de gebruiker op wie je reageert uit te schakelen.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Klik om het pingen van de gebruiker op wie je reageert in te schakelen.';

  @override
  String get chatReplyMentionAccessibilityLabel =>
      'Genoemde gebruiker heeft gereageerd';

  @override
  String get chatReplyMentionOn => 'AAN';

  @override
  String get chatReplyMentionOff => 'UIT';

  @override
  String chatReplyingTo(String authorName) {
    return 'Antwoord op $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Doorgestuurd vanuit $source';
  }

  @override
  String get chatForwardedLabel => 'Doorgestuurd';

  @override
  String get chatForwardedFromLabel => 'Doorgestuurd vanuit';

  @override
  String get chatReplyCancel => 'Antwoord annuleren';

  @override
  String get chatEditMessageHint => 'Bericht bewerken';

  @override
  String get chatEditNoChanges => 'Geen wijzigingen om op te slaan';

  @override
  String get chatEditFailed => 'Je bericht is niet bijgewerkt';

  @override
  String get chatEditFailedEditAgain => 'Opnieuw bewerken';

  @override
  String get chatChannelNotReady =>
      'Dit kanaal is nog niet gereed. Probeer het later opnieuw.';

  @override
  String get chatMessageEdited => '(bewerkt)';

  @override
  String get chatMessageSilent => 'Dit was een @silent-bericht.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Vandaag om $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Gisteren om $time';
  }

  @override
  String get mediaViewerImagePreview => 'Afbeeldingsvoorbeeld';

  @override
  String get mediaViewerClose => 'Mediaviewer sluiten';

  @override
  String get mediaViewerOpenInBrowser => 'Openen in browser';

  @override
  String get mediaViewerOptions => 'Mediaopties';

  @override
  String get mediaViewerCopyLink => 'Link kopiëren';

  @override
  String get mediaViewerForward => 'Doorsturen';

  @override
  String get mediaViewerZoomIn => 'Inzoomen';

  @override
  String get mediaViewerZoomOut => 'Uitzoomen';

  @override
  String get mediaViewerPreviousAttachment => 'Vorige bijlage';

  @override
  String get mediaViewerNextAttachment => 'Volgende bijlage';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Bijlage $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Sluiten';

  @override
  String get videoPlayerPlay => 'Afspelen';

  @override
  String get videoPlayerPause => 'Pauzeren';

  @override
  String get videoPlayerVolume => 'Volume';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Afspeelsnelheid ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Volledig scherm';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Videobedieningselementen in-/uitschakelen';

  @override
  String get chatAttachmentVideoMute => 'Video dempen';

  @override
  String get chatAttachmentVideoUnmute => 'Video dempen opheffen';

  @override
  String get chatAttachmentVideoPlay => 'Video afspelen';

  @override
  String get chatAttachmentVideoPause => 'Video pauzeren';

  @override
  String get chatAttachmentVideoProgress => 'Videovoortgang';

  @override
  String get chatVideoPlaybackFailed =>
      'Deze video kon niet worden afgespeeld.';

  @override
  String get chatImageCouldNotLoad =>
      'Deze afbeelding kon niet worden geladen.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Breng gebruikers met deze rol die toestemming hebben om dit kanaal te bekijken op de hoogte.';

  @override
  String get composerAutocompleteSuggestions => 'Suggesties';

  @override
  String get composerAutocompleteCommandsHeading => 'Opdrachten';

  @override
  String get composerAutocompleteChoicesHeading => 'Keuzes';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Optionele argumenten';

  @override
  String get composerAutocompleteMediaHeading => 'Media';

  @override
  String get composerAutocompleteStickersHeading => 'Stickers';

  @override
  String get composerAutocompleteEmojisHeading => 'Emoji\'s';

  @override
  String get composerAutocompleteGifsHeading => 'GIF\'s';

  @override
  String get composerAutocompleteNoGifs => 'Geen GIF\'s gevonden';

  @override
  String get composerCommandShrugDescription =>
      'Voegt ¯\\_(ツ)_/¯ toe aan je bericht.';

  @override
  String get composerCommandTableflipDescription =>
      'Voegt (╯°□°)╯︵ ┻━┻ toe aan je bericht.';

  @override
  String get composerCommandUnflipDescription =>
      'Voegt ┬─┬ ノ( ゜-゜ノ) toe aan je bericht.';

  @override
  String get composerCommandMeDescription =>
      'Stuur een actiebericht (wordt cursief weergegeven).';

  @override
  String get composerCommandSpoilerDescription =>
      'Verstuur een spoilerbericht (plaatst de tekst tussen spoilertags).';

  @override
  String get composerCommandTtsDescription =>
      'Stuur een tekst-naar-spraakbericht.';

  @override
  String get composerCommandNickDescription =>
      'Wijzig je bijnaam in deze community.';

  @override
  String get composerCommandKickDescription =>
      'Verwijder een lid uit deze community.';

  @override
  String get composerCommandBanDescription =>
      'Verban een lid uit deze community.';

  @override
  String get composerCommandMsgDescription =>
      'Stuur een direct bericht naar een gebruiker.';

  @override
  String get composerCommandSavedDescription =>
      'Stuur een opgeslagen media-item.';

  @override
  String get composerCommandStickerDescription => 'Sticker verzenden.';

  @override
  String get composerCommandGifDescription => 'Zoek en verstuur een GIF.';

  @override
  String get composerCommandMemberOption =>
      'Het lid waarop de actie wordt uitgevoerd.';

  @override
  String get composerCommandReasonOption => 'Reden (optioneel).';

  @override
  String get composerCommandMessageOption => 'Het bericht om te verzenden.';

  @override
  String get composerCommandQueryOption => 'Waar je naar wilt zoeken.';

  @override
  String get composerCommandNicknameOption =>
      'Je nieuwe bijnaam, of laat leeg om deze te resetten.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Hoeveel van de recente berichtgeschiedenis van het lid moet worden verwijderd.';

  @override
  String get composerCommandDeleteMessagesNone => 'Geen berichten verwijderen';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Vorige $count dagen';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Afgelopen 24 uur';

  @override
  String get composerCommandOptionRequired =>
      'Deze optie is vereist. Geef een waarde op.';

  @override
  String get composerCommandClear => 'Opdracht wissen';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Je hebt je bijnaam in deze community gewijzigd van **$previousNickname** naar **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Onbekende gebruiker';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Bericht naar **$username** kon niet worden verzonden. Mogelijk hebben ze DM\'s uitgeschakeld of ben je geblokkeerd.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count meer';
  }

  @override
  String get addGuildModalTitle => 'Community toevoegen';

  @override
  String get addGuildModalLandingDescription =>
      'Maak een nieuwe community of word lid van een bestaande.';

  @override
  String get addGuildCreateCommunity => 'Community aanmaken';

  @override
  String get addGuildJoinCommunity => 'Word lid van community';

  @override
  String get addGuildImportDiscordTemplate => 'Discord-sjabloon importeren';

  @override
  String get addGuildJoinTitle => 'Word lid van een community';

  @override
  String get addGuildJoinDescription =>
      'Voer de uitnodigingslink in om deel te nemen aan een community.';

  @override
  String get addGuildInviteLinkLabel => 'Uitnodigingslink';

  @override
  String get addGuildJoinSubmit => 'Word lid van community';

  @override
  String get addGuildInviteInvalid =>
      'Deze uitnodiging is ongeldig of verlopen.';

  @override
  String get addGuildCreateTitle => 'Community aanmaken';

  @override
  String get addGuildCreateDescription =>
      'Maak een community om met je vrienden te chatten.';

  @override
  String get addGuildCreateNameLabel => 'Naam community';

  @override
  String get addGuildCreateSubmit => 'Community aanmaken';

  @override
  String get addGuildCreateFailed =>
      'Community kon niet worden aangemaakt. Probeer het opnieuw.';

  @override
  String get addGuildCreateClaimTitle =>
      'Voltooi de registratie van je account';

  @override
  String get addGuildCreateClaimDescription =>
      'Je moet de registratie van je account voltooien voordat je een community kunt aanmaken.';

  @override
  String get addGuildCreateVerifyTitle => 'Verifieer je e-mailadres';

  @override
  String get addGuildCreateVerifyDescription =>
      'Je moet je e-mailadres verifiëren voordat je een community kunt aanmaken.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Geanimeerde pictogrammen worden niet ondersteund bij het maken van een nieuwe community. Gebruik een statische afbeelding.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Door een community aan te maken, ga je akkoord met het volgen en naleven van de ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Communityrichtlijnen van $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Dit exemplaar is een enkele community, dus er kunnen geen extra communities worden aangemaakt.';

  @override
  String get addGuildCreateChangeIcon => 'Pictogram wijzigen';

  @override
  String get addGuildCreateIconLabel => 'Communitypictogram';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Max. 10 MB. Aanbevolen: 512×512px';

  @override
  String get addGuildImportDescription =>
      'Plak een Discord-sjablon URL om de structuur ervan te importeren in een nieuwe community.';

  @override
  String get addGuildImportUrlLabel => 'Sjabloon-URL';

  @override
  String get addGuildImportUrlInvalid =>
      'Voer een geldige Discord-sjablon URL of code in.';

  @override
  String get addGuildImportFetchFailed =>
      'Kon de communitysjabloon niet ophalen. Het sjabloon bestaat mogelijk niet of de externe service is onbereikbaar.';

  @override
  String get addGuildImportInvalidResponse =>
      'Dit lijkt geen geldige sjabloonreactie te zijn.';

  @override
  String get addGuildImportTemplateLabel => 'Sjabloon';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount tekst, $voiceChannelCount spraak, $categoryCount categorieën, $roleCount rollen';
  }

  @override
  String get addGuildImportRemoveIcon => 'Pictogram verwijderen';

  @override
  String get addGuildImportTemplateInvalid =>
      'De community-sjabloongegevens zijn ongeldig of onjuist geformatteerd.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Alle reacties verwijderen';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Weet je zeker dat je alle reacties van dit bericht wilt verwijderen?';

  @override
  String get chatMessagePinConfirm => 'Vastzetten';

  @override
  String get chatMessagePinConfirmDescription =>
      'Zet dit bericht vast in het kanaal zodat iedereen het kan zien.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Bericht losmaken';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Deze pin terug in de tijd sturen?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username heeft $messageLink vastgepind in dit kanaal. Bekijk $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'een bericht';

  @override
  String get systemPinMessageAllPinsLink => 'al je vastgezette berichten';

  @override
  String get channelPinsEmptyTitle => 'Geen vastgezette berichten';

  @override
  String get channelPinsEmptyDescription =>
      'Vastgezette berichten verschijnen hier.';

  @override
  String get channelDetailsFallbackTitle => 'Details';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Groeps-DM · $count leden';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Gesprek met $name sluiten?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Groep verlaten $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Kanaalinstellingen';

  @override
  String get channelDetailsGroupSettingsTitle => 'Groepsinstellingen';

  @override
  String get channelDetailsDmSettingsTitle => 'DM-instellingen';

  @override
  String get channelDetailsInvitePeople => 'Mensen uitnodigen';

  @override
  String get channelDetailsCopyLink => 'Link kopiëren';

  @override
  String get channelMenuCopyChannelLink => 'Kanaallink kopiëren';

  @override
  String get channelMenuCopyRedirectLink => 'Kopieer doorstuurlink';

  @override
  String get channelDetailsAddFriendsToGroup => 'Vrienden toevoegen aan groep';

  @override
  String get channelDetailsGroupInvites => 'Groepsuitnodigingen';

  @override
  String get channelDetailsEditChannel => 'Kanaal bewerken';

  @override
  String get channelDetailsDeleteChannel => 'Kanaal verwijderen';

  @override
  String get channelSettingsEditCategory => 'Categorie bewerken';

  @override
  String get channelSettingsTabOverview => 'Overzicht';

  @override
  String get channelSettingsTabPermissions => 'Machtigingen';

  @override
  String get channelSettingsTabInvites => 'Uitnodigingen';

  @override
  String get channelSettingsTabWebhooks => 'Webhooks';

  @override
  String get channelSettingsDeleteChannel => 'Kanaal verwijderen';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Weet je zeker dat je $channelName wilt verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Weet je zeker dat je $categoryName wilt verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Categorie verwijderen';

  @override
  String get channelSettingsChannelUpdated => 'Kanaal bijgewerkt';

  @override
  String get channelSettingsChannelName => 'Kanaalnaam';

  @override
  String get channelSettingsCategoryName => 'Categorienaam';

  @override
  String get channelSettingsMyCategory => 'Mijn categorie';

  @override
  String get categoryExpandCategory => 'Categorie uitvouwen';

  @override
  String get categoryCollapseCategory => 'Categorie inklappen';

  @override
  String get categoryExpandAllCategories => 'Alle categorieën uitvouwen';

  @override
  String get categoryCollapseAllCategories => 'Alle categorieën inklappen';

  @override
  String get categoryMuteCategory => 'Categorie dempen';

  @override
  String get categoryUnmuteCategory => 'Dempen van categorie opheffen';

  @override
  String get categoryCopyCategoryId => 'Categorie-ID kopiëren';

  @override
  String get categoryIdCopied => 'Categorie-ID gekopieerd';

  @override
  String get channelSettingsChannelNamePlaceholder => 'algemeen';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://voorbeeld.nl';

  @override
  String get channelSettingsTopic => 'Onderwerp';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Voeg een onderwerp toe aan dit kanaal';

  @override
  String get channelSettingsInsertEmoji => 'Emoji invoegen';

  @override
  String get channelSettingsTopicTooLongTitle => 'Kanaalonderwerp is te lang.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Kort het onderwerp in en probeer het opnieuw.';

  @override
  String get channelSettingsSlowmode => 'Slowmodus';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Wachttijd tussen berichten. \"$bypassSlowmodePermissionLabel\" kan dit omzeilen.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Uit';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds seconden';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes minuten';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours uur';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute minuut';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour uur';
  }

  @override
  String get channelSettingsVoiceQuality => 'Spraakkwaliteit';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Hogere bitrate = betere kwaliteit en hoger bandbreedtegebruik.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Deelnemerslimiet';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Maximum leden dat tegelijk kan deelnemen. 0 betekent onbeperkt.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deelnemers',
      one: '$count deelnemer',
      zero: '∞ Geen limiet',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Verbindingslimiet';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Maximum aantal actieve verbindingen dat een lid in dit kanaal kan hebben.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verbindingen',
      one: '$count verbinding',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Spraakregio';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Selecteer een spraakregio voor dit kanaal. Automatisch gebruikt de dichtstbijzijnde regio.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatisch';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Spraakregio\'s konden niet worden geladen';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Probeer het over een ogenblik opnieuw.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Overschrijf de instelling van het $scopeLevel-niveau voor dit kanaal. Inhoud voor volwassenen wordt achter een poort getoond voordat je toegang krijgt.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Overnemen';

  @override
  String get channelSettingsMatureContentOn => 'Aan';

  @override
  String get channelSettingsMatureContentOff => 'Uit';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Markeer dit kanaal voor volwassen content.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Laat dit kanaal onbeperkt toe voor volwassen content.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Overgenomen van $inheritedSourceLabel: aan';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Overgenomen van $inheritedSourceLabel: uit';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Categorie';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Community';

  @override
  String get channelSettingsContentWarningToggle =>
      'Toon een inhoudswaarschuwing in dit kanaal';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Toont een toestemmingsprompt voordat deze kanaal wordt betreden.';

  @override
  String get channelSettingsContentWarningText =>
      'Aangepaste waarschuwingstekst';

  @override
  String get channelSettingsContentWarningDefault =>
      'Dit bevat gevoelige inhoud.';

  @override
  String get channelSettingsUnknownRole => 'Onbekende rol';

  @override
  String get channelSettingsUnknownUser => 'Onbekende gebruiker';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Aangepaste toegangsrechten';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Toegang bewerken voor $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Terug naar aangepaste toegangsrechten';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Basisrechten voor dit kanaal configureren';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Aangepaste toegangsrechten voor deze rol configureren';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Aangepaste toegangsrechten voor dit lid configureren';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'Machtigingen zoeken…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Kanaaltoegang bijgewerkt';

  @override
  String get channelSettingsPermissionsTitle => 'Toegangscontrole';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Dit kanaal is gesynchroniseerd met de bovenliggende categorie ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Dit kanaal is niet gesynchroniseerd met de bovenliggende categorie ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Synchroniseren met categorie';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanaal gesynchroniseerd met bovenliggende categorie';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Aangepaste toegangsrechten toevoegen';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Zoek rollen of leden…';

  @override
  String get channelSettingsDeleteInvite => 'Uitnodiging verwijderen';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Deze uitnodiging verwijderen? Kan niet ongedaan worden gemaakt.';

  @override
  String get channelSettingsCopyInviteCode => 'Uitnodigingscode kopiëren';

  @override
  String get channelSettingsCopyInviteUrl => 'Uitnodigings-URL kopiëren';

  @override
  String get channelSettingsWebhookCreated => 'Webhook aangemaakt';

  @override
  String get channelSettingsWebhookCreateFailed => 'Webhook maken mislukt';

  @override
  String get channelSettingsCreateWebhook => 'Webhook maken';

  @override
  String get channelSettingsInvitesDescription =>
      'Beheer uitnodigingslinks voor dit kanaal.';

  @override
  String get channelSettingsInvitesCreate => 'Uitnodiging maken';

  @override
  String get channelSettingsInvitesEmpty => 'Geen uitnodigingslinks';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Dit kanaal heeft nog geen uitnodigingslinks. Maak er een aan om mensen uit te nodigen voor dit kanaal.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Er is een fout opgetreden bij het laden van de uitnodigingslinks voor dit kanaal. Probeer het opnieuw.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Beheer inkomende webhooks die berichten in dit kanaal kunnen plaatsen.';

  @override
  String get channelSettingsWebhooksEmpty => 'Geen webhooks';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Er zijn geen webhooks ingesteld voor dit kanaal. Maak een webhook aan om externe apps berichten te laten plaatsen.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Dit kanaal ondersteunt geen webhooks.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Je hebt de \"$permission\"-permissie nodig om webhooks voor dit kanaal te bekijken en te bewerken.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => 'Webhooks laden mislukt';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Er is een fout opgetreden bij het laden van de webhooks voor dit kanaal. Probeer het opnieuw.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Gemaakt door $creator op $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Afbeelding uploaden';

  @override
  String get channelSettingsWebhooksRemove => 'Verwijderen';

  @override
  String get channelSettingsWebhooksName => 'Naam';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Naam webhook';

  @override
  String get channelSettingsWebhooksChannel => 'Kanaal';

  @override
  String get channelSettingsWebhooksUrl => 'Webhook-URL';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Webhook-URL kopiëren';

  @override
  String get channelSettingsWebhooksDelete => 'Webhook verwijderen';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Webhook kon niet worden verwijderd';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Webhook verwijderen? Dit kan niet ongedaan worden gemaakt.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Probeer het over een ogenblik opnieuw.';

  @override
  String get channelMenuOpenChat => 'Chat openen';

  @override
  String get channelMenuDuplicateChannel => 'Kanaal dupliceren';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Het nieuwe kanaal krijgt dezelfde machtigingen als $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Het nieuwe spraakkanaal krijgt dezelfde machtigingen, gebruikerslimiet en bitrate als $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Verplaatsen naar categorie';

  @override
  String get channelMenuNoCategory => 'Geen categorie';

  @override
  String get channelMoveCategoryFullTitle => 'Categorie vol';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Deze categorie bevat al het maximum aantal van $maxChannelsPerCategory kanalen.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Status van akkoord voor inhoud voor volwassenen resetten';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Je berichten in dit kanaal verwijderen?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Hiermee worden alle berichten die je ooit in dit kanaal hebt verzonden, permanent verwijderd. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Mijn berichten verwijderen';

  @override
  String get channelMenuDeletedYourMessages => 'Je berichten zijn verwijderd';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Je berichten konden niet worden verwijderd';

  @override
  String get channelDetailsSystemMessage => 'Systeembericht';

  @override
  String get channelDetailsTextChannel => 'Tekstkanaal';

  @override
  String get channelDetailsVoiceChannel => 'Spraakkanaal';

  @override
  String get channelDetailsCategory => 'Categorie';

  @override
  String get channelDetailsLinkChannel => 'Kanaal koppelen';

  @override
  String get channelDetailsGenericChannel => 'Kanaal';

  @override
  String get channelDetailsMutedConversation => 'Gesprek gedempt';

  @override
  String get channelDetailsUnmutedConversation => 'Gesprek gedempt';

  @override
  String get channelDetailsMutedChannel => 'Kanaal gedempt';

  @override
  String get channelDetailsUnmutedChannel => 'Kanaal gedempt';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Meldingsinstellingen bijgewerkt';

  @override
  String get channelDetailsTabMembers => 'Leden';

  @override
  String get channelDetailsTabPins => 'Vastgezet';

  @override
  String get channelDetailsActionMute => 'Dempen';

  @override
  String get channelDetailsActionUnmute => 'Dempen opheffen';

  @override
  String get channelDetailsActionSearch => 'Zoeken';

  @override
  String get channelDetailsActionMore => 'Meer';

  @override
  String get channelDetailsMembersEmptyTitle => 'Geen leden om te tonen';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Leden verschijnen hier zodra de communitygegevens zijn geladen.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Je kunt de leden niet bekijken';

  @override
  String get memberListPermissionDeniedBody =>
      'Je kunt de leden van dit kanaal in deze community niet bekijken';

  @override
  String get memberListUnavailableTitle => 'Ledenlijst niet beschikbaar';

  @override
  String get memberListUnavailableBody =>
      'Ledenlijsten zijn tijdelijk niet beschikbaar in deze community';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Pins konden niet worden geladen';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Leden met de machtiging \"Berichten vastmaken\" kunnen berichten vastmaken zodat iedereen ze kan zien.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Je kunt berichten in dit gesprek vastmaken zodat iedereen ze kan zien.';

  @override
  String get channelDetailsPinsEndReached => 'Je hebt het einde bereikt';

  @override
  String get channelHeaderPinnedMessages => 'Vastgezette berichten';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Vastgezette berichten, ongelezen';

  @override
  String get channelHeaderMemberList => 'Ledenlijst';

  @override
  String get channelHeaderInbox => 'Inbox';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Meldingsinstellingen, gedempt';

  @override
  String get channelHeaderOpenDetails => 'Kanaaldetails openen';

  @override
  String get channelDetailsSearchTitle => 'Zoeken';

  @override
  String get channelDetailsSearchHint => 'Berichten zoeken';

  @override
  String get channelDetailsSearchFilterFrom => 'Van';

  @override
  String get channelDetailsSearchFilterHas => 'Heeft';

  @override
  String get channelDetailsSearchFilterIn => 'In';

  @override
  String get channelDetailsSearchFilterMentions => 'Vermeldingen';

  @override
  String get channelDetailsSearchFilterMore => 'Meer';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Actief';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count kanalen';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count gebruikers';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Gebruiker';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Filteren op kanaal';

  @override
  String get channelDetailsSearchChannelsHint => 'Kanalen zoeken';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Geen kanalen gevonden';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Vastgezet';

  @override
  String get channelDetailsSearchPinnedTrue => 'Alleen vastgepind';

  @override
  String get channelDetailsSearchPinnedFalse => 'Exclusief vastgepind';

  @override
  String get channelDetailsSearchClearFilter => 'Wissen';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Auteurstype';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Datum';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Datummodus';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Kies een datum';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Link hostnaam';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Bestandsnaam bevat';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Bestandsextensie';

  @override
  String get channelDetailsSearchContentPoll => 'Peiling';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Berichten met een peiling';

  @override
  String get channelDetailsSearchContentForward => 'Doorsturen';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Doorgestuurde berichten';

  @override
  String get channelDetailsSearchFilterSort => 'Sorteren';

  @override
  String get channelHeaderSearchFiltersTitle => 'Zoekfilters';

  @override
  String get channelHeaderSearchRecentTitle => 'Recente zoekopdrachten';

  @override
  String get channelHeaderSearchUsersTitle => 'Gebruikers';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanalen';

  @override
  String get channelHeaderSearchValuesTitle => 'Waarden';

  @override
  String get channelHeaderSearchDatesTitle => 'Datums';

  @override
  String get channelHeaderSearchDefaultBadge => 'Standaard';

  @override
  String get channelHeaderSearchClearHistory => 'Wissen';

  @override
  String get channelSearchRemoveRecent =>
      'Verwijderen uit recente zoekopdrachten';

  @override
  String get channelSearchFiltersButton => 'Filters';

  @override
  String get channelSearchFilterMenuTitle => 'Resultaten filteren';

  @override
  String get channelSearchFilterFromLabel => 'Van een bepaalde persoon';

  @override
  String get channelSearchFilterMentionsLabel =>
      'Vermeldt een bepaalde persoon';

  @override
  String get channelSearchFilterHasLabel => 'Bevat een link, bestand of embed';

  @override
  String get channelSearchFilterInLabel => 'In een bepaald kanaal';

  @override
  String get channelSearchFilterDuringLabel => 'Verstuurd op een datum';

  @override
  String get channelSearchFilterBeforeLabel => 'Verstuurd vóór een datum';

  @override
  String get channelSearchFilterAfterLabel => 'Verstuurd na een datum';

  @override
  String get channelSearchFilterPinnedLabel => 'Vastgezet of niet vastgezet';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Op type auteur';

  @override
  String get channelSearchDateToday => 'Vandaag';

  @override
  String get channelSearchDateYesterday => 'Gisteren';

  @override
  String get channelSearchTabMessages => 'Berichten';

  @override
  String get channelSearchTabImages => 'Afbeeldingen';

  @override
  String get channelSearchTabPins => 'Vastgezet';

  @override
  String get channelSearchTabLinks => 'Links';

  @override
  String get channelSearchTabFiles => 'Bestanden';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'een gebruiker';

  @override
  String get channelHeaderSearchFilterDescMentions => 'een gebruiker';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'link, embed, afbeelding, video, geluid, bestand, sticker, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'een datum of datumbereik';

  @override
  String get channelHeaderSearchFilterDescOn => 'een datum of datumbereik';

  @override
  String get channelHeaderSearchFilterDescDuring => 'een datum of datumbereik';

  @override
  String get channelHeaderSearchFilterDescAfter => 'een datum of datumbereik';

  @override
  String get channelHeaderSearchFilterDescIn => 'een kanaal';

  @override
  String get channelHeaderSearchFilterDescPinned => 'waar of niet waar';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'gebruiker, bot of webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'een hostnaam, bijv. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'onderdeel van een bestandsnaam van een bijlage';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'een bestandsextensie, bijv. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'tijdstempel of relevantie';

  @override
  String get channelHeaderSearchFilterDescOrder => 'oplopend of aflopend';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString resultaten',
      one: '$countString result',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filteren op gebruiker';

  @override
  String get channelDetailsSearchFilterByContent => 'Filteren op inhoud';

  @override
  String get channelDetailsSearchSortBy => 'Resultaten sorteren op';

  @override
  String get channelDetailsSearchIn => 'Zoeken in';

  @override
  String get channelDetailsSearchEmptyTitle => 'Zoek in dit gesprek';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Voer tekst, een auteur of een filter in om berichten te zoeken.';

  @override
  String get channelDetailsSearchIndexingTitle =>
      'Berichten worden geïndexeerd';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Probeer het later opnieuw zodra de zoekfunctie klaar is met het indexeren van dit bereik.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Geen resultaten';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Probeer andere zoektermen of filters.';

  @override
  String get channelDetailsMembersOnline => 'Online';

  @override
  String get channelDetailsMembersOffline => 'Offline';

  @override
  String get channelDetailsMemberYou => 'Jij';

  @override
  String get channelDetailsSearchUsersHint => 'Gebruikers zoeken';

  @override
  String get channelDetailsSearchUsersTypeToSearch => 'Typ om leden te zoeken';

  @override
  String get channelDetailsSearchUsersEmpty => 'Geen gebruikers gevonden';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Geen gebruikers beschikbaar';

  @override
  String get channelDetailsDone => 'Klaar';

  @override
  String get channelDetailsHasFilterPrompt => 'Toon berichten die bevatten:';

  @override
  String get channelDetailsRetry => 'Opnieuw proberen';

  @override
  String get channelDetailsPinnedMessageTitle => 'Vastgezet bericht';

  @override
  String get channelDetailsSearchResultTitle => 'Zoekresultaat';

  @override
  String get channelDetailsJumpToMessage => 'Ga naar bericht';

  @override
  String get channelDetailsUnpinMessage => 'Bericht losmaken';

  @override
  String get channelDetailsCopyMessageLink => 'Link van bericht kopiëren';

  @override
  String get channelDetailsCopyMessageId => 'Bericht-ID kopiëren';

  @override
  String get channelDetailsMessageUnpinned => 'Bericht niet meer vastgezet';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Huidige community';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Huidige DM';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Alle communities';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'Alleen alle DM\'s';

  @override
  String get channelDetailsSearchScopeAllDms => 'Alle DM\'s';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Alleen geopende DM\'s';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Geopende DM\'s';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Alle DM\'s + communities';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Geopende DM\'s + communities';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Alleen zoeken in deze community';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Alleen zoeken in dit gesprek';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'In alle communities waar je lid van bent';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Alleen in alle DM\'s waar je ooit in hebt gezeten';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'In alle DM\'s waar je ooit in hebt gezeten';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'In al je openstaande privéberichten';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'In al je openstaande persoonlijke chats';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'In al je privéchats en alle communities waar je nu lid van bent';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'In al je openstaande privéberichten + alle communities waar je lid van bent';

  @override
  String get channelDetailsSearchSortNewest => 'Nieuwste eerst';

  @override
  String get channelDetailsSearchSortOldest => 'Oudste eerst';

  @override
  String get channelDetailsSearchSortRelevance => 'Meest relevant';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Toon nieuwste berichten eerst';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Toon oudste berichten eerst';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Toon meest relevante berichten eerst';

  @override
  String get channelDetailsSearchContentImage => 'Afbeelding uploaden';

  @override
  String get channelDetailsSearchContentVideo => 'Video uploaden';

  @override
  String get channelDetailsSearchContentAudio => 'Audio uploaden';

  @override
  String get channelDetailsSearchContentFile => 'Bestand uploaden';

  @override
  String get channelDetailsSearchContentLink => 'Link';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Linkvoorbeeld of ingesloten inhoud';

  @override
  String get channelDetailsSearchContentSticker => 'Sticker';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Alleen geüploade afbeeldingsbestanden';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Alleen geüploade videobestanden';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Alleen geüploade audiobestanden';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Elke geüploade bijlage';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'Getypte URL in het bericht';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Opgehaalde voorbeelden en ingesloten inhoud, geen uploads';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Sticker aan het bericht toegevoegd';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count typen';
  }

  @override
  String get personalNotesTitle => 'Persoonlijke notities';

  @override
  String get personalNotesSubtitle =>
      'Jouw privéruimte voor gedachten en herinneringen';

  @override
  String groupDmWelcome(String displayName) {
    return 'Welkom bij $displayName. Voeg vrienden toe om de groep op gang te brengen.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Groep bewerken';

  @override
  String get groupDmWelcomeAddFriends => 'Vrienden toevoegen aan groep';

  @override
  String get dmGroupInvites => 'Uitnodigingen';

  @override
  String get groupDmEditTitle => 'Groep bewerken';

  @override
  String get groupDmGroupName => 'Groepsnaam';

  @override
  String get groupDmMyGroup => 'Mijn groep';

  @override
  String get groupDmGroupNameMaxLength =>
      'Groepsnaam mag niet langer zijn dan 100 tekens';

  @override
  String get groupDmGroupIcon => 'Groepspictogram';

  @override
  String get groupDmUploadIcon => 'Pictogram uploaden';

  @override
  String get groupDmChangeIcon => 'Pictogram wijzigen';

  @override
  String get groupDmRemoveIcon => 'Pictogram verwijderen';

  @override
  String get groupDmUpdated => 'Groep bijgewerkt';

  @override
  String get groupDmUpdateFailed =>
      'Kon de groep niet bijwerken. Probeer het opnieuw.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Geanimeerde pictogrammen worden niet ondersteund. Gebruik een statische afbeelding.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Geanimeerde pictogrammen worden niet ondersteund';

  @override
  String get groupDmIconFileTooLargeTitle => 'Pictogrambestand is te groot';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Het pictogrambestand is te groot. Kies een bestand dat kleiner is dan $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat =>
      'Niet-ondersteund pictogramformaat';

  @override
  String get groupDmUnsupportedIconFormatBody =>
      'Niet-ondersteund bestandstype.';

  @override
  String get groupDmInvalidImage => 'Ongeldige afbeelding';

  @override
  String get groupDmInvalidImageBody =>
      'Deze afbeelding is ongeldig. Probeer een andere.';

  @override
  String get groupDmAddFriends => 'Toevoegen';

  @override
  String get groupDmOrSendInvite => 'of stuur een uitnodiging naar een vriend:';

  @override
  String get groupDmGenerateInviteLink => 'Uitnodigingslink genereren';

  @override
  String get groupDmCreateInvite => 'Maken';

  @override
  String get groupDmInviteExpires24Hours =>
      'Je uitnodiging verloopt over 24 uur';

  @override
  String get groupDmAddFriendFailed =>
      'Deze vriend kon niet aan de groep worden toegevoegd. Probeer het opnieuw.';

  @override
  String get groupDmGroupFull =>
      'Deze groep is vol. Verwijder iemand voordat je meer mensen toevoegt.';

  @override
  String get groupDmRateLimited =>
      'Je gaat te snel. Wacht even en probeer het opnieuw.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Kon geen uitnodigingslink genereren. Probeer het opnieuw.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Kon geen uitnodigingslink maken. Probeer het opnieuw.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Je hebt geen toestemming om een uitnodiging aan te maken in dit kanaal.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Deze community heeft de maximale hoeveelheid uitnodigingen bereikt.';

  @override
  String get groupDmCopyInviteFailed => 'Uitnodigingslink kopiëren mislukt';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Alleen de groepseigenaar kan uitnodigingen beheren.';

  @override
  String get groupDmNoInvitesCreated => 'Nog geen uitnodigingen aangemaakt';

  @override
  String get groupDmLoadingInvites => 'Uitnodigingen laden...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Uitnodigingen laden mislukt. Probeer het opnieuw.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Deze uitnodiging intrekken? Kan niet ongedaan worden gemaakt.';

  @override
  String get groupDmInviteRevoked => 'Uitnodiging ingetrokken';

  @override
  String get groupDmRemoveFromGroup => 'Uit groep verwijderen';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return '$userName uit de groep verwijderen?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Verwijderen';

  @override
  String get groupDmRemovedFromGroup => 'Uit groep verwijderd';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName zit nog in de groep. Probeer het zo opnieuw.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Gemaakt door $name. Vervalt over $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Dit is het begin van $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Stuur jezelf een bericht';

  @override
  String channelComposerHint(String channelName) {
    return 'Bericht naar #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Bericht aan @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Bericht naar $groupName';
  }

  @override
  String get groupDmComposerHint => 'Berichtengroep';

  @override
  String get composerHint => 'Bericht';

  @override
  String get composerOpenExpressionPicker => 'Open expressiekiezer';

  @override
  String get composerShowKeyboard => 'Toetsenbord tonen';

  @override
  String get composerCloseAttachmentPanel => 'Sluit bijlagekiezer';

  @override
  String get composerSendMessage => 'Bericht verzenden';

  @override
  String get chatAttachmentPanelPhotos => 'Foto\'s';

  @override
  String get chatAttachmentPanelFiles => 'Bestanden';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Toegang tot fotobibliotheek nodig';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Sta toegang tot de fotobibliotheek toe om recente foto\'s en video\'s te bekijken en bij te voegen.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Instellingen openen';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Hier zie je alleen de foto\'s en video\'s die je hebt gekozen om te delen.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Beheren';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', verzenden';

  @override
  String get messageAccessibilityFailedSuffix => ', kon niet worden verzonden';

  @override
  String get messageAccessibilityAttachmentSummary => 'een bijlage';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count bijlagen';
  }

  @override
  String get messageAccessibilityImageSummary => 'een afbeelding';

  @override
  String get messageAccessibilityVideoSummary => 'een video';

  @override
  String get messageAccessibilityAudioSummary => 'een audiobestand';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'sticker $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'bestand $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'een spoilerbijlage';

  @override
  String get messageAccessibilityEmbedSummary => 'een embed';

  @override
  String get messageAccessibilityEmptySummary => 'een bericht';

  @override
  String get personalNotesPrivateSpace => 'Jouw privéruimte';

  @override
  String get purgePersonalNotes => 'Persoonlijke notities opschonen';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Dit verwijdert permanent alle berichten en bijlagen in je persoonlijke notities. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get purgePersonalNotesConfirmButton => 'Leegmaken';

  @override
  String purgePersonalNotesSuccess(int count) {
    return '$count berichten uit persoonlijke notities verwijderd';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Persoonlijke notities waren al leeg';

  @override
  String get purgePersonalNotesFailed =>
      'Persoonlijke notities konden niet worden gewist';

  @override
  String get userSettingsGroupYourAccount => 'Je account';

  @override
  String get userSettingsGroupBilling => 'Facturering';

  @override
  String get userSettingsGroupApplication => 'App';

  @override
  String get userSettingsGroupDeveloper => 'Ontwikkelaar';

  @override
  String get userSettingsGroupStaffOnly => 'Alleen voor medewerkers';

  @override
  String get userSettingsSearchPlaceholder => 'Instellingen doorzoeken...';

  @override
  String get userSettingsSearchClear => 'Zoekopdracht wissen';

  @override
  String get userSettingsSearchNoResults => 'Geen instellingen gevonden';

  @override
  String get userSettingsCopyLinkToSection => 'Link naar onderdeel kopiëren';

  @override
  String get userSettingsCopyLinkToPage => 'Link naar pagina kopiëren';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Pagina van $productName';
  }

  @override
  String get userSettingsNavProfile => 'Profiel';

  @override
  String get userSettingsNavSecurityLogin => 'Beveiliging en aanmelding';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Cadeaus';

  @override
  String get giftSettingsClaimAccountTitle =>
      'Voltooi de registratie van je account';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Claim je account om Plutonium-cadeaucodes in te wisselen of te beheren.';

  @override
  String get giftSettingsRedeemTitle => 'Cadeau inwisselen';

  @override
  String get giftSettingsRedeemDescription =>
      'Voer een cadeauboncode in om Plutonium voor je account te verzilveren.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Cadeaucode invoeren…';

  @override
  String get giftSettingsRedeemButton => 'Inwisselen';

  @override
  String get giftSettingsRedeemSuccess =>
      'Cadeau succesvol ingewisseld. Veel plezier met je Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Gekochte cadeaus';

  @override
  String get giftSettingsPurchasedDescription =>
      'Beheer je gekochte Plutonium-cadeaucodes. Deel de cadeaulink met iemand speciaal of wissel hem zelf in!';

  @override
  String get giftSettingsEmptyTitle => 'Nog geen cadeaus';

  @override
  String get giftSettingsEmptyDescription =>
      'Koop een Plutonium-cadeau vanuit het tabblad Plutonium om te delen met vrienden.';

  @override
  String get giftSettingsGoToPlutonium => 'Ga naar Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Laden van cadeau-inventaris mislukt';

  @override
  String get giftSettingsLoadFailedDescription => 'Probeer het later opnieuw.';

  @override
  String get giftSettingsTryAgain => 'Opnieuw proberen';

  @override
  String get giftSettingsGiftUrl => 'Cadeau-URL';

  @override
  String get giftSettingsCopy => 'Kopiëren';

  @override
  String get giftSettingsCopied => 'Gekopieerd';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Gekocht op $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Ingelost $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Inwisseld door $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Dit cadeau is al ingewisseld';

  @override
  String get giftSettingsRedeemForYourself => 'Voor jezelf inwisselen';

  @override
  String get giftSettingsShareWithFriend => 'Delen met een vriend';

  @override
  String get premiumPlutoniumTagline =>
      'Ontgrendel hogere limieten en exclusieve functies, en steun tegelijkertijd een onafhankelijk communicatieplatform.';

  @override
  String get premiumPurchaseMode => 'Aankoopmodus';

  @override
  String get premiumForMe => 'Voor mij';

  @override
  String get premiumAsAGift => 'Als cadeau';

  @override
  String get premiumMonthly => 'Maandelijks';

  @override
  String get premiumYearly => 'Jaarlijks';

  @override
  String get premiumPerMonth => 'per maand';

  @override
  String get premiumPerYear => 'per jaar';

  @override
  String get premiumOneTimePurchase => 'eenmalige aankoop';

  @override
  String get premiumSave17 => 'Bespaar 17%';

  @override
  String get premiumUpgradeNow => 'Nu upgraden';

  @override
  String get premiumBuyGift => 'Cadeau kopen';

  @override
  String get premiumOneYearGift => 'Cadeau voor 1 jaar';

  @override
  String get premiumOneMonthGift => 'Cadeau van 1 maand';

  @override
  String get premiumScrollPrompt =>
      'Scroll omlaag om alle voordelen van Plutonium te bekijken';

  @override
  String get premiumFreeVsPlutonium => 'Gratis versus Plutonium';

  @override
  String get premiumFreeColumn => 'Gratis';

  @override
  String get premiumGiftSectionTitle => 'Plutonium cadeau geven';

  @override
  String get premiumGiftSectionDescription =>
      'Deel de Plutonium-ervaring met je vrienden door een cadeauabonnement te kopen.';

  @override
  String get premiumGiftBannerOne =>
      'Je hebt een nieuwe cadeaubon die op je wacht!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Je hebt $count nieuwe cadeaucodes die op je wachten!';
  }

  @override
  String get premiumViewGifts => 'Cadeaus bekijken';

  @override
  String get premiumReadyToUpgrade => 'Klaar om te upgraden?';

  @override
  String get premiumReadyToBuyGift => 'Cadeau kopen?';

  @override
  String get premiumManageSubscription => 'Abonnement beheren';

  @override
  String get premiumRedeemGiftCode => 'Cadeaucode inwisselen';

  @override
  String get premiumGiftBadge => 'Cadeau';

  @override
  String get premiumCancelSubscriptionTitle => 'Abonnement opzeggen?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Je behoudt je voordelen tot je volgende verlengingsdatum, daarna heb je een respijtperiode van 3 dagen om je opnieuw te abonneren en je abonnementsgeschiedenis te behouden.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Abonnement opzeggen';

  @override
  String get premiumPurchaseHistoryTitle => 'Aankoopgeschiedenis';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Je recente facturen. Om de betaalmethode voor je abonnement te wijzigen, voeg je er een toe of kies je er een in de facturatieportal en stel je deze in als standaard.';

  @override
  String get premiumManagePaymentMethods => 'Betaalmethoden beheren';

  @override
  String get premiumSelfServeRefundButton => 'Laatste aankoop terugbetalen';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Door te kopen ga je akkoord met de <terms>Servicevoorwaarden</terms> en het <privacy>Privacybeleid</privacy>.',
      'terms':
          'Door te kopen ga je akkoord met de <terms>Servicevoorwaarden</terms>.',
      'other':
          'Door te kopen ga je akkoord met het <privacy>Privacybeleid</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Door te kopen ben je akkoord gegaan met de <terms>Servicevoorwaarden</terms> en het <privacy>Privacybeleid</privacy>.',
      'terms':
          'Door te kopen ben je akkoord gegaan met de <terms>Servicevoorwaarden</terms>.',
      'other':
          'Door te kopen ben je akkoord gegaan met het <privacy>Privacybeleid</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Gebruiksvoorwaarden</terms> en <privacy>Privacybeleid</privacy>',
      'terms': '<terms>Gebruiksvoorwaarden</terms>',
      'other': '<privacy>Privacybeleid</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Actief tot $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Opzegging gepland';

  @override
  String premiumCancelsOn(String date) {
    return 'Annuleringen op $date. Voordelen blijven actief tot dan.';
  }

  @override
  String get premiumReactivateSubscription => 'Opnieuw activeren';

  @override
  String premiumGiftedUntil(String date) {
    return 'Cadeau tot $date. Wordt niet automatisch verlengd.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Je cadeautijd is verlopen. Abonneer je om Plutonium te behouden.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Je wordt nu gefactureerd. Je resterende cadeautijd wordt toegevoegd na je betaalde periode, zodat je niets verliest.';

  @override
  String get premiumComparisonFeatureColumn => 'Functie';

  @override
  String get premiumDisclaimerRefund =>
      'Je kunt binnen 3 dagen na betaling zelf een terugbetaling aanvragen, maximaal eens per 30 dagen. Een terugbetaling van een abonnement beëindigt dat abonnement. Kopers uit de EU/EER doen bij het afrekenen afstand van het herroepingsrecht van 14 dagen om direct toegang te krijgen tot de inhoud. Gebruik de terugbetalingsknop in de app in plaats van een chargeback. Chargebacks kunnen tot permanente beperkingen van je account leiden. Stripe verwerkt betalingen veilig. Wij zien nooit je volledige kaartnummer.';

  @override
  String get premiumTermsOfService => 'Gebruiksvoorwaarden';

  @override
  String get premiumPrivacyPolicy => 'Privacybeleid';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Afrekenen kon niet worden gestart';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Er is iets misgegaan bij het starten van de betaling. Probeer het over een ogenblik opnieuw.';

  @override
  String get premiumPlanUnavailable =>
      'Dit abonnement is niet beschikbaar. Neem contact op met de ondersteuning.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Dit abonnement is niet beschikbaar. Neem contact op met de beheerders van deze instantie.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'De prijzen in deze versie van de app zijn iets hoger, omdat $percent van elke betaling naar de kosten van de distributie gaat.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Betaling afronden';

  @override
  String get premiumCompletePaymentBody =>
      'Je wordt nu doorgestuurd naar Stripe om de betaling te voltooien. Keer terug naar Fluxer zodra je dit hebt gedaan.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Kies betaalmethode';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Betaal met automatische Pix om terugkerende kosten rechtstreeks vanaf uw Braziliaanse bank te autoriseren. Of kies \'kaart gebruiken\' om een creditcard in te voeren op het volgende scherm van Stripe.';

  @override
  String get premiumUsePix => 'Gebruik Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Betaal met UPI om een RBI-conform e-mandaat van uw Indiase bank in te stellen. Of kies kaart gebruiken om een creditcard in te voeren op het volgende scherm van Stripe.';

  @override
  String get premiumUseUpi => 'Gebruik UPI';

  @override
  String get premiumUseCard => 'Kaart gebruiken';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Het factureringsportaal kon niet worden geopend';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Er is iets misgegaan bij het openen van het factureringsportaal. Probeer het zo meteen opnieuw.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Je bent al Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary bevat al permanente toegang, dus een terugkerend abonnement is niet nodig. Je kunt nog steeds cadeaus kopen voor anderen.';

  @override
  String get premiumExistingSubscriptionTitle => 'Abonnement bestaat al';

  @override
  String get premiumExistingSubscriptionBody =>
      'We hebben een bestaand Fluxer Plutonium-abonnement voor dit account gevonden. Beheer het in het beveiligde factureringsportaal om betalingsgegevens bij te werken of de verlengingsstatus te controleren. Als je net hebt betaald, wacht dan een minuut en open deze pagina opnieuw.';

  @override
  String get premiumPurchasesDisabledTitle => 'Aankopen niet beschikbaar';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Aankopen zijn uitgeschakeld voor dit account. Neem contact op met $supportEmail als dit onjuist lijkt.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Aankopen zijn uitgeschakeld voor dit account. Neem contact op met de beheerders van deze instantie als dit onjuist lijkt.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Claim je account om Fluxer Plutonium te kopen.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Je moet je e-mailadres verifiëren voordat je Fluxer Plutonium kunt kopen.';

  @override
  String get premiumPerkCommunities => 'Communities';

  @override
  String get premiumPerkMessageCharacterLimit => 'Tekenlimiet voor berichten';

  @override
  String get premiumPerkBookmarkedMessages => 'Opgeslagen berichten';

  @override
  String get premiumPerkFileUploadSize => 'Grootte van bestandsupload';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Geanimeerde emoji\'s gebruiken';

  @override
  String get premiumPerkVideoQuality => 'Videokwaliteit';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Geanimeerde avatars en profielbanners';

  @override
  String get premiumPerkEarlyAccess => 'Vroege toegang tot nieuwe functies';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Tot 4K/60 FPS';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly of $yearly';
  }

  @override
  String get storePlutoniumMonthSuffix => '/mnd';

  @override
  String get storePlutoniumYearSuffix => '/jr';

  @override
  String get storePlutoniumPriceOr => 'of';

  @override
  String get storePlutoniumEmojiTitle => 'Jouw emoji\'s, overal';

  @override
  String get storePlutoniumEmojiBody =>
      'Gebruik aangepaste emoji\'s en stickers van al je communities in elke chat en community waar je lid van bent.';

  @override
  String get storePlutoniumProfileTitle => 'Een profiel dat opvalt';

  @override
  String get storePlutoniumProfileBody =>
      'Krijg een geanimeerde avatar en banner, een abonneebadge, de viercijferige tag die je wilt achter je gebruikersnaam*, en een apart profiel voor elke community.';

  @override
  String get storePlutoniumFilesTitle => 'Verstuur bestanden tot 500 MB';

  @override
  String get storePlutoniumFilesBody =>
      'Deel video\'s van volledige lengte en grote bestanden zonder ze eerst te verkleinen. Gratis accounts kunnen tot 25 MB verzenden.';

  @override
  String get storePlutoniumStreamTitle => 'Stream in 4K met 60 FPS';

  @override
  String get storePlutoniumStreamBody =>
      'Deel je scherm of camera in maximaal 4K met 60 beelden per seconde. Gratis accounts streamen in maximaal 720p met 30.';

  @override
  String get storePlutoniumStreamTitleIos => 'Stream in hogere kwaliteit';

  @override
  String get storePlutoniumStreamBodyIos =>
      'Deel je scherm of camera in de app in maximaal 1080p met 60 beelden per seconde, en in de desktop-app in maximaal 4K met 60. Gratis accounts streamen in maximaal 720p met 30.';

  @override
  String get storePlutoniumManageHeading => 'Je abonnement';

  @override
  String get storePlutoniumCompareTitle => 'Vergelijk Gratis en Plutonium';

  @override
  String get storePlutoniumCompareMobileNote =>
      'Niet al deze functies zijn beschikbaar in de mobiele app. Sommige zijn alleen beschikbaar op desktop.';

  @override
  String get storePlutoniumNotAvailable => 'Niet beschikbaar';

  @override
  String get storePlutoniumAvailable => 'Beschikbaar';

  @override
  String get storePlutoniumCompareTag =>
      'Kies het 4-cijferige nummer na je gebruikersnaam*';

  @override
  String get storePlutoniumCompareProfile =>
      'Een apart profiel voor elke community';

  @override
  String get storePlutoniumCompareBadge => 'Abonnee-badge op je profiel';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Achtergronden voor videogesprekken die je kunt opslaan';

  @override
  String get storePlutoniumCompareCommunities =>
      'Communities waar je lid van kunt worden';

  @override
  String get storePlutoniumCompareCharacters => 'Tekens in één bericht';

  @override
  String get storePlutoniumCompareBookmarks => 'Berichten die je kunt opslaan';

  @override
  String get storePlutoniumCompareUpload =>
      'Grootste bestand dat je kunt uploaden';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'Media die je kunt bewaren voor later';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Gebruik geanimeerde emoji\'s in berichten';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Gebruik aangepaste emoji\'s en stickers in elke community';

  @override
  String get storePlutoniumCompareVideo =>
      'Kwaliteit videogesprek en scherm delen';

  @override
  String get storePlutoniumCompareAvatar =>
      'Geanimeerde avatar en profielbanner';

  @override
  String get storePlutoniumCompareEarlyAccess =>
      'Vroege toegang tot nieuwe functies';

  @override
  String get storePlutoniumCompareThemes => 'Aangepaste thema\'s voor de app';

  @override
  String get storePlutoniumVideoFree => 'Tot 720p bij 30 FPS';

  @override
  String get storePlutoniumVideoPlutonium => 'Tot 4K bij 60 FPS';

  @override
  String get storePlutoniumVideoPlutoniumIos =>
      'Tot 1080p bij 60 FPS in de app, tot 4K bij 60 FPS op desktop';

  @override
  String get storePlutoniumTagFootnote =>
      'Je kunt alleen een tag kiezen die niemand anders met dezelfde gebruikersnaam al heeft. Gebruikersnamen zijn niet hoofdlettergevoelig, dus Mina#4821 en mina#4821 tellen als hetzelfde. De #0000-tag is gereserveerd voor Fluxer Visionary-leden.';

  @override
  String get storePlutoniumTagFootnoteIos =>
      'Je kunt alleen een tag kiezen die niemand anders met dezelfde gebruikersnaam al heeft. Gebruikersnamen zijn niet hoofdlettergevoelig, dus Mina#4821 en mina#4821 tellen als hetzelfde.';

  @override
  String get storePlutoniumLearnVisionary => 'Meer informatie over Visionary.';

  @override
  String get storePlutoniumDonatePrompt =>
      'Wil je de open-sourceontwikkeling van Fluxer gewoon steunen? ';

  @override
  String get storePlutoniumDonateLink => 'Doneer in plaats daarvan.';

  @override
  String get storePlutoniumHighlightsLead =>
      'Een abonnement financiert Fluxer en ontgrendelt';

  @override
  String get storePlutoniumHighlightEmoji =>
      'Aangepaste emoji en stickers in elke chat';

  @override
  String get storePlutoniumHighlightProfile =>
      'Geanimeerd profiel, badge en aangepast 4-cijferig nummer';

  @override
  String get storePlutoniumHighlightFiles => 'Uploads tot 500 MB';

  @override
  String get storePlutoniumHighlightMessages =>
      'Verzend berichten tot 4.000 tekens';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Een apart profiel voor elke community';

  @override
  String get storePlutoniumHighlightsMore => 'En meer';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Wordt automatisch verlengd via Google Play totdat je opzegt.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Wordt automatisch verlengd via de App Store totdat je opzegt.';

  @override
  String get storePlutoniumAppleEula =>
      'Standaardgebruiksvoorwaarden van Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Aankopen herstellen';

  @override
  String get storePlutoniumRestoreDone =>
      'Je Plutonium-abonnement is hersteld.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Er is geen Plutonium-abonnement om te herstellen voor dit Apple Account.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Kon aankopen niet herstellen. Probeer het over een ogenblik opnieuw.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Je hebt al een Fluxer Plutonium-abonnement.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Het Apple Account op dit apparaat betaalt al voor Plutonium op een ander Fluxer-account.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium is niet toegevoegd';

  @override
  String get storePlutoniumClaimFailedBody =>
      'De App Store heeft je aankoop bevestigd, maar Plutonium kon niet aan dit account worden toegevoegd. Tik op \"Aankopen herstellen\" om het opnieuw te proberen, of neem contact op met support als het nog steeds niet werkt.';

  @override
  String storePlutoniumSavePercent(int percent) {
    return 'Bespaar $percent%';
  }

  @override
  String get storePlutoniumWaiting =>
      'Aankoop ontvangen. Plutonium verschijnt hier zodra het is geactiveerd.';

  @override
  String get storePlutoniumApprovalPending =>
      'Je aankoop wacht op goedkeuring. Plutonium wordt aan je account toegevoegd zodra de aankoop is goedgekeurd.';

  @override
  String get storePlutoniumLoadFailed =>
      'Kon de Plutonium-abonnementen niet laden. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get storePlutoniumRetry => 'Opnieuw proberen';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary omvat al permanente toegang, dus een terugkerend abonnement is niet nodig.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Privacy Dashboard';

  @override
  String get userSettingsNavAuthorizedApps => 'Geautoriseerde apps';

  @override
  String get userSettingsNavBlockedUsers => 'Geblokkeerde gebruikers';

  @override
  String get userSettingsNavLinkedDevices => 'Gekoppelde apparaten';

  @override
  String get userSettingsNavConnections => 'Verbindingen';

  @override
  String get userSettingsNavLookAndFeel => 'Uiterlijk';

  @override
  String get userSettingsNavAccessibility => 'Toegankelijkheid';

  @override
  String get userSettingsNavChat => 'Chat';

  @override
  String get userSettingsNavAudioAndVideo => 'Audio en video';

  @override
  String get userSettingsNavShortcuts => 'Sneltoetsen';

  @override
  String get audioAndVideoAudioSectionTitle => 'Audio';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Configureer je microfoon, luidsprekers en stemverwerking.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Configureer de kwaliteit van je camera en scherm delen.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => 'Gedrag in gesprek';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Bevestigingsprompts tijdens spraak- en videogesprekken.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Invoerapparaat';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Uitvoerapparaat';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'Standaard';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Gebruik luidspreker';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Als het uit staat, wordt audio afgespeeld via de oortelefoon of aangesloten koptelefoon.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Invoervolume';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Uitvoervolume';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Spraakverwerking';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Stemfocus';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Aanbevolen. Verbetert je microfoongeluid voor duidelijke spraak.';

  @override
  String get audioAndVideoDirectInputLabel => 'Directe invoer';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Verstuurt je audio onbewerkt. Het beste als je externe audiosoftware gebruikt.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Aangepast';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Pas elke instelling zelf aan: ruisonderdrukking, echo-onderdrukking en versterking.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Ruisonderdrukking';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Geen';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Echo-onderdrukking';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Automatische versterkingsregeling';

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
  String get audioAndVideoMicTestSectionTitle => 'Microfoontest';

  @override
  String get audioAndVideoMicTestStartLabel => 'Microfoontest starten';

  @override
  String get audioAndVideoMicTestStopLabel => 'Microfoontest stoppen';

  @override
  String get audioAndVideoCameraLabel => 'Camera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Camera spiegelen';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Camerakwaliteit';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Kwaliteit scherm delen';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Beeldsnelheid';

  @override
  String get audioAndVideoFrameRate15Label => '15 beelden/sec';

  @override
  String get audioAndVideoFrameRate30Label => '30 fps';

  @override
  String get audioAndVideoFrameRate60Label => '60 fps';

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
      'Niet vragen als ik mijn camera verberg';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Niet vragen bij het verbergen van mijn schermdeling';

  @override
  String get userSettingsNavNotifications => 'Meldingen';

  @override
  String get notificationsGeneralSectionTitle => 'Algemeen';

  @override
  String get notificationsEnableNotificationsLabel => 'Meldingen inschakelen';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Ontvang meldingen wanneer je berichten ontvangt. Mogelijk moet je meldingen voor $productName toestaan in de instellingen van je apparaat. Voor meldingen per kanaal/community open je de meldingsinstellingen via het menu van een community.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Desktopmeldingen inschakelen';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Gebruikt het meldingencentrum van het besturingssysteem. Klik voor instellingen per kanaal of community met de rechtermuisknop op een communitypictogram en open de meldingsinstellingen.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Time-out voor pushmeldingen (inactief)';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName stuurt geen pushmeldingen naar je mobiele apparaten zolang je actief bent op je computer. Kies hoelang je op je computer inactief moet zijn voordat je pushmeldingen ontvangt.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minuut';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minuten';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Vermeldingsvoorkeur';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Voorkeur voor vermeldingen in antwoorden';

  @override
  String get notificationsMentionNoPreferenceName => 'Geen voorkeur';

  @override
  String get notificationsMentionNoPreferenceDescription =>
      'Respecteer de intentie van de afzender, zonder waarschuwing wanneer die de @-vermelding aan- of uitzet';

  @override
  String get notificationsMentionPreferMentionName =>
      'Voorkeur voor @vermeldingen';

  @override
  String get notificationsMentionPreferMentionDescription =>
      'Je standaard @vermelden in antwoorden en de afzender waarschuwen als die dit uitschakelt';

  @override
  String get notificationsMentionPreferNoMentionName =>
      'Voorkeur voor geen @vermelding';

  @override
  String get notificationsMentionPreferNoMentionDescription =>
      'De @vermelding standaard weglaten uit antwoorden en de afzender waarschuwen als die deze inschakelt';

  @override
  String get notificationsTtsSectionTitle => 'Tekst-naar-spraakmeldingen';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Spraakweergave inschakelen voor /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Laat /tts je bericht voorlezen. Als je de instelling uitschakelt, blijven deze commando\'s als normale tekst zichtbaar.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Pas afspeelsnelheid aan in ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Toegankelijkheid';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Berichten automatisch voorlezen';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Zet binnenkomende inhoud om in spraak, ongeacht of deze met /tts is verstuurd.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Elk kanaal';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Laat elk binnenkomend bericht voorlezen, ongeacht welk kanaal je hebt geopend.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Alleen actief kanaal';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Leest alleen het kanaal voor dat je bekijkt. De voorleesfunctie volgt je tussen kanalen.';

  @override
  String get notificationsTtsModeNeverName => 'Nooit automatisch';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Blijf stil, tenzij iemand handmatig /tts uitvoert.';

  @override
  String get notificationsTtsModeAriaLabel => 'Alle berichten hardop voorlezen';

  @override
  String get notificationsSoundsSectionTitle => 'Geluiden';

  @override
  String get notificationsMasterVolumeLabel => 'Hoofdvolume';

  @override
  String get notificationsMasterVolumeDescription =>
      'Stelt het volume in voor elk geluidseffect. Individuele geluidsinstellingen negeren dit.';

  @override
  String get notificationsResetToDefaultVolume => 'Standaardvolume herstellen';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Alle meldingsgeluiden uitschakelen';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Je bestaande instellingen voor meldingsgeluiden blijven behouden.';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Meer geluidseffecten weergeven';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Minder geluidseffecten weergeven';

  @override
  String get notificationsPreviewSound => 'Geluid beluisteren';

  @override
  String get notificationsPerSoundVolumeTitle => 'Volume per geluid';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Stel aangepaste volumes in voor individuele geluiden. Geluiden zonder een eigen volume volgen het hoofdvolume.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Actieve aangepaste geluidsvolume-instellingen: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Volgen van hoofd • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Stel $label opnieuw in op hoofdvolume';
  }

  @override
  String get notificationsResetAllOverrides => 'Alle aangepaste waarden wissen';

  @override
  String notificationsMuteSound(String label) {
    return '$label dempen';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Dempen opheffen voor $label';
  }

  @override
  String get notificationsSoundMessage => 'Meldingen voor communityberichten';

  @override
  String get notificationsSoundDirectMessage =>
      'Meldingen voor directe berichten';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Meldingen voor berichten in dit kanaal';

  @override
  String get notificationsSoundMute => 'Microfoon dempen';

  @override
  String get notificationsSoundUnmute => 'Microfoon inschakelen';

  @override
  String get notificationsSoundDeaf => 'Geluid uitschakelen';

  @override
  String get notificationsSoundUndeaf => 'Geluid inschakelen';

  @override
  String get notificationsSoundUserJoin => 'Gebruiker betreedt kanaal';

  @override
  String get notificationsSoundUserLeave => 'Gebruiker verlaat kanaal';

  @override
  String get notificationsSoundUserMove => 'Gebruiker heeft kanaal verplaatst';

  @override
  String get notificationsSoundViewerJoin => 'Kijker is bij de stream gekomen';

  @override
  String get notificationsSoundViewerLeave => 'Kijker verlaat stream';

  @override
  String get notificationsSoundVoiceDisconnect => 'Spraakverbinding verbroken';

  @override
  String get notificationsSoundIncomingRing => 'Inkomende oproep';

  @override
  String get notificationsSoundCameraOn => 'Camera aan';

  @override
  String get notificationsSoundCameraOff => 'Camera uit';

  @override
  String get notificationsSoundScreenShareStart => 'Scherm delen starten';

  @override
  String get notificationsSoundScreenShareStop => 'Scherm delen stoppen';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Kon pushmelding-time-out niet bijwerken. Probeer het opnieuw.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Kon voorkeursinstellingen voor vermeldingen niet bijwerken. Probeer het opnieuw.';

  @override
  String get notificationsPermissionDeniedTitle => 'Meldingen geblokkeerd';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Meldingen inschakelen mislukt. Sta meldingen toe om door te gaan.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Pushprovider';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Distributeur';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Niet geselecteerd';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Distributeur kiezen';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Pushdistributeur wijzigen';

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
  String get notificationsPushDeliveryRelayLabel => 'Fluxer Push-relay';

  @override
  String get notificationsPushDeliveryRelayInUse => 'In gebruik';

  @override
  String get notificationsPushDeliveryRelayOff => 'Uit';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Niet gebruikt';

  @override
  String get notificationsPushRelaySectionTitle => 'Relay voor pushmeldingen';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider levert pushmeldingen alleen via de eigen dienst, dus meldingen voor dit apparaat gaan via de Fluxer-relay.';
  }

  @override
  String get notificationsPushRelayConsentLabel => 'Fluxer-pushrelay gebruiken';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Als je dit uitschakelt, wordt de pushregistratie van dit apparaat verwijderd en ontvangt het geen pushmeldingen meer.';

  @override
  String get pushRelayConsentTitle => 'Relay voor pushmeldingen';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider levert pushmeldingen alleen via de eigen dienst, dus meldingen voor dit apparaat gaan via de Fluxer-relay.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Ga akkoord met de ';

  @override
  String get pushRelayConsentNoticeLink =>
      'privacyverklaring voor de pushrelay';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' om pushmeldingen op dit apparaat in te schakelen. Je hoeft maar één keer per apparaat akkoord te gaan.';

  @override
  String get pushRelayConsentAgree => 'Akkoord en doorgaan';

  @override
  String get pushRelayConsentDecline => 'Niet nu';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Taal en tijd';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Interfacetaal';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Kies de taal die in de app wordt gebruikt';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Tijdnotatie';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Kies hoe tijden worden weergegeven in de app';

  @override
  String get languageAndTimeTimeFormatSelectionLabel =>
      'Tijdnotatie selecteren';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automatisch';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-uurs';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-uurs';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Tijdnotatie van de apptaal: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Tijdnotatie van het systeem: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Systeeminstellingen gebruiken voor tijdnotatie';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Kon de tijdnotatie niet bijwerken';

  @override
  String get userSettingsNavDefaultApps => 'Standaard-apps';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Webbrowser';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Kies welke browser wordt geopend als je op een link tikt.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Als een app voor een site is geïnstalleerd, worden koppelingen eerst in die app geopend.';

  @override
  String get defaultAppsWebBrowserInApp => 'Ingebouwde browser';

  @override
  String get defaultAppsWebBrowserExternal => 'Externe browser';

  @override
  String get userSettingsNavAppIcon => 'App-pictogram';

  @override
  String get appIconSectionTitle => 'App-pictogram';

  @override
  String get appIconSectionDescription =>
      'Kies welk pictogram op je beginscherm verschijnt.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Kies welk pictogram op je startscherm verschijnt. Als je het pictogram wijzigt, wordt de app opnieuw gestart.';

  @override
  String get appIconAndroidChangeTitle => 'App-pictogram wijzigen?';

  @override
  String appIconAndroidChangeDescription(String productName) {
    return '$productName will restart to apply the new home screen icon.';
  }

  @override
  String get appIconAndroidChangeConfirm => 'Pictogram wijzigen';

  @override
  String get appIconOptionDefault => 'Standaard';

  @override
  String get appIconOptionStarfield => 'Sterrenveld';

  @override
  String get appIconOptionSweden => 'Zweden';

  @override
  String get appIconOptionGreyscale => 'Grijstinten';

  @override
  String get appIconOptionRainbow => 'Regenboog';

  @override
  String get appIconOptionWaves => 'Golven';

  @override
  String get appIconOptionChromaticAberration => 'Chromatische aberratie';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalistisch';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Brutalistisch in grijstinten';

  @override
  String get appIconUnsupported =>
      'Het wijzigen van het app-icoon is niet beschikbaar op dit apparaat.';

  @override
  String get userSettingsNavAdvanced => 'Geavanceerd';

  @override
  String get advancedPerformanceReportingTitle => 'Prestatierapportage';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Share crash and performance data to help fix bugs in this app. This is off by default.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Verstuur crash- en prestatierapporten';

  @override
  String get advancedCrashReportingDescription =>
      'Reports go to the error tracker this build was set up with, even when you\'re signed in to another instance. They\'re linked to a random ID for this install and don\'t include your account ID, instance names or message content.';

  @override
  String get observabilityReportingConsentTitle => 'Help crashes op te lossen';

  @override
  String get observabilityReportingConsentSubtitle =>
      'The app closed unexpectedly. Sending a crash report helps us find and fix the problem faster.';

  @override
  String get observabilityReportingConsentBody =>
      'Reports include crash logs, errors, performance data, network request timings and the screens and taps that led up to a problem, linked to a random ID for this install. They never include message content, and they go only to the error tracker this build was set up with. You can turn this off at any time.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Om dit later in te schakelen, open je Instellingen → Geavanceerd → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Crashrapporten sturen';

  @override
  String get observabilityReportingConsentDecline => 'Niet meer vragen';

  @override
  String get observabilityReportingConsentNotNow => 'Niet nu';

  @override
  String get advancedSettingsConfigure => 'Configureren';

  @override
  String get advancedSettingsCategoryPrivacy => 'Privacy';

  @override
  String get advancedSettingsCategoryAppearance => 'Uiterlijk';

  @override
  String get advancedSettingsCategoryAccessibility => 'Toegankelijkheid';

  @override
  String get advancedSettingsCategoryChat => 'Chat';

  @override
  String get advancedSettingsCategoryMedia => 'Media';

  @override
  String get advancedSettingsCategoryVoice => 'Spraak';

  @override
  String get advancedSettingsCategoryDeveloper => 'Ontwikkelaar';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Tekstselectie inschakelen';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Sta tekstselectie in de app toe';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Miniatuurvoorbeelden op de videotijdlijn inschakelen';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Miniatuur of actueel beeld tijdens het spoelen door video';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Haptische feedback';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Trillingsfeedback voor tikken en acties. Wordt niet gesynchroniseerd met andere apparaten.';

  @override
  String get advancedSettingShowNekoLabel => 'Neko weergeven';

  @override
  String get advancedSettingShowNekoDescription =>
      'Neko-kat die je cursor achterna zit';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Neko tonen in je chatinvoer';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Splash zoom-animatie';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Zoom het logo uit bij het verlaten van het welkomstscherm';

  @override
  String get advancedSettingSplashQuotesLabel =>
      'Citaten op het welkomstscherm';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Toon een willekeurig citaat op het welkomstscherm. Wordt niet gesynchroniseerd tussen apparaten.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Toetsenbordtips';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Sneltoetshints in tooltips';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Favorieten inschakelen';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Toon favorieten in de hele app';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Gedrag bij deelnemen aan spraakkanaal';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Bevestiging of dubbelklik bij deelname aan spraakkanalen in communities';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Dubbelklikken vereist om spraakkanalen te betreden';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Bevestigen voordat je deelneemt aan spraakkanalen';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'GIF\'s automatisch verzenden zodra je ze selecteert';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'GIF\'s automatisch verzenden vanuit de kiezer zonder bevestiging';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'GIF-favorieten opslaan als opgeslagen media';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'Kies hoe GIF\'s die je met een ster als favoriet markeert worden opgeslagen';

  @override
  String get advancedSettingMediaButtonsLabel => 'Mediaknoppen';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Pas aan welke knoppen en indicatoren op mediabijlagen en ingesloten inhoud worden weergegeven';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Upload bestanden voordat je ze verzendt';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Begin direct na het toevoegen van bijlagen aan het invoerveld met het uploaden ervan';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Trackingparameters uit URL\'s verwijderen';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Trackingparameters automatisch verwijderen uit URL\'s in berichten die je verstuurt';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Alle externe links vertrouwen';

  @override
  String get advancedSettingSearchEnginesLabel => 'Zoekmachines';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Configureer de zoekmachines die worden gebruikt voor geselecteerde tekst';

  @override
  String get advancedSettingTranslatorsLabel => 'Vertalers';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Configureer de vertaalproviders die worden gebruikt voor geselecteerde tekst';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Omgekeerd zoeken op afbeeldingen';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Aanbieders van omgekeerd zoeken naar afbeeldingen';

  @override
  String get advancedSettingMessageActionBarLabel => 'Actiebalk voor berichten';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Pas de actiebalk aan die verschijnt wanneer je de muis over berichten beweegt';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Suggesties voor expressies';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Kies wat er verschijnt wanneer je een dubbele punt typt in het tekstvak';

  @override
  String get advancedSettingInputButtonsLabel => 'Knoppen voor berichtinvoer';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Kies welke knoppen er in het invoerveld voor berichten worden weergegeven';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Naar beneden scrollen bij het verzenden van een bericht';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Kies hoe de chat scrolt nadat je een bericht hebt verzonden';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Bevestiging voor \"Alles als gelezen markeren\" overslaan';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Markeer alle ongelezen inboxkanalen direct als gelezen, zonder om bevestiging te vragen';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Gedempte kanalen standaard verbergen';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Verberg kanalen die je hebt gedempt in communityzijbalken';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'GIF-indicator tonen';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Vervaldatum bijlagen tonen';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Verwijderknop tonen';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'Downloadknop tonen';

  @override
  String get advancedSettingShowMediaFavoriteLabel => 'Favorietknop tonen';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Knop voor het verbergen van ingesloten inhoud tonen';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Toon berichtenactiebalk';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Alleen meer-knop weergeven';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Snelle reacties tonen';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Uitvouwen met Shift inschakelen';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Standaardemoji\'s tonen in suggesties voor expressies';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Aangepaste emoji\'s tonen in suggesties voor expressies';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Toon stickers in suggesties voor expressies';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'Opgeslagen media tonen in suggesties voor expressies';

  @override
  String get advancedSettingShowGifsButtonLabel => 'GIF-knop weergeven';

  @override
  String get advancedSettingShowMediaButtonLabel => 'Mediaknop weergeven';

  @override
  String get advancedSettingShowStickersButtonLabel => 'Stickerknop weergeven';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Toon emoji-knop';

  @override
  String get advancedSettingShowSendButtonLabel => 'Verzendknop tonen';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Meldingen over nieuwe apparaten tonen';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Om bevestiging vragen bij nieuwe audioapparaten';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Volumeregeling voor verbindingen';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Volumeregelaars voor deelnemers per apparaat tonen in spraakmenu’s';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Gedrag van voorbeelden bij schermdelen';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Gedrag van voorbeelden, aparte vensters en streamminiaturen';

  @override
  String get advancedSettingScreenShareCodecLabel => 'Codec voor scherm delen';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Videocodec voor scherm delen';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automatisch (aanbevolen)';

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
      'Voorbeeld van mijn gedeelde scherm op de achtergrond pauzeren';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Miniatuur van mijn streamvoorbeeld verbergen';

  @override
  String get advancedSettingDeveloperModeLabel =>
      'Ontwikkelaarsmodus inschakelen';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Ontwikkelaarsmodus inschakelen';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'Standaard zoekmachine';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Kies welke zoekmachine standaard wordt gebruikt bij het zoeken naar geselecteerde tekst.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Ingebouwde zoekmachines';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Schakel ingebouwde zoekmachines in of uit. Ingeschakelde zoekmachines verschijnen in het contextmenu van berichten wanneer tekst is geselecteerd.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Aangepaste zoekmachines';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Voeg je eigen zoekmachines toe met een aangepast URL-patroon. Gebruik \'$query\' als placeholder voor de zoektekst.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Zoekmachine toevoegen';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Schakel hieronder ten minste één zoekmachine in.';

  @override
  String get advancedSettingRemoveSearchEngineLabel =>
      'Zoekmachine verwijderen';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Standaard vertaler';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Kies welke vertaler standaard wordt gebruikt bij het vertalen van geselecteerde tekst.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Ingebouwde vertalers';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Schakel ingebouwde vertalers in of uit. Ingeschakelde vertalers verschijnen in het contextmenu van berichten wanneer tekst is geselecteerd.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Aangepaste vertalers';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Voeg je eigen vertalers toe met een aangepast URL-patroon. Gebruik \'$query\' als placeholder voor de te vertalen tekst.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Vertaler toevoegen';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Schakel hieronder ten minste één vertaler in.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Vertaler verwijderen';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Standaard omgekeerd zoeken naar afbeeldingen';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Kies welke zoekmachine voor omgekeerd zoeken standaard wordt gebruikt bij het zoeken naar een afbeelding.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Ingebouwd omgekeerd zoeken naar afbeeldingen';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Schakel ingebouwde providers voor omgekeerd zoeken naar afbeeldingen in of uit. Ingeschakelde providers verschijnen in de opties van afbeeldingen.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Aangepast omgekeerd zoeken naar afbeeldingen';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Voeg je eigen providers voor omgekeerd zoeken op afbeeldingen toe met een aangepast URL-patroon. Gebruik \'$url\' als placeholder voor de afbeeldings-URL.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Omgekeerd zoeken naar afbeeldingen toevoegen';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Zoeken met $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Vertalen met $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Schakel hieronder ten minste één provider voor omgekeerd zoeken naar afbeeldingen in.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Omgekeerd zoeken naar afbeeldingen verwijderen';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Zoekmachine toevoegen';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Zoekmachine bewerken';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Vertalingsprovider toevoegen';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Vertalingsprovider bewerken';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Zoekmachine voor omgekeerd zoeken toevoegen';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Zoekmachine voor omgekeerd zoeken bewerken';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Naam';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL-patroon';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Mijn zoekmachine';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Mijn vertaler';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Mijn omgekeerde afbeeldingszoekopdracht';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Gebruik \'$query\' waar de zoektekst moet worden ingevoegd.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Gebruik \'$query\' waar de te vertalen tekst moet worden ingevoegd.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Gebruik \'$url\' waar de afbeeldings-URL moet worden ingevoegd.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Naam is vereist.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'URL-patroon is vereist.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL-patroon moet \'$query\' bevatten.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL-patroon moet \'$url\' bevatten.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'URL-patroon moet een geldige URL zijn.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Toevoegen';

  @override
  String get advancedSettingEditSearchProviderAction => 'Bewerken';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Verwijderen';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Weet je zeker dat je $engineName wilt verwijderen?';
  }

  @override
  String get userSettingsNavApplications => 'Applicaties';

  @override
  String get userSettingsNavAppLogs => 'App-logboeken';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Privacybeleid van de Fluxer-app';

  @override
  String get userSettingsTitle => 'Instellingen';

  @override
  String get userSettingsCopyAppInfo => 'App-info kopiëren';

  @override
  String get userSettingsNavDeveloperTools => 'Ontwikkelaarstools';

  @override
  String get userSettingsNavLimitsConfig => 'Limieten config';

  @override
  String get userSettingsNavFeatureFlags => 'Functievlaggen';

  @override
  String get userSettingsNavHelp => 'Hulp en ondersteuning';

  @override
  String get userSettingsNavWhatsNew => 'Nieuw';

  @override
  String get userSettingsJoinFluxerLabs => 'Word lid van Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Feedback geven';

  @override
  String get userSettingsNavAppLicenses => 'App-licenties';

  @override
  String get userSettingsAppLicensesDescription =>
      'Open-source software dat door deze app wordt gebruikt. Deze app is gebouwd met Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Kon de app-licenties niet laden.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licenties',
      one: '$count licentie',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Uitloggen';

  @override
  String get userSettingsLogOutConfirmTitle => 'Uitloggen?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Je kunt op elk moment weer inloggen.';

  @override
  String get quickSwitcherTabSearch => 'Zoeken';

  @override
  String get quickSwitcherTabFriends => 'Vrienden';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Zoek naar kanalen, mensen of communities';

  @override
  String get quickSwitcherSearchFriends => 'Vrienden zoeken';

  @override
  String get quickSwitcherNoMatchesFound => 'Geen resultaten gevonden';

  @override
  String get quickSwitcherEmptyHint =>
      'Probeer een andere naam of gebruik de voorvoegsels @ / # / ! / * om resultaten te filteren.';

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
  String get quickSwitcherSectionPeople => 'Mensen';

  @override
  String get quickSwitcherSectionGroupMessages => 'Groepsberichten';

  @override
  String get quickSwitcherSectionTextChannels => 'Tekstkanalen';

  @override
  String get quickSwitcherSectionThreads => 'Threads';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Spraakkanalen';

  @override
  String get quickSwitcherSectionCommunities => 'Communities';

  @override
  String get quickSwitcherSectionSettings => 'Instellingen';

  @override
  String get quickSwitcherHomeLabel => 'Start';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Directe berichten';

  @override
  String get quickSwitcherFavoritesLabel => 'Favorieten';

  @override
  String get quickSwitcherUserSettingsLabel => 'Gebruikersinstellingen';

  @override
  String get quickSwitcherNotificationsLabel => 'Meldingen';

  @override
  String get quickSwitcherBookmarksLabel => 'Opgeslagen berichten';

  @override
  String get savedMessagesEmptyTitle => 'Geen opgeslagen berichten';

  @override
  String get savedMessagesEmptyBody =>
      'Sla berichten op om ze later terug te vinden.';

  @override
  String get savedMessagesEndBody => 'Hier is niets meer te zien.';

  @override
  String get savedMessagesRemoveTooltip =>
      'Verwijderen uit opgeslagen berichten';

  @override
  String get savedMessagesAddedToast => 'Toegevoegd aan opgeslagen berichten';

  @override
  String get savedMessagesRemovedToast => 'Verwijderd uit opgeslagen berichten';

  @override
  String get quickSwitcherMentionsLabel => 'Vermeldingen';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Nog geen vrienden';

  @override
  String get quickSwitcherFriendsEmptyHint =>
      'Voeg een vriend toe om te beginnen.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Geen vrienden gevonden die overeenkomen met de zoekopdracht';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Probeer een andere naam.';

  @override
  String get quickSwitcherSearchAliasUser => 'Gebruiker';

  @override
  String get quickSwitcherSearchAliasYou => 'Jij';

  @override
  String get quickSwitcherSearchAliasDm => 'DM';

  @override
  String get quickSwitcherSearchAliasDms => 'Direct messages';

  @override
  String get quickSwitcherSearchAliasMessages => 'Berichten';

  @override
  String get quickSwitcherSearchAliasFav => 'Favorieten';

  @override
  String get quickSwitcherSearchAliasStarred => 'Favorieten';

  @override
  String get quickSwitcherSearchAliasInbox => 'Inbox';

  @override
  String get quickSwitcherSearchAliasSaved => 'Opgeslagen';

  @override
  String get uiClose => 'Sluiten';

  @override
  String get chatJumpToBottom => 'Spring naar onderen';

  @override
  String get chatUnreadDividerNew => 'Nieuw';

  @override
  String get uiConfirm => 'Bevestigen';

  @override
  String get uiUnderstood => 'Begrepen';

  @override
  String get uiLoading => 'Laden';

  @override
  String get uiSearch => 'Zoeken';

  @override
  String get uiStartCall => 'Oproep starten';

  @override
  String get uiStartVideoCall => 'Start videogesprek';

  @override
  String get uiPlay => 'Afspelen';

  @override
  String get uiPause => 'Pauzeren';

  @override
  String get uiDownload => 'Downloaden';

  @override
  String get uiMoreActions => 'Meer opties';

  @override
  String get uiUnsavedChanges => 'Niet-opgeslagen wijzigingen';

  @override
  String get uiReset => 'Opnieuw instellen';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Kleurenkiezer openen';

  @override
  String get uiSelectPlaceholder => 'Selecteren';

  @override
  String get uiSearchPlaceholder => 'Zoeken';

  @override
  String get uiNoOptionsFound => 'Geen opties gevonden';

  @override
  String get uiDismissNotification => 'Melding sluiten';

  @override
  String get uiColorPickerTitle => 'Kleurkiezer';

  @override
  String get mentionConfirmTitle => 'Iedereen vermelden?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Dit zal $count leden op de hoogte stellen. Doorgaan?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Dit zal $count online leden op de hoogte stellen. Doorgaan?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Dit zal $count leden met de rol $roleName op de hoogte stellen. Doorgaan?';
  }

  @override
  String get mentionConfirmButton => 'Vermelden';

  @override
  String get composerEmojiUnavailable =>
      'Je kunt die emoji hier niet gebruiken.';

  @override
  String get instanceUrlLabel => 'URL van instantie';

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
  String get instanceConnecting => 'Verbinden…';

  @override
  String get instanceConnectFailed => 'Kon geen verbinding maken met instantie';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Kon geen verbinding maken met $domain. Probeer het opnieuw.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Kon de configuratie van deze instantie niet lezen. Controleer het adres en probeer het opnieuw.';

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
  String get instanceCompatibilityTitle => 'Kan deze instantie niet gebruiken';

  @override
  String get instanceCompatibilityRetry => 'Opnieuw proberen';

  @override
  String get instanceCompatibilityUpdateApp => 'App bijwerken';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Bekijk de statuspagina voor updates.';

  @override
  String get instanceCompatibilityStatusPageLink => 'statuspagina';

  @override
  String get recentInstances => 'Recente instanties';

  @override
  String removeRecentInstance(String domain) {
    return 'Verwijder $domain uit recente instanties';
  }

  @override
  String get instanceSheetTitle => 'Verbinden met instantie';

  @override
  String get changeInstance => 'Wijzigen';

  @override
  String get instanceConnectionRequired =>
      'Verbind met het exemplaar om u aan te melden';

  @override
  String get guildNavbarDirectMessages => 'Directe berichten';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Ontdek communities';

  @override
  String get discoveryExplore => 'Ontdekken';

  @override
  String get discoveryExplorePublicCommunities => 'Ontdek openbare communities';

  @override
  String get discoveryListingSubheading =>
      'Wil je je community hier vermelden? Vraag dit aan als je voldoet aan de vereisten in de instellingen van je community > Ontdekken.';

  @override
  String get discoverySearchCommunities => 'Communities zoeken';

  @override
  String get discoveryFilterByLanguage => 'Filteren op taal';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Alle talen';

  @override
  String get discoveryAllCategories => 'Alles';

  @override
  String get discoveryCategoryGaming => 'Gaming';

  @override
  String get discoveryCategoryMusic => 'Muziek';

  @override
  String get discoveryCategoryEntertainment => 'Amusement';

  @override
  String get discoveryCategoryEducation => 'Onderwijs';

  @override
  String get discoveryCategoryScienceAndTechnology =>
      'Wetenschap en technologie';

  @override
  String get discoveryCategoryContentCreator => 'Contentmaker';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime en manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Films en tv';

  @override
  String get discoveryCategoryOther => 'Overig';

  @override
  String get discoveryNoCommunitiesMatch => 'Geen communities gevonden.';

  @override
  String get discoveryJoinCommunity => 'Word lid van community';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Lid';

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
      other: '$countString leden',
      one: '$countString lid',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Geen beschrijving.';

  @override
  String get discoveryCommunities => 'Communities';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Kon geen lid worden van deze community';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Er is iets misgegaan. Probeer het over een ogenblik opnieuw.';

  @override
  String get discoveryJoinErrorFullTitle => 'Deze community is vol';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Deze community heeft de ledengrens bereikt, dus je kunt nu niet deelnemen.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Je hebt de communitylimiet bereikt';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Je bent lid van het maximale aantal communities. Verlaat er een en probeer het opnieuw.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Je kunt niet deelnemen aan deze community';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Je bent verbannen uit deze community.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Deze community is niet meer beschikbaar';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'De community staat mogelijk niet meer in Ontdekken of accepteert geen nieuwe leden meer. Vernieuw de pagina en je ziet deze niet meer.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Je gaat te snel';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Wacht even en probeer het opnieuw.';

  @override
  String get guildNavbarAddCommunity => 'Community toevoegen';

  @override
  String get guildNavbarHelp => 'Hulp';

  @override
  String get scrollIndicatorNew => 'Nieuw';

  @override
  String get scrollIndicatorNewMessages => 'Nieuwe berichten';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Map $folderName inklappen';
  }

  @override
  String get guildNavbarGuildSelected => 'geselecteerd';

  @override
  String get guildNavbarGuildUnread => 'ongelezen';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vermeldingen',
      one: '$count vermelding',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'gedempt';

  @override
  String get authShowPassword => 'Wachtwoord tonen';

  @override
  String get authHidePassword => 'Wachtwoord verbergen';

  @override
  String get authCheckStillWorking => 'Nog bezig…';

  @override
  String get authVerificationFailed =>
      'Verificatie mislukt. Probeer het opnieuw.';

  @override
  String get chatLoadingMessages => 'Berichten laden';

  @override
  String get friendsMessageFriend => 'Bericht';

  @override
  String get friendsFriendActions => 'Acties voor vrienden';

  @override
  String get friendsAcceptRequest => 'Vriendschapsverzoek accepteren';

  @override
  String get friendsDeclineRequest => 'Vriendschapsverzoek weigeren';

  @override
  String get friendsCancelRequest => 'Vriendschapsverzoek annuleren';

  @override
  String get friendsOpenInbox => 'Inbox';

  @override
  String get friendsPageTitle => 'Mijn vrienden';

  @override
  String get friendsActiveNowTitle => 'Nu actief';

  @override
  String get friendsActiveNowEmptyTitle => 'Het is nu stil...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Als vrienden actief zijn in spraakkanalen, verschijnt hun activiteit hier.';

  @override
  String get friendsTabOnline => 'Online';

  @override
  String get friendsTabAll => 'Alles';

  @override
  String get friendsTabPending => 'In behandeling';

  @override
  String get friendsTabBlocked => 'Geblokkeerd';

  @override
  String get friendsSearchOnline => 'Online vrienden zoeken';

  @override
  String get friendsSearchAll => 'Vrienden zoeken';

  @override
  String get friendsSearchPending => 'Openstaande verzoeken zoeken';

  @override
  String get friendsSearchBlocked => 'Geblokkeerde gebruikers zoeken';

  @override
  String get friendsEmptySearchTitle =>
      'Geen vrienden gevonden die overeenkomen met de zoekopdracht';

  @override
  String get friendsEmptySearchBody =>
      'Probeer een andere naam of controleer je spelling.';

  @override
  String get friendsEmptyOnlineTitle => 'Geen vrienden online';

  @override
  String get friendsEmptyOnlineBody =>
      'Als ze online komen, verschijnen ze hier.';

  @override
  String get friendsEmptyAllTitle => 'Nog geen vrienden';

  @override
  String get friendsEmptyAllBody =>
      'Waar we naartoe gaan, hebben we meer vrienden nodig.';

  @override
  String get friendsEmptyPendingTitle => 'Geen openstaande verzoeken';

  @override
  String get friendsEmptyPendingBody =>
      'Openstaande vriendschapsverzoeken verschijnen hier.';

  @override
  String get friendsEmptyBlockedBody => 'Je hebt niemand geblokkeerd.';

  @override
  String get friendsOutgoingStatus => 'Uitgaand vriendschapsverzoek';

  @override
  String get friendsBlockedStatus => 'Geblokkeerd';

  @override
  String get profileRemoveFriend => 'Vriend verwijderen';

  @override
  String get profileUnblockUser => 'Deblokkeer gebruiker';

  @override
  String get profileAcceptFriendRequest => 'Vriendschapsverzoek accepteren';

  @override
  String get profileCancelFriendRequest => 'Vriendschapsverzoek annuleren';

  @override
  String get profileSendFriendRequest => 'Vriend toevoegen';

  @override
  String get accountOverflowMenu => 'Accountopties';

  @override
  String get navHome => 'Start';

  @override
  String get navNotifications => 'Meldingen';

  @override
  String get navYou => 'Jij';

  @override
  String get guildFolderSettingsTitle => 'Mapinstellingen';

  @override
  String get guildFolderNameLabel => 'Mapnaam';

  @override
  String get guildFolderColorLabel => 'Mapkleur';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Pictogram tonen wanneer ingeklapt';

  @override
  String get guildFolderIconLabel => 'Mappictogram';

  @override
  String get guildFolderDelete => 'Map verwijderen';

  @override
  String get guildFolderIconFolder => 'Map';

  @override
  String get guildFolderIconStar => 'Ster';

  @override
  String get guildFolderIconHeart => 'Hart';

  @override
  String get guildFolderIconBookmark => 'Bladwijzer';

  @override
  String get guildFolderIconGameController => 'Gamecontroller';

  @override
  String get guildFolderIconShield => 'Afscherming';

  @override
  String get guildFolderIconMusicNote => 'Muzieknoot';

  @override
  String get guildFolderMarkAsRead => 'Map als gelezen markeren';

  @override
  String get guildBulkMuteCommunities => 'Communities dempen';

  @override
  String get guildBulkUnmuteCommunities => 'Dempen van communities opheffen';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Meldingsinstellingen community';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Privacyinstellingen community';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Sta @everyone en @here toe';

  @override
  String get guildBulkAllowRoleMentions => 'Rolvermeldingen toestaan';

  @override
  String get guildBulkEnableMobilePush => 'Mobiele pushmeldingen inschakelen';

  @override
  String get guildBulkDisableMobilePush => 'Mobiele pushmeldingen uitschakelen';

  @override
  String get guildBulkAllowDirectMessages => 'Directe berichten toestaan';

  @override
  String get guildBulkBlockDirectMessages => 'Blokkeer directe berichten';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Directe berichten van bots toestaan';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Directe berichten van bots blokkeren';

  @override
  String get guildNavbarGroupDm => 'Groeps-DM';

  @override
  String get guildNavbarCreateChannel => 'Kanaal aanmaken';

  @override
  String get guildNavbarChannelType => 'Kanaaltype';

  @override
  String get guildNavbarTextChannel => 'Tekstkanaal';

  @override
  String get guildNavbarTextChannelDescription =>
      'Berichten, afbeeldingen, GIF\'s en emoji\'s verzenden';

  @override
  String get guildNavbarVoiceChannel => 'Spraakkanaal';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Kom samen tot rust met spraak, video en scherm delen';

  @override
  String get guildNavbarLinkChannel => 'Kanaal koppelen';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Snelle toegang tot een externe website of bron';

  @override
  String get guildNavbarNameLabel => 'Naam';

  @override
  String get guildNavbarNewChannelHint => 'nieuw-kanaal';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://voorbeeld.nl';

  @override
  String get guildNavbarChannelTypeSelection => 'Kanaaltype selecteren';

  @override
  String get guildNavbarPrivateChannel => 'Privékanaal';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Alleen geselecteerde leden en rollen kunnen dit kanaal zien.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Leden of rollen toevoegen';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Leden of rollen zoeken';

  @override
  String get guildNavbarCreateCategory => 'Categorie aanmaken';

  @override
  String get guildNavbarNewCategoryHint => 'Nieuwe categorie';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Nodig vrienden uit voor $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Ontvangers gaan naar #$channelName';
  }

  @override
  String get guildNavbarSearchFriends => 'Vrienden zoeken';

  @override
  String get guildNavbarNoFriendsYet => 'Nog geen vrienden';

  @override
  String get guildNavbarNoResults => 'Geen resultaten';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Of stuur een uitnodigingslink naar een vriend:';

  @override
  String get guildNavbarInviteLink => 'Uitnodigingslink';

  @override
  String get guildNavbarCopy => 'Kopiëren';

  @override
  String get guildNavbarCopied => 'Gekopieerd!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Je uitnodigingslink verloopt over 7 dagen.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Deze uitnodigingslink verloopt nooit.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Uw uitnodigingslink verloopt over $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Uitnodigingslink bewerken';

  @override
  String get guildNavbarInviteLinkSettings => 'Instellingen uitnodigingslink';

  @override
  String get guildNavbarExpireAfter => 'Verloopt na';

  @override
  String get guildNavbarMaxUses => 'Maximaal aantal keer te gebruiken';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Tijdelijk lidmaatschap verlenen';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Leden worden verwijderd wanneer ze offline gaan, tenzij er een rol is toegewezen';

  @override
  String get guildNavbarCreateNewLink => 'Nieuwe link aanmaken';

  @override
  String get guildNavbarSent => 'Verzonden';

  @override
  String get guildNavbarInvite => 'Uitnodigen';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Community verlaten';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Weet je zeker dat je deze community wilt verlaten? Je kunt dan geen berichten meer zien.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Community verlaten';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Je berichten in deze community verwijderen?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Verwijder permanent alle berichten die je hier hebt verzonden, in elk kanaal. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Mijn berichten verwijderen';

  @override
  String get guildNavbarDeletedYourMessages => 'Je berichten zijn verwijderd';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Je berichten konden niet worden verwijderd';

  @override
  String get guildNavbarRemoveOverride => 'Aangepaste instelling verwijderen';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Gedempt tot $formattedDate';
  }

  @override
  String get channelMutedHint => 'Gedempt';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Alleen toegankelijk voor $productName medewerkers';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Uitnodigingen zijn momenteel gepauzeerd in deze community';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Uitnodigingen zijn gepauzeerd na een vermoedelijke raid';

  @override
  String get guildNavbarDurationNever => 'nooit';

  @override
  String get guildNavbarDuration30Minutes => '30 minuten';

  @override
  String get guildNavbarDuration1Hour => '1 uur';

  @override
  String get guildNavbarDuration6Hours => '6 uur';

  @override
  String get guildNavbarDuration12Hours => '12 uur';

  @override
  String get guildNavbarDuration1Day => '1 dag';

  @override
  String get guildNavbarDuration7Days => '7 dagen';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count seconden';
  }

  @override
  String get guildNavbarNever => 'Nooit';

  @override
  String get guildNavbarNoLimit => 'Geen limiet';

  @override
  String get guildNavbarOneUse => '1 keer';

  @override
  String guildNavbarUses(int count) {
    return '$count keer';
  }

  @override
  String get guildMenuMarkAsRead => 'Markeren als gelezen';

  @override
  String get guildMenuInviteMembers => 'Leden uitnodigen';

  @override
  String get guildMenuCommunitySettings => 'Community-instellingen';

  @override
  String get guildMenuEditCommunityProfile => 'Communityprofiel bewerken';

  @override
  String get guildMenuUnmuteCommunity => 'Dempen van community opheffen';

  @override
  String get guildMenuMuteCommunity => 'Community dempen';

  @override
  String get guildMenuHideMutedChannels => 'Gedempte kanalen verbergen';

  @override
  String get guildMenuDebugCommunity => 'Community debuggen';

  @override
  String get guildMenuCopyCommunityId => 'Community-ID kopiëren';

  @override
  String get guildMenuReportCommunity => 'Community melden';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Tot $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Algemeen';

  @override
  String get guildMenuSettingsRoles => 'Rollen en permissies';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Stickers';

  @override
  String get guildMenuSettingsSafetyModeration => 'Veiligheid en moderatie';

  @override
  String get guildMenuSettingsActivityLog => 'Activiteitenlogboek';

  @override
  String get guildMenuSettingsWebhooks => 'Webhooks';

  @override
  String get guildMenuSettingsDiscovery => 'Ontdekken';

  @override
  String get guildMenuSettingsMembers => 'Leden';

  @override
  String get guildMenuSettingsInviteLinks => 'Uitnodigingen';

  @override
  String get guildMenuSettingsBans => 'Verbanningen';

  @override
  String get guildMenuSettingsChannels => 'Kanalen';

  @override
  String get guildSettingsNoPermission =>
      'Je hebt geen toestemming om dit instellingentabblad te bekijken.';

  @override
  String get guildSettingsOverviewIconTitle => 'Pictogram';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banner';

  @override
  String get guildSettingsOverviewNameTitle => 'Naam';

  @override
  String get guildSettingsOverviewNameHint => 'Mijn geweldige community';

  @override
  String get guildSettingsCreateRole => 'Rol aanmaken';

  @override
  String get guildSettingsRolesListTitle => 'Rollen';

  @override
  String get guildSettingsRolesNewRole => 'Nieuwe rol';

  @override
  String get guildSettingsRolesDeleteRole => 'Rol verwijderen';

  @override
  String get guildSettingsRolesBackToRoles => 'Terug naar rollen';

  @override
  String get guildSettingsBackToSettings => 'Terug naar instellingen';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Bewerken \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Rolinstellingen en -machtigingen configureren';

  @override
  String get guildSettingsRolesDisplaySection => 'Weergave';

  @override
  String get guildSettingsRolesRoleName => 'Rolnaam';

  @override
  String get guildSettingsRolesRoleColor => 'Rolkleur';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Typ een kleur (hex, rgb(), hsl() of naam) of gebruik de kiezer.';

  @override
  String get guildSettingsRolesShowSeparately =>
      'Deze rol afzonderlijk weergeven';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Toont leden met deze rol in een eigen sectie in de ledenlijst.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Vermeldingen voor deze rol toestaan';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Leden met de \"$permission\"-permissie kunnen rollen altijd vermelden, ongeacht deze instelling.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Rolpictogram';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Upload een afbeelding of kies een emoji. Naast de naam van leden staat het pictogram van hun hoogste rol met een pictogram.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Minimaal $minimumSize, maximaal $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Rolpictogram uploaden';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Huidig rolpictogram, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Huidig rolpictogram, geüploade afbeelding';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Emoji kiezen';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Afbeelding uploaden';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Pictogram verwijderen';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Geanimeerde pictogrammen worden niet ondersteund. Gebruik een statische afbeelding.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Dit bestandstype wordt niet ondersteund. Ondersteunde typen zijn $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Deze afbeelding kon niet worden geladen. Probeer een andere.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Zo worden berichten weergegeven';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Rolpictogram, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Rolpictogram bijsnijden';

  @override
  String get roleIconCropSave => 'Pictogram opslaan';

  @override
  String get roleIconCropSkip => 'Bijsnijden overslaan';

  @override
  String get roleIconCropFailed =>
      'Bijsnijden van pictogram mislukt. Probeer het opnieuw.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Sleep om het rolpictogram te verplaatsen en gebruik het scrollwiel of een knijpbeweging om te zoomen. De aanbevolen minimale grootte is $minimumWidth×$minimumHeight pixels.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Gebruik deze knop om snel alle machtigingen te wissen.';

  @override
  String get guildSettingsRolesClearPermissions => 'Machtigingen wissen';

  @override
  String get guildSettingsRolesPermissionsSection => 'Machtigingen';

  @override
  String get guildSettingsRolesSearchPermissions => 'Machtigingen zoeken';

  @override
  String get guildSettingsRolesDenseLayout => 'Compacte weergave';

  @override
  String get guildSettingsRolesComfyLayout => 'Comfortabele lay-out';

  @override
  String get guildSettingsRolesSingleColumn => 'Enkele kolom';

  @override
  String get guildSettingsRolesTwoColumns => 'Twee kolommen';

  @override
  String get guildSettingsRolesNoPermissionsFound =>
      'Geen machtigingen gevonden';

  @override
  String get guildSettingsRolesHoistOrder =>
      'Volgorde van apart weergegeven rollen';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Terugzetten naar standaard';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Versleep rollen om de volgorde aan te passen waarin ze in de ledenlijst verschijnen.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Geen afzonderlijk weergegeven rollen. Schakel \"Deze rol afzonderlijk weergeven\" in bij een rol om deze hier te zien.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Je hebt de \"$permission\"-permissie nodig om deze permissies te bewerken';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Je kunt geen rol bewerken die gelijk is aan of hoger is dan je hoogste rol';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Je kunt geen machtiging toekennen die je zelf niet hebt';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Je kunt deze toestemming niet verwijderen omdat je deze dan ook voor jezelf verwijdert';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Rollen succesvol bijgewerkt';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rol succesvol aangemaakt';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rol succesvol verwijderd';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Volgorde van apart weergegeven rollen teruggezet naar standaard';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Rolnaam is vereist';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Geef de rol een naam voordat je opslaat.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Rol kon niet worden aangemaakt';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Rollen konden niet worden bijgewerkt';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Rol kon niet worden verwijderd';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\" kon niet worden verwijderd. Probeer het opnieuw.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Volgorde van apart weergegeven rollen kon niet worden hersteld';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Probeer het over een ogenblik opnieuw.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Weet je zeker dat je de rol $name wilt verwijderen? Leden met deze rol zullen deze niet langer hebben.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Hele community';

  @override
  String get permissionCategoryMessagesMedia => 'Berichten en media';

  @override
  String get permissionCategoryModeration => 'Moderatie';

  @override
  String get permissionCategoryChannelAccess => 'Kanaaltoegang';

  @override
  String get permissionCategoryChannelManagement => 'Kanaalbeheer';

  @override
  String get permissionCategoryAudioVideo => 'Audio en video';

  @override
  String get permissionAdministrator => 'Beheerder';

  @override
  String get permissionAdministratorDescription =>
      'Verleent alle rechten en omzeilt kanaalbeperkingen. Zeer gevoelig.';

  @override
  String get permissionViewActivityLog => 'Activiteitenlogboek bekijken';

  @override
  String get permissionViewActivityLogDescription =>
      'Lees het activiteitenlogboek van de community met wijzigingen en moderatieacties.';

  @override
  String get permissionManageCommunity => 'Community beheren';

  @override
  String get permissionManageCommunityDescription =>
      'Bewerk algemene instellingen zoals naam, beschrijving en pictogram.';

  @override
  String get permissionManageRoles => 'Rollen beheren';

  @override
  String get permissionManageRolesDescription =>
      'Rollen onder je hoogste rol maken, bewerken of verwijderen. Hiermee kun je ook aangepaste toegangsrechten voor kanalen bewerken.';

  @override
  String get permissionManageChannels => 'Kanalen beheren';

  @override
  String get permissionManageChannel => 'Kanaal beheren';

  @override
  String get permissionManageChannelDescription =>
      'Wijzig de naam en instellingen van dit kanaal.';

  @override
  String get permissionManagePermissions => 'Machtigingen beheren';

  @override
  String get permissionManagePermissionsDescription =>
      'Aangepaste toegangsrechten voor rollen en leden in dit kanaal bewerken.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Webhooks voor dit kanaal maken, bewerken of verwijderen.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Bekijk de ledenlijst van dit kanaal.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Beheer uitnodigingslinks voor dit kanaal.';

  @override
  String get permissionOverwriteDeny => 'Weigeren';

  @override
  String get permissionOverwriteInherit => 'Neutraal (overnemen)';

  @override
  String get permissionOverwriteAllow => 'Toestaan';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Gebruik deze knoppen om snel alle machtigingen in te stellen.';

  @override
  String get permissionManageChannelsDescription =>
      'Kanalen en categorieën maken, bewerken of verwijderen.';

  @override
  String get permissionKickMembers => 'Leden uit community verwijderen';

  @override
  String get permissionBanMembers => 'Leden verbannen';

  @override
  String get permissionCreateInviteLinks => 'Uitnodigingslinks aanmaken';

  @override
  String get permissionChangeOwnNickname => 'Eigen bijnaam wijzigen';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Je eigen bijnaam bijwerken.';

  @override
  String get permissionManageNicknames => 'Bijnamen beheren';

  @override
  String get permissionManageNicknamesDescription =>
      'Bijnamen van andere leden wijzigen.';

  @override
  String get permissionCreateEmojiStickers => 'Emoji en stickers maken';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Nieuwe emoji en stickers uploaden en je eigen creaties beheren.';

  @override
  String get permissionManageEmojiStickers => 'Emoji en stickers beheren';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Emoji en stickers bewerken of verwijderen die door andere leden zijn gemaakt.';

  @override
  String get permissionManageWebhooks => 'Webhooks beheren';

  @override
  String get permissionManageWebhooksDescription =>
      'Webhooks maken, bewerken of verwijderen.';

  @override
  String get permissionSendMessages => 'Berichten verzenden';

  @override
  String get permissionSendTtsMessages => 'TTS-berichten verzenden';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Stuur tekst-naar-spraakberichten.';

  @override
  String get permissionManageMessages => 'Berichten beheren';

  @override
  String get permissionManageMessagesDescription =>
      'Berichten van andere leden verwijderen. Vastzetten wordt afzonderlijk beheerd.';

  @override
  String get permissionPinMessages => 'Berichten vastzetten';

  @override
  String get permissionEmbedLinks => 'Links insluiten';

  @override
  String get permissionAttachFiles => 'Bestanden bijvoegen';

  @override
  String get permissionMentionEveryone => '@everyone/@here en @rol gebruiken';

  @override
  String get permissionMentionEveryoneDescription =>
      'Vermeld iedereen of een rol (zelfs als de rol niet is ingesteld als vermeldbaar).';

  @override
  String get permissionUseExternalEmoji => 'Externe emoji gebruiken';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Emoji gebruiken van andere communities.';

  @override
  String get permissionUseExternalStickers => 'Externe stickers gebruiken';

  @override
  String get permissionAddReactions => 'Reacties toevoegen';

  @override
  String get permissionAddReactionsDescription =>
      'Nieuwe reacties toevoegen aan berichten.';

  @override
  String get permissionBypassSlowmode => 'Slowmodus omzeilen';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Negeer de limieten voor hoe snel je berichten in een kanaal kunt versturen.';

  @override
  String get permissionTimeOutMembers => 'Leden een time-out geven';

  @override
  String get permissionTimeOutMembersDescription =>
      'Voorkom gedurende een bepaalde tijd dat leden berichten versturen, reageren en deelnemen aan spraakkanalen.';

  @override
  String get permissionViewChannel => 'Kanaal bekijken';

  @override
  String get permissionViewChannelMembers => 'Kanaalleden bekijken';

  @override
  String get permissionViewChannelMembersDescription =>
      'Bekijk de ledenlijst voor kanalen in deze community.';

  @override
  String get permissionConnect => 'Verbinden';

  @override
  String get permissionSpeak => 'Spreken';

  @override
  String get permissionStreamVideo => 'Video streamen';

  @override
  String get permissionUseVoiceActivity => 'Spraakactiviteit gebruiken';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Zonder deze machtiging is push-to-talk vereist.';

  @override
  String get permissionPrioritySpeaker => 'Prioriteitsspreker';

  @override
  String get permissionMuteMembers => 'Leden dempen';

  @override
  String get permissionDeafenMembers => 'Geluid voor leden uitschakelen';

  @override
  String get permissionMoveMembers => 'Leden verplaatsen';

  @override
  String get permissionMoveMembersDescription =>
      'Sleep leden tussen kanalen waartoe ze toegang hebben.';

  @override
  String get permissionSetVoiceRegion => 'Spraakregio instellen';

  @override
  String get permissionManageThreads => 'Threads beheren';

  @override
  String get permissionManageThreadsDescription =>
      'Threads hernoemen, archiveren, vergrendelen en verwijderen, hun slowmodus instellen en privéthreads bekijken.';

  @override
  String get permissionCreatePublicThreads => 'Openbare threads maken';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Threads starten die iedereen kan zien die het kanaal kan bekijken.';

  @override
  String get permissionCreatePrivateThreads => 'Privéthreads maken';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Threads starten die alleen op uitnodiging toegankelijk zijn.';

  @override
  String get permissionSendMessagesInThreads =>
      'Berichten verzenden in threads';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Berichten versturen in threads en forumposts.';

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
  String get threadErrorArchived => 'Deze thread is gearchiveerd.';

  @override
  String get threadErrorLocked =>
      'Deze thread is vergrendeld. Alleen moderators kunnen erin posten of hem heropenen.';

  @override
  String get threadErrorAlreadyCreated =>
      'Er bestaat al een thread voor dit bericht.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Deze community heeft het maximum aantal actieve threads bereikt.';

  @override
  String get threadErrorMaxMembers =>
      'Deze thread heeft het maximum aantal leden bereikt.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Er kan maar één post worden vastgezet in dit forum.';

  @override
  String get threadErrorMaxForumTags =>
      'Een forum kan maximaal 20 tags hebben.';

  @override
  String get threadErrorTagNamesUnique => 'Tagnamen moeten uniek zijn.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Voeg een tag toe die iedereen kan gebruiken voordat je tags verplicht maakt.';

  @override
  String get threadErrorTagRequired => 'Kies minstens één tag voor deze post.';

  @override
  String get threadErrorUnknownTag =>
      'Een van de geselecteerde tags bestaat niet meer.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Deze meldingsinstellingen zijn niet geldig voor een thread.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Posts worden nog geïndexeerd. Probeer het zo meteen opnieuw.';

  @override
  String get threadErrorInvalidChannelType =>
      'Deze actie is niet beschikbaar in dit kanaal.';

  @override
  String get threadCreate => 'Thread maken';

  @override
  String get threadName => 'Naam van thread';

  @override
  String get threadNameRequired => 'Geef de thread een naam.';

  @override
  String get threadNewThreadPlaceholder => 'Nieuwe thread';

  @override
  String get threadPrivate => 'Privéthread';

  @override
  String get threadPrivateDescription =>
      'Alleen mensen die je uitnodigt en moderators kunnen deze thread zien.';

  @override
  String get threadStarterMessage => 'Bericht';

  @override
  String get threadStarterMessagePlaceholder =>
      'Voer een bericht in om het gesprek te starten!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Je kunt over $seconds seconden een nieuwe thread starten.',
      one: 'Je kunt over $seconds seconde een nieuwe thread starten.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Kon de thread niet starten: $detail';
  }

  @override
  String get threadBrowserTitle => 'Threads';

  @override
  String get threadBrowserActive => 'Actief';

  @override
  String get threadBrowserArchived => 'Gesloten';

  @override
  String get threadBrowserJoined => 'Lid geworden';

  @override
  String get threadBrowserOtherActive => 'Andere actieve threads';

  @override
  String get threadBrowserPublic => 'Openbare threads';

  @override
  String get threadBrowserPrivate => 'Privéthreads';

  @override
  String get threadBrowserEmpty =>
      'Er zijn geen threads. Blijf gefocust op een gesprek met een thread, een tijdelijk tekstkanaal.';

  @override
  String get threadBrowserArchivedEmpty => 'Er zijn geen gesloten threads.';

  @override
  String get threadBrowserLoadMore => 'Meer laden';

  @override
  String get threadBrowserSearch => 'Threads zoeken';

  @override
  String get threadBrowserSearchEmpty => 'Geen threads gevonden';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Probeer een andere naam of controleer het andere tabblad.';

  @override
  String get threadBrowserSearchFailed =>
      'Kon de threads niet doorzoeken. Probeer het later opnieuw.';

  @override
  String get threadBrowserSearchIndexing =>
      'Zoeken wordt klaargemaakt voor deze community. Probeer het zo meteen opnieuw...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count berichten',
      one: '$count bericht',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Sommige vermelde rollen zijn niet aan deze thread toegevoegd.';

  @override
  String get threadMembers => 'Leden van thread';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leden',
      one: '$count lid',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty =>
      'Nog niemand is lid geworden van deze thread.';

  @override
  String threadRemoveMember(String name) {
    return '$name uit thread verwijderen';
  }

  @override
  String get threadJoin => 'Lid worden van thread';

  @override
  String get threadLeave => 'Thread verlaten';

  @override
  String get threadJoinNotice =>
      'Word lid van deze thread om deze in je kanaallijst te volgen en meldingen te ontvangen.';

  @override
  String get threadArchivedNotice =>
      'Deze thread is gesloten. Als je een bericht stuurt, wordt deze weer geopend.';

  @override
  String get threadLockedNotice =>
      'Deze thread is vergrendeld. Alleen moderators kunnen berichten sturen.';

  @override
  String get threadArchive => 'Thread sluiten';

  @override
  String get threadUnarchive => 'Thread weer openen';

  @override
  String get threadLock => 'Thread vergrendelen';

  @override
  String get threadUnlock => 'Thread ontgrendelen';

  @override
  String get threadDelete => 'Thread verwijderen';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Weet je zeker dat je $threadName wilt verwijderen? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get threadDeleted => 'Thread verwijderd';

  @override
  String get threadMarkAsRead => 'Markeren als gelezen';

  @override
  String get threadMute => 'Thread dempen';

  @override
  String get threadUnmute => 'Dempen van thread opheffen';

  @override
  String get threadMuted => 'Thread gedempt';

  @override
  String get threadUnmuted => 'Dempen van thread opgeheven';

  @override
  String get threadNotificationSettings => 'Meldingsinstellingen';

  @override
  String get threadNotificationParentDefault => 'Kanaalstandaard gebruiken';

  @override
  String get threadCopyLink => 'Link kopiëren';

  @override
  String get threadCopyId => 'Thread-ID kopiëren';

  @override
  String get threadMoreOptions => 'Meer opties';

  @override
  String get threadSettings => 'Threadinstellingen';

  @override
  String get threadSettingsSaved => 'Threadinstellingen opgeslagen';

  @override
  String get threadAutoArchive => 'Verbergen na inactiviteit';

  @override
  String get threadAutoArchiveDescription =>
      'De thread wordt niet meer in de kanaallijst getoond na deze periode van inactiviteit.';

  @override
  String get threadDefaultAutoArchive => 'Standaard verbergen na inactiviteit';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Nieuwe threads worden niet meer in de kanaallijst getoond na deze periode van inactiviteit.';

  @override
  String get threadDefaultSlowmode => 'Standaard slowmodus voor threads';

  @override
  String get threadAutoArchiveOneHour => '1 uur';

  @override
  String get threadAutoArchiveOneDay => '24 uur';

  @override
  String get threadAutoArchiveThreeDays => '3 dagen';

  @override
  String get threadAutoArchiveOneWeek => '1 week';

  @override
  String get threadInvitable => 'Iedereen toestaan om uit te nodigen';

  @override
  String get threadInvitableDescription =>
      'Leden van deze privéthread kunnen andere mensen toevoegen.';

  @override
  String threadStartedBy(String name) {
    return 'Gestart door $name';
  }

  @override
  String get threadStarterDeleted => 'Origineel bericht is verwijderd.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username heeft een thread gestart: $threadLink. Bekijk $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'alle threads';

  @override
  String get systemThreadCreatedThreadFallback => 'een thread';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username heeft een thread gestart.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Nog geen aangepaste emoji.';

  @override
  String get guildSettingsStickersEmpty => 'Nog geen aangepaste stickers.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Ledenverificatie';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Kies waaraan leden moeten voldoen voordat ze berichten kunnen plaatsen of communityleden een DM kunnen sturen.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Leden met rollen kunnen deze controles omzeilen. Voor openbare ruimtes raden we aan verificatie in te schakelen.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Communities die in Ontdekken staan, hebben minimaal e-mailverificatie nodig. Je kunt \"Geen\" niet kiezen zolang je community in Ontdekken staat.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Inhoud voor volwassenen en inhoudswaarschuwingen';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Configureer de labeling van volwassen inhoud en optionele inhoudswaarschuwingen voor leden.';

  @override
  String get guildSettingsModerationMatureToggle => 'Inhoud voor volwassenen';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Markeer deze community als inhoud voor volwassenen.';

  @override
  String get guildSettingsVerificationNone => 'Geen';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Geen verificatie vereist.';

  @override
  String get guildSettingsVerificationLow => 'Laag';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Vereist een geverifieerd e-mailadres.';

  @override
  String get guildSettingsVerificationMedium => 'Gemiddeld';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Vereist een geverifieerd e-mailadres en een account dat minstens 5 minuten oud is.';

  @override
  String get guildSettingsVerificationHigh => 'Hoog';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Vereist alles van het niveau Gemiddeld, plus dat je minimaal 10 minuten lid bent van de community.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Houd moderatoracties bij in de hele community.';

  @override
  String get guildSettingsAuditLogEmpty => 'Nog geen logboeken';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Moderatieacties en communitywijzigingen verschijnen hier.';

  @override
  String get guildSettingsAuditLogFilterFailed =>
      'Couldn\'t load that filter. Choose it again to retry.';

  @override
  String get guildSettingsAuditLogLoadMoreFailed =>
      'Couldn\'t load older entries.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Alle gebruikers';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Alle acties';

  @override
  String get guildSettingsAuditLogNoReason => 'Geen reden opgegeven.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Onbekende gebruiker';

  @override
  String get guildSettingsAuditLogReason => 'Reden';

  @override
  String get guildSettingsAuditLogSomeone => 'iemand';

  @override
  String get guildSettingsAuditLogSomething => 'iets';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'onbekende entiteit';

  @override
  String get guildSettingsAuditLogNothing => 'niets';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Onbekend doel';

  @override
  String get auditLogActionGuildUpdate => 'Community bijgewerkt';

  @override
  String get auditLogActionChannelCreate => 'Kanaal aangemaakt';

  @override
  String get auditLogActionChannelUpdate => 'Kanaal bijgewerkt';

  @override
  String get auditLogActionChannelDelete => 'Kanaal verwijderd';

  @override
  String get auditLogActionThreadCreate => 'Thread aangemaakt';

  @override
  String get auditLogActionThreadUpdate => 'Thread bijgewerkt';

  @override
  String get auditLogActionThreadDelete => 'Thread verwijderd';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Kanaaloverheersing toegevoegd';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Kanaaloverheersing bijgewerkt';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Kanaaloverheersing verwijderd';

  @override
  String get auditLogActionMemberKick => 'Lid verwijderd';

  @override
  String get auditLogActionMemberPrune => 'Leden opgeschoond';

  @override
  String get auditLogActionMemberBanAdd => 'Lid verbannen';

  @override
  String get auditLogActionMemberBanRemove => 'Verbanning van lid opgeheven';

  @override
  String get auditLogActionMemberUpdate => 'Lid bijgewerkt';

  @override
  String get auditLogActionMemberRoleUpdate => 'Rollen van lid bijgewerkt';

  @override
  String get auditLogActionMemberMove => 'Lid verplaatst';

  @override
  String get auditLogActionMemberDisconnect => 'Verbinding van lid verbroken';

  @override
  String get auditLogActionBotAdd => 'Bot toegevoegd';

  @override
  String get auditLogActionRoleCreate => 'Rol aangemaakt';

  @override
  String get auditLogActionRoleUpdate => 'Rol bijgewerkt';

  @override
  String get auditLogActionRoleDelete => 'Rol verwijderd';

  @override
  String get auditLogActionInviteCreate => 'Uitnodiging aangemaakt';

  @override
  String get auditLogActionInviteUpdate => 'Uitnodiging bijgewerkt';

  @override
  String get auditLogActionInviteDelete => 'Uitnodiging verwijderd';

  @override
  String get auditLogActionWebhookCreate => 'Webhook aangemaakt';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook bijgewerkt';

  @override
  String get auditLogActionWebhookDelete => 'Webhook verwijderd';

  @override
  String get auditLogActionEmojiCreate => 'Emoji aangemaakt';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji bijgewerkt';

  @override
  String get auditLogActionEmojiDelete => 'Emoji verwijderd';

  @override
  String get auditLogActionStickerCreate => 'Sticker gemaakt';

  @override
  String get auditLogActionStickerUpdate => 'Sticker bijgewerkt';

  @override
  String get auditLogActionStickerDelete => 'Sticker verwijderd';

  @override
  String get auditLogActionMessageDelete => 'Bericht verwijderd';

  @override
  String get auditLogActionMessageBulkDelete => 'Berichten verwijderd';

  @override
  String get auditLogActionMessagePin => 'Bericht vastgezet';

  @override
  String get auditLogActionMessageUnpin => 'Bericht niet meer vastgezet';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor heeft de community-instellingen bijgewerkt.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor heeft het kanaal $target aangemaakt.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor heeft het kanaal $target bijgewerkt.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor heeft het kanaal $target verwijderd.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor heeft de thread $target gestart.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor heeft de thread $target bijgewerkt.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor heeft de thread $target verwijderd.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor heeft kanaaltoestemmingen toegevoegd voor $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor heeft kanaaltoestemmingen toegevoegd voor $target in $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor heeft kanaaltoestemmingen bijgewerkt voor $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor heeft kanaaltoestemmingen voor $target bijgewerkt in $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor heeft kanaaltoestemmingen voor $target verwijderd.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor heeft kanaaltoestemmingen voor $target verwijderd in $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor heeft $target verwijderd.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor heeft $target verbannen.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor heeft $target gedeblokkeerd.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor heeft $target bijgewerkt.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor heeft rollen bijgewerkt voor $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor heeft inactieve leden verwijderd.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor heeft leden die $days dagen inactief waren, verwijderd.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor heeft $target naar een ander spraakkanaal verplaatst.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor heeft $target naar $channel verplaatst.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor heeft $target verwijderd uit spraak.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor heeft de bot $target toegevoegd.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor heeft de rol $target aangemaakt.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor heeft de rol $target bijgewerkt.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor heeft de rol $target verwijderd.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor heeft de uitnodiging $target aangemaakt.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor heeft de uitnodiging $target aangemaakt voor $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor heeft de uitnodiging $target bijgewerkt.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor heeft de uitnodiging $target voor $channel bijgewerkt.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor heeft de uitnodiging $target verwijderd.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor heeft de uitnodiging $target voor $channel verwijderd.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor heeft de webhook $target aangemaakt.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor heeft de webhook $target bijgewerkt.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor heeft de webhook $target verwijderd.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor heeft de emoji $target toegevoegd.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor heeft de emoji $target bijgewerkt.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor heeft de emoji $target verwijderd.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor heeft de sticker $target toegevoegd.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor heeft de sticker $target bijgewerkt.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor heeft de sticker $target verwijderd.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor heeft een bericht verwijderd.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor heeft een bericht verwijderd in $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor heeft meerdere berichten verwijderd.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor heeft $count berichten verwijderd.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor heeft meerdere berichten verwijderd in $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor heeft $count berichten verwijderd in $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor heeft een bericht vastgepind.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor heeft een bericht vastgepind in $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor heeft een bericht losgemaakt.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor heeft een bericht verwijderd uit $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor heeft een auditactie uitgevoerd op $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return '$field gewijzigd van $oldValue naar $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Stel $field in op $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return '$field gewist (was $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Bijgewerkt $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'De community is hernoemd naar $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'De community-afbeelding is bijgewerkt.';

  @override
  String get auditLogChangePausedInvites => 'Uitnodigingen gepauzeerd.';

  @override
  String get auditLogChangeResumedInvites => 'Uitnodigingen hervat.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Losse banner ingeschakeld.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Losse banner uitgeschakeld.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Flexibele tekstkanaalnamen toegestaan.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Flexibele tekstkanaalnamen niet langer toegestaan.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Kroon van de community-eigenaar verborgen.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Kroon van de community-eigenaar niet langer verborgen.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Anderen toegestaan de emoji\'s van deze community te klonen.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Anderen niet langer toegestaan de emoji\'s van deze community te klonen.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Anderen toegestaan de stickers van deze community te klonen.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Anderen niet langer toegestaan de stickers van deze community te klonen.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'De kanaalnaam is gewijzigd naar $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Heeft het onderwerp gewist.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Het onderwerp is gewijzigd naar $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Volwassen inhoud ingeschakeld.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Maturity-inhoud uitgeschakeld.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Nickname ingesteld op $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Nickname $nickname verwijderd.';
  }

  @override
  String get auditLogChangeMutedMember => 'Het lid gedempt.';

  @override
  String get auditLogChangeUnmutedMember => 'Het lid gedempt.';

  @override
  String get auditLogChangeDeafenedMember => 'Het lid gedempt.';

  @override
  String get auditLogChangeUndeafenedMember => 'Het lid weer toegelaten.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Toegevoegd $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Verwijderde $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Het rolpictogram ingesteld op $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Het rolpictogram gewijzigd van $oldEmoji naar $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Het rolpictogram verwijderd';

  @override
  String get auditLogChangeRoleIconSet =>
      'Een aangepast rolpictogram ingesteld';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Het aangepaste rolpictogram gewijzigd';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Het aangepaste rolpictogram is verwijderd';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanaal: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Bericht: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Uitgenodigd door $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count berichten verwijderd.',
      one: '$count bericht verwijderd.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leden verwijderd.',
      one: '$count lid verwijderd.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Deze uitnodiging verloopt nooit.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Verleent tijdelijk lidmaatschap.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Verleent permanent lidmaatschap.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Bekijk en beheer elke webhook die is ingesteld voor je community.';

  @override
  String get guildSettingsWebhooksEmpty => 'Geen webhooks';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Deze community heeft nog geen webhooks. Ga naar $channelSettingsPath om er een te maken.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Je hebt de \"$permission\"-permissie nodig om webhooks voor deze community te bekijken en te bewerken.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => 'Webhooks laden mislukt';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Er is een fout opgetreden bij het laden van de webhooks. Probeer het opnieuw.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhooks bijgewerkt';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'Webhooks bijwerken mislukt';

  @override
  String get guildSettingsUnknownChannel => 'Onbekend kanaal';

  @override
  String get guildSettingsCopiedUrl => 'URL gekopieerd naar klembord';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Zet je community in Ontdekken, zodat anderen deze kunnen vinden en lid kunnen worden.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'Niet genoeg leden';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leden',
      one: '$count lid',
    );
    return 'Je community heeft minimaal $_temp0 nodig om in Ontdekken te kunnen worden vermeld.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Status:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'In behandeling';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Goedgekeurd';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Geweigerd';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Verwijderd';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Reden: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Je community staat in Ontdekken. Je kunt je vermelding hieronder bijwerken of intrekken om deze te verwijderen.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Je aanvraag wacht op beoordeling. Je kunt de gegevens van je vermelding nog bijwerken of de aanvraag intrekken.';

  @override
  String get guildSettingsDiscoveryCategory => 'Categorie';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Kies de categorie die het beste bij je community past. Je kunt dit op elk moment wijzigen.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Hoofdtaal';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'De taal die de meeste mensen in je community spreken. Hiermee worden de resultaten in Ontdekken gefilterd.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Beschrijving';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Beschrijf waar je community over gaat';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'Een beschrijving is vereist.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Beschrijving moet minimaal $minLength tekens lang zijn.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Beschrijving mag niet langer zijn dan $maxLength tekens.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Aangepaste tags';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Met maximaal $maxTags tags vinden mensen je community makkelijker. Ze verschijnen wanneer mensen zoeken in Ontdekken.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Voeg een tag toe en druk op Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Toevoegen';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Tag $tag verwijderen';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Tag kon niet worden toegevoegd';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Tags moeten 2 tot $maxLength alfanumerieke tekens lang zijn.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Je kunt maximaal $maxTags tags toevoegen.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Toepassen';

  @override
  String get guildSettingsDiscoverySave => 'Opslaan';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Intrekken';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Aanvraag voor Ontdekken verzonden';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Vermelding in Ontdekken bijgewerkt';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Aanvraag voor Ontdekken ingetrokken';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Aanvraag kon niet worden ingetrokken';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Probeer het over een ogenblik opnieuw.';

  @override
  String get guildSettingsMembersSearchHint => 'Zoeken op gebruikersnaam of ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count leden';
  }

  @override
  String get guildMembersRecentTitle => 'Nieuwe leden';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Toont $displayedCount van $totalCount leden';
  }

  @override
  String get guildMembersSort => 'Sorteren';

  @override
  String get guildSettingsMembersSortNewest => 'Nieuwste eerst';

  @override
  String get guildMembersSortOldest => 'Oudste eerst';

  @override
  String get guildMembersColumnName => 'Naam';

  @override
  String get guildMembersColumnMemberSince => 'Lid sinds';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Lid geworden van $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Manier van lid worden';

  @override
  String get guildMembersColumnRoles => 'Rollen';

  @override
  String get guildMembersFilterMemberSince =>
      'Filteren op datum van lid worden';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filteren op aanmaakdatum account';

  @override
  String get guildMembersFilterJoinMethod =>
      'Filteren op manier van lid worden';

  @override
  String get guildMembersFilterRoles => 'Filteren op rollen';

  @override
  String get guildMembersFilterAll => 'Alles';

  @override
  String get guildMembersFilterPast1Hour => 'Afgelopen uur';

  @override
  String get guildMembersFilterPast24Hours => 'Afgelopen 24 uur';

  @override
  String get guildMembersFilterPast7Days => 'Afgelopen 7 dagen';

  @override
  String get guildMembersFilterPast2Weeks => 'Afgelopen 2 weken';

  @override
  String get guildMembersFilterPast3Weeks => 'Afgelopen 3 weken';

  @override
  String get guildMembersFilterPast4Weeks => 'Afgelopen 4 weken';

  @override
  String get guildMembersFilterPast3Months => 'Afgelopen 3 maanden';

  @override
  String get guildMembersFilterCustomRange => 'Aangepast bereik...';

  @override
  String get guildMembersDateRangeTitle => 'Aangepast datumbereik';

  @override
  String get guildMembersDateAfter => 'Na datum';

  @override
  String get guildMembersDateBefore => 'Vóór datum';

  @override
  String get guildMembersClearAll => 'Alles wissen';

  @override
  String get guildMembersRowsPerPage => 'Rijen per pagina';

  @override
  String get guildMembersEmptySearch =>
      'Niemand komt overeen met deze zoekopdracht.';

  @override
  String get guildMembersLoadError =>
      'Er is iets misgegaan bij het laden van de leden. Probeer het later opnieuw.';

  @override
  String get guildMembersIndexing => 'Leden indexeren…';

  @override
  String get guildMembersJoinSourceCreator => 'Communitymaker';

  @override
  String get guildMembersJoinSourceInvite => 'Uitnodigen';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Uitnodiging ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Uitgenodigd door $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Aangepaste URL';

  @override
  String get guildMembersJoinSourceBotInvite => 'Botuitnodiging';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Platformbeheerder';

  @override
  String get guildMembersJoinSourceDiscovery => 'Ontdekken';

  @override
  String get guildMembersJoinMethodUnknown => 'Onbekend';

  @override
  String get guildMembersCommunityOwner => 'Community-eigenaar';

  @override
  String get guildMembersViewAllRoles => 'Alle rollen bekijken';

  @override
  String get guildMembersJoinedJustNow => 'Zojuist';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten geleden',
      one: '$count minuut geleden',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uur geleden',
      one: '$count uur geleden',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Leden';

  @override
  String get guildSettingsInvitesTitle => 'Uitnodigingen';

  @override
  String get guildSettingsInvitesDescription =>
      'Bekijk alle uitnodigingen voor deze community. Om een nieuwe uitnodiging te maken, ga naar een kanaal en gebruik de uitnodigingsknop.';

  @override
  String get guildSettingsInvitesEmpty => 'Geen uitnodigingslinks';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Deze community heeft nog geen uitnodigingslinks. Ga naar een kanaal en maak een uitnodiging aan om mensen uit te nodigen.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Uitnodigingen laden mislukt';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Er is een fout opgetreden bij het laden van de uitnodigingen. Probeer het opnieuw.';

  @override
  String get guildSettingsInvitesTryAgain => 'Opnieuw proberen';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Toon aanmaakdatum in plaats van vervaldatum';

  @override
  String get guildSettingsInvitesPauseInvites => 'Uitnodigingen pauzeren';

  @override
  String get guildSettingsInvitesEnableInvites => 'Uitnodigingen inschakelen';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Uitnodigingen voor deze community pauzeren';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Uitnodigingen voor deze community inschakelen';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Uitnodigingen pauzeren? Nieuwe gebruikers kunnen niet deelnemen via uitnodigingslinks totdat je ze opnieuw inschakelt. Bestaande leden worden niet beïnvloed.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Uitnodigingen inschakelen? Gebruikers kunnen dan weer via uitnodigingslinks lid worden van deze community.';

  @override
  String get guildSettingsInvitesPause => 'Pauzeren';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Uitnodigingen zijn gepauzeerd voor deze community.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Uitnodigingen zijn gepauzeerd omdat $productName een mogelijke raid heeft gedetecteerd. Nieuwe gebruikers kunnen nu niet deelnemen.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Uitnodiger:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanaal:';

  @override
  String get guildSettingsInvitesLabelCode => 'Code:';

  @override
  String get guildSettingsInvitesLabelUses => 'Aantal keren gebruikt:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Gemaakt:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Verloopt:';

  @override
  String get guildSettingsInvitesUnknown => 'Onbekend';

  @override
  String get guildSettingsInvitesNoCategory => 'Geen categorie';

  @override
  String get guildSettingsInvitesExpired => 'Verlopen';

  @override
  String get guildSettingsInvitesNever => 'Nooit';

  @override
  String get guildSettingsInvitesCopyLink => 'Uitnodigingslink kopiëren';

  @override
  String get guildSettingsInvitesRevoke => 'Uitnodiging intrekken';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Uitnodiging kon niet worden ingetrokken';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'De link werkt mogelijk nog steeds. Probeer het over een ogenblik opnieuw.';

  @override
  String get guildSettingsBansDescription =>
      'Verbannen gebruikers bekijken en beheren.';

  @override
  String get guildSettingsBansSearchHint => 'Verbanningen zoeken';

  @override
  String get guildSettingsBansEmpty => 'Geen geblokkeerde gebruikers.';

  @override
  String get guildSettingsBanExpiresLabel => 'Verloopt';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Geen verbanningen gevonden die overeenkomen met je zoekopdracht.';

  @override
  String get guildSettingsBanDetailsTitle => 'Details van verbanning';

  @override
  String get guildSettingsBanViewDetails => 'Details bekijken';

  @override
  String get guildSettingsBannedOn => 'Verbannen op';

  @override
  String get guildSettingsBannedBy => 'Verbannen door';

  @override
  String get guildSettingsRevokeBanTitle => 'Verbanning opheffen';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Weet je zeker dat je de ban van $displayName wilt intrekken? Diegene kan dan weer lid worden van de community.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Ban van $displayName ingetrokken';
  }

  @override
  String get guildSettingsCommunitySettings => 'Community-instellingen';

  @override
  String get guildSettingsDeleteCommunity => 'Community verwijderen';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Weet je zeker dat je deze community wilt verwijderen? Deze actie kan niet ongedaan worden gemaakt. Alle kanalen, berichten en instellingen worden permanent verwijderd.';

  @override
  String get guildSettingsCommunityDeleted => 'Community verwijderd';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Deze community kon niet worden verwijderd';

  @override
  String get guildSettingsCategoryExpressions => 'Expressies';

  @override
  String get guildSettingsCategoryCommunity => 'Community';

  @override
  String get guildSettingsCategoryIntegrations => 'Integraties';

  @override
  String get guildSettingsCategoryPeople => 'Mensen';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Huisstijl';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Werk je pictogram, naam, banner en achtergrond voor uitnodigingen bij';

  @override
  String get guildSettingsOverviewBannerUpload => 'Banner uploaden';

  @override
  String get guildSettingsOverviewIdleTitle => 'Inactiviteitsinstellingen';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Configureer de AFK-kanaal en time-out';

  @override
  String get guildSettingsOverviewSystemTitle => 'Systeem en welkom';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Kies bestemming voor systeem- en welkomstberichten';

  @override
  String get guildSettingsOverviewNotificationsTitle => 'Standaardmeldingen';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Bij communities met meer dan 250 leden wordt de instelling \"Alleen vermeldingen\" afgedwongen. Je oorspronkelijke instelling blijft behouden en wordt hersteld als de community minder dan 250 leden heeft.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Flexibele tekstkanaalnamen toestaan';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Kroon van community-eigenaar verbergen';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Losgekoppelde banner';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Toont de banner in een eigen sectie onder de communityheader.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Pictogram uploaden';

  @override
  String get guildSettingsOverviewRemoveImage => 'Verwijderen';

  @override
  String get guildSettingsOverviewSplashTitle => 'Achtergrond van uitnodiging';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => 'Achtergrond chat-embed';

  @override
  String get guildSettingsOverviewUploadBackground => 'Achtergrond uploaden';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'Geen communitybanner';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Geen uitnodigingsachtergrond';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Voorbeeld';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Bekijk hoe je uitnodiging eruitziet voor bezoekers.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Namen van tekstkanalen';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Kroon van community-eigenaar';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Configureer of het kroon-icoon naast de community-eigenaar wordt weergegeven';

  @override
  String get guildSettingsSplashCardAlignment => 'Uitlijning kaart';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Centreren';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Links';

  @override
  String get guildSettingsSplashAlignmentRight => 'Rechts';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Alleen van toepassing op brede schermen.';

  @override
  String get permissionReadMessageHistory => 'Berichtgeschiedenis lezen';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Wijzig wat gebruikers zonder \"$permission\" kunnen zien';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Gebruik een speciaal venster om een datum voor de berichtengeschiedenis in te stellen voor leden die niet de $permission machtiging hebben.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Drempel voor berichtgeschiedenis openen';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Drempel voor berichtgeschiedenis';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Drempel voor berichtgeschiedenis inschakelen';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Drempeldatum';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Leden zonder leesgeschiedenis kunnen berichten bekijken die na deze datum zijn verzonden.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Drempel voor berichtgeschiedenis bijgewerkt';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Sta hoofdletters en spaties toe in tekstkanaalnamen. Als dit is uitgeschakeld, zijn namen beperkt tot kleine letters met koppeltekens en underscores.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Verbergt het kroon-icoon naast de community-eigenaar op alle weergaven.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Geanimeerde pictogrammen vereisen de communityfunctie Geanimeerde pictogrammen.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Geanimeerde banners vereisen de communityfunctie Geanimeerde banners.';

  @override
  String get guildSettingsAfkChannel => 'AFK-kanaal voor inactieve leden';

  @override
  String get guildSettingsAfkChannelHint =>
      'Verplaats leden naar dit kanaal als ze AFK zijn.';

  @override
  String get guildSettingsNoAfkChannel => 'Geen AFK-kanaal';

  @override
  String get guildSettingsAfkTimeout => 'AFK-time-out';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minuut';

  @override
  String get guildSettingsAfkTimeout5Min => '5 minuten';

  @override
  String get guildSettingsAfkTimeout15Min => '15 minuten';

  @override
  String get guildSettingsAfkTimeout30Min => '30 minuten';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 uur';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds seconden';
  }

  @override
  String get guildSettingsSystemChannel => 'Bestemmingskanaal';

  @override
  String get guildSettingsSystemChannelHint =>
      'Welkomst- en systeemberichten verschijnen hier.';

  @override
  String get guildSettingsNoSystemChannel => 'Geen systeemkanaal';

  @override
  String get guildSettingsHideJoinMessages =>
      'Berichten over nieuwe leden verbergen';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Onderdrukt join-berichten in het doelkanaal.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Standaardmeldingsinstellingen';

  @override
  String get guildSettingsNotificationsAll => 'Alle berichten';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Meld me aan voor alle berichten';

  @override
  String get guildSettingsNotificationsMentions => 'Alleen vermeldingen';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Meld alleen bij vermeldingen';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max. 10 MB. Minimaal: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max. 10 MB. Minimaal: 960×540px (16:9). Wordt weergegeven in uitnodigings-embeds in chat.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Inhoud filteren';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Berichten automatisch controleren op seksueel expliciete inhoud in kanalen die niet zijn gemarkeerd voor inhoud voor volwassenen.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Communities die in Ontdekken staan, moeten berichten van alle leden scannen. Je kunt deze instelling niet wijzigen zolang je community in Ontdekken staat.';

  @override
  String get guildSettingsContentFilterOff => 'Uit';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Laat de community zelf modereren';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Berichten van leden zonder rollen filteren';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Aanbevolen voor de meeste communities';

  @override
  String get guildSettingsContentFilterAll => 'Berichten van iedereen filteren';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Maximale bescherming voor gezinsvriendelijke ruimtes';

  @override
  String get guildSettingsContentWarningToggle =>
      'Toon een inhoudswaarschuwing';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Schakelt een toestemmingsprompt in voordat een kanaal wordt geopend.';

  @override
  String get guildSettingsContentWarningText => 'Aangepaste waarschuwingstekst';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Dit bevat gevoelige inhoud.';

  @override
  String get guildSettingsModeration2faTitle => '2FA-vereiste';

  @override
  String get guildSettingsModeration2faDescription =>
      'Vereis tweefactorauthenticatie voor moderators voordat ze gebruikers kunnen bannen, kicken, time-outen of berichten kunnen verwijderen.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      '2FA vereisen voor moderatieacties';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Schakel 2FA in voor je account om deze instelling te wijzigen';

  @override
  String get guildSettingsEmojiSearchHint => 'Emoji zoeken';

  @override
  String get guildSettingsEmojiUploadTitle => 'Emoji uploaden';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Emojiplaatsen';

  @override
  String get guildSettingsEmojiDropZone => 'Sleep emoji-bestanden hierheen';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Emoji\'s laden mislukt. Probeer het later opnieuw.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Geen emoji\'s gevonden die overeenkomen met je zoekopdracht.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Je hebt het maximale aantal emoji\'s bereikt. Verwijder bestaande emoji\'s om ruimte te maken.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Namen van emoji\'s moeten minimaal 2 tekens bevatten en mogen letters, cijfers en underscores gebruiken. Emoji\'s moeten kleiner zijn dan $maxSize. Statische afbeeldingen worden automatisch aangepast naar 128x128 pixels en gecomprimeerd. Geanimeerde emoji\'s en SVG\'s moeten al aan de limiet voldoen.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Sommige emoji\'s konden niet worden toegevoegd';

  @override
  String get guildSettingsEmojiRenameTitle => 'Emoji hernoemen';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 tekens, letters, cijfers, underscores.';

  @override
  String get guildSettingsEmojiColumnName => 'Naam';

  @override
  String get guildSettingsEmojiColumnUploader => 'Geüpload door';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Emoji verwijderen';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Verwijder :$name:? Dit kan niet ongedaan gemaakt worden.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Deze emoji verwijderen uit opslag en CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'De naam van de emoji moet minstens 2 tekens lang zijn';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'De emojinaam mag maximaal 32 tekens lang zijn';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Ongeldige emojinaam';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Deze emoji kon niet worden hernoemd';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Deze emoji kon niet worden verwijderd';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Anderen toestaan je emoji\'s te klonen';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Als dit is ingeschakeld, kunnen leden van andere community\'s de in-app \'Klonen\'-snelkoppeling met één klik gebruiken voor je aangepaste emoji\'s. Dit voorkomt niet dat ze de afbeelding opslaan en zelf uploaden.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Anderen toestaan je stickers te klonen';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Als dit is ingeschakeld, kunnen leden van andere communities de in-app \'Klonen\'-snelkoppeling gebruiken voor je aangepaste stickers. Dit voorkomt niet dat ze de afbeelding opslaan en zelf uploaden.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Alleen leden met de \"$permission\"-permissie kunnen dit wijzigen.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Klonen van emoji\'s kon niet worden bijgewerkt';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Klonen van stickers kon niet worden bijgewerkt';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Niet-geanimeerde emoji ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Geanimeerde emoji ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Stickers zoeken';

  @override
  String get guildSettingsStickerSlotsTitle => 'Stickerplaatsen';

  @override
  String get guildSettingsStickerUploadTitle => 'Sticker uploaden';

  @override
  String get guildSettingsStickerDropZone =>
      'Sleep hier een stickerbestand naartoe (één tegelijk)';

  @override
  String get guildSettingsStickerDensity => 'Dichtheid van stickerweergave';

  @override
  String get guildSettingsStickerDensityCozy => 'Ruim';

  @override
  String get guildSettingsStickerDensityCompact => 'Compact';

  @override
  String get guildSettingsStickersLoadFailedTitle => 'Stickers laden mislukt';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Er is een fout opgetreden bij het laden van de stickers. Probeer het opnieuw.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Geen stickers gevonden die overeenkomen met je zoekopdracht.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Je hebt het maximale aantal stickers bereikt. Verwijder enkele bestaande stickers om ruimte te maken.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Stickers worden opgeslagen in 320x320 pixels en mogen maximaal $maxSize zijn. Statische afbeeldingen worden automatisch verkleind en gecomprimeerd. Geanimeerde stickers en SVG\'s moeten al aan de limiet voldoen.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Sticker toevoegen';

  @override
  String get guildSettingsStickerEditTitle => 'Sticker bewerken';

  @override
  String get guildSettingsStickerNameLabel => 'Naam';

  @override
  String get guildSettingsStickerNameHint => 'Mijn geweldige sticker';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Beschrijving';

  @override
  String get guildSettingsStickerDescriptionHint => 'Beschrijf de sticker';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Tags ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Tag toevoegen';

  @override
  String get guildSettingsStickerTagAdd => 'Toevoegen';

  @override
  String get guildSettingsStickerNameRequired => 'Naam is vereist';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Naam moet minimaal 2 tekens lang zijn';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Naam mag maximaal 30 tekens lang zijn';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Beschrijving mag maximaal 500 tekens bevatten';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Sticker kon niet worden gemaakt';

  @override
  String get guildSettingsStickerDeleteTitle => 'Sticker verwijderen';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Verwijder \"$name\"? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Sticker uit opslag en CDN verwijderen';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Deze sticker kon niet worden verwijderd';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Om een webhook te maken, open je $channelSettingsPath. Je kunt hier nog steeds alle bestaande webhooks bewerken en organiseren.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Verbannen gebruikers';

  @override
  String get guildSettingsInvitesTableInviter => 'Uitnodiger';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanaal';

  @override
  String get guildSettingsInvitesTableCode => 'Code';

  @override
  String get guildSettingsInvitesTableUses => 'Aantal keren gebruikt';

  @override
  String get guildSettingsInvitesTableCreated => 'Aangemaakt';

  @override
  String get guildSettingsInvitesTableExpires => 'Verloopt';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filteren op gebruiker';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filteren op actie';

  @override
  String get createDm => 'Nieuw DM-gesprek';

  @override
  String get createGroupDm => 'Groeps-DM maken';

  @override
  String get createDmNewMessage => 'Nieuw bericht';

  @override
  String get createDmSelectFriends => 'Vrienden selecteren';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Kies vrienden aan wie je een bericht wilt sturen.';

  @override
  String get createDmSearchFriends => 'Vrienden zoeken';

  @override
  String get createDmNoFriendsFound => 'Geen vrienden gevonden';

  @override
  String get createDmNoFriendsYet => 'Je hebt nog geen vrienden';

  @override
  String get createDmClaimToStartDms =>
      'Voltooi de registratie van je account om DM-gesprekken te starten.';

  @override
  String get createDmVerifyToStartDms =>
      'Verifieer je e-mailadres om DM\'s te starten.';

  @override
  String get createDmVerifyYourEmail => 'Verifieer je e-mailadres';

  @override
  String get createDmNewGroup => 'Nieuwe groep';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Nieuwe groep maken met $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Nieuwe groep bevestigen';

  @override
  String get createDmCreateNewGroup => 'Nieuwe groep aanmaken';

  @override
  String createDmRemoveFriend(String displayName) {
    return '$displayName verwijderen';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Je hebt al een groep met deze gebruikers. Wil je echt een nieuwe aanmaken? Dat is ook prima!';

  @override
  String get createDmNoActivityYet => 'Nog geen activiteit';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Sommige gebruikers kunnen niet worden toegevoegd';

  @override
  String get createDmCreateWithoutThem => 'Aanmaken zonder hen';

  @override
  String get createDmUnaddableIntro =>
      'De volgende personen kunnen niet aan deze groeps-DM worden toegevoegd:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Groeps-DM maken met de overige $count ontvanger(s) en de anderen overslaan?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Geen ontvangers meer om een groeps-DM mee te starten.';

  @override
  String get createDmUnaddableUserNotFound => 'Gebruiker niet gevonden';

  @override
  String get createDmUnaddableBlocked =>
      'Je kunt deze gebruiker geen bericht sturen';

  @override
  String get createDmUnaddableNotFriends => 'Niet in je vriendenlijst';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Staat toevoegen aan groeps-DM\'s niet toe';

  @override
  String get dmListMessagesTitle => 'Berichten';

  @override
  String get dmListDirectMessagesTitle => 'Directe berichten';

  @override
  String get dmListFriendsButton => 'Vrienden';

  @override
  String get keybindsSearchShortcuts => 'Zoek sneltoetsen';

  @override
  String get keybindSectionDefaults => 'Standaard';

  @override
  String get keybindSectionMessages => 'Berichten';

  @override
  String get keybindSectionNavigation => 'Navigatie';

  @override
  String get keybindSectionDragAndDrop => 'Slepen en neerzetten';

  @override
  String get keybindSectionChat => 'Chat';

  @override
  String get keybindSectionVoiceAndVideo => 'Spraak en video';

  @override
  String get keybindSectionMisc => 'Overig';

  @override
  String get keybindActionShowShortcutsList =>
      'Toon lijst met toetscombinaties';

  @override
  String get keybindActionCopyText => 'Tekst kopiëren';

  @override
  String get keybindActionMarkUnread => 'Markeren als ongelezen';

  @override
  String get keybindActionFocusTextarea => 'Tekstveld selecteren';

  @override
  String get keybindActionSwitchCommunities => 'Wissel tussen communities';

  @override
  String get keybindActionSwitchChannels => 'Wissel tussen kanalen';

  @override
  String get keybindActionHistoryBack =>
      'Teruggaan door eerder bekeken kanalen';

  @override
  String get keybindActionHistoryForward =>
      'Vooruitgaan door eerder bekeken kanalen';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Navigeer tussen ongelezen kanalen';

  @override
  String get keybindActionJumpMentionChannels =>
      'Navigeer tussen ongelezen kanalen met vermeldingen';

  @override
  String get keybindActionJumpCurrentCall => 'Ga naar het huidige gesprek';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Wissel tussen laatste community en DM\'s';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Schakel over naar vorige community of DM\'s';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Ga naar volgende community of DM\'s';

  @override
  String get keybindActionGoToDms => 'Ga naar directe berichten';

  @override
  String get keybindActionGoToFirstCommunity => 'Ga naar de eerste community';

  @override
  String get keybindActionGoToSecondCommunity => 'Ga naar de tweede community';

  @override
  String get keybindActionGoToThirdCommunity => 'Ga naar de derde community';

  @override
  String get keybindActionGoToFourthCommunity => 'Ga naar de vierde community';

  @override
  String get keybindActionGoToFifthCommunity => 'Ga naar de vijfde community';

  @override
  String get keybindActionGoToSixthCommunity => 'Ga naar de zesde community';

  @override
  String get keybindActionGoToSeventhCommunity =>
      'Ga naar de zevende community';

  @override
  String get keybindActionGoToEighthCommunity => 'Ga naar de achtste community';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Snelle wisselaar tonen/verbergen';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Community maken of eraan deelnemen';

  @override
  String get keybindActionStartDragAndDrop => 'Slepen en neerzetten starten';

  @override
  String get keybindActionMove => 'Verplaatsen';

  @override
  String get keybindActionDropItem => 'Item neerzetten';

  @override
  String get keybindActionCancel => 'Annuleren';

  @override
  String get keybindActionMarkCommunityRead => 'Markeer community als gelezen';

  @override
  String get keybindActionMarkChannelRead => 'Markeer kanaal als gelezen';

  @override
  String get keybindActionStartGroupDm => 'Groeps-DM starten';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Vastgezette berichten tonen/verbergen';

  @override
  String get keybindActionToggleInbox => 'Inbox tonen of verbergen';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Markeer bovenste inboxkanaal als gelezen';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Markeer alle inboxkanalen als gelezen';

  @override
  String get keybindActionToggleMemberList =>
      'Ledenlijst of spraakchat in-/uitschakelen';

  @override
  String get keybindActionToggleEmojiPicker => 'Emoji-kiezer openen/sluiten';

  @override
  String get keybindActionToggleGifPicker => 'GIF-kiezer tonen/verbergen';

  @override
  String get keybindActionToggleStickerPicker => 'Stickerkiezer openen/sluiten';

  @override
  String get keybindActionScrollChatUp => 'Omhoog scrollen in chat';

  @override
  String get keybindActionScrollChatDown => 'Scroll chat omlaag';

  @override
  String get keybindActionJumpOldestUnread =>
      'Ga naar het oudste ongelezen bericht';

  @override
  String get keybindActionFocusComposer => 'Focus op het tekstveld';

  @override
  String get keybindActionUploadFile => 'Bestand uploaden';

  @override
  String get keybindActionCopyChannelLink => 'Kanaallink kopiëren';

  @override
  String get keybindActionToggleSavedMedia =>
      'Opgeslagen media tonen of verbergen';

  @override
  String get keybindActionSendVoiceMessage => 'Spraakbericht verzenden';

  @override
  String get keybindActionAnswerCall => 'Inkomende oproep beantwoorden';

  @override
  String get keybindActionDeclineCall => 'Inkomende oproep weigeren';

  @override
  String get keybindActionStartDmCall => 'Start een gesprek in een DM of groep';

  @override
  String get keybindActionToggleSoundboard => 'Soundboard tonen of verbergen';

  @override
  String get keybindActionToggleCompactCallView =>
      'Compacte gespreksweergave uitvouwen of inklappen';

  @override
  String get keybindActionPushToTalkPriority =>
      'Indrukken om te spreken (prioriteit)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Prioriteit voor spraakactiviteit';

  @override
  String get keybindActionOpenHelp => 'Help openen';

  @override
  String get keybindActionSearchMessages => 'Berichten zoeken';

  @override
  String get keybindActionOpenContextMenu => 'Open het contextmenu';

  @override
  String get keybindActionOpenSettings => 'Open je instellingen';

  @override
  String get keybindActionOpenThemeStudio =>
      'Themastudio in apart venster openen';

  @override
  String get keybindActionZoomIn => 'Inzoomen';

  @override
  String get keybindActionZoomOut => 'Uitzoomen';

  @override
  String get keybindActionZoomReset => 'Zoom opnieuw instellen';

  @override
  String get clipboardPasteFailed =>
      'Kon niet plakken. Het klembord was leeg of geblokkeerd voor deze app.';

  @override
  String get homeQuickActionDms => 'DM\'s';

  @override
  String get assistantNeedsLogin => 'Open the app and sign in first.';

  @override
  String get assistantNotInVoice => 'Je zit niet in een gesprek.';

  @override
  String get assistantNotFound => 'Couldn\'t find that.';

  @override
  String get assistantDmsDisabled =>
      'Directe berichten zijn uitgeschakeld op deze instance.';

  @override
  String get assistantFailed => 'Couldn\'t complete that.';

  @override
  String get assistantOkMuted => 'Microfoon gedempt.';

  @override
  String get assistantOkUnmuted => 'Microfoon niet meer gedempt.';

  @override
  String get assistantOkLeftVoice => 'Spraakkanaal verlaten.';

  @override
  String get assistantOkJoinedVoice => 'Spraakkanaal wordt betreden.';

  @override
  String get assistantOkStartedCall => 'Gesprek wordt gestart.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Status ingesteld op $status.';
  }

  @override
  String get assistantOkOpened => 'Opening the app.';

  @override
  String get assistantOkMessageSent => 'Bericht verzonden.';

  @override
  String get assistantOkCustomStatusSet => 'Aangepaste status bijgewerkt.';

  @override
  String get assistantOkCustomStatusCleared => 'Aangepaste status gewist.';

  @override
  String get guildNavbarAnnouncementChannel => 'Aankondigingskanaal';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Plaats updates die andere communities in hun eigen kanalen kunnen volgen';

  @override
  String get channelDetailsAnnouncementChannel => 'Aankondigingskanaal';

  @override
  String get channelSettingsAnnouncementChannel => 'Aankondigingskanaal';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Laat andere communities dit kanaal volgen en kopieën ontvangen van wat je publiceert.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Stoppen als aankondigingskanaal?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kanalen volgen dit kanaal. Als je het omzet naar een tekstkanaal, volgen die kanalen het niet meer.',
      one:
          '$count kanaal volgt dit kanaal. Als je het omzet naar een tekstkanaal, volgt dat kanaal het niet meer.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Als je dit kanaal omzet naar een tekstkanaal, volgt geen enkel kanaal het nog.';

  @override
  String get channelSettingsConvertChannel => 'Omzetten';

  @override
  String get channelSettingsConvertFailed =>
      'Dit kanaal kon niet worden omgezet';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Andere kanalen volgen dit kanaal nog. Verwijder die eerst voordat je het omzet.';

  @override
  String get channelMenuFollow => 'Kanaal volgen';

  @override
  String get channelFollowTitle => 'Volg dit kanaal';

  @override
  String get channelFollowBody =>
      'Kies waar de gepubliceerde berichten naartoe moeten. Je kunt op elk moment stoppen met volgen via Community-instellingen → Webhooks.';

  @override
  String get channelFollowCommunity => 'Community';

  @override
  String get channelFollowChannel => 'Kanaal';

  @override
  String get channelFollowAgeWarning =>
      'Dit is een kanaal met leeftijdsbeperking. Updates kunnen alleen naar kanalen met leeftijdsbeperking gaan.';

  @override
  String get channelFollowContentWarning =>
      'Dit kanaal heeft een inhoudswaarschuwing. Updates kunnen alleen naar kanalen met een inhoudswaarschuwing of leeftijdsbeperking gaan.';

  @override
  String get channelFollowHiddenHint =>
      'Communities en kanalen waar je geen webhooks kunt beheren, worden verborgen.';

  @override
  String get channelFollowEmpty =>
      'Je kunt in geen enkele community webhooks beheren. Vraag een beheerder om dit kanaal te volgen.';

  @override
  String get channelFollowSubmit => 'Volgen';

  @override
  String get channelFollowFailed => 'Dit kanaal kon niet worden gevolgd.';

  @override
  String get channelFollowSuccessTitle => 'Updates zijn onderweg!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Berichten die zijn gepubliceerd in $sourceName worden weergegeven in #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Oké!';

  @override
  String get channelFollowBarrier =>
      'Volg dit kanaal om deze aankondigingen in een kanaal naar keuze te ontvangen.';

  @override
  String get channelHeaderFollow => 'Kanaal volgen';

  @override
  String get chatMessagePublish => 'Publiceren';

  @override
  String get chatMessagePublished => 'Gepubliceerd';

  @override
  String get chatMessagePublishConfirmTitle => 'Bericht publiceren?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Dit stuurt een kopie naar elk kanaal dat dit kanaal volgt.';

  @override
  String get chatMessagePublishedToast => 'Bericht gepubliceerd';

  @override
  String get chatMessageAlreadyPublished => 'Dit bericht is al gepubliceerd.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Dit bericht kon niet worden gepubliceerd';

  @override
  String get chatMessagePublishFailedBody =>
      'Er is iets misgegaan. Probeer het over een ogenblik opnieuw.';

  @override
  String get chatMessagePublishLimitTitle => 'Rustig aan';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Je kunt weer publiceren over $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Je publiceert te snel. Probeer het over een ogenblik opnieuw.';

  @override
  String get chatMessageDeletePublished =>
      'Dit verwijdert ook de kopieën die zijn verzonden naar kanalen die dit kanaal volgen.';

  @override
  String get chatMessageEditPublishedTitle => 'Gepubliceerd bericht bewerken?';

  @override
  String get chatMessageEditPublishedBody =>
      'Dit werkt de kopieën bij die naar de kanalen zijn verzonden die dit kanaal volgen.';

  @override
  String get chatMessageEditPublishedSave => 'Opslaan';

  @override
  String get chatMessageEditLimitTitle => 'Rustig aan';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Je kunt dit gepubliceerde bericht over $duration opnieuw bewerken.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Je bewerkt dit gepubliceerde bericht te snel. Probeer het over een ogenblik opnieuw.';

  @override
  String get chatMessageOriginalDeleted => '[Origineel bericht verwijderd]';

  @override
  String get userTagCommunity => 'Community';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username laat dit kanaal nu $source volgen. Berichten die daar worden gepubliceerd, verschijnen hier.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username laat dit kanaal nu $source volgen.';
  }

  @override
  String get publishNudgeNotSent => 'Nog niet naar volgers verzonden.';

  @override
  String get publishNudgeHideForever => 'Niet meer weergeven';

  @override
  String get publishNudgeDismiss => 'Sluiten';

  @override
  String get channelSettingsFollowedChannels => 'Gevolgde kanalen';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Aankondigingskanalen die dit kanaal volgt. Ontvolg ze om geen kopieën meer te ontvangen.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Aankondigingskanalen die door kanalen in deze community worden gevolgd.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Van $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Updates zijn gepauzeerd omdat het bronkanaal niet langer beschikbaar is.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return '$name niet meer volgen?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Dit kanaal ontvangt dan geen kopieën meer van dat aankondigingskanaal.';

  @override
  String get channelSettingsUnfollow => 'Ontvolgen';

  @override
  String get crosspostCommunityTitle => 'Community';

  @override
  String get crosspostGoToCommunity => 'Ga naar community';

  @override
  String get crosspostJoinCommunity => 'Lid worden van community';

  @override
  String get crosspostSourceFailed =>
      'Kon deze community niet laden. Probeer het later opnieuw.';

  @override
  String crosspostMembers(int count) {
    return '$count leden';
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
      other: '$count minuten',
      one: '$count minuut',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconden',
      one: '$count seconde',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Niet-ondersteund kanaaltype';

  @override
  String get channelUnsupportedBody =>
      'Deze versie van de app ondersteunt dit kanaaltype niet.';

  @override
  String get channelDetailsUnsupportedChannel => 'Niet-ondersteund kanaal';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Posts geordend op onderwerp en tags';

  @override
  String get forumChannelTypeMedia => 'Media';

  @override
  String get forumChannelTypeMediaDescription =>
      'Posts rond afbeeldingen en video\'s';

  @override
  String get forumNewPost => 'Nieuwe post';

  @override
  String get forumNewMediaPost => 'Nieuwe mediapost';

  @override
  String get forumSearchPosts => 'Posts zoeken';

  @override
  String get forumViewOptions => 'Sorteren en weergave';

  @override
  String get forumSearchIndexing =>
      'Zoeken wordt nog voorbereid voor deze community. Posts verschijnen hier zodra het klaar is.';

  @override
  String get forumNoPosts => 'Er zijn nog geen posts';

  @override
  String get forumNoPostsHint => 'Begin hier als eerste een gesprek.';

  @override
  String get forumNoSearchResults => 'Geen posts gevonden voor je zoekopdracht';

  @override
  String get forumNoSearchResultsHint =>
      'Probeer andere woorden of wis het tagfilter.';

  @override
  String get forumCreateFirstPost => 'Eerste post maken';

  @override
  String get forumOlderPosts => 'Oudere posts';

  @override
  String get forumPostsLoadFailed => 'Posts konden niet worden geladen.';

  @override
  String get forumRetry => 'Opnieuw proberen';

  @override
  String get forumPostPinned => 'Vastgezet';

  @override
  String get forumPostLocked => 'Vergrendeld';

  @override
  String get forumPostArchived => 'Gearchiveerd';

  @override
  String get forumPostNewBadge => 'Nieuw';

  @override
  String get forumPostStarterDeleted =>
      'Het oorspronkelijke bericht is verwijderd.';

  @override
  String get forumPostBlockedAuthor =>
      'Post van iemand die je hebt geblokkeerd';

  @override
  String get threadBlockedAuthor => 'Thread van iemand die je hebt geblokkeerd';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieuwe berichten',
      one: '$count nieuw bericht',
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
  String get forumPostReact => 'Standaardreactie toevoegen';

  @override
  String get forumOpenPost => 'Post openen';

  @override
  String get forumEditTags => 'Tags bewerken';

  @override
  String get forumSaveTags => 'Tags opslaan';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kies maximaal $count tags.',
      one: 'Kies maximaal $count tag.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Post vastzetten';

  @override
  String get forumUnpinPost => 'Post losmaken';

  @override
  String get forumMarkPostRead => 'Markeren als gelezen';

  @override
  String get forumReportPost => 'Post melden';

  @override
  String get forumCopyPostLink => 'Link kopiëren';

  @override
  String get forumPostGuidelines => 'Richtlijnen voor posts';

  @override
  String get forumGuidelinesPlaceholder =>
      'Vertel mensen wat ze hier moeten posten en hoe.';

  @override
  String get forumPostTitle => 'Titel';

  @override
  String get forumPostMessage => 'Bericht';

  @override
  String get forumPostMessagePlaceholder =>
      'Schrijf het eerste bericht van je post';

  @override
  String get forumPostMediaPlaceholder => 'Bijschrift toevoegen';

  @override
  String get forumPostTags => 'Tags';

  @override
  String get forumPostTagsRequired => 'Tags (verplicht)';

  @override
  String get forumPostAddMedia => 'Media toevoegen';

  @override
  String get forumPostAddFile => 'Bestand toevoegen';

  @override
  String get forumPostRemoveAttachment => 'Bijlage verwijderen';

  @override
  String get forumPostSubmit => 'Plaatsen';

  @override
  String get forumPostTitleRequired => 'Geef je post een titel.';

  @override
  String get forumPostMediaRequired =>
      'Voeg minstens één afbeelding of video toe om hier te posten.';

  @override
  String get forumPostContentRequired =>
      'Schrijf een bericht of voeg een bestand toe.';

  @override
  String get forumSortLatestActivity => 'Meest recent actief';

  @override
  String get forumSortCreationTime => 'Datum geplaatst';

  @override
  String get forumLayoutList => 'Lijstweergave';

  @override
  String get forumLayoutGallery => 'Galerijweergave';

  @override
  String get forumNewPostsUnread => 'Ongelezen tonen voor nieuwe posts';

  @override
  String get forumNewPostsUnreadDescription =>
      'Markeer dit kanaal als ongelezen wanneer iemand een post maakt.';

  @override
  String get forumPostSlowmode => 'Slowmodus voor posts';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Wachttijd tussen het maken van posts. \"$bypassSlowmodePermissionLabel\" kan dit omzeilen.';
  }

  @override
  String get forumMessageSlowmode => 'Slowmodus voor berichten in posts';

  @override
  String get forumMessageSlowmodeDescription =>
      'Slowmodus die geldt voor berichten in nieuwe posts.';

  @override
  String get forumDefaultAutoArchive => 'Verbergen na inactiviteit';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Nieuwe posts worden gearchiveerd na deze periode zonder activiteit.';

  @override
  String get forumDefaultReaction => 'Standaardreactie';

  @override
  String get forumSetDefaultReaction => 'Kies een emoji';

  @override
  String get forumChangeDefaultReaction => 'Wijzigen';

  @override
  String get forumRemoveDefaultReaction => 'Verwijderen';

  @override
  String get forumDefaultSortOrder => 'Standaard sorteervolgorde';

  @override
  String get forumDefaultLayout => 'Standaard lay-out';

  @override
  String get forumTagMatchSetting => 'Tagfilter';

  @override
  String get forumTagMatchSome =>
      'Overeenkomen met een van de geselecteerde tags';

  @override
  String get forumTagMatchAll => 'Overeenkomen met alle geselecteerde tags';

  @override
  String get forumRequireTag => 'Tags verplichten';

  @override
  String get forumRequireTagDescription =>
      'Mensen moeten minstens één tag kiezen wanneer ze een post maken.';

  @override
  String get forumHideMediaDownloads =>
      'Opties voor het downloaden van media verbergen';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Verberg downloaden, openen in browser en link kopiëren voor afbeeldingen en video\'s in posts.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tags ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Tags helpen mensen posts te vinden en te filteren. Alleen moderators kunnen gemodereerde tags toepassen.';

  @override
  String get forumCreateTag => 'Tag maken';

  @override
  String get forumEditTag => 'Tag bewerken';

  @override
  String get forumSaveTag => 'Tag opslaan';

  @override
  String get forumDeleteTag => 'Tag verwijderen';

  @override
  String get forumTagName => 'Tag-naam';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Emoji verwijderen';

  @override
  String get forumTagModerated => 'Alleen moderators kunnen toepassen';

  @override
  String get forumTagModeratedDescription =>
      'Alleen leden die threads kunnen beheren, kunnen deze tag toepassen of verwijderen.';

  @override
  String get forumTagModeratedBadge => 'Gemodereerd';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Je kunt over $seconds seconden weer posten.',
      one: 'Je kunt over $seconds seconde weer posten.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Starten in P2P-modus?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Audio en video gaan direct tussen deelnemers, met lagere vertraging. Andere deelnemers kunnen je IP-adres zien. Er kunnen maximaal $maxParticipants mensen deelnemen. Wie geen directe verbinding kan maken, kan pas deelnemen als iemand overschakelt naar een standaardgesprek.';
  }

  @override
  String get voiceP2pStartConfirm => 'Starten in P2P-modus';

  @override
  String get voiceP2pStartStandard => 'Standaardgesprek starten';

  @override
  String get voiceP2pJoinTitle => 'Deelnemen aan een P2P-gesprek?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Dit gesprek verbindt deelnemers direct met elkaar. Andere deelnemers kunnen je IP-adres zien. Er kunnen maximaal $maxParticipants mensen deelnemen. Als je geen directe verbinding kunt maken, kun je pas deelnemen als iemand overschakelt naar een standaardgesprek.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Dit kanaal staat alleen P2P-gesprekken toe. Deelnemers maken direct verbinding en kunnen je IP-adres zien. Er kunnen maximaal $maxParticipants mensen deelnemen. Als je geen directe verbinding kunt maken, kun je niet deelnemen.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Deelnemen';

  @override
  String get voiceP2pAlwaysAgreeLabel =>
      'Niet meer vragen, altijd akkoord gaan';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Altijd akkoord gaan met deelnemen aan P2P-gesprekken';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Deelnemen aan P2P-gesprekken zonder bevestiging. Andere deelnemers kunnen je IP-adres zien.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Directe verbinding. Media is versleuteld tussen deelnemers.';

  @override
  String get voiceP2pSwitchToStandard => 'Overschakelen naar standaardgesprek';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Iedereen in het gesprek gaat over naar een standaardgesprek via de server.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Er kon geen directe verbinding worden gemaakt. Verlaat het gesprek of schakel iedereen over naar een standaardgesprek.';

  @override
  String get voiceP2pUnavailableError =>
      'P2P-gesprekken zijn momenteel niet beschikbaar.';

  @override
  String get voiceP2pConsentRequiredError =>
      'Dit is een P2P-gesprek en je moet akkoord gaan om deel te nemen.';

  @override
  String get voiceChannelFullError => 'Dit gesprek is vol.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Scherm delen vanaf dit apparaat is niet beschikbaar in P2P-gesprekken.';

  @override
  String get channelMenuJoinP2p => 'P2P-gesprek starten';

  @override
  String get channelSettingsRtcP2pLabel => 'Alleen P2P-gesprekken';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Deelnemers maken direct verbinding en kunnen elkaars IP-adressen zien. Iedereen moet eerst akkoord gaan om deel te nemen. Er kunnen maximaal $maxParticipants mensen deelnemen.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Kan geen directe verbinding maken met $name';
  }

  @override
  String get favoritesRenameCategory => 'Naam van categorie wijzigen';

  @override
  String get friendAcceptFailedTitle =>
      'Vriendschapsverzoek kon niet worden geaccepteerd';

  @override
  String get friendAcceptUnavailable =>
      'Dat vriendschapsverzoek is niet meer beschikbaar. Vernieuw en probeer het opnieuw.';

  @override
  String get friendAcceptClaimToAccept =>
      'Voltooi je registratie om vriendschapsverzoeken te accepteren.';

  @override
  String get friendAcceptFailedMessage =>
      'Vriendschapsverzoek kon niet worden geaccepteerd. Probeer het opnieuw.';

  @override
  String get friendCancelFailedTitle =>
      'Vriendschapsverzoek kon niet worden geannuleerd';

  @override
  String get friendIgnoreFailedTitle =>
      'Vriendschapsverzoek kon niet worden genegeerd';

  @override
  String get friendIgnoreFailedMessage =>
      'Vriendschapsverzoek kon niet worden genegeerd. Probeer het opnieuw.';

  @override
  String get friendRemoveFailedTitle => 'Vriend kon niet worden verwijderd';

  @override
  String get friendRemoveFailedMessage =>
      'Deze vriend kon niet worden verwijderd. Probeer het opnieuw.';

  @override
  String get userBlockFailedTitle => 'Gebruiker kon niet worden geblokkeerd';

  @override
  String get userBlockSystemAccount =>
      'Dit account kan niet worden geblokkeerd.';

  @override
  String get userBlockFailedMessage =>
      'Deze gebruiker kon niet worden geblokkeerd. Probeer het opnieuw.';

  @override
  String get userUnblockFailedTitle =>
      'Gebruiker kon niet worden gedeblokkeerd';

  @override
  String get userUnblockFailedMessage =>
      'Gebruiker kon niet worden gedeblokkeerd. Probeer het opnieuw.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Vriendschapsverzoek aan $userName annuleren?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Er is iets misgegaan';

  @override
  String get errorUnexpectedTryAgain =>
      'Er is een onverwachte fout opgetreden. Probeer het opnieuw.';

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
  String get errorMessagingPausedTitle => 'Berichten sturen is gepauzeerd';

  @override
  String get errorMessagingPausedMessage =>
      'Berichten sturen is gepauzeerd voor je account. Kijk in je e-mail voor één snelle stap om verder te gaan.';

  @override
  String get errorFeatureDisabledTitle => 'Functie tijdelijk uitgeschakeld';

  @override
  String get errorFeatureDisabledMessage =>
      'Deze functie is gepauzeerd. Probeer het later opnieuw.';

  @override
  String get dmErrorStartConversationTitle => 'Kan dit gesprek niet starten';

  @override
  String get dmErrorCannotMessageMessage =>
      'Deze gebruiker accepteert mogelijk geen berichten van je, of jullie delen geen community meer.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Deze gebruiker bestaat niet meer. Vernieuw en probeer het opnieuw.';

  @override
  String get dmErrorClaimMessage =>
      'Je moet de registratie van je account voltooien voordat je een DM kunt starten.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Je moet je e-mailadres verifiëren voordat je een DM kunt starten.';

  @override
  String get dmErrorTooManyRecipientsTitle => 'Deze groep heeft te veel mensen';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Je hebt meer mensen toegevoegd dan een groeps-DM toestaat. Verwijder er een paar en probeer het opnieuw.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Je hebt de groeps-DM-limiet bereikt';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Jij of iemand die je toevoegt heeft al het maximale aantal groeps-DM\'s openstaan. Verlaat er een en probeer het opnieuw.';

  @override
  String get groupDmAddFailedTitle => 'Kon niet toevoegen aan groep';

  @override
  String get groupDmInviteFailedTitle => 'Kon geen uitnodigingslink maken';

  @override
  String get dmCloseFailedTitle => 'DM kon niet worden gesloten';

  @override
  String get groupDmLeaveFailedTitle => 'Groep verlaten mislukt';

  @override
  String get inviteJoinFailedTitle => 'Kon geen lid worden van de community';

  @override
  String get inviteErrorPausedMessage =>
      'Beheerders hebben uitnodigingen gepauzeerd — je kunt nu niet deelnemen.';

  @override
  String get inviteErrorAtCapacityTitle => 'Community zit vol';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Deze community heeft het maximale aantal leden bereikt en accepteert op dit moment geen nieuwe leden.';

  @override
  String get inviteErrorPresenceTitle => 'Gatewayverbinding vereist';

  @override
  String get inviteErrorPresenceMessage =>
      'Tijdelijke uitnodigingen vereisen een live verbinding. Controleer de jouwe en probeer het opnieuw.';

  @override
  String get inviteErrorBannedTitle => 'Je bent verbannen';

  @override
  String get inviteErrorBannedMessage =>
      'Je bent verbannen uit deze community en kunt niet deelnemen.';

  @override
  String get inviteErrorIpBannedTitle => 'Je IP-adres is verbannen';

  @override
  String get inviteErrorIpBannedMessage =>
      'Je IP-adres is verbannen uit deze community en je kunt niet deelnemen.';

  @override
  String get inviteErrorClaimTitle => 'Accountverificatie vereist';

  @override
  String get inviteErrorClaimMessage =>
      'Voeg eerst een e-mailadres en wachtwoord toe aan je account.';

  @override
  String get leaveCommunityFailedTitle => 'Community verlaten mislukt';

  @override
  String get leaveCommunityFailedMessage =>
      'Verlaten is nu niet gelukt. Probeer het over een ogenblik opnieuw.';

  @override
  String get chatSendFailedTitle => 'Je bericht is niet verzonden';

  @override
  String get chatSendFailedMessage =>
      'Probeer je bericht opnieuw te verzenden.';

  @override
  String get chatSendTooQuickTitle => 'Je verstuurt te snel berichten';

  @override
  String get chatRateLimitedMessage =>
      'Rustig aan — wacht even voordat je het opnieuw probeert.';

  @override
  String get chatMatureContentTitle =>
      'Inhoud voor volwassenen niet toegestaan';

  @override
  String get chatMatureContentGuildMessage =>
      'Dit kanaal is niet gemarkeerd voor inhoud voor volwassenen. Inhoud voor volwassenen kan alleen worden verzonden in kanalen die hiervoor zijn gemarkeerd. Vraag een moderator om dit kanaal bij te werken indien van toepassing.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Jij of de persoon met wie je chat, heeft ervoor gekozen om gevoelige media in directe berichten te blokkeren. Jullie kunnen dit allebei aanpassen in $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Deze groep is niet gemarkeerd voor inhoud voor volwassenen. De groepseigenaar kan Inhoud voor volwassenen inschakelen in de groepsinstellingen als iedereen in de groep 18 jaar of ouder is.';

  @override
  String get chatFileTooLargeTitle => 'Bestand te groot';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Een of meer bestanden die je probeert te uploaden, zijn groter dan de maximale bestandsgrootte van $maxSize per bestand.';
  }

  @override
  String get chatHeavyTitle => 'Wauw, dit is zwaar';

  @override
  String get chatReactionsHeavyMessage =>
      'Dit is een zwaar bericht. Verwijder eerst wat reacties voordat je er meer kunt toevoegen.';

  @override
  String get chatReactionTimedOut =>
      'Je kunt geen nieuwe reacties toevoegen als je een time-out hebt.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bestanden',
      one: '$count bestand',
    );
    return 'Je kunt maar $_temp0 tegelijk uploaden. Probeer het opnieuw met minder bestanden.';
  }

  @override
  String get chatEditTooQuickTitle => 'Je bewerkt berichten te snel';

  @override
  String get chatEditFailedMessage => 'Probeer je bericht opnieuw te bewerken.';

  @override
  String get chatDeleteTooQuickTitle => 'Je verwijdert berichten te snel';

  @override
  String get chatDeleteTooQuickMessage =>
      'Wacht even voordat je meer berichten verwijdert.';

  @override
  String get chatDeleteFailedTitle => 'Dat bericht is niet verwijderd';

  @override
  String get chatDeleteFailedMessage =>
      'Probeer dat bericht opnieuw te verwijderen.';

  @override
  String get chatAttachmentDeleteFailedTitle => 'Kon bijlage niet verwijderen';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Probeer die bijlage opnieuw te verwijderen.';

  @override
  String get chatAltTextFailedTitle =>
      'Alternatieve tekst kon niet worden bijgewerkt';

  @override
  String get chatAltTextUnknownMessage => 'Dit bericht bestaat niet meer.';

  @override
  String get chatAltTextNoPermission => 'Je kunt dit bericht niet bewerken.';

  @override
  String get chatAltTextUnavailable =>
      'Bewerken is tijdelijk niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get chatAltTextFailedMessage =>
      'De alternatieve tekst kon niet worden bijgewerkt. Probeer het opnieuw.';

  @override
  String get chatPinFailedTitle => 'Vastzetten van bericht mislukt';

  @override
  String get chatUnpinFailedTitle => 'Bericht losmaken mislukt';

  @override
  String get chatPinFailedMessage =>
      'Er is iets misgegaan. Probeer het later opnieuw.';

  @override
  String get chatPinBlockedMessage =>
      'Je kunt nu niet communiceren met deze gebruiker.';

  @override
  String get bookmarkLimitTitle => 'Limiet voor opgeslagen berichten bereikt';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opgeslagen berichten',
      one: '$count opgeslagen bericht',
    );
    return 'Je hebt $_temp0. Verwijder er een om een nieuw bericht op te slaan.';
  }

  @override
  String get savedMediaLimitTitle => 'Limiet opgeslagen media bereikt';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opgeslagen media-items',
      one: '$count opgeslagen media-item',
    );
    return 'Je hebt het maximum van $_temp0 bereikt. Verwijder er een om een nieuwe toe te voegen.';
  }

  @override
  String get errorContentBlockedTitle => 'Inhoud geblokkeerd';

  @override
  String get errorContentBlockedMessage =>
      'Je actie kon niet worden voltooid omdat deze is gemarkeerd door onze veiligheidssystemen. Als je denkt dat dit een fout is, neem dan contact op met de ondersteuning.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Je actie kon niet worden voltooid omdat deze is gemarkeerd door onze veiligheidssystemen. Als je denkt dat dit een fout is, neem dan contact op met de beheerders van deze instantie.';

  @override
  String get channelDeletedToast => 'Kanaal verwijderd';

  @override
  String get categoryDeletedToast => 'Categorie verwijderd';

  @override
  String get channelDeleteNoPermissionTitle => 'Je kunt dit niet verwijderen';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Je hebt geen toestemming om dit kanaal te verwijderen.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Je hebt geen toestemming om deze categorie te verwijderen.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Al verwijderd';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Dit kanaal bestaat niet meer. Het is mogelijk al verwijderd.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Deze categorie bestaat niet meer. Deze is mogelijk al verwijderd.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Dit kanaal kon niet worden verwijderd';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Deze categorie kon niet worden verwijderd';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Kanaalmachtigingen konden niet worden bijgewerkt';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Kanaalinstellingen konden niet worden opgeslagen';

  @override
  String get emojiSlotsFullTitle => 'Geen emojiplaatsen beschikbaar';

  @override
  String get stickerSlotsFullTitle => 'Geen stickerplaatsen beschikbaar';

  @override
  String get emojiSomeFailedMessage =>
      'Controleer deze bestanden en probeer het opnieuw met kleinere of eenvoudigere afbeeldingen.';

  @override
  String get emojiNameInvalidCharacters =>
      'Emojinamen mogen alleen letters, cijfers en underscores bevatten.';

  @override
  String get emojiErrorGoneTitle => 'Deze emoji bestaat niet meer';

  @override
  String get emojiRenameGoneMessage =>
      'De emoji is mogelijk verwijderd. De naam is teruggezet naar de vorige naam.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Je kunt deze emoji niet hernoemen';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Je hebt geen toestemming om deze emoji te hernoemen. De naam is teruggezet naar de vorige naam.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Wacht even en probeer de naam opnieuw te wijzigen.';

  @override
  String get emojiRenameFailedMessage =>
      'De vorige naam is hersteld. Probeer het zo meteen opnieuw.';

  @override
  String get emojiDeleteGoneMessage =>
      'Het lijkt erop dat deze al is verwijderd.';

  @override
  String get emojiDeleteNoPermissionTitle =>
      'Je kunt deze emoji niet verwijderen';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Je hebt geen toestemming om deze emoji te verwijderen.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Wacht even en probeer het opnieuw te verwijderen.';

  @override
  String get stickerTooLargeTitle => 'Sticker is te groot';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'De uploadservice heeft deze sticker geweigerd omdat deze groter is dan $maxSize. Probeer een kleiner bestand, een eenvoudigere afbeelding of een kortere animatie.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Er is iets misgegaan bij het voorbereiden van deze sticker. Probeer een ander bestand of probeer het over een ogenblik opnieuw.';

  @override
  String get stickerUpdateFailedTitle => 'Kon deze sticker niet bijwerken';

  @override
  String get moderationTimeoutFailed =>
      'Lid een time-out geven mislukt. Probeer het opnieuw.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Time-out opheffen mislukt. Probeer het opnieuw.';

  @override
  String get moderationKickFailed =>
      'Lid verwijderen mislukt. Probeer het opnieuw.';

  @override
  String get moderationBanFailed =>
      'Lid verbannen mislukt. Probeer het opnieuw.';

  @override
  String get transferOwnershipFailedTitle => 'Eigendom overdragen mislukt';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Het eigendom kon op dit moment niet worden overgedragen aan $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Verbanning kon niet worden opgeheven';

  @override
  String get voiceModerationNoPermissionTitle => 'Dat kun je niet doen';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Je hebt geen toestemming om deze actie op dit lid uit te voeren.';

  @override
  String get voiceModerationLeftTitle => 'Diegene heeft het gesprek verlaten';

  @override
  String get voiceModerationLeftMessage =>
      'Dit lid is niet meer verbonden met een spraakkanaal.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Lid niet gevonden';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Dit lid is niet langer lid van de community. Vernieuw en probeer het opnieuw.';

  @override
  String get voiceJoinTimedOut =>
      'Je kunt niet deelnemen zolang je een time-out hebt.';

  @override
  String get voiceJoinClaimAccount =>
      'Voltooi de registratie van je account om deel te nemen aan dit spraakkanaal.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Voltooi de registratie van je account om een-op-eengesprekken te starten of eraan deel te nemen.';

  @override
  String get voiceJoinUserLimit =>
      'Dit spraakkanaal heeft de gebruikerslimiet bereikt. Probeer het later opnieuw of sluit je aan bij een ander kanaal.';

  @override
  String get voiceJoinConnectionLimit =>
      'Je hebt de verbindingslimiet van dit spraakkanaal bereikt.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Dit spraakkanaal is niet langer beschikbaar.';

  @override
  String get avatarUploadFailedTitle => 'Avatar kon niet worden geüpload';

  @override
  String get bannerUploadFailedTitle => 'Banner kon niet worden geüpload';

  @override
  String get animatedImageUseStatic =>
      'Upload in plaats daarvan een statische afbeelding.';

  @override
  String get passkeyDeleteFailedTitle => 'Passkey kon niet worden verwijderd';

  @override
  String get premiumPaymentsUnavailableTitle =>
      'Betalingen zijn niet beschikbaar';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Betalingen zijn tijdelijk niet beschikbaar. Probeer het over een ogenblik opnieuw.';

  @override
  String get premiumNoSubscriptionTitle => 'Geen actief abonnement';

  @override
  String get premiumNoSubscriptionMessage =>
      'We konden geen actief abonnement vinden voor dit account. Vernieuw en probeer het opnieuw.';

  @override
  String get premiumAlreadyCancelingTitle => 'Al opgezegd';

  @override
  String get premiumAlreadyCancelingMessage =>
      'De opzegging van je abonnement aan het einde van je factureringsperiode staat al gepland.';

  @override
  String get premiumNotCancelingTitle =>
      'Er staat geen opzegging voor dit abonnement gepland';

  @override
  String get premiumNotCancelingMessage =>
      'Er staat geen opzegging voor je abonnement gepland, dus er is niets om opnieuw te activeren.';

  @override
  String get premiumCancelFailedTitle => 'Abonnement kon niet worden opgezegd';

  @override
  String get premiumCancelFailedMessage =>
      'Er is iets misgegaan bij het opzeggen van je abonnement. Probeer het zo meteen opnieuw.';

  @override
  String get premiumReactivateFailedTitle =>
      'Abonnement kon niet opnieuw worden geactiveerd';

  @override
  String get premiumReactivateFailedMessage =>
      'Er is iets misgegaan bij het opnieuw activeren van je abonnement. Probeer het over een ogenblik opnieuw.';

  @override
  String get premiumRefundConfirmTitle =>
      'Je meest recente aankoop terugbetalen?';

  @override
  String get premiumRefundConfirmBody =>
      'Hiermee wordt je meest recente factuur terugbetaald en een eventueel bijbehorend abonnement beëindigd. Je kunt de komende 30 dagen niet opnieuw zelf een terugbetaling aanvragen.';

  @override
  String get premiumRefundConfirm => 'Aankoop terugbetalen';

  @override
  String get premiumRefundIssuedToast =>
      'Terugbetaling uitgevoerd. Het kan een paar werkdagen duren voordat deze zichtbaar is.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Buiten de terugbetalingstermijn';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'De termijn voor een terugbetaling van je meest recente aankoop is verstreken. Neem bij factureringsproblemen contact op met het supportteam.';

  @override
  String get premiumRefundCooldownTitle =>
      'Je hebt onlangs een terugbetaling aangevraagd';

  @override
  String get premiumRefundCooldownMessage =>
      'Je hebt onlangs al zelf een terugbetaling aangevraagd. Je kunt dit opnieuw doen zodra de wachttijd voorbij is.';

  @override
  String get premiumRefundNothingTitle => 'Niets om terug te betalen';

  @override
  String get premiumRefundNothingMessage =>
      'We konden geen recente aankoop vinden om terug te betalen op dit account.';

  @override
  String get premiumRefundFailedTitle => 'Aankoop kon niet worden terugbetaald';

  @override
  String get premiumRefundFailedMessage =>
      'Er is iets misgegaan bij het verwerken van je terugbetaling. Neem contact op met de ondersteuning als dit blijft gebeuren.';

  @override
  String get premiumVerifyEmailTitle => 'Verifieer eerst je e-mailadres';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Je moet je e-mailadres verifiëren voordat je $productName kunt kopen.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Afrekenen niet beschikbaar';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Afrekenen is geblokkeerd voor dit account. Neem contact op met $supportEmail als je hulp nodig hebt.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Afrekenen is geblokkeerd voor dit account.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Kan geen verbinding maken met $domain. Controleer je internetverbinding en probeer het opnieuw.';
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
