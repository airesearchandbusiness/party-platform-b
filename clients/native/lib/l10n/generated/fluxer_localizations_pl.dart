// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class FluxerLocalizationsPl extends FluxerLocalizations {
  FluxerLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get reconnectingTitle => 'Coś się zepsuło!';

  @override
  String get chatJumpToPresent => 'Przejdź do najnowszych';

  @override
  String get chatViewingOlderMessages => 'Wyświetlasz starsze wiadomości';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Przejdź do pierwszej nieprzeczytanej wiadomości';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get chatNewMessagesBarMarkRead => 'Oznacz jako przeczytane';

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

    return '$unreadCountString+ nowych wiadomości od $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nowych wiadomości',
      many: '$unreadCount nowych wiadomości',
      few: '$unreadCount nowe wiadomości',
      one: '$unreadCount nowa wiadomość',
    );
    return '$_temp0 od $compactTime';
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

    return '$unreadCountString+ nowych od $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nowej',
      many: '$unreadCount nowych',
      few: '$unreadCount nowe',
      one: '$unreadCount nowa',
    );
    return '$_temp0 od $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Coś jest nie tak z instancją.\nZaraz powinno być naprawione!';

  @override
  String get gatewayReconnectingToast => 'Ponowne łączenie…';

  @override
  String get gatewayReconnectTryAgain => 'Spróbuj ponownie';

  @override
  String get gatewayConnectedToast => 'Połączono';

  @override
  String gatewayOfflineToast(String productName) {
    return 'You\'re offline. $productName reconnects when you\'re back online.';
  }

  @override
  String get sessionExpiredToast =>
      'Twoja sesja wygasła. Proszę zaloguj się ponownie.';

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
    return 'Twoje konto zostanie usunięte $date. Zalogowanie się przed tym dniem anuluje usunięcie.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Twoje konto jest zaplanowane do usunięcia. Zalogowanie się przed datą usunięcia je anuluje.';

  @override
  String get accountDeletionImmediateNotice =>
      'Usuwamy teraz Twoje konto. Jeśli do konta jest przypisany adres e-mail, wyślemy Ci wiadomość, gdy skończymy.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Usuwamy teraz Twoje konto.';

  @override
  String get accountDisabledNotice =>
      'Twoje konto jest wyłączone. Zaloguj się ponownie, gdy zechcesz z niego korzystać.';

  @override
  String splashStartupFailed(String error) {
    return 'Nie udało się uruchomić: $error';
  }

  @override
  String get retry => 'Ponów próbę';

  @override
  String get splashConnectionLost => 'Utracono połączenie';

  @override
  String get splashViewOnStatusPage => 'Zobacz na stronie statusu';

  @override
  String get splashConnectionIssuesPrompt => 'Problemy z połączeniem?';

  @override
  String get splashStatusPageLink => 'Strona statusu';

  @override
  String get splashReadIncident => 'Przeczytaj o incydencie';

  @override
  String get splashIncidentHistory => 'Historia incydentów';

  @override
  String get nagbarLearnMore => 'Dowiedz się więcej';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Zaplanowano prace konserwacyjne na $localizedTime. Przewidywany czas trwania: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Trwa konserwacja. Przewidywany czas trwania: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete =>
      'Prace konserwacyjne zostały zakończone.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Cześć, $displayName! Dokończ rejestrację konta, aby nie stracić do niego dostępu.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Cześć $displayName, zweryfikuj swój adres e-mail.';
  }

  @override
  String get verificationResendEmail => 'Wyślij e-mail ponownie';

  @override
  String get verificationEmailSent =>
      'Wysłano e-mail weryfikacyjny. Sprawdź swoją skrzynkę odbiorczą.';

  @override
  String get verificationEmailRateLimited =>
      'Wysłano zbyt wiele próśb o e-maile weryfikacyjne. Poczekaj chwilę i spróbuj ponownie.';

  @override
  String get nagbarOpenSettings => 'Otwórz ustawienia';

  @override
  String get systemPermissionSettingsTitle => 'Nadaj uprawnienie';

  @override
  String get systemPermissionSettingsOpenSettings => 'Otwórz ustawienia';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName nie posiada dostępu do Twojego mikrofonu. Możesz mu go nadać w ustawieniach prywatności urządzenia.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName nie posiada dostępu do Twojego aparatu. Możesz mu go nadać w ustawieniach prywatności urządzenia.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName nie ma dostępu do Twojej biblioteki zdjęć. Możesz włączyć tę funkcję w ustawieniach prywatności urządzenia.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName nie posiada uprawnień do wysyłania powiadomień. Możesz mu je nadać w ustawieniach urządzenia.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Twoja subskrypcja nie odnowiła się, ale nadal masz dostęp do korzyści $productName do $graceDate. Działaj teraz, aby nie stracić wszystkich korzyści.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Nie udało się odnowić Twojej subskrypcji $productName. Korzyści $productName zachowujesz do $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Twoja subskrypcja $productName wygasła. Odnów teraz, aby zachować swoje korzyści.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Twoja subskrypcja $productName wygasła.';
  }

  @override
  String get nagbarManageSubscription => 'Zarządzaj subskrypcją';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Witamy w $productFullName. Poznaj swoje korzyści $productName i zarządzaj subskrypcją.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Zobacz funkcje $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Masz nowy kod podarunkowy w swoim ekwipunku prezentów.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Masz $count nowych kodów podarunkowych w ekwipunku prezentów.';
  }

  @override
  String get nagbarViewGiftInventory => 'Wyświetl ekwipunek prezentów';

  @override
  String get nagbarVisionaryMfa =>
      'Włącz uwierzytelnianie dwuskładnikowe, aby chronić swoje konto Visionary.';

  @override
  String get nagbarEnableMfa => 'Włącz 2FA';

  @override
  String nagbarGuildMembershipCta(String communityName) {
    return 'Dołącz do $communityName, aby rozmawiać z zespołem i być na bieżąco.';
  }

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String nagbarJoinCommunity(String communityName) {
    return 'Dołącz do $communityName';
  }

  @override
  String get nagbarPushNotification =>
      'Włącz powiadomienia, aby nie przegapić wiadomości i wzmianek.';

  @override
  String get nagbarEnableNotifications => 'Włącz powiadomienia';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalid => 'Wprowadź prawidłowy adres e-mail.';

  @override
  String get password => 'Hasło';

  @override
  String get forgotPassword => 'Nie pamiętasz hasła?';

  @override
  String get logIn => 'Zaloguj się';

  @override
  String get logInWithPasskey => 'Zaloguj się za pomocą klucza dostępu';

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
          'Logując się, akceptujesz <terms>Warunki korzystania z usługi</terms> i <privacy>Politykę prywatności</privacy>.',
      'terms':
          'Logując się, akceptujesz <terms>Warunki korzystania z usługi</terms>.',
      'other':
          'Logując się, akceptujesz <privacy>Politykę prywatności</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return 'Kontynuuj z $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Zaloguj się, używając dostawcy logowania jednokrotnego Twojej organizacji.';

  @override
  String get failedToStartSso => 'Nie udało się uruchomić SSO';

  @override
  String get ssoCancelled => 'Logowanie SSO zostało anulowane';

  @override
  String preferSso(String provider) {
    return 'Wolisz używać SSO? Kontynuuj z $provider.';
  }

  @override
  String get needAccountPrompt => 'Nie masz konta? ';

  @override
  String get register => 'Zarejestruj się';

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
  String get orDivider => 'LUB';

  @override
  String get cancel => 'Anuluj';

  @override
  String get ipAuthCheckEmail => 'Sprawdź pocztę';

  @override
  String ipAuthDescription(String email) {
    return 'Wysłaliśmy e-mail z linkiem autoryzującym to logowanie. Otwórz swoją skrzynkę odbiorczą dla $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Utracono połączenie';

  @override
  String get ipAuthConnectionLostDescription =>
      'Utraciliśmy połączenie podczas oczekiwania na autoryzację. Spróbuj ponownie.';

  @override
  String get ipAuthLinkExpired => 'Link do logowania wygasł';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Ten link autoryzacyjny wygasł. Zaloguj się ponownie.';

  @override
  String get ipAuthResendEmail => 'Wyślij e-mail ponownie';

  @override
  String get ipAuthResent => 'Wysłano ponownie';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Wstecz';

  @override
  String get next => 'Dalej';

  @override
  String get create => 'Utwórz';

  @override
  String get mfaTitle => 'Uwierzytelnianie dwuskładnikowe';

  @override
  String get mfaChooseMethod => 'Wybierz metodę weryfikacji';

  @override
  String get mfaMethodTotp => 'Aplikacja uwierzytelniająca';

  @override
  String get mfaMethodWebauthn => 'Klucz bezpieczeństwa / klucz dostępu';

  @override
  String get mfaTotpDescription =>
      'Wprowadź 6-cyfrowy kod z aplikacji uwierzytelniającej lub jeden z kodów zapasowych.';

  @override
  String get mfaCodeLabel => 'Kod';

  @override
  String get mfaTryAnotherMethod => 'Spróbuj innej metody';

  @override
  String get mfaPasskeyUnavailable =>
      'Klucze dostępu z tej instancji nie działają w tej aplikacji, a Twoje konto nie ma innej metody weryfikacji. Zaloguj się zamiast tego w przeglądarce.';

  @override
  String get mfaUseSecurityKey =>
      'Spróbuj użyć klucza bezpieczeństwa / klucza dostępu';

  @override
  String get mfaUseBackupCode => 'Użyj kodu zapasowego';

  @override
  String get mfaUseAuthenticatorCode =>
      'Użyj kodu z aplikacji uwierzytelniającej';

  @override
  String get accountSelectorTitle => 'Wybierz konto';

  @override
  String get accountSelectorDescription =>
      'Wybierz konto, aby kontynuować, lub dodaj inne.';

  @override
  String get accountAdd => 'Dodaj konto';

  @override
  String get accountRemoveDescription =>
      'Spowoduje to usunięcie zapisanej sesji dla tego konta.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Wylogować z konta $identifier?';
  }

  @override
  String get accountExpired => 'Wygasło';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Twoja sesja dla $name wygasła. Zaloguj się ponownie.';
  }

  @override
  String get accountManageTitle => 'Zarządzaj kontami';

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
      'Nie udało się przełączyć kont. Spróbuj ponownie.';

  @override
  String get profileTabMenuSwitchAccounts => 'Przełącz konta';

  @override
  String get statusChangeSheetTitle => 'Ustaw status';

  @override
  String get statusOnlineStatusSection => 'Status online';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusIdle => 'Nieaktywny';

  @override
  String get statusDnd => 'Nie przeszkadzać';

  @override
  String get statusInvisible => 'Niewidoczny';

  @override
  String get statusOffline => 'Offline';

  @override
  String get statusUntilIChangeIt => 'Dopóki nie zmienię';

  @override
  String get statusDontClear => 'Nie czyść';

  @override
  String get statusFor10Seconds => 'Przez 10 sekund';

  @override
  String get statusClearAfter10Seconds => '10 sekund';

  @override
  String get statusClearAfter15Minutes => '15 minut';

  @override
  String get statusClearAfter30Minutes => '30 minut';

  @override
  String get statusClearAfter1Hour => '1 godzina';

  @override
  String get statusClearAfter3Hours => '3 godziny';

  @override
  String get statusClearAfter4Hours => '4 godziny';

  @override
  String get statusClearAfter8Hours => '8 godzin';

  @override
  String get statusClearAfter24Hours => '24 godziny';

  @override
  String get statusClearAfter3Days => '3 dni';

  @override
  String get statusDndDescription =>
      'Nie będziesz otrzymywać powiadomień na komputerze';

  @override
  String get statusInvisibleDescription =>
      'Inni będą widzieć Twój status jako offline';

  @override
  String get customStatusSetTitle => 'Ustaw status niestandardowy';

  @override
  String get customStatusCurrentHint => 'Status niestandardowy';

  @override
  String get customStatusClear => 'Wyczyść status niestandardowy';

  @override
  String get customStatusPlaceholder => 'Co słychać?';

  @override
  String get customStatusChooseEmoji => 'Wybierz emoji';

  @override
  String get customStatusClearAfter => 'Wyczyść po';

  @override
  String get customStatusSave => 'Zapisz';

  @override
  String get accountActive => 'Aktywne konto';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get suspendedTemporaryTitle => 'Konto zawieszone';

  @override
  String get suspendedBannedTitle => 'Konto zablokowane';

  @override
  String get suspendedClosedTitle => 'Konto zamknięte';

  @override
  String get suspendedWhatHappened => 'Co się stało';

  @override
  String get suspendedWhy => 'Dlaczego';

  @override
  String get suspendedHowWeDecided => 'Jak podjęliśmy decyzję';

  @override
  String get suspendedHowToAppeal => 'Jak się odwołać';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Komentarz naszego zespołu: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Identyfikator decyzji: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Zasada: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Jeśli uważasz, że popełniliśmy błąd, napisz na adres $email i podaj swoją nazwę użytkownika.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Jeśli uważasz, że popełniliśmy błąd, napisz na adres $email do $deadline. Podaj identyfikator decyzji i swoją nazwę użytkownika. Odwołania są bezpłatne, a każde z nich rozpatruje człowiek.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Jeśli uważasz, że popełniliśmy błąd, napisz na adres $email do $deadline. Jeśli możesz, napisz z adresu e-mail przypisanego do Twojego konta i podaj identyfikator decyzji. Odwołania są bezpłatne, a każde z nich rozpatruje człowiek.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Aby poprosić nas o usunięcie konta i danych, napisz na adres $email z adresu przypisanego do Twojego konta.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Aby poprosić nas o usunięcie konta i danych, napisz na adres $email i podaj swoją nazwę użytkownika.';
  }

  @override
  String get suspendedBackToLogin => 'Powrót do logowania';

  @override
  String get forgotPasswordTitle => 'Nie pamiętasz hasła?';

  @override
  String get forgotPasswordDescription =>
      'Wpisz swój adres e-mail, a wyślemy Ci link do zresetowania hasła.';

  @override
  String get forgotPasswordSubmit => 'Wyślij link do resetowania';

  @override
  String get forgotPasswordSentTitle => 'Sprawdź pocztę';

  @override
  String get forgotPasswordSentDescription =>
      'Wysłaliśmy instrukcje resetowania hasła na Twój adres e-mail. Sprawdź skrzynkę odbiorczą i kliknij link, aby zresetować hasło.';

  @override
  String get forgotPasswordBackToLogin => 'Powrót do logowania';

  @override
  String get resetPasswordTitle => 'Ustaw nowe hasło';

  @override
  String get resetPasswordDescription =>
      'Wpisz nowe hasło poniżej, aby zakończyć proces resetowania.';

  @override
  String get resetPasswordNewPassword => 'Nowe hasło';

  @override
  String get resetPasswordConfirm => 'Potwierdź nowe hasło';

  @override
  String get resetPasswordSubmit => 'Zresetuj hasło';

  @override
  String get resetPasswordMismatch => 'Hasła nie pasują do siebie.';

  @override
  String get recoverAccountTitle => 'Odzyskaj swoje konto';

  @override
  String get recoverAccountDescription =>
      'Wpisz swoją nazwę użytkownika i klucz odzyskiwania z zestawu odzyskiwania, a następnie wybierz nowe hasło.';

  @override
  String get recoverAccountNoKit =>
      'Nie masz zestawu do odzyskiwania? Poproś administratora tej instancji o link do zresetowania hasła.';

  @override
  String get recoveryKitTitle => 'Twój zestaw odzyskiwania';

  @override
  String get recoveryKitCreatedDescription =>
      'Jeśli zapomnisz hasła, ten zestaw będzie jedynym sposobem na powrót do konta. Przechowuj go w bezpiecznym miejscu, na przykład w menedżerze haseł lub jako wydrukowaną kopię.';

  @override
  String get recoveryKitReplacedDescription =>
      'Twój stary zestaw odzyskiwania danych już nie działa. Przechowaj ten nowy w bezpiecznym miejscu.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Twoje hasło zostało zresetowane. Twój stary zestaw odzyskiwania nie działa już. Przechowaj ten nowy w bezpiecznym miejscu.';

  @override
  String get recoveryKitWarning =>
      'Każdy, kto ma ten klucz, może zresetować Twoje hasło. Nigdy go nie udostępniaj.';

  @override
  String get recoveryKitKeyLabel => 'Klucz odzyskiwania';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Zestaw odzyskiwania $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Zapisz tę stronę w bezpiecznym miejscu. Jeśli zapomnisz hasła, możesz jej użyć, aby odzyskać dostęp do konta. Każda osoba posiadająca ten klucz odzyskiwania może zresetować Twoje hasło, dlatego nigdy go nie udostępniaj.';

  @override
  String get recoveryKitInstanceLabel => 'Instancja';

  @override
  String get recoveryKitCreatedAtLabel => 'Utworzono';

  @override
  String get recoveryKitQrCaption =>
      'Zeskanuj, aby otworzyć stronę odzyskiwania z wypełnionymi danymi.';

  @override
  String get recoveryKitStepsTitle => 'Jak odzyskać konto';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Przejdź do $recoverUrl lub zeskanuj kod QR.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Wpisz swoją nazwę użytkownika i ten klucz odzyskiwania.';

  @override
  String get recoveryKitStepPassword =>
      'Wybierz nowe hasło. Otrzymasz nowy zestaw odzyskiwania, a ten przestanie działać.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Kody zapasowe do uwierzytelniania dwuskładnikowego';

  @override
  String get recoveryKitBackupCodesNote =>
      'Każdy kod działa raz zamiast Twojej aplikacji uwierzytelniającej.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Nie udało się załadować kodów zapasowych.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Dołącz moje kody zapasowe uwierzytelniania dwuskładnikowego do zapisanego obrazu';

  @override
  String get recoveryKitCopy => 'Kopiuj';

  @override
  String get recoveryKitCopied => 'Skopiowano klucz odzyskiwania';

  @override
  String get recoveryKitSaveImage => 'Zapisz obraz';

  @override
  String get recoveryKitSaved => 'Zapisano zestaw odzyskiwania';

  @override
  String get recoveryKitSavedToPhotos =>
      'Zapisano zestaw odzyskiwania w Zdjęciach';

  @override
  String get recoveryKitSaveFailed =>
      'Nie udało się zapisać zestawu odzyskiwania. Spróbuj ponownie lub skopiuj klucz.';

  @override
  String get recoveryKitAcknowledge =>
      'Przechowam mój zestaw odzyskiwania w bezpiecznym miejscu';

  @override
  String get recoveryKitCreateFailed =>
      'Nie udało się utworzyć zestawu odzyskiwania. Możesz go utworzyć później w ustawieniach konta.';

  @override
  String get recoveryKitSectionTitle => 'Zestaw odzyskiwania';

  @override
  String get recoveryKitSectionDescription =>
      'Pozwala zresetować hasło, jeśli je zapomnisz.';

  @override
  String get recoveryKitNone => 'Nie masz jeszcze zestawu odzyskiwania';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Utworzono $time';
  }

  @override
  String get recoveryKitCreate => 'Utwórz zestaw odzyskiwania';

  @override
  String get recoveryKitCreateNew => 'Utwórz nowy zestaw';

  @override
  String get recoveryKitReplaceTitle => 'Utworzyć nowy zestaw odzyskiwania?';

  @override
  String get recoveryKitReplaceDescription =>
      'Twój obecny zestaw przestanie działać, gdy tylko utworzysz nowy.';

  @override
  String get recoveryKitReminderTitle => 'Zapisz zestaw odzyskiwania';

  @override
  String get recoveryKitReminderBody =>
      'Twoje konto nie ma adresu e-mail. Jeśli zapomnisz hasła, zestaw odzyskiwania to jedyny sposób na powrót. Zajmie to tylko minutę.';

  @override
  String get registerUsernameSignInHint =>
      'Logujesz się tym identyfikatorem. Wybierz taki, który zapamiętasz.';

  @override
  String get registerUsernameTaken => 'Ta nazwa użytkownika jest już zajęta';

  @override
  String get registerUsernameAvailable => 'Ta nazwa użytkownika jest dostępna';

  @override
  String get claimAccountUsernameDescription =>
      'Zarejestruj swoje konto, wybierając nazwę użytkownika i hasło. Będziesz się logować za ich pomocą, więc wybierz takie, które zapamiętasz.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Twoje konto nie zostało jeszcze odebrane. Bez nazwy użytkownika i hasła nie będziesz mógł/mogła logować się z innych urządzeń i możesz stracić dostęp do swojego konta. Odbierz swoje konto teraz, aby je zabezpieczyć.';

  @override
  String get registerTitle => 'Utwórz konto';

  @override
  String get registerDisplayName => 'Nazwa wyświetlana (opcjonalnie)';

  @override
  String get registerDisplayNameHint => 'Jak inni mają Cię nazywać?';

  @override
  String get registerUsername => 'Nazwa użytkownika (opcjonalnie)';

  @override
  String get registerUsernameHint =>
      'Pozostaw puste, aby użyć losowej nazwy użytkownika';

  @override
  String get registerUsernameTagHint =>
      'Automatycznie zostanie dodany 4-cyfrowy tag, aby zapewnić unikalność';

  @override
  String get registerDateOfBirth => 'Data urodzenia';

  @override
  String get registerDateOfBirthDone => 'Gotowe';

  @override
  String get registerDateOfBirthNotSet => 'Nie ustawiono';

  @override
  String get registerMonth => 'Miesiąc';

  @override
  String get registerDay => 'Dzień';

  @override
  String get registerYear => 'Rok';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Akceptuję <terms>Warunki korzystania z usługi</terms> i <privacy>Politykę prywatności</privacy>',
      'terms': 'Akceptuję <terms>Warunki korzystania z usługi</terms>',
      'other': 'Akceptuję <privacy>Politykę prywatności</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Przyjmuję do wiadomości, że ta instancja nie toleruje niestosownych treści ani użytkowników dopuszczających się nadużyć, a jej administratorzy mogą usuwać treści i konta łamiące te zasady.';

  @override
  String get registerConfirmPassword => 'Potwierdź hasło';

  @override
  String get registerSubmit => 'Utwórz konto';

  @override
  String get registerHaveAccount => 'Masz już konto? ';

  @override
  String get registerPendingApproval =>
      'Twoja prośba o konto oczekuje na zatwierdzenie. Możesz się zalogować po zatwierdzeniu jej przez administratora.';

  @override
  String get registerClosed =>
      'Rejestracja jest obecnie zamknięta. Aby utworzyć konto, użyj linku rejestracyjnego od administratora.';

  @override
  String get passkeyNoCredentials =>
      'Nie znaleziono kluczy dostępu dla tej aplikacji. Zaloguj się zamiast tego za pomocą adresu e-mail i hasła.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'To urządzenie nie ma klucza dostępu do tego konta. Użyj urządzenia lub menedżera haseł, w którym go zapisano.';

  @override
  String get passkeyDeviceNotSupported =>
      'Klucze dostępu nie są obsługiwane na tym urządzeniu.';

  @override
  String get passkeyDomainNotAssociated =>
      'Klucze dostępu nie są skonfigurowane dla tej aplikacji. Zaloguj się zamiast tego za pomocą adresu e-mail i hasła.';

  @override
  String get passkeyTimeout =>
      'Uwierzytelnianie kluczem dostępu przekroczyło limit czasu. Spróbuj ponownie.';

  @override
  String get passkeyFailed =>
      'Nie udało się uwierzytelnić kluczem dostępu. Spróbuj ponownie.';

  @override
  String get errorUnableToCreateAccount =>
      'Nie można utworzyć konta. Spróbuj ponownie.';

  @override
  String get errorUnableToSignIn =>
      'Nie można się teraz zalogować. Spróbuj ponownie.';

  @override
  String get errorServiceUnavailable =>
      'Ta instancja jest tymczasowo niedostępna. Spróbuj ponownie za chwilę.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Nieprawidłowy adres e-mail lub hasło.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Nieprawidłowa nazwa użytkownika lub hasło.';

  @override
  String get errorUnableToSendResetLink =>
      'Nie można wysłać linku resetującego. Spróbuj ponownie.';

  @override
  String get errorUnableToResetPassword =>
      'Nie można zresetować hasła. Spróbuj ponownie.';

  @override
  String get embedInviteJoin => 'Dołącz do społeczności';

  @override
  String get embedInviteGoTo => 'Przejdź do społeczności';

  @override
  String embedInviteOnline(String count) {
    return '$count online';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount Członka',
      many: '$formattedCount Członków',
      few: '$formattedCount Członkowie',
      one: '$formattedCount Członek',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Nieznane zaproszenie';

  @override
  String get embedInviteUnknownSubtitle =>
      'Spróbuj poprosić o nowe zaproszenie.';

  @override
  String get embedInviteHiddenTitle => 'Invite hidden';

  @override
  String get embedInviteHiddenSubtitle => 'Streamer mode hides invites.';

  @override
  String get inviteLinkHidden => 'Invite link hidden';

  @override
  String get embedInviteUnavailable => 'Zaproszenie niedostępne';

  @override
  String get embedInviteJoinGroup => 'Dołącz do grupy';

  @override
  String get embedInviteAlreadyJoined => 'Już dołączono';

  @override
  String get embedInviteDisabled => 'Zaproszenia wyłączone';

  @override
  String get embedInvitePaused =>
      'Zaproszenia do tej społeczności są wstrzymane.';

  @override
  String embedInvitePausedRaid(String productName) {
    return 'Aplikacja $productName wykryła potencjalny nalot, więc nowi użytkownicy nie mogą teraz dołączyć.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Ta społeczność wstrzymała zaproszenia. Spróbuj ponownie później.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return 'Aplikacja $productName wykryła potencjalny nalot na tę społeczność. Zaproszenia są wstrzymane, więc nowi użytkownicy nie mogą teraz dołączyć.';
  }

  @override
  String get inviteAcceptTitle => 'Zaproszono Cię do dołączenia';

  @override
  String get inviteAcceptJoinButton => 'Dołącz do społeczności';

  @override
  String get inviteAcceptGoToButton => 'Przejdź do społeczności';

  @override
  String get inviteAcceptInvitesPaused => 'Zaproszenia wstrzymane';

  @override
  String get inviteAcceptNotFoundTitle => 'Zaproszenie nieprawidłowe';

  @override
  String get inviteAcceptNotFoundDescription =>
      'To zaproszenie może być nieaktualne lub nieprawidłowe.';

  @override
  String get invalidDeepLinkTitle => 'Nie można otworzyć linku';

  @override
  String get invalidDeepLinkDescription =>
      'Ten link może być uszkodzony, dostępny tylko w internecie lub możesz nie mieć do niego dostępu. Sprawdź link i spróbuj ponownie.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Przejdź do strony głównej';

  @override
  String get inviteAcceptJoinGroupButton => 'Dołącz do grupy';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Zostałeś zaproszony do grupy prywatnej przez $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'kogoś';

  @override
  String get mentionUnknownChannel => 'nieznany-kanał';

  @override
  String get channelAccessDeniedTitle => 'Brak dostępu do kanału';

  @override
  String get channelAccessDeniedDescription =>
      'Nie masz dostępu do kanału, na który wysłano tę wiadomość.';

  @override
  String get messageJumpLinkNoAccess => 'Brak dostępu';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => 'Udostępniony motyw';

  @override
  String get embedThemeWebOnly =>
      'Motywy można importować tylko w przeglądarce lub na komputerze.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Wizjoner (dożywotni $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni $productName',
      one: '$count dzień $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tygodni $productName',
      one: 'tydzień $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miesięcy $productName',
      one: 'miesiąc $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lat $productName',
      one: 'rok $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Od $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Kliknij, aby odebrać prezent!';

  @override
  String get embedGiftAlreadyRedeemed => 'Już odebrano';

  @override
  String get embedGiftClaimAccountHelp =>
      'Dokończ rejestrację konta, aby odebrać ten prezent.';

  @override
  String get embedGiftClaim => 'Odbierz prezent';

  @override
  String get embedGiftClaimAccount =>
      'Dokończ rejestrację konta, aby odebrać prezent';

  @override
  String get embedGiftUnknownTitle => 'Nieznany prezent';

  @override
  String get embedGiftUnknownSubtitle =>
      'Ten kod podarunkowy jest nieprawidłowy lub został już wykorzystany.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Odbierz swój prezent, aby aktywować subskrypcję $productName!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Ten prezent został już odebrany.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Tego prezentu nie można odebrać w aplikacji na iOS. Możesz go odebrać w aplikacji na komputer.';

  @override
  String get giftAcceptMaybeLater => 'Może później';

  @override
  String get giftRedeemedToast => 'Prezent odebrany!';

  @override
  String get giftRedeemInvalidTitle => 'Nieprawidłowy kod podarunkowy';

  @override
  String get giftRedeemInvalidMessage =>
      'Ten kod jest nieprawidłowy lub został już użyty.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Prezent już odebrany';

  @override
  String get giftRedeemAlreadyRedeemedMessage =>
      'Ten kod został już wykorzystany.';

  @override
  String get giftRedeemNotFoundTitle => 'Nie znaleziono prezentu';

  @override
  String get giftRedeemNotFoundMessage => 'Ten kod nie istnieje.';

  @override
  String get giftRedeemFailedTitle => 'Nie udało się zrealizować prezentu';

  @override
  String get giftRedeemFailedMessage =>
      'Nie udało się odebrać tego prezentu. Spróbuj ponownie.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Nie można zrealizować tego prezentu';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Konta Visionary nie mogą odebrać prezentów Plutonium. Skopiuj link, aby udostępnić go znajomemu.';

  @override
  String get giftCopyLink => 'Kopiuj link do prezentu';

  @override
  String get privacySettings => 'Ustawienia prywatności';

  @override
  String get privacyDirectMessages => 'Wiadomości prywatne';

  @override
  String get privacyDirectMessagesDescription =>
      'Zezwalaj na wiadomości prywatne od innych członków tej społeczności';

  @override
  String get privacyBotDirectMessages => 'Wiadomości prywatne od botów';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Zezwalaj botom z tej społeczności na wysyłanie Ci wiadomości prywatnych';

  @override
  String get privacyMutualDmsDisabled =>
      'Administratorzy społeczności wyłączyli otrzymywanie wiadomości prywatnych wyłącznie od wzajemnych członków tej społeczności.';

  @override
  String get communityDebug => 'Debugowanie społeczności';

  @override
  String get copiedToClipboard => 'Skopiowano do schowka';

  @override
  String get notificationSettings => 'Ustawienia powiadomień';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Wycisz $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Wyciszenie społeczności zapobiega pojawianiu się wskaźników nieprzeczytanych i powiadomień, chyba że zostaniesz wspomniany.';

  @override
  String get notificationCommunitySettings =>
      'Ustawienia powiadomień społeczności';

  @override
  String get notificationAllMessages => 'Wszystkie wiadomości';

  @override
  String get notificationOnlyMentions => 'Tylko wzmianki';

  @override
  String get notificationNothing => 'Nic';

  @override
  String get notificationSuppressEveryone => 'Tłumacz @everyone i @here';

  @override
  String get notificationSuppressRoles => 'Tłumacz wszystkie wzmianki o rolach';

  @override
  String get notificationMobilePush => 'Powiadomienia push na telefonie';

  @override
  String get notificationOverrides => 'Indywidualne ustawienia powiadomień';

  @override
  String get notificationSelectChannel => 'Wybierz kanał lub kategorię';

  @override
  String get notificationOnlyAtMentions => 'Tylko wzmianki @';

  @override
  String get notificationMuteChannel => 'Wycisz kanał';

  @override
  String get notificationUnmuteChannel => 'Cofnij wyciszenie kanału';

  @override
  String get notificationUseCategoryDefault =>
      'Użyj domyślnych ustawień kategorii';

  @override
  String get notificationUseCommunityDefault =>
      'Użyj domyślnych ustawień społeczności';

  @override
  String get notificationNoCategory => 'Bez kategorii';

  @override
  String get dmMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get dmMuteConversation => 'Wycisz rozmowę prywatną';

  @override
  String get dmUnmuteConversation => 'Cofnij wyciszenie rozmowy prywatnej';

  @override
  String get dmPinDm => 'Przypnij rozmowę prywatną';

  @override
  String get dmUnpinDm => 'Odepnij rozmowę prywatną';

  @override
  String get dmAlwaysShowInSidebar => 'Zawsze pokazuj na pasku bocznym';

  @override
  String get dmRemoveFromAlwaysShown => 'Usuń z zawsze widocznych';

  @override
  String get dmCloseDm => 'Zamknij rozmowę prywatną';

  @override
  String get dmCloseDmConfirmTitle => 'Zamknij rozmowę prywatną';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Czy na pewno chcesz zamknąć swój DM z $username? Zawsze możesz go otworzyć ponownie później.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Usunąć Twoje wiadomości w tej rozmowie?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Spowoduje to trwałe usunięcie wszystkich wiadomości wysłanych przez Ciebie w tej rozmowie. Tej operacji nie można cofnąć.';

  @override
  String get dmCopyChannelId => 'Kopiuj ID kanału';

  @override
  String get dmChannelIdCopied => 'Skopiowano ID kanału';

  @override
  String get dmCopyUserId => 'Kopiuj ID użytkownika';

  @override
  String get dmUserIdCopied => 'Skopiowano identyfikator użytkownika';

  @override
  String get dmViewProfile => 'Wyświetl profil';

  @override
  String get dmVoiceCall => 'Rozpocznij połączenie głosowe';

  @override
  String get incomingVoiceCallTitle => 'Przychodzące połączenie głosowe';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Odbierz';

  @override
  String get incomingVoiceCallDecline => 'Odrzuć';

  @override
  String get incomingVoiceCallLabel => 'Połączenie przychodzące';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Ignoruj';

  @override
  String get directVoiceCallNotEligible =>
      'Nie można rozpocząć tego połączenia. Spróbuj ponownie za chwilę.';

  @override
  String get voiceJoinCallFailed =>
      'Nie udało się połączyć z tym połączeniem. Sprawdź swoje połączenie i spróbuj ponownie.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Nie udało się dołączyć do tego połączenia. Sprawdź swoje połączenie i spróbuj ponownie.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Nie udało się zaktualizować tego połączenia na serwerze. Sprawdź swoje połączenie i spróbuj ponownie.';

  @override
  String get dmAddNote => 'Dodaj notatkę';

  @override
  String get dmEditGroup => 'Edytuj grupę';

  @override
  String get dmInviteToCommunity => 'Zaproś do społeczności';

  @override
  String get dmBlock => 'Zablokuj';

  @override
  String get dmLeaveGroup => 'Opuść grupę';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Wysłano zaproszenie do społeczności $communityName';
  }

  @override
  String get dmInviteSendFailed =>
      'Nie udało się wysłać zaproszenia. Spróbuj ponownie.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count członka',
      many: '$count członków',
      few: '$count członkowie',
      one: '$count członek',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'Na 15 minut';

  @override
  String get dmMuteFor30Min => 'Na 30 minut';

  @override
  String get dmMuteFor1Hour => 'Na 1 godzinę';

  @override
  String get dmMuteFor3Hours => 'Na 3 godziny';

  @override
  String get dmMuteFor4Hours => 'Na 4 godziny';

  @override
  String get dmMuteFor8Hours => 'Na 8 godzin';

  @override
  String get dmMuteFor24Hours => 'Na 24 godziny';

  @override
  String get dmMuteFor3Days => 'Na 3 dni';

  @override
  String get dmMuteForever => 'Dopóki nie włączę ponownie';

  @override
  String get dmPinGroupDm => 'Przypnij czat grupowy';

  @override
  String get dmUnpinGroupDm => 'Odepnij czat grupowy';

  @override
  String get dmUnnamedGroup => 'Grupa bez nazwy';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Grupa użytkownika $resolvedName';
  }

  @override
  String get dmFavoriteDm => 'Dodaj rozmowę prywatną do ulubionych';

  @override
  String get dmUnfavoriteDm => 'Usuń rozmowę prywatną z ulubionych';

  @override
  String get dmFavoriteGroupDm => 'Dodaj czat grupowy do ulubionych';

  @override
  String get dmUnfavoriteGroupDm => 'Usuń czat grupowy z ulubionych';

  @override
  String get dmChangeFriendNickname => 'Zmień pseudonim znajomego';

  @override
  String get dmRemoveFriend => 'Usuń znajomego';

  @override
  String get dmAddFriend => 'Dodaj znajomego';

  @override
  String get dmAcceptFriendRequest => 'Zaakceptuj zaproszenie do znajomych';

  @override
  String get dmIgnoreFriendRequest => 'Ignoruj zaproszenie do znajomych';

  @override
  String get dmFriendRequestSent => 'Zaproszenie do znajomych wysłane';

  @override
  String get dmUnblock => 'Odblokuj';

  @override
  String get dmDebugUser => 'Debuguj użytkownika';

  @override
  String get dmDebugChannel => 'Debuguj kanał';

  @override
  String get dmDebugCategory => 'Debuguj kategorię';

  @override
  String get dmPinned => 'Przypięta rozmowa prywatna';

  @override
  String get dmUnpinned => 'Odpięto rozmowę prywatną';

  @override
  String get dmMuted => 'Wyciszony DM';

  @override
  String get dmUnmuted => 'Odblokowany DM';

  @override
  String get dmRemoveFriendConfirmTitle => 'Usuń znajomego';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Czy na pewno chcesz usunąć $username jako znajomego?';
  }

  @override
  String get dmBlockConfirmTitle => 'Zablokuj użytkownika';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Czy na pewno chcesz zablokować $username? Nie będzie mógł/mogła wysyłać Ci wiadomości ani próśb o znajomość.';
  }

  @override
  String get dmFriendRequestSentToast => 'Zaproszenie do znajomych wysłane';

  @override
  String get dmAddFriends => 'Dodaj znajomych';

  @override
  String get addFriendSheetTitle => 'Dodaj znajomego';

  @override
  String get addFriendUsernameLabel => 'Nazwa użytkownika znajomego';

  @override
  String get addFriendSendRequest => 'Wyślij zaproszenie';

  @override
  String get addFriendNoUserFound =>
      'Nie znaleziono użytkownika o tej nazwie użytkownika.';

  @override
  String get addFriendInvalidUsername =>
      'Wprowadź prawidłową nazwę użytkownika (Nazwa użytkownika#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Zaproszenie do znajomych wysłane';

  @override
  String get addFriendClaimTitle => 'Dokończ rejestrację swojego konta';

  @override
  String get addFriendClaimDescription =>
      'Dokończ rejestrację konta, aby wysyłać zaproszenia do znajomych.';

  @override
  String get addFriendVerifyTitle => 'Zweryfikuj swój adres e-mail';

  @override
  String get addFriendVerifyDescription =>
      'Musisz zweryfikować swój adres e-mail, zanim wyślesz zaproszenia do znajomych.';

  @override
  String get addFriendVerifyEmail => 'Zweryfikuj e-mail';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Oczekujące prośby o znajomość ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Wysłane prośby o znajomość ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Przychodzące zaproszenie do znajomych';

  @override
  String get addFriendOutgoingStatus => 'Zaproszenie do znajomych wysłane';

  @override
  String get addFriendViewProfile => 'Wyświetl profil';

  @override
  String get addFriendAccept => 'Akceptuj';

  @override
  String get addFriendIgnore => 'Ignoruj';

  @override
  String get addFriendAcceptTitle => 'Zaakceptuj zaproszenie do znajomych';

  @override
  String get addFriendIgnoreTitle => 'Ignoruj zaproszenie do znajomych';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Zaakceptować zaproszenie do znajomych od użytkownika $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Zignorować zaproszenie do znajomych od $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Anuluj zaproszenie';

  @override
  String get addFriendCancelRequestFailed =>
      'Nie udało się anulować zaproszenia do znajomych. Spróbuj ponownie.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Ta osoba nie akceptuje teraz zaproszeń do znajomych.';

  @override
  String get addFriendUnblockFirst =>
      'Aby wysłać zaproszenie do znajomych, najpierw odblokuj tę osobę.';

  @override
  String get addFriendCannotSendToSelf =>
      'Nie możesz wysłać zaproszenia do znajomych do siebie.';

  @override
  String get addFriendAlreadyFriends =>
      'Ten użytkownik jest już na Twojej liście znajomych.';

  @override
  String get addFriendClaimToSend =>
      'Dokończ rejestrację, aby wysyłać zaproszenia do znajomych.';

  @override
  String get addFriendVerifyToSend =>
      'Zweryfikuj swój adres e-mail, zanim wyślesz zaproszenia do znajomych.';

  @override
  String get addFriendFriendsListFull =>
      'Twoja lista znajomych lub lista tej osoby jest pełna. Usuń kogoś i spróbuj ponownie.';

  @override
  String get addFriendSendFailedTitle =>
      'Nie udało się wysłać zaproszenia do znajomych';

  @override
  String get addFriendSendFailedMessage =>
      'Nie udało się wysłać zaproszenia do znajomych. Spróbuj ponownie.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'System';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Znajdź emoji swoich marzeń';

  @override
  String get emojiSearchEmpty =>
      'Brak emotikon pasujących do Twojego wyszukiwania';

  @override
  String get emojiAutocompleteDefaultLabel => 'Domyślne emoji';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'To domyślna emotka w $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Ten emoji pochodzi z tej społeczności. Możesz go używać wszędzie.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'To jest niestandardowe emoji ze społeczności.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'To jest niestandardowe emoji ze społeczności. Poproś autora o zaproszenie, aby móc używać tego emoji.';

  @override
  String get emojiInfoFromHeader => 'Ten emoji pochodzi z';

  @override
  String get emojiInfoDiscoverableCommunity => 'Widoczna w sekcji „Odkrywaj”';

  @override
  String get emojiInfoPrivateCommunity => 'Prywatna społeczność';

  @override
  String get emojiInfoVerifiedCommunity => 'Zweryfikowana społeczność';

  @override
  String get emojiInfoAddToFavorites => 'Dodaj do ulubionych';

  @override
  String get emojiInfoRemoveFromFavorites => 'Usuń z ulubionych';

  @override
  String get emojiFrequentlyUsed => 'Często używane';

  @override
  String get emojiTabGifs => 'GIF-y';

  @override
  String get emojiTabMedia => 'Multimedia';

  @override
  String get emojiTabStickers => 'Naklejki';

  @override
  String get emojiTabEmojis => 'Emoji';

  @override
  String get gifPickerSearch => 'Szukaj GIF-ów';

  @override
  String get gifPickerSearchKlipy => 'Szukaj Klipy';

  @override
  String get gifPickerSearchTenor => 'Szukaj Tenor';

  @override
  String get gifPickerFavorites => 'Ulubione';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Brak ulubionych GIF-ów';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Dodaj GIF do ulubionych, aby zobaczyć go tutaj.';

  @override
  String get gifPickerTrending => 'Popularne GIF-y';

  @override
  String get gifPickerNoResultsTitle => 'Brak wyników wyszukiwania';

  @override
  String get gifPickerNoResultsDescription => 'Spróbuj innej frazy';

  @override
  String get gifPickerLoadFailedTitle => 'Nie udało się załadować GIF-ów';

  @override
  String get gifPickerLoadFailedBody =>
      'Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get emojiCategoryPeople => 'Osoby';

  @override
  String get emojiCategoryNature => 'Natura';

  @override
  String get emojiCategoryFood => 'Jedzenie i picie';

  @override
  String get emojiCategoryActivity => 'Aktywności';

  @override
  String get emojiCategoryTravel => 'Podróże i miejsca';

  @override
  String get emojiCategoryObjects => 'Obiekty';

  @override
  String get emojiCategorySymbols => 'Symbole';

  @override
  String get emojiCategoryFlags => 'Flagi';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Odblokuj $emojiCount z $communityCount dzięki Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Nie pokazuj ponownie';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count niestandardowych emotikon',
      one: '$count niestandardowa emotikona',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count społeczności',
      one: '$count społeczność',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Znajdź idealną naklejkę';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Brak dostępnych naklejek';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Dołącz do społeczności z naklejkami, aby używać ich tutaj.';

  @override
  String get stickerPickerEmptyHereTitle => 'Brak dostępnych naklejek';

  @override
  String get stickerPickerEmptyHereBody =>
      'W tej rozmowie nie ma dostępnych naklejek.';

  @override
  String get stickerPickerNoResultsTitle => 'Nie znaleziono naklejek';

  @override
  String get stickerPickerNoResultsBody =>
      'Spróbuj innego wyszukiwanego hasła.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Odblokuj $stickerCount z $communityCount dzięki Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count naklejki',
      many: '$count naklejek',
      few: '$count naklejki',
      one: '$count naklejkę',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Ostrzeżenie o linku zewnętrznym';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Opuszczasz $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Linki zewnętrzne mogą być niebezpieczne. Prosimy o ostrożność.';

  @override
  String get externalLinkWarningDestinationUrl => 'Docelowy adres URL:';

  @override
  String get externalLinksSectionTitle => 'Linki zewnętrzne';

  @override
  String get externalLinksSectionDescription =>
      'Skonfiguruj sposób obsługi ostrzeżeń o linkach zewnętrznych.';

  @override
  String get externalLinkWarningTrustPrefix => 'Zawsze ufaj ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — pomiń to ostrzeżenie następnym razem';

  @override
  String get externalLinkVisitSite => 'Odwiedź stronę';

  @override
  String get externalLinkTrustAllLabel => 'Zawsze ufaj linkom zewnętrznym';

  @override
  String get externalLinkStripTrackingLabel =>
      'Usuwaj parametry śledzenia z adresów URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'Automatycznie usuwaj parametry śledzenia (takie jak utm_source, fbclid, gclid) z adresów URL w wysyłanych wiadomościach. Link zostanie oczyszczony, zanim dotrze do odbiorcy.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Ufać wszystkim linkom zewnętrznym?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Spowoduje to zaufanie do wszystkich linków zewnętrznych i pominięcie ostrzeżenia dla każdej domeny. Twoje istniejące zaufane domeny zostaną zastąpione. Jest to mniej bezpieczne.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Zaufaj wszystkim';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Przestać ufać wszystkim linkom?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Ostrzeżenia o linkach zewnętrznych będą ponownie wyświetlane. Zaufane domeny trzeba będzie dodawać pojedynczo.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Wyłącz zaufanie do wszystkich';

  @override
  String get externalLinkTrustedAllDescription =>
      'Wszystkie linki zewnętrzne są zaufane. Ostrzeżenia nie będą wyświetlane.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Masz $count zaufanych domen. Dodaj więcej, zaznaczając pole wyboru podczas odwiedzania linków zewnętrznych.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Po włączeniu żadne ostrzeżenia dotyczące linków zewnętrznych nie będą wyświetlane. Jest to mniej bezpieczne.';

  @override
  String get imageFileTooLarge =>
      'Plik obrazu jest za duży. Wybierz plik mniejszy niż 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Animowane awatary wymagają Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Animowane banery wymagają Plutonium';

  @override
  String get animatedAvifNotSupported => 'Animowane AVIF nieobsługiwane';

  @override
  String get animatedAvifNotSupportedBody =>
      'Przycinanie i obracanie animowanych plików AVIF nie jest jeszcze obsługiwane. Jeśli przejdziesz dalej, plik zostanie przesłany w oryginalnej formie.';

  @override
  String get uploadAsIs => 'Prześlij jako jest';

  @override
  String get croppingAnimatedNotSupported =>
      'Przycinanie animowanych obrazów nie jest jeszcze obsługiwane. Użyty zostanie oryginalny plik.';

  @override
  String get cropAvatar => 'Przytnij awatar';

  @override
  String get cropBanner => 'Przytnij baner';

  @override
  String get skip => 'Pomiń';

  @override
  String get crop => 'Przytnij';

  @override
  String get cropTouchHint =>
      'Uszczypnij, aby powiększyć, przeciągnij, aby przesunąć';

  @override
  String get cropMouseHint =>
      'Przeciągnij rogi, aby zmienić rozmiar, przeciągnij wewnątrz, aby przesunąć';

  @override
  String get changeYourFluxerTag => 'Zmień swoją nazwę użytkownika';

  @override
  String get fluxerTagDescriptionBase =>
      'Nazwy użytkownika mogą zawierać tylko litery (a-z, A-Z), cyfry (0-9) i podkreślenia. W nazwach użytkownika wielkość liter nie ma znaczenia.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Nazwy użytkowników mogą zawierać tylko litery (a-z, A-Z), cyfry (0-9) i podkreślenia. Nazwy użytkowników nie rozróżniają wielkości liter. Możesz wybrać dowolny dostępny 4-cyfrowy tag od #0000 do #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Nazwy użytkowników mogą zawierać tylko litery (a-z, A-Z), cyfry (0-9) i podkreślenia. Nazwy użytkowników nie rozróżniają wielkości liter. Możesz wybrać dowolny dostępny 4-cyfrowy tag od #0001 do #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Od $min do $max znaków';
  }

  @override
  String get validationAllowedChars =>
      'Tylko litery (a-z, A-Z), cyfry (0-9) i podkreślenia (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Nazwa użytkownika jest już zajęta';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Nazwa użytkownika $username#$discriminator jest już zajęty. Kontynuowanie spowoduje automatyczne ponowne wylosowanie Twojego dyskryminatora.';
  }

  @override
  String get customTagIsTemporary => 'Niestandardowy tag jest tymczasowy';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Twój niestandardowy 4-cyfrowy tag jest dostępny tylko wtedy, gdy Twoja subskrypcja Plutonium jest aktywna. Kiedy Twoja subskrypcja wygaśnie $date, Twój tag zostanie przywrócony do losowo przypisanej liczby po 3-dniowym okresie karencji.';
  }

  @override
  String get customTagTemporaryBody =>
      'Twój niestandardowy 4-cyfrowy tag jest dostępny tylko przez czas trwania aktywnej subskrypcji Plutonium. Po wygaśnięciu subskrypcji, po 3-dniowym okresie karencji, Twój tag zostanie zastąpiony losowo przypisanym numerem.';

  @override
  String get iUnderstandContinue => 'Rozumiem, kontynuuj';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Jeśli zapiszesz ten Nazwa użytkownika, Twój niestandardowy 4-cyfrowy tag zostanie zastąpiony losowym numerem po zakończeniu subskrypcji Plutonium. Jeśli Twoja subskrypcja nie zostanie odnowiona, będziesz mieć 3-dniowy okres karencji, zanim tag się zmieni.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Twój niestandardowy 4-cyfrowy tag (#$discriminator) jest aktywny podczas trwania subskrypcji Plutonium. Jeśli Twoja subskrypcja wygaśnie lub nie zostanie odnowiona po 3-dniowym okresie karencji, Twój tag zostanie zastąpiony losowym numerem.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Dostosuj swój 4-cyfrowy tag lub zachowaj go podczas zmiany nazwy użytkownika';

  @override
  String get fluxerTagUpdated => 'Nazwa użytkownika zaktualizowana';

  @override
  String get fluxerTagUpdateFailed =>
      'Nie udało się zaktualizować Nazwa użytkownika. Spróbuj ponownie.';

  @override
  String get continueAction => 'Dalej';

  @override
  String get profileCustomizationTitle => 'Dostosowywanie profilu';

  @override
  String get profileCustomizationDescription =>
      'Edytuj wygląd swojego profilu i zobacz podgląd na żywo';

  @override
  String get usernameLabel => 'Nazwa użytkownika';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Dokończ rejestrację konta, aby zmienić nazwę użytkownika';

  @override
  String get changeFluxerTag => 'Zmień nazwę użytkownika';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Dostosuj swój 4-cyfrowy tag (#$discriminator) do swoich potrzeb dzięki Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Zmień swoją nazwę użytkownika i 4-cyfrowy tag';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Twój niestandardowy tag (#$discriminator) jest powiązany z Twoją subskrypcją Plutonium i po jej wygaśnięciu zostanie zastąpiony losowym tagiem.';
  }

  @override
  String get displayNameLabel => 'Nazwa wyświetlana';

  @override
  String get pronounsLabel => 'Zaimki';

  @override
  String get avatarLabel => 'Awatar';

  @override
  String get changeAvatar => 'Zmień awatar';

  @override
  String get removeAvatar => 'Usuń awatar';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Maks. 10 MB. Zalecane: 512×512 px';

  @override
  String get bannerLabel => 'Baner';

  @override
  String get changeBanner => 'Zmień baner';

  @override
  String get removeBanner => 'Usuń baner';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Maks. 10 MB. Minimum: 960×540 px (16:9)';

  @override
  String get accentColorLabel => 'Kolor akcentu';

  @override
  String get accentColorDescription =>
      'Dostosowuje kolor obramowania i banera na Twoim profilu';

  @override
  String get aboutMeLabel => 'O mnie';

  @override
  String get aboutMeHelperText =>
      'Możesz używać linków, emoji i formatowania Markdown.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Odznaki';

  @override
  String get profileBadgesSettingsDescription =>
      'Wybierz, które odznaki inni widzą w twoim profilu.';

  @override
  String get profileBadgesSettingsEmpty => 'Nie masz jeszcze żadnych odznak.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Nie udało się wczytać twoich odznak.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Pokaż $badgeLabel w twoim profilu';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Pokaż wszystkie odznaki';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count odznaki więcej, pokaż wszystkie',
      many: '+$count odznak więcej, pokaż wszystkie',
      few: '+$count odznaki więcej, pokaż wszystkie',
      one: '+$count odznaka więcej, pokaż wszystkie',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Widoczne tylko wtedy, gdy twoja odznaka Visionary jest widoczna i nie jest pokazywana jako subskrypcja.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Prywatność odznaki Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Kontroluj, jak Twoja odznaka Plutonium jest wyświetlana innym';

  @override
  String get hidePlutoniumBadgeLabel => 'Całkowicie ukryj odznakę Plutonium';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Całkowicie ukryj swoją odznakę Plutonium przed innymi użytkownikami';

  @override
  String get hidePlutoniumPurchaseDate => 'Ukryj datę zakupu Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Ukryj datę zakupu Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Usuń datę pierwszego zakupu Plutonium z Twojej odznaki';

  @override
  String get maskVisionaryAsSubscription =>
      'Pokazuj Visionary jako subskrypcję';

  @override
  String get maskVisionaryDescription =>
      'Pokazuj Visionary jako zwykłą subskrypcję';

  @override
  String get hideVisionaryIdBadge => 'Ukryj odznakę Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Ukryj odznakę Visionary ID (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Usuń swoją odznakę Visionary ID';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass od $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'Pokaż odznakę w moim profilu';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Ukryj, od kiedy masz $operatorPassName';
  }

  @override
  String get operatorPassHideCount =>
      'Ukryj, ile masz przepustek Operator Pass';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Maks. 10 MB. Zalecane: 512×512 px. Animowane awatary (GIF) wymagają Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Dostosuj swój profil za pomocą statycznego lub animowanego banera, aby się wyróżniał.';

  @override
  String get getPlutonium => 'Zdobądź Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'W tej wersji aplikacji nie można kupić Plutonium.';

  @override
  String get profilePreviewLabel => 'Podgląd';

  @override
  String get profilePreviewMessage => 'Wiadomość';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Członek $productName od';
  }

  @override
  String get unclaimedAccountTitle => 'Konto z niedokończoną rejestracją';

  @override
  String get unclaimedAccountDescription =>
      'Twoje konto nie zostało jeszcze odebrane. Bez adresu e-mail i hasła możesz stracić dostęp. Odbierz swoje konto teraz, aby je zabezpieczyć.';

  @override
  String get claimAccount => 'Dokończ rejestrację konta';

  @override
  String get profileTypeLabel => 'Typ profilu';

  @override
  String get profileTypeGlobal => 'Profil globalny';

  @override
  String get profileTypeGuildDescription =>
      'Edytujesz swój profil dla tej społeczności. Będzie on widoczny tylko w tej społeczności i zastąpi Twój profil globalny.';

  @override
  String get communityNicknameLabel => 'Pseudonim w społeczności';

  @override
  String get perGuildPremiumUpsellText =>
      'Dostosowywanie awatara, banera, koloru akcentu i bio dla poszczególnych społeczności wymaga Plutonium. Pseudonim i zaimki społeczności są bezpłatne dla wszystkich.';

  @override
  String get avatarModeInherit => 'Użyj profilu globalnego';

  @override
  String get avatarModeCustom => 'Użyj własnego obrazu';

  @override
  String get avatarModeUnset => 'Nie pokazuj';

  @override
  String get profileSavedToast => 'Profil zaktualizowany';

  @override
  String get sudoTitle => 'Zweryfikuj swoją tożsamość';

  @override
  String get sudoDescription => 'Ta akcja wymaga weryfikacji, aby kontynuować.';

  @override
  String get sudoAuthenticatorCode => 'Kod z aplikacji uwierzytelniającej';

  @override
  String get sudoMethodPassword => 'Hasło';

  @override
  String get sudoMethodTotp => 'Aplikacja uwierzytelniająca';

  @override
  String get sudoVerificationFailed =>
      'Weryfikacja nie powiodła się. Spróbuj ponownie.';

  @override
  String get sudoWrongPassword => 'Hasło jest nieprawidłowe. Spróbuj ponownie.';

  @override
  String get sudoEmailCodeSend => 'Wyślij mi kod e-mailem';

  @override
  String get sudoEmailCodeSent =>
      'Wysłaliśmy 6-cyfrowy kod na Twój adres e-mail.';

  @override
  String get sudoEmailCodeLabel => 'Kod z e-maila';

  @override
  String get sudoEmailCodeResend => 'Wyślij nowy kod';

  @override
  String get sudoSsoReauthHint =>
      'Zaloguj się ponownie, aby potwierdzić, że to Ty.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Zaloguj się ponownie';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Zaloguj się przez $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Zalogowano się na inne konto. Zaloguj się na konto, którego tu używasz.';

  @override
  String get sudoPasskeyUnavailable =>
      'Klucze dostępu z tej instancji nie działają w tej aplikacji. Użyj aplikacji uwierzytelniającej lub kodu zapasowego albo potwierdź w przeglądarce.';

  @override
  String get securityAccountTitle => 'Konto';

  @override
  String get securityAccountDescription =>
      'Zarządzaj swoim adresem e-mail, hasłem i ustawieniami konta';

  @override
  String get securitySectionTitle => 'Bezpieczeństwo';

  @override
  String get securitySectionDescription =>
      'Chroń swoje konto za pomocą uwierzytelniania dwuskładnikowego i kluczy dostępu';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Chroń swoje konto za pomocą uwierzytelniania dwuskładnikowego';

  @override
  String get securityLoginEmailSectionTitle => 'Ustawienia e-mail';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Zarządzaj adresem e-mail używanym do logowania się do $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Adres e-mail';

  @override
  String get securityLoginNoEmailSet => 'Brak adresu e-mail';

  @override
  String get securityLoginChangeEmail => 'Zmień adres e-mail';

  @override
  String get securityLoginAddEmail => 'Dodaj adres e-mail';

  @override
  String get securityLoginReveal => 'Odkryj';

  @override
  String get securityLoginHide => 'Ukryj';

  @override
  String get securityLoginPasswordSectionTitle => 'Hasło';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Zmień hasło, aby zapewnić bezpieczeństwo konta';

  @override
  String get securityLoginCurrentPasswordLabel => 'Aktualne hasło';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Ostatnio zmieniono: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Ostatnio zmieniono: Nigdy';

  @override
  String get securityLoginNoPasswordSet => 'Brak ustawionego hasła';

  @override
  String get securityLoginChangePassword => 'Zmień hasło';

  @override
  String get securityLoginSetPassword => 'Ustaw hasło';

  @override
  String get passwordChangeTitle => 'Zmień hasło';

  @override
  String get passwordChangeIntroDescription =>
      'Wyślemy kod weryfikacyjny na Twój adres e-mail, aby potwierdzić Twoją tożsamość przed zmianą hasła.';

  @override
  String get passwordChangeStart => 'Rozpocznij';

  @override
  String get passwordChangeVerifyTitle => 'Zweryfikuj swój adres e-mail';

  @override
  String get passwordChangeVerifyDescription =>
      'Wprowadź kod weryfikacyjny wysłany na Twój adres e-mail.';

  @override
  String get passwordChangeVerificationCode => 'Kod weryfikacyjny';

  @override
  String get passwordChangeVerify => 'Zweryfikuj';

  @override
  String get passwordChangeNewPasswordTitle => 'Ustaw nowe hasło';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Wprowadź poniżej nowe hasło.';

  @override
  String get passwordChangeNewPassword => 'Nowe hasło';

  @override
  String get passwordChangeConfirmPassword => 'Potwierdź nowe hasło';

  @override
  String get passwordChangeSubmit => 'Zmień hasło';

  @override
  String get passwordChangeSuccess => 'Hasło zmienione';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Hasła nie są zgodne';

  @override
  String get passwordChangeInvalidCode => 'Nieprawidłowy lub wygasły kod';

  @override
  String get emailChangeTitle => 'Zmień adres e-mail';

  @override
  String get emailChangeIntroDescription =>
      'Wyślemy kody weryfikacyjne, aby potwierdzić Twoją tożsamość przed zmianą adresu e-mail.';

  @override
  String get emailChangeStart => 'Rozpocznij';

  @override
  String get emailChangeVerifyOriginalTitle => 'Zweryfikuj bieżący e-mail';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Wpisz kod weryfikacyjny wysłany na Twój bieżący adres e-mail.';

  @override
  String get emailChangeNewEmailTitle => 'Wprowadź nowy adres e-mail';

  @override
  String get emailChangeNewEmailDescription =>
      'Wpisz nowy adres e-mail, którego chcesz użyć.';

  @override
  String get emailChangeNewEmailLabel => 'Nowy e-mail';

  @override
  String get emailChangeNewEmailSubmit => 'Wyślij kod weryfikacyjny';

  @override
  String get emailChangeVerifyNewTitle => 'Zweryfikuj nowy e-mail';

  @override
  String get emailChangeVerifyNewDescription =>
      'Wpisz kod weryfikacyjny wysłany na Twój nowy adres e-mail.';

  @override
  String get emailChangeSuccess => 'Adres e-mail zmieniony';

  @override
  String get emailChangeInvalidCode => 'Nieprawidłowy lub wygasły kod';

  @override
  String get resend => 'Wyślij ponownie';

  @override
  String resendCountdown(int seconds) {
    return 'Wyślij ponownie (${seconds}s)';
  }

  @override
  String get verificationCode => 'Kod weryfikacyjny';

  @override
  String get verify => 'Zweryfikuj';

  @override
  String get enable => 'Włącz';

  @override
  String get disable => 'Wyłącz';

  @override
  String get delete => 'Usuń';

  @override
  String get save => 'Zapisz';

  @override
  String get securityTfaSectionTitle => 'Uwierzytelnianie dwuskładnikowe';

  @override
  String get securityTfaSectionDescription =>
      'Dodaj dodatkową warstwę zabezpieczeń do swojego konta';

  @override
  String get securityTfaAuthenticatorApp => 'Aplikacja uwierzytelniająca';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Uwierzytelnianie dwuskładnikowe jest włączone';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Użyj aplikacji uwierzytelniającej do generowania kodów uwierzytelniania dwuskładnikowego';

  @override
  String get securityTfaBackupCodes => 'Kody zapasowe';

  @override
  String get securityTfaBackupCodesDescription =>
      'Wyświetlaj kody zapasowe do odzyskiwania konta i zarządzaj nimi';

  @override
  String get securityTfaViewCodes => 'Wyświetl kody';

  @override
  String get securityPasskeysSectionTitle => 'Klucze dostępu';

  @override
  String get securityPasskeysSectionDescription =>
      'Używaj kluczy dostępu do logowania bez hasła i uwierzytelniania dwuskładnikowego';

  @override
  String get securityPasskeysRegistered => 'Zarejestrowane klucze dostępu';

  @override
  String get securityPasskeysNone =>
      'Nie zarejestrowano żadnych kluczy dostępu';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'klucze dostępu',
      one: 'klucz dostępu',
    );
    return '$count $_temp0 zarejestrowane (maks. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Dodaj klucz dostępu';

  @override
  String securityPasskeysAdded(String date) {
    return 'Dodano: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Ostatnio użyto: $date';
  }

  @override
  String get securityPasskeysRename => 'Zmień nazwę';

  @override
  String get securityPasskeysDeleteTitle => 'Usuń klucz dostępu';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Czy na pewno chcesz usunąć klucz dostępu „$name”?';
  }

  @override
  String get securityPasskeyNameTitle => 'Nazwij klucz dostępu';

  @override
  String get securityPasskeyNameLabel => 'Nazwa klucza dostępu';

  @override
  String get securityPasskeyNameHint =>
      'np. YubiKey, iPhone, komputer służbowy';

  @override
  String get securityClaimTitle => 'Funkcje bezpieczeństwa';

  @override
  String get securityClaimDescription =>
      'Dokończ rejestrację konta, aby uzyskać dostęp do funkcji bezpieczeństwa, takich jak uwierzytelnianie dwuskładnikowe i klucze dostępu.';

  @override
  String get securityVerifyEmailRequired =>
      'Musisz zweryfikować swój adres e-mail, zanim będziesz mógł skonfigurować uwierzytelnianie dwuskładnikowe lub klucze dostępu.';

  @override
  String get totpEnableTitle => 'Skonfiguruj aplikację uwierzytelniającą';

  @override
  String get totpEnableDescription =>
      'Zeskanuj kod QR za pomocą swojej aplikacji uwierzytelniającej, aby wygenerować kody do uwierzytelniania dwuskładnikowego.';

  @override
  String get totpEnableCodeLabel => 'Kod';

  @override
  String get totpEnableCodeHint =>
      'Wpisz 6-cyfrowy kod z aplikacji uwierzytelniającej';

  @override
  String get totpEnableSuccess =>
      'Uwierzytelnianie dwuskładnikowe zostało włączone';

  @override
  String get totpDisableTitle => 'Usuń aplikację uwierzytelniającą';

  @override
  String get totpDisableDescription =>
      'Wpisz 6-cyfrowy kod z aplikacji uwierzytelniającej, aby wyłączyć uwierzytelnianie dwuskładnikowe.';

  @override
  String get totpDisableSuccess => 'Uwierzytelnianie dwuskładnikowe wyłączone';

  @override
  String get backupCodesTitle => 'Kody zapasowe';

  @override
  String get backupCodesWarning =>
      'Jeśli stracisz dostęp do swojej aplikacji uwierzytelniającej i nie będziesz mieć tych kodów, zostaniesz na stałe zablokowany na swoim koncie. Pobierz je lub skopiuj teraz i przechowuj w bezpiecznym miejscu.';

  @override
  String get backupCodesCopy => 'Kopiuj';

  @override
  String get backupCodesCopied => 'Kody zapasowe skopiowane do schowka';

  @override
  String get backupCodesAcknowledge =>
      'Pobrałem lub skopiowałem moje kody zapasowe i przechowuję je w bezpiecznym miejscu.';

  @override
  String get backupCodesDone => 'Gotowe';

  @override
  String get dangerZoneSectionTitle => 'Strefa zagrożenia';

  @override
  String get dangerZoneSectionDescription =>
      'Nieodwracalne i destrukcyjne działania';

  @override
  String get dangerZoneDisableTitle => 'Wyłącz konto';

  @override
  String get dangerZoneDisableDescription =>
      'Tymczasowo wyłącz swoje konto. Możesz je ponownie aktywować, logując się.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Usuń swoje konto i dane osobowe. Możesz też usunąć swoje wiadomości.';

  @override
  String get dangerZoneDeleteIntro =>
      'Twoje konto, profil i dane osobowe zostaną usunięte. Wiadomości, których nie usuniesz, pozostaną tam, gdzie je wysłano, bez Twojej nazwy i profilu.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Usuń też moje wiadomości';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Usuwa wszystkie wiadomości wysłane przez Ciebie w rozmowach prywatnych, czatach grupowych i społecznościach razem z Twoim kontem.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Aby zachować kopię swoich danych, najpierw poproś o eksport w sekcji $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Usuń za 14 dni';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Możesz to anulować, logując się w ciągu tych 14 dni.';

  @override
  String get dangerZoneDeleteSchedule => 'Zaplanuj usunięcie';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Twoje konto zostanie usunięte po okresie oczekiwania ustalonym przez tę instancję. Zalogowanie się wcześniej anuluje usunięcie.';

  @override
  String get dangerZoneDeleteNow => 'Usuń teraz';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Usunąć konto teraz?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Twoje konto zostanie usunięte od razu i nie będzie można go odzyskać.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Twoja subskrypcja Plutonium jest rozliczana przez Apple. Usunięcie konta jej nie anuluje, więc najpierw anuluj ją w App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Twoja subskrypcja Plutonium jest rozliczana przez Google Play. Usunięcie konta jej nie anuluje, więc najpierw anuluj ją w Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Wyłączenie konta wyloguje Cię ze wszystkich sesji. Możesz ponownie aktywować konto w dowolnym momencie, logując się ponownie.';

  @override
  String get dangerZoneDeleteTitle => 'Usuń konto';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'Nie można usunąć konta';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Jesteś właścicielem tych społeczności. Zanim usuniesz konto, usuń każdą z nich lub przekaż ją innemu członkowi.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Stuknij społeczność, aby otworzyć jej ustawienia. Opcja „Usuń społeczność” jest na samym dole. Aby ją przekazać, otwórz „Członkowie”, stuknij członka, stuknij trzy kropki w jego profilu i wybierz „Przekaż własność”.';

  @override
  String get claimAccountTitle => 'Dokończ rejestrację swojego konta';

  @override
  String get claimAccountDescription =>
      'Dokończ rejestrację konta, dodając adres e-mail i hasło. Przed zakończeniem wyślemy kod weryfikacyjny, aby potwierdzić Twój adres e-mail.';

  @override
  String get claimAccountEmailLabel => 'E-mail';

  @override
  String get claimAccountPasswordLabel => 'Hasło';

  @override
  String get claimAccountSendCode => 'Wyślij kod';

  @override
  String get claimAccountVerifyDescription =>
      'Wpisz kod, który wysłaliśmy na Twój adres e-mail, aby go zweryfikować. Twoje hasło zostanie ustawione po potwierdzeniu kodu.';

  @override
  String get claimAccountSuccess =>
      'Rejestracja konta została pomyślnie ukończona';

  @override
  String get genericError => 'Wystąpił błąd';

  @override
  String get networkErrorMessage => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get invalidCode => 'Nieprawidłowy kod';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lat temu',
      one: 'rok temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miesięcy temu',
      one: 'miesiąc temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni temu',
      one: 'dzień temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godzin temu',
      one: 'godzinę temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minut temu',
      one: 'minutę temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tygodni temu',
      one: '$count tydzień temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count minut',
      one: 'za $count minutę',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count godzin',
      one: 'za godzinę',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count dni',
      one: 'za $count dzień',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count tygodni',
      one: 'za tydzień',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count miesięcy',
      one: 'za $count miesiąc',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count lat',
      one: 'za rok',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'przed chwilą';

  @override
  String get authorizedAppsTitle => 'Autoryzowane aplikacje';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Te aplikacje otrzymały dostęp do Twojego konta $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Brak autoryzowanych aplikacji';

  @override
  String get authorizedAppsEmptyDescription =>
      'Nie autoryzowano żadnych aplikacji do dostępu do Twojego konta.';

  @override
  String get authorizedAppsLoadError =>
      'Nie udało się wczytać autoryzowanych aplikacji';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Autoryzowano $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Udzielone uprawnienia';

  @override
  String get authorizedAppsRevoke => 'Cofnij';

  @override
  String get authorizedAppsRevokeTitle => 'Cofnij dostęp aplikacji';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Czy na pewno chcesz cofnąć dostęp dla $appName? Ta aplikacja nie będzie już miała dostępu do Twojego konta.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Dostęp do podstawowych informacji profilowych (nazwa użytkownika, awatar itp.)';

  @override
  String get authorizedAppsScopeEmail => 'Wyświetl swój adres e-mail';

  @override
  String get authorizedAppsScopeGuilds =>
      'Wyświetl społeczności, do których należysz';

  @override
  String get authorizedAppsScopeConnections => 'Wyświetl połączone konta';

  @override
  String get authorizedAppsScopeBot =>
      'Dodaj bota do społeczności z żądanymi uprawnieniami';

  @override
  String get authorizedAppsScopeAdmin =>
      'Dostęp do punktów końcowych administracyjnych';

  @override
  String get applicationsTitle => 'Aplikacje';

  @override
  String get applicationsCreate => 'Utwórz aplikację';

  @override
  String get applicationsCreateSubmit => 'Utwórz';

  @override
  String get applicationsCreateClaimTooltip =>
      'Dokończ rejestrację konta, aby tworzyć aplikacje.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Przeczytaj dokumentację ($domain)';
  }

  @override
  String get applicationsLoadError => 'Nie udało się załadować aplikacji';

  @override
  String get applicationsLoadErrorDescription =>
      'Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get applicationsEmptyTitle => 'Brak aplikacji';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Utwórz swoją pierwszą aplikację, aby rozpocząć korzystanie z $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Utworzono $date';
  }

  @override
  String get applicationsName => 'Nazwa aplikacji';

  @override
  String get applicationsNameHint => 'Moja aplikacja';

  @override
  String get applicationsNameRequired => 'Nazwa aplikacji jest wymagana';

  @override
  String get applicationsBackToList => 'Wróć do listy';

  @override
  String get applicationsDetailLoadError =>
      'Nie udało się wczytać tej aplikacji';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Spróbuj ponownie lub wróć do listy aplikacji.';

  @override
  String get applicationsId => 'ID aplikacji';

  @override
  String get applicationsCopyId => 'Kopiuj ID';

  @override
  String get applicationsSecretsTitle => 'Sekrety i tokeny';

  @override
  String get applicationsSecretsDescription =>
      'Zachowaj je w bezpiecznym miejscu. Wygenerowanie nowych spowoduje przerwanie istniejących integracji.';

  @override
  String get applicationsClientSecret => 'Klucz tajny klienta';

  @override
  String get applicationsBotToken => 'Token bota';

  @override
  String get applicationsRegenerate => 'Wygeneruj ponownie';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Wygenerować nowy klucz tajny klienta?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Wygenerować ponownie token bota?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Wygenerowanie nowego klucza unieważni obecny. Zaktualizuj kod, który używa starej wartości.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Wygenerowanie nowego tokena unieważni obecny. Zaktualizuj cały kod, który używa starej wartości.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Klucz tajny klienta został wygenerowany ponownie. Zaktualizuj kod, który używa starego klucza.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Token bota został wygenerowany ponownie. Zaktualizuj cały kod, który używa starego tokena.';

  @override
  String get applicationsRegenerateFailed =>
      'Nie udało się ponownie wygenerować klucza tajnego';

  @override
  String get applicationsInfoTitle => 'Informacje o aplikacji';

  @override
  String get applicationsInfoDescription =>
      'Podstawowe ustawienia i dozwolone identyfikatory URI przekierowania.';

  @override
  String get applicationsPublicBot => 'Bot publiczny';

  @override
  String get applicationsPublicBotDescription =>
      'Zezwól każdemu na zapraszanie tego bota do swoich społeczności.';

  @override
  String get applicationsRequireCodeGrant =>
      'Wymagaj przepływu OAuth2 z kodem autoryzacyjnym';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Wymaga identyfikatora URI przekierowania i kodu autoryzacji podczas zapraszania tego bota.';

  @override
  String get applicationsRedirectUris => 'URI przekierowania';

  @override
  String get applicationsAddRedirect => 'Dodaj przekierowanie';

  @override
  String get applicationsDeleteRedirect => 'Usuń URI przekierowania';

  @override
  String get applicationsBotProfileTitle => 'Profil bota';

  @override
  String get applicationsBotProfileDescription =>
      'Awatar, tag i szczegółowy profil Twojego bota.';

  @override
  String get applicationsBotAvatar => 'Awatar bota';

  @override
  String get applicationsUsernameRequired => 'Nazwa użytkownika jest wymagana';

  @override
  String get applicationsUsernameTooLong =>
      'Nazwa użytkownika może mieć maksymalnie 32 znaki';

  @override
  String get applicationsUsernameInvalid =>
      'Nazwa użytkownika może zawierać tylko litery, cyfry i podkreślenia';

  @override
  String get applicationsBotUsername => 'Nazwa użytkownika bota';

  @override
  String get applicationsDiscriminator => 'Dyskryminator';

  @override
  String get applicationsBotBio => 'Biogram bota';

  @override
  String get applicationsBotBioHint =>
      'Pomocny bot, który potrafi zdziałać cuda!';

  @override
  String get applicationsNoBotBanner => 'Brak baneru bota';

  @override
  String get applicationsFriendlyBot => 'Przyjazny bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'Zezwól użytkownikom na wysyłanie temu botowi zaproszeń do znajomych, które będą wymagały ręcznego zatwierdzenia.';

  @override
  String get applicationsManualFriendApproval =>
      'Wymagaj ręcznego zatwierdzania zaproszeń do znajomych';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Zaproszenia do znajomych wysłane do tego bota wymagają ręcznego zatwierdzenia.';

  @override
  String get applicationsOauthBuilderTitle => 'Kreator adresu URL OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Utwórz adres URL autoryzacji z zakresami i uprawnieniami.';

  @override
  String get applicationsScopes => 'Zakresy autoryzacji';

  @override
  String get applicationsRedirectUri => 'URI przekierowania';

  @override
  String get applicationsSelectRedirectUri => 'Wybierz URI przekierowania';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'URI przekierowania jest wymagany, ponieważ ten bot wymaga przepływu OAuth2 z kodem autoryzacyjnym.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'URI przekierowania jest wymagany, jeśli używasz zakresów autoryzacji innych niż „bot”.';

  @override
  String get applicationsBotPermissions => 'Uprawnienia bota';

  @override
  String get applicationsAuthorizeUrl => 'Adres URL autoryzacji';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Wybierz zakresy autoryzacji oraz URI przekierowania, jeśli jest wymagany';

  @override
  String get applicationsCopyAuthorizeUrl => 'Kopiuj adres URL autoryzacji';

  @override
  String get applicationsCopiedUrl => 'Skopiowano adres URL do schowka';

  @override
  String get applicationsDangerTitle => 'Strefa zagrożenia';

  @override
  String get applicationsDangerSubtitle =>
      'Tej operacji nie można cofnąć. Usunięcie aplikacji spowoduje również usunięcie jej bota.';

  @override
  String get applicationsDangerHelper =>
      'Po usunięciu aplikacja i jej dane uwierzytelniające zostaną trwale usunięte.';

  @override
  String get applicationsDelete => 'Usuń aplikację';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Czy na pewno chcesz usunąć $name? Tej operacji nie można cofnąć. Wszystkie powiązane dane, w tym użytkownik bota, zostaną trwale usunięte.';
  }

  @override
  String get applicationsDeleteFailed => 'Nie udało się usunąć aplikacji';

  @override
  String get applicationsUpdated => 'Aplikację pomyślnie zaktualizowano';

  @override
  String get applicationsNoChanges => 'Brak zmian do zapisania';

  @override
  String get applicationsSearchBots => 'Aplikacje i boty';

  @override
  String get applicationsSearchBotsDescription =>
      'Twórz aplikacje i boty dla swojego konta oraz zarządzaj nimi';

  @override
  String get applicationsSearchInfoDescription =>
      'Edytuj podstawowe dane aplikacji i identyfikatory URI przekierowania';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Edytuj awatar, tag, biogram i baner bota oraz ustawienia zaproszeń do znajomych';

  @override
  String get applicationsSearchOauthDescription =>
      'Utwórz adres URL autoryzacji z zakresami, przekierowaniami i uprawnieniami bota';

  @override
  String get applicationsSearchSecretsDescription =>
      'Wyświetl i wygeneruj ponownie sekrety klienta i tokeny bota';

  @override
  String get applicationsSearchBotsKeyword => 'Boty';

  @override
  String get applicationsSearchDocumentation => 'Dokumentacja';

  @override
  String get blockedUsersTitle => 'Zablokowani użytkownicy';

  @override
  String get blockedUsersDescription =>
      'Zablokowani użytkownicy nie mogą wysyłać Ci zaproszeń do znajomych ani wiadomości prywatnych.';

  @override
  String get blockedUsersEmptyTitle => 'Brak zablokowanych użytkowników';

  @override
  String get blockedUsersEmptyDescription => 'Jeszcze nikogo nie zablokowano.';

  @override
  String get blockedUsersLoadError =>
      'Nie udało się załadować zablokowanych użytkowników';

  @override
  String get blockedUsersUnblock => 'Odblokuj';

  @override
  String get blockedUsersUnblockTitle => 'Odblokuj użytkownika';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Czy na pewno chcesz odblokować $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Kopiuj nazwę użytkownika';

  @override
  String get blockedUsersCopyId => 'Kopiuj ID użytkownika';

  @override
  String get userProfileLoadError => 'Nie udało się załadować profilu';

  @override
  String get userProfileLoading => 'Ładowanie profilu';

  @override
  String get userProfileRetry => 'Ponów próbę';

  @override
  String get userProfileMessage => 'Wiadomość';

  @override
  String get userProfileVoiceCall => 'Połączenie głosowe';

  @override
  String get userProfileVideoCall => 'Rozmowa wideo';

  @override
  String get userProfileEditProfile => 'Edytuj profil';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Pracownik $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Społeczność $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Partner $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Łowca błędów $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Subskrybent $premiumProductFullName od $date';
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
    return 'Wizjoner $productName od $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID Wizjonera #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Wspólni znajomi ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Wspólne społeczności ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Wspólni znajomi';

  @override
  String get userProfileMutualCommunitiesTitle => 'Wspólne społeczności';

  @override
  String get userProfileNoMutualFriends => 'Brak wspólnych znajomych.';

  @override
  String get userProfileNoMutualCommunities =>
      'Nie znaleziono wspólnych społeczności.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Pseudonim: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Otwórz rozmowę prywatną';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Zablokowałeś $username. Nie będziesz mógł wysyłać wiadomości, chyba że cofniesz blokadę.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Odblokuj';

  @override
  String get userProfileOpenDm => 'Otwórz rozmowę prywatną';

  @override
  String get userProfileNoteTitle => 'Notatka';

  @override
  String get userProfileNoteVisibility => '(widoczne tylko dla Ciebie)';

  @override
  String get userProfileNoteSave => 'Zapisz';

  @override
  String get userProfileNoteDelete => 'Usuń';

  @override
  String get userProfileMemberSince => 'Członek od';

  @override
  String get userProfileAboutMe => 'O mnie';

  @override
  String get userProfileRoles => 'Role';

  @override
  String get memberRoleAdd => 'Dodaj rolę';

  @override
  String memberRoleRemove(String roleName) {
    return 'Usuń rolę $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Ten użytkownik nie ma żadnych ról w tej społeczności.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Brak ról. Dodaj role w $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Brak dostępnych ról';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Obecnie w tej społeczności nie ma ról do przypisania, ale możesz utworzyć nową rolę w $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Ustawienia społeczności';

  @override
  String get guildSettingsRolesTab => 'Role';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Czas lokalny';

  @override
  String get profileLocalTimeSettingsTitle => 'Lokalny czas w profilu';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Ustaw raz swoją strefę czasową, aby $productName mógł aktualizować przesunięcie względem UTC przy zmianach czasu letniego. Inne osoby widzą tylko Twoje przesunięcie względem UTC, a nie dokładny identyfikator strefy czasowej.';
  }

  @override
  String get profileLocalTimeEditButton => 'Edytuj czas lokalny profilu';

  @override
  String get profileLocalTimeTimezoneLabel => 'Strefa czasowa';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Wybierz strefę czasową, której $productName używa do obliczenia przesunięcia względem UTC przy wyświetlaniu Twojego czasu lokalnego w profilu.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Szukaj stref czasowych';

  @override
  String get profileLocalTimeNotSet => 'Nie ustawiono';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Inni użytkownicy widzą tylko Twoją aktualną różnicę czasu względem UTC, gdy zdecydujesz się udostępnić lokalny czas w profilu. Nie widzą dokładnego identyfikatora strefy czasowej, takiego jak $timezoneIdentifierExample. $productName przechowuje ten identyfikator tylko po to, aby różnica czasu mogła być automatycznie aktualizowana wraz ze zmianą czasu letniego.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Wszyscy';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Zezwól każdemu, kto może wyświetlić Twój pełny profil, na sprawdzenie Twojego czasu lokalnego';

  @override
  String get profileLocalTimePrivacyFriends => 'Znajomi';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Zezwól znajomym na sprawdzenie Twojego czasu lokalnego';

  @override
  String get profileLocalTimePrivacyCommunityMembers =>
      'Członkowie społeczności';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Zezwól członkom społeczności, do których należysz, na sprawdzenie Twojego czasu lokalnego';

  @override
  String get userProfileSameTimeAsYou => 'Taka sama godzina jak u Ciebie';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration później niż u Ciebie';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration wcześniej niż u Ciebie';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godzin',
      one: '$hours godzina',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minut',
      one: '$minutes minuta',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godzin',
      one: '$hours godzina',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minut',
      one: '$minutes minuta',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Kopiuj nazwę użytkownika';

  @override
  String get userProfileCopyUserId => 'Kopiuj ID użytkownika';

  @override
  String get userProfileViewMainProfile => 'Wyświetl główny profil';

  @override
  String get userProfileViewCommunityProfile =>
      'Wyświetl profil w społeczności';

  @override
  String get userProfileBlockUser => 'Zablokuj użytkownika';

  @override
  String get userProfileUnblockUser => 'Odblokuj użytkownika';

  @override
  String get userProfileRemoveFriend => 'Usuń znajomego';

  @override
  String get userProfileBlockConfirmTitle => 'Zablokuj użytkownika';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Czy na pewno chcesz zablokować $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Odblokuj użytkownika';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Czy na pewno chcesz odblokować $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Usuń znajomego';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Czy na pewno chcesz usunąć $username z listy znajomych?';
  }

  @override
  String get userProfileFailedSaveNote => 'Nie udało się zapisać notatki';

  @override
  String get userProfileChangeNickname => 'Zmień pseudonim';

  @override
  String get userProfileKick => 'Wyrzuć';

  @override
  String get userProfileBan => 'Zbanuj';

  @override
  String get userProfileTimeout => 'Czasowe ograniczenie';

  @override
  String get userProfileRemoveTimeout => 'Cofnij czasowe ograniczenie';

  @override
  String get userProfileTransferOwnership => 'Przekaż własność';

  @override
  String get userProfileReportMessage => 'Zgłoś wiadomość';

  @override
  String get userProfileReportUserProfile => 'Zgłoś profil';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Wyrzucić $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Czy na pewno chcesz wyrzucić $username? Może on/ona dołączyć ponownie z nowym zaproszeniem.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Usunąć wyciszenie?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Usunięcie wyciszenia pozwoli $username ponownie wysyłać wiadomości, reagować i dołączać do kanałów głosowych.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Przekazać własność?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Przekazać własność tej społeczności użytkownikowi $username? Jest to nieodwracalne i stracisz wszystkie uprawnienia właściciela.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Zbanuj $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Czas trwania bana';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Niestandardowy czas trwania (sekundy)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Dowolna wartość od $min do $max sekund';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Usuń historię wiadomości';

  @override
  String get userProfileBanDeleteNone => 'Nie usuwaj żadnych';

  @override
  String get userProfileBanDelete24h => 'Z ostatnich 24 godzin';

  @override
  String get userProfileBanDelete7d => 'Poprzednie 7 dni';

  @override
  String get userProfileBanReasonLabel => 'Powód (opcjonalnie)';

  @override
  String get userProfileBanReasonHint => 'Wpisz powód zbanowania';

  @override
  String get userProfileBanSubmit => 'Zbanuj członka';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Wycisz $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Czas trwania ograniczenia';

  @override
  String get userProfileTimeoutSubmit => 'Wycisz członka';

  @override
  String get userProfileNicknameLabel => 'Pseudonim';

  @override
  String get userProfileNicknameHint => 'Wpisz pseudonim';

  @override
  String get userProfileNicknameSave => 'Zapisz';

  @override
  String userProfileKickSuccess(String username) {
    return 'Wyrzucono $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Zbanowano $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Wyciszono $username';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Usunięto wyciszenie dla $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Pseudonim zaktualizowany';

  @override
  String get userProfileTransferSuccess => 'Własność przeniesiona';

  @override
  String get durationPermanent => 'Na stałe';

  @override
  String get duration60Seconds => '60 sekund';

  @override
  String get duration5Minutes => '5 minut';

  @override
  String get duration10Minutes => '10 minut';

  @override
  String get duration1Hour => '1 godzina';

  @override
  String get duration12Hours => '12 godzin';

  @override
  String get duration1Day => '1 dzień';

  @override
  String get duration3Days => '3 dni';

  @override
  String get duration5Days => '5 dni';

  @override
  String get duration1Week => '1 tydzień';

  @override
  String get duration2Weeks => '2 tygodnie';

  @override
  String get duration1Month => '1 miesiąc';

  @override
  String get durationCustom => 'Niestandardowe…';

  @override
  String typingIndicatorOne(String name) {
    return 'Pisze $name...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return 'Piszą $name1 i $name2...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return 'Piszą $name1, $name2 i $name3...';
  }

  @override
  String get typingIndicatorMultiple => 'Kilka osób pisze…';

  @override
  String get typingIndicatorHandful =>
      'Zbiera się garstka klawiaturowych wojowników...';

  @override
  String get typingIndicatorSymphony =>
      'Rozpoczyna się symfonia stukających klawiszy...';

  @override
  String get typingIndicatorFiesta => 'To tutaj pełnoprawna fiesta pisania';

  @override
  String get typingIndicatorApocalypse => 'Wow, to jakaś apokalipsa pisania';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Cieszymy się, że tu jesteś, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Witaj, $username! Rozgość się.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Witaj, $username! Miło Cię tu widzieć.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Witaj, $username! Dołącz, kiedy tylko zechcesz.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Cześć $username, fajnie, że jesteś!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Cześć, $username! Mamy nadzieję, że Ci się spodoba.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Cześć, $username, witamy na pokładzie!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Cieszymy się, że do nas dołączasz, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Witaj, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Witaj, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Witaj, $username! Cieszymy się, że tu jesteś.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Witaj, $username! Mamy nadzieję, że dobrze spędzisz tu czas.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Witaj, $username! Twoja następna rozmowa zaczyna się tutaj.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Witaj, $username. Cieszymy się, że tu jesteś.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Miło Cię widzieć, $username! Witaj.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Witaj, $username! Cieszymy się, że jesteś z nami.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Witaj, $username! Zaczynajmy.';
  }

  @override
  String get relativeTimeShortNow => 'teraz';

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
      other: '$count godz.',
      one: '$count godz.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count d',
      one: '$count d',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mies.',
      one: '$count mies.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lat',
      one: '$count rok',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Moje urządzenia';

  @override
  String get linkedDevicesDescription =>
      'Zobacz wszystkie urządzenia, które są aktualnie zalogowane na Twoim koncie. Wyloguj wszystkie sesje, których nie rozpoznajesz.';

  @override
  String get linkedDevicesCurrentDevice => 'Obecne urządzenie';

  @override
  String get linkedDevicesOtherDevices => 'Inne urządzenia';

  @override
  String get linkedDevicesEnterSelection => 'Wejdź w tryb zaznaczania';

  @override
  String get linkedDevicesExitSelection => 'Wyjdź z trybu zaznaczania';

  @override
  String get linkedDevicesSelectAll => 'Zaznacz wszystko';

  @override
  String get linkedDevicesClearSelection => 'Wyczyść zaznaczenie';

  @override
  String get linkedDevicesRevokeTooltip => 'Cofnij dostęp urządzenia';

  @override
  String get linkedDevicesSignOutAll =>
      'Wyloguj się ze wszystkich innych urządzeń';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyloguj $count urządzeń',
      one: 'Wyloguj $count urządzenie',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyloguj $count urządzeń',
      one: 'Wyloguj $count urządzenie',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Wyloguj się ze wszystkich innych urządzeń';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Spowoduje to wylogowanie zaznaczonych urządzeń z Twojego konta. Będziesz musiał/a ponownie zalogować się na tych urządzeniach.',
      one:
          'Spowoduje to wylogowanie zaznaczonego urządzenia z Twojego konta. Będziesz musiał/a ponownie zalogować się na tym urządzeniu.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Spowoduje to wylogowanie zaznaczonych urządzeń z Twojego konta. Będziesz musiał/a ponownie zalogować się na tych urządzeniach.';

  @override
  String get linkedDevicesSignOutConfirm => 'Dalej';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Będziesz musiał/a ponownie zalogować się na wszystkich wylogowanych urządzeniach';

  @override
  String get linkedDevicesLoadErrorTitle => 'Błąd sieci';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Mamy problem z połączeniem z kontinuum czasoprzestrzennym. Sprawdź swoje połączenie i spróbuj ponownie.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Urządzenia wylogowane',
      one: 'Urządzenie wylogowane',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Nie udało się wylogować. Spróbuj ponownie.';

  @override
  String get linkedDevicesUnknownOs => 'Nieznany system operacyjny';

  @override
  String get linkedDevicesUnknownPlatform => 'Nieznana platforma';

  @override
  String get linkedDevicesViewDetails => 'Wyświetl szczegóły';

  @override
  String get linkedDevicesDetailsTitle => 'Szczegóły urządzenia';

  @override
  String get linkedDevicesDetailsDevice => 'Urządzenie';

  @override
  String get linkedDevicesDetailsClient => 'Klient';

  @override
  String get linkedDevicesDetailsLocation => 'Lokalizacja';

  @override
  String get linkedDevicesDetailsIp => 'Adres IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'Ostatnio używany';

  @override
  String get linkedDevicesCurrentSession => 'Aktualna sesja';

  @override
  String get linkedDevicesUnknown => 'Nieznany';

  @override
  String slowmodeLabel(String duration) {
    return 'Tryb spowolnienia $duration';
  }

  @override
  String get slowmodeTooltipActive =>
      'Jesteś w trybie spowolnienia. Poczekaj przed wysłaniem kolejnej wiadomości.';

  @override
  String get slowmodeTooltipImmune =>
      'Tryb spowolnienia jest włączony, ale jesteś zwolniony/a.';

  @override
  String get slowmodeStatusEnabled => 'Tryb wolny jest włączony';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Tryb wolny jest aktywny ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Tryb wolny jest ustawiony na $durationLabel, ale Cię nie obowiązuje.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Tryb wolny jest ustawiony na $durationLabel. Poczekaj przed wysłaniem kolejnej wiadomości.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Tryb wolny jest ustawiony na $durationLabel dla tego kanału.';
  }

  @override
  String get channelNoSendPermissionHint =>
      'Nie możesz wysyłać wiadomości na tym kanale.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Ogłoszenia systemowe od zespołu $productName. Nie możesz tutaj odpowiadać.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Wysyłanie wiadomości w tej społeczności jest tymczasowo wstrzymane.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Masz nałożone czasowe ograniczenie. Wysyłanie wiadomości, dodawanie reakcji i korzystanie z połączeń głosowych są zablokowane do jego wygaśnięcia.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Musisz dokończyć rejestrację konta, aby wysyłać wiadomości w tej społeczności.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Musisz zweryfikować swój adres e-mail, aby wysyłać wiadomości w tej społeczności.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Twoje konto jest zbyt nowe, by wysyłać wiadomości w tej społeczności.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Nie należysz do tej społeczności wystarczająco długo, aby wysyłać wiadomości.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Zweryfikuj e-mail';

  @override
  String get accountLimitedNotice =>
      'Wysyłanie wiadomości na Twoim koncie jest wstrzymane. Sprawdź e-mail i wykonaj jeden szybki krok, aby kontynuować.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Mój SMS nie dotarł';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Napisz na $supportEmail, a ktoś z naszego zespołu sprawdzi Twoje konto. Możesz też odpowiedzieć na e-mail, który Ci wysłaliśmy.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Kraj, w którym jesteś';

  @override
  String get messagingPausedHelpCopyDetails => 'Kopiuj szczegóły';

  @override
  String get messagingPausedHelpEmailSupport => 'Napisz do pomocy';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID konta: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Nazwa użytkownika: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Konto utworzone: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Kraj: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Te pliki są za duże, aby wysłać je razem';

  @override
  String get chatAttachmentDropToUpload => 'Upuść pliki, aby przesłać';

  @override
  String get chatAttachmentDropToSend => 'Upuść pliki, aby wysłać teraz';

  @override
  String get voiceMessageTitle => 'Wiadomość głosowa';

  @override
  String get voiceMessageHoldHint =>
      'Przytrzymaj, aby nagrać. Przeciągnij do kosza, aby usunąć, przesuń w górę, aby zablokować, lub puść, aby wysłać.';

  @override
  String get voiceMessageDiscard => 'Odrzuć wiadomość głosową';

  @override
  String get voiceMessageSend => 'Wyślij wiadomość głosową';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Nie można rozpocząć nagrywania. Zezwól na dostęp do mikrofonu.';

  @override
  String get voiceMessageMicInUse =>
      'Opuść rozmowę głosową, aby nagrać wiadomość głosową.';

  @override
  String get voiceMessageRecordingFailed =>
      'Nagrywanie nie powiodło się. Spróbuj ponownie.';

  @override
  String get voiceMessageSendFailed =>
      'Nie udało się wysłać wiadomości głosowej. Spróbuj ponownie.';

  @override
  String get voiceMessagePlay => 'Odtwórz';

  @override
  String get voiceMessagePause => 'Wstrzymaj';

  @override
  String get voiceMessageSeekForward => 'Przewiń do przodu';

  @override
  String get voiceMessageSeekBackward => 'Przewiń do tyłu';

  @override
  String get chatAttachmentEditTitle => 'Edytuj załącznik';

  @override
  String get chatAttachmentFilenameLabel => 'Nazwa pliku';

  @override
  String get chatAttachmentDescriptionLabel => 'Opis';

  @override
  String get chatAttachmentDescriptionHint => 'Opcjonalny tekst alternatywny';

  @override
  String get chatAttachmentSpoilerLabel => 'Oznacz jako spoiler';

  @override
  String get chatAttachmentRemove => 'Usuń załącznik';

  @override
  String get chatAttachmentDownload => 'Pobierz';

  @override
  String get chatAttachmentDownloadedToast => 'Zapisano w zdjęciach';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Nie udało się pobrać załącznika';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName potrzebuje dostępu do Twojej biblioteki zdjęć, aby zapisać ten załącznik.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Załącznik wygasł';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozwiń ($count linii)',
      one: 'Rozwiń ($count linia)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zwiń ($count linii)',
      one: 'Zwiń ($count linia)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozwiń ($count wierszy)',
      one: 'Rozwiń ($count wiersz)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zwiń ($count wierszy)',
      one: 'Zwiń ($count wiersz)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (pozostało $count linii)',
      one: '... (pozostała $count linia)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (pozostało $count wierszy)',
      many: '... (pozostało $count wierszy)',
      few: '... (pozostały $count wiersze)',
      one: '... (pozostał $count wiersz)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Wyświetl cały plik';

  @override
  String get chatTextualPreviewChangeLanguage => 'Zmień język';

  @override
  String get chatTextualPreviewSearchLanguage => 'Szukaj języka…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Podświetlanie składni';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Brak wyników';

  @override
  String get chatTextualPreviewMoreOptions => 'Więcej opcji';

  @override
  String get chatTextualPreviewWrapText => 'Zawijaj tekst';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Plik jest za duży do podglądu w tekście (limit $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Nie można załadować podglądu.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Zwykły tekst';

  @override
  String get chatTextualPreviewCopy => 'Kopiuj';

  @override
  String get chatAttachmentSourceGallery => 'Galeria';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Przeglądaj pliki';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Odkryj spoiler';

  @override
  String get matureMediaRevealButton => 'Odkryj';

  @override
  String get matureMediaRevealLabel => 'Odkryj multimedia wrażliwe';

  @override
  String get matureMediaAppLockedLabel =>
      'Multimedia wrażliwe są ukryte na iPhonie i iPadzie.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Multimedia wrażliwe są ukryte dla Twojego konta.';

  @override
  String get matureContentTitle => 'Treści dla dorosłych';

  @override
  String get matureCommunityTitle => 'Społeczność dla dorosłych';

  @override
  String get matureCategoryTitle => 'Kategoria dla dorosłych';

  @override
  String get matureChannelTitle => 'Kanał dla dorosłych';

  @override
  String get communityContentWarningTitle =>
      'Ostrzeżenie o treściach społeczności';

  @override
  String get categoryContentWarningTitle =>
      'Ostrzeżenie o treściach w kategorii';

  @override
  String get channelContentWarningTitle => 'Ostrzeżenie o treściach w kanale';

  @override
  String get defaultContentWarningBody => 'Zawiera treści wrażliwe.';

  @override
  String get matureCommunityBody =>
      'Ta społeczność jest oznaczona jako zawierająca treści dla dorosłych i może zawierać materiały nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureCategoryBody =>
      'Ta kategoria jest oznaczona jako zawierająca treści dla dorosłych i może zawierać materiały nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureChannelBody =>
      'Ten kanał jest oznaczony jako zawierający treści dla dorosłych i może zawierać materiały nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureVoiceChannelBody =>
      'Ten kanał głosowy jest oznaczony jako zawierający treści dla dorosłych i może zawierać materiały nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureLinkChannelBody =>
      'Ten kanał z linkami jest oznaczony jako zawierający treści dla dorosłych i może otwierać materiały, które mogą być nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureCommunityUnavailableBody =>
      'Ta społeczność dla dorosłych jest niedostępna dla Twojego konta.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Ta kategoria dla dorosłych jest niedostępna dla Twojego konta.';

  @override
  String get matureChannelUnavailableBody =>
      'Ten kanał dla dorosłych nie jest dostępny dla Twojego konta.';

  @override
  String get matureContentAppLockedBody =>
      'Treści 18+ są wyłączone na iPhonie i iPadzie. Aby wyświetlać tutaj społeczności i kanały oznaczone jako 18+, otwórz Fluxer w przeglądarce lub na komputerze, przejdź do sekcji „Prywatność” w ustawieniach i włącz opcję „Zezwól na treści 18+ na iPhonie i iPadzie”.';

  @override
  String get matureContentRegionLockedBody =>
      'Ze względu na przepisy dotyczące treści dla dorosłych obowiązujące w Twojej lokalizacji treści dla dorosłych nie są tu dostępne.';

  @override
  String get matureMessageHiddenPreview => 'Wiadomość na kanale 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer nie jest dostępny na tym koncie';

  @override
  String get ageRangeUnderMinimumBody =>
      'Przedział wiekowy udostępniony przez Twoje Apple Account to poniżej 13 lat. Fluxer jest przeznaczony wyłącznie dla osób w wieku 13 lat i starszych.';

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
  String get matureContentProceedButton => 'Kontynuuj';

  @override
  String get matureContentUnderstandButton => 'Rozumiem';

  @override
  String get matureContentOpenLinkButton => 'Otwórz link';

  @override
  String get sensitiveContentFriendDmLabel =>
      'Wiadomości prywatne od znajomych';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Wiadomości prywatne od innych osób';

  @override
  String get sensitiveContentGuildLabel => 'Wiadomości w kanałach społeczności';

  @override
  String get sensitiveContentFilterShow => 'Pokaż';

  @override
  String get sensitiveContentFilterBlur => 'Rozmyj';

  @override
  String get sensitiveContentFilterBlock => 'Zablokuj';

  @override
  String get sensitiveContentResetButton => 'Resetuj';

  @override
  String get sensitiveContentSaveButton => 'Zapisz';

  @override
  String get sensitiveContentAppLockedHint =>
      'Aby wybrać tutaj opcję „Pokaż”, otwórz Fluxer w przeglądarce lub na komputerze, przejdź do sekcji „Prywatność” w ustawieniach i włącz opcję „Zezwól na treści 18+ na iPhonie i iPadzie”.';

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
      other: '$count plików',
      one: '$count pliku',
    );
    return 'Przesyłanie $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Wygasa $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Wygasa między $start a $end';
  }

  @override
  String get connectionsTitle => 'Połączenia';

  @override
  String connectionsDescription(String productName) {
    return 'Połącz zewnętrzne konta i domeny z profilem $productName. Zweryfikowane połączenia będą widoczne w Twoim profilu dla innych.';
  }

  @override
  String get connectionsEmptyTitle => 'Brak połączeń';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Połącz swoje konto Bluesky lub zweryfikuj własność domeny, aby wyświetlić je w profilu.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Zweryfikuj własność domeny, aby wyświetlić ją w profilu.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domena';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Dodaj połączenie Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Dodaj połączenie z domeną';

  @override
  String get connectionEdit => 'Edytuj';

  @override
  String get connectionRemove => 'Usuń';

  @override
  String get connectionVerifiedLabel => 'To połączenie zostało zweryfikowane.';

  @override
  String get connectionUnverifiedLabel =>
      'To połączenie nie zostało zweryfikowane.';

  @override
  String get connectionAddTitle => 'Dodaj połączenie';

  @override
  String get connectionTypeLabel => 'Typ połączenia';

  @override
  String get connectionHandleLabel => 'Nazwa użytkownika';

  @override
  String get connectionDomainLabel => 'Domena';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'Masz już to połączenie.';

  @override
  String get connectionConnectBluesky => 'Połącz z Bluesky';

  @override
  String get connectionContinue => 'Dalej';

  @override
  String get connectionVerifyTitle => 'Zweryfikuj połączenie';

  @override
  String get connectionVerifyInstructions =>
      'Użyj poniższego rekordu, aby udowodnić własność domeny.';

  @override
  String get connectionDnsRecordTitle => 'Rekord DNS TXT';

  @override
  String get connectionDnsHostLabel => 'Host';

  @override
  String get connectionDnsValueLabel => 'Wartość';

  @override
  String get connectionCopyHost => 'Kopiuj hosta';

  @override
  String get connectionCopyValue => 'Kopiuj wartość';

  @override
  String get connectionCopied => 'Skopiowano!';

  @override
  String get connectionTokenFileTitle => 'Udostępnij plik tokenu';

  @override
  String get connectionTokenFileDescription =>
      'Pobierz **fluxer-verification** i umieść go w folderze **.well-known**, abyśmy mogli zweryfikować domenę.';

  @override
  String get connectionTokenFileDownload => 'Pobierz fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Plik zawiera token weryfikacyjny, który pobierzemy z **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Zapisz fluxer-verification';

  @override
  String get connectionVerifyButton => 'Zweryfikuj';

  @override
  String get connectionBack => 'Wstecz';

  @override
  String get connectionEditTitle => 'Edytuj połączenie';

  @override
  String get connectionEditDescription =>
      'Wybierz, kto może zobaczyć to połączenie w Twoim profilu.';

  @override
  String get connectionVisibilityEveryone => 'Wszyscy';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Zezwól każdemu na wyświetlanie tego połączenia w Twoim profilu';

  @override
  String get connectionVisibilityFriends => 'Znajomi';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Zezwól znajomym na wyświetlanie tego połączenia';

  @override
  String get connectionVisibilityCommunityMembers => 'Członkowie społeczności';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Zezwól członkom społeczności, do których należysz, na wyświetlanie tego połączenia';

  @override
  String get connectionRemoveTitle => 'Usuń połączenie';

  @override
  String get connectionRemoveDescription =>
      'Czy na pewno chcesz usunąć to połączenie? Tej akcji nie można cofnąć.';

  @override
  String get connectionRemoveConfirm => 'Usuń';

  @override
  String get connectionsLoadError => 'Nie udało się załadować połączeń';

  @override
  String get connectionsReorderError =>
      'Nie udało się zaktualizować kolejności';

  @override
  String get connectionInitiateFailed =>
      'Nie udało się rozpocząć weryfikacji. Spróbuj ponownie.';

  @override
  String get connectionVerifyFailed =>
      'Nie udało się zweryfikować. Sprawdź swój rekord DNS i spróbuj ponownie.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Nie udało się rozpocząć autoryzacji Bluesky.';

  @override
  String get connectionUpdateFailed => 'Nie udało się zaktualizować połączenia';

  @override
  String get connectionRemoveFailed => 'Nie udało się usunąć połączenia';

  @override
  String get connectionTokenSavedToast => 'Zapisano fluxer-verification';

  @override
  String get connectionTokenSaveFailedToast => 'Nie udało się zapisać pliku';

  @override
  String get connectionEnterHandle => 'Wpisz nazwę użytkownika Bluesky.';

  @override
  String get connectionEnterDomain => 'Wpisz domenę.';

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
  String get lookAndFeelThemeSectionTitle => 'Motyw';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Wybierz między systemowym, ciemnym, węglowym lub jasnym wyglądem.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Szeroki zakres dynamiki';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Kontroluj sposób wyświetlania obrazów HDR na monitorach obsługujących HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Pełny zakres dynamiki';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Wyświetlaj obrazy HDR z pełną jasnością i zakresem kolorów.';

  @override
  String get lookAndFeelHdrStandardName => 'Standardowy zakres';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Mapuj obrazy HDR do standardowego zakresu, zmniejszając szczytową jasność.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Tryb wyświetlania z szerokim zakresem dynamiki';

  @override
  String get lookAndFeelThemeDark => 'Ciemny motyw';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Ciemny (starszy) motyw';

  @override
  String get lookAndFeelThemeCoal => 'Węglowy motyw';

  @override
  String get lookAndFeelThemeLight => 'Jasny motyw';

  @override
  String get lookAndFeelThemeSystem => 'Motyw systemowy';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Synchronizuj motyw na wszystkich urządzeniach';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Gdy włączone, zmiany motywu zostaną zsynchronizowane ze wszystkimi Twoimi urządzeniami. Gdy wyłączone, to urządzenie będzie używać własnego ustawienia motywu.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Motyw systemowy automatycznie wyłącza synchronizację, aby śledzić preferencje Twojego systemu na tym urządzeniu.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Nie udało się zsynchronizować motywu z Twoim kontem. Spróbuj ponownie.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Kolory motywu';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Dostosuj poszczególne kolory motywu na tym urządzeniu.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Edytujesz: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Synchronizacja z Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Używaj kolorów z Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Gdy ta opcja jest włączona, zmiany kolorów wprowadzone w Theme Studio na komputerze są stosowane na tym urządzeniu. Gdy jest wyłączona, to urządzenie zachowuje własne kolory.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Wysyłaj zmiany kolorów do Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Gdy ta opcja jest włączona, kolory zmienione tutaj są synchronizowane z Theme Studio na Twoich pozostałych urządzeniach. Gdy jest wyłączona, Theme Studio na komputerze zachowuje własne kolory.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Zmiany kolorów z Theme Studio na komputerze nie będą stosowane na tym urządzeniu.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle =>
      'Najważniejsze kolory';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Jeśli masz ustawioną tapetę czatu, ten kolor nie będzie widoczny.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Zresetuj wszystkie kolory dla: $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Zresetować kolory motywu?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Spowoduje to usunięcie Twoich własnych kolorów dla: $mode na tym urządzeniu.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Marka i przyciski';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Czat i wiadomości';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Paski boczne i nawigacja';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Tekst';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Nagłówki';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Status';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup => 'Osadzenia i wzmianki';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Akcenty i alerty';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Powierzchnie i kontrolki';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Skalowanie czcionki czatu';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Dostosuj rozmiar czcionki w obszarze czatu.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Rozmiar czcionki czatu';

  @override
  String get lookAndFeelAppZoomTitle => 'Poziom powiększenia aplikacji';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Dostosuj poziom powiększenia aplikacji.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Tapeta czatu';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Wybierz tło dla czatu. Pozostanie na tym urządzeniu.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'To ustawienie pozostaje na tym urządzeniu';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Tapeta czatu jest zapisana tylko na tym urządzeniu i nie jest synchronizowana z innymi.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Domyślne';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Niestandardowy obraz';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Pole gwiazd';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Kolor $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Gradient $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Przyciemnij tapetę';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Nie udało się ustawić tego obrazu jako tapety.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Wiadomości';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Wybierz sposób wyświetlania wiadomości na czatach.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Odstępy między grupami wiadomości';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel =>
      'Tryb wyświetlania wiadomości';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Wygodny';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Przestronny układ z wyraźnym wizualnym rozdzieleniem wiadomości.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Zwarty';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Pozwala wyświetlić jak najwięcej wiadomości dzięki minimalnym odstępom.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Ukryj awatary użytkowników';

  @override
  String get lookAndFeelInterfaceTitle => 'Interfejs';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Dostosuj wygląd i zachowanie interfejsu.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Wskaźniki pisania na liście kanałów';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Wybierz, jak wskaźniki pisania pojawiają się na liście kanałów, gdy ktoś pisze na kanale.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Wskaźnik pisania + awatary';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Pokaż wskaźnik pisania z awatarami użytkowników na liście kanałów';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Tylko wskaźnik pisania';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Pokaż tylko wskaźnik pisania bez awatarów';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Ukryte';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Nie pokazuj wskaźników pisania na liście kanałów';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Pokaż pisanie na wybranym kanale';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Gdy wyłączone (domyślnie), wskaźniki pisania nie będą pojawiać się na kanale, który aktualnie przeglądasz.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'ogólny';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Podpowiedzi klawiaturowe';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Kontroluj, czy podpowiedzi skrótów klawiaturowych pojawiają się w etykietkach.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Ukryj podpowiedzi klawiatury w etykietkach';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Gdy włączone, etykietki ze skrótami są ukryte w wyskakujących okienkach podpowiedzi.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Pasek boczny społeczności';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Konfiguruj sposób wyświetlania wiadomości bezpośrednich na pasku bocznym społeczności.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count społeczności są tymczasowo niedostępne z powodu awarii stabilizatora strumienia.',
      one:
          '$count społeczność jest tymczasowo niedostępna z powodu awarii stabilizatora strumienia.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Społeczność tymczasowo niedostępna';

  @override
  String get guildUnavailableDescription =>
      'Coś poszło nie tak. Pracujemy nad tym.';

  @override
  String get guildNotFoundTitle => 'To nie jest społeczność, której szukasz.';

  @override
  String get guildNotFoundDescription =>
      'Społeczność, której szukasz, mogła zostać usunięta lub możesz nie mieć do niej dostępu.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'Społeczność $communityName jest obecnie dostępna tylko dla członków zespołu $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'tymczasowo niedostępne';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Zwiń DM do folderu';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Gdy włączone, nieprzeczytane wiadomości DM na pasku bocznym społeczności są zwijane do folderu na przycisku $productName. Kliknij przycisk $productName, będąc na stronie DM, aby rozwinąć lub zwinąć folder.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Otwieraj społeczności na ostatnim kanale';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Stuknięcie społeczności przenosi Cię bezpośrednio do ostatnio oglądanego w niej kanału. Przesuń w prawo, aby zobaczyć listę jej kanałów.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Lista kanałów';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Kontroluj zachowanie wskaźnika nieprzeczytanych wiadomości dla wyciszonych kanałów na listach kanałów.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Pokaż wskaźnik nieprzeczytanych wiadomości na wyciszonych kanałach';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Gdy włączone, wyciszone kanały pokazują wyblakły wskaźnik nieprzeczytanych po lewej stronie. Wzmianki nadal pojawiają się niezależnie od tego ustawienia.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Aktywni teraz';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Kontroluj, jak funkcja Aktywni teraz pojawia się w całej aplikacji.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Pokaż sekcję „Aktywni teraz” na ekranie głównym';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Pokaż sekcję „Aktywni teraz” na ekranie głównym, aby łatwiej znaleźć znajomych uczestniczących w rozmowach głosowych. Zobaczysz podgląd, informacje o kanale i jego uczestnikach oraz możliwość szybkiego dołączenia.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Ulubione';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Kontroluj widoczność ulubionych w całej aplikacji.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Włącz ulubione';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Gdy włączone, możesz oznaczać kanały jako ulubione, a pojawią się one w sekcji Ulubione. Gdy wyłączone, wszystkie elementy interfejsu związane z ulubionymi (przyciski, pozycje menu) zostaną ukryte. Twoje istniejące ulubione zostaną zachowane.';

  @override
  String get favoritesTitle => 'Ulubione';

  @override
  String get favoritesEmptyTitle => 'Brak ulubionych';

  @override
  String get favoritesEmptyDescription =>
      'Gwiazdkuj kanały z nagłówka czatu, aby zachować je tutaj.';

  @override
  String get favoritesWelcomeTitle => 'Witaj w ulubionych';

  @override
  String get favoritesWelcomeDescription =>
      'Twoja osobista przestrzeń do szybkiego dostępu do ulubionych kanałów, czatów i grup. Naciśnij gwiazdkę na dowolnym kanale, aby dodać go tutaj.';

  @override
  String get favoritesWelcomeTip =>
      'Nie dla Ciebie? Wyłącz to w dowolnym momencie.';

  @override
  String get favoritesDisableButton => 'Wyłącz ulubione';

  @override
  String get favoritesAddedToast => 'Dodano do ulubionych';

  @override
  String get favoritesRemovedToast => 'Usunięto z ulubionych';

  @override
  String get favoritesHiddenToast => 'Ulubione ukryte';

  @override
  String get favoritesMute => 'Wycisz ulubione';

  @override
  String get favoritesUnmute => 'Cofnij wyciszenie ulubionych';

  @override
  String get favoritesHeaderMenu => 'Menu Ulubionych';

  @override
  String get favoritesCreateCategory => 'Utwórz kategorię';

  @override
  String get favoritesCategoryNameLabel => 'Nazwa kategorii';

  @override
  String get favoritesHideMutedChannels => 'Ukryj wyciszone kanały';

  @override
  String get favoritesShowMutedChannels => 'Pokaż wyciszone kanały';

  @override
  String get favoritesSetNickname => 'Ustaw pseudonim';

  @override
  String get favoritesNicknameLabel => 'Pseudonim';

  @override
  String get favoritesSaveNickname => 'Zapisz pseudonim';

  @override
  String get favoritesMoveToCategory => 'Przenieś do kategorii';

  @override
  String get favoritesUncategorized => 'Bez kategorii';

  @override
  String get favoritesOtherCategory => 'Inne';

  @override
  String get favoritesRemoveFromFavorites => 'Usuń z ulubionych';

  @override
  String get favoritesAddToFavorites => 'Dodaj do ulubionych';

  @override
  String get favoritesAddToSavedMedia => 'Dodaj do zapisanych multimediów';

  @override
  String get favoritesRemoveFromSavedMedia => 'Usuń z zapisanych multimediów';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'Dodaj do ulubionych GIF-ów (tylko URL)';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'Usuń z ulubionych GIF-ów zapisanych na podstawie adresu URL';

  @override
  String get savedMediaAddTitle => 'Dodaj do zapisanych multimediów';

  @override
  String get savedMediaFormNameLabel => 'Nazwa';

  @override
  String get savedMediaFormNameHint => 'Moje wspaniałe multimedia';

  @override
  String get savedMediaFormAltTextLabel => 'Tekst alternatywny';

  @override
  String get savedMediaFormAltTextHint => 'Opisz multimedia';

  @override
  String get savedMediaFormTagsLabel => 'Tagi';

  @override
  String get savedMediaFormTagsHint => 'zabawne, reakcja, praca';

  @override
  String get savedMediaSaveError =>
      'Nie udało się zaktualizować zapisanych multimediów.';

  @override
  String get savedMediaNameRequired => 'Nazwa jest wymagana.';

  @override
  String get savedMediaEdit => 'Edytuj';

  @override
  String get savedMediaEditTitle => 'Edytuj zapisane multimedia';

  @override
  String get savedMediaDeleteTitle => 'Usuń zapisane multimedia';

  @override
  String savedMediaDeleteConfirm(String name) {
    return 'Usunąć „$name” z zapisanych multimediów?';
  }

  @override
  String get savedMediaDeleteFailed =>
      'Nie udało się usunąć zapisanych multimediów.';

  @override
  String get savedMediaSearchHint => 'Szukaj zapisanych multimediów';

  @override
  String get savedMediaUnavailableTitle => 'Zapisane multimedia są niedostępne';

  @override
  String get savedMediaUnavailableBody => 'Spróbuj ponownie za chwilę.';

  @override
  String get savedMediaEmptyTitle => 'Brak zapisanych multimediów';

  @override
  String get savedMediaEmptyBody =>
      'Zapisuj multimedia z wiadomości, aby zobaczyć je tutaj.';

  @override
  String get savedMediaNoResultsTitle => 'Brak wyników';

  @override
  String get savedMediaNoResultsBody =>
      'Spróbuj innego wyszukiwanego hasła lub filtra.';

  @override
  String get savedMediaFilterAll => 'Wszystkie';

  @override
  String get savedMediaFilterImages => 'Obrazy';

  @override
  String get savedMediaFilterVideos => 'Filmy';

  @override
  String get savedMediaFilterAudio => 'Dźwięk';

  @override
  String get savedMediaFilterGifs => 'GIF-y';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'Jak mamy zapisywać Twoje ulubione GIF-y?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'Możesz zapisywać ulubione GIF-y jako ulubione tylko z linkiem lub przesłać je do zapisanych multimediów. Wybierz opcję, która najlepiej pasuje do Twojego sposobu korzystania z nich. Możesz ją zmienić w dowolnym momencie w Ustawienia > Zaawansowane > Multimedia.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'Ulubione tylko z adresu URL (domyślnie): synchronizowane między urządzeniami, bez przesyłania, nie liczone do zapisanych multimediów. Oryginalne multimedia mogą zniknąć, jeśli ich host je usunie.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'Zapisane multimedia: przesłane, z możliwością dodawania tagów, wyszukiwania i przechowywania, ale wliczane do limitu zapisanych multimediów.';

  @override
  String get gifFavoriteFirstTimeHint => 'Zapytamy tylko raz.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly =>
      'Użyj tylko adresu URL (zalecane)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia => 'Użyj zapisanych multimediów';

  @override
  String get favoritesHideConfirmTitle => 'Ukryj ulubione';

  @override
  String get favoritesHideConfirmDescription =>
      'Spowoduje to ukrycie wszystkich elementów interfejsu związanych z Ulubionymi, w tym przycisków i pozycji menu. Twoje istniejące Ulubione zostaną zachowane i można je ponownie włączyć w dowolnym momencie w Ustawienia > Zaawansowane > Wygląd.';

  @override
  String get favoritesDirectMessageSubtitle => 'Wiadomość prywatna';

  @override
  String get messagesMediaDisplayGroupTitle => 'Wyświetlanie';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Kontroluj sposób wyświetlania wiadomości, multimediów i innych treści.';

  @override
  String get messagesMediaMediaGroupTitle => 'Multimedia';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Dostosuj preferencje dotyczące rozmiaru multimediów i przycisków.';

  @override
  String get messagesMediaInputGroupTitle => 'Wprowadzanie';

  @override
  String get messagesMediaInputGroupDescription =>
      'Dostosuj ustawienia wprowadzania wiadomości.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Pasek boczny';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Skonfiguruj sposób wyświetlania paska bocznego społeczności.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Domyślnie ukrywaj wyciszone kanały';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Automatycznie ukrywaj wyciszone kanały na pasku bocznym po dołączeniu do nowych społeczności';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Ukrywać wyciszone kanały domyślnie?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Kanały wyciszone w nowych społecznościach będą automatycznie ukrywane. Czy chcesz zastosować to ustawienie również do wszystkich istniejących społeczności?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Przestać domyślnie ukrywać wyciszone kanały?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Nowe społeczności, do których dołączysz, nie będą już automatycznie ukrywać wyciszonych kanałów. Czy chcesz również wyświetlać wyciszone kanały we wszystkich swoich istniejących społecznościach?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Zastosuj do wszystkich społeczności';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Pokaż we wszystkich społecznościach';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Tylko nowe społeczności';

  @override
  String get messagesMediaDisplaySectionTitle => 'Wyświetlanie multimediów';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Kontroluj sposób wyświetlania obrazów, filmów i innych multimediów. Wszystkie multimedia są przeskalowywane i konwertowane. Bardzo duże pliki, których nie można skompresować do podglądu, nie będą osadzane niezależnie od tych ustawień.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Po opublikowaniu jako linki do czatu';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Po przesłaniu bezpośrednio do $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Podglądy linków';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Kontroluj sposób podglądu linków do stron internetowych na czacie';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Pokaż osadzone treści i podglądy linków do stron';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reakcje';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Konfiguruj reakcje emoji na wiadomości';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Pokazuj reakcje emoji na wiadomościach';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Treść spoilera';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Kontroluj sposób wyświetlania treści ze spoilerem';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Pokaż treść ze spoilerem';

  @override
  String get messagesMediaSpoilersOnClickName => 'Po kliknięciu';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Pokaż ukrytą treść po kliknięciu';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'Na kanałach, które moderuję';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Zawsze pokazuj treść ze spoilerem na kanałach, na których masz uprawnienie „Zarządzaj wiadomościami”.';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Zawsze';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Zawsze pokazuj treści objęte spoilerem';

  @override
  String get messagesMediaSizeSectionTitle =>
      'Preferencje rozmiaru multimediów';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Dostosuj maksymalny rozmiar wyświetlania multimediów osadzonych i załączonych. Mniejsze rozmiary zajmują mniej miejsca na ekranie, a większe pokazują więcej szczegółów.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Multimedia z linków (osadzone)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Przesłane załączniki';

  @override
  String get messagesMediaSizeCompactName => 'Kompaktowy (400x300)';

  @override
  String get messagesMediaSizeCompactDescription =>
      'Mniejszy rozmiar multimediów';

  @override
  String get messagesMediaSizeComfortableName => 'Wygodny (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Większy rozmiar multimediów z większą ilością szczegółów';

  @override
  String get messagesMediaGifsSectionTitle => 'Zachowanie GIF-ów';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Kontroluj sposób wstawiania GIF-ów do czatu';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Automatycznie wysyłaj GIF-y po wybraniu';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Przesyłanie z aparatu';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Wybierz, czy zdjęcia i filmy wykonane aparatem w aplikacji mają być przechowywane na Twoim urządzeniu';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Zapisz na urządzeniu';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Autouzupełnianie wyrażeń (autouzupełnianie dwukropkiem)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Kontroluj, co pojawia się w autouzupełnianiu wyrażeń po wpisaniu dwukropka. Dostosuj sugerowane podpowiedzi do swoich preferencji.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Pokaż domyślne emoji w autouzupełnianiu wyrażeń';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Pokaż niestandardowe emoji w autouzupełnianiu wyrażeń';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Pokaż naklejki w autouzupełnianiu wyrażeń';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'Pokaż zapisane multimedia w autouzupełnianiu wyrażeń';

  @override
  String get accessibilitySaturationTitle => 'Nasycenie';

  @override
  String get accessibilityVisualGroupTitle => 'Wygląd';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Zawsze podkreślaj linki';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Pokaż tekst alternatywny na obrazach';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Wyświetlaj tekst alternatywny pod obrazami, jeśli jest dostępny.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Przyciemnij przekreślony tekst';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'Podgląd wiadomości DM';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Tryb podglądu wiadomości DM';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Wszystkie wiadomości';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Pokazuj podglądy wiadomości we wszystkich rozmowach prywatnych';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Tylko nieprzeczytane rozmowy prywatne';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Pokazuj podglądy wiadomości tylko dla rozmów prywatnych z nieprzeczytanymi wiadomościami';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Brak';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Nie pokazuj podglądów wiadomości na liście rozmów prywatnych';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Czytnik ekranu';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Kontroluj działanie $productName z czytnikami ekranu.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Ogłaszaj nowe wiadomości';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Czytniki ekranu będą ogłaszać nowe wiadomości, gdy tylko pojawią się w otwartym kanale. Dźwięki powiadomień pozostaną bez zmian.';

  @override
  String get accessibilityTtsGroupTitle => 'Synteza mowy';

  @override
  String get accessibilityTtsGroupDescription =>
      'Wybierz szybkość czytania tekstu.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Szybkość odtwarzania mowy';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Odtwórz próbkę';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Wycisz próbkę';

  @override
  String get accessibilityPreviewButtonLabel => 'Przycisk podglądu';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Tak wyglądają linki: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Podgląd użytkownika';

  @override
  String get accessibilityKeyboardGroupTitle => 'Klawiatura';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Pokaż ramkę fokusu w polu tekstowym czatu';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Naciśnięcie klawisza Esc wyłącza tryb klawiatury';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Pokaż skróty menu kontekstowego';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Pytaj przed rozpoczęciem połączeń';

  @override
  String get accessibilityAnimationGroupTitle => 'Animacja';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Ograniczone animacje są włączone, więc animacje treści są domyślnie wstrzymane. Nadal możesz je włączyć, aby były odtwarzane.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Odtwarzaj animowane emoji';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Automatycznie odtwarzaj GIF-y';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Automatycznie odtwarzaj GIF-y, gdy aplikacja $productName jest aktywna';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Odtwarzanie mimo włączonego ograniczenia animacji.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Wstrzymano przez ustawienie ograniczenia animacji. Włącz, aby nadal odtwarzać animowane emoji.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Wstrzymano przez ustawienie ograniczenia animacji. Włącz, aby nadal odtwarzać GIF-y.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Animacje naklejek';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Preferencje animacji naklejek';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Zawsze animuj';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Naklejki zawsze będą animowane';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animuj przy interakcji';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Naklejki będą się animować po naciśnięciu';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Naklejki będą się animować po najechaniu na nie lub interakcji z nimi';

  @override
  String get accessibilityStickerNeverAnimateName => 'Nigdy nie animuj';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Naklejki nigdy się nie animują';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Animacja działa zawsze, mimo włączonego ograniczenia animacji.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Ograniczone animacje sprawiają, że naklejki animują się tylko po interakcji. Wybierz „zawsze animuj”, aby to zmienić.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'Domyślnie animacje są włączone przy interakcji na urządzeniach mobilnych, aby oszczędzać baterię.';

  @override
  String get accessibilityMotionGroupTitle => 'Ruch';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Synchronizuj ustawienie ograniczenia animacji z systemem';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Użyj systemowego ustawienia ograniczenia animacji na tym urządzeniu lub dostosuj je poniżej.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Ogranicz animacje';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Wyłącz animacje i przejścia. Obecnie sterowane ustawieniami systemowymi.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Wyłącz animacje i przejścia w całej aplikacji.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Animowane emoji, GIF-y i naklejki pozostają pod Twoją kontrolą w karcie Animacja.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Rozpocząć rozmowę?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Czy na pewno chcesz rozpocząć to połączenie?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel =>
      'Rozpocznij połączenie';

  @override
  String get accessibilityTtsSampleDescription =>
      'Posłuchaj przykładowego zdania wypowiedzianego z wybraną prędkością.';

  @override
  String get accessibilityTtsSampleText =>
      'Doktorze, jestem z przyszłości. Przybyłem tu wehikułem czasu, który pan wynalazł. Teraz potrzebuję pańskiej pomocy, żeby wrócić do roku 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Synteza mowy jest niedostępna na tym urządzeniu.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Odtwarzanie mowy nie powiodło się. Spróbuj ponownie lub sprawdź, czy wyjście audio działa.';

  @override
  String get ttsSubstitutionUnknownUser => 'nieznany użytkownik';

  @override
  String get ttsSubstitutionUnknownRole => 'nieznana rola';

  @override
  String get ttsSubstitutionUnknownChannel => 'nieznany kanał';

  @override
  String get ttsSubstitutionCodeBlock => 'blok kodu';

  @override
  String get ttsSubstitutionSpoiler => 'spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji „$emojiName”';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'ukośnik $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName mówi: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'W odpowiedzi użytkownikowi $replyAuthorName, $authorName mówi: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'wysłał(a) naklejkę';

  @override
  String get ttsSentAttachment => 'wysłał(a) załącznik';

  @override
  String ttsSentAttachments(int count) {
    return 'wysłano $count załączniki';
  }

  @override
  String get ttsSentEmbed => 'wysłał(a) załącznik';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author wysłał(a) $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Wysłano załącznik';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username: przypięto wiadomość w tym kanale.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username: dodano $userName do grupy.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username: dodano kogoś do grupy.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username: opuszczono grupę.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username: usunięto $userName z grupy.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username: usunięto kogoś z grupy.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username: zmieniono nazwę kanału na $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username: zmieniono nazwę kanału.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username: zmieniono ikonę kanału.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username: rozpoczęto połączenie.';
  }

  @override
  String get systemCallJoinTheCall => 'Dołącz do rozmowy';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username rozpoczął rozmowę, która trwała $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Pominięto połączenie od $username, które trwało $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Nie odebrałeś połączenia od $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'kilka sekund';

  @override
  String get systemCallDurationMinute => 'minutę';

  @override
  String get systemCallDurationOneYear => '1 rok';

  @override
  String get systemCallDurationOneMonth => '1 miesiąc';

  @override
  String get systemCallDurationOneWeek => '1 tydzień';

  @override
  String get systemCallDurationOneDay => '1 dzień';

  @override
  String get systemCallDurationOneHour => '1 godzina';

  @override
  String systemCallDurationYears(int count) {
    return '$count lat';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count miesięcy';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count tygodnie';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count dni';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count godzin';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count minut';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Zaktualizuj $productName, aby wyświetlić tę wiadomość.';
  }

  @override
  String get voiceConnectionConfirmTitle =>
      'Potwierdzenie połączenia głosowego';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Już jesteś połączony(a) z tym kanałem głosowym z $count innych urządzeń. Co chcesz zrobić?',
      one:
          'Już jesteś połączony(a) z tym kanałem głosowym z $count innego urządzenia. Co chcesz zrobić?',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Przełącz na to urządzenie';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Po prostu dołącz (zachowaj inne połączenia)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Nic nie rób, nie chcę dołączyć';

  @override
  String get voiceJoinFailedTitle =>
      'Nie udało się dołączyć do rozmowy głosowej';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Nie udało się rozłączyć Twoich innych urządzeń. Spróbuj ponownie za chwilę.';

  @override
  String get voiceChannelJoin => 'Dołącz do kanału głosowego';

  @override
  String get voiceCallJoin => 'Dołącz do rozmowy';

  @override
  String get voiceChannelJoinConnect => 'Dołącz do rozmowy głosowej';

  @override
  String get voiceChannelNoConnectPermission =>
      'Nie masz uprawnień, aby dołączyć do tego kanału głosowego';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Dźwięk z mikrofonu, obraz z kamery i udostępniany ekran są szyfrowane end-to-end.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Dźwięk z mikrofonu, obraz z kamery i udostępniany ekran są szyfrowane end-to-end.';

  @override
  String get voiceChannelE2eeBroken =>
      'Szyfrowanie end-to-end jest niedostępne, ponieważ uczestnik tego kanału głosowego korzysta z nieobsługiwanego klienta.';

  @override
  String get voiceCallE2eeBroken =>
      'Szyfrowanie end-to-end jest niedostępne, ponieważ uczestnik tej rozmowy korzysta z nieobsługiwanego klienta.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Ten klient musi zostać zaktualizowany przed dołączeniem do tej zaszyfrowanej rozmowy.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Nie udało się uruchomić mikrofonu. Nadal jesteś w rozmowie.';

  @override
  String get voiceChannelStatusConnecting => 'Łączenie…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Urządzenie mobilne';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Komputer';

  @override
  String get voiceParticipantTooltipCommunityMuted =>
      'Wyciszony przez społeczność';

  @override
  String get voiceParticipantTooltipMuted => 'Wyciszony';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Uciszony przez społeczność';

  @override
  String get voiceParticipantTooltipDeafened => 'Dźwięk wyłączony';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Połączenie: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uczestników',
      one: '$count uczestnik',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Opuść';

  @override
  String get voiceControlMute => 'Wycisz';

  @override
  String get voiceControlUnmute => 'Cofnij wyciszenie';

  @override
  String get voiceControlDeafen => 'Wyłącz dźwięk';

  @override
  String get voiceControlUndeafen => 'Włącz dźwięk';

  @override
  String get voiceControlVideo => 'Wideo';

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
  String get voiceControlFlipCamera => 'Obróć kamerę';

  @override
  String get voiceControlScreenShare => 'Udostępnianie ekranu';

  @override
  String get voiceScreenShareNotificationText => 'Udostępniasz swój ekran.';

  @override
  String get voiceControlDisconnect => 'Rozłącz';

  @override
  String get voiceInChat => 'W czacie głosowym';

  @override
  String get voiceConnectionFailed => 'Nie udało się połączyć';

  @override
  String get voiceConnectionRetry => 'Spróbuj ponownie';

  @override
  String get voiceConnectionDismiss => 'Zamknij';

  @override
  String get voiceCallControlsSheetLabel => 'Sterowanie połączeniem głosowym';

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
  String get voiceConnectionDisconnected => 'Rozłączono';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Mierzenie opóźnienia...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Przejdź do $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Zmień rozmiar paska bocznego';

  @override
  String get voiceConnectionTitle => 'Połączenie głosowe';

  @override
  String get voiceConnectionAdvancedStats => 'Zaawansowane';

  @override
  String get voiceShowCallAvatars => 'Pokaż awatary uczestników rozmowy';

  @override
  String get voiceShowConnectionId => 'Pokaż identyfikator połączenia';

  @override
  String get voiceAudioProcessing => 'Przetwarzanie dźwięku';

  @override
  String get voiceConnectionSessionSection => 'Sesja';

  @override
  String get voiceConnectionDurationLabel => 'Czas trwania';

  @override
  String get voiceConnectionParticipantsLabel => 'Uczestnicy';

  @override
  String get voiceConnectionNetworkSection => 'Sieć';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Jitter';

  @override
  String get voiceConnectionSendLabel => 'Wyślij';

  @override
  String get voiceConnectionReceiveLabel => 'Odbieranie';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes min $seconds s';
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
    return '$bandwidth kb/s';
  }

  @override
  String get userAreaMuteMicrophone => 'Wycisz mikrofon';

  @override
  String get userAreaUnmuteMicrophone => 'Włącz mikrofon';

  @override
  String get userAreaUserSettings => 'Ustawienia użytkownika';

  @override
  String get voiceParticipantMenuViewProfile => 'Wyświetl profil';

  @override
  String get voiceParticipantMenuReport => 'Zgłoś';

  @override
  String get voiceParticipantMenuFocus => 'Wyróżnij tę osobę';

  @override
  String get voiceParticipantMenuUnfocus => 'Wyłącz wyróżnienie';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Wycisz mikrofon w społeczności';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Wyłącz dźwięk w społeczności';

  @override
  String get voiceParticipantMenuUserVolume => 'Głośność użytkownika';

  @override
  String get voiceParticipantMenuStreamVolume => 'Głośność transmisji';

  @override
  String get voiceParticipantMenuStopStreaming => 'Zakończ transmisję';

  @override
  String get voiceControlChat => 'Czat';

  @override
  String get voiceCallViewModeLabel => 'Wyświetl';

  @override
  String get voiceCallViewModeGrid => 'Siatka';

  @override
  String get voiceCallViewModeFocus => 'Fokus';

  @override
  String get voicePanelSettingsSectionTitle => 'Ustawienia głosu';

  @override
  String get voicePanelUseEarpieceLabel => 'Użyj słuchawki';

  @override
  String get voiceOutputRouteSpeaker => 'Głośnik';

  @override
  String get voiceOutputRouteEarpiece => 'Słuchawka';

  @override
  String get voiceOutputRouteHeadset => 'Słuchawki';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Zmień wyjście audio';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Pokaż tylko wideo';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Pokaż tylko uczestników z włączoną kamerą.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Pokaż moją kamerę';

  @override
  String get voicePrioritizeSpeakersLabel =>
      'Dawaj pierwszeństwo osobom mówiącym';

  @override
  String get voiceTextChatShow => 'Pokaż czat';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieprzeczytanymi wiadomościami',
      one: '$count nieprzeczytaną wiadomością',
    );
    return 'Pokaż czat z $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Uprawnienia do kamery są wymagane do przesyłania wideo.';

  @override
  String get voiceMicPermissionRequired =>
      'Zezwól na dostęp do mikrofonu, aby wyłączyć wyciszenie w tej rozmowie.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Nie udało się rozpocząć udostępniania ekranu. Spróbuj ponownie.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Odmówiono uprawnień do udostępniania ekranu.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Udostępnianie ekranu nie jest dostępne na tym urządzeniu.';

  @override
  String get voiceWatchStream => 'Oglądaj transmisję';

  @override
  String get voiceStopWatching => 'Zatrzymaj oglądanie';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Przestań obserwować bieżący strumień';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Pełny ekran';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Wyjdź z pełnego ekranu';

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
    return 'Powiększenie $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Nadajesz';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Twój strumień jest na żywo dla uczestników.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Wideo od zablokowanej osoby';

  @override
  String get voiceLiveBadge => 'Na żywo';

  @override
  String get dmVoiceViewCall => 'Wyświetl połączenie';

  @override
  String get dmVoiceCallFullScreen => 'Pełny ekran';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Otwórz rozmowę na pełnym ekranie';

  @override
  String get dmVoiceStripStatusConnecting => 'Łączenie…';

  @override
  String get dmVoiceStripStatusInCall => 'W trakcie rozmowy';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Połączenie głosowe';

  @override
  String get dmVoiceCallBarConnecting => 'Łączenie…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Połączenie bezpośrednie';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Rozmowa grupowa';

  @override
  String get dmVoiceCallBarIssueFallback => 'Problem z głosem';

  @override
  String get dmVoiceFullscreenTitle => 'Głos';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Połączono głosowo';

  @override
  String get notificationsPageTitle => 'Powiadomienia';

  @override
  String get notificationsFilterUnreads => 'Nieprzeczytane';

  @override
  String get notificationsFilterMentions => 'Wzmianki';

  @override
  String get notificationsBookmarksTooltip => 'Zakładki';

  @override
  String get notificationsMentionFilterTooltip => 'Filtruj wzmianki';

  @override
  String get notificationsMentionFiltersTitle => 'Filtry wzmianek';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Uwzględnij wzmianki @everyone i @here';

  @override
  String get notificationsMentionIncludeRoles => 'Uwzględnij wzmianki ról';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Uwzględnij wszystkie wzmianki w społecznościach';

  @override
  String get notificationsNoUnreadTitle => 'Brak nieprzeczytanych wiadomości';

  @override
  String get notificationsNoUnreadBody => 'Wszystko nadrobione.';

  @override
  String get notificationsNoMentionsTitle => 'Brak ostatnich wzmianek';

  @override
  String get notificationsNoMentionsBody =>
      'Wszystkie wzmianki o Tobie pojawią się tutaj przez 7 dni.';

  @override
  String get notificationsMentionsEndTitle => 'To już wszystko';

  @override
  String get notificationsMentionsEndBody =>
      'Widziałeś wszystkie swoje ostatnie wzmianki. Nie martw się, wkrótce pojawią się kolejne.';

  @override
  String get notificationsJump => 'Przejdź';

  @override
  String get notificationsRemoveMentionTooltip => 'Usuń wzmiankę';

  @override
  String get notificationsViewAllUnread => 'Wyświetl wszystkie nieprzeczytane';

  @override
  String get notificationsMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get notificationsExpand => 'Rozwiń';

  @override
  String get notificationsCollapse => 'Zwiń';

  @override
  String get notificationsMessageUnavailable =>
      'Nie można załadować tej wiadomości.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author wspomniał(a) o Tobie w $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author odpowiedział(a) Ci w $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author wspomniał(a) o Tobie:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author odpowiedział(a) Ci:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Odpowiedz';

  @override
  String get notificationsRecentActivity => 'Ostatnia aktywność';

  @override
  String get notificationsRemoveNotification => 'Usuń powiadomienie';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining znaków pozostało';
  }

  @override
  String get characterCounterTooLong => 'Wiadomość jest za długa';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Wiadomości mogą mieć maksymalnie $maxLengthString znaków. Skróć tę wiadomość, aby ją wysłać.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining znaków pozostało. Uzyskaj $productName, aby pisać do $premiumMaxLength znaków.';
  }

  @override
  String get chatMessageFailedToSend => 'Nie udało się wysłać wiadomości';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Nie udało się wysłać wiadomości. Stuknij, aby zobaczyć opcje.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Twoja wiadomość nie mogła zostać dostarczona. Zazwyczaj dzieje się tak, ponieważ nie dzielisz społeczności z odbiorcą lub odbiorca akceptuje wiadomości bezpośrednie tylko od znajomych. Może być również konieczne dostosowanie własnych ustawień prywatności wiadomości bezpośrednich w $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Nie udało się dostarczyć Twojej wiadomości. Aby wysyłać wiadomości prywatne, musisz dokończyć rejestrację konta.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Nie udało się dostarczyć Twojej wiadomości. Aby wysyłać wiadomości, musisz dokończyć rejestrację konta.';

  @override
  String get chatSendFailureContentBlocked =>
      'Nie udało się dostarczyć Twojej wiadomości, ponieważ nasze systemy bezpieczeństwa oznaczyły ją jako podejrzaną. Jeśli uważasz, że to pomyłka, skontaktuj się z pomocą techniczną.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Nie udało się dostarczyć Twojej wiadomości, ponieważ nasze systemy bezpieczeństwa oznaczyły ją jako podejrzaną. Jeśli uważasz, że to pomyłka, skontaktuj się z administratorami tej instancji.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Twoja wiadomość nie mogła zostać dostarczona, ponieważ zawiera dojrzałe emoji lub naklejki, które nie są dozwolone w tym kontekście.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Tylko Ty możesz zobaczyć tę wiadomość.';

  @override
  String get chatClientSystemDismiss => 'Zamknij';

  @override
  String get privacyDashboardCommunicationSection => 'Komunikacja';

  @override
  String get privacyDashboardProfilePrivacySection => 'Prywatność profilu';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Znajomi i wiadomości prywatne';

  @override
  String get privacyDashboardActivitySharingSection =>
      'Udostępnianie aktywności';

  @override
  String get privacyDashboardSensitiveContentSection => 'Treści wrażliwe';

  @override
  String get privacyDashboardDataExportSection => 'Eksport danych';

  @override
  String get privacyDashboardDataDeletionSection => 'Usuwanie danych';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Kto może zobaczyć Twój pełny profil';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Znajomi i wszystkie społeczności';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Twój pełny profil jest widoczny dla znajomych i wszystkich w Twoich społecznościach';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Tylko znajomi i małe społeczności';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Twój pełny profil jest widoczny dla znajomych i członków Twoich społeczności liczących do 200 osób';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Tylko znajomi';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Twój pełny profil jest widoczny tylko dla znajomych';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Zaproszenia do znajomych';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Wszyscy';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Znajomi znajomych';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Członkowie społeczności';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Wiadomości prywatne';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Zezwól na wiadomości prywatne od członków społeczności';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Zezwól na wiadomości prywatne od botów społeczności';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Połączenia przychodzące';

  @override
  String get privacyDashboardAllowedCallers => 'Dozwolone osoby dzwoniące';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Blokuj wszystkie przychodzące połączenia';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Zezwalaj na połączenia tylko od znajomych (zalecane)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Zezwól znajomym oraz dodatkowym grupom, które wybierzesz';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Zezwól każdemu na dzwonienie do Ciebie, nawet nieznajomym';

  @override
  String get privacyDashboardAdditionalGroups => 'Dodatkowe grupy';

  @override
  String get privacyDashboardRingBehavior => 'Zachowanie dzwonka';

  @override
  String get privacyDashboardSilentCalls => 'Ciche połączenia od wszystkich';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Kto może dodawać Cię do czatów grupowych';

  @override
  String get privacyDashboardAllowedInvites => 'Dozwolone zaproszenia';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Nikt nie może dodawać Cię do czatów grupowych bez Twojej zgody';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Zezwalaj znajomym na dodawanie Cię bez pytania (zalecane)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Zezwól znajomym i dodatkowym grupom na dodawanie Cię';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Zezwól każdemu na dodawanie Cię do czatów grupowych bez pytania';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Aktywność głosowa w sekcji „Aktywni teraz”';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Udostępniaj znajomym swoją aktywność głosową';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Udostępnić aktywność głosową wszystkim znajomym?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Zatrzymać udostępnianie aktywności głosowej wszystkim znajomym?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Za chwilę zaczniesz udostępniać swoją aktywność głosową wszystkim znajomym, także tym przyszłym. Spowoduje to wysłanie aktualizacji do wszystkich i będzie można to zmienić dopiero za 24 godziny.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Za chwilę przestaniesz udostępniać swoją aktywność głosową wszystkim znajomym, także tym przyszłym. Spowoduje to wysłanie aktualizacji do wszystkich i będzie można to zmienić ponownie dopiero za 24 godziny.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Tak, udostępnij wszystkim znajomym';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Tak, przestań udostępniać';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Dostępne ponownie za $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Udostępnianie aktywności głosowej zaktualizowane';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Nie udało się teraz zaktualizować udostępniania aktywności głosowej';

  @override
  String get privacyDashboardDataExportDesc =>
      'Utwórz archiwum danych swojego konta do pobrania, zawierające wiadomości i adresy URL załączników. Większość osób wybiera wszystkie dane, ale możesz zawęzić zakres poniżej.';

  @override
  String get privacyDashboardExportMyData => 'Eksportuj moje dane';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Trwale usuń swoje wiadomości z rozmów prywatnych, czatów grupowych i społeczności. Proces działa w tle, a po jego zakończeniu otrzymasz wiadomość prywatną.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Usuń moje wiadomości';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Zezwolić na wiadomości prywatne od członków społeczności?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Blokować wiadomości prywatne od członków społeczności?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Zezwolić botom na wysyłanie Ci wiadomości prywatnych?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Zablokować botom możliwość wysyłania Ci wiadomości prywatnych?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Czy chcesz też zezwolić na wiadomości prywatne od członków Twoich obecnych społeczności?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Czy chcesz też blokować wiadomości prywatne od członków Twoich obecnych społeczności?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Czy chcesz też zezwolić botom z Twoich obecnych społeczności na wysyłanie Ci wiadomości prywatnych?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Czy chcesz też zablokować boty z istniejących społeczności?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Możesz też zmienić to ustawienie dla każdej społeczności, naciskając i przytrzymując jej nazwę, a następnie wybierając Ustawienia prywatności.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Zezwól dla wszystkich społeczności';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Zablokuj we wszystkich społecznościach';

  @override
  String get privacyDashboardDmConfirmSkip => 'Pomiń ten krok';

  @override
  String get privacyDashboardDataRequestGoBack => 'Wróć';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Eksportuj moje dane';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Usuń moje wiadomości';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Przetworzymy to tak szybko, jak to możliwe. Otrzymasz e-mail, gdy archiwum będzie gotowe.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Przetworzymy to tak szybko, jak to możliwe. Gdy skończymy, otrzymasz od nas wiadomość prywatną.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Co uwzględnić';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Wszystko';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Wyeksportuj każdą wysłaną wiadomość, a także wszystkie ustawienia konta, członkostwa i metadane.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Własny wybór';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Wybierz rodzaje rozmów, społeczności i zakres czasowy do uwzględnienia w archiwum.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Wybierz, co uwzględnić';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Wybierz rodzaje rozmów, z których chcesz usunąć wiadomości.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Tylko miejsca, do których nie mam już dostępu';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Usuń wiadomości tylko ze społeczności i czatów grupowych, do których już nie należysz wskutek ich opuszczenia lub usunięcia Cię z nich.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Które rozmowy';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Wybierz rodzaje rozmów, które chcesz uwzględnić.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Otwarte rozmowy prywatne';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'Zamknięte rozmowy prywatne';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Czaty grupowe';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Społeczności';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle =>
      'Które społeczności';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Filtr społeczności';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Uwzględnij wszystkie oprócz wybranych';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'Tylko wybrane';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Nie należysz teraz do żadnych społeczności.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Zakres czasu';

  @override
  String get privacyDashboardDataRequestDateMode => 'Zakres czasu';

  @override
  String get privacyDashboardDataRequestAllTime => 'Cały okres';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Niestandardowy zakres';

  @override
  String get privacyDashboardDataRequestStartDate => 'Data początkowa';

  @override
  String get privacyDashboardDataRequestEndDate => 'Data końcowa';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Pozostaw wybrane pole puste, aby nie ograniczać zakresu dat z tej strony.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Wybierz co najmniej jeden rodzaj rozmowy do uwzględnienia.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Data początkowa musi być wcześniejsza niż data końcowa.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'Przejrzyj i potwierdź';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Utworzymy archiwum do pobrania zawierające każdą wysłaną przez Ciebie wiadomość i wyślemy Ci e-maila, gdy będzie gotowe. Link do pobrania w tym e-mailu wygaśnie po 7 dniach.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Utworzymy archiwum do pobrania, które będzie odpowiadać poniższym filtrom, i wyślemy Ci e-maila, gdy będzie gotowe. Link do pobrania w tej wiadomości wygaśnie po 7 dniach.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Trwale usuń wiadomości pasujące do poniższych filtrów. Tej operacji nie można cofnąć.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Po rozpoczęciu tego procesu odzyskanie danych nie będzie możliwe. Gdy się zakończy, wyślemy Ci wiadomość prywatną.';

  @override
  String get privacyDashboardDataRequestRequestExport =>
      'Poproś o eksport danych';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Usuń wiadomości';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Zakres';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Rozmowy';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Społeczności';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Zakres czasu';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Brak';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Od $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Do $end';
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
      other: '$count społeczności',
      many: '$count społeczności',
      few: '$count społeczności',
      one: '$count społeczności',
    );
    return 'Wszystkie oprócz $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count społeczności',
      many: '$count społeczności',
      few: '$count społeczności',
      one: '$count społeczność',
    );
    return 'Tylko $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Otwarte rozmowy prywatne';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Zamknięte rozmowy prywatne';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Rozmowy prywatne (otwarte i zamknięte)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Czaty grupowe';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Społeczności';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godzin',
      many: '$hours godzin',
      few: '$hours godziny',
      one: '$hours godzina',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minut',
      many: '$minutes minut',
      few: '$minutes minuty',
      one: '$minutes minuta',
    );
    return '$_temp0 i $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godziny',
      many: '$hours godzin',
      few: '$hours godziny',
      one: '$hours godzina',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty',
      many: '$minutes minut',
      few: '$minutes minuty',
      one: '$minutes minuta',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekundy',
      many: '$seconds sekund',
      few: '$seconds sekundy',
      one: '$seconds sekunda',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Nie udało się załadować ustawień prywatności';

  @override
  String get privacyDashboardRetry => 'Ponów';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Nie udało się zapisać ustawień treści wrażliwych.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Nie udało się zrealizować żądania.';

  @override
  String get chatMessageDeleteFailed => 'Nie udało się usunąć wiadomości';

  @override
  String get chatMessageAddReaction => 'Dodaj reakcję';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Dwukrotnie stuknij wiadomość, aby';

  @override
  String get doubleTapEditHint =>
      'Stuknij dwukrotnie swoją wiadomość, aby ją edytować';

  @override
  String get doubleTapReactionEdit => 'Edytuj';

  @override
  String get doubleTapReactionEditTitle => 'Edytuj domyślne';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Wybierz emoji podwójnego stuknięcia';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gesty';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Skonfiguruj podwójne stuknięcie i przesunięcie na wiadomościach.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Emoji reakcji';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Używane, gdy podwójne stuknięcie dodaje reakcję.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Akcja podwójnego stuknięcia';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'Dodaj reakcję';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Dodaje Twoje domyślne emoji podwójnego stuknięcia jako reakcję.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Edytuj wiadomość';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Otwiera edytor dla wysłanych przez Ciebie wiadomości. Na inne wiadomości nie ma wpływu.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Nic';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Podwójne stuknięcie jest wyłączone.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Przesunięcie od prawej do lewej';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Przesuń, aby odpowiedzieć';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Przesuń wiadomość, aby na nią odpowiedzieć, a przytrzymaj, aby edytować własne wiadomości.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Pokaż szczegóły kanału';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Przesuń wiadomość lub stuknij nagłówek kanału, aby otworzyć szczegóły kanału w panelu bocznym.';

  @override
  String get chatMessageEdit => 'Edytuj wiadomość';

  @override
  String get chatMessageReply => 'Odpowiedz';

  @override
  String get notificationReplyPlaceholder => 'Wiadomość';

  @override
  String get notificationReplyFailed => 'Nie udało się wysłać odpowiedzi';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Wiadomości';

  @override
  String get notificationChannelDirectMessages => 'Wiadomości prywatne';

  @override
  String get notificationChannelForumPosts => 'Nowe posty na forum';

  @override
  String get notificationChannelMessagesSilent => 'Wiadomości bez dźwięku';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Wiadomości prywatne bez dźwięku';

  @override
  String get notificationChannelDescription => 'Wiadomości i alerty';

  @override
  String get notificationNewMessageFallback => 'Nowa wiadomość';

  @override
  String get notificationLocalUserName => 'Ja';

  @override
  String get notificationGroupDmTitle => 'Grupowa wiadomość';

  @override
  String get notificationUnknownSender => 'Nieznany';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Attachment: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker: $name';
  }

  @override
  String get chatMessageForward => 'Przekaż dalej';

  @override
  String get forwardMessageTitle => 'Przekaż wiadomość dalej';

  @override
  String get forwardSearchHint => 'Szukaj kanałów lub wiadomości prywatnych';

  @override
  String get forwardDirectMessagesSection => 'Wiadomości prywatne';

  @override
  String get forwardCommentHint => 'Dodaj komentarz (opcjonalnie)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Wyślij ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Nie znaleziono kanałów';

  @override
  String get forwardSuccessToast => 'Wiadomość przesłana dalej';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Komentarze są niedostępne, ponieważ wybrany kanał ma włączony tryb wolny.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Oczekiwanie na koniec odstępu między wiadomościami wymaganego przez tryb wolny w co najmniej jednym z wybranych kanałów.';

  @override
  String get slowmodeRateLimitedTitle => 'Tryb wolny aktywny';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Włączono tryb spowolnienia — poczekaj $duration przed wysłaniem kolejnej wiadomości.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Bezpośrednie przesyłanie jest wyłączone podczas trybu spowolnienia.';

  @override
  String get shareMediaTitle => 'Udostępnij w';

  @override
  String get shareMediaMessageHint => 'Dodaj opcjonalną wiadomość…';

  @override
  String get shareMediaSendButton => 'Wyślij';

  @override
  String get shareMediaSuccessToast => 'Udostępniono multimedia';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Udostępniono w $count miejscach docelowych';
  }

  @override
  String get shareMediaFailedToast => 'Nie udało się udostępnić multimediów';

  @override
  String get forwardDestinationNoSendPermission =>
      'Nie możesz tu wysyłać wiadomości';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Nie możesz tu osadzać linków';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Nie możesz tu przesyłać plików';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Wysyłanie wiadomości jest wyłączone w tej społeczności';

  @override
  String get forwardDestinationTimedOut =>
      'Jesteś wyciszony w tej społeczności';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Tryb wolny – poczekaj $remaining';
  }

  @override
  String get chatMessageCopyText => 'Kopiuj wiadomość';

  @override
  String get chatMessageCopyEmbedText => 'Kopiuj tekst osadzenia';

  @override
  String get chatMessageTranslate => 'Przetłumacz';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Przetłumaczono z $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Zobacz oryginał';

  @override
  String get chatMessageSeeTranslation => 'Zobacz tłumaczenie';

  @override
  String get chatMessageTranslating => 'Tłumaczenie…';

  @override
  String get chatMessageTranslateFailed =>
      'Nie udało się przetłumaczyć tej wiadomości.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Tłumaczenie nie jest dostępne na tym urządzeniu.';

  @override
  String get chatMessageSpeak => 'Odczytaj wiadomość';

  @override
  String get chatMessageStopSpeaking => 'Zatrzymaj odczytywanie';

  @override
  String get chatMessagePin => 'Przypnij wiadomość';

  @override
  String get chatMessageUnpin => 'Odepnij wiadomość';

  @override
  String get chatMessageUnpinIt => 'Odepnij';

  @override
  String get chatMessageBookmark => 'Dodaj wiadomość do zakładek';

  @override
  String get chatMessageRemoveBookmark => 'Usuń zakładkę';

  @override
  String get chatMessageMarkAsUnread => 'Oznacz jako nieprzeczytane';

  @override
  String get chatMessageCopyMessageLink => 'Kopiuj link do wiadomości';

  @override
  String get chatMessageOpenLink => 'Otwórz link';

  @override
  String get chatMessageCopyLink => 'Kopiuj link';

  @override
  String get chatMessageCopyMessageId => 'Kopiuj identyfikator wiadomości';

  @override
  String get chatMessageViewReactions => 'Wyświetl reakcje';

  @override
  String get chatMessageRemoveAllReactions => 'Usuń wszystkie reakcje';

  @override
  String get chatMessageDebug => 'Debuguj wiadomość';

  @override
  String get messageAlertNote => 'Notatka';

  @override
  String get messageAlertTip => 'Wskazówka';

  @override
  String get messageAlertImportant => 'Ważne';

  @override
  String get messageAlertWarning => 'Ostrzeżenie';

  @override
  String get messageAlertCaution => 'Uwaga';

  @override
  String get chatMessageDebugSheetTitle => 'Debuguj wiadomość';

  @override
  String get chatMessageDebugCopyJson => 'Kopiuj JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON wiadomości skopiowany do schowka';

  @override
  String get chatReactionsSheetTitle => 'Reakcje';

  @override
  String get chatReactionsSheetEmpty =>
      'Nikt jeszcze nie zareagował w ten sposób.';

  @override
  String get chatReactionAddFailed => 'Nie udało się dodać reakcji';

  @override
  String get chatReactionRemoveFailed => 'Nie udało się usunąć reakcji';

  @override
  String get chatMessageReport => 'Zgłoś wiadomość';

  @override
  String get reportFlowTitleMessage => 'Zgłoś wiadomość';

  @override
  String get reportFlowTitleUserProfile => 'Zgłoś profil';

  @override
  String get reportFlowTitleCommunity => 'Zgłoś społeczność';

  @override
  String get reportFlowSummaryTitle => 'Sprawdź swoje zgłoszenie';

  @override
  String get reportFlowSummarySubtitle =>
      'Upewnij się, że wszystko wygląda dobrze, zanim wyślesz.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Zgłaszaj tylko to, co Twoim zdaniem narusza zasady. Nadużywanie zgłoszeń jest niezgodne z naszymi $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'zasadami społeczności';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Zgłaszaj tylko to, co Twoim zdaniem faktycznie narusza zasady, i nie wysyłaj tego samego zgłoszenia dwa razy.';

  @override
  String get reportFlowSelectedMessage => 'Wiadomość, którą zgłaszasz';

  @override
  String get reportFlowSelectedPerson => 'Osoba, którą zgłaszasz';

  @override
  String get reportFlowSelectedCommunity => 'Społeczność, którą zgłaszasz';

  @override
  String get reportFlowReportCategory => 'Twoje odpowiedzi';

  @override
  String get reportFlowSubmit => 'Wyślij zgłoszenie';

  @override
  String get reportFlowBack => 'Wstecz';

  @override
  String get reportFlowNext => 'Dalej';

  @override
  String get reportFlowDone => 'Gotowe';

  @override
  String get reportFlowThankYouTitle => 'Zgłoszenie wysłane';

  @override
  String get reportFlowThankYouNoReportTitle => 'Dziękujemy za sygnał';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Zespół ds. bezpieczeństwa $productName przeanalizuje Twoje zgłoszenie. Nie ujawnimy, że pochodziło od Ciebie.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Administratorzy tej instancji przeanalizują Twoje zgłoszenie. Nie ujawnimy, że pochodziło od Ciebie.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Dziękujemy za informację. To samo w sobie nie narusza naszych zasad, więc nie wysłaliśmy zgłoszenia. Jeśli jest skierowane do kogoś lub zawiera obelgi, zgłoś to ponownie i wybierz „Treści obraźliwe lub szkodliwe”.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Dziękujemy za informację. To samo w sobie nie narusza naszych zasad, więc nie wysłaliśmy zgłoszenia.';

  @override
  String get reportFlowMoreYouCanDo => 'Twoje opcje';

  @override
  String reportFlowBlockName(String name) {
    return 'Zablokuj użytkownika $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Ukrywa wiadomości tej osoby i uniemożliwia jej wysyłanie Ci wiadomości';

  @override
  String get reportFlowBlockButton => 'Zablokuj';

  @override
  String get reportFlowBlockedButton => 'Zablokowano';

  @override
  String get reportFlowUrgentBanner =>
      'Jeśli ktoś jest w bezpośrednim niebezpieczeństwie, najpierw skontaktuj się z lokalnymi służbami ratunkowymi.';

  @override
  String get reportFlowLoadFailed =>
      'Nie udało się załadować formularza zgłoszenia.';

  @override
  String get reportFlowTryAgain => 'Spróbuj ponownie';

  @override
  String get reportFlowOutdated =>
      'Formularz zgłoszenia został zmieniony. Zacznij ponownie.';

  @override
  String get reportFlowAlreadyReported =>
      'Ta wiadomość została już przez Ciebie zgłoszona.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Ten profil został już przez Ciebie dzisiaj zgłoszony.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Ta społeczność została już przez Ciebie zgłoszona.';

  @override
  String get reportFlowRateLimited =>
      'Zbyt szybko wysyłasz zgłoszenia. Spróbuj ponownie później.';

  @override
  String get reportFlowSubmitFailed =>
      'Twoje zgłoszenie nie zostało wysłane. Spróbuj ponownie.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Dokończ rejestrację konta i zweryfikuj swój adres e-mail, aby wysyłać zgłoszenia.';

  @override
  String get chatMessageSuppressEmbeds => 'Ukryj osadzone treści';

  @override
  String get chatMessageUnsuppressEmbeds => 'Pokaż osadzone treści';

  @override
  String get chatMessageDelete => 'Usuń wiadomość';

  @override
  String get chatMessageDeleteConfirmTitle => 'Usuń wiadomość';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Czy na pewno chcesz usunąć tę wiadomość?';

  @override
  String get chatMessageDeleteAttachment => 'Usuń załącznik';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Czy na pewno chcesz usunąć ten załącznik?';

  @override
  String get chatMessageEditAttachmentAltText => 'Edytuj tekst alternatywny';

  @override
  String get chatMessageMore => 'Więcej';

  @override
  String get chatEditingMessage => 'Edytowanie wiadomości';

  @override
  String get chatReplyOriginalDeleted =>
      'Oryginalna wiadomość została usunięta';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Nie udało się załadować oryginalnej wiadomości';

  @override
  String get chatReplyAttachedMedia => 'Wiadomość zawiera załączone multimedia';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zablokowanych wiadomości',
      one: '$count zablokowana wiadomość',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potencjalnych wiadomości od spamerów',
      one: '$count potencjalna wiadomość od spamera',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Odpowiedź ukryta, ponieważ oryginalny autor jest zablokowany.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Odpowiedź ukryta, ponieważ oryginalny autor został oznaczony jako spamer.';

  @override
  String get devMarkAsSpamLocally => 'Oznacz jako spam lokalnie';

  @override
  String get devIgnoreSpamFlag => 'Ignoruj oznaczenie jako spam';

  @override
  String get chatMessagesLoadError => 'Nie udało się załadować wiadomości.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Nie udało się załadować wiadomości';

  @override
  String get chatReplyMentionOverrideTitle => 'Zmienić preferencje wzmianek?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname woli odpowiedzi ze wzmianką. Wysłać mimo to bez wzmianki?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname woli odpowiedzi bez wzmianki. Wysłać mimo to ze wzmianką?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Ignoruj preferencje';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Kliknij, aby nie powiadamiać wzmianką użytkownika, któremu odpowiadasz.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Kliknij, aby powiadamiać wzmianką użytkownika, któremu odpowiadasz.';

  @override
  String get chatReplyMentionAccessibilityLabel =>
      'Wzmiankuj odpowiadającego użytkownika';

  @override
  String get chatReplyMentionOn => 'WŁ.';

  @override
  String get chatReplyMentionOff => 'WYŁ.';

  @override
  String chatReplyingTo(String authorName) {
    return 'Odpowiadasz użytkownikowi $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Przekazano dalej z: $source';
  }

  @override
  String get chatForwardedLabel => 'Przekazano dalej';

  @override
  String get chatForwardedFromLabel => 'Przekazano dalej z:';

  @override
  String get chatReplyCancel => 'Anuluj odpowiedź';

  @override
  String get chatEditMessageHint => 'Edytuj wiadomość';

  @override
  String get chatEditNoChanges => 'Brak zmian do zapisania';

  @override
  String get chatEditFailed => 'Nie udało się zaktualizować wiadomości';

  @override
  String get chatEditFailedEditAgain => 'Edytuj ponownie';

  @override
  String get chatChannelNotReady =>
      'Ten kanał nie jest jeszcze gotowy. Spróbuj ponownie za chwilę.';

  @override
  String get chatMessageEdited => '(edytowano)';

  @override
  String get chatMessageSilent => 'To była wiadomość @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Dzisiaj o $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Wczoraj o $time';
  }

  @override
  String get mediaViewerImagePreview => 'Podgląd obrazu';

  @override
  String get mediaViewerClose => 'Zamknij przeglądarkę multimediów';

  @override
  String get mediaViewerOpenInBrowser => 'Otwórz w przeglądarce';

  @override
  String get mediaViewerOptions => 'Opcje multimediów';

  @override
  String get mediaViewerCopyLink => 'Kopiuj link';

  @override
  String get mediaViewerForward => 'Przekaż dalej';

  @override
  String get mediaViewerZoomIn => 'Powiększ';

  @override
  String get mediaViewerZoomOut => 'Pomniejsz';

  @override
  String get mediaViewerPreviousAttachment => 'Poprzedni załącznik';

  @override
  String get mediaViewerNextAttachment => 'Następny załącznik';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Załącznik $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Zamknij';

  @override
  String get videoPlayerPlay => 'Odtwórz';

  @override
  String get videoPlayerPause => 'Wstrzymaj';

  @override
  String get videoPlayerVolume => 'Głośność';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Szybkość odtwarzania ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Pełny ekran';

  @override
  String get chatAttachmentVideoToggleControls => 'Przełącz kontrolki wideo';

  @override
  String get chatAttachmentVideoMute => 'Wycisz wideo';

  @override
  String get chatAttachmentVideoUnmute => 'Włącz dźwięk wideo';

  @override
  String get chatAttachmentVideoPlay => 'Odtwórz wideo';

  @override
  String get chatAttachmentVideoPause => 'Wstrzymaj wideo';

  @override
  String get chatAttachmentVideoProgress => 'Postęp wideo';

  @override
  String get chatVideoPlaybackFailed => 'Nie można odtworzyć tego wideo.';

  @override
  String get chatImageCouldNotLoad => 'Nie można załadować tego obrazu.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Powiadom użytkowników z tą rolą, którzy mają uprawnienia do wyświetlania tego kanału.';

  @override
  String get composerAutocompleteSuggestions => 'Sugestie';

  @override
  String get composerAutocompleteCommandsHeading => 'Polecenia';

  @override
  String get composerAutocompleteChoicesHeading => 'Opcje';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Opcjonalne argumenty';

  @override
  String get composerAutocompleteMediaHeading => 'Multimedia';

  @override
  String get composerAutocompleteStickersHeading => 'Naklejki';

  @override
  String get composerAutocompleteEmojisHeading => 'Emoji';

  @override
  String get composerAutocompleteGifsHeading => 'GIF-y';

  @override
  String get composerAutocompleteNoGifs => 'Nie znaleziono GIF-ów';

  @override
  String get composerCommandShrugDescription =>
      'Dołącza ¯\\_(ツ)_/¯ do Twojej wiadomości.';

  @override
  String get composerCommandTableflipDescription =>
      'Dołącza (╯°□°)╯︵ ┻━┻ do Twojej wiadomości.';

  @override
  String get composerCommandUnflipDescription =>
      'Dołącza ┬─┬ ノ( ゜-゜ノ) do Twojej wiadomości.';

  @override
  String get composerCommandMeDescription =>
      'Wyślij wiadomość akcji (zostanie wyświetlona kursywą).';

  @override
  String get composerCommandSpoilerDescription =>
      'Wyślij wiadomość ze spoilerem (ukrywa w tagach spoilera).';

  @override
  String get composerCommandTtsDescription =>
      'Wyślij wiadomość odczytywaną na głos przez syntezator mowy.';

  @override
  String get composerCommandNickDescription =>
      'Zmień swój pseudonim w tej społeczności.';

  @override
  String get composerCommandKickDescription =>
      'Wyrzuć członka z tej społeczności.';

  @override
  String get composerCommandBanDescription =>
      'Zbanuj członka w tej społeczności.';

  @override
  String get composerCommandMsgDescription =>
      'Wyślij wiadomość prywatną do użytkownika.';

  @override
  String get composerCommandSavedDescription =>
      'Wyślij zapisany element multimedialny.';

  @override
  String get composerCommandStickerDescription => 'Wyślij naklejkę.';

  @override
  String get composerCommandGifDescription => 'Wyszukaj i wyślij GIF-a.';

  @override
  String get composerCommandMemberOption =>
      'Członek, którego dotyczy działanie.';

  @override
  String get composerCommandReasonOption => 'Powód (opcjonalnie).';

  @override
  String get composerCommandMessageOption => 'Wiadomość do wysłania.';

  @override
  String get composerCommandQueryOption => 'Czego szukać.';

  @override
  String get composerCommandNicknameOption =>
      'Twój nowy pseudonim lub pozostaw puste, aby zresetować.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Z jakiego okresu usunąć ostatnie wiadomości tego członka.';

  @override
  String get composerCommandDeleteMessagesNone => 'Nie usuwaj żadnych';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Poprzednie $count dni';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Z ostatnich 24 godzin';

  @override
  String get composerCommandOptionRequired =>
      'Ta opcja jest wymagana. Podaj wartość.';

  @override
  String get composerCommandClear => 'Wyczyść polecenie';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Zmieniono Twój pseudonim w tej społeczności z **$previousNickname** na **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Nieznany użytkownik';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Nie udało się wysłać wiadomości do **$username**. Mogą mieć wyłączone wiadomości prywatne lub możesz być zablokowany.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count więcej';
  }

  @override
  String get addGuildModalTitle => 'Dodaj społeczność';

  @override
  String get addGuildModalLandingDescription =>
      'Utwórz nową społeczność lub dołącz do istniejącej.';

  @override
  String get addGuildCreateCommunity => 'Utwórz społeczność';

  @override
  String get addGuildJoinCommunity => 'Dołącz do społeczności';

  @override
  String get addGuildImportDiscordTemplate => 'Importuj szablon Discord';

  @override
  String get addGuildJoinTitle => 'Dołącz do społeczności';

  @override
  String get addGuildJoinDescription =>
      'Wprowadź link z zaproszeniem, aby dołączyć do społeczności.';

  @override
  String get addGuildInviteLinkLabel => 'Link z zaproszeniem';

  @override
  String get addGuildJoinSubmit => 'Dołącz do społeczności';

  @override
  String get addGuildInviteInvalid =>
      'To zaproszenie jest nieprawidłowe lub wygasło.';

  @override
  String get addGuildCreateTitle => 'Utwórz społeczność';

  @override
  String get addGuildCreateDescription =>
      'Stwórz społeczność, aby rozmawiać ze znajomymi.';

  @override
  String get addGuildCreateNameLabel => 'Nazwa społeczności';

  @override
  String get addGuildCreateSubmit => 'Utwórz społeczność';

  @override
  String get addGuildCreateFailed =>
      'Nie udało się utworzyć społeczności. Spróbuj ponownie.';

  @override
  String get addGuildCreateClaimTitle => 'Dokończ rejestrację swojego konta';

  @override
  String get addGuildCreateClaimDescription =>
      'Musisz dokończyć rejestrację konta, zanim utworzysz społeczność.';

  @override
  String get addGuildCreateVerifyTitle => 'Zweryfikuj swój adres e-mail';

  @override
  String get addGuildCreateVerifyDescription =>
      'Musisz zweryfikować swój adres e-mail, zanim utworzysz społeczność.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Animowane ikony nie są obsługiwane podczas tworzenia nowej społeczności. Użyj statycznego obrazu.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Tworząc społeczność, zgadzasz się przestrzegać i podtrzymywać ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Wytyczne społeczności $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Ta instancja jest pojedynczą społecznością, więc nie można tworzyć dodatkowych społeczności.';

  @override
  String get addGuildCreateChangeIcon => 'Zmień ikonę';

  @override
  String get addGuildCreateIconLabel => 'Ikona społeczności';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Maks. 10 MB. Zalecane: 512×512 px';

  @override
  String get addGuildImportDescription =>
      'Wklej adres URL szablonu Discord, aby zaimportować jego strukturę do nowej społeczności.';

  @override
  String get addGuildImportUrlLabel => 'Adres URL szablonu';

  @override
  String get addGuildImportUrlInvalid =>
      'Wpisz prawidłowy adres URL lub kod szablonu Discord.';

  @override
  String get addGuildImportFetchFailed =>
      'Nie udało się pobrać szablonu społeczności. Szablon może nie istnieć lub usługa zewnętrzna jest niedostępna.';

  @override
  String get addGuildImportInvalidResponse =>
      'To nie wygląda na prawidłową odpowiedź szablonu.';

  @override
  String get addGuildImportTemplateLabel => 'Szablon';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount tekstowych, $voiceChannelCount głosowych, $categoryCount kategorii, $roleCount ról';
  }

  @override
  String get addGuildImportRemoveIcon => 'Usuń ikonę';

  @override
  String get addGuildImportTemplateInvalid =>
      'Dane szablonu społeczności są nieprawidłowe lub uszkodzone.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Usuń wszystkie reakcje';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Czy na pewno chcesz usunąć wszystkie reakcje z tej wiadomości?';

  @override
  String get chatMessagePinConfirm => 'Przypnij';

  @override
  String get chatMessagePinConfirmDescription =>
      'Przypnij tę wiadomość do kanału, aby wszyscy ją widzieli.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Odepnij wiadomość';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Cofnąć przypiętą wiadomość w czasie?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username przypiął $messageLink na tym kanale. Zobacz $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'wiadomość';

  @override
  String get systemPinMessageAllPinsLink => 'wszystkie przypięte wiadomości';

  @override
  String get channelPinsEmptyTitle => 'Brak przypiętych wiadomości';

  @override
  String get channelPinsEmptyDescription =>
      'Przypięte wiadomości pojawią się tutaj.';

  @override
  String get channelDetailsFallbackTitle => 'Szczegóły';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'DM grupowe · $count członków';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Zamknąć rozmowę z $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Opuścić $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Ustawienia kanału';

  @override
  String get channelDetailsGroupSettingsTitle => 'Ustawienia grupy';

  @override
  String get channelDetailsDmSettingsTitle => 'Ustawienia DM';

  @override
  String get channelDetailsInvitePeople => 'Zaproś osoby';

  @override
  String get channelDetailsCopyLink => 'Kopiuj link';

  @override
  String get channelMenuCopyChannelLink => 'Kopiuj link do kanału';

  @override
  String get channelMenuCopyRedirectLink => 'Kopiuj link przekierowania';

  @override
  String get channelDetailsAddFriendsToGroup => 'Dodaj znajomych do grupy';

  @override
  String get channelDetailsGroupInvites => 'Zaproszenia do grupy';

  @override
  String get channelDetailsEditChannel => 'Edytuj kanał';

  @override
  String get channelDetailsDeleteChannel => 'Usuń kanał';

  @override
  String get channelSettingsEditCategory => 'Edytuj kategorię';

  @override
  String get channelSettingsTabOverview => 'Przegląd';

  @override
  String get channelSettingsTabPermissions => 'Uprawnienia';

  @override
  String get channelSettingsTabInvites => 'Zaproszenia';

  @override
  String get channelSettingsTabWebhooks => 'Webhooki';

  @override
  String get channelSettingsDeleteChannel => 'Usuń kanał';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Czy na pewno chcesz usunąć $channelName? Tej operacji nie można cofnąć.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Czy na pewno chcesz usunąć $categoryName? Tej operacji nie można cofnąć.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Usuń kategorię';

  @override
  String get channelSettingsChannelUpdated => 'Kanał zaktualizowany';

  @override
  String get channelSettingsChannelName => 'Nazwa kanału';

  @override
  String get channelSettingsCategoryName => 'Nazwa kategorii';

  @override
  String get channelSettingsMyCategory => 'Moja kategoria';

  @override
  String get categoryExpandCategory => 'Rozwiń kategorię';

  @override
  String get categoryCollapseCategory => 'Zwiń kategorię';

  @override
  String get categoryExpandAllCategories => 'Rozwiń wszystkie kategorie';

  @override
  String get categoryCollapseAllCategories => 'Zwiń wszystkie kategorie';

  @override
  String get categoryMuteCategory => 'Wycisz kategorię';

  @override
  String get categoryUnmuteCategory => 'Cofnij wyciszenie kategorii';

  @override
  String get categoryCopyCategoryId => 'Kopiuj ID kategorii';

  @override
  String get categoryIdCopied => 'Skopiowano identyfikator kategorii';

  @override
  String get channelSettingsChannelNamePlaceholder => 'ogólne';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Temat';

  @override
  String get channelSettingsTopicPlaceholder => 'Dodaj temat do tego kanału';

  @override
  String get channelSettingsInsertEmoji => 'Wstaw emoji';

  @override
  String get channelSettingsTopicTooLongTitle => 'Temat kanału jest za długi.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Skróć temat i spróbuj ponownie.';

  @override
  String get channelSettingsSlowmode => 'Tryb wolny';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Odstęp między wiadomościami. Użytkownicy z uprawnieniem „$bypassSlowmodePermissionLabel” mogą go obejść.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Wyłączone';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds sekund';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes minuty';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours godz.';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute minuta';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour godzina';
  }

  @override
  String get channelSettingsVoiceQuality => 'Jakość głosu';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Wyższa przepustowość = lepsza jakość i większe zużycie danych.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kb/s';
  }

  @override
  String get channelSettingsParticipantLimit => 'Limit uczestników';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Maksymalna liczba członków, którzy mogą dołączyć jednocześnie. 0 oznacza nielimitowaną.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uczestników',
      one: '$count uczestnik',
      zero: '∞ Bez limitu',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Limit połączeń';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Maksymalna liczba aktywnych połączeń, które jeden użytkownik może utrzymać na tym kanale.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count połączeń',
      one: '$count połączenie',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Region głosowy';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Wybierz region głosu dla tego kanału. Automatyczny wybierze najbliższy region.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatycznie';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Nie udało się załadować regionów głosowych';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Spróbuj ponownie za chwilę.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Zmień ustawienie poziomu $scopeLevel dla tego kanału. Treści dla dorosłych będą wyświetlane za bramką przed wejściem.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Dziedzicz';

  @override
  String get channelSettingsMatureContentOn => 'Włączone';

  @override
  String get channelSettingsMatureContentOff => 'Wyłączone';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Oznacz ten kanał jako zawierający treści dla dorosłych.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Pozostaw ten kanał bez ograniczeń dla treści dla dorosłych.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Dziedziczone z $inheritedSourceLabel: włączone';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Dziedziczone z $inheritedSourceLabel: wyłączone';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategoria';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Społeczność';

  @override
  String get channelSettingsContentWarningToggle =>
      'Pokaż ostrzeżenie o treści w tym kanale';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Wyświetla monit o zgodę przed wejściem na ten kanał.';

  @override
  String get channelSettingsContentWarningText => 'Własny tekst ostrzeżenia';

  @override
  String get channelSettingsContentWarningDefault => 'Zawiera treści wrażliwe.';

  @override
  String get channelSettingsUnknownRole => 'Nieznana rola';

  @override
  String get channelSettingsUnknownUser => 'Nieznany użytkownik';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Indywidualne uprawnienia dostępu';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Edytuj dostęp dla $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Wróć do indywidualnych ustawień';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Skonfiguruj podstawowy dostęp do tego kanału';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Skonfiguruj indywidualne uprawnienia tej roli';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Skonfiguruj indywidualne uprawnienia tego członka';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'Szukaj uprawnień…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Dostęp do kanału zaktualizowany';

  @override
  String get channelSettingsPermissionsTitle => 'Kontrola dostępu';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Ten kanał jest zsynchronizowany z kategorią nadrzędną ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Ten kanał nie jest zsynchronizowany z kategorią nadrzędną ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Synchronizuj z kategorią';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanał zsynchronizowany z kategorią nadrzędną';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Dodaj indywidualne uprawnienia';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Szukaj ról lub członków…';

  @override
  String get channelSettingsDeleteInvite => 'Usuń zaproszenie';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Usunąć to zaproszenie? Tej operacji nie można cofnąć.';

  @override
  String get channelSettingsCopyInviteCode => 'Kopiuj kod zaproszenia';

  @override
  String get channelSettingsCopyInviteUrl => 'Kopiuj link z zaproszeniem';

  @override
  String get channelSettingsWebhookCreated => 'Utworzono webhooka';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Nie udało się utworzyć webhooka';

  @override
  String get channelSettingsCreateWebhook => 'Utwórz webhooka';

  @override
  String get channelSettingsInvitesDescription =>
      'Zarządzaj linkami zapraszającymi do tego kanału.';

  @override
  String get channelSettingsInvitesCreate => 'Utwórz zaproszenie';

  @override
  String get channelSettingsInvitesEmpty => 'Brak linków z zaproszeniami';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Ten kanał nie ma jeszcze żadnych linków z zaproszeniami. Utwórz jeden, aby zaprosić osoby do tego kanału.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Wystąpił błąd podczas ładowania linków z zaproszeniami dla tego kanału. Spróbuj ponownie.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Zarządzaj przychodzącymi webhookami, które mogą publikować wiadomości na tym kanale.';

  @override
  String get channelSettingsWebhooksEmpty => 'Brak webhooków';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Dla tego kanału nie skonfigurowano żadnych webhooków. Utwórz webhook, aby umożliwić aplikacjom zewnętrznym publikowanie wiadomości.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Ten kanał nie obsługuje webhooków.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Potrzebujesz uprawnienia „$permission”, aby wyświetlać i edytować webhooki dla tego kanału.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Nie udało się załadować webhooków';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Wystąpił błąd podczas ładowania webhooków dla tego kanału. Spróbuj ponownie.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Utworzone przez $creator dnia $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Awatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Prześlij obraz';

  @override
  String get channelSettingsWebhooksRemove => 'Usuń';

  @override
  String get channelSettingsWebhooksName => 'Nazwa';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Nazwa webhooka';

  @override
  String get channelSettingsWebhooksChannel => 'Kanał';

  @override
  String get channelSettingsWebhooksUrl => 'Adres URL webhooka';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Kopiuj adres URL webhooka';

  @override
  String get channelSettingsWebhooksDelete => 'Usuń webhooka';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Nie udało się usunąć tego webhooka';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Usunąć ten webhook? Nie można tego cofnąć.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Spróbuj ponownie za chwilę.';

  @override
  String get channelMenuOpenChat => 'Otwórz czat';

  @override
  String get channelMenuDuplicateChannel => 'Duplikuj kanał';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Nowy kanał przejmie uprawnienia z kanału $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Nowy kanał głosowy przejmie uprawnienia, limit użytkowników i przepływność z kanału $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Przenieś do kategorii';

  @override
  String get channelMenuNoCategory => 'Bez kategorii';

  @override
  String get channelMoveCategoryFullTitle => 'Kategoria pełna';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Ta kategoria zawiera już maksymalną liczbę $maxChannelsPerCategory kanałów.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Zresetuj stan zgody na treści dla dorosłych';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Usunąć Twoje wiadomości w tym kanale?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Spowoduje to trwałe usunięcie wszystkich wiadomości wysłanych przez Ciebie na tym kanale. Tej operacji nie można cofnąć.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Usuń moje wiadomości';

  @override
  String get channelMenuDeletedYourMessages => 'Usunięto Twoje wiadomości';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Nie udało się usunąć Twoich wiadomości';

  @override
  String get channelDetailsSystemMessage => 'Wiadomość systemowa';

  @override
  String get channelDetailsTextChannel => 'Kanał tekstowy';

  @override
  String get channelDetailsVoiceChannel => 'Kanał głosowy';

  @override
  String get channelDetailsCategory => 'Kategoria';

  @override
  String get channelDetailsLinkChannel => 'Połącz kanał';

  @override
  String get channelDetailsGenericChannel => 'Kanał';

  @override
  String get channelDetailsMutedConversation => 'Wyciszona rozmowa';

  @override
  String get channelDetailsUnmutedConversation => 'Wiadomość odblokowana';

  @override
  String get channelDetailsMutedChannel => 'Wyciszony kanał';

  @override
  String get channelDetailsUnmutedChannel => 'Odsubskrybowano kanał';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Zaktualizowano ustawienia powiadomień';

  @override
  String get channelDetailsTabMembers => 'Członkowie';

  @override
  String get channelDetailsTabPins => 'Przypięte';

  @override
  String get channelDetailsActionMute => 'Wycisz';

  @override
  String get channelDetailsActionUnmute => 'Otwórz powiadomienia';

  @override
  String get channelDetailsActionSearch => 'Szukaj';

  @override
  String get channelDetailsActionMore => 'Więcej';

  @override
  String get channelDetailsMembersEmptyTitle => 'Brak członków do wyświetlenia';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Członkowie pojawią się tutaj, gdy dane społeczności zostaną załadowane.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Nie możesz wyświetlić członków';

  @override
  String get memberListPermissionDeniedBody =>
      'Nie możesz wyświetlić członków tego kanału w tej społeczności';

  @override
  String get memberListUnavailableTitle => 'Lista członków niedostępna';

  @override
  String get memberListUnavailableBody =>
      'Listy członków są tymczasowo niedostępne w tej społeczności';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Nie można było załadować przypiętych wiadomości';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Osoby z uprawnieniem „Przypinaj wiadomości” mogą przypinać wiadomości, aby wszyscy je widzieli.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Możesz przypinać wiadomości w tej rozmowie, aby wszyscy je widzieli.';

  @override
  String get channelDetailsPinsEndReached => 'To już wszystko';

  @override
  String get channelHeaderPinnedMessages => 'Przypięte wiadomości';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Przypięte wiadomości, nieprzeczytane';

  @override
  String get channelHeaderMemberList => 'Lista członków';

  @override
  String get channelHeaderInbox => 'Skrzynka odbiorcza';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Ustawienia powiadomień, wyciszone';

  @override
  String get channelHeaderOpenDetails => 'Otwórz szczegóły kanału';

  @override
  String get channelDetailsSearchTitle => 'Szukaj';

  @override
  String get channelDetailsSearchHint => 'Szukaj wiadomości';

  @override
  String get channelDetailsSearchFilterFrom => 'Od';

  @override
  String get channelDetailsSearchFilterHas => 'Ma';

  @override
  String get channelDetailsSearchFilterIn => 'W';

  @override
  String get channelDetailsSearchFilterMentions => 'Wzmianki';

  @override
  String get channelDetailsSearchFilterMore => 'Więcej';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktywna';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count kanałów';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count użytkowników';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Użytkownik';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Filtruj według kanału';

  @override
  String get channelDetailsSearchChannelsHint => 'Szukaj kanałów';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Nie znaleziono kanałów';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Przypięte';

  @override
  String get channelDetailsSearchPinnedTrue => 'Tylko przypięte';

  @override
  String get channelDetailsSearchPinnedFalse => 'Wyklucz przypięte';

  @override
  String get channelDetailsSearchClearFilter => 'Wyczyść';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Typ autora';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Data';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Tryb daty';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Wybierz datę';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Nazwa hosta linku';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Nazwa pliku zawiera';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Rozszerzenie pliku';

  @override
  String get channelDetailsSearchContentPoll => 'Ankieta';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Wiadomości z ankietą';

  @override
  String get channelDetailsSearchContentForward => 'Przekaż dalej';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Przekazane wiadomości';

  @override
  String get channelDetailsSearchFilterSort => 'Sortuj';

  @override
  String get channelHeaderSearchFiltersTitle => 'Filtry wyszukiwania';

  @override
  String get channelHeaderSearchRecentTitle => 'Ostatnie wyszukiwania';

  @override
  String get channelHeaderSearchUsersTitle => 'Użytkownicy';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanały';

  @override
  String get channelHeaderSearchValuesTitle => 'Wartości';

  @override
  String get channelHeaderSearchDatesTitle => 'Daty';

  @override
  String get channelHeaderSearchDefaultBadge => 'Domyślne';

  @override
  String get channelHeaderSearchClearHistory => 'Wyczyść';

  @override
  String get channelSearchRemoveRecent => 'Usuń z ostatnich wyszukiwań';

  @override
  String get channelSearchFiltersButton => 'Filtry';

  @override
  String get channelSearchFilterMenuTitle => 'Filtruj wyniki';

  @override
  String get channelSearchFilterFromLabel => 'Od konkretnej osoby';

  @override
  String get channelSearchFilterMentionsLabel => 'Wspomina konkretną osobę';

  @override
  String get channelSearchFilterHasLabel => 'Zawiera link, plik lub osadzenie';

  @override
  String get channelSearchFilterInLabel => 'W konkretnym kanale';

  @override
  String get channelSearchFilterDuringLabel => 'Wysłane w danym dniu';

  @override
  String get channelSearchFilterBeforeLabel => 'Wysłane przed datą';

  @override
  String get channelSearchFilterAfterLabel => 'Wysłane po dacie';

  @override
  String get channelSearchFilterPinnedLabel => 'Przypięte lub nieprzypięte';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Według typu autora';

  @override
  String get channelSearchDateToday => 'Dzisiaj';

  @override
  String get channelSearchDateYesterday => 'Wczoraj';

  @override
  String get channelSearchTabMessages => 'Wiadomości';

  @override
  String get channelSearchTabImages => 'Obrazy';

  @override
  String get channelSearchTabPins => 'Przypięte';

  @override
  String get channelSearchTabLinks => 'Linki';

  @override
  String get channelSearchTabFiles => 'Pliki';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'użytkownik';

  @override
  String get channelHeaderSearchFilterDescMentions => 'użytkownik';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'link, osadzone, obraz, wideo, dźwięk, plik, naklejka, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'data lub zakres dat';

  @override
  String get channelHeaderSearchFilterDescOn => 'data lub zakres dat';

  @override
  String get channelHeaderSearchFilterDescDuring => 'data lub zakres dat';

  @override
  String get channelHeaderSearchFilterDescAfter => 'data lub zakres dat';

  @override
  String get channelHeaderSearchFilterDescIn => 'kanał';

  @override
  String get channelHeaderSearchFilterDescPinned => 'prawda czy fałsz';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'użytkownik, bot lub webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'nazwa hosta, np. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'część nazwy pliku załącznika';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'rozszerzenie pliku, np. png';

  @override
  String get channelHeaderSearchFilterDescSort =>
      'sygnatura czasowa lub trafność';

  @override
  String get channelHeaderSearchFilterDescOrder => 'rosnąco lub malejąco';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString wyników',
      one: '$countString wynik',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filtruj według użytkownika';

  @override
  String get channelDetailsSearchFilterByContent => 'Filtruj według treści';

  @override
  String get channelDetailsSearchSortBy => 'Sortuj wyniki według';

  @override
  String get channelDetailsSearchIn => 'Szukaj w';

  @override
  String get channelDetailsSearchEmptyTitle => 'Szukaj w tej rozmowie';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Wpisz tekst, autora lub filtr treści, aby znaleźć wiadomości.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Wiadomości są indeksowane';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Spróbuj ponownie krótko po zakończeniu indeksowania tego zakresu przez wyszukiwanie.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Brak wyników';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Wypróbuj inne terminy wyszukiwania lub filtry.';

  @override
  String get channelDetailsMembersOnline => 'Online';

  @override
  String get channelDetailsMembersOffline => 'Offline';

  @override
  String get channelDetailsMemberYou => 'Ty';

  @override
  String get channelDetailsSearchUsersHint => 'Szukaj użytkowników';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Wpisz, aby wyszukać członków';

  @override
  String get channelDetailsSearchUsersEmpty => 'Nie znaleziono użytkowników';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Brak dostępnych użytkowników';

  @override
  String get channelDetailsDone => 'Gotowe';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Pokaż wiadomości, które zawierają:';

  @override
  String get channelDetailsRetry => 'Ponów';

  @override
  String get channelDetailsPinnedMessageTitle => 'Przypięta wiadomość';

  @override
  String get channelDetailsSearchResultTitle => 'Wynik wyszukiwania';

  @override
  String get channelDetailsJumpToMessage => 'Przejdź do wiadomości';

  @override
  String get channelDetailsUnpinMessage => 'Odepnij wiadomość';

  @override
  String get channelDetailsCopyMessageLink => 'Kopiuj link do wiadomości';

  @override
  String get channelDetailsCopyMessageId => 'Kopiuj identyfikator wiadomości';

  @override
  String get channelDetailsMessageUnpinned => 'Wiadomość odpięta';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Bieżąca społeczność';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Bieżąca rozmowa';

  @override
  String get channelDetailsSearchScopeAllCommunities =>
      'Wszystkie społeczności';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Tylko wszystkie rozmowy prywatne';

  @override
  String get channelDetailsSearchScopeAllDms => 'Wszystkie rozmowy prywatne';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Tylko otwarte rozmowy prywatne';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Otwarte rozmowy prywatne';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Wszystkie rozmowy prywatne + społeczności';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Otwarte rozmowy prywatne + społeczności';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Szukaj tylko w bieżącej społeczności';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Szukaj tylko w bieżącej rozmowie';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'We wszystkich społecznościach, w których aktualnie jesteś';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Tylko we wszystkich Twoich dotychczasowych rozmowach prywatnych';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'We wszystkich Twoich dotychczasowych rozmowach prywatnych';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'We wszystkich otwartych wiadomościach prywatnych';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'We wszystkich otwartych wiadomościach bezpośrednich';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'We wszystkich wiadomościach prywatnych, w których kiedykolwiek brałeś udział + we wszystkich społecznościach, w których obecnie jesteś';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'We wszystkich otwartych wiadomościach prywatnych + wszystkich społecznościach, w których obecnie jesteś';

  @override
  String get channelDetailsSearchSortNewest => 'Najpierw najnowsze';

  @override
  String get channelDetailsSearchSortOldest => 'Od najstarszych';

  @override
  String get channelDetailsSearchSortRelevance => 'Najtrafniejsze';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Pokaż najpierw najnowsze wiadomości';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Pokaż najpierw najstarsze wiadomości';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Pokaż najpierw najbardziej trafne wiadomości';

  @override
  String get channelDetailsSearchContentImage => 'Przesyłanie obrazu';

  @override
  String get channelDetailsSearchContentVideo => 'Przesyłanie wideo';

  @override
  String get channelDetailsSearchContentAudio => 'Przesyłanie audio';

  @override
  String get channelDetailsSearchContentFile => 'Przesyłanie pliku';

  @override
  String get channelDetailsSearchContentLink => 'Link';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Podgląd linku lub osadzona treść';

  @override
  String get channelDetailsSearchContentSticker => 'Naklejka';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Tylko przesłane pliki graficzne';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Tylko przesłane pliki wideo';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Tylko przesłane pliki audio';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Dowolny przesłany załącznik';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'Wiadomość zawiera wpisany adres URL';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Pobrane podglądy linków i rozbudowane osadzone treści, bez przesłanych plików';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Naklejka załączona do wiadomości';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count typów';
  }

  @override
  String get personalNotesTitle => 'Notatki osobiste';

  @override
  String get personalNotesSubtitle =>
      'Twoja prywatna przestrzeń na myśli i przypomnienia';

  @override
  String groupDmWelcome(String displayName) {
    return 'Witamy w $displayName. Dodaj znajomych, aby rozpocząć rozmowę.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Edytuj grupę';

  @override
  String get groupDmWelcomeAddFriends => 'Dodaj znajomych do grupy';

  @override
  String get dmGroupInvites => 'Zaproszenia';

  @override
  String get groupDmEditTitle => 'Edytuj grupę';

  @override
  String get groupDmGroupName => 'Nazwa grupy';

  @override
  String get groupDmMyGroup => 'Moja grupa';

  @override
  String get groupDmGroupNameMaxLength =>
      'Nazwa grupy nie może przekraczać 100 znaków';

  @override
  String get groupDmGroupIcon => 'Ikona grupy';

  @override
  String get groupDmUploadIcon => 'Prześlij ikonę';

  @override
  String get groupDmChangeIcon => 'Zmień ikonę';

  @override
  String get groupDmRemoveIcon => 'Usuń ikonę';

  @override
  String get groupDmUpdated => 'Grupa zaktualizowana';

  @override
  String get groupDmUpdateFailed =>
      'Nie udało się zaktualizować grupy. Spróbuj ponownie.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Animowane ikony nie są obsługiwane. Użyj statycznego obrazu.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Animowane ikony nie są obsługiwane';

  @override
  String get groupDmIconFileTooLargeTitle => 'Plik ikony jest za duży';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Plik ikony jest za duży. Wybierz plik mniejszy niż $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Nieobsługiwany format ikony';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Nieobsługiwany typ pliku.';

  @override
  String get groupDmInvalidImage => 'Nieprawidłowy obraz';

  @override
  String get groupDmInvalidImageBody =>
      'Ten obraz jest nieprawidłowy. Spróbuj z innym.';

  @override
  String get groupDmAddFriends => 'Dodaj';

  @override
  String get groupDmOrSendInvite => 'lub wyślij zaproszenie do znajomego:';

  @override
  String get groupDmGenerateInviteLink => 'Wygeneruj link z zaproszeniem';

  @override
  String get groupDmCreateInvite => 'Utwórz';

  @override
  String get groupDmInviteExpires24Hours =>
      'Twoje zaproszenie wygasa za 24 godziny';

  @override
  String get groupDmAddFriendFailed =>
      'Nie udało się dodać tego znajomego do grupy. Spróbuj ponownie.';

  @override
  String get groupDmGroupFull =>
      'Ta grupa jest pełna. Usuń kogoś, zanim dodasz więcej osób.';

  @override
  String get groupDmRateLimited =>
      'Działasz za szybko. Poczekaj chwilę i spróbuj ponownie.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Nie udało się wygenerować linku z zaproszeniem. Spróbuj ponownie.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Nie udało się utworzyć linku z zaproszeniem. Spróbuj ponownie.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Nie masz uprawnień do tworzenia zaproszeń na tym kanale.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Ta społeczność osiągnęła limit zaproszeń.';

  @override
  String get groupDmCopyInviteFailed =>
      'Nie udało się skopiować linku z zaproszeniem';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Tylko właściciel grupy może zarządzać zaproszeniami.';

  @override
  String get groupDmNoInvitesCreated => 'Nie utworzono zaproszeń';

  @override
  String get groupDmLoadingInvites => 'Wczytywanie zaproszeń...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Nie udało się wczytać zaproszeń. Spróbuj ponownie.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Odwołać to zaproszenie? Tej operacji nie można cofnąć.';

  @override
  String get groupDmInviteRevoked => 'Zaproszenie wycofane';

  @override
  String get groupDmRemoveFromGroup => 'Usuń z grupy';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Usunąć użytkownika $userName z grupy?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Usuń';

  @override
  String get groupDmRemovedFromGroup => 'Usunięto z grupy';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName nadal jest w grupie. Spróbuj ponownie za chwilę.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Utworzone przez $name. Wygaśnie za $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'To jest początek $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Napisz do siebie';

  @override
  String channelComposerHint(String channelName) {
    return 'Wyślij wiadomość na #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Wyślij wiadomość do @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Wyślij wiadomość do $groupName';
  }

  @override
  String get groupDmComposerHint => 'Grupa wiadomości';

  @override
  String get composerHint => 'Wiadomość';

  @override
  String get composerOpenExpressionPicker => 'Otwórz wybieranie emotikon';

  @override
  String get composerShowKeyboard => 'Pokaż klawiaturę';

  @override
  String get composerCloseAttachmentPanel => 'Zamknij wybieranie załączników';

  @override
  String get composerSendMessage => 'Wyślij wiadomość';

  @override
  String get chatAttachmentPanelPhotos => 'Zdjęcia';

  @override
  String get chatAttachmentPanelFiles => 'Pliki';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Potrzebny dostęp do biblioteki zdjęć';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Zezwól na dostęp do biblioteki zdjęć, aby przeglądać i dołączać ostatnie zdjęcia i filmy.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Otwórz ustawienia';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Wyświetlane są tu tylko zdjęcia i filmy, które wybrano do udostępnienia.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Zarządzaj';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', wysyłanie';

  @override
  String get messageAccessibilityFailedSuffix => ', nie udało się wysłać';

  @override
  String get messageAccessibilityAttachmentSummary => 'załącznik';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count załączniki';
  }

  @override
  String get messageAccessibilityImageSummary => 'obrazek';

  @override
  String get messageAccessibilityVideoSummary => 'film';

  @override
  String get messageAccessibilityAudioSummary => 'plik audio';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'naklejka $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'plik $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'załącznik ze spoilerem';

  @override
  String get messageAccessibilityEmbedSummary => 'osadzony element';

  @override
  String get messageAccessibilityEmptySummary => 'wiadomość';

  @override
  String get personalNotesPrivateSpace => 'Twoja prywatna przestrzeń';

  @override
  String get purgePersonalNotes => 'Wyczyść notatki osobiste';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Spowoduje to trwałe usunięcie każdej wiadomości i załącznika w Twoich notatkach osobistych. Nie można tego cofnąć.';

  @override
  String get purgePersonalNotesConfirmButton => 'Wyczyść';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Usunięto $count wiadomości z notatek osobistych';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Notatki osobiste były już puste';

  @override
  String get purgePersonalNotesFailed =>
      'Nie udało się wyczyścić notatek osobistych';

  @override
  String get userSettingsGroupYourAccount => 'Twoje konto';

  @override
  String get userSettingsGroupBilling => 'Płatności';

  @override
  String get userSettingsGroupApplication => 'Aplikacja';

  @override
  String get userSettingsGroupDeveloper => 'Deweloper';

  @override
  String get userSettingsGroupStaffOnly => 'Tylko dla zespołu';

  @override
  String get userSettingsSearchPlaceholder => 'Szukaj ustawień…';

  @override
  String get userSettingsSearchClear => 'Wyczyść wyszukiwanie';

  @override
  String get userSettingsSearchNoResults => 'Nie znaleziono ustawień';

  @override
  String get userSettingsCopyLinkToSection => 'Kopiuj link do sekcji';

  @override
  String get userSettingsCopyLinkToPage => 'Kopiuj link do strony';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Strona $productName';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Bezpieczeństwo i logowanie';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Prezenty';

  @override
  String get giftSettingsClaimAccountTitle =>
      'Dokończ rejestrację swojego konta';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Odbierz swoje konto, aby zrealizować lub zarządzać kodami podarunkowymi Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Odbierz prezent';

  @override
  String get giftSettingsRedeemDescription =>
      'Wpisz kod podarunkowy, aby odebrać Plutonium dla swojego konta.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Wpisz kod podarunkowy…';

  @override
  String get giftSettingsRedeemButton => 'Odbierz';

  @override
  String get giftSettingsRedeemSuccess =>
      'Pomyślnie zrealizowano prezent. Miłego korzystania z Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Kupione prezenty';

  @override
  String get giftSettingsPurchasedDescription =>
      'Zarządzaj zakupionymi kodami prezentowymi Plutonium. Udostępnij link do prezentu komuś bliskiemu lub zrealizuj go dla siebie!';

  @override
  String get giftSettingsEmptyTitle => 'Brak prezentów';

  @override
  String get giftSettingsEmptyDescription =>
      'Kup prezent Plutonium z zakładki Plutonium, aby udostępnić go znajomym.';

  @override
  String get giftSettingsGoToPlutonium => 'Przejdź do Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Nie udało się załadować ekwipunku prezentów';

  @override
  String get giftSettingsLoadFailedDescription => 'Spróbuj ponownie później.';

  @override
  String get giftSettingsTryAgain => 'Spróbuj ponownie';

  @override
  String get giftSettingsGiftUrl => 'Adres URL prezentu';

  @override
  String get giftSettingsCopy => 'Kopiuj';

  @override
  String get giftSettingsCopied => 'Skopiowano';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Zakupiono $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Zrealizowano $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Odebrane przez $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Ten prezent został odebrany';

  @override
  String get giftSettingsRedeemForYourself => 'Odbierz dla siebie';

  @override
  String get giftSettingsShareWithFriend => 'Udostępnij znajomemu';

  @override
  String get premiumPlutoniumTagline =>
      'Odblokuj wyższe limity i ekskluzywne funkcje, wspierając jednocześnie niezależną platformę komunikacyjną.';

  @override
  String get premiumPurchaseMode => 'Tryb zakupu';

  @override
  String get premiumForMe => 'Dla mnie';

  @override
  String get premiumAsAGift => 'Jako prezent';

  @override
  String get premiumMonthly => 'Miesięcznie';

  @override
  String get premiumYearly => 'Rocznie';

  @override
  String get premiumPerMonth => 'miesięcznie';

  @override
  String get premiumPerYear => 'rocznie';

  @override
  String get premiumOneTimePurchase => 'zakup jednorazowy';

  @override
  String get premiumSave17 => 'Oszczędź 17%';

  @override
  String get premiumUpgradeNow => 'Uaktualnij teraz';

  @override
  String get premiumBuyGift => 'Kup prezent';

  @override
  String get premiumOneYearGift => 'Prezent na 1 rok';

  @override
  String get premiumOneMonthGift => 'Prezent: 1 miesiąc';

  @override
  String get premiumScrollPrompt =>
      'Przewiń w dół, aby zobaczyć wszystkie korzyści związane z Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Darmowa vs Plutonium';

  @override
  String get premiumFreeColumn => 'Bezpłatnie';

  @override
  String get premiumGiftSectionTitle => 'Podaruj Plutonium';

  @override
  String get premiumGiftSectionDescription =>
      'Podziel się doświadczeniem Plutonium ze znajomymi, kupując subskrypcję w prezencie.';

  @override
  String get premiumGiftBannerOne => 'Czeka na Ciebie nowy kod podarunkowy!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Masz $count nowych kodów podarunkowych czekających na Ciebie!';
  }

  @override
  String get premiumViewGifts => 'Wyświetl prezenty';

  @override
  String get premiumReadyToUpgrade => 'Chcesz ulepszyć?';

  @override
  String get premiumReadyToBuyGift => 'Chcesz kupić prezent?';

  @override
  String get premiumManageSubscription => 'Zarządzaj subskrypcją';

  @override
  String get premiumRedeemGiftCode => 'Wykorzystaj kod podarunkowy';

  @override
  String get premiumGiftBadge => 'Prezent';

  @override
  String get premiumCancelSubscriptionTitle => 'Anulować subskrypcję?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Zachowasz korzyści do następnej daty odnowienia. Potem masz 3-dniowy okres karencji na ponowne wykupienie subskrypcji i zachowanie historii subskrypcji.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Anuluj subskrypcję';

  @override
  String get premiumPurchaseHistoryTitle => 'Historia zakupów';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Twoje ostatnie faktury. Aby zmienić metodę płatności dla swojej subskrypcji, dodaj lub wybierz jedną w portalu rozliczeniowym i ustaw ją jako domyślną.';

  @override
  String get premiumManagePaymentMethods => 'Zarządzaj metodami płatności';

  @override
  String get premiumSelfServeRefundButton => 'Zwróć najnowszy zakup';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Kupując, akceptujesz <terms>Warunki korzystania z usługi</terms> i <privacy>Politykę prywatności</privacy>.',
      'terms':
          'Kupując, akceptujesz <terms>Warunki korzystania z usługi</terms>.',
      'other': 'Kupując, akceptujesz <privacy>Politykę prywatności</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Dokonując zakupu, zaakceptowano <terms>Warunki korzystania z usługi</terms> i <privacy>Politykę prywatności</privacy>.',
      'terms':
          'Dokonując zakupu, zaakceptowano <terms>Warunki korzystania z usługi</terms>.',
      'other':
          'Dokonując zakupu, zaakceptowano <privacy>Politykę prywatności</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Warunki korzystania z usługi</terms> i <privacy>Polityka prywatności</privacy>',
      'terms': '<terms>Warunki korzystania z usługi</terms>',
      'other': '<privacy>Polityka prywatności</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Aktywne do $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Anulowanie';

  @override
  String premiumCancelsOn(String date) {
    return 'Anulowanie nastąpi $date. Korzyści pozostaną aktywne do tego czasu.';
  }

  @override
  String get premiumReactivateSubscription => 'Reaktywuj';

  @override
  String premiumGiftedUntil(String date) {
    return 'Prezent do $date. Nie odnawia się automatycznie.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Czas podarunku się zakończył. Zasubskrybuj, aby zachować Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Zostaniesz obciążony teraz. Twój pozostały czas prezentu zostanie dodany po okresie płatnym, więc nic się nie zmarnuje.';

  @override
  String get premiumComparisonFeatureColumn => 'Funkcja';

  @override
  String get premiumDisclaimerRefund =>
      'Zwrot środków możliwy w ciągu 3 dni od płatności, raz na 30 dni. Zwrot środków za subskrypcję powoduje jej anulowanie. Kupujący z UE/EOG zrzekają się 14-dniowego prawa do odstąpienia od umowy przy kasie, aby uzyskać natychmiastowy dostęp do treści. Użyj przycisku zwrotu środków w aplikacji zamiast obciążenia zwrotnego. Obciążenia zwrotne mogą trwale ograniczyć dostęp do konta. Stripe bezpiecznie obsługuje płatności. Nigdy nie widzimy pełnego numeru Twojej karty.';

  @override
  String get premiumTermsOfService => 'Warunki korzystania z usługi';

  @override
  String get premiumPrivacyPolicy => 'Polityka prywatności';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Nie udało się rozpocząć płatności';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Coś poszło nie tak podczas rozpoczynania płatności. Spróbuj ponownie za chwilę.';

  @override
  String get premiumPlanUnavailable =>
      'Ten plan jest niedostępny. Skontaktuj się z pomocą techniczną.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Ten plan jest niedostępny. Skontaktuj się z administratorami tej instancji.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Ceny w tej wersji aplikacji są nieco wyższe, ponieważ $percent każdej płatności pokrywa koszty jej dystrybucji.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Dokończ płatność';

  @override
  String get premiumCompletePaymentBody =>
      'Teraz nastąpi przekierowanie do Stripe w celu dokończenia płatności. Po zakończeniu wróć do Fluxer.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Wybierz metodę płatności';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Zapłać przez Pix automatyczny, aby autoryzować cykliczne obciążenia bezpośrednio z Twojego brazylijskiego banku. Możesz też wybrać płatność kartą, aby wprowadzić dane karty kredytowej na następnym ekranie Stripe.';

  @override
  String get premiumUsePix => 'Użyj Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Zapłać za pomocą UPI, aby skonfigurować zgodny z RBI e-mandat ze swojego indyjskiego banku. Możesz też wybrać opcję użyj karty, aby wprowadzić dane karty kredytowej na następnym ekranie Stripe.';

  @override
  String get premiumUseUpi => 'Użyj UPI';

  @override
  String get premiumUseCard => 'Użyj karty';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Nie udało się otworzyć portalu płatności';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Coś poszło nie tak podczas otwierania portalu płatności. Spróbuj ponownie za chwilę.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Masz już Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary zapewnia już stały dostęp, więc subskrypcja cykliczna nie jest potrzebna. Nadal możesz kupować prezenty dla innych.';

  @override
  String get premiumExistingSubscriptionTitle => 'Subskrypcja już istnieje';

  @override
  String get premiumExistingSubscriptionBody =>
      'Znaleźliśmy istniejącą subskrypcję Fluxer Plutonium dla tego konta. Zarządzaj nią w bezpiecznym portalu płatności, aby zaktualizować dane płatności lub sprawdzić status odnowienia. Jeśli właśnie zapłaciłeś, odczekaj minutę i otwórz tę stronę ponownie.';

  @override
  String get premiumPurchasesDisabledTitle => 'Zakupy niedostępne';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Zakupy są wyłączone dla tego konta. Skontaktuj się z $supportEmail, jeśli uważasz, że to błąd.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Zakupy są wyłączone dla tego konta. Skontaktuj się z administratorami tej instancji, jeśli uważasz, że to błąd.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Odbierz swoje konto, aby kupić Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Musisz zweryfikować swój adres e-mail, zanim będziesz mógł kupić Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'Społeczności';

  @override
  String get premiumPerkMessageCharacterLimit => 'Limit znaków w wiadomości';

  @override
  String get premiumPerkBookmarkedMessages => 'Wiadomości w zakładkach';

  @override
  String get premiumPerkFileUploadSize => 'Rozmiar przesyłanego pliku';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Używaj animowanych emoji';

  @override
  String get premiumPerkVideoQuality => 'Jakość wideo';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Animowane awatary i banery profilowe';

  @override
  String get premiumPerkEarlyAccess => 'Wczesny dostęp do nowych funkcji';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Do 4K/60 kl./s';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly lub $yearly';
  }

  @override
  String get storePlutoniumMonthSuffix => '/mies.';

  @override
  String get storePlutoniumYearSuffix => '/rok';

  @override
  String get storePlutoniumPriceOr => 'lub';

  @override
  String get storePlutoniumEmojiTitle => 'Twoje emoji, wszędzie';

  @override
  String get storePlutoniumEmojiBody =>
      'Dodaj własne emoji i naklejki ze wszystkich swoich społeczności do każdego czatu i społeczności, w których jesteś.';

  @override
  String get storePlutoniumProfileTitle => 'Profil, który się wyróżnia';

  @override
  String get storePlutoniumProfileBody =>
      'Zdobądź animowany awatar i baner, odznakę subskrybenta, wybrany czterocyfrowy tag po nazwie użytkownika* oraz osobny profil dla każdej społeczności.';

  @override
  String get storePlutoniumFilesTitle => 'Wysyłaj pliki do 500 MB';

  @override
  String get storePlutoniumFilesBody =>
      'Udostępniaj pełnowymiarowe filmy i duże pliki bez ich wcześniejszego zmniejszania. Darmowe konta mogą wysyłać do 25 MB.';

  @override
  String get storePlutoniumStreamTitle => 'Strumieniuj w 4K przy 60 FPS';

  @override
  String get storePlutoniumStreamBody =>
      'Udostępniaj swój ekran lub kamerę w jakości do 4K przy 60 klatkach na sekundę. Darmowe konta streamują w jakości do 720p przy 30.';

  @override
  String get storePlutoniumStreamTitleIos => 'Streamuj w wyższej jakości';

  @override
  String get storePlutoniumStreamBodyIos =>
      'Udostępniaj swój ekran lub kamerę w jakości do 1080p przy 60 klatkach na sekundę w aplikacji i do 4K przy 60 w aplikacji na komputer. Darmowe konta streamują w jakości do 720p przy 30.';

  @override
  String get storePlutoniumManageHeading => 'Twoja subskrypcja';

  @override
  String get storePlutoniumCompareTitle => 'Porównaj plan darmowy i Plutonium';

  @override
  String get storePlutoniumCompareMobileNote =>
      'Nie wszystkie z tych funkcji są dostępne w aplikacji mobilnej. Niektóre są dostępne tylko na komputerze.';

  @override
  String get storePlutoniumNotAvailable => 'Niedostępne';

  @override
  String get storePlutoniumAvailable => 'Dostępne';

  @override
  String get storePlutoniumCompareTag =>
      'Wybierz 4-cyfrowy numer po swojej nazwie użytkownika*';

  @override
  String get storePlutoniumCompareProfile =>
      'Osobny profil dla każdej społeczności';

  @override
  String get storePlutoniumCompareBadge =>
      'Odznaka subskrybenta na Twoim profilu';

  @override
  String get storePlutoniumCompareBackgrounds => 'Zapisane tła rozmów wideo';

  @override
  String get storePlutoniumCompareCommunities =>
      'Społeczności, do których możesz dołączyć';

  @override
  String get storePlutoniumCompareCharacters => 'Znaki w jednej wiadomości';

  @override
  String get storePlutoniumCompareBookmarks =>
      'Wiadomości, które możesz dodać do zakładek';

  @override
  String get storePlutoniumCompareUpload =>
      'Największy plik, jaki możesz przesłać';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'Elementy multimedialne, które możesz zapisać na później';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Używaj animowanych emoji w wiadomościach';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Używaj niestandardowych emoji i naklejek w każdej społeczności';

  @override
  String get storePlutoniumCompareVideo =>
      'Jakość połączeń wideo i udostępniania ekranu';

  @override
  String get storePlutoniumCompareAvatar => 'Animowany awatar i baner profilu';

  @override
  String get storePlutoniumCompareEarlyAccess =>
      'Wczesny dostęp do nowych funkcji';

  @override
  String get storePlutoniumCompareThemes =>
      'Niestandardowe motywy dla aplikacji';

  @override
  String get storePlutoniumVideoFree => 'Do 720p przy 30 kl./s';

  @override
  String get storePlutoniumVideoPlutonium => 'Do 4K przy 60 kl./s';

  @override
  String get storePlutoniumVideoPlutoniumIos =>
      'Do 1080p przy 60 FPS w aplikacji, do 4K przy 60 FPS na komputerze';

  @override
  String get storePlutoniumTagFootnote =>
      'Możesz wybrać tylko taki tag, którego nie ma już nikt inny z tą samą nazwą użytkownika. Nazwy użytkownika nie rozróżniają wielkości liter, więc Mina#4821 i mina#4821 są traktowane jako takie same. Tag #0000 jest zarezerwowany dla członków Fluxer Visionary.';

  @override
  String get storePlutoniumTagFootnoteIos =>
      'Możesz wybrać tylko tag, którego nie ma jeszcze nikt inny z tą samą nazwą użytkownika. Wielkość liter w nazwach użytkowników nie ma znaczenia, więc Mina#4821 i mina#4821 są traktowane jako ta sama nazwa.';

  @override
  String get storePlutoniumLearnVisionary => 'Dowiedz się więcej o Visionary.';

  @override
  String get storePlutoniumDonatePrompt =>
      'Chcesz po prostu wesprzeć rozwój Fluxera jako projektu open source? ';

  @override
  String get storePlutoniumDonateLink => 'Zamiast tego przekaż darowiznę.';

  @override
  String get storePlutoniumHighlightsLead =>
      'Subskrypcja finansuje Fluxera i odblokowuje';

  @override
  String get storePlutoniumHighlightEmoji =>
      'Niestandardowe emoji i naklejki na każdym czacie';

  @override
  String get storePlutoniumHighlightProfile =>
      'Animowany profil, odznaka i wybrany 4-cyfrowy numer';

  @override
  String get storePlutoniumHighlightFiles => 'Przesyłanie plików do 500 MB';

  @override
  String get storePlutoniumHighlightMessages =>
      'Wysyłaj wiadomości do 4000 znaków';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Osobny profil dla każdej społeczności';

  @override
  String get storePlutoniumHighlightsMore => 'I więcej';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Odnawia się automatycznie przez Google Play, dopóki nie anulujesz.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Automatycznie odnawia się przez App Store, dopóki nie anulujesz.';

  @override
  String get storePlutoniumAppleEula =>
      'Standardowe warunki użytkowania Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Przywróć zakupy';

  @override
  String get storePlutoniumRestoreDone =>
      'Twoja subskrypcja Plutonium została przywrócona.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Dla tego Apple Account nie ma subskrypcji Plutonium do przywrócenia.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Nie udało się przywrócić zakupów. Spróbuj ponownie za chwilę.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Masz już subskrypcję Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account na tym urządzeniu już opłaca Plutonium na innym koncie Fluxer.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Nie dodano Plutonium';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store potwierdził Twój zakup, ale nie udało się dodać Plutonium do tego konta. Stuknij „Przywróć zakupy”, aby spróbować ponownie, lub skontaktuj się z pomocą techniczną, jeśli nadal nie działa.';

  @override
  String storePlutoniumSavePercent(int percent) {
    return 'Oszczędź $percent%';
  }

  @override
  String get storePlutoniumWaiting =>
      'Zakup otrzymany. Plutonium pojawi się tutaj po aktywacji.';

  @override
  String get storePlutoniumApprovalPending =>
      'Twój zakup czeka na zatwierdzenie. Plutonium zostanie dodane do Twojego konta po zatwierdzeniu.';

  @override
  String get storePlutoniumLoadFailed =>
      'Nie udało się wczytać planów Plutonium. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get storePlutoniumRetry => 'Spróbuj ponownie';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary już zawiera stały dostęp, więc cykliczna subskrypcja nie jest potrzebna.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Panel prywatności';

  @override
  String get userSettingsNavAuthorizedApps => 'Autoryzowane aplikacje';

  @override
  String get userSettingsNavBlockedUsers => 'Zablokowani użytkownicy';

  @override
  String get userSettingsNavLinkedDevices => 'Połączone urządzenia';

  @override
  String get userSettingsNavConnections => 'Połączenia';

  @override
  String get userSettingsNavLookAndFeel => 'Wygląd';

  @override
  String get userSettingsNavAccessibility => 'Dostępność';

  @override
  String get userSettingsNavChat => 'Czat';

  @override
  String get userSettingsNavAudioAndVideo => 'Dźwięk i wideo';

  @override
  String get userSettingsNavShortcuts => 'Skróty klawiszowe';

  @override
  String get audioAndVideoAudioSectionTitle => 'Dźwięk';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Skonfiguruj mikrofon, głośniki i przetwarzanie głosu.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Wideo';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Skonfiguruj jakość swojej kamery i udostępniania ekranu.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Zachowanie podczas rozmowy';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Kontroluj monity potwierdzenia podczas rozmów głosowych i wideo.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Urządzenie wejściowe';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Urządzenie wyjściowe';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'Domyślne';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Użyj głośnika';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Gdy wyłączone, dźwięk odtwarzany jest przez słuchawkę lub podłączone słuchawki.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Głośność wejścia';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Głośność wyjściowa';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Przetwarzanie głosu';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Wyrazisty głos';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Zalecane. Oczyszcza dźwięk z mikrofonu, aby mowa była wyraźna.';

  @override
  String get audioAndVideoDirectInputLabel => 'Bezpośrednie wejście';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Wysyła dźwięk bez zmian. Najlepiej, jeśli używasz zewnętrznego oprogramowania audio.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Niestandardowe';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Dostosuj samodzielnie każde ustawienie: redukcję szumów, tłumienie echa i wzmocnienie.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Tłumienie szumów';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Brak';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Redukcja echa';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Automatyczna regulacja wzmocnienia';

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
  String get audioAndVideoMicTestSectionTitle => 'Test mikrofonu';

  @override
  String get audioAndVideoMicTestStartLabel => 'Rozpocznij test mikrofonu';

  @override
  String get audioAndVideoMicTestStopLabel => 'Zatrzymaj test mikrofonu';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Odbij obraz z kamery';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Jakość obrazu z kamery';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Jakość udostępniania ekranu';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Liczba klatek na sekundę';

  @override
  String get audioAndVideoFrameRate15Label => '15 kl./s';

  @override
  String get audioAndVideoFrameRate30Label => '30 kl./s';

  @override
  String get audioAndVideoFrameRate60Label => '60 kl./s';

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
      'Nie pytaj przy ukrywaniu mojej kamery';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Nie pytaj przy ukrywaniu mojego udostępniania ekranu';

  @override
  String get userSettingsNavNotifications => 'Powiadomienia';

  @override
  String get notificationsGeneralSectionTitle => 'Ogólne';

  @override
  String get notificationsEnableNotificationsLabel => 'Włącz powiadomienia';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Otrzymuj powiadomienia o nowych wiadomościach. Może być konieczne włączenie powiadomień dla aplikacji $productName w ustawieniach urządzenia. Aby uzyskać kontrolę nad powiadomieniami dla poszczególnych kanałów/społeczności, otwórz ustawienia powiadomień z menu społeczności.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Włącz powiadomienia na komputerze';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Korzysta z centrum powiadomień systemu operacyjnego. Aby dostosować powiadomienia dla konkretnego kanału lub społeczności, kliknij prawym przyciskiem myszy ikonę społeczności i otwórz ustawienia powiadomień.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Czas bezczynności przed powiadomieniami push';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName zapobiega wysyłaniu powiadomień push na urządzenia mobilne, gdy pracujesz na komputerze. Wybierz, jak długo musisz być nieaktywny na komputerze, zanim zaczniesz otrzymywać powiadomienia push.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minuta';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minuty';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Preferencje wzmianek';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Preferencje wzmianek w odpowiedziach';

  @override
  String get notificationsMentionNoPreferenceName => 'Bez preferencji';

  @override
  String get notificationsMentionNoPreferenceDescription =>
      'Uszanuj intencje nadawcy, bez ostrzeżenia, gdy włączy lub wyłączy wzmiankę @';

  @override
  String get notificationsMentionPreferMentionName => 'Preferuj wzmianki';

  @override
  String get notificationsMentionPreferMentionDescription =>
      'Domyślnie dodawaj wzmiankę o Tobie do odpowiedzi i ostrzegaj nadawcę, jeśli ją wyłączy';

  @override
  String get notificationsMentionPreferNoMentionName =>
      'Preferuj brak wzmianek';

  @override
  String get notificationsMentionPreferNoMentionDescription =>
      'Domyślnie pomijaj wzmiankę o Tobie w odpowiedziach i ostrzegaj nadawcę, jeśli ją włączy';

  @override
  String get notificationsTtsSectionTitle =>
      'Powiadomienia odczytywane na głos';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Włącz odtwarzanie mowy /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Pozwól /tts odczytać wiadomość na głos. Wyłączenie tego ustawienia sprawi, że polecenia będą wyświetlane jako zwykły tekst.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Dostosuj szybkość odtwarzania w ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Dostępność';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Automatyczne czytanie wiadomości';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Konwertuje przychodzące treści na mowę, niezależnie od tego, czy pochodzą z /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Wszystkie kanały';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Niech każda przychodząca wiadomość będzie odczytywana na głos, niezależnie od otwartego kanału.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Tylko aktywny kanał';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Odczytuje tylko wiadomości w przeglądanym kanale. Po przejściu do innego kanału odczytywanie również się na niego przełącza.';

  @override
  String get notificationsTtsModeNeverName => 'Nigdy automatycznie';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Pozostań w trybie cichym, chyba że ktoś ręcznie uruchomi /tts.';

  @override
  String get notificationsTtsModeAriaLabel =>
      'Czytaj wszystkie wiadomości na głos';

  @override
  String get notificationsSoundsSectionTitle => 'Dźwięki';

  @override
  String get notificationsMasterVolumeLabel => 'Głośność główna';

  @override
  String get notificationsMasterVolumeDescription =>
      'Ustawia głośność wszystkich efektów dźwiękowych. Indywidualne ustawienia dźwięków mają pierwszeństwo.';

  @override
  String get notificationsResetToDefaultVolume => 'Przywróć domyślną głośność';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Wyłącz wszystkie dźwięki powiadomień';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Twoje dotychczasowe ustawienia dźwięków powiadomień zostaną zachowane.';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Pokaż więcej efektów dźwiękowych';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Pokaż mniej efektów dźwiękowych';

  @override
  String get notificationsPreviewSound => 'Podgląd dźwięku';

  @override
  String get notificationsPerSoundVolumeTitle =>
      'Głośność poszczególnych dźwięków';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Ustaw niestandardową głośność dla poszczególnych dźwięków. Dźwięki bez indywidualnych ustawień będą odtwarzane z głośnością główną.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Aktywne niestandardowe ustawienia głośności dźwięków: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Zgodnie z ustawieniami głównymi • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Zresetuj $label do głośności głównej';
  }

  @override
  String get notificationsResetAllOverrides => 'Zresetuj wszystkie zmiany';

  @override
  String notificationsMuteSound(String label) {
    return 'Wyłącz dźwięk powiadomienia $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Włącz dźwięk: $label';
  }

  @override
  String get notificationsSoundMessage =>
      'Powiadomienia o wiadomościach społeczności';

  @override
  String get notificationsSoundDirectMessage =>
      'Powiadomienia o wiadomościach prywatnych';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Powiadomienia o wiadomościach z bieżącego kanału';

  @override
  String get notificationsSoundMute => 'Wyciszenie mikrofonu';

  @override
  String get notificationsSoundUnmute => 'Włączenie mikrofonu';

  @override
  String get notificationsSoundDeaf => 'Wyłączenie dźwięku';

  @override
  String get notificationsSoundUndeaf => 'Włączenie dźwięku';

  @override
  String get notificationsSoundUserJoin => 'Użytkownik dołącza do kanału';

  @override
  String get notificationsSoundUserLeave => 'Użytkownik opuszcza kanał';

  @override
  String get notificationsSoundUserMove => 'Użytkownik przeniósł kanał';

  @override
  String get notificationsSoundViewerJoin => 'Widz dołącza do transmisji';

  @override
  String get notificationsSoundViewerLeave => 'Widz opuszcza transmisję';

  @override
  String get notificationsSoundVoiceDisconnect => 'Rozmowa głosowa rozłączona';

  @override
  String get notificationsSoundIncomingRing => 'Połączenie przychodzące';

  @override
  String get notificationsSoundCameraOn => 'Kamera włączona';

  @override
  String get notificationsSoundCameraOff => 'Kamera wyłączona';

  @override
  String get notificationsSoundScreenShareStart =>
      'Rozpoczęcie udostępniania ekranu';

  @override
  String get notificationsSoundScreenShareStop =>
      'Zatrzymanie udostępniania ekranu';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Nie udało się zaktualizować limitu czasu powiadomień push. Spróbuj ponownie.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Nie udało się zaktualizować preferencji wzmianek. Spróbuj ponownie.';

  @override
  String get notificationsPermissionDeniedTitle => 'Powiadomienia zablokowane';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Nie udało się włączyć powiadomień. Aby kontynuować, zezwól na uprawnienia do powiadomień.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Dostawca push';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Dystrybutor';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Nie wybrano';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Wybierz dystrybutora';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Zmień dystrybutora push';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Brama';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow this app to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Przekaźnik Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'W użyciu';

  @override
  String get notificationsPushDeliveryRelayOff => 'Wyłączone';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Nieużywany';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Przekaźnik powiadomień push';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider dostarcza powiadomienia push tylko przez własną usługę, więc powiadomienia dla tego urządzenia przechodzą przez przekaźnik Fluxera.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Używaj przekaźnika push Fluxera';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Wyłączenie tej opcji usuwa rejestrację push tego urządzenia, więc przestanie ono otrzymywać powiadomienia push.';

  @override
  String get pushRelayConsentTitle => 'Przekaźnik powiadomień push';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider dostarcza powiadomienia push tylko przez własną usługę, więc powiadomienia dla tego urządzenia przechodzą przez przekaźnik Fluxera.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Zaakceptuj ';

  @override
  String get pushRelayConsentNoticeLink =>
      'informację o prywatności przekaźnika push';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ', aby włączyć powiadomienia push na tym urządzeniu. Wystarczy zaakceptować raz na urządzenie.';

  @override
  String get pushRelayConsentAgree => 'Zaakceptuj i kontynuuj';

  @override
  String get pushRelayConsentDecline => 'Nie teraz';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Język i czas';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Język interfejsu';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Wybierz język używany w całej aplikacji';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Format godziny';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Wybierz sposób wyświetlania godzin w aplikacji';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Wybór formatu godziny';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automatycznie';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-godzinny';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-godzinny';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Czas według języka aplikacji: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Czas według ustawień systemu: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Użyj ustawień regionalnych systemu dla formatu godziny';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Nie udało się zaktualizować formatu czasu';

  @override
  String get userSettingsNavDefaultApps => 'Domyślne aplikacje';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Przeglądarka internetowa';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Wybierz przeglądarkę, która będzie otwierać linki po ich kliknięciu.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Jeśli aplikacja jest zainstalowana dla danej witryny, linki będą najpierw otwierane w tej aplikacji.';

  @override
  String get defaultAppsWebBrowserInApp => 'Przeglądarka w aplikacji';

  @override
  String get defaultAppsWebBrowserExternal => 'Przeglądarka zewnętrzna';

  @override
  String get userSettingsNavAppIcon => 'Ikona aplikacji';

  @override
  String get appIconSectionTitle => 'Ikona aplikacji';

  @override
  String get appIconSectionDescription =>
      'Wybierz ikonę, która pojawi się na ekranie głównym.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Wybierz ikonę wyświetlaną na ekranie głównym. Zmiana ikony powoduje ponowne uruchomienie aplikacji.';

  @override
  String get appIconAndroidChangeTitle => 'Zmienić ikonę aplikacji?';

  @override
  String appIconAndroidChangeDescription(String productName) {
    return '$productName will restart to apply the new home screen icon.';
  }

  @override
  String get appIconAndroidChangeConfirm => 'Zmień ikonę';

  @override
  String get appIconOptionDefault => 'Domyślna';

  @override
  String get appIconOptionStarfield => 'Pole gwiazd';

  @override
  String get appIconOptionSweden => 'Szwecja';

  @override
  String get appIconOptionGreyscale => 'Odcienie szarości';

  @override
  String get appIconOptionRainbow => 'Tęcza';

  @override
  String get appIconOptionWaves => 'Fale';

  @override
  String get appIconOptionChromaticAberration => 'Aberracja chromatyczna';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalistyczna';

  @override
  String get appIconOptionGreyscaleBrutalist =>
      'Brutalistyczna w odcieniach szarości';

  @override
  String get appIconUnsupported =>
      'Zmiana ikony aplikacji nie jest dostępna na tym urządzeniu.';

  @override
  String get userSettingsNavAdvanced => 'Zaawansowane';

  @override
  String get advancedPerformanceReportingTitle => 'Raportowanie wydajności';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Share crash and performance data to help fix bugs in this app. This is off by default.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Wysyłaj raporty o awariach i wydajności';

  @override
  String get advancedCrashReportingDescription =>
      'Reports go to the error tracker this build was set up with, even when you\'re signed in to another instance. They\'re linked to a random ID for this install and don\'t include your account ID, instance names or message content.';

  @override
  String get observabilityReportingConsentTitle => 'Pomóż naprawiać awarie';

  @override
  String get observabilityReportingConsentSubtitle =>
      'The app closed unexpectedly. Sending a crash report helps us find and fix the problem faster.';

  @override
  String get observabilityReportingConsentBody =>
      'Reports include crash logs, errors, performance data, network request timings and the screens and taps that led up to a problem, linked to a random ID for this install. They never include message content, and they go only to the error tracker this build was set up with. You can turn this off at any time.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Aby włączyć to później, otwórz Ustawienia → Zaawansowane → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Wysyłaj raporty o awariach';

  @override
  String get observabilityReportingConsentDecline => 'Nie pytaj ponownie';

  @override
  String get observabilityReportingConsentNotNow => 'Nie teraz';

  @override
  String get advancedSettingsConfigure => 'Skonfiguruj';

  @override
  String get advancedSettingsCategoryPrivacy => 'Prywatność';

  @override
  String get advancedSettingsCategoryAppearance => 'Wygląd';

  @override
  String get advancedSettingsCategoryAccessibility => 'Dostępność';

  @override
  String get advancedSettingsCategoryChat => 'Czat';

  @override
  String get advancedSettingsCategoryMedia => 'Multimedia';

  @override
  String get advancedSettingsCategoryVoice => 'Głos';

  @override
  String get advancedSettingsCategoryDeveloper => 'Deweloper';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Włącz zaznaczanie tekstu';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Zezwól na zaznaczanie tekstu w aplikacji';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Włącz miniatury wideo podczas przewijania';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Miniatura lub klatka wideo podczas przewijania';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Informacje zwrotne';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Informacja zwrotna wibracyjna dla stuknięć i akcji. Nie będzie synchronizowana między urządzeniami.';

  @override
  String get advancedSettingShowNekoLabel => 'Pokaż Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Kociak Neko goniący Twój kursor';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Pokaż Neko przy wprowadzaniu tekstu na czacie';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Animacja przybliżenia';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Przybliż logo, gdy opuszczasz ekran powitalny';

  @override
  String get advancedSettingSplashQuotesLabel => 'Cytaty na ekranie powitalnym';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Pokazuj losowy cytat na ekranie powitalnym. Nie synchronizuje się między urządzeniami.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Podpowiedzi klawiaturowe';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Wskazówki dotyczące skrótów klawiszowych w dymkach';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Włącz ulubione';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Pokaż ulubione w całej aplikacji';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Zachowanie podczas dołączania do kanału głosowego';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Potwierdzenie lub dwukrotne kliknięcie przy dołączaniu do kanałów głosowych społeczności';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Wymagaj dwukrotnego kliknięcia, aby dołączyć do kanałów głosowych';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Pytaj o potwierdzenie przed dołączeniem do kanałów głosowych';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Automatycznie wysyłaj GIF-y po wybraniu';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Automatyczne wysyłanie GIF-ów z panelu wyboru bez potwierdzenia';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'Zapisuj ulubione GIF-y jako zapisane multimedia';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'Wybierz sposób przechowywania ulubionych GIF-ów oznaczonych gwiazdką';

  @override
  String get advancedSettingMediaButtonsLabel => 'Przyciski multimediów';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Dostosuj, które przyciski i wskaźniki mają być wyświetlane na załącznikach multimedialnych i osadzonych treściach';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Prześlij załączniki przed wysłaniem wiadomości';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Rozpocznij przesyłanie załączników natychmiast po dodaniu ich do pola wiadomości';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Usuwaj parametry śledzenia z adresów URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Automatycznie usuwaj parametry śledzenia z adresów URL w wysyłanych wiadomościach';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Zawsze ufaj linkom zewnętrznym';

  @override
  String get advancedSettingSearchEnginesLabel => 'Wyszukiwarki';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Skonfiguruj wyszukiwarki używane do wyszukiwania zaznaczonego tekstu';

  @override
  String get advancedSettingTranslatorsLabel => 'Translatory';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Skonfiguruj dostawców tłumaczeń używanych do tłumaczenia wybranego tekstu';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Wyszukiwanie obrazem';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Dostawcy wyszukiwania obrazem';

  @override
  String get advancedSettingMessageActionBarLabel => 'Pasek akcji wiadomości';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Dostosuj pasek akcji, który pojawia się po najechaniu kursorem na wiadomości';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Autouzupełnianie wyrażeń';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Wybierz, co ma się wyświetlać po wpisaniu dwukropka w polu wiadomości';

  @override
  String get advancedSettingInputButtonsLabel =>
      'Przyciski wprowadzania wiadomości';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Wybierz, które przyciski mają być wyświetlane w polu wprowadzania wiadomości';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Przewiń na dół po wysłaniu wiadomości';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Wybierz sposób przewijania czatu po wysłaniu wiadomości';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Pomiń potwierdzenie „Oznacz wszystkie jako przeczytane”';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Oznacz wszystkie nieprzeczytane kanały w skrzynce odbiorczej jako przeczytane natychmiast, bez pytania o potwierdzenie';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Domyślnie ukrywaj wyciszone kanały';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Ukrywaj wyciszone kanały na paskach bocznych społeczności';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Pokaż wskaźnik GIF-ów';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Pokaż wskaźnik wygaśnięcia załącznika';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Pokaż przycisk usuwania';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Pokaż przycisk pobierania';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Pokaż przycisk ulubionych';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Pokaż przycisk ukrywania osadzonych treści';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Pokaż pasek akcji wiadomości';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Pokaż tylko przycisk \"Więcej\"';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Pokaż szybkie reakcje';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Włącz rozwijanie klawiszem Shift';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Pokaż domyślne emoji w autouzupełnianiu wyrażeń';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Pokaż niestandardowe emoji w autouzupełnianiu wyrażeń';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Pokaż naklejki w autouzupełnianiu wyrażeń';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'Pokaż zapisane multimedia w autouzupełnianiu wyrażeń';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Pokaż przycisk GIF-ów';

  @override
  String get advancedSettingShowMediaButtonLabel =>
      'Pokaż przycisk multimediów';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Pokaż przycisk naklejek';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Pokaż przycisk emoji';

  @override
  String get advancedSettingShowSendButtonLabel => 'Pokaż przycisk wysyłania';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Pokaż alerty o nowych urządzeniach';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Pytaj o nowe urządzenia audio';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Sterowanie głośnością połączenia';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Pokaż suwaki głośności uczestników dla poszczególnych urządzeń w menu głosowych';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Zachowanie podglądu udostępniania ekranu';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Zachowanie podglądu, odłączanego okna i miniatury transmisji';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Kodek udostępniania ekranu';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Kodek wideo do udostępniania ekranu';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automatycznie (zalecane)';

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
      'Wstrzymaj podgląd udostępniania ekranu w tle';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Ukryj miniaturę podglądu mojej transmisji';

  @override
  String get advancedSettingDeveloperModeLabel => 'Włącz tryb programisty';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Włącz tryb programisty';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'Domyślna wyszukiwarka';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Wybierz domyślną wyszukiwarkę używaną podczas wyszukiwania zaznaczonego tekstu.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Wbudowane wyszukiwarki';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Włącz lub wyłącz wbudowane wyszukiwarki. Włączone wyszukiwarki pojawią się w menu kontekstowym wiadomości po zaznaczeniu tekstu.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'Własne wyszukiwarki';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Dodaj własne wyszukiwarki z niestandardowym wzorcem adresu URL. Użyj „$query” jako symbolu zastępczego dla tekstu wyszukiwania.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Dodaj wyszukiwarkę';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Włącz co najmniej jedną wyszukiwarkę poniżej.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Usuń wyszukiwarkę';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Domyślny translator';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Wybierz domyślny translator do tłumaczenia zaznaczonego tekstu.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Wbudowane translatory';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Włącz lub wyłącz wbudowane translatory. Włączone translatory pojawią się w menu kontekstowym wiadomości po zaznaczeniu tekstu.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Własne translatory';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Dodaj własne tłumaczenia za pomocą niestandardowego wzorca adresu URL. Użyj `$query` jako symbolu zastępczego dla tekstu do przetłumaczenia.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Dodaj translator';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Włącz co najmniej jeden translator poniżej.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Usuń translator';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Domyślne wyszukiwanie obrazem';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Wybierz domyślną usługę wyszukiwania obrazem, która będzie używana podczas wyszukiwania obrazu.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Wbudowane wyszukiwanie obrazem';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Włącz lub wyłącz wbudowanych dostawców wyszukiwania obrazem. Włączeni dostawcy pojawiają się w opcjach obrazów.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Własne wyszukiwanie obrazem';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Dodaj własnych dostawców wyszukiwania obrazem wstecz z niestandardowym wzorcem adresu URL. Użyj `$url` jako symbolu zastępczego dla adresu URL obrazu.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Dodaj wyszukiwanie obrazem';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Szukaj w $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Przetłumacz w $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Włącz co najmniej jednego z poniższych dostawców wyszukiwania obrazem.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Usuń wyszukiwanie obrazem';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Dodaj wyszukiwarkę';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Edytuj wyszukiwarkę';

  @override
  String get advancedSettingAddTranslatorTitle => 'Dodaj dostawcę tłumaczeń';

  @override
  String get advancedSettingEditTranslatorTitle => 'Edytuj dostawcę tłumaczeń';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Dodaj wyszukiwarkę do wyszukiwania obrazem';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Edytuj wyszukiwarkę obrazem';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Nazwa';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Wzorzec adresu URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Moja wyszukiwarka';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Mój translator';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Moje wyszukiwanie obrazem';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Użyj „$query”, gdzie powinna zostać wstawiona wyszukiwana fraza.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Użyj „$query”, aby wstawić tekst do przetłumaczenia.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Użyj „$url”, aby wstawić adres URL obrazu.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired =>
      'Nazwa jest wymagana.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Wymagany jest wzorzec adresu URL.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Wzorzec adresu URL musi zawierać symbol zastępczy „$query”.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Wzorzec adresu URL musi zawierać parametr „$url”.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Wzorzec adresu URL musi być prawidłowym adresem URL.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Dodaj';

  @override
  String get advancedSettingEditSearchProviderAction => 'Edytuj';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Usuń';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Czy na pewno chcesz usunąć $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Aplikacje';

  @override
  String get userSettingsNavAppLogs => 'Logi aplikacji';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Polityka prywatności aplikacji Fluxer';

  @override
  String get userSettingsTitle => 'Ustawienia';

  @override
  String get userSettingsCopyAppInfo => 'Kopiuj informacje o aplikacji';

  @override
  String get userSettingsNavDeveloperTools => 'Narzędzia deweloperskie';

  @override
  String get userSettingsNavLimitsConfig => 'Konfiguracja limitów';

  @override
  String get userSettingsNavFeatureFlags => 'Flagi funkcji';

  @override
  String get userSettingsNavHelp => 'Pomoc i wsparcie';

  @override
  String get userSettingsNavWhatsNew => 'Co nowego';

  @override
  String get userSettingsJoinFluxerLabs => 'Dołącz do Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Prześlij opinię';

  @override
  String get userSettingsNavAppLicenses => 'Licencje aplikacji';

  @override
  String get userSettingsAppLicensesDescription =>
      'Oprogramowanie open source używane w tej aplikacji. Ta aplikacja jest zbudowana przy użyciu Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Nie udało się załadować licencji aplikacji.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licencji',
      one: '$count licencja',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Wyloguj się';

  @override
  String get userSettingsLogOutConfirmTitle => 'Wylogować się?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Zawsze możesz zalogować się ponownie.';

  @override
  String get quickSwitcherTabSearch => 'Szukaj';

  @override
  String get quickSwitcherTabFriends => 'Znajomi';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Szukaj kanałów, osób lub społeczności';

  @override
  String get quickSwitcherSearchFriends => 'Szukaj znajomych';

  @override
  String get quickSwitcherNoMatchesFound => 'Brak wyników';

  @override
  String get quickSwitcherEmptyHint =>
      'Spróbuj innej nazwy lub użyj prefiksów @ / # / ! / *, aby filtrować wyniki.';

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
  String get quickSwitcherSectionPeople => 'Osoby';

  @override
  String get quickSwitcherSectionGroupMessages => 'Wiadomości grupowe';

  @override
  String get quickSwitcherSectionTextChannels => 'Kanały tekstowe';

  @override
  String get quickSwitcherSectionThreads => 'Wątki';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Kanały głosowe';

  @override
  String get quickSwitcherSectionCommunities => 'Społeczności';

  @override
  String get quickSwitcherSectionSettings => 'Ustawienia';

  @override
  String get quickSwitcherHomeLabel => 'Start';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Wiadomości prywatne';

  @override
  String get quickSwitcherFavoritesLabel => 'Ulubione';

  @override
  String get quickSwitcherUserSettingsLabel => 'Ustawienia użytkownika';

  @override
  String get quickSwitcherNotificationsLabel => 'Powiadomienia';

  @override
  String get quickSwitcherBookmarksLabel => 'Zakładki';

  @override
  String get savedMessagesEmptyTitle => 'Brak zakładek';

  @override
  String get savedMessagesEmptyBody =>
      'Dodaj wiadomości do zakładek, aby zapisać je na później.';

  @override
  String get savedMessagesEndBody => 'Nie ma tu nic więcej do zobaczenia.';

  @override
  String get savedMessagesRemoveTooltip => 'Usuń zakładkę';

  @override
  String get savedMessagesAddedToast => 'Dodano do zakładek';

  @override
  String get savedMessagesRemovedToast => 'Usunięto z zakładek';

  @override
  String get quickSwitcherMentionsLabel => 'Wzmianki';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Brak znajomych';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Dodaj znajomego, aby zacząć.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Brak znajomych pasujących do wyszukiwania';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Spróbuj innej nazwy.';

  @override
  String get quickSwitcherSearchAliasUser => 'Użytkownik';

  @override
  String get quickSwitcherSearchAliasYou => 'Ty';

  @override
  String get quickSwitcherSearchAliasDm => 'DM';

  @override
  String get quickSwitcherSearchAliasDms => 'PW';

  @override
  String get quickSwitcherSearchAliasMessages => 'Wiadomości';

  @override
  String get quickSwitcherSearchAliasFav => 'Ulubione';

  @override
  String get quickSwitcherSearchAliasStarred => 'Oznaczone gwiazdką';

  @override
  String get quickSwitcherSearchAliasInbox => 'Skrzynka odbiorcza';

  @override
  String get quickSwitcherSearchAliasSaved => 'Zapisano';

  @override
  String get uiClose => 'Zamknij';

  @override
  String get chatJumpToBottom => 'Przejdź na dół';

  @override
  String get chatUnreadDividerNew => 'Nowe';

  @override
  String get uiConfirm => 'Potwierdź';

  @override
  String get uiUnderstood => 'Rozumiem';

  @override
  String get uiLoading => 'Ładowanie';

  @override
  String get uiSearch => 'Szukaj';

  @override
  String get uiStartCall => 'Rozpocznij połączenie';

  @override
  String get uiStartVideoCall => 'Rozpocznij rozmowę wideo';

  @override
  String get uiPlay => 'Odtwórz';

  @override
  String get uiPause => 'Wstrzymaj';

  @override
  String get uiDownload => 'Pobierz';

  @override
  String get uiMoreActions => 'Więcej działań';

  @override
  String get uiUnsavedChanges => 'Niezapisane zmiany';

  @override
  String get uiReset => 'Resetuj';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Otwórz próbnik kolorów';

  @override
  String get uiSelectPlaceholder => 'Wybierz';

  @override
  String get uiSearchPlaceholder => 'Szukaj';

  @override
  String get uiNoOptionsFound => 'Nie znaleziono opcji';

  @override
  String get uiDismissNotification => 'Odrzuć powiadomienie';

  @override
  String get uiColorPickerTitle => 'Wybór koloru';

  @override
  String get mentionConfirmTitle => 'Wzmiankować wszystkich?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Powiadomi to $count członków. Kontynuować?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Powiadomi to $count członków online. Kontynuować?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Powiadomimy $count członków z rolą $roleName. Kontynuować?';
  }

  @override
  String get mentionConfirmButton => 'Wspomnij';

  @override
  String get composerEmojiUnavailable => 'Nie możesz użyć tej emotikony tutaj.';

  @override
  String get instanceUrlLabel => 'Adres URL instancji';

  @override
  String get instanceUrlPlaceholder => 'chat.example.org';

  @override
  String get instanceUrlHelper =>
      'Enter the exact address of the instance you want to use, such as chat.example.org or 203.0.113.5:8443.';

  @override
  String get resetToDefaultInstance => 'Reset to default instance';

  @override
  String get instanceConnect => 'Połącz';

  @override
  String get instanceConnecting => 'Łączenie…';

  @override
  String get instanceConnectFailed => 'Nie udało się połączyć z instancją';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Nie udało się połączyć z $domain. Spróbuj ponownie.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Nie udało się odczytać konfiguracji tej instancji. Sprawdź adres i spróbuj ponownie.';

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
  String get instanceCompatibilityTitle => 'Nie można użyć tej instancji';

  @override
  String get instanceCompatibilityRetry => 'Spróbuj ponownie';

  @override
  String get instanceCompatibilityUpdateApp => 'Zaktualizuj aplikację';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Sprawdź aktualizacje na stronie statusu.';

  @override
  String get instanceCompatibilityStatusPageLink => 'strona statusu';

  @override
  String get recentInstances => 'Ostatnie instancje';

  @override
  String removeRecentInstance(String domain) {
    return 'Usuń $domain z ostatnich instancji';
  }

  @override
  String get instanceSheetTitle => 'Połącz z instancją';

  @override
  String get changeInstance => 'Zmień';

  @override
  String get instanceConnectionRequired =>
      'Połącz z instancją, aby się zalogować';

  @override
  String get guildNavbarDirectMessages => 'Wiadomości prywatne';

  @override
  String get guildNavbarExploreDiscoverableCommunities =>
      'Odkrywaj społeczności';

  @override
  String get discoveryExplore => 'Odkrywaj';

  @override
  String get discoveryExplorePublicCommunities =>
      'Przeglądaj publiczne społeczności';

  @override
  String get discoveryListingSubheading =>
      'Chcesz umieścić swoją społeczność tutaj? Złóż wniosek, jeśli spełniasz wymagania w ustawieniach swojej społeczności > Odkrywaj.';

  @override
  String get discoverySearchCommunities => 'Szukaj społeczności';

  @override
  String get discoveryFilterByLanguage => 'Filtruj według języka';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Wszystkie języki';

  @override
  String get discoveryAllCategories => 'Wszystkie';

  @override
  String get discoveryCategoryGaming => 'Gry';

  @override
  String get discoveryCategoryMusic => 'Muzyka';

  @override
  String get discoveryCategoryEntertainment => 'Rozrywka';

  @override
  String get discoveryCategoryEducation => 'Edukacja';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Nauka i technologia';

  @override
  String get discoveryCategoryContentCreator => 'Twórca treści';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime i manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Filmy i TV';

  @override
  String get discoveryCategoryOther => 'Inne';

  @override
  String get discoveryNoCommunitiesMatch => 'Brak pasujących społeczności.';

  @override
  String get discoveryJoinCommunity => 'Dołącz do społeczności';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Dołączono';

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
      other: '$countString członków',
      one: '$countString członek',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Brak opisu.';

  @override
  String get discoveryCommunities => 'Społeczności';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Nie udało się dołączyć do tej społeczności';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Coś poszło nie tak. Spróbuj ponownie za chwilę.';

  @override
  String get discoveryJoinErrorFullTitle => 'Ta społeczność jest pełna';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Ta społeczność osiągnęła limit członków, więc nie możesz do niej teraz dołączyć.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Osiągnięto limit społeczności';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Należysz do maksymalnej liczby społeczności. Opuść jedną i spróbuj ponownie.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Nie możesz dołączyć do tej społeczności';

  @override
  String get discoveryJoinErrorBannedMessage => 'Masz bana w tej społeczności.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Ta społeczność nie jest już dostępna';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Być może społeczność opuściła sekcję „Odkrywaj” lub wyłączyła możliwość dołączania. Odśwież stronę, a już jej nie zobaczysz.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Działasz za szybko';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Poczekaj chwilę i spróbuj ponownie.';

  @override
  String get guildNavbarAddCommunity => 'Dodaj społeczność';

  @override
  String get guildNavbarHelp => 'Pomoc';

  @override
  String get scrollIndicatorNew => 'Nowe';

  @override
  String get scrollIndicatorNewMessages => 'Nowe wiadomości';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Zwiń folder „$folderName”';
  }

  @override
  String get guildNavbarGuildSelected => 'wybrano';

  @override
  String get guildNavbarGuildUnread => 'nieprzeczytane';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wzmianek',
      one: '$count wzmianka',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'wyciszono';

  @override
  String get authShowPassword => 'Pokaż hasło';

  @override
  String get authHidePassword => 'Ukryj hasło';

  @override
  String get authCheckStillWorking => 'Nadal pracujemy…';

  @override
  String get authVerificationFailed =>
      'Nie udało się ukończyć weryfikacji. Spróbuj ponownie.';

  @override
  String get chatLoadingMessages => 'Ładowanie wiadomości';

  @override
  String get friendsMessageFriend => 'Wyślij wiadomość';

  @override
  String get friendsFriendActions => 'Akcje znajomego';

  @override
  String get friendsAcceptRequest => 'Zaakceptuj zaproszenie do znajomych';

  @override
  String get friendsDeclineRequest => 'Odrzuć zaproszenie do znajomych';

  @override
  String get friendsCancelRequest => 'Anuluj zaproszenie do znajomych';

  @override
  String get friendsOpenInbox => 'Skrzynka odbiorcza';

  @override
  String get friendsPageTitle => 'Moi znajomi';

  @override
  String get friendsActiveNowTitle => 'Aktywni teraz';

  @override
  String get friendsActiveNowEmptyTitle => 'Na razie tu cicho...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Gdy znajomi są aktywni na kanałach głosowych, ich aktywność pojawi się tutaj.';

  @override
  String get friendsTabOnline => 'Online';

  @override
  String get friendsTabAll => 'Wszyscy';

  @override
  String get friendsTabPending => 'Oczekujące';

  @override
  String get friendsTabBlocked => 'Zablokowani';

  @override
  String get friendsSearchOnline => 'Szukaj znajomych online';

  @override
  String get friendsSearchAll => 'Szukaj znajomych';

  @override
  String get friendsSearchPending => 'Szukaj oczekujących zaproszeń';

  @override
  String get friendsSearchBlocked => 'Szukaj zablokowanych użytkowników';

  @override
  String get friendsEmptySearchTitle =>
      'Brak znajomych pasujących do wyszukiwania';

  @override
  String get friendsEmptySearchBody =>
      'Spróbuj innej nazwy lub sprawdź pisownię.';

  @override
  String get friendsEmptyOnlineTitle => 'Brak znajomych online';

  @override
  String get friendsEmptyOnlineBody =>
      'Gdy tylko pojawią się online, zobaczysz ich tutaj.';

  @override
  String get friendsEmptyAllTitle => 'Brak znajomych';

  @override
  String get friendsEmptyAllBody =>
      'Tam, dokąd zmierzamy, potrzebujemy więcej znajomych.';

  @override
  String get friendsEmptyPendingTitle => 'Brak oczekujących zaproszeń';

  @override
  String get friendsEmptyPendingBody =>
      'Tutaj pojawią się oczekujące zaproszenia do znajomych.';

  @override
  String get friendsEmptyBlockedBody => 'Nikogo nie zablokowano.';

  @override
  String get friendsOutgoingStatus => 'Wysłane zaproszenie do znajomych';

  @override
  String get friendsBlockedStatus => 'Zablokowany';

  @override
  String get profileRemoveFriend => 'Usuń znajomego';

  @override
  String get profileUnblockUser => 'Odblokuj użytkownika';

  @override
  String get profileAcceptFriendRequest =>
      'Zaakceptuj zaproszenie do znajomych';

  @override
  String get profileCancelFriendRequest => 'Anuluj zaproszenie do znajomych';

  @override
  String get profileSendFriendRequest => 'Dodaj znajomego';

  @override
  String get accountOverflowMenu => 'Opcje konta';

  @override
  String get navHome => 'Główna';

  @override
  String get navNotifications => 'Powiadomienia';

  @override
  String get navYou => 'Ty';

  @override
  String get guildFolderSettingsTitle => 'Ustawienia folderu';

  @override
  String get guildFolderNameLabel => 'Nazwa folderu';

  @override
  String get guildFolderColorLabel => 'Kolor folderu';

  @override
  String get guildFolderShowIconWhenCollapsed => 'Pokaż ikonę po zwinięciu';

  @override
  String get guildFolderIconLabel => 'Ikona folderu';

  @override
  String get guildFolderDelete => 'Usuń folder';

  @override
  String get guildFolderIconFolder => 'Folder';

  @override
  String get guildFolderIconStar => 'Gwiazdka';

  @override
  String get guildFolderIconHeart => 'Serce';

  @override
  String get guildFolderIconBookmark => 'Zakładka';

  @override
  String get guildFolderIconGameController => 'Kontroler gier';

  @override
  String get guildFolderIconShield => 'Osłona';

  @override
  String get guildFolderIconMusicNote => 'Nuta';

  @override
  String get guildFolderMarkAsRead => 'Oznacz folder jako przeczytany';

  @override
  String get guildBulkMuteCommunities => 'Wycisz społeczności';

  @override
  String get guildBulkUnmuteCommunities => 'Cofnij wyciszenie społeczności';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Ustawienia powiadomień społeczności';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Ustawienia prywatności społeczności';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Zezwól na @everyone i @here';

  @override
  String get guildBulkAllowRoleMentions => 'Zezwól na wzmianki o rolach';

  @override
  String get guildBulkEnableMobilePush =>
      'Włącz powiadomienia push na urządzeniach mobilnych';

  @override
  String get guildBulkDisableMobilePush =>
      'Wyłącz powiadomienia push na urządzeniach mobilnych';

  @override
  String get guildBulkAllowDirectMessages => 'Zezwól na wiadomości prywatne';

  @override
  String get guildBulkBlockDirectMessages => 'Blokuj wiadomości prywatne';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Zezwól na wiadomości prywatne od botów';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Blokuj wiadomości prywatne od botów';

  @override
  String get guildNavbarGroupDm => 'Czat grupowy';

  @override
  String get guildNavbarCreateChannel => 'Utwórz kanał';

  @override
  String get guildNavbarChannelType => 'Typ kanału';

  @override
  String get guildNavbarTextChannel => 'Kanał tekstowy';

  @override
  String get guildNavbarTextChannelDescription =>
      'Wysyłaj wiadomości, obrazy, GIF-y i emotikony';

  @override
  String get guildNavbarVoiceChannel => 'Kanał głosowy';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Spotkaj się razem przez głos, wideo i udostępnianie ekranu';

  @override
  String get guildNavbarLinkChannel => 'Połącz kanał';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Szybki dostęp do zewnętrznej strony internetowej lub zasobu';

  @override
  String get guildNavbarNameLabel => 'Nazwa';

  @override
  String get guildNavbarNewChannelHint => 'nowy-kanał';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Wybór typu kanału';

  @override
  String get guildNavbarPrivateChannel => 'Kanał prywatny';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Tylko wybrani członkowie i role będą mogli zobaczyć ten kanał.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Dodaj członków lub role';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Szukaj członków lub ról';

  @override
  String get guildNavbarCreateCategory => 'Utwórz kategorię';

  @override
  String get guildNavbarNewCategoryHint => 'Nowa kategoria';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Zaproś znajomych do $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Odbiorcy zostaną przekierowani do #$channelName';
  }

  @override
  String get guildNavbarSearchFriends => 'Szukaj znajomych';

  @override
  String get guildNavbarNoFriendsYet => 'Brak znajomych';

  @override
  String get guildNavbarNoResults => 'Brak wyników';

  @override
  String get guildNavbarInviteLinkPrompt => 'Lub wyślij zaproszenie znajomemu:';

  @override
  String get guildNavbarInviteLink => 'Link z zaproszeniem';

  @override
  String get guildNavbarCopy => 'Kopiuj';

  @override
  String get guildNavbarCopied => 'Skopiowano!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Twój link zaproszenia wygasa za 7 dni.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Ten link z zaproszeniem nigdy nie wygasa.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Twój link zaproszenia wygasa za $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Edytuj link z zaproszeniem';

  @override
  String get guildNavbarInviteLinkSettings => 'Ustawienia linku z zaproszeniem';

  @override
  String get guildNavbarExpireAfter => 'Wygasa po';

  @override
  String get guildNavbarMaxUses => 'Maksymalna liczba użyć';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Przyznaj tymczasowe członkostwo';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Członkowie zostaną usunięci po przejściu w tryb offline, chyba że przypisano rolę';

  @override
  String get guildNavbarCreateNewLink => 'Utwórz nowy link';

  @override
  String get guildNavbarSent => 'Wysłano';

  @override
  String get guildNavbarInvite => 'Zaproś';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Opuść społeczność';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Czy na pewno chcesz opuścić tę społeczność? Nie będziesz już widzieć żadnych wiadomości.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Opuść społeczność';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Usunąć Twoje wiadomości w tej społeczności?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Trwale usuń każdą wiadomość, którą tu wysłałeś, we wszystkich kanałach. Nie można tego cofnąć.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Usuń moje wiadomości';

  @override
  String get guildNavbarDeletedYourMessages => 'Usunięto Twoje wiadomości';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Nie udało się usunąć Twoich wiadomości';

  @override
  String get guildNavbarRemoveOverride => 'Usuń indywidualne ustawienie';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Wyciszono do $formattedDate';
  }

  @override
  String get channelMutedHint => 'Wyciszono';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Dostępne tylko dla personelu $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Zaproszenia są obecnie wstrzymane w tej społeczności';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Zaproszenia wstrzymane z powodu podejrzenia nalotu';

  @override
  String get guildNavbarDurationNever => 'nigdy';

  @override
  String get guildNavbarDuration30Minutes => '30 minut';

  @override
  String get guildNavbarDuration1Hour => '1 godzina';

  @override
  String get guildNavbarDuration6Hours => '6 godzin';

  @override
  String get guildNavbarDuration12Hours => '12 godzin';

  @override
  String get guildNavbarDuration1Day => '1 dzień';

  @override
  String get guildNavbarDuration7Days => '7 dni';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count sekund';
  }

  @override
  String get guildNavbarNever => 'Nigdy';

  @override
  String get guildNavbarNoLimit => 'Bez limitu';

  @override
  String get guildNavbarOneUse => '1 użycie';

  @override
  String guildNavbarUses(int count) {
    return '$count użyć';
  }

  @override
  String get guildMenuMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get guildMenuInviteMembers => 'Zaproś członków';

  @override
  String get guildMenuCommunitySettings => 'Ustawienia społeczności';

  @override
  String get guildMenuEditCommunityProfile => 'Edytuj profil w społeczności';

  @override
  String get guildMenuUnmuteCommunity => 'Cofnij wyciszenie społeczności';

  @override
  String get guildMenuMuteCommunity => 'Wycisz społeczność';

  @override
  String get guildMenuHideMutedChannels => 'Ukryj wyciszone kanały';

  @override
  String get guildMenuDebugCommunity => 'Debuguj społeczność';

  @override
  String get guildMenuCopyCommunityId => 'Kopiuj identyfikator społeczności';

  @override
  String get guildMenuReportCommunity => 'Zgłoś społeczność';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Do $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Ogólne';

  @override
  String get guildMenuSettingsRoles => 'Role i uprawnienia';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Naklejki';

  @override
  String get guildMenuSettingsSafetyModeration => 'Bezpieczeństwo i moderacja';

  @override
  String get guildMenuSettingsActivityLog => 'Dziennik aktywności';

  @override
  String get guildMenuSettingsWebhooks => 'Webhooki';

  @override
  String get guildMenuSettingsDiscovery => 'Odkrywaj';

  @override
  String get guildMenuSettingsMembers => 'Członkowie';

  @override
  String get guildMenuSettingsInviteLinks => 'Zaproszenia';

  @override
  String get guildMenuSettingsBans => 'Zbanowani';

  @override
  String get guildMenuSettingsChannels => 'Kanały';

  @override
  String get guildSettingsNoPermission =>
      'Nie masz uprawnień do przeglądania tej karty ustawień.';

  @override
  String get guildSettingsOverviewIconTitle => 'Ikona';

  @override
  String get guildSettingsOverviewBannerTitle => 'Baner';

  @override
  String get guildSettingsOverviewNameTitle => 'Nazwa';

  @override
  String get guildSettingsOverviewNameHint => 'Moja wspaniała społeczność';

  @override
  String get guildSettingsCreateRole => 'Utwórz rolę';

  @override
  String get guildSettingsRolesListTitle => 'Role';

  @override
  String get guildSettingsRolesNewRole => 'Nowa rola';

  @override
  String get guildSettingsRolesDeleteRole => 'Usuń rolę';

  @override
  String get guildSettingsRolesBackToRoles => 'Wróć do ról';

  @override
  String get guildSettingsBackToSettings => 'Wróć do ustawień';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Edytuj „$name”';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Skonfiguruj ustawienia i uprawnienia roli';

  @override
  String get guildSettingsRolesDisplaySection => 'Wyświetlanie';

  @override
  String get guildSettingsRolesRoleName => 'Nazwa roli';

  @override
  String get guildSettingsRolesRoleColor => 'Kolor roli';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Wpisz kolor (wartość szesnastkowa, rgb(), hsl() lub nazwa) albo użyj próbnika.';

  @override
  String get guildSettingsRolesShowSeparately =>
      'Wyświetlaj tę rolę oddzielnie';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Wyświetla członków z tą rolą w osobnej sekcji na liście członków.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Zezwól na wzmianki dla tej roli';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Członkowie z uprawnieniem „$permission” zawsze mogą oznaczać role, niezależnie od tego ustawienia.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Ikona roli';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Prześlij obraz lub wybierz emoji. Przy nazwie członka widać ikonę jego najwyższej roli, która ma ikonę.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Co najmniej $minimumSize, do $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Prześlij ikonę roli';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Obecna ikona roli, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Obecna ikona roli, przesłany obraz';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Wybierz emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Prześlij obraz';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Usuń ikonę';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Animowane ikony nie są obsługiwane. Użyj statycznego obrazu.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Ten typ pliku nie jest obsługiwany. Obsługiwane typy to $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Nie udało się wczytać tego obrazu. Spróbuj innego.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Tak wyglądają wiadomości';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Ikona roli, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Przytnij ikonę roli';

  @override
  String get roleIconCropSave => 'Zapisz ikonę';

  @override
  String get roleIconCropSkip => 'Pomiń kadrowanie';

  @override
  String get roleIconCropFailed =>
      'Nie udało się przyciąć ikony. Spróbuj ponownie.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Przeciągnij, aby zmienić położenie ikony roli, i użyj kółka przewijania lub gestu szczypania, aby powiększyć. Zalecany minimalny rozmiar to $minimumWidth×$minimumHeight pikseli.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Użyj tego przycisku, aby szybko wyczyścić wszystkie uprawnienia.';

  @override
  String get guildSettingsRolesClearPermissions => 'Wyczyść uprawnienia';

  @override
  String get guildSettingsRolesPermissionsSection => 'Uprawnienia';

  @override
  String get guildSettingsRolesSearchPermissions => 'Szukaj uprawnień';

  @override
  String get guildSettingsRolesDenseLayout => 'Zwarty układ';

  @override
  String get guildSettingsRolesComfyLayout => 'Wygodny układ';

  @override
  String get guildSettingsRolesSingleColumn => 'Jedna kolumna';

  @override
  String get guildSettingsRolesTwoColumns => 'Dwie kolumny';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Nie znaleziono uprawnień';

  @override
  String get guildSettingsRolesHoistOrder => 'Kolejność wyróżnionych ról';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Przywróć domyślne';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Przeciągnij role, aby zmienić ich kolejność wyświetlania na liście członków.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Brak wyróżnionych ról. Włącz dla roli opcję „Wyświetlaj tę rolę oddzielnie”, aby ją tu zobaczyć.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Potrzebujesz uprawnienia „$permission”, aby edytować te uprawnienia';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Nie możesz edytować roli na poziomie Twojej najwyższej roli ani wyżej';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Nie możesz przyznać uprawnienia, którego sam nie masz';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Nie możesz usunąć tego uprawnienia, ponieważ usunęłoby to je również Tobie';

  @override
  String get guildSettingsRolesUpdatedSuccess =>
      'Role zaktualizowane pomyślnie';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rola utworzona pomyślnie';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rola usunięta pomyślnie';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Przywrócono domyślną kolejność wyróżnionych ról';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Nazwa roli jest wymagana';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Nadaj roli nazwę przed zapisaniem.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Nie udało się utworzyć roli';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Nie udało się zaktualizować ról';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Nie udało się usunąć roli';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return 'Nie można usunąć „$name”. Spróbuj ponownie.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Nie udało się zresetować kolejności wyświetlania';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Spróbuj ponownie za chwilę.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Czy na pewno chcesz usunąć rolę $name? Wszyscy członkowie z tą rolą ją utracą.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Cała społeczność';

  @override
  String get permissionCategoryMessagesMedia => 'Wiadomości i multimedia';

  @override
  String get permissionCategoryModeration => 'Moderacja';

  @override
  String get permissionCategoryChannelAccess => 'Dostęp do kanału';

  @override
  String get permissionCategoryChannelManagement => 'Zarządzanie kanałami';

  @override
  String get permissionCategoryAudioVideo => 'Dźwięk i wideo';

  @override
  String get permissionAdministrator => 'Administrator';

  @override
  String get permissionAdministratorDescription =>
      'Przyznaje wszystkie uprawnienia i pozwala omijać ograniczenia kanałów. Wymaga szczególnej ostrożności.';

  @override
  String get permissionViewActivityLog => 'Wyświetlanie dziennika aktywności';

  @override
  String get permissionViewActivityLogDescription =>
      'Czytaj dziennik aktywności społeczności, zawierający zmiany i działania moderacyjne.';

  @override
  String get permissionManageCommunity => 'Zarządzanie społecznością';

  @override
  String get permissionManageCommunityDescription =>
      'Edytuj ustawienia globalne, takie jak nazwa, opis i ikona.';

  @override
  String get permissionManageRoles => 'Zarządzanie rolami';

  @override
  String get permissionManageRolesDescription =>
      'Twórz, edytuj lub usuwaj role poniżej Twojej najwyższej roli. Umożliwia również edytowanie indywidualnych uprawnień kanału.';

  @override
  String get permissionManageChannels => 'Zarządzanie kanałami';

  @override
  String get permissionManageChannel => 'Zarządzanie kanałem';

  @override
  String get permissionManageChannelDescription =>
      'Zmień nazwę i ustawienia tego kanału.';

  @override
  String get permissionManagePermissions => 'Zarządzanie uprawnieniami';

  @override
  String get permissionManagePermissionsDescription =>
      'Edytuj indywidualne uprawnienia ról i członków w tym kanale.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Twórz, edytuj lub usuwaj webhooki dla tego kanału.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Zobacz listę członków tego kanału.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Zarządzaj linkami zapraszającymi do tego kanału.';

  @override
  String get permissionOverwriteDeny => 'Odmów';

  @override
  String get permissionOverwriteInherit => 'Neutralny (dziedziczony)';

  @override
  String get permissionOverwriteAllow => 'Zezwól';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Użyj tych przycisków, aby szybko ustawić wszystkie uprawnienia.';

  @override
  String get permissionManageChannelsDescription =>
      'Twórz, edytuj lub usuwaj kanały i kategorie.';

  @override
  String get permissionKickMembers => 'Wyrzucanie członków';

  @override
  String get permissionBanMembers => 'Banuj członków';

  @override
  String get permissionCreateInviteLinks => 'Tworzenie linków z zaproszeniami';

  @override
  String get permissionChangeOwnNickname => 'Zmień własny pseudonim';

  @override
  String get permissionChangeOwnNicknameDescription => 'Zmień swój pseudonim.';

  @override
  String get permissionManageNicknames => 'Zarządzanie pseudonimami';

  @override
  String get permissionManageNicknamesDescription =>
      'Zmień pseudonimy innych członków.';

  @override
  String get permissionCreateEmojiStickers => 'Tworzenie emoji i naklejek';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Przesyłaj nowe emoji i naklejki oraz zarządzaj własnymi dziełami.';

  @override
  String get permissionManageEmojiStickers => 'Zarządzanie emoji i naklejkami';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Edytuj lub usuwaj emoji i naklejki utworzone przez innych członków.';

  @override
  String get permissionManageWebhooks => 'Zarządzanie webhookami';

  @override
  String get permissionManageWebhooksDescription =>
      'Twórz, edytuj lub usuwaj webhooki.';

  @override
  String get permissionSendMessages => 'Wysyłanie wiadomości';

  @override
  String get permissionSendTtsMessages => 'Wysyłanie wiadomości TTS';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Wysyłaj wiadomości zamieniane tekstu na mowę.';

  @override
  String get permissionManageMessages => 'Zarządzanie wiadomościami';

  @override
  String get permissionManageMessagesDescription =>
      'Usuwaj wiadomości innych członków. Przypinanie wymaga osobnego uprawnienia.';

  @override
  String get permissionPinMessages => 'Przypinanie wiadomości';

  @override
  String get permissionEmbedLinks => 'Osadzanie linków';

  @override
  String get permissionAttachFiles => 'Załączanie plików';

  @override
  String get permissionMentionEveryone => 'Użyj @everyone/@here i @rola';

  @override
  String get permissionMentionEveryoneDescription =>
      'Wspominaj wszystkich lub dowolną rolę, nawet jeśli nie włączono możliwości jej wspominania.';

  @override
  String get permissionUseExternalEmoji => 'Używaj zewnętrznych emoji';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Używaj emoji z innych społeczności.';

  @override
  String get permissionUseExternalStickers => 'Używaj zewnętrznych naklejek';

  @override
  String get permissionAddReactions => 'Dodawanie reakcji';

  @override
  String get permissionAddReactionsDescription =>
      'Dodawaj nowe reakcje do wiadomości.';

  @override
  String get permissionBypassSlowmode => 'Pomijanie trybu wolnego';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Pomijaj limity częstotliwości wysyłania wiadomości w kanałach.';

  @override
  String get permissionTimeOutMembers => 'Czasowe ograniczanie członków';

  @override
  String get permissionTimeOutMembersDescription =>
      'Uniemożliwiaj członkom wysyłanie wiadomości, reagowanie i dołączanie do rozmów głosowych na określony czas.';

  @override
  String get permissionViewChannel => 'Wyświetl kanał';

  @override
  String get permissionViewChannelMembers => 'Wyświetlanie członków kanału';

  @override
  String get permissionViewChannelMembersDescription =>
      'Zobacz listę członków kanałów w tej społeczności.';

  @override
  String get permissionConnect => 'Połącz';

  @override
  String get permissionSpeak => 'Mówienie';

  @override
  String get permissionStreamVideo => 'Transmituj wideo';

  @override
  String get permissionUseVoiceActivity => 'Używaj aktywacji głosowej';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Bez tego uprawnienia wymagane jest używanie funkcji „Naciśnij i mów”.';

  @override
  String get permissionPrioritySpeaker => 'Mówca priorytetowy';

  @override
  String get permissionMuteMembers => 'Wyciszanie mikrofonów członków';

  @override
  String get permissionDeafenMembers => 'Wyłączanie dźwięku członkom';

  @override
  String get permissionMoveMembers => 'Przenoszenie członków';

  @override
  String get permissionMoveMembersDescription =>
      'Przeciągaj członków między kanałami, do których mają dostęp.';

  @override
  String get permissionSetVoiceRegion => 'Ustaw region głosowy';

  @override
  String get permissionManageThreads => 'Zarządzaj wątkami';

  @override
  String get permissionManageThreadsDescription =>
      'Zmieniaj nazwy, archiwizuj, blokuj i usuwaj wątki, ustawiaj w nich tryb wolny i wyświetlaj wątki prywatne.';

  @override
  String get permissionCreatePublicThreads => 'Twórz publiczne wątki';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Rozpoczynaj wątki widoczne dla wszystkich, którzy mogą wyświetlać kanał.';

  @override
  String get permissionCreatePrivateThreads => 'Twórz prywatne wątki';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Rozpoczynaj wątki dostępne tylko na zaproszenie.';

  @override
  String get permissionSendMessagesInThreads => 'Wysyłaj wiadomości w wątkach';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Wysyłaj wiadomości w wątkach i postach na forum.';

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
  String get threadErrorArchived => 'Ten wątek jest zarchiwizowany.';

  @override
  String get threadErrorLocked =>
      'Ten wątek jest zablokowany. Tylko moderatorzy mogą w nim pisać lub go ponownie otworzyć.';

  @override
  String get threadErrorAlreadyCreated =>
      'Dla tej wiadomości istnieje już wątek.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Ta społeczność osiągnęła limit aktywnych wątków.';

  @override
  String get threadErrorMaxMembers => 'Ten wątek osiągnął limit członków.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Na tym forum można przypiąć tylko jeden post.';

  @override
  String get threadErrorMaxForumTags => 'Forum może mieć maksymalnie 20 tagów.';

  @override
  String get threadErrorTagNamesUnique => 'Nazwy tagów muszą być unikalne.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Zanim zaczniesz wymagać tagów, dodaj tag, którego może używać każdy.';

  @override
  String get threadErrorTagRequired =>
      'Wybierz co najmniej jeden tag dla tego posta.';

  @override
  String get threadErrorUnknownTag =>
      'Jeden z wybranych tagów już nie istnieje.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Te ustawienia powiadomień są nieprawidłowe dla wątku.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Posty są nadal indeksowane. Spróbuj ponownie za chwilę.';

  @override
  String get threadErrorInvalidChannelType =>
      'Ta akcja nie jest dostępna na tym kanale.';

  @override
  String get threadCreate => 'Utwórz wątek';

  @override
  String get threadName => 'Nazwa wątku';

  @override
  String get threadNameRequired => 'Nadaj wątkowi nazwę.';

  @override
  String get threadNewThreadPlaceholder => 'Nowy wątek';

  @override
  String get threadPrivate => 'Prywatny wątek';

  @override
  String get threadPrivateDescription =>
      'Tylko osoby, które zaprosisz, oraz moderatorzy mogą zobaczyć ten wątek.';

  @override
  String get threadStarterMessage => 'Wiadomość';

  @override
  String get threadStarterMessagePlaceholder =>
      'Wpisz wiadomość, aby rozpocząć rozmowę!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Kolejny wątek możesz rozpocząć za $seconds sekundy.',
      many: 'Kolejny wątek możesz rozpocząć za $seconds sekund.',
      few: 'Kolejny wątek możesz rozpocząć za $seconds sekundy.',
      one: 'Kolejny wątek możesz rozpocząć za $seconds sekundę.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Nie udało się utworzyć wątku: $detail';
  }

  @override
  String get threadBrowserTitle => 'Wątki';

  @override
  String get threadBrowserActive => 'Aktywne';

  @override
  String get threadBrowserArchived => 'Zamknięte';

  @override
  String get threadBrowserJoined => 'Dołączone';

  @override
  String get threadBrowserOtherActive => 'Inne aktywne wątki';

  @override
  String get threadBrowserPublic => 'Wątki publiczne';

  @override
  String get threadBrowserPrivate => 'Wątki prywatne';

  @override
  String get threadBrowserEmpty =>
      'Nie ma żadnych wątków. Skup się na jednej rozmowie dzięki wątkowi, czyli tymczasowemu kanałowi tekstowemu.';

  @override
  String get threadBrowserArchivedEmpty => 'Nie ma zamkniętych wątków.';

  @override
  String get threadBrowserLoadMore => 'Załaduj więcej';

  @override
  String get threadBrowserSearch => 'Szukaj wątków';

  @override
  String get threadBrowserSearchEmpty => 'Nie znaleziono wątków';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Spróbuj innej nazwy lub sprawdź inną kartę.';

  @override
  String get threadBrowserSearchFailed =>
      'Nie udało się wyszukać wątków. Spróbuj ponownie później.';

  @override
  String get threadBrowserSearchIndexing =>
      'Wyszukiwanie w tej społeczności jest jeszcze przygotowywane. Za chwilę spróbujemy ponownie…';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wiadomości',
      many: '$count wiadomości',
      few: '$count wiadomości',
      one: '$count wiadomość',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Niektóre wspomniane role nie zostały dodane do tego wątku.';

  @override
  String get threadMembers => 'Członkowie wątku';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count członka',
      many: '$count członków',
      few: '$count członkowie',
      one: '$count członek',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Nikt jeszcze nie dołączył do tego wątku.';

  @override
  String threadRemoveMember(String name) {
    return 'Usuń $name z wątku';
  }

  @override
  String get threadJoin => 'Dołącz do wątku';

  @override
  String get threadLeave => 'Opuść wątek';

  @override
  String get threadJoinNotice =>
      'Dołącz do tego wątku, aby śledzić go na liście kanałów i otrzymywać powiadomienia.';

  @override
  String get threadArchivedNotice =>
      'Ten wątek jest zamknięty. Wysłanie wiadomości ponownie go otworzy.';

  @override
  String get threadLockedNotice =>
      'Ten wątek jest zablokowany. Tylko moderatorzy mogą wysyłać wiadomości.';

  @override
  String get threadArchive => 'Zamknij wątek';

  @override
  String get threadUnarchive => 'Otwórz wątek ponownie';

  @override
  String get threadLock => 'Zablokuj wątek';

  @override
  String get threadUnlock => 'Odblokuj wątek';

  @override
  String get threadDelete => 'Usuń wątek';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Czy na pewno chcesz usunąć $threadName? Tej operacji nie można cofnąć.';
  }

  @override
  String get threadDeleted => 'Wątek usunięty';

  @override
  String get threadMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get threadMute => 'Wycisz wątek';

  @override
  String get threadUnmute => 'Cofnij wyciszenie wątku';

  @override
  String get threadMuted => 'Wątek wyciszony';

  @override
  String get threadUnmuted => 'Wyciszenie wątku cofnięte';

  @override
  String get threadNotificationSettings => 'Ustawienia powiadomień';

  @override
  String get threadNotificationParentDefault =>
      'Użyj domyślnych ustawień kanału';

  @override
  String get threadCopyLink => 'Kopiuj link';

  @override
  String get threadCopyId => 'Kopiuj identyfikator wątku';

  @override
  String get threadMoreOptions => 'Więcej opcji';

  @override
  String get threadSettings => 'Ustawienia wątku';

  @override
  String get threadSettingsSaved => 'Zapisano ustawienia wątku';

  @override
  String get threadAutoArchive => 'Ukryj po okresie bezczynności';

  @override
  String get threadAutoArchiveDescription =>
      'Wątek przestaje być widoczny na liście kanałów po tym okresie braku aktywności.';

  @override
  String get threadDefaultAutoArchive =>
      'Domyślne ukrywanie po okresie bezczynności';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Nowe wątki przestają być widoczne na liście kanałów po tym okresie braku aktywności.';

  @override
  String get threadDefaultSlowmode => 'Domyślny tryb spowolnienia wątku';

  @override
  String get threadAutoArchiveOneHour => '1 godzina';

  @override
  String get threadAutoArchiveOneDay => '24 godziny';

  @override
  String get threadAutoArchiveThreeDays => '3 dni';

  @override
  String get threadAutoArchiveOneWeek => '1 tydzień';

  @override
  String get threadInvitable => 'Zezwól każdemu na zapraszanie';

  @override
  String get threadInvitableDescription =>
      'Członkowie tego prywatnego wątku mogą dodawać inne osoby.';

  @override
  String threadStartedBy(String name) {
    return 'Rozpoczęty przez $name';
  }

  @override
  String get threadStarterDeleted => 'Oryginalna wiadomość została usunięta.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username rozpoczyna wątek: $threadLink. Zobacz $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'wszystkie wątki';

  @override
  String get systemThreadCreatedThreadFallback => 'wątek';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username: rozpoczęto wątek.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Brak niestandardowych emotikonów.';

  @override
  String get guildSettingsStickersEmpty => 'Brak niestandardowych naklejek.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Weryfikacja członków';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Wybierz, jakie wymagania muszą spełnić członkowie, zanim będą mogli publikować wiadomości lub wysyłać wiadomości prywatne do członków społeczności.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Członkowie z rolami mogą omijać te weryfikacje. W przypadku przestrzeni publicznych zalecamy włączenie weryfikacji.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Społeczności widoczne w sekcji „Odkrywaj” wymagają co najmniej weryfikacji adresu e-mail. Nie możesz wybrać opcji „Brak”, dopóki Twoja społeczność jest widoczna w sekcji „Odkrywaj”.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Treści dla dorosłych i ostrzeżenia o treści';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Skonfiguruj etykietowanie dojrzałych treści i opcjonalne ostrzeżenia o treściach dla członków.';

  @override
  String get guildSettingsModerationMatureToggle => 'Treści dla dorosłych';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Oznacz tę społeczność jako zawierającą dojrzałe treści.';

  @override
  String get guildSettingsVerificationNone => 'Brak';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Weryfikacja nie jest wymagana.';

  @override
  String get guildSettingsVerificationLow => 'Niski';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Wymaga zweryfikowanego adresu e-mail.';

  @override
  String get guildSettingsVerificationMedium => 'Średni';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Wymaga zweryfikowanego adresu e-mail oraz konta, które istnieje od co najmniej 5 minut.';

  @override
  String get guildSettingsVerificationHigh => 'Wysoki';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Wymaga spełnienia wszystkich warunków z poziomu średniego oraz bycia członkiem społeczności przez co najmniej 10 minut.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Śledź działania moderatorów w całej społeczności.';

  @override
  String get guildSettingsAuditLogEmpty => 'Brak logów';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Tutaj pojawią się działania moderacyjne i zmiany w społeczności.';

  @override
  String get guildSettingsAuditLogFilterFailed =>
      'Couldn\'t load that filter. Choose it again to retry.';

  @override
  String get guildSettingsAuditLogLoadMoreFailed =>
      'Couldn\'t load older entries.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Wszyscy użytkownicy';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Wszystkie działania';

  @override
  String get guildSettingsAuditLogNoReason => 'Nie podano powodu.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Nieznany użytkownik';

  @override
  String get guildSettingsAuditLogReason => 'Powód';

  @override
  String get guildSettingsAuditLogSomeone => 'ktoś';

  @override
  String get guildSettingsAuditLogSomething => 'coś';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'nieznana jednostka';

  @override
  String get guildSettingsAuditLogNothing => 'nic';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Nieznany cel';

  @override
  String get auditLogActionGuildUpdate => 'Społeczność zaktualizowana';

  @override
  String get auditLogActionChannelCreate => 'Kanał utworzony';

  @override
  String get auditLogActionChannelUpdate => 'Kanał zaktualizowany';

  @override
  String get auditLogActionChannelDelete => 'Kanał usunięty';

  @override
  String get auditLogActionThreadCreate => 'Utworzono wątek';

  @override
  String get auditLogActionThreadUpdate => 'Wątek zaktualizowany';

  @override
  String get auditLogActionThreadDelete => 'Wątek usunięty';

  @override
  String get auditLogActionChannelOverwriteCreate => 'Nadpisanie kanału dodane';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Nadpisanie kanału zaktualizowane';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Nadpisanie kanału usunięte';

  @override
  String get auditLogActionMemberKick => 'Członek wyrzucony';

  @override
  String get auditLogActionMemberPrune => 'Członkowie usunięci';

  @override
  String get auditLogActionMemberBanAdd => 'Członek zbanowany';

  @override
  String get auditLogActionMemberBanRemove => 'Cofnięto bana członka';

  @override
  String get auditLogActionMemberUpdate => 'Członek zaktualizowany';

  @override
  String get auditLogActionMemberRoleUpdate => 'Zaktualizowano role członka';

  @override
  String get auditLogActionMemberMove => 'Członek przeniesiony';

  @override
  String get auditLogActionMemberDisconnect => 'Członek rozłączony';

  @override
  String get auditLogActionBotAdd => 'Dodano bota';

  @override
  String get auditLogActionRoleCreate => 'Rola utworzona';

  @override
  String get auditLogActionRoleUpdate => 'Rola zaktualizowana';

  @override
  String get auditLogActionRoleDelete => 'Rola usunięta';

  @override
  String get auditLogActionInviteCreate => 'Zaproszenie utworzone';

  @override
  String get auditLogActionInviteUpdate => 'Zaktualizowano zaproszenie';

  @override
  String get auditLogActionInviteDelete => 'Zaproszenie usunięte';

  @override
  String get auditLogActionWebhookCreate => 'Utworzono webhooka';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook zaktualizowany';

  @override
  String get auditLogActionWebhookDelete => 'Webhook usunięty';

  @override
  String get auditLogActionEmojiCreate => 'Utworzono emoji';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji zaktualizowane';

  @override
  String get auditLogActionEmojiDelete => 'Emoji usunięte';

  @override
  String get auditLogActionStickerCreate => 'Naklejka utworzona';

  @override
  String get auditLogActionStickerUpdate => 'Naklejka zaktualizowana';

  @override
  String get auditLogActionStickerDelete => 'Naklejka usunięta';

  @override
  String get auditLogActionMessageDelete => 'Wiadomość usunięta';

  @override
  String get auditLogActionMessageBulkDelete => 'Wiadomości usunięte';

  @override
  String get auditLogActionMessagePin => 'Wiadomość przypięta';

  @override
  String get auditLogActionMessageUnpin => 'Wiadomość odpięta';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor zaktualizował/a ustawienia społeczności.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor utworzył/a kanał $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor zaktualizował/a kanał $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor usunął/a kanał $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor rozpoczął/a wątek $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor zaktualizował/a wątek $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor usunął/a wątek $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor dodał/a uprawnienia kanału dla $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor dodał/a uprawnienia kanału dla $target na kanale $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor zaktualizował/a uprawnienia kanału dla $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor zaktualizował/a uprawnienia kanału dla $target na kanale $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor usunął/a uprawnienia kanału dla $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor usunął/a uprawnienia kanału dla $target na kanale $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor wyrzucił/a $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor zbanował/a $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor odblokował/a $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor zaktualizował/a $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor zaktualizował/a role dla $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor usunął/a nieaktywnych członków.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor usunął/a członków nieaktywnych od $days dni.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor przeniósł/a $target na inny kanał głosowy.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor przeniósł/a $target na kanał $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor rozłączył/a $target z kanału głosowego.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor dodał/a bota $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor utworzył/a rolę $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor zaktualizował/a rolę $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor usunął/a rolę $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor utworzył/a zaproszenie $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor utworzył/a zaproszenie $target na kanał $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor zaktualizował/a zaproszenie $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor zaktualizował/a zaproszenie $target na kanał $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor usunął/a zaproszenie $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor usunął/a zaproszenie $target na kanał $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor utworzył/a webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor zaktualizował/a webhook $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor usunął/a webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor dodał emotikonę $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor zaktualizował emotikonę $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor usunął emotikonę $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor dodał naklejkę $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor zaktualizował naklejkę $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor usunął naklejkę $target.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor usunął wiadomość.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor usunął wiadomość na kanale $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor usunął wiele wiadomości.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor usunął $count wiadomości.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor usunął wiele wiadomości na kanale $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor usunął $count wiadomości na kanale $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor przypiął wiadomość.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor przypiął wiadomość na kanale $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor odpiął wiadomość.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor odpiął wiadomość na kanale $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor wykonał akcję audytu na $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Zaktualizowano $field z $oldValue na $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Ustawiono $field na $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Usunięto $field (było $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Zaktualizowano $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Zmieniono nazwę społeczności na $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Zaktualizowano ikonę społeczności.';

  @override
  String get auditLogChangePausedInvites => 'Wstrzymano zaproszenia.';

  @override
  String get auditLogChangeResumedInvites => 'Wznowiono zaproszenia.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Włączono odłączony baner.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Wyłączono odłączony baner.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Zezwolono na elastyczne nazwy kanałów tekstowych.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Przestano zezwalać na elastyczne nazwy kanałów tekstowych.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Ukryto koronę właściciela społeczności.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Przestano ukrywać koronę właściciela społeczności.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Zezwolono innym na klonowanie emoji tej społeczności.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Przestano zezwalać innym na klonowanie emoji tej społeczności.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Zezwolono innym na klonowanie naklejek tej społeczności.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Przestano zezwalać innym na klonowanie naklejek tej społeczności.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Zmieniono nazwę kanału na $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Usunięto temat.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Zaktualizowano temat do $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Włączono treści dla dorosłych.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Wyłączono treści dla dorosłych.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Ustawiono pseudonim na $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Usunięto pseudonim $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Wyciszono członka.';

  @override
  String get auditLogChangeUnmutedMember => 'Od-wyciszono członka.';

  @override
  String get auditLogChangeDeafenedMember => 'Wyłączono dźwięk członkowi.';

  @override
  String get auditLogChangeUndeafenedMember => 'Włączono dźwięk członkowi.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Dodano $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Usunięto $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Ustawiono ikonę roli na $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Zmieniono ikonę roli z $oldEmoji na $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Usunięto ikonę roli';

  @override
  String get auditLogChangeRoleIconSet => 'Ustawiono niestandardową ikonę roli';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Zmieniono niestandardową ikonę roli';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Usunięto niestandardową ikonę roli';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanał: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Wiadomość: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Zaproszony przez $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count wiadomości.',
      one: 'Usunięto $count wiadomość.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count członków.',
      one: 'Usunięto $count członka.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'To zaproszenie nigdy nie wygasa.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Przyznaje tymczasowe członkostwo.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Przyznaje stałe członkostwo.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Wyświetlaj wszystkie webhooki skonfigurowane w społeczności i zarządzaj nimi.';

  @override
  String get guildSettingsWebhooksEmpty => 'Brak webhooków';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Ta społeczność nie ma jeszcze żadnych webhooków. Utwórz jeden, przechodząc do $channelSettingsPath.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Potrzebujesz uprawnienia „$permission”, aby wyświetlać i edytować webhooki dla tej społeczności.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Nie udało się załadować webhooków';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Wystąpił błąd podczas ładowania webhooków. Spróbuj ponownie.';

  @override
  String get guildSettingsWebhooksUpdated => 'Zaktualizowano webhooki';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Nie udało się zaktualizować webhooków';

  @override
  String get guildSettingsUnknownChannel => 'Nieznany kanał';

  @override
  String get guildSettingsCopiedUrl => 'URL skopiowany do schowka';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Umieść swoją społeczność w sekcji „Odkrywaj”, aby inni mogli ją znaleźć i dołączyć.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'Za mało członków';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count członka',
      many: '$count członków',
      few: '$count członków',
      one: '$count członka',
    );
    return 'Twoja społeczność musi mieć co najmniej $_temp0, zanim będzie mogła pojawić się w sekcji „Odkrywaj”.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Status:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Oczekujące';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Zatwierdzone';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Odrzucone';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Usunięto';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Powód: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Twoja społeczność jest widoczna w sekcji „Odkrywaj”. Poniżej możesz zaktualizować szczegóły wpisu lub go wycofać, aby usunąć społeczność z tej sekcji.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Twoje zgłoszenie oczekuje na rozpatrzenie. Nadal możesz zaktualizować szczegóły wpisu lub wycofać zgłoszenie.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategoria';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Wybierz kategorię, która najlepiej opisuje Twoją społeczność. Możesz to zmienić w dowolnym momencie.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Język podstawowy';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Język używany przez większość Twojej społeczności. Służy do filtrowania wyników w sekcji „Odkrywaj”.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Opis';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Opisz tematykę swojej społeczności';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'Opis jest wymagany.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Opis musi mieć co najmniej $minLength znaków.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Opis musi mieć maksymalnie $maxLength znaków.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Własne tagi';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Tagi pomagają innym znaleźć Twoją społeczność. Możesz dodać ich maksymalnie $maxTags, a pojawiają się, gdy ktoś szuka w sekcji „Odkrywaj”.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'Dodaj tag i naciśnij Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Dodaj';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Usuń tag $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'Nie udało się dodać tagu';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Tagi muszą mieć od 2 do $maxLength znaków alfanumerycznych.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Maksymalna liczba tagów, które możesz dodać: $maxTags.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Zastosuj';

  @override
  String get guildSettingsDiscoverySave => 'Zapisz';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Wycofaj';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Wysłano zgłoszenie do sekcji „Odkrywaj”';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Zaktualizowano wpis w sekcji „Odkrywaj”';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Wycofano zgłoszenie do sekcji „Odkrywaj”';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Nie udało się wycofać zgłoszenia';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Spróbuj ponownie za chwilę.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Szukaj po nazwie użytkownika lub ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count członków';
  }

  @override
  String get guildMembersRecentTitle => 'Ostatni członkowie';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Wyświetlono $displayedCount z $totalCount wszystkich członków';
  }

  @override
  String get guildMembersSort => 'Sortuj';

  @override
  String get guildSettingsMembersSortNewest => 'Najpierw najnowsze';

  @override
  String get guildMembersSortOldest => 'Od najstarszych';

  @override
  String get guildMembersColumnName => 'Nazwa';

  @override
  String get guildMembersColumnMemberSince => 'Członek od';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Dołączenie do $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Metoda dołączenia';

  @override
  String get guildMembersColumnRoles => 'Role';

  @override
  String get guildMembersFilterMemberSince => 'Filtruj według daty dołączenia';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filtruj według daty utworzenia konta';

  @override
  String get guildMembersFilterJoinMethod => 'Filtruj według metody dołączenia';

  @override
  String get guildMembersFilterRoles => 'Filtruj według ról';

  @override
  String get guildMembersFilterAll => 'Wszystkie';

  @override
  String get guildMembersFilterPast1Hour => 'Ostatnia godzina';

  @override
  String get guildMembersFilterPast24Hours => 'Ostatnie 24 godziny';

  @override
  String get guildMembersFilterPast7Days => 'Ostatnie 7 dni';

  @override
  String get guildMembersFilterPast2Weeks => 'Ostatnie 2 tygodnie';

  @override
  String get guildMembersFilterPast3Weeks => 'Ostatnie 3 tygodnie';

  @override
  String get guildMembersFilterPast4Weeks => 'Ostatnie 4 tygodnie';

  @override
  String get guildMembersFilterPast3Months => 'Ostatnie 3 miesiące';

  @override
  String get guildMembersFilterCustomRange => 'Zakres niestandardowy...';

  @override
  String get guildMembersDateRangeTitle => 'Niestandardowy zakres dat';

  @override
  String get guildMembersDateAfter => 'Po dacie';

  @override
  String get guildMembersDateBefore => 'Przed datą';

  @override
  String get guildMembersClearAll => 'Wyczyść wszystko';

  @override
  String get guildMembersRowsPerPage => 'Wiersze na stronę';

  @override
  String get guildMembersEmptySearch => 'Nikt nie pasuje do tego wyszukiwania.';

  @override
  String get guildMembersLoadError =>
      'Wystąpił błąd podczas ładowania członków. Spróbuj ponownie później.';

  @override
  String get guildMembersIndexing => 'Indeksowanie członków…';

  @override
  String get guildMembersJoinSourceCreator => 'Twórca społeczności';

  @override
  String get guildMembersJoinSourceInvite => 'Zaproś';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Zaproś ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Zaproszony przez $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Niestandardowy adres URL';

  @override
  String get guildMembersJoinSourceBotInvite => 'Zaproszenie bota';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Administrator platformy';

  @override
  String get guildMembersJoinSourceDiscovery => 'Odkrywaj';

  @override
  String get guildMembersJoinMethodUnknown => 'Nieznany';

  @override
  String get guildMembersCommunityOwner => 'Właściciel społeczności';

  @override
  String get guildMembersViewAllRoles => 'Wyświetl wszystkie role';

  @override
  String get guildMembersJoinedJustNow => 'Przed chwilą';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minut temu',
      one: '$count minutę temu',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godzin temu',
      one: '$count godzinę temu',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Członkowie';

  @override
  String get guildSettingsInvitesTitle => 'Zaproszenia';

  @override
  String get guildSettingsInvitesDescription =>
      'Wyświetl wszystkie zaproszenia do tej społeczności. Aby utworzyć nowe zaproszenie, przejdź do kanału i użyj przycisku zaproszenia.';

  @override
  String get guildSettingsInvitesEmpty => 'Brak linków z zaproszeniami';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Ta społeczność nie ma jeszcze żadnych linków z zaproszeniami. Przejdź do kanału i utwórz zaproszenie, aby zaprosić osoby.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Nie udało się wczytać zaproszeń';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Wystąpił błąd podczas ładowania zaproszeń. Spróbuj ponownie.';

  @override
  String get guildSettingsInvitesTryAgain => 'Spróbuj ponownie';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Pokaż datę utworzenia zamiast daty ważności';

  @override
  String get guildSettingsInvitesPauseInvites => 'Wstrzymaj zaproszenia';

  @override
  String get guildSettingsInvitesEnableInvites => 'Włącz zaproszenia';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Wstrzymaj zaproszenia do tej społeczności';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Włącz zaproszenia dla tej społeczności';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Wstrzymać zaproszenia? Nowi użytkownicy nie będą mogli dołączyć przez linki z zaproszeniami, dopóki ich ponownie nie włączysz. Nie wpłynie to na obecnych członków.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Włączyć zaproszenia? Użytkownicy będą mogli ponownie dołączać do tej społeczności za pomocą linków z zaproszeniami.';

  @override
  String get guildSettingsInvitesPause => 'Wstrzymaj';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Zaproszenia do tej społeczności są wstrzymane.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Zaproszenia są wstrzymane, ponieważ $productName wykrył potencjalny nalot. Nowi użytkownicy nie mogą teraz dołączyć.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Zapraszający:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanał:';

  @override
  String get guildSettingsInvitesLabelCode => 'Kod:';

  @override
  String get guildSettingsInvitesLabelUses => 'Użycia:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Utworzono:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Wygasa:';

  @override
  String get guildSettingsInvitesUnknown => 'Nieznany';

  @override
  String get guildSettingsInvitesNoCategory => 'Bez kategorii';

  @override
  String get guildSettingsInvitesExpired => 'Wygasło';

  @override
  String get guildSettingsInvitesNever => 'Nigdy';

  @override
  String get guildSettingsInvitesCopyLink => 'Kopiuj link z zaproszeniem';

  @override
  String get guildSettingsInvitesRevoke => 'Anuluj zaproszenie';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Nie udało się odwołać zaproszenia';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Link może nadal działać. Spróbuj ponownie za chwilę.';

  @override
  String get guildSettingsBansDescription =>
      'Wyświetlaj zbanowanych użytkowników i zarządzaj nimi.';

  @override
  String get guildSettingsBansSearchHint => 'Szukaj zbanowanych';

  @override
  String get guildSettingsBansEmpty => 'Brak zbanowanych użytkowników.';

  @override
  String get guildSettingsBanExpiresLabel => 'Wygasa';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Nie znaleziono banów pasujących do wyszukiwania.';

  @override
  String get guildSettingsBanDetailsTitle => 'Szczegóły bana';

  @override
  String get guildSettingsBanViewDetails => 'Wyświetl szczegóły';

  @override
  String get guildSettingsBannedOn => 'Zbanowano';

  @override
  String get guildSettingsBannedBy => 'Zbanowany przez';

  @override
  String get guildSettingsRevokeBanTitle => 'Cofnij bana';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Czy na pewno chcesz cofnąć bana dla $displayName? Będzie mógł ponownie dołączyć do społeczności.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Cofnięto bana dla $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Ustawienia społeczności';

  @override
  String get guildSettingsDeleteCommunity => 'Usuń społeczność';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Czy na pewno chcesz usunąć tę społeczność? Tej operacji nie można cofnąć. Wszystkie kanały, wiadomości i ustawienia zostaną trwale usunięte.';

  @override
  String get guildSettingsCommunityDeleted => 'Społeczność usunięta';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Nie udało się usunąć tej społeczności';

  @override
  String get guildSettingsCategoryExpressions => 'Wyrażenia';

  @override
  String get guildSettingsCategoryCommunity => 'Społeczność';

  @override
  String get guildSettingsCategoryIntegrations => 'Integracje';

  @override
  String get guildSettingsCategoryPeople => 'Osoby';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Identyfikacja wizualna';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Zaktualizuj swój ikonę, nazwę, baner i tło zaproszenia';

  @override
  String get guildSettingsOverviewBannerUpload => 'Prześlij baner';

  @override
  String get guildSettingsOverviewIdleTitle => 'Ustawienia nieaktywności';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Skonfiguruj kanał AFK i limit czasu';

  @override
  String get guildSettingsOverviewSystemTitle => 'System i powitanie';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Wybierz miejsce docelowe dla wiadomości systemowych i powitalnych';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Domyślne powiadomienia';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Społeczności liczące ponad 250 osób mają wymuszone ustawienie „tylko wzmianki”. Twoje pierwotne ustawienie zostanie zachowane i przywrócone, jeśli liczba członków społeczności spadnie poniżej 250.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Zezwalaj na elastyczne nazwy kanałów tekstowych';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Ukryj koronę właściciela społeczności';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Odłączony baner';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Wyświetla baner w osobnej sekcji pod nagłówkiem społeczności.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Prześlij ikonę';

  @override
  String get guildSettingsOverviewRemoveImage => 'Usuń';

  @override
  String get guildSettingsOverviewSplashTitle => 'Tło zaproszenia';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Tło podglądu zaproszenia na czacie';

  @override
  String get guildSettingsOverviewUploadBackground => 'Prześlij tło';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Brak baneru społeczności';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Brak tła zaproszenia';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Podgląd';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Zobacz, jak Twoje zaproszenie wygląda dla odwiedzających.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Nazwy kanałów tekstowych';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Korona właściciela społeczności';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Skonfiguruj, czy ikona korony jest wyświetlana obok właściciela społeczności';

  @override
  String get guildSettingsSplashCardAlignment => 'Wyrównanie karty';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Wyśrodkuj';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Do lewej';

  @override
  String get guildSettingsSplashAlignmentRight => 'Do prawej';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Dotyczy tylko szerokich ekranów.';

  @override
  String get permissionReadMessageHistory => 'Czytanie historii wiadomości';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Zmień to, co mogą widzieć użytkownicy bez uprawnienia „$permission”';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Użyj dedykowanego okna, aby ustawić datę graniczną historii wiadomości dla członków, którzy nie mają uprawnienia $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Otwórz ustawienia progu historii wiadomości';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Próg historii wiadomości';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Włącz próg historii wiadomości';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Data graniczna';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Członkowie bez uprawnienia „Czytaj historię wiadomości” mogą przeglądać wiadomości wysłane po tej dacie.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Próg historii wiadomości zaktualizowany';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Zezwalaj na wielkie litery i spacje w nazwach kanałów tekstowych. Wyłączenie ogranicza nazwy do małych liter z łącznikami i podkreśleniami.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Ukrywa ikonę korony obok właściciela społeczności na wszystkich ekranach.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Animowane ikony wymagają funkcji społeczności „Animowana ikona”.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Animowane grafiki nagłówka wymagają funkcji społeczności „Animowana grafika nagłówka”.';

  @override
  String get guildSettingsAfkChannel => 'Kanał AFK / nieaktywności';

  @override
  String get guildSettingsAfkChannelHint =>
      'Przenieś członków do tego kanału, gdy są AFK.';

  @override
  String get guildSettingsNoAfkChannel => 'Brak kanału AFK';

  @override
  String get guildSettingsAfkTimeout => 'Limit czasu bezczynności';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minuta';

  @override
  String get guildSettingsAfkTimeout5Min => '5 minut';

  @override
  String get guildSettingsAfkTimeout15Min => '15 minut';

  @override
  String get guildSettingsAfkTimeout30Min => '30 minut';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 godzina';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds sekund';
  }

  @override
  String get guildSettingsSystemChannel => 'Kanał docelowy';

  @override
  String get guildSettingsSystemChannelHint =>
      'Wiadomości powitalne i systemowe pojawią się tutaj.';

  @override
  String get guildSettingsNoSystemChannel => 'Brak kanału systemowego';

  @override
  String get guildSettingsHideJoinMessages => 'Ukryj wiadomości o dołączeniu';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Ukrywa wiadomości o dołączeniu na kanale docelowym.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Domyślne ustawienia powiadomień';

  @override
  String get guildSettingsNotificationsAll => 'Wszystkie wiadomości';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Powiadamiaj o wszystkich wiadomościach';

  @override
  String get guildSettingsNotificationsMentions => 'Tylko wzmianki';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Powiadamiaj tylko o wzmiankach';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks. 10 MB. Minimum: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks. 10 MB. Minimum: 960×540px (16:9). Wyświetlane w osadzeniach zaproszeń na czacie.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Filtrowanie treści';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Automatycznie sprawdzaj wiadomości pod kątem treści o jednoznacznie seksualnym charakterze w kanałach nieoznaczonych jako przeznaczone dla dorosłych.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Społeczności widoczne w sekcji „Odkrywaj” muszą skanować wiadomości wszystkich członków. Nie możesz zmienić tego ustawienia, dopóki Twoja społeczność jest widoczna w sekcji „Odkrywaj”.';

  @override
  String get guildSettingsContentFilterOff => 'Wyłączone';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Pozwól społeczności na samodzielną moderację';

  @override
  String get guildSettingsContentFilterNoRole => 'Filtruj członków bez ról';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Sugerowane dla większości społeczności';

  @override
  String get guildSettingsContentFilterAll => 'Filtruj wszystkich';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Maksymalna ochrona dla przestrzeni przyjaznych rodzinie';

  @override
  String get guildSettingsContentWarningToggle => 'Pokaż ostrzeżenie o treści';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Przełącza monit o zgodę przed wejściem do dowolnego kanału.';

  @override
  String get guildSettingsContentWarningText => 'Własny tekst ostrzeżenia';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Zawiera treści wrażliwe.';

  @override
  String get guildSettingsModeration2faTitle => 'Wymóg 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Wymagaj uwierzytelniania dwuskładnikowego od moderatorów, zanim będą mogli banować, wyrzucać, wyciszać lub usuwać wiadomości.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Wymagaj 2FA dla działań moderacyjnych';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Włącz uwierzytelnianie dwuskładnikowe na swoim koncie, aby zmienić to ustawienie';

  @override
  String get guildSettingsEmojiSearchHint => 'Szukaj emoji';

  @override
  String get guildSettingsEmojiUploadTitle => 'Prześlij emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Miejsca na emoji';

  @override
  String get guildSettingsEmojiDropZone =>
      'Przeciągnij i upuść pliki emoji tutaj';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Nie udało się załadować emoji. Spróbuj ponownie później.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Nie znaleziono emoji pasujących do wyszukiwania.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Osiągnięto maksymalną liczbę emoji. Usuń niektóre istniejące emoji, aby zrobić miejsce.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Nazwy emoji muszą mieć co najmniej 2 znaki i mogą zawierać litery, cyfry oraz podkreślenia. Pliki emoji muszą mieć rozmiar mniejszy niż $maxSize. Statyczne obrazy są automatycznie skalowane do 128×128 pikseli i kompresowane. Animowane emoji i pliki SVG muszą już mieścić się w limicie.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Niektórych emoji nie udało się dodać';

  @override
  String get guildSettingsEmojiRenameTitle => 'Zmień nazwę emoji';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2–32 znaków, litery, cyfry, podkreślenia.';

  @override
  String get guildSettingsEmojiColumnName => 'Nazwa';

  @override
  String get guildSettingsEmojiColumnUploader => 'Przesłane przez';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Usuń emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Usunąć :$name:? Nie można tego cofnąć.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Usuń to emoji z magazynu plików i sieci CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Nazwa emoji musi mieć co najmniej 2 znaki';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Nazwa emoji może mieć maksymalnie 32 znaki';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Nieprawidłowa nazwa emoji';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Nie udało się zmienić nazwy tego emoji';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Nie udało się usunąć tego emoji';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Zezwól innym na klonowanie Twoich emoji';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Gdy ta opcja jest włączona, członkowie innych społeczności mogą używać skrótu \"Klonuj\" w aplikacji, aby skopiować Twoje niestandardowe emoji. Nie uniemożliwia im to zapisania obrazu i samodzielnego przesłania go.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Zezwól innym na klonowanie Twoich naklejek';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Gdy ta opcja jest włączona, członkowie innych społeczności mogą używać w aplikacji skrótu \"Klonuj\" (za pomocą jednego kliknięcia) na Twoich niestandardowych naklejkach. Nie uniemożliwia im to zapisania obrazu i samodzielnego przesłania go.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Tylko członkowie z uprawnieniem „$permission” mogą to zmienić.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Nie udało się zaktualizować klonowania emoji';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Nie udało się zaktualizować klonowania naklejek';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Emotikony nieanimowane ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Emotikony animowane ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Szukaj naklejek';

  @override
  String get guildSettingsStickerSlotsTitle => 'Miejsca na naklejki';

  @override
  String get guildSettingsStickerUploadTitle => 'Prześlij naklejkę';

  @override
  String get guildSettingsStickerDropZone =>
      'Przeciągnij i upuść plik naklejki tutaj (pojedynczo)';

  @override
  String get guildSettingsStickerDensity => 'Gęstość naklejek';

  @override
  String get guildSettingsStickerDensityCozy => 'Wygodny';

  @override
  String get guildSettingsStickerDensityCompact => 'Kompaktowy';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Nie udało się wczytać naklejek';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Wystąpił błąd podczas ładowania naklejek. Spróbuj ponownie.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Nie znaleziono naklejek pasujących do wyszukiwania.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Osiągnięto maksymalną liczbę naklejek. Usuń niektóre istniejące naklejki, aby zrobić miejsce.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Naklejki są zapisywane w rozdzielczości 320x320 pikseli i muszą mieć rozmiar mniejszy niż $maxSize. Statyczne obrazy są automatycznie zmieniane do odpowiedniego rozmiaru i kompresowane. Animowane naklejki i pliki SVG muszą już spełniać ten limit.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Dodaj naklejkę';

  @override
  String get guildSettingsStickerEditTitle => 'Edytuj naklejkę';

  @override
  String get guildSettingsStickerNameLabel => 'Nazwa';

  @override
  String get guildSettingsStickerNameHint => 'Moja wspaniała naklejka';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Opis';

  @override
  String get guildSettingsStickerDescriptionHint => 'Opisz naklejkę';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Tagi ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Dodaj tag';

  @override
  String get guildSettingsStickerTagAdd => 'Dodaj';

  @override
  String get guildSettingsStickerNameRequired => 'Nazwa jest wymagana';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Nazwa musi mieć co najmniej 2 znaki';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Nazwa musi mieć maksymalnie 30 znaków';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Opis musi mieć maksymalnie 500 znaków';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Nie udało się utworzyć tej naklejki';

  @override
  String get guildSettingsStickerDeleteTitle => 'Usuń naklejkę';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Usunąć „$name”? Tej operacji nie można cofnąć.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Usuń tę naklejkę z magazynu plików i sieci CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Nie udało się usunąć tej naklejki';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Aby utworzyć webhook, otwórz $channelSettingsPath. Możesz tu nadal edytować i organizować wszystkie istniejące webhooki.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Zbanowani użytkownicy';

  @override
  String get guildSettingsInvitesTableInviter => 'Zapraszający';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanał';

  @override
  String get guildSettingsInvitesTableCode => 'Kod';

  @override
  String get guildSettingsInvitesTableUses => 'Użycia';

  @override
  String get guildSettingsInvitesTableCreated => 'Utworzono';

  @override
  String get guildSettingsInvitesTableExpires => 'Wygasa';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filtruj według użytkownika';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filtruj według działania';

  @override
  String get createDm => 'Utwórz rozmowę prywatną';

  @override
  String get createGroupDm => 'Utwórz czat grupowy';

  @override
  String get createDmNewMessage => 'Nowa wiadomość';

  @override
  String get createDmSelectFriends => 'Wybierz znajomych';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Wybierz znajomych, do których chcesz wysłać wiadomość.';

  @override
  String get createDmSearchFriends => 'Szukaj znajomych';

  @override
  String get createDmNoFriendsFound => 'Nie znaleziono znajomych';

  @override
  String get createDmNoFriendsYet => 'Nie masz jeszcze znajomych';

  @override
  String get createDmClaimToStartDms =>
      'Dokończ rejestrację konta, aby rozpoczynać rozmowy prywatne.';

  @override
  String get createDmVerifyToStartDms =>
      'Zweryfikuj swój adres e-mail, aby rozpoczynać rozmowy prywatne.';

  @override
  String get createDmVerifyYourEmail => 'Zweryfikuj swój adres e-mail';

  @override
  String get createDmNewGroup => 'Nowa grupa';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Utwórz nową grupę z $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Potwierdź nową grupę';

  @override
  String get createDmCreateNewGroup => 'Utwórz nową grupę';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Usuń $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Masz już grupę z tymi użytkownikami. Na pewno chcesz utworzyć nową? To też w porządku!';

  @override
  String get createDmNoActivityYet => 'Brak aktywności';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Niektórych użytkowników nie można dodać';

  @override
  String get createDmCreateWithoutThem => 'Utwórz bez nich';

  @override
  String get createDmUnaddableIntro =>
      'Następujących osób nie można dodać do tego czatu grupowego:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Utworzyć czat grupowy z pozostałymi $count odbiorcami i pominąć pozostałych?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Nie pozostał żaden odbiorca, z którym można utworzyć czat grupowy.';

  @override
  String get createDmUnaddableUserNotFound => 'Nie znaleziono użytkownika';

  @override
  String get createDmUnaddableBlocked =>
      'Nie możesz wysłać wiadomości do tego użytkownika';

  @override
  String get createDmUnaddableNotFriends =>
      'Nie jest na Twojej liście znajomych';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Nie zezwala na dodawanie do czatów grupowych';

  @override
  String get dmListMessagesTitle => 'Wiadomości';

  @override
  String get dmListDirectMessagesTitle => 'Wiadomości prywatne';

  @override
  String get dmListFriendsButton => 'Znajomi';

  @override
  String get keybindsSearchShortcuts => 'Szukaj skrótów';

  @override
  String get keybindSectionDefaults => 'Domyślne';

  @override
  String get keybindSectionMessages => 'Wiadomości';

  @override
  String get keybindSectionNavigation => 'Nawigacja';

  @override
  String get keybindSectionDragAndDrop => 'Przeciągnij i upuść';

  @override
  String get keybindSectionChat => 'Czat';

  @override
  String get keybindSectionVoiceAndVideo => 'Połączenia głosowe i wideo';

  @override
  String get keybindSectionMisc => 'Różne';

  @override
  String get keybindActionShowShortcutsList =>
      'Pokaż listę skrótów klawiaturowych';

  @override
  String get keybindActionCopyText => 'Kopiuj tekst';

  @override
  String get keybindActionMarkUnread => 'Oznacz jako nieprzeczytane';

  @override
  String get keybindActionFocusTextarea => 'Przejdź do pola tekstowego';

  @override
  String get keybindActionSwitchCommunities =>
      'Przełączaj się między społecznościami';

  @override
  String get keybindActionSwitchChannels => 'Przełączaj kanały';

  @override
  String get keybindActionHistoryBack =>
      'Cofnij w historii przeglądanych kanałów';

  @override
  String get keybindActionHistoryForward =>
      'Przejdź do przodu w historii przeglądanych kanałów';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Przeskocz między nieprzeczytanymi kanałami';

  @override
  String get keybindActionJumpMentionChannels =>
      'Przeskocz między nieprzeczytanymi kanałami ze wzmiankami';

  @override
  String get keybindActionJumpCurrentCall => 'Przejdź do bieżącej rozmowy';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Przełącz między ostatnią społecznością a wiadomościami prywatnymi';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Przełącz na poprzednią społeczność lub wiadomości prywatne';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Przełącz na następną społeczność lub wiadomości prywatne';

  @override
  String get keybindActionGoToDms => 'Przejdź do wiadomości prywatnych';

  @override
  String get keybindActionGoToFirstCommunity =>
      'Przejdź do pierwszej społeczności';

  @override
  String get keybindActionGoToSecondCommunity =>
      'Przejdź do drugiej społeczności';

  @override
  String get keybindActionGoToThirdCommunity =>
      'Przejdź do trzeciej społeczności';

  @override
  String get keybindActionGoToFourthCommunity =>
      'Przejdź do czwartej społeczności';

  @override
  String get keybindActionGoToFifthCommunity =>
      'Przejdź do piątej społeczności';

  @override
  String get keybindActionGoToSixthCommunity =>
      'Przejdź do szóstej społeczności';

  @override
  String get keybindActionGoToSeventhCommunity =>
      'Przejdź do siódmej społeczności';

  @override
  String get keybindActionGoToEighthCommunity =>
      'Przejdź do ósmej społeczności';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Otwórz/zamknij szybkie przełączanie';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Utwórz społeczność lub dołącz do istniejącej';

  @override
  String get keybindActionStartDragAndDrop =>
      'Rozpocznij przeciąganie i upuszczanie';

  @override
  String get keybindActionMove => 'Przenieś';

  @override
  String get keybindActionDropItem => 'Upuść przedmiot';

  @override
  String get keybindActionCancel => 'Anuluj';

  @override
  String get keybindActionMarkCommunityRead =>
      'Oznacz społeczność jako przeczytaną';

  @override
  String get keybindActionMarkChannelRead => 'Oznacz kanał jako przeczytany';

  @override
  String get keybindActionStartGroupDm => 'Rozpocznij czat grupowy';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Otwórz/zamknij panel przypiętych wiadomości';

  @override
  String get keybindActionToggleInbox => 'Otwórz/zamknij skrzynkę odbiorczą';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Oznacz górny kanał skrzynki odbiorczej jako przeczytany';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Oznacz wszystkie kanały w skrzynce odbiorczej jako przeczytane';

  @override
  String get keybindActionToggleMemberList =>
      'Otwórz/zamknij listę członków lub czat głosowy';

  @override
  String get keybindActionToggleEmojiPicker => 'Otwórz/zamknij panel emoji';

  @override
  String get keybindActionToggleGifPicker => 'Otwórz/zamknij panel GIF-ów';

  @override
  String get keybindActionToggleStickerPicker =>
      'Otwórz/zamknij panel naklejek';

  @override
  String get keybindActionScrollChatUp => 'Przewiń czat w górę';

  @override
  String get keybindActionScrollChatDown => 'Przewiń czat w dół';

  @override
  String get keybindActionJumpOldestUnread =>
      'Przejdź do najstarszej nieprzeczytanej wiadomości';

  @override
  String get keybindActionFocusComposer => 'Przejdź do pola tekstowego';

  @override
  String get keybindActionUploadFile => 'Prześlij plik';

  @override
  String get keybindActionCopyChannelLink => 'Kopiuj link do kanału';

  @override
  String get keybindActionToggleSavedMedia =>
      'Otwórz/zamknij panel zapisanych multimediów';

  @override
  String get keybindActionSendVoiceMessage => 'Wyślij wiadomość głosową';

  @override
  String get keybindActionAnswerCall => 'Odbierz połączenie przychodzące';

  @override
  String get keybindActionDeclineCall => 'Odrzuć połączenie przychodzące';

  @override
  String get keybindActionStartDmCall =>
      'Rozpocznij rozmowę na czacie prywatnym lub grupowym';

  @override
  String get keybindActionToggleSoundboard => 'Otwórz/zamknij panel dźwięków';

  @override
  String get keybindActionToggleCompactCallView =>
      'Rozwiń lub zwiń kompaktowy widok połączenia';

  @override
  String get keybindActionPushToTalkPriority => 'Naciśnij i mów (priorytet)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Priorytet aktywności głosowej';

  @override
  String get keybindActionOpenHelp => 'Otwórz pomoc';

  @override
  String get keybindActionSearchMessages => 'Szukaj wiadomości';

  @override
  String get keybindActionOpenContextMenu => 'Otwórz menu kontekstowe';

  @override
  String get keybindActionOpenSettings => 'Otwórz ustawienia';

  @override
  String get keybindActionOpenThemeStudio =>
      'Otwórz wyskakujące okienko studia motywów';

  @override
  String get keybindActionZoomIn => 'Powiększ';

  @override
  String get keybindActionZoomOut => 'Pomniejsz';

  @override
  String get keybindActionZoomReset => 'Resetuj powiększenie';

  @override
  String get clipboardPasteFailed =>
      'Nie udało się wkleić. Schowek był pusty lub zablokowany dla tej aplikacji.';

  @override
  String get homeQuickActionDms => 'PW';

  @override
  String get assistantNeedsLogin => 'Open the app and sign in first.';

  @override
  String get assistantNotInVoice => 'Nie jesteś w trakcie rozmowy.';

  @override
  String get assistantNotFound => 'Couldn\'t find that.';

  @override
  String get assistantDmsDisabled =>
      'Wiadomości prywatne są wyłączone w tej instancji.';

  @override
  String get assistantFailed => 'Couldn\'t complete that.';

  @override
  String get assistantOkMuted => 'Mikrofon wyciszony.';

  @override
  String get assistantOkUnmuted => 'Mikrofon włączony.';

  @override
  String get assistantOkLeftVoice => 'Opuszczono kanał głosowy.';

  @override
  String get assistantOkJoinedVoice => 'Dołączam do kanału głosowego.';

  @override
  String get assistantOkStartedCall => 'Rozpoczynam połączenie.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Status ustawiony na $status.';
  }

  @override
  String get assistantOkOpened => 'Opening the app.';

  @override
  String get assistantOkMessageSent => 'Wiadomość wysłana.';

  @override
  String get assistantOkCustomStatusSet =>
      'Status niestandardowy zaktualizowany.';

  @override
  String get assistantOkCustomStatusCleared =>
      'Status niestandardowy wyczyszczony.';

  @override
  String get guildNavbarAnnouncementChannel => 'Kanał z ogłoszeniami';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Publikuj aktualizacje, które inne Społeczności mogą obserwować na swoich kanałach';

  @override
  String get channelDetailsAnnouncementChannel => 'Kanał z ogłoszeniami';

  @override
  String get channelSettingsAnnouncementChannel => 'Kanał z ogłoszeniami';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Pozwala innym społecznościom obserwować ten kanał i otrzymywać kopie tego, co publikujesz.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Przestać być kanałem z ogłoszeniami?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kanału obserwuje ten kanał. Po przekształceniu go w kanał tekstowy te obserwacje zostaną usunięte.',
      many:
          '$count kanałów obserwuje ten kanał. Po przekształceniu go w kanał tekstowy te obserwacje zostaną usunięte.',
      few:
          '$count kanały obserwują ten kanał. Po przekształceniu go w kanał tekstowy te obserwacje zostaną usunięte.',
      one:
          '$count kanał obserwuje ten kanał. Po przekształceniu go w kanał tekstowy ta obserwacja zostanie usunięta.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Przekształcenie tego kanału w kanał tekstowy usunie obserwacje wszystkich kanałów, które go obserwują.';

  @override
  String get channelSettingsConvertChannel => 'Konwertuj';

  @override
  String get channelSettingsConvertFailed =>
      'Nie można przekonwertować tego kanału';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Inne kanały nadal obserwują ten kanał. Usuń te obserwacje przed konwersją.';

  @override
  String get channelMenuFollow => 'Obserwuj kanał';

  @override
  String get channelFollowTitle => 'Obserwuj ten kanał';

  @override
  String get channelFollowBody =>
      'Wybierz, gdzie mają trafiać publikowane wiadomości. Możesz przestać obserwować w dowolnym momencie w Ustawieniach społeczności → Webhooki.';

  @override
  String get channelFollowCommunity => 'Społeczność';

  @override
  String get channelFollowChannel => 'Kanał';

  @override
  String get channelFollowAgeWarning =>
      'To jest kanał z ograniczeniami wiekowymi. Aktualizacje mogą trafiać tylko do kanałów z ograniczeniami wiekowymi.';

  @override
  String get channelFollowContentWarning =>
      'Ten kanał ma ostrzeżenie o treści. Aktualizacje mogą trafiać tylko do kanałów z ostrzeżeniem o treści lub ograniczeniem wiekowym.';

  @override
  String get channelFollowHiddenHint =>
      'Społeczności i kanały, w których nie możesz zarządzać webhookami, są ukryte.';

  @override
  String get channelFollowEmpty =>
      'Nie możesz zarządzać webhookami w żadnej społeczności. Poproś administratora o obserwowanie tego kanału.';

  @override
  String get channelFollowSubmit => 'Obserwuj';

  @override
  String get channelFollowFailed => 'Nie udało się zaobserwować tego kanału.';

  @override
  String get channelFollowSuccessTitle => 'Aktualizacje już nadchodzą!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Wiadomości opublikowane w $sourceName będą wyświetlane w #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Rozumiem!';

  @override
  String get channelFollowBarrier =>
      'Obserwuj ten kanał, aby otrzymywać te ogłoszenia na wybranym kanale.';

  @override
  String get channelHeaderFollow => 'Obserwuj kanał';

  @override
  String get chatMessagePublish => 'Opublikuj';

  @override
  String get chatMessagePublished => 'Opublikowano';

  @override
  String get chatMessagePublishConfirmTitle => 'Opublikować wiadomość?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Spowoduje to wysłanie kopii do każdego kanału, który obserwuje ten kanał.';

  @override
  String get chatMessagePublishedToast => 'Wiadomość opublikowana';

  @override
  String get chatMessageAlreadyPublished =>
      'Ta wiadomość została już opublikowana.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Nie udało się opublikować tej wiadomości';

  @override
  String get chatMessagePublishFailedBody =>
      'Coś poszło nie tak. Spróbuj ponownie za chwilę.';

  @override
  String get chatMessagePublishLimitTitle => 'Zwolnij';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Możesz ponownie opublikować za $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Publikujesz zbyt szybko. Spróbuj ponownie za chwilę.';

  @override
  String get chatMessageDeletePublished =>
      'Spowoduje to również usunięcie kopii wysłanych do kanałów obserwujących ten kanał.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Edytować opublikowaną wiadomość?';

  @override
  String get chatMessageEditPublishedBody =>
      'Spowoduje to zaktualizowanie kopii wysłanych do kanałów obserwujących ten kanał.';

  @override
  String get chatMessageEditPublishedSave => 'Zapisz';

  @override
  String get chatMessageEditLimitTitle => 'Zwolnij';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Możesz edytować tę opublikowaną wiadomość ponownie za $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Zbyt szybko edytujesz tę opublikowaną wiadomość. Spróbuj ponownie za chwilę.';

  @override
  String get chatMessageOriginalDeleted => '[Oryginalna wiadomość usunięta]';

  @override
  String get userTagCommunity => 'Społeczność';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username: ten kanał obserwuje teraz $source. Wiadomości publikowane tam będą pojawiać się tutaj.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username: ten kanał obserwuje teraz $source.';
  }

  @override
  String get publishNudgeNotSent => 'Nie wysłano jeszcze do obserwujących.';

  @override
  String get publishNudgeHideForever => 'Nie pokazuj ponownie';

  @override
  String get publishNudgeDismiss => 'Zamknij';

  @override
  String get channelSettingsFollowedChannels => 'Obserwowane kanały';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Kanały ogłoszeniowe, które ten kanał obserwuje. Przestań obserwować, aby nie otrzymywać kopii.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Kanały ogłoszeniowe obserwowane przez kanały w tej społeczności.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Z $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Aktualizacje są wstrzymane, ponieważ kanał źródłowy jest niedostępny.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Przestać obserwować $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Ten kanał przestanie otrzymywać kopie z tamtego kanału z ogłoszeniami.';

  @override
  String get channelSettingsUnfollow => 'Przestań obserwować';

  @override
  String get crosspostCommunityTitle => 'Społeczność';

  @override
  String get crosspostGoToCommunity => 'Przejdź do społeczności';

  @override
  String get crosspostJoinCommunity => 'Dołącz do społeczności';

  @override
  String get crosspostSourceFailed =>
      'Nie udało się załadować tej społeczności. Spróbuj ponownie za chwilę.';

  @override
  String crosspostMembers(int count) {
    return '$count członków';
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
      other: '$count minuty',
      many: '$count minut',
      few: '$count minuty',
      one: '$count minuta',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundy',
      many: '$count sekund',
      few: '$count sekundy',
      one: '$count sekunda',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Nieobsługiwany typ kanału';

  @override
  String get channelUnsupportedBody =>
      'Ta wersja aplikacji nie obsługuje tego typu kanału.';

  @override
  String get channelDetailsUnsupportedChannel => 'Nieobsługiwany kanał';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Posty uporządkowane według tematów i tagów';

  @override
  String get forumChannelTypeMedia => 'Multimedia';

  @override
  String get forumChannelTypeMediaDescription =>
      'Posty oparte na obrazach i filmach';

  @override
  String get forumNewPost => 'Nowy post';

  @override
  String get forumNewMediaPost => 'Nowy post z multimediami';

  @override
  String get forumSearchPosts => 'Szukaj postów';

  @override
  String get forumViewOptions => 'Sortowanie i widok';

  @override
  String get forumSearchIndexing =>
      'Wyszukiwanie w tej społeczności jest jeszcze przygotowywane. Posty pojawią się tutaj, gdy tylko będzie gotowe.';

  @override
  String get forumNoPosts => 'Brak jeszcze żadnych postów';

  @override
  String get forumNoPostsHint =>
      'Bądź pierwszą osobą, która rozpocznie tu rozmowę.';

  @override
  String get forumNoSearchResults =>
      'Nie znaleziono postów pasujących do Twojego wyszukiwania';

  @override
  String get forumNoSearchResultsHint =>
      'Spróbuj użyć innych słów lub wyczyść filtr tagów.';

  @override
  String get forumCreateFirstPost => 'Utwórz pierwszy post';

  @override
  String get forumOlderPosts => 'Starsze posty';

  @override
  String get forumPostsLoadFailed => 'Nie udało się załadować postów.';

  @override
  String get forumRetry => 'Spróbuj ponownie';

  @override
  String get forumPostPinned => 'Przypięty';

  @override
  String get forumPostLocked => 'Zablokowany';

  @override
  String get forumPostArchived => 'Zarchiwizowany';

  @override
  String get forumPostNewBadge => 'Nowe';

  @override
  String get forumPostStarterDeleted => 'Pierwotna wiadomość została usunięta.';

  @override
  String get forumPostBlockedAuthor => 'Post od zablokowanej osoby';

  @override
  String get threadBlockedAuthor => 'Wątek od zablokowanej osoby';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nowe wiadomości',
      one: '$count nowa wiadomość',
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
  String get forumPostReact => 'Dodaj domyślną reakcję';

  @override
  String get forumOpenPost => 'Otwórz post';

  @override
  String get forumEditTags => 'Edytuj tagi';

  @override
  String get forumSaveTags => 'Zapisz tagi';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wybierz maksymalnie $count tagu.',
      many: 'Wybierz maksymalnie $count tagów.',
      few: 'Wybierz maksymalnie $count tagi.',
      one: 'Wybierz maksymalnie $count tag.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Przypnij post';

  @override
  String get forumUnpinPost => 'Odepnij post';

  @override
  String get forumMarkPostRead => 'Oznacz jako przeczytane';

  @override
  String get forumReportPost => 'Zgłoś post';

  @override
  String get forumCopyPostLink => 'Kopiuj link';

  @override
  String get forumPostGuidelines => 'Wytyczne dotyczące postów';

  @override
  String get forumGuidelinesPlaceholder =>
      'Napisz, co i jak należy tutaj publikować.';

  @override
  String get forumPostTitle => 'Tytuł';

  @override
  String get forumPostMessage => 'Wiadomość';

  @override
  String get forumPostMessagePlaceholder =>
      'Napisz pierwszą wiadomość swojego posta';

  @override
  String get forumPostMediaPlaceholder => 'Dodaj podpis';

  @override
  String get forumPostTags => 'Tagi';

  @override
  String get forumPostTagsRequired => 'Tagi (wymagane)';

  @override
  String get forumPostAddMedia => 'Dodaj multimedia';

  @override
  String get forumPostAddFile => 'Dodaj plik';

  @override
  String get forumPostRemoveAttachment => 'Usuń załącznik';

  @override
  String get forumPostSubmit => 'Opublikuj';

  @override
  String get forumPostTitleRequired => 'Nadaj swojemu postowi tytuł.';

  @override
  String get forumPostMediaRequired =>
      'Dodaj co najmniej jeden obraz lub film, aby opublikować tutaj post.';

  @override
  String get forumPostContentRequired => 'Napisz wiadomość lub dodaj plik.';

  @override
  String get forumSortLatestActivity => 'Ostatnio aktywne';

  @override
  String get forumSortCreationTime => 'Data publikacji';

  @override
  String get forumLayoutList => 'Widok listy';

  @override
  String get forumLayoutGallery => 'Widok galerii';

  @override
  String get forumNewPostsUnread => 'Oznaczaj nowe posty jako nieprzeczytane';

  @override
  String get forumNewPostsUnreadDescription =>
      'Oznacz ten kanał jako nieprzeczytany, gdy ktoś utworzy post.';

  @override
  String get forumPostSlowmode => 'Tryb spowolnienia postów';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Odstęp między tworzeniem kolejnych postów. Osoby z uprawnieniem „$bypassSlowmodePermissionLabel” mogą go pominąć.';
  }

  @override
  String get forumMessageSlowmode => 'Tryb spowolnienia wiadomości w postach';

  @override
  String get forumMessageSlowmodeDescription =>
      'Tryb spowolnienia stosowany do wiadomości w nowych postach.';

  @override
  String get forumDefaultAutoArchive => 'Ukryj po okresie bezczynności';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Nowe posty są archiwizowane po takim czasie bez aktywności.';

  @override
  String get forumDefaultReaction => 'Domyślna reakcja';

  @override
  String get forumSetDefaultReaction => 'Wybierz emoji';

  @override
  String get forumChangeDefaultReaction => 'Zmień';

  @override
  String get forumRemoveDefaultReaction => 'Usuń';

  @override
  String get forumDefaultSortOrder => 'Domyślna kolejność sortowania';

  @override
  String get forumDefaultLayout => 'Domyślny układ';

  @override
  String get forumTagMatchSetting => 'Filtr tagów';

  @override
  String get forumTagMatchSome => 'Pasuje do dowolnego wybranego tagu';

  @override
  String get forumTagMatchAll => 'Pasuje do wszystkich wybranych tagów';

  @override
  String get forumRequireTag => 'Wymagaj tagów';

  @override
  String get forumRequireTagDescription =>
      'Przy tworzeniu posta trzeba wybrać co najmniej jeden tag.';

  @override
  String get forumHideMediaDownloads => 'Ukryj opcje pobierania multimediów';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Ukryj opcje pobierania, otwierania w przeglądarce i kopiowania linku dla obrazów i filmów w postach.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tagi ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Tagi pomagają znajdować i filtrować posty. Tagi moderowane mogą nadawać tylko moderatorzy.';

  @override
  String get forumCreateTag => 'Utwórz tag';

  @override
  String get forumEditTag => 'Edytuj tag';

  @override
  String get forumSaveTag => 'Zapisz tag';

  @override
  String get forumDeleteTag => 'Usuń tag';

  @override
  String get forumTagName => 'Nazwa tagu';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Usuń emoji';

  @override
  String get forumTagModerated => 'Tylko moderatorzy mogą nadawać';

  @override
  String get forumTagModeratedDescription =>
      'Tylko członkowie, którzy mogą zarządzać wątkami, mogą nadawać lub usuwać ten tag.';

  @override
  String get forumTagModeratedBadge => 'Moderowany';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Możesz ponownie opublikować post za $seconds sekundy.',
      many: 'Możesz ponownie opublikować post za $seconds sekund.',
      few: 'Możesz ponownie opublikować post za $seconds sekundy.',
      one: 'Możesz ponownie opublikować post za $seconds sekundę.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Rozpocząć w trybie P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Dźwięk i obraz są przesyłane bezpośrednio między uczestnikami, z mniejszym opóźnieniem. Inni uczestnicy mogą zobaczyć Twój adres IP. Maksymalna liczba uczestników: $maxParticipants. Kto nie może połączyć się bezpośrednio, nie weźmie udziału, dopóki ktoś nie przełączy na standardowe połączenie.';
  }

  @override
  String get voiceP2pStartConfirm => 'Rozpocznij w trybie P2P';

  @override
  String get voiceP2pStartStandard => 'Rozpocznij standardowe połączenie';

  @override
  String get voiceP2pJoinTitle => 'Dołączyć do połączenia P2P?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'To połączenie łączy uczestników bezpośrednio. Inni uczestnicy mogą zobaczyć Twój adres IP. Maksymalna liczba uczestników: $maxParticipants. Jeśli nie możesz połączyć się bezpośrednio, nie weźmiesz udziału, dopóki ktoś nie przełączy na standardowe połączenie.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Ten kanał zezwala tylko na połączenia P2P. Uczestnicy łączą się bezpośrednio i mogą zobaczyć Twój adres IP. Maksymalna liczba uczestników: $maxParticipants. Jeśli nie możesz połączyć się bezpośrednio, nie weźmiesz udziału.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Dołącz';

  @override
  String get voiceP2pAlwaysAgreeLabel =>
      'Nie pytaj ponownie, zawsze się zgadzaj';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Zawsze zgadzaj się na dołączanie do połączeń P2P';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Dołączaj do połączeń P2P bez pytania. Inni uczestnicy mogą zobaczyć Twój adres IP.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Bezpośrednie połączenie. Multimedia są szyfrowane między uczestnikami.';

  @override
  String get voiceP2pSwitchToStandard => 'Przełącz na standardowe połączenie';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Wszyscy uczestnicy przechodzą na standardowe połączenie przez serwer.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Nie udało się nawiązać bezpośredniego połączenia. Opuść połączenie lub przełącz wszystkich na standardowe połączenie.';

  @override
  String get voiceP2pUnavailableError =>
      'Połączenia P2P są obecnie niedostępne.';

  @override
  String get voiceP2pConsentRequiredError =>
      'To połączenie P2P wymaga Twojej zgody na dołączenie.';

  @override
  String get voiceChannelFullError => 'To połączenie jest pełne.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Udostępnianie ekranu z tego urządzenia nie jest dostępne w połączeniach P2P.';

  @override
  String get channelMenuJoinP2p => 'Rozpocznij połączenie P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'Tylko połączenia P2P';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Uczestnicy łączą się bezpośrednio i widzą nawzajem swoje adresy IP. Każdy musi wyrazić zgodę przed dołączeniem. Maksymalna liczba uczestników: $maxParticipants.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Nie można połączyć się bezpośrednio z $name';
  }

  @override
  String get favoritesRenameCategory => 'Zmień nazwę kategorii';

  @override
  String get friendAcceptFailedTitle =>
      'Nie udało się zaakceptować zaproszenia do znajomych';

  @override
  String get friendAcceptUnavailable =>
      'To zaproszenie do znajomych jest już niedostępne. Odśwież i spróbuj ponownie.';

  @override
  String get friendAcceptClaimToAccept =>
      'Dokończ rejestrację, aby akceptować zaproszenia do znajomych.';

  @override
  String get friendAcceptFailedMessage =>
      'Nie udało się zaakceptować zaproszenia do znajomych. Spróbuj ponownie.';

  @override
  String get friendCancelFailedTitle =>
      'Nie udało się anulować zaproszenia do znajomych';

  @override
  String get friendIgnoreFailedTitle =>
      'Nie udało się zignorować zaproszenia do znajomych';

  @override
  String get friendIgnoreFailedMessage =>
      'Nie udało się zignorować zaproszenia do znajomych. Spróbuj ponownie.';

  @override
  String get friendRemoveFailedTitle => 'Nie udało się usunąć znajomego';

  @override
  String get friendRemoveFailedMessage =>
      'Nie udało się usunąć znajomego. Spróbuj ponownie.';

  @override
  String get userBlockFailedTitle => 'Nie udało się zablokować użytkownika';

  @override
  String get userBlockSystemAccount => 'Tego konta nie można zablokować.';

  @override
  String get userBlockFailedMessage =>
      'Nie udało się zablokować tego użytkownika. Spróbuj ponownie.';

  @override
  String get userUnblockFailedTitle => 'Nie udało się odblokować użytkownika';

  @override
  String get userUnblockFailedMessage =>
      'Nie udało się odblokować tego użytkownika. Spróbuj ponownie.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Anulować zaproszenie do znajomych wysłane do $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Coś poszło nie tak';

  @override
  String get errorUnexpectedTryAgain =>
      'Wystąpił nieoczekiwany błąd. Spróbuj ponownie.';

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
  String get errorMessagingPausedTitle => 'Wysyłanie wiadomości wstrzymane';

  @override
  String get errorMessagingPausedMessage =>
      'Wysyłanie wiadomości na Twoim koncie jest wstrzymane. Sprawdź e-mail i wykonaj jeden szybki krok, aby kontynuować.';

  @override
  String get errorFeatureDisabledTitle => 'Funkcja tymczasowo wyłączona';

  @override
  String get errorFeatureDisabledMessage =>
      'Ta funkcja jest wstrzymana. Spróbuj ponownie później.';

  @override
  String get dmErrorStartConversationTitle =>
      'Nie udało się rozpocząć tej rozmowy';

  @override
  String get dmErrorCannotMessageMessage =>
      'Ta osoba może nie przyjmować wiadomości od Ciebie lub nie macie już wspólnej społeczności.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Ten użytkownik już nie istnieje. Odśwież i spróbuj ponownie.';

  @override
  String get dmErrorClaimMessage =>
      'Musisz dokończyć rejestrację konta, zanim rozpoczniesz rozmowę prywatną.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Musisz zweryfikować swój adres e-mail, zanim rozpoczniesz rozmowę prywatną.';

  @override
  String get dmErrorTooManyRecipientsTitle => 'Ta grupa ma za dużo osób';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Dodano więcej osób, niż pozwala na to limit czatu grupowego. Usuń kilka i spróbuj ponownie.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Osiągnięto limit czatów grupowych';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Ty lub osoba, którą dodajesz, macie już otwartą maksymalną liczbę czatów grupowych. Opuść jeden i spróbuj ponownie.';

  @override
  String get groupDmAddFailedTitle => 'Nie udało się dodać do grupy';

  @override
  String get groupDmInviteFailedTitle =>
      'Nie udało się utworzyć linku z zaproszeniem';

  @override
  String get dmCloseFailedTitle => 'Nie udało się zamknąć rozmowy prywatnej';

  @override
  String get groupDmLeaveFailedTitle => 'Nie udało się opuścić grupy';

  @override
  String get inviteJoinFailedTitle => 'Nie udało się dołączyć do społeczności';

  @override
  String get inviteErrorPausedMessage =>
      'Administratorzy wstrzymali zaproszenia — nie możesz teraz dołączyć.';

  @override
  String get inviteErrorAtCapacityTitle =>
      'Społeczność osiągnęła limit członków';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Ta społeczność osiągnęła maksymalny limit członków i obecnie nie przyjmuje nowych.';

  @override
  String get inviteErrorPresenceTitle => 'Wymagane połączenie z bramą';

  @override
  String get inviteErrorPresenceMessage =>
      'Tymczasowe zaproszenia wymagają aktywnego połączenia. Sprawdź swoje i spróbuj ponownie.';

  @override
  String get inviteErrorBannedTitle => 'Masz bana';

  @override
  String get inviteErrorBannedMessage =>
      'Masz bana w tej społeczności i nie możesz do niej dołączyć.';

  @override
  String get inviteErrorIpBannedTitle => 'Twój adres IP jest zbanowany';

  @override
  String get inviteErrorIpBannedMessage =>
      'Twój adres IP został zbanowany w tej społeczności, więc nie możesz do niej dołączyć.';

  @override
  String get inviteErrorClaimTitle => 'Wymagana weryfikacja konta';

  @override
  String get inviteErrorClaimMessage =>
      'Najpierw dodaj adres e-mail i hasło do swojego konta.';

  @override
  String get leaveCommunityFailedTitle => 'Nie udało się opuścić społeczności';

  @override
  String get leaveCommunityFailedMessage =>
      'Nie udało się teraz opuścić społeczności. Spróbuj ponownie za chwilę.';

  @override
  String get chatSendFailedTitle => 'Twoja wiadomość nie została wysłana';

  @override
  String get chatSendFailedMessage => 'Spróbuj wysłać wiadomość ponownie.';

  @override
  String get chatSendTooQuickTitle => 'Wysyłasz wiadomości zbyt szybko';

  @override
  String get chatRateLimitedMessage =>
      'Zwolnij — poczekaj chwilę, zanim spróbujesz ponownie.';

  @override
  String get chatMatureContentTitle => 'Treści dla dorosłych niedozwolone';

  @override
  String get chatMatureContentGuildMessage =>
      'Ten kanał nie jest oznaczony jako zawierający treści dla dorosłych. Treści dla dorosłych można wysyłać tylko na kanałach oznaczonych jako takie. Poproś moderatora o zaktualizowanie tego kanału, jeśli to stosowne.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Ty lub osoba, z którą piszesz, zablokowaliście wrażliwe multimedia w wiadomościach prywatnych. Każde z Was może to zmienić w $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Ta grupa nie jest oznaczona jako zawierająca treści dla dorosłych. Właściciel grupy może włączyć opcję „Treści dla dorosłych” w ustawieniach grupy, jeśli wszyscy jej członkowie ukończyli 18 lat.';

  @override
  String get chatFileTooLargeTitle => 'Plik jest za duży';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Jeden lub więcej plików, które próbujesz przesłać, przekracza maksymalny limit rozmiaru wynoszący $maxSize na plik.';
  }

  @override
  String get chatHeavyTitle => 'Ojej, ale tego dużo';

  @override
  String get chatReactionsHeavyMessage =>
      'Ta wiadomość ma bardzo dużo reakcji. Usuń część z nich, zanim dodasz kolejne.';

  @override
  String get chatReactionTimedOut =>
      'Nie możesz dodawać nowych reakcji, gdy masz nałożone czasowe ograniczenie.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku',
      many: '$count plików',
      few: '$count pliki',
      one: '$count plik',
    );
    return 'Jednocześnie możesz przesłać maksymalnie $_temp0. Spróbuj ponownie z mniejszą liczbą plików.';
  }

  @override
  String get chatEditTooQuickTitle => 'Zbyt szybko edytujesz wiadomości';

  @override
  String get chatEditFailedMessage => 'Spróbuj edytować wiadomość ponownie.';

  @override
  String get chatDeleteTooQuickTitle => 'Zbyt szybko usuwasz wiadomości';

  @override
  String get chatDeleteTooQuickMessage =>
      'Poczekaj chwilę, zanim usuniesz więcej wiadomości.';

  @override
  String get chatDeleteFailedTitle => 'Nie udało się usunąć wiadomości';

  @override
  String get chatDeleteFailedMessage => 'Spróbuj usunąć wiadomość jeszcze raz.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Nie udało się usunąć załącznika';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Spróbuj ponownie usunąć ten załącznik.';

  @override
  String get chatAltTextFailedTitle =>
      'Nie udało się zaktualizować tekstu alternatywnego';

  @override
  String get chatAltTextUnknownMessage => 'Ta wiadomość już nie istnieje.';

  @override
  String get chatAltTextNoPermission => 'Nie możesz edytować tej wiadomości.';

  @override
  String get chatAltTextUnavailable =>
      'Edytowanie jest tymczasowo niedostępne. Spróbuj ponownie później.';

  @override
  String get chatAltTextFailedMessage =>
      'Nie udało się zaktualizować tekstu alternatywnego. Spróbuj ponownie.';

  @override
  String get chatPinFailedTitle => 'Nie udało się przypiąć wiadomości';

  @override
  String get chatUnpinFailedTitle => 'Nie udało się odpiąć wiadomości';

  @override
  String get chatPinFailedMessage =>
      'Coś poszło nie tak. Spróbuj ponownie później.';

  @override
  String get chatPinBlockedMessage =>
      'Nie możesz teraz wchodzić w interakcje z tym użytkownikiem.';

  @override
  String get bookmarkLimitTitle => 'Osiągnięto limit zakładek';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zakładki',
      many: '$count zakładek',
      few: '$count zakładki',
      one: '$count zakładkę',
    );
    return 'Masz już $_temp0. Usuń jedną, aby dodać kolejną.';
  }

  @override
  String get savedMediaLimitTitle => 'Osiągnięto limit zapisanych multimediów';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zapisanego elementu multimedialnego',
      many: '$count zapisanych elementów multimedialnych',
      few: '$count zapisanych elementów multimedialnych',
      one: '$count zapisanego elementu multimedialnego',
    );
    return 'Osiągnięto limit $_temp0. Usuń jeden, aby dodać kolejny.';
  }

  @override
  String get errorContentBlockedTitle => 'Treść zablokowana';

  @override
  String get errorContentBlockedMessage =>
      'Nie udało się wykonać tej czynności, ponieważ nasze systemy bezpieczeństwa oznaczyły ją jako podejrzaną. Jeśli uważasz, że to pomyłka, skontaktuj się z pomocą techniczną.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Nie udało się wykonać tej czynności, ponieważ nasze systemy bezpieczeństwa oznaczyły ją jako podejrzaną. Jeśli uważasz, że to pomyłka, skontaktuj się z administratorami tej instancji.';

  @override
  String get channelDeletedToast => 'Kanał usunięty';

  @override
  String get categoryDeletedToast => 'Kategoria usunięta';

  @override
  String get channelDeleteNoPermissionTitle => 'Nie możesz tego usunąć';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Nie masz uprawnień, aby usunąć ten kanał.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Nie masz uprawnień, aby usunąć tę kategorię.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Już usunięto';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Ten kanał już nie istnieje. Mógł zostać usunięty.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Ta kategoria już nie istnieje. Mogła zostać usunięta.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Nie udało się usunąć tego kanału';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Nie udało się usunąć tej kategorii';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Nie udało się zaktualizować uprawnień kanału';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Nie udało się zapisać ustawień kanału';

  @override
  String get emojiSlotsFullTitle => 'Brak dostępnych miejsc na emoji';

  @override
  String get stickerSlotsFullTitle => 'Brak dostępnych miejsc na naklejki';

  @override
  String get emojiSomeFailedMessage =>
      'Sprawdź te pliki i spróbuj ponownie z mniejszymi lub prostszymi obrazami.';

  @override
  String get emojiNameInvalidCharacters =>
      'Nazwy emoji mogą zawierać tylko litery, cyfry i podkreślenia.';

  @override
  String get emojiErrorGoneTitle => 'To emoji już nie istnieje';

  @override
  String get emojiRenameGoneMessage =>
      'Być może emoji zostało usunięte. Nazwa została przywrócona do poprzedniej.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Nie możesz zmienić nazwy tego emoji';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Nie masz uprawnień do zmiany nazwy tego emoji. Przywrócono poprzednią nazwę.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Poczekaj chwilę i spróbuj zmienić nazwę ponownie.';

  @override
  String get emojiRenameFailedMessage =>
      'Nazwa została przywrócona do poprzedniej. Spróbuj ponownie za chwilę.';

  @override
  String get emojiDeleteGoneMessage =>
      'Wygląda na to, że zostało już usunięte.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Nie możesz usunąć tego emoji';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Nie masz uprawnień, aby usunąć to emoji.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Poczekaj chwilę i spróbuj usunąć ponownie.';

  @override
  String get stickerTooLargeTitle => 'Naklejka jest za duża';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Usługa przesyłania odrzuciła tę naklejkę, ponieważ jest większa niż $maxSize. Spróbuj użyć mniejszego pliku, prostszego obrazu lub krótszej animacji.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Coś poszło nie tak podczas przygotowywania tej naklejki. Spróbuj z innym plikiem lub spróbuj ponownie za chwilę.';

  @override
  String get stickerUpdateFailedTitle =>
      'Nie udało się zaktualizować tej naklejki';

  @override
  String get moderationTimeoutFailed =>
      'Nie udało się nałożyć czasowego ograniczenia na członka. Spróbuj ponownie.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Nie udało się cofnąć czasowego ograniczenia. Spróbuj ponownie.';

  @override
  String get moderationKickFailed =>
      'Nie udało się wyrzucić członka. Spróbuj ponownie.';

  @override
  String get moderationBanFailed =>
      'Nie udało się zbanować członka. Spróbuj ponownie.';

  @override
  String get transferOwnershipFailedTitle =>
      'Nie udało się przenieść własności';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Nie udało się teraz przekazać własności użytkownikowi $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Nie udało się cofnąć bana';

  @override
  String get voiceModerationNoPermissionTitle => 'Nie możesz tego zrobić';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Nie masz uprawnień, aby wykonać tę czynność wobec tego członka.';

  @override
  String get voiceModerationLeftTitle => 'Osoba opuściła rozmowę';

  @override
  String get voiceModerationLeftMessage =>
      'Ten użytkownik nie jest już połączony z czatem głosowym.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Nie znaleziono członka';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Tego użytkownika nie ma już w społeczności. Odśwież i spróbuj ponownie.';

  @override
  String get voiceJoinTimedOut =>
      'Nie możesz dołączyć, gdy masz nałożone czasowe ograniczenie.';

  @override
  String get voiceJoinClaimAccount =>
      'Dokończ rejestrację konta, aby dołączyć do tego kanału głosowego.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Dokończ rejestrację konta, aby rozpoczynać rozmowy 1:1 lub do nich dołączać.';

  @override
  String get voiceJoinUserLimit =>
      'Ten kanał głosowy osiągnął limit użytkowników. Spróbuj ponownie później lub dołącz do innego kanału.';

  @override
  String get voiceJoinConnectionLimit =>
      'Osiągnięto limit połączeń dla tego kanału głosowego.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Ten kanał głosowy jest już niedostępny.';

  @override
  String get avatarUploadFailedTitle => 'Nie udało się przesłać awatara';

  @override
  String get bannerUploadFailedTitle => 'Nie udało się przesłać banera';

  @override
  String get animatedImageUseStatic => 'Prześlij zamiast tego statyczny obraz.';

  @override
  String get passkeyDeleteFailedTitle => 'Nie udało się usunąć klucza dostępu';

  @override
  String get premiumPaymentsUnavailableTitle => 'Płatności są niedostępne';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Płatności są tymczasowo niedostępne. Spróbuj ponownie za chwilę.';

  @override
  String get premiumNoSubscriptionTitle => 'Brak aktywnej subskrypcji';

  @override
  String get premiumNoSubscriptionMessage =>
      'Nie znaleźliśmy aktywnej subskrypcji na tym koncie. Odśwież i spróbuj ponownie.';

  @override
  String get premiumAlreadyCancelingTitle => 'Anulowanie już zaplanowane';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Twoja subskrypcja jest już ustawiona do anulowania z końcem okresu rozliczeniowego.';

  @override
  String get premiumNotCancelingTitle =>
      'Anulowanie subskrypcji nie jest zaplanowane';

  @override
  String get premiumNotCancelingMessage =>
      'Twoja subskrypcja nie jest ustawiona na anulowanie, więc nie ma nic do ponownej aktywacji.';

  @override
  String get premiumCancelFailedTitle => 'Nie udało się anulować subskrypcji';

  @override
  String get premiumCancelFailedMessage =>
      'Coś poszło nie tak podczas anulowania subskrypcji. Spróbuj ponownie za chwilę.';

  @override
  String get premiumReactivateFailedTitle =>
      'Nie udało się ponownie aktywować subskrypcji';

  @override
  String get premiumReactivateFailedMessage =>
      'Coś poszło nie tak podczas ponownej aktywacji subskrypcji. Spróbuj ponownie za chwilę.';

  @override
  String get premiumRefundConfirmTitle => 'Uzyskać zwrot za ostatni zakup?';

  @override
  String get premiumRefundConfirmBody =>
      'Spowoduje to zwrot środków za ostatnią fakturę i anulowanie powiązanej subskrypcji. Przez 30 dni nie będzie można ponownie samodzielnie uzyskać zwrotu.';

  @override
  String get premiumRefundConfirm => 'Uzyskaj zwrot za zakup';

  @override
  String get premiumRefundIssuedToast =>
      'Zwrot środków zrealizowany. Zaksięgowanie może potrwać kilka dni roboczych.';

  @override
  String get premiumRefundOutsideWindowTitle => 'Poza okresem zwrotu środków';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Upłynął termin zwrotu za Twój ostatni zakup. Skontaktuj się z pomocą techniczną w przypadku problemów z płatnościami.';

  @override
  String get premiumRefundCooldownTitle => 'Niedawno dokonano zwrotu środków';

  @override
  String get premiumRefundCooldownMessage =>
      'Niedawno skorzystano już z samodzielnego zwrotu środków. Kolejny zwrot będzie możliwy po zakończeniu okresu oczekiwania.';

  @override
  String get premiumRefundNothingTitle => 'Nic do zwrotu';

  @override
  String get premiumRefundNothingMessage =>
      'Nie znaleźliśmy na tym koncie niedawnego zakupu, za który można uzyskać zwrot.';

  @override
  String get premiumRefundFailedTitle =>
      'Nie udało się zwrócić środków za ten zakup';

  @override
  String get premiumRefundFailedMessage =>
      'Coś poszło nie tak podczas przetwarzania zwrotu. Skontaktuj się z pomocą techniczną, jeśli problem będzie się powtarzał.';

  @override
  String get premiumVerifyEmailTitle => 'Najpierw zweryfikuj swój adres e-mail';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Musisz zweryfikować swój adres e-mail, zanim kupisz $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Płatność niedostępna';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Płatność jest zablokowana dla tego konta. Jeśli potrzebujesz pomocy, napisz na $supportEmail.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Płatność jest zablokowana dla tego konta.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Nie można połączyć się z $domain. Sprawdź połączenie z internetem i spróbuj ponownie.';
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
